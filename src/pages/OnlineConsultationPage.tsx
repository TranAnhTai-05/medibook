import React, { useState, useEffect, useRef } from 'react';
import { useSearchParams, useNavigate } from 'react-router-dom';
import {
  Video,
  MessageSquare,
  Mic,
  MicOff,
  VideoOff,
  PhoneOff,
  Send,
  Sparkles,
  Paperclip,
  Check,
  CheckCheck,
  Lock,
  User,
  Clock,
  ShieldCheck
} from 'lucide-react';
import { useAuth } from '../context/AuthContext';
import { Doctor } from '../types';
import { DoctorService, ConsultationService } from '../services/api';
import { ImageWithFallback } from '../components/ui/ImageWithFallback';
import { Button } from '../components/ui/Button';
import { Modal } from '../components/ui/Modal';
import { useToast } from '../context/ToastContext';

interface ChatMsg {
  id: string;
  sender: 'PATIENT' | 'DOCTOR' | 'SYSTEM';
  content: string;
  attachmentUrl?: string;
  timestamp: string;
  isRead: boolean;
}

export const OnlineConsultationPage: React.FC = () => {
  const [searchParams] = useSearchParams();
  const navigate = useNavigate();
  const { user, isAuthenticated } = useAuth();
  const { showToast } = useToast();

  const [doctors, setDoctors] = useState<Doctor[]>([]);
  const [selectedDoctor, setSelectedDoctor] = useState<Doctor | null>(null);
  const [consultType, setConsultType] = useState<'CHAT' | 'VIDEO'>('CHAT');

  // Video call state
  const [isVideoActive, setIsVideoActive] = useState(false);
  const [isMuted, setIsMuted] = useState(false);
  const [isVideoDisabled, setIsVideoDisabled] = useState(false);
  const [callDuration, setCallDuration] = useState(0);

  // Consultation session & messages (MS SQL Server)
  const [sessionId, setSessionId] = useState<string | null>(null);
  const [messages, setMessages] = useState<ChatMsg[]>([]);
  const [chatInput, setChatInput] = useState('');
  const [isSending, setIsSending] = useState(false);
  const messagesContainerRef = useRef<HTMLDivElement>(null);

  // Load online doctors
  useEffect(() => {
    DoctorService.getAll().then((docs) => {
      const onlineList = docs.filter((d) => d.isOnlineConsultAvailable);
      setDoctors(onlineList);

      const docParam = searchParams.get('doc');
      const typeParam = searchParams.get('type') as 'CHAT' | 'VIDEO';
      if (docParam) {
        const found = onlineList.find((d) => d.id === docParam);
        if (found) setSelectedDoctor(found);
      } else if (onlineList.length > 0) {
        setSelectedDoctor(onlineList[0]);
      }
      if (typeParam) setConsultType(typeParam);
    });
  }, [searchParams]);

  // Init or retrieve session with selected doctor
  useEffect(() => {
    if (!selectedDoctor || !isAuthenticated || !user) {
      setSessionId(null);
      setMessages([]);
      return;
    }

    let isMounted = true;
    setSessionId(null);
    ConsultationService.getOrCreateSession(
      selectedDoctor.id,
      user.id,
      user.name || 'Bệnh nhân MediBook',
      user.email,
      selectedDoctor.onlinePrice || 200000
    )
      .then((sid) => {
        if (isMounted) setSessionId(sid);
      })
      .catch((err) => {
        console.warn('Could not init consultation session:', err);
        if (isMounted) {
          showToast(err?.message || 'Không thể kết nối phòng tư vấn với bác sĩ', 'error');
        }
      });

    return () => {
      isMounted = false;
    };
  }, [selectedDoctor?.id, user?.id, isAuthenticated]);

  // Poll messages from SQL Server for live chat
  useEffect(() => {
    if (!sessionId) {
      setMessages([]);
      return;
    }

    let isMounted = true;
    const fetchMessages = async () => {
      try {
        const list = await ConsultationService.getMessages(sessionId);
        if (isMounted) {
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
        console.warn('Consultation messages fetch error:', err);
      }
    };

    fetchMessages();
    const interval = setInterval(() => {
      if (document.visibilityState === 'visible') {
        fetchMessages();
      }
    }, 2500);

    return () => {
      isMounted = false;
      clearInterval(interval);
    };
  }, [sessionId]);

  // Auto-scroll ONLY inside the chat container (never jumps the whole page)
  useEffect(() => {
    const container = messagesContainerRef.current;
    if (container && messages.length > 0) {
      container.scrollTop = container.scrollHeight;
    }
  }, [messages]);

  // Video call timer
  useEffect(() => {
    let timer: NodeJS.Timeout;
    if (isVideoActive) {
      timer = setInterval(() => setCallDuration((d) => d + 1), 1000);
    } else {
      setCallDuration(0);
    }
    return () => clearInterval(timer);
  }, [isVideoActive]);

  const formatCallTime = (secs: number) => {
    const mins = Math.floor(secs / 60);
    const s = secs % 60;
    return `${mins.toString().padStart(2, '0')}:${s.toString().padStart(2, '0')}`;
  };

  const handleSendMessage = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!chatInput.trim() || !selectedDoctor || isSending) return;

    if (!isAuthenticated || !user) {
      showToast('Vui lòng đăng nhập để gửi tin nhắn cho Bác sĩ', 'warning');
      navigate('/dang-nhap');
      return;
    }

    const text = chatInput.trim();
    setIsSending(true);

    try {
      let activeSessionId = sessionId;
      if (!activeSessionId) {
        activeSessionId = await ConsultationService.getOrCreateSession(
          selectedDoctor.id,
          user.id,
          user.name || 'Bệnh nhân MediBook',
          user.email,
          selectedDoctor.onlinePrice || 200000
        );
        setSessionId(activeSessionId);
      }

      setChatInput('');
      const createdMsg = await ConsultationService.sendMessage(activeSessionId, 'PATIENT', text);
      setMessages((prev) => [...prev, createdMsg]);
    } catch (err: any) {
      showToast(err?.message || 'Không thể gửi tin nhắn', 'error');
    } finally {
      setIsSending(false);
    }
  };

  return (
    <div className="max-w-[1240px] mx-auto px-4 sm:px-6 py-8 space-y-8">
      {/* Hero Banner */}
      <div className="bg-gradient-to-r from-emerald-600 to-teal-700 text-white rounded-3xl p-8 sm:p-10 shadow-lg relative overflow-hidden">
        <div className="max-w-xl space-y-3 relative z-10">
          <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-white/20 text-xs font-bold">
            <Sparkles className="w-4 h-4 text-emerald-200" />
            <span>Phòng tư vấn khám từ xa Telehealth</span>
          </div>
          <h1 className="text-2xl sm:text-3xl font-extrabold tracking-tight">
            Tư vấn trực tuyến cùng Bác sĩ
          </h1>
          <p className="text-xs sm:text-sm text-emerald-100 leading-relaxed">
            Kết nối video call độ nét cao hoặc nhắn tin bảo mật trực tiếp với bác sĩ chuyên khoa thật. Dữ liệu tin nhắn lưu trữ bảo mật thời gian thực trên Firestore.
          </p>
        </div>
      </div>

      {/* Main Workspace: Doctor Selection (Left 4) + Live Consultation Room (Right 8) */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
        {/* Left: Online Doctors List */}
        <div className="lg:col-span-4 bg-white rounded-3xl p-5 border border-slate-100 shadow-xs space-y-4">
          <div className="flex items-center justify-between">
            <h2 className="text-sm font-bold uppercase tracking-wider text-slate-800">
              Bác sĩ đang sẵn sàng ({doctors.length})
            </h2>
            <span className="text-[11px] text-emerald-600 font-bold flex items-center gap-1.5">
              <span className="w-2 h-2 rounded-full bg-emerald-500 animate-pulse" />
              Trực tuyến
            </span>
          </div>

          <div className="space-y-2.5 max-h-[560px] overflow-y-auto pr-1">
            {doctors.length === 0 ? (
              <p className="text-xs text-slate-400 py-6 text-center">
                Hiện chưa có bác sĩ nào đang trực tuyến
              </p>
            ) : (
              doctors.map((doc) => {
                const isSelected = selectedDoctor?.id === doc.id;
                return (
                  <div
                    key={doc.id}
                    onClick={() => setSelectedDoctor(doc)}
                    className={`p-3.5 rounded-2xl border transition-all cursor-pointer flex items-center gap-3 ${
                      isSelected
                        ? 'border-[#1A73E8] bg-blue-50/50 shadow-xs'
                        : 'border-slate-100 hover:border-slate-200 bg-white'
                    }`}
                  >
                    <div className="relative shrink-0">
                      <ImageWithFallback
                        src={doc.avatar}
                        alt={doc.fullName}
                        fallbackType="doctor"
                        className="w-12 h-12 rounded-full object-cover"
                      />
                      <span className="absolute bottom-0 right-0 w-3.5 h-3.5 rounded-full bg-emerald-500 ring-2 ring-white" />
                    </div>
                    <div className="truncate flex-1">
                      <p className="text-xs font-bold text-slate-900 truncate">
                        {doc.title} {doc.fullName}
                      </p>
                      <p className="text-[11px] text-slate-500 truncate">{doc.position || doc.workplace}</p>
                      <p className="text-[11px] font-semibold text-[#1A73E8]">
                        {(doc.onlinePrice || 200000).toLocaleString('vi-VN')} đ/phiên
                      </p>
                    </div>
                  </div>
                );
              })
            )}
          </div>
        </div>

        {/* Right: Live Interactive Room */}
        <div className="lg:col-span-8 bg-white rounded-3xl border border-slate-100 shadow-sm overflow-hidden flex flex-col h-[640px]">
          {selectedDoctor ? (
            <>
              {/* Consultation Room Header */}
              <div className="p-4 border-b border-slate-100 flex items-center justify-between bg-slate-50/70">
                <div className="flex items-center gap-3">
                  <ImageWithFallback
                    src={selectedDoctor.avatar}
                    alt={selectedDoctor.fullName}
                    fallbackType="doctor"
                    className="w-10 h-10 rounded-full object-cover ring-2 ring-blue-100"
                  />
                  <div>
                    <h3 className="text-sm font-bold text-slate-900">
                      {selectedDoctor.title} {selectedDoctor.fullName}
                    </h3>
                    <span className="text-[11px] text-emerald-600 font-semibold flex items-center gap-1.5">
                      <ShieldCheck className="w-3.5 h-3.5" />
                      Phòng khám trực tuyến bảo mật · Bác sĩ thật
                    </span>
                  </div>
                </div>

                {/* Call mode switch */}
                <div className="flex items-center gap-2">
                  <button
                    onClick={() => setConsultType('CHAT')}
                    className={`px-3 py-1.5 rounded-xl text-xs font-semibold flex items-center gap-1.5 cursor-pointer ${
                      consultType === 'CHAT' ? 'bg-[#1A73E8] text-white' : 'bg-slate-200/70 text-slate-700'
                    }`}
                  >
                    <MessageSquare className="w-3.5 h-3.5" />
                    <span>Khung Chat</span>
                  </button>
                  <button
                    onClick={() => {
                      if (!isAuthenticated) {
                        showToast('Vui lòng đăng nhập để thực hiện cuộc gọi video', 'warning');
                        navigate('/dang-nhap');
                        return;
                      }
                      setConsultType('VIDEO');
                      setIsVideoActive(true);
                    }}
                    className={`px-3 py-1.5 rounded-xl text-xs font-semibold flex items-center gap-1.5 cursor-pointer ${
                      consultType === 'VIDEO' ? 'bg-emerald-600 text-white' : 'bg-slate-200/70 text-slate-700'
                    }`}
                  >
                    <Video className="w-3.5 h-3.5" />
                    <span>Gọi Video</span>
                  </button>
                </div>
              </div>

              {/* Chat Message Stream */}
              <div
                ref={messagesContainerRef}
                className="flex-1 p-5 overflow-y-auto overscroll-contain space-y-3 bg-slate-50/40"
              >
                {!isAuthenticated ? (
                  <div className="h-full flex flex-col items-center justify-center text-center p-6 space-y-3">
                    <Lock className="w-10 h-10 text-slate-300 mx-auto" />
                    <p className="text-sm font-bold text-slate-700">Đăng nhập để bắt đầu phiên tư vấn</p>
                    <p className="text-xs text-slate-400 max-w-sm">
                      Kết nối trực tiếp và gửi kết quả xét nghiệm bảo mật đến Bác sĩ chuyên khoa.
                    </p>
                    <Button variant="primary" size="sm" onClick={() => navigate('/dang-nhap')}>
                      Đăng nhập ngay
                    </Button>
                  </div>
                ) : (
                  <>
                    <div className="flex justify-center my-2">
                      <div className="max-w-[85%] bg-amber-50 border border-amber-200/60 rounded-2xl p-3 text-center text-xs text-amber-800 leading-relaxed shadow-2xs">
                        <p className="font-semibold">
                          Cảm ơn bạn đã liên hệ {selectedDoctor.title} {selectedDoctor.fullName}. Bác sĩ sẽ phản hồi bạn trong thời gian sớm nhất. Lưu ý: Tư vấn trực tuyến không thay thế cấp cứu (115).
                        </p>
                      </div>
                    </div>
                    {messages.map((msg) => {
                      const isSystem = msg.sender === 'SYSTEM';
                      const isPatient = msg.sender === 'PATIENT';

                      if (isSystem) {
                        return (
                          <div key={msg.id} className="flex justify-center my-2">
                            <div className="max-w-[85%] bg-amber-50 border border-amber-200/60 rounded-2xl p-3 text-center text-xs text-amber-800 leading-relaxed shadow-2xs">
                              <p className="font-semibold">{msg.content}</p>
                              <span className="text-[10px] text-amber-600/80 mt-1 block">
                                {new Date(msg.timestamp).toLocaleTimeString('vi-VN', {
                                  hour: '2-digit',
                                  minute: '2-digit'
                                })}
                              </span>
                            </div>
                          </div>
                        );
                      }

                      return (
                        <div
                          key={msg.id}
                          className={`flex flex-col ${isPatient ? 'items-end' : 'items-start'}`}
                        >
                          <div
                            className={`max-w-[75%] p-3.5 rounded-2xl text-xs sm:text-sm leading-relaxed ${
                              isPatient
                                ? 'bg-[#1A73E8] text-white rounded-br-xs shadow-xs'
                                : 'bg-white text-slate-800 border border-slate-200/80 shadow-xs rounded-bl-xs'
                            }`}
                          >
                            <p className="whitespace-pre-wrap">{msg.content}</p>
                            {msg.attachmentUrl && typeof msg.attachmentUrl === 'string' && msg.attachmentUrl.trim().length > 0 && (
                              <a
                                href={msg.attachmentUrl}
                                target="_blank"
                                rel="noreferrer"
                                className="mt-2 block rounded-xl overflow-hidden border border-white/20"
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
                            {isPatient && (
                              <CheckCheck className="w-3 h-3 text-blue-500 inline" />
                            )}
                          </span>
                        </div>
                      );
                    })}
                  </>
                )}
              </div>

              {/* Chat Input Bar */}
              {isAuthenticated && (
                <form
                  onSubmit={handleSendMessage}
                  className="p-3 border-t border-slate-100 flex items-center gap-2 bg-white"
                >
                  <input
                    type="text"
                    value={chatInput}
                    onChange={(e) => setChatInput(e.target.value)}
                    placeholder="Nhập triệu chứng, câu hỏi gửi bác sĩ..."
                    className="flex-1 bg-slate-50 border border-slate-200 rounded-xl px-4 py-2.5 text-xs sm:text-sm focus:outline-none focus:border-[#1A73E8]"
                  />
                  <Button
                    type="submit"
                    size="sm"
                    variant="primary"
                    isLoading={isSending}
                    disabled={!chatInput.trim()}
                    rightIcon={<Send className="w-4 h-4" />}
                  >
                    Gửi
                  </Button>
                </form>
              )}
            </>
          ) : (
            <div className="flex items-center justify-center flex-1 text-xs text-slate-400">
              Chọn một bác sĩ để bắt đầu phiên tư vấn
            </div>
          )}
        </div>
      </div>

      {/* Video Call Modal */}
      <Modal
        isOpen={isVideoActive}
        onClose={() => setIsVideoActive(false)}
        maxWidth="xl"
        showCloseButton={false}
      >
        <div className="space-y-4">
          <div className="relative rounded-2xl overflow-hidden bg-slate-900 aspect-video flex items-center justify-center text-white">
            {!isVideoDisabled ? (
              selectedDoctor?.avatar && selectedDoctor.avatar.trim() ? (
                <img
                  src={selectedDoctor.avatar}
                  alt="Doctor camera"
                  className="w-full h-full object-cover opacity-85"
                />
              ) : (
                <div className="w-full h-full flex items-center justify-center bg-slate-800 text-slate-300">
                  <div className="text-center space-y-2">
                    <div className="w-20 h-20 rounded-full bg-slate-700 mx-auto flex items-center justify-center text-2xl font-bold text-white">
                      {selectedDoctor?.fullName ? selectedDoctor.fullName.charAt(0) : 'BS'}
                    </div>
                    <p className="text-xs text-slate-300">{selectedDoctor?.title} {selectedDoctor?.fullName}</p>
                  </div>
                </div>
              )
            ) : (
              <div className="text-center space-y-1">
                <VideoOff className="w-10 h-10 mx-auto text-slate-400" />
                <p className="text-xs text-slate-300">Camera của bạn đang tắt</p>
              </div>
            )}

            {/* In-call header badge */}
            <div className="absolute top-3 left-3 bg-black/60 backdrop-blur-md px-3 py-1 rounded-full text-xs font-semibold flex items-center gap-2">
              <span className="w-2 h-2 rounded-full bg-red-500 animate-pulse" />
              <span>{formatCallTime(callDuration)} · Trực tiếp</span>
            </div>

            {/* Self Mini Camera PiP */}
            <div className="absolute bottom-3 right-3 w-28 h-20 bg-slate-800 rounded-xl border border-white/20 overflow-hidden shadow-lg flex items-center justify-center text-[10px] text-white">
              {user?.name || 'Bạn (Bệnh nhân)'}
            </div>
          </div>

          {/* Call Controls */}
          <div className="flex items-center justify-center gap-4 py-2">
            <button
              onClick={() => {
                setIsMuted(!isMuted);
                showToast(isMuted ? 'Đã bật micro' : 'Đã tắt micro', 'info');
              }}
              className={`p-3.5 rounded-full border transition-all cursor-pointer ${
                isMuted ? 'bg-rose-50 border-rose-200 text-rose-600' : 'bg-slate-100 hover:bg-slate-200 text-slate-700'
              }`}
              title={isMuted ? 'Bật mic' : 'Tắt mic'}
            >
              {isMuted ? <MicOff className="w-5 h-5" /> : <Mic className="w-5 h-5" />}
            </button>

            <button
              onClick={() => {
                setIsVideoDisabled(!isVideoDisabled);
                showToast(isVideoDisabled ? 'Đã bật camera' : 'Đã tắt camera', 'info');
              }}
              className={`p-3.5 rounded-full border transition-all cursor-pointer ${
                isVideoDisabled ? 'bg-rose-50 border-rose-200 text-rose-600' : 'bg-slate-100 hover:bg-slate-200 text-slate-700'
              }`}
              title={isVideoDisabled ? 'Bật camera' : 'Tắt camera'}
            >
              {isVideoDisabled ? <VideoOff className="w-5 h-5" /> : <Video className="w-5 h-5" />}
            </button>

            <button
              onClick={() => {
                setIsVideoActive(false);
                showToast('Đã kết thúc cuộc gọi video', 'info');
              }}
              className="px-5 py-3 rounded-full bg-rose-600 hover:bg-rose-700 text-white font-bold text-xs flex items-center gap-2 cursor-pointer shadow-md"
            >
              <PhoneOff className="w-4 h-4" />
              <span>Kết thúc cuộc gọi</span>
            </button>
          </div>
        </div>
      </Modal>
    </div>
  );
};
