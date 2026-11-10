import React from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { ShieldCheck, BookOpen, FileText, Lock } from 'lucide-react';
import { MedicalExpert } from '../../types';
import { ImageWithFallback } from '../ui/ImageWithFallback';
import { ROUTES } from '../../lib/routes';

interface ExpertCouncilSectionProps {
  experts: MedicalExpert[];
}

export const ExpertCouncilSection: React.FC<ExpertCouncilSectionProps> = ({ experts }) => {
  const navigate = useNavigate();

  const trustBlocks = [
    {
      title: 'Biên soạn bởi Bác sĩ & Dược sĩ',
      desc: '100% nội dung được viết bởi nhân viên y tế có chứng chỉ',
      icon: <BookOpen className="w-5 h-5 text-[#1A73E8]" />,
      to: '/tin-tuc'
    },
    {
      title: 'Chính sách biên tập minh bạch',
      desc: 'Quy trình kiểm duyệt 3 bước nghiêm ngặt theo y học chứng cứ',
      icon: <FileText className="w-5 h-5 text-emerald-600" />,
      to: '/gioi-thieu'
    },
    {
      title: 'Chính sách quảng cáo trung lập',
      desc: 'Phân tách rõ ràng giữa nội dung chuyên môn và tài trợ',
      icon: <ShieldCheck className="w-5 h-5 text-amber-600" />,
      to: '/dieu-khoan-su-dung'
    },
    {
      title: 'Chính sách bảo mật thông tin',
      desc: 'Tuân thủ tiêu chuẩn an toàn dữ liệu y tế người dùng',
      icon: <Lock className="w-5 h-5 text-purple-600" />,
      to: '/chinh-sach-bao-mat'
    }
  ];

  return (
    <section className="py-14 bg-gradient-to-b from-blue-50/50 to-white">
      <div className="max-w-[1240px] mx-auto px-4 sm:px-6">
        {/* Intro */}
        <div className="flex flex-col md:flex-row md:items-end justify-between gap-6 mb-8">
          <div className="max-w-2xl">
            <span className="text-xs font-bold uppercase tracking-wider text-[#1A73E8]">
              Hội đồng Y khoa MediBook
            </span>
            <h2 className="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight mt-1">
              Đội ngũ chuyên gia hàng đầu
            </h2>
            <p className="text-xs sm:text-sm text-slate-600 mt-2 leading-relaxed">
              Hội đồng tham vấn gồm các Giáo sư, Phó Giáo sư, Tiến sĩ và Bác sĩ CKII giàu kinh nghiệm từ các bệnh viện tuyến đầu, cùng sứ mệnh mang đến nguồn thông tin sức khỏe chuẩn xác nhất.
            </p>
          </div>

          <Link
            to={ROUTES.expertProfile('pgs-ts-bs-tran-quoc-bao')}
            className="px-5 py-2.5 rounded-full border border-slate-200 bg-white hover:bg-slate-50 text-xs sm:text-sm font-semibold text-slate-700 hover:text-[#1A73E8] shadow-xs transition-colors shrink-0 self-start md:self-end"
          >
            Đội ngũ chuyên gia &rarr;
          </Link>
        </div>

        {/* Carousel / Grid of Experts */}
        <div className="flex gap-4 overflow-x-auto no-scrollbar py-2 px-1 mb-12">
          {experts.slice(0, 6).map((exp) => (
            <div
              key={exp.id}
              onClick={() => navigate(ROUTES.expertProfile(exp.slug))}
              className="w-[240px] shrink-0 bg-white rounded-2xl p-4 border border-slate-100 shadow-sm card-hover cursor-pointer text-center group flex flex-col items-center"
            >
              <ImageWithFallback
                src={exp.avatar}
                alt={exp.name}
                fallbackType="doctor"
                className="w-20 h-20 rounded-full object-cover mb-3 ring-2 ring-blue-50 group-hover:ring-[#1A73E8]/30 transition-all"
              />
              <h4 className="text-sm font-bold text-slate-900 group-hover:text-[#1A73E8] transition-colors line-clamp-1">
                {exp.name}
              </h4>
              <p className="text-xs font-medium text-slate-500 mt-0.5 line-clamp-1">{exp.specialty}</p>
              <p className="text-[11px] text-slate-400 mt-1 line-clamp-1">{exp.workplace}</p>
            </div>
          ))}
        </div>

        {/* Sub-banner: Tạo nên một nguồn thông tin sức khỏe đáng tin cậy */}
        <div className="text-center max-w-xl mx-auto mb-8">
          <p className="text-base sm:text-lg font-bold text-slate-800">
            Tạo nên một nguồn thông tin sức khoẻ đáng tin cậy, dễ đọc, dễ hiểu
          </p>
        </div>

        {/* 4 Trust Blocks */}
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
          {trustBlocks.map((blk, idx) => (
            <Link
              key={idx}
              to={blk.to}
              className="bg-white rounded-2xl p-5 border border-slate-100 shadow-xs hover:shadow-md transition-all group flex flex-col justify-between"
            >
              <div className="space-y-3">
                <div className="w-10 h-10 rounded-xl bg-slate-50 flex items-center justify-center group-hover:scale-105 transition-transform">
                  {blk.icon}
                </div>
                <h4 className="text-sm font-bold text-slate-900 group-hover:text-[#1A73E8] transition-colors leading-snug">
                  {blk.title}
                </h4>
                <p className="text-xs text-slate-500 leading-relaxed">{blk.desc}</p>
              </div>
              <span className="text-[11px] font-semibold text-[#1A73E8] mt-4 inline-flex items-center gap-1 group-hover:underline">
                Tìm hiểu thêm &rarr;
              </span>
            </Link>
          ))}
        </div>
      </div>
    </section>
  );
};
