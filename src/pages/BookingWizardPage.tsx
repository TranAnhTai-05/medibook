import React, { useState, useEffect } from 'react';
import { useParams, useSearchParams, useNavigate, useLocation, Link } from 'react-router-dom';
import {
  ChevronLeft,
  Calendar as CalendarIcon,
  Clock,
  User as UserIcon,
  FileText,
  CreditCard,
  CheckCircle2,
  Printer,
  Plus,
  AlertTriangle,
  Building2,
  Stethoscope,
  MapPin,
  Info,
  ShieldCheck,
  Check
} from 'lucide-react';
import { QRCodeSVG } from 'qrcode.react';
import {
  Doctor,
  Facility,
  PatientProfile,
  PaymentMethod,
  Appointment,
  Specialty
} from '../types';
import {
  DoctorService,
  FacilityService,
  PatientProfileService,
  AppointmentService,
  SpecialtyService
} from '../services/api';
import { useAuth } from '../context/AuthContext';
import { useToast } from '../context/ToastContext';
import { Button } from '../components/ui/Button';
import { Modal } from '../components/ui/Modal';
import { DateStrip } from '../components/ui/DateStrip';
import { DoctorAvatar } from '../components/ui/DoctorAvatar';
import { ROUTES } from '../lib/routes';
import {
  DoctorWeeklySchedule,
  computeSlotsForDate,
  findFirstAvailableDate
} from '../utils/doctorSchedule';

export const BookingWizardPage: React.FC = () => {
  const params = useParams<{ loai?: string; slug?: string }>();
  const location = useLocation();
  const [searchParams] = useSearchParams();
  const navigate = useNavigate();
  const { user, isAuthenticated, quickLogin } = useAuth();
  const { showToast } = useToast();

  // Determine target loai ('bac-si', 'benh-vien', 'phong-kham', 'tiem-chung')
  const loai = params.loai || (location.pathname.includes('/bac-si/') ? 'bac-si' : 'benh-vien');
  const slug = params.slug || '';

  const [currentStep, setCurrentStep] = useState<number>(1);
  const [doctor, setDoctor] = useState<Doctor | null>(null);
  const [facility, setFacility] = useState<Facility | null>(null);
  const [specialties, setSpecialties] = useState<Specialty[]>([]);
  const [isLoading, setIsLoading] = useState(true);

  // Notice Modal (For facilities with booking guidelines)
  const [showNoticeModal, setShowNoticeModal] = useState(false);
  const [hasDismissedNotice, setHasDismissedNotice] = useState(false);

  // Hospital Stepper selections: Khu khám -> Chuyên khoa -> Dịch vụ
  const [examinationArea, setExaminationArea] = useState<string>('Khu khám Tiêu chuẩn');
  const [selectedSpecialtyId, setSelectedSpecialtyId] = useState<string>('');
  const [selectedServiceId, setSelectedServiceId] = useState<string>('');

  // Step 2: Date & Slot (Preserve query params ?date=&time=)
  const now = new Date();
  const localTodayStr = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, '0')}-${String(now.getDate()).padStart(2, '0')}`;
  const initialDate = searchParams.get('date') || localTodayStr;
  const initialTime = searchParams.get('time') || '';
  const [selectedDate, setSelectedDate] = useState(initialDate);
  const [selectedTimeSlot, setSelectedTimeSlot] = useState(initialTime);
  const [doctorSchedule, setDoctorSchedule] = useState<DoctorWeeklySchedule | null>(null);
  const [availableSlots, setAvailableSlots] = useState<{ morning: string[]; afternoon: string[] }>({
    morning: [],
    afternoon: []
  });

  // Step 3: Patient Profile & Auth
  const [profiles, setProfiles] = useState<PatientProfile[]>([]);
  const [selectedProfileId, setSelectedProfileId] = useState<string>('');
  const [showAddProfileModal, setShowAddProfileModal] = useState(false);
  const [showLoginModal, setShowLoginModal] = useState(false);

  // New Profile Form State
  const [newProfileData, setNewProfileData] = useState({
    fullName: '',
    dob: '',
    gender: 'NAM' as 'NAM' | 'NU' | 'KHAC',
    phone: '',
    identityCard: '',
    healthInsuranceCode: '',
    province: 'TP. Hồ Chí Minh',
    district: '',
    ward: '',
    street: '',
    relationship: 'BAN_THAN' as any,
    weight: 60,
    height: 165
  });

  // Step 4: Medical Symptoms
  const [symptomReason, setSymptomReason] = useState('');

  // Step 5: Terms agreement
  const [agreeTerms, setAgreeTerms] = useState(true);

  // Step 6: Payment Method & 10:00 Countdown Timer
  const [paymentMethod, setPaymentMethod] = useState<PaymentMethod>('AT_FACILITY');
  const [countdownSeconds, setCountdownSeconds] = useState(600); // 10 minutes

  // Step 7: Completed appointment
  const [createdAppointment, setCreatedAppointment] = useState<Appointment | null>(null);

  // Load target Doctor or Facility & all specialties
  useEffect(() => {
    if (!slug) {
      setIsLoading(false);
      return;
    }
    setIsLoading(true);

    SpecialtyService.getAll().then(setSpecialties);

    if (loai === 'bac-si') {
      DoctorService.getBySlug(slug).then((doc) => {
        setDoctor(doc);
        if (doc) {
          window.document.title = `Đặt khám cùng ${doc.title} ${doc.fullName} — MediBook`;
          if (doc.specialtyIds.length > 0) {
            setSelectedSpecialtyId(doc.specialtyIds[0]);
          }
        }
        setIsLoading(false);
      });
    } else {
      FacilityService.getBySlug(slug).then((fac) => {
        setFacility(fac);
        if (fac) {
          window.document.title = `Đặt khám tại ${fac.name} — MediBook`;
          if (fac.specialtyIds && fac.specialtyIds.length > 0) {
            setSelectedSpecialtyId(fac.specialtyIds[0]);
          }
          if (fac.services && fac.services.length > 0) {
            setSelectedServiceId(fac.services[0].id);
          }
          if (fac.noticeModalContent && !hasDismissedNotice) {
            setShowNoticeModal(true);
          }
        }
        setIsLoading(false);
      });
    }
  }, [loai, slug]);

  // Load doctor weekly schedule when booking a doctor
  useEffect(() => {
    if (!doctor?.id) {
      setDoctorSchedule(null);
      return;
    }
    let active = true;

    const loadSchedule = async () => {
      const cfg = await DoctorService.getSchedule(doctor.id);
      if (!active) return;
      setDoctorSchedule(cfg);
      setSelectedDate((prevDate) => {
        const check = computeSlotsForDate(prevDate, cfg);
        if (!check.isBusy) return prevDate;
        const firstOpen = findFirstAvailableDate(cfg, 14);
        if (firstOpen) setSelectedTimeSlot('');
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

  // Load available slots
  useEffect(() => {
    if (doctor) {
      if (doctorSchedule) {
        const { morning, afternoon } = computeSlotsForDate(selectedDate, doctorSchedule);
        setAvailableSlots({ morning, afternoon });
        setSelectedTimeSlot((prev) =>
          prev && (morning.includes(prev) || afternoon.includes(prev)) ? prev : ''
        );
      } else {
        DoctorService.getAvailableSlots(doctor.id, selectedDate).then(setAvailableSlots);
      }
    } else {
      // Standard slots for facility
      setAvailableSlots({
        morning: [
          '07:00 - 07:30',
          '07:30 - 08:00',
          '08:00 - 08:30',
          '08:30 - 09:00',
          '09:00 - 09:30',
          '09:30 - 10:00',
          '10:00 - 10:30',
          '10:30 - 11:00'
        ],
        afternoon: [
          '13:00 - 13:30',
          '13:30 - 14:00',
          '14:00 - 14:30',
          '14:30 - 15:00',
          '15:00 - 15:30',
          '15:30 - 16:00',
          '16:00 - 16:30'
        ]
      });
    }
  }, [doctor, selectedDate, doctorSchedule]);

  // Load patient profiles when user available
  useEffect(() => {
    if (user) {
      PatientProfileService.getByUserId(user.id).then((pList) => {
        setProfiles(pList);
        if (pList.length > 0 && !selectedProfileId) {
          setSelectedProfileId(pList[0].id);
        }
      });
    }
  }, [user]);

  // 10:00 minutes countdown on Step 6
  useEffect(() => {
    if (currentStep === 6) {
      const timer = setInterval(() => {
        setCountdownSeconds((prev) => (prev > 0 ? prev - 1 : 0));
      }, 1000);
      return () => clearInterval(timer);
    }
  }, [currentStep]);

  const formatTimer = (totalSec: number) => {
    const mins = Math.floor(totalSec / 60);
    const secs = totalSec % 60;
    return `${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`;
  };

  const selectedService = facility?.services.find((s) => s.id === selectedServiceId);
  const consultationFee = doctor ? doctor.price : selectedService ? selectedService.price : 300000;
  const serviceFee = 20000;
  const totalAmount = consultationFee + serviceFee;

  const handleNextStep = () => {
    // Step 1 validation
    if (currentStep === 1) {
      if (!doctor && !selectedServiceId) {
        showToast('Vui lòng chọn dịch vụ khám trước khi tiếp tục', 'error');
        return;
      }
    }

    // Step 2 validation
    if (currentStep === 2) {
      if (!selectedTimeSlot) {
        showToast('Vui lòng chọn khung giờ khám dự kiến', 'error');
        return;
      }
    }

    // Step 3 validation (Patient Profile)
    if (currentStep === 3) {
      if (!isAuthenticated) {
        setShowLoginModal(true);
        return;
      }
      if (!selectedProfileId) {
        showToast('Vui lòng chọn hoặc thêm hồ sơ bệnh nhân', 'error');
        return;
      }
    }

    // Step 4 validation (Medical Symptoms)
    if (currentStep === 4) {
      if (!symptomReason.trim()) {
        showToast('Vui lòng mô tả lý do khám hoặc triệu chứng để bác sĩ chuẩn bị', 'error');
        return;
      }
    }

    // Step 5 validation (Terms)
    if (currentStep === 5) {
      if (!agreeTerms) {
        showToast('Vui lòng đồng ý với điều khoản đặt khám', 'error');
        return;
      }
    }

    setCurrentStep((prev) => prev + 1);
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  const handleCreateProfile = async (e: React.FormEvent) => {
    e.preventDefault();
    const targetUserId = user?.id || 'user-patient-demo';
    try {
      const newProf = await PatientProfileService.addProfile({
        userId: targetUserId,
        fullName: newProfileData.fullName.trim(),
        dob: newProfileData.dob,
        gender: newProfileData.gender || 'NAM',
        phone: newProfileData.phone.trim() || user?.phone || '',
        identityCard: newProfileData.identityCard || '',
        healthInsuranceCode: newProfileData.healthInsuranceCode || '',
        address: {
          province: newProfileData.province || 'TP. Hồ Chí Minh',
          district: newProfileData.district.trim(),
          ward: newProfileData.ward.trim(),
          street: newProfileData.street.trim()
        },
        relationship: newProfileData.relationship || 'BAN_THAN',
        weight: newProfileData.weight || 60,
        height: newProfileData.height || 165
      });
      setProfiles((prev) => [...prev, newProf]);
      setSelectedProfileId(newProf.id);
      setShowAddProfileModal(false);
      showToast('Thêm hồ sơ bệnh nhân thành công!', 'success');
    } catch {
      showToast('Có lỗi xảy ra khi tạo hồ sơ', 'error');
    }
  };

  const handleCompletePayment = async () => {
    setIsLoading(true);
    const chosenProfile = profiles.find((p) => p.id === selectedProfileId) || profiles[0] || {
      id: `prof-${user?.id || 'demo'}`,
      userId: user?.id || 'user-patient-demo',
      fullName: user?.name || 'Bệnh nhân',
      dob: '1995-01-01',
      gender: 'NAM',
      phone: user?.phone || '0901234567',
      relationship: 'BAN_THAN',
      address: {
        province: 'TP. Hồ Chí Minh',
        district: 'Quận 1',
        ward: 'Phường Bến Nghé',
        street: 'Địa chỉ gia đình'
      },
      weight: 60,
      height: 165
    };

    const targetFacilityName = doctor
      ? doctor.workplace || 'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn'
      : facility?.name || 'Cơ sở Y tế MediBook';

    const targetClinicAddress = doctor
      ? doctor.clinicAddress || '182 Nguyễn Đình Chiểu, P. Võ Thị Sáu, Q.3, TP.HCM'
      : facility?.address?.full || '182 Nguyễn Đình Chiểu, P. Võ Thị Sáu, Q.3, TP.HCM';

    const targetRoomName = doctor
      ? `Phòng khám số 204 — Tầng 2, Khoa Chuyên gia (${doctor.title} ${doctor.fullName})`
      : `${examinationArea || 'Phòng khám Đa khoa'} — Phòng 102 (Tầng 1 - Khu B)`;

    try {
      const apt = await AppointmentService.create({
        patientProfile: chosenProfile,
        bookingForType: doctor ? 'DOCTOR' : loai === 'tiem-chung' ? 'VACCINATION' : 'FACILITY',
        doctorId: doctor?.id,
        facilityId: facility?.id || doctor?.facilityId,
        facilityName: targetFacilityName,
        clinicAddress: targetClinicAddress,
        doctorName: doctor ? `${doctor.title} ${doctor.fullName}` : undefined,
        specialtyId: selectedSpecialtyId || doctor?.specialtyIds?.[0],
        serviceId: selectedServiceId,
        serviceName: doctor
          ? `Khám chuyên khoa cùng ${doctor.title} ${doctor.fullName}`
          : `${examinationArea || 'Khám bệnh'} — ${selectedService?.name || 'Khám bệnh chuyên khoa'}`,
        bookingDate: selectedDate,
        timeSlot: selectedTimeSlot,
        shift:
          selectedTimeSlot.startsWith('13') ||
          selectedTimeSlot.startsWith('14') ||
          selectedTimeSlot.startsWith('15') ||
          selectedTimeSlot.startsWith('16')
            ? 'AFTERNOON'
            : 'MORNING',
        roomName: targetRoomName,
        symptomReason: symptomReason || 'Bệnh nhân đăng ký khám sức khỏe',
        consultationFee,
        serviceFee,
        totalAmount,
        paymentMethod,
        paymentStatus: paymentMethod === 'AT_FACILITY' ? 'UNPAID' : 'PAID',
        status: 'CONFIRMED'
      });
      setCreatedAppointment(apt);
      setCurrentStep(7);
      showToast('Đặt lịch khám thành công! Phiếu khám điện tử đã sẵn sàng.', 'success');
    } catch (e: any) {
      console.error('Lỗi đặt lịch hẹn:', e);
      const msg = e?.message || 'Không thể tạo lịch hẹn, vui lòng kiểm tra lại kết nối mạng hoặc thử lại sau.';
      showToast(msg, 'error');
    } finally {
      setIsLoading(false);
    }
  };

  // Loading state
  if (isLoading) {
    return (
      <div className="max-w-[760px] mx-auto px-4 py-20 text-center space-y-4">
        <div className="w-12 h-12 border-4 border-[#1A73E8] border-t-transparent rounded-full animate-spin mx-auto" />
        <p className="text-sm text-slate-500">Đang chuẩn bị luồng đặt khám MediBook...</p>
      </div>
    );
  }

  // Not found fallback (Thống nhất định danh - không ném 404)
  if (!doctor && !facility) {
    return (
      <div className="max-w-[720px] mx-auto px-4 py-20 text-center space-y-5 bg-white rounded-3xl border border-slate-200 my-10 shadow-xs">
        <div className="w-16 h-16 rounded-full bg-amber-50 text-amber-600 flex items-center justify-center mx-auto">
          <AlertTriangle className="w-8 h-8" />
        </div>
        <h2 className="text-2xl font-bold text-slate-900">
          Không tìm thấy thông tin {loai === 'bac-si' ? 'bác sĩ' : 'cơ sở y tế'}
        </h2>
        <p className="text-sm text-slate-500 max-w-md mx-auto">
          Mã định danh <strong>{slug}</strong> không tồn tại hoặc đã được cập nhật. Vui lòng kiểm tra lại trong danh bạ khám bệnh.
        </p>
        <div className="pt-2 flex justify-center gap-3">
          <Button variant="primary" onClick={() => navigate(ROUTES.searchPage(loai))}>
            Quay lại danh sách tìm kiếm
          </Button>
          <Button variant="outline" onClick={() => navigate(ROUTES.home())}>
            Về trang chủ
          </Button>
        </div>
      </div>
    );
  }

  const stepsList = [
    { num: 1, label: doctor ? 'Xác nhận Bác sĩ' : 'Khu & Dịch vụ' },
    { num: 2, label: 'Ngày & Giờ' },
    { num: 3, label: 'Hồ sơ người khám' },
    { num: 4, label: 'Triệu chứng' },
    { num: 5, label: 'Xác nhận' },
    { num: 6, label: 'Thanh toán' }
  ];

  return (
    <div className="max-w-[880px] mx-auto px-4 sm:px-6 py-8">
      {/* Stepper Progress Bar (Hide on Step 7 success) */}
      {currentStep < 7 && (
        <div className="mb-8">
          <div className="flex items-center justify-between mb-3">
            <button
              onClick={() => {
                if (currentStep > 1) setCurrentStep((p) => p - 1);
                else navigate(-1);
              }}
              className="text-xs font-semibold text-slate-500 hover:text-[#1A73E8] flex items-center gap-1 cursor-pointer"
            >
              <ChevronLeft className="w-4 h-4" />
              <span>Quay lại</span>
            </button>
            <span className="text-xs font-bold text-[#1A73E8]">
              Bước {currentStep}/6: {stepsList[currentStep - 1]?.label}
            </span>
          </div>

          <div className="grid grid-cols-6 gap-2">
            {stepsList.map((st) => (
              <div
                key={st.num}
                className={`h-2 rounded-full transition-all duration-300 ${
                  currentStep >= st.num ? 'bg-[#1A73E8]' : 'bg-slate-200'
                }`}
              />
            ))}
          </div>
        </div>
      )}

      {/* STEP 1: Chọn Khu khám -> Chuyên khoa -> Dịch vụ (Bệnh viện) hoặc Xác nhận Bác sĩ */}
      {currentStep === 1 && (
        <div className="bg-white rounded-3xl p-6 sm:p-8 border border-slate-100 shadow-sm space-y-6">
          <div>
            <h2 className="text-xl sm:text-2xl font-bold text-slate-900">
              {doctor ? 'Xác nhận thông tin Bác sĩ khám' : `Đặt khám tại ${facility?.name}`}
            </h2>
            <p className="text-xs sm:text-sm text-slate-500 mt-1">
              {doctor
                ? 'Bác sĩ chuyên khoa sẽ tiếp nhận và thăm khám trực tiếp cho bạn theo giờ hẹn'
                : 'Vui lòng chọn Khu khám, Chuyên khoa và Dịch vụ phù hợp với nhu cầu'}
            </p>
          </div>

          {/* Doctor Case */}
          {doctor && (
            <div className="p-5 rounded-2xl bg-blue-50/70 border border-blue-100 flex flex-col sm:flex-row items-center sm:items-start gap-5">
              <DoctorAvatar
                src={doctor.avatar}
                name={doctor.fullName}
                size={80}
                isVerified={doctor.isVerified}
                className="ring-4 ring-white shadow-sm shrink-0"
              />
              <div className="space-y-1 text-center sm:text-left flex-1">
                <span className="text-xs font-bold px-2.5 py-0.5 rounded-full bg-[#1A73E8] text-white">
                  Bác sĩ chuyên khoa
                </span>
                <p className="text-lg font-bold text-slate-900 pt-1">
                  {doctor.title} {doctor.fullName}
                </p>
                <p className="text-xs font-semibold text-[#1A73E8]">{doctor.position}</p>
                <p className="text-xs text-slate-600">Nơi công tác: {doctor.workplace}</p>
                <p className="text-xs text-slate-500">{doctor.clinicAddress}</p>
                <div className="pt-2 text-sm font-bold text-slate-800">
                  Giá khám: <span className="text-[#1A73E8]">{doctor.price.toLocaleString('vi-VN')} đ</span>
                </div>
              </div>
            </div>
          )}

          {/* Facility Stepper: 1. Khu khám -> 2. Chuyên khoa -> 3. Dịch vụ */}
          {facility && (
            <div className="space-y-6">
              {/* 1.1 Chọn Khu khám */}
              <div className="space-y-3">
                <label className="block text-xs font-bold uppercase tracking-wider text-slate-500">
                  1. Chọn Khu khám bệnh
                </label>
                <div className="grid grid-cols-1 sm:grid-cols-3 gap-3">
                  {[
                    {
                      id: 'Khu khám Tiêu chuẩn',
                      desc: 'Khám theo quy trình bệnh viện, hỗ trợ BHYT nhà nước'
                    },
                    {
                      id: 'Khu khám Theo yêu cầu',
                      desc: 'Dịch vụ nhanh, giảm thiểu thời gian chờ'
                    },
                    {
                      id: 'Khu khám Chuyên gia & VIP',
                      desc: 'Khám riêng tư cùng Giáo sư, Tiến sĩ đầu ngành'
                    }
                  ].map((area) => (
                    <button
                      key={area.id}
                      type="button"
                      onClick={() => setExaminationArea(area.id)}
                      className={`p-3.5 rounded-2xl border text-left transition-all cursor-pointer ${
                        examinationArea === area.id
                          ? 'border-[#1A73E8] bg-blue-50/50 ring-1 ring-[#1A73E8] shadow-xs'
                          : 'border-slate-200 hover:border-slate-300'
                      }`}
                    >
                      <div className="flex items-center justify-between mb-1">
                        <span className="text-xs font-bold text-slate-900">{area.id}</span>
                        {examinationArea === area.id && (
                          <span className="w-4 h-4 rounded-full bg-[#1A73E8] text-white flex items-center justify-center text-[10px] font-bold">
                            ✓
                          </span>
                        )}
                      </div>
                      <p className="text-[11px] text-slate-500 leading-snug">{area.desc}</p>
                    </button>
                  ))}
                </div>
              </div>

              {/* 1.2 Chọn Chuyên khoa */}
              {facility.specialtyIds && facility.specialtyIds.length > 0 && (
                <div className="space-y-3 pt-2">
                  <label className="block text-xs font-bold uppercase tracking-wider text-slate-500">
                    2. Chọn Chuyên khoa
                  </label>
                  <div className="flex flex-wrap gap-2">
                    {facility.specialtyIds.map((specId) => {
                      const specObj = specialties.find((s) => s.id === specId || s.slug === specId);
                      const isSelected = selectedSpecialtyId === specId;
                      return (
                        <button
                          key={specId}
                          type="button"
                          onClick={() => setSelectedSpecialtyId(specId)}
                          className={`px-3.5 py-2 rounded-xl text-xs font-semibold border transition-all cursor-pointer ${
                            isSelected
                              ? 'bg-[#1A73E8] text-white border-[#1A73E8] shadow-sm'
                              : 'bg-slate-50 text-slate-700 border-slate-200 hover:border-blue-300'
                          }`}
                        >
                          {specObj ? specObj.name : specId.replace(/-/g, ' ')}
                        </button>
                      );
                    })}
                  </div>
                </div>
              )}

              {/* 1.3 Chọn Dịch vụ khám */}
              <div className="space-y-3 pt-2">
                <label className="block text-xs font-bold uppercase tracking-wider text-slate-500">
                  3. Chọn Gói khám / Dịch vụ
                </label>
                <div className="space-y-2.5">
                  {facility.services.map((srv) => (
                    <label
                      key={srv.id}
                      className={`flex items-center justify-between p-4 rounded-2xl border cursor-pointer transition-all ${
                        selectedServiceId === srv.id
                          ? 'border-[#1A73E8] bg-blue-50/40 shadow-xs ring-1 ring-[#1A73E8]'
                          : 'border-slate-200 hover:border-slate-300'
                      }`}
                    >
                      <div className="flex items-center gap-3">
                        <input
                          type="radio"
                          name="service"
                          checked={selectedServiceId === srv.id}
                          onChange={() => setSelectedServiceId(srv.id)}
                          className="text-[#1A73E8] focus:ring-[#1A73E8]"
                        />
                        <div>
                          <div className="flex items-center gap-2">
                            <p className="text-sm font-bold text-slate-800">{srv.name}</p>
                            {srv.bhyt && (
                              <span className="text-[10px] font-bold px-1.5 py-0.5 rounded bg-emerald-100 text-emerald-800">
                                BHYT
                              </span>
                            )}
                          </div>
                          <p className="text-xs text-slate-500">
                            {srv.category} · Dự kiến {srv.durationMinutes} phút
                          </p>
                        </div>
                      </div>
                      <span className="text-sm font-bold text-[#1A73E8]">
                        {srv.price.toLocaleString('vi-VN')} đ
                      </span>
                    </label>
                  ))}
                </div>
              </div>
            </div>
          )}

          <div className="pt-4 flex justify-end">
            <Button size="md" variant="primary" onClick={handleNextStep}>
              Tiếp tục: Chọn ngày giờ &rarr;
            </Button>
          </div>
        </div>
      )}

      {/* STEP 2: Chọn ngày & Khung giờ */}
      {currentStep === 2 && (
        <div className="bg-white rounded-3xl p-6 sm:p-8 border border-slate-100 shadow-sm space-y-6">
          <div>
            <h2 className="text-xl sm:text-2xl font-bold text-slate-900">Chọn thời gian khám</h2>
            <p className="text-xs sm:text-sm text-slate-500 mt-1">
              Chủ động chọn ngày và khung giờ khám còn trống thuận tiện với bạn
            </p>
          </div>

          <div>
            <label className="block text-xs font-bold uppercase tracking-wider text-slate-500 mb-2 flex items-center gap-1.5">
              <CalendarIcon className="w-4 h-4 text-[#1A73E8]" />
              <span>Dải 14 ngày khám</span>
            </label>
            <DateStrip
              selectedDate={selectedDate}
              onSelectDate={setSelectedDate}
              weeklySchedule={doctor ? doctorSchedule : null}
            />
          </div>

          <div className="space-y-5 pt-2">
            {availableSlots.morning.length === 0 && availableSlots.afternoon.length === 0 ? (
              <div className="p-4 rounded-xl bg-rose-50 border border-rose-200 text-xs text-rose-700 font-medium text-center">
                Bác sĩ bận / không nhận lịch vào ngày này. Vui lòng chọn ngày khám khác còn chỗ trống.
              </div>
            ) : (
              <>
                <div>
                  <p className="text-xs font-bold text-slate-700 mb-2 flex items-center gap-1.5">
                    <Clock className="w-4 h-4 text-[#1A73E8]" />
                    <span>Buổi sáng</span>
                  </p>
                  {availableSlots.morning.length > 0 ? (
                    <div className="grid grid-cols-2 sm:grid-cols-4 gap-2.5">
                      {availableSlots.morning.map((slot) => (
                        <button
                          key={slot}
                          type="button"
                          onClick={() => setSelectedTimeSlot(slot)}
                          className={`py-2.5 px-2 text-xs font-semibold rounded-xl border transition-all cursor-pointer ${
                            selectedTimeSlot === slot
                              ? 'bg-[#1A73E8] text-white border-[#1A73E8] shadow-sm'
                              : 'bg-slate-50 text-slate-700 border-slate-200 hover:border-blue-300'
                          }`}
                        >
                          {slot}
                        </button>
                      ))}
                    </div>
                  ) : (
                    <p className="text-xs text-slate-400 italic py-1.5">Bác sĩ nghỉ buổi sáng</p>
                  )}
                </div>

                <div>
                  <p className="text-xs font-bold text-slate-700 mb-2 flex items-center gap-1.5">
                    <Clock className="w-4 h-4 text-emerald-600" />
                    <span>Buổi chiều</span>
                  </p>
                  {availableSlots.afternoon.length > 0 ? (
                    <div className="grid grid-cols-2 sm:grid-cols-4 gap-2.5">
                      {availableSlots.afternoon.map((slot) => (
                        <button
                          key={slot}
                          type="button"
                          onClick={() => setSelectedTimeSlot(slot)}
                          className={`py-2.5 px-2 text-xs font-semibold rounded-xl border transition-all cursor-pointer ${
                            selectedTimeSlot === slot
                              ? 'bg-[#1A73E8] text-white border-[#1A73E8] shadow-sm'
                              : 'bg-slate-50 text-slate-700 border-slate-200 hover:border-blue-300'
                          }`}
                        >
                          {slot}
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

          <div className="pt-4 flex flex-col sm:flex-row justify-between sm:items-center gap-3">
            <span className="text-xs text-slate-500">
              Đã chọn: <strong className="text-slate-800">{selectedDate}</strong> (
              {selectedTimeSlot || 'Chưa chọn giờ'})
            </span>
            <Button size="md" variant="primary" onClick={handleNextStep}>
              Tiếp tục: Hồ sơ bệnh nhân &rarr;
            </Button>
          </div>
        </div>
      )}

      {/* STEP 3: Chọn Hồ sơ Bệnh nhân */}
      {currentStep === 3 && (
        <div className="bg-white rounded-3xl p-6 sm:p-8 border border-slate-100 shadow-sm space-y-6">
          <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
            <div>
              <h2 className="text-xl sm:text-2xl font-bold text-slate-900">Hồ sơ người khám</h2>
              <p className="text-xs sm:text-sm text-slate-500 mt-1">
                Chọn hồ sơ của bạn hoặc người thân trong gia đình để tiếp nhận khám
              </p>
            </div>
            {isAuthenticated && (
              <Button
                size="sm"
                variant="outline"
                leftIcon={<Plus className="w-4 h-4" />}
                onClick={() => setShowAddProfileModal(true)}
              >
                Thêm hồ sơ mới
              </Button>
            )}
          </div>

          {!isAuthenticated ? (
            <div className="p-8 text-center bg-blue-50/60 rounded-2xl border border-blue-100 space-y-4">
              <UserIcon className="w-12 h-12 text-[#1A73E8] mx-auto" />
              <div>
                <p className="text-base font-bold text-slate-900">
                  Bạn cần đăng nhập để quản lý hồ sơ khám
                </p>
                <p className="text-xs text-slate-500 mt-1">
                  Đăng nhập để tự động lưu phiếu khám và nhận thông báo nhắc lịch qua tin nhắn
                </p>
              </div>
              <div className="flex justify-center gap-3 pt-2">
                <Button variant="outline" onClick={() => setShowLoginModal(true)}>
                  Đăng nhập bằng SĐT / Email
                </Button>
              </div>
            </div>
          ) : profiles.length === 0 ? (
            <div className="p-8 text-center bg-slate-50 rounded-2xl border border-dashed border-slate-200 space-y-3">
              <UserIcon className="w-10 h-10 text-slate-300 mx-auto" />
              <p className="text-sm font-bold text-slate-800">
                Bạn chưa có hồ sơ bệnh nhân nào
              </p>
              <p className="text-xs text-slate-500">
                Vui lòng tạo hồ sơ bệnh nhân để tiếp tục đặt lịch khám.
              </p>
              <Button size="sm" variant="primary" leftIcon={<Plus className="w-4 h-4" />} onClick={() => setShowAddProfileModal(true)}>
                Tạo hồ sơ bệnh nhân ngay
              </Button>
            </div>
          ) : (
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
              {profiles.map((p) => (
                <label
                  key={p.id}
                  className={`p-4 rounded-2xl border cursor-pointer transition-all flex items-start gap-3 ${
                    selectedProfileId === p.id
                      ? 'border-[#1A73E8] bg-blue-50/40 ring-1 ring-[#1A73E8]'
                      : 'border-slate-200 hover:border-slate-300'
                  }`}
                >
                  <input
                    type="radio"
                    name="profile"
                    checked={selectedProfileId === p.id}
                    onChange={() => setSelectedProfileId(p.id)}
                    className="mt-1 text-[#1A73E8] focus:ring-[#1A73E8]"
                  />
                  <div className="space-y-1 text-xs">
                    <div className="flex items-center gap-2">
                      <span className="font-bold text-slate-900 text-sm">{p.fullName}</span>
                      <span className="text-[10px] font-semibold px-2 py-0.5 rounded bg-slate-100 text-slate-600">
                        {p.relationship === 'BAN_THAN'
                          ? 'Bản thân'
                          : p.relationship === 'CON_CAI'
                          ? 'Con cái'
                          : 'Bố mẹ'}
                      </span>
                    </div>
                    <p className="text-slate-500">
                      Ngày sinh: {p.dob} · Giới tính: {p.gender === 'NAM' ? 'Nam' : 'Nữ'}
                    </p>
                    <p className="text-slate-500">SĐT: {p.phone}</p>
                    {p.healthInsuranceCode && (
                      <p className="text-emerald-700 font-medium">BHYT: {p.healthInsuranceCode}</p>
                    )}
                  </div>
                </label>
              ))}
            </div>
          )}

          <div className="pt-4 flex justify-end">
            <Button size="md" variant="primary" onClick={handleNextStep}>
              Tiếp tục: Nhập triệu chứng &rarr;
            </Button>
          </div>
        </div>
      )}

      {/* STEP 4: Thông tin triệu chứng */}
      {currentStep === 4 && (
        <div className="bg-white rounded-3xl p-6 sm:p-8 border border-slate-100 shadow-sm space-y-6">
          <div>
            <h2 className="text-xl sm:text-2xl font-bold text-slate-900">Lý do khám & Triệu chứng</h2>
            <p className="text-xs sm:text-sm text-slate-500 mt-1">
              Mô tả triệu chứng giúp bác sĩ nghiên cứu bệnh sử trước buổi khám để chẩn đoán chính xác hơn
            </p>
          </div>

          <div className="space-y-2">
            <label className="block text-xs font-bold text-slate-700">
              Triệu chứng bạn đang gặp phải (*)
            </label>
            <textarea
              rows={4}
              value={symptomReason}
              onChange={(e) => setSymptomReason(e.target.value)}
              placeholder="Ví dụ: Đau tức ngực trái 3 ngày nay, khó thở nhẹ khi leo cầu thang, kèm mệt mỏi chóng mặt buổi sáng..."
              className="w-full p-4 bg-slate-50 border border-slate-200 rounded-2xl text-xs sm:text-sm text-slate-800 focus:outline-none focus:border-[#1A73E8]"
            />
          </div>

          {/* Quick suggestions */}
          <div className="space-y-1.5">
            <span className="text-xs text-slate-500">Gợi ý triệu chứng phổ biến:</span>
            <div className="flex flex-wrap gap-1.5">
              {[
                'Khám định kỳ tổng quát',
                'Sốt cao kéo dài',
                'Đau đầu chóng mặt',
                'Ho tức ngực',
                'Đau khớp gối',
                'Mất ngủ suy nhược'
              ].map((sug) => (
                <button
                  key={sug}
                  type="button"
                  onClick={() => setSymptomReason((prev) => (prev ? `${prev}, ${sug}` : sug))}
                  className="px-2.5 py-1 rounded-lg bg-slate-100 hover:bg-slate-200 text-slate-600 text-xs transition-colors cursor-pointer"
                >
                  + {sug}
                </button>
              ))}
            </div>
          </div>

          <div className="pt-4 flex justify-end">
            <Button size="md" variant="primary" onClick={handleNextStep}>
              Tiếp tục: Xác nhận thông tin &rarr;
            </Button>
          </div>
        </div>
      )}

      {/* STEP 5: Xác nhận thông tin */}
      {currentStep === 5 && (
        <div className="bg-white rounded-3xl p-6 sm:p-8 border border-slate-100 shadow-sm space-y-6">
          <div>
            <h2 className="text-xl sm:text-2xl font-bold text-slate-900">
              Xác nhận thông tin đặt khám
            </h2>
            <p className="text-xs sm:text-sm text-slate-500 mt-1">
              Kiểm tra lại toàn bộ chi tiết cuộc hẹn trước khi thanh toán
            </p>
          </div>

          {/* Breakdown Card */}
          <div className="bg-slate-50 rounded-2xl p-5 sm:p-6 space-y-3.5 text-xs sm:text-sm border border-slate-100">
            <div className="flex justify-between pb-2 border-b border-slate-200/80">
              <span className="text-slate-500">Đối tượng khám:</span>
              <span className="font-bold text-slate-900 text-right">
                {doctor ? `${doctor.title} ${doctor.fullName}` : facility?.name}
              </span>
            </div>
            {!doctor && (
              <div className="flex justify-between pb-2 border-b border-slate-200/80">
                <span className="text-slate-500">Khu vực khám:</span>
                <span className="font-semibold text-slate-800">{examinationArea}</span>
              </div>
            )}
            <div className="flex justify-between pb-2 border-b border-slate-200/80">
              <span className="text-slate-500">Thời gian hẹn:</span>
              <span className="font-bold text-slate-900">
                {selectedTimeSlot} · {selectedDate}
              </span>
            </div>
            <div className="flex justify-between pb-2 border-b border-slate-200/80">
              <span className="text-slate-500">Bệnh nhân:</span>
              <span className="font-bold text-slate-900">
                {profiles.find((p) => p.id === selectedProfileId)?.fullName}
              </span>
            </div>
            <div className="flex justify-between pb-2 border-b border-slate-200/80">
              <span className="text-slate-500">Lý do khám:</span>
              <span className="font-medium text-slate-700 max-w-xs text-right truncate">
                {symptomReason}
              </span>
            </div>
            <div className="flex justify-between pb-2 border-b border-slate-200/80">
              <span className="text-slate-500">Phí khám chuyên khoa:</span>
              <span className="font-semibold text-slate-800">
                {consultationFee.toLocaleString('vi-VN')} đ
              </span>
            </div>
            <div className="flex justify-between pb-2 border-b border-slate-200/80">
              <span className="text-slate-500">Phí tiện ích MediBook:</span>
              <span className="font-semibold text-slate-800">{serviceFee.toLocaleString('vi-VN')} đ</span>
            </div>
            <div className="flex justify-between pt-2 text-base sm:text-lg font-black text-[#1A73E8]">
              <span>Tổng thanh toán:</span>
              <span>{totalAmount.toLocaleString('vi-VN')} đ</span>
            </div>
          </div>

          <label className="flex items-center gap-2.5 text-xs text-slate-600 cursor-pointer pt-2">
            <input
              type="checkbox"
              checked={agreeTerms}
              onChange={(e) => setAgreeTerms(e.target.checked)}
              className="rounded text-[#1A73E8] focus:ring-[#1A73E8]"
            />
            <span>Tôi đã đọc và đồng ý với Điều khoản sử dụng và Quy chế đặt khám MediBook</span>
          </label>

          <div className="pt-4 flex justify-end">
            <Button size="md" variant="primary" onClick={handleNextStep}>
              Tiến hành thanh toán &rarr;
            </Button>
          </div>
        </div>
      )}

      {/* STEP 6: Thanh toán & Đếm ngược 10:00 */}
      {currentStep === 6 && (
        <div className="bg-white rounded-3xl p-6 sm:p-8 border border-slate-100 shadow-sm space-y-6">
          <div className="flex flex-col sm:flex-row sm:items-center justify-between pb-4 border-b border-slate-100 gap-3">
            <div>
              <h2 className="text-xl sm:text-2xl font-bold text-slate-900">Thanh toán giữ chỗ</h2>
              <p className="text-xs text-slate-500 mt-0.5">
                Chọn phương thức thanh toán an toàn tiện lợi để nhận phiếu STT
              </p>
            </div>
            {/* Countdown Badge */}
            <div className="flex items-center gap-2 bg-rose-50 border border-rose-200 text-rose-700 px-3.5 py-1.5 rounded-full text-xs font-bold self-start sm:self-auto">
              <Clock className="w-4 h-4 animate-spin text-rose-600" />
              <span>Thời gian giữ chỗ: {formatTimer(countdownSeconds)}</span>
            </div>
          </div>

          {/* Payment Method: Thanh toán tại cơ sở y tế */}
          <div className="grid grid-cols-1 gap-3">
            {[
              {
                id: 'AT_FACILITY',
                label: 'Thanh toán tại cơ sở y tế',
                desc: 'Nộp tiền mặt hoặc quẹt thẻ khi đến quầy tiếp đón'
              }
            ].map((pm) => (
              <label
                key={pm.id}
                className="p-4 rounded-2xl border cursor-pointer transition-all flex items-start gap-3 border-[#1A73E8] bg-blue-50/40 ring-1 ring-[#1A73E8]"
              >
                <input
                  type="radio"
                  name="paymentMethod"
                  checked={paymentMethod === pm.id}
                  onChange={() => setPaymentMethod('AT_FACILITY')}
                  className="mt-1 text-[#1A73E8] focus:ring-[#1A73E8]"
                />
                <div>
                  <p className="text-xs font-bold text-slate-800">{pm.label}</p>
                  <p className="text-[11px] text-slate-500 mt-0.5">{pm.desc}</p>
                </div>
              </label>
            ))}
          </div>

          <div className="pt-4 flex flex-col sm:flex-row justify-between sm:items-center gap-3">
            <span className="text-sm font-bold text-slate-800">
              Tổng tiền:{' '}
              <span className="text-[#1A73E8] text-lg sm:text-xl font-black">
                {totalAmount.toLocaleString('vi-VN')} đ
              </span>
            </span>
            <Button size="lg" variant="primary" onClick={handleCompletePayment}>
              Xác nhận đặt lịch
            </Button>
          </div>
        </div>
      )}

      {/* STEP 7: PHIẾU KHÁM THÀNH CÔNG (STT LỚN NỔI BẬT + QR CHECK-IN) */}
      {currentStep === 7 && createdAppointment && (
        <div className="bg-white rounded-3xl p-6 sm:p-10 border border-slate-100 shadow-xl space-y-8 animate-in zoom-in-95 duration-200">
          <div className="text-center space-y-2">
            <div className="w-16 h-16 rounded-full bg-emerald-50 text-emerald-600 flex items-center justify-center mx-auto shadow-md">
              <CheckCircle2 className="w-10 h-10" />
            </div>
            <h2 className="text-2xl sm:text-3xl font-black text-slate-900 tracking-tight">
              Đặt lịch khám thành công!
            </h2>
            <p className="text-xs sm:text-sm text-slate-500">
              Phiếu khám của bạn đã được ghi nhận vào hệ thống tiếp đón của cơ sở y tế
            </p>
          </div>

          {/* Official Electronic Ticket Card */}
          <div className="bg-gradient-to-br from-blue-50 to-indigo-50/50 rounded-3xl p-6 sm:p-8 border-2 border-blue-200/80 shadow-md space-y-6">
            <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center pb-4 border-b border-blue-200/60 gap-2">
              <div>
                <span className="text-[11px] font-bold uppercase tracking-wider text-slate-500">
                  Mã phiếu khám
                </span>
                <p className="text-lg font-mono font-black text-[#1A73E8]">
                  {createdAppointment.bookingCode}
                </p>
              </div>
              <span className="px-3 py-1 rounded-full bg-emerald-100 text-emerald-800 font-bold text-xs">
                ● ĐÃ XÁC NHẬN CHỖ
              </span>
            </div>

            {/* BIG HIGHLIGHTED QUEUE NUMBER (SỐ THỨ TỰ LỚN) */}
            <div className="bg-white rounded-2xl p-6 border border-blue-100 text-center shadow-xs space-y-1">
              <p className="text-xs font-bold uppercase tracking-widest text-slate-400">
                SỐ THỨ TỰ KHÁM CỦA BẠN
              </p>
              <p className="text-5xl sm:text-6xl font-black text-[#1A73E8] tracking-tight">
                STT {String(createdAppointment.queueNumber).padStart(2, '0')}
              </p>
              <p className="text-xs text-slate-500 pt-1">
                Khung giờ khám dự kiến: <strong>{createdAppointment.timeSlot}</strong> (
                {createdAppointment.bookingDate})
              </p>
            </div>

            {/* Appointment Details Grid */}
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-4 text-xs">
              <div className="p-4 bg-white rounded-2xl space-y-2 border border-slate-100 shadow-2xs">
                <p className="text-slate-400 font-semibold uppercase tracking-wider text-[10px]">Cơ sở y tế & Phòng khám</p>
                <p className="font-bold text-slate-900 text-sm flex items-center gap-1.5">
                  <Building2 className="w-4 h-4 text-[#1A73E8] shrink-0" />
                  <span>{createdAppointment.facilityName || (doctor ? doctor.workplace : facility?.name)}</span>
                </p>
                <div className="p-2.5 bg-blue-50/70 border border-blue-100 rounded-xl space-y-1">
                  <p className="font-bold text-[#1A73E8] flex items-center gap-1.5">
                    <Stethoscope className="w-3.5 h-3.5 shrink-0" />
                    <span>{createdAppointment.roomName}</span>
                  </p>
                  <p className="text-slate-600 text-[11px] flex items-center gap-1">
                    <MapPin className="w-3.5 h-3.5 text-slate-400 shrink-0" />
                    <span>{createdAppointment.clinicAddress || (doctor ? doctor.clinicAddress : facility?.address?.full)}</span>
                  </p>
                </div>
                <p className="text-slate-500 pt-1">
                  Dịch vụ: <span className="font-semibold text-slate-800">{createdAppointment.serviceName}</span>
                </p>
              </div>

              <div className="p-4 bg-white rounded-2xl space-y-2 border border-slate-100 shadow-2xs">
                <p className="text-slate-400 font-semibold uppercase tracking-wider text-[10px]">Hồ sơ người khám</p>
                <p className="font-bold text-slate-900 text-sm flex items-center gap-1.5">
                  <UserIcon className="w-3.5 h-3.5 text-slate-400 shrink-0" />
                  <span>{createdAppointment.patientProfile.fullName}</span>
                </p>
                <p className="text-slate-500">
                  SĐT: {createdAppointment.patientProfile.phone} · NS: {createdAppointment.patientProfile.dob}
                </p>
                {createdAppointment.patientProfile.healthInsuranceCode && (
                  <p className="text-emerald-700 font-semibold">
                    Mã thẻ BHYT: {createdAppointment.patientProfile.healthInsuranceCode}
                  </p>
                )}
                {createdAppointment.symptomReason && (
                  <div className="pt-1 border-t border-slate-50">
                    <span className="text-slate-400 text-[11px]">Lý do khám:</span>
                    <p className="text-slate-700 italic text-[11px] mt-0.5">&ldquo;{createdAppointment.symptomReason}&rdquo;</p>
                  </div>
                )}
              </div>
            </div>

            {/* Check-in QR */}
            <div className="flex flex-col sm:flex-row items-center justify-between gap-4 bg-white p-4 rounded-2xl border border-slate-100">
              <div className="text-center sm:text-left text-xs space-y-1">
                <p className="font-bold text-slate-900">Mã QR Check-in tại quầy tiếp đón</p>
                <p className="text-slate-500">
                  Xuất trình mã này cho nhân viên lễ tân khi đến nơi để vào thẳng phòng khám.
                </p>
              </div>
              <div className="p-2 bg-slate-50 rounded-xl border border-slate-100 shrink-0">
                <QRCodeSVG value={createdAppointment.bookingCode} size={90} />
              </div>
            </div>
          </div>

          {/* Action Buttons */}
          <div className="flex flex-wrap items-center justify-center gap-3 pt-2">
            <Button
              variant="outline"
              leftIcon={<Printer className="w-4 h-4" />}
              onClick={() => window.print()}
            >
              In phiếu khám
            </Button>
            <Button
              variant="secondary"
              onClick={() => navigate(ROUTES.accountAppointments())}
            >
              Xem lịch khám của tôi
            </Button>
            <Button
              variant="primary"
              onClick={() => navigate(ROUTES.bookingSuccess(createdAppointment.bookingCode))}
            >
              Xem trang phiếu khám riêng &rarr;
            </Button>
          </div>
        </div>
      )}

      {/* Facility Notice Modal ("Tôi đã hiểu!") */}
      <Modal
        isOpen={showNoticeModal}
        onClose={() => {
          setShowNoticeModal(false);
          setHasDismissedNotice(true);
        }}
        title="Lưu ý trước khi đặt khám"
      >
        <div className="space-y-4 text-xs sm:text-sm text-slate-600">
          <div className="p-4 bg-amber-50 rounded-2xl border border-amber-200 flex items-start gap-3">
            <AlertTriangle className="w-5 h-5 text-amber-600 shrink-0 mt-0.5" />
            <p className="leading-relaxed text-amber-900">
              {facility?.noticeModalContent ||
                'Quý khách vui lòng đến trước giờ hẹn 15 phút tại Quầy tiếp đón Tầng 1 để hoàn tất thủ tục và đo chỉ số sinh hiệu. Mang theo CCCD và thẻ BHYT (nếu có).'}
            </p>
          </div>
          <div className="pt-2 flex justify-end">
            <Button
              variant="primary"
              onClick={() => {
                setShowNoticeModal(false);
                setHasDismissedNotice(true);
              }}
            >
              Tôi đã hiểu!
            </Button>
          </div>
        </div>
      </Modal>

      {/* Add Profile Modal */}
      <Modal
        isOpen={showAddProfileModal}
        onClose={() => setShowAddProfileModal(false)}
        title="Thêm hồ sơ bệnh nhân mới"
      >
        <form onSubmit={handleCreateProfile} className="space-y-4 text-xs">
          <div>
            <label className="block font-bold text-slate-700 mb-1">Họ và tên (*)</label>
            <input
              type="text"
              required
              value={newProfileData.fullName}
              onChange={(e) => setNewProfileData({ ...newProfileData, fullName: e.target.value })}
              className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
              placeholder="Nguyễn Văn A"
            />
          </div>
          <div className="grid grid-cols-2 gap-3">
            <div>
              <label className="block font-bold text-slate-700 mb-1">Ngày sinh (*)</label>
              <input
                type="date"
                required
                value={newProfileData.dob}
                onChange={(e) => setNewProfileData({ ...newProfileData, dob: e.target.value })}
                className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
              />
            </div>
            <div>
              <label className="block font-bold text-slate-700 mb-1">Giới tính (*)</label>
              <select
                value={newProfileData.gender}
                onChange={(e) =>
                  setNewProfileData({ ...newProfileData, gender: e.target.value as any })
                }
                className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
              >
                <option value="NAM">Nam</option>
                <option value="NU">Nữ</option>
                <option value="KHAC">Khác</option>
              </select>
            </div>
          </div>
          <div className="grid grid-cols-2 gap-3">
            <div>
              <label className="block font-bold text-slate-700 mb-1">Số điện thoại (*)</label>
              <input
                type="tel"
                required
                value={newProfileData.phone}
                onChange={(e) => setNewProfileData({ ...newProfileData, phone: e.target.value })}
                className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
                placeholder="0912345678"
              />
            </div>
            <div>
              <label className="block font-bold text-slate-700 mb-1">Mối quan hệ (*)</label>
              <select
                value={newProfileData.relationship}
                onChange={(e) =>
                  setNewProfileData({ ...newProfileData, relationship: e.target.value as any })
                }
                className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
              >
                <option value="BAN_THAN">Bản thân</option>
                <option value="CON_CAI">Con cái (Nhi)</option>
                <option value="BO_ME">Bố mẹ</option>
                <option value="VO_CHONG">Vợ / Chồng</option>
                <option value="NGUOI_THAN">Người thân khác</option>
              </select>
            </div>
          </div>
          <div className="grid grid-cols-2 gap-3">
            <div>
              <label className="block font-bold text-slate-700 mb-1">CCCD / Định danh</label>
              <input
                type="text"
                value={newProfileData.identityCard}
                onChange={(e) =>
                  setNewProfileData({ ...newProfileData, identityCard: e.target.value })
                }
                className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
                placeholder="12 chữ số"
              />
            </div>
            <div>
              <label className="block font-bold text-slate-700 mb-1">Mã thẻ BHYT</label>
              <input
                type="text"
                value={newProfileData.healthInsuranceCode}
                onChange={(e) =>
                  setNewProfileData({ ...newProfileData, healthInsuranceCode: e.target.value })
                }
                className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
                placeholder="GD479..."
              />
            </div>
          </div>
          <div className="pt-2 flex justify-end gap-2">
            <Button variant="outline" type="button" onClick={() => setShowAddProfileModal(false)}>
              Hủy
            </Button>
            <Button variant="primary" type="submit">
              Lưu hồ sơ
            </Button>
          </div>
        </form>
      </Modal>

      {/* Login Prompt Modal (Direct Quick Sign-in so user never loses their step!) */}
      <Modal
        isOpen={showLoginModal}
        onClose={() => setShowLoginModal(false)}
        title="Đăng nhập tài khoản Bệnh nhân"
      >
        <div className="space-y-4 text-center">
          <p className="text-xs text-slate-600">
            Đăng nhập để liên kết hồ sơ bệnh nhân và lưu trữ phiếu khám điện tử có số thứ tự.
          </p>
          <div className="pt-2 flex flex-col gap-2.5">
            <Button
              variant="outline"
              className="w-full"
              onClick={() => {
                setShowLoginModal(false);
                navigate(ROUTES.login());
              }}
            >
              Chuyển đến trang Đăng nhập chính
            </Button>
          </div>
        </div>
      </Modal>
    </div>
  );
};
