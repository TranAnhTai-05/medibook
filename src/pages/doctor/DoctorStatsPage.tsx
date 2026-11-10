import { useState } from 'react';
import {
  BarChart, Bar, LineChart, Line, XAxis, YAxis, CartesianGrid, Tooltip, ResponsiveContainer, PieChart, Pie, Cell
} from 'recharts';
import { Users, CalendarCheck, TrendingUp, Star, Award, DollarSign } from 'lucide-react';

const MONTHLY_DATA = [
  { month: 'Thg 6', visits: 180, revenue: 54 },
  { month: 'Thg 7', visits: 210, revenue: 63 },
  { month: 'Thg 8', visits: 245, revenue: 73.5 },
  { month: 'Thg 9', visits: 230, revenue: 69 },
  { month: 'Thg 10', visits: 290, revenue: 87 },
  { month: 'Thg 11', visits: 310, revenue: 93 },
];

const RATING_DATA = [
  { name: '5 sao', value: 85, color: '#16A34A' },
  { name: '4 sao', value: 12, color: '#1A73E8' },
  { name: '3 sao', value: 2, color: '#F59E0B' },
  { name: '1-2 sao', value: 1, color: '#DC2626' },
];

export default function DoctorStatsPage() {
  const [period, setPeriod] = useState('6m');

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">Báo cáo & Thống kê</h1>
          <p className="text-sm text-gray-500">Hiệu quả tiếp nhận bệnh nhân và doanh thu từ lịch khám</p>
        </div>
        <select
          value={period}
          onChange={(e) => setPeriod(e.target.value)}
          className="px-3 py-2 bg-white border border-gray-200 rounded-lg text-sm text-gray-700 focus:outline-none focus:ring-2 focus:ring-primary shadow-sm"
        >
          <option value="1m">Tháng này</option>
          <option value="3m">3 tháng gần nhất</option>
          <option value="6m">6 tháng gần nhất</option>
          <option value="1y">Năm 2024</option>
        </select>
      </div>

      {/* KPI Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
        <div className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm flex items-center gap-4">
          <div className="w-12 h-12 rounded-xl bg-blue-50 text-primary flex items-center justify-center">
            <Users className="w-6 h-6" />
          </div>
          <div>
            <div className="text-2xl font-bold text-gray-900">1,465</div>
            <div className="text-xs text-gray-500">Lượt khám hoàn thành</div>
            <span className="text-xs text-emerald-600 font-medium inline-flex items-center mt-0.5">
              +14% so với kỳ trước
            </span>
          </div>
        </div>

        <div className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm flex items-center gap-4">
          <div className="w-12 h-12 rounded-xl bg-emerald-50 text-emerald-600 flex items-center justify-center">
            <DollarSign className="w-6 h-6" />
          </div>
          <div>
            <div className="text-2xl font-bold text-gray-900">439.5 tr</div>
            <div className="text-xs text-gray-500">Tổng doanh thu (VNĐ)</div>
            <span className="text-xs text-emerald-600 font-medium inline-flex items-center mt-0.5">
              +18.5% tăng trưởng
            </span>
          </div>
        </div>

        <div className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm flex items-center gap-4">
          <div className="w-12 h-12 rounded-xl bg-amber-50 text-amber-500 flex items-center justify-center">
            <Star className="w-6 h-6 fill-amber-400 text-amber-400" />
          </div>
          <div>
            <div className="text-2xl font-bold text-gray-900">4.92 / 5.0</div>
            <div className="text-xs text-gray-500">Đánh giá trung bình (184 lượt)</div>
            <span className="text-xs text-amber-600 font-medium inline-flex items-center mt-0.5">
              98% Hài lòng
            </span>
          </div>
        </div>

        <div className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm flex items-center gap-4">
          <div className="w-12 h-12 rounded-xl bg-purple-50 text-purple-600 flex items-center justify-center">
            <CalendarCheck className="w-6 h-6" />
          </div>
          <div>
            <div className="text-2xl font-bold text-gray-900">96.8%</div>
            <div className="text-xs text-gray-500">Tỷ lệ có mặt đúng giờ</div>
            <span className="text-xs text-gray-500 font-medium inline-flex items-center mt-0.5">
              Hủy lịch: 3.2%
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
              <p className="text-xs text-gray-500">Biểu đồ thể hiện lượt bệnh nhân tiếp nhận</p>
            </div>
            <span className="text-xs px-2.5 py-1 bg-blue-50 text-primary font-medium rounded-full">
              Trung bình 244 ca/tháng
            </span>
          </div>

          <div className="h-72">
            <ResponsiveContainer width="100%" height="100%">
              <BarChart data={MONTHLY_DATA} margin={{ top: 10, right: 10, left: -20, bottom: 0 }}>
                <CartesianGrid strokeDasharray="3 3" vertical={false} stroke="#F1F5F9" />
                <XAxis dataKey="month" stroke="#94A3B8" fontSize={12} tickLine={false} />
                <YAxis stroke="#94A3B8" fontSize={12} tickLine={false} />
                <Tooltip
                  formatter={(value: any) => [`${value} lượt khám`, 'Lượt khám']}
                  contentStyle={{ borderRadius: 12, border: 'none', boxShadow: '0 4px 12px rgba(0,0,0,0.1)' }}
                />
                <Bar dataKey="visits" fill="#1A73E8" radius={[6, 6, 0, 0]} />
              </BarChart>
            </ResponsiveContainer>
          </div>
        </div>

        {/* Rating breakdown */}
        <div className="bg-white p-6 rounded-2xl border border-gray-100 shadow-sm flex flex-col justify-between">
          <div>
            <h3 className="font-bold text-gray-900 text-base mb-1">Mức độ hài lòng</h3>
            <p className="text-xs text-gray-500 mb-6">Phản hồi của người bệnh sau khi khám</p>

            <div className="h-44">
              <ResponsiveContainer width="100%" height="100%">
                <PieChart>
                  <Pie
                    data={RATING_DATA}
                    innerRadius={50}
                    outerRadius={75}
                    paddingAngle={4}
                    dataKey="value"
                  >
                    {RATING_DATA.map((entry, index) => (
                      <Cell key={`cell-${index}`} fill={entry.color} />
                    ))}
                  </Pie>
                  <Tooltip />
                </PieChart>
              </ResponsiveContainer>
            </div>
          </div>

          <div className="space-y-2 pt-4 border-t border-gray-100">
            {RATING_DATA.map((item) => (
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
    </div>
  );
}
