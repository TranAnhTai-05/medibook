import React, { useEffect, useState } from 'react';
import { BrowserRouter as Router, Routes, Route, Navigate, useLocation } from 'react-router-dom';
import { AuthProvider, useAuth } from './context/AuthContext';
import { ToastProvider } from './context/ToastContext';
import { ScrollManager } from './components/common/ScrollManager';
import { DoctorService } from './services/api';

// Layouts
import { SiteLayout } from './layouts/SiteLayout';
import { AccountLayout } from './layouts/AccountLayout';
import { DoctorLayout } from './layouts/DoctorLayout';
import AdminLayout from './layouts/AdminLayout';

// Public Consumer Pages
import { HomePage } from './pages/HomePage';
import { BookingLandingPage } from './pages/BookingLandingPage';
import { SearchPage } from './pages/SearchPage';
import { DoctorDetailPage } from './pages/DoctorDetailPage';
import { FacilityDetailPage } from './pages/FacilityDetailPage';
import { BookingWizardPage } from './pages/BookingWizardPage';
import { BookingSuccessPage } from './pages/BookingSuccessPage';
import { DevRoutesPage } from './pages/DevRoutesPage';
import { OnlineConsultationPage } from './pages/OnlineConsultationPage';
import { MedicalAssistantPage } from './pages/MedicalAssistantPage';
import { NewsListPage } from './pages/NewsListPage';
import { NewsDetailPage } from './pages/NewsDetailPage';
import { ExpertProfilePage } from './pages/ExpertProfilePage';
import { LoginPage } from './pages/LoginPage';
import { RegisterPage } from './pages/RegisterPage';
import {
  AboutPage,
  ContactPage,
  FAQPage,
  TermsPage,
  PrivacyPage,
  DisputePage,
  CareerPage,
  NotFoundPage
} from './pages/StaticPages';

// Patient Account Pages
import { AccountOverviewPage } from './pages/account/AccountOverviewPage';
import { AccountProfilesPage } from './pages/account/AccountProfilesPage';
import { AccountAppointmentsPage } from './pages/account/AccountAppointmentsPage';
import { AccountHealthPage } from './pages/account/AccountHealthPage';
import { AccountFavoritesPage } from './pages/account/AccountFavoritesPage';
import { AccountSettingsPage } from './pages/account/AccountSettingsPage';

// Doctor Portal Pages
import { DoctorTodayQueuePage } from './pages/doctor/DoctorTodayQueuePage';
import DoctorAppointmentsPage from './pages/doctor/DoctorAppointmentsPage';
import DoctorSchedulePage from './pages/doctor/DoctorSchedulePage';
import DoctorStatsPage from './pages/doctor/DoctorStatsPage';
import { DoctorConsultationPortalPage } from './pages/doctor/DoctorConsultationPortalPage';
import { NotificationsPage } from './pages/NotificationsPage';

// Admin Portal Pages
import AdminDashboardPage from './pages/admin/AdminDashboardPage';
import AdminAppointmentsPage from './pages/admin/AdminAppointmentsPage';
import AdminDoctorsPage from './pages/admin/AdminDoctorsPage';
import AdminFacilitiesPage from './pages/admin/AdminFacilitiesPage';
import AdminSpecialtiesPage from './pages/admin/AdminSpecialtiesPage';
import AdminNewsPage from './pages/admin/AdminNewsPage';
import AdminReviewsPage from './pages/admin/AdminReviewsPage';
import AdminUsersPage from './pages/admin/AdminUsersPage';
import AdminHomeConfigPage from './pages/admin/AdminHomeConfigPage';
import AdminSettingsPage from './pages/admin/AdminSettingsPage';
import AdminSystemCheckPage from './pages/admin/AdminSystemCheckPage';

// Route Guards
function RequireAuth({ children }: { children: React.ReactNode }) {
  const { isAuthenticated, isLoading, user, firebaseUser } = useAuth();
  const location = useLocation();

  if (isLoading) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-gray-50 text-gray-400 text-xs">
        Đang khởi động MediBook...
      </div>
    );
  }

  if (!isAuthenticated && !user && !firebaseUser) {
    return <Navigate to="/dang-nhap" state={{ from: location }} replace />;
  }
  return <>{children}</>;
}

function RequireDoctor({ children }: { children: React.ReactNode }) {
  const { user, isAuthenticated, isLoading } = useAuth();
  const location = useLocation();

  if (isLoading) return null;

  if (!isAuthenticated || !user) {
    return <Navigate to="/dang-nhap" state={{ from: location }} replace />;
  }
  if (user.role !== 'DOCTOR' && user.role !== 'SUPER_ADMIN') {
    return <Navigate to="/" replace />;
  }
  return <>{children}</>;
}

function RequireAdmin({ children }: { children: React.ReactNode }) {
  const { user, isAuthenticated, isLoading } = useAuth();
  const location = useLocation();

  if (isLoading) return null;

  const adminRoles = ['SUPER_ADMIN', 'FACILITY_ADMIN', 'EDITOR'];
  if (!isAuthenticated || !user) {
    return <Navigate to="/dang-nhap" state={{ from: location }} replace />;
  }
  if (!adminRoles.includes(user.role)) {
    return <Navigate to="/" replace />;
  }
  return <>{children}</>;
}

function DoctorProfileRedirect() {
  const { user } = useAuth();
  const [targetPath, setTargetPath] = useState<string | null>(null);

  useEffect(() => {
    let active = true;
    async function resolveDoctorProfile() {
      const allDoctors = await DoctorService.getAll();
      const emailLower = user?.email?.trim().toLowerCase();
      const matched = allDoctors.find((d) =>
        (user?.doctorId && d.id === user.doctorId) ||
        (user?.id && d.userId === user.id) ||
        (emailLower && d.email?.trim().toLowerCase() === emailLower)
      );

      if (!active) return;
      if (matched) {
        setTargetPath(`/dat-kham/bac-si/${matched.slug || matched.id}`);
      } else if (user?.doctorId) {
        setTargetPath(`/dat-kham/bac-si/${user.doctorId}`);
      } else {
        setTargetPath('/dat-kham/bac-si/tim-kiem');
      }
    }

    resolveDoctorProfile();
    return () => {
      active = false;
    };
  }, [user?.doctorId, user?.id, user?.email]);

  if (!targetPath) {
    return (
      <div className="py-16 text-center text-xs text-slate-500">
        Đang mở hồ sơ bác sĩ...
      </div>
    );
  }

  return <Navigate to={targetPath} replace />;
}

export default function App() {
  return (
    <Router>
      <ScrollManager />
      <AuthProvider>
        <ToastProvider>
          <Routes>
            {/* Public Consumer Site Routes inside SiteLayout (Header + Footer) */}
            <Route element={<SiteLayout />}>
              <Route path="/" element={<HomePage />} />

              {/* 1. Search routes (Specific BEFORE dynamic) */}
              <Route path="/dat-kham/:loai/tim-kiem" element={<SearchPage />} />

              {/* 2. Booking Wizard routes (Specific BEFORE dynamic) */}
              <Route path="/dat-kham/bac-si/:slug/dat-kham" element={<BookingWizardPage />} />
              <Route path="/dat-kham/:loai/:slug/dat-kham" element={<BookingWizardPage />} />

              {/* 3. Electronic Ticket view */}
              <Route path="/dat-kham/phieu-kham/:code" element={<BookingSuccessPage />} />

              {/* 4. Doctor Detail */}
              <Route path="/dat-kham/bac-si/:slug" element={<DoctorDetailPage />} />

              {/* 5. Facility Detail (benh-vien, phong-kham, tiem-chung) */}
              <Route path="/dat-kham/:loai/:slug" element={<FacilityDetailPage />} />

              {/* 6. Booking Landing pages */}
              <Route path="/dat-kham/:loai" element={<BookingLandingPage />} />
              <Route path="/dat-kham" element={<Navigate to="/" replace />} />

              {/* 7. Public Features */}
              <Route path="/tu-van-truc-tuyen" element={<OnlineConsultationPage />} />
              <Route path="/tro-ly-y-khoa" element={<MedicalAssistantPage />} />
              <Route path="/thong-bao" element={<RequireAuth><NotificationsPage /></RequireAuth>} />
              <Route path="/tin-tuc" element={<NewsListPage />} />
              <Route path="/tin-tuc/:slug" element={<NewsDetailPage />} />
              <Route path="/tin-tuc/chuyen-gia/:slug" element={<ExpertProfilePage />} />
              <Route path="/hoi-dong-chuyen-mon/:slug" element={<ExpertProfilePage />} />

              {/* 8. Static Content */}
              <Route path="/gioi-thieu" element={<AboutPage />} />
              <Route path="/lien-he" element={<ContactPage />} />
              <Route path="/cau-hoi-thuong-gap" element={<FAQPage />} />
              <Route path="/dieu-khoan-su-dung" element={<TermsPage />} />
              <Route path="/chinh-sach-bao-mat" element={<PrivacyPage />} />
              <Route path="/giai-quyet-khieu-nai" element={<DisputePage />} />
              <Route path="/chinh-sach-khieu-nai" element={<DisputePage />} />
              <Route path="/tuyen-dung" element={<CareerPage />} />

              {/* Auth routes */}
              <Route path="/dang-nhap" element={<LoginPage />} />
              <Route path="/login" element={<LoginPage />} />
              <Route path="/dang-ky" element={<RegisterPage />} />
              <Route path="/register" element={<RegisterPage />} />

              {/* Developer Routes Dashboard */}
              <Route path="/dev/routes" element={<DevRoutesPage />} />
            </Route>

            {/* Patient Account Portal */}
            <Route
              path="/tai-khoan"
              element={
                <RequireAuth>
                  <AccountLayout />
                </RequireAuth>
              }
            >
              <Route index element={<AccountOverviewPage />} />
              <Route path="lich-kham" element={<AccountAppointmentsPage />} />
              <Route path="ho-so" element={<AccountProfilesPage />} />
              <Route path="suc-khoe" element={<AccountHealthPage />} />
              <Route path="yeu-thich" element={<AccountFavoritesPage />} />
              <Route path="cai-dat" element={<AccountSettingsPage />} />
            </Route>

            {/* Doctor Clinical Portal */}
            <Route
              path="/bac-si-portal"
              element={
                <RequireDoctor>
                  <DoctorLayout />
                </RequireDoctor>
              }
            >
              <Route index element={<DoctorTodayQueuePage />} />
              <Route path="lich-kham" element={<DoctorAppointmentsPage />} />
              <Route path="lich-hen" element={<DoctorAppointmentsPage />} />
              <Route path="cau-hinh-lich" element={<DoctorSchedulePage />} />
              <Route path="lich-lam-viec" element={<DoctorSchedulePage />} />
              <Route path="tu-van" element={<DoctorConsultationPortalPage />} />
              <Route path="tin-nhan" element={<DoctorConsultationPortalPage />} />
              <Route path="ho-so" element={<DoctorProfileRedirect />} />
              <Route path="thong-ke" element={<DoctorStatsPage />} />
            </Route>

            {/* SaaS Medical Admin Portal */}
            <Route
              path="/admin"
              element={
                <RequireAdmin>
                  <AdminLayout />
                </RequireAdmin>
              }
            >
              <Route index element={<AdminDashboardPage />} />
              <Route path="lich-kham" element={<AdminAppointmentsPage />} />
              <Route path="bac-si" element={<AdminDoctorsPage />} />
              <Route path="co-so-y-te" element={<AdminFacilitiesPage />} />
              <Route path="chuyen-khoa" element={<AdminSpecialtiesPage />} />
              <Route path="tin-tuc" element={<AdminNewsPage />} />
              <Route path="danh-gia" element={<AdminReviewsPage />} />
              <Route path="tai-khoan" element={<AdminUsersPage />} />
              <Route path="trang-chu" element={<AdminHomeConfigPage />} />
              <Route path="cai-dat" element={<AdminSettingsPage />} />
              <Route path="kiem-tra-he-thong" element={<AdminSystemCheckPage />} />
            </Route>

            {/* Route Aliases to prevent 404 on Vietnamese path variants */}
            <Route path="/quan-tri" element={<Navigate to="/admin" replace />} />
            <Route path="/quan-tri/*" element={<Navigate to="/admin" replace />} />
            <Route path="/bac-si" element={<Navigate to="/bac-si-portal" replace />} />
            <Route path="/bac-si/*" element={<Navigate to="/bac-si-portal" replace />} />

            {/* Fallback 404 inside SiteLayout */}
            <Route element={<SiteLayout />}>
              <Route path="*" element={<NotFoundPage />} />
            </Route>
          </Routes>
        </ToastProvider>
      </AuthProvider>
    </Router>
  );
}
