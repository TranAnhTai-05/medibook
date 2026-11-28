import { useState, useEffect, useMemo } from 'react';
import {
  BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer, PieChart, Pie, Cell
} from 'recharts';
import { Users, CalendarCheck, Star, DollarSign, RefreshCw } from 'lucide-react';
import { useAuth } from '../../context/AuthContext';
import { AppointmentService, DoctorService, ReviewService } from '../../services/api';
import { Appointment, Review } from '../../types';

function formatRevenue(amount: number): string {
  if (!amount || amount <= 0) return '0 đ';
  if (amount >= 1_000_000) {
    const millions = amount / 1_000_000;
    return `${millions % 1 === 0 ? millions.toFixed(0) : millions.toFixed(1)} tr`;
  }
  return `${amount.toLocaleString('vi-VN')} đ`;
}

function getMonthKey(date: Date): string {
  return `${date.getFullYear()}-${String(date.getMonth() + 1).padStart(2, '0')}`;
}

export default function DoctorStatsPage() {
  const { user } = useAuth();
  const [period, setPeriod] = useState<'1m' | '3m' | '6m' | '1y'>('6m');
  const [appointments, setAppointments] = useState<Appointment[]>([]);
  const [reviews, setReviews] = useState<Review[]>([]);
  const [loading, setLoading] = useState(true);

  const loadStats = async () => {
    setLoading(true);
    try {
      let doctorId = user?.doctorId || '';
      if (!doctorId && (user?.email || user?.id)) {
        const allDocs = await DoctorService.getAll();
        const emailLower = user?.email?.trim().toLowerCase();
        const matched = allDocs.find(
          (d) =>
            (user?.id && d.userId === user.id) ||
            (emailLower && d.email?.trim().toLowerCase() === emailLower)
        );
        if (matched) doctorId = matched.id;
      }

      if (!doctorId) {
        setAppointments([]);
        setReviews([]);
        return;
      }

      const [apts, revs] = await Promise.all([
        AppointmentService.getByDoctor(doctorId),
        ReviewService.getByTarget('DOCTOR', doctorId)
      ]);
      setAppointments(apts);
      setReviews(revs);
    } catch (err) {
      console.warn('Error loading doctor stats:', err);
      setAppointments([]);
      setReviews([]);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    loadStats();
  }, [user?.doctorId, user?.email, user?.id]);

  const monthsCount = period === '1m' ? 1 : period === '3m' ? 3 : period === '1y' ? 12 : 6;

  const {
    filteredAppointments,
    completedCount,
    cancelledCount,
    totalRevenue,
    attendanceRate,
    cancelRate,
    monthlyData,
    avgPerMonth,
    avgRating,
    satisfiedPercent,
    ratingData
  } = useMemo(() => {
    const now = new Date();
    const monthBuckets: { key: string; month: string; visits: number; completed: number; revenue: number }[] = [];
    for (let i = monthsCount - 1; i >= 0; i--) {
      const d = new Date(now.getFullYear(), now.getMonth() - i, 1);
      monthBuckets.push({
        key: getMonthKey(d),
        month: `Thg ${d.getMonth() + 1}`,
        visits: 0,
        completed: 0,
        revenue: 0
      });
    }

    const bucketMap = new Map(monthBuckets.map((b) => [b.key, b]));
    const inPeriod: Appointment[] = [];

    for (const apt of appointments) {
      const dateStr = String(apt.bookingDate || apt.createdAt || '').slice(0, 7); // YYYY-MM
      const bucket = bucketMap.get(dateStr);
      if (bucket) {
        inPeriod.push(apt);
        if (apt.status !== 'CANCELLED' && apt.status !== 'NO_SHOW') {
          bucket.visits += 1;
        }
        if (apt.status === 'COMPLETED') {
          bucket.completed += 1;
        }
        if (apt.status === 'COMPLETED' || apt.paymentStatus === 'PAID') {
          bucket.revenue += Number(apt.totalAmount || apt.consultationFee || 0);
        }
      }
    }

    const completed = inPeriod.filter((a) => a.status === 'COMPLETED').length;
    const cancelled = inPeriod.filter((a) => a.status === 'CANCELLED' || a.status === 'NO_SHOW').length;
    const revenue = inPeriod
      .filter((a) => a.status === 'COMPLETED' || a.paymentStatus === 'PAID')
      .reduce((sum, a) => sum + Number(a.totalAmount || a.consultationFee || 0), 0);

    const total = inPeriod.length;
    const attendance = total > 0 ? Number((((total - cancelled) / total) * 100).toFixed(1)) : 0;
    const cancelPct = total > 0 ? Number(((cancelled / total) * 100).toFixed(1)) : 0;

    const totalVisitsInBuckets = monthBuckets.reduce((sum, b) => sum + b.visits, 0);
    const avgMonthly = monthsCount > 0 ? Math.round(totalVisitsInBuckets / monthsCount) : 0;

    const revTotal = reviews.length;
    const avgRev = revTotal > 0
      ? Number((reviews.reduce((s, r) => s + Number(r.rating || 0), 0) / revTotal).toFixed(2))
      : 0;
    const fiveStar = reviews.filter((r) => Math.round(r.rating) === 5).length;
    const fourStar = reviews.filter((r) => Math.round(r.rating) === 4).length;
    const threeStar = reviews.filter((r) => Math.round(r.rating) === 3).length;
    const lowStar = reviews.filter((r) => Math.round(r.rating) <= 2).length;
    const satPct = revTotal > 0 ? Math.round(((fiveStar + fourStar) / revTotal) * 100) : 0;

    const toPct = (count: number) => (revTotal > 0 ? Math.round((count / revTotal) * 100) : 0);

    return {
      filteredAppointments: inPeriod,
      completedCount: completed,
      cancelledCount: cancelled,
      totalRevenue: revenue,
      attendanceRate: attendance,
      cancelRate: cancelPct,
      monthlyData: monthBuckets,
      avgPerMonth: avgMonthly,
      avgRating: avgRev,
      satisfiedPercent: satPct,
      ratingData: [
        { name: '5 sao', value: toPct(fiveStar), count: fiveStar, color: '#16A34A' },
        { name: '4 sao', value: toPct(fourStar), count: fourStar, color: '#1A73E8' },
        { name: '3 sao', value: toPct(threeStar), count: threeStar, color: '#F59E0B' },
        { name: '1-2 sao', value: toPct(lowStar), count: lowStar, color: '#DC2626' }
      ]
    };
  }, [appointments, reviews, monthsCount]);

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">Báo cáo & Thống kê</h1>
          <p className="text-sm text-gray-500">Hiệu quả tiếp nhận bệnh nhân và doanh thu thực tế từ lịch khám</p>
        </div>
        <div className="flex items-center gap-2">
          <button
            type="button"
            onClick={loadStats}
            disabled={loading}
            className="px-3 py-2 bg-white border border-gray-200 rounded-lg text-sm text-gray-600 hover:bg-gray-50 inline-flex items-center gap-1.5 shadow-sm cursor-pointer"
          >
            <RefreshCw className={`w-4 h-4 ${loading ? 'animate-spin' : ''}`} />
            Làm mới
          </button>
          <select
            value={period}
            onChange={(e) => setPeriod(e.target.value as '1m' | '3m' | '6m' | '1y')}
            className="px-3 py-2 bg-white border border-gray-200 rounded-lg text-sm text-gray-700 focus:outline-none focus:ring-2 focus:ring-primary shadow-sm"
          >
            <option value="1m">Tháng này</option>
            <option value="3m">3 tháng gần nhất</option>
            <option value="6m">6 tháng gần nhất</option>
            <option value="1y">12 tháng gần nhất</option>
          </select>
        </div>
      </div>

      {/* KPI Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
        <div className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm flex items-center gap-4">
          <div className="w-12 h-12 rounded-xl bg-blue-50 text-primary flex items-center justify-center shrink-0">
            <Users className="w-6 h-6" />
          </div>
          <div>
            <div className="text-2xl font-bold text-gray-900">
              {loading ? '...' : completedCount.toLocaleString('vi-VN')}
            </div>
            <div className="text-xs text-gray-500">Lượt khám hoàn thành</div>
            <span className="text-xs text-slate-500 font-medium inline-flex items-center mt-0.5">
              Tổng lịch đặt: {filteredAppointments.length} ca
            </span>
          </div>
        </div>

        <div className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm flex items-center gap-4">
          <div className="w-12 h-12 rounded-xl bg-emerald-50 text-emerald-600 flex items-center justify-center shrink-0">
            <DollarSign className="w-6 h-6" />
          </div>
          <div>
            <div className="text-2xl font-bold text-gray-900">
              {loading ? '...' : formatRevenue(totalRevenue)}
            </div>
            <div className="text-xs text-gray-500">Tổng doanh thu (VNĐ)</div>
            <span className={`text-xs font-medium inline-flex items-center mt-0.5 ${totalRevenue > 0 ? 'text-emerald-600' : 'text-gray-400'}`}>
              {totalRevenue > 0 ? 'Tính từ các ca đã khám / thanh toán' : 'Chưa phát sinh doanh thu'}
            </span>
          </div>
        </div>

        <div className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm flex items-center gap-4">
          <div className="w-12 h-12 rounded-xl bg-amber-50 text-amber-500 flex items-center justify-center shrink-0">
            <Star className="w-6 h-6 fill-amber-400 text-amber-400" />
          </div>
          <div>
            <div className="text-2xl font-bold text-gray-900">
              {loading ? '...' : reviews.length > 0 ? `${avgRating} / 5.0` : 'Chưa có'}
            </div>
            <div className="text-xs text-gray-500">Đánh giá trung bình ({reviews.length} lượt)</div>
            <span className={`text-xs font-medium inline-flex items-center mt-0.5 ${reviews.length > 0 ? 'text-amber-600' : 'text-gray-400'}`}>
              {reviews.length > 0 ? `${satisfiedPercent}% Hài lòng` : 'Chưa có đánh giá'}
            </span>
          </div>
        </div>

        <div className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm flex items-center gap-4">
          <div className="w-12 h-12 rounded-xl bg-purple-50 text-purple-600 flex items-center justify-center shrink-0">
            <CalendarCheck className="w-6 h-6" />
          </div>
          <div>
            <div className="text-2xl font-bold text-gray-900">
              {loading ? '...' : filteredAppointments.length > 0 ? `${attendanceRate}%` : '0%'}
            </div>
            <div className="text-xs text-gray-500">Tỷ lệ giữ lịch khám</div>
            <span className="text-xs text-gray-500 font-medium inline-flex items-center mt-0.5">
              {filteredAppointments.length > 0
                ? `Hủy / Vắng: ${cancelRate}% (${cancelledCount} ca)`
                : 'Chưa có dữ liệu lịch hẹn'}
            </span>
          </div>
        </div>
      </div>

      {/* Main Charts */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <div className="lg:col-span-2 bg-white p-6 rounded-2xl border border-gray-100 shadow-sm">
          <div className="flex items-center justify-between mb-6">
            <div>
              <h3 className="font-bold text-gray-900 text-base">Số lượng lượt khám theo tháng</h3>
              <p className="text-xs text-gray-500">Biểu đồ thể hiện lượt bệnh nhân tiếp nhận thực tế</p>
            </div>
            <span className="text-xs px-2.5 py-1 bg-blue-50 text-primary font-medium rounded-full">
              Trung bình {avgPerMonth} ca/tháng
            </span>
          </div>

          <div className="h-72">
            {monthlyData.every((m) => m.visits === 0) ? (
              <div className="h-full flex flex-col items-center justify-center text-center text-gray-400 text-sm bg-gray-50/70 rounded-xl border border-dashed border-gray-200 px-4">
                <Users className="w-10 h-10 text-gray-300 mb-2" />
                <p className="font-medium text-gray-600">Chưa có lượt khám nào trong khoảng thời gian này</p>
                <p className="text-xs text-gray-400 mt-1">Biểu đồ sẽ tự động cập nhật ngay khi bệnh nhân đặt lịch với bạn.</p>
              </div>
            ) : (
              <ResponsiveContainer width="100%" height="100%">
                <BarChart data={monthlyData} margin={{ top: 10, right: 10, left: -20, bottom: 0 }}>
                  <CartesianGrid strokeDasharray="3 3" vertical={false} stroke="#F1F5F9" />
                  <XAxis dataKey="month" stroke="#94A3B8" fontSize={12} tickLine={false} />
                  <YAxis allowDecimals={false} stroke="#94A3B8" fontSize={12} tickLine={false} />
                  <Tooltip
                    formatter={(value: any) => [`${value} lượt khám`, 'Lượt khám']}
                    contentStyle={{ borderRadius: 12, border: 'none', boxShadow: '0 4px 12px rgba(0,0,0,0.1)' }}
                  />
                  <Bar dataKey="visits" fill="#1A73E8" radius={[6, 6, 0, 0]} />
                </BarChart>
              </ResponsiveContainer>
            )}
          </div>
        </div>

        {/* Rating breakdown */}
        <div className="bg-white p-6 rounded-2xl border border-gray-100 shadow-sm flex flex-col justify-between">
          <div>
            <h3 className="font-bold text-gray-900 text-base mb-1">Mức độ hài lòng</h3>
            <p className="text-xs text-gray-500 mb-6">Phản hồi của người bệnh sau khi khám</p>

            <div className="h-44 flex items-center justify-center">
              {reviews.length === 0 ? (
                <div className="text-center text-gray-400 text-xs">
                  <Star className="w-8 h-8 mx-auto text-gray-300 mb-2" />
                  Chưa có đánh giá từ người bệnh
                </div>
              ) : (
                <ResponsiveContainer width="100%" height="100%">
                  <PieChart>
                    <Pie
                      data={ratingData.filter((r) => r.value > 0)}
                      innerRadius={50}
                      outerRadius={75}
                      paddingAngle={4}
                      dataKey="value"
                    >
                      {ratingData.filter((r) => r.value > 0).map((entry, index) => (
                        <Cell key={`cell-${index}`} fill={entry.color} />
                      ))}
                    </Pie>
                    <Tooltip formatter={(value: any) => [`${value}%`, 'Tỷ lệ']} />
                  </PieChart>
                </ResponsiveContainer>
              )}
            </div>
          </div>

          <div className="space-y-2 pt-4 border-t border-gray-100">
            {ratingData.map((item) => (
              <div key={item.name} className="flex items-center justify-between text-xs">
                <span className="flex items-center gap-2 text-gray-600">
                  <span className="w-2.5 h-2.5 rounded-full" style={{ backgroundColor: item.color }} />
                  {item.name}
                </span>
                <span className="font-semibold text-gray-900">
                  {item.value}% ({item.count})
                </span>
              </div>
            ))}
          </div>
        </div>
      </div>
    </div>
  );
}
