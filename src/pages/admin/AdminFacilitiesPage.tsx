import { useState, useEffect, useMemo } from 'react';
import { facilityService, specialtyService } from '../../services/api';
import { Facility, FacilityType, Specialty } from '../../types';
import { Button } from '../../components/ui/Button';
import { Pagination } from '../../components/ui/Pagination';
import { FacilityMediaManager } from '../../components/admin/FacilityMediaManager';
import { HOSPITAL_COVERS, CLINIC_COVERS, buildFacilityGallery } from '../../data/images';
import { generateFacilityLogoSvg } from '../../lib/svgLogo';
import {
  Search, Plus, Edit2, Trash2, MapPin, Phone, Clock, Star, X, Camera, Building2
} from 'lucide-react';
import { ImageWithFallback } from '../../components/ui/ImageWithFallback';
import { useToast } from '../../context/ToastContext';

const PROVINCE_COORDS: Record<string, { lat: number; lng: number }> = {
  'TP. Hồ Chí Minh': { lat: 10.7769, lng: 106.7009 },
  'Hà Nội': { lat: 21.0285, lng: 105.8542 },
  'Đà Nẵng': { lat: 16.0544, lng: 108.2022 },
  'Bình Dương': { lat: 10.9804, lng: 106.6519 },
  'Đắk Lắk': { lat: 12.6667, lng: 108.0378 }
};

const DEFAULT_PROVINCES = Object.keys(PROVINCE_COORDS);

function slugifyVi(input: string): string {
  return input
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/đ/g, 'd')
    .replace(/Đ/g, 'd')
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '');
}

export default function AdminFacilitiesPage() {
  const [facilities, setFacilities] = useState<Facility[]>([]);
  const [specialties, setSpecialties] = useState<Specialty[]>([]);
  const [loading, setLoading] = useState(true);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [activeType, setActiveType] = useState<string>('ALL');
  const [provinceFilter, setProvinceFilter] = useState<string>('ALL');
  const [specialtyFilter, setSpecialtyFilter] = useState<string>('ALL');
  const [search, setSearch] = useState('');
  const [currentPage, setCurrentPage] = useState(1);
  const itemsPerPage = 12;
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
    province: 'TP. Hồ Chí Minh',
    district: 'Quận 1',
    addressFull: '',
    slogan: 'Chăm sóc tận tâm - Nâng tầm sức khỏe',
    intro: 'Cơ sở y tế uy tín với trang thiết bị hiện đại và đội ngũ chuyên gia giàu kinh nghiệm.',
    phone: '1900 2805',
    workingHours: '07:00 - 16:30 (Thứ 2 - Thứ 6)',
    notice: '',
    isFeaturedHome: false,
    specialtyIds: ['tim-mach', 'tieu-hoa', 'nhi-khoa'] as string[],
    logo: '',
    coverImage: '',
    images: [] as string[]
  });

  const loadData = async () => {
    setLoading(true);
    const [facRes, specRes] = await Promise.all([
      facilityService.getAll(),
      specialtyService.getAll()
    ]);
    setFacilities(facRes);
    setSpecialties(specRes);
    setLoading(false);
  };

  useEffect(() => {
    loadData();

    const handleStorageUpdate = (e: Event) => {
      const customEvt = e as CustomEvent;
      if (customEvt.detail?.key === 'FACILITIES') {
        facilityService.getAll().then((res) => setFacilities(res));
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

  const provinceOptions = useMemo(() => {
    const set = new Set<string>(DEFAULT_PROVINCES);
    facilities.forEach((f) => {
      if (f.address?.province) set.add(f.address.province);
    });
    return Array.from(set);
  }, [facilities]);

  const typeCounts = useMemo(() => ({
    ALL: facilities.length,
    HOSPITAL: facilities.filter((f) => f.type === 'HOSPITAL').length,
    CLINIC: facilities.filter((f) => f.type === 'CLINIC').length,
    VACCINATION: facilities.filter((f) => f.type === 'VACCINATION').length
  }), [facilities]);

  const filtered = useMemo(() => {
    const q = search.trim().toLowerCase();
    return facilities.filter((f) => {
      const matchType = activeType === 'ALL' || f.type === activeType;
      const matchProv = provinceFilter === 'ALL' || f.address?.province === provinceFilter;
      const matchSpec = specialtyFilter === 'ALL' || f.specialtyIds?.includes(specialtyFilter);
      const matchSearch =
        !q ||
        f.name.toLowerCase().includes(q) ||
        (f.address?.full || '').toLowerCase().includes(q) ||
        (f.address?.province || '').toLowerCase().includes(q);
      return matchType && matchProv && matchSpec && matchSearch;
    });
  }, [facilities, activeType, provinceFilter, specialtyFilter, search]);

  useEffect(() => {
    setCurrentPage(1);
  }, [activeType, provinceFilter, specialtyFilter, search]);

  const totalPages = Math.max(1, Math.ceil(filtered.length / itemsPerPage));
  const safePage = Math.min(currentPage, totalPages);
  const paginatedFacilities = filtered.slice((safePage - 1) * itemsPerPage, safePage * itemsPerPage);

  const handleOpenAdd = () => {
    setEditingFacility(null);
    const defaultCover = HOSPITAL_COVERS[0];
    setFormData({
      name: '',
      type: 'HOSPITAL',
      province: 'TP. Hồ Chí Minh',
      district: 'Quận 1',
      addressFull: '',
      slogan: 'Chăm sóc tận tâm - Nâng tầm sức khỏe',
      intro: 'Cơ sở y tế uy tín với trang thiết bị hiện đại và đội ngũ chuyên gia giàu kinh nghiệm.',
      phone: '1900 2805',
      workingHours: '07:00 - 16:30 (Thứ 2 - Thứ 6)',
      notice: '',
      isFeaturedHome: false,
      specialtyIds: ['noi-tong-quat', 'tim-mach', 'nhi-khoa'],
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
      province: fac.address?.province || 'TP. Hồ Chí Minh',
      district: fac.address?.district || 'Quận 1',
      addressFull: fac.address?.full || '',
      slogan: fac.slogan || 'Chăm sóc tận tâm - Nâng tầm sức khỏe',
      intro: fac.intro || '',
      phone: fac.hotlines?.[0]?.number || '1900 2805',
      workingHours: fac.workingHours?.[0]?.time || '07:00 - 16:30',
      notice: fac.noticeModalContent || '',
      isFeaturedHome: Boolean(fac.isFeaturedHome),
      specialtyIds: Array.isArray(fac.specialtyIds) ? fac.specialtyIds : [],
      logo: fac.logo || '',
      coverImage: fac.coverImage || (fac.type === 'HOSPITAL' ? HOSPITAL_COVERS[0] : CLINIC_COVERS[0]),
      images: fac.images && fac.images.length > 0 ? fac.images : buildFacilityGallery(fac.coverImage, 0)
    });
    setIsModalOpen(true);
  };

  const toggleSpecialty = (specId: string) => {
    setFormData((prev) => {
      const exists = prev.specialtyIds.includes(specId);
      return {
        ...prev,
        specialtyIds: exists
          ? prev.specialtyIds.filter((id) => id !== specId)
          : [...prev.specialtyIds, specId]
      };
    });
  };

  const handleSave = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!formData.name.trim()) {
      showToast('error', 'Vui lòng nhập tên cơ sở y tế');
      return;
    }

    const coords = PROVINCE_COORDS[formData.province] || { lat: 10.7769, lng: 106.7009 };

    try {
      setIsSubmitting(true);
      if (editingFacility) {
        const updated = await facilityService.update(editingFacility.id, {
          name: formData.name.trim(),
          type: formData.type,
          slogan: formData.slogan.trim(),
          intro: formData.intro.trim(),
          isFeaturedHome: formData.isFeaturedHome,
          specialtyIds: formData.specialtyIds,
          logo: formData.logo,
          coverImage: formData.coverImage,
          images: formData.images,
          address: {
            ...editingFacility.address,
            full: formData.addressFull.trim(),
            province: formData.province,
            district: formData.district.trim() || editingFacility.address?.district || '',
            ward: editingFacility.address?.ward || '',
            coordinates:
              editingFacility.address?.province === formData.province && editingFacility.address?.coordinates
                ? editingFacility.address.coordinates
                : coords
          },
          hotlines: [{ label: 'Tổng đài', number: formData.phone.trim() }],
          workingHours: [{ label: 'Giờ khám bệnh', time: formData.workingHours.trim() }],
          noticeModalContent: formData.notice
        });
        if (updated) {
          setFacilities((prev) => prev.map((f) => (f.id === updated.id ? updated : f)));
          showToast('success', `Đã cập nhật ${formData.name}`);
        }
      } else {
        const cleanSlug = slugifyVi(formData.name) || `co-so-${Date.now().toString(36)}`;
        const created = await facilityService.create({
          name: formData.name.trim(),
          slug: cleanSlug,
          type: formData.type,
          slogan: formData.slogan.trim() || 'Chăm sóc tận tâm - Nâng tầm sức khỏe',
          logo: formData.logo,
          coverImage: formData.coverImage,
          images: formData.images,
          address: {
            full: formData.addressFull.trim(),
            province: formData.province,
            district: formData.district.trim() || 'Trung tâm',
            ward: '',
            coordinates: coords
          },
          hotlines: [{ label: 'Tổng đài', number: formData.phone.trim() }],
          workingHours: [{ label: 'Giờ khám bệnh', time: formData.workingHours.trim() }],
          specialtyIds: formData.specialtyIds.length > 0 ? formData.specialtyIds : ['noi-tong-quat'],
          services: [
            { id: `srv-new-${Date.now()}`, name: 'Khám chuyên khoa', category: 'Khám bệnh', price: 250000, durationMinutes: 25, bhyt: true }
          ],
          intro: formData.intro.trim() || 'Cơ sở y tế uy tín với đội ngũ chuyên gia giàu kinh nghiệm.',
          isFeaturedHome: formData.isFeaturedHome,
          rating: 4.9,
          reviewCount: 0,
          noticeModalContent: formData.notice
        });
        setFacilities((prev) => [created, ...prev]);
        showToast('success', `Đã thêm cơ sở y tế ${formData.name}`);
      }
      setIsModalOpen(false);
    } catch (err: any) {
      console.error(err);
      if (err.name === 'QuotaExceededError' || err.message?.includes('Bộ nhớ')) {
        showToast('error', 'Bộ nhớ trình duyệt đã đầy, hãy dùng link ảnh thay vì tải ảnh nặng.');
      } else {
        showToast('error', err?.message || 'Đã xảy ra lỗi khi lưu thông tin cơ sở y tế.');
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
        setFacilities((prev) => prev.map((f) => (f.id === updated.id ? updated : f)));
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
    setFacilities((prev) => prev.filter((d) => d.id !== id));
    showToast('success', `Đã xóa cơ sở y tế ${name}`);
  };

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">Quản lý Cơ sở Y tế</h1>
          <p className="text-xs text-gray-500 mt-1">
            Tổng cộng {typeCounts.ALL} cơ sở ({typeCounts.HOSPITAL} bệnh viện, {typeCounts.CLINIC} phòng khám, {typeCounts.VACCINATION} tiêm chủng)
          </p>
        </div>
        <Button onClick={handleOpenAdd} className="flex items-center gap-1.5 self-start sm:self-auto bg-[#1A73E8] text-white">
          <Plus className="w-4 h-4" /> Thêm Cơ sở
        </Button>
      </div>

      {/* Filter Tabs + Province + Specialty + Search */}
      <div className="space-y-3 bg-white p-4 rounded-xl border border-gray-100 shadow-xs">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <div className="flex flex-wrap gap-2">
            {[
              { id: 'ALL', label: `Tất cả (${typeCounts.ALL})` },
              { id: 'HOSPITAL', label: `Bệnh viện (${typeCounts.HOSPITAL})` },
              { id: 'CLINIC', label: `Phòng khám (${typeCounts.CLINIC})` },
              { id: 'VACCINATION', label: `Tiêm chủng (${typeCounts.VACCINATION})` }
            ].map((tab) => (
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

          <div className="flex flex-wrap items-center gap-2">
            <select
              value={provinceFilter}
              onChange={(e) => setProvinceFilter(e.target.value)}
              className="px-3 py-1.5 bg-gray-50 border border-gray-200 rounded-lg text-xs text-gray-700 focus:outline-hidden"
            >
              <option value="ALL">Tất cả tỉnh thành</option>
              {provinceOptions.map((p) => (
                <option key={p} value={p}>{p}</option>
              ))}
            </select>

            <select
              value={specialtyFilter}
              onChange={(e) => setSpecialtyFilter(e.target.value)}
              className="px-3 py-1.5 bg-gray-50 border border-gray-200 rounded-lg text-xs text-gray-700 focus:outline-hidden max-w-[190px]"
            >
              <option value="ALL">Tất cả chuyên khoa</option>
              {specialties.map((s) => (
                <option key={s.id} value={s.id}>{s.name}</option>
              ))}
            </select>

            <div className="relative min-w-[220px]">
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
        </div>

        <div className="text-[11px] text-slate-500 flex items-center justify-between pt-2 border-t border-slate-100">
          <span>Đang hiển thị <strong>{paginatedFacilities.length}</strong> / <strong>{filtered.length}</strong> cơ sở phù hợp</span>
          {(provinceFilter !== 'ALL' || specialtyFilter !== 'ALL' || search) && (
            <button
              type="button"
              onClick={() => {
                setProvinceFilter('ALL');
                setSpecialtyFilter('ALL');
                setSearch('');
              }}
              className="text-[#1A73E8] hover:underline font-medium cursor-pointer"
            >
              Xóa bộ lọc
            </button>
          )}
        </div>
      </div>

      {/* Grid list of facilities */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-5">
        {loading ? (
          <div className="col-span-full py-12 text-center text-gray-400 text-xs">Đang tải danh sách cơ sở y tế...</div>
        ) : paginatedFacilities.length === 0 ? (
          <div className="col-span-full py-12 text-center text-gray-400 text-xs">Không tìm thấy cơ sở y tế nào</div>
        ) : (
          paginatedFacilities.map((fac) => (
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
                  <div className="absolute top-3 left-3 flex items-center gap-1.5">
                    <span className="px-2.5 py-1 rounded-full text-[10px] font-bold tracking-wide uppercase bg-black/60 text-white backdrop-blur-xs">
                      {fac.type === 'HOSPITAL' ? 'Bệnh viện' : fac.type === 'CLINIC' ? 'Phòng khám' : 'Tiêm chủng'}
                    </span>
                    {fac.address?.province && (
                      <span className="px-2 py-0.5 rounded-full text-[10px] font-semibold bg-white/90 text-slate-800">
                        {fac.address.province}
                      </span>
                    )}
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
                  {fac.specialtyIds?.length || 0} chuyên khoa · {fac.images?.length || 6} ảnh
                </span>
                <div className="flex items-center gap-1">
                  <button
                    onClick={() => {
                      setQuickMediaFacility(fac);
                      setQuickLogo(fac.logo || '');
                      setQuickCover(fac.coverImage || '');
                      setQuickImages(fac.images || []);
                    }}
                    className="p-1.5 rounded-lg text-slate-500 hover:text-primary hover:bg-white transition-colors cursor-pointer"
                    title="Đổi ảnh bìa, logo & gallery"
                  >
                    <Camera className="w-4 h-4" />
                  </button>
                  <button
                    onClick={() => handleOpenEdit(fac)}
                    className="p-1.5 rounded-lg text-gray-400 hover:text-primary hover:bg-white transition-colors cursor-pointer"
                    title="Chỉnh sửa thông tin"
                  >
                    <Edit2 className="w-4 h-4" />
                  </button>
                  <button
                    onClick={() => handleDelete(fac.id, fac.name)}
                    className="p-1.5 rounded-lg text-gray-400 hover:text-red-600 hover:bg-white transition-colors cursor-pointer"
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

      {/* Pagination */}
      {totalPages > 1 && (
        <Pagination
          currentPage={safePage}
          totalPages={totalPages}
          onPageChange={(page) => {
            setCurrentPage(page);
            window.scrollTo({ top: 0, behavior: 'smooth' });
          }}
        />
      )}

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
                <p className="text-xs text-slate-500">Cập nhật thông tin khu vực, chuyên khoa, địa chỉ và bộ sưu tập ảnh</p>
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
              <FacilityMediaManager
                logo={formData.logo}
                coverImage={formData.coverImage}
                images={formData.images}
                facilityName={formData.name}
                facilityType={formData.type}
                onLogoChange={(newLogo) => setFormData((prev) => ({ ...prev, logo: newLogo }))}
                onCoverChange={(newCover) => setFormData((prev) => ({ ...prev, coverImage: newCover }))}
                onImagesChange={(newImgs) => setFormData((prev) => ({ ...prev, images: newImgs }))}
              />

              <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
                <div>
                  <label className="font-semibold text-gray-700 block mb-1">Loại hình cơ sở</label>
                  <select
                    value={formData.type}
                    onChange={(e) => setFormData({ ...formData, type: e.target.value as FacilityType })}
                    className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                  >
                    <option value="HOSPITAL">Bệnh viện</option>
                    <option value="CLINIC">Phòng khám</option>
                    <option value="VACCINATION">Trung tâm Tiêm chủng</option>
                  </select>
                </div>
                <div className="sm:col-span-2">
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

              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <div>
                  <label className="font-semibold text-gray-700 block mb-1">Tỉnh / Thành phố</label>
                  <select
                    value={formData.province}
                    onChange={(e) => setFormData({ ...formData, province: e.target.value })}
                    className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                  >
                    {provinceOptions.map((p) => (
                      <option key={p} value={p}>{p}</option>
                    ))}
                  </select>
                </div>
                <div>
                  <label className="font-semibold text-gray-700 block mb-1">Quận / Huyện</label>
                  <input
                    type="text"
                    value={formData.district}
                    onChange={(e) => setFormData({ ...formData, district: e.target.value })}
                    placeholder="Quận 1 / Quận Cầu Giấy..."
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
                  placeholder="Số 48 Phổ Quang, Phường 2, Quận Tân Bình, TP. Hồ Chí Minh"
                  className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                />
              </div>

              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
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
                <label className="font-semibold text-gray-700 block mb-1">Khẩu hiệu (Slogan)</label>
                <input
                  type="text"
                  value={formData.slogan}
                  onChange={(e) => setFormData({ ...formData, slogan: e.target.value })}
                  className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                />
              </div>

              <div>
                <label className="font-semibold text-gray-700 block mb-1">
                  Chuyên khoa tiếp nhận ({formData.specialtyIds.length} đã chọn)
                </label>
                <div className="max-h-36 overflow-y-auto grid grid-cols-2 sm:grid-cols-3 gap-1.5 p-2.5 bg-gray-50 border border-gray-200 rounded-lg">
                  {specialties.map((sp) => {
                    const checked = formData.specialtyIds.includes(sp.id);
                    return (
                      <label
                        key={sp.id}
                        className={`flex items-center gap-1.5 px-2 py-1 rounded cursor-pointer text-[11px] ${
                          checked ? 'bg-blue-50 text-[#1A73E8] font-semibold' : 'text-slate-600 hover:bg-white'
                        }`}
                      >
                        <input
                          type="checkbox"
                          checked={checked}
                          onChange={() => toggleSpecialty(sp.id)}
                          className="rounded text-[#1A73E8]"
                        />
                        <span className="truncate">{sp.name}</span>
                      </label>
                    );
                  })}
                </div>
              </div>

              <div>
                <label className="font-semibold text-gray-700 block mb-1">Giới thiệu cơ sở</label>
                <textarea
                  rows={2}
                  value={formData.intro}
                  onChange={(e) => setFormData({ ...formData, intro: e.target.value })}
                  className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                />
              </div>

              <div>
                <label className="font-semibold text-gray-700 block mb-1">Lưu ý quan trọng cho người bệnh (popup khi đặt)</label>
                <textarea
                  rows={2}
                  value={formData.notice}
                  onChange={(e) => setFormData({ ...formData, notice: e.target.value })}
                  placeholder="Vui lòng mang theo CMND/CCCD và thẻ BHYT bản chính..."
                  className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                />
              </div>

              <label className="flex items-center gap-2 cursor-pointer text-xs font-medium text-slate-700">
                <input
                  type="checkbox"
                  checked={formData.isFeaturedHome}
                  onChange={(e) => setFormData({ ...formData, isFeaturedHome: e.target.checked })}
                  className="rounded text-[#1A73E8] w-4 h-4"
                />
                <span>Hiển thị ưu tiên trong mục nổi bật trên Trang chủ</span>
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
