import React, { useState, useEffect } from 'react';
import {
  Activity,
  Heart,
  Scale,
  Plus,
  FileText,
  Calendar,
  AlertCircle
} from 'lucide-react';
import {
  LineChart,
  Line,
  XAxis,
  YAxis,
  CartesianGrid,
  Tooltip,
  ResponsiveContainer
} from 'recharts';
import { useAuth } from '../../context/AuthContext';
import { HealthRecordService } from '../../services/api';
import { Button } from '../../components/ui/Button';
import { Modal } from '../../components/ui/Modal';
import { useToast } from '../../context/ToastContext';

interface MetricItem {
  id: string;
  type: string;
  value: {
    thu: number;
    truong: number;
    hr: number;
  };
  recordedAt: string;
}

export const AccountHealthPage: React.FC = () => {
  const { user } = useAuth();
  const { showToast } = useToast();

  const [metrics, setMetrics] = useState<MetricItem[]>([]);
  const [records, setRecords] = useState<any[]>([]);
  const [loading, setLoading] = useState(true);

  const [isAddMetricOpen, setIsAddMetricOpen] = useState(false);
  const [newSystolic, setNewSystolic] = useState('120');
  const [newDiastolic, setNewDiastolic] = useState('80');
  const [newHeartRate, setNewHeartRate] = useState('72');
  const [isSaving, setIsSaving] = useState(false);

  const loadHealthData = async () => {
    if (!user?.id) return;
    try {
      const [mList, rList] = await Promise.all([
        HealthRecordService.getMetrics(user.id),
        HealthRecordService.getRecords(user.id)
      ]);
      setMetrics(mList as MetricItem[]);
      setRecords(rList);
    } catch (err) {
      console.warn('Error loading health data:', err);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    loadHealthData();
  }, [user?.id]);

  const handleSaveMetric = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user?.id) return;

    setIsSaving(true);
    try {
      await HealthRecordService.saveMetric(user.id, 'BLOOD_PRESSURE', {
        thu: parseInt(newSystolic, 10) || 120,
        truong: parseInt(newDiastolic, 10) || 80,
        hr: parseInt(newHeartRate, 10) || 72
      });

      showToast('Đã lưu chỉ số sinh hiệu thành công vào hệ thống!', 'success');
      setIsAddMetricOpen(false);
      await loadHealthData();
    } catch (err: any) {
      showToast(err.message || 'Không thể lưu chỉ số', 'error');
    } finally {
      setIsSaving(false);
    }
  };

  const chartData = metrics.map((m) => {
    const d = new Date(m.recordedAt);
    return {
      date: `${d.getDate()}/${d.getMonth() + 1}`,
      thu: m.value?.thu || 120,
      truong: m.value?.truong || 80,
      hr: m.value?.hr || 72
    };
  });

  const latestMetric = metrics.length > 0 ? metrics[metrics.length - 1] : null;

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-xl font-bold text-slate-900">Hồ sơ & Chỉ số sức khỏe</h1>
          <p className="text-xs text-slate-500 mt-0.5">
            Theo dõi sinh hiệu thực tế và bệnh án điện tử từ các buổi khám tại MediBook
          </p>
        </div>
        <Button
          size="sm"
          variant="primary"
          leftIcon={<Plus className="w-4 h-4" />}
          onClick={() => setIsAddMetricOpen(true)}
        >
          Nhập chỉ số mới
        </Button>
      </div>

      {/* KPI Cards */}
      {latestMetric ? (
        <div className="grid grid-cols-1 sm:grid-cols-3 gap-4">
          <div className="bg-white rounded-2xl p-5 border border-slate-100 shadow-xs space-y-1">
            <div className="flex justify-between items-center text-slate-400">
              <span className="text-xs font-bold uppercase">Huyết áp gần nhất</span>
              <Activity className="w-4 h-4 text-[#1A73E8]" />
            </div>
            <p className="text-2xl font-black text-slate-900">
              {latestMetric.value?.thu}/{latestMetric.value?.truong}{' '}
              <span className="text-xs font-normal text-slate-500">mmHg</span>
            </p>
            <span className="text-xs text-emerald-600 font-semibold">● Đã ghi nhận</span>
          </div>

          <div className="bg-white rounded-2xl p-5 border border-slate-100 shadow-xs space-y-1">
            <div className="flex justify-between items-center text-slate-400">
              <span className="text-xs font-bold uppercase">Nhịp tim</span>
              <Heart className="w-4 h-4 text-rose-500" />
            </div>
            <p className="text-2xl font-black text-slate-900">
              {latestMetric.value?.hr || 72}{' '}
              <span className="text-xs font-normal text-slate-500">bpm</span>
            </p>
            <span className="text-xs text-slate-500 font-medium">Lúc nghỉ</span>
          </div>

          <div className="bg-white rounded-2xl p-5 border border-slate-100 shadow-xs space-y-1">
            <div className="flex justify-between items-center text-slate-400">
              <span className="text-xs font-bold uppercase">Số lần đo</span>
              <Scale className="w-4 h-4 text-purple-600" />
            </div>
            <p className="text-2xl font-black text-slate-900">
              {metrics.length} <span className="text-xs font-normal text-slate-500">lần</span>
            </p>
            <span className="text-xs text-blue-600 font-semibold">Theo dõi định kỳ</span>
          </div>
        </div>
      ) : null}

      {/* Chart Section */}
      {chartData.length > 0 ? (
        <div className="bg-white rounded-3xl p-6 border border-slate-100 shadow-xs space-y-4">
          <div className="flex justify-between items-center">
            <div>
              <h3 className="text-base font-bold text-slate-900">Diễn biến huyết áp theo thời gian</h3>
              <p className="text-xs text-slate-500">Tâm thu (Xanh dương) & Tâm trương (Xanh lá)</p>
            </div>
          </div>

          <div className="h-64 w-full pt-2">
            <ResponsiveContainer width="100%" height="100%">
              <LineChart data={chartData}>
                <CartesianGrid strokeDasharray="3 3" stroke="#f1f5f9" />
                <XAxis dataKey="date" stroke="#94a3b8" fontSize={11} />
                <YAxis domain={[60, 180]} stroke="#94a3b8" fontSize={11} />
                <Tooltip />
                <Line
                  type="monotone"
                  dataKey="thu"
                  name="Tâm thu"
                  stroke="#1A73E8"
                  strokeWidth={2.5}
                  dot={{ r: 4 }}
                />
                <Line
                  type="monotone"
                  dataKey="truong"
                  name="Tâm trương"
                  stroke="#16A34A"
                  strokeWidth={2.5}
                  dot={{ r: 4 }}
                />
              </LineChart>
            </ResponsiveContainer>
          </div>
        </div>
      ) : (
        <div className="bg-white rounded-3xl p-8 border border-slate-100 shadow-xs text-center space-y-3">
          <Activity className="w-12 h-12 text-slate-300 mx-auto stroke-[1.5]" />
          <h3 className="text-base font-bold text-slate-800">Chưa có dữ liệu chỉ số sinh hiệu</h3>
          <p className="text-xs text-slate-500 max-w-sm mx-auto">
            Bạn có thể tự ghi nhật ký huyết áp và nhịp tim hàng ngày để bác sĩ dễ dàng theo dõi tình trạng sức khỏe.
          </p>
          <Button
            size="sm"
            variant="outline"
            leftIcon={<Plus className="w-4 h-4" />}
            onClick={() => setIsAddMetricOpen(true)}
          >
            Nhập chỉ số đầu tiên
          </Button>
        </div>
      )}

      {/* Prescriptions & Medical Records */}
      <div className="bg-white rounded-3xl p-6 border border-slate-100 shadow-xs space-y-4">
        <h3 className="text-base font-bold text-slate-900">
          Đơn thuốc & Kết quả chẩn đoán từ Bác sĩ ({records.length})
        </h3>
        {records.length === 0 ? (
          <div className="p-8 text-center text-slate-400 border border-dashed border-slate-200 rounded-2xl space-y-2">
            <FileText className="w-10 h-10 text-slate-300 mx-auto stroke-[1.5]" />
            <p className="text-xs font-semibold text-slate-600">Chưa có kết quả khám bệnh nào</p>
            <p className="text-[11px] text-slate-400 max-w-md mx-auto">
              Khi bạn hoàn thành các buổi khám trực tiếp hoặc trực tuyến, bác sĩ sẽ gửi kết quả chẩn đoán và đơn thuốc trực tiếp vào hồ sơ này.
            </p>
          </div>
        ) : (
          <div className="space-y-3 text-xs">
            {records.map((rec, i) => (
              <div
                key={rec.id || i}
                className="p-4 rounded-2xl bg-slate-50 border border-slate-100 flex flex-col sm:flex-row sm:items-center justify-between gap-3"
              >
                <div className="flex items-start gap-3">
                  <div className="w-10 h-10 rounded-xl bg-blue-50 text-[#1A73E8] flex items-center justify-center shrink-0 mt-0.5">
                    <FileText className="w-5 h-5" />
                  </div>
                  <div>
                    <p className="font-bold text-slate-900 text-sm">
                      {rec.diagnosis || 'Chẩn đoán sức khỏe'}
                    </p>
                    <p className="text-slate-500 text-xs mt-0.5">
                      Bác sĩ: {rec.doctorName || 'MediBook'} · Ngày khám: {rec.date || ''}
                    </p>
                    {rec.prescription && (
                      <p className="text-emerald-700 font-medium text-xs mt-1 bg-emerald-50 px-2.5 py-1 rounded-lg border border-emerald-100">
                        Đơn thuốc: {rec.prescription}
                      </p>
                    )}
                  </div>
                </div>
              </div>
            ))}
          </div>
        )}
      </div>

      {/* Add Metric Modal */}
      <Modal
        isOpen={isAddMetricOpen}
        onClose={() => setIsAddMetricOpen(false)}
        title="Nhập chỉ số sinh hiệu đo được"
      >
        <form onSubmit={handleSaveMetric} className="space-y-4 text-xs">
          <div className="grid grid-cols-2 gap-3">
            <div>
              <label className="block font-bold text-slate-700 mb-1">
                Huyết áp tâm thu (mmHg) <span className="text-rose-500">*</span>
              </label>
              <input
                type="number"
                required
                value={newSystolic}
                onChange={(e) => setNewSystolic(e.target.value)}
                className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl text-xs focus:outline-none focus:border-[#1A73E8]"
              />
            </div>
            <div>
              <label className="block font-bold text-slate-700 mb-1">
                Huyết áp tâm trương (mmHg) <span className="text-rose-500">*</span>
              </label>
              <input
                type="number"
                required
                value={newDiastolic}
                onChange={(e) => setNewDiastolic(e.target.value)}
                className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl text-xs focus:outline-none focus:border-[#1A73E8]"
              />
            </div>
          </div>
          <div>
            <label className="block font-bold text-slate-700 mb-1">
              Nhịp tim (nhịp/phút) <span className="text-rose-500">*</span>
            </label>
            <input
              type="number"
              required
              value={newHeartRate}
              onChange={(e) => setNewHeartRate(e.target.value)}
              className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl text-xs focus:outline-none focus:border-[#1A73E8]"
            />
          </div>
          <div className="pt-2 flex justify-end gap-2">
            <Button
              variant="outline"
              type="button"
              onClick={() => setIsAddMetricOpen(false)}
            >
              Hủy
            </Button>
            <Button variant="primary" type="submit" isLoading={isSaving}>
              Lưu chỉ số
            </Button>
          </div>
        </form>
      </Modal>
    </div>
  );
};
