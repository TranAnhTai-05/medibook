import React from 'react';
import { QRCodeSVG } from 'qrcode.react';
import { CheckCircle2, Apple, Play } from 'lucide-react';

export const AppDownloadSection: React.FC = () => {
  const benefits = [
    'Đặt lịch khám bệnh và xét nghiệm nhanh chóng',
    'Tư vấn trực tuyến bảo mật với Bác sĩ chuyên khoa',
    'Lưu trữ hồ sơ sức khỏe điện tử trọn đời',
    'Thanh toán dịch vụ trực tuyến không tiền mặt'
  ];

  return (
    <section className="py-14 bg-gradient-to-br from-[#1A73E8] to-[#1557B0] text-white overflow-hidden relative">
      <div className="max-w-[1240px] mx-auto px-4 sm:px-6 relative z-10">
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-10 items-center">
          {/* Left info & QR */}
          <div className="lg:col-span-7 space-y-6">
            <span className="text-xs font-bold uppercase tracking-wider text-blue-200">
              Trải nghiệm liền mạch trên di động
            </span>
            <h2 className="text-3xl sm:text-4xl font-extrabold tracking-tight leading-tight">
              Tải ứng dụng MediBook ngay hôm nay
            </h2>
            <p className="text-sm sm:text-base text-blue-100 max-w-lg leading-relaxed">
              Chủ động chăm sóc sức khỏe gia đình mọi lúc mọi nơi. Nhận thông báo nhắc lịch và tra cứu kết quả xét nghiệm ngay trên điện thoại.
            </p>

            {/* Checklist */}
            <div className="space-y-3 pt-2">
              {benefits.map((b, idx) => (
                <div key={idx} className="flex items-center gap-3 text-xs sm:text-sm font-medium">
                  <CheckCircle2 className="w-5 h-5 text-emerald-300 shrink-0" />
                  <span>{b}</span>
                </div>
              ))}
            </div>

            {/* App Store / Google Play buttons + QR */}
            <div className="pt-4 flex flex-wrap items-center gap-4">
              <div className="flex flex-col sm:flex-row gap-3">
                <a
                  href="https://apps.apple.com"
                  target="_blank"
                  rel="noreferrer"
                  className="flex items-center gap-3 bg-slate-900/90 hover:bg-black text-white px-4 py-2.5 rounded-xl border border-white/20 transition-all hover:scale-105 active:scale-95"
                >
                  <Apple className="w-6 h-6" />
                  <div className="text-left">
                    <p className="text-[10px] uppercase text-slate-300">Tải về trên</p>
                    <p className="text-xs font-bold tracking-tight">App Store</p>
                  </div>
                </a>

                <a
                  href="https://play.google.com"
                  target="_blank"
                  rel="noreferrer"
                  className="flex items-center gap-3 bg-slate-900/90 hover:bg-black text-white px-4 py-2.5 rounded-xl border border-white/20 transition-all hover:scale-105 active:scale-95"
                >
                  <Play className="w-6 h-6 fill-white" />
                  <div className="text-left">
                    <p className="text-[10px] uppercase text-slate-300">Khám phá trên</p>
                    <p className="text-xs font-bold tracking-tight">Google Play</p>
                  </div>
                </a>
              </div>

              {/* QR Code */}
              <div className="hidden sm:flex items-center gap-3 bg-white/10 backdrop-blur-md p-2 px-3 rounded-2xl border border-white/20">
                <div className="bg-white p-1 rounded-lg">
                  <QRCodeSVG value="https://medibook.vn/download" size={54} />
                </div>
                <div className="text-left text-xs">
                  <p className="font-bold">Quét mã QR</p>
                  <p className="text-[11px] text-blue-200">Tải app tức thì</p>
                </div>
              </div>
            </div>
          </div>

          {/* Right: Phone mockup */}
          <div className="lg:col-span-5 flex justify-center">
            <div className="w-[280px] sm:w-[320px] rounded-[36px] border-[8px] border-slate-900 bg-white p-3 shadow-2xl text-slate-800">
              <div className="p-3 bg-blue-50 rounded-2xl space-y-3">
                <div className="flex justify-between items-center text-xs font-bold text-[#1A73E8]">
                  <span>Hồ sơ sức khỏe</span>
                  <span className="w-2 h-2 rounded-full bg-emerald-500" />
                </div>
                <div className="bg-white p-3 rounded-xl shadow-xs space-y-1">
                  <p className="text-[11px] text-slate-400 font-semibold uppercase">Lịch hẹn sắp tới</p>
                  <p className="text-sm font-bold text-slate-900">08:30 - Thứ Tư, 04/11</p>
                  <p className="text-xs text-[#1A73E8] font-medium">Bệnh viện MediCare Sài Gòn</p>
                </div>
                <div className="bg-white p-3 rounded-xl shadow-xs space-y-1">
                  <p className="text-[11px] text-slate-400 font-semibold uppercase">Số thứ tự khám</p>
                  <p className="text-2xl font-black text-slate-900">STT 03</p>
                  <p className="text-[11px] text-slate-500">Phòng khám Tim mạch A204</p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
  );
};
