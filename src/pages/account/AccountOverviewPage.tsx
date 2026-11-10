import React, { useState, useEffect } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { Calendar, Clock, MapPin, ArrowRight, ShieldCheck, Activity } from 'lucide-react';
import { Appointment } from '../../types';
import { AppointmentService } from '../../services/api';
import { useAuth } from '../../context/AuthContext';
import { Button } from '../../components/ui/Button';

export const AccountOverviewPage: React.FC = () => {
  const { user } = useAuth();
  const navigate = useNavigate();
  const [appointments, setAppointments] = useState<Appointment[]>([]);
  const [isLoading, setIsLoading] = useState(true);

  useEffect(() => {
    if (user) {
      AppointmentService.getByPatientUserId(user.id).then((list) => {
        setAppointments(list);
        setIsLoading(false);
      });
    }
  }, [user]);

  const upcomingApt = appointments.find((a) => a.status === 'CONFIRMED' || a.status === 'CHECKED_IN');

  return (
    <div className="space-y-6">
      <div className="flex justify-between items-center">
        <div>
          <h1 className="text-xl font-bold text-slate-900">Xin chào, {user?.name}!</h1>
          <p className="text-xs text-slate-500 mt-0.5">Chào mừng bạn quay trở lại với trung tâm quản lý sức khỏe cá nhân</p>
        </div>
        <Button size="sm" variant="primary" onClick={() => navigate('/dat-kham/bac-si')}>
          + Đặt khám mới
        </Button>
      </div>

      {/* Upcoming Appointment Highlight Card */}
      {upcomingApt ? (
        <div className="bg-gradient-to-br from-blue-600 to-indigo-700 text-white rounded-3xl p-6 sm:p-8 shadow-md relative overflow-hidden space-y-4">
          <div className="flex justify-between items-center text-xs opacity-90">
            <span className="font-semibold uppercase tracking-wider">Lịch khám sắp tới</span>
            <span className="font-mono bg-white/20 px-2.5 py-1 rounded-md">{upcomingApt.bookingCode}</span>
          </div>

          <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4">
            <div>
              <p className="text-xs opacity-80">SỐ THỨ TỰ CỦA BẠN</p>
              <p className="text-4xl sm:text-5xl font-black">STT {String(upcomingApt.queueNumber).padStart(2, '0')}</p>
            </div>
            <div className="text-left sm:text-right space-y-1">
              <p className="text-lg font-bold">{upcomingApt.serviceName}</p>
              <p className="text-xs opacity-90">{upcomingApt.roomName}</p>
            </div>
          </div>

          <div className="pt-4 border-t border-white/20 flex flex-wrap items-center justify-between gap-3 text-xs">
            <div className="flex items-center gap-4">
              <span className="flex items-center gap-1.5 font-semibold">
                <Calendar className="w-4 h-4" /> {upcomingApt.bookingDate}
              </span>
              <span className="flex items-center gap-1.5 font-semibold">
                <Clock className="w-4 h-4" /> {upcomingApt.timeSlot}
              </span>
            </div>

            <Link
              to="/tai-khoan/lich-kham"
              className="px-4 py-2 rounded-xl bg-white text-[#1A73E8] font-bold text-xs hover:bg-blue-50 transition-colors"
            >
              Xem chi tiết phiếu khám &rarr;
            </Link>
          </div>
        </div>
      ) : (
        <div className="bg-white rounded-3xl p-8 border border-slate-100 shadow-xs text-center space-y-3">
          <Calendar className="w-12 h-12 text-slate-300 mx-auto" />
          <h3 className="text-base font-bold text-slate-800">Bạn chưa có lịch khám sắp tới nào</h3>
          <p className="text-xs text-slate-500 max-w-sm mx-auto">
            Đặt lịch khám để nhận số thứ tự và khung giờ khám ưu tiên tại các bệnh viện và phòng khám uy tín.
          </p>
          <Button size="sm" variant="primary" onClick={() => navigate('/dat-kham/bac-si')}>
            Đặt lịch khám ngay
          </Button>
        </div>
      )}

      {/* Quick Summary Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-3 gap-4">
        <div className="bg-white rounded-2xl p-5 border border-slate-100 shadow-xs space-y-2">
          <div className="w-10 h-10 rounded-xl bg-blue-50 text-[#1A73E8] flex items-center justify-center">
            <Calendar className="w-5 h-5" />
          </div>
          <p className="text-xs text-slate-500 font-semibold uppercase">Lịch hẹn đã đặt</p>
          <p className="text-2xl font-black text-slate-900">{appointments.length}</p>
          <Link to="/tai-khoan/lich-kham" className="text-xs text-[#1A73E8] font-semibold hover:underline block pt-1">
            Xem danh sách &rarr;
          </Link>
        </div>

        <div className="bg-white rounded-2xl p-5 border border-slate-100 shadow-xs space-y-2">
          <div className="w-10 h-10 rounded-xl bg-emerald-50 text-emerald-600 flex items-center justify-center">
            <Activity className="w-5 h-5" />
          </div>
          <p className="text-xs text-slate-500 font-semibold uppercase">Chỉ số sức khỏe</p>
          <p className="text-2xl font-black text-slate-900">120/80 <span className="text-xs font-normal text-slate-500">mmHg</span></p>
          <Link to="/tai-khoan/suc-khoe" className="text-xs text-[#1A73E8] font-semibold hover:underline block pt-1">
            Theo dõi biểu đồ &rarr;
          </Link>
        </div>

        <div className="bg-white rounded-2xl p-5 border border-slate-100 shadow-xs space-y-2">
          <div className="w-10 h-10 rounded-xl bg-purple-50 text-purple-600 flex items-center justify-center">
            <ShieldCheck className="w-5 h-5" />
          </div>
          <p className="text-xs text-slate-500 font-semibold uppercase">Bảo hiểm Y tế (BHYT)</p>
          <p className="text-sm font-bold text-slate-900">DN4790123456789</p>
          <span className="text-xs text-emerald-600 font-medium block pt-1">Đã liên kết thành công</span>
        </div>
      </div>
    </div>
  );
};
