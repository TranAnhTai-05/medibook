import React, { useState, useEffect } from 'react';
import { useParams, Link, useNavigate } from 'react-router-dom';
import {
  Heart,
  Share2,
  MapPin,
  Calendar,
  Clock,
  Phone,
  GraduationCap,
  Briefcase,
  Star,
  CheckCircle2,
  AlertTriangle
} from 'lucide-react';
import { Doctor, Review } from '../types';
import { DoctorService, ReviewService, FavoriteService } from '../services/api';
import { ImageWithFallback } from '../components/ui/ImageWithFallback';
import { DoctorAvatar } from '../components/ui/DoctorAvatar';
import { Button } from '../components/ui/Button';
import { Badge } from '../components/ui/Badge';
import { DateStrip } from '../components/ui/DateStrip';
import { useAuth } from '../context/AuthContext';
import { useToast } from '../context/ToastContext';
import { ROUTES } from '../lib/routes';
import {
  DoctorWeeklySchedule,
  computeSlotsForDate,
  findFirstAvailableDate
} from '../utils/doctorSchedule';

export const DoctorDetailPage: React.FC = () => {
  const { slug } = useParams<{ slug: string }>();
  const navigate = useNavigate();
  const { user, isAuthenticated } = useAuth();
  const { showToast } = useToast();

  const [doctor, setDoctor] = useState<Doctor | null>(null);
  const [reviews, setReviews] = useState<Review[]>([]);
  const [isLoading, setIsLoading] = useState(true);
  const [isLiked, setIsLiked] = useState(false);
  const [showFullIntro, setShowFullIntro] = useState(false);
  const [activeTab, setActiveTab] = useState<'info' | 'intro' | 'diseases' | 'reviews'>('info');

  // Booking strip state
  const now = new Date();
  const todayStr = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, '0')}-${String(now.getDate()).padStart(2, '0')}`;
  const [selectedDate, setSelectedDate] = useState(todayStr);
  const [selectedSlot, setSelectedSlot] = useState<string>('');
  const [doctorSchedule, setDoctorSchedule] = useState<DoctorWeeklySchedule | null>(null);
  const [availableSlots, setAvailableSlots] = useState<{ morning: string[]; afternoon: string[] }>({
    morning: [],
    afternoon: []
  });

  useEffect(() => {
    if (!slug) return;
    setActiveTab('info');
    setShowFullIntro(false);
    const fetchDoc = () => {
      DoctorService.getBySlug(slug).then((doc) => {
        if (doc) {
          setDoctor(doc);
          window.document.title = `${doc.title} ${doc.fullName} — MediBook`;
          ReviewService.getByTarget('DOCTOR', doc.id).then(setReviews);
        }
        setIsLoading(false);
      });
    };

    setIsLoading(true);
    fetchDoc();

    const handleStorageUpdate = (e: Event) => {
      const customEvt = e as CustomEvent;
      if (customEvt.detail?.key === 'DOCTORS') {
        fetchDoc();
      }
    };
    window.addEventListener('medibook:storage_updated', handleStorageUpdate);
    return () => window.removeEventListener('medibook:storage_updated', handleStorageUpdate);
  }, [slug]);

  useEffect(() => {
    if (!doctor?.id) return;
    let active = true;

    const loadSchedule = async () => {
      const cfg = await DoctorService.getSchedule(doctor.id);
      if (!active) return;
      setDoctorSchedule(cfg);
      setSelectedDate((prevDate) => {
        const currentCheck = computeSlotsForDate(prevDate, cfg);
        if (!currentCheck.isBusy) return prevDate;
        const firstOpen = findFirstAvailableDate(cfg, 14);
        return firstOpen || prevDate;
      });
    };

    loadSchedule();

    const handleRefresh = (e?: Event) => {
      if (e && e.type === 'medibook:storage_updated') {
        const detail = (e as CustomEvent).detail;
        if (detail?.key !== 'DOCTOR_SCHEDULE') return;
      }
      loadSchedule();
    };
    window.addEventListener('focus', handleRefresh);
    window.addEventListener('medibook:storage_updated', handleRefresh);
    return () => {
      active = false;
      window.removeEventListener('focus', handleRefresh);
      window.removeEventListener('medibook:storage_updated', handleRefresh);
    };
  }, [doctor?.id]);

  useEffect(() => {
    if (doctor) {
      if (doctorSchedule) {
        const { morning, afternoon } = computeSlotsForDate(selectedDate, doctorSchedule);
        setAvailableSlots({ morning, afternoon });
      } else {
        DoctorService.getAvailableSlots(doctor.id, selectedDate).then(setAvailableSlots);
      }
      setSelectedSlot('');
    }
  }, [doctor, selectedDate, doctorSchedule]);

  useEffect(() => {
    if (doctor && user?.id) {
      FavoriteService.getFavorites(user.id).then(({ doctorIds }) => {
        setIsLiked(doctorIds.includes(doctor.id));
      });
    } else {
      setIsLiked(false);
    }
  }, [doctor?.id, user?.id]);

  if (isLoading) {
    return (
      <div className="max-w-[1240px] mx-auto px-4 py-12 animate-pulse space-y-6">
        <div className="h-4 w-48 bg-slate-200 rounded" />
        <div className="h-64 bg-slate-200 rounded-3xl" />
      </div>
    );
  }

  if (!doctor) {
    return (
      <div className="max-w-[1240px] mx-auto px-4 py-20 text-center space-y-4">
        <h2 className="text-xl font-bold text-slate-800">Không tìm thấy thông tin bác sĩ</h2>
        <Button onClick={() => navigate(ROUTES.searchPage('bac-si'))}>
          Về danh sách bác sĩ
        </Button>
      </div>
    );
  }

  const handleShare = () => {
    navigator.clipboard?.writeText(window.location.href);
    showToast('Đã sao chép liên kết thông tin bác sĩ vào bộ nhớ tạm!', 'success');
  };

  const handleProceedBooking = (overrideSlot?: string) => {
    if (doctorSchedule && computeSlotsForDate(selectedDate, doctorSchedule).isBusy) {
      showToast('Bác sĩ bận vào ngày đã chọn, vui lòng chọn ngày khám khác', 'error');
      return;
    }
    const slotToBook = overrideSlot || selectedSlot;
    if (!slotToBook) {
      showToast('Vui lòng chọn khung giờ khám trước khi tiếp tục', 'error');
      return;
    }
    navigate(ROUTES.doctorBooking(doctor.slug, { date: selectedDate, time: slotToBook }));
  };

  return (
    <div className="max-w-[1240px] mx-auto px-4 sm:px-6 py-6 space-y-8">
      {/* Breadcrumb */}
      <nav className="flex items-center gap-2 text-xs text-slate-500">
        <Link to={ROUTES.home()} className="hover:text-[#1A73E8]">Trang chủ</Link>
        <span>/</span>
        <Link to={ROUTES.bookingCategory('bac-si')} className="hover:text-[#1A73E8]">Bác sĩ</Link>
        <span>/</span>
        <span className="font-semibold text-slate-800 truncate">{doctor.title} {doctor.fullName}</span>
      </nav>

      {/* Doctor Profile Header Card */}
      <div className="bg-white rounded-3xl p-6 sm:p-8 border border-slate-100 shadow-sm relative">
        <div className="flex flex-col sm:flex-row gap-6 items-start">
          {/* Avatar with Verified Badge */}
          <div className="shrink-0 mx-auto sm:mx-0">
            <DoctorAvatar
              src={doctor.avatar}
              name={doctor.fullName}
              alt={doctor.fullName}
              size={132}
              isVerified={doctor.isVerified}
            />
          </div>

          {/* Main Info */}
          <div className="space-y-2.5 flex-1 text-center sm:text-left">
            <div className="flex flex-wrap items-center justify-center sm:justify-start gap-2">
              <h1 className="text-xl sm:text-2xl font-extrabold text-slate-900 tracking-tight">
                {doctor.title} {doctor.fullName}
              </h1>
              <Badge variant="verified">Bác sĩ xác thực</Badge>
              <span className="text-xs font-bold text-slate-500">
                · {doctor.experienceYears} năm kinh nghiệm
              </span>
            </div>

            <p className="text-sm font-semibold text-[#1A73E8]">{doctor.position}</p>
            <p className="text-xs sm:text-sm text-slate-600 font-medium">Nơi công tác: {doctor.workplace}</p>
            <p className="flex items-center justify-center sm:justify-start gap-1.5 text-xs text-slate-500">
              <MapPin className="w-4 h-4 text-slate-400 shrink-0" />
              <span>{doctor.clinicAddress}</span>
            </p>

            {/* Specialties link chips */}
            <div className="flex flex-wrap items-center justify-center sm:justify-start gap-1.5 pt-1">
              {doctor.specialtyIds.map((sid) => (
                <Link
                  key={sid}
                  to={`/dat-kham/bac-si/tim-kiem?chuyen-khoa=${sid}`}
                  className="text-xs font-semibold text-[#1A73E8] bg-blue-50 hover:bg-blue-100 px-3 py-1 rounded-full transition-colors"
                >
                  {sid.replace(/-/g, ' ')}
                </Link>
              ))}
            </div>
          </div>

          {/* Top Right Action: Like & Share */}
          <div className="flex sm:flex-col gap-2 self-center sm:self-start">
            <button
              onClick={async () => {
                if (!isAuthenticated || !user?.id) {
                  showToast('Vui lòng đăng nhập để lưu bác sĩ yêu thích', 'warning');
                  return;
                }
                const added = await FavoriteService.toggleFavorite(user.id, 'DOCTOR', doctor.id);
                setIsLiked(added);
                showToast(added ? 'Đã thêm bác sĩ vào mục yêu thích' : 'Đã bỏ yêu thích bác sĩ', 'info');
              }}
              className={`p-2.5 rounded-full border transition-colors cursor-pointer ${
                isLiked
                  ? 'bg-rose-50 border-rose-200 text-rose-600'
                  : 'bg-white border-slate-200 text-slate-500 hover:text-rose-600'
              }`}
              title="Lưu bác sĩ"
            >
              <Heart className={`w-5 h-5 ${isLiked ? 'fill-current' : ''}`} />
            </button>

            <button
              onClick={handleShare}
              className="p-2.5 rounded-full border border-slate-200 bg-white text-slate-500 hover:text-[#1A73E8] transition-colors cursor-pointer"
              title="Chia sẻ"
            >
              <Share2 className="w-5 h-5" />
            </button>
          </div>
        </div>

        {/* Tab Navigation */}
        <div className="pt-6 mt-6 border-t border-slate-100 flex items-center gap-6 overflow-x-auto no-scrollbar text-sm font-semibold">
          {[
            { key: 'info', label: 'Thông tin' },
            { key: 'intro', label: 'Giới thiệu' },
            { key: 'diseases', label: 'Chuyên khám' },
            { key: 'reviews', label: `Đánh giá (${reviews.length})` }
          ].map((tab) => (
            <button
              key={tab.key}
              type="button"
              onClick={() => setActiveTab(tab.key as 'info' | 'intro' | 'diseases' | 'reviews')}
              className={`pb-3 border-b-2 transition-colors cursor-pointer whitespace-nowrap ${
                activeTab === tab.key
                  ? 'border-[#1A73E8] text-[#1A73E8]'
                  : 'border-transparent text-slate-500 hover:text-slate-800'
              }`}
            >
              {tab.label}
            </button>
          ))}
        </div>
      </div>

      {/* Main Grid: Details (Left 7) + Booking Scheduler Strip (Right 5) */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
        {/* Left Column: Clinical Content controlled by activeTab */}
        <div className="lg:col-span-7 space-y-6">
          {activeTab === 'info' && (
            <>
              {/* Lưu ý cho bệnh nhân */}
              <div className="bg-amber-50/80 border border-amber-200 rounded-2xl p-4 flex items-start gap-3 text-xs text-amber-900 leading-relaxed">
                <AlertTriangle className="w-5 h-5 text-amber-600 shrink-0 mt-0.5" />
                <div>
                  <p className="font-bold">Lưu ý khi đặt lịch:</p>
                  <p className="mt-0.5">{doctor.bookingNotice || 'Nếu bạn bận đột xuất không thể đến đúng hẹn, vui lòng hủy lịch trước ít nhất 4 giờ trong mục Lịch khám để nhường slot cho người bệnh khác.'}</p>
                </div>
              </div>

              {/* Thông tin hành nghề & Nơi công tác */}
              <div className="bg-white rounded-2xl p-6 border border-slate-100 shadow-xs space-y-4">
                <h3 className="text-base font-bold text-slate-900">Thông tin khám & Nơi công tác</h3>
                <div className="grid grid-cols-1 sm:grid-cols-2 gap-3 text-xs">
                  <div className="p-3.5 rounded-xl bg-slate-50 border border-slate-100 space-y-1">
                    <span className="text-slate-400 font-semibold uppercase tracking-wider text-[10px]">Chức danh / Vị trí</span>
                    <p className="font-bold text-slate-800">{doctor.title} · {doctor.position}</p>
                  </div>
                  <div className="p-3.5 rounded-xl bg-slate-50 border border-slate-100 space-y-1">
                    <span className="text-slate-400 font-semibold uppercase tracking-wider text-[10px]">Kinh nghiệm chuyên môn</span>
                    <p className="font-bold text-slate-800">{doctor.experienceYears} năm kinh nghiệm</p>
                  </div>
                  <div className="p-3.5 rounded-xl bg-slate-50 border border-slate-100 space-y-1 sm:col-span-2">
                    <span className="text-slate-400 font-semibold uppercase tracking-wider text-[10px]">Cơ sở công tác & Địa chỉ</span>
                    <p className="font-bold text-slate-800">{doctor.workplace || 'Đang cập nhật'}</p>
                    <p className="text-slate-500 flex items-center gap-1 pt-0.5">
                      <MapPin className="w-3.5 h-3.5 text-slate-400 shrink-0" />
                      <span>{doctor.clinicAddress || 'Đang cập nhật địa chỉ phòng khám'}</span>
                    </p>
                  </div>
                </div>
              </div>

              {/* Tóm tắt Giới thiệu */}
              <div className="bg-white rounded-2xl p-6 border border-slate-100 shadow-xs space-y-3">
                <h3 className="text-base font-bold text-slate-900">Giới thiệu nhanh</h3>
                {doctor.intro && doctor.intro.trim() ? (
                  <>
                    <p className={`text-xs sm:text-sm text-slate-600 leading-relaxed ${!showFullIntro ? 'line-clamp-4' : ''}`}>
                      {doctor.intro}
                    </p>
                    {doctor.intro.length > 220 && (
                      <button
                        type="button"
                        onClick={() => setShowFullIntro(!showFullIntro)}
                        className="text-xs font-bold text-[#1A73E8] hover:underline cursor-pointer"
                      >
                        {showFullIntro ? 'Thu gọn' : 'Xem thêm toàn bộ tiểu sử'}
                      </button>
                    )}
                  </>
                ) : (
                  <p className="text-xs text-slate-500 leading-relaxed">
                    {doctor.title} {doctor.fullName} hiện đang công tác tại {doctor.workplace || 'hệ thống MediBook'} với {doctor.experienceYears} năm kinh nghiệm thăm khám và điều trị chuyên khoa.
                  </p>
                )}
              </div>
            </>
          )}

          {activeTab === 'intro' && (
            <>
              {/* Tiểu sử & Giới thiệu chi tiết */}
              <div className="bg-white rounded-2xl p-6 border border-slate-100 shadow-xs space-y-3">
                <h3 className="text-base font-bold text-slate-900">Giới thiệu về Bác sĩ</h3>
                {doctor.intro && doctor.intro.trim() ? (
                  <p className="text-xs sm:text-sm text-slate-600 leading-relaxed whitespace-pre-line">
                    {doctor.intro}
                  </p>
                ) : (
                  <p className="text-xs text-slate-400 italic">
                    Bác sĩ chưa cập nhật bài giới thiệu tiểu sử chi tiết.
                  </p>
                )}
              </div>

              {/* Quá trình Đào tạo & Kinh nghiệm */}
              <div className="bg-white rounded-2xl p-6 border border-slate-100 shadow-xs space-y-5">
                <div>
                  <h3 className="text-base font-bold text-slate-900 flex items-center gap-2 mb-3">
                    <GraduationCap className="w-5 h-5 text-[#1A73E8]" />
                    <span>Quá trình đào tạo</span>
                  </h3>
                  {doctor.training && doctor.training.length > 0 ? (
                    <div className="space-y-3 border-l-2 border-blue-100 ml-2.5 pl-4">
                      {doctor.training.map((t, i) => (
                        <div key={i} className="text-xs space-y-0.5 relative">
                          <span className="w-2.5 h-2.5 rounded-full bg-[#1A73E8] absolute -left-[21px] top-1" />
                          <span className="font-bold text-slate-800">{t.year}: </span>
                          <span className="font-semibold text-slate-700">{t.title}</span>
                          <p className="text-slate-500">{t.institution}</p>
                        </div>
                      ))}
                    </div>
                  ) : (
                    <p className="text-xs text-slate-400 italic">Đang cập nhật thông tin đào tạo chuyên môn.</p>
                  )}
                </div>

                <div className="pt-3 border-t border-slate-100">
                  <h3 className="text-base font-bold text-slate-900 flex items-center gap-2 mb-3">
                    <Briefcase className="w-5 h-5 text-emerald-600" />
                    <span>Kinh nghiệm làm việc</span>
                  </h3>
                  {doctor.experience && doctor.experience.length > 0 ? (
                    <div className="space-y-3 border-l-2 border-emerald-100 ml-2.5 pl-4">
                      {doctor.experience.map((e, i) => (
                        <div key={i} className="text-xs space-y-0.5 relative">
                          <span className="w-2.5 h-2.5 rounded-full bg-emerald-600 absolute -left-[21px] top-1" />
                          <span className="font-bold text-slate-800">{e.period}: </span>
                          <span className="font-semibold text-slate-700">{e.role}</span>
                          <p className="text-slate-500">{e.workplace}</p>
                        </div>
                      ))}
                    </div>
                  ) : (
                    <p className="text-xs text-slate-400 italic">Đang cập nhật quá trình công tác.</p>
                  )}
                </div>

                {doctor.awards && doctor.awards.length > 0 && (
                  <div className="pt-3 border-t border-slate-100">
                    <h3 className="text-base font-bold text-slate-900 mb-3">Giải thưởng & Thành tựu</h3>
                    <ul className="space-y-2 text-xs text-slate-700">
                      {doctor.awards.map((a, i) => (
                        <li key={i} className="flex items-start gap-2">
                          <CheckCircle2 className="w-4 h-4 text-amber-500 shrink-0 mt-0.5" />
                          <span><strong className="text-slate-900">{a.year}:</strong> {a.title}</span>
                        </li>
                      ))}
                    </ul>
                  </div>
                )}
              </div>
            </>
          )}

          {activeTab === 'diseases' && (
            <>
              {/* Chuyên khoa phụ trách */}
              <div className="bg-white rounded-2xl p-6 border border-slate-100 shadow-xs space-y-3">
                <h3 className="text-base font-bold text-slate-900">Chuyên khoa phụ trách</h3>
                {doctor.specialtyIds && doctor.specialtyIds.length > 0 ? (
                  <div className="flex flex-wrap gap-2">
                    {doctor.specialtyIds.map((sid) => (
                      <Link
                        key={sid}
                        to={`/dat-kham/bac-si/tim-kiem?chuyen-khoa=${sid}`}
                        className="px-3.5 py-1.5 rounded-xl bg-blue-50 border border-blue-100 text-xs font-semibold text-[#1A73E8] hover:bg-blue-100 transition-colors"
                      >
                        {sid.replace(/-/g, ' ')}
                      </Link>
                    ))}
                  </div>
                ) : (
                  <p className="text-xs text-slate-400 italic">Chưa gắn danh mục chuyên khoa.</p>
                )}
              </div>

              {/* Chuyên khám (Bệnh lý tiếp nhận) */}
              <div className="bg-white rounded-2xl p-6 border border-slate-100 shadow-xs space-y-3">
                <h3 className="text-base font-bold text-slate-900">Các bệnh lý chuyên sâu</h3>
                {doctor.diseasesTreated && doctor.diseasesTreated.length > 0 ? (
                  <div className="flex flex-wrap gap-2">
                    {doctor.diseasesTreated.map((disease, i) => (
                      <span
                        key={i}
                        className="px-3 py-1.5 rounded-xl bg-slate-50 border border-slate-100 text-xs font-medium text-slate-700"
                      >
                        ✓ {disease}
                      </span>
                    ))}
                  </div>
                ) : (
                  <p className="text-xs text-slate-500 leading-relaxed">
                    Bác sĩ tiếp nhận thăm khám, chẩn đoán và tư vấn điều trị các bệnh lý thuộc chuyên khoa {doctor.specialtyIds.map((s) => s.replace(/-/g, ' ')).join(', ') || 'chuyên sâu'}.
                  </p>
                )}
              </div>
            </>
          )}

          {activeTab === 'reviews' && (
            <div className="bg-white rounded-2xl p-6 border border-slate-100 shadow-xs space-y-4">
              <div className="flex items-center justify-between pb-3 border-b border-slate-100">
                <h3 className="text-base font-bold text-slate-900">
                  Đánh giá từ người bệnh ({reviews.length})
                </h3>
                <div className="flex items-center gap-1.5 text-sm font-bold text-amber-600">
                  <Star className="w-4 h-4 fill-amber-500 text-amber-500" />
                  <span>{doctor.rating} / 5.0</span>
                </div>
              </div>

              {reviews.length > 0 ? (
                <div className="space-y-4">
                  {reviews.map((rev) => (
                    <div key={rev.id} className="p-3.5 bg-slate-50 rounded-xl space-y-2 text-xs">
                      <div className="flex justify-between items-center">
                        <span className="font-bold text-slate-800">{rev.authorName}</span>
                        <span className="text-slate-400">
                          {new Date(rev.createdAt).toLocaleDateString('vi-VN')}
                        </span>
                      </div>
                      <div className="flex text-amber-500">
                        {'★'.repeat(rev.rating)}
                      </div>
                      <p className="text-slate-600">{rev.comment}</p>
                      {rev.reply && (
                        <div className="mt-2 p-2 bg-white rounded-lg border border-slate-100 text-[11px] text-slate-500">
                          <strong className="text-[#1A73E8]">Phản hồi từ Bác sĩ: </strong>
                          {rev.reply}
                        </div>
                      )}
                    </div>
                  ))}
                </div>
              ) : (
                <p className="text-xs text-slate-400 py-6 text-center">Chưa có đánh giá nào cho bác sĩ này</p>
              )}
            </div>
          )}
        </div>

        {/* Right Sticky Column: Interactive Booking Scheduler Box */}
        <div className="lg:col-span-5 bg-white rounded-3xl p-6 border border-slate-200/80 shadow-lg sticky top-24 space-y-5">
          <div className="flex items-center justify-between pb-4 border-b border-slate-100">
            <div>
              <p className="text-xs text-slate-500 font-semibold uppercase tracking-wider">Giá khám chuyên khoa</p>
              <p className="text-2xl font-extrabold text-[#1A73E8]">
                {doctor.price.toLocaleString('vi-VN')} đ
              </p>
            </div>
            <div className="text-right">
              <span className="inline-flex items-center gap-1 text-xs font-bold text-emerald-600 bg-emerald-50 px-2.5 py-1 rounded-md">
                ● Có lịch trống
              </span>
            </div>
          </div>

          {/* 14-day Date selector */}
          <div>
            <label className="block text-xs font-bold uppercase tracking-wider text-slate-500 mb-2 flex items-center gap-1.5">
              <Calendar className="w-4 h-4 text-[#1A73E8]" />
              <span>Chọn ngày khám</span>
            </label>
            <DateStrip
              selectedDate={selectedDate}
              onSelectDate={setSelectedDate}
              weeklySchedule={doctorSchedule}
            />
          </div>

          {/* Time Slots (Morning / Afternoon) */}
          <div className="space-y-3 pt-2">
            <label className="block text-xs font-bold uppercase tracking-wider text-slate-500 flex items-center gap-1.5">
              <Clock className="w-4 h-4 text-[#1A73E8]" />
              <span>Chọn khung giờ</span>
            </label>

            {availableSlots.morning.length === 0 && availableSlots.afternoon.length === 0 ? (
              <div className="p-4 rounded-xl bg-rose-50 border border-rose-200 text-xs text-rose-700 font-medium text-center">
                Bác sĩ bận / không nhận lịch vào ngày này. Vui lòng chọn ngày khám khác còn chỗ trống.
              </div>
            ) : (
              <>
                {/* Buổi sáng */}
                <div>
                  <p className="text-[11px] font-bold text-slate-400 mb-1.5">Buổi sáng</p>
                  {availableSlots.morning.length > 0 ? (
                    <div className="grid grid-cols-3 gap-2">
                      {availableSlots.morning.map((slot) => (
                        <button
                          key={slot}
                          type="button"
                          onClick={() => handleProceedBooking(slot)}
                          className={`py-2 px-1 text-xs font-semibold rounded-xl border transition-all cursor-pointer text-center ${
                            selectedSlot === slot
                              ? 'bg-[#1A73E8] text-white border-[#1A73E8] shadow-sm'
                              : 'bg-slate-50 text-slate-700 border-slate-200 hover:border-[#1A73E8] hover:text-[#1A73E8]'
                          }`}
                        >
                          {slot.split(' - ')[0]}
                        </button>
                      ))}
                    </div>
                  ) : (
                    <p className="text-xs text-slate-400 italic py-1.5">Bác sĩ nghỉ buổi sáng</p>
                  )}
                </div>

                {/* Buổi chiều */}
                <div className="pt-2">
                  <p className="text-[11px] font-bold text-slate-400 mb-1.5">Buổi chiều</p>
                  {availableSlots.afternoon.length > 0 ? (
                    <div className="grid grid-cols-3 gap-2">
                      {availableSlots.afternoon.map((slot) => (
                        <button
                          key={slot}
                          type="button"
                          onClick={() => handleProceedBooking(slot)}
                          className={`py-2 px-1 text-xs font-semibold rounded-xl border transition-all cursor-pointer text-center ${
                            selectedSlot === slot
                              ? 'bg-[#1A73E8] text-white border-[#1A73E8] shadow-sm'
                              : 'bg-slate-50 text-slate-700 border-slate-200 hover:border-[#1A73E8] hover:text-[#1A73E8]'
                          }`}
                        >
                          {slot.split(' - ')[0]}
                        </button>
                      ))}
                    </div>
                  ) : (
                    <p className="text-xs text-slate-400 italic py-1.5">Bác sĩ nghỉ buổi chiều</p>
                  )}
                </div>
              </>
            )}
          </div>

          {/* Hotline notice */}
          <div className="pt-3 border-t border-slate-100 flex items-center justify-between text-xs text-slate-500">
            <span>Hỗ trợ đặt khám miễn phí</span>
            <a href="tel:19002805" className="font-bold text-[#1A73E8] flex items-center gap-1 hover:underline">
              <Phone className="w-3.5 h-3.5" /> 1900 2805
            </a>
          </div>

          {/* CTA Button */}
          <Button
            size="lg"
            variant="primary"
            className="w-full text-base font-bold shadow-md shadow-blue-500/20"
            onClick={() => handleProceedBooking()}
          >
            Đặt khám ngay &rarr;
          </Button>
        </div>
      </div>
    </div>
  );
};
