import React, { useState, useEffect, useRef } from 'react';
import {
  MessageSquare,
  Send,
  CheckCircle,
  User,
  Clock,
  Shield,
  FileText,
  AlertCircle,
  CheckCheck
} from 'lucide-react';
import { useAuth } from '../../context/AuthContext';
import { ConsultationService, DoctorService } from '../../services/api';
import { Button } from '../../components/ui/Button';
import { useToast } from '../../context/ToastContext';

interface SessionItem {
  id: string;
  doctorId: string;
  patientId: string;
  patientName: string;
  status: 'IN_PROGRESS' | 'COMPLETED' | 'WAITING' | 'CANCELLED';
  lastMessage?: string;
  lastSender?: string;
  updatedAt?: string;
  createdAt: string;
}

interface MessageItem {
  id: string;
  sender: 'PATIENT' | 'DOCTOR' | 'SYSTEM';
  content: string;
  timestamp: string;
  isRead: boolean;
  attachmentUrl?: string;
}

export const DoctorConsultationPortalPage: React.FC = () => {
  const { user } = useAuth();
  const { showToast } = useToast();

  const [sessions, setSessions] = useState<SessionItem[]>([]);
  const [selectedSessionId, setSelectedSessionId] = useState<string | null>(null);
  const [messages, setMessages] = useState<MessageItem[]>([]);
  const [replyText, setReplyText] = useState('');
  const [isSending, setIsSending] = useState(false);
  const [loadingSessions, setLoadingSessions] = useState(true);

  const messagesContainerRef = useRef<HTMLDivElement>(null);
  const [resolvedDoctorId, setResolvedDoctorId] = useState<string>(user?.doctorId || '');

  // Resolve effective doctor ID (supports SQL login by doctorId or email fallback)
  useEffect(() => {
    let active = true;
    if (user?.role === 'SUPER_ADMIN' && !user?.doctorId) {
      setResolvedDoctorId('');
      return;
    }
    if (user?.doctorId) {
      setResolvedDoctorId(user.doctorId);
      return;
    }
    DoctorService.getAll().then((docs) => {
      if (!active) return;
      const emailLower = user?.email?.trim().toLowerCase();
      const matched = docs.find((d) =>
        (user?.id && d.userId === user.id) ||
        (emailLower && d.email?.trim().toLowerCase() === emailLower)
      );
      setResolvedDoctorId(matched?.id || user?.id || '');
    });
    return () => {
      active = false;
    };
  }, [user?.doctorId, user?.id, user?.email, user?.role]);

  // Poll consultation sessions from MS SQL Server
  useEffect(() => {
    let active = true;

    const loadSessions = async () => {
      try {
        const filterDocId = user?.role === 'SUPER_ADMIN' && !resolvedDoctorId ? undefined : resolvedDoctorId;
        if (user?.role !== 'SUPER_ADMIN' && !filterDocId) {
          if (active) {
            setSessions([]);
            setLoadingSessions(false);
          }
          return;
        }
        const list = await ConsultationService.getDoctorSessions(filterDocId);
        if (!active) return;
        setSessions(list as SessionItem[]);
        setLoadingSessions(false);
        setSelectedSessionId((prev) => {
          if (prev && list.some((s) => s.id === prev)) return prev;
          return list.length > 0 ? list[0].id : null;
        });
      } catch (err) {
        console.warn('Error fetching consultations for doctor:', err);
        if (active) setLoadingSessions(false);
      }
    };

    loadSessions();
    const interval = setInterval(() => {
      if (document.visibilityState === 'visible') {
        loadSessions();
      }
    }, 3000);

    return () => {
      active = false;
      clearInterval(interval);
    };
  }, [resolvedDoctorId, user?.role]);

  // Poll messages of selected session from MS SQL Server
  useEffect(() => {
    if (!selectedSessionId) {
      setMessages([]);
      return;
    }

    let active = true;
    const loadMessages = async () => {
      try {
        const list = (await ConsultationService.getMessages(selectedSessionId)) as MessageItem[];
        if (active) {
          setMessages((prev) => {
            if (
              prev.length === list.length &&
              prev[prev.length - 1]?.id === list[list.length - 1]?.id
            ) {
              return prev;
            }
            return list;
          });
        }
      } catch (err) {
        console.warn('Error fetching messages:', err);
      }
    };

    loadMessages();
    const interval = setInterval(() => {
      if (document.visibilityState === 'visible') {
        loadMessages();
      }
    }, 2500);

    return () => {
      active = false;
      clearInterval(interval);
    };
  }, [selectedSessionId]);

  useEffect(() => {
    const container = messagesContainerRef.current;
    if (container && messages.length > 0) {
      container.scrollTop = container.scrollHeight;
    }
  }, [messages]);

  const activeSession = sessions.find((s) => s.id === selectedSessionId);

  const handleSendReply = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!replyText.trim() || !selectedSessionId || !activeSession || isSending) return;

    const content = replyText.trim();
    setReplyText('');
    setIsSending(true);

    try {
      const created = await ConsultationService.sendMessage(selectedSessionId, 'DOCTOR', content);
      setMessages((prev) => [...prev, created as MessageItem]);
      setSessions((prev) =>
        prev.map((s) =>
          s.id === selectedSessionId
            ? { ...s, lastMessage: content, lastSender: 'DOCTOR', updatedAt: created.timestamp }
            : s
        )
      );
    } catch (err: any) {
      showToast(err?.message || 'Không thể gửi phản hồi', 'error');
    } finally {
      setIsSending(false);
    }
  };

  const handleCompleteSession = async () => {
    if (!selectedSessionId) return;
    try {
      await ConsultationService.completeSession(selectedSessionId);
      setSessions((prev) =>
        prev.map((s) => (s.id === selectedSessionId ? { ...s, status: 'COMPLETED' } : s))
      );
      showToast('Đã đánh dấu hoàn thành ca tư vấn', 'success');
    } catch (err: any) {
      showToast(err?.message || 'Có lỗi khi cập nhật trạng thái', 'error');
    }
  };

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-xl sm:text-2xl font-extrabold text-slate-900 flex items-center gap-2">
            <MessageSquare className="w-6 h-6 text-emerald-600" />
            <span>Phòng tư vấn trực tuyến & Tin nhắn bệnh nhân</span>
          </h1>
          <p className="text-xs text-slate-500 mt-1">
            Giao tiếp và hướng dẫn điều trị từ xa cho bệnh nhân theo thời gian thực (Realtime Firestore)
          </p>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 bg-white rounded-3xl border border-slate-200/80 shadow-xs overflow-hidden h-[680px]">
        {/* Left column: Session list (4 cols) */}
        <div className="lg:col-span-4 border-r border-slate-100 flex flex-col h-full bg-slate-50/50">
          <div className="p-4 border-b border-slate-100 bg-white">
            <h2 className="text-xs font-bold uppercase tracking-wider text-slate-700">
              Danh sách ca tư vấn ({sessions.length})
            </h2>
          </div>

          <div className="flex-1 overflow-y-auto divide-y divide-slate-100">
            {loadingSessions ? (
              <div className="p-8 text-center text-xs text-slate-400">
                Đang tải danh sách ca tư vấn...
              </div>
            ) : sessions.length === 0 ? (
              <div className="p-8 text-center text-slate-400 space-y-2">
                <MessageSquare className="w-8 h-8 mx-auto text-slate-300 stroke-[1.5]" />
                <p className="text-xs font-semibold">Chưa có ca tư vấn nào</p>
                <p className="text-[11px] text-slate-400">
                  Khi người bệnh gửi câu hỏi trên trang Tư vấn trực tuyến, ca tư vấn sẽ xuất hiện ở đây.
                </p>
              </div>
            ) : (
              sessions.map((sess) => {
                const isSelected = sess.id === selectedSessionId;
                const isCompleted = sess.status === 'COMPLETED';
                return (
                  <div
                    key={sess.id}
                    onClick={() => setSelectedSessionId(sess.id)}
                    className={`p-4 transition-colors cursor-pointer flex items-start gap-3 ${
                      isSelected
                        ? 'bg-emerald-50/60 border-l-4 border-emerald-600'
                        : 'bg-white hover:bg-slate-50'
                    }`}
                  >
                    <div className="w-10 h-10 rounded-full bg-blue-100 text-[#1A73E8] flex items-center justify-center font-bold text-xs shrink-0">
                      {sess.patientName ? sess.patientName.charAt(0).toUpperCase() : 'B'}
                    </div>
                    <div className="flex-1 min-w-0">
                      <div className="flex items-center justify-between gap-1">
                        <p className="text-xs font-bold text-slate-900 truncate">
                          {sess.patientName}
                        </p>
                        <span
                          className={`text-[9px] font-bold px-1.5 py-0.5 rounded uppercase ${
                            isCompleted
                              ? 'bg-slate-100 text-slate-600'
                              : 'bg-emerald-50 text-emerald-600'
                          }`}
                        >
                          {isCompleted ? 'Đã xong' : 'Đang mở'}
                        </span>
                      </div>
                      <p className="text-[11px] text-slate-500 truncate mt-1">
                        {sess.lastMessage || 'Chưa có tin nhắn'}
                      </p>
                      <span className="text-[10px] text-slate-400 mt-1 block">
                        {sess.updatedAt
                          ? new Date(sess.updatedAt).toLocaleTimeString('vi-VN', {
                              hour: '2-digit',
                              minute: '2-digit',
                              day: '2-digit',
                              month: '2-digit'
                            })
                          : new Date(sess.createdAt).toLocaleDateString('vi-VN')}
                      </span>
                    </div>
                  </div>
                );
              })
            )}
          </div>
        </div>

        {/* Right column: Interactive Chat Workspace (8 cols) */}
        <div className="lg:col-span-8 flex flex-col h-full bg-white">
          {activeSession ? (
            <>
              {/* Workspace Header */}
              <div className="p-4 border-b border-slate-100 flex items-center justify-between bg-slate-50/60">
                <div className="flex items-center gap-3">
                  <div className="w-10 h-10 rounded-full bg-emerald-100 text-emerald-700 flex items-center justify-center font-bold text-xs">
                    <User className="w-5 h-5" />
                  </div>
                  <div>
                    <h3 className="text-sm font-bold text-slate-900">
                      {activeSession.patientName}
                    </h3>
                    <p className="text-[11px] text-slate-500 flex items-center gap-1.5">
                      <Shield className="w-3.5 h-3.5 text-emerald-600" />
                      <span>Ca tư vấn bảo mật y khoa · Mã: {activeSession.id.slice(0, 8)}</span>
                    </p>
                  </div>
                </div>

                <div className="flex items-center gap-2">
                  {activeSession.status !== 'COMPLETED' ? (
                    <Button
                      size="sm"
                      variant="outline"
                      onClick={handleCompleteSession}
                      leftIcon={<CheckCircle className="w-4 h-4 text-emerald-600" />}
                    >
                      Hoàn thành ca
                    </Button>
                  ) : (
                    <span className="text-xs font-semibold px-3 py-1 rounded-full bg-slate-100 text-slate-600 flex items-center gap-1">
                      <CheckCircle className="w-3.5 h-3.5 text-emerald-600" />
                      Ca đã hoàn tất
                    </span>
                  )}
                </div>
              </div>

              {/* Messages Stream */}
              <div
                ref={messagesContainerRef}
                className="flex-1 p-5 overflow-y-auto overscroll-contain space-y-3 bg-slate-50/30"
              >
                {messages.map((msg) => {
                  const isDoctor = msg.sender === 'DOCTOR';
                  const isSystem = msg.sender === 'SYSTEM';

                  if (isSystem) {
                    return (
                      <div key={msg.id} className="flex justify-center my-2">
                        <div className="max-w-[85%] bg-amber-50 border border-amber-200/60 rounded-xl p-2.5 text-center text-xs text-amber-800 leading-relaxed shadow-2xs">
                          {msg.content}
                        </div>
                      </div>
                    );
                  }

                  return (
                    <div
                      key={msg.id}
                      className={`flex flex-col ${isDoctor ? 'items-end' : 'items-start'}`}
                    >
                      <div
                        className={`max-w-[75%] p-3.5 rounded-2xl text-xs sm:text-sm leading-relaxed ${
                          isDoctor
                            ? 'bg-emerald-600 text-white rounded-br-xs shadow-xs'
                            : 'bg-white text-slate-800 border border-slate-200/80 shadow-xs rounded-bl-xs'
                        }`}
                      >
                        <p className="whitespace-pre-wrap">{msg.content}</p>
                        {msg.attachmentUrl && msg.attachmentUrl.trim().length > 0 && (
                          <a
                            href={msg.attachmentUrl}
                            target="_blank"
                            rel="noreferrer"
                            className="mt-2 block rounded-xl overflow-hidden"
                          >
                            <img
                              src={msg.attachmentUrl}
                              alt="Tệp đính kèm"
                              className="max-h-48 object-cover rounded-lg"
                            />
                          </a>
                        )}
                      </div>
                      <span className="text-[10px] text-slate-400 mt-1 px-1 flex items-center gap-1">
                        <span>
                          {new Date(msg.timestamp).toLocaleTimeString('vi-VN', {
                            hour: '2-digit',
                            minute: '2-digit'
                          })}
                        </span>
                        {isDoctor && (
                          <CheckCheck className="w-3 h-3 text-emerald-500 inline" />
                        )}
                      </span>
                    </div>
                  );
                })}
              </div>

              {/* Reply Input Bar */}
              <form
                onSubmit={handleSendReply}
                className="p-3 border-t border-slate-100 flex items-center gap-2 bg-white"
              >
                <input
                  type="text"
                  value={replyText}
                  onChange={(e) => setReplyText(e.target.value)}
                  placeholder="Nhập phản hồi chuyên môn gửi bệnh nhân..."
                  className="flex-1 bg-slate-50 border border-slate-200 rounded-xl px-4 py-2.5 text-xs sm:text-sm focus:outline-none focus:border-emerald-600"
                />
                <Button
                  type="submit"
                  size="sm"
                  variant="primary"
                  isLoading={isSending}
                  disabled={!replyText.trim()}
                  rightIcon={<Send className="w-4 h-4" />}
                >
                  Gửi phản hồi
                </Button>
              </form>
            </>
          ) : (
            <div className="flex items-center justify-center flex-1 text-xs text-slate-400">
              Chọn một ca tư vấn bên trái để xem nội dung
            </div>
          )}
        </div>
      </div>
    </div>
  );
};
