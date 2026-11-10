import { Appointment } from '../types';

export const INITIAL_APPOINTMENTS: Appointment[] = [
  {
    id: 'apt-001',
    bookingCode: 'MDB-2611-0001',
    queueNumber: 3,
    patientProfile: {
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
    bookingForType: 'DOCTOR',
    doctorId: 'bs-nguyen-van-an',
    facilityId: 'bv-medicare-saigon',
    specialtyId: 'tim-mach',
    serviceName: 'Khám Nội Tim Mạch Chuyên Gia',
    bookingDate: '2026-11-04',
    timeSlot: '08:30 - 09:00',
    shift: 'MORNING',
    roomName: 'Phòng 204 - Khu Khám Chuyên Gia A',
    symptomReason: 'Hồi hộp đánh trống ngực khi vận động mạnh, huyết áp đo ở nhà dao động 145/95 mmHg.',
    consultationFee: 450000,
    serviceFee: 20000,
    totalAmount: 470000,
    paymentMethod: 'VNPAY',
    paymentStatus: 'PAID',
    status: 'CONFIRMED',
    createdAt: '2026-11-02T09:30:00Z',
    notes: 'Bệnh nhân tái khám định kỳ'
  },
  {
    id: 'apt-002',
    bookingCode: 'MDB-2611-0002',
    queueNumber: 7,
    patientProfile: {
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
    bookingForType: 'DOCTOR',
    doctorId: 'bs-vu-dinh-hai',
    facilityId: 'pk-co-xuong-khop-drknee',
    specialtyId: 'co-xuong-khop',
    serviceName: 'Khám Thoái Hóa Khớp Gối & Cột Sống',
    bookingDate: '2026-11-05',
    timeSlot: '09:30 - 10:00',
    shift: 'MORNING',
    roomName: 'Phòng Khám Khớp 102',
    symptomReason: 'Đau buốt 2 đầu gối khi lên xuống cầu thang, lục khục khớp buổi sáng.',
    consultationFee: 450000,
    serviceFee: 20000,
    totalAmount: 470000,
    paymentMethod: 'MOMO',
    paymentStatus: 'PAID',
    status: 'CONFIRMED',
    createdAt: '2026-11-01T14:15:00Z'
  },
  {
    id: 'apt-003',
    bookingCode: 'MDB-2610-0089',
    queueNumber: 12,
    patientProfile: {
      id: 'prof-child',
      userId: 'user-patient-demo',
      fullName: 'Nguyễn Minh Khang (Bé Bon)',
      dob: '2021-09-12',
      gender: 'NAM',
      phone: '0912345678',
      address: {
        province: 'TP. Hồ Chí Minh',
        district: 'Quận 3',
        ward: 'Phường Võ Thị Sáu',
        street: '124 Điện Biên Phủ'
      },
      relationship: 'CON_CAI',
      weight: 16.5,
      height: 102
    },
    bookingForType: 'DOCTOR',
    doctorId: 'bs-le-hoang-minh',
    facilityId: 'bv-nhi-dong-tp',
    specialtyId: 'nhi-khoa',
    serviceName: 'Khám Nhi Hô Hấp',
    bookingDate: '2026-10-25',
    timeSlot: '14:00 - 14:30',
    shift: 'AFTERNOON',
    roomName: 'Phòng Nhi 15 - Khoa Khám Nhi',
    symptomReason: 'Bé ho đờm 3 ngày, sốt nhẹ 38 độ về đêm.',
    consultationFee: 300000,
    serviceFee: 20000,
    totalAmount: 320000,
    paymentMethod: 'ATM_CARD',
    paymentStatus: 'PAID',
    status: 'COMPLETED',
    prescriptionSummary: 'Viêm mũi họng cấp. Khí dung NaCl 0.9%, siro thảo dược ho, hạ sốt khi T > 38.5C.',
    createdAt: '2026-10-24T18:00:00Z'
  }
];

// Helper to generate remaining appointments to total 150 records
const SAMPLE_PATIENT_NAMES = [
  'Trần Văn Dũng', 'Lê Thị Mai', 'Hoàng Minh Tuấn', 'Vũ Thị Ngọc', 'Đỗ Quang Vinh',
  'Huỳnh Thanh Nhã', 'Phạm Quốc Hùng', 'Bùi Bích Thảo', 'Nguyễn Thị Kim Ngân', 'Đặng Hoài Nam',
  'Ngô Thu Thủy', 'Lý Gia Hân', 'Dương Khắc Tiệp', 'Cao Thái Hà', 'Trịnh Đình Quang'
];

const DOCTOR_IDS = [
  'bs-nguyen-van-an', 'bs-tran-thi-mai-huong', 'bs-le-hoang-minh', 'bs-pham-thi-ngoc-anh',
  'bs-vo-quoc-tuan', 'bs-vu-dinh-hai', 'bs-dang-thu-thao', 'bs-ngo-duc-thang'
];

const FACILITY_IDS = [
  'bv-medicare-saigon', 'bv-an-khang', 'bv-minh-tam', 'bv-hanh-phuc',
  'pk-phuc-an', 'pk-anh-duong', 'pk-da-lieu-saigon', 'pk-co-xuong-khop-drknee', 'tc-medivac-tan-binh'
];

const STATUSES: ('CONFIRMED' | 'CHECKED_IN' | 'IN_CONSULTATION' | 'COMPLETED' | 'CANCELLED' | 'NO_SHOW')[] = [
  'CONFIRMED', 'CHECKED_IN', 'IN_CONSULTATION', 'COMPLETED', 'COMPLETED', 'CANCELLED'
];

const PAYMENT_METHODS: ('MOMO' | 'ZALOPAY' | 'VNPAY' | 'ATM_CARD' | 'AT_FACILITY')[] = [
  'VNPAY', 'MOMO', 'ZALOPAY', 'ATM_CARD', 'AT_FACILITY'
];

const TIME_SLOTS = [
  '07:30 - 08:00', '08:00 - 08:30', '08:30 - 09:00', '09:00 - 09:30', '09:30 - 10:00',
  '10:00 - 10:30', '10:30 - 11:00', '13:30 - 14:00', '14:00 - 14:30', '14:30 - 15:00',
  '15:00 - 15:30', '15:30 - 16:00'
];

for (let i = 4; i <= 150; i++) {
  const isPast = i > 40;
  const pName = SAMPLE_PATIENT_NAMES[i % SAMPLE_PATIENT_NAMES.length];
  const docId = DOCTOR_IDS[i % DOCTOR_IDS.length];
  const facId = FACILITY_IDS[i % FACILITY_IDS.length];
  const timeSlot = TIME_SLOTS[i % TIME_SLOTS.length];
  const shift = timeSlot.startsWith('13') || timeSlot.startsWith('14') || timeSlot.startsWith('15') ? 'AFTERNOON' : 'MORNING';
  const payMethod = PAYMENT_METHODS[i % PAYMENT_METHODS.length];
  const status = isPast ? (i % 8 === 0 ? 'CANCELLED' : i % 15 === 0 ? 'NO_SHOW' : 'COMPLETED') : STATUSES[i % STATUSES.length];
  const fee = 300000 + (i % 5) * 50000;
  
  // Date calculation
  const dayOffset = isPast ? -((i % 25) + 1) : (i % 12);
  const targetDate = new Date();
  targetDate.setDate(targetDate.getDate() + dayOffset);
  const dateStr = targetDate.toISOString().split('T')[0];

  INITIAL_APPOINTMENTS.push({
    id: `apt-${String(i).padStart(3, '0')}`,
    bookingCode: `MDB-${dateStr.replace(/-/g, '').slice(2)}-${String(i).padStart(4, '0')}`,
    queueNumber: (i % 25) + 1,
    patientProfile: {
      id: `prof-gen-${i}`,
      userId: `user-gen-${i % 20}`,
      fullName: pName,
      dob: `198${(i % 10)}-0${(i % 9) + 1}-1${(i % 8)}`,
      gender: i % 2 === 0 ? 'NU' : 'NAM',
      phone: `09${(80000000 + i * 179).toString().slice(0, 8)}`,
      identityCard: `079${(180000000 + i * 231).toString().slice(0, 9)}`,
      address: {
        province: 'TP. Hồ Chí Minh',
        district: 'Quận 1',
        ward: 'Phường Bến Nghé',
        street: 'Số 45 Lê Duẩn'
      },
      relationship: 'BAN_THAN'
    },
    bookingForType: 'DOCTOR',
    doctorId: docId,
    facilityId: facId,
    specialtyId: 'tim-mach',
    serviceName: 'Khám Chuyên Khoa Theo Yêu Cầu',
    bookingDate: dateStr,
    timeSlot,
    shift,
    roomName: `Phòng khám ${(i % 12) + 101}`,
    symptomReason: 'Định kỳ theo dõi sức khỏe hoặc có triệu chứng khó chịu kéo dài.',
    consultationFee: fee,
    serviceFee: 20000,
    totalAmount: fee + 20000,
    paymentMethod: payMethod,
    paymentStatus: status === 'CANCELLED' ? (payMethod === 'AT_FACILITY' ? 'UNPAID' : 'REFUNDED') : 'PAID',
    status,
    cancelReason: status === 'CANCELLED' ? 'Bận đột xuất việc gia đình' : undefined,
    createdAt: new Date(targetDate.getTime() - 86400000 * 2).toISOString(),
    notes: 'Đặt hẹn trực tuyến qua MediBook Web'
  });
}
