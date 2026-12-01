import React, { useState, useRef, useEffect } from 'react';
import { Link, useNavigate, useLocation } from 'react-router-dom';
import {
  Stethoscope,
  Building2,
  Syringe,
  Phone,
  ChevronDown,
  Menu,
  X,
  Smartphone,
  Calendar,
  LogOut,
  LayoutDashboard,
  Bot,
  MessageSquare,
  Newspaper,
  QrCode,
  Bell
} from 'lucide-react';
import { QRCodeSVG } from 'qrcode.react';
import { useAuth } from '../../context/AuthContext';
import { Button } from '../ui/Button';

import { NotificationBell } from './NotificationBell';
import { Avatar } from '../ui/Avatar';

export const Header: React.FC = () => {
  const { user, isAuthenticated, logout } = useAuth();
  const [isMegaOpen, setIsMegaOpen] = useState(false);
  const [isAppQrOpen, setIsAppQrOpen] = useState(false);
  const [isUserMenuOpen, setIsUserMenuOpen] = useState(false);
  const [isMobileMenuOpen, setIsMobileMenuOpen] = useState(false);
  const [mobileAccordion, setMobileAccordion] = useState(false);
  const megaRef = useRef<HTMLDivElement>(null);
  const userMenuRef = useRef<HTMLDivElement>(null);
  const qrRef = useRef<HTMLDivElement>(null);
  const navigate = useNavigate();
  const location = useLocation();

  // Close menus on route change
  useEffect(() => {
    setIsMegaOpen(false);
    setIsAppQrOpen(false);
    setIsUserMenuOpen(false);
    setIsMobileMenuOpen(false);
  }, [location.pathname]);

  // Click outside listener
  useEffect(() => {
    const handleClickOutside = (e: MouseEvent) => {
      if (megaRef.current && !megaRef.current.contains(e.target as Node)) {
        setIsMegaOpen(false);
      }
      if (userMenuRef.current && !userMenuRef.current.contains(e.target as Node)) {
        setIsUserMenuOpen(false);
      }
      if (qrRef.current && !qrRef.current.contains(e.target as Node)) {
        setIsAppQrOpen(false);
      }
    };
    document.addEventListener('mousedown', handleClickOutside);
    return () => document.removeEventListener('mousedown', handleClickOutside);
  }, []);

  const bookingOptions = [
    {
      to: '/dat-kham/bac-si',
      title: 'Đặt khám Bác sĩ',
      desc: 'Đặt lịch khám không chờ đợi với chuyên gia giỏi',
      icon: <Stethoscope className="w-5 h-5 text-[#1A73E8]" />,
      bg: 'bg-blue-50'
    },
    {
      to: '/dat-kham/benh-vien',
      title: 'Đặt khám Bệnh viện',
      desc: 'Đặt khám, thanh toán trước, lấy số thứ tự ưu tiên',
      icon: <Building2 className="w-5 h-5 text-emerald-600" />,
      bg: 'bg-emerald-50'
    },
    {
      to: '/dat-kham/phong-kham',
      title: 'Đặt khám Phòng khám',
      desc: 'Đa dạng chuyên khoa, chi phí hợp lý và dịch vụ nhanh',
      icon: <Building2 className="w-5 h-5 text-indigo-600" />,
      bg: 'bg-indigo-50'
    },
    {
      to: '/dat-kham/tiem-chung',
      title: 'Đặt lịch Tiêm chủng',
      desc: 'Trung tâm vắc xin uy tín, đầy đủ chủng loại',
      icon: <Syringe className="w-5 h-5 text-amber-600" />,
      bg: 'bg-amber-50'
    }
  ];

  return (
    <header className="sticky top-0 z-40 bg-white border-b border-slate-100 shadow-xs transition-shadow">
      <div className="max-w-[1240px] mx-auto px-4 sm:px-6 h-[72px] flex items-center justify-between gap-4">
        {/* Brand Zone */}
        <div className="flex items-center gap-8">
          <Link to="/" className="flex items-center gap-2.5 group">
            <div className="w-10 h-10 rounded-xl bg-[#1A73E8] flex items-center justify-center text-white shadow-md shadow-blue-500/20 group-hover:bg-[#1557B0] transition-colors">
              <svg viewBox="0 0 24 24" fill="none" className="w-6 h-6 stroke-current stroke-[2.5]">
                <path d="M12 4v16m-8-8h16" strokeLinecap="round" strokeLinejoin="round" />
              </svg>
            </div>
            <div className="flex flex-col">
              <span className="text-2xl font-extrabold tracking-tight text-[#1A73E8]">
                Medi<span className="text-slate-800">Book</span>
              </span>
              <span className="text-[10px] font-medium text-slate-400 -mt-1 tracking-wider uppercase">
                Y tế thông minh
              </span>
            </div>
          </Link>

          {/* Desktop Navigation Links */}
          <nav className="hidden lg:flex items-center gap-6 text-[15px] font-medium text-slate-700">
            {/* Mega Dropdown: Đặt khám */}
            <div className="relative" ref={megaRef}>
              <button
                type="button"
                onClick={() => setIsMegaOpen(!isMegaOpen)}
                className={`flex items-center gap-1.5 py-2 hover:text-[#1A73E8] transition-colors cursor-pointer ${
                  isMegaOpen ? 'text-[#1A73E8]' : ''
                }`}
              >
                <span>Đặt khám</span>
                <ChevronDown className={`w-4 h-4 transition-transform duration-200 ${isMegaOpen ? 'rotate-180' : ''}`} />
              </button>

              {isMegaOpen && (
                <div className="absolute top-full left-0 w-[420px] bg-white rounded-2xl shadow-xl border border-slate-100 p-3 mt-2 animate-in fade-in slide-in-from-top-2 duration-150 z-50">
                  <div className="grid grid-cols-1 gap-1">
                    {bookingOptions.map((opt) => (
                      <Link
                        key={opt.to}
                        to={opt.to}
                        onClick={() => setIsMegaOpen(false)}
                        className="flex items-start gap-3.5 p-3 rounded-xl hover:bg-slate-50 transition-colors group"
                      >
                        <div className={`p-2.5 rounded-xl ${opt.bg} shrink-0 group-hover:scale-105 transition-transform`}>
                          {opt.icon}
                        </div>
                        <div>
                          <p className="text-sm font-semibold text-slate-800 group-hover:text-[#1A73E8] transition-colors">
                            {opt.title}
                          </p>
                          <p className="text-xs text-slate-500 mt-0.5 leading-relaxed">{opt.desc}</p>
                        </div>
                      </Link>
                    ))}
                  </div>

                  <div className="mt-2 pt-3 border-t border-slate-100 px-3 flex items-center justify-between text-xs text-slate-500">
                    <span>Bạn cần hỗ trợ đặt lịch?</span>
                    <a href="tel:19002805" className="font-bold text-[#1A73E8] hover:underline flex items-center gap-1">
                      <Phone className="w-3.5 h-3.5" /> 1900 2805
                    </a>
                  </div>
                </div>
              )}
            </div>

            <Link to="/tu-van-truc-tuyen" className="flex items-center gap-1 hover:text-[#1A73E8] transition-colors">
              <MessageSquare className="w-4 h-4 text-emerald-600" />
              <span>Tư vấn trực tuyến</span>
            </Link>

            <Link to="/tin-tuc" className="flex items-center gap-1 hover:text-[#1A73E8] transition-colors">
              <Newspaper className="w-4 h-4 text-blue-600" />
              <span>Tin Y tế</span>
            </Link>

            <Link to="/tro-ly-y-khoa" className="flex items-center gap-1 hover:text-[#1A73E8] transition-colors">
              <Bot className="w-4 h-4 text-purple-600" />
              <span>Trợ lý y khoa</span>
            </Link>
          </nav>
        </div>

        {/* Right Zone: App Download QR & Auth */}
        <div className="flex items-center gap-3">
          {/* App download popover */}
          <div className="relative hidden sm:block" ref={qrRef}>
            <button
              onClick={() => setIsAppQrOpen(!isAppQrOpen)}
              className="flex items-center gap-1.5 px-3.5 py-2 text-xs font-semibold text-slate-700 bg-slate-100 hover:bg-slate-200 rounded-full transition-colors cursor-pointer"
            >
              <Smartphone className="w-4 h-4 text-[#1A73E8]" />
              <span>Tải ứng dụng</span>
            </button>

            {isAppQrOpen && (
              <div className="absolute right-0 top-full mt-2 w-64 bg-white p-4 rounded-2xl shadow-xl border border-slate-100 text-center animate-in fade-in duration-150 z-50">
                <p className="text-xs font-semibold text-slate-800 mb-2">Quét mã để tải MediBook</p>
                <div className="p-3 bg-slate-50 rounded-xl inline-block border border-slate-100">
                  <QRCodeSVG value="https://medibook.vn/download-app" size={120} />
                </div>
                <p className="text-[11px] text-slate-500 mt-2">Hỗ trợ iOS và Android</p>
              </div>
            )}
          </div>

          {/* Real-time Notification Bell */}
          {isAuthenticated && <NotificationBell />}

          {/* Quick Doctor Portal Entry */}
          {isAuthenticated && user?.role === 'DOCTOR' && (
            <Link
              to="/bac-si-portal"
              className="flex items-center gap-1.5 px-3 py-1.5 bg-emerald-600 hover:bg-emerald-700 text-white text-xs font-bold rounded-full shadow-xs transition-colors shrink-0"
              title="Đi tới Khu vực Bác sĩ"
            >
              <Stethoscope className="w-3.5 h-3.5" />
              <span className="hidden sm:inline">Khu vực Bác sĩ</span>
            </Link>
          )}

          {/* Quick Admin Portal Entry */}
          {isAuthenticated && (user?.role === 'SUPER_ADMIN' || user?.role === 'FACILITY_ADMIN') && (
            <Link
              to="/admin"
              className="flex items-center gap-1.5 px-3 py-1.5 bg-indigo-600 hover:bg-indigo-700 text-white text-xs font-bold rounded-full shadow-xs transition-colors shrink-0"
              title="Đi tới Trang Quản trị"
            >
              <LayoutDashboard className="w-3.5 h-3.5" />
              <span className="hidden sm:inline">Trang Quản trị</span>
            </Link>
          )}

          {/* User Auth state */}
          {isAuthenticated && user ? (
            <div className="relative" ref={userMenuRef}>
              <button
                onClick={() => setIsUserMenuOpen(!isUserMenuOpen)}
                className="flex items-center gap-2 p-1 pl-2 pr-3 bg-slate-50 hover:bg-slate-100 border border-slate-200/80 rounded-full transition-colors cursor-pointer"
              >
                <Avatar
                  src={user.avatar}
                  name={user.name}
                  size={28}
                  className="ring-1 ring-blue-500/20"
                />
                <span className="text-xs font-semibold text-slate-800 max-w-[110px] truncate">
                  {user.name}
                </span>
                <ChevronDown className="w-3.5 h-3.5 text-slate-400" />
              </button>

              {isUserMenuOpen && (
                <div className="absolute right-0 top-full mt-2 w-56 bg-white rounded-2xl shadow-xl border border-slate-100 py-2 animate-in fade-in duration-150 z-50">
                  <div className="px-4 py-2 border-b border-slate-100">
                    <p className="text-xs font-bold text-slate-900 truncate">{user.name}</p>
                    <p className="text-[11px] text-slate-500 truncate">{user.email}</p>
                    <span className="inline-block mt-1 text-[10px] font-semibold uppercase px-2 py-0.5 rounded bg-blue-50 text-[#1A73E8]">
                      {user.role}
                    </span>
                  </div>

                  <div className="py-1 text-xs">
                    <Link
                      to="/thong-bao"
                      onClick={() => setIsUserMenuOpen(false)}
                      className="flex items-center gap-2.5 px-4 py-2 text-slate-700 hover:bg-slate-50"
                    >
                      <Bell className="w-4 h-4 text-slate-400" />
                      <span>Thông báo của tôi</span>
                    </Link>
                    <Link
                      to="/tai-khoan"
                      onClick={() => setIsUserMenuOpen(false)}
                      className="flex items-center gap-2.5 px-4 py-2 text-slate-700 hover:bg-slate-50"
                    >
                      <Calendar className="w-4 h-4 text-slate-400" />
                      <span>Tổng quan & Hồ sơ</span>
                    </Link>
                    <Link
                      to="/tai-khoan/lich-kham"
                      onClick={() => setIsUserMenuOpen(false)}
                      className="flex items-center gap-2.5 px-4 py-2 text-slate-700 hover:bg-slate-50"
                    >
                      <Calendar className="w-4 h-4 text-slate-400" />
                      <span>Lịch khám của tôi</span>
                    </Link>

                    {/* Doctor Portal shortcut */}
                    {(user.role === 'DOCTOR' || user.role === 'SUPER_ADMIN') && (
                      <Link
                        to="/bac-si-portal"
                        onClick={() => setIsUserMenuOpen(false)}
                        className="flex items-center gap-2.5 px-4 py-2 text-[#1A73E8] hover:bg-blue-50 font-medium"
                      >
                        <Stethoscope className="w-4 h-4" />
                        <span>Khu vực Bác sĩ</span>
                      </Link>
                    )}

                    {/* Admin portal link */}
                    {(user.role === 'SUPER_ADMIN' || user.role === 'FACILITY_ADMIN' || user.role === 'EDITOR') && (
                      <Link
                        to="/admin"
                        onClick={() => setIsUserMenuOpen(false)}
                        className="flex items-center gap-2.5 px-4 py-2 text-indigo-600 hover:bg-indigo-50 font-medium"
                      >
                        <LayoutDashboard className="w-4 h-4" />
                        <span>Trang Quản trị (Admin)</span>
                      </Link>
                    )}

                    <div className="border-t border-slate-100 my-1" />

                    <button
                      onClick={() => {
                        logout();
                        setIsUserMenuOpen(false);
                      }}
                      className="flex items-center gap-2.5 w-full text-left px-4 py-2 text-rose-600 hover:bg-rose-50 cursor-pointer"
                    >
                      <LogOut className="w-4 h-4" />
                      <span>Đăng xuất</span>
                    </button>
                  </div>
                </div>
              )}
            </div>
          ) : (
            <Button
              size="sm"
              variant="primary"
              onClick={() => navigate('/dang-nhap')}
            >
              Đăng nhập
            </Button>
          )}

          {/* Mobile hamburger button */}
          <button
            onClick={() => setIsMobileMenuOpen(!isMobileMenuOpen)}
            className="lg:hidden p-2 rounded-xl text-slate-600 hover:bg-slate-100"
            aria-label="Menu"
          >
            {isMobileMenuOpen ? <X className="w-6 h-6" /> : <Menu className="w-6 h-6" />}
          </button>
        </div>
      </div>

      {/* Mobile Drawer Accordion */}
      {isMobileMenuOpen && (
        <div className="lg:hidden border-t border-slate-100 bg-white px-4 py-4 space-y-3 animate-in slide-in-from-top-2 duration-150">
          <div>
            <button
              onClick={() => setMobileAccordion(!mobileAccordion)}
              className="flex items-center justify-between w-full py-2 text-sm font-bold text-slate-800"
            >
              <span>Đặt khám trực tuyến</span>
              <ChevronDown className={`w-4 h-4 transition-transform ${mobileAccordion ? 'rotate-180' : ''}`} />
            </button>
            {mobileAccordion && (
              <div className="pl-4 py-2 space-y-2 text-xs">
                {bookingOptions.map((opt) => (
                  <Link
                    key={opt.to}
                    to={opt.to}
                    onClick={() => setIsMobileMenuOpen(false)}
                    className="block py-1.5 text-slate-600 hover:text-[#1A73E8]"
                  >
                    {opt.title}
                  </Link>
                ))}
              </div>
            )}
          </div>

          <Link
            to="/tu-van-truc-tuyen"
            onClick={() => setIsMobileMenuOpen(false)}
            className="flex items-center gap-2 py-2 text-sm font-semibold text-slate-800"
          >
            <MessageSquare className="w-4 h-4 text-emerald-600" />
            <span>Tư vấn trực tuyến</span>
          </Link>

          <Link
            to="/tin-tuc"
            onClick={() => setIsMobileMenuOpen(false)}
            className="flex items-center gap-2 py-2 text-sm font-semibold text-slate-800"
          >
            <Newspaper className="w-4 h-4 text-blue-600" />
            <span>Tin Y tế</span>
          </Link>

          <Link
            to="/tro-ly-y-khoa"
            onClick={() => setIsMobileMenuOpen(false)}
            className="flex items-center gap-2 py-2 text-sm font-semibold text-slate-800"
          >
            <Bot className="w-4 h-4 text-purple-600" />
            <span>Trợ lý y khoa AI</span>
          </Link>

          {user && (user.role === 'DOCTOR' || user.role === 'SUPER_ADMIN') && (
            <Link
              to="/bac-si-portal"
              onClick={() => setIsMobileMenuOpen(false)}
              className="flex items-center gap-2 py-2 text-sm font-semibold text-emerald-600"
            >
              <Stethoscope className="w-4 h-4" />
              <span>Khu vực Bác sĩ</span>
            </Link>
          )}

          {user && (user.role === 'SUPER_ADMIN' || user.role === 'FACILITY_ADMIN' || user.role === 'EDITOR') && (
            <Link
              to="/admin"
              onClick={() => setIsMobileMenuOpen(false)}
              className="flex items-center gap-2 py-2 text-sm font-semibold text-indigo-600"
            >
              <LayoutDashboard className="w-4 h-4" />
              <span>Trang quản trị (Admin)</span>
            </Link>
          )}

          <div className="pt-3 border-t border-slate-100 flex items-center justify-between text-xs text-slate-500">
            <span>Tổng đài hỗ trợ 24/7</span>
            <a href="tel:19002805" className="font-bold text-[#1A73E8]">1900 2805</a>
          </div>
        </div>
      )}
    </header>
  );
};
