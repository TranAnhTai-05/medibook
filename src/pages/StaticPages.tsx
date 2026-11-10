import React, { useState } from 'react';
import { Link } from 'react-router-dom';
import {
  HelpCircle,
  Phone,
  Mail,
  MapPin,
  ChevronDown,
  Search,
  CheckCircle2,
  FileText
} from 'lucide-react';
import { INITIAL_FAQS } from '../data/system';
import { Button } from '../components/ui/Button';
import { useToast } from '../context/ToastContext';

export const AboutPage: React.FC = () => (
  <div className="max-w-[1000px] mx-auto px-4 sm:px-6 py-12 space-y-8">
    <div className="text-center space-y-3">
      <span className="text-xs font-bold uppercase tracking-wider text-[#1A73E8]">Về MediBook</span>
      <h1 className="text-3xl font-extrabold text-slate-900 tracking-tight">Sứ mệnh Y tế Số vì Cộng đồng</h1>
      <p className="text-sm text-slate-600 max-w-2xl mx-auto">
        MediBook ra đời với mục tiêu giải quyết bài toán chen lấn, quá tải tại các cơ sở khám chữa bệnh, mang đến trải nghiệm chăm sóc sức khỏe chủ động, thuận tiện và minh bạch cho mọi gia đình Việt.
      </p>
    </div>

    <div className="bg-white rounded-3xl p-6 sm:p-8 border border-slate-100 shadow-sm space-y-6 text-sm text-slate-700 leading-relaxed">
      <h2 className="text-xl font-bold text-slate-900">1. Câu chuyện hình thành</h2>
      <p>
        Được sáng lập bởi đội ngũ y bác sĩ và chuyên gia công nghệ y tế hàng đầu Việt Nam, MediBook đã kết nối thành công mạng lưới hơn 60 bác sĩ chuyên khoa cấp cao, 26 bệnh viện và phòng khám uy tín trên toàn quốc.
      </p>

      <h2 className="text-xl font-bold text-slate-900">2. Giá trị cốt lõi</h2>
      <div className="grid grid-cols-1 sm:grid-cols-3 gap-4 pt-2">
        <div className="p-4 rounded-2xl bg-blue-50/60 border border-blue-100">
          <p className="font-bold text-[#1A73E8] mb-1">Chính trực & Minh bạch</p>
          <p className="text-xs text-slate-600">Niêm yết giá dịch vụ công khai, không chi phí ẩn, nội dung y khoa có nguồn kiểm chứng.</p>
        </div>
        <div className="p-4 rounded-2xl bg-emerald-50/60 border border-emerald-100">
          <p className="font-bold text-emerald-700 mb-1">Lấy người bệnh làm trung tâm</p>
          <p className="text-xs text-slate-600">Tối ưu trải nghiệm đặt khám chỉ trong 1 phút, hỗ trợ chăm sóc tận tâm 24/7.</p>
        </div>
        <div className="p-4 rounded-2xl bg-purple-50/60 border border-purple-100">
          <p className="font-bold text-purple-700 mb-1">Bảo mật thông tin</p>
          <p className="text-xs text-slate-600">Hạ tầng đạt chuẩn ISO/IEC 27001 và nguyên tắc bảo vệ quyền riêng tư hồ sơ bệnh án.</p>
        </div>
      </div>
    </div>
  </div>
);

export const ContactPage: React.FC = () => {
  const { showToast } = useToast();
  const [sent, setSent] = useState(false);

  return (
    <div className="max-w-[1000px] mx-auto px-4 sm:px-6 py-12 space-y-8">
      <div className="text-center space-y-2">
        <span className="text-xs font-bold uppercase tracking-wider text-[#1A73E8]">Liên hệ với chúng tôi</span>
        <h1 className="text-3xl font-extrabold text-slate-900 tracking-tight">Trung tâm Hỗ trợ & Hợp tác Y tế</h1>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 gap-8">
        {/* Contact Info */}
        <div className="bg-white rounded-3xl p-6 sm:p-8 border border-slate-100 shadow-sm space-y-4 text-xs sm:text-sm text-slate-700">
          <h2 className="text-lg font-bold text-slate-900 mb-3">Thông tin liên lạc</h2>
          <p className="flex items-start gap-3">
            <MapPin className="w-5 h-5 text-[#1A73E8] shrink-0 mt-0.5" />
            <span>Tầng 12, Tòa nhà Y Dược Quốc Tế, 180 Nguyễn Thị Minh Khai, Phường Võ Thị Sáu, Quận 3, TP. Hồ Chí Minh</span>
          </p>
          <p className="flex items-center gap-3">
            <Phone className="w-5 h-5 text-emerald-600 shrink-0" />
            <span>Tổng đài CSKH: <strong>1900 2805</strong> (07:30 - 20:30)</span>
          </p>
          <p className="flex items-center gap-3">
            <Mail className="w-5 h-5 text-blue-600 shrink-0" />
            <span>Email hỗ trợ: hotro@medibook.vn</span>
          </p>
        </div>

        {/* Contact Form */}
        <div className="bg-white rounded-3xl p-6 sm:p-8 border border-slate-100 shadow-sm">
          {sent ? (
            <div className="text-center py-10 space-y-3">
              <CheckCircle2 className="w-12 h-12 text-emerald-600 mx-auto" />
              <h3 className="text-base font-bold text-slate-900">Đã gửi tin nhắn thành công!</h3>
              <p className="text-xs text-slate-500">Đội ngũ hỗ trợ MediBook sẽ phản hồi lại bạn qua điện thoại hoặc email trong vòng 24 giờ.</p>
            </div>
          ) : (
            <form
              onSubmit={(e) => {
                e.preventDefault();
                setSent(true);
                showToast('Gửi tin nhắn liên hệ thành công!', 'success');
              }}
              className="space-y-3 text-xs"
            >
              <h3 className="text-base font-bold text-slate-900 mb-2">Gửi thắc mắc hoặc yêu cầu hợp tác</h3>
              <div>
                <label className="block font-bold text-slate-700 mb-1">Họ và tên (*)</label>
                <input required type="text" className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl" placeholder="Nguyễn Văn A" />
              </div>
              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label className="block font-bold text-slate-700 mb-1">Số điện thoại (*)</label>
                  <input required type="tel" className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl" placeholder="0912345678" />
                </div>
                <div>
                  <label className="block font-bold text-slate-700 mb-1">Email (*)</label>
                  <input required type="email" className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl" placeholder="email@gmail.com" />
                </div>
              </div>
              <div>
                <label className="block font-bold text-slate-700 mb-1">Nội dung (*)</label>
                <textarea required rows={3} className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl" placeholder="Nhập nội dung cần hỗ trợ..." />
              </div>
              <Button type="submit" size="md" variant="primary" className="w-full">
                Gửi tin nhắn
              </Button>
            </form>
          )}
        </div>
      </div>
    </div>
  );
};

export const FAQPage: React.FC = () => {
  const [faqs] = useState(INITIAL_FAQS);
  const [query, setQuery] = useState('');
  const [expandedId, setExpandedId] = useState<string | null>(faqs[0]?.id || null);

  const filtered = faqs.filter(
    (f) => f.question.toLowerCase().includes(query.toLowerCase()) || f.answer.toLowerCase().includes(query.toLowerCase())
  );

  return (
    <div className="max-w-[900px] mx-auto px-4 sm:px-6 py-12 space-y-8">
      <div className="text-center space-y-3">
        <span className="text-xs font-bold uppercase tracking-wider text-[#1A73E8]">Hỏi đáp</span>
        <h1 className="text-3xl font-extrabold text-slate-900 tracking-tight">Câu hỏi thường gặp</h1>
        <p className="text-xs sm:text-sm text-slate-500">Giải đáp các thắc mắc về quy trình đặt khám, hủy lịch và thanh toán</p>

        <div className="max-w-md mx-auto pt-2">
          <div className="flex items-center bg-white rounded-full border border-slate-200 shadow-sm p-1.5 pl-4">
            <Search className="w-4 h-4 text-slate-400 mr-2 shrink-0" />
            <input
              type="text"
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              placeholder="Tìm câu hỏi theo từ khóa..."
              className="w-full text-xs text-slate-800 focus:outline-none"
            />
          </div>
        </div>
      </div>

      <div className="space-y-3">
        {filtered.map((item) => {
          const isOpen = expandedId === item.id;
          return (
            <div
              key={item.id}
              className="bg-white rounded-2xl border border-slate-100 shadow-xs overflow-hidden transition-all"
            >
              <button
                onClick={() => setExpandedId(isOpen ? null : item.id)}
                className="w-full p-5 text-left flex justify-between items-center gap-4 cursor-pointer hover:bg-slate-50/50"
              >
                <span className="text-sm font-bold text-slate-800">{item.question}</span>
                <ChevronDown className={`w-4 h-4 text-slate-400 shrink-0 transition-transform ${isOpen ? 'rotate-180' : ''}`} />
              </button>
              {isOpen && (
                <div className="px-5 pb-5 text-xs text-slate-600 leading-relaxed border-t border-slate-50 pt-3">
                  {item.answer}
                </div>
              )}
            </div>
          );
        })}
      </div>
    </div>
  );
};

export const TermsPage: React.FC = () => (
  <div className="max-w-[900px] mx-auto px-4 sm:px-6 py-12 space-y-6 text-xs sm:text-sm text-slate-700 leading-relaxed bg-white rounded-3xl p-6 sm:p-10 my-8 border border-slate-100 shadow-sm">
    <h1 className="text-2xl font-black text-slate-900 mb-4">Điều khoản sử dụng dịch vụ MediBook</h1>
    <p>Chào mừng bạn sử dụng nền tảng đặt lịch khám MediBook. Bằng việc truy cập hoặc sử dụng ứng dụng, bạn đồng ý chịu ràng buộc bởi các quy định dưới đây.</p>
    <h2 className="text-base font-bold text-slate-900 mt-4">1. Mục đích nền tảng</h2>
    <p>MediBook là nền tảng công nghệ hỗ trợ kết nối người bệnh với các bác sĩ và cơ sở y tế được cấp phép. Chúng tôi không trực tiếp cung cấp dịch vụ khám chữa bệnh.</p>
    <h2 className="text-base font-bold text-slate-900 mt-4">2. Quy định đặt và hủy lịch</h2>
    <p>Người bệnh có thể hủy lịch hoặc đổi ngày khám miễn phí trước giờ khám tối thiểu 4 giờ. Sau thời gian này, phí tiện ích có thể không được hoàn lại tùy theo quy định của từng cơ sở.</p>
  </div>
);

export const PrivacyPage: React.FC = () => (
  <div className="max-w-[900px] mx-auto px-4 sm:px-6 py-12 space-y-6 text-xs sm:text-sm text-slate-700 leading-relaxed bg-white rounded-3xl p-6 sm:p-10 my-8 border border-slate-100 shadow-sm">
    <h1 className="text-2xl font-black text-slate-900 mb-4">Chính sách bảo mật dữ liệu y tế</h1>
    <p>MediBook cam kết bảo vệ tuyệt đối thông tin cá nhân và dữ liệu hồ sơ bệnh án điện tử của người bệnh theo chuẩn HIPAA và ISO/IEC 27001.</p>
    <h2 className="text-base font-bold text-slate-900 mt-4">1. Dữ liệu chúng tôi thu thập</h2>
    <p>Họ tên, ngày sinh, số điện thoại, số thẻ BHYT, lý do thăm khám và tiền sử bệnh lý do chính người dùng cung cấp.</p>
    <h2 className="text-base font-bold text-slate-900 mt-4">2. Phạm vi sử dụng</h2>
    <p>Thông tin chỉ được chia sẻ duy nhất cho bác sĩ và cơ sở y tế tiếp nhận khám để phục vụ mục đích chuyên môn thăm khám và điều trị.</p>
  </div>
);

export const DisputePage: React.FC = () => (
  <div className="max-w-[900px] mx-auto px-4 sm:px-6 py-12 space-y-6 text-xs sm:text-sm text-slate-700 leading-relaxed bg-white rounded-3xl p-6 sm:p-10 my-8 border border-slate-100 shadow-sm">
    <h1 className="text-2xl font-black text-slate-900 mb-4">Chính sách giải quyết khiếu nại</h1>
    <p>MediBook luôn lắng nghe mọi phản hồi của quý khách hàng về chất lượng dịch vụ tiếp đón và đặt lịch.</p>
    <p>Mọi khiếu nại vui lòng gửi về hotline 1900 2805 hoặc email hotro@medibook.vn. Ban quản trị cam kết xử lý và phản hồi trong vòng 48 giờ làm việc.</p>
  </div>
);

export const CareerPage: React.FC = () => (
  <div className="max-w-[1000px] mx-auto px-4 sm:px-6 py-12 space-y-8">
    <div className="text-center space-y-2">
      <span className="text-xs font-bold uppercase tracking-wider text-[#1A73E8]">Cơ hội nghề nghiệp</span>
      <h1 className="text-3xl font-extrabold text-slate-900 tracking-tight">Gia nhập đội ngũ MediBook</h1>
      <p className="text-xs sm:text-sm text-slate-500">Cùng chúng tôi kiến tạo tương lai chuyển đổi số y tế tại Việt Nam</p>
    </div>

    <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
      {[
        { title: 'Bác sĩ Cố vấn Nội dung Chuyên môn', type: 'Full-time / Part-time', loc: 'TP.HCM' },
        { title: 'Kỹ sư Phần mềm Frontend (React/TypeScript)', type: 'Full-time', loc: 'TP.HCM / Remote' },
        { title: 'Chuyên viên Phát triển Đối tác Bệnh viện (BD)', type: 'Full-time', loc: 'Hà Nội & TP.HCM' },
        { title: 'Nhân viên Chăm sóc Khách hàng Y tế (CSKH)', type: 'Ca xoay', loc: 'TP.HCM' }
      ].map((job, idx) => (
        <div key={idx} className="bg-white rounded-2xl p-6 border border-slate-100 shadow-xs flex flex-col justify-between">
          <div className="space-y-1.5">
            <h3 className="text-base font-bold text-slate-900">{job.title}</h3>
            <p className="text-xs text-slate-500">{job.type} · Địa điểm: {job.loc}</p>
          </div>
          <div className="pt-4 mt-2 border-t border-slate-50">
            <a href="mailto:tuyendung@medibook.vn" className="text-xs font-bold text-[#1A73E8] hover:underline">
              Ứng tuyển ngay: tuyendung@medibook.vn &rarr;
            </a>
          </div>
        </div>
      ))}
    </div>
  </div>
);

export const NotFoundPage: React.FC = () => (
  <div className="max-w-md mx-auto px-4 py-24 text-center space-y-4">
    <div className="w-20 h-20 rounded-full bg-blue-50 text-[#1A73E8] flex items-center justify-center mx-auto text-3xl font-black">
      404
    </div>
    <h1 className="text-2xl font-black text-slate-900">Trang không tồn tại</h1>
    <p className="text-xs text-slate-500">
      Đường dẫn bạn truy cập có thể đã bị thay đổi hoặc không tồn tại trên hệ thống MediBook.
    </p>
    <Button variant="primary" onClick={() => window.location.href = '/'}>
      Về trang chủ MediBook
    </Button>
  </div>
);
