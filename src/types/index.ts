export type UserRole = 'PATIENT' | 'DOCTOR' | 'FACILITY_ADMIN' | 'EDITOR' | 'SUPER_ADMIN';

export interface User {
  id: string;
  email: string;
  name: string;
  phone: string;
  role: UserRole;
  avatar: string;
  status?: 'active' | 'locked';
  facilityId?: string; // If FACILITY_ADMIN
  doctorId?: string; // If DOCTOR
  password?: string;
  tempPassword?: string;
  mustChangePassword?: boolean;
  createdAt: string;
}

export interface AppNotification {
  id: string;
  toUid: string;
  type: string;
  title: string;
  body: string;
  link?: string;
  read: boolean;
  createdAt: string;
}

export interface PatientProfile {
  id: string;
  userId: string;
  fullName: string;
  dob: string; // YYYY-MM-DD
  gender: 'NAM' | 'NU' | 'KHAC';
  phone: string;
  identityCard?: string;
  healthInsuranceCode?: string;
  address: {
    province: string;
    district: string;
    ward: string;
    street: string;
  };
  relationship: 'BAN_THAN' | 'BO_ME' | 'CON_CAI' | 'VO_CHONG' | 'NGUOI_THAN';
  weight?: number;
  height?: number;
}

export type FacilityType = 'HOSPITAL' | 'CLINIC' | 'VACCINATION';

export interface WorkingHour {
  label: string;
  time: string;
}

export interface HotlineInfo {
  label: string;
  number: string;
}

export interface MedicalService {
  id: string;
  name: string;
  category: string;
  price: number;
  durationMinutes: number;
  bhyt: boolean;
  description?: string;
}

export interface Facility {
  id: string;
  slug: string;
  type: FacilityType;
  name: string;
  slogan: string;
  logo: string;
  coverImage: string;
  images: string[];
  address: {
    full: string;
    province: string;
    district: string;
    ward: string;
    coordinates: { lat: number; lng: number };
  };
  workingHours: WorkingHour[];
  hotlines: HotlineInfo[];
  specialtyIds: string[];
  services: MedicalService[];
  noticeModalContent?: string;
  intro: string;
  rating: number;
  reviewCount: number;
  isFeaturedHome: boolean;
  adminUserId?: string;
}

export interface Doctor {
  id: string;
  slug: string;
  title: 'BS' | 'BS. CKI' | 'BS. CKII' | 'ThS. BS' | 'TS. BS' | 'PGS. TS. BS' | 'GS. TS. BS';
  fullName: string;
  gender: 'NAM' | 'NU';
  avatar: string;
  experienceYears: number;
  position: string;
  workplace: string;
  facilityId?: string;
  facilityProvince?: string;
  userId?: string;
  email?: string;
  accountPassword?: string;
  tempPassword?: string;
  clinicAddress: string;
  specialtyIds: string[];
  diseasesTreated: string[];
  intro: string;
  training: { year: string; title: string; institution: string }[];
  experience: { period: string; role: string; workplace: string }[];
  awards: { year: string; title: string }[];
  price: number;
  onlinePrice?: number;
  bookingNotice?: string;
  rating: number;
  reviewCount: number;
  isVerified: boolean;
  isFeaturedHome: boolean;
  isFeatured?: boolean;
  isOnlineConsultAvailable: boolean;
  isOnlineNow: boolean;
  status: 'ACTIVE' | 'PENDING' | 'SUSPENDED';
  consultationsCount: number;
  createdAt?: string;
  updatedAt?: string;
}

export interface Specialty {
  id: string;
  slug: string;
  name: string;
  iconName: string;
  colorBg: string;
  description: string;
  order: number;
  showHome: boolean;
  doctorCount: number;
}

export type AppointmentStatus =
  | 'CONFIRMED'
  | 'CHECKED_IN'
  | 'IN_CONSULTATION'
  | 'COMPLETED'
  | 'CANCELLED'
  | 'NO_SHOW';

export type PaymentMethod =
  | 'MOMO'
  | 'ZALOPAY'
  | 'VNPAY'
  | 'ATM_CARD'
  | 'AT_FACILITY';

export type PaymentStatus = 'UNPAID' | 'PAID' | 'REFUNDED';

export interface Appointment {
  id: string;
  bookingCode: string;
  queueNumber: number;
  patientProfile: PatientProfile;
  bookingForType: 'DOCTOR' | 'FACILITY' | 'VACCINATION';
  doctorId?: string;
  facilityId?: string;
  specialtyId?: string;
  serviceId?: string;
  serviceName: string;
  bookingDate: string; // YYYY-MM-DD
  timeSlot: string; // e.g. "08:00 - 08:30"
  shift: 'MORNING' | 'AFTERNOON';
  roomName: string;
  facilityName?: string;
  clinicAddress?: string;
  doctorName?: string;
  symptomReason: string;
  attachmentUrls?: string[];
  consultationFee: number;
  serviceFee: number;
  totalAmount: number;
  paymentMethod: PaymentMethod;
  paymentStatus: PaymentStatus;
  status: AppointmentStatus;
  cancelReason?: string;
  cancelledAt?: string;
  notes?: string;
  createdAt: string;
  prescriptionSummary?: string;
}

export interface Review {
  id: string;
  targetType: 'DOCTOR' | 'FACILITY';
  targetId: string;
  authorName: string;
  rating: number;
  comment: string;
  createdAt: string;
  isApproved: boolean;
  reply?: string;
}

export interface OnlineConsultationSession {
  id: string;
  doctorId: string;
  patientId: string;
  patientName: string;
  type: 'CHAT' | 'VIDEO';
  status: 'WAITING' | 'IN_PROGRESS' | 'COMPLETED' | 'CANCELLED';
  price: number;
  createdAt: string;
  messages: {
    id: string;
    sender: 'PATIENT' | 'DOCTOR';
    content: string;
    timestamp: string;
    isRead: boolean;
    attachmentUrl?: string;
  }[];
}

export interface MedicalExpert {
  id: string;
  slug: string;
  name: string;
  title: string;
  specialty: string;
  avatar: string;
  bio: string;
  workplace: string;
  publishedArticlesCount: number;
}

export interface NewsArticle {
  id: string;
  slug: string;
  title: string;
  summary: string;
  content: string;
  category: 'THUOC' | 'DUOC_LIEU' | 'BENH' | 'CO_THE' | 'TIN_TUC';
  coverImage: string;
  authorName: string;
  medicalReviewer: {
    name: string;
    title: string;
    avatar: string;
  };
  updatedAt: string;
  tags: string[];
  views: number;
  status: 'DRAFT' | 'PENDING' | 'PUBLISHED' | 'SCHEDULED';
  references: string[];
}

export interface Vaccine {
  id: string;
  name: string;
  diseasePrevention: string;
  originCountry: string;
  targetAge: string;
  price: number;
  stockByCenter: Record<string, number>;
}

export interface HomeSectionConfig {
  id: string;
  name: string;
  enabled: boolean;
  order: number;
}

export interface AuditLog {
  id: string;
  timestamp: string;
  userEmail: string;
  userRole: UserRole;
  action: string;
  module: string;
  details: string;
}

export interface SystemSetting {
  companyName: string;
  hotline: string;
  workingHours: string;
  email: string;
  address: string;
  businessLicense: string;
  editorInCharge: string;
  cancellationHoursLimit: number;
  convenienceFee: number;
  reservationTimeoutMinutes: number;
  enabledPaymentMethods: Record<PaymentMethod, boolean>;
  isMaintenanceMode: boolean;
}
