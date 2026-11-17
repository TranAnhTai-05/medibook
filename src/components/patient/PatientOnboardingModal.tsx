import React, { useState, useEffect } from 'react';
import { Sparkles, User, Calendar, MapPin, Heart, ArrowRight, Check } from 'lucide-react';
import { collection, getDocs, doc, setDoc } from 'firebase/firestore';
import { db, auth } from '../../lib/firebase';
import { useAuth } from '../../context/AuthContext';
import { PatientProfileService } from '../../services/api';
import { useToast } from '../../context/ToastContext';
import { Button } from '../ui/Button';

const SPECIALTY_OPTIONS = [
  { id: 'tim-mach', name: 'Tim mạch', icon: '❤️' },
  { id: 'nhi-khoa', name: 'Nhi khoa', icon: '👶' },
  { id: 'da-lieu', name: 'Da liễu', icon: '✨' },
  { id: 'co-xuong-khop', name: 'Cơ xương khớp', icon: '🦴' },
  { id: 'tai-mui-hong', name: 'Tai Mũi Họng', icon: '👂' },
  { id: 'tieu-hoa', name: 'Tiêu hóa - Gan mật', icon: '🥗' },
  { id: 'san-phu-khoa', name: 'Sản - Phụ khoa', icon: '🌸' },
  { id: 'than-kinh', name: 'Thần kinh', icon: '🧠' },
  { id: 'mat', name: 'Mắt - Nhãn khoa', icon: '👁️' },
  { id: 'rang-ham-mat', name: 'Răng Hàm Mặt', icon: '🦷' }
];

export const PatientOnboardingModal: React.FC = () => {
  const { user, isAuthenticated } = useAuth();
  const { showToast } = useToast();

  const [isOpen, setIsOpen] = useState(false);
  const [step, setStep] = useState<1 | 2>(1);
  const [loading, setLoading] = useState(false);

  // Form Step 1
  const [fullName, setFullName] = useState('');
  const [phone, setPhone] = useState('');
  const [dob, setDob] = useState('');
  const [gender, setGender] = useState<'NAM' | 'NU' | 'KHAC'>('NAM');
  const [province, setProvince] = useState('Hồ Chí Minh');
  const [district, setDistrict] = useState('');
  const [street, setStreet] = useState('');

  // Form Step 2
  const [selectedSpecialties, setSelectedSpecialties] = useState<string[]>([]);

  useEffect(() => {
    // Only check for logged-in Firebase PATIENT (demo mode already ships with sample profiles)
    if (!isAuthenticated || !user || user.role !== 'PATIENT' || !auth.currentUser) {
      setIsOpen(false);
      return;
    }

    // Check if dismissed in this session
    const dismissed = sessionStorage.getItem(`onboarding_dismissed_${user.id}`);
    if (dismissed) return;

    // Check if user has any existing patient profiles in Firestore
    const checkProfiles = async () => {
      try {
        const snap = await getDocs(collection(db, 'users', user.id, 'patientProfiles'));
        if (snap.empty) {
          // No profiles found -> show onboarding
          setFullName(user.name || '');
          setPhone(user.phone || '');
          setIsOpen(true);
        }
      } catch (err) {
        console.warn('Check profiles onboarding error:', err);
      }
    };

    checkProfiles();
  }, [user, isAuthenticated]);

  const handleDismiss = () => {
    if (user?.id) {
      sessionStorage.setItem(`onboarding_dismissed_${user.id}`, 'true');
    }
    setIsOpen(false);
  };

  const handleStep1Submit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!fullName.trim() || !phone.trim() || !dob) {
      showToast('Vui lòng điền đầy đủ Họ tên, Số điện thoại và Ngày sinh', 'warning');
      return;
    }

    setLoading(true);
    try {
      // Create primary BAN_THAN profile in Firestore
      await PatientProfileService.create({
        userId: user!.id,
        fullName: fullName.trim(),
        dob,
        gender,
        phone: phone.trim(),
        relationship: 'BAN_THAN',
        address: {
          province,
          district: district.trim() || 'Quận 1',
          ward: '',
          street: street.trim() || ''
        }
      });

      setLoading(false);
      setStep(2);
    } catch (err: any) {
      setLoading(false);
      showToast(err.message || 'Không thể tạo hồ sơ, vui lòng thử lại', 'error');
    }
  };

  const toggleSpecialty = (id: string) => {
    setSelectedSpecialties((prev) =>
      prev.includes(id) ? prev.filter((s) => s !== id) : [...prev, id]
    );
  };

  const handleCompleteOnboarding = async () => {
    setLoading(true);
    try {
      if (user?.id && selectedSpecialties.length > 0) {
        // Save preferences to user doc
        await setDoc(
          doc(db, 'users', user.id),
          { interestedSpecialties: selectedSpecialties },
          { merge: true }
        );
      }
      if (user?.id) {
        sessionStorage.setItem(`onboarding_dismissed_${user.id}`, 'true');
      }
      showToast('Chào mừng bạn đến với MediBook! Hồ sơ của bạn đã sẵn sàng.', 'success');
      setIsOpen(false);
    } catch (e) {
      console.warn('Error saving preferences:', e);
      setIsOpen(false);
    } finally {
      setLoading(false);
    }
  };

  if (!isOpen) return null;

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/60 backdrop-blur-xs animate-in fade-in duration-200">
      <div className="bg-white rounded-3xl shadow-2xl max-w-lg w-full overflow-hidden border border-slate-100 flex flex-col">
        {/* Header Banner */}
        <div className="bg-gradient-to-r from-blue-600 to-indigo-700 text-white p-6 sm:p-7 relative">
          <div className="flex items-center justify-between">
            <div className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-white/20 text-xs font-bold text-blue-100">
              <Sparkles className="w-3.5 h-3.5" />
              <span>Thiết lập tài khoản (Bước {step}/2)</span>
            </div>
            <button
              onClick={handleDismiss}
              className="text-white/80 hover:text-white text-xs font-semibold px-2 py-1 rounded hover:bg-white/10 transition-colors cursor-pointer"
            >
              Để sau
            </button>
          </div>
          <h2 className="text-xl sm:text-2xl font-extrabold mt-3 tracking-tight">
            {step === 1 ? 'Chào mừng bạn đến với MediBook' : 'Chuyên khoa bạn quan tâm'}
          </h2>
          <p className="text-xs sm:text-sm text-blue-100 mt-1 leading-relaxed">
            {step === 1
              ? 'Hoàn thiện hồ sơ bệnh nhân mặc định để sẵn sàng đặt lịch khám nhanh chóng chỉ trong 1 chạm.'
              : 'Chọn các chuyên khoa bạn muốn nhận tư vấn ưu tiên và hiển thị bác sĩ phù hợp.'}
          </p>
        </div>

        {/* Body */}
        <div className="p-6">
          {step === 1 ? (
            <form onSubmit={handleStep1Submit} className="space-y-4">
              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1">
                  Họ và tên bệnh nhân <span className="text-rose-500">*</span>
                </label>
                <div className="relative">
                  <User className="w-4 h-4 text-slate-400 absolute left-3.5 top-3" />
                  <input
                    type="text"
                    required
                    value={fullName}
                    onChange={(e) => setFullName(e.target.value)}
                    placeholder="Ví dụ: Nguyễn Văn A"
                    className="w-full pl-10 pr-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-xs sm:text-sm focus:outline-none focus:border-[#1A73E8]"
                  />
                </div>
              </div>

              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <div>
                  <label className="block text-xs font-bold text-slate-700 mb-1">
                    Số điện thoại <span className="text-rose-500">*</span>
                  </label>
                  <input
                    type="tel"
                    required
                    value={phone}
                    onChange={(e) => setPhone(e.target.value)}
                    placeholder="0912 345 678"
                    className="w-full px-3.5 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-xs sm:text-sm focus:outline-none focus:border-[#1A73E8]"
                  />
                </div>

                <div>
                  <label className="block text-xs font-bold text-slate-700 mb-1">
                    Ngày sinh <span className="text-rose-500">*</span>
                  </label>
                  <div className="relative">
                    <Calendar className="w-4 h-4 text-slate-400 absolute left-3 top-3" />
                    <input
                      type="date"
                      required
                      value={dob}
                      onChange={(e) => setDob(e.target.value)}
                      className="w-full pl-9 pr-3 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-xs sm:text-sm focus:outline-none focus:border-[#1A73E8]"
                    />
                  </div>
                </div>
              </div>

              <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                <div>
                  <label className="block text-xs font-bold text-slate-700 mb-1">
                    Giới tính
                  </label>
                  <div className="flex gap-2">
                    {(['NAM', 'NU'] as const).map((g) => (
                      <button
                        key={g}
                        type="button"
                        onClick={() => setGender(g)}
                        className={`flex-1 py-2 rounded-xl text-xs font-bold border transition-colors cursor-pointer ${
                          gender === g
                            ? 'bg-blue-50 border-[#1A73E8] text-[#1A73E8]'
                            : 'bg-slate-50 border-slate-200 text-slate-600 hover:bg-slate-100'
                        }`}
                      >
                        {g === 'NAM' ? 'Nam' : 'Nữ'}
                      </button>
                    ))}
                  </div>
                </div>

                <div>
                  <label className="block text-xs font-bold text-slate-700 mb-1">
                    Tỉnh / Thành phố
                  </label>
                  <select
                    value={province}
                    onChange={(e) => setProvince(e.target.value)}
                    className="w-full px-3 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-xs sm:text-sm focus:outline-none focus:border-[#1A73E8]"
                  >
                    <option value="Hồ Chí Minh">TP. Hồ Chí Minh</option>
                    <option value="Hà Nội">Hà Nội</option>
                    <option value="Đà Nẵng">Đà Nẵng</option>
                    <option value="Cần Thơ">Cần Thơ</option>
                    <option value="Hải Phòng">Hải Phòng</option>
                    <option value="Khác">Tỉnh thành khác</option>
                  </select>
                </div>
              </div>

              <div>
                <label className="block text-xs font-bold text-slate-700 mb-1">
                  Địa chỉ thường trú (Số nhà, Tên đường)
                </label>
                <div className="relative">
                  <MapPin className="w-4 h-4 text-slate-400 absolute left-3 top-3" />
                  <input
                    type="text"
                    value={street}
                    onChange={(e) => setStreet(e.target.value)}
                    placeholder="Ví dụ: 123 Nguyễn Trãi, Phường Bến Thành"
                    className="w-full pl-9 pr-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl text-xs sm:text-sm focus:outline-none focus:border-[#1A73E8]"
                  />
                </div>
              </div>

              <div className="pt-3 flex items-center justify-between gap-3">
                <button
                  type="button"
                  onClick={handleDismiss}
                  className="px-4 py-2 text-xs font-semibold text-slate-500 hover:text-slate-700 cursor-pointer"
                >
                  Bỏ qua bước này
                </button>
                <Button
                  type="submit"
                  variant="primary"
                  isLoading={loading}
                  rightIcon={<ArrowRight className="w-4 h-4" />}
                >
                  Tiếp tục bước 2
                </Button>
              </div>
            </form>
          ) : (
            <div className="space-y-5">
              <p className="text-xs text-slate-600">
                Chọn một hoặc nhiều chuyên khoa để nhận thông tin bài viết y khoa và đề xuất bác sĩ phù hợp:
              </p>

              <div className="grid grid-cols-2 gap-2.5 max-h-[260px] overflow-y-auto pr-1">
                {SPECIALTY_OPTIONS.map((spec) => {
                  const isSelected = selectedSpecialties.includes(spec.id);
                  return (
                    <button
                      key={spec.id}
                      type="button"
                      onClick={() => toggleSpecialty(spec.id)}
                      className={`p-3 rounded-2xl border text-left flex items-center gap-2.5 transition-all cursor-pointer ${
                        isSelected
                          ? 'border-[#1A73E8] bg-blue-50/70 text-[#1A73E8] font-bold shadow-xs'
                          : 'border-slate-200 hover:border-slate-300 bg-white text-slate-700 text-xs font-medium'
                      }`}
                    >
                      <span className="text-base">{spec.icon}</span>
                      <span className="text-xs truncate flex-1">{spec.name}</span>
                      {isSelected && <Check className="w-3.5 h-3.5 text-[#1A73E8] shrink-0" />}
                    </button>
                  );
                })}
              </div>

              <div className="pt-2 flex items-center justify-between gap-3">
                <button
                  type="button"
                  onClick={() => setStep(1)}
                  className="px-4 py-2 text-xs font-semibold text-slate-500 hover:text-slate-700 cursor-pointer"
                >
                  ← Quay lại
                </button>
                <Button
                  type="button"
                  variant="primary"
                  isLoading={loading}
                  onClick={handleCompleteOnboarding}
                  rightIcon={<Sparkles className="w-4 h-4" />}
                >
                  Hoàn tất & Bắt đầu
                </Button>
              </div>
            </div>
          )}
        </div>
      </div>
    </div>
  );
};
