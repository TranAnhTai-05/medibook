import React, { useState, useEffect } from 'react';
import { useNavigate, useLocation, Link } from 'react-router-dom';
import { Mail, Lock, AlertCircle, CheckCircle2 } from 'lucide-react';
import { useAuth } from '../context/AuthContext';
import { useToast } from '../context/ToastContext';
import { Button } from '../components/ui/Button';

export const LoginPage: React.FC = () => {
  const navigate = useNavigate();
  const location = useLocation();
  const { login, loginWithGoogle, sendResetPassword, lockedError, isAuthenticated, user, isLoading: isAuthLoading } = useAuth();
  const { showToast } = useToast();

  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [isLoading, setIsLoading] = useState(false);
  const [isGoogleLoading, setIsGoogleLoading] = useState(false);

  // Password reset modal state
  const [showForgotModal, setShowForgotModal] = useState(false);
  const [resetEmail, setResetEmail] = useState('');
  const [isResetSent, setIsResetSent] = useState(false);

  const from = (location.state as any)?.from?.pathname;

  // Auto redirect if already authenticated
  useEffect(() => {
    if (!isAuthLoading && isAuthenticated && user) {
      if (user.role === 'DOCTOR') {
        navigate('/bac-si-portal', { replace: true });
      } else if (user.role === 'SUPER_ADMIN' || user.role === 'FACILITY_ADMIN' || user.role === 'EDITOR') {
        navigate('/admin', { replace: true });
      } else if (from && from !== '/dang-nhap' && from !== '/login') {
        navigate(from, { replace: true });
      } else {
        navigate('/tai-khoan', { replace: true });
      }
    }
  }, [isAuthLoading, isAuthenticated, user, navigate, from]);

  const handleEmailSubmit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!email || !password) {
      showToast('Vui lòng nhập đầy đủ email và mật khẩu', 'warning');
      return;
    }

    setIsLoading(true);
    const res = await login(email, password);
    setIsLoading(false);

    if (res.success) {
      showToast('Đăng nhập thành công!', 'success');
      const role = res.user?.role || user?.role;
      const cleanEmail = email.trim().toLowerCase();
      if (role === 'DOCTOR' || cleanEmail === 'bacsi@medibook.vn' || cleanEmail.includes('bacsi') || cleanEmail.includes('doctor')) {
        navigate('/bac-si-portal', { replace: true });
      } else if (role === 'SUPER_ADMIN' || role === 'FACILITY_ADMIN' || role === 'EDITOR' || cleanEmail.includes('admin') || cleanEmail.includes('editor') || cleanEmail.includes('bientap')) {
        navigate('/admin', { replace: true });
      } else if (from && from !== '/dang-nhap' && from !== '/login') {
        navigate(from, { replace: true });
      } else {
        navigate('/tai-khoan', { replace: true });
      }
    } else {
      showToast(res.message || 'Đăng nhập thất bại', 'error');
    }
  };

  const handleGoogleSubmit = async () => {
    setIsGoogleLoading(true);
    const res = await loginWithGoogle();
    setIsGoogleLoading(false);

    if (res.success) {
      showToast('Đăng nhập bằng Google thành công!', 'success');
      if (from) {
        navigate(from, { replace: true });
      } else {
        navigate('/admin');
      }
    } else {
      showToast(res.message || 'Không thể đăng nhập bằng Google', 'error');
    }
  };

  const handleSendReset = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!resetEmail) {
      showToast('Vui lòng nhập email của bạn', 'warning');
      return;
    }
    const res = await sendResetPassword(resetEmail);
    if (res.success) {
      setIsResetSent(true);
      showToast('Đã gửi email khôi phục mật khẩu!', 'success');
    } else {
      showToast(res.message || 'Lỗi gửi email khôi phục', 'error');
    }
  };

  if (isAuthLoading || (isAuthenticated && user)) {
    return (
      <div className="max-w-md mx-auto px-4 py-24 text-center space-y-4">
        <div className="w-10 h-10 border-3 border-primary border-t-transparent rounded-full animate-spin mx-auto" />
        <h2 className="text-base font-bold text-slate-800">
          {user?.role === 'DOCTOR'
            ? 'Đang chuyển vào khu vực Bác sĩ...'
            : user?.role === 'SUPER_ADMIN' || user?.role === 'FACILITY_ADMIN'
            ? 'Đang chuyển vào trang Quản trị...'
            : 'Đang chuyển hướng tài khoản...'}
        </h2>
        <p className="text-xs text-slate-500">Vui lòng chờ trong giây lát...</p>
      </div>
    );
  }

  return (
    <div className="max-w-md mx-auto px-4 py-12 space-y-8">
      <div className="text-center space-y-2">
        <div className="w-12 h-12 rounded-2xl bg-primary text-white flex items-center justify-center mx-auto shadow-md">
          <svg viewBox="0 0 24 24" fill="none" className="w-7 h-7 stroke-current stroke-[2.5]">
            <path d="M12 4v16m-8-8h16" strokeLinecap="round" strokeLinejoin="round" />
          </svg>
        </div>
        <h1 className="text-2xl font-extrabold text-slate-900 tracking-tight">Đăng nhập MediBook</h1>
        <p className="text-xs text-slate-500">
          Nền tảng quản lý lịch khám, kết quả xét nghiệm và hồ sơ sức khỏe trực tuyến
        </p>
      </div>

      {lockedError && (
        <div className="p-4 bg-red-50 border border-red-200 rounded-2xl flex items-start gap-3 text-red-800 text-xs">
          <AlertCircle className="w-5 h-5 text-red-600 shrink-0 mt-0.5" />
          <div>
            <div className="font-bold">Tài khoản đã bị khóa</div>
            <div className="text-red-700 mt-0.5">{lockedError}</div>
          </div>
        </div>
      )}

      {/* Main Login Card */}
      <div className="bg-white rounded-3xl p-6 sm:p-8 border border-slate-200/80 shadow-md space-y-6">
        {/* Google Sign In */}
        <button
          type="button"
          onClick={handleGoogleSubmit}
          disabled={isGoogleLoading || isLoading}
          className="w-full flex items-center justify-center gap-3 py-2.5 px-4 bg-white hover:bg-slate-50 text-slate-700 text-xs font-bold border border-slate-300 rounded-xl shadow-xs transition-colors cursor-pointer"
        >
          <svg className="w-4 h-4" viewBox="0 0 24 24">
            <path
              fill="#4285F4"
              d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z"
            />
            <path
              fill="#34A853"
              d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z"
            />
            <path
              fill="#FBBC05"
              d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.06H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.94l2.85-2.22.81-.63z"
            />
            <path
              fill="#EA4335"
              d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.06l3.66 2.84c.87-2.6 3.3-4.52 6.16-4.52z"
            />
          </svg>
          {isGoogleLoading ? 'Đang kết nối Google...' : 'Đăng nhập với Google'}
        </button>

        <div className="flex items-center gap-3 text-xs text-slate-400">
          <div className="flex-1 h-px bg-slate-200" />
          <span>Hoặc đăng nhập bằng Email</span>
          <div className="flex-1 h-px bg-slate-200" />
        </div>

        {/* Email & Password Form */}
        <form onSubmit={handleEmailSubmit} className="space-y-4 text-xs">
          <div>
            <label className="block font-bold text-slate-700 mb-1.5">Email tài khoản</label>
            <div className="flex items-center bg-slate-50 border border-slate-200 rounded-xl px-3 py-2.5">
              <Mail className="w-4 h-4 text-slate-400 mr-2 shrink-0" />
              <input
                type="email"
                required
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                placeholder="tenban@example.com"
                className="w-full bg-transparent text-slate-900 focus:outline-none"
              />
            </div>
          </div>

          <div>
            <div className="flex justify-between items-center mb-1.5">
              <label className="font-bold text-slate-700">Mật khẩu</label>
              <button
                type="button"
                onClick={() => {
                  setResetEmail(email);
                  setIsResetSent(false);
                  setShowForgotModal(true);
                }}
                className="text-primary hover:underline font-semibold cursor-pointer"
              >
                Quên mật khẩu?
              </button>
            </div>
            <div className="flex items-center bg-slate-50 border border-slate-200 rounded-xl px-3 py-2.5">
              <Lock className="w-4 h-4 text-slate-400 mr-2 shrink-0" />
              <input
                type="password"
                required
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                placeholder="Tối thiểu 6 ký tự"
                className="w-full bg-transparent text-slate-900 focus:outline-none"
              />
            </div>
          </div>

          <Button type="submit" size="md" variant="primary" className="w-full" isLoading={isLoading}>
            Đăng nhập
          </Button>
        </form>

        <div className="text-center text-xs text-slate-500 pt-2 border-t border-slate-100">
          Chưa có tài khoản người bệnh?{' '}
          <Link to="/dang-ky" className="font-bold text-primary hover:underline">
            Đăng ký ngay
          </Link>
        </div>

        {/* Quick Credentials Helper */}
        <div className="pt-2 border-t border-dashed border-slate-200">
          <p className="text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2 text-center">
            Chọn nhanh tài khoản thử nghiệm
          </p>
          <div className="grid grid-cols-2 gap-2 text-[11px]">
            <button
              type="button"
              onClick={() => {
                setEmail('admin@medibook.vn');
                setPassword('Admin@123456');
              }}
              className="p-2 bg-slate-50 hover:bg-blue-50 border border-slate-200 hover:border-blue-300 rounded-xl text-left transition-colors cursor-pointer"
            >
              <div className="font-bold text-slate-800">Super Admin</div>
              <div className="text-[10px] text-slate-500 truncate">admin@medibook.vn</div>
            </button>

            <button
              type="button"
              onClick={() => {
                setEmail('editor@medibook.vn');
                setPassword('Editor@123456');
              }}
              className="p-2 bg-slate-50 hover:bg-blue-50 border border-slate-200 hover:border-blue-300 rounded-xl text-left transition-colors cursor-pointer"
            >
              <div className="font-bold text-slate-800">Biên tập viên</div>
              <div className="text-[10px] text-slate-500 truncate">editor@medibook.vn</div>
            </button>

            <button
              type="button"
              onClick={() => {
                setEmail('bacsi@medibook.vn');
                setPassword('Bacsi@123456');
              }}
              className="p-2 bg-slate-50 hover:bg-emerald-50 border border-slate-200 hover:border-emerald-300 rounded-xl text-left transition-colors cursor-pointer"
            >
              <div className="font-bold text-emerald-800">Bác sĩ thật</div>
              <div className="text-[10px] text-slate-500 truncate">bacsi@medibook.vn</div>
            </button>

            <button
              type="button"
              onClick={() => {
                setEmail('benhnhan@demo.vn');
                setPassword('123456');
              }}
              className="p-2 bg-slate-50 hover:bg-purple-50 border border-slate-200 hover:border-purple-300 rounded-xl text-left transition-colors cursor-pointer"
            >
              <div className="font-bold text-purple-800">Bệnh nhân mẫu</div>
              <div className="text-[10px] text-slate-500 truncate">benhnhan@demo.vn</div>
            </button>
          </div>
        </div>
      </div>

      {/* Forgot Password Modal */}
      {showForgotModal && (
        <div className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4">
          <div className="bg-white rounded-2xl max-w-sm w-full p-6 space-y-4 shadow-xl">
            <h3 className="font-bold text-gray-900 text-base">Đặt lại mật khẩu</h3>
            <p className="text-xs text-gray-500">
              Nhập địa chỉ email tài khoản của bạn để nhận liên kết khôi phục mật khẩu.
            </p>

            {isResetSent ? (
              <div className="p-3 bg-emerald-50 text-emerald-800 rounded-xl text-xs flex items-center gap-2">
                <CheckCircle2 className="w-4 h-4 text-emerald-600 shrink-0" />
                Đã gửi liên kết vào email của bạn. Vui lòng kiểm tra hộp thư đến hoặc mục thư rác.
              </div>
            ) : (
              <form onSubmit={handleSendReset} className="space-y-3 text-xs">
                <div>
                  <label className="font-semibold text-gray-700 block mb-1">Email đăng ký</label>
                  <input
                    type="email"
                    required
                    value={resetEmail}
                    onChange={(e) => setResetEmail(e.target.value)}
                    placeholder="email@example.com"
                    className="w-full px-3 py-2 border rounded-lg focus:outline-none focus:ring-1 focus:ring-primary"
                  />
                </div>
                <div className="flex justify-end gap-2 pt-2">
                  <Button
                    type="button"
                    variant="outline"
                    size="sm"
                    onClick={() => setShowForgotModal(false)}
                  >
                    Đóng
                  </Button>
                  <Button type="submit" size="sm">
                    Gửi liên kết
                  </Button>
                </div>
              </form>
            )}

            {isResetSent && (
              <div className="flex justify-end pt-2">
                <Button size="sm" onClick={() => setShowForgotModal(false)}>
                  Đã hiểu
                </Button>
              </div>
            )}
          </div>
        </div>
      )}
    </div>
  );
};
