import { useState, useEffect } from 'react';
import { useAuth } from '../../context/AuthContext';
import { useToast } from '../../context/ToastContext';
import { Doctor, Facility, User, UserRole } from '../../types';
import { INITIAL_USERS } from '../../data/users';
import { getItem, setItem } from '../../services/storage';
import { doctorService, facilityService } from '../../services/api';
import { Button } from '../../components/ui/Button';
import { Avatar } from '../../components/ui/Avatar';
import { Pagination } from '../../components/ui/Pagination';
import {
  UserPlus,
  Search,
  Lock,
  Unlock,
  Key,
  Shield,
  Copy,
  Check,
  Building,
  Stethoscope,
  Mail,
  RefreshCw,
  Eye,
  EyeOff,
  ShieldAlert
} from 'lucide-react';

export default function AdminUsersPage() {
  const { user: currentAdmin, resetPassword } = useAuth();
  const sendResetPassword = resetPassword;
  const { showToast } = useToast();
  const isAdmin = currentAdmin?.role === 'SUPER_ADMIN' || !currentAdmin;

  const [users, setUsers] = useState<any[]>([]);
  const [doctors, setDoctors] = useState<Doctor[]>([]);
  const [facilities, setFacilities] = useState<Facility[]>([]);
  const [loading, setLoading] = useState(true);

  // Password visibility & copy
  const [showPasswords, setShowPasswords] = useState<Record<string, boolean>>({});
  const [copiedId, setCopiedId] = useState<string | null>(null);

  const toggleShowPassword = (id: string) => {
    setShowPasswords(prev => ({ ...prev, [id]: !prev[id] }));
  };

  const copyToClipboard = (text: string, id: string, label: string) => {
    navigator.clipboard.writeText(text);
    setCopiedId(id);
    showToast(`Đã sao chép ${label}!`, 'success');
    setTimeout(() => setCopiedId(null), 2000);
  };

  // Filters & Pagination
  const [searchTerm, setSearchTerm] = useState('');
  const [roleFilter, setRoleFilter] = useState<string>('ALL');
  const [statusFilter, setStatusFilter] = useState<string>('ALL');
  const [currentPage, setCurrentPage] = useState(1);
  const pageSize = 20;

  // Create User Modal
  const [showCreateModal, setShowCreateModal] = useState(false);
  const [createForm, setCreateForm] = useState({
    name: '',
    email: '',
    phone: '',
    tempPassword: '',
    role: 'DOCTOR' as UserRole,
    doctorId: '',
    facilityId: ''
  });
  const [isSubmitting, setIsSubmitting] = useState(false);

  // Success Summary Modal
  const [createdSummary, setCreatedSummary] = useState<{
    email: string;
    pass: string;
    role: string;
  } | null>(null);
  const [copied, setCopied] = useState(false);

  const loadData = async () => {
    setLoading(true);
    try {
      const [docs, facs] = await Promise.all([
        doctorService.getAll(),
        facilityService.getAll()
      ]);
      setDoctors(docs);
      setFacilities(facs);

      try {
        const res = await fetch('/api/sql/users', { cache: 'no-store' });
        if (res.ok) {
          const payload = await res.json() as { success?: boolean; data?: User[] };
          if (payload?.success && Array.isArray(payload.data)) {
            setUsers(payload.data);
            try {
              setItem('USERS', payload.data);
            } catch {}
            return;
          }
        }
      } catch (sqlErr) {
        console.warn('SQL getAllUsers unavailable, falling back to localStorage:', sqlErr);
      }

      const localUsers = getItem<User[]>('USERS', INITIAL_USERS).map((u) => ({
        ...u,
        status: u.status || 'active'
      }));
      setUsers(localUsers);
    } catch (err) {
      console.warn('Error loading users, falling back to local catalog:', err);
      setUsers(getItem<User[]>('USERS', INITIAL_USERS));
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    loadData();
    const handleFocus = () => loadData();
    window.addEventListener('focus', handleFocus);
    return () => window.removeEventListener('focus', handleFocus);
  }, []);

  // Khóa cuộn trang nền khi mở bất kỳ modal nào để chống giật trang
  useEffect(() => {
    if (showCreateModal || createdSummary) {
      const originalOverflow = document.body.style.overflow;
      document.body.style.overflow = 'hidden';
      return () => {
        document.body.style.overflow = originalOverflow;
      };
    }
  }, [showCreateModal, createdSummary]);

  const generateRandomPassword = () => {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnpqrstuvwxyz23456789!@#$%';
    let res = '';
    for (let i = 0; i < 10; i++) {
      res += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    setCreateForm((prev) => ({ ...prev, tempPassword: res }));
  };

  const handleCreatePersonnel = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!createForm.email || !createForm.tempPassword || !createForm.name) {
      showToast('Vui lòng điền đầy đủ họ tên, email và mật khẩu tạm', 'error');
      return;
    }

    if (createForm.role === 'DOCTOR' && !createForm.doctorId) {
      showToast('Vui lòng chọn hồ sơ bác sĩ liên kết', 'error');
      return;
    }

    if (createForm.role === 'FACILITY_ADMIN' && !createForm.facilityId) {
      showToast('Vui lòng chọn cơ sở y tế quản lý', 'error');
      return;
    }

    setIsSubmitting(true);
    try {
      const emailLower = createForm.email.trim().toLowerCase();
      const trimmedName = createForm.name.trim();
      const trimmedPhone = createForm.phone.trim();
      let createdUser: User | null = null;

      // 1. Primary: Create personnel account in MS SQL Server
      try {
        const res = await fetch('/api/sql/users/personnel', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({
            email: emailLower,
            password: createForm.tempPassword,
            name: trimmedName,
            phone: trimmedPhone,
            role: createForm.role,
            doctorId: createForm.role === 'DOCTOR' ? createForm.doctorId : undefined,
            facilityId: createForm.role === 'FACILITY_ADMIN' ? createForm.facilityId : undefined
          })
        });

        const payload = await res.json().catch(() => ({})) as {
          success?: boolean;
          data?: User;
          message?: string;
        };

        if (res.ok && payload?.success && payload.data) {
          createdUser = payload.data;
        } else if (res.status === 409) {
          showToast(payload?.message || 'Email này đã tồn tại trong cơ sở dữ liệu.', 'error');
          return;
        } else if (res.status === 404) {
          showToast('Backend đang chạy bản cũ chưa có API tạo tài khoản SQL. Vui lòng khởi động lại "npm run dev".', 'error');
          return;
        } else if (res.status !== 503) {
          throw new Error(payload?.message || 'Không thể tạo tài khoản trong SQL Server.');
        }
      } catch (sqlErr: any) {
        if (sqlErr?.message && !sqlErr.message.includes('Failed to fetch')) {
          throw sqlErr;
        }
        console.warn('SQL createPersonnelUser unavailable, falling back to localStorage:', sqlErr);
      }

      // 2. Fallback when SQL Server is offline (503)
      if (!createdUser) {
        const localUsers = getItem<User[]>('USERS', INITIAL_USERS);
        if (localUsers.some((u) => u.email.toLowerCase() === emailLower)) {
          showToast('Email này đã tồn tại trong danh sách tài khoản.', 'error');
          return;
        }
        createdUser = {
          id: `user-${createForm.role.toLowerCase()}-${Date.now()}`,
          email: emailLower,
          name: trimmedName,
          phone: trimmedPhone,
          role: createForm.role,
          status: 'active',
          avatar: '',
          password: createForm.tempPassword,
          tempPassword: createForm.tempPassword,
          ...(createForm.role === 'DOCTOR' ? { doctorId: createForm.doctorId } : {}),
          ...(createForm.role === 'FACILITY_ADMIN' ? { facilityId: createForm.facilityId } : {}),
          mustChangePassword: true,
          createdAt: new Date().toISOString()
        };
      }

      // 3. Sync created user to localStorage cache
      const localUsers = getItem<User[]>('USERS', INITIAL_USERS);
      setItem('USERS', [
        createdUser,
        ...localUsers.filter((u) => u.id !== createdUser!.id && u.email.toLowerCase() !== emailLower)
      ]);

      // 4. If doctor, update doctor profile with this user id and credentials
      if (createForm.role === 'DOCTOR' && createForm.doctorId) {
        await doctorService.update(createForm.doctorId, {
          userId: createdUser.id,
          email: emailLower,
          accountPassword: createForm.tempPassword,
          isFeaturedHome: true,
          status: 'ACTIVE'
        });
      }

      setShowCreateModal(false);
      setCreatedSummary({
        email: emailLower,
        pass: createForm.tempPassword,
        role: createForm.role
      });
      setCreateForm({
        name: '',
        email: '',
        phone: '',
        tempPassword: '',
        role: 'DOCTOR',
        doctorId: '',
        facilityId: ''
      });

      showToast('Tạo tài khoản nhân sự thành công!', 'success');
      loadData();
    } catch (err: any) {
      console.error('Error creating personnel user:', err);
      showToast(err?.message || 'Không thể tạo tài khoản', 'error');
    } finally {
      setIsSubmitting(false);
    }
  };

  const handleToggleLock = async (targetUser: any) => {
    const isLocked = targetUser.status === 'locked';
    const newStatus: 'active' | 'locked' = isLocked ? 'active' : 'locked';
    const actionLabel = isLocked ? 'Mở khóa' : 'Khóa';

    if (!confirm(`Bạn có chắc muốn ${actionLabel} tài khoản ${targetUser.email}?`)) return;

    try {
      const res = await fetch(`/api/sql/users/${encodeURIComponent(targetUser.id)}/status`, {
        method: 'PATCH',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ status: newStatus })
      });

      if (!res.ok && res.status !== 503 && res.status !== 404) {
        const payload = await res.json().catch(() => ({})) as { message?: string };
        throw new Error(payload?.message || 'Không thể cập nhật trạng thái tài khoản trong SQL Server.');
      }

      const localUsers = getItem<User[]>('USERS', INITIAL_USERS);
      const updatedUsers = localUsers.map((u) =>
        u.id === targetUser.id ? { ...u, status: newStatus } : u
      );
      setItem('USERS', updatedUsers);

      showToast(`Đã ${actionLabel.toLowerCase()} tài khoản thành công!`, 'success');
      setUsers((prev) =>
        prev.map((u) => (u.id === targetUser.id ? { ...u, status: newStatus } : u))
      );
    } catch (err: any) {
      console.error('Toggle lock error:', err);
      showToast(err?.message || 'Không thể thay đổi trạng thái tài khoản', 'error');
    }
  };

  const handleSendResetEmail = async (email: string) => {
    try {
      const res = await sendResetPassword(email);
      if (res.success) {
        showToast(`Đã gửi email đặt lại mật khẩu tới ${email}`, 'success');
      } else {
        showToast(res.message || 'Lỗi gửi email đặt lại mật khẩu', 'error');
      }
    } catch (err: any) {
      showToast(err.message || 'Lỗi khi gửi email', 'error');
    }
  };

  const handleCopyCredentials = () => {
    if (!createdSummary) return;
    const text = `Tài khoản MediBook:\nEmail: ${createdSummary.email}\nMật khẩu tạm: ${createdSummary.pass}\nVai trò: ${createdSummary.role}\nĐăng nhập tại: ${window.location.origin}/dang-nhap`;
    navigator.clipboard.writeText(text);
    setCopied(true);
    setTimeout(() => setCopied(false), 2000);
  };

  // Filtered users
  const filteredUsers = users.filter((u) => {
    const q = searchTerm.toLowerCase();
    const matchSearch =
      (u.name || '').toLowerCase().includes(q) ||
      (u.email || '').toLowerCase().includes(q) ||
      (u.phone || '').includes(q);

    const matchRole =
      roleFilter === 'ALL' || (u.role && u.role.toUpperCase() === roleFilter.toUpperCase());
    const matchStatus = statusFilter === 'ALL' || (u.status || 'active') === statusFilter;

    return matchSearch && matchRole && matchStatus;
  });

  const totalPages = Math.max(1, Math.ceil(filteredUsers.length / pageSize));
  const safePage = Math.min(currentPage, totalPages);
  const paginatedUsers = filteredUsers.slice((safePage - 1) * pageSize, safePage * pageSize);

  const getRoleBadge = (role: string) => {
    const r = (role || 'PATIENT').toUpperCase();
    switch (r) {
      case 'SUPER_ADMIN':
        return <span className="px-2 py-0.5 rounded text-[11px] font-bold bg-purple-100 text-purple-700">Super Admin</span>;
      case 'DOCTOR':
        return <span className="px-2 py-0.5 rounded text-[11px] font-bold bg-blue-100 text-blue-700">Bác sĩ</span>;
      case 'FACILITY_ADMIN':
        return <span className="px-2 py-0.5 rounded text-[11px] font-bold bg-teal-100 text-teal-700">Quản trị cơ sở</span>;
      case 'EDITOR':
        return <span className="px-2 py-0.5 rounded text-[11px] font-bold bg-amber-100 text-amber-700">Biên tập viên</span>;
      default:
        return <span className="px-2 py-0.5 rounded text-[11px] font-bold bg-gray-100 text-gray-700">Bệnh nhân</span>;
    }
  };

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">Tài khoản & Phân quyền</h1>
          <p className="text-sm text-gray-500">
            Quản lý tài khoản toàn hệ thống, cấp quyền Bác sĩ, Quản trị cơ sở và Biên tập viên
          </p>
        </div>
        <div className="flex items-center gap-3">
          <Button variant="outline" size="sm" onClick={loadData}>
            <RefreshCw className="w-4 h-4 mr-2" />
            Làm mới
          </Button>
          <Button
            size="sm"
            onClick={() => {
              generateRandomPassword();
              setShowCreateModal(true);
            }}
          >
            <UserPlus className="w-4 h-4 mr-2" />
            Tạo tài khoản nhân sự
          </Button>
        </div>
      </div>

      {/* Filter and Search Bar */}
      <div className="bg-white p-4 rounded-xl border border-gray-100 shadow-sm flex flex-col md:flex-row gap-3 items-center justify-between">
        <div className="relative w-full md:w-80">
          <Search className="w-4 h-4 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
          <input
            type="text"
            placeholder="Tìm theo tên, email, số điện thoại..."
            value={searchTerm}
            onChange={(e) => {
              setSearchTerm(e.target.value);
              setCurrentPage(1);
            }}
            className="w-full pl-9 pr-3 py-2 text-xs border border-gray-200 rounded-lg focus:outline-none focus:ring-1 focus:ring-primary"
          />
        </div>

        <div className="flex items-center gap-2 w-full md:w-auto">
          <select
            value={roleFilter}
            onChange={(e) => {
              setRoleFilter(e.target.value);
              setCurrentPage(1);
            }}
            className="px-3 py-2 text-xs border border-gray-200 rounded-lg focus:outline-none focus:ring-1 focus:ring-primary bg-white"
          >
            <option value="ALL">Tất cả vai trò</option>
            <option value="SUPER_ADMIN">Super Admin</option>
            <option value="DOCTOR">Bác sĩ</option>
            <option value="FACILITY_ADMIN">Quản trị cơ sở</option>
            <option value="EDITOR">Biên tập viên</option>
            <option value="PATIENT">Bệnh nhân</option>
          </select>

          <select
            value={statusFilter}
            onChange={(e) => {
              setStatusFilter(e.target.value);
              setCurrentPage(1);
            }}
            className="px-3 py-2 text-xs border border-gray-200 rounded-lg focus:outline-none focus:ring-1 focus:ring-primary bg-white"
          >
            <option value="ALL">Tất cả trạng thái</option>
            <option value="active">Hoạt động</option>
            <option value="locked">Bị khóa</option>
          </select>
        </div>
      </div>

      {/* Users Table */}
      <div className="bg-white rounded-xl border border-gray-100 shadow-sm overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full text-left text-xs text-gray-600">
            <thead className="bg-gray-50 font-semibold text-gray-500 uppercase border-b border-gray-100 whitespace-nowrap">
              <tr>
                <th className="px-4 py-3">Người dùng</th>
                <th className="px-4 py-3">Liên hệ</th>
                <th className="px-4 py-3 min-w-[200px]">Mật khẩu (Admin)</th>
                <th className="px-4 py-3">Vai trò</th>
                <th className="px-4 py-3">Liên kết thực thể</th>
                <th className="px-4 py-3">Trạng thái</th>
                <th className="px-4 py-3">Ngày tạo</th>
                <th className="px-4 py-3 text-right w-[110px]">Thao tác</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-gray-100">
              {loading ? (
                <tr>
                  <td colSpan={8} className="px-4 py-12 text-center text-gray-400">
                    Đang nạp danh sách tài khoản...
                  </td>
                </tr>
              ) : filteredUsers.length === 0 ? (
                <tr>
                  <td colSpan={8} className="px-4 py-12 text-center text-gray-400">
                    Không tìm thấy tài khoản phù hợp với bộ lọc.
                  </td>
                </tr>
              ) : (
                paginatedUsers.map((u) => {
                  const linkedDoctor = u.doctorId ? doctors.find((d) => d.id === u.doctorId) : null;
                  const linkedFacility = u.facilityId ? facilities.find((f) => f.id === u.facilityId) : null;
                  const isLocked = u.status === 'locked';

                  return (
                    <tr key={u.id} className="hover:bg-gray-50 transition-colors">
                      <td className="px-4 py-3">
                        <div className="flex items-center gap-2.5">
                          <Avatar
                            src={u.avatar}
                            name={u.name || u.email}
                            size={32}
                          />
                          <div>
                            <div className="font-semibold text-gray-900">{u.name || 'Chưa đặt tên'}</div>
                            <div className="text-[11px] text-gray-400 font-mono">UID: {u.id.slice(0, 8)}...</div>
                          </div>
                        </div>
                      </td>
                      <td className="px-4 py-3">
                        <div className="text-gray-900">{u.email}</div>
                        <div className="text-[11px] text-gray-400">{u.phone || 'Chưa cập nhật SĐT'}</div>
                      </td>
                      {/* Mật khẩu (Chỉ Admin xem và quản lý) */}
                      <td className="px-4 py-3">
                        {isAdmin ? (
                          (() => {
                            const pass = u.password || u.tempPassword || linkedDoctor?.accountPassword || (u.role === 'DOCTOR' ? 'Doctor@123' : null);
                            if (!pass) return <span className="text-gray-400 text-[11px]">—</span>;
                            const isShown = showPasswords[u.id];

                            return (
                              <div className="flex items-center gap-1.5 whitespace-nowrap">
                                <Key className="w-3.5 h-3.5 text-amber-500 shrink-0" />
                                <span className="font-mono text-[11px] font-semibold text-slate-800 bg-slate-100 border border-slate-200 px-1.5 py-0.5 rounded select-all min-w-[76px] inline-block text-center">
                                  {isShown ? pass : '••••••••'}
                                </span>
                                <button
                                  type="button"
                                  onClick={() => toggleShowPassword(u.id)}
                                  className="text-slate-400 hover:text-slate-700 p-0.5 rounded transition-colors cursor-pointer"
                                  title={isShown ? 'Ẩn mật khẩu' : 'Hiện mật khẩu'}
                                >
                                  {isShown ? <EyeOff className="w-3.5 h-3.5" /> : <Eye className="w-3.5 h-3.5" />}
                                </button>
                                <button
                                  type="button"
                                  onClick={() => copyToClipboard(pass, `${u.id}-pass`, 'mật khẩu')}
                                  className="text-slate-400 hover:text-emerald-600 p-0.5 rounded transition-colors cursor-pointer"
                                  title="Sao chép mật khẩu"
                                >
                                  {copiedId === `${u.id}-pass` ? (
                                    <Check className="w-3.5 h-3.5 text-emerald-600" />
                                  ) : (
                                    <Copy className="w-3.5 h-3.5" />
                                  )}
                                </button>
                              </div>
                            );
                          })()
                        ) : (
                          <span className="inline-flex items-center gap-1 text-[10px] text-amber-600 bg-amber-50 px-1.5 py-0.5 rounded">
                            <ShieldAlert className="w-3 h-3" /> Chỉ Admin
                          </span>
                        )}
                      </td>
                      <td className="px-4 py-3 whitespace-nowrap">{getRoleBadge(u.role)}</td>
                      <td className="px-4 py-3">
                        {linkedDoctor ? (
                          <div className="flex items-center gap-1.5 text-blue-700 font-medium text-[11px]">
                            <Stethoscope className="w-3.5 h-3.5 shrink-0" />
                            <span className="truncate max-w-[160px]">{linkedDoctor.fullName}</span>
                          </div>
                        ) : linkedFacility ? (
                          <div className="flex items-center gap-1.5 text-teal-700 font-medium text-[11px]">
                            <Building className="w-3.5 h-3.5 shrink-0" />
                            <span className="truncate max-w-[160px]">{linkedFacility.name}</span>
                          </div>
                        ) : (
                          <span className="text-gray-400 text-[11px]">—</span>
                        )}
                      </td>
                      <td className="px-4 py-3 whitespace-nowrap">
                        {isLocked ? (
                          <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded text-[10px] font-bold bg-rose-100 text-rose-700">
                            <Lock className="w-3 h-3" /> Đã khóa
                          </span>
                        ) : (
                          <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded text-[10px] font-bold bg-emerald-100 text-emerald-700">
                            Hoạt động
                          </span>
                        )}
                      </td>
                      <td className="px-4 py-3 text-gray-400 text-[11px] whitespace-nowrap">
                        {u.createdAt ? new Date(u.createdAt).toLocaleDateString('vi-VN') : '—'}
                      </td>
                      <td className="px-4 py-3 text-right whitespace-nowrap">
                        <div className="flex items-center justify-end gap-1.5">
                          {/* Reset Password */}
                          <button
                            type="button"
                            title="Gửi email đặt lại mật khẩu"
                            onClick={() => handleSendResetEmail(u.email)}
                            className="p-1.5 text-gray-400 hover:text-primary hover:bg-gray-100 rounded-lg transition-colors cursor-pointer"
                          >
                            <Key className="w-4 h-4" />
                          </button>

                          {/* Lock / Unlock */}
                          {u.role !== 'SUPER_ADMIN' && (
                            <button
                              type="button"
                              title={isLocked ? 'Mở khóa tài khoản' : 'Khóa tài khoản'}
                              onClick={() => handleToggleLock(u)}
                              className={`p-1.5 rounded-lg transition-colors cursor-pointer ${
                                isLocked
                                  ? 'text-emerald-600 hover:bg-emerald-50'
                                  : 'text-rose-500 hover:bg-rose-50'
                              }`}
                            >
                              {isLocked ? <Unlock className="w-4 h-4" /> : <Lock className="w-4 h-4" />}
                            </button>
                          )}
                        </div>
                      </td>
                    </tr>
                  );
                })
              )}
            </tbody>
          </table>
        </div>

        {!loading && filteredUsers.length > 0 && (
          <div className="px-4 py-3 border-t border-gray-100 flex flex-col sm:flex-row items-center justify-between gap-2 text-xs text-gray-500">
            <span>
              Hiển thị {(safePage - 1) * pageSize + 1}–{Math.min(safePage * pageSize, filteredUsers.length)} trong tổng số{' '}
              <strong className="text-gray-900">{filteredUsers.length.toLocaleString('vi-VN')}</strong> tài khoản
            </span>
            <Pagination
              currentPage={safePage}
              totalPages={totalPages}
              onPageChange={(page) => setCurrentPage(page)}
            />
          </div>
        )}
      </div>

      {/* Modal: Create Personnel User */}
      {showCreateModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4 backdrop-blur-xs overscroll-contain">
          <div className="bg-white w-full max-w-lg rounded-2xl p-6 shadow-2xl space-y-4 animate-in fade-in zoom-in-95 duration-150 overscroll-contain">
            <div className="flex items-center justify-between border-b pb-3">
              <div className="flex items-center gap-2">
                <Shield className="w-5 h-5 text-primary" />
                <h3 className="font-bold text-gray-900 text-base">Tạo tài khoản nhân sự MediBook</h3>
              </div>
              <button
                type="button"
                onClick={() => setShowCreateModal(false)}
                className="text-gray-400 hover:text-gray-600 text-lg font-bold cursor-pointer"
              >
                ✕
              </button>
            </div>

            <form onSubmit={handleCreatePersonnel} className="space-y-3.5 text-xs">
              <div>
                <label className="font-semibold text-gray-700 block mb-1">Vai trò nhân sự</label>
                <div className="grid grid-cols-3 gap-2">
                  {(['DOCTOR', 'FACILITY_ADMIN', 'EDITOR'] as UserRole[]).map((r) => (
                    <button
                      key={r}
                      type="button"
                      onClick={() => setCreateForm({ ...createForm, role: r })}
                      className={`py-2 px-3 rounded-lg border font-semibold text-center transition-all ${
                        createForm.role === r
                          ? 'border-primary bg-primary/10 text-primary'
                          : 'border-gray-200 text-gray-600 hover:bg-gray-50'
                      }`}
                    >
                      {r === 'DOCTOR' ? 'Bác sĩ' : r === 'FACILITY_ADMIN' ? 'Quản trị cơ sở' : 'Biên tập viên'}
                    </button>
                  ))}
                </div>
              </div>

              {/* Doctor Linking */}
              {createForm.role === 'DOCTOR' && (
                <div>
                  <label className="font-semibold text-gray-700 block mb-1">
                    Liên kết với Hồ sơ Bác sĩ <span className="text-rose-500">*</span>
                  </label>
                  <select
                    value={createForm.doctorId}
                    onChange={(e) => {
                      const sel = doctors.find((d) => d.id === e.target.value);
                      setCreateForm({
                        ...createForm,
                        doctorId: e.target.value,
                        name: sel ? sel.fullName : createForm.name
                      });
                    }}
                    className="w-full px-3 py-2 border rounded-lg focus:ring-1 focus:ring-primary bg-white"
                  >
                    <option value="">-- Chọn hồ sơ bác sĩ --</option>
                    {doctors.map((d) => (
                      <option key={d.id} value={d.id}>
                        {d.title} {d.fullName} ({d.workplace})
                      </option>
                    ))}
                  </select>
                </div>
              )}

              {/* Facility Linking */}
              {createForm.role === 'FACILITY_ADMIN' && (
                <div>
                  <label className="font-semibold text-gray-700 block mb-1">
                    Cơ sở y tế phụ trách <span className="text-rose-500">*</span>
                  </label>
                  <select
                    value={createForm.facilityId}
                    onChange={(e) => {
                      const sel = facilities.find((f) => f.id === e.target.value);
                      setCreateForm({
                        ...createForm,
                        facilityId: e.target.value,
                        name: !createForm.name.trim() && sel ? `Quản trị ${sel.name}` : createForm.name
                      });
                    }}
                    className="w-full px-3 py-2 border rounded-lg focus:ring-1 focus:ring-primary bg-white"
                  >
                    <option value="">-- Chọn cơ sở y tế --</option>
                    {facilities.map((f) => (
                      <option key={f.id} value={f.id}>
                        [{f.type}] {f.name}
                      </option>
                    ))}
                  </select>
                </div>
              )}

              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label className="font-semibold text-gray-700 block mb-1">Họ và tên</label>
                  <input
                    type="text"
                    required
                    placeholder="BS. Nguyễn Văn A"
                    value={createForm.name}
                    onChange={(e) => setCreateForm({ ...createForm, name: e.target.value })}
                    className="w-full px-3 py-2 border rounded-lg focus:ring-1 focus:ring-primary"
                  />
                </div>
                <div>
                  <label className="font-semibold text-gray-700 block mb-1">Số điện thoại</label>
                  <input
                    type="tel"
                    placeholder="0912 345 678"
                    value={createForm.phone}
                    onChange={(e) => setCreateForm({ ...createForm, phone: e.target.value })}
                    className="w-full px-3 py-2 border rounded-lg focus:ring-1 focus:ring-primary"
                  />
                </div>
              </div>

              <div>
                <label className="font-semibold text-gray-700 block mb-1">Email đăng nhập</label>
                <input
                  type="email"
                  required
                  placeholder="bacsi@medibook.vn"
                  value={createForm.email}
                  onChange={(e) => setCreateForm({ ...createForm, email: e.target.value })}
                  className="w-full px-3 py-2 border rounded-lg focus:ring-1 focus:ring-primary"
                />
              </div>

              <div>
                <div className="flex items-center justify-between mb-1">
                  <label className="font-semibold text-gray-700">Mật khẩu tạm thời</label>
                  <button
                    type="button"
                    onClick={generateRandomPassword}
                    className="text-[11px] text-primary hover:underline font-semibold"
                  >
                    Tạo mật khẩu ngẫu nhiên
                  </button>
                </div>
                <input
                  type="text"
                  required
                  value={createForm.tempPassword}
                  onChange={(e) => setCreateForm({ ...createForm, tempPassword: e.target.value })}
                  className="w-full px-3 py-2 border rounded-lg focus:ring-1 focus:ring-primary font-mono"
                />
                <span className="text-gray-400 text-[11px]">
                  Người dùng sẽ được yêu cầu đổi mật khẩu ngay ở lần đăng nhập đầu tiên.
                </span>
              </div>

              <div className="flex justify-end gap-2 pt-3 border-t">
                <Button
                  type="button"
                  variant="outline"
                  size="sm"
                  onClick={() => setShowCreateModal(false)}
                >
                  Hủy bỏ
                </Button>
                <Button type="submit" size="sm" disabled={isSubmitting}>
                  {isSubmitting ? 'Đang tạo tài khoản...' : 'Xác nhận tạo tài khoản'}
                </Button>
              </div>
            </form>
          </div>
        </div>
      )}

      {/* Modal: Summary After Creation */}
      {createdSummary && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4 backdrop-blur-xs overscroll-contain">
          <div className="bg-white w-full max-w-md rounded-2xl p-6 shadow-2xl space-y-4 animate-in fade-in zoom-in-95 overscroll-contain">
            <div className="w-12 h-12 rounded-full bg-emerald-100 text-emerald-600 flex items-center justify-center mx-auto">
              <Check className="w-6 h-6" />
            </div>
            <div className="text-center">
              <h3 className="font-bold text-gray-900 text-lg">Đã cấp tài khoản thành công!</h3>
              <p className="text-xs text-gray-500 mt-1">
                Vui lòng sao chép thông tin đăng nhập dưới đây để bàn giao cho nhân sự.
              </p>
            </div>

            <div className="bg-gray-50 p-3.5 rounded-xl border border-gray-200 text-xs font-mono space-y-2">
              <div className="flex justify-between">
                <span className="text-gray-500">Email:</span>
                <span className="font-bold text-gray-900">{createdSummary.email}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-gray-500">Mật khẩu tạm:</span>
                <span className="font-bold text-primary">{createdSummary.pass}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-gray-500">Vai trò:</span>
                <span className="font-semibold text-gray-800">{createdSummary.role}</span>
              </div>
            </div>

            <div className="space-y-2 pt-2">
              <Button onClick={handleCopyCredentials} className="w-full justify-center">
                {copied ? <Check className="w-4 h-4 mr-2" /> : <Copy className="w-4 h-4 mr-2" />}
                {copied ? 'Đã sao chép vào bộ nhớ!' : 'Sao chép thông tin đăng nhập'}
              </Button>
              <Button
                variant="outline"
                onClick={() => {
                  handleSendResetEmail(createdSummary.email);
                }}
                className="w-full justify-center"
              >
                <Mail className="w-4 h-4 mr-2" />
                Gửi thêm link đặt lại mật khẩu qua email
              </Button>
              <button
                type="button"
                onClick={() => setCreatedSummary(null)}
                className="w-full py-2 text-center text-xs text-gray-500 hover:text-gray-700 font-semibold cursor-pointer"
              >
                Đóng cửa sổ
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
