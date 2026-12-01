import React, { useState, useEffect, useMemo } from 'react';
import { useParams, useSearchParams, useNavigate, Link } from 'react-router-dom';
import {
  Search,
  Filter,
  Star,
  MapPin,
  Calendar,
  X
} from 'lucide-react';
import { Doctor, Facility, Specialty } from '../types';
import { DoctorService, FacilityService, SpecialtyService } from '../services/api';
import { ImageWithFallback } from '../components/ui/ImageWithFallback';
import { DoctorAvatar } from '../components/ui/DoctorAvatar';
import { Button } from '../components/ui/Button';
import { Badge } from '../components/ui/Badge';
import { Pagination } from '../components/ui/Pagination';
import { Drawer } from '../components/ui/Drawer';
import { TableSkeleton } from '../components/ui/Skeleton';
import { ROUTES } from '../lib/routes';

export const SearchPage: React.FC = () => {
  const { loai = 'bac-si' } = useParams<{ loai: string }>();
  const [searchParams, setSearchParams] = useSearchParams();
  const navigate = useNavigate();

  // URL state
  const keyword = searchParams.get('keyword') || '';
  const specialtyParam = searchParams.get('chuyen-khoa') || 'all';
  const provinceParam = searchParams.get('tinh-thanh') || 'all';
  const sortParam = searchParams.get('sort') || 'recommended';
  const minPriceParam = searchParams.get('minPrice') || '';
  const maxPriceParam = searchParams.get('maxPrice') || '';
  const onlineOnlyParam = searchParams.get('online') === 'true';
  const minRatingParam = searchParams.get('rating') || '';

  // Local state
  const [specialties, setSpecialties] = useState<Specialty[]>([]);
  const [baseDoctorsList, setBaseDoctorsList] = useState<Doctor[]>([]);
  const [baseFacilitiesList, setBaseFacilitiesList] = useState<Facility[]>([]);
  const [isLoading, setIsLoading] = useState(true);
  const [isMobileFilterOpen, setIsMobileFilterOpen] = useState(false);
  const [specialtySearchQuery, setSpecialtySearchQuery] = useState('');
  const [currentPage, setCurrentPage] = useState(1);
  const itemsPerPage = 8;

  useEffect(() => {
    SpecialtyService.getAll().then(setSpecialties);
  }, []);

  useEffect(() => {
    let active = true;

    const doSearch = (silent = false) => {
      if (!silent) {
        setIsLoading(true);
      }
      if (loai === 'bac-si') {
        DoctorService.search({
          keyword,
          province: provinceParam,
          minPrice: minPriceParam ? parseInt(minPriceParam) : undefined,
          maxPrice: maxPriceParam ? parseInt(maxPriceParam) : undefined,
          onlineConsultOnly: onlineOnlyParam,
          minRating: minRatingParam ? parseFloat(minRatingParam) : undefined,
          sortBy: sortParam as any
        }).then(({ doctors }) => {
          if (!active) return;
          setBaseDoctorsList(doctors);
          setIsLoading(false);
        });
      } else {
        const facType = loai === 'benh-vien' ? 'HOSPITAL' : loai === 'tiem-chung' ? 'VACCINATION' : 'CLINIC';
        FacilityService.search({
          type: facType,
          keyword,
          province: provinceParam
        }).then((facs) => {
          if (!active) return;
          const sorted = sortParam === 'rating'
            ? [...facs].sort((a, b) => (b.rating || 0) - (a.rating || 0))
            : facs;
          setBaseFacilitiesList(sorted);
          setIsLoading(false);
        });
      }
    };

    doSearch(false);

    const handleStorageUpdate = (e: Event) => {
      const customEvt = e as CustomEvent;
      if (
        customEvt.detail?.key === 'DOCTORS' ||
        customEvt.detail?.key === 'DELETED_DOCTORS' ||
        customEvt.detail?.key === 'FACILITIES'
      ) {
        doSearch(true);
      }
    };
    window.addEventListener('medibook:storage_updated', handleStorageUpdate);
    return () => {
      active = false;
      window.removeEventListener('medibook:storage_updated', handleStorageUpdate);
    };
  }, [loai, keyword, provinceParam, sortParam, minPriceParam, maxPriceParam, onlineOnlyParam, minRatingParam]);

  const selectedSpecialtyObj = useMemo(() => {
    if (!specialtyParam || specialtyParam === 'all') return null;
    return specialties.find((s) => s.slug === specialtyParam || s.id === specialtyParam) || null;
  }, [specialties, specialtyParam]);

  const matchesSelectedSpecialty = (itemSpecIds?: string[]) => {
    if (!specialtyParam || specialtyParam === 'all') return true;
    if (!itemSpecIds || itemSpecIds.length === 0) return false;
    if (selectedSpecialtyObj) {
      return itemSpecIds.includes(selectedSpecialtyObj.id) || itemSpecIds.includes(selectedSpecialtyObj.slug);
    }
    return itemSpecIds.includes(specialtyParam);
  };

  const doctorsList = useMemo(
    () => baseDoctorsList.filter((d) => matchesSelectedSpecialty(d.specialtyIds)),
    [baseDoctorsList, specialtyParam, selectedSpecialtyObj]
  );

  const facilitiesList = useMemo(
    () => baseFacilitiesList.filter((f) => matchesSelectedSpecialty(f.specialtyIds)),
    [baseFacilitiesList, specialtyParam, selectedSpecialtyObj]
  );

  const specialtyCounts = useMemo(() => {
    const sourceItems = loai === 'bac-si' ? baseDoctorsList : baseFacilitiesList;
    const counts: Record<string, number> = {};
    for (const s of specialties) {
      counts[s.id] = sourceItems.filter(
        (item) => item.specialtyIds?.includes(s.id) || item.specialtyIds?.includes(s.slug)
      ).length;
    }
    return counts;
  }, [loai, baseDoctorsList, baseFacilitiesList, specialties]);

  const updateFilter = (key: string, value: string) => {
    const next = new URLSearchParams(searchParams);
    if (!value || value === 'all') {
      next.delete(key);
    } else {
      next.set(key, value);
    }
    setSearchParams(next);
    setCurrentPage(1);
  };

  const clearAllFilters = () => {
    setSearchParams(new URLSearchParams());
    setCurrentPage(1);
  };

  const provinces = ['all', 'TP. Hồ Chí Minh', 'Hà Nội', 'Đà Nẵng', 'Bình Dương', 'Đắk Lắk'];

  const filteredSpecialties = specialties.filter((s) =>
    s.name.toLowerCase().includes(specialtySearchQuery.toLowerCase())
  );

  useEffect(() => {
    setCurrentPage(1);
  }, [keyword, specialtyParam, minPriceParam, maxPriceParam, onlineOnlyParam, minRatingParam, sortParam, provinceParam, loai]);

  // Pagination slice
  const currentList = loai === 'bac-si' ? doctorsList : facilitiesList;
  const totalItems = currentList.length;
  const totalPages = Math.ceil(totalItems / itemsPerPage) || 1;
  const safeCurrentPage = Math.min(Math.max(1, currentPage), totalPages);
  const paginatedItems = currentList.slice(
    (safeCurrentPage - 1) * itemsPerPage,
    safeCurrentPage * itemsPerPage
  );

  const sampleAvailableSlots = ['08:00', '08:30', '09:00', '14:00', '15:30'];

  // Filter sidebar JSX
  const FilterContent = (
    <div className="space-y-6 text-sm">
      <div className="flex items-center justify-between pb-3 border-b border-slate-100">
        <span className="font-bold text-slate-900">Bộ lọc tìm kiếm</span>
        <button
          onClick={clearAllFilters}
          className="text-xs text-[#1A73E8] hover:underline font-medium cursor-pointer"
        >
          Xóa tất cả
        </button>
      </div>

      {/* Tỉnh / Thành */}
      <div>
        <label className="block text-xs font-bold uppercase tracking-wider text-slate-500 mb-2">
          Khu vực / Tỉnh thành
        </label>
        <select
          value={provinceParam}
          onChange={(e) => updateFilter('tinh-thanh', e.target.value)}
          className="w-full bg-slate-50 border border-slate-200 rounded-xl px-3 py-2 text-xs text-slate-800 focus:outline-none focus:border-[#1A73E8]"
        >
          <option value="all">Tất cả tỉnh thành</option>
          {provinces.filter((p) => p !== 'all').map((p) => (
            <option key={p} value={p}>{p}</option>
          ))}
        </select>
      </div>

      {/* Chuyên khoa với ô tìm kiếm */}
      <div>
        <label className="block text-xs font-bold uppercase tracking-wider text-slate-500 mb-2">
          Chuyên khoa
        </label>
        <div className="space-y-2">
          <input
            type="text"
            value={specialtySearchQuery}
            onChange={(e) => setSpecialtySearchQuery(e.target.value)}
            placeholder="Lọc chuyên khoa..."
            className="w-full bg-slate-50 border border-slate-200 rounded-xl px-3 py-1.5 text-xs text-slate-800 focus:outline-none"
          />
          <div className="max-h-48 overflow-y-auto space-y-1.5 pr-1 text-xs">
            <button
              onClick={() => updateFilter('chuyen-khoa', 'all')}
              className={`w-full text-left px-2 py-1.5 rounded-lg transition-colors cursor-pointer ${
                specialtyParam === 'all'
                  ? 'bg-blue-50 text-[#1A73E8] font-bold'
                  : 'text-slate-600 hover:bg-slate-100'
              }`}
            >
              Tất cả chuyên khoa
            </button>
            {filteredSpecialties.map((s) => (
              <button
                key={s.id}
                onClick={() => updateFilter('chuyen-khoa', s.slug)}
                className={`w-full text-left px-2 py-1.5 rounded-lg transition-colors cursor-pointer flex justify-between ${
                  specialtyParam === s.slug || specialtyParam === s.id
                    ? 'bg-blue-50 text-[#1A73E8] font-bold'
                    : 'text-slate-600 hover:bg-slate-100'
                }`}
              >
                <span className="truncate">{s.name}</span>
                <span className="text-slate-400 text-[11px] shrink-0">
                  ({isLoading ? s.doctorCount : (specialtyCounts[s.id] ?? 0)})
                </span>
              </button>
            ))}
          </div>
        </div>
      </div>

      {/* Doctor-only filters */}
      {loai === 'bac-si' && (
        <>
          {/* Khoảng giá */}
          <div>
            <label className="block text-xs font-bold uppercase tracking-wider text-slate-500 mb-2">
              Khoảng giá khám
            </label>
            <div className="space-y-1.5 text-xs">
              {[
                { label: 'Tất cả mức giá', min: '', max: '' },
                { label: 'Dưới 300.000 đ', min: '', max: '300000' },
                { label: '300.000 đ - 500.000 đ', min: '300000', max: '500000' },
                { label: 'Trên 500.000 đ', min: '500000', max: '' }
              ].map((range, idx) => {
                const isSelected = minPriceParam === range.min && maxPriceParam === range.max;
                return (
                  <button
                    key={idx}
                    onClick={() => {
                      const next = new URLSearchParams(searchParams);
                      if (range.min) next.set('minPrice', range.min); else next.delete('minPrice');
                      if (range.max) next.set('maxPrice', range.max); else next.delete('maxPrice');
                      setSearchParams(next);
                    }}
                    className={`w-full text-left px-2.5 py-1.5 rounded-lg cursor-pointer ${
                      isSelected
                        ? 'bg-blue-50 text-[#1A73E8] font-bold'
                        : 'text-slate-600 hover:bg-slate-100'
                    }`}
                  >
                    {range.label}
                  </button>
                );
              })}
            </div>
          </div>

          {/* Đánh giá */}
          <div>
            <label className="block text-xs font-bold uppercase tracking-wider text-slate-500 mb-2">
              Đánh giá từ người bệnh
            </label>
            <div className="flex gap-2">
              {['all', '4.5', '4.8'].map((r) => (
                <button
                  key={r}
                  onClick={() => updateFilter('rating', r)}
                  className={`px-3 py-1.5 rounded-lg border text-xs font-semibold cursor-pointer ${
                    minRatingParam === r || (r === 'all' && !minRatingParam)
                      ? 'bg-blue-50 border-[#1A73E8] text-[#1A73E8]'
                      : 'border-slate-200 text-slate-700 hover:bg-slate-50'
                  }`}
                >
                  {r === 'all' ? 'Tất cả' : `≥ ${r} ★`}
                </button>
              ))}
            </div>
          </div>

          {/* Online consult toggle */}
          <div className="pt-2">
            <label className="flex items-center gap-2 cursor-pointer text-xs font-medium text-slate-700">
              <input
                type="checkbox"
                checked={onlineOnlyParam}
                onChange={(e) => updateFilter('online', e.target.checked ? 'true' : '')}
                className="rounded text-[#1A73E8] focus:ring-[#1A73E8] w-4 h-4"
              />
              <span>Chỉ hiện bác sĩ tư vấn trực tuyến</span>
            </label>
          </div>
        </>
      )}
    </div>
  );

  return (
    <div className="max-w-[1240px] mx-auto px-4 sm:px-6 py-8">
      {/* Header Search & Sort bar */}
      <div className="space-y-4 mb-8">
        <div className="flex flex-col sm:flex-row items-stretch sm:items-center justify-between gap-4">
          <div>
            <h1 className="text-2xl font-extrabold text-slate-900 tracking-tight">
              {loai === 'bac-si' ? 'Tìm Bác sĩ khám' : loai === 'benh-vien' ? 'Tìm Bệnh viện' : loai === 'tiem-chung' ? 'Tìm Trung tâm Tiêm chủng' : 'Tìm Phòng khám'}
            </h1>
            <p className="text-xs text-slate-500 mt-0.5">
              Tìm thấy <strong className="text-slate-800">{totalItems}</strong> kết quả phù hợp
            </p>
          </div>

          {/* Sorting */}
          <div className="flex items-center gap-2">
            <button
              onClick={() => setIsMobileFilterOpen(true)}
              className="lg:hidden flex items-center gap-1.5 px-3.5 py-2 rounded-xl border border-slate-200 bg-white text-xs font-semibold text-slate-700"
            >
              <Filter className="w-4 h-4 text-[#1A73E8]" />
              <span>Bộ lọc</span>
            </button>

            <select
              value={sortParam}
              onChange={(e) => updateFilter('sort', e.target.value)}
              className="bg-white border border-slate-200 rounded-xl px-3 py-2 text-xs font-semibold text-slate-700 focus:outline-none focus:border-[#1A73E8]"
            >
              <option value="recommended">Sắp xếp: Phù hợp nhất</option>
              <option value="price_asc">Giá: Thấp đến cao</option>
              <option value="price_desc">Giá: Cao đến thấp</option>
              <option value="rating">Đánh giá cao nhất</option>
              <option value="experience">Nhiều năm kinh nghiệm</option>
            </select>
          </div>
        </div>

        {/* Search input in header */}
        <div className="flex items-center bg-white rounded-2xl shadow-xs border border-slate-200 p-2 pl-4">
          <Search className="w-4 h-4 text-slate-400 mr-2 shrink-0" />
          <input
            type="text"
            value={keyword}
            onChange={(e) => updateFilter('keyword', e.target.value)}
            placeholder="Tìm theo tên bác sĩ, chuyên khoa, bệnh viện, triệu chứng..."
            className="w-full text-xs sm:text-sm text-slate-800 focus:outline-none"
          />
          {keyword && (
            <button onClick={() => updateFilter('keyword', '')} className="p-1 text-slate-400 hover:text-slate-600">
              <X className="w-4 h-4" />
            </button>
          )}
        </div>
      </div>

      {/* Main Grid: Sidebar + List Results */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
        {/* Desktop Sidebar (3 cols) */}
        <div className="hidden lg:block lg:col-span-3 bg-white rounded-2xl p-5 border border-slate-100 shadow-xs sticky top-24">
          {FilterContent}
        </div>

        {/* Results List (9 cols) */}
        <div className="lg:col-span-9 space-y-4">
          {isLoading ? (
            <TableSkeleton rows={4} />
          ) : paginatedItems.length > 0 ? (
            paginatedItems.map((item: any) => {
              if (loai === 'bac-si') {
                const doc = item as Doctor;
                return (
                  <div
                    key={doc.id}
                    className="bg-white rounded-2xl p-5 border border-slate-100 shadow-xs hover:shadow-md transition-all flex flex-col sm:flex-row gap-5 justify-between"
                  >
                    <div className="flex gap-4">
                      <DoctorAvatar
                        src={doc.avatar}
                        name={doc.fullName}
                        alt={doc.fullName}
                        size={88}
                        isVerified={doc.isVerified}
                      />
                      <div className="space-y-1.5">
                        <div className="flex flex-wrap items-center gap-2">
                          <h3 className="text-base font-bold text-slate-900 hover:text-[#1A73E8]">
                            <Link to={`/dat-kham/bac-si/${doc.slug}`}>
                              {doc.title} {doc.fullName}
                            </Link>
                          </h3>
                          <Badge variant="verified">Đã xác thực</Badge>
                        </div>

                        <p className="text-xs font-semibold text-[#1A73E8]">
                          {doc.position} · {doc.experienceYears} năm kinh nghiệm
                        </p>

                        <p className="text-xs text-slate-500 line-clamp-1">
                          Nơi công tác: {doc.workplace}
                        </p>

                        <p className="flex items-center gap-1 text-xs text-slate-400">
                          <MapPin className="w-3.5 h-3.5" />
                          <span className="line-clamp-1">{doc.clinicAddress}</span>
                        </p>

                        {/* Quick Slot Chips */}
                        <div className="pt-2 flex flex-wrap items-center gap-1.5">
                          <span className="text-[11px] text-slate-400 flex items-center gap-1">
                            <Calendar className="w-3 h-3" /> Hôm nay:
                          </span>
                          {sampleAvailableSlots.map((time) => (
                            <button
                              key={time}
                              onClick={() => navigate(ROUTES.doctorBooking(doc.slug, { time }))}
                              className="px-2.5 py-1 rounded-md bg-blue-50 text-[#1A73E8] hover:bg-[#1A73E8] hover:text-white text-xs font-semibold transition-colors cursor-pointer"
                            >
                              {time}
                            </button>
                          ))}
                        </div>
                      </div>
                    </div>

                    {/* Right column in card: Price & Button */}
                    <div className="sm:border-l sm:border-slate-100 sm:pl-5 flex sm:flex-col justify-between sm:justify-center items-end sm:items-center gap-3 shrink-0">
                      <div className="text-right sm:text-center">
                        <p className="text-[11px] text-slate-400">Giá khám</p>
                        <p className="text-base font-extrabold text-slate-900">
                          {doc.price.toLocaleString('vi-VN')} đ
                        </p>
                        <div className="flex items-center gap-1 text-xs text-amber-600 justify-end sm:justify-center mt-0.5">
                          <Star className="w-3 h-3 fill-amber-500 text-amber-500" />
                          <span className="font-bold">{doc.rating}</span>
                          <span className="text-slate-400">({doc.reviewCount})</span>
                        </div>
                      </div>

                      <Button
                        size="sm"
                        variant="primary"
                        onClick={() => navigate(ROUTES.doctorDetail(doc.slug))}
                      >
                        Đặt khám
                      </Button>
                    </div>
                  </div>
                );
              } else {
                const fac = item as Facility;
                return (
                  <div
                    key={fac.id}
                    className="bg-white rounded-2xl p-5 border border-slate-100 shadow-xs hover:shadow-md transition-all flex flex-col sm:flex-row gap-5 justify-between"
                  >
                    <div className="flex gap-4">
                      <div className="w-24 h-24 rounded-2xl overflow-hidden bg-slate-100 shrink-0">
                        <ImageWithFallback
                          src={fac.coverImage}
                          alt={fac.name}
                          fallbackType="facility"
                          className="w-full h-full object-cover"
                        />
                      </div>
                      <div className="space-y-1.5">
                        <h3 className="text-base font-bold text-slate-900 hover:text-[#1A73E8]">
                          <Link to={ROUTES.facilityDetail(loai, fac.slug)}>
                            {fac.name}
                          </Link>
                        </h3>
                        <p className="text-xs text-[#1A73E8] font-medium">{fac.slogan}</p>
                        <p className="flex items-center gap-1 text-xs text-slate-500">
                          <MapPin className="w-3.5 h-3.5 shrink-0" />
                          <span>{fac.address.full}</span>
                        </p>
                        <p className="text-xs text-slate-400">
                          Giờ mở cửa: {fac.workingHours[0]?.label} ({fac.workingHours[0]?.time})
                        </p>
                      </div>
                    </div>

                    <div className="sm:border-l sm:border-slate-100 sm:pl-5 flex sm:flex-col justify-between sm:justify-center items-end sm:items-center gap-3 shrink-0">
                      <div className="text-right sm:text-center">
                        <div className="flex items-center gap-1 text-xs text-amber-600 justify-end sm:justify-center">
                          <Star className="w-3.5 h-3.5 fill-amber-500 text-amber-500" />
                          <span className="font-bold">{fac.rating}</span>
                          <span className="text-slate-400">({fac.reviewCount})</span>
                        </div>
                      </div>

                      <Button
                        size="sm"
                        variant="primary"
                        onClick={() => navigate(ROUTES.facilityDetail(loai, fac.slug))}
                      >
                        Đặt khám ngay
                      </Button>
                    </div>
                  </div>
                );
              }
            })
          ) : (
            <div className="bg-white rounded-2xl p-12 text-center border border-slate-100 shadow-xs space-y-3">
              <Search className="w-12 h-12 text-slate-300 mx-auto" />
              <h3 className="text-base font-bold text-slate-800">Không tìm thấy kết quả phù hợp</h3>
              <p className="text-xs text-slate-500 max-w-sm mx-auto">
                Vui lòng thử tìm kiếm bằng từ khóa khác hoặc điều chỉnh lại các tiêu chí bộ lọc.
              </p>
              <Button size="sm" variant="outline" onClick={clearAllFilters}>
                Đặt lại bộ lọc
              </Button>
            </div>
          )}

          {/* Pagination */}
          <Pagination
            currentPage={safeCurrentPage}
            totalPages={totalPages}
            onPageChange={(p) => {
              setCurrentPage(p);
              window.scrollTo({ top: 0, behavior: 'smooth' });
            }}
          />
        </div>
      </div>

      {/* Mobile Drawer Filter */}
      <Drawer
        isOpen={isMobileFilterOpen}
        onClose={() => setIsMobileFilterOpen(false)}
        title="Bộ lọc tìm kiếm"
        width="md"
      >
        {FilterContent}
        <div className="mt-6 pt-4 border-t border-slate-100">
          <Button
            variant="primary"
            className="w-full"
            onClick={() => setIsMobileFilterOpen(false)}
          >
            Áp dụng bộ lọc
          </Button>
        </div>
      </Drawer>
    </div>
  );
};
