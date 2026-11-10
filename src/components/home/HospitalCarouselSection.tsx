import React, { useRef, useState, useEffect } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { ChevronLeft, ChevronRight, MapPin, Clock } from 'lucide-react';
import { Facility } from '../../types';
import { ImageWithFallback } from '../ui/ImageWithFallback';
import { Skeleton } from '../ui/Skeleton';
import { ROUTES } from '../../lib/routes';

interface HospitalCarouselSectionProps {
  hospitals: Facility[];
  isLoading?: boolean;
}

export const HospitalCarouselSection: React.FC<HospitalCarouselSectionProps> = ({
  hospitals,
  isLoading = false
}) => {
  const scrollRef = useRef<HTMLDivElement>(null);
  const navigate = useNavigate();
  const [canScrollLeft, setCanScrollLeft] = useState(false);
  const [canScrollRight, setCanScrollRight] = useState(true);
  const [scrollProgress, setScrollProgress] = useState(0);

  const checkScroll = () => {
    if (scrollRef.current) {
      const { scrollLeft, scrollWidth, clientWidth } = scrollRef.current;
      setCanScrollLeft(scrollLeft > 10);
      setCanScrollRight(scrollLeft + clientWidth < scrollWidth - 10);

      const maxScroll = scrollWidth - clientWidth;
      if (maxScroll > 0) {
        setScrollProgress((scrollLeft / maxScroll) * 100);
      }
    }
  };

  useEffect(() => {
    checkScroll();
    const el = scrollRef.current;
    if (el) {
      el.addEventListener('scroll', checkScroll, { passive: true });
      window.addEventListener('resize', checkScroll);
    }
    return () => {
      if (el) el.removeEventListener('scroll', checkScroll);
      window.removeEventListener('resize', checkScroll);
    };
  }, [hospitals]);

  const scroll = (direction: 'left' | 'right') => {
    if (scrollRef.current) {
      const offset = direction === 'left' ? -370 : 370;
      scrollRef.current.scrollBy({ left: offset, behavior: 'smooth' });
    }
  };

  return (
    <section className="py-8 sm:py-12 bg-white/60 border-t border-slate-100">
      <div className="max-w-[1240px] mx-auto px-4 sm:px-6">
        {/* Header section: tiêu đề đậm căn trái + mô tả bên dưới; nút "Xem thêm >" dạng pill nền primary chữ trắng căn phải */}
        <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-4 mb-6">
          <div>
            <h2 className="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight text-left">
              Đặt khám bệnh viện
            </h2>
            <p className="text-sm text-slate-500 mt-1 text-left">
              Đặt khám và thanh toán để có phiếu khám (thời gian, số thứ tự) trước khi đi khám
            </p>
          </div>
          <div className="flex items-center gap-3 self-start sm:self-auto shrink-0">
            <Link
              to={ROUTES.searchPage('benh-vien')}
              className="inline-flex items-center gap-1.5 px-4 py-2 rounded-full bg-[#1A73E8] hover:bg-[#1557B0] text-white text-xs sm:text-sm font-semibold transition-all shadow-sm hover:shadow"
            >
              <span>Xem thêm</span>
              <ChevronRight className="w-4 h-4" />
            </Link>
          </div>
        </div>

        {/* Loading Skeleton */}
        {isLoading && (
          <div className="flex gap-5 overflow-hidden py-2">
            {[1, 2, 3].map((i) => (
              <div
                key={i}
                className="w-[350px] shrink-0 bg-white rounded-[12px] border border-slate-200 shadow-xs overflow-hidden flex flex-col justify-between"
              >
                <div>
                  <Skeleton className="h-[160px] w-full rounded-none" />
                  <div className="-mt-[70px] ml-5 relative z-10 w-[140px] h-[140px] rounded-[8px] bg-white p-2 border border-slate-200">
                    <Skeleton className="w-full h-full rounded-[6px]" />
                  </div>
                  <div className="p-5 space-y-3">
                    <Skeleton className="h-6 w-3/4" />
                    <Skeleton className="h-4 w-full" />
                  </div>
                </div>
                <div className="p-5 pt-0">
                  <Skeleton className="h-16 w-full" />
                </div>
              </div>
            ))}
          </div>
        )}

        {/* Empty State */}
        {!isLoading && hospitals.length === 0 && (
          <div className="bg-white rounded-[12px] border border-slate-200 p-8 text-center my-4">
            <p className="text-base font-semibold text-slate-700">
              Hiện chưa có bệnh viện nào trong danh sách hiển thị
            </p>
            <p className="text-sm text-slate-500 mt-1">
              Vui lòng quay lại sau hoặc liên hệ tổng đài 1900 2805 để được hỗ trợ
            </p>
          </div>
        )}

        {/* Carousel Container */}
        {!isLoading && hospitals.length > 0 && (
          <div className="relative group">
            {/* White circular shadow buttons at left / right */}
            {canScrollLeft && (
              <button
                onClick={() => scroll('left')}
                className="absolute -left-4 top-1/2 -translate-y-1/2 z-20 w-10 h-10 rounded-full bg-white shadow-lg border border-slate-200 flex items-center justify-center text-slate-700 hover:text-[#1A73E8] hover:bg-slate-50 transition-all cursor-pointer"
                aria-label="Cuộn sang trái"
              >
                <ChevronLeft className="w-5 h-5" />
              </button>
            )}

            {canScrollRight && (
              <button
                onClick={() => scroll('right')}
                className="absolute -right-4 top-1/2 -translate-y-1/2 z-20 w-10 h-10 rounded-full bg-white shadow-lg border border-slate-200 flex items-center justify-center text-slate-700 hover:text-[#1A73E8] hover:bg-slate-50 transition-all cursor-pointer"
                aria-label="Cuộn sang phải"
              >
                <ChevronRight className="w-5 h-5" />
              </button>
            )}

            {/* Carousel track - horizontal scroll, last card partially cut off */}
            <div
              ref={scrollRef}
              className="flex gap-5 overflow-x-auto py-3 px-1 scroll-smooth touch-pan-x items-stretch"
              style={{
                scrollbarWidth: 'none',
                msOverflowStyle: 'none',
                WebkitOverflowScrolling: 'touch'
              }}
            >
              {hospitals.map((hosp) => (
                <div
                  key={hosp.id}
                  onClick={() => navigate(ROUTES.facilityDetail('benh-vien', hosp.slug))}
                  className="group w-[350px] shrink-0 bg-white rounded-[12px] border border-slate-200 shadow-xs hover:shadow-lg transition-all duration-200 cursor-pointer flex flex-col justify-between overflow-hidden"
                >
                  <div>
                    {/* Ảnh cover cao 160px trên cùng (object-cover) */}
                    <div className="relative h-[160px] w-full overflow-hidden bg-slate-100">
                      <ImageWithFallback
                        src={hosp.coverImage}
                        alt={hosp.name}
                        fallbackType="facility"
                        className="w-full h-full object-cover transition-transform duration-500 group-hover:scale-105"
                      />
                    </div>

                    {/* Logo vuông nền trắng 140px, bo góc 8px, viền nhẹ, đặt đè lên mép dưới ảnh cover (lệch trái, margin-top âm) */}
                    <div className="-mt-[70px] ml-5 relative z-10 w-[140px] h-[140px] rounded-[8px] bg-white p-2.5 border border-slate-200 shadow-sm flex items-center justify-center">
                      <ImageWithFallback
                        src={hosp.logo}
                        alt={hosp.name}
                        fallbackType="facility"
                        className="w-full h-full object-contain rounded-[6px]"
                      />
                    </div>

                    {/* Tên bệnh viện (đậm, 20px; hover gạch chân màu primary), địa chỉ */}
                    <div className="px-5 pt-3 pb-4">
                      <h3 className="text-[20px] font-bold text-slate-900 group-hover:text-[#1A73E8] group-hover:underline transition-colors line-clamp-2 min-h-[56px] leading-tight">
                        {hosp.name}
                      </h3>
                      <p className="flex items-start gap-1.5 text-xs text-slate-500 mt-2 line-clamp-2 min-h-[32px]">
                        <MapPin className="w-3.5 h-3.5 text-slate-400 shrink-0 mt-0.5" />
                        <span>{hosp.address.full}</span>
                      </p>
                    </div>
                  </div>

                  {/* Giờ làm việc dạng bảng 2 cột căn đáy card: cột trái nhãn ("Thứ 2 đến Thứ 6, Buổi sáng:"), cột phải giờ ("7h00 - 11h00") */}
                  <div className="px-5 pb-5 pt-2 border-t border-slate-100 mt-auto bg-slate-50/60">
                    <div className="flex items-center gap-1.5 text-xs font-semibold text-slate-700 mb-2">
                      <Clock className="w-3.5 h-3.5 text-[#1A73E8]" />
                      <span>Thời gian khám bệnh:</span>
                    </div>
                    <div className="space-y-1.5 text-xs">
                      {hosp.workingHours && hosp.workingHours.length > 0 ? (
                        hosp.workingHours.slice(0, 2).map((wh, idx) => (
                          <div key={idx} className="flex items-center justify-between gap-2 text-slate-600">
                            <span className="text-slate-500 font-normal truncate">{wh.label}</span>
                            <span className="font-semibold text-slate-800 shrink-0">{wh.time}</span>
                          </div>
                        ))
                      ) : (
                        <div className="flex items-center justify-between text-slate-600">
                          <span className="text-slate-500">Thứ 2 đến Thứ 6, Buổi sáng:</span>
                          <span className="font-semibold text-slate-800">07:00 - 11:30</span>
                        </div>
                      )}
                    </div>
                  </div>
                </div>
              ))}

              {/* Spacer so the last card indicates scrollability */}
              <div className="w-3 shrink-0" aria-hidden="true" />
            </div>

            {/* Custom Thin Scrollbar Bar below carousel (track xám nhạt, thumb xám đậm) */}
            <div className="w-full bg-slate-100 h-1.5 rounded-full mt-4 overflow-hidden">
              <div
                className="bg-slate-400 h-full rounded-full transition-all duration-150"
                style={{
                  width: '32%',
                  transform: `translateX(${(scrollProgress * 2.1).toFixed(1)}%)`
                }}
              />
            </div>
          </div>
        )}
      </div>
    </section>
  );
};
