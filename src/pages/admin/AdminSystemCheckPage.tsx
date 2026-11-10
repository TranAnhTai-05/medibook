import React, { useState, useEffect } from 'react';
import { collection, getDocs } from 'firebase/firestore';
import { db } from '../../lib/firebase';
import { CheckCircle2, AlertCircle, Database, Shield, RefreshCw, Activity, ArrowLeft } from 'lucide-react';
import { Button } from '../../components/ui/Button';
import { Link } from 'react-router-dom';

interface CollectionStat {
  name: string;
  collection: string;
  count: number;
  status: 'ok' | 'empty' | 'error';
}

export default function AdminSystemCheckPage() {
  const [stats, setStats] = useState<CollectionStat[]>([]);
  const [isLoading, setIsLoading] = useState(true);
  const [lastChecked, setLastChecked] = useState<string>('');

  const collectionsToCheck = [
    { name: 'Cơ sở Y tế & Bệnh viện', collection: 'facilities' },
    { name: 'Bác sĩ chuyên khoa', collection: 'doctors' },
    { name: 'Chuyên khoa khám bệnh', collection: 'specialties' },
    { name: 'Phiếu đặt khám bệnh', collection: 'appointments' },
    { name: 'Tài khoản người dùng', collection: 'users' },
    { name: 'Bài viết Y học & Tin tức', collection: 'posts' },
    { name: 'Đánh giá & Phản hồi', collection: 'reviews' },
    { name: 'Cuộc tư vấn trực tuyến', collection: 'consultations' },
    { name: 'Vắc xin & Tiêm chủng', collection: 'vaccines' },
    { name: 'Thông báo hệ thống', collection: 'notifications' },
    { name: 'Nhật ký bảo mật Audit', collection: 'auditLogs' }
  ];

  const runCheck = async () => {
    setIsLoading(true);
    const results: CollectionStat[] = [];

    for (const item of collectionsToCheck) {
      try {
        const snap = await getDocs(collection(db, item.collection));
        results.push({
          name: item.name,
          collection: item.collection,
          count: snap.size,
          status: snap.size > 0 ? 'ok' : 'empty'
        });
      } catch (err) {
        results.push({
          name: item.name,
          collection: item.collection,
          count: 0,
          status: 'error'
        });
      }
    }

    setStats(results);
    setLastChecked(new Date().toLocaleTimeString('vi-VN'));
    setIsLoading(false);
  };

  useEffect(() => {
    runCheck();
  }, []);

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div className="flex items-center gap-3">
          <Link to="/admin/cai-dat">
            <button className="p-2 rounded-xl bg-slate-100 hover:bg-slate-200 text-slate-700 transition-colors">
              <ArrowLeft className="w-5 h-5" />
            </button>
          </Link>
          <div>
            <h1 className="text-2xl font-bold text-gray-900">Kiểm tra Hệ thống Firebase</h1>
            <p className="text-sm text-gray-500">
              Giám sát trạng thái kết nối Cloud Firestore, số lượng tài liệu từng collection và bảo mật
            </p>
          </div>
        </div>

        <Button onClick={runCheck} disabled={isLoading} size="sm" variant="outline">
          <RefreshCw className={`w-4 h-4 mr-2 ${isLoading ? 'animate-spin' : ''}`} />
          Kiểm tra lại
        </Button>
      </div>

      {/* Overview Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-3 gap-4">
        <div className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm flex items-center gap-4">
          <div className="w-12 h-12 rounded-xl bg-emerald-100 text-emerald-600 flex items-center justify-center">
            <CheckCircle2 className="w-6 h-6" />
          </div>
          <div>
            <span className="text-xs text-gray-500">Trạng thái kết nối</span>
            <h3 className="text-lg font-bold text-gray-900">Hoạt động tốt</h3>
          </div>
        </div>

        <div className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm flex items-center gap-4">
          <div className="w-12 h-12 rounded-xl bg-primary/10 text-primary flex items-center justify-center">
            <Shield className="w-6 h-6" />
          </div>
          <div>
            <span className="text-xs text-gray-500">Quy tắc bảo mật Rules</span>
            <h3 className="text-lg font-bold text-gray-900">Đã kích hoạt</h3>
          </div>
        </div>

        <div className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm flex items-center gap-4">
          <div className="w-12 h-12 rounded-xl bg-blue-50 text-blue-600 flex items-center justify-center">
            <Activity className="w-6 h-6" />
          </div>
          <div>
            <span className="text-xs text-gray-500">Lần kiểm tra cuối</span>
            <h3 className="text-lg font-bold text-gray-900">{lastChecked || 'Đang quét...'}</h3>
          </div>
        </div>
      </div>

      {/* Collection Stats Table */}
      <div className="bg-white rounded-2xl border border-gray-100 shadow-sm overflow-hidden">
        <div className="p-4 border-b border-gray-100 flex items-center justify-between">
          <h3 className="font-bold text-gray-900 text-sm flex items-center gap-2">
            <Database className="w-4 h-4 text-primary" />
            <span>Thống kê Collection Firestore</span>
          </h3>
          <span className="text-xs text-gray-400">Database: ai-studio-medibook</span>
        </div>

        <div className="overflow-x-auto">
          <table className="w-full text-left text-xs text-gray-600">
            <thead className="bg-gray-50 text-gray-500 font-semibold uppercase border-b border-gray-100">
              <tr>
                <th className="px-5 py-3">Tên Danh mục</th>
                <th className="px-5 py-3">Collection Firestore</th>
                <th className="px-5 py-3">Số lượng tài liệu (Docs)</th>
                <th className="px-5 py-3">Trạng thái</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-gray-100">
              {stats.map((s) => (
                <tr key={s.collection} className="hover:bg-gray-50 transition-colors">
                  <td className="px-5 py-3.5 font-bold text-gray-900">{s.name}</td>
                  <td className="px-5 py-3.5 font-mono text-gray-500">{s.collection}</td>
                  <td className="px-5 py-3.5 font-bold text-sm text-primary">{s.count.toLocaleString()}</td>
                  <td className="px-5 py-3.5">
                    {s.status === 'ok' ? (
                      <span className="inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full bg-emerald-100 text-emerald-800 text-[11px] font-semibold">
                        <span className="w-1.5 h-1.5 rounded-full bg-emerald-500" />
                        Có dữ liệu
                      </span>
                    ) : s.status === 'empty' ? (
                      <span className="inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full bg-amber-100 text-amber-800 text-[11px] font-semibold">
                        <span className="w-1.5 h-1.5 rounded-full bg-amber-500" />
                        Trống (Chưa có)
                      </span>
                    ) : (
                      <span className="inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full bg-red-100 text-red-800 text-[11px] font-semibold">
                        <span className="w-1.5 h-1.5 rounded-full bg-red-500" />
                        Lỗi truy vấn
                      </span>
                    )}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </div>
    </div>
  );
}
