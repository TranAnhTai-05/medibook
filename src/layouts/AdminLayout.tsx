import { useState } from 'react';
import { Outlet, NavLink, useNavigate, useLocation } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import {
  LayoutDashboard, CalendarCheck, UserSquare2, Building2, Stethoscope,
  FileText, MessageSquare, Sliders, Settings, LogOut, ChevronLeft, ChevronRight,
  Bell, Search, Globe, Shield, User, ExternalLink
} from 'lucide-react';
import { Button } from '../components/ui/Button';

export default function AdminLayout() {
  const { user, logout } = useAuth();
  const navigate = useNavigate();
  const location = useLocation();
  const [collapsed, setCollapsed] = useState(false);
  const [showNotifications, setShowNotifications] = useState(false);

  const role = user?.role || 'SUPER_ADMIN';

  // Navigation items filtered by role
  const navItems = [
    {
      label: 'Tổng quan',
      path: '/admin',
      icon: LayoutDashboard,
      roles: ['SUPER_ADMIN', 'FACILITY_ADMIN', 'EDITOR'],
    },
    {
      label: 'Lịch khám',
      path: '/admin/lich-kham',
      icon: CalendarCheck,
      roles: ['SUPER_ADMIN', 'FACILITY_ADMIN'],
    },
    {
      label: 'Bác sĩ',
      path: '/admin/bac-si',
      icon: UserSquare2,
      roles: ['SUPER_ADMIN', 'FACILITY_ADMIN'],
    },
    {
      label: 'Cơ sở y tế',
      path: '/admin/co-so-y-te',
      icon: Building2,
      roles: ['SUPER_ADMIN'],
    },
    {
      label: 'Chuyên khoa',
      path: '/admin/chuyen-khoa',
      icon: Stethoscope,
      roles: ['SUPER_ADMIN'],
    },
    {
      label: 'Tin Y tế / CMS',
      path: '/admin/tin-tuc',
      icon: FileText,
      roles: ['SUPER_ADMIN', 'EDITOR'],
    },
    {
      label: 'Đánh giá & Phản hồi',
      path: '/admin/danh-gia',
      icon: MessageSquare,
      roles: ['SUPER_ADMIN', 'FACILITY_ADMIN'],
    },
    {
      label: 'Tài khoản & Phân quyền',
      path: '/admin/tai-khoan',
      icon: Shield,
      roles: ['SUPER_ADMIN'],
    },
    {
      label: 'Cấu hình Trang chủ',
      path: '/admin/trang-chu',
      icon: Sliders,
      roles: ['SUPER_ADMIN'],
    },
    {
      label: 'Cài đặt hệ thống',
      path: '/admin/cai-dat',
      icon: Settings,
      roles: ['SUPER_ADMIN', 'FACILITY_ADMIN'],
    },
  ];

  const allowedItems = navItems.filter(item => item.roles.includes(role));

  const roleLabel = {
    SUPER_ADMIN: 'Quản trị viên cấp cao',
    FACILITY_ADMIN: 'Quản lý CSYT',
    EDITOR: 'Biên tập viên y khoa',
    DOCTOR: 'Bác sĩ',
    PATIENT: 'Người bệnh'
  }[role];

  return (
    <div className="min-h-screen bg-[#F5F8FC] flex text-gray-800">
      {/* Sidebar */}
      <aside
        className={`bg-white border-r border-gray-200 transition-[width] duration-300 flex flex-col fixed inset-y-0 left-0 z-30 ${
          collapsed ? 'w-20' : 'w-64'
        }`}
      >
        {/* Logo */}
        <div className="h-16 flex items-center justify-between px-5 border-b border-gray-100">
          {!collapsed && (
            <div className="flex items-center gap-2.5">
              <div className="w-8 h-8 rounded-lg bg-primary flex items-center justify-center text-white font-bold text-lg">
                M
              </div>
              <div>
                <span className="font-bold text-lg tracking-tight text-gray-900 block leading-tight">
                  Medi<span className="text-primary">Book</span>
                </span>
                <span className="text-[10px] uppercase font-semibold text-gray-400 tracking-wider">
                  Admin Portal
                </span>
              </div>
            </div>
          )}
          {collapsed && (
            <div className="w-8 h-8 mx-auto rounded-lg bg-primary flex items-center justify-center text-white font-bold text-lg">
              M
            </div>
          )}
          <button
            onClick={() => setCollapsed(!collapsed)}
            className="p-1.5 rounded-lg text-gray-400 hover:text-gray-600 hover:bg-gray-100 hidden sm:block"
          >
            {collapsed ? <ChevronRight className="w-4 h-4" /> : <ChevronLeft className="w-4 h-4" />}
          </button>
        </div>

        {/* Role Badge */}
        {!collapsed && (
          <div className="px-4 py-3 m-3 bg-blue-50/70 border border-blue-100 rounded-xl">
            <div className="flex items-center gap-2 text-xs font-semibold text-primary">
              <Shield className="w-3.5 h-3.5" />
              <span>{roleLabel}</span>
            </div>
            <div className="text-[11px] text-gray-500 truncate mt-0.5">{user?.name || 'Administrator'}</div>
          </div>
        )}

        {/* Navigation */}
        <nav className="flex-1 px-3 py-4 space-y-1 overflow-y-auto">
          {allowedItems.map((item) => {
            const Icon = item.icon;
            const isActive = location.pathname === item.path ||
              (item.path !== '/admin' && location.pathname.startsWith(item.path));

            return (
              <NavLink
                key={item.path}
                to={item.path}
                className={`flex items-center gap-3 px-3.5 py-2.5 rounded-xl text-sm font-medium transition-colors ${
                  isActive
                    ? 'bg-primary text-white shadow-sm shadow-primary/20'
                    : 'text-gray-600 hover:text-gray-900 hover:bg-gray-100'
                }`}
                title={collapsed ? item.label : undefined}
              >
                <Icon className="w-5 h-5 flex-shrink-0" />
                {!collapsed && <span>{item.label}</span>}
              </NavLink>
            );
          })}
        </nav>

        {/* Sidebar Footer */}
        <div className="p-3 border-t border-gray-100 space-y-1">
          <button
            onClick={() => window.open('/', '_blank')}
            className="w-full flex items-center gap-3 px-3 py-2 text-sm text-gray-600 hover:text-primary hover:bg-gray-50 rounded-lg transition-colors"
          >
            <Globe className="w-4 h-4 flex-shrink-0" />
            {!collapsed && <span>Xem trang chủ</span>}
            {!collapsed && <ExternalLink className="w-3 h-3 ml-auto text-gray-400" />}
          </button>

          <button
            onClick={() => {
              logout();
              navigate('/dang-nhap');
            }}
            className="w-full flex items-center gap-3 px-3 py-2 text-sm text-red-600 hover:bg-red-50 rounded-lg transition-colors"
          >
            <LogOut className="w-4 h-4 flex-shrink-0" />
            {!collapsed && <span>Đăng xuất</span>}
          </button>
        </div>
      </aside>

      {/* Main Content Area */}
      <div className={`flex-1 flex flex-col min-h-screen transition-[padding] duration-300 ${collapsed ? 'pl-20' : 'pl-64'}`}>
        {/* Top Header */}
        <header className="h-16 bg-white border-b border-gray-200 sticky top-0 z-20 px-6 flex items-center justify-between">
          <div className="flex items-center gap-3">
            <span className="text-xs text-gray-400">Trang quản trị</span>
            <span className="text-xs text-gray-300">/</span>
            <span className="text-sm font-semibold text-gray-900">
              {navItems.find(n => n.path === location.pathname)?.label || 'Quản lý'}
            </span>
          </div>

          <div className="flex items-center gap-4">
            {/* Quick search */}
            <div className="relative hidden md:block w-64">
              <Search className="w-4 h-4 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
              <input
                type="text"
                placeholder="Tìm bệnh nhân, bác sĩ..."
                className="w-full pl-9 pr-3 py-1.5 text-xs bg-gray-50 border border-gray-200 rounded-lg focus:outline-none focus:ring-1 focus:ring-primary"
              />
            </div>

            {/* Notification */}
            <div className="relative">
              <button
                onClick={() => setShowNotifications(!showNotifications)}
                className="p-2 rounded-lg text-gray-500 hover:bg-gray-100 relative"
              >
                <Bell className="w-5 h-5" />
                <span className="absolute top-1.5 right-1.5 w-2 h-2 rounded-full bg-red-500"></span>
              </button>

              {showNotifications && (
                <div className="absolute right-0 mt-2 w-80 bg-white rounded-xl shadow-lg border border-gray-100 p-4 z-50 animate-in fade-in">
                  <div className="flex items-center justify-between mb-3">
                    <h4 className="font-semibold text-xs text-gray-900 uppercase">Thông báo mới</h4>
                    <span className="text-[11px] text-primary cursor-pointer">Đã đọc tất cả</span>
                  </div>
                  <div className="space-y-2.5 text-xs">
                    <div className="p-2.5 rounded-lg bg-blue-50/60 border border-blue-100">
                      <p className="font-semibold text-gray-900">Lịch khám mới #MB-8291</p>
                      <p className="text-gray-500 text-[11px]">Bệnh nhân Nguyễn Minh Khang vừa đặt khám BS. Phan Thanh Bình</p>
                    </div>
                    <div className="p-2.5 rounded-lg bg-gray-50 border border-gray-100">
                      <p className="font-semibold text-gray-900">Đánh giá 5 sao mới</p>
                      <p className="text-gray-500 text-[11px]">Bệnh nhân đã để lại phản hồi tốt tại BV Đại học Y Dược</p>
                    </div>
                  </div>
                </div>
              )}
            </div>

            {/* User Profile */}
            <div className="flex items-center gap-3 pl-2 border-l border-gray-200">
              <div className="w-8 h-8 rounded-full bg-primary/10 text-primary font-bold flex items-center justify-center text-xs">
                {user?.name?.charAt(0) || 'A'}
              </div>
              <div className="hidden sm:block text-left">
                <div className="text-xs font-semibold text-gray-900 leading-tight">{user?.name || 'Admin'}</div>
                <div className="text-[10px] text-gray-500">{user?.role}</div>
              </div>
            </div>
          </div>
        </header>

        {/* Content Outlet */}
        <main className="flex-1 p-6 max-w-7xl w-full mx-auto">
          <Outlet />
        </main>
      </div>
    </div>
  );
}
