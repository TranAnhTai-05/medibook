import React from 'react';
import { Link } from 'react-router-dom';
import { Phone, Mail, Clock, ShieldCheck, MapPin, Terminal } from 'lucide-react';
import { ROUTES } from '../../lib/routes';

export const Footer: React.FC = () => {
  return (
    <footer className="bg-white border-t border-slate-200/80 pt-14 pb-8 mt-16 text-slate-600">
      <div className="max-w-[1240px] mx-auto px-4 sm:px-6">
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-5 gap-10 pb-12 border-b border-slate-100">
          {/* Column 1: Company Profile (spans 2 cols on lg) */}
          <div className="lg:col-span-2 space-y-4">
            <Link to={ROUTES.home()} className="inline-flex items-center gap-2">
              <div className="w-8 h-8 rounded-lg bg-[#1A73E8] flex items-center justify-center text-white">
                <svg viewBox="0 0 24 24" fill="none" className="w-5 h-5 stroke-current stroke-[2.5]">
                  <path d="M12 4v16m-8-8h16" strokeLinecap="round" strokeLinejoin="round" />
                </svg>
              </div>
              <span className="text-xl font-extrabold tracking-tight text-[#1A73E8]">
                Medi<span className="text-slate-800">Book</span>
              </span>
            </Link>

            <p className="text-sm font-semibold text-slate-800">
              Công ty Cổ phần Công nghệ Y tế MediBook Việt Nam
            </p>

            <div className="space-y-2 text-xs text-slate-500 leading-relaxed">
              <p className="flex items-start gap-2">
                <MapPin className="w-4 h-4 text-slate-400 shrink-0 mt-0.5" />
                <span>Tầng 12, Tòa nhà Y Dược Quốc Tế, 180 Nguyễn Thị Minh Khai, Phường Võ Thị Sáu, Quận 3, TP. Hồ Chí Minh</span>
              </p>
              <p className="flex items-center gap-2">
                <Phone className="w-4 h-4 text-slate-400 shrink-0" />
                <span>Hotline: <strong className="text-slate-700">1900 2805</strong></span>
              </p>
              <p className="flex items-center gap-2">
                <Clock className="w-4 h-4 text-slate-400 shrink-0" />
                <span>Giờ làm việc: 07:30 - 20:30 (Thứ 2 - Chủ nhật)</span>
              </p>
              <p className="flex items-center gap-2">
                <Mail className="w-4 h-4 text-slate-400 shrink-0" />
                <span>Email hỗ trợ: hotro@medibook.vn</span>
              </p>
              <p className="pt-1 text-[11px] text-slate-400">
                Số ĐKKD: 0316889988 do Sở KH&ĐT TP.HCM cấp ngày 15/03/2021.
              </p>
              <p className="text-[11px] text-slate-400">
                Người chịu trách nhiệm nội dung: BS. CKII Trần Quốc Huy
              </p>
            </div>
          </div>

          {/* Column 2: Về MediBook */}
          <div>
            <h4 className="text-xs font-bold text-slate-900 uppercase tracking-wider mb-4">
              Về MediBook
            </h4>
            <ul className="space-y-2.5 text-xs">
              <li>
                <Link to={ROUTES.about()} className="hover:text-[#1A73E8] transition-colors">Giới thiệu</Link>
              </li>
              <li>
                <Link to={ROUTES.expertProfile('pgs-ts-bs-tran-quoc-bao')} className="hover:text-[#1A73E8] transition-colors">Ban điều hành & Cố vấn</Link>
              </li>
              <li>
                <Link to={ROUTES.career()} className="hover:text-[#1A73E8] transition-colors">Tuyển dụng</Link>
              </li>
              <li>
                <Link to={ROUTES.contact()} className="hover:text-[#1A73E8] transition-colors">Liên hệ hợp tác</Link>
              </li>
              <li>
                <Link to={ROUTES.doctorPortal()} className="text-[#1A73E8] font-medium hover:underline">Gia nhập mạng lưới Bác sĩ</Link>
              </li>
            </ul>
          </div>

          {/* Column 3: Dịch vụ */}
          <div>
            <h4 className="text-xs font-bold text-slate-900 uppercase tracking-wider mb-4">
              Dịch vụ y tế
            </h4>
            <ul className="space-y-2.5 text-xs">
              <li>
                <Link to={ROUTES.bookingCategory('bac-si')} className="hover:text-[#1A73E8] transition-colors">Đặt khám Bác sĩ</Link>
              </li>
              <li>
                <Link to={ROUTES.bookingCategory('benh-vien')} className="hover:text-[#1A73E8] transition-colors">Đặt khám Bệnh viện</Link>
              </li>
              <li>
                <Link to={ROUTES.bookingCategory('phong-kham')} className="hover:text-[#1A73E8] transition-colors">Đặt khám Phòng khám</Link>
              </li>
              <li>
                <Link to={ROUTES.bookingCategory('tiem-chung')} className="hover:text-[#1A73E8] transition-colors">Đặt lịch Tiêm chủng</Link>
              </li>
              <li>
                <Link to={ROUTES.onlineConsult()} className="hover:text-[#1A73E8] transition-colors">Tư vấn sức khỏe từ xa</Link>
              </li>
              <li>
                <Link to={ROUTES.medicalAssistant()} className="hover:text-[#1A73E8] transition-colors">Trợ lý y khoa AI</Link>
              </li>
            </ul>
          </div>

          {/* Column 4: Hỗ trợ & Kết nối */}
          <div>
            <h4 className="text-xs font-bold text-slate-900 uppercase tracking-wider mb-4">
              Hỗ trợ khách hàng
            </h4>
            <ul className="space-y-2.5 text-xs">
              <li>
                <Link to={ROUTES.faq()} className="hover:text-[#1A73E8] transition-colors">Câu hỏi thường gặp (FAQ)</Link>
              </li>
              <li>
                <Link to={ROUTES.terms()} className="hover:text-[#1A73E8] transition-colors">Điều khoản sử dụng</Link>
              </li>
              <li>
                <Link to={ROUTES.privacy()} className="hover:text-[#1A73E8] transition-colors">Chính sách bảo mật</Link>
              </li>
              <li>
                <Link to={ROUTES.dispute()} className="hover:text-[#1A73E8] transition-colors">Quy trình giải quyết khiếu nại</Link>
              </li>
            </ul>

            {/* Bộ Công Thương Badge placeholder & Dev Routes */}
            <div className="mt-5 space-y-2">
              <div className="inline-flex items-center gap-2 px-3 py-1.5 rounded-lg border border-slate-200 bg-slate-50 text-[11px] text-slate-700 font-semibold">
                <ShieldCheck className="w-4 h-4 text-emerald-600" />
                <span>Đã đăng ký Bộ Công Thương</span>
              </div>
              <div>
                <Link
                  to={ROUTES.devRoutes()}
                  className="inline-flex items-center gap-1.5 text-[11px] text-slate-400 hover:text-[#1A73E8] transition-colors font-medium"
                >
                  <Terminal className="w-3.5 h-3.5" />
                  <span>Dev: Kiểm tra tất cả Routes</span>
                </Link>
              </div>
            </div>
          </div>
        </div>

        {/* Disclaimer & Copyright */}
        <div className="pt-8 text-center space-y-2">
          <p className="text-xs text-slate-500 max-w-3xl mx-auto leading-relaxed">
            <strong>Tuyên bố miễn trừ trách nhiệm y khoa:</strong> Các thông tin trên MediBook chỉ dành cho mục đích tham khảo, không thay thế cho việc chẩn đoán, tư vấn hoặc điều trị y khoa trực tiếp từ bác sĩ chuyên môn. Khi có dấu hiệu nguy kịch, vui lòng gọi cấp cứu 115 hoặc đến cơ sở y tế gần nhất.
          </p>
          <p className="text-xs text-slate-400">
            © {new Date().getFullYear()} MediBook. Tất cả quyền được bảo lưu. Thiết kế & phát triển phục vụ người dân Việt Nam.
          </p>
        </div>
      </div>
    </footer>
  );
};
