import { useState, useEffect } from 'react';
import { Button } from '../../components/ui/Button';
import { Calendar, Clock, Check, Plus, AlertCircle } from 'lucide-react';
import { useToast } from '../../context/ToastContext';
import { useAuth } from '../../context/AuthContext';

interface ShiftConfig {
  id: string;
  dayOfWeek: number; // 1: Thứ 2 -> 7: CN
  dayName: string;
  enabled: boolean;
  morning: { enabled: boolean; from: string; to: string; maxPatients: number };
  afternoon: { enabled: boolean; from: string; to: string; maxPatients: number };
}

const INITIAL_SCHEDULE: ShiftConfig[] = [
  { id: '1', dayOfWeek: 1, dayName: 'Thứ Hai', enabled: true, morning: { enabled: true, from: '08:00', to: '11:30', maxPatients: 15 }, afternoon: { enabled: true, from: '13:30', to: '17:00', maxPatients: 15 } },
  { id: '2', dayOfWeek: 2, dayName: 'Thứ Ba', enabled: true, morning: { enabled: true, from: '08:00', to: '11:30', maxPatients: 15 }, afternoon: { enabled: true, from: '13:30', to: '17:00', maxPatients: 15 } },
  { id: '3', dayOfWeek: 3, dayName: 'Thứ Tư', enabled: true, morning: { enabled: true, from: '08:00', to: '11:30', maxPatients: 15 }, afternoon: { enabled: true, from: '13:30', to: '17:00', maxPatients: 15 } },
  { id: '4', dayOfWeek: 4, dayName: 'Thứ Năm', enabled: true, morning: { enabled: true, from: '08:00', to: '11:30', maxPatients: 15 }, afternoon: { enabled: true, from: '13:30', to: '17:00', maxPatients: 15 } },
  { id: '5', dayOfWeek: 5, dayName: 'Thứ Sáu', enabled: true, morning: { enabled: true, from: '08:00', to: '11:30', maxPatients: 15 }, afternoon: { enabled: true, from: '13:30', to: '17:00', maxPatients: 15 } },
  { id: '6', dayOfWeek: 6, dayName: 'Thứ Bảy', enabled: true, morning: { enabled: true, from: '08:00', to: '11:30', maxPatients: 10 }, afternoon: { enabled: false, from: '13:30', to: '17:00', maxPatients: 0 } },
  { id: '7', dayOfWeek: 7, dayName: 'Chủ Nhật', enabled: false, morning: { enabled: false, from: '08:00', to: '11:30', maxPatients: 0 }, afternoon: { enabled: false, from: '13:30', to: '17:00', maxPatients: 0 } },
];

export default function DoctorSchedulePage() {
  const { user } = useAuth();
  const storageKey = `medibook_doctor_schedule_${user?.doctorId || 'default'}`;
  const [schedule, setSchedule] = useState<ShiftConfig[]>(INITIAL_SCHEDULE);
  const [slotDuration, setSlotDuration] = useState(15);
  const { showToast } = useToast();

  useEffect(() => {
    try {
      const saved = localStorage.getItem(storageKey);
      if (saved) {
        const parsed = JSON.parse(saved);
        if (Array.isArray(parsed.schedule)) setSchedule(parsed.schedule);
        if (typeof parsed.slotDuration === 'number') setSlotDuration(parsed.slotDuration);
      }
    } catch {
      // Ignore malformed stored schedule
    }
  }, [storageKey]);

  const toggleDay = (index: number) => {
    setSchedule(prev => prev.map((item, i) => i === index ? { ...item, enabled: !item.enabled } : item));
  };

  const toggleMorning = (index: number) => {
    setSchedule(prev => prev.map((item, i) => i === index ? { ...item, morning: { ...item.morning, enabled: !item.morning.enabled } } : item));
  };

  const toggleAfternoon = (index: number) => {
    setSchedule(prev => prev.map((item, i) => i === index ? { ...item, afternoon: { ...item.afternoon, enabled: !item.afternoon.enabled } } : item));
  };

  const handleSave = () => {
    try {
      localStorage.setItem(storageKey, JSON.stringify({ schedule, slotDuration }));
      showToast('success', 'Đã lưu cấu hình lịch làm việc định kỳ tuần thành công!');
    } catch {
      showToast('error', 'Không thể lưu cấu hình lịch làm việc');
    }
  };

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">Cấu hình lịch khám</h1>
          <p className="text-sm text-gray-500">Thiết lập khung giờ và số lượng nhận bệnh nhân hàng tuần</p>
        </div>
        <Button onClick={handleSave}>
          <Check className="w-4 h-4 mr-2" />
          Lưu cấu hình
        </Button>
      </div>

      {/* Global Config Settings */}
      <div className="bg-white p-5 rounded-xl border border-gray-100 shadow-sm flex flex-wrap items-center justify-between gap-4">
        <div className="flex items-center gap-3">
          <Clock className="w-5 h-5 text-primary" />
          <div>
            <h4 className="font-semibold text-gray-900 text-sm">Thời lượng mỗi ca khám (Slot)</h4>
            <p className="text-xs text-gray-500">Hệ thống sẽ tự động phân bổ khung giờ theo thời lượng này</p>
          </div>
        </div>
        <div className="flex items-center gap-2">
          {[15, 20, 30].map(duration => (
            <button
              key={duration}
              onClick={() => setSlotDuration(duration)}
              className={`px-3 py-1.5 rounded-lg text-sm font-medium border transition-colors ${
                slotDuration === duration
                  ? 'bg-primary text-white border-primary'
                  : 'bg-gray-50 text-gray-700 border-gray-200 hover:bg-gray-100'
              }`}
            >
              {duration} phút
            </button>
          ))}
        </div>
      </div>

      {/* Schedule Table */}
      <div className="bg-white rounded-xl border border-gray-100 shadow-sm divide-y divide-gray-100 overflow-hidden">
        {schedule.map((day, idx) => (
          <div key={day.id} className={`p-4 sm:p-5 transition-colors ${day.enabled ? 'bg-white' : 'bg-gray-50/70'}`}>
            <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-4">
              <div className="flex items-center gap-4 min-w-[150px]">
                <label className="relative inline-flex items-center cursor-pointer">
                  <input
                    type="checkbox"
                    checked={day.enabled}
                    onChange={() => toggleDay(idx)}
                    className="sr-only peer"
                  />
                  <div className="w-11 h-6 bg-gray-200 peer-focus:outline-none rounded-full peer peer-checked:after:translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[2px] after:left-[2px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-5 after:w-5 after:transition-all peer-checked:bg-primary"></div>
                </label>
                <div>
                  <span className={`font-bold ${day.enabled ? 'text-gray-900' : 'text-gray-400'}`}>
                    {day.dayName}
                  </span>
                  <p className="text-xs text-gray-400">{day.enabled ? 'Đang nhận lịch' : 'Nghỉ làm việc'}</p>
                </div>
              </div>

              {day.enabled ? (
                <div className="grid grid-cols-1 md:grid-cols-2 gap-4 flex-1 max-w-3xl">
                  {/* Morning */}
                  <div className={`p-3 rounded-lg border text-sm flex items-center justify-between ${day.morning.enabled ? 'bg-blue-50/50 border-blue-200' : 'bg-gray-50 border-gray-200 opacity-60'}`}>
                    <div className="flex items-center gap-2">
                      <input
                        type="checkbox"
                        checked={day.morning.enabled}
                        onChange={() => toggleMorning(idx)}
                        className="rounded text-primary focus:ring-primary h-4 w-4"
                      />
                      <span className="font-medium text-gray-800">Buổi sáng:</span>
                      <span className="text-xs text-gray-600 font-mono">{day.morning.from} - {day.morning.to}</span>
                    </div>
                    <span className="text-xs text-primary font-medium">Tối đa {day.morning.maxPatients} ca</span>
                  </div>

                  {/* Afternoon */}
                  <div className={`p-3 rounded-lg border text-sm flex items-center justify-between ${day.afternoon.enabled ? 'bg-blue-50/50 border-blue-200' : 'bg-gray-50 border-gray-200 opacity-60'}`}>
                    <div className="flex items-center gap-2">
                      <input
                        type="checkbox"
                        checked={day.afternoon.enabled}
                        onChange={() => toggleAfternoon(idx)}
                        className="rounded text-primary focus:ring-primary h-4 w-4"
                      />
                      <span className="font-medium text-gray-800">Buổi chiều:</span>
                      <span className="text-xs text-gray-600 font-mono">{day.afternoon.from} - {day.afternoon.to}</span>
                    </div>
                    <span className="text-xs text-primary font-medium">Tối đa {day.afternoon.maxPatients} ca</span>
                  </div>
                </div>
              ) : (
                <div className="text-xs text-gray-400 italic">Không có lịch tiếp nhận bệnh nhân vào ngày này</div>
              )}
            </div>
          </div>
        ))}
      </div>

      <div className="p-4 bg-amber-50 border border-amber-200 rounded-xl flex items-start gap-3">
        <AlertCircle className="w-5 h-5 text-amber-600 flex-shrink-0 mt-0.5" />
        <p className="text-xs text-amber-800 leading-relaxed">
          <strong>Lưu ý quan trọng:</strong> Nếu bạn cần nghỉ đột xuất trong một ngày cụ thể đã có bệnh nhân đặt hẹn trước, vui lòng thông báo cho bộ phận Điều phối phòng khám hoặc hỗ trợ trực tuyến để chuyển lịch khám cho người bệnh kịp thời.
        </p>
      </div>
    </div>
  );
}
