import { User, PatientProfile } from '../types';

export const INITIAL_USERS: User[] = [
  {
    id: 'user-patient-demo',
    email: 'benhnhan@demo.vn',
    name: 'Nguyễn Thanh Tùng',
    phone: '0912345678',
    role: 'PATIENT',
    avatar: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150&auto=format&fit=crop&q=80',
    createdAt: '2026-01-10T08:00:00Z'
  },
  {
    id: 'user-doctor-demo',
    email: 'bacsi@demo.vn',
    name: 'PGS. TS. BS Nguyễn Văn An',
    phone: '0987654321',
    role: 'DOCTOR',
    avatar: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80',
    doctorId: 'bs-nguyen-van-an',
    facilityId: 'bv-medicare-saigon',
    createdAt: '2026-01-05T08:00:00Z'
  },
  {
    id: 'user-facility-demo',
    email: 'coso@demo.vn',
    name: 'Ban Quản Trị MediCare Sài Gòn',
    phone: '0901234567',
    role: 'FACILITY_ADMIN',
    avatar: 'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?w=150&auto=format&fit=crop&q=80',
    facilityId: 'bv-medicare-saigon',
    createdAt: '2026-01-02T08:00:00Z'
  },
  {
    id: 'user-editor-demo',
    email: 'bientap@demo.vn',
    name: 'Trần Bích Thủy (Biên tập viên)',
    phone: '0933445566',
    role: 'EDITOR',
    avatar: 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=150&auto=format&fit=crop&q=80',
    createdAt: '2026-01-08T08:00:00Z'
  },
  {
    id: 'user-admin-demo',
    email: 'admin@demo.vn',
    name: 'Quản Trị Viên Hệ Thống (Super Admin)',
    phone: '0909999999',
    role: 'SUPER_ADMIN',
    avatar: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&auto=format&fit=crop&q=80',
    createdAt: '2025-12-01T08:00:00Z'
  }
];

// Initial profiles linked to demo patient user
export const INITIAL_PATIENT_PROFILES: PatientProfile[] = [
  {
    id: 'prof-self',
    userId: 'user-patient-demo',
    fullName: 'Nguyễn Thanh Tùng',
    dob: '1988-06-15',
    gender: 'NAM',
    phone: '0912345678',
    identityCard: '079088001234',
    healthInsuranceCode: 'DN4790123456789',
    address: {
      province: 'TP. Hồ Chí Minh',
      district: 'Quận 3',
      ward: 'Phường Võ Thị Sáu',
      street: '124 Điện Biên Phủ'
    },
    relationship: 'BAN_THAN',
    weight: 68,
    height: 172
  },
  {
    id: 'prof-mom',
    userId: 'user-patient-demo',
    fullName: 'Lê Thị Thu Cúc',
    dob: '1960-03-20',
    gender: 'NU',
    phone: '0913888999',
    identityCard: '079160005678',
    healthInsuranceCode: 'HT3791600056789',
    address: {
      province: 'TP. Hồ Chí Minh',
      district: 'Quận 3',
      ward: 'Phường Võ Thị Sáu',
      street: '124 Điện Biên Phủ'
    },
    relationship: 'BO_ME',
    weight: 55,
    height: 156
  },
  {
    id: 'prof-child',
    userId: 'user-patient-demo',
    fullName: 'Nguyễn Minh Khang (Bé Bon)',
    dob: '2021-09-12',
    gender: 'NAM',
    phone: '0912345678',
    healthInsuranceCode: 'TE1792100099887',
    address: {
      province: 'TP. Hồ Chí Minh',
      district: 'Quận 3',
      ward: 'Phường Võ Thị Sáu',
      street: '124 Điện Biên Phủ'
    },
    relationship: 'CON_CAI',
    weight: 16.5,
    height: 102
  }
];
