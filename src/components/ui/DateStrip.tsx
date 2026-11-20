import React from 'react';
import {
  DoctorWeeklySchedule,
  computeSlotsForDate
} from '../../utils/doctorSchedule';

interface DateStripProps {
  selectedDate: string; // YYYY-MM-DD
  onSelectDate: (date: string) => void;
  daysCount?: number; // default 14
  weeklySchedule?: DoctorWeeklySchedule | null;
}

export const DateStrip: React.FC<DateStripProps> = ({
  selectedDate,
  onSelectDate,
  daysCount = 14,
  weeklySchedule
}) => {
  const dates = Array.from({ length: daysCount }).map((_, i) => {
    const d = new Date();
    d.setDate(d.getDate() + i);
    const year = d.getFullYear();
    const month = d.getMonth() + 1;
    const dayOfMonth = d.getDate();
    const dateStr = `${year}-${String(month).padStart(2, '0')}-${String(dayOfMonth).padStart(2, '0')}`;
    const dayOfWeek = d.getDay();

    const dayLabels = ['CN', 'T2', 'T3', 'T4', 'T5', 'T6', 'T7'];
    const label = i === 0 ? 'Hôm nay' : i === 1 ? 'Ngày mai' : dayLabels[dayOfWeek];

    let availableSlots = 6 + ((dayOfMonth * 3) % 8);
    let isBusy = false;

    if (weeklySchedule) {
      const slotInfo = computeSlotsForDate(dateStr, weeklySchedule);
      isBusy = slotInfo.isBusy;
      availableSlots = slotInfo.morning.length + slotInfo.afternoon.length;
    }

    return {
      dateStr,
      label,
      dayFormatted: `${dayOfMonth}/${month}`,
      availableSlots,
      isBusy
    };
  });

  return (
    <div className="flex items-center gap-2 overflow-x-auto no-scrollbar py-2 px-1">
      {dates.map((item) => {
        const isSelected = !item.isBusy && item.dateStr === selectedDate;
        return (
          <button
            key={item.dateStr}
            type="button"
            disabled={item.isBusy}
            title={item.isBusy ? 'Bác sĩ nghỉ / bận vào ngày này' : `${item.availableSlots} khung giờ trống`}
            onClick={() => {
              if (!item.isBusy) onSelectDate(item.dateStr);
            }}
            className={`flex flex-col items-center justify-center min-w-[76px] py-2.5 px-2 rounded-xl transition-all duration-200 border ${
              item.isBusy
                ? 'bg-slate-100 text-slate-400 border-slate-200 cursor-not-allowed opacity-80'
                : isSelected
                ? 'bg-[#1A73E8] text-white border-[#1A73E8] shadow-md shadow-blue-500/20 scale-[1.02] cursor-pointer'
                : 'bg-white text-slate-700 border-slate-200 hover:border-blue-300 hover:bg-blue-50/30 cursor-pointer'
            }`}
          >
            <span
              className={`text-[12px] font-semibold uppercase tracking-wider ${
                item.isBusy
                  ? 'text-slate-400'
                  : isSelected
                  ? 'text-blue-100'
                  : 'text-slate-500'
              }`}
            >
              {item.label}
            </span>
            <span
              className={`text-sm font-bold my-0.5 ${
                item.isBusy
                  ? 'text-slate-400 line-through'
                  : isSelected
                  ? 'text-white'
                  : 'text-slate-800'
              }`}
            >
              {item.dayFormatted}
            </span>
            <span
              className={`text-[11px] ${
                item.isBusy
                  ? 'text-rose-500 font-semibold'
                  : isSelected
                  ? 'text-blue-100'
                  : 'text-emerald-600 font-medium'
              }`}
            >
              {item.isBusy ? 'Bận' : `${item.availableSlots} chỗ`}
            </span>
          </button>
        );
      })}
    </div>
  );
};
