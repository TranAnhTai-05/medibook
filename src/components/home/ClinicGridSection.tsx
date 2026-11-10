import React from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { ChevronRight, MapPin, Star } from 'lucide-react';
import { Facility } from '../../types';
import { ImageWithFallback } from '../ui/ImageWithFallback';
import { Skeleton } from '../ui/Skeleton';
import { ROUTES } from '../../lib/routes';

interface ClinicGridSectionProps {
  clinics: Facility[];
  isLoading?: boolean;
}

export const ClinicGridSection: React.FC<ClinicGridSectionProps> = ({
  clinics,
  isLoading = false
}) => {
  const navigate = useNavigate();

  return (
    <section className="py-10 bg-slate-50/50">
      <div className="max-w-[1240px] mx-auto px-4 sm:px-6">
        <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-4 mb-6">
          <div>
            <h2 className="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight text-left">
              Đặt khám phòng khám
            </h2>
            <p className="text-sm text-slate-500 mt-1 text-left">
              Đa dạng phòng khám uy tín với các chuyên khoa như Sản - Nhi, Tai Mũi Họng, Da Liễu, Tiêu Hoá...
            </p>
          </div>
          <Link
            to={ROUTES.searchPage('phong-kham')}
            className="inline-flex items-center gap-1.5 px-4 py-2 rounded-full bg-[#1A73E8] hover:bg-[#1557B0] text-white text-xs sm:text-sm font-semibold transition-all shadow-sm hover:shadow self-start sm:self-auto shrink-0"
          >
            <span>Xem thêm</span>
            <ChevronRight className="w-4 h-4" />
          </Link>
        </div>

        {/* Loading Skeleton */}
        {isLoading && (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
            {[1, 2, 3, 4].map((i) => (
              <div key={i} className="bg-white rounded-2xl overflow-hidden border border-slate-100 shadow-sm p-4 space-y-3">
                <Skeleton className="h-44 w-full rounded-xl" />
                <Skeleton className="h-5 w-3/4" />
                <Skeleton className="h-4 w-full" />
              </div>
            ))}
          </div>
        )}

        {/* Empty State */}
        {!isLoading && clinics.length === 0 && (
          <div className="bg-white rounded-[12px] border border-slate-200 p-8 text-center my-4">
            <p className="text-base font-semibold text-slate-700">
              Hiện chưa có phòng khám nào trong danh sách
            </p>
            <p className="text-sm text-slate-500 mt-1">
              Vui lòng quay lại sau hoặc liên hệ tổng đài 1900 2805
            </p>
          </div>
        )}

        {/* 8 Cards Grid */}
        {!isLoading && clinics.length > 0 && (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
            {clinics.slice(0, 8).map((clinic) => (
              <div
                key={clinic.id}
                onClick={() => navigate(ROUTES.facilityDetail('phong-kham', clinic.slug))}
                className="bg-white rounded-[12px] overflow-hidden border border-slate-200 shadow-xs hover:shadow-lg hover:-translate-y-1 transition-all duration-200 cursor-pointer flex flex-col justify-between group"
              >
                <div>
                  <div className="h-40 w-full overflow-hidden bg-slate-100 relative">
                    <ImageWithFallback
                      src={clinic.coverImage}
                      alt={clinic.name}
                      fallbackType="facility"
                      className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
                    />
                    {/* Dark gradient overlay at bottom of photo for text contrast */}
                    <div className="absolute inset-x-0 bottom-0 h-12 bg-gradient-to-t from-black/45 via-black/15 to-transparent pointer-events-none z-2" />
                    <div className="absolute top-3 right-3 bg-white/95 backdrop-blur-xs px-2 py-0.5 rounded-md text-[11px] font-bold text-amber-600 flex items-center gap-1 shadow-xs border border-amber-100 z-10">
                      <Star className="w-3 h-3 fill-amber-500 text-amber-500" />
                      <span>{clinic.rating}</span>
                    </div>
                  </div>

                  <div className="p-4 space-y-2">
                    <h4 className="text-sm font-bold text-slate-900 line-clamp-2 group-hover:text-[#1A73E8] transition-colors leading-snug min-h-[40px]">
                      {clinic.name}
                    </h4>
                    <p className="flex items-start gap-1.5 text-xs text-slate-500 line-clamp-2 min-h-[32px]">
                      <MapPin className="w-3.5 h-3.5 text-slate-400 shrink-0 mt-0.5" />
                      <span>{clinic.address.full}</span>
                    </p>
                  </div>
                </div>

                <div className="p-4 pt-0 border-t border-slate-100 mt-2">
                  <div className="pt-2 flex items-center justify-between text-xs font-semibold text-[#1A73E8]">
                    <span>Đặt khám nhanh</span>
                    <ChevronRight className="w-3.5 h-3.5 group-hover:translate-x-0.5 transition-transform" />
                  </div>
                </div>
              </div>
            ))}
          </div>
        )}
      </div>
    </section>
  );
};
