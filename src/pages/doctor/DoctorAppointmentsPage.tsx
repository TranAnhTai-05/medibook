import { useState, useEffect } from 'react';
import { useAuth } from '../../context/AuthContext';
import { appointmentService, DoctorService } from '../../services/api';
import { Appointment } from '../../types';
import { Button } from '../../components/ui/Button';
import { Badge } from '../../components/ui/Badge';
import { Search, Download, Eye } from 'lucide-react';
import { format, parseISO } from 'date-fns';
import { vi } from 'date-fns/locale';

export default function DoctorAppointmentsPage() {
  const { user } = useAuth();
  const [appointments, setAppointments] = useState<Appointment[]>([]);
  const [loading, setLoading] = useState(true);
  const [searchTerm, setSearchTerm] = useState('');
  const [statusFilter, setStatusFilter] = useState<string>('ALL');
  const [dateFilter, setDateFilter] = useState<string>('');
  const [selectedApt, setSelectedApt] = useState<Appointment | null>(null);

  useEffect(() => {
    let active = true;
    async function loadData() {
      setLoading(true);
      let targetDoctorId = user?.doctorId || '';
      if (!targetDoctorId && user) {
        const docs = await DoctorService.getAll();
        const emailLower = user.email?.trim().toLowerCase();
        const matched = docs.find((d) =>
          d.userId === user.id || (emailLower && d.email?.trim().toLowerCase() === emailLower)
        );
        targetDoctorId = matched?.id || '';
      }
      const res = targetDoctorId
        ? await appointmentService.getByDoctorId(targetDoctorId)
        : (user?.role === 'SUPER_ADMIN' ? await appointmentService.getAll() : []);
      if (active) {
        setAppointments(res);
        setLoading(false);
      }
    }
    loadData();
    const handleFocus = () => loadData();
    const handleStorage = (e: Event) => {
      const customEvt = e as CustomEvent;
      if (customEvt.detail?.key === 'APPOINTMENTS') loadData();
    };
    window.addEventListener('focus', handleFocus);
    window.addEventListener('medibook:storage_updated', handleStorage);
    return () => {
      active = false;
      window.removeEventListener('focus', handleFocus);
      window.removeEventListener('medibook:storage_updated', handleStorage);
    };
  }, [user?.doctorId, user?.id, user?.email, user?.role]);

  const filtered = appointments.filter(apt => {
    const pName = apt.patientProfile?.fullName || '';
    const pPhone = apt.patientProfile?.phone || '';
    const matchesSearch = pName.toLowerCase().includes(searchTerm.toLowerCase()) ||
                          apt.bookingCode.toLowerCase().includes(searchTerm.toLowerCase()) ||
                          pPhone.includes(searchTerm);
    const matchesStatus = statusFilter === 'ALL' || apt.status === statusFilter;
    const matchesDate = !dateFilter || apt.bookingDate === dateFilter;
    return matchesSearch && matchesStatus && matchesDate;
  });

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">Danh sách lịch hẹn bệnh nhân</h1>
          <p className="text-sm text-gray-500">Quản lý và tra cứu toàn bộ hồ sơ đăng ký khám của bác sĩ</p>
        </div>
        <Button variant="outline" size="sm" onClick={() => alert('Xuất danh sách thành công!')}>
          <Download className="w-4 h-4 mr-2" />
          Xuất file Excel
        </Button>
      </div>

      {/* Filters */}
      <div className="bg-white p-4 rounded-xl shadow-sm border border-gray-100 flex flex-wrap gap-3 items-center">
        <div className="relative flex-1 min-w-[220px]">
          <Search className="w-4 h-4 text-gray-400 absolute left-3.5 top-1/2 -translate-y-1/2" />
          <input
            type="text"
            value={searchTerm}
            onChange={(e) => setSearchTerm(e.target.value)}
            placeholder="Tìm theo tên bệnh nhân, mã số, SĐT..."
            className="w-full pl-10 pr-4 py-2 text-sm bg-gray-50 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary focus:bg-white"
          />
        </div>

        <div className="w-44">
          <input
            type="date"
            value={dateFilter}
            onChange={(e) => setDateFilter(e.target.value)}
            className="w-full px-3 py-2 text-sm bg-gray-50 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary"
          />
        </div>

        <select
          value={statusFilter}
          onChange={(e) => setStatusFilter(e.target.value)}
          className="px-3 py-2 text-sm bg-gray-50 border border-gray-200 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary"
        >
          <option value="ALL">Tất cả trạng thái</option>
          <option value="CONFIRMED">Đã xác nhận</option>
          <option value="COMPLETED">Đã khám</option>
          <option value="CANCELLED">Đã hủy</option>
        </select>

        {(searchTerm || dateFilter || statusFilter !== 'ALL') && (
          <Button
            variant="ghost"
            size="sm"
            onClick={() => {
              setSearchTerm('');
              setDateFilter('');
              setStatusFilter('ALL');
            }}
          >
            Xóa lọc
          </Button>
        )}
      </div>

      {/* Table */}
      <div className="bg-white rounded-xl shadow-sm border border-gray-100 overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full text-left text-sm text-gray-600">
            <thead className="bg-gray-50 text-xs uppercase text-gray-500 font-semibold border-b border-gray-100">
              <tr>
                <th className="px-5 py-3.5">Mã số & STT</th>
                <th className="px-5 py-3.5">Bệnh nhân</th>
                <th className="px-5 py-3.5">Ngày & Khung giờ</th>
                <th className="px-5 py-3.5">Dịch vụ</th>
                <th className="px-5 py-3.5">Trạng thái</th>
                <th className="px-5 py-3.5 text-right">Thao tác</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-gray-100">
              {loading ? (
                <tr>
                  <td colSpan={6} className="text-center py-10 text-gray-400">Đang tải dữ liệu...</td>
                </tr>
              ) : filtered.length === 0 ? (
                <tr>
                  <td colSpan={6} className="text-center py-10 text-gray-400">Không tìm thấy lịch hẹn phù hợp</td>
                </tr>
              ) : (
                filtered.map((apt) => (
                  <tr key={apt.id} className="hover:bg-blue-50/30 transition-colors">
                    <td className="px-5 py-4">
                      <div className="font-semibold text-primary">{apt.bookingCode}</div>
                      <div className="text-xs text-gray-500">STT #{apt.queueNumber}</div>
                    </td>
                    <td className="px-5 py-4">
                      <div className="font-medium text-gray-900">{apt.patientProfile?.fullName}</div>
                      <div className="text-xs text-gray-500">{apt.patientProfile?.phone} · {apt.patientProfile?.gender === 'NAM' ? 'Nam' : 'Nữ'}</div>
                    </td>
                    <td className="px-5 py-4">
                      <div className="font-medium text-gray-900">
                        {apt.bookingDate}
                      </div>
                      <div className="text-xs text-gray-500">{apt.timeSlot}</div>
                    </td>
                    <td className="px-5 py-4">
                      <span className="text-xs px-2.5 py-1 rounded bg-gray-100 text-gray-700 font-medium">
                        {apt.serviceName}
                      </span>
                    </td>
                    <td className="px-5 py-4">
                      <Badge
                        variant={
                          apt.status === 'COMPLETED' ? 'success' :
                          apt.status === 'CONFIRMED' ? 'primary' :
                          apt.status === 'CANCELLED' ? 'danger' : 'warning'
                        }
                      >
                        {apt.status === 'COMPLETED' ? 'Đã khám' :
                         apt.status === 'CONFIRMED' ? 'Đã xác nhận' :
                         apt.status === 'CANCELLED' ? 'Đã hủy' : 'Chờ khám'}
                      </Badge>
                    </td>
                    <td className="px-5 py-4 text-right">
                      <Button
                        size="sm"
                        variant="ghost"
                        onClick={() => setSelectedApt(apt)}
                      >
                        <Eye className="w-4 h-4 mr-1 text-primary" />
                        Chi tiết
                      </Button>
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>
      </div>

      {/* Appointment Detail Modal */}
      {selectedApt && (
        <div className="fixed inset-0 z-50 bg-black/50 flex items-center justify-center p-4">
          <div className="bg-white rounded-2xl max-w-lg w-full p-6 shadow-xl relative animate-in fade-in zoom-in-95 duration-200">
            <h3 className="text-lg font-bold text-gray-900 mb-4">Chi tiết lịch hẹn {selectedApt.bookingCode}</h3>

            <div className="space-y-3 text-sm">
              <div className="flex justify-between py-2 border-b border-gray-100">
                <span className="text-gray-500">Người khám:</span>
                <span className="font-semibold text-gray-900">{selectedApt.patientProfile?.fullName}</span>
              </div>
              <div className="flex justify-between py-2 border-b border-gray-100">
                <span className="text-gray-500">Số điện thoại:</span>
                <span className="font-medium text-gray-800">{selectedApt.patientProfile?.phone}</span>
              </div>
              <div className="flex justify-between py-2 border-b border-gray-100">
                <span className="text-gray-500">Thời gian:</span>
                <span className="font-medium text-gray-800">{selectedApt.timeSlot} - {selectedApt.bookingDate}</span>
              </div>
              <div className="flex justify-between py-2 border-b border-gray-100">
                <span className="text-gray-500">Phí khám:</span>
                <span className="font-bold text-primary">{selectedApt.totalAmount?.toLocaleString('vi-VN')} đ</span>
              </div>
              <div className="flex justify-between py-2 border-b border-gray-100">
                <span className="text-gray-500">Thanh toán:</span>
                <span className="font-medium text-emerald-600">{selectedApt.paymentStatus === 'PAID' ? 'Đã thanh toán Online' : 'Tại quầy'}</span>
              </div>
              <div className="py-2 border-b border-gray-100">
                <span className="text-gray-500 block mb-1">Lý do khám / Triệu chứng:</span>
                <p className="bg-gray-50 p-3 rounded-lg text-gray-800 text-xs leading-relaxed">
                  {selectedApt.symptomReason || 'Bệnh nhân đăng ký khám sức khỏe theo hẹn.'}
                </p>
              </div>
            </div>

            <div className="mt-6 flex justify-end">
              <Button onClick={() => setSelectedApt(null)}>Đóng</Button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
