import React from 'react';
import { ShieldCheck, Lock, Award, KeyRound } from 'lucide-react';

export const DataSecuritySection: React.FC = () => {
  const badges = [
    {
      title: 'Chuẩn ISO/IEC 27001',
      desc: 'Hệ thống quản lý an toàn thông tin quốc tế',
      icon: <Award className="w-5 h-5 text-[#1A73E8]" />
    },
    {
      title: 'Bảo mật chuẩn HIPAA',
      desc: 'Bảo vệ dữ liệu hồ sơ bệnh án điện tử',
      icon: <Lock className="w-5 h-5 text-emerald-600" />
    },
    {
      title: 'Thành viên Hiệp hội VNISA',
      desc: 'Tuân thủ quy chuẩn an toàn không gian mạng',
      icon: <ShieldCheck className="w-5 h-5 text-amber-600" />
    },
    {
      title: 'Pentest định kỳ',
      desc: 'Đánh giá an ninh và vá lỗ hổng độc lập mỗi năm',
      icon: <KeyRound className="w-5 h-5 text-purple-600" />
    }
  ];

  return (
    <section className="py-14 bg-white border-t border-slate-100">
      <div className="max-w-[1240px] mx-auto px-4 sm:px-6">
        <div className="text-center max-w-2xl mx-auto mb-10">
          <span className="text-xs font-bold uppercase tracking-wider text-[#1A73E8]">
            An tâm tuyệt đối
          </span>
          <h2 className="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight mt-1">
            Bảo mật dữ liệu y tế của bạn
          </h2>
          <p className="text-xs sm:text-sm text-slate-500 mt-1">
            An toàn dữ liệu của bạn là ưu tiên hàng đầu trong mọi quy trình kỹ thuật tại MediBook
          </p>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
          {badges.map((b, idx) => (
            <div
              key={idx}
              className="bg-[#F5F8FC] rounded-2xl p-5 border border-slate-100 text-center flex flex-col items-center justify-center space-y-2.5 hover:bg-white hover:shadow-md transition-all group"
            >
              <div className="w-12 h-12 rounded-2xl bg-white shadow-xs flex items-center justify-center group-hover:scale-105 transition-transform">
                {b.icon}
              </div>
              <h3 className="text-sm font-bold text-slate-900">
                {b.title}
              </h3>
              <p className="text-xs text-slate-500 leading-relaxed">
                {b.desc}
              </p>
            </div>
          ))}
        </div>

        <div className="mt-8 text-center max-w-3xl mx-auto text-xs text-slate-500 leading-relaxed">
          Tất cả dữ liệu bệnh nhân, hồ sơ xét nghiệm và lịch sử thăm khám đều được mã hóa theo tiêu chuẩn quân sự AES-256 khi lưu trữ và truyền tải qua giao thức TLS 1.3 bảo mật cao cấp.
        </div>
      </div>
    </section>
  );
};
