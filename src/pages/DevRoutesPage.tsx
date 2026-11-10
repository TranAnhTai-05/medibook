import React, { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { ExternalLink, CheckCircle, Compass, Shield, Stethoscope, User } from 'lucide-react';
import { Doctor, Facility, NewsArticle, MedicalExpert, Appointment } from '../types';
import { DoctorService, FacilityService, ArticleService, ExpertService, AppointmentService } from '../services/api';
import { ROUTES } from '../lib/routes';

export const DevRoutesPage: React.FC = () => {
  const [firstDoctor, setFirstDoctor] = useState<Doctor | null>(null);
  const [firstHospital, setFirstHospital] = useState<Facility | null>(null);
  const [firstClinic, setFirstClinic] = useState<Facility | null>(null);
  const [firstArticle, setFirstArticle] = useState<NewsArticle | null>(null);
  const [firstExpert, setFirstExpert] = useState<MedicalExpert | null>(null);
  const [firstAppointment, setFirstAppointment] = useState<Appointment | null>(null);

  useEffect(() => {
    window.document.title = 'Dev Routes Dashboard — MediBook';

    DoctorService.getAll().then((docs) => docs[0] && setFirstDoctor(docs[0]));
    FacilityService.getAll().then((facs) => {
      const hosp = facs.find((f) => f.type === 'HOSPITAL');
      const clinic = facs.find((f) => f.type === 'CLINIC');
      if (hosp) setFirstHospital(hosp);
      if (clinic) setFirstClinic(clinic);
    });
    ArticleService.getAll().then((arts) => arts[0] && setFirstArticle(arts[0]));
    ExpertService.getAll().then((exps) => exps[0] && setFirstExpert(exps[0]));
    AppointmentService.getAll().then((apts) => apts[0] && setFirstAppointment(apts[0]));
  }, []);

  const docSlug = firstDoctor?.slug || 'bs-nguyen-van-an';
  const hospSlug = firstHospital?.slug || 'bv-medicare-saigon';
  const clinicSlug = firstClinic?.slug || 'pk-nhi-dong-sai-gon';
  const articleSlug = firstArticle?.slug || 'tam-soat-ung-thu-som-2025';
  const expertSlug = firstExpert?.slug || 'pgs-ts-bs-tran-quoc-bao';
  const bookingCode = firstAppointment?.bookingCode || 'MDB-2503-0001';

  const routeGroups = [
    {
      title: '1. Luồng đặt khám chính (Core Booking Routes)',
      icon: <Stethoscope className="w-5 h-5 text-[#1A73E8]" />,
      routes: [
        { name: 'Trang chủ', path: ROUTES.home(), desc: 'Trang chủ đầy đủ section' },
        { name: 'Đặt khám Bác sĩ (Landing)', path: ROUTES.bookingCategory('bac-si'), desc: 'Trang landing danh mục bác sĩ' },
        { name: 'Đặt khám Bệnh viện (Landing)', path: ROUTES.bookingCategory('benh-vien'), desc: 'Trang landing danh mục bệnh viện' },
        { name: 'Đặt khám Phòng khám (Landing)', path: ROUTES.bookingCategory('phong-kham'), desc: 'Trang landing danh mục phòng khám' },
        { name: 'Đặt lịch Tiêm chủng (Landing)', path: ROUTES.bookingCategory('tiem-chung'), desc: 'Trang landing vắc xin' },
        { name: 'Tìm kiếm Bác sĩ', path: ROUTES.searchPage('bac-si'), desc: 'Trang lọc và tìm kiếm bác sĩ' },
        { name: 'Tìm kiếm Bệnh viện', path: ROUTES.searchPage('benh-vien'), desc: 'Trang lọc bệnh viện' },
        { name: 'Chi tiết Bác sĩ (Mẫu thật)', path: ROUTES.doctorDetail(docSlug), desc: `Xem chi tiết bác sĩ (${docSlug})` },
        {
          name: 'Đặt khám Bác sĩ (Wizard thật)',
          path: ROUTES.doctorBooking(docSlug, { date: '2026-11-05', time: '08:30 - 09:00' }),
          desc: 'Luồng đặt khám bác sĩ với ngày & giờ đã chọn sẵn'
        },
        { name: 'Chi tiết Bệnh viện (Mẫu thật)', path: ROUTES.facilityDetail('benh-vien', hospSlug), desc: `Xem chi tiết bệnh viện (${hospSlug})` },
        {
          name: 'Đặt khám Bệnh viện (Wizard thật)',
          path: ROUTES.facilityBooking('benh-vien', hospSlug),
          desc: 'Luồng đặt khám bệnh viện (Khu khám → Chuyên khoa → Dịch vụ)'
        },
        { name: 'Chi tiết Phòng khám (Mẫu thật)', path: ROUTES.facilityDetail('phong-kham', clinicSlug), desc: `Xem chi tiết phòng khám (${clinicSlug})` },
        {
          name: 'Đặt khám Phòng khám (Wizard thật)',
          path: ROUTES.facilityBooking('phong-kham', clinicSlug),
          desc: 'Luồng đặt khám phòng khám'
        },
        {
          name: 'Phiếu khám thành công (Mẫu thật)',
          path: ROUTES.bookingSuccess(bookingCode),
          desc: `Xem phiếu khám điện tử có STT & QR (${bookingCode})`
        }
      ]
    },
    {
      title: '2. Dịch vụ & Tin tức y tế (Features & News)',
      icon: <Compass className="w-5 h-5 text-emerald-600" />,
      routes: [
        { name: 'Tư vấn trực tuyến', path: ROUTES.onlineConsult(), desc: 'Khám từ xa qua Video/Chat' },
        { name: 'Trợ lý y khoa', path: ROUTES.medicalAssistant(), desc: 'Hỗ trợ tra cứu sức khỏe' },
        { name: 'Danh sách tin tức', path: ROUTES.newsList(), desc: 'Tin y tế chính thống' },
        { name: 'Chi tiết bài viết tin tức', path: ROUTES.newsDetail(articleSlug), desc: `Bài viết mẫu (${articleSlug})` },
        { name: 'Hồ sơ chuyên gia', path: ROUTES.expertProfile(expertSlug), desc: `Hội đồng chuyên môn (${expertSlug})` }
      ]
    },
    {
      title: '3. Tài khoản Bệnh nhân (Patient Portal)',
      icon: <User className="w-5 h-5 text-indigo-600" />,
      routes: [
        { name: 'Đăng nhập', path: ROUTES.login(), desc: 'Trang đăng nhập (có nút đăng nhập nhanh từng vai trò)' },
        { name: 'Đăng ký', path: ROUTES.register(), desc: 'Tạo tài khoản mới' },
        { name: 'Tổng quan tài khoản', path: ROUTES.accountOverview(), desc: 'Hồ sơ cá nhân và người thân' },
        { name: 'Lịch khám của tôi', path: ROUTES.accountAppointments(), desc: 'Danh sách phiếu khám & trạng thái' },
        { name: 'Quản lý hồ sơ bệnh nhân', path: ROUTES.accountProfiles(), desc: 'Thêm/sửa hồ sơ người khám' },
        { name: 'Theo dõi sức khỏe', path: ROUTES.accountHealth(), desc: 'Chỉ số BMI, huyết áp' },
        { name: 'Danh sách yêu thích', path: ROUTES.accountFavorites(), desc: 'Bác sĩ & bệnh viện đã lưu' },
        { name: 'Cài đặt tài khoản', path: ROUTES.accountSettings(), desc: 'Đổi mật khẩu, thông báo' }
      ]
    },
    {
      title: '4. Cổng Bác sĩ & Quản trị SaaS (Doctor & Admin)',
      icon: <Shield className="w-5 h-5 text-purple-600" />,
      routes: [
        { name: 'Bác sĩ Portal - Hàng đợi hôm nay', path: ROUTES.doctorPortal(), desc: 'Quản lý bệnh nhân đang chờ khám' },
        { name: 'Bác sĩ Portal - Lịch hẹn', path: ROUTES.doctorAppointments(), desc: 'Danh sách bệnh nhân đặt trước' },
        { name: 'Bác sĩ Portal - Cấu hình lịch', path: ROUTES.doctorSchedule(), desc: 'Cài đặt ca trực & ngày nghỉ' },
        { name: 'Admin Dashboard', path: ROUTES.adminDashboard(), desc: 'Tổng quan chỉ số SaaS' },
        { name: 'Admin - Quản lý Lịch khám', path: ROUTES.adminAppointments(), desc: 'Điều phối & xem lịch hẹn' },
        { name: 'Admin - Quản lý Bác sĩ', path: ROUTES.adminDoctors(), desc: 'Danh sách 60 bác sĩ & duyệt tài khoản' },
        { name: 'Admin - Quản lý Cơ sở y tế', path: ROUTES.adminFacilities(), desc: 'Bệnh viện & phòng khám' },
        { name: 'Admin - Quản lý Chuyên khoa', path: ROUTES.adminSpecialties(), desc: '40 chuyên khoa y tế' },
        { name: 'Admin - Cấu hình Trang chủ', path: ROUTES.adminHomeConfig(), desc: 'Bật/tắt các section trang chủ' }
      ]
    },
    {
      title: '5. Trang thông tin & Kiểm tra 404',
      icon: <CheckCircle className="w-5 h-5 text-slate-600" />,
      routes: [
        { name: 'Giới thiệu MediBook', path: ROUTES.about(), desc: 'Về chúng tôi' },
        { name: 'Liên hệ', path: ROUTES.contact(), desc: 'Hỗ trợ khách hàng' },
        { name: 'Câu hỏi thường gặp', path: ROUTES.faq(), desc: 'FAQ' },
        { name: 'Điều khoản sử dụng', path: ROUTES.terms(), desc: 'Chính sách dịch vụ' },
        { name: 'Chính sách bảo mật', path: ROUTES.privacy(), desc: 'Bảo mật dữ liệu' },
        { name: 'Giải quyết khiếu nại', path: ROUTES.dispute(), desc: 'Quy trình giải quyết khiếu nại' },
        { name: 'Tuyển dụng', path: ROUTES.career(), desc: 'Cơ hội nghề nghiệp' },
        { name: 'Kiểm tra trang 404 Fallback', path: '/kiem-tra-duong-dan-khong-ton-tai-404', desc: 'Kiểm tra giao diện 404 trong SiteLayout' }
      ]
    }
  ];

  return (
    <div className="max-w-[1240px] mx-auto px-4 sm:px-6 py-10 space-y-10">
      <div className="border-b border-slate-200 pb-5">
        <div className="flex items-center gap-2">
          <span className="px-2.5 py-0.5 rounded-md bg-blue-100 text-[#1A73E8] text-xs font-bold uppercase tracking-wider">
            Dev Tool
          </span>
          <h1 className="text-2xl sm:text-3xl font-extrabold text-slate-900">
            Bảng kiểm tra toàn bộ Routes hệ thống MediBook
          </h1>
        </div>
        <p className="text-sm text-slate-500 mt-1">
          Tất cả liên kết dưới đây được tạo tự động từ <code>src/lib/routes.ts</code> kèm dữ liệu thật từ LocalStorage/Mock API. Nhấp chuột vào bất kỳ link nào để kiểm tra ngay.
        </p>
      </div>

      <div className="space-y-8">
        {routeGroups.map((group, idx) => (
          <div key={idx} className="bg-white rounded-2xl border border-slate-200 shadow-xs overflow-hidden">
            <div className="px-6 py-4 bg-slate-50/80 border-b border-slate-200 flex items-center gap-3">
              {group.icon}
              <h2 className="text-base font-bold text-slate-900">{group.title}</h2>
            </div>

            <div className="divide-y divide-slate-100">
              {group.routes.map((r, rIdx) => (
                <div
                  key={rIdx}
                  className="px-6 py-3.5 flex flex-col sm:flex-row sm:items-center justify-between gap-3 hover:bg-blue-50/30 transition-colors"
                >
                  <div className="space-y-0.5 min-w-[280px]">
                    <span className="text-sm font-bold text-slate-800">{r.name}</span>
                    <p className="text-xs text-slate-500">{r.desc}</p>
                  </div>

                  <div className="flex items-center gap-3">
                    <code className="text-xs font-mono bg-slate-100 text-slate-700 px-2.5 py-1 rounded-md border border-slate-200">
                      {r.path}
                    </code>
                    <Link
                      to={r.path}
                      className="inline-flex items-center gap-1 px-3 py-1.5 rounded-lg bg-[#1A73E8] hover:bg-[#1557B0] text-white text-xs font-semibold shadow-xs transition-all shrink-0"
                    >
                      <span>Mở link</span>
                      <ExternalLink className="w-3.5 h-3.5" />
                    </Link>
                  </div>
                </div>
              ))}
            </div>
          </div>
        ))}
      </div>
    </div>
  );
};
