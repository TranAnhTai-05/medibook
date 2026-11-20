import React, { useState, useEffect, useRef } from 'react';
import { useNavigate } from 'react-router-dom';
import { Search, Stethoscope, Building2, Sparkles, ArrowRight } from 'lucide-react';
import { Doctor, Facility, Specialty } from '../../types';
import { DoctorService, FacilityService, SpecialtyService } from '../../services/api';
import { STORAGE_KEYS } from '../../services/storage';
import { ROUTES } from '../../lib/routes';
import { DoctorAvatar } from '../ui/DoctorAvatar';

interface HeroSectionProps {
  doctorsCount: number;
  hospitalsCount: number;
  clinicsCount: number;
}

export const HeroSection: React.FC<HeroSectionProps> = ({
  doctorsCount,
  hospitalsCount,
  clinicsCount
}) => {
  const navigate = useNavigate();
  const [searchTerm, setSearchTerm] = useState('');
  const [placeholderIndex, setPlaceholderIndex] = useState(0);
  const [isOpenDropdown, setIsOpenDropdown] = useState(false);
  const [allDoctors, setAllDoctors] = useState<Doctor[]>([]);
  const [allFacilities, setAllFacilities] = useState<Facility[]>([]);
  const [allSpecialties, setAllSpecialties] = useState<Specialty[]>([]);
  const searchContainerRef = useRef<HTMLDivElement>(null);

  const placeholders = ['Tìm bác sĩ theo tên hoặc triệu chứng...', 'Tìm chuyên khoa: Nhi, Da liễu, Tim mạch...', 'Tìm bệnh viện, phòng khám uy tín...'];

  useEffect(() => {
    const interval = setInterval(() => {
      setPlaceholderIndex((prev) => (prev + 1) % placeholders.length);
    }, 3200);
    return () => clearInterval(interval);
  }, []);

  useEffect(() => {
    let isMounted = true;
    const loadSearchCatalog = () => {
      Promise.all([
        DoctorService.getAll(),
        FacilityService.getAll(),
        SpecialtyService.getAll()
      ]).then(([docs, facs, specs]) => {
        if (!isMounted) return;
        setAllDoctors(docs);
        setAllFacilities(facs);
        setAllSpecialties(specs);
      });
    };

    loadSearchCatalog();

    const handleCustomStorageUpdate = (e: Event) => {
      const customEvt = e as CustomEvent;
      if (
        customEvt.detail?.key === 'DOCTORS' ||
        customEvt.detail?.key === 'DELETED_DOCTORS' ||
        customEvt.detail?.key === 'FACILITIES'
      ) {
        loadSearchCatalog();
      }
    };
    const handleNativeStorageUpdate = (e: StorageEvent) => {
      if (
        !e.key ||
        e.key === STORAGE_KEYS.DOCTORS ||
        e.key === STORAGE_KEYS.DELETED_DOCTORS ||
        e.key === STORAGE_KEYS.FACILITIES
      ) {
        loadSearchCatalog();
      }
    };

    window.addEventListener('medibook:storage_updated', handleCustomStorageUpdate);
    window.addEventListener('storage', handleNativeStorageUpdate);
    return () => {
      isMounted = false;
      window.removeEventListener('medibook:storage_updated', handleCustomStorageUpdate);
      window.removeEventListener('storage', handleNativeStorageUpdate);
    };
  }, []);

  // Filter grouped results
  const q = searchTerm.trim().toLowerCase();
  const matchedDoctors = q ? allDoctors.filter((d) => d.fullName.toLowerCase().includes(q) || d.workplace.toLowerCase().includes(q)).slice(0, 3) : [];
  const matchedFacilities = q ? allFacilities.filter((f) => f.name.toLowerCase().includes(q) || f.address.full.toLowerCase().includes(q)).slice(0, 3) : [];
  const matchedSpecialties = q ? allSpecialties.filter((s) => s.name.toLowerCase().includes(q)).slice(0, 4) : [];
  const hasResults = matchedDoctors.length > 0 || matchedFacilities.length > 0 || matchedSpecialties.length > 0;

  const handleSearchSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    if (!searchTerm.trim()) return;
    navigate(ROUTES.searchPage('bac-si', { keyword: searchTerm.trim() }));
  };

  return (
    <section className="relative overflow-hidden bg-gradient-to-b from-blue-50/70 via-white to-[#F5F8FC] pt-10 pb-16">
      <div className="max-w-[1240px] mx-auto px-4 sm:px-6">
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-10 items-center">
          {/* Left Column: Search & Proposition */}
          <div className="lg:col-span-7 space-y-6">
            <div className="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-full bg-blue-100/70 text-[#1A73E8] text-xs font-semibold">
              <Sparkles className="w-4 h-4 text-[#1A73E8]" />
              <span>Nền tảng đặt khám số 1 tại Việt Nam</span>
            </div>

            <h1 className="text-3xl sm:text-4xl lg:text-5xl font-extrabold text-slate-900 tracking-tight leading-[1.18]">
              Ứng dụng đặt khám <span className="text-[#1A73E8]">thông minh</span> & chủ động
            </h1>

            <p className="text-base sm:text-lg text-slate-600 leading-relaxed max-w-xl">
              Đặt khám với hơn <strong>{doctorsCount || 60}+</strong> bác sĩ, <strong>{hospitalsCount || 8}</strong> bệnh viện, <strong>{clinicsCount || 18}</strong> phòng khám trên MediBook để có số thứ tự và khung giờ khám trước.
            </p>

            {/* Main Interactive Search Bar */}
            <div className="relative max-w-xl" ref={searchContainerRef}>
              <form onSubmit={handleSearchSubmit} className="relative">
                <div className="relative flex items-center bg-white rounded-full shadow-lg shadow-blue-500/8 border-2 border-[#1A73E8]/30 hover:border-[#1A73E8] focus-within:border-[#1A73E8] transition-all p-1.5 pl-5">
                  <Search className="w-5 h-5 text-slate-400 shrink-0 mr-3" />
                  <input
                    type="text"
                    value={searchTerm}
                    onChange={(e) => {
                      setSearchTerm(e.target.value);
                      setIsOpenDropdown(true);
                    }}
                    onFocus={() => setIsOpenDropdown(true)}
                    placeholder={placeholders[placeholderIndex]}
                    className="w-full bg-transparent text-sm sm:text-base text-slate-900 placeholder:text-slate-400 focus:outline-none"
                  />
                  <button
                    type="submit"
                    className="shrink-0 bg-[#1A73E8] hover:bg-[#1557B0] text-white px-5 sm:px-6 py-2.5 sm:py-3 rounded-full text-xs sm:text-sm font-semibold transition-colors flex items-center gap-1.5 cursor-pointer shadow-sm"
                  >
                    <span>Tìm kiếm</span>
                    <ArrowRight className="w-4 h-4" />
                  </button>
                </div>
              </form>

              {/* Autocomplete Dropdown */}
              {isOpenDropdown && searchTerm.trim().length > 0 && (
                <div className="absolute top-full left-0 right-0 mt-2 bg-white rounded-2xl shadow-2xl border border-slate-100 p-3 z-50 animate-in fade-in max-h-96 overflow-y-auto">
                  {hasResults ? (
                    <div className="space-y-3">
                      {/* Chuyên khoa matches */}
                      {matchedSpecialties.length > 0 && (
                        <div>
                          <p className="text-[11px] font-bold uppercase tracking-wider text-slate-400 px-3 py-1">
                            Chuyên khoa
                          </p>
                          {matchedSpecialties.map((s) => (
                            <button
                              key={s.id}
                              type="button"
                              onClick={() => {
                                setIsOpenDropdown(false);
                                navigate(ROUTES.searchPage('bac-si', { 'chuyen-khoa': s.slug }));
                              }}
                              className="flex items-center gap-3 w-full text-left px-3 py-2 rounded-xl hover:bg-slate-50 transition-colors cursor-pointer"
                            >
                              <div className="w-7 h-7 rounded-lg bg-blue-50 text-[#1A73E8] flex items-center justify-center text-xs font-bold">
                                {s.name.slice(0, 1)}
                              </div>
                              <span className="text-sm font-medium text-slate-800">{s.name}</span>
                            </button>
                          ))}
                        </div>
                      )}

                      {/* Bác sĩ matches */}
                      {matchedDoctors.length > 0 && (
                        <div className="pt-2 border-t border-slate-100">
                          <p className="text-[11px] font-bold uppercase tracking-wider text-slate-400 px-3 py-1">
                            Bác sĩ
                          </p>
                          {matchedDoctors.map((doc) => (
                            <button
                              key={doc.id}
                              type="button"
                              onClick={() => {
                                setIsOpenDropdown(false);
                                navigate(ROUTES.doctorDetail(doc.slug));
                              }}
                              className="flex items-center gap-3 w-full text-left px-3 py-2 rounded-xl hover:bg-slate-50 transition-colors cursor-pointer"
                            >
                              <DoctorAvatar src={doc.avatar} name={doc.fullName} size={32} />
                              <div className="truncate">
                                <p className="text-sm font-semibold text-slate-900">{doc.title} {doc.fullName}</p>
                                <p className="text-xs text-slate-500 truncate">{doc.workplace}</p>
                              </div>
                            </button>
                          ))}
                        </div>
                      )}

                      {/* Bệnh viện & Phòng khám matches */}
                      {matchedFacilities.length > 0 && (
                        <div className="pt-2 border-t border-slate-100">
                          <p className="text-[11px] font-bold uppercase tracking-wider text-slate-400 px-3 py-1">
                            Bệnh viện & Phòng khám
                          </p>
                          {matchedFacilities.map((fac) => (
                            <button
                              key={fac.id}
                              type="button"
                              onClick={() => {
                                setIsOpenDropdown(false);
                                navigate(ROUTES.facilityDetail(fac.type, fac.slug));
                              }}
                              className="flex items-center gap-3 w-full text-left px-3 py-2 rounded-xl hover:bg-slate-50 transition-colors cursor-pointer"
                            >
                              <Building2 className="w-5 h-5 text-emerald-600 shrink-0" />
                              <div className="truncate">
                                <p className="text-sm font-semibold text-slate-900">{fac.name}</p>
                                <p className="text-xs text-slate-500 truncate">{fac.address.full}</p>
                              </div>
                            </button>
                          ))}
                        </div>
                      )}
                    </div>
                  ) : (
                    <div className="text-center py-6 text-sm text-slate-500">
                      Không tìm thấy kết quả phù hợp cho &quot;{searchTerm}&quot;
                    </div>
                  )}
                </div>
              )}
            </div>

            {/* Trust highlights */}
            <div className="flex flex-wrap items-center gap-6 pt-2 text-xs text-slate-500">
              <span className="flex items-center gap-1.5 font-medium text-slate-700">
                <span className="w-2 h-2 rounded-full bg-emerald-500" />
                Phiếu khám điện tử có số thứ tự
              </span>
              <span className="flex items-center gap-1.5 font-medium text-slate-700">
                <span className="w-2 h-2 rounded-full bg-blue-500" />
                100% Bác sĩ xác thực chứng chỉ
              </span>
              <span className="flex items-center gap-1.5 font-medium text-slate-700">
                <span className="w-2 h-2 rounded-full bg-purple-500" />
                Hỗ trợ khám BHYT toàn quốc
              </span>
            </div>
          </div>

          {/* Right Column: Mobile App Mockup Preview */}
          <div className="lg:col-span-5 relative flex justify-center">
            <div className="relative w-full max-w-[340px] sm:max-w-[380px]">
              {/* Phone Frame */}
              <div className="relative rounded-[40px] border-[10px] border-slate-900 bg-white p-4 shadow-2xl overflow-hidden aspect-[9/18]">
                {/* Speaker pill notch */}
                <div className="absolute top-2 left-1/2 -translate-x-1/2 w-28 h-4 bg-slate-900 rounded-full z-20" />

                {/* Phone screen content preview */}
                <div className="pt-6 space-y-4">
                  <div className="flex items-center justify-between pb-2 border-b border-slate-100">
                    <span className="text-xs font-bold text-[#1A73E8]">MediBook App</span>
                    <span className="text-[10px] text-slate-400">9:41 AM</span>
                  </div>

                  {/* Mock Ticket in phone */}
                  <div className="bg-gradient-to-br from-blue-600 to-indigo-700 text-white rounded-2xl p-4 shadow-md space-y-2">
                    <div className="flex justify-between items-center text-[10px] opacity-80">
                      <span>PHIẾU KHÁM ĐIỆN TỬ</span>
                      <span className="font-mono">MDB-2611-001</span>
                    </div>
                    <div>
                      <p className="text-[10px] opacity-80">SỐ THỨ TỰ KHÁM</p>
                      <p className="text-4xl font-black tracking-tight">STT 03</p>
                    </div>
                    <div className="pt-2 border-t border-white/20 text-xs flex justify-between">
                      <div>
                        <p className="font-semibold">PGS. TS. BS Nguyễn Văn An</p>
                        <p className="text-[10px] opacity-80">Phòng 204 - Khoa Tim Mạch</p>
                      </div>
                      <div className="text-right">
                        <p className="font-bold">08:30</p>
                        <p className="text-[10px] opacity-80">Hôm nay</p>
                      </div>
                    </div>
                  </div>

                  {/* Mock Doctor Mini Card in phone */}
                  <div className="bg-slate-50 rounded-xl p-3 border border-slate-100 flex items-center gap-3">
                    <div className="w-10 h-10 rounded-full bg-blue-100 text-[#1A73E8] flex items-center justify-center font-bold text-xs shrink-0">
                      <Stethoscope className="w-5 h-5" />
                    </div>
                    <div>
                      <p className="text-xs font-bold text-slate-800">Đặt khám nhanh</p>
                      <p className="text-[11px] text-slate-500">Giữ chỗ ngay chỉ trong 1 phút</p>
                    </div>
                  </div>
                </div>
              </div>

              {/* Floating Badge 1 */}
              <div className="absolute -left-6 top-1/4 bg-white/95 backdrop-blur-md p-3.5 rounded-2xl shadow-xl border border-slate-100 flex items-center gap-3 animate-bounce [animation-duration:4s]">
                <div className="w-10 h-10 rounded-xl bg-emerald-50 text-emerald-600 flex items-center justify-center font-bold text-xs">
                  ✓
                </div>
                <div>
                  <p className="text-xs font-bold text-slate-900">Không phải chờ đợi</p>
                  <p className="text-[11px] text-slate-500">Vào thẳng phòng khám</p>
                </div>
              </div>

              {/* Floating Badge 2 */}
              <div className="absolute -right-6 bottom-16 bg-white/95 backdrop-blur-md p-3.5 rounded-2xl shadow-xl border border-slate-100 flex items-center gap-3 animate-pulse [animation-duration:3s]">
                <div className="w-10 h-10 rounded-xl bg-blue-50 text-[#1A73E8] flex items-center justify-center font-bold text-xs">
                  ★
                </div>
                <div>
                  <p className="text-xs font-bold text-slate-900">4.9 / 5.0 Đánh giá</p>
                  <p className="text-[11px] text-slate-500">Từ 250.000+ bệnh nhân</p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
  );
};
