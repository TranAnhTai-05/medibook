import React, { useState, useEffect } from 'react';
import {
  Calendar,
  Clock,
  Printer,
  XCircle,
  RotateCw,
  Star,
  CheckCircle2
} from 'lucide-react';
import { QRCodeSVG } from 'qrcode.react';
import { Appointment } from '../../types';
import { AppointmentService, ReviewService } from '../../services/api';
import { useAuth } from '../../context/AuthContext';
import { useToast } from '../../context/ToastContext';
import { Button } from '../../components/ui/Button';
import { AppointmentStatusBadge, PaymentStatusBadge } from '../../components/ui/Badge';
import { Modal } from '../../components/ui/Modal';
import { DateStrip } from '../../components/ui/DateStrip';

export const AccountAppointmentsPage: React.FC = () => {
  const { user } = useAuth();
  const { showToast } = useToast();

  const [appointments, setAppointments] = useState<Appointment[]>([]);
  const [activeTab, setActiveTab] = useState<'UPCOMING' | 'COMPLETED' | 'CANCELLED'>('UPCOMING');
  const [selectedApt, setSelectedApt] = useState<Appointment | null>(null);

  // Cancel Modal
  const [showCancelModal, setShowCancelModal] = useState(false);
  const [cancelReason, setCancelReason] = useState('');

  // Reschedule Modal
  const [showRescheduleModal, setShowRescheduleModal] = useState(false);
  const [rescheduleDate, setRescheduleDate] = useState(new Date().toISOString().split('T')[0]);
  const [rescheduleSlot, setRescheduleSlot] = useState('09:00 - 09:30');

  // Review Modal
  const [showReviewModal, setShowReviewModal] = useState(false);
  const [reviewRating, setReviewRating] = useState(5);
  const [reviewComment, setReviewComment] = useState('');

  const loadAppointments = () => {
    if (user) {
      AppointmentService.getByPatientUserId(user.id).then(setAppointments);
    }
  };

  useEffect(() => {
    loadAppointments();
  }, [user]);

  const filtered = appointments.filter((a) => {
    if (activeTab === 'UPCOMING') return a.status === 'CONFIRMED' || a.status === 'CHECKED_IN' || a.status === 'IN_CONSULTATION';
    if (activeTab === 'COMPLETED') return a.status === 'COMPLETED';
    return a.status === 'CANCELLED' || a.status === 'NO_SHOW';
  });

  const handleConfirmCancel = async () => {
    if (!selectedApt) return;
    try {
      await AppointmentService.updateStatus(selectedApt.id, 'CANCELLED', cancelReason || 'Bận việc gia đình đột xuất');
      showToast('Đã hủy lịch hẹn thành công. Số tiền đã thanh toán sẽ được hoàn về tài khoản.', 'info');
      setShowCancelModal(false);
      setCancelReason('');
      loadAppointments();
    } catch {
      showToast('Lỗi khi hủy lịch hẹn', 'error');
    }
  };

  const handleConfirmReschedule = async () => {
    if (!selectedApt) return;
    try {
      await AppointmentService.reschedule(selectedApt.id, rescheduleDate, rescheduleSlot);
      showToast('Đổi lịch hẹn thành công!', 'success');
      setShowRescheduleModal(false);
      loadAppointments();
    } catch {
      showToast('Lỗi khi đổi lịch hẹn', 'error');
    }
  };

  const handleConfirmReview = async () => {
    if (!selectedApt) return;
    try {
      await ReviewService.create({
        targetType: selectedApt.doctorId ? 'DOCTOR' : 'FACILITY',
        targetId: selectedApt.doctorId || selectedApt.facilityId || '',
        authorName: selectedApt.patientProfile.fullName,
        rating: reviewRating,
        comment: reviewComment
      });
      showToast('Cảm ơn bạn đã gửi đánh giá trải nghiệm khám bệnh!', 'success');
      setShowReviewModal(false);
      setReviewComment('');
    } catch {
      showToast('Lỗi khi gửi đánh giá', 'error');
    }
  };

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-3">
        <div>
          <h1 className="text-xl font-bold text-slate-900">Lịch khám của tôi</h1>
          <p className="text-xs text-slate-500 mt-0.5">Theo dõi chi tiết số thứ tự, phiếu khám và lịch sử điều trị</p>
        </div>

        {/* Tab Filter */}
        <div className="flex gap-1 p-1 bg-slate-100 rounded-2xl text-xs font-bold text-slate-600">
          {[
            { key: 'UPCOMING', label: 'Sắp tới' },
            { key: 'COMPLETED', label: 'Đã khám' },
            { key: 'CANCELLED', label: 'Đã hủy' }
          ].map((t) => (
            <button
              key={t.key}
              onClick={() => setActiveTab(t.key as any)}
              className={`px-4 py-2 rounded-xl transition-all cursor-pointer ${
                activeTab === t.key ? 'bg-white text-[#1A73E8] shadow-xs' : 'hover:text-slate-900'
              }`}
            >
              {t.label}
            </button>
          ))}
        </div>
      </div>

      {/* Appointments List */}
      <div className="space-y-4">
        {filtered.length > 0 ? (
          filtered.map((apt) => (
            <div
              key={apt.id}
              className="bg-white rounded-3xl p-6 border border-slate-100 shadow-sm space-y-4"
            >
              <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-2 pb-3 border-b border-slate-100">
                <div className="flex items-center gap-2.5">
                  <span className="text-xs font-bold text-slate-400">MÃ PHIẾU:</span>
                  <span className="text-sm font-mono font-bold text-[#1A73E8]">{apt.bookingCode}</span>
                </div>
                <div className="flex items-center gap-2">
                  <PaymentStatusBadge status={apt.paymentStatus} />
                  <AppointmentStatusBadge status={apt.status} />
                </div>
              </div>

              <div className="grid grid-cols-1 md:grid-cols-12 gap-4 items-center">
                {/* Big STT Badge */}
                <div className="md:col-span-3 p-4 rounded-2xl bg-blue-50 border border-blue-100 text-center space-y-0.5">
                  <span className="text-[10px] font-bold uppercase tracking-wider text-slate-400">Số thứ tự khám</span>
                  <p className="text-3xl font-black text-[#1A73E8]">STT {String(apt.queueNumber).padStart(2, '0')}</p>
                  <p className="text-[11px] text-slate-500 font-medium">{apt.timeSlot}</p>
                </div>

                {/* Info */}
                <div className="md:col-span-6 space-y-1.5 text-xs">
                  <p className="text-base font-bold text-slate-900">{apt.serviceName}</p>
                  <p className="text-slate-500 font-medium">{apt.roomName}</p>
                  <p className="text-slate-600">
                    Bệnh nhân: <strong className="text-slate-800">{apt.patientProfile.fullName}</strong> ({apt.patientProfile.phone})
                  </p>
                  <p className="flex items-center gap-1.5 text-slate-500 pt-1">
                    <Calendar className="w-3.5 h-3.5 text-[#1A73E8]" />
                    <span>Ngày hẹn: <strong>{apt.bookingDate}</strong></span>
                  </p>
                </div>

                {/* Actions */}
                <div className="md:col-span-3 flex flex-col gap-2 justify-center items-end sm:items-stretch">
                  <Button
                    size="sm"
                    variant="outline"
                    onClick={() => setSelectedApt(apt)}
                  >
                    Xem phiếu khám
                  </Button>

                  {/* Actions for upcoming */}
                  {activeTab === 'UPCOMING' && (
                    <div className="flex gap-2 w-full">
                      <button
                        onClick={() => {
                          setSelectedApt(apt);
                          setShowRescheduleModal(true);
                        }}
                        className="flex-1 py-1.5 px-2 rounded-xl text-xs font-semibold text-slate-600 bg-slate-100 hover:bg-slate-200 text-center cursor-pointer"
                      >
                        Đổi lịch
                      </button>
                      <button
                        onClick={() => {
                          setSelectedApt(apt);
                          setShowCancelModal(true);
                        }}
                        className="flex-1 py-1.5 px-2 rounded-xl text-xs font-semibold text-rose-600 bg-rose-50 hover:bg-rose-100 text-center cursor-pointer"
                      >
                        Hủy lịch
                      </button>
                    </div>
                  )}

                  {/* Rating button for completed */}
                  {activeTab === 'COMPLETED' && (
                    <Button
                      size="sm"
                      variant="secondary"
                      leftIcon={<Star className="w-3.5 h-3.5 fill-amber-500 text-amber-500" />}
                      onClick={() => {
                        setSelectedApt(apt);
                        setShowReviewModal(true);
                      }}
                    >
                      Đánh giá bác sĩ
                    </Button>
                  )}
                </div>
              </div>
            </div>
          ))
        ) : (
          <div className="bg-white rounded-3xl p-12 text-center border border-slate-100 shadow-xs space-y-3">
            <Calendar className="w-12 h-12 text-slate-300 mx-auto" />
            <p className="text-sm font-semibold text-slate-600">
              Không có lịch khám nào trong mục {activeTab === 'UPCOMING' ? 'Sắp tới' : activeTab === 'COMPLETED' ? 'Đã khám' : 'Đã hủy'}
            </p>
            <p className="text-xs text-slate-400 max-w-sm mx-auto">
              Chủ động đặt lịch khám trước để lấy số thứ tự ưu tiên và tiết kiệm thời gian chờ đợi.
            </p>
            <div className="pt-2">
              <a
                href="/dat-kham/bac-si"
                className="inline-flex items-center gap-1.5 px-4 py-2 bg-[#1A73E8] hover:bg-blue-600 text-white rounded-xl text-xs font-bold shadow-xs transition-colors"
              >
                Đặt lịch khám ngay
              </a>
            </div>
          </div>
        )}
      </div>

      {/* Ticket View Modal */}
      {selectedApt && !showCancelModal && !showRescheduleModal && !showReviewModal && (
        <Modal
          isOpen={!!selectedApt}
          onClose={() => setSelectedApt(null)}
          title="Phiếu khám bệnh điện tử"
        >
          <div className="space-y-4 text-xs">
            <div className="p-4 rounded-2xl bg-gradient-to-r from-blue-600 to-indigo-700 text-white text-center space-y-1">
              <span className="text-[10px] opacity-80 uppercase tracking-widest">SỐ THỨ TỰ CỦA BẠN</span>
              <p className="text-4xl font-black">STT {String(selectedApt.queueNumber).padStart(2, '0')}</p>
              <p className="text-xs opacity-90">{selectedApt.timeSlot} · {selectedApt.bookingDate}</p>
            </div>

            <div className="p-3 bg-slate-50 rounded-xl space-y-2 border border-slate-100">
              <div className="flex justify-between">
                <span className="text-slate-500">Mã phiếu khám:</span>
                <span className="font-mono font-bold text-slate-900">{selectedApt.bookingCode}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-slate-500">Dịch vụ / Bác sĩ:</span>
                <span className="font-bold text-slate-900">{selectedApt.serviceName}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-slate-500">Cơ sở y tế:</span>
                <span className="font-bold text-slate-900">{selectedApt.facilityName || 'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn'}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-slate-500">Phòng khám:</span>
                <span className="font-semibold text-primary">{selectedApt.roomName}</span>
              </div>
              {selectedApt.clinicAddress && (
                <div className="flex justify-between">
                  <span className="text-slate-500">Địa chỉ khám:</span>
                  <span className="text-slate-700 text-right max-w-xs">{selectedApt.clinicAddress}</span>
                </div>
              )}
              <div className="flex justify-between">
                <span className="text-slate-500">Bệnh nhân:</span>
                <span className="font-bold text-slate-900">{selectedApt.patientProfile.fullName}</span>
              </div>
              <div className="flex justify-between">
                <span className="text-slate-500">Tổng chi phí:</span>
                <span className="font-bold text-[#1A73E8]">{selectedApt.totalAmount.toLocaleString('vi-VN')} đ</span>
              </div>
            </div>

            <div className="flex items-center justify-between p-3 bg-white border border-slate-100 rounded-xl">
              <div>
                <p className="font-bold text-slate-800">Mã QR Tiếp đón ưu tiên</p>
                <p className="text-slate-400 text-[11px]">Xuất trình tại quầy lễ tân để check-in</p>
              </div>
              <QRCodeSVG value={selectedApt.bookingCode} size={70} />
            </div>

            <div className="pt-2 flex justify-end gap-2">
              <Button size="sm" variant="outline" leftIcon={<Printer className="w-3.5 h-3.5" />} onClick={() => window.print()}>
                In phiếu
              </Button>
              <Button size="sm" variant="primary" onClick={() => setSelectedApt(null)}>
                Đóng
              </Button>
            </div>
          </div>
        </Modal>
      )}

      {/* Cancel Modal */}
      <Modal
        isOpen={showCancelModal}
        onClose={() => setShowCancelModal(false)}
        title="Xác nhận hủy lịch khám"
      >
        <div className="space-y-4 text-xs">
          <p className="text-slate-600">
            Bạn có chắc chắn muốn hủy lịch khám mã <strong className="font-mono">{selectedApt?.bookingCode}</strong>?
          </p>
          <div>
            <label className="block font-bold text-slate-700 mb-1">Lý do hủy lịch (*)</label>
            <select
              value={cancelReason}
              onChange={(e) => setCancelReason(e.target.value)}
              className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
            >
              <option value="Bận việc gia đình đột xuất">Bận việc gia đình đột xuất</option>
              <option value="Đã khỏi bệnh / không còn triệu chứng">Đã khỏi bệnh / không còn triệu chứng</option>
              <option value="Đổi sang khám tại cơ sở khác">Đổi sang khám tại cơ sở khác</option>
              <option value="Khác">Lý do khác</option>
            </select>
          </div>
          <p className="text-[11px] text-emerald-700 font-medium">
            * Tiền đã thanh toán sẽ được hoàn tự động về phương thức thanh toán ban đầu của bạn.
          </p>
          <div className="pt-2 flex justify-end gap-2">
            <Button variant="outline" onClick={() => setShowCancelModal(false)}>
              Không hủy
            </Button>
            <Button variant="danger" onClick={handleConfirmCancel}>
              Xác nhận hủy lịch
            </Button>
          </div>
        </div>
      </Modal>

      {/* Reschedule Modal */}
      <Modal
        isOpen={showRescheduleModal}
        onClose={() => setShowRescheduleModal(false)}
        title="Đổi ngày và khung giờ khám"
      >
        <div className="space-y-4 text-xs">
          <p className="text-slate-600">Chọn ngày và khung giờ mới:</p>
          <DateStrip selectedDate={rescheduleDate} onSelectDate={setRescheduleDate} />
          <div className="grid grid-cols-3 gap-2 pt-2">
            {['08:00 - 08:30', '09:00 - 09:30', '10:00 - 10:30', '14:00 - 14:30', '15:00 - 15:30'].map((slot) => (
              <button
                key={slot}
                onClick={() => setRescheduleSlot(slot)}
                className={`py-2 px-1 text-center rounded-xl border font-semibold cursor-pointer ${
                  rescheduleSlot === slot ? 'bg-[#1A73E8] text-white border-[#1A73E8]' : 'bg-slate-50 text-slate-700 border-slate-200'
                }`}
              >
                {slot.split(' - ')[0]}
              </button>
            ))}
          </div>
          <div className="pt-2 flex justify-end gap-2">
            <Button variant="outline" onClick={() => setShowRescheduleModal(false)}>
              Hủy bỏ
            </Button>
            <Button variant="primary" onClick={handleConfirmReschedule}>
              Lưu thay đổi
            </Button>
          </div>
        </div>
      </Modal>

      {/* Review Modal */}
      <Modal
        isOpen={showReviewModal}
        onClose={() => setShowReviewModal(false)}
        title="Đánh giá chất lượng khám bệnh"
      >
        <div className="space-y-4 text-xs">
          <p className="text-slate-600">Bạn cảm thấy buổi khám bệnh như thế nào?</p>
          <div className="flex justify-center gap-2 text-2xl cursor-pointer">
            {[1, 2, 3, 4, 5].map((star) => (
              <button
                key={star}
                type="button"
                onClick={() => setReviewRating(star)}
                className={star <= reviewRating ? 'text-amber-500' : 'text-slate-200'}
              >
                ★
              </button>
            ))}
          </div>
          <div>
            <label className="block font-bold text-slate-700 mb-1">Nhận xét của bạn</label>
            <textarea
              rows={3}
              value={reviewComment}
              onChange={(e) => setReviewComment(e.target.value)}
              placeholder="Bác sĩ khám kỹ lưỡng, phòng khám sạch sẽ..."
              className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
            />
          </div>
          <div className="pt-2 flex justify-end gap-2">
            <Button variant="outline" onClick={() => setShowReviewModal(false)}>
              Đóng
            </Button>
            <Button variant="primary" onClick={handleConfirmReview}>
              Gửi đánh giá
            </Button>
          </div>
        </div>
      </Modal>
    </div>
  );
};
