import { useState, useEffect } from 'react';
import { Button } from '../../components/ui/Button';
import { Clock, Check, AlertCircle } from 'lucide-react';
import { useToast } from '../../context/ToastContext';
import { useAuth } from '../../context/AuthContext';
import { DoctorService } from '../../services/api';
import {
  DoctorDaySchedule,
  DEFAULT_DOCTOR_DAYS
} from '../../utils/doctorSchedule';

export default function DoctorSchedulePage() {
  const { user } = useAuth();
  const [doctorId, setDoctorId] = useState<string>(user?.doctorId || '');
  const [schedule, setSchedule] = useState<DoctorDaySchedule[]>(DEFAULT_DOCTOR_DAYS);
  const [slotDuration, setSlotDuration] = useState(30);
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const { showToast } = useToast();

  useEffect(() => {
    let active = true;

    async function loadDoctorSchedule() {
      setLoading(true);
      try {
        let resolvedId = user?.doctorId || '';
        if (!resolvedId && user?.email) {
          const allDocs = await DoctorService.getAll();
          const emailLower = user.email.trim().toLowerCase();
          const matched = allDocs.find(
            (d) =>
              d.userId === user.id ||
              (d.email && d.email.trim().toLowerCase() === emailLower)
          );
          if (matched) resolvedId = matched.id;
        }
        if (!active) return;

        const targetId = resolvedId || 'default';
        setDoctorId(targetId);

        const cfg = await DoctorService.getSchedule(targetId);
        if (!active) return;
        if (Array.isArray(cfg.schedule) && cfg.schedule.length > 0) {
          setSchedule(cfg.schedule);
        }
        if (typeof cfg.slotDuration === 'number' && cfg.slotDuration > 0) {
          setSlotDuration(cfg.slotDuration);
        }
      } catch (err) {
        console.warn('Could not load doctor schedule:', err);
      } finally {
        if (active) setLoading(false);
      }
    }

    loadDoctorSchedule();
    return () => {
      active = false;
    };
  }, [user?.doctorId, user?.email, user?.id]);

  const toggleDay = (index: number) => {
    setSchedule(prev =>
      prev.map((item, i) => {
        if (i !== index) return item;
        const nextEnabled = !item.enabled;
        // Nếu bật lại một ngày mà cả sáng & chiều đang tắt, tự mở buổi sáng mặc định
        if (nextEnabled && !item.morning.enabled && !item.afternoon.enabled) {
          return {
            ...item,
            enabled: true,
            morning: { ...item.morning, enabled: true, maxPatients: item.morning.maxPatients || 10 }
          };
        }
        return { ...item, enabled: nextEnabled };
      })
    );
  };

  const toggleMorning = (index: number) => {
    setSchedule(prev =>
      prev.map((item, i) =>
        i === index
          ? {
              ...item,
              morning: {
                ...item.morning,
                enabled: !item.morning.enabled,
                maxPatients: !item.morning.enabled ? (item.morning.maxPatients || 15) : 0
              }
            }
          : item
      )
    );
  };

  const toggleAfternoon = (index: number) => {
    setSchedule(prev =>
      prev.map((item, i) =>
        i === index
          ? {
              ...item,
              afternoon: {
                ...item.afternoon,
                enabled: !item.afternoon.enabled,
                maxPatients: !item.afternoon.enabled ? (item.afternoon.maxPatients || 15) : 0
              }
            }
          : item
      )
    );
  };

  const handleSave = async () => {
    if (saving) return;
    setSaving(true);
    try {
      const targetId = doctorId || user?.doctorId || 'default';
      await DoctorService.saveSchedule(targetId, {
        doctorId: targetId,
        schedule,
        slotDuration
      });
      showToast('success', 'Đã lưu cấu hình lịch làm việc! Các ngày tắt sẽ hiển thị "Bận" ở trang đặt khám.');
    } catch (err: any) {
      showToast('error', err?.message || 'Không thể lưu cấu hình lịch làm việc');
    } finally {
      setSaving(false);
    }
  };

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">Cấu hình lịch khám</h1>
          <p className="text-sm text-gray-500">Thiết lập khung giờ và số lượng nhận bệnh nhân hàng tuần</p>
        </div>
        <Button onClick={handleSave} isLoading={saving} disabled={saving || loading}>
          <Check className="w-4 h-4 mr-2" />
          {saving ? 'Đang lưu...' : 'Lưu cấu hình'}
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
