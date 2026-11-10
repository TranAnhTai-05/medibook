import React from 'react';
import { NavLink, Outlet, Navigate } from 'react-router-dom';
import {
  Calendar,
  Users,
  Activity,
  Heart,
  Settings,
  LogOut,
  Bell
} from 'lucide-react';
import { useAuth } from '../context/AuthContext';
import { Header } from '../components/site/Header';
import { Footer } from '../components/site/Footer';
import { PatientOnboardingModal } from '../components/patient/PatientOnboardingModal';
import { Avatar } from '../components/ui/Avatar';

export const AccountLayout: React.FC = () => {
  const { user, isAuthenticated, logout } = useAuth();

  if (!isAuthenticated || !user) {
    return <Navigate to="/dang-nhap" replace />;
  }

  const menu = [
    { to: '/tai-khoan', label: 'Tổng quan tài khoản', icon: <Calendar className="w-4 h-4" />, end: true },
    { to: '/tai-khoan/ho-so', label: 'Hồ sơ bệnh nhân (Gia đình)', icon: <Users className="w-4 h-4" /> },
    { to: '/tai-khoan/lich-kham', label: 'Lịch khám của tôi', icon: <Calendar className="w-4 h-4" /> },
    { to: '/tai-khoan/suc-khoe', label: 'Hồ sơ & Chỉ số sức khỏe', icon: <Activity className="w-4 h-4" /> },
    { to: '/tai-khoan/yeu-thich', label: 'Bác sĩ & Cơ sở yêu thích', icon: <Heart className="w-4 h-4" /> },
    { to: '/tai-khoan/cai-dat', label: 'Cài đặt tài khoản', icon: <Settings className="w-4 h-4" /> }
  ];

  return (
    <div className="min-h-screen flex flex-col bg-[#F5F8FC]">
      <Header />
      <div className="flex-1 max-w-[1240px] w-full mx-auto px-4 sm:px-6 py-8">
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
          {/* Left Sidebar Menu (Desktop) */}
          <aside className="hidden lg:block lg:col-span-3 bg-white rounded-3xl p-5 border border-slate-100 shadow-sm sticky top-24 space-y-4">
            <div className="flex items-center gap-3 p-3 bg-blue-50/60 rounded-2xl border border-blue-100">
              <Avatar
                src={user.avatar}
                name={user.name}
                size={48}
                className="ring-2 ring-[#1A73E8]"
              />
              <div className="truncate">
                <p className="text-sm font-bold text-slate-900 truncate">{user.name}</p>
                <p className="text-xs text-slate-500 truncate">{user.phone}</p>
              </div>
            </div>

            <nav className="space-y-1 text-xs font-semibold">
              {menu.map((m) => (
                <NavLink
                  key={m.to}
                  to={m.to}
                  end={m.end}
                  className={({ isActive }) =>
                    `flex items-center gap-2.5 px-3.5 py-2.5 rounded-xl transition-colors ${
                      isActive
                        ? 'bg-[#1A73E8] text-white shadow-xs'
                        : 'text-slate-600 hover:bg-slate-50 hover:text-slate-900'
                    }`
                  }
                >
                  {m.icon}
                  <span>{m.label}</span>
                </NavLink>
              ))}

              <div className="pt-2 border-t border-slate-100">
                <button
                  onClick={logout}
                  className="flex items-center gap-2.5 w-full text-left px-3.5 py-2 rounded-xl text-rose-600 hover:bg-rose-50 cursor-pointer"
                >
                  <LogOut className="w-4 h-4" />
                  <span>Đăng xuất</span>
                </button>
              </div>
            </nav>
          </aside>

          {/* Main Account Content (9 cols) */}
          <main className="lg:col-span-9">
            <Outlet />
          </main>
        </div>
      </div>

      {/* Mobile Bottom Tab Bar */}
      <div className="lg:hidden fixed bottom-0 left-0 right-0 z-40 bg-white border-t border-slate-200 px-3 py-2 flex items-center justify-around text-[10px] font-semibold text-slate-500 shadow-lg">
        <NavLink
          to="/tai-khoan"
          end
          className={({ isActive }) => `flex flex-col items-center gap-1 ${isActive ? 'text-[#1A73E8]' : ''}`}
        >
          <Calendar className="w-5 h-5" />
          <span>Tổng quan</span>
        </NavLink>
        <NavLink
          to="/tai-khoan/lich-kham"
          className={({ isActive }) => `flex flex-col items-center gap-1 ${isActive ? 'text-[#1A73E8]' : ''}`}
        >
          <Calendar className="w-5 h-5" />
          <span>Lịch khám</span>
        </NavLink>
        <NavLink
          to="/tai-khoan/ho-so"
          className={({ isActive }) => `flex flex-col items-center gap-1 ${isActive ? 'text-[#1A73E8]' : ''}`}
        >
          <Users className="w-5 h-5" />
          <span>Hồ sơ</span>
        </NavLink>
        <NavLink
          to="/tai-khoan/suc-khoe"
          className={({ isActive }) => `flex flex-col items-center gap-1 ${isActive ? 'text-[#1A73E8]' : ''}`}
        >
          <Activity className="w-5 h-5" />
          <span>Sức khỏe</span>
        </NavLink>
      </div>

      <PatientOnboardingModal />
      <Footer />
    </div>
  );
};
