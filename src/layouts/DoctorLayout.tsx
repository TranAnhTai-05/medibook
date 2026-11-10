import React from 'react';
import { NavLink, Outlet, Navigate, Link } from 'react-router-dom';
import {
  Users,
  Calendar,
  Clock,
  MessageSquare,
  BarChart3,
  UserCheck,
  Home,
  LogOut,
  Stethoscope
} from 'lucide-react';
import { useAuth } from '../context/AuthContext';
import { Avatar } from '../components/ui/Avatar';

export const DoctorLayout: React.FC = () => {
  const { user, isAuthenticated, logout } = useAuth();

  // If not logged in or not DOCTOR/ADMIN, redirect to login with doctor quick tip
  if (!isAuthenticated || !user) {
    return <Navigate to="/dang-nhap" replace />;
  }

  const menu = [
    { to: '/bac-si-portal', label: 'Hàng đợi hôm nay (Queue)', icon: <Users className="w-4 h-4" />, end: true },
    { to: '/bac-si-portal/lich-hen', label: 'Danh sách lịch hẹn', icon: <Calendar className="w-4 h-4" /> },
    { to: '/bac-si-portal/lich-lam-viec', label: 'Cài đặt lịch làm việc', icon: <Clock className="w-4 h-4" /> },
    { to: '/bac-si-portal/tu-van', label: 'Phòng tư vấn trực tuyến', icon: <MessageSquare className="w-4 h-4" /> },
    { to: '/bac-si-portal/ho-so', label: 'Hồ sơ bác sĩ công khai', icon: <UserCheck className="w-4 h-4" /> },
    { to: '/bac-si-portal/thong-ke', label: 'Thống kê & Doanh thu', icon: <BarChart3 className="w-4 h-4" /> }
  ];

  return (
    <div className="min-h-screen bg-slate-100 flex flex-col font-sans">
      {/* Top Bar for Doctor Portal */}
      <header className="bg-slate-900 text-white h-16 flex items-center justify-between px-6 sticky top-0 z-30 shadow-md">
        <div className="flex items-center gap-4">
          <Link to="/" className="flex items-center gap-2 text-white font-extrabold text-lg">
            <div className="w-8 h-8 rounded-lg bg-[#1A73E8] flex items-center justify-center">
              <Stethoscope className="w-5 h-5 text-white" />
            </div>
            <span>MediBook <span className="text-emerald-400 font-semibold text-xs ml-1 px-2 py-0.5 rounded bg-emerald-950/80 border border-emerald-800">DOCTOR PORTAL</span></span>
          </Link>
        </div>

        <div className="flex items-center gap-4 text-xs">
          <Link to="/" className="flex items-center gap-1.5 text-slate-300 hover:text-white transition-colors">
            <Home className="w-4 h-4" />
            <span>Về trang chủ MediBook</span>
          </Link>

          <div className="h-4 w-[1px] bg-slate-700" />

          <div className="flex items-center gap-2">
            <Avatar src={user.avatar} name={user.name} size={28} className="ring-1 ring-emerald-400" />
            <span className="font-semibold text-white">{user.name}</span>
          </div>

          <button
            onClick={logout}
            className="text-slate-400 hover:text-rose-400 p-1 cursor-pointer"
            title="Đăng xuất"
          >
            <LogOut className="w-4 h-4" />
          </button>
        </div>
      </header>

      {/* Main Grid: Left sidebar + content */}
      <div className="flex-1 max-w-[1400px] w-full mx-auto p-4 sm:p-6 flex flex-col lg:flex-row gap-6">
        <aside className="w-full lg:w-64 bg-white rounded-2xl p-4 border border-slate-200/80 shadow-xs shrink-0 self-start">
          <nav className="space-y-1 text-xs font-bold text-slate-600">
            {menu.map((m) => (
              <NavLink
                key={m.to}
                to={m.to}
                end={m.end}
                className={({ isActive }) =>
                  `flex items-center gap-2.5 px-3.5 py-2.5 rounded-xl transition-colors ${
                    isActive
                      ? 'bg-emerald-600 text-white shadow-xs'
                      : 'hover:bg-slate-50 hover:text-slate-900'
                  }`
                }
              >
                {m.icon}
                <span>{m.label}</span>
              </NavLink>
            ))}
          </nav>
        </aside>

        <main className="flex-1">
          <Outlet />
        </main>
      </div>
    </div>
  );
};
