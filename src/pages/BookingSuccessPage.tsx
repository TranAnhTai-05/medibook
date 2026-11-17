import React, { useEffect, useState } from 'react';
import { useParams, Link, useNavigate } from 'react-router-dom';
import {
  CheckCircle2,
  Printer,
  Calendar,
  Clock,
  MapPin,
  User,
  Copy,
  ChevronRight,
  Home,
  AlertCircle,
  Building,
  Stethoscope
} from 'lucide-react';
import { QRCodeSVG } from 'qrcode.react';
import { Appointment } from '../types';
import { AppointmentService } from '../services/api';
import { Button } from '../components/ui/Button';
import { useToast } from '../context/ToastContext';
import { ROUTES } from '../lib/routes';

export const BookingSuccessPage: React.FC = () => {
  const { code } = useParams<{ code: string }>();
  const navigate = useNavigate();
  const { showToast } = useToast();

  const [appointment, setAppointment] = useState<Appointment | null>(null);
  const [isLoading, setIsLoading] = useState(true);

  useEffect(() => {
    if (!code) {
      setIsLoading(false);
      return;
    }
    setIsLoading(true);
    (async () => {
      try {
        const byCode = await AppointmentService.getByCode(code);
        const apt = byCode || (await AppointmentService.getById(code));
        setAppointment(apt);
        if (apt) {
          window.document.title = `Phiếu khám ${apt.bookingCode} — MediBook`;
        }
      } finally {
        setIsLoading(false);
      }
    })();
  }, [code]);

  const handleCopyCode = () => {
    if (!appointment) return;
    navigator.clipboard?.writeText(appointment.bookingCode);
    showToast('Đã sao chép mã phiếu khám vào bộ nhớ tạm!', 'success');
  };

  if (isLoading) {
    return (
      <div className="max-w-2xl mx-auto px-4 py-16 text-center space-y-4">
        <div className="w-12 h-12 border-4 border-[#1A73E8] border-t-transparent rounded-full animate-spin mx-auto" />
        <p className="text-sm text-slate-500">Đang tải phiếu khám điện tử...</p>
      </div>
    );
  }

  if (!appointment) {
    return (
      <div className="max-w-xl mx-auto px-4 py-20 text-center space-y-5">
        <div className="w-16 h-16 rounded-full bg-amber-50 text-amber-600 flex items-center justify-center mx-auto">
          <AlertCircle className="w-8 h-8" />
        </div>
        <h2 className="text-xl font-bold text-slate-900">
          Không tìm thấy phiếu khám
        </h2>
        <p className="text-sm text-slate-500 max-w-md mx-auto">
          Mã phiếu khám <strong>{code}</strong> không tồn tại hoặc đã bị hủy. Vui lòng kiểm tra lại trong lịch khám của bạn.
        </p>
        <div className="flex items-center justify-center gap-3 pt-2">
          <Button variant="outline" onClick={() => navigate(ROUTES.accountAppointments())}>
            Xem lịch khám của tôi
          </Button>
          <Button variant="primary" onClick={() => navigate(ROUTES.home())}>
            Về trang chủ
          </Button>
        </div>
      </div>
    );
  }

  return (
    <div className="max-w-[760px] mx-auto px-4 sm:px-6 py-8 space-y-8">
      {/* Breadcrumb */}
      <nav className="flex items-center gap-2 text-xs text-slate-500">
        <Link to={ROUTES.home()} className="hover:text-[#1A73E8]">Trang chủ</Link>
        <span>/</span>
        <span className="text-slate-400">Đặt khám</span>
        <span>/</span>
        <span className="font-semibold text-slate-800">Phiếu khám {appointment.bookingCode}</span>
      </nav>

      {/* Main Success Card */}
      <div className="bg-white rounded-3xl p-6 sm:p-10 border border-slate-100 shadow-xl space-y-8">
        <div className="text-center space-y-2">
          <div className="w-16 h-16 rounded-full bg-emerald-50 text-emerald-600 flex items-center justify-center mx-auto shadow-md">
            <CheckCircle2 className="w-10 h-10" />
          </div>
          <h1 className="text-2xl sm:text-3xl font-black text-slate-900 tracking-tight">
            Đặt lịch khám thành công!
          </h1>
          <p className="text-xs sm:text-sm text-slate-500">
            Phiếu khám điện tử của bạn đã được ghi nhận trực tiếp vào hệ thống tiếp đón
          </p>
        </div>

        {/* Official Ticket Graphic */}
        <div className="bg-gradient-to-br from-blue-50 to-indigo-50/60 rounded-3xl p-6 sm:p-8 border-2 border-blue-200 shadow-md space-y-6">
          <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center pb-4 border-b border-blue-200/70 gap-2">
            <div>
              <span className="text-[11px] font-bold uppercase tracking-wider text-slate-500">Mã phiếu khám</span>
              <div className="flex items-center gap-2 mt-0.5">
                <span className="text-lg font-mono font-black text-[#1A73E8]">{appointment.bookingCode}</span>
                <button
                  onClick={handleCopyCode}
                  className="p-1 hover:bg-blue-100 rounded-md text-slate-500 hover:text-[#1A73E8] transition-colors cursor-pointer"
                  title="Sao chép mã"
                >
                  <Copy className="w-4 h-4" />
                </button>
              </div>
            </div>
            <span className={`px-3 py-1 rounded-full font-bold text-xs ${
              appointment.paymentStatus === 'PAID'
                ? 'bg-emerald-100 text-emerald-800'
                : 'bg-amber-100 text-amber-800'
            }`}>
              ● {appointment.paymentStatus === 'PAID' ? 'ĐÃ XÁC NHẬN CHỖ (ĐÃ THANH TOÁN)' : 'CHỜ THANH TOÁN TẠI QUẦY'}
            </span>
          </div>

          {/* SỐ THỨ TỰ LỚN NỔI BẬT */}
          <div className="bg-white rounded-2xl p-6 border border-blue-100 text-center shadow-xs space-y-1">
            <p className="text-xs font-bold uppercase tracking-widest text-slate-400">
              SỐ THỨ TỰ KHÁM CỦA BẠN
            </p>
            <p className="text-5xl sm:text-6xl font-black text-[#1A73E8] tracking-tight">
              STT {String(appointment.queueNumber).padStart(2, '0')}
            </p>
            <p className="text-xs text-slate-500 pt-1 flex items-center justify-center gap-1.5">
              <Clock className="w-3.5 h-3.5 text-[#1A73E8]" />
              <span>Khung giờ dự kiến: <strong>{appointment.timeSlot}</strong></span>
              <span>·</span>
              <Calendar className="w-3.5 h-3.5 text-emerald-600" />
              <span>Ngày khám: <strong>{appointment.bookingDate}</strong></span>
            </p>
          </div>

          {/* Ticket Information Grid */}
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-4 text-xs">
            <div className="p-4 bg-white rounded-2xl space-y-2 border border-slate-100 shadow-2xs">
              <p className="text-slate-400 font-semibold uppercase tracking-wider text-[10px]">Cơ sở y tế & Phòng khám</p>
              <p className="font-bold text-slate-900 text-sm flex items-center gap-1.5">
                <Building className="w-4 h-4 text-[#1A73E8] shrink-0" />
                <span>{appointment.facilityName || 'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn'}</span>
              </p>
              <div className="p-2.5 bg-blue-50/70 border border-blue-100 rounded-xl space-y-1">
                <p className="font-bold text-[#1A73E8] flex items-center gap-1.5">
                  <Stethoscope className="w-3.5 h-3.5 shrink-0" />
                  <span>{appointment.roomName || 'Phòng khám chuyên khoa'}</span>
                </p>
                <p className="text-slate-600 text-[11px] flex items-center gap-1">
                  <MapPin className="w-3.5 h-3.5 text-slate-400 shrink-0" />
                  <span>{appointment.clinicAddress || '182 Nguyễn Đình Chiểu, P. Võ Thị Sáu, Q.3, TP.HCM'}</span>
                </p>
              </div>
              <p className="text-slate-500 pt-1">
                Dịch vụ:{' '}
                <span className="font-semibold text-slate-800">{appointment.serviceName}</span>
              </p>
            </div>

            <div className="p-4 bg-white rounded-2xl space-y-2 border border-slate-100 shadow-2xs">
              <p className="text-slate-400 font-semibold uppercase tracking-wider text-[10px]">Hồ sơ người khám</p>
              <p className="font-bold text-slate-900 text-sm flex items-center gap-1.5">
                <User className="w-3.5 h-3.5 text-slate-400 shrink-0" />
                <span>{appointment.patientProfile.fullName}</span>
              </p>
              <p className="text-slate-500">
                SĐT: {appointment.patientProfile.phone} · NS: {appointment.patientProfile.dob}
              </p>
              {appointment.patientProfile.healthInsuranceCode && (
                <p className="text-emerald-700 font-semibold">
                  Mã thẻ BHYT: {appointment.patientProfile.healthInsuranceCode}
                </p>
              )}
              {appointment.symptomReason && (
                <div className="pt-1 border-t border-slate-50">
                  <span className="text-slate-400 text-[11px]">Lý do khám:</span>
                  <p className="text-slate-700 italic text-[11px] mt-0.5">&ldquo;{appointment.symptomReason}&rdquo;</p>
                </div>
              )}
            </div>
          </div>

          {/* Check-in QR */}
          <div className="flex flex-col sm:flex-row items-center justify-between gap-4 bg-white p-5 rounded-2xl border border-slate-100">
            <div className="text-center sm:text-left text-xs space-y-1">
              <p className="font-bold text-slate-900 text-sm">Mã QR Check-in tiếp đón tự động</p>
              <p className="text-slate-500 max-w-sm">
                Quý khách vui lòng đến trước 15 phút và quét mã này tại Kiosk Check-in hoặc quầy lễ tân để in phiếu STT vào phòng khám.
              </p>
            </div>
            <div className="p-2.5 bg-slate-50 rounded-xl border border-slate-200 shrink-0 shadow-xs">
              <QRCodeSVG value={appointment.bookingCode} size={96} />
            </div>
          </div>
        </div>

        {/* Action Buttons */}
        <div className="flex flex-wrap items-center justify-center gap-3 pt-2">
          <Button
            variant="outline"
            leftIcon={<Printer className="w-4 h-4" />}
            onClick={() => window.print()}
          >
            In phiếu khám
          </Button>
          <Button
            variant="secondary"
            onClick={() => navigate(ROUTES.accountAppointments())}
          >
            Xem lịch khám của tôi
          </Button>
          <Button
            variant="primary"
            leftIcon={<Home className="w-4 h-4" />}
            onClick={() => navigate(ROUTES.home())}
          >
            Về trang chủ
          </Button>
        </div>
      </div>
    </div>
  );
};
