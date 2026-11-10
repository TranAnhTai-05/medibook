import React from 'react';
import { Link } from 'react-router-dom';
import { Stethoscope, Building2, Syringe } from 'lucide-react';
import { ROUTES } from '../../lib/routes';

export const QuickServicesSection: React.FC = () => {
  const services = [
    {
      to: ROUTES.bookingCategory('bac-si'),
      title: 'Đặt khám Bác sĩ',
      desc: 'Hơn 60+ chuyên gia giỏi',
      icon: <Stethoscope className="w-8 h-8 text-[#1A73E8]" />,
      bg: 'bg-blue-50/80',
      border: 'hover:border-blue-300'
    },
    {
      to: ROUTES.bookingCategory('benh-vien'),
      title: 'Đặt khám Bệnh viện',
      desc: 'Bệnh viện tuyến trung ương & quốc tế',
      icon: <Building2 className="w-8 h-8 text-emerald-600" />,
      bg: 'bg-emerald-50/80',
      border: 'hover:border-emerald-300'
    },
    {
      to: ROUTES.bookingCategory('phong-kham'),
      title: 'Đặt khám Phòng khám',
      desc: 'Đa dạng chuyên khoa gần bạn',
      icon: <Building2 className="w-8 h-8 text-indigo-600" />,
      bg: 'bg-indigo-50/80',
      border: 'hover:border-indigo-300'
    },
    {
      to: ROUTES.bookingCategory('tiem-chung'),
      title: 'Đặt lịch Tiêm chủng',
      desc: 'Vắc xin chính hãng nguồn gốc rõ ràng',
      icon: <Syringe className="w-8 h-8 text-amber-600" />,
      bg: 'bg-amber-50/80',
      border: 'hover:border-amber-300'
    }
  ];

  return (
    <section className="py-6 bg-transparent">
      <div className="max-w-[1240px] mx-auto px-4 sm:px-6">
        <div className="grid grid-cols-2 lg:grid-cols-4 gap-4 sm:gap-6">
          {services.map((item) => (
            <Link
              key={item.to}
              to={item.to}
              className={`bg-white rounded-2xl p-5 border border-slate-100 shadow-sm ${item.border} card-hover flex flex-col sm:flex-row items-center sm:items-start text-center sm:text-left gap-4 transition-all group`}
            >
              <div className={`p-3.5 rounded-2xl ${item.bg} shrink-0 group-hover:scale-105 transition-transform`}>
                {item.icon}
              </div>
              <div className="space-y-1">
                <h3 className="text-sm sm:text-base font-bold text-slate-900 group-hover:text-[#1A73E8] transition-colors">
                  {item.title}
                </h3>
                <p className="text-xs text-slate-500 leading-normal">{item.desc}</p>
              </div>
            </Link>
          ))}
        </div>
      </div>
    </section>
  );
};
