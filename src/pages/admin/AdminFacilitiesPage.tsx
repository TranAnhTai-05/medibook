import { useState, useEffect } from 'react';
import { facilityService } from '../../services/api';
import { Facility, FacilityType } from '../../types';
import { Button } from '../../components/ui/Button';
import { FacilityMediaManager } from '../../components/admin/FacilityMediaManager';
import { HOSPITAL_COVERS, CLINIC_COVERS, buildFacilityGallery } from '../../data/images';
import { generateFacilityLogoSvg } from '../../lib/svgLogo';
import {
  Search, Plus, Edit2, Trash2, MapPin, Phone, Clock, Star, X, Camera, Building2
} from 'lucide-react';
import { ImageWithFallback } from '../../components/ui/ImageWithFallback';
import { useToast } from '../../context/ToastContext';

export default function AdminFacilitiesPage() {
  const [facilities, setFacilities] = useState<Facility[]>([]);
  const [loading, setLoading] = useState(true);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [activeType, setActiveType] = useState<string>('ALL');
  const [search, setSearch] = useState('');
  const { showToast } = useToast();

  // Modal create/edit
  const [isModalOpen, setIsModalOpen] = useState(false);
  const [editingFacility, setEditingFacility] = useState<Facility | null>(null);

  // Quick Media Modal
  const [quickMediaFacility, setQuickMediaFacility] = useState<Facility | null>(null);
  const [quickLogo, setQuickLogo] = useState('');
  const [quickCover, setQuickCover] = useState('');
  const [quickImages, setQuickImages] = useState<string[]>([]);

  const [formData, setFormData] = useState({
    name: '',
    type: 'HOSPITAL' as FacilityType,
    addressFull: '',
    phone: '1900 2805',
    workingHours: '07:00 - 16:30 (Thứ 2 - Thứ 6)',
    notice: '',
    logo: '',
    coverImage: '',
    images: [] as string[]
  });

  const loadData = async () => {
    setLoading(true);
    const res = await facilityService.getAll();
    setFacilities(res);
    setLoading(false);
  };

  useEffect(() => {
    loadData();

    const handleStorageUpdate = (e: Event) => {
      const customEvt = e as CustomEvent;
      if (customEvt.detail?.key === 'FACILITIES') {
        facilityService.getAll().then(res => setFacilities(res));
      }
    };
    window.addEventListener('medibook:storage_updated', handleStorageUpdate);
    return () => window.removeEventListener('medibook:storage_updated', handleStorageUpdate);
  }, []);

  // Khóa cuộn trang nền khi mở bất kỳ modal nào để chống giật trang
  useEffect(() => {
    if (isModalOpen || quickMediaFacility) {
      const originalOverflow = document.body.style.overflow;
      document.body.style.overflow = 'hidden';
      return () => {
        document.body.style.overflow = originalOverflow;
      };
    }
  }, [isModalOpen, quickMediaFacility]);

  const filtered = facilities.filter(f => {
    const matchType = activeType === 'ALL' || f.type === activeType;
    const matchSearch = f.name.toLowerCase().includes(search.toLowerCase()) ||
                        (f.address?.full || '').toLowerCase().includes(search.toLowerCase());
    return matchType && matchSearch;
  });

  const handleOpenAdd = () => {
    setEditingFacility(null);
    const defaultCover = HOSPITAL_COVERS[0];
    setFormData({
      name: '',
      type: 'HOSPITAL',
      addressFull: '',
      phone: '1900 2805',
      workingHours: '07:00 - 16:30 (Thứ 2 - Thứ 6)',
      notice: '',
      logo: generateFacilityLogoSvg('Cơ sở mới', Math.floor(Math.random() * 10)),
      coverImage: defaultCover,
      images: buildFacilityGallery(defaultCover, 0)
    });
    setIsModalOpen(true);
  };

  const handleOpenEdit = (fac: Facility) => {
    setEditingFacility(fac);
    setFormData({
      name: fac.name,
      type: fac.type,
      addressFull: fac.address?.full || '',
      phone: fac.hotlines?.[0]?.number || '1900 2805',
      workingHours: fac.workingHours?.[0]?.time || '07:00 - 16:30',
      notice: fac.noticeModalContent || '',
      logo: fac.logo || '',
      coverImage: fac.coverImage || (fac.type === 'HOSPITAL' ? HOSPITAL_COVERS[0] : CLINIC_COVERS[0]),
      images: fac.images && fac.images.length > 0 ? fac.images : buildFacilityGallery(fac.coverImage, 0)
    });
    setIsModalOpen(true);
  };

  const handleSave = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!formData.name.trim()) {
      showToast('error', 'Vui lòng nhập tên cơ sở y tế');
      return;
    }

    try {
      setIsSubmitting(true);
      if (editingFacility) {
        const updated = await facilityService.update(editingFacility.id, {
          name: formData.name,
          type: formData.type,
          logo: formData.logo,
          coverImage: formData.coverImage,
          images: formData.images,
          address: {
            ...editingFacility.address,
            full: formData.addressFull,
          },
          hotlines: [{ label: 'Tổng đài', number: formData.phone }],
          workingHours: [{ label: 'Giờ khám bệnh', time: formData.workingHours }],
          noticeModalContent: formData.notice,
        });
        if (updated) {
          setFacilities(prev => prev.map(f => f.id === updated.id ? updated : f));
          showToast('success', `Đã cập nhật ${formData.name}`);
        }
      } else {
        const created = await facilityService.create({
          name: formData.name,
          slug: formData.name.toLowerCase().replace(/\s+/g, '-'),
          type: formData.type,
          slogan: 'Chăm sóc tận tâm - Nâng tầm sức khỏe',
          logo: formData.logo,
          coverImage: formData.coverImage,
          images: formData.images,
          address: {
            full: formData.addressFull,
            province: 'TP. Hồ Chí Minh',
            district: 'Quận 1',
            ward: 'Phường Bến Nghé',
            coordinates: { lat: 10.7769, lng: 106.7009 }
          },
          hotlines: [{ label: 'Tổng đài', number: formData.phone }],
          workingHours: [{ label: 'Giờ khám bệnh', time: formData.workingHours }],
          specialtyIds: ['tim-mach', 'tieu-hoa', 'nhi-khoa'],
          services: [
            { id: 'srv-1', name: 'Khám chuyên khoa', category: 'Khám bệnh', price: 250000, durationMinutes: 20, bhyt: true }
          ],
          intro: 'Cơ sở y tế uy tín với đội ngũ chuyên gia giàu kinh nghiệm.',
          isFeaturedHome: false,
          rating: 5.0,
          reviewCount: 0,
          noticeModalContent: formData.notice,
        });
        setFacilities(prev => [created, ...prev]);
        showToast('success', `Đã thêm cơ sở y tế ${formData.name}`);
      }
      setIsModalOpen(false);
    } catch (err: any) {
      console.error(err);
      if (err.name === 'QuotaExceededError' || err.message?.includes('Bộ nhớ')) {
        showToast('error', 'Bộ nhớ trình duyệt đã đầy, hãy dùng link ảnh thay vì tải ảnh nặng.');
      } else {
        showToast('error', 'Đã xảy ra lỗi khi lưu thông tin cơ sở y tế.');
      }
    } finally {
      setIsSubmitting(false);
    }
  };

  const handleSaveQuickMedia = async () => {
    if (!quickMediaFacility) return;
    try {
      setIsSubmitting(true);
      const updated = await facilityService.update(quickMediaFacility.id, {
        logo: quickLogo,
        coverImage: quickCover,
        images: quickImages
      });
      if (updated) {
        setFacilities(prev => prev.map(f => f.id === updated.id ? updated : f));
        showToast('success', 'Đã cập nhật hình ảnh cơ sở y tế');
      }
      setQuickMediaFacility(null);
    } catch (err: any) {
      console.error(err);
      if (err.name === 'QuotaExceededError' || err.message?.includes('Bộ nhớ')) {
        showToast('error', 'Bộ nhớ trình duyệt đã đầy, hãy dùng link ảnh thay vì tải ảnh nặng.');
      } else {
        showToast('error', 'Không thể cập nhật hình ảnh');
      }
    } finally {
      setIsSubmitting(false);
    }
  };

  const handleDelete = async (id: string, name: string) => {
    if (!confirm(`Bạn có chắc muốn xóa cơ sở y tế ${name}?`)) return;
    await facilityService.delete(id);
    setFacilities(prev => prev.filter(d => d.id !== id));
    showToast('success', `Đã xóa cơ sở y tế ${name}`);
  };

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">Quản lý Cơ sở Y tế</h1>
          <p className="text-xs text-gray-500 mt-1">Danh sách bệnh viện, phòng khám, trung tâm tiêm chủng và ảnh hiển thị</p>
        </div>
        <Button onClick={handleOpenAdd} className="flex items-center gap-1.5 self-start sm:self-auto bg-[#1A73E8] text-white">
          <Plus className="w-4 h-4" /> Thêm Cơ sở
        </Button>
      </div>

      {/* Filter Tabs */}
      <div className="flex flex-wrap items-center justify-between gap-3 bg-white p-4 rounded-xl border border-gray-100 shadow-xs">
        <div className="flex gap-2">
          {[
            { id: 'ALL', label: 'Tất cả' },
            { id: 'HOSPITAL', label: 'Bệnh viện' },
            { id: 'CLINIC', label: 'Phòng khám' },
            { id: 'VACCINATION', label: 'Tiêm chủng' },
          ].map(tab => (
            <button
              key={tab.id}
              onClick={() => setActiveType(tab.id)}
              className={`px-3 py-1.5 rounded-lg text-xs font-semibold transition-colors cursor-pointer ${
                activeType === tab.id
                  ? 'bg-primary text-white'
                  : 'bg-gray-50 text-gray-600 hover:bg-gray-100'
              }`}
            >
              {tab.label}
            </button>
          ))}
        </div>
        <div className="relative min-w-[240px]">
          <Search className="w-4 h-4 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
          <input
            type="text"
            placeholder="Tìm theo tên hoặc địa chỉ..."
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            className="w-full pl-9 pr-4 py-1.5 bg-gray-50 border border-gray-200 rounded-lg text-xs focus:outline-hidden focus:ring-2 focus:ring-primary/20"
          />
        </div>
      </div>

      {/* Grid list of facilities */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
        {loading ? (
          <div className="col-span-full py-12 text-center text-gray-400 text-xs">Đang tải danh sách cơ sở y tế...</div>
        ) : filtered.length === 0 ? (
          <div className="col-span-full py-12 text-center text-gray-400 text-xs">Không tìm thấy cơ sở y tế nào</div>
        ) : (
          filtered.map((fac) => (
            <div
              key={fac.id}
              className="bg-white rounded-2xl border border-gray-100 shadow-xs overflow-hidden flex flex-col justify-between hover:shadow-md transition-shadow group"
            >
              <div>
                {/* Cover Image & Logo Overlap */}
                <div className="relative h-44 bg-gray-100 overflow-hidden">
                  <ImageWithFallback
                    src={fac.coverImage}
                    alt={fac.name}
                    fallbackType="facility"
                    fallbackText={fac.name}
                    className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500"
                  />
                  <div className="absolute inset-0 bg-gradient-to-t from-black/60 via-transparent to-transparent pointer-events-none" />

                  {/* Logo Overlap */}
                  <div className="absolute bottom-2.5 left-3 w-12 h-12 rounded-xl bg-white p-1 shadow-md border border-slate-200 flex items-center justify-center overflow-hidden">
                    {fac.logo && fac.logo.trim() ? (
                      <img src={fac.logo} alt="Logo" className="w-full h-full object-contain" />
                    ) : (
                      <Building2 className="w-6 h-6 text-[#1A73E8]" />
                    )}
                  </div>

                  {/* Badges */}
                  <div className="absolute top-3 left-3">
                    <span className="px-2.5 py-1 rounded-full text-[10px] font-bold tracking-wide uppercase bg-black/60 text-white backdrop-blur-xs">
                      {fac.type === 'HOSPITAL' ? 'Bệnh viện' : fac.type === 'CLINIC' ? 'Phòng khám' : 'Tiêm chủng'}
                    </span>
                  </div>
                  <div className="absolute top-3 right-3 bg-white/95 px-2 py-0.5 rounded-md text-xs font-bold text-gray-800 flex items-center gap-1 shadow-xs border border-amber-100">
                    <Star className="w-3 h-3 fill-amber-400 text-amber-400" />
                    <span>{fac.rating?.toFixed(1) || '4.9'}</span>
                  </div>
                </div>

                <div className="p-4 space-y-2">
                  <h3 className="font-bold text-gray-900 text-sm line-clamp-1 group-hover:text-primary transition-colors">{fac.name}</h3>
                  <div className="flex items-start gap-1.5 text-xs text-gray-500">
                    <MapPin className="w-3.5 h-3.5 shrink-0 mt-0.5 text-gray-400" />
                    <span className="line-clamp-2">{fac.address?.full}</span>
                  </div>
                  <div className="flex items-center gap-1.5 text-xs text-gray-500">
                    <Clock className="w-3.5 h-3.5 shrink-0 text-gray-400" />
                    <span>{fac.workingHours?.[0]?.time || '07:00 - 16:30'}</span>
                  </div>
                  <div className="flex items-center gap-1.5 text-xs text-gray-500">
                    <Phone className="w-3.5 h-3.5 shrink-0 text-gray-400" />
                    <span>Hotline: {fac.hotlines?.[0]?.number || '1900 2805'}</span>
                  </div>
                </div>
              </div>

              <div className="p-4 pt-2 border-t border-gray-100 flex items-center justify-between bg-slate-50/50">
                <span className="text-xs text-primary font-semibold">
                  {fac.images?.length || 6} ảnh thư viện
                </span>
                <div className="flex items-center gap-1">
                  {/* Nút thao tác nhanh đổi ảnh & logo */}
                  <button
                    onClick={() => {
                      setQuickMediaFacility(fac);
                      setQuickLogo(fac.logo || '');
                      setQuickCover(fac.coverImage || '');
                      setQuickImages(fac.images || []);
                    }}
                    className="p-1.5 rounded-lg text-slate-500 hover:text-primary hover:bg-white transition-colors"
                    title="Đổi ảnh bìa, logo & gallery"
                  >
                    <Camera className="w-4 h-4" />
                  </button>
                  <button
                    onClick={() => handleOpenEdit(fac)}
                    className="p-1.5 rounded-lg text-gray-400 hover:text-primary hover:bg-white transition-colors"
                    title="Chỉnh sửa thông tin"
                  >
                    <Edit2 className="w-4 h-4" />
                  </button>
                  <button
                    onClick={() => handleDelete(fac.id, fac.name)}
                    className="p-1.5 rounded-lg text-gray-400 hover:text-red-600 hover:bg-white transition-colors"
                    title="Xóa"
                  >
                    <Trash2 className="w-4 h-4" />
                  </button>
                </div>
              </div>
            </div>
          ))
        )}
      </div>

      {/* Quick Media Manager Modal */}
      {quickMediaFacility && (
        <div className="fixed inset-0 z-50 bg-black/60 backdrop-blur-2xs flex items-center justify-center p-4 overscroll-contain">
          <div className="bg-white rounded-2xl max-w-2xl w-full p-6 shadow-2xl border border-slate-200 animate-in fade-in duration-150 max-h-[92vh] overflow-y-auto overscroll-contain">
            <div className="flex items-center justify-between pb-3 border-b border-slate-100 mb-4">
              <div>
                <h3 className="font-bold text-gray-900 text-base">Quản lý Hình ảnh Cơ sở Y tế</h3>
                <p className="text-xs text-slate-500">{quickMediaFacility.name}</p>
              </div>
              <button
                type="button"
                onClick={() => setQuickMediaFacility(null)}
                className="text-gray-400 hover:text-gray-600 p-1 rounded-lg cursor-pointer"
              >
                <X className="w-5 h-5" />
              </button>
            </div>

            <FacilityMediaManager
              logo={quickLogo}
              coverImage={quickCover}
              images={quickImages}
              facilityName={quickMediaFacility.name}
              facilityType={quickMediaFacility.type}
              onLogoChange={(l) => setQuickLogo(l)}
              onCoverChange={(c) => setQuickCover(c)}
              onImagesChange={(imgs) => setQuickImages(imgs)}
            />

            <div className="pt-3 border-t border-slate-100 flex items-center justify-end gap-2.5">
              <Button
                type="button"
                variant="outline"
                size="sm"
                onClick={() => setQuickMediaFacility(null)}
                disabled={isSubmitting}
              >
                Hủy bỏ
              </Button>
              <Button
                type="button"
                size="sm"
                onClick={handleSaveQuickMedia}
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

      {/* Modal Add / Edit Facility */}
      {isModalOpen && (
        <div className="fixed inset-0 z-50 bg-black/50 backdrop-blur-2xs flex items-center justify-center p-4 overscroll-contain">
          <div className="bg-white rounded-2xl max-w-3xl w-full p-6 shadow-2xl max-h-[92vh] overflow-y-auto overscroll-contain border border-slate-200">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100 mb-4">
              <div>
                <h3 className="font-bold text-gray-900 text-base">
                  {editingFacility ? 'Chỉnh sửa Cơ sở Y tế' : 'Thêm mới Cơ sở Y tế'}
                </h3>
                <p className="text-xs text-slate-500">Cập nhật thông tin địa chỉ, dịch vụ và bộ sưu tập ảnh</p>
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
              {/* KHỐI QUẢN LÝ HÌNH ẢNH CƠ SỞ (COVER 2:1, LOGO 1:1, GALLERY) */}
              <FacilityMediaManager
                logo={formData.logo}
                coverImage={formData.coverImage}
                images={formData.images}
                facilityName={formData.name}
                facilityType={formData.type}
                onLogoChange={(newLogo) => setFormData(prev => ({ ...prev, logo: newLogo }))}
                onCoverChange={(newCover) => setFormData(prev => ({ ...prev, coverImage: newCover }))}
                onImagesChange={(newImgs) => setFormData(prev => ({ ...prev, images: newImgs }))}
              />

              <div className="grid grid-cols-3 gap-3">
                <div>
                  <label className="font-semibold text-gray-700 block mb-1">Loại hình cơ sở</label>
                  <select
                    value={formData.type}
                    onChange={(e) => setFormData({ ...formData, type: e.target.value as any })}
                    className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                  >
                    <option value="HOSPITAL">Bệnh viện</option>
                    <option value="CLINIC">Phòng khám</option>
                    <option value="VACCINATION">Trung tâm Tiêm chủng</option>
                  </select>
                </div>
                <div className="col-span-2">
                  <label className="font-semibold text-gray-700 block mb-1">Tên cơ sở y tế</label>
                  <input
                    type="text"
                    required
                    value={formData.name}
                    onChange={(e) => setFormData({ ...formData, name: e.target.value })}
                    placeholder="Bệnh viện Đa khoa Quốc tế An Khang"
                    className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                  />
                </div>
              </div>

              <div>
                <label className="font-semibold text-gray-700 block mb-1">Địa chỉ đầy đủ</label>
                <input
                  type="text"
                  required
                  value={formData.addressFull}
                  onChange={(e) => setFormData({ ...formData, addressFull: e.target.value })}
                  placeholder="Số 48 Phổ Quang, Phường 2, Quận Tân Bình, TP.HCM"
                  className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                />
              </div>

              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label className="font-semibold text-gray-700 block mb-1">Hotline tiếp nhận</label>
                  <input
                    type="text"
                    value={formData.phone}
                    onChange={(e) => setFormData({ ...formData, phone: e.target.value })}
                    className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                  />
                </div>
                <div>
                  <label className="font-semibold text-gray-700 block mb-1">Khung giờ hoạt động</label>
                  <input
                    type="text"
                    value={formData.workingHours}
                    onChange={(e) => setFormData({ ...formData, workingHours: e.target.value })}
                    className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                  />
                </div>
              </div>

              <div>
                <label className="font-semibold text-gray-700 block mb-1">Lưu ý quan trọng cho người bệnh (popup khi đặt)</label>
                <textarea
                  rows={3}
                  value={formData.notice}
                  onChange={(e) => setFormData({ ...formData, notice: e.target.value })}
                  placeholder="Vui lòng mang theo CMND/CCCD và thẻ BHYT bản chính..."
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
                  {editingFacility ? 'Lưu thay đổi' : 'Thêm cơ sở'}
                </Button>
              </div>
            </form>
          </div>
        </div>
      )}
    </div>
  );
}
