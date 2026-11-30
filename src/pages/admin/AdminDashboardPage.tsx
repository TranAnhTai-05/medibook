import { useState, useEffect } from 'react';
import { appointmentService, doctorService, facilityService } from '../../services/api';
import { Appointment } from '../../types';
import {
  CalendarCheck, UserSquare2, Building2, TrendingUp, AlertCircle, ArrowUpRight, CheckCircle2, Clock
} from 'lucide-react';
import {
  AreaChart, Area, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer, PieChart, Pie, Cell
} from 'recharts';
import { format } from 'date-fns';
import { Badge } from '../../components/ui/Badge';
import { Link } from 'react-router-dom';
import { useAuth } from '../../context/AuthContext';

const APPOINTMENT_TRENDS = [
  { day: 'T2', appointments: 42, completed: 39 },
  { day: 'T3', appointments: 58, completed: 54 },
  { day: 'T4', appointments: 65, completed: 60 },
  { day: 'T5', appointments: 52, completed: 48 },
  { day: 'T6', appointments: 78, completed: 72 },
  { day: 'T7', appointments: 85, completed: 81 },
  { day: 'CN', appointments: 30, completed: 28 },
];

const STATUS_DISTRIBUTION = [
  { name: 'Đã hoàn thành', value: 65, color: '#16A34A' },
  { name: 'Đã xác nhận', value: 25, color: '#1A73E8' },
  { name: 'Đã hủy', value: 7, color: '#DC2626' },
  { name: 'Chờ duyệt', value: 3, color: '#F59E0B' },
];

export default function AdminDashboardPage() {
  const { user } = useAuth();
  const isFacilityAdmin = user?.role === 'FACILITY_ADMIN' && Boolean(user?.facilityId);

  const [appointments, setAppointments] = useState<Appointment[]>([]);
  const [doctorsCount, setDoctorsCount] = useState(0);
  const [facilitiesCount, setFacilitiesCount] = useState(0);
  const [facilityName, setFacilityName] = useState<string>('');

  useEffect(() => {
    async function loadStats() {
      const [apts, docs, facs] = await Promise.all([
        isFacilityAdmin && user?.facilityId
          ? appointmentService.getByFacility(user.facilityId)
          : appointmentService.getAll(),
        doctorService.getAll(),
        facilityService.getAll()
      ]);

      if (isFacilityAdmin && user?.facilityId) {
        const ownDocs = docs.filter(d => d.facilityId === user.facilityId);
        const ownFac = facs.find(f => f.id === user.facilityId);
        setAppointments(apts);
        setDoctorsCount(ownDocs.length);
        setFacilitiesCount(ownFac ? 1 : 0);
        setFacilityName(ownFac?.name || user.facilityId);
      } else {
        setAppointments(apts);
        setDoctorsCount(docs.length);
        setFacilitiesCount(facs.length);
        setFacilityName('');
      }
    }
    loadStats();
  }, [isFacilityAdmin, user?.facilityId]);

  const totalRevenue = appointments
    .filter(a => a.paymentStatus === 'PAID' && a.status !== 'CANCELLED')
    .reduce((sum, a) => sum + (a.totalAmount || a.consultationFee || 0), 0);

  const paidAppointmentsCount = appointments.filter(
    a => a.paymentStatus === 'PAID' && a.status !== 'CANCELLED'
  ).length;

  const formattedRevenue = totalRevenue > 0
    ? `${totalRevenue.toLocaleString('vi-VN')} đ`
    : '0 đ';

  const recentApts = appointments.slice(0, 6);

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">
            {isFacilityAdmin ? 'Bảng điều khiển cơ sở y tế' : 'Bảng điều khiển quản trị'}
          </h1>
          <p className="text-sm text-gray-500">
            {isFacilityAdmin
              ? `Tổng quan lịch đặt khám và hoạt động tại ${facilityName || user?.facilityId}`
              : 'Tổng quan hoạt động đặt khám và hiệu suất toàn bộ hệ thống MediBook'}
          </p>
        </div>
        <div className="text-xs text-gray-400 bg-white px-3 py-1.5 rounded-lg border border-gray-200">
          Cập nhật lúc: {format(new Date(), 'HH:mm - dd/MM/yyyy')}
        </div>
      </div>

      {/* 4 Primary KPI Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
        <div className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm">
          <div className="flex items-center justify-between">
            <span className="text-xs font-semibold uppercase text-gray-400">Tổng lịch hẹn</span>
            <div className="w-10 h-10 rounded-xl bg-blue-50 text-primary flex items-center justify-center">
              <CalendarCheck className="w-5 h-5" />
            </div>
          </div>
          <div className="mt-3">
            <span className="text-2xl font-bold text-gray-900">{appointments.length}</span>
            <div className="flex items-center gap-1.5 text-xs text-emerald-600 mt-1">
              <TrendingUp className="w-3.5 h-3.5" />
              <span>+18% so với tuần trước</span>
            </div>
          </div>
        </div>

        <div className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm">
          <div className="flex items-center justify-between">
            <span className="text-xs font-semibold uppercase text-gray-400">Doanh thu giao dịch</span>
            <div className="w-10 h-10 rounded-xl bg-emerald-50 text-emerald-600 flex items-center justify-center">
              <TrendingUp className="w-5 h-5" />
            </div>
          </div>
          <div className="mt-3">
            <span className="text-2xl font-bold text-gray-900">{formattedRevenue}</span>
            <div className="flex items-center gap-1.5 text-xs text-emerald-600 mt-1">
              <TrendingUp className="w-3.5 h-3.5" />
              <span>
                Đã thanh toán tại quầy{paidAppointmentsCount > 0 ? ` (${paidAppointmentsCount} ca)` : ''}
              </span>
            </div>
          </div>
        </div>

        <div className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm">
          <div className="flex items-center justify-between">
            <span className="text-xs font-semibold uppercase text-gray-400">Bác sĩ hoạt động</span>
            <div className="w-10 h-10 rounded-xl bg-purple-50 text-purple-600 flex items-center justify-center">
              <UserSquare2 className="w-5 h-5" />
            </div>
          </div>
          <div className="mt-3">
            <span className="text-2xl font-bold text-gray-900">{doctorsCount}</span>
            <div className="text-xs text-gray-400 mt-1">
              <span>Trên 40 chuyên khoa y tế</span>
            </div>
          </div>
        </div>

        <div className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm">
          <div className="flex items-center justify-between">
            <span className="text-xs font-semibold uppercase text-gray-400">Cơ sở liên kết</span>
            <div className="w-10 h-10 rounded-xl bg-amber-50 text-amber-600 flex items-center justify-center">
              <Building2 className="w-5 h-5" />
            </div>
          </div>
          <div className="mt-3">
            <span className="text-2xl font-bold text-gray-900">{facilitiesCount}</span>
            <div className="text-xs text-gray-400 mt-1">
              <span>Bệnh viện, phòng khám, tiêm chủng</span>
            </div>
          </div>
        </div>
      </div>

      {/* Charts Row */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        {/* Main Appointment Trend Chart */}
        <div className="lg:col-span-2 bg-white p-6 rounded-2xl border border-gray-100 shadow-sm">
          <div className="flex items-center justify-between mb-6">
            <div>
              <h3 className="font-bold text-gray-900 text-base">Lưu lượng lịch khám tuần này</h3>
              <p className="text-xs text-gray-500">So sánh số lượng đăng ký và số ca hoàn tất khám</p>
            </div>
            <div className="flex items-center gap-4 text-xs">
              <span className="flex items-center gap-1.5 text-gray-600">
                <span className="w-3 h-3 rounded-full bg-primary" /> Lịch đăng ký
              </span>
              <span className="flex items-center gap-1.5 text-gray-600">
                <span className="w-3 h-3 rounded-full bg-emerald-500" /> Đã khám xong
              </span>
            </div>
          </div>

          <div className="h-72">
            <ResponsiveContainer width="100%" height="100%">
              <AreaChart data={APPOINTMENT_TRENDS} margin={{ top: 10, right: 10, left: -20, bottom: 0 }}>
                <defs>
                  <linearGradient id="colorApt" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="5%" stopColor="#1A73E8" stopOpacity={0.2}/>
                    <stop offset="95%" stopColor="#1A73E8" stopOpacity={0}/>
                  </linearGradient>
                  <linearGradient id="colorComp" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="5%" stopColor="#16A34A" stopOpacity={0.2}/>
                    <stop offset="95%" stopColor="#16A34A" stopOpacity={0}/>
                  </linearGradient>
                </defs>
                <CartesianGrid strokeDasharray="3 3" vertical={false} stroke="#F1F5F9" />
                <XAxis dataKey="day" stroke="#94A3B8" fontSize={12} tickLine={false} />
                <YAxis stroke="#94A3B8" fontSize={12} tickLine={false} />
                <Tooltip
                  contentStyle={{ borderRadius: 12, border: 'none', boxShadow: '0 4px 12px rgba(0,0,0,0.1)' }}
                />
                <Area type="monotone" dataKey="appointments" stroke="#1A73E8" strokeWidth={2} fillOpacity={1} fill="url(#colorApt)" />
                <Area type="monotone" dataKey="completed" stroke="#16A34A" strokeWidth={2} fillOpacity={1} fill="url(#colorComp)" />
              </AreaChart>
            </ResponsiveContainer>
          </div>
        </div>

        {/* Status Donut */}
        <div className="bg-white p-6 rounded-2xl border border-gray-100 shadow-sm flex flex-col justify-between">
          <div>
            <h3 className="font-bold text-gray-900 text-base mb-1">Tỷ lệ trạng thái lịch hẹn</h3>
            <p className="text-xs text-gray-500 mb-6">Thống kê phân bổ toàn hệ thống</p>

            <div className="h-44">
              <ResponsiveContainer width="100%" height="100%">
                <PieChart>
                  <Pie
                    data={STATUS_DISTRIBUTION}
                    innerRadius={50}
                    outerRadius={75}
                    paddingAngle={4}
                    dataKey="value"
                  >
                    {STATUS_DISTRIBUTION.map((entry, index) => (
                      <Cell key={`cell-${index}`} fill={entry.color} />
                    ))}
                  </Pie>
                  <Tooltip />
                </PieChart>
              </ResponsiveContainer>
            </div>
          </div>

          <div className="space-y-2 pt-4 border-t border-gray-100">
            {STATUS_DISTRIBUTION.map((item) => (
              <div key={item.name} className="flex items-center justify-between text-xs">
                <span className="flex items-center gap-2 text-gray-600">
                  <span className="w-2.5 h-2.5 rounded-full" style={{ backgroundColor: item.color }} />
                  {item.name}
                </span>
                <span className="font-semibold text-gray-900">{item.value}%</span>
              </div>
            ))}
          </div>
        </div>
      </div>

      {/* Recent Appointments & System Status */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <div className="lg:col-span-2 bg-white rounded-2xl border border-gray-100 shadow-sm p-6">
          <div className="flex items-center justify-between mb-4">
            <h3 className="font-bold text-gray-900 text-base">Lịch hẹn vừa phát sinh</h3>
            <Link to="/admin/lich-kham" className="text-xs font-semibold text-primary hover:underline flex items-center">
              Xem tất cả <ArrowUpRight className="w-3.5 h-3.5 ml-1" />
            </Link>
          </div>

          <div className="divide-y divide-gray-100">
            {recentApts.length === 0 ? (
              <div className="py-10 text-center text-xs text-gray-400">
                Chưa có lịch hẹn nào phát sinh.
              </div>
            ) : recentApts.map((apt) => (
              <div key={apt.id} className="py-3.5 flex items-center justify-between">
                <div>
                  <div className="flex items-center gap-2">
                    <span className="font-semibold text-sm text-gray-900">{apt.patientProfile?.fullName}</span>
                    <span className="text-xs text-primary font-mono">{apt.bookingCode}</span>
                  </div>
                  <div className="text-xs text-gray-500 mt-0.5">
                    {apt.serviceName} · {apt.bookingDate} ({apt.timeSlot})
                  </div>
                </div>
                <div className="text-right">
                  <Badge
                    variant={
                      apt.status === 'COMPLETED' ? 'success' :
                      apt.status === 'CONFIRMED' ? 'primary' :
                      apt.status === 'CANCELLED' ? 'danger' : 'warning'
                    }
                  >
                    {apt.status === 'COMPLETED' ? 'Đã khám' :
                     apt.status === 'CONFIRMED' ? 'Đã duyệt' :
                     apt.status === 'CANCELLED' ? 'Đã hủy' : 'Chờ khám'}
                  </Badge>
                  <div className="text-xs font-semibold text-gray-900 mt-1">
                    {apt.totalAmount?.toLocaleString('vi-VN')} đ
                  </div>
                </div>
              </div>
            ))}
          </div>
        </div>

        {/* Quick System Action Alerts */}
        <div className="bg-white rounded-2xl border border-gray-100 shadow-sm p-6 flex flex-col justify-between">
          <div>
            <h3 className="font-bold text-gray-900 text-base mb-4">Cần xử lý ngay</h3>
            <div className="space-y-3">
              <div className="p-3 bg-amber-50/70 border border-amber-200 rounded-xl text-xs flex items-start gap-2.5">
                <AlertCircle className="w-4 h-4 text-amber-600 flex-shrink-0 mt-0.5" />
                <div>
                  <span className="font-bold text-amber-900 block">3 bác sĩ mới đăng ký hồ sơ</span>
                  <span className="text-amber-800">Cần phê duyệt chứng chỉ hành nghề và văn bằng chuyên khoa.</span>
                </div>
              </div>

              <div className="p-3 bg-blue-50/70 border border-blue-200 rounded-xl text-xs flex items-start gap-2.5">
                <Clock className="w-4 h-4 text-primary flex-shrink-0 mt-0.5" />
                <div>
                  <span className="font-bold text-blue-900 block">Cập nhật lịch trực Tết Nguyên Đán</span>
                  <span className="text-blue-800">Bệnh viện Chợ Rẫy và BV Đại học Y Dược đã gửi thông báo điều chỉnh.</span>
                </div>
              </div>

              <div className="p-3 bg-emerald-50/70 border border-emerald-200 rounded-xl text-xs flex items-start gap-2.5">
                <CheckCircle2 className="w-4 h-4 text-emerald-600 flex-shrink-0 mt-0.5" />
                <div>
                  <span className="font-bold text-emerald-900 block">Sao lưu dữ liệu tự động</span>
                  <span className="text-emerald-800">Đã sao lưu lúc 03:00 sáng nay, dữ liệu an toàn 100%.</span>
                </div>
              </div>
            </div>
          </div>

          <div className="pt-4 border-t border-gray-100">
            <Link to="/admin/cai-dat">
              <button className="w-full py-2 bg-gray-50 hover:bg-gray-100 text-gray-700 text-xs font-semibold rounded-xl transition-colors">
                Xem cài đặt & Nhật ký kiểm toán
              </button>
            </Link>
          </div>
        </div>
      </div>
    </div>
  );
}
