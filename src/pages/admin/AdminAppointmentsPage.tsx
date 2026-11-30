import { useState, useEffect, useCallback } from 'react';
import { appointmentService, facilityService, doctorService } from '../../services/api';
import { Appointment, Facility, Doctor, AppointmentStatus } from '../../types';
import { Button } from '../../components/ui/Button';
import { Badge } from '../../components/ui/Badge';
import {
  Search, Calendar, Download, Edit3, Eye, ChevronLeft, ChevronRight, Check, Building2, RefreshCw
} from 'lucide-react';
import { format } from 'date-fns';
import { useToast } from '../../context/ToastContext';
import { useAuth } from '../../context/AuthContext';

export default function AdminAppointmentsPage() {
  const { user } = useAuth();
  const isFacilityAdmin = user?.role === 'FACILITY_ADMIN' && Boolean(user?.facilityId);

  const [appointments, setAppointments] = useState<Appointment[]>([]);
  const [facilities, setFacilities] = useState<Facility[]>([]);
  const [doctors, setDoctors] = useState<Doctor[]>([]);
  const [loading, setLoading] = useState(true);
  const [viewMode, setViewMode] = useState<'TABLE' | 'CALENDAR'>('TABLE');
  const { showToast } = useToast();

  // Filters
  const [search, setSearch] = useState('');
  const [statusFilter, setStatusFilter] = useState('ALL');
  const [facilityFilter, setFacilityFilter] = useState('ALL');
  const [dateRange, setDateRange] = useState('');

  // Pagination
  const [currentPage, setCurrentPage] = useState(1);
  const pageSize = 15;

  // Modals & drawers
  const [selectedApt, setSelectedApt] = useState<Appointment | null>(null);
  const [statusModalApt, setStatusModalApt] = useState<Appointment | null>(null);
  const [newStatus, setNewStatus] = useState<AppointmentStatus>('CONFIRMED');
  const [newPaymentStatus, setNewPaymentStatus] = useState<Appointment['paymentStatus']>('UNPAID');

  const loadData = useCallback(async (showSpinner = true) => {
    if (showSpinner) setLoading(true);
    const [apts, facs, docs] = await Promise.all([
      isFacilityAdmin && user?.facilityId
        ? appointmentService.getByFacility(user.facilityId)
        : appointmentService.getAll(),
      facilityService.getAll(),
      doctorService.getAll()
    ]);
    setAppointments(apts);
    setFacilities(facs);
    setDoctors(docs);
    if (showSpinner) setLoading(false);
  }, [isFacilityAdmin, user?.facilityId]);

  useEffect(() => {
    loadData(true);

    const handleFocus = () => loadData(false);
    const handleStorage = (e: Event) => {
      const customEvt = e as CustomEvent;
      if (customEvt.detail?.key === 'APPOINTMENTS') {
        loadData(false);
      }
    };
    window.addEventListener('focus', handleFocus);
    window.addEventListener('medibook:storage_updated', handleStorage);
    return () => {
      window.removeEventListener('focus', handleFocus);
      window.removeEventListener('medibook:storage_updated', handleStorage);
    };
  }, [loadData]);

  const currentFacility = isFacilityAdmin
    ? facilities.find(f => f.id === user?.facilityId)
    : undefined;

  // Khóa cuộn trang nền khi mở bất kỳ modal nào để chống giật trang
  useEffect(() => {
    if (statusModalApt || selectedApt) {
      const originalOverflow = document.body.style.overflow;
      document.body.style.overflow = 'hidden';
      return () => {
        document.body.style.overflow = originalOverflow;
      };
    }
  }, [statusModalApt, selectedApt]);

  const getDoctorName = (doctorId?: string) => {
    if (!doctorId) return 'Khám theo chuyên khoa / Cơ sở';
    const d = doctors.find(doc => doc.id === doctorId);
    return d ? `${d.title} ${d.fullName}` : 'Bác sĩ chuyên khoa';
  };

  const getFacilityName = (facilityId?: string) => {
    if (!facilityId) return 'Cơ sở MediBook';
    const f = facilities.find(fac => fac.id === facilityId);
    return f ? f.name : 'Cơ sở y tế liên kết';
  };

  const filtered = appointments.filter(a => {
    const pName = a.patientProfile?.fullName || '';
    const pPhone = a.patientProfile?.phone || '';
    const doc = a.doctorId ? doctors.find(d => d.id === a.doctorId) : undefined;
    const docName = getDoctorName(a.doctorId);
    const effectiveFacilityId = a.facilityId || doc?.facilityId;

    if (isFacilityAdmin && user?.facilityId && effectiveFacilityId !== user.facilityId) {
      return false;
    }

    const matchSearch =
      pName.toLowerCase().includes(search.toLowerCase()) ||
      a.bookingCode.toLowerCase().includes(search.toLowerCase()) ||
      pPhone.includes(search) ||
      docName.toLowerCase().includes(search.toLowerCase());
    const matchStatus = statusFilter === 'ALL' || a.status === statusFilter;
    const matchFacility = isFacilityAdmin || facilityFilter === 'ALL' || effectiveFacilityId === facilityFilter;
    const matchDate = !dateRange || a.bookingDate === dateRange;
    return matchSearch && matchStatus && matchFacility && matchDate;
  });

  useEffect(() => {
    setCurrentPage(1);
  }, [search, statusFilter, facilityFilter, dateRange]);

  const totalPages = Math.ceil(filtered.length / pageSize) || 1;
  const safeCurrentPage = Math.min(Math.max(1, currentPage), totalPages);
  const paginated = filtered.slice((safeCurrentPage - 1) * pageSize, safeCurrentPage * pageSize);

  const handleUpdateStatus = async () => {
    if (!statusModalApt) return;
    const updated = await appointmentService.updateStatus(
      statusModalApt.id,
      newStatus,
      undefined,
      undefined,
      newPaymentStatus
    );
    setAppointments(prev =>
      prev.map(a =>
        a.id === statusModalApt.id
          ? { ...a, status: updated?.status || newStatus, paymentStatus: updated?.paymentStatus || newPaymentStatus }
          : a
      )
    );
    setStatusModalApt(null);
    showToast('success', `Đã cập nhật trạng thái lịch khám #${statusModalApt.bookingCode}`);
  };

  const handleExportCSV = () => {
    const headers = 'Mã lịch,Họ tên,SĐT,Bác sĩ,Cơ sở,Ngày,Khung giờ,Giá tiền,Trạng thái\n';
    const rows = filtered.map(a =>
      `"${a.bookingCode}","${a.patientProfile?.fullName || ''}","${a.patientProfile?.phone || ''}","${getDoctorName(a.doctorId)}","${getFacilityName(a.facilityId)}","${a.bookingDate}","${a.timeSlot}","${a.totalAmount || a.consultationFee}","${a.status}"`
    ).join('\n');
    const blob = new Blob([headers + rows], { type: 'text/csv;charset=utf-8;' });
    const url = URL.createObjectURL(blob);
    const link = document.createElement('a');
    link.href = url;
    link.download = `medibook_appointments_${format(new Date(), 'yyyyMMdd')}.csv`;
    link.click();
    showToast('success', 'Đã tải xuống danh sách lịch khám CSV thành công!');
  };

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">Quản lý Lịch khám</h1>
          {isFacilityAdmin ? (
            <p className="text-sm text-teal-700 font-medium flex items-center gap-1.5 mt-0.5">
              <Building2 className="w-4 h-4 shrink-0" />
              Cơ sở đang quản lý: {currentFacility?.name || user?.facilityId}
            </p>
          ) : (
            <p className="text-sm text-gray-500">Toàn bộ danh sách đăng ký khám bệnh viện, phòng khám và bác sĩ</p>
          )}
        </div>
        <div className="flex items-center gap-2.5 flex-wrap">
          <Button variant="outline" size="sm" onClick={() => loadData(true)}>
            <RefreshCw className="w-4 h-4 mr-1.5" />
            Làm mới
          </Button>
          <div className="flex bg-gray-100 p-1 rounded-xl">
            <button
              onClick={() => setViewMode('TABLE')}
              className={`px-3 py-1.5 text-xs font-semibold rounded-lg transition-colors ${
                viewMode === 'TABLE' ? 'bg-white shadow text-gray-900' : 'text-gray-500 hover:text-gray-900'
              }`}
            >
              Bảng dữ liệu
            </button>
            <button
              onClick={() => setViewMode('CALENDAR')}
              className={`px-3 py-1.5 text-xs font-semibold rounded-lg transition-colors ${
                viewMode === 'CALENDAR' ? 'bg-white shadow text-gray-900' : 'text-gray-500 hover:text-gray-900'
              }`}
            >
              Xem theo Lịch
            </button>
          </div>
          <Button variant="outline" size="sm" onClick={handleExportCSV}>
            <Download className="w-4 h-4 mr-2" />
            Xuất file CSV
          </Button>
        </div>
      </div>

      {/* Filter Toolbar */}
      <div className="bg-white p-4 rounded-xl border border-gray-100 shadow-sm flex flex-wrap gap-3 items-center">
        <div className="relative flex-1 min-w-[200px]">
          <Search className="w-4 h-4 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
          <input
            type="text"
            placeholder="Tìm theo mã, bệnh nhân, bác sĩ, SĐT..."
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            className="w-full pl-9 pr-3 py-2 text-xs bg-gray-50 border border-gray-200 rounded-lg focus:outline-none focus:ring-1 focus:ring-primary"
          />
        </div>

        <select
          value={statusFilter}
          onChange={(e) => setStatusFilter(e.target.value)}
          className="px-3 py-2 text-xs bg-gray-50 border border-gray-200 rounded-lg focus:outline-none focus:ring-1 focus:ring-primary"
        >
          <option value="ALL">Tất cả trạng thái</option>
          <option value="CONFIRMED">Đã xác nhận</option>
          <option value="COMPLETED">Đã khám</option>
          <option value="CANCELLED">Đã hủy</option>
        </select>

        {!isFacilityAdmin && (
          <select
            value={facilityFilter}
            onChange={(e) => setFacilityFilter(e.target.value)}
            className="px-3 py-2 text-xs bg-gray-50 border border-gray-200 rounded-lg focus:outline-none focus:ring-1 focus:ring-primary max-w-[200px]"
          >
            <option value="ALL">Tất cả Cơ sở y tế</option>
            {facilities.map(f => (
              <option key={f.id} value={f.id}>{f.name}</option>
            ))}
          </select>
        )}

        <input
          type="date"
          value={dateRange}
          onChange={(e) => setDateRange(e.target.value)}
          className="px-3 py-2 text-xs bg-gray-50 border border-gray-200 rounded-lg focus:outline-none focus:ring-1 focus:ring-primary"
        />

        {(search || statusFilter !== 'ALL' || facilityFilter !== 'ALL' || dateRange) && (
          <button
            onClick={() => {
              setSearch('');
              setStatusFilter('ALL');
              setFacilityFilter('ALL');
              setDateRange('');
            }}
            className="text-xs text-red-600 hover:underline px-2"
          >
            Xóa lọc
          </button>
        )}
      </div>

      {/* Main View Mode: TABLE or CALENDAR */}
      {viewMode === 'TABLE' ? (
        <div className="bg-white rounded-xl border border-gray-100 shadow-sm overflow-hidden">
          <div className="overflow-x-auto">
            <table className="w-full text-left text-xs text-gray-600">
              <thead className="bg-gray-50 font-semibold text-gray-500 uppercase border-b border-gray-100">
                <tr>
                  <th className="px-4 py-3.5">Mã & STT</th>
                  <th className="px-4 py-3.5">Bệnh nhân</th>
                  <th className="px-4 py-3.5">Dịch vụ & Nơi khám</th>
                  <th className="px-4 py-3.5">Ngày & Giờ</th>
                  <th className="px-4 py-3.5">Giá tiền & TT</th>
                  <th className="px-4 py-3.5">Trạng thái</th>
                  <th className="px-4 py-3.5 text-right">Hành động</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-gray-100">
                {loading ? (
                  <tr>
                    <td colSpan={7} className="text-center py-10 text-gray-400">Đang tải lịch hẹn...</td>
                  </tr>
                ) : paginated.length === 0 ? (
                  <tr>
                    <td colSpan={7} className="text-center py-10 text-gray-400">Không có dữ liệu lịch hẹn phù hợp</td>
                  </tr>
                ) : (
                  paginated.map((apt) => (
                    <tr key={apt.id} className="hover:bg-blue-50/20 transition-colors">
                      <td className="px-4 py-3.5">
                        <span className="font-mono font-bold text-primary block">{apt.bookingCode}</span>
                        <span className="text-[11px] text-gray-400">STT #{apt.queueNumber}</span>
                      </td>
                      <td className="px-4 py-3.5">
                        <span className="font-semibold text-gray-900 block">{apt.patientProfile?.fullName}</span>
                        <span className="text-[11px] text-gray-400">{apt.patientProfile?.phone}</span>
                      </td>
                      <td className="px-4 py-3.5">
                        <span className="font-medium text-gray-800 block">{apt.serviceName}</span>
                        <span className="text-[11px] text-gray-400 truncate block max-w-[180px]">{getFacilityName(apt.facilityId)}</span>
                      </td>
                      <td className="px-4 py-3.5">
                        <span className="font-medium text-gray-800 block">{apt.bookingDate}</span>
                        <span className="text-[11px] text-gray-500">{apt.timeSlot}</span>
                      </td>
                      <td className="px-4 py-3.5">
                        <span className="font-bold text-gray-900 block">{(apt.totalAmount || apt.consultationFee || 0).toLocaleString('vi-VN')} đ</span>
                        <span className={`text-[10px] font-semibold ${apt.paymentStatus === 'PAID' ? 'text-emerald-600' : 'text-amber-600'}`}>
                          {apt.paymentStatus === 'PAID' ? 'Đã thanh toán tại quầy' : 'Chưa thanh toán'}
                        </span>
                      </td>
                      <td className="px-4 py-3.5">
                        <Badge
                          variant={
                            apt.status === 'COMPLETED' ? 'success' :
                            apt.status === 'CONFIRMED' ? 'primary' :
                            apt.status === 'CANCELLED' ? 'danger' : 'warning'
                          }
                        >
                          {apt.status === 'COMPLETED' ? 'Đã khám' :
                           apt.status === 'CONFIRMED' ? 'Đã duyệt' :
                           apt.status === 'CHECKED_IN' ? 'Đã check-in' :
                           apt.status === 'CANCELLED' ? 'Đã hủy' : 'Chờ khám'}
                        </Badge>
                      </td>
                      <td className="px-4 py-3.5 text-right whitespace-nowrap space-x-1">
                        <button
                          type="button"
                          onClick={() => {
                            setStatusModalApt(apt);
                            setNewStatus(apt.status);
                            setNewPaymentStatus(apt.paymentStatus || 'UNPAID');
                          }}
                          title="Đổi trạng thái"
                          className="p-1.5 rounded-lg text-gray-400 hover:text-primary hover:bg-gray-100 transition-colors cursor-pointer"
                        >
                          <Edit3 className="w-4 h-4" />
                        </button>
                        <button
                          type="button"
                          onClick={() => setSelectedApt(apt)}
                          title="Xem chi tiết"
                          className="p-1.5 rounded-lg text-gray-400 hover:text-primary hover:bg-gray-100 transition-colors cursor-pointer"
                        >
                          <Eye className="w-4 h-4" />
                        </button>
                      </td>
                    </tr>
                  ))
                )}
              </tbody>
            </table>
          </div>

          {/* Pagination */}
          <div className="p-4 border-t border-gray-100 flex items-center justify-between">
            <span className="text-xs text-gray-500">
              {filtered.length === 0
                ? 'Không có kết quả nào'
                : `Hiển thị ${(safeCurrentPage - 1) * pageSize + 1} - ${Math.min(safeCurrentPage * pageSize, filtered.length)} của ${filtered.length} kết quả`}
            </span>
            <div className="flex items-center gap-1">
              <Button
                variant="outline"
                size="sm"
                disabled={safeCurrentPage <= 1}
                onClick={() => setCurrentPage(p => Math.max(1, p - 1))}
              >
                <ChevronLeft className="w-4 h-4" />
              </Button>
              <span className="px-3 text-xs font-semibold text-gray-700">
                {safeCurrentPage} / {totalPages}
              </span>
              <Button
                variant="outline"
                size="sm"
                disabled={safeCurrentPage >= totalPages}
                onClick={() => setCurrentPage(p => Math.min(totalPages, p + 1))}
              >
                <ChevronRight className="w-4 h-4" />
              </Button>
            </div>
          </div>
        </div>
      ) : (
        /* Calendar View Mock */
        <div className="bg-white rounded-xl border border-gray-100 shadow-sm p-6">
          <div className="text-center py-12 text-gray-400">
            <Calendar className="w-12 h-12 mx-auto text-primary/40 mb-3" />
            <h3 className="font-bold text-gray-800 text-sm">Chế độ xem Lịch khám (Calendar View)</h3>
            <p className="text-xs text-gray-500 max-w-md mx-auto mt-1">
              Hệ thống tổng hợp {filtered.length} ca khám trong tháng. Nhấn vào từng ca để xem chi tiết hoặc chuyển về Bảng dữ liệu để thao tác hàng loạt.
            </p>
            <div className="mt-4 flex justify-center gap-2">
              <Button size="sm" onClick={() => setViewMode('TABLE')}>Quay lại bảng dữ liệu</Button>
            </div>
          </div>
        </div>
      )}

      {/* Status Modal */}
      {statusModalApt && (
        <div className="fixed inset-0 z-50 bg-black/50 flex items-center justify-center p-4 overscroll-contain">
          <div className="bg-white rounded-2xl max-w-sm w-full p-6 shadow-xl overscroll-contain animate-in fade-in zoom-in-95 duration-150">
            <h3 className="text-base font-bold text-gray-900 mb-2">Đổi trạng thái #{statusModalApt.bookingCode}</h3>
            <p className="text-xs text-gray-500 mb-4">Người bệnh: {statusModalApt.patientProfile?.fullName}</p>

            <div className="space-y-2 mb-4">
              {[
                { val: 'CONFIRMED', label: 'Đã xác nhận' },
                { val: 'COMPLETED', label: 'Đã khám xong' },
                { val: 'CANCELLED', label: 'Hủy lịch khám' },
                { val: 'CHECKED_IN', label: 'Đã check-in tại quầy' },
              ].map(opt => (
                <label
                  key={opt.val}
                  className={`flex items-center justify-between p-3 rounded-xl border cursor-pointer text-xs transition-colors ${
                    newStatus === opt.val ? 'border-primary bg-blue-50/50 font-bold text-primary' : 'border-gray-200 text-gray-700'
                  }`}
                >
                  <span>{opt.label}</span>
                  <input
                    type="radio"
                    name="newStatus"
                    value={opt.val}
                    checked={newStatus === opt.val}
                    onChange={() => setNewStatus(opt.val as any)}
                    className="sr-only"
                  />
                  {newStatus === opt.val && <Check className="w-4 h-4 text-primary" />}
                </label>
              ))}
            </div>

            <div className="pt-3 mb-6 border-t border-gray-100">
              <p className="text-[11px] font-semibold uppercase tracking-wider text-gray-400 mb-2">
                Trạng thái thanh toán
              </p>
              <label
                className={`flex items-center justify-between p-3 rounded-xl border cursor-pointer text-xs transition-colors ${
                  newPaymentStatus === 'PAID'
                    ? 'border-emerald-500 bg-emerald-50/70 font-bold text-emerald-700'
                    : 'border-gray-200 text-gray-700 hover:bg-gray-50'
                }`}
              >
                <div>
                  <span className="block">Đã thanh toán tiền tại quầy</span>
                  <span className="text-[11px] font-normal text-gray-500">
                    Số tiền: {(statusModalApt.totalAmount || statusModalApt.consultationFee || 0).toLocaleString('vi-VN')} đ
                  </span>
                </div>
                <input
                  type="checkbox"
                  checked={newPaymentStatus === 'PAID'}
                  onChange={(e) => setNewPaymentStatus(e.target.checked ? 'PAID' : 'UNPAID')}
                  className="w-4 h-4 rounded border-gray-300 text-emerald-600 focus:ring-emerald-500"
                />
              </label>
            </div>

            <div className="flex justify-end gap-2">
              <Button type="button" variant="ghost" size="sm" onClick={() => setStatusModalApt(null)}>Đóng</Button>
              <Button type="button" size="sm" onClick={handleUpdateStatus}>Cập nhật</Button>
            </div>
          </div>
        </div>
      )}

      {/* Detail Drawer Modal */}
      {selectedApt && (
        <div className="fixed inset-0 z-50 bg-black/50 flex items-center justify-center p-4 overscroll-contain">
          <div className="bg-white rounded-2xl max-w-lg w-full p-6 shadow-xl overscroll-contain animate-in fade-in zoom-in-95 duration-150">
            <div className="flex items-center justify-between pb-4 border-b border-gray-100">
              <h3 className="font-bold text-gray-900 text-base">Chi tiết phiếu khám #{selectedApt.bookingCode}</h3>
              <Badge variant="primary">STT #{selectedApt.queueNumber}</Badge>
            </div>

            <div className="py-4 space-y-2.5 text-xs">
              <div className="flex justify-between py-1 border-b border-gray-50">
                <span className="text-gray-400">Bệnh nhân:</span>
                <span className="font-semibold text-gray-900">{selectedApt.patientProfile?.fullName}</span>
              </div>
              <div className="flex justify-between py-1 border-b border-gray-50">
                <span className="text-gray-400">Số điện thoại:</span>
                <span className="font-medium text-gray-800">{selectedApt.patientProfile?.phone}</span>
              </div>
              <div className="flex justify-between py-1 border-b border-gray-50">
                <span className="text-gray-400">Dịch vụ:</span>
                <span className="font-semibold text-primary">{selectedApt.serviceName}</span>
              </div>
              <div className="flex justify-between py-1 border-b border-gray-50">
                <span className="text-gray-400">Thời gian:</span>
                <span className="font-medium text-gray-800">{selectedApt.timeSlot} - {selectedApt.bookingDate}</span>
              </div>
              <div className="flex justify-between py-1 border-b border-gray-50">
                <span className="text-gray-400">Giá dịch vụ:</span>
                <span className="font-bold text-gray-900">{(selectedApt.totalAmount || selectedApt.consultationFee || 0).toLocaleString('vi-VN')} đ</span>
              </div>
              <div className="pt-2">
                <span className="text-gray-400 block mb-1">Ghi chú triệu chứng:</span>
                <p className="p-3 bg-gray-50 rounded-lg text-gray-700 leading-relaxed">
                  {selectedApt.symptomReason || 'Bệnh nhân đăng ký khám thường kỳ'}
                </p>
              </div>
            </div>

            <div className="pt-4 border-t border-gray-100 flex justify-end gap-2">
              <Button type="button" size="sm" onClick={() => setSelectedApt(null)}>Đóng</Button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
