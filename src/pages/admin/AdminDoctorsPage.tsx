import { useState, useEffect } from 'react';
import { doctorService, facilityService, specialtyService } from '../../services/api';
import { Doctor, Facility, Specialty } from '../../types';
import { Button } from '../../components/ui/Button';
import { DoctorAvatar } from '../../components/ui/DoctorAvatar';
import { DoctorAvatarUploader } from '../../components/admin/DoctorAvatarUploader';
import { DOCTOR_PHOTOS_MALE } from '../../data/images';
import {
  Search, Plus, Edit2, Trash2, CheckCircle2, Star, X, Camera
} from 'lucide-react';
import { useToast } from '../../context/ToastContext';

export default function AdminDoctorsPage() {
  const [doctors, setDoctors] = useState<Doctor[]>([]);
  const [facilities, setFacilities] = useState<Facility[]>([]);
  const [specialties, setSpecialties] = useState<Specialty[]>([]);
  const [loading, setLoading] = useState(true);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const { showToast } = useToast();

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

  // Form State
  const [formData, setFormData] = useState({
    title: 'ThS. BS' as Doctor['title'],
    fullName: '',
    avatar: DOCTOR_PHOTOS_MALE[0],
    specialtyId: '',
    facilityId: '',
    workplace: 'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn',
    clinicAddress: '182 Nguyễn Đình Chiểu, P. Võ Thị Sáu, Q.3, TP.HCM',
    price: 300000,
    experienceYears: 10,
    intro: '',
  });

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
      if (customEvt.detail?.key === 'DOCTORS') {
        doctorService.getAll().then(docs => setDoctors(docs));
      }
    };
    window.addEventListener('medibook:storage_updated', handleStorageUpdate);
    return () => window.removeEventListener('medibook:storage_updated', handleStorageUpdate);
  }, []);

  const filtered = doctors.filter(doc => {
    const matchSearch = doc.fullName.toLowerCase().includes(search.toLowerCase()) ||
                        doc.title.toLowerCase().includes(search.toLowerCase()) ||
                        doc.workplace.toLowerCase().includes(search.toLowerCase());
    const matchFacility = facilityFilter === 'ALL' || doc.facilityId === facilityFilter;
    const matchSpecialty = specialtyFilter === 'ALL' || doc.specialtyIds?.includes(specialtyFilter);
    return matchSearch && matchFacility && matchSpecialty;
  });

  const handleOpenAdd = () => {
    setEditingDoctor(null);
    setFormData({
      title: 'ThS. BS',
      fullName: '',
      avatar: DOCTOR_PHOTOS_MALE[0],
      specialtyId: specialties[0]?.id || 'tim-mach',
      facilityId: facilities[0]?.id || 'bv-medicare-saigon',
      workplace: facilities[0]?.name || 'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn',
      clinicAddress: facilities[0]?.address?.full || '182 Nguyễn Đình Chiểu, P. Võ Thị Sáu, Q.3, TP.HCM',
      price: 300000,
      experienceYears: 10,
      intro: '',
    });
    setIsModalOpen(true);
  };

  const handleOpenEdit = (doc: Doctor) => {
    setEditingDoctor(doc);
    setFormData({
      title: doc.title,
      fullName: doc.fullName,
      avatar: doc.avatar || '',
      specialtyId: doc.specialtyIds?.[0] || '',
      facilityId: doc.facilityId || '',
      workplace: doc.workplace,
      clinicAddress: doc.clinicAddress,
      price: doc.price,
      experienceYears: doc.experienceYears,
      intro: doc.intro || '',
    });
    setIsModalOpen(true);
  };

  const handleSave = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!formData.fullName.trim()) {
      showToast('error', 'Vui lòng nhập họ tên bác sĩ');
      return;
    }

    try {
      setIsSubmitting(true);
      if (editingDoctor) {
        const updated = await doctorService.update(editingDoctor.id, {
          title: formData.title,
          fullName: formData.fullName,
          avatar: formData.avatar,
          price: Number(formData.price),
          experienceYears: Number(formData.experienceYears),
          workplace: formData.workplace,
          clinicAddress: formData.clinicAddress,
          intro: formData.intro,
        });
        if (updated) {
          setDoctors(prev => prev.map(d => d.id === updated.id ? updated : d));
          showToast('success', `Đã cập nhật thông tin bác sĩ ${formData.fullName}`);
        }
      } else {
        const created = await doctorService.create({
          title: formData.title,
          fullName: formData.fullName,
          slug: formData.fullName.toLowerCase().replace(/\s+/g, '-'),
          avatar: formData.avatar || DOCTOR_PHOTOS_MALE[0],
          gender: 'NAM',
          specialtyIds: [formData.specialtyId || 'tim-mach'],
          facilityId: formData.facilityId || 'bv-medicare-saigon',
          workplace: formData.workplace,
          clinicAddress: formData.clinicAddress,
          experienceYears: Number(formData.experienceYears),
          position: 'Bác sĩ điều trị',
          diseasesTreated: ['Khám sức khỏe tổng quát', 'Nội khoa'],
          price: Number(formData.price),
          isVerified: true,
          isFeaturedHome: false,
          isOnlineConsultAvailable: true,
          isOnlineNow: false,
          status: 'ACTIVE',
          intro: formData.intro,
          rating: 5.0,
          reviewCount: 0,
          consultationsCount: 0,
          training: [{ year: '2015', title: 'Bác sĩ Đa khoa', institution: 'Đại học Y Dược TP.HCM' }],
          experience: [{ period: '2015 - Nay', role: 'Bác sĩ chuyên khoa', workplace: formData.workplace }],
          awards: []
        });
        setDoctors(prev => [created, ...prev]);
        showToast('success', `Đã thêm mới bác sĩ ${formData.fullName}`);
      }
      setIsModalOpen(false);
    } catch (err: any) {
      console.error(err);
      if (err.name === 'QuotaExceededError' || err.message?.includes('Bộ nhớ')) {
        showToast('error', 'Bộ nhớ trình duyệt đã đầy, hãy dùng link ảnh thay vì tải ảnh nặng.');
      } else {
        showToast('error', 'Đã xảy ra lỗi khi lưu thông tin bác sĩ.');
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

  const handleDelete = async (id: string, name: string) => {
    if (!confirm(`Bạn có chắc muốn xóa bác sĩ ${name}?`)) return;
    await doctorService.delete(id);
    setDoctors(prev => prev.filter(d => d.id !== id));
    showToast('success', `Đã xóa bác sĩ ${name}`);
  };

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">Quản lý Bác sĩ</h1>
          <p className="text-xs text-gray-500 mt-1">Danh sách bác sĩ, chuyên khoa, lịch khám và cập nhật ảnh hồ sơ</p>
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
              <tr className="bg-gray-50 border-b border-gray-100 text-gray-500 font-semibold">
                <th className="px-4 py-3">Bác sĩ</th>
                <th className="px-4 py-3">Chuyên khoa</th>
                <th className="px-4 py-3">Nơi công tác</th>
                <th className="px-4 py-3">Giá khám</th>
                <th className="px-4 py-3">Đánh giá</th>
                <th className="px-4 py-3">Trạng thái</th>
                <th className="px-4 py-3 text-right">Thao tác</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-gray-100">
              {loading ? (
                <tr>
                  <td colSpan={7} className="text-center py-10 text-gray-400">Đang tải danh sách bác sĩ...</td>
                </tr>
              ) : filtered.length === 0 ? (
                <tr>
                  <td colSpan={7} className="text-center py-10 text-gray-400">Không tìm thấy bác sĩ nào</td>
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
                      <td className="px-4 py-3.5 font-bold text-gray-900">
                        {doc.price?.toLocaleString('vi-VN')} đ
                      </td>
                      <td className="px-4 py-3.5">
                        <div className="flex items-center gap-1 font-semibold text-gray-800">
                          <Star className="w-3.5 h-3.5 fill-amber-400 text-amber-400" />
                          <span>{doc.rating?.toFixed(1) || '5.0'}</span>
                          <span className="text-gray-400 text-[10px]">({doc.reviewCount || 0})</span>
                        </div>
                      </td>
                      <td className="px-4 py-3.5">
                        <span className="inline-flex items-center gap-1 text-[11px] font-semibold text-emerald-600 bg-emerald-50 px-2 py-0.5 rounded-full">
                          <CheckCircle2 className="w-3 h-3" /> Đã duyệt
                        </span>
                      </td>
                      <td className="px-4 py-3.5 text-right space-x-1">
                        {/* Thao tác nhanh Đổi ảnh đại diện */}
                        <button
                          onClick={() => {
                            setQuickPhotoDoctor(doc);
                            setQuickPhotoAvatar(doc.avatar || '');
                          }}
                          className="p-1.5 rounded-lg text-slate-500 hover:text-[#1A73E8] hover:bg-blue-50 transition-colors"
                          title="Đổi ảnh đại diện nhanh"
                        >
                          <Camera className="w-4 h-4" />
                        </button>
                        <button
                          onClick={() => handleOpenEdit(doc)}
                          className="p-1.5 rounded-lg text-gray-400 hover:text-primary hover:bg-gray-100"
                          title="Chỉnh sửa thông tin"
                        >
                          <Edit2 className="w-4 h-4" />
                        </button>
                        <button
                          onClick={() => handleDelete(doc.id, doc.fullName)}
                          className="p-1.5 rounded-lg text-gray-400 hover:text-red-600 hover:bg-red-50"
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

      {/* Quick Change Avatar Modal */}
      {quickPhotoDoctor && (
        <div className="fixed inset-0 z-50 bg-black/60 backdrop-blur-2xs flex items-center justify-center p-4">
          <div className="bg-white rounded-2xl max-w-xl w-full p-6 shadow-2xl border border-slate-200 animate-in fade-in duration-150">
            <div className="flex items-center justify-between pb-3 border-b border-slate-100 mb-4">
              <div>
                <h3 className="font-bold text-gray-900 text-base">Đổi ảnh đại diện</h3>
                <p className="text-xs text-slate-500">
                  {quickPhotoDoctor.title} {quickPhotoDoctor.fullName} · {quickPhotoDoctor.workplace}
                </p>
              </div>
              <button
                onClick={() => setQuickPhotoDoctor(null)}
                className="text-gray-400 hover:text-gray-600 p-1 rounded-lg"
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
        <div className="fixed inset-0 z-50 bg-black/50 backdrop-blur-2xs flex items-center justify-center p-4">
          <div className="bg-white rounded-2xl max-w-2xl w-full p-6 shadow-2xl max-h-[92vh] overflow-y-auto border border-slate-200">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100 mb-4">
              <div>
                <h3 className="font-bold text-gray-900 text-base">
                  {editingDoctor ? 'Chỉnh sửa thông tin Bác sĩ' : 'Thêm mới Bác sĩ'}
                </h3>
                <p className="text-xs text-slate-500">Cập nhật hồ sơ chuyên môn và ảnh đại diện hiển thị</p>
              </div>
              <button onClick={() => setIsModalOpen(false)} className="text-gray-400 hover:text-gray-600 p-1">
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
                    onChange={(e) => {
                      const fac = facilities.find(f => f.id === e.target.value);
                      setFormData({
                        ...formData,
                        facilityId: e.target.value,
                        workplace: fac?.name || formData.workplace,
                        clinicAddress: fac?.address?.full || formData.clinicAddress
                      });
                    }}
                    className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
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
