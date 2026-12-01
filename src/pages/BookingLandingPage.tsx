import React, { useState, useEffect } from 'react';
import { useParams, Link, useNavigate } from 'react-router-dom';
import { Search, Stethoscope, Building2, Syringe, ShieldCheck, Clock, Award } from 'lucide-react';
import { Doctor, Facility, Specialty } from '../types';
import { DoctorService, FacilityService, SpecialtyService } from '../services/api';
import { SpecialtyIcon } from '../components/ui/SpecialtyIcon';
import { ImageWithFallback } from '../components/ui/ImageWithFallback';
import { DoctorAvatar } from '../components/ui/DoctorAvatar';
import { Button } from '../components/ui/Button';
import { ROUTES } from '../lib/routes';

export const BookingLandingPage: React.FC = () => {
  const { loai = 'bac-si' } = useParams<{ loai: string }>();
  const navigate = useNavigate();

  const [keyword, setKeyword] = useState('');
  const [doctors, setDoctors] = useState<Doctor[]>([]);
  const [facilities, setFacilities] = useState<Facility[]>([]);
  const [specialties, setSpecialties] = useState<Specialty[]>([]);

  useEffect(() => {
    const load = () => {
      Promise.all([
        DoctorService.getAll(),
        FacilityService.getAll(),
        SpecialtyService.getAll()
      ]).then(([d, f, s]) => {
        setDoctors(d);
        setFacilities(f);
        setSpecialties(s);
      });
    };
    load();

    const handleStorageUpdate = (e: Event) => {
      const customEvt = e as CustomEvent;
      if (customEvt.detail?.key === 'FACILITIES' || customEvt.detail?.key === 'DOCTORS') {
        load();
      }
    };
    window.addEventListener('medibook:storage_updated', handleStorageUpdate);
    return () => window.removeEventListener('medibook:storage_updated', handleStorageUpdate);
  }, [loai]);

  const config = {
    'bac-si': {
      title: 'Đặt khám Bác sĩ',
      subtitle: `Đặt khám với hơn ${doctors.length || 60}+ bác sĩ đã kết nối chính thức để có số thứ tự và khung giờ khám trước`,
      searchPlaceholder: 'Tìm tên bác sĩ, chuyên khoa, học hàm...',
      targetType: 'DOCTOR'
    },
    'benh-vien': {
      title: 'Đặt khám Bệnh viện',
      subtitle: 'Đặt khám tại các bệnh viện công lập và quốc tế hàng đầu, nhận kết quả và thanh toán thuận tiện',
      searchPlaceholder: 'Tìm tên bệnh viện, địa chỉ, chuyên khoa...',
      targetType: 'HOSPITAL'
    },
    'phong-kham': {
      title: 'Đặt khám Phòng khám',
      subtitle: 'Đa dạng phòng khám chuyên khoa Sản - Nhi, Da Liễu, Tiêu Hóa, Tai Mũi Họng uy tín',
      searchPlaceholder: 'Tìm phòng khám gần bạn...',
      targetType: 'CLINIC'
    },
    'tiem-chung': {
      title: 'Đặt lịch Tiêm chủng',
      subtitle: 'Trung tâm vắc xin chất lượng cao, đầy đủ chủng loại vắc xin cho trẻ em và người lớn',
      searchPlaceholder: 'Tìm trung tâm tiêm chủng hoặc tên vắc xin...',
      targetType: 'VACCINATION'
    }
  }[loai] || {
    title: 'Đặt khám Bác sĩ',
    subtitle: 'Đặt khám dễ dàng cùng MediBook',
    searchPlaceholder: 'Tìm kiếm...',
    targetType: 'DOCTOR'
  };

  const handleSearch = (e: React.FormEvent) => {
    e.preventDefault();
    navigate(ROUTES.searchPage(loai, { keyword }));
  };

  const serviceNav = [
    { key: 'bac-si', label: 'Bác sĩ', icon: <Stethoscope className="w-5 h-5" />, to: ROUTES.bookingCategory('bac-si') },
    { key: 'benh-vien', label: 'Bệnh viện', icon: <Building2 className="w-5 h-5" />, to: ROUTES.bookingCategory('benh-vien') },
    { key: 'phong-kham', label: 'Phòng khám', icon: <Building2 className="w-5 h-5" />, to: ROUTES.bookingCategory('phong-kham') },
    { key: 'tiem-chung', label: 'Tiêm chủng', icon: <Syringe className="w-5 h-5" />, to: ROUTES.bookingCategory('tiem-chung') }
  ];

  return (
    <div className="space-y-12 pb-16">
      {/* Category Hero */}
      <section className="bg-gradient-to-b from-blue-50/80 to-white pt-10 pb-14 border-b border-slate-100">
        <div className="max-w-[1240px] mx-auto px-4 sm:px-6 text-center space-y-6">
          <h1 className="text-3xl sm:text-4xl font-extrabold text-slate-900 tracking-tight">
            {config.title}
          </h1>
          <p className="text-sm sm:text-base text-slate-600 max-w-2xl mx-auto leading-relaxed">
            {config.subtitle}
          </p>

          {/* Quick Search */}
          <form onSubmit={handleSearch} className="max-w-xl mx-auto">
            <div className="flex items-center bg-white rounded-full shadow-lg border border-slate-200 p-1.5 pl-5">
              <Search className="w-5 h-5 text-slate-400 mr-2.5 shrink-0" />
              <input
                type="text"
                value={keyword}
                onChange={(e) => setKeyword(e.target.value)}
                placeholder={config.searchPlaceholder}
                className="w-full bg-transparent text-sm text-slate-900 focus:outline-none placeholder:text-slate-400"
              />
              <Button type="submit" size="sm" variant="primary">
                Tìm kiếm
              </Button>
            </div>
          </form>

          {/* 4 Category Switcher Strip */}
          <div className="flex items-center justify-center gap-3 pt-4 overflow-x-auto no-scrollbar">
            {serviceNav.map((s) => (
              <Link
                key={s.key}
                to={`/dat-kham/${s.key}`}
                className={`flex items-center gap-2 px-4 py-2 rounded-full text-xs sm:text-sm font-semibold transition-all ${
                  loai === s.key
                    ? 'bg-[#1A73E8] text-white shadow-md'
                    : 'bg-white text-slate-700 hover:bg-slate-50 border border-slate-200'
                }`}
              >
                {s.icon}
                <span>Đặt khám {s.label}</span>
              </Link>
            ))}
          </div>
        </div>
      </section>

      {/* Featured Items Section */}
      <section className="max-w-[1240px] mx-auto px-4 sm:px-6">
        <div className="flex items-center justify-between mb-6">
          <div>
            <h2 className="text-xl sm:text-2xl font-bold text-slate-900">
              {loai === 'bac-si' ? 'Bác sĩ nổi bật' : 'Cơ sở y tế được đánh giá cao'}
            </h2>
            <p className="text-xs sm:text-sm text-slate-500 mt-0.5">
              Được người bệnh tin tưởng và đặt lịch nhiều nhất
            </p>
          </div>
          <Link
            to={`/dat-kham/${loai}/tim-kiem`}
            className="text-xs sm:text-sm font-semibold text-[#1A73E8] hover:underline"
          >
            Xem tất cả ({loai === 'bac-si' ? doctors.length : facilities.filter((f) => f.type === config.targetType).length}) &rarr;
          </Link>
        </div>

        {loai === 'bac-si' ? (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
            {doctors.slice(0, 8).map((doc) => (
              <div
                key={doc.id}
                className="bg-white rounded-2xl p-5 border border-slate-100 shadow-sm card-hover flex flex-col justify-between"
              >
                <div className="flex flex-col items-center text-center">
                  <div className="mb-3">
                    <DoctorAvatar
                      src={doc.avatar}
                      name={doc.fullName}
                      alt={doc.fullName}
                      size={80}
                      isVerified={doc.isVerified}
                    />
                  </div>
                  <h3 className="text-sm font-bold text-slate-900 line-clamp-1 hover:text-[#1A73E8]">
                    <Link to={`/dat-kham/bac-si/${doc.slug}`}>
                      {doc.title} {doc.fullName}
                    </Link>
                  </h3>
                  <p className="text-xs text-[#1A73E8] font-medium my-1">{doc.position}</p>
                  <p className="text-xs text-slate-500 line-clamp-2 min-h-[32px]">{doc.workplace}</p>
                  <div className="w-full pt-2 mt-2 border-t border-slate-100 flex justify-between text-xs text-slate-600">
                    <span>Giá khám:</span>
                    <strong className="text-slate-900">{doc.price.toLocaleString('vi-VN')} đ</strong>
                  </div>
                </div>

                <div className="mt-4">
                  <Button
                    size="sm"
                    variant="primary"
                    className="w-full"
                    onClick={() => navigate(ROUTES.doctorDetail(doc.slug))}
                  >
                    Đặt khám ngay
                  </Button>
                </div>
              </div>
            ))}
          </div>
        ) : (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-5">
            {facilities
              .filter((f) => (loai === 'benh-vien' ? f.type === 'HOSPITAL' : loai === 'tiem-chung' ? f.type === 'VACCINATION' : f.type === 'CLINIC'))
              .slice(0, 6)
              .map((fac) => (
                <div
                  key={fac.id}
                  onClick={() => navigate(ROUTES.facilityDetail(loai, fac.slug))}
                  className="bg-white rounded-2xl overflow-hidden border border-slate-100 shadow-sm card-hover cursor-pointer group flex flex-col justify-between"
                >
                  <div>
                    <div className="h-44 w-full overflow-hidden bg-slate-100 relative">
                      <ImageWithFallback
                        src={fac.coverImage}
                        alt={fac.name}
                        fallbackType="facility"
                        className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
                      />
                    </div>
                    <div className="p-4 space-y-1.5">
                      <h3 className="text-sm font-bold text-slate-900 group-hover:text-[#1A73E8] transition-colors line-clamp-1">
                        {fac.name}
                      </h3>
                      <p className="text-xs text-slate-500 line-clamp-2">{fac.address.full}</p>
                    </div>
                  </div>
                  <div className="p-4 pt-0">
                    <span className="text-xs font-semibold text-[#1A73E8] group-hover:underline">
                      Xem chi tiết & Đặt khám &rarr;
                    </span>
                  </div>
                </div>
              ))}
          </div>
        )}
      </section>

      {/* Specialties section */}
      <section className="max-w-[1240px] mx-auto px-4 sm:px-6">
        <div className="mb-6">
          <h2 className="text-xl sm:text-2xl font-bold text-slate-900">
            Khám theo chuyên khoa
          </h2>
          <p className="text-xs sm:text-sm text-slate-500 mt-0.5">
            Lựa chọn chuyên khoa phù hợp với triệu chứng của bạn
          </p>
        </div>

        <div className="grid grid-cols-3 sm:grid-cols-4 lg:grid-cols-6 gap-3">
          {specialties.slice(0, 12).map((s) => (
            <button
              key={s.id}
              onClick={() => navigate(ROUTES.searchPage(loai, { 'chuyen-khoa': s.slug }))}
              className="bg-white rounded-2xl p-4 border border-slate-100 shadow-xs hover:shadow-md transition-all flex flex-col items-center text-center cursor-pointer group"
            >
              <SpecialtyIcon iconName={s.iconName} name={s.name} colorBg={s.colorBg} size={64} />
              <span className="text-xs font-bold text-slate-800 group-hover:text-[#1A73E8] mt-2 line-clamp-1">
                {s.name}
              </span>
            </button>
          ))}
        </div>
      </section>

      {/* Reassurance banner carousel: "An tâm tìm và đặt bác sĩ" */}
      <section className="max-w-[1240px] mx-auto px-4 sm:px-6">
        <div className="bg-gradient-to-r from-blue-600 to-indigo-700 text-white rounded-3xl p-8 sm:p-10 shadow-lg">
          <div className="max-w-2xl space-y-4">
            <span className="text-xs font-bold uppercase tracking-wider text-blue-200">
              Cam kết dịch vụ từ MediBook
            </span>
            <h3 className="text-2xl sm:text-3xl font-extrabold tracking-tight">
              An tâm tìm và đặt lịch khám
            </h3>
            <p className="text-sm text-blue-100 leading-relaxed">
              Chỉ với 1 phút thao tác trên website hoặc ứng dụng, phiếu khám kèm số thứ tự và khung giờ dự kiến của bạn được xác nhận tức thì. Bác sĩ tiếp đón đúng giờ, không lo chen lấn hay chờ đợi mệt mỏi.
            </p>
            <div className="grid grid-cols-1 sm:grid-cols-3 gap-4 pt-4 text-xs font-semibold">
              <div className="flex items-center gap-2">
                <ShieldCheck className="w-5 h-5 text-emerald-300" />
                <span>100% Bác sĩ chính thức</span>
              </div>
              <div className="flex items-center gap-2">
                <Clock className="w-5 h-5 text-blue-200" />
                <span>Chủ động chọn giờ hẹn</span>
              </div>
              <div className="flex items-center gap-2">
                <Award className="w-5 h-5 text-amber-300" />
                <span>Đổi/hủy lịch linh hoạt</span>
              </div>
            </div>
          </div>
        </div>
      </section>
    </div>
  );
};
