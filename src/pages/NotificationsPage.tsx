import React, { useState, useEffect, useMemo } from 'react';
import { useNavigate, Link } from 'react-router-dom';
import { Bell, CheckCheck, Calendar, MessageSquare, FileText, AlertCircle, Trash2, ArrowLeft } from 'lucide-react';
import { collection, query, where, onSnapshot } from 'firebase/firestore';
import { db, auth } from '../lib/firebase';
import { useAuth } from '../context/AuthContext';
import { NotificationService } from '../services/api';
import { AppNotification } from '../types';
import { Button } from '../components/ui/Button';

export const NotificationsPage: React.FC = () => {
  const { user, isAuthenticated } = useAuth();
  const [notifications, setNotifications] = useState<AppNotification[]>([]);
  const [filter, setFilter] = useState<'ALL' | 'UNREAD'>('ALL');
  const navigate = useNavigate();

  useEffect(() => {
    if (!isAuthenticated || !user?.id || !auth.currentUser) {
      setNotifications([]);
      return;
    }

    const q = query(
      collection(db, 'notifications'),
      where('toUid', '==', user.id)
    );

    const unsubscribe = onSnapshot(
      q,
      (snapshot) => {
        const items = snapshot.docs.map((docSnap) => ({
          id: docSnap.id,
          ...docSnap.data()
        })) as AppNotification[];
        items.sort(
          (a, b) => new Date(b.createdAt || 0).getTime() - new Date(a.createdAt || 0).getTime()
        );
        setNotifications(items);
      },
      (err) => console.warn('Error fetching notifications:', err)
    );

    return () => unsubscribe();
  }, [user?.id, isAuthenticated]);

  const filteredNotifications = useMemo(() => {
    if (filter === 'UNREAD') {
      return notifications.filter((n) => !n.read);
    }
    return notifications;
  }, [notifications, filter]);

  const unreadCount = useMemo(() => {
    return notifications.filter((n) => !n.read).length;
  }, [notifications]);

  const handleMarkAllRead = async () => {
    if (!user?.id) return;
    await NotificationService.markAllAsRead(user.id);
  };

  const handleItemClick = async (notif: AppNotification) => {
    if (!notif.read) {
      await NotificationService.markAsRead(notif.id);
    }
    if (notif.link) {
      navigate(notif.link);
    }
  };

  const getIcon = (type: string) => {
    switch (type) {
      case 'APPOINTMENT_CONFIRMED':
      case 'APPOINTMENT_STATUS_UPDATE':
      case 'NEW_APPOINTMENT_FOR_DOCTOR':
        return <Calendar className="w-5 h-5 text-blue-600" />;
      case 'NEW_CONSULTATION_MESSAGE':
        return <MessageSquare className="w-5 h-5 text-emerald-600" />;
      case 'HEALTH_RECORD_AVAILABLE':
        return <FileText className="w-5 h-5 text-purple-600" />;
      default:
        return <AlertCircle className="w-5 h-5 text-amber-600" />;
    }
  };

  const formatTime = (isoString?: string) => {
    if (!isoString) return '';
    const date = new Date(isoString);
    return date.toLocaleString('vi-VN', {
      hour: '2-digit',
      minute: '2-digit',
      day: '2-digit',
      month: '2-digit',
      year: 'numeric'
    });
  };

  if (!isAuthenticated) {
    return (
      <div className="max-w-[700px] mx-auto px-4 py-16 text-center">
        <Bell className="w-12 h-12 text-slate-300 mx-auto mb-4" />
        <h2 className="text-xl font-bold text-slate-800 mb-2">Vui lòng đăng nhập</h2>
        <p className="text-sm text-slate-500 mb-6">Bạn cần đăng nhập để xem thông báo cá nhân.</p>
        <Button variant="primary" onClick={() => navigate('/dang-nhap')}>
          Đăng nhập ngay
        </Button>
      </div>
    );
  }

  return (
    <div className="max-w-[800px] mx-auto px-4 sm:px-6 py-8 space-y-6">
      {/* Top Bar */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 pb-4 border-b border-slate-200">
        <div className="flex items-center gap-3">
          <Link
            to={user?.role === 'DOCTOR' ? '/bac-si-portal' : '/tai-khoan'}
            className="p-2 rounded-xl border border-slate-200 hover:bg-slate-50 text-slate-600 transition-colors"
          >
            <ArrowLeft className="w-4 h-4" />
          </Link>
          <div>
            <h1 className="text-xl sm:text-2xl font-extrabold text-slate-900 flex items-center gap-2">
              <Bell className="w-6 h-6 text-[#1A73E8]" />
              <span>Hộp thông báo</span>
            </h1>
            <p className="text-xs text-slate-500 mt-0.5">
              Cập nhật lịch khám, tin nhắn tư vấn và kết quả sức khỏe
            </p>
          </div>
        </div>

        <div className="flex items-center gap-2">
          {unreadCount > 0 && (
            <Button
              variant="outline"
              size="sm"
              onClick={handleMarkAllRead}
              leftIcon={<CheckCheck className="w-4 h-4 text-[#1A73E8]" />}
            >
              Đánh dấu tất cả đã đọc
            </Button>
          )}
        </div>
      </div>

      {/* Filter Tabs */}
      <div className="flex items-center gap-2">
        <button
          onClick={() => setFilter('ALL')}
          className={`px-4 py-2 rounded-xl text-xs font-bold transition-colors cursor-pointer ${
            filter === 'ALL'
              ? 'bg-[#1A73E8] text-white shadow-xs'
              : 'bg-slate-100 hover:bg-slate-200 text-slate-600'
          }`}
        >
          Tất cả ({notifications.length})
        </button>
        <button
          onClick={() => setFilter('UNREAD')}
          className={`px-4 py-2 rounded-xl text-xs font-bold transition-colors cursor-pointer ${
            filter === 'UNREAD'
              ? 'bg-[#1A73E8] text-white shadow-xs'
              : 'bg-slate-100 hover:bg-slate-200 text-slate-600'
          }`}
        >
          Chưa đọc ({unreadCount})
        </button>
      </div>

      {/* Notifications List */}
      <div className="bg-white rounded-3xl border border-slate-200/80 shadow-xs divide-y divide-slate-100 overflow-hidden">
        {filteredNotifications.length === 0 ? (
          <div className="py-16 text-center text-slate-400">
            <Bell className="w-12 h-12 mx-auto mb-3 text-slate-300 stroke-[1.2]" />
            <h3 className="text-sm font-bold text-slate-700">
              {filter === 'UNREAD' ? 'Không có thông báo chưa đọc' : 'Chưa có thông báo nào'}
            </h3>
            <p className="text-xs text-slate-400 mt-1 max-w-sm mx-auto">
              Thông báo về lịch hẹn khám bệnh, kết quả xét nghiệm và tin nhắn từ bác sĩ sẽ xuất hiện ở đây.
            </p>
          </div>
        ) : (
          filteredNotifications.map((notif) => (
            <div
              key={notif.id}
              onClick={() => handleItemClick(notif)}
              className={`p-4 sm:p-5 flex items-start gap-4 transition-colors cursor-pointer ${
                !notif.read ? 'bg-blue-50/50 hover:bg-blue-50' : 'bg-white hover:bg-slate-50/80'
              }`}
            >
              <div className="p-3 rounded-2xl bg-white border border-slate-200/80 shadow-xs shrink-0">
                {getIcon(notif.type)}
              </div>
              <div className="flex-1 min-w-0">
                <div className="flex items-start justify-between gap-3">
                  <div>
                    <h3
                      className={`text-sm ${
                        !notif.read ? 'font-bold text-slate-900' : 'font-semibold text-slate-700'
                      }`}
                    >
                      {notif.title}
                    </h3>
                    <p className="text-xs text-slate-600 mt-1 leading-relaxed">
                      {notif.body}
                    </p>
                  </div>
                  {!notif.read && (
                    <span className="w-2.5 h-2.5 rounded-full bg-[#1A73E8] shrink-0 mt-1" />
                  )}
                </div>
                <div className="flex items-center gap-3 mt-3 text-[11px] text-slate-400">
                  <span>{formatTime(notif.createdAt)}</span>
                  {notif.link && (
                    <span className="text-[#1A73E8] font-medium hover:underline">
                      Xem chi tiết →
                    </span>
                  )}
                </div>
              </div>
            </div>
          ))
        )}
      </div>
    </div>
  );
};
