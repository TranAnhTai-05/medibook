import { User, PatientProfile } from '../types';

const DEMO_USERS: User[] = [
  {
    id: 'user-patient-demo',
    email: 'benhnhan@demo.vn',
    name: 'Nguyễn Thanh Tùng',
    phone: '0912345678',
    role: 'PATIENT',
    avatar: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150&auto=format&fit=crop&q=80',
    status: 'active',
    password: 'Patient@123',
    tempPassword: 'Patient@123',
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
    status: 'active',
    password: 'Doctor@123',
    tempPassword: 'Doctor@123',
    createdAt: '2026-01-05T08:00:00Z'
  },
  {
    id: 'user-doc-maihuong',
    email: 'bs.maihuong@medibook.vn',
    name: 'TS. BS Trần Thị Mai Hương',
    phone: '0981112233',
    role: 'DOCTOR',
    avatar: 'https://images.unsplash.com/photo-1594824813637-881b7e4368dd?w=150&auto=format&fit=crop&q=80',
    doctorId: 'bs-tran-thi-mai-huong',
    facilityId: 'bv-medicare-saigon',
    status: 'active',
    password: 'Doctor@123',
    tempPassword: 'Doctor@123',
    createdAt: '2026-01-06T08:00:00Z'
  },
  {
    id: 'user-doc-hoangminh',
    email: 'bs.hoangminh@medibook.vn',
    name: 'BS. CKII Lê Hoàng Minh',
    phone: '0982223344',
    role: 'DOCTOR',
    avatar: 'https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=150&auto=format&fit=crop&q=80',
    doctorId: 'bs-le-hoang-minh',
    facilityId: 'bv-minh-tam',
    status: 'active',
    password: 'Doctor@123',
    tempPassword: 'Doctor@123',
    createdAt: '2026-01-07T08:00:00Z'
  },
  {
    id: 'user-doc-ngocanh',
    email: 'bs.ngocanh@medibook.vn',
    name: 'ThS. BS Phạm Thị Ngọc Ánh',
    phone: '0983334455',
    role: 'DOCTOR',
    avatar: 'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=150&auto=format&fit=crop&q=80',
    doctorId: 'bs-pham-thi-ngoc-anh',
    facilityId: 'bv-medicare-saigon',
    status: 'active',
    password: 'Doctor@123',
    tempPassword: 'Doctor@123',
    createdAt: '2026-01-08T08:00:00Z'
  },
  {
    id: 'user-doc-quoctuan',
    email: 'bs.quoctuan@medibook.vn',
    name: 'PGS. TS. BS Võ Quốc Tuấn',
    phone: '0984445566',
    role: 'DOCTOR',
    avatar: 'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?w=150&auto=format&fit=crop&q=80',
    doctorId: 'bs-vo-quoc-tuan',
    facilityId: 'bv-minh-tam',
    status: 'active',
    password: 'Doctor@123',
    tempPassword: 'Doctor@123',
    createdAt: '2026-01-09T08:00:00Z'
  },
  {
    id: 'user-doc-dinhhai',
    email: 'bs.dinhhai@medibook.vn',
    name: 'TS. BS Vũ Đình Hải',
    phone: '0985556677',
    role: 'DOCTOR',
    avatar: 'https://images.unsplash.com/photo-1582750433449-648ed127bb54?w=150&auto=format&fit=crop&q=80',
    doctorId: 'bs-vu-dinh-hai',
    facilityId: 'pk-co-xuong-khop-drknee',
    status: 'active',
    password: 'Doctor@123',
    tempPassword: 'Doctor@123',
    createdAt: '2026-01-10T08:00:00Z'
  },
  {
    id: 'user-doc-thuthao',
    email: 'bs.thuthao@medibook.vn',
    name: 'BS. CKI Đặng Thu Thảo',
    phone: '0986667788',
    role: 'DOCTOR',
    avatar: 'https://images.unsplash.com/photo-1651008376811-b90baee60c1f?w=150&auto=format&fit=crop&q=80',
    doctorId: 'bs-dang-thu-thao',
    facilityId: 'pk-tai-mui-hong-achau',
    status: 'active',
    password: 'Doctor@123',
    tempPassword: 'Doctor@123',
    createdAt: '2026-01-11T08:00:00Z'
  },
  {
    id: 'user-doc-ducthang',
    email: 'bs.ducthang@medibook.vn',
    name: 'TS. BS Ngô Đức Thắng',
    phone: '0987778899',
    role: 'DOCTOR',
    avatar: 'https://images.unsplash.com/photo-1579684385127-1ef15d508118?w=150&auto=format&fit=crop&q=80',
    doctorId: 'bs-ngo-duc-thang',
    facilityId: 'bv-bach-khoa',
    status: 'active',
    password: 'Doctor@123',
    tempPassword: 'Doctor@123',
    createdAt: '2026-01-12T08:00:00Z'
  },
  {
    id: 'user-facility-demo',
    email: 'coso@demo.vn',
    name: 'Ban Quản Trị MediCare Sài Gòn',
    phone: '0901234567',
    role: 'FACILITY_ADMIN',
    avatar: 'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?w=150&auto=format&fit=crop&q=80',
    facilityId: 'bv-medicare-saigon',
    status: 'active',
    password: 'Coso@123',
    tempPassword: 'Coso@123',
    createdAt: '2026-01-02T08:00:00Z'
  },
  {
    id: 'user-editor-demo',
    email: 'bientap@demo.vn',
    name: 'Trần Bích Thủy (Biên tập viên)',
    phone: '0933445566',
    role: 'EDITOR',
    avatar: 'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=150&auto=format&fit=crop&q=80',
    status: 'active',
    password: 'Editor@123',
    tempPassword: 'Editor@123',
    createdAt: '2026-01-08T08:00:00Z'
  },
  {
    id: 'user-admin-demo',
    email: 'admin@demo.vn',
    name: 'Quản Trị Viên Hệ Thống (Super Admin)',
    phone: '0909999999',
    role: 'SUPER_ADMIN',
    avatar: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&auto=format&fit=crop&q=80',
    status: 'active',
    password: 'Admin@123',
    tempPassword: 'Admin@123',
    createdAt: '2025-12-01T08:00:00Z'
  }
];

const LAST_NAMES = [
  'Nguyễn', 'Trần', 'Lê', 'Phạm', 'Hoàng', 'Huỳnh', 'Phan', 'Vũ',
  'Võ', 'Đặng', 'Bùi', 'Đỗ', 'Hồ', 'Ngô', 'Dương', 'Lý'
];

const MIDDLE_NAMES = [
  'Văn', 'Thị', 'Minh', 'Thanh', 'Quốc', 'Ngọc', 'Hoàng', 'Gia', 'Đức', 'Anh'
];

const FIRST_NAMES = [
  'An', 'Bình', 'Châu', 'Dũng', 'Dương', 'Giang', 'Hà', 'Hải', 'Hân', 'Hiếu',
  'Hòa', 'Hùng', 'Hương', 'Khang', 'Khánh', 'Khoa', 'Lan', 'Linh', 'Long', 'Mai',
  'Minh', 'My', 'Nam', 'Nga', 'Ngọc', 'Nhi', 'Nhung', 'Phong', 'Phúc', 'Phương',
  'Quân', 'Quang', 'Quỳnh', 'Sơn', 'Tài', 'Tâm', 'Tân', 'Thảo', 'Thắng', 'Thịnh',
  'Thu', 'Thủy', 'Tiên', 'Toàn', 'Trang', 'Trí', 'Trinh', 'Trung', 'Tú', 'Tuấn',
  'Tùng', 'Uyên', 'Vân', 'Việt', 'Vinh', 'Vy', 'Yến'
];

const PHONE_PREFIXES = ['090', '091', '093', '096', '097', '098', '032', '035', '070', '083'];

function generateBulkUsers(count: number): User[] {
  const list: User[] = [];
  const baseTime = Date.UTC(2026, 0, 1, 8, 0, 0);

  for (let i = 1; i <= count; i++) {
    const padded = String(i).padStart(4, '0');
    const lastName = LAST_NAMES[(i * 3) % LAST_NAMES.length];
    const middleName = MIDDLE_NAMES[(i * 7) % MIDDLE_NAMES.length];
    const firstName = FIRST_NAMES[(i * 11) % FIRST_NAMES.length];
    const fullName = `${lastName} ${middleName} ${firstName}`;

    const prefix = PHONE_PREFIXES[i % PHONE_PREFIXES.length];
    const suffix = String(1000000 + i).slice(-7);
    const createdAt = new Date(baseTime + i * 3600 * 1000).toISOString();

    list.push({
      id: `user-${padded}`,
      email: `khachhang.${padded}@medibook.vn`,
      name: fullName,
      phone: `${prefix}${suffix}`,
      role: 'PATIENT',
      avatar: '',
      status: i % 35 === 0 ? 'locked' : 'active',
      createdAt
    });
  }

  return list;
}

export const INITIAL_USERS: User[] = [...DEMO_USERS, ...generateBulkUsers(1000)];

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
