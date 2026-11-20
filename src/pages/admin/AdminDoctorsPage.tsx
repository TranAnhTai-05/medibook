import { useState, useEffect } from 'react';
import { doctorService, facilityService, specialtyService } from '../../services/api';
import { Doctor, Facility, Specialty, User } from '../../types';
import { Button } from '../../components/ui/Button';
import { DoctorAvatar } from '../../components/ui/DoctorAvatar';
import { DoctorAvatarUploader } from '../../components/admin/DoctorAvatarUploader';
import { DOCTOR_PHOTOS_MALE } from '../../data/images';
import {
  Search, Plus, Edit2, Trash2, CheckCircle2, Star, X, Camera,
  Eye, EyeOff, Copy, Check, Key, ShieldAlert, Mail, RefreshCw
} from 'lucide-react';
import { useToast } from '../../context/ToastContext';
import { useAuth } from '../../context/AuthContext';
import { getItem, setItem } from '../../services/storage';
import { INITIAL_USERS } from '../../data/users';

export default function AdminDoctorsPage() {
  const [doctors, setDoctors] = useState<Doctor[]>([]);
  const [facilities, setFacilities] = useState<Facility[]>([]);
  const [specialties, setSpecialties] = useState<Specialty[]>([]);
  const [loading, setLoading] = useState(true);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const { showToast } = useToast();
  const { user: currentUser } = useAuth();
  const isFacilityAdmin = currentUser?.role === 'FACILITY_ADMIN' && Boolean(currentUser?.facilityId);
  const isAdmin = currentUser?.role === 'SUPER_ADMIN' || currentUser?.role === 'FACILITY_ADMIN' || !currentUser;

  // Account visibility & copy state
  const [showPasswords, setShowPasswords] = useState<Record<string, boolean>>({});
  const [copiedId, setCopiedId] = useState<string | null>(null);

  // Search & Filter
  const [search, setSearch] = useState('');
  const [facilityFilter, setFacilityFilter] = useState('ALL');
  const [specialtyFilter, setSpecialtyFilter] = useState('ALL');

  // Modal create/edit
  const [isModalOpen, setIsModalOpen] = useState(false);
  const [editingDoctor, setEditingDoctor] = useState<Doctor | null>(null);

  // Quick Photo Change Modal
  const [quickPhotoDoctor, setQuickPhotoDoctor] = useState<Doctor | null>(null);
  const [quickPhotoAvatar, setQuickPhotoAvatar] = useState<string>('');

  // Delete Confirmation Modal
  const [deletingDoctor, setDeletingDoctor] = useState<Doctor | null>(null);
  const [isDeleting, setIsDeleting] = useState(false);

  // Form State
  const [formData, setFormData] = useState({
    title: 'ThS. BS' as Doctor['title'],
    fullName: '',
    email: '',
    accountPassword: '',
    avatar: DOCTOR_PHOTOS_MALE[0],
    specialtyId: '',
    facilityId: '',
    workplace: 'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn',
    clinicAddress: '182 Nguyễn Đình Chiểu, P. Võ Thị Sáu, Q.3, TP.HCM',
    price: 300000,
    experienceYears: 10,
    intro: '',
    isFeaturedHome: true,
  });

  const generateRandomPassword = () => {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnpqrstuvwxyz23456789!@#$%';
    let res = 'Dr@';
    for (let i = 0; i < 6; i++) {
      res += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return res;
  };

  const toggleShowPassword = (id: string) => {
    setShowPasswords(prev => ({ ...prev, [id]: !prev[id] }));
  };

  const copyToClipboard = (text: string, id: string, label: string) => {
    navigator.clipboard.writeText(text);
    setCopiedId(id);
    showToast('success', `Đã sao chép ${label}!`);
    setTimeout(() => setCopiedId(null), 2000);
  };

  const syncDoctorUser = (
    doctorId: string,
    fullName: string,
    title: string,
    email: string,
    password: string,
    facilityId: string,
    avatar: string
  ) => {
    try {
      const localUsers = getItem<User[]>('USERS', INITIAL_USERS);
      const emailLower = email.trim().toLowerCase();
      const existingUserIdx = localUsers.findIndex(
        u => u.doctorId === doctorId || u.email.toLowerCase() === emailLower
      );

      if (existingUserIdx >= 0) {
        localUsers[existingUserIdx] = {
          ...localUsers[existingUserIdx],
          name: `${title} ${fullName}`,
          email: emailLower,
          role: 'DOCTOR',
          doctorId: doctorId,
          facilityId: facilityId || localUsers[existingUserIdx].facilityId,
          password: password,
          tempPassword: password,
        };
        setItem('USERS', [...localUsers]);
      } else {
        const newUser: User = {
          id: `user-doc-${Date.now()}`,
          email: emailLower,
          name: `${title} ${fullName}`,
          phone: '',
          role: 'DOCTOR',
          doctorId: doctorId,
          facilityId: facilityId,
          avatar: avatar || '',
          status: 'active',
          password: password,
          tempPassword: password,
          createdAt: new Date().toISOString()
        };
        setItem('USERS', [newUser, ...localUsers]);
      }
    } catch (e) {
      console.warn('Error syncing doctor user record:', e);
    }
  };

  const loadData = async () => {
    setLoading(true);
    const [docs, facs, specs] = await Promise.all([
      doctorService.getAll(),
      facilityService.getAll(),
      specialtyService.getAll()
    ]);
    setDoctors(docs);
    setFacilities(facs);
    setSpecialties(specs);
    setLoading(false);
  };

  useEffect(() => {
    loadData();

    // Lắng nghe sự kiện lưu storage để cập nhật đồng bộ
    const handleStorageUpdate = (e: Event) => {
      const customEvt = e as CustomEvent;
      if (customEvt.detail?.key === 'DOCTORS' || customEvt.detail?.key === 'DELETED_DOCTORS') {
        doctorService.getAll().then(docs => setDoctors(docs));
      }
    };
    window.addEventListener('medibook:storage_updated', handleStorageUpdate);
    return () => window.removeEventListener('medibook:storage_updated', handleStorageUpdate);
  }, []);

  // Khóa cuộn trang nền khi mở bất kỳ modal nào để chống giật trang
  useEffect(() => {
    if (isModalOpen || quickPhotoDoctor || deletingDoctor) {
      const originalOverflow = document.body.style.overflow;
      document.body.style.overflow = 'hidden';
      return () => {
        document.body.style.overflow = originalOverflow;
      };
    }
  }, [isModalOpen, quickPhotoDoctor, deletingDoctor]);

  const ownFacility = isFacilityAdmin
    ? facilities.find(f => f.id === currentUser?.facilityId)
    : undefined;

  const filtered = doctors.filter(doc => {
    if (isFacilityAdmin && currentUser?.facilityId && doc.facilityId !== currentUser.facilityId) {
      return false;
    }
    const matchSearch = doc.fullName.toLowerCase().includes(search.toLowerCase()) ||
                        doc.title.toLowerCase().includes(search.toLowerCase()) ||
                        doc.workplace.toLowerCase().includes(search.toLowerCase());
    const matchFacility = isFacilityAdmin || facilityFilter === 'ALL' || doc.facilityId === facilityFilter;
    const matchSpecialty = specialtyFilter === 'ALL' || doc.specialtyIds?.includes(specialtyFilter);
    return matchSearch && matchFacility && matchSpecialty;
  });

  const handleOpenAdd = () => {
    setEditingDoctor(null);
    const defaultFac = ownFacility || facilities[0];
    setFormData({
      title: 'ThS. BS',
      fullName: '',
      email: '',
      accountPassword: generateRandomPassword(),
      avatar: DOCTOR_PHOTOS_MALE[0],
      specialtyId: specialties[0]?.id || 'tim-mach',
      facilityId: (isFacilityAdmin && currentUser?.facilityId) || defaultFac?.id || 'bv-medicare-saigon',
      workplace: defaultFac?.name || 'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn',
      clinicAddress: defaultFac?.address?.full || '182 Nguyễn Đình Chiểu, P. Võ Thị Sáu, Q.3, TP.HCM',
      price: 300000,
      experienceYears: 10,
      intro: '',
      isFeaturedHome: true,
    });
    setIsModalOpen(true);
  };

  const handleOpenEdit = (doc: Doctor) => {
    setEditingDoctor(doc);
    setFormData({
      title: doc.title,
      fullName: doc.fullName,
      email: doc.email || '',
      accountPassword: doc.accountPassword || 'Doctor@123',
      avatar: doc.avatar || '',
      specialtyId: doc.specialtyIds?.[0] || '',
      facilityId: doc.facilityId || '',
      workplace: doc.workplace,
      clinicAddress: doc.clinicAddress,
      price: doc.price,
      experienceYears: doc.experienceYears,
      intro: doc.intro || '',
      isFeaturedHome: doc.isFeaturedHome,
    });
    setIsModalOpen(true);
  };

  const createDoctorSlug = (title: string, fullName: string) => {
    const base = `${title} ${fullName}`
      .toLowerCase()
      .normalize('NFD')
      .replace(/[\u0300-\u036f]/g, '')
      .replace(/đ/g, 'd')
      .replace(/[^a-z0-9]+/g, '-')
      .replace(/^-+|-+$/g, '');
    return `${base || 'bac-si'}-${Date.now().toString(36).slice(-4)}`;
  };

  const handleSave = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!formData.fullName.trim()) {
      showToast('error', 'Vui lòng nhập họ tên bác sĩ');
      return;
    }

    const normalizedName = formData.fullName.toLowerCase()
      .normalize('NFD').replace(/[\u0300-\u036f]/g, '')
      .replace(/đ/g, 'd')
      .replace(/[^a-z0-9]/g, '');
    const doctorEmail = formData.email.trim() || `bs.${normalizedName || 'bacsi'}@medibook.vn`;
    const doctorPassword = formData.accountPassword.trim() || 'Doctor@123';

    const enforcedFacilityId = (isFacilityAdmin && currentUser?.facilityId)
      ? currentUser.facilityId
      : (formData.facilityId || editingDoctor?.facilityId || 'bv-medicare-saigon');

    try {
      setIsSubmitting(true);
      if (editingDoctor) {
        const updated = await doctorService.update(editingDoctor.id, {
          title: formData.title,
          fullName: formData.fullName.trim(),
          avatar: formData.avatar,
          email: doctorEmail,
          accountPassword: doctorPassword,
          specialtyIds: formData.specialtyId
            ? [formData.specialtyId]
            : (editingDoctor.specialtyIds?.length ? editingDoctor.specialtyIds : ['tim-mach']),
          facilityId: enforcedFacilityId,
          price: Number(formData.price),
          experienceYears: Number(formData.experienceYears),
          workplace: formData.workplace,
          clinicAddress: formData.clinicAddress,
          intro: formData.intro,
          isFeaturedHome: formData.isFeaturedHome,
          status: editingDoctor.status || 'ACTIVE',
        });
        if (updated) {
          setDoctors(prev => prev.map(d => d.id === updated.id ? updated : d));
          syncDoctorUser(editingDoctor.id, formData.fullName.trim(), formData.title, doctorEmail, doctorPassword, enforcedFacilityId, formData.avatar);
          showToast('success', `Đã cập nhật thông tin và tài khoản bác sĩ ${formData.fullName}`);
        }
      } else {
        const nowIso = new Date().toISOString();
        const created = await doctorService.create({
          title: formData.title,
          fullName: formData.fullName.trim(),
          slug: createDoctorSlug(formData.title, formData.fullName.trim()),
          avatar: formData.avatar || DOCTOR_PHOTOS_MALE[0],
          gender: 'NAM',
          email: doctorEmail,
          accountPassword: doctorPassword,
          specialtyIds: [formData.specialtyId || 'tim-mach'],
          facilityId: enforcedFacilityId,
          workplace: formData.workplace,
          clinicAddress: formData.clinicAddress,
          experienceYears: Number(formData.experienceYears),
          position: 'Bác sĩ điều trị',
          diseasesTreated: ['Khám sức khỏe tổng quát', 'Nội khoa'],
          price: Number(formData.price),
          isVerified: true,
          isFeaturedHome: formData.isFeaturedHome,
          isOnlineConsultAvailable: true,
          isOnlineNow: false,
          status: 'ACTIVE',
          intro: formData.intro,
          rating: 5.0,
          reviewCount: 0,
          consultationsCount: 0,
          training: [{ year: '2015', title: 'Bác sĩ Đa khoa', institution: 'Đại học Y Dược TP.HCM' }],
          experience: [{ period: '2015 - Nay', role: 'Bác sĩ chuyên khoa', workplace: formData.workplace }],
          awards: [],
          createdAt: nowIso,
          updatedAt: nowIso
        });
        setDoctors(prev => [created, ...prev.filter(d => d.id !== created.id)]);
        syncDoctorUser(created.id, formData.fullName.trim(), formData.title, doctorEmail, doctorPassword, enforcedFacilityId, formData.avatar);
        showToast('success', `Đã tạo bác sĩ và tài khoản đăng nhập cho ${formData.fullName}`);
      }
      setIsModalOpen(false);
    } catch (err: any) {
      console.error(err);
      if (err.name === 'QuotaExceededError' || err.message?.includes('Bộ nhớ')) {
        showToast('error', 'Bộ nhớ trình duyệt đã đầy, hãy dùng link ảnh thay vì tải ảnh nặng.');
      } else {
        showToast('error', err?.message || 'Đã xảy ra lỗi khi lưu thông tin bác sĩ.');
      }
    } finally {
      setIsSubmitting(false);
    }
  };

  // Lưu ảnh từ modal thao tác nhanh
  const handleSaveQuickPhoto = async () => {
    if (!quickPhotoDoctor) return;
    try {
      setIsSubmitting(true);
      const updated = await doctorService.update(quickPhotoDoctor.id, {
        avatar: quickPhotoAvatar
      });
      if (updated) {
        setDoctors(prev => prev.map(d => d.id === updated.id ? updated : d));
        showToast('success', 'Đã cập nhật ảnh đại diện');
      }
      setQuickPhotoDoctor(null);
    } catch (err: any) {
      console.error(err);
      if (err.name === 'QuotaExceededError' || err.message?.includes('Bộ nhớ')) {
        showToast('error', 'Bộ nhớ trình duyệt đã đầy, hãy dùng link ảnh thay vì tải ảnh nặng.');
      } else {
        showToast('error', 'Không thể cập nhật ảnh đại diện');
      }
    } finally {
      setIsSubmitting(false);
    }
  };

  const handleConfirmDelete = async () => {
    if (!deletingDoctor || isDeleting) return;
    const target = deletingDoctor;
    try {
      setIsDeleting(true);
      await doctorService.delete(target.id);
      setDoctors(prev => prev.filter(d => d.id !== target.id));
      setDeletingDoctor(null);
      showToast('success', `Đã xóa bác sĩ ${target.fullName}`);
    } catch (err: any) {
      console.error('Error deleting doctor:', err);
      showToast('error', err?.message || `Không thể xóa bác sĩ ${target.fullName}`);
    } finally {
      setIsDeleting(false);
    }
  };

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">Quản lý Bác sĩ</h1>
          <p className="text-xs text-gray-500 mt-1">
            {isFacilityAdmin
              ? `Đội ngũ bác sĩ thuộc cơ sở: ${ownFacility?.name || currentUser?.facilityId}`
              : 'Danh sách bác sĩ, chuyên khoa, lịch khám và cập nhật ảnh hồ sơ'}
          </p>
        </div>
        <Button onClick={handleOpenAdd} className="flex items-center gap-1.5 self-start sm:self-auto bg-[#1A73E8] text-white">
          <Plus className="w-4 h-4" /> Thêm Bác sĩ
        </Button>
      </div>

      {/* Filter bar */}
      <div className="bg-white p-4 rounded-xl border border-gray-100 shadow-xs flex flex-wrap gap-3 items-center justify-between">
        <div className="relative flex-1 min-w-[240px]">
          <Search className="w-4 h-4 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
          <input
            type="text"
            placeholder="Tìm theo tên bác sĩ, học vị, nơi công tác..."
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            className="w-full pl-9 pr-4 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs focus:outline-hidden focus:ring-2 focus:ring-primary/20"
          />
        </div>
        <div className="flex gap-2 w-full sm:w-auto">
          {!isFacilityAdmin && (
            <select
              value={facilityFilter}
              onChange={(e) => setFacilityFilter(e.target.value)}
              className="px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs font-medium text-gray-700"
            >
              <option value="ALL">Tất cả Cơ sở y tế</option>
              {facilities.map(f => (
                <option key={f.id} value={f.id}>{f.name}</option>
              ))}
            </select>
          )}
          <select
            value={specialtyFilter}
            onChange={(e) => setSpecialtyFilter(e.target.value)}
            className="px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs font-medium text-gray-700"
          >
            <option value="ALL">Tất cả Chuyên khoa</option>
            {specialties.map(s => (
              <option key={s.id} value={s.id}>{s.name}</option>
            ))}
          </select>
        </div>
      </div>

      {/* Table */}
      <div className="bg-white rounded-xl border border-gray-100 shadow-xs overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full text-left border-collapse text-xs">
            <thead>
              <tr className="bg-gray-50 border-b border-gray-100 text-gray-500 font-semibold whitespace-nowrap">
                <th className="px-4 py-3">Bác sĩ</th>
                <th className="px-4 py-3 min-w-[210px]">Tài khoản & Mật khẩu (Admin)</th>
                <th className="px-4 py-3">Chuyên khoa</th>
                <th className="px-4 py-3">Nơi công tác</th>
                <th className="px-4 py-3">Giá khám</th>
                <th className="px-4 py-3">Đánh giá</th>
                <th className="px-4 py-3">Trạng thái</th>
                <th className="px-4 py-3 text-right w-[130px]">Thao tác</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-gray-100">
              {loading ? (
                <tr>
                  <td colSpan={8} className="text-center py-10 text-gray-400">Đang tải danh sách bác sĩ...</td>
                </tr>
              ) : filtered.length === 0 ? (
                <tr>
                  <td colSpan={8} className="text-center py-10 text-gray-400">Không tìm thấy bác sĩ nào</td>
                </tr>
              ) : (
                filtered.map((doc) => {
                  const docSpecs = specialties.filter(s => doc.specialtyIds?.includes(s.id));
                  return (
                    <tr key={doc.id} className="hover:bg-blue-50/20 transition-colors">
                      <td className="px-4 py-3.5">
                        <div className="flex items-center gap-3">
                          {/* Doctor Avatar 40px với tích xanh không bị che */}
                          <DoctorAvatar
                            size={40}
                            src={doc.avatar}
                            name={doc.fullName}
                            isVerified={doc.isVerified}
                          />
                          <div>
                            <div className="font-bold text-gray-900 text-sm">{doc.title} {doc.fullName}</div>
                            <div className="text-[11px] text-gray-400">{doc.experienceYears} năm kinh nghiệm</div>
                          </div>
                        </div>
                      </td>
                      {/* Cột Tài khoản & Mật khẩu Bác sĩ (Chỉ Admin xem và quản lý) */}
                      <td className="px-4 py-3.5">
                        {isAdmin ? (
                          <div className="space-y-1.5 min-w-[190px]">
                            {/* Email */}
                            <div className="flex items-center gap-1.5 text-xs text-slate-700">
                              <Mail className="w-3.5 h-3.5 text-blue-600 shrink-0" />
                              <span className="font-mono text-[11px] font-medium text-slate-800 truncate max-w-[130px]">
                                {doc.email || 'Chưa có email'}
                              </span>
                              {doc.email && (
                                <button
                                  type="button"
                                  onClick={() => copyToClipboard(doc.email!, `${doc.id}-email`, 'email bác sĩ')}
                                  className="text-slate-400 hover:text-blue-600 p-0.5 rounded transition-colors"
                                  title="Sao chép email"
                                >
                                  {copiedId === `${doc.id}-email` ? (
                                    <Check className="w-3.5 h-3.5 text-emerald-600" />
                                  ) : (
                                    <Copy className="w-3.5 h-3.5" />
                                  )}
                                </button>
                              )}
                            </div>

                            {/* Password */}
                            <div className="flex items-center gap-1.5 text-xs">
                              <Key className="w-3.5 h-3.5 text-amber-500 shrink-0" />
                              <span className="font-mono text-[11px] font-semibold text-slate-800 bg-slate-100 border border-slate-200 px-1.5 py-0.5 rounded select-all min-w-[76px] inline-block text-center">
                                {showPasswords[doc.id] ? (doc.accountPassword || 'Doctor@123') : '••••••••'}
                              </span>
                              <button
                                type="button"
                                onClick={() => toggleShowPassword(doc.id)}
                                className="text-slate-400 hover:text-slate-700 p-0.5 rounded transition-colors cursor-pointer"
                                title={showPasswords[doc.id] ? 'Ẩn mật khẩu' : 'Hiện mật khẩu'}
                              >
                                {showPasswords[doc.id] ? <EyeOff className="w-3.5 h-3.5" /> : <Eye className="w-3.5 h-3.5" />}
                              </button>
                              <button
                                type="button"
                                onClick={() => copyToClipboard(doc.accountPassword || 'Doctor@123', `${doc.id}-pass`, 'mật khẩu bác sĩ')}
                                className="text-slate-400 hover:text-emerald-600 p-0.5 rounded transition-colors cursor-pointer"
                                title="Sao chép mật khẩu"
                              >
                                {copiedId === `${doc.id}-pass` ? (
                                  <Check className="w-3.5 h-3.5 text-emerald-600" />
                                ) : (
                                  <Copy className="w-3.5 h-3.5" />
                                )}
                              </button>
                            </div>
                          </div>
                        ) : (
                          <div className="inline-flex items-center gap-1 text-[11px] text-amber-600 bg-amber-50 px-2 py-0.5 rounded">
                            <ShieldAlert className="w-3.5 h-3.5" /> Chỉ Admin
                          </div>
                        )}
                      </td>
                      <td className="px-4 py-3.5">
                        <div className="flex flex-wrap gap-1">
                          {docSpecs.map(s => (
                            <span key={s.id} className="px-2 py-0.5 rounded bg-blue-50 text-primary font-medium text-[11px]">
                              {s.name}
                            </span>
                          ))}
                        </div>
                      </td>
                      <td className="px-4 py-3.5">
                        <span className="font-medium text-gray-800 block truncate max-w-[200px]">{doc.workplace}</span>
                        <span className="text-[11px] text-gray-400 truncate block max-w-[200px]">{doc.clinicAddress}</span>
                      </td>
                      <td className="px-4 py-3.5 font-bold text-gray-900 whitespace-nowrap">
                        {doc.price?.toLocaleString('vi-VN')} đ
                      </td>
                      <td className="px-4 py-3.5 whitespace-nowrap">
                        <div className="flex items-center gap-1 font-semibold text-gray-800">
                          <Star className="w-3.5 h-3.5 fill-amber-400 text-amber-400" />
                          <span>{doc.rating?.toFixed(1) || '5.0'}</span>
                          <span className="text-gray-400 text-[10px]">({doc.reviewCount || 0})</span>
                        </div>
                      </td>
                      <td className="px-4 py-3.5 whitespace-nowrap">
                        <span className="inline-flex items-center gap-1 text-[11px] font-semibold text-emerald-600 bg-emerald-50 px-2 py-0.5 rounded-full">
                          <CheckCircle2 className="w-3 h-3" /> Đã duyệt
                        </span>
                      </td>
                      <td className="px-4 py-3.5 text-right whitespace-nowrap space-x-1">
                        {/* Thao tác nhanh Đổi ảnh đại diện */}
                        <button
                          type="button"
                          onClick={() => {
                            setQuickPhotoDoctor(doc);
                            setQuickPhotoAvatar(doc.avatar || '');
                          }}
                          className="p-1.5 rounded-lg text-slate-500 hover:text-[#1A73E8] hover:bg-blue-50 transition-colors cursor-pointer"
                          title="Đổi ảnh đại diện nhanh"
                        >
                          <Camera className="w-4 h-4" />
                        </button>
                        <button
                          type="button"
                          onClick={() => handleOpenEdit(doc)}
                          className="p-1.5 rounded-lg text-gray-400 hover:text-primary hover:bg-gray-100 transition-colors cursor-pointer"
                          title="Chỉnh sửa thông tin"
                        >
                          <Edit2 className="w-4 h-4" />
                        </button>
                        <button
                          type="button"
                          onClick={() => setDeletingDoctor(doc)}
                          className="p-1.5 rounded-lg text-gray-400 hover:text-red-600 hover:bg-red-50 transition-colors cursor-pointer"
                          title="Xóa"
                        >
                          <Trash2 className="w-4 h-4" />
                        </button>
                      </td>
                    </tr>
                  );
                })
              )}
            </tbody>
          </table>
        </div>
      </div>

      {/* Delete Confirmation Modal */}
      {deletingDoctor && (
        <div className="fixed inset-0 z-50 bg-black/60 backdrop-blur-2xs flex items-center justify-center p-4 overscroll-contain">
          <div className="bg-white rounded-2xl max-w-md w-full p-6 shadow-2xl border border-slate-200 space-y-4">
            <div className="flex items-start justify-between gap-3">
              <div>
                <h3 className="font-bold text-gray-900 text-base">Xác nhận xóa bác sĩ</h3>
                <p className="text-xs text-slate-500 mt-1">
                  Bạn có chắc chắn muốn xóa bác sĩ{' '}
                  <strong className="text-slate-800">{deletingDoctor.title} {deletingDoctor.fullName}</strong>?
                  Hành động này sẽ gỡ bác sĩ khỏi danh sách hiển thị, trang chủ và cơ sở dữ liệu.
                </p>
              </div>
              <button
                type="button"
                onClick={() => !isDeleting && setDeletingDoctor(null)}
                className="text-gray-400 hover:text-gray-600 p-1 rounded-lg cursor-pointer"
                disabled={isDeleting}
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            <div className="pt-3 border-t border-slate-100 flex items-center justify-end gap-2.5">
              <Button
                type="button"
                variant="outline"
                size="sm"
                onClick={() => setDeletingDoctor(null)}
                disabled={isDeleting}
              >
                Hủy bỏ
              </Button>
              <Button
                type="button"
                size="sm"
                onClick={handleConfirmDelete}
                isLoading={isDeleting}
                disabled={isDeleting}
                className="bg-rose-600 hover:bg-rose-700 text-white"
              >
                Xóa bác sĩ
              </Button>
            </div>
          </div>
        </div>
      )}

      {/* Quick Change Avatar Modal */}
      {quickPhotoDoctor && (
        <div className="fixed inset-0 z-50 bg-black/60 backdrop-blur-2xs flex items-center justify-center p-4 overscroll-contain">
          <div className="bg-white rounded-2xl max-w-xl w-full p-6 shadow-2xl border border-slate-200 animate-in fade-in duration-150 overscroll-contain">
            <div className="flex items-center justify-between pb-3 border-b border-slate-100 mb-4">
              <div>
                <h3 className="font-bold text-gray-900 text-base">Đổi ảnh đại diện</h3>
                <p className="text-xs text-slate-500">
                  {quickPhotoDoctor.title} {quickPhotoDoctor.fullName} · {quickPhotoDoctor.workplace}
                </p>
              </div>
              <button
                type="button"
                onClick={() => setQuickPhotoDoctor(null)}
                className="text-gray-400 hover:text-gray-600 p-1 rounded-lg cursor-pointer"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            <DoctorAvatarUploader
              currentAvatar={quickPhotoAvatar}
              doctorName={quickPhotoDoctor.fullName}
              isVerified={quickPhotoDoctor.isVerified}
              onChange={(newAvt) => setQuickPhotoAvatar(newAvt)}
            />

            <div className="pt-3 border-t border-slate-100 flex items-center justify-end gap-2.5">
              <Button
                type="button"
                variant="outline"
                size="sm"
                onClick={() => setQuickPhotoDoctor(null)}
                disabled={isSubmitting}
              >
                Hủy bỏ
              </Button>
              <Button
                type="button"
                size="sm"
                onClick={handleSaveQuickPhoto}
                isLoading={isSubmitting}
                disabled={isSubmitting}
                className="bg-[#1A73E8] text-white"
              >
                Lưu thay đổi
              </Button>
            </div>
          </div>
        </div>
      )}

      {/* Modal Add / Edit Doctor */}
      {isModalOpen && (
        <div className="fixed inset-0 z-50 bg-black/50 backdrop-blur-2xs flex items-center justify-center p-4 overscroll-contain">
          <div className="bg-white rounded-2xl max-w-2xl w-full p-6 shadow-2xl max-h-[92vh] overflow-y-auto overscroll-contain border border-slate-200">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100 mb-4">
              <div>
                <h3 className="font-bold text-gray-900 text-base">
                  {editingDoctor ? 'Chỉnh sửa thông tin Bác sĩ' : 'Thêm mới Bác sĩ'}
                </h3>
                <p className="text-xs text-slate-500">Cập nhật hồ sơ chuyên môn và ảnh đại diện hiển thị</p>
              </div>
              <button
                type="button"
                onClick={() => setIsModalOpen(false)}
                className="text-gray-400 hover:text-gray-600 p-1 cursor-pointer"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            <form onSubmit={handleSave} className="space-y-4 text-xs">
              {/* KHỐI ẢNH ĐẠI DIỆN Ở ĐẦU FORM THEO YÊU CẦU */}
              <DoctorAvatarUploader
                currentAvatar={formData.avatar}
                doctorName={formData.fullName}
                isVerified={true}
                onChange={(newAvatar) => setFormData(prev => ({ ...prev, avatar: newAvatar }))}
              />

              <div className="grid grid-cols-3 gap-3">
                <div>
                  <label className="font-semibold text-gray-700 block mb-1">Học hàm / Học vị</label>
                  <select
                    value={formData.title}
                    onChange={(e) => setFormData({ ...formData, title: e.target.value as any })}
                    className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                  >
                    <option value="BS">BS</option>
                    <option value="BS. CKI">BS. CKI</option>
                    <option value="BS. CKII">BS. CKII</option>
                    <option value="ThS. BS">ThS. BS</option>
                    <option value="TS. BS">TS. BS</option>
                    <option value="PGS. TS. BS">PGS. TS. BS</option>
                    <option value="GS. TS. BS">GS. TS. BS</option>
                  </select>
                </div>
                <div className="col-span-2">
                  <label className="font-semibold text-gray-700 block mb-1">Họ và tên bác sĩ</label>
                  <input
                    type="text"
                    required
                    value={formData.fullName}
                    onChange={(e) => setFormData({ ...formData, fullName: e.target.value })}
                    placeholder="Nguyễn Văn A"
                    className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                  />
                </div>
              </div>

              {/* KHỐI TÀI KHOẢN & MẬT KHẨU BÁC SĨ (CHỈ ADMIN QUẢN LÝ) */}
              {isAdmin && (
                <div className="p-3.5 bg-blue-50/70 border border-blue-200 rounded-xl space-y-2.5">
                  <div className="flex items-center justify-between">
                    <span className="font-bold text-blue-900 text-xs flex items-center gap-1.5">
                      <Key className="w-3.5 h-3.5 text-blue-600" />
                      Tài khoản & Mật khẩu đăng nhập (Chỉ Admin)
                    </span>
                    <button
                      type="button"
                      onClick={() => setFormData(prev => ({ ...prev, accountPassword: generateRandomPassword() }))}
                      className="text-[11px] font-semibold text-blue-700 hover:text-blue-800 flex items-center gap-1 transition-colors"
                    >
                      <RefreshCw className="w-3 h-3" /> Tạo pass ngẫu nhiên
                    </button>
                  </div>

                  <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                    <div>
                      <label className="font-semibold text-gray-700 block mb-1">
                        Email đăng nhập bác sĩ
                      </label>
                      <input
                        type="email"
                        value={formData.email}
                        onChange={(e) => setFormData({ ...formData, email: e.target.value })}
                        placeholder="bs.nguyenvanan@medibook.vn"
                        className="w-full px-3 py-2 bg-white border border-gray-200 rounded-lg text-xs font-mono"
                      />
                      <span className="text-[10px] text-gray-400 mt-0.5 block">
                        Để trống sẽ tự sinh theo tên bác sĩ
                      </span>
                    </div>

                    <div>
                      <label className="font-semibold text-gray-700 block mb-1">
                        Mật khẩu tài khoản
                      </label>
                      <input
                        type="text"
                        value={formData.accountPassword}
                        onChange={(e) => setFormData({ ...formData, accountPassword: e.target.value })}
                        placeholder="Doctor@123"
                        className="w-full px-3 py-2 bg-white border border-blue-300 rounded-lg text-xs font-mono font-bold text-blue-900"
                      />
                      <span className="text-[10px] text-gray-400 mt-0.5 block">
                        Bác sĩ có thể đổi sau khi đăng nhập
                      </span>
                    </div>
                  </div>
                </div>
              )}

              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label className="font-semibold text-gray-700 block mb-1">Chuyên khoa chính</label>
                  <select
                    value={formData.specialtyId}
                    onChange={(e) => setFormData({ ...formData, specialtyId: e.target.value })}
                    className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                  >
                    {specialties.map(s => (
                      <option key={s.id} value={s.id}>{s.name}</option>
                    ))}
                  </select>
                </div>
                <div>
                  <label className="font-semibold text-gray-700 block mb-1">Cơ sở trực thuộc</label>
                  <select
                    value={formData.facilityId}
                    disabled={isFacilityAdmin}
                    onChange={(e) => {
                      const fac = facilities.find(f => f.id === e.target.value);
                      setFormData({
                        ...formData,
                        facilityId: e.target.value,
                        workplace: fac?.name || formData.workplace,
                        clinicAddress: fac?.address?.full || formData.clinicAddress
                      });
                    }}
                    className={`w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs ${isFacilityAdmin ? 'opacity-70 cursor-not-allowed' : ''}`}
                  >
                    {facilities.map(f => (
                      <option key={f.id} value={f.id}>{f.name}</option>
                    ))}
                  </select>
                </div>
              </div>

              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label className="font-semibold text-gray-700 block mb-1">Giá khám (VNĐ)</label>
                  <input
                    type="number"
                    step="10000"
                    value={formData.price}
                    onChange={(e) => setFormData({ ...formData, price: Number(e.target.value) })}
                    className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                  />
                </div>
                <div>
                  <label className="font-semibold text-gray-700 block mb-1">Số năm kinh nghiệm</label>
                  <input
                    type="number"
                    value={formData.experienceYears}
                    onChange={(e) => setFormData({ ...formData, experienceYears: Number(e.target.value) })}
                    placeholder="15"
                    className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                  />
                </div>
              </div>

              <div>
                <label className="font-semibold text-gray-700 block mb-1">Nơi công tác / Bệnh viện</label>
                <input
                  type="text"
                  value={formData.workplace}
                  onChange={(e) => setFormData({ ...formData, workplace: e.target.value })}
                  placeholder="Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn"
                  className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                />
              </div>

              <div>
                <label className="font-semibold text-gray-700 block mb-1">Địa chỉ phòng khám</label>
                <input
                  type="text"
                  value={formData.clinicAddress}
                  onChange={(e) => setFormData({ ...formData, clinicAddress: e.target.value })}
                  placeholder="182 Nguyễn Đình Chiểu, P. Võ Thị Sáu, Q.3, TP.HCM"
                  className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                />
              </div>

              <div>
                <label className="font-semibold text-gray-700 block mb-1">Giới thiệu tóm tắt</label>
                <textarea
                  rows={3}
                  value={formData.intro}
                  onChange={(e) => setFormData({ ...formData, intro: e.target.value })}
                  placeholder="Quá trình đào tạo, chuyên môn sâu, giải thưởng..."
                  className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                />
              </div>

              <label className="flex items-center gap-2 text-xs font-medium text-gray-700">
                <input
                  type="checkbox"
                  checked={formData.isFeaturedHome}
                  onChange={(e) => setFormData({ ...formData, isFeaturedHome: e.target.checked })}
                  className="rounded border-gray-300 text-primary focus:ring-primary"
                />
                Hiển thị bác sĩ trong mục nổi bật ở trang chủ
              </label>

              <div className="pt-3 border-t border-gray-100 flex justify-end gap-2">
                <Button
                  type="button"
                  variant="ghost"
                  size="sm"
                  onClick={() => setIsModalOpen(false)}
                  disabled={isSubmitting}
                >
                  Hủy bỏ
                </Button>
                <Button
                  type="submit"
                  size="sm"
                  isLoading={isSubmitting}
                  disabled={isSubmitting}
                  className="bg-[#1A73E8] text-white"
                >
                  {editingDoctor ? 'Lưu thay đổi' : 'Thêm bác sĩ'}
                </Button>
              </div>
            </form>
          </div>
        </div>
      )}
    </div>
  );
}
