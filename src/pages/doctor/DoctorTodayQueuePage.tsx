import React, { useState, useEffect } from 'react';
import {
  Users,
  Volume2,
  CheckCircle2,
  Clock,
  UserCheck,
  FileText,
  AlertCircle
} from 'lucide-react';
import { Appointment } from '../../types';
import { AppointmentService, DoctorService } from '../../services/api';
import { useAuth } from '../../context/AuthContext';
import { useToast } from '../../context/ToastContext';
import { Button } from '../../components/ui/Button';
import { AppointmentStatusBadge } from '../../components/ui/Badge';
import { Modal } from '../../components/ui/Modal';

export const DoctorTodayQueuePage: React.FC = () => {
  const { user } = useAuth();
  const { showToast } = useToast();

  const [appointments, setAppointments] = useState<Appointment[]>([]);
  const [currentCallingApt, setCurrentCallingApt] = useState<Appointment | null>(null);

  // Prescription / Clinical notes modal
  const [examiningApt, setExaminingApt] = useState<Appointment | null>(null);
  const [diagnosis, setDiagnosis] = useState('');
  const [prescription, setPrescription] = useState('');

  const now = new Date();
  const todayStr = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, '0')}-${String(now.getDate()).padStart(2, '0')}`;

  const loadAppointments = async () => {
    let doctorId = user?.doctorId || '';
    if (!doctorId && user) {
      const docs = await DoctorService.getAll();
      const emailLower = user.email?.trim().toLowerCase();
      const matched = docs.find((d) =>
        d.userId === user.id || (emailLower && d.email?.trim().toLowerCase() === emailLower)
      );
      doctorId = matched?.id || '';
    }

    const list = doctorId
      ? await AppointmentService.getByDoctor(doctorId)
      : (user?.role === 'SUPER_ADMIN' ? await AppointmentService.getAll() : []);

    const docApts = list
      .filter((a) => a.bookingDate === todayStr)
      .sort((a, b) => a.queueNumber - b.queueNumber);
    setAppointments(docApts);

    const inConsult = docApts.find((a) => a.status === 'IN_CONSULTATION');
    setCurrentCallingApt(inConsult || null);
  };

  useEffect(() => {
    loadAppointments();
    const handleFocus = () => loadAppointments();
    const handleStorage = (e: Event) => {
      const customEvt = e as CustomEvent;
      if (customEvt.detail?.key === 'APPOINTMENTS') loadAppointments();
    };
    window.addEventListener('focus', handleFocus);
    window.addEventListener('medibook:storage_updated', handleStorage);
    return () => {
      window.removeEventListener('focus', handleFocus);
      window.removeEventListener('medibook:storage_updated', handleStorage);
    };
  }, [user?.doctorId, user?.id, user?.email, user?.role]);

  const handleCallNext = async () => {
    const nextApt = appointments.find((a) => a.status === 'CHECKED_IN' || a.status === 'CONFIRMED');
    if (!nextApt) {
      showToast('Không còn bệnh nhân nào đang chờ trong hàng đợi!', 'info');
      return;
    }
    try {
      await AppointmentService.updateStatus(nextApt.id, 'IN_CONSULTATION');
      setCurrentCallingApt({ ...nextApt, status: 'IN_CONSULTATION' });
      showToast(`Đang gọi: Bệnh nhân ${nextApt.patientProfile.fullName} - Số thứ tự STT ${nextApt.queueNumber}`, 'success');
      loadAppointments();
    } catch {
      showToast('Lỗi khi gọi số tiếp theo', 'error');
    }
  };

  const handleUpdateStatus = async (aptId: string, status: any) => {
    try {
      await AppointmentService.updateStatus(aptId, status);
      showToast(`Đã cập nhật trạng thái: ${status}`, 'success');
      loadAppointments();
    } catch {
      showToast('Có lỗi xảy ra', 'error');
    }
  };

  const handleSavePrescription = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!examiningApt) return;
    try {
      await AppointmentService.completeConsultation(examiningApt.id, {
        diagnosis: diagnosis.trim() || 'Khám lâm sàng',
        prescriptionSummary: prescription.trim()
      });
      showToast(`Đã hoàn tất ca khám cho bệnh nhân ${examiningApt.patientProfile.fullName}!`, 'success');
      setExaminingApt(null);
      setDiagnosis('');
      setPrescription('');
      loadAppointments();
    } catch {
      showToast('Có lỗi xảy ra khi lưu', 'error');
    }
  };

  const confirmedCount = appointments.filter((a) => a.status === 'CONFIRMED' || a.status === 'CHECKED_IN').length;
  const completedCount = appointments.filter((a) => a.status === 'COMPLETED').length;

  return (
    <div className="space-y-6">
      {/* Top Banner & Call Next Controls */}
      <div className="bg-white rounded-3xl p-6 sm:p-8 border border-slate-200 shadow-sm flex flex-col md:flex-row justify-between items-start md:items-center gap-6">
        <div className="space-y-1">
          <div className="flex items-center gap-2">
            <span className="w-2.5 h-2.5 rounded-full bg-emerald-500 animate-pulse" />
            <h1 className="text-xl font-bold text-slate-900">Bảng điều khiển hàng đợi hôm nay</h1>
          </div>
          <p className="text-xs text-slate-500">
            Hôm nay: {todayStr} · Đang chờ: <strong className="text-blue-600">{confirmedCount}</strong> bệnh nhân · Đã khám xong: <strong className="text-emerald-600">{completedCount}</strong> ca
          </p>
        </div>

        <div className="flex items-center gap-3">
          <Button
            size="lg"
            variant="primary"
            className="bg-emerald-600 hover:bg-emerald-700 font-bold shadow-md shadow-emerald-600/20"
            leftIcon={<Volume2 className="w-5 h-5 animate-bounce" />}
            onClick={handleCallNext}
          >
            Gọi số tiếp theo &rarr;
          </Button>
        </div>
      </div>

      {/* Currently In Consultation Spotlight */}
      {currentCallingApt && (
        <div className="bg-gradient-to-r from-blue-600 to-indigo-700 text-white rounded-3xl p-6 shadow-md flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4">
          <div className="space-y-1">
            <span className="text-xs uppercase tracking-wider text-blue-200 font-bold">
              ĐANG TRONG PHÒNG KHÁM
            </span>
            <p className="text-2xl font-black">
              STT {String(currentCallingApt.queueNumber).padStart(2, '0')} — {currentCallingApt.patientProfile.fullName}
            </p>
            <p className="text-xs text-blue-100">
              Khung giờ: {currentCallingApt.timeSlot} · Triệu chứng: &ldquo;{currentCallingApt.symptomReason}&rdquo;
            </p>
          </div>

          <div className="flex gap-2">
            <Button
              size="sm"
              variant="secondary"
              className="bg-white text-slate-900 font-bold"
              leftIcon={<FileText className="w-4 h-4" />}
              onClick={() => {
                setExaminingApt(currentCallingApt);
                setDiagnosis('Tăng huyết áp nguyên phát độ 1');
                setPrescription('Amlodipine 5mg: Uống 1 viên vào 8h sáng sau ăn. Tái khám sau 14 ngày.');
              }}
            >
              Kê đơn & Hoàn tất
            </Button>
          </div>
        </div>
      )}

      {/* Patient Queue Table */}
      <div className="bg-white rounded-3xl border border-slate-200/80 shadow-xs overflow-hidden">
        <div className="p-5 border-b border-slate-100 flex items-center justify-between">
          <h2 className="text-sm font-bold uppercase tracking-wider text-slate-800">
            Danh sách bệnh nhân theo số thứ tự
          </h2>
          <span className="text-xs text-slate-500">Tổng cộng {appointments.length} bệnh nhân</span>
        </div>

        <div className="overflow-x-auto">
          <table className="w-full text-left text-xs">
            <thead className="bg-slate-50 text-slate-500 border-b border-slate-100 uppercase font-semibold">
              <tr>
                <th className="py-3.5 px-4 text-center">STT</th>
                <th className="py-3.5 px-4">Bệnh nhân</th>
                <th className="py-3.5 px-4">Khung giờ</th>
                <th className="py-3.5 px-4">Triệu chứng</th>
                <th className="py-3.5 px-4">Trạng thái</th>
                <th className="py-3.5 px-4 text-right">Thao tác</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100">
              {appointments.slice(0, 15).map((apt) => (
                <tr key={apt.id} className="hover:bg-slate-50/70 transition-colors">
                  <td className="py-3 px-4 text-center font-black text-slate-900 text-sm">
                    {String(apt.queueNumber).padStart(2, '0')}
                  </td>
                  <td className="py-3 px-4">
                    <p className="font-bold text-slate-900">{apt.patientProfile.fullName}</p>
                    <p className="text-[11px] text-slate-400">{apt.patientProfile.gender === 'NAM' ? 'Nam' : 'Nữ'} · {apt.patientProfile.phone}</p>
                  </td>
                  <td className="py-3 px-4 font-semibold text-slate-700">
                    {apt.timeSlot}
                  </td>
                  <td className="py-3 px-4 max-w-xs truncate text-slate-500">
                    {apt.symptomReason}
                  </td>
                  <td className="py-3 px-4">
                    <AppointmentStatusBadge status={apt.status} />
                  </td>
                  <td className="py-3 px-4 text-right">
                    <div className="flex items-center justify-end gap-1.5">
                      {apt.status === 'CONFIRMED' && (
                        <button
                          onClick={() => handleUpdateStatus(apt.id, 'CHECKED_IN')}
                          className="px-2.5 py-1 rounded-lg bg-blue-50 text-[#1A73E8] hover:bg-blue-100 font-bold text-[11px] cursor-pointer"
                        >
                          Check-in
                        </button>
                      )}
                      {apt.status === 'CHECKED_IN' && (
                        <button
                          onClick={() => handleUpdateStatus(apt.id, 'IN_CONSULTATION')}
                          className="px-2.5 py-1 rounded-lg bg-emerald-50 text-emerald-700 hover:bg-emerald-100 font-bold text-[11px] cursor-pointer"
                        >
                          Mời vào khám
                        </button>
                      )}
                      {apt.status === 'IN_CONSULTATION' && (
                        <button
                          onClick={() => {
                            setExaminingApt(apt);
                            setDiagnosis('Viêm họng cấp');
                            setPrescription('Kháng sinh nhẹ + giảm đau');
                          }}
                          className="px-2.5 py-1 rounded-lg bg-emerald-600 text-white hover:bg-emerald-700 font-bold text-[11px] cursor-pointer"
                        >
                          Kê đơn
                        </button>
                      )}
                      {apt.status !== 'COMPLETED' && apt.status !== 'CANCELLED' && apt.status !== 'NO_SHOW' && (
                        <button
                          onClick={() => handleUpdateStatus(apt.id, 'NO_SHOW')}
                          className="px-2.5 py-1 rounded-lg bg-slate-100 text-slate-600 hover:bg-slate-200 text-[11px] cursor-pointer"
                        >
                          Vắng mặt
                        </button>
                      )}
                    </div>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </div>

      {/* Prescription & Clinical Note Modal */}
      <Modal
        isOpen={!!examiningApt}
        onClose={() => setExaminingApt(null)}
        title="Ghi chú khám bệnh & Kê đơn thuốc"
      >
        <form onSubmit={handleSavePrescription} className="space-y-4 text-xs">
          <div className="p-3 bg-slate-50 rounded-xl space-y-1">
            <p className="font-bold text-slate-900">
              Bệnh nhân: {examiningApt?.patientProfile.fullName} (STT {examiningApt?.queueNumber})
            </p>
            <p className="text-slate-500">Lý do khám: {examiningApt?.symptomReason}</p>
          </div>

          <div>
            <label className="block font-bold text-slate-700 mb-1">Chẩn đoán y khoa (*)</label>
            <input
              type="text"
              required
              value={diagnosis}
              onChange={(e) => setDiagnosis(e.target.value)}
              className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
              placeholder="Ví dụ: Tăng huyết áp độ 1, trào ngược thực quản..."
            />
          </div>

          <div>
            <label className="block font-bold text-slate-700 mb-1">Đơn thuốc & Lời dặn bệnh nhân (*)</label>
            <textarea
              required
              rows={4}
              value={prescription}
              onChange={(e) => setPrescription(e.target.value)}
              className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
              placeholder="1. Thuốc Amlodipine 5mg: 1 viên/ngày&#10;2. Uống nhiều nước, tái khám sau 2 tuần..."
            />
          </div>

          <div className="pt-2 flex justify-end gap-2">
            <Button variant="outline" type="button" onClick={() => setExaminingApt(null)}>
              Đóng
            </Button>
            <Button variant="primary" type="submit">
              Lưu & Hoàn tất ca khám
            </Button>
          </div>
        </form>
      </Modal>
    </div>
  );
};
