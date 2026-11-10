import React, { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { ChevronDown, ChevronUp, ChevronRight } from 'lucide-react';
import { Specialty } from '../../types';
import { SpecialtyIcon } from '../ui/SpecialtyIcon';
import { Skeleton } from '../ui/Skeleton';
import { ROUTES } from '../../lib/routes';

interface SpecialtiesSectionProps {
  specialties: Specialty[];
  isLoading?: boolean;
}

export const SpecialtiesSection: React.FC<SpecialtiesSectionProps> = ({
  specialties,
  isLoading = false
}) => {
  const [isExpanded, setIsExpanded] = useState(false);
  const navigate = useNavigate();

  const displayedList = isExpanded ? specialties : specialties.slice(0, 24);

  return (
    <section className="py-10 sm:py-14 bg-white/70 border-y border-slate-100">
      <div className="max-w-[1240px] mx-auto px-4 sm:px-6">
        {/* Header section: tiêu đề đậm căn trái + mô tả bên dưới; nút "Xem thêm >" dạng pill */}
        <div className="flex flex-col sm:flex-row sm:items-end justify-between gap-4 mb-8">
          <div>
            <h2 className="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight text-left">
              Khám theo chuyên khoa
            </h2>
            <p className="text-sm text-slate-500 mt-1 text-left">
              Đầy đủ hơn 40 chuyên khoa y tế chuyên sâu cùng đội ngũ chuyên gia đầu ngành
            </p>
          </div>
          <div className="self-start sm:self-auto shrink-0">
            <button
              onClick={() => setIsExpanded(!isExpanded)}
              className="inline-flex items-center gap-1.5 px-4 py-2 rounded-full bg-[#1A73E8] hover:bg-[#1557B0] text-white text-xs sm:text-sm font-semibold transition-all shadow-sm hover:shadow cursor-pointer"
            >
              <span>{isExpanded ? 'Thu gọn' : 'Xem tất cả 40+ chuyên khoa'}</span>
              {isExpanded ? <ChevronUp className="w-4 h-4" /> : <ChevronRight className="w-4 h-4" />}
            </button>
          </div>
        </div>

        {/* Loading Skeleton */}
        {isLoading && (
          <div className="grid grid-cols-3 sm:grid-cols-4 lg:grid-cols-6 gap-3 sm:gap-4">
            {Array.from({ length: 12 }).map((_, idx) => (
              <div
                key={idx}
                className="flex flex-col items-center justify-center p-4 rounded-2xl bg-white border border-slate-100 space-y-3"
              >
                <Skeleton className="w-[76px] h-[76px] rounded-full" />
                <Skeleton className="h-4 w-3/4" />
                <Skeleton className="h-3 w-1/2" />
              </div>
            ))}
          </div>
        )}

        {/* Empty State Fallback */}
        {!isLoading && specialties.length === 0 && (
          <div className="bg-white rounded-[12px] border border-slate-200 p-8 text-center my-4">
            <p className="text-base font-semibold text-slate-700">
              Hiện chưa có chuyên khoa nào được tải
            </p>
            <p className="text-sm text-slate-500 mt-1">
              Vui lòng tải lại trang hoặc thử lại sau
            </p>
          </div>
        )}

        {/* Grid 6 columns desktop / 4 tablet / 3 mobile */}
        {!isLoading && specialties.length > 0 && (
          <div className="grid grid-cols-3 sm:grid-cols-4 lg:grid-cols-6 gap-3 sm:gap-4">
            {displayedList.map((spec) => (
              <button
                key={spec.id}
                onClick={() => navigate(ROUTES.searchPage('bac-si', { 'chuyen-khoa': spec.slug }))}
                className="group flex flex-col items-center justify-center p-3.5 sm:p-4 rounded-2xl bg-white/50 hover:bg-white hover:shadow-lg hover:shadow-blue-500/8 border border-slate-100/60 hover:border-slate-200 transition-all duration-250 cursor-pointer text-center"
              >
                <SpecialtyIcon
                  iconName={spec.iconName}
                  name={spec.name}
                  colorBg={spec.colorBg}
                  size={76}
                />
                <span className="text-xs sm:text-sm font-semibold text-slate-700 group-hover:text-[#1A73E8] mt-2.5 line-clamp-2 transition-colors">
                  {spec.name}
                </span>
                <span className="text-[11px] text-slate-400 mt-0.5 font-medium">
                  {spec.doctorCount} bác sĩ
                </span>
              </button>
            ))}
          </div>
        )}

        {/* Expand / Collapse Button if not expanded and count > 24 */}
        {!isLoading && specialties.length > 24 && (
          <div className="text-center mt-8">
            <button
              onClick={() => setIsExpanded(!isExpanded)}
              className="inline-flex items-center gap-1.5 px-6 py-2.5 rounded-full border border-slate-200 bg-white hover:bg-slate-50 text-xs sm:text-sm font-semibold text-slate-700 hover:text-[#1A73E8] shadow-xs hover:shadow transition-all cursor-pointer"
            >
              <span>{isExpanded ? 'Thu gọn danh sách' : `Xem thêm ${specialties.length - 24} chuyên khoa khác`}</span>
              {isExpanded ? <ChevronUp className="w-4 h-4" /> : <ChevronDown className="w-4 h-4" />}
            </button>
          </div>
        )}
      </div>
    </section>
  );
};
