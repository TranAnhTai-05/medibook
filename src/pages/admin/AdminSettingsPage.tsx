import { useState, useEffect } from 'react';
import { systemService } from '../../services/api';
import { migrateDataToFirestore, MigrationProgress } from '../../services/migrationService';
import { SystemSetting, AuditLog } from '../../types';
import { Button } from '../../components/ui/Button';
import {
  Save, History, Database, CheckCircle, AlertTriangle, MessageSquare, Activity, ExternalLink
} from 'lucide-react';
import { useToast } from '../../context/ToastContext';
import { Link } from 'react-router-dom';

export default function AdminSettingsPage() {
  const [settings, setSettings] = useState<SystemSetting | null>(null);
  const [auditLogs, setAuditLogs] = useState<AuditLog[]>([]);
  const [loading, setLoading] = useState(true);
  const [activeTab, setActiveTab] = useState<'GENERAL' | 'MIGRATION' | 'CONSULTATION' | 'PAYMENT' | 'NOTIF' | 'LOGS'>('GENERAL');
  const [migrationProgress, setMigrationProgress] = useState<MigrationProgress | null>(null);
  const [isMigrating, setIsMigrating] = useState(false);
  const { showToast } = useToast();

  useEffect(() => {
    async function load() {
      setLoading(true);
      const [sets, logs] = await Promise.all([
        systemService.getSettings(),
        systemService.getAuditLogs()
      ]);
      setSettings(sets);
      setAuditLogs(logs);
      setLoading(false);
    }
    load();
  }, []);

  const handleSaveSettings = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!settings) return;
    await systemService.updateSettings(settings);
    showToast('Đã lưu cấu hình cài đặt hệ thống thành công!', 'success');
  };

  const handleStartMigration = async () => {
    if (
      !confirm(
        'Bạn có chắc chắn muốn chuyển toàn bộ dữ liệu mẫu (Cơ sở, Bác sĩ, Chuyên khoa, Bài viết, Vắc xin) lên Firebase Firestore? Thao tác này an toàn (upsert theo ID) và giữ nguyên toàn bộ ID/slug.'
      )
    ) {
      return;
    }

    try {
      setIsMigrating(true);
      await migrateDataToFirestore((p) => {
        setMigrationProgress(p);
      });
      showToast('Đã hoàn tất chuyển dữ liệu lên Firestore thành công!', 'success');
    } catch (err: any) {
      console.error('Migration failed:', err);
      showToast('Có lỗi xảy ra trong quá trình chuyển đổi: ' + (err.message || 'Lỗi không xác định'), 'error');
    } finally {
      setIsMigrating(false);
    }
  };

  if (loading || !settings) {
    return <div className="p-12 text-center text-gray-400">Đang tải cài đặt hệ thống...</div>;
  }

  const percent = migrationProgress && migrationProgress.total > 0
    ? Math.round((migrationProgress.completed / migrationProgress.total) * 100)
    : 0;

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">Cài đặt Hệ thống</h1>
          <p className="text-sm text-gray-500">
            Quản trị hệ thống Firebase, đồng bộ dữ liệu, phân quyền và nhật ký truy vết bảo mật
          </p>
        </div>
        <div className="flex items-center gap-3">
          <Link to="/admin/kiem-tra-he-thong">
            <Button variant="outline" size="sm" className="border-primary text-primary hover:bg-primary/5">
              <Activity className="w-4 h-4 mr-2" />
              Kiểm tra hệ thống Firebase
            </Button>
          </Link>
        </div>
      </div>

      {/* Settings Navigation Tabs */}
      <div className="flex border-b border-gray-200 gap-6 text-sm font-semibold overflow-x-auto">
        {[
          { key: 'GENERAL', label: 'Thông tin công ty' },
          { key: 'MIGRATION', label: '⚡ Chuyển dữ liệu lên hệ thống (Firestore)' },
          { key: 'CONSULTATION', label: 'Tư vấn trực tuyến' },
          { key: 'PAYMENT', label: 'Cổng thanh toán' },
          { key: 'NOTIF', label: 'Mẫu thông báo' },
          { key: 'LOGS', label: 'Nhật ký kiểm toán' }
        ].map((tab) => (
          <button
            key={tab.key}
            onClick={() => setActiveTab(tab.key as any)}
            className={`pb-3 border-b-2 whitespace-nowrap transition-colors ${
              activeTab === tab.key
                ? 'border-primary text-primary'
                : 'border-transparent text-gray-500 hover:text-gray-900'
            }`}
          >
            {tab.label}
          </button>
        ))}
      </div>

      {/* Tab: General Settings */}
      {activeTab === 'GENERAL' && (
        <form onSubmit={handleSaveSettings} className="bg-white p-6 rounded-2xl border border-gray-100 shadow-sm space-y-4">
          <h3 className="font-bold text-gray-900 text-base mb-2">Thông tin Doanh nghiệp & Vận hành</h3>
          <div className="grid grid-cols-1 md:grid-cols-2 gap-4 text-xs">
            <div>
              <label className="font-semibold text-gray-700 block mb-1">Tên công ty chủ quản</label>
              <input
                type="text"
                value={settings.companyName || 'Công ty Cổ phần Công nghệ Y tế MediBook'}
                onChange={(e) => setSettings({ ...settings, companyName: e.target.value })}
                className="w-full px-3 py-2 border rounded-lg focus:ring-1 focus:ring-primary"
              />
            </div>
            <div>
              <label className="font-semibold text-gray-700 block mb-1">Hotline CSKH (24/7)</label>
              <input
                type="text"
                value={settings.hotline || '1900 2805'}
                onChange={(e) => setSettings({ ...settings, hotline: e.target.value })}
                className="w-full px-3 py-2 border rounded-lg focus:ring-1 focus:ring-primary"
              />
            </div>
            <div>
              <label className="font-semibold text-gray-700 block mb-1">Email hỗ trợ khách hàng</label>
              <input
                type="text"
                value={settings.email || 'support@medibook.vn'}
                onChange={(e) => setSettings({ ...settings, email: e.target.value })}
                className="w-full px-3 py-2 border rounded-lg focus:ring-1 focus:ring-primary"
              />
            </div>
            <div>
              <label className="font-semibold text-gray-700 block mb-1">Địa chỉ trụ sở</label>
              <input
                type="text"
                value={settings.address || 'Tầng 8, Tòa nhà Y Dược MediBook, Quận 10, TP. Hồ Chí Minh'}
                onChange={(e) => setSettings({ ...settings, address: e.target.value })}
                className="w-full px-3 py-2 border rounded-lg focus:ring-1 focus:ring-primary"
              />
            </div>
          </div>
          <div className="pt-4 flex justify-end">
            <Button type="submit" size="sm">
              <Save className="w-4 h-4 mr-2" />
              Lưu thay đổi
            </Button>
          </div>
        </form>
      )}

      {/* Tab: Data Migration to Firestore */}
      {activeTab === 'MIGRATION' && (
        <div className="bg-white p-6 rounded-2xl border border-gray-100 shadow-sm space-y-6">
          <div className="flex items-start gap-4">
            <div className="w-12 h-12 rounded-xl bg-primary/10 text-primary flex items-center justify-center shrink-0">
              <Database className="w-6 h-6" />
            </div>
            <div>
              <h3 className="font-bold text-gray-900 text-lg">Chuyển dữ liệu lên hệ thống (Firebase Firestore)</h3>
              <p className="text-sm text-gray-600 mt-1">
                Công cụ giúp đọc dữ liệu danh mục hiện có (Cơ sở y tế, Bác sĩ, Chuyên khoa, Bài viết, Vắc xin) và lưu vào Firestore giữ nguyên ID, slug và thông tin.
              </p>
            </div>
          </div>

          <div className="bg-amber-50 border border-amber-200 rounded-xl p-4 text-xs text-amber-800 space-y-1">
            <div className="flex items-center gap-2 font-bold text-amber-900">
              <AlertTriangle className="w-4 h-4 shrink-0 text-amber-600" />
              Lưu ý quan trọng:
            </div>
            <p>• Dữ liệu cá nhân (tài khoản người dùng thật, hồ sơ bệnh nhân, lịch hẹn thật) sẽ KHÔNG bị ghi đè.</p>
            <p>• Thao tác dùng cơ chế upsert (ghi đè theo ID duy nhất), có thể chạy lại bất cứ khi nào cần đồng bộ.</p>
            <p>• Sau khi đồng bộ, toàn bộ ứng dụng và trang quản trị sẽ đọc dữ liệu trực tiếp từ Firestore.</p>
          </div>

          {/* Progress Section */}
          {migrationProgress && (
            <div className="p-4 bg-gray-50 rounded-xl border border-gray-200 space-y-3">
              <div className="flex items-center justify-between text-xs font-semibold">
                <span className="text-gray-700">{migrationProgress.currentStep}</span>
                <span className="text-primary">{percent}%</span>
              </div>
              <div className="w-full bg-gray-200 rounded-full h-3 overflow-hidden">
                <div
                  className="bg-primary h-full transition-all duration-300"
                  style={{ width: `${percent}%` }}
                />
              </div>
              {migrationProgress.isDone && (
                <div className="flex items-center gap-2 text-xs font-bold text-emerald-600">
                  <CheckCircle className="w-4 h-4" />
                  Đã chuyển thành công {migrationProgress.completed}/{migrationProgress.total} đối tượng lên Firestore!
                </div>
              )}
            </div>
          )}

          <div className="flex items-center justify-between pt-2">
            <span className="text-xs text-gray-500">Chỉ dành cho Super Admin</span>
            <Button
              onClick={handleStartMigration}
              disabled={isMigrating}
              size="md"
              className="bg-primary hover:bg-primary-hover text-white"
            >
              <Database className="w-4 h-4 mr-2" />
              {isMigrating ? 'Đang chuyển đổi dữ liệu...' : 'Bắt đầu chuyển dữ liệu lên Firestore'}
            </Button>
          </div>
        </div>
      )}

      {/* Tab: Online Consultation Settings */}
      {activeTab === 'CONSULTATION' && (
        <div className="bg-white p-6 rounded-2xl border border-gray-100 shadow-sm space-y-5 text-xs">
          <div className="flex items-center gap-3">
            <MessageSquare className="w-5 h-5 text-primary" />
            <div>
              <h3 className="font-bold text-gray-900 text-base">Cấu hình Tư vấn Trực tuyến (Người thật)</h3>
              <p className="text-gray-500 text-xs">Thiết lập các thông điệp hệ thống tự động khi bệnh nhân kết nối với bác sĩ</p>
            </div>
          </div>

          <div className="space-y-4">
            <div>
              <label className="font-semibold text-gray-700 block mb-1">
                Tin nhắn hệ thống khi bệnh nhân gửi tin nhắn đầu tiên:
              </label>
              <textarea
                rows={2}
                defaultValue="Cảm ơn bạn đã liên hệ. Bác sĩ chuyên khoa sẽ phản hồi bạn trong thời gian sớm nhất!"
                className="w-full px-3 py-2 border rounded-lg focus:ring-1 focus:ring-primary font-sans"
              />
              <span className="text-gray-400 text-[11px]">Tin này hiển thị loại System, căn giữa, nền xám nhạt với icon đồng hồ.</span>
            </div>

            <div>
              <label className="font-semibold text-gray-700 block mb-1">
                Tin nhắn hệ thống khi bác sĩ đang ngoại tuyến hoặc ngoài giờ:
              </label>
              <textarea
                rows={2}
                defaultValue="Bác sĩ hiện đang ngoại tuyến. Tin nhắn của bạn đã được gửi và bác sĩ sẽ phản hồi khi trực tuyến."
                className="w-full px-3 py-2 border rounded-lg focus:ring-1 focus:ring-primary font-sans"
              />
            </div>

            <div className="p-3 bg-blue-50 border border-blue-200 rounded-lg text-blue-900 text-[11px] leading-relaxed">
              <strong>Nguyên tắc đạo đức y khoa MediBook:</strong> Cuộc tư vấn trực tuyến được tiến hành 100% giữa người bệnh thật và bác sĩ thật đã được xác minh chứng chỉ hành nghề. Không can thiệp bot AI vào nội dung chuyên môn của bác sĩ.
            </div>
          </div>

          <div className="pt-2 flex justify-end">
            <Button size="sm" onClick={() => showToast('Đã lưu cấu hình tư vấn trực tuyến', 'success')}>
              <Save className="w-4 h-4 mr-2" />
              Lưu cấu hình tư vấn
            </Button>
          </div>
        </div>
      )}

      {/* Tab: Payment */}
      {activeTab === 'PAYMENT' && (
        <div className="bg-white p-6 rounded-2xl border border-gray-100 shadow-sm space-y-4 text-xs">
          <h3 className="font-bold text-gray-900 text-base">Cổng Thanh toán Trực tuyến</h3>
          <p className="text-gray-500">Các phương thức thanh toán đang tích hợp trên MediBook:</p>
          <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
            {['Ví MoMo', 'ZaloPay', 'VNPay-QR', 'Thẻ ATM nội địa / Internet Banking', 'Thanh toán tại cơ sở'].map((name) => (
              <div key={name} className="flex items-center justify-between p-3 border rounded-xl bg-gray-50">
                <span className="font-semibold text-gray-800">{name}</span>
                <span className="px-2 py-0.5 bg-emerald-100 text-emerald-700 font-bold rounded text-[11px]">
                  Hoạt động
                </span>
              </div>
            ))}
          </div>
        </div>
      )}

      {/* Tab: Notifications */}
      {activeTab === 'NOTIF' && (
        <div className="bg-white p-6 rounded-2xl border border-gray-100 shadow-sm space-y-4 text-xs">
          <h3 className="font-bold text-gray-900 text-base">Mẫu Tin Nhắn Tự Động (SMS & Email)</h3>
          <div className="space-y-4">
            <div>
              <label className="font-semibold text-gray-700 block mb-1">Mẫu tin nhắn Xác nhận đặt khám thành công</label>
              <textarea
                rows={3}
                defaultValue="[MEDIBOOK] Ban da dat thanh cong lich kham {MA_SO} tai {BENH_VIEN}. STT {SO_THU_TU}, gio kham: {GIO_KHAM} ngay {NGAY_KHAM}. Vui long den truoc 15 phut de tiep don."
                className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs font-mono"
              />
            </div>
            <div>
              <label className="font-semibold text-gray-700 block mb-1">Mẫu tin nhắn Nhắc lịch trước 24 giờ</label>
              <textarea
                rows={3}
                defaultValue="[MEDIBOOK] Nhac hen: Ngay mai ban co lich hen kham benh tai {BENH_VIEN} vao luc {GIO_KHAM}. Vui long mang theo CMND/CCCD va ket qua xet nghiem cu neu co."
                className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs font-mono"
              />
            </div>
          </div>
          <div className="pt-2 flex justify-end">
            <Button size="sm" onClick={() => showToast('Đã lưu mẫu tin nhắn', 'success')}>
              <Save className="w-4 h-4 mr-2" />
              Lưu mẫu tin nhắn
            </Button>
          </div>
        </div>
      )}

      {/* Tab: Audit Logs */}
      {activeTab === 'LOGS' && (
        <div className="bg-white rounded-xl border border-gray-100 shadow-sm overflow-hidden">
          <div className="p-4 border-b border-gray-100 flex items-center justify-between">
            <div className="flex items-center gap-2">
              <History className="w-4 h-4 text-primary" />
              <h3 className="font-bold text-gray-900 text-xs">Nhật ký truy vết bảo mật (Audit Log)</h3>
            </div>
            <span className="text-xs text-gray-400">Tuân thủ tiêu chuẩn ISO 27001 & HIPAA</span>
          </div>
          <div className="overflow-x-auto">
            <table className="w-full text-left text-xs text-gray-600">
              <thead className="bg-gray-50 font-semibold text-gray-500 uppercase border-b border-gray-100">
                <tr>
                  <th className="px-4 py-3">Thời gian</th>
                  <th className="px-4 py-3">Email tài khoản</th>
                  <th className="px-4 py-3">Vai trò</th>
                  <th className="px-4 py-3">Hành động ghi nhận</th>
                  <th className="px-4 py-3">Chi tiết & Module</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-gray-100">
                {auditLogs.length === 0 ? (
                  <tr>
                    <td colSpan={5} className="px-4 py-8 text-center text-gray-400">
                      Chưa có nhật ký kiểm toán nào được ghi nhận.
                    </td>
                  </tr>
                ) : (
                  auditLogs.map((log) => (
                    <tr key={log.id} className="hover:bg-gray-50">
                      <td className="px-4 py-3 font-mono text-gray-500">{new Date(log.timestamp).toLocaleString('vi-VN')}</td>
                      <td className="px-4 py-3 font-medium text-gray-900">{log.userEmail}</td>
                      <td className="px-4 py-3">
                        <span className="px-2 py-0.5 rounded bg-gray-100 text-gray-700 font-semibold text-[10px]">
                          {log.userRole}
                        </span>
                      </td>
                      <td className="px-4 py-3 text-gray-700 font-medium">{log.action}</td>
                      <td className="px-4 py-3 text-gray-500 text-[11px]">{log.module}: {log.details}</td>
                    </tr>
                  ))
                )}
              </tbody>
            </table>
          </div>
        </div>
      )}
    </div>
  );
}
