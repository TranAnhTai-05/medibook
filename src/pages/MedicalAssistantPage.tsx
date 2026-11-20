import React, { useState, useEffect, useRef } from 'react';
import { useNavigate } from 'react-router-dom';
import {
  Bot,
  Send,
  AlertTriangle,
  Sparkles,
  Stethoscope,
  ArrowRight,
  RotateCcw,
  AlertOctagon,
  PhoneCall,
  AlertCircle,
  Building2,
  Calendar
} from 'lucide-react';
import { Doctor } from '../types';
import { DoctorService } from '../services/api';
import { DoctorAvatar } from '../components/ui/DoctorAvatar';
import { Button } from '../components/ui/Button';

export interface AIMessage {
  id: string;
  sender: 'USER' | 'AI';
  text: string;
  isEmergency?: boolean;
  emergencyAdvice?: string;
  suggestedSpecialty?: { name: string; slug: string };
  shouldSuggestDoctors?: boolean;
  suggestedDoctors?: Doctor[];
  isError?: boolean;
  errorMessage?: string;
  timestamp?: number;
}

export const MedicalAssistantPage: React.FC = () => {
  const navigate = useNavigate();
  const [allDoctors, setAllDoctors] = useState<Doctor[]>([]);
  const [messages, setMessages] = useState<AIMessage[]>([
    {
      id: 'welcome',
      sender: 'AI',
      text: 'Xin chào! Tôi là Trợ lý Y khoa MediBook AI. Tôi có thể hỗ trợ bạn tìm hiểu thông tin sức khỏe sơ bộ, hỏi thăm triệu chứng và định hướng chuyên khoa phù hợp.\n\nBạn đang cảm thấy khó chịu ở đâu hay có vấn đề sức khỏe nào cần tư vấn không?',
      timestamp: Date.now()
    }
  ]);
  const [input, setInput] = useState('');
  const [isTyping, setIsTyping] = useState(false);
  const [apiStatus, setApiStatus] = useState<{ configured: boolean; checking: boolean }>({
    configured: true,
    checking: true
  });

  const messagesContainerRef = useRef<HTMLDivElement>(null);

  // Auto-scroll ONLY inside the chat container (never jumps the outer page)
  const scrollToBottom = () => {
    const container = messagesContainerRef.current;
    if (container) {
      container.scrollTop = container.scrollHeight;
    }
  };

  useEffect(() => {
    window.document.title = 'Trợ lý y khoa AI — MediBook';
    
    // Load real doctors from database
    DoctorService.getAll()
      .then((docs) => setAllDoctors(docs || []))
      .catch((err) => console.warn('Could not load doctors in assistant:', err));

    // Check backend API status
    fetch('/api/medical-assistant/status')
      .then((res) => res.json())
      .then((data) => {
        setApiStatus({
          configured: Boolean(data?.aiConfigured),
          checking: false
        });
      })
      .catch(() => {
        setApiStatus({ configured: false, checking: false });
      });
  }, []);

  useEffect(() => {
    if (messages.length > 1 || isTyping) {
      scrollToBottom();
    }
  }, [messages, isTyping]);

  const quickPrompts = [
    'Xin chào',
    'Bạn là ai?',
    'Tôi bị đau đầu vùng trán',
    'Tôi đau ngực dữ dội và khó thở',
    'Tìm bác sĩ tim mạch',
    'Bé 3 tuổi bị sốt 38.5 độ'
  ];

  const handleResetChat = () => {
    setMessages([
      {
        id: `welcome-${Date.now()}`,
        sender: 'AI',
        text: 'Xin chào! Tôi là Trợ lý Y khoa MediBook AI. Bạn có thể chia sẻ các triệu chứng hoặc câu hỏi về sức khỏe, tôi sẽ hỗ trợ phân tích sơ bộ và gợi ý chuyên khoa phù hợp nhé.',
        timestamp: Date.now()
      }
    ]);
  };

  const handleSend = async (textToSend?: string) => {
    const query = (textToSend || input).trim();
    if (!query || isTyping) return;

    const userMsg: AIMessage = {
      id: `user-${Date.now()}`,
      sender: 'USER',
      text: query,
      timestamp: Date.now()
    };

    const nextMessages = [...messages, userMsg];
    setMessages(nextMessages);
    setInput('');
    setIsTyping(true);

    try {
      // Send conversation history to backend Gemini API
      // Keep only successful conversational messages (exclude errors)
      const chatHistory = messages
        .filter((m) => !m.isError)
        .map((m) => ({
          sender: m.sender,
          text: m.text
        }));

      const res = await fetch('/api/medical-assistant/chat', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json'
        },
        body: JSON.stringify({
          messages: chatHistory,
          userMessage: query
        })
      });

      let responseData: any = null;
      const contentType = res.headers.get('content-type') || '';

      if (contentType.includes('application/json')) {
        try {
          responseData = await res.json();
        } catch {
          responseData = {
            success: false,
            message: 'Phản hồi từ máy chủ không hợp lệ. Vui lòng thử lại sau.'
          };
        }
      } else {
        responseData = {
          success: false,
          message: 'Máy chủ chưa sẵn sàng hoặc đang khởi động lại. Vui lòng thử lại sau giây lát.'
        };
      }

      if (!res.ok || !responseData || !responseData.success) {
        const errorMsg =
          responseData?.message ||
          'Không thể kết nối tới mô hình AI. Vui lòng kiểm tra lại cấu hình hoặc thử lại sau.';

        const errorReply: AIMessage = {
          id: `ai-err-${Date.now()}`,
          sender: 'AI',
          text: errorMsg,
          isError: true,
          errorMessage: errorMsg,
          timestamp: Date.now()
        };
        setMessages((prev) => [...prev, errorReply]);
        return;
      }

      const aiData = responseData.data;

      // Extract real matching doctors ONLY when shouldSuggestDoctors is true
      let matchedDoctors: Doctor[] = [];
      let specialtyInfo: { name: string; slug: string } | undefined = undefined;

      if (aiData.suggestedSpecialtyName && aiData.suggestedSpecialtySlug) {
        specialtyInfo = {
          name: aiData.suggestedSpecialtyName,
          slug: aiData.suggestedSpecialtySlug
        };
      }

      if (aiData.shouldSuggestDoctors && !aiData.isEmergency) {
        const targetSlug = aiData.suggestedSpecialtySlug;
        const searchKeyword = (aiData.doctorSearchKeyword || '').toLowerCase().trim();

        matchedDoctors = allDoctors.filter((doc) => {
          if (doc.status !== 'ACTIVE') return false;

          let matchesSpecialty = true;
          if (targetSlug) {
            matchesSpecialty =
              doc.specialtyIds?.includes(targetSlug) ||
              doc.specialtyIds?.includes('noi-tong-quat');
          }

          let matchesKeyword = true;
          if (searchKeyword) {
            matchesKeyword =
              doc.fullName.toLowerCase().includes(searchKeyword) ||
              doc.position.toLowerCase().includes(searchKeyword) ||
              doc.workplace.toLowerCase().includes(searchKeyword);
          }

          return matchesSpecialty && matchesKeyword;
        });

        // Limit to top 3 real verified doctors from MediBook database
        matchedDoctors = matchedDoctors.slice(0, 3);
      }

      const aiReply: AIMessage = {
        id: `ai-${Date.now()}`,
        sender: 'AI',
        text: aiData.message || 'Mình đã ghi nhận thông tin.',
        isEmergency: Boolean(aiData.isEmergency),
        emergencyAdvice: aiData.emergencyAdvice,
        suggestedSpecialty: specialtyInfo,
        shouldSuggestDoctors: Boolean(aiData.shouldSuggestDoctors && !aiData.isEmergency),
        suggestedDoctors: matchedDoctors,
        timestamp: Date.now()
      };

      setMessages((prev) => [...prev, aiReply]);
    } catch (err: any) {
      console.error('Error contacting medical assistant API:', err);
      const networkErrorReply: AIMessage = {
        id: `ai-net-err-${Date.now()}`,
        sender: 'AI',
        text: 'Có lỗi xảy ra khi gửi tin nhắn đến Trợ lý Y khoa. Vui lòng kiểm tra kết nối mạng và thử lại.',
        isError: true,
        errorMessage: err?.message,
        timestamp: Date.now()
      };
      setMessages((prev) => [...prev, networkErrorReply]);
    } finally {
      setIsTyping(false);
    }
  };

  return (
    <div className="max-w-[1000px] mx-auto px-4 sm:px-6 py-6 space-y-4">
      {/* Critical Medical Disclaimer Banner */}
      <div className="bg-amber-500/10 border border-amber-300 rounded-2xl p-4 flex items-center gap-3 text-xs sm:text-sm text-amber-900 font-medium">
        <AlertTriangle className="w-5 h-5 text-amber-600 shrink-0" />
        <p>
          <strong>Cảnh báo quan trọng:</strong> Trợ lý y khoa AI chỉ mang tính chất tham khảo thông tin sơ bộ và định hướng khám, không thay thế chẩn đoán chuyên môn của bác sĩ. Nếu bạn hoặc người thân có dấu hiệu nguy hiểm (khó thở dữ dội, đau thắt ngực, bất tỉnh, co giật), vui lòng gọi cấp cứu 115 ngay lập tức.
        </p>
      </div>

      {/* Main Chat Container */}
      <div className="bg-white rounded-3xl border border-slate-200 shadow-sm overflow-hidden flex flex-col h-[680px]">
        {/* Chat Header */}
        <div className="p-4 border-b border-slate-100 bg-slate-50 flex items-center justify-between">
          <div className="flex items-center gap-3">
            <div className="w-10 h-10 rounded-2xl bg-gradient-to-tr from-purple-600 to-indigo-600 text-white flex items-center justify-center shadow-md">
              <Bot className="w-6 h-6" />
            </div>
            <div>
              <h2 className="text-sm font-bold text-slate-900 flex items-center gap-1.5">
                <span>Trợ lý y khoa MediBook AI</span>
                <span className="text-[10px] font-bold px-2 py-0.5 rounded-full bg-purple-100 text-purple-700">Gemini 3.8 Flash</span>
              </h2>
              <p className="text-[11px] text-slate-500">Tư vấn triệu chứng thông minh & định hướng chuyên khoa</p>
            </div>
          </div>

          <div className="flex items-center gap-3">
            <button
              onClick={handleResetChat}
              className="text-xs text-slate-500 hover:text-slate-800 flex items-center gap-1 px-2.5 py-1.5 rounded-xl hover:bg-slate-200/60 transition-colors cursor-pointer"
              title="Bắt đầu lại cuộc trò chuyện mới"
            >
              <RotateCcw className="w-3.5 h-3.5" />
              <span className="hidden sm:inline">Làm mới</span>
            </button>

            <span className="text-xs text-emerald-600 font-medium flex items-center gap-1">
              <span className="w-2 h-2 rounded-full bg-emerald-500 animate-pulse" /> Sẵn sàng hỗ trợ
            </span>
          </div>
        </div>

        {/* Messages Scroll Area */}
        <div
          ref={messagesContainerRef}
          className="flex-1 p-5 overflow-y-auto overscroll-contain space-y-5 bg-slate-50/30"
        >
          {messages.map((m) => (
            <div
              key={m.id}
              className={`flex flex-col ${m.sender === 'USER' ? 'items-end' : 'items-start'} space-y-2`}
            >
              <div
                className={`max-w-[85%] p-4 rounded-2xl text-xs sm:text-sm leading-relaxed ${
                  m.sender === 'USER'
                    ? 'bg-[#1A73E8] text-white rounded-br-xs'
                    : m.isError
                    ? 'bg-rose-50 text-rose-900 border border-rose-200 rounded-bl-xs space-y-2'
                    : 'bg-white text-slate-800 border border-slate-200/80 shadow-xs rounded-bl-xs space-y-3'
                }`}
              >
                {/* Error Banner */}
                {m.isError && (
                  <div className="flex items-start gap-2.5">
                    <AlertCircle className="w-5 h-5 text-rose-600 shrink-0 mt-0.5" />
                    <div>
                      <p className="font-bold text-rose-800">Thông báo từ hệ thống AI:</p>
                      <p className="text-xs text-rose-700 mt-1 whitespace-pre-wrap">{m.text}</p>
                      <button
                        onClick={() => handleSend(messages[messages.length - 2]?.text || 'Xin chào')}
                        className="mt-2.5 px-3 py-1 bg-rose-600 text-white rounded-lg text-xs font-semibold hover:bg-rose-700 cursor-pointer"
                      >
                        Thử lại
                      </button>
                    </div>
                  </div>
                )}

                {/* Normal AI Message Content */}
                {!m.isError && (
                  <p className="whitespace-pre-wrap">{m.text}</p>
                )}

                {/* Critical Emergency Banner if detected */}
                {m.isEmergency && (
                  <div className="p-3.5 rounded-xl bg-rose-50 border-2 border-rose-300 text-rose-900 space-y-2 animate-in fade-in">
                    <div className="flex items-center gap-2 font-bold text-xs sm:text-sm text-rose-700">
                      <AlertOctagon className="w-5 h-5 text-rose-600 shrink-0" />
                      <span>CẢNH BÁO NGUY CẤP Y TẾ: XỬ TRÍ NGAY</span>
                    </div>
                    {m.emergencyAdvice && (
                      <p className="text-xs text-rose-800 leading-relaxed font-medium">
                        {m.emergencyAdvice}
                      </p>
                    )}
                    <div className="pt-1 flex flex-wrap items-center gap-2">
                      <a
                        href="tel:115"
                        className="inline-flex items-center gap-1.5 px-3.5 py-1.5 rounded-lg bg-rose-600 text-white text-xs font-bold hover:bg-rose-700 shadow-sm"
                      >
                        <PhoneCall className="w-3.5 h-3.5" />
                        <span>Gọi Cấp cứu 115</span>
                      </a>
                      <span className="text-[11px] text-rose-600 italic">
                        Không tự lái xe hoặc trì hoãn việc đến cơ sở y tế gần nhất.
                      </span>
                    </div>
                  </div>
                )}

                {/* AI Structured Recommendations: Only show specialty badge if suggested */}
                {!m.isError && m.suggestedSpecialty && !m.isEmergency && (
                  <div className="pt-2 border-t border-slate-100 space-y-2">
                    <div className="flex items-center gap-2">
                      <span className="text-xs font-bold text-slate-500">Chuyên khoa phù hợp:</span>
                      <button
                        onClick={() => navigate(`/dat-kham/bac-si/tim-kiem?chuyen-khoa=${m.suggestedSpecialty?.slug}`)}
                        className="px-3 py-1 rounded-full bg-blue-50 text-[#1A73E8] hover:bg-blue-100 font-bold text-xs flex items-center gap-1 cursor-pointer transition-colors"
                      >
                        <Stethoscope className="w-3.5 h-3.5" />
                        <span>{m.suggestedSpecialty.name}</span>
                        <ArrowRight className="w-3 h-3" />
                      </button>
                    </div>
                  </div>
                )}

                {/* Doctor Cards: ONLY rendered when shouldSuggestDoctors is true and NOT an emergency */}
                {!m.isError && m.shouldSuggestDoctors && !m.isEmergency && (
                  <div className="pt-2 border-t border-slate-100 space-y-2">
                    <p className="text-xs font-bold text-slate-700 flex items-center gap-1.5">
                      <Stethoscope className="w-4 h-4 text-[#1A73E8]" />
                      <span>Bác sĩ chuyên khoa tại MediBook:</span>
                    </p>

                    {m.suggestedDoctors && m.suggestedDoctors.length > 0 ? (
                      <div className="grid grid-cols-1 sm:grid-cols-3 gap-2.5">
                        {m.suggestedDoctors.map((doc) => (
                          <div
                            key={doc.id}
                            className="p-3 rounded-xl border border-slate-200 bg-slate-50 hover:bg-white hover:shadow-sm transition-all flex flex-col justify-between"
                          >
                            <div className="space-y-2">
                              <div className="flex items-center gap-2.5">
                                <DoctorAvatar
                                  src={doc.avatar}
                                  name={doc.fullName}
                                  size={36}
                                  className="ring-1 ring-blue-200 shrink-0"
                                />
                                <div className="truncate text-left min-w-0">
                                  <p className="text-xs font-bold text-slate-900 truncate" title={doc.fullName}>
                                    {doc.fullName}
                                  </p>
                                  <p className="text-[10px] text-slate-500 truncate" title={doc.position}>
                                    {doc.position}
                                  </p>
                                </div>
                              </div>

                              <div className="text-[10px] text-slate-600 line-clamp-1 flex items-center gap-1">
                                <Building2 className="w-3 h-3 text-slate-400 shrink-0" />
                                <span className="truncate">{doc.workplace}</span>
                              </div>
                            </div>

                            <Button
                              size="sm"
                              variant="primary"
                              className="mt-3 text-[11px] py-1 h-7 w-full flex items-center justify-center gap-1"
                              onClick={() => navigate(`/dat-kham/bac-si/${doc.slug}`)}
                            >
                              <Calendar className="w-3 h-3" />
                              <span>Đặt khám</span>
                            </Button>
                          </div>
                        ))}
                      </div>
                    ) : (
                      <div className="p-3 bg-slate-50 rounded-xl border border-slate-200 text-xs text-slate-600">
                        <p>Hiện chưa có bác sĩ trực tuyến tương ứng với tiêu chí này trong danh mục MediBook.</p>
                        <button
                          onClick={() => navigate('/dat-kham/bac-si/tim-kiem')}
                          className="mt-1.5 text-[#1A73E8] font-bold hover:underline inline-flex items-center gap-1"
                        >
                          <span>Xem toàn bộ danh bạ bác sĩ</span>
                          <ArrowRight className="w-3 h-3" />
                        </button>
                      </div>
                    )}
                  </div>
                )}
              </div>
            </div>
          ))}

          {isTyping && (
            <div className="flex items-center gap-2 text-xs text-purple-600 bg-purple-50 px-3.5 py-2.5 rounded-2xl border border-purple-100 max-w-fit animate-pulse">
              <Sparkles className="w-4 h-4" />
              <span>Trợ lý Y khoa AI đang phân tích triệu chứng...</span>
            </div>
          )}
        </div>

        {/* Quick Prompts Bar */}
        <div className="px-4 py-2.5 border-t border-slate-100 bg-white flex items-center gap-2 overflow-x-auto no-scrollbar">
          <span className="text-[11px] font-bold text-slate-400 shrink-0">Thử nhanh:</span>
          {quickPrompts.map((p, i) => (
            <button
              key={i}
              onClick={() => handleSend(p)}
              disabled={isTyping}
              className="px-3 py-1 rounded-full bg-slate-100 hover:bg-slate-200 active:bg-slate-300 text-slate-700 text-xs shrink-0 cursor-pointer transition-colors disabled:opacity-50"
            >
              {p}
            </button>
          ))}
        </div>

        {/* Input Bar */}
        <form
          onSubmit={(e) => {
            e.preventDefault();
            handleSend();
          }}
          className="p-3 bg-white border-t border-slate-100 flex items-center gap-2"
        >
          <input
            type="text"
            value={input}
            onChange={(e) => setInput(e.target.value)}
            disabled={isTyping}
            placeholder="Mô tả triệu chứng hoặc đặt câu hỏi sức khỏe..."
            className="flex-1 bg-slate-50 border border-slate-200 rounded-2xl px-4 py-3 text-xs sm:text-sm focus:outline-none focus:border-[#1A73E8] focus:bg-white transition-all disabled:opacity-60"
          />
          <Button
            type="submit"
            size="md"
            variant="primary"
            disabled={!input.trim() || isTyping}
            rightIcon={<Send className="w-4 h-4" />}
          >
            Gửi
          </Button>
        </form>
      </div>
    </div>
  );
};
