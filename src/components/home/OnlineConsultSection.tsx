import React from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { ArrowRight, MessageSquare, Video } from 'lucide-react';
import { Doctor } from '../../types';
import { ImageWithFallback } from '../ui/ImageWithFallback';
import { DoctorAvatar } from '../ui/DoctorAvatar';

interface OnlineConsultSectionProps {
  doctors: Doctor[];
}

export const OnlineConsultSection: React.FC<OnlineConsultSectionProps> = ({ doctors }) => {
  const navigate = useNavigate();
  // Filter doctors who are online now or available for online consult
  const onlineDoctors = doctors.filter((d) => d.isOnlineConsultAvailable).slice(0, 4);

  return (
    <section className="py-12">
      <div className="max-w-[1240px] mx-auto px-4 sm:px-6">
        <div className="flex items-end justify-between mb-8">
          <div>
            <div className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-emerald-50 text-emerald-700 text-xs font-semibold mb-2">
              <span className="w-2 h-2 rounded-full bg-emerald-500 animate-pulse" />
              <span>Bác sĩ sẵn sàng tư vấn ngay</span>
            </div>
            <h2 className="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight">
              Tư vấn trực tuyến với Bác sĩ
            </h2>
            <p className="text-xs sm:text-sm text-slate-500 mt-0.5">
              Kết nối bác sĩ chuyên khoa qua Chat hoặc Video call không khoảng cách
            </p>
          </div>

          <Link
            to="/tu-van-truc-tuyen"
            className="text-xs sm:text-sm font-semibold text-[#1A73E8] hover:underline flex items-center gap-1 shrink-0"
          >
            <span>Tất cả bác sĩ online</span>
            <ArrowRight className="w-4 h-4" />
          </Link>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-5">
          {onlineDoctors.map((doc) => (
            <div
              key={doc.id}
              className="bg-white rounded-2xl p-5 border border-slate-100 shadow-sm card-hover flex flex-col justify-between"
            >
              <div>
                <div className="flex items-center gap-3.5 mb-3.5">
                  <div className="relative shrink-0">
                    <DoctorAvatar
                      size={56}
                      src={doc.avatar}
                      name={doc.fullName}
                      alt={doc.fullName}
                      isVerified={doc.isVerified}
                    />
                    {doc.isOnlineNow && (
                      <span
                        className="absolute top-0 right-0 w-3.5 h-3.5 rounded-full bg-emerald-500 ring-2 ring-white z-20"
                        title="Đang online"
                      />
                    )}
                  </div>
                  <div className="truncate">
                    <h4 className="text-sm font-bold text-slate-900 truncate">
                      {doc.title} {doc.fullName}
                    </h4>
                    <p className="text-xs text-slate-500 truncate">{doc.position}</p>
                    <span className="text-[11px] font-semibold text-emerald-600">
                      {doc.isOnlineNow ? '● Đang online' : '○ Nhận tư vấn hẹn giờ'}
                    </span>
                  </div>
                </div>

                <div className="pt-2 border-t border-slate-100 flex justify-between text-xs text-slate-600 mb-4">
                  <span>Phí tư vấn:</span>
                  <span className="font-bold text-[#1A73E8]">
                    {(doc.onlinePrice || 200000).toLocaleString('vi-VN')} đ/phiên
                  </span>
                </div>
              </div>

              {/* Action buttons: Chat ngay & Gọi video */}
              <div className="grid grid-cols-2 gap-2">
                <button
                  onClick={() => navigate(`/tu-van-truc-tuyen?doc=${doc.id}&type=CHAT`)}
                  className="flex items-center justify-center gap-1.5 py-2 px-3 rounded-xl bg-blue-50 text-[#1A73E8] hover:bg-blue-100 text-xs font-semibold transition-colors cursor-pointer"
                >
                  <MessageSquare className="w-3.5 h-3.5" />
                  <span>Chat ngay</span>
                </button>
                <button
                  onClick={() => navigate(`/tu-van-truc-tuyen?doc=${doc.id}&type=VIDEO`)}
                  className="flex items-center justify-center gap-1.5 py-2 px-3 rounded-xl bg-[#1A73E8] text-white hover:bg-[#1557B0] text-xs font-semibold transition-colors cursor-pointer"
                >
                  <Video className="w-3.5 h-3.5" />
                  <span>Gọi video</span>
                </button>
              </div>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
};
