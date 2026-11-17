import React, { useState, useEffect } from 'react';
import { useParams, Link, useNavigate } from 'react-router-dom';
import {
  MapPin,
  Clock,
  Phone,
  Heart,
  Share2,
  AlertCircle,
  Building2,
  Calendar,
  CheckCircle2,
  MessageCircle
} from 'lucide-react';
import { Facility, Doctor } from '../types';
import { FacilityService, DoctorService, FavoriteService } from '../services/api';
import { ImageWithFallback } from '../components/ui/ImageWithFallback';
import { DoctorAvatar } from '../components/ui/DoctorAvatar';
import { Button } from '../components/ui/Button';
import { Modal } from '../components/ui/Modal';
import { useAuth } from '../context/AuthContext';
import { useToast } from '../context/ToastContext';
import { ROUTES } from '../lib/routes';

export const FacilityDetailPage: React.FC = () => {
  const { loai = 'benh-vien', slug } = useParams<{ loai: string; slug: string }>();
  const navigate = useNavigate();
  const { user, isAuthenticated } = useAuth();
  const { showToast } = useToast();

  const [facility, setFacility] = useState<Facility | null>(null);
  const [facilityDoctors, setFacilityDoctors] = useState<Doctor[]>([]);
  const [isLoading, setIsLoading] = useState(true);
  const [isLiked, setIsLiked] = useState(false);
  const [showNoticeModal, setShowNoticeModal] = useState(false);
  const [activeTab, setActiveTab] = useState<'info' | 'services' | 'doctors'>('info');

  useEffect(() => {
    if (!slug) return;
    const fetchFac = () => {
      FacilityService.getBySlug(slug).then((fac) => {
        if (fac) {
          setFacility(fac);
          window.document.title = `${fac.name} — MediBook`;
          DoctorService.getByFacility(fac.id).then(setFacilityDoctors);
        }
        setIsLoading(false);
      });
    };

    setIsLoading(true);
    fetchFac();

    const handleStorageUpdate = (e: Event) => {
      const customEvt = e as CustomEvent;
      if (customEvt.detail?.key === 'FACILITIES') {
        fetchFac();
      }
    };
    window.addEventListener('medibook:storage_updated', handleStorageUpdate);
    return () => window.removeEventListener('medibook:storage_updated', handleStorageUpdate);
  }, [slug]);

  useEffect(() => {
    if (facility && user?.id) {
      FavoriteService.getFavorites(user.id).then(({ facilityIds }) => {
        setIsLiked(facilityIds.includes(facility.id));
      });
    } else {
      setIsLiked(false);
    }
  }, [facility?.id, user?.id]);

  if (isLoading) {
    return (
      <div className="max-w-[1240px] mx-auto px-4 py-12 animate-pulse space-y-6">
        <div className="h-64 bg-slate-200 rounded-3xl" />
      </div>
    );
  }

  if (!facility) {
    return (
      <div className="max-w-[1240px] mx-auto px-4 py-20 text-center space-y-4">
        <h2 className="text-xl font-bold text-slate-800">Không tìm thấy cơ sở y tế</h2>
        <Button onClick={() => navigate(ROUTES.searchPage(loai))}>
          Về danh sách
        </Button>
      </div>
    );
  }

  const handleStartBooking = () => {
    // Show Facility Notice modal if present, else go to booking
    if (facility.noticeModalContent) {
      setShowNoticeModal(true);
    } else {
      navigate(ROUTES.facilityBooking(loai, facility.slug));
    }
  };

  const handleNoticeConfirm = () => {
    setShowNoticeModal(false);
    navigate(ROUTES.facilityBooking(loai, facility.slug));
  };

  return (
    <div className="max-w-[1240px] mx-auto px-4 sm:px-6 py-6 space-y-8">
      {/* Breadcrumb */}
      <nav className="flex items-center gap-2 text-xs text-slate-500">
        <Link to={ROUTES.home()} className="hover:text-[#1A73E8]">Trang chủ</Link>
        <span>/</span>
        <Link to={ROUTES.bookingCategory(loai)} className="hover:text-[#1A73E8]">
          {loai === 'benh-vien' ? 'Bệnh viện' : loai === 'tiem-chung' ? 'Tiêm chủng' : 'Phòng khám'}
        </Link>
        <span>/</span>
        <span className="font-semibold text-slate-800 truncate">{facility.name}</span>
      </nav>

      {/* Gallery & Header Box */}
      <div className="bg-white rounded-3xl overflow-hidden border border-slate-100 shadow-sm">
        {/* Banner Images Grid */}
        <div className="grid grid-cols-1 md:grid-cols-3 gap-2 p-2 h-72 md:h-80 bg-slate-100">
          <div className="md:col-span-2 h-full overflow-hidden rounded-2xl relative">
            <ImageWithFallback
              src={facility.coverImage}
              alt={facility.name}
              fallbackType="facility"
              className="w-full h-full object-cover"
            />
          </div>
          <div className="hidden md:grid grid-rows-2 gap-2 h-full">
            <div className="overflow-hidden rounded-2xl relative">
              <ImageWithFallback
                src={facility.images[1] || facility.coverImage}
                alt={facility.name}
                fallbackType="facility"
                className="w-full h-full object-cover"
              />
            </div>
            <div className="overflow-hidden rounded-2xl relative bg-slate-900/40">
              <ImageWithFallback
                src={facility.images[2] || facility.coverImage}
                alt={facility.name}
                fallbackType="facility"
                className="w-full h-full object-cover"
              />
              <div className="absolute inset-0 bg-black/40 flex items-center justify-center text-white text-sm font-bold">
                +12 hình ảnh
              </div>
            </div>
          </div>
        </div>

        {/* Facility Info Bar */}
        <div className="p-6 sm:p-8 space-y-4">
          <div className="flex flex-col sm:flex-row justify-between items-start gap-4">
            <div className="flex gap-4 items-start">
              <div className="w-16 h-16 rounded-2xl border border-slate-200 p-1 bg-white shadow-xs shrink-0 overflow-hidden">
                <ImageWithFallback
                  src={facility.logo}
                  alt={facility.name}
                  fallbackType="facility"
                  className="w-full h-full object-cover rounded-xl"
                />
              </div>
              <div className="space-y-1">
                <h1 className="text-xl sm:text-2xl font-extrabold text-slate-900 tracking-tight">
                  {facility.name}
                </h1>
                <p className="text-xs sm:text-sm font-semibold text-[#1A73E8]">{facility.slogan}</p>
                <p className="flex items-center gap-1.5 text-xs text-slate-500">
                  <MapPin className="w-4 h-4 text-slate-400 shrink-0" />
                  <span>{facility.address.full}</span>
                </p>
              </div>
            </div>

            {/* Top Right Action buttons */}
            <div className="flex items-center gap-2.5 self-end sm:self-start">
              <a
                href={`https://www.google.com/maps/search/?api=1&query=${encodeURIComponent(facility.address.full)}`}
                target="_blank"
                rel="noreferrer"
                className="px-3.5 py-2 rounded-full border border-slate-200 bg-white hover:bg-slate-50 text-xs font-semibold text-slate-700 flex items-center gap-1.5"
              >
                <MapPin className="w-3.5 h-3.5 text-red-500" />
                <span>Chỉ đường</span>
              </a>

              <a
                href="https://zalo.me"
                target="_blank"
                rel="noreferrer"
                className="px-3.5 py-2 rounded-full bg-blue-50 text-[#1A73E8] hover:bg-blue-100 text-xs font-semibold flex items-center gap-1.5"
              >
                <MessageCircle className="w-3.5 h-3.5" />
                <span>Zalo đặt khám</span>
              </a>

              <button
                onClick={async () => {
                  if (!isAuthenticated || !user?.id) {
                    showToast('Vui lòng đăng nhập để lưu cơ sở y tế yêu thích', 'warning');
                    return;
                  }
                  const added = await FavoriteService.toggleFavorite(user.id, 'FACILITY', facility.id);
                  setIsLiked(added);
                  showToast(added ? 'Đã lưu cơ sở y tế vào mục yêu thích' : 'Đã bỏ yêu thích cơ sở', 'info');
                }}
                className={`p-2.5 rounded-full border cursor-pointer ${
                  isLiked ? 'bg-rose-50 border-rose-200 text-rose-600' : 'bg-white border-slate-200 text-slate-400'
                }`}
                title="Lưu"
              >
                <Heart className={`w-4 h-4 ${isLiked ? 'fill-current' : ''}`} />
              </button>
            </div>
          </div>

          {/* Sticky Tabs */}
          <div className="pt-4 border-t border-slate-100 flex items-center justify-between flex-wrap gap-4">
            <div className="flex gap-6 text-sm font-semibold">
              <button
                onClick={() => setActiveTab('info')}
                className={`pb-2 border-b-2 transition-colors cursor-pointer ${
                  activeTab === 'info' ? 'border-[#1A73E8] text-[#1A73E8]' : 'border-transparent text-slate-500'
                }`}
              >
                Thông tin & Giờ làm việc
              </button>
              <button
                onClick={() => setActiveTab('services')}
                className={`pb-2 border-b-2 transition-colors cursor-pointer ${
                  activeTab === 'services' ? 'border-[#1A73E8] text-[#1A73E8]' : 'border-transparent text-slate-500'
                }`}
              >
                Dịch vụ & Bảng giá ({facility.services.length})
              </button>
              <button
                onClick={() => setActiveTab('doctors')}
                className={`pb-2 border-b-2 transition-colors cursor-pointer ${
                  activeTab === 'doctors' ? 'border-[#1A73E8] text-[#1A73E8]' : 'border-transparent text-slate-500'
                }`}
              >
                Bác sĩ tại cơ sở ({facilityDoctors.length})
              </button>
            </div>

            {/* Big CTA */}
            <Button size="md" variant="primary" onClick={handleStartBooking}>
              Đặt khám ngay &rarr;
            </Button>
          </div>
        </div>
      </div>

      {/* Main Tab Details */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
        <div className="lg:col-span-8 space-y-6">
          {activeTab === 'info' && (
            <>
              {/* Giới thiệu */}
              <div className="bg-white rounded-2xl p-6 border border-slate-100 shadow-xs space-y-3">
                <h3 className="text-base font-bold text-slate-900">Giới thiệu về cơ sở</h3>
                <p className="text-xs sm:text-sm text-slate-600 leading-relaxed">{facility.intro}</p>
              </div>

              {/* Giờ làm việc & Hotline */}
              <div className="bg-white rounded-2xl p-6 border border-slate-100 shadow-xs space-y-4">
                <h3 className="text-base font-bold text-slate-900 flex items-center gap-2">
                  <Clock className="w-5 h-5 text-[#1A73E8]" />
                  <span>Thời gian khám bệnh</span>
                </h3>
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-3 text-xs">
                  {facility.workingHours.map((wh, idx) => (
                    <div key={idx} className="p-3 bg-slate-50 rounded-xl flex justify-between items-center">
                      <span className="font-semibold text-slate-700">{wh.label}:</span>
                      <span className="font-bold text-slate-900">{wh.time}</span>
                    </div>
                  ))}
                </div>

                <div className="pt-3 border-t border-slate-100 flex items-center gap-4 text-xs text-slate-600">
                  <Phone className="w-4 h-4 text-[#1A73E8]" />
                  <span>Tổng đài hỗ trợ: <strong className="text-slate-900">{facility.hotlines[0]?.number}</strong></span>
                </div>
              </div>
            </>
          )}

          {activeTab === 'services' && (
            <div className="bg-white rounded-2xl p-6 border border-slate-100 shadow-xs space-y-4">
              <h3 className="text-base font-bold text-slate-900">Bảng giá dịch vụ niêm yết</h3>
              <div className="space-y-2">
                {facility.services.map((srv) => (
                  <div
                    key={srv.id}
                    className="p-4 rounded-xl border border-slate-100 bg-slate-50/50 flex flex-col sm:flex-row justify-between items-start sm:items-center gap-2"
                  >
                    <div>
                      <h4 className="text-sm font-bold text-slate-800">{srv.name}</h4>
                      <p className="text-xs text-slate-500">
                        Chuyên mục: {srv.category} {srv.bhyt && '· Áp dụng BHYT'}
                      </p>
                    </div>
                    <div className="text-right flex items-center gap-3">
                      <span className="text-sm font-extrabold text-[#1A73E8]">
                        {srv.price.toLocaleString('vi-VN')} đ
                      </span>
                      <Button size="sm" variant="outline" onClick={handleStartBooking}>
                        Chọn khám
                      </Button>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}

          {activeTab === 'doctors' && (
            <div className="bg-white rounded-2xl p-6 border border-slate-100 shadow-xs space-y-4">
              <h3 className="text-base font-bold text-slate-900">Đội ngũ Bác sĩ đang công tác ({facilityDoctors.length})</h3>
              <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
                {facilityDoctors.map((doc) => (
                  <div
                    key={doc.id}
                    className="p-4 rounded-xl border border-slate-100 bg-white flex items-center gap-3.5 shadow-xs"
                  >
                    <DoctorAvatar
                      size={56}
                      src={doc.avatar}
                      name={doc.fullName}
                      alt={doc.fullName}
                      isVerified={doc.isVerified}
                    />
                    <div className="truncate flex-1">
                      <p className="text-sm font-bold text-slate-900 truncate">
                        {doc.title} {doc.fullName}
                      </p>
                      <p className="text-xs text-slate-500 truncate">{doc.position}</p>
                      <Link
                        to={`/dat-kham/bac-si/${doc.slug}`}
                        className="text-xs text-[#1A73E8] font-semibold hover:underline mt-1 inline-block"
                      >
                        Xem lịch & Đặt khám &rarr;
                      </Link>
                    </div>
                  </div>
                ))}
              </div>
            </div>
          )}
        </div>

        {/* Right Info Card */}
        <div className="lg:col-span-4 bg-white rounded-3xl p-6 border border-slate-100 shadow-xs space-y-4">
          <h3 className="text-sm font-bold uppercase tracking-wider text-slate-500">
            Thông tin nhanh
          </h3>
          <div className="space-y-3 text-xs text-slate-600">
            <div className="flex items-center gap-2">
              <Building2 className="w-4 h-4 text-[#1A73E8]" />
              <span>Hình thức: {loai === 'benh-vien' ? 'Bệnh viện đa khoa' : 'Phòng khám chuyên khoa'}</span>
            </div>
            <div className="flex items-center gap-2">
              <CheckCircle2 className="w-4 h-4 text-emerald-600" />
              <span>Tiếp nhận khám BHYT và viện phí</span>
            </div>
            <div className="flex items-center gap-2">
              <Calendar className="w-4 h-4 text-blue-600" />
              <span>Đặt khám trực tuyến lấy số trước</span>
            </div>
          </div>

          <div className="pt-4 border-t border-slate-100">
            <Button size="lg" variant="primary" className="w-full" onClick={handleStartBooking}>
              Đặt lịch khám tại đây
            </Button>
          </div>
        </div>
      </div>

      {/* Facility Notice Modal before booking */}
      <Modal
        isOpen={showNoticeModal}
        onClose={() => setShowNoticeModal(false)}
        title="Lưu ý khi khám bệnh tại cơ sở"
      >
        <div className="space-y-4">
          <div className="p-3 bg-amber-50 rounded-xl border border-amber-200 flex items-start gap-2.5 text-xs text-amber-900 leading-relaxed">
            <AlertCircle className="w-5 h-5 text-amber-600 shrink-0 mt-0.5" />
            <div>
              <p className="font-bold">Quy định từ cơ sở tiếp nhận:</p>
              <p className="mt-1">{facility.noticeModalContent || 'Quý khách vui lòng đến trước 15 phút tại Quầy tiếp đón MediBook tầng trệt để hoàn tất thủ tục.'}</p>
            </div>
          </div>
          <p className="text-xs text-slate-600 leading-relaxed">
            Bằng việc tiếp tục, bạn đồng ý tuân thủ nội quy thăm khám của cơ sở và đảm bảo cung cấp thông tin trung thực để bác sĩ hỗ trợ tốt nhất.
          </p>
          <div className="pt-2 flex justify-end gap-3">
            <Button variant="outline" onClick={() => setShowNoticeModal(false)}>
              Quay lại
            </Button>
            <Button variant="primary" onClick={handleNoticeConfirm}>
              Tôi đã hiểu & Tiếp tục
            </Button>
          </div>
        </div>
      </Modal>
    </div>
  );
};
