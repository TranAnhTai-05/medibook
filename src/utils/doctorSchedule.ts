export interface ShiftPeriodConfig {
  enabled: boolean;
  from: string;
  to: string;
  maxPatients: number;
}

export interface DoctorDaySchedule {
  id: string;
  dayOfWeek: number; // 1 = Thứ Hai ... 6 = Thứ Bảy, 7 = Chủ Nhật
  dayName: string;
  enabled: boolean;
  morning: ShiftPeriodConfig;
  afternoon: ShiftPeriodConfig;
}

export interface DoctorWeeklySchedule {
  doctorId?: string;
  slotDuration: number; // minutes: 15, 20, 30
  schedule: DoctorDaySchedule[];
  updatedAt?: string;
}

export const DEFAULT_DOCTOR_DAYS: DoctorDaySchedule[] = [
  {
    id: '1',
    dayOfWeek: 1,
    dayName: 'Thứ Hai',
    enabled: true,
    morning: { enabled: true, from: '08:00', to: '11:30', maxPatients: 15 },
    afternoon: { enabled: true, from: '13:30', to: '17:00', maxPatients: 15 }
  },
  {
    id: '2',
    dayOfWeek: 2,
    dayName: 'Thứ Ba',
    enabled: true,
    morning: { enabled: true, from: '08:00', to: '11:30', maxPatients: 15 },
    afternoon: { enabled: true, from: '13:30', to: '17:00', maxPatients: 15 }
  },
  {
    id: '3',
    dayOfWeek: 3,
    dayName: 'Thứ Tư',
    enabled: true,
    morning: { enabled: true, from: '08:00', to: '11:30', maxPatients: 15 },
    afternoon: { enabled: true, from: '13:30', to: '17:00', maxPatients: 15 }
  },
  {
    id: '4',
    dayOfWeek: 4,
    dayName: 'Thứ Năm',
    enabled: true,
    morning: { enabled: true, from: '08:00', to: '11:30', maxPatients: 15 },
    afternoon: { enabled: true, from: '13:30', to: '17:00', maxPatients: 15 }
  },
  {
    id: '5',
    dayOfWeek: 5,
    dayName: 'Thứ Sáu',
    enabled: true,
    morning: { enabled: true, from: '08:00', to: '11:30', maxPatients: 15 },
    afternoon: { enabled: true, from: '13:30', to: '17:00', maxPatients: 15 }
  },
  {
    id: '6',
    dayOfWeek: 6,
    dayName: 'Thứ Bảy',
    enabled: true,
    morning: { enabled: true, from: '08:00', to: '11:30', maxPatients: 10 },
    afternoon: { enabled: false, from: '13:30', to: '17:00', maxPatients: 0 }
  },
  {
    id: '7',
    dayOfWeek: 7,
    dayName: 'Chủ Nhật',
    enabled: false,
    morning: { enabled: false, from: '08:00', to: '11:30', maxPatients: 0 },
    afternoon: { enabled: false, from: '13:30', to: '17:00', maxPatients: 0 }
  }
];

export function createDefaultDoctorSchedule(doctorId?: string): DoctorWeeklySchedule {
  return {
    doctorId,
    slotDuration: 30,
    schedule: DEFAULT_DOCTOR_DAYS.map((d) => ({
      ...d,
      morning: { ...d.morning },
      afternoon: { ...d.afternoon }
    }))
  };
}

/**
 * Convert YYYY-MM-DD (local calendar date) to ISO day of week:
 * 1 = Monday (Thứ Hai) ... 6 = Saturday (Thứ Bảy), 7 = Sunday (Chủ Nhật)
 */
export function getIsoDayOfWeek(dateStr: string): number {
  const parts = String(dateStr || '').split('-').map(Number);
  if (parts.length !== 3 || parts.some((n) => Number.isNaN(n))) {
    const jsNow = new Date().getDay();
    return jsNow === 0 ? 7 : jsNow;
  }
  const dt = new Date(parts[0], parts[1] - 1, parts[2]);
  const jsDay = dt.getDay(); // 0 = Sun, 1 = Mon ... 6 = Sat
  return jsDay === 0 ? 7 : jsDay;
}

export function getLocalDateStr(offsetDays = 0): string {
  const d = new Date();
  d.setDate(d.getDate() + offsetDays);
  const year = d.getFullYear();
  const month = String(d.getMonth() + 1).padStart(2, '0');
  const day = String(d.getDate()).padStart(2, '0');
  return `${year}-${month}-${day}`;
}

function parseTimeToMinutes(timeStr: string, fallbackMinutes: number): number {
  const [h, m] = String(timeStr || '').split(':').map(Number);
  if (Number.isNaN(h) || Number.isNaN(m)) return fallbackMinutes;
  return h * 60 + m;
}

function formatMinutesToTime(totalMinutes: number): string {
  const h = Math.floor(totalMinutes / 60);
  const m = totalMinutes % 60;
  return `${String(h).padStart(2, '0')}:${String(m).padStart(2, '0')}`;
}

function generateShiftSlots(
  from: string,
  to: string,
  stepMinutes: number,
  fallbackFrom: number,
  fallbackTo: number
): string[] {
  const step = [15, 20, 30, 45, 60].includes(stepMinutes) ? stepMinutes : 30;
  const start = parseTimeToMinutes(from, fallbackFrom);
  const end = parseTimeToMinutes(to, fallbackTo);
  if (end <= start) return [];

  const slots: string[] = [];
  for (let t = start; t + step <= end; t += step) {
    slots.push(`${formatMinutesToTime(t)} - ${formatMinutesToTime(t + step)}`);
  }
  return slots;
}

export function getDayConfigForDate(
  dateStr: string,
  weeklySchedule?: DoctorWeeklySchedule | null
): DoctorDaySchedule | null {
  if (!weeklySchedule || !Array.isArray(weeklySchedule.schedule) || weeklySchedule.schedule.length === 0) {
    return null;
  }
  const isoDow = getIsoDayOfWeek(dateStr);
  return weeklySchedule.schedule.find((d) => Number(d.dayOfWeek) === isoDow) || null;
}

export function computeSlotsForDate(
  dateStr: string,
  weeklySchedule?: DoctorWeeklySchedule | null
): { morning: string[]; afternoon: string[]; isBusy: boolean } {
  if (!weeklySchedule) {
    return {
      morning: ['08:00 - 08:30', '08:30 - 09:00', '09:00 - 09:30', '09:30 - 10:00', '10:00 - 10:30'],
      afternoon: ['14:00 - 14:30', '14:30 - 15:00', '15:00 - 15:30', '15:30 - 16:00'],
      isBusy: false
    };
  }

  const dayCfg = getDayConfigForDate(dateStr, weeklySchedule);
  if (!dayCfg || !dayCfg.enabled) {
    return { morning: [], afternoon: [], isBusy: true };
  }

  const duration = Number(weeklySchedule.slotDuration) || 30;
  const morning = dayCfg.morning?.enabled
    ? generateShiftSlots(dayCfg.morning.from, dayCfg.morning.to, duration, 8 * 60, 11 * 60 + 30)
    : [];
  const afternoon = dayCfg.afternoon?.enabled
    ? generateShiftSlots(dayCfg.afternoon.from, dayCfg.afternoon.to, duration, 13 * 60 + 30, 17 * 60)
    : [];

  return {
    morning,
    afternoon,
    isBusy: morning.length === 0 && afternoon.length === 0
  };
}

export function findFirstAvailableDate(
  weeklySchedule?: DoctorWeeklySchedule | null,
  daysCount = 14
): string | null {
  for (let i = 0; i < daysCount; i++) {
    const dateStr = getLocalDateStr(i);
    const { isBusy } = computeSlotsForDate(dateStr, weeklySchedule);
    if (!isBusy) return dateStr;
  }
  return null;
}
