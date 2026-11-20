import React, { useRef, useState, useEffect } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { ChevronLeft, ChevronRight } from 'lucide-react';
import { Doctor } from '../../types';
import { ImageWithFallback } from '../ui/ImageWithFallback';
import { DoctorAvatar } from '../ui/DoctorAvatar';
import { Skeleton } from '../ui/Skeleton';

import { ROUTES } from '../../lib/routes';

interface DoctorCarouselSectionProps {
  doctors: Doctor[];
  isLoading?: boolean;
}

export const DoctorCarouselSection: React.FC<DoctorCarouselSectionProps> = ({
  doctors,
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
  }, [doctors]);

  const scroll = (direction: 'left' | 'right') => {
    if (scrollRef.current) {
      const offset = direction === 'left' ? -360 : 360;
      scrollRef.current.scrollBy({ left: offset, behavior: 'smooth' });
    }
  };

  return (
    <section className="py-8 sm:py-12 bg-white/40">
      <div className="max-w-[1240px] mx-auto px-4 sm:px-6">
        {/* Section Header: Tiêu đề đậm căn trái + mô tả bên dưới; Nút "Xem thêm >" dạng pill nền primary căn phải */}
        <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-4 mb-6">
          <div>
            <h2 className="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight text-left">
              Đội ngũ bác sĩ
            </h2>
            <p className="text-sm text-slate-500 mt-1 text-left">
              Khám phá và đặt lịch với các bác sĩ đang hoạt động trên MediBook
            </p>
          </div>
          <div className="flex items-center gap-3 self-start sm:self-auto shrink-0">
            <Link
              to={ROUTES.searchPage('bac-si')}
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
            {[1, 2, 3, 4].map((i) => (
              <div
                key={i}
                className="w-[340px] shrink-0 bg-white rounded-[12px] p-5 border border-slate-200 shadow-xs space-y-4"
              >
                <Skeleton className="w-[120px] h-[120px] rounded-full mx-auto" />
                <Skeleton className="h-6 w-3/4 mx-auto" />
                <Skeleton className="h-4 w-1/2 mx-auto" />
                <Skeleton className="h-4 w-5/6 mx-auto" />
                <div className="border-t border-slate-100 pt-3">
                  <Skeleton className="h-5 w-full" />
                </div>
              </div>
            ))}
          </div>
        )}

        {/* Empty State Fallback */}
        {!isLoading && doctors.length === 0 && (
          <div className="bg-white rounded-[12px] border border-slate-200 p-8 text-center my-4">
            <p className="text-base font-semibold text-slate-700">
              Hiện chưa có bác sĩ nào trong danh sách hiển thị
            </p>
            <p className="text-sm text-slate-500 mt-1">
              Vui lòng quay lại sau hoặc liên hệ tổng đài 1900 2805 để được hỗ trợ điều phối khám
            </p>
          </div>
        )}

        {/* Carousel Wrapper with Relative Navigation Buttons */}
        {!isLoading && doctors.length > 0 && (
          <div className="relative group">
            {/* Left Scroll Button */}
            {canScrollLeft && (
              <button
                onClick={() => scroll('left')}
                className="absolute -left-4 top-1/2 -translate-y-1/2 z-20 w-10 h-10 rounded-full bg-white shadow-lg border border-slate-200 flex items-center justify-center text-slate-700 hover:text-[#1A73E8] hover:bg-slate-50 transition-all cursor-pointer"
                aria-label="Cuộn sang trái"
              >
                <ChevronLeft className="w-5 h-5" />
              </button>
            )}

            {/* Right Scroll Button */}
            {canScrollRight && (
              <button
                onClick={() => scroll('right')}
                className="absolute -right-4 top-1/2 -translate-y-1/2 z-20 w-10 h-10 rounded-full bg-white shadow-lg border border-slate-200 flex items-center justify-center text-slate-700 hover:text-[#1A73E8] hover:bg-slate-50 transition-all cursor-pointer"
                aria-label="Cuộn sang phải"
              >
                <ChevronRight className="w-5 h-5" />
              </button>
            )}

            {/* Carousel Container */}
            <div
              ref={scrollRef}
              className="flex gap-5 overflow-x-auto py-3 px-1 scroll-smooth touch-pan-x"
              style={{
                scrollbarWidth: 'none',
                msOverflowStyle: 'none',
                WebkitOverflowScrolling: 'touch'
              }}
            >
              {doctors.map((doc) => {
                const specialtiesText = doc.specialtyIds && doc.specialtyIds.length > 0
                  ? doc.specialtyIds
                      .slice(0, 2)
                      .map((s) => s.replace(/-/g, ' '))
                      .map((s) => s.charAt(0).toUpperCase() + s.slice(1))
                      .join(' · ')
                  : 'Đa khoa';

                return (
                  <div
                    key={doc.id}
                    onClick={() => navigate(ROUTES.doctorDetail(doc.slug || doc.id))}
                    className="group/card w-[340px] shrink-0 bg-white rounded-[12px] p-5 border border-slate-200 shadow-xs hover:shadow-lg hover:-translate-y-1 transition-all duration-200 cursor-pointer flex flex-col justify-between"
                  >
                    <div className="flex flex-col items-center text-center">
                      {/* Avatar tròn 120px căn giữa ở trên, viền mỏng */}
                      <div className="relative mb-4">
                        <DoctorAvatar
                          src={doc.avatar}
                          name={doc.fullName}
                          alt={doc.fullName}
                          size={120}
                          isVerified={doc.isVerified}
                        />
                      </div>

                      {/* Bên dưới căn giữa: học vị + tên (đậm, 18px), hover đổi màu primary */}
                      <h3 className="text-[18px] font-bold text-slate-900 group-hover/card:text-[#1A73E8] transition-colors line-clamp-1 w-full px-1">
                        {doc.title} {doc.fullName}
                      </h3>

                      {/* Chuyên khoa (xám) */}
                      <p className="text-sm text-slate-500 mt-1 line-clamp-1">
                        {specialtiesText}
                      </p>

                      {/* Nơi công tác (xám) */}
                      <p className="text-sm text-slate-500 mt-0.5 line-clamp-2 min-h-[40px]">
                        {doc.workplace}
                      </p>
                    </div>

                    {/* Đáy card ngăn bằng đường kẻ ngang, dòng "Đặt lịch khám" đậm bên trái + icon chevron phải bên phải */}
                    <div className="border-t border-slate-200 pt-3.5 mt-4">
                      <div className="flex items-center justify-between text-[#1A73E8] font-bold text-sm group-hover/card:translate-x-0.5 transition-transform">
                        <span>Đặt lịch khám</span>
                        <ChevronRight className="w-4 h-4" />
                      </div>
                    </div>
                  </div>
                );
              })}

              {/* Trailing spacer to suggest more content on overflow */}
              <div className="w-2 shrink-0" aria-hidden="true" />
            </div>

            {/* Custom Thin Scrollbar Bar below carousel */}
            <div className="w-full bg-slate-100 h-1.5 rounded-full mt-3 overflow-hidden">
              <div
                className="bg-slate-400 h-full rounded-full transition-all duration-150"
                style={{
                  width: '30%',
                  transform: `translateX(${(scrollProgress * 2.3).toFixed(1)}%)`
                }}
              />
            </div>
          </div>
        )}
      </div>
    </section>
  );
};
