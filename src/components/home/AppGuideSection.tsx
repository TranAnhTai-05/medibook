import React from 'react';
import { Search, Calendar, UserCheck, TicketCheck } from 'lucide-react';

export const AppGuideSection: React.FC = () => {
  const steps = [
    {
      step: '01',
      title: 'Tìm kiếm Bác sĩ & Cơ sở',
      desc: 'Dễ dàng tra cứu hơn 60+ bác sĩ và 26 bệnh viện theo chuyên khoa hoặc khu vực gần bạn.',
      icon: <Search className="w-6 h-6 text-[#1A73E8]" />,
      bg: 'bg-blue-50'
    },
    {
      step: '02',
      title: 'Chọn ngày & giờ khám',
      desc: 'Xem trước danh sách khung giờ trống trong 14 ngày tới và chủ động chọn lịch phù hợp.',
      icon: <Calendar className="w-6 h-6 text-emerald-600" />,
      bg: 'bg-emerald-50'
    },
    {
      step: '03',
      title: 'Nhập thông tin bệnh nhân',
      desc: 'Quản lý hồ sơ của bạn và người thân tiện lợi, lưu trữ lịch sử thăm khám trọn đời.',
      icon: <UserCheck className="w-6 h-6 text-amber-600" />,
      bg: 'bg-amber-50'
    },
    {
      step: '04',
      title: 'Nhận phiếu khám có STT',
      desc: 'Xác nhận tức thì qua app và SMS. Mang phiếu khám đến thẳng phòng khám theo giờ hẹn.',
      icon: <TicketCheck className="w-6 h-6 text-purple-600" />,
      bg: 'bg-purple-50'
    }
  ];

  return (
    <section className="py-14 bg-white">
      <div className="max-w-[1240px] mx-auto px-4 sm:px-6">
        <div className="text-center mb-12">
          <span className="text-xs font-bold uppercase tracking-wider text-[#1A73E8]">
            Quy trình đơn giản
          </span>
          <h2 className="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight mt-1">
            Hướng dẫn đặt khám và sử dụng MediBook
          </h2>
          <p className="text-xs sm:text-sm text-slate-500 mt-1">
            Chỉ với 4 bước đơn giản, bạn đã có ngay phiếu khám cùng số thứ tự khám ưu tiên
          </p>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6 relative">
          {steps.map((st, idx) => (
            <div
              key={st.step}
              className="bg-[#F5F8FC] rounded-2xl p-6 border border-slate-100 flex flex-col justify-between relative group hover:bg-white hover:shadow-lg hover:border-blue-100 transition-all duration-300"
            >
              <div>
                <div className="flex items-center justify-between mb-4">
                  <div className={`w-12 h-12 rounded-2xl ${st.bg} flex items-center justify-center`}>
                    {st.icon}
                  </div>
                  <span className="text-2xl font-black text-slate-300 group-hover:text-[#1A73E8] transition-colors">
                    {st.step}
                  </span>
                </div>

                <h3 className="text-base font-bold text-slate-900 mb-2">
                  {st.title}
                </h3>
                <p className="text-xs text-slate-600 leading-relaxed">
                  {st.desc}
                </p>
              </div>

              {idx < steps.length - 1 && (
                <div className="hidden lg:block absolute -right-3 top-1/2 -translate-y-1/2 z-10 text-slate-300 font-bold">
                  &gt;
                </div>
              )}
            </div>
          ))}
        </div>
      </div>
    </section>
  );
};
