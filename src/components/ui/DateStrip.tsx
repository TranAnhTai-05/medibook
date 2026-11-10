import React from 'react';

interface DateStripProps {
  selectedDate: string; // YYYY-MM-DD
  onSelectDate: (date: string) => void;
  daysCount?: number; // default 14
}

export const DateStrip: React.FC<DateStripProps> = ({
  selectedDate,
  onSelectDate,
  daysCount = 14
}) => {
  const dates = Array.from({ length: daysCount }).map((_, i) => {
    const d = new Date();
    d.setDate(d.getDate() + i);
    const dateStr = d.toISOString().split('T')[0];
    const dayOfMonth = d.getDate();
    const month = d.getMonth() + 1;
    const dayOfWeek = d.getDay();

    const dayLabels = ['CN', 'T2', 'T3', 'T4', 'T5', 'T6', 'T7'];
    const label = i === 0 ? 'Hôm nay' : i === 1 ? 'Ngày mai' : dayLabels[dayOfWeek];

    return {
      dateStr,
      label,
      dayFormatted: `${dayOfMonth}/${month}`,
      availableSlots: 6 + ((dayOfMonth * 3) % 8)
    };
  });

  return (
    <div className="flex items-center gap-2 overflow-x-auto no-scrollbar py-2 px-1">
      {dates.map((item) => {
        const isSelected = item.dateStr === selectedDate;
        return (
          <button
            key={item.dateStr}
            type="button"
            onClick={() => onSelectDate(item.dateStr)}
            className={`flex flex-col items-center justify-center min-w-[76px] py-2.5 px-2 rounded-xl transition-all duration-200 cursor-pointer border ${
              isSelected
                ? 'bg-[#1A73E8] text-white border-[#1A73E8] shadow-md shadow-blue-500/20 scale-[1.02]'
                : 'bg-white text-slate-700 border-slate-200 hover:border-blue-300 hover:bg-blue-50/30'
            }`}
          >
            <span
              className={`text-[12px] font-semibold uppercase tracking-wider ${
                isSelected ? 'text-blue-100' : 'text-slate-500'
              }`}
            >
              {item.label}
            </span>
            <span
              className={`text-sm font-bold my-0.5 ${
                isSelected ? 'text-white' : 'text-slate-800'
              }`}
            >
              {item.dayFormatted}
            </span>
            <span
              className={`text-[11px] ${
                isSelected ? 'text-blue-100' : 'text-emerald-600 font-medium'
              }`}
            >
              {item.availableSlots} chỗ
            </span>
          </button>
        );
      })}
    </div>
  );
};
