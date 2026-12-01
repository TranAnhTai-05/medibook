import { Facility } from '../types';
import { generateFacilityLogoSvg } from '../lib/svgLogo';
import {
  HOSPITAL_COVERS,
  CLINIC_COVERS,
  CLINIC_COVER_DENTAL,
  buildFacilityGallery
} from './images';
import { EXTRA_HOSPITALS } from './extraHospitals';

/**
 * Danh sách Cơ sở Y tế MediBook (100% tên thương hiệu hư cấu):
 * - 8 Bệnh viện đa khoa & chuyên khoa
 * - 15 Phòng khám chuyên sâu
 * - 3 Trung tâm Tiêm chủng
 * Ảnh bìa ngoại cảnh/nội thất và thư viện 6 ảnh chi tiết đều từ nguồn Unsplash bản quyền miễn phí.
 */
export const INITIAL_FACILITIES: Facility[] = [
  // ================= 8 BỆNH VIỆN =================
  {
    id: 'bv-medicare-saigon',
    slug: 'bv-medicare-saigon',
    type: 'HOSPITAL',
    name: 'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn',
    slogan: 'Chuẩn mực quốc tế - Chăm sóc tận tâm',
    logo: generateFacilityLogoSvg('Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn', 1),
    coverImage: HOSPITAL_COVERS[0],
    images: buildFacilityGallery(HOSPITAL_COVERS[0], 0),
    address: {
      full: 'Số 182 Nguyễn Đình Chiểu, Phường Võ Thị Sáu, Quận 3, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'Quận 3',
      ward: 'Phường Võ Thị Sáu',
      coordinates: { lat: 10.7769, lng: 106.6908 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '07:00 - 11:30' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:00 - 16:30' },
      { label: 'Thứ 7 & Chủ nhật:', time: '07:30 - 12:00' },
      { label: 'Khoa Cấp cứu tiếp nhận:', time: 'Trực 24/7' }
    ],
    hotlines: [
      { label: 'Tổng đài đặt khám', number: '1900 2805' },
      { label: 'Cấp cứu 24/7', number: '028 3930 1115' }
    ],
    specialtyIds: ['tim-mach', 'tieu-hoa', 'san-phu-khoa', 'nhi-khoa', 'co-xuong-khop', 'ung-buou', 'chan-thuong-chinh-hinh'],
    services: [
      { id: 'srv-1', name: 'Khám Nội Tim mạch chuyên sâu', category: 'Khám chuyên khoa', price: 350000, durationMinutes: 20, bhyt: true },
      { id: 'srv-2', name: 'Nội soi thực quản - dạ dày gây mê', category: 'Nội soi chẩn đoán', price: 1850000, durationMinutes: 45, bhyt: true },
      { id: 'srv-3', name: 'Khám thai định kỳ & Siêu âm 4D', category: 'Sản phụ khoa', price: 450000, durationMinutes: 25, bhyt: false },
      { id: 'srv-4', name: 'Chụp MRI toàn thân 3.0 Tesla', category: 'Chẩn đoán hình ảnh', price: 3200000, durationMinutes: 40, bhyt: true }
    ],
    noticeModalContent: 'Quý khách vui lòng đến trước giờ hẹn 15 phút tại Quầy tiếp đón Tầng 1 (Khu A) để hoàn tất thủ tục và đo chỉ số sinh hiệu. Mang theo CCCD và thẻ BHYT (nếu có).',
    intro: 'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn là bệnh viện đa khoa hạng 1 với trang thiết bị tối tân nhập khẩu từ Đức và Mỹ, hội tụ các chuyên gia đầu ngành trong và ngoài nước.',
    rating: 4.9,
    reviewCount: 384,
    isFeaturedHome: true
  },
  {
    id: 'bv-an-khang',
    slug: 'bv-an-khang',
    type: 'HOSPITAL',
    name: 'Bệnh viện Đa khoa An Khang',
    slogan: 'Chuyên gia hàng đầu - Phục vụ chu đáo',
    logo: generateFacilityLogoSvg('Bệnh viện Đa khoa An Khang', 2),
    coverImage: HOSPITAL_COVERS[1],
    images: buildFacilityGallery(HOSPITAL_COVERS[1], 1),
    address: {
      full: 'Số 48 Phổ Quang, Phường 2, Quận Tân Bình, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'Quận Tân Bình',
      ward: 'Phường 2',
      coordinates: { lat: 10.8034, lng: 106.6661 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '07:00 - 11:30' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:30 - 16:30' },
      { label: 'Thứ 7, Buổi sáng:', time: '07:00 - 12:00' },
      { label: 'Cấp cứu & Sản phụ khoa:', time: 'Trực 24/24' }
    ],
    hotlines: [
      { label: 'Đặt hẹn khám An Khang', number: '028 7102 6789' }
    ],
    specialtyIds: ['vo-sinh-hiem-muon', 'san-phu-khoa', 'nhi-khoa', 'co-xuong-khop', 'tim-mach'],
    services: [
      { id: 'srv-ak-1', name: 'Khám & Tư vấn Hiếm muộn IVF', category: 'Hỗ trợ sinh sản', price: 500000, durationMinutes: 30, bhyt: false },
      { id: 'srv-ak-2', name: 'Khám Cơ xương khớp & đo mật độ xương', category: 'Cơ xương khớp', price: 400000, durationMinutes: 20, bhyt: true }
    ],
    noticeModalContent: 'Bệnh viện áp dụng thẻ BHYT toàn quốc không cần giấy chuyển tuyến đối với một số dịch vụ nội trú. Khách hàng vui lòng xuất trình CCCD gắn chip.',
    intro: 'Hệ thống Bệnh viện Đa khoa An Khang quy tụ đội ngũ chuyên gia đầu ngành, làm chủ các kỹ thuật phẫu thuật nội soi và hỗ trợ sinh sản hiện đại.',
    rating: 4.8,
    reviewCount: 420,
    isFeaturedHome: true
  },
  {
    id: 'bv-minh-tam',
    slug: 'bv-minh-tam',
    type: 'HOSPITAL',
    name: 'Bệnh viện Đa khoa Quốc tế Minh Tâm',
    slogan: 'Tiên phong đào tạo - Chuẩn mực y khoa',
    logo: generateFacilityLogoSvg('Bệnh viện Đa khoa Quốc tế Minh Tâm', 3),
    coverImage: HOSPITAL_COVERS[2],
    images: buildFacilityGallery(HOSPITAL_COVERS[2], 2),
    address: {
      full: 'Số 312 Hồng Bàng, Phường 11, Quận 5, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'Quận 5',
      ward: 'Phường 11',
      coordinates: { lat: 10.7554, lng: 106.6582 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '05:00 - 11:30' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:00 - 16:30' },
      { label: 'Thứ 7, Buổi sáng:', time: '05:00 - 11:30' },
      { label: 'Cấp cứu Minh Tâm:', time: 'Trực 24/7' }
    ],
    hotlines: [
      { label: 'CSKH Minh Tâm', number: '1900 7178' }
    ],
    specialtyIds: ['tieu-hoa', 'tim-mach', 'noi-than-kinh', 'tai-mui-hong', 'da-lieu', 'noi-tiet'],
    services: [
      { id: 'srv-mt-1', name: 'Khám chuyên gia Giáo sư / Phó giáo sư', category: 'Khám theo yêu cầu', price: 400000, durationMinutes: 15, bhyt: false },
      { id: 'srv-mt-2', name: 'Nội soi can thiệp đường tiêu hóa', category: 'Nội soi', price: 2100000, durationMinutes: 40, bhyt: true }
    ],
    noticeModalContent: 'Người bệnh đặt lịch trực tuyến qua MediBook sẽ được cấp số thứ tự ưu tiên và vào thẳng phòng khám theo đúng khung giờ hẹn.',
    intro: 'Bệnh viện Đa khoa Quốc tế Minh Tâm là một trong những trung tâm y tế lớn nhất khu vực phía Nam, kết hợp đào tạo học thuật và điều trị chuyên sâu.',
    rating: 4.7,
    reviewCount: 910,
    isFeaturedHome: true
  },
  {
    id: 'bv-hanh-phuc',
    slug: 'bv-hanh-phuc',
    type: 'HOSPITAL',
    name: 'Bệnh viện Phụ sản - Nhi Hạnh Phúc',
    slogan: 'Nâng niu mầm sống - Trao trọn niềm tin',
    logo: generateFacilityLogoSvg('Bệnh viện Phụ sản - Nhi Hạnh Phúc', 4),
    coverImage: HOSPITAL_COVERS[3],
    images: buildFacilityGallery(HOSPITAL_COVERS[3], 3),
    address: {
      full: 'Số 68 Võ Trần Chí, Tân Kiên, Huyện Bình Chánh, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'Huyện Bình Chánh',
      ward: 'Xã Tân Kiên',
      coordinates: { lat: 10.7022, lng: 106.5714 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '07:00 - 11:30' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:00 - 16:30' },
      { label: 'Thứ 7 & CN, Khám ngoài giờ:', time: '07:00 - 16:30' },
      { label: 'Khoa Cấp cứu Nhi:', time: 'Trực 24/7' }
    ],
    hotlines: [
      { label: 'Hotline đặt lịch Nhi', number: '1900 1217' }
    ],
    specialtyIds: ['nhi-khoa', 'dinh-duong', 'ho-hap', 'tam-ly', 'san-phu-khoa'],
    services: [
      { id: 'srv-hp-1', name: 'Khám Nhi tổng quát chất lượng cao', category: 'Nhi khoa', price: 200000, durationMinutes: 20, bhyt: true },
      { id: 'srv-hp-2', name: 'Tư vấn dinh dưỡng chuyên biệt cho trẻ biếng ăn', category: 'Dinh dưỡng', price: 250000, durationMinutes: 30, bhyt: false }
    ],
    noticeModalContent: 'Trẻ em dưới 6 tuổi có BHYT được hưởng 100% chi phí trong danh mục bảo hiểm. Vui lòng mang giấy khai sinh hoặc mã định danh của bé.',
    intro: 'Bệnh viện Phụ sản - Nhi Hạnh Phúc được xây dựng theo mô hình bệnh viện xanh thân thiện, với đầy đủ các khoa lâm sàng cho mẹ bầu và bệnh nhi.',
    rating: 4.8,
    reviewCount: 312,
    isFeaturedHome: true
  },
  {
    id: 'bv-phuong-nam',
    slug: 'bv-phuong-nam',
    type: 'HOSPITAL',
    name: 'Bệnh viện Đa khoa Phương Nam',
    slogan: 'Nơi gửi trọn niềm tin sức khỏe thủ đô',
    logo: generateFacilityLogoSvg('Bệnh viện Đa khoa Phương Nam', 5),
    coverImage: HOSPITAL_COVERS[4],
    images: buildFacilityGallery(HOSPITAL_COVERS[4], 4),
    address: {
      full: 'Số 26 Châu Văn Liêm, Phường Phú Đô, Quận Nam Từ Liêm, Hà Nội',
      province: 'Hà Nội',
      district: 'Quận Nam Từ Liêm',
      ward: 'Phường Phú Đô',
      coordinates: { lat: 21.0118, lng: 105.7725 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '07:30 - 12:00' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:30 - 17:00' },
      { label: 'Thứ 7 & Chủ nhật:', time: '07:30 - 17:00' },
      { label: 'Cấp cứu & Sản:', time: '24/24' }
    ],
    hotlines: [{ label: 'CSKH Phương Nam Hà Nội', number: '024 3927 5568' }],
    specialtyIds: ['san-phu-khoa', 'nhi-khoa', 'da-lieu', 'tieu-hoa', 'rang-ham-mat'],
    services: [
      { id: 'srv-pn-1', name: 'Khám Đa khoa tổng quát VIP', category: 'Gói khám', price: 600000, durationMinutes: 30, bhyt: false }
    ],
    intro: 'Bệnh viện thông minh chuẩn khách sạn nghỉ dưỡng tại Hà Nội với khuôn viên xanh mát và tiện ích chăm sóc y khoa tiêu chuẩn cao.',
    rating: 4.9,
    reviewCount: 290,
    isFeaturedHome: true
  },
  {
    id: 'bv-bach-khoa',
    slug: 'bv-bach-khoa',
    type: 'HOSPITAL',
    name: 'Bệnh viện Đa khoa Bách Khoa Quốc tế',
    slogan: 'Kết nối tinh hoa - Tận tâm chăm sóc',
    logo: generateFacilityLogoSvg('Bệnh viện Đa khoa Bách Khoa', 6),
    coverImage: HOSPITAL_COVERS[5],
    images: buildFacilityGallery(HOSPITAL_COVERS[5], 5),
    address: {
      full: 'Số 156 Nguyễn Hữu Cảnh, Phường 22, Quận Bình Thạnh, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'Quận Bình Thạnh',
      ward: 'Phường 22',
      coordinates: { lat: 10.7951, lng: 106.7219 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '08:00 - 12:00' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:00 - 17:00' },
      { label: 'Thứ 7, Buổi sáng:', time: '08:00 - 12:00' }
    ],
    hotlines: [{ label: 'Tổng đài Bách Khoa', number: '028 3622 1166' }],
    specialtyIds: ['ung-buou', 'tim-mach', 'san-phu-khoa', 'chan-thuong-chinh-hinh'],
    services: [
      { id: 'srv-bk-1', name: 'Tầm soát ung thư sớm toàn diện', category: 'Ung bướu', price: 4500000, durationMinutes: 60, bhyt: false }
    ],
    intro: 'Đạt kiểm định chất lượng y tế cao cấp, Bệnh viện Đa khoa Bách Khoa sở hữu phòng mổ Hybrid vô trùng áp lực dương và đội ngũ chuyên gia đầu ngành.',
    rating: 4.9,
    reviewCount: 450,
    isFeaturedHome: true
  },
  {
    id: 'bv-van-hanh-dn',
    slug: 'bv-van-hanh-dn',
    type: 'HOSPITAL',
    name: 'Bệnh viện Đa khoa Quốc tế Vạn Hạnh Đà Nẵng',
    slogan: 'Tận tâm chăm sóc sức khỏe miền Trung',
    logo: generateFacilityLogoSvg('Bệnh viện Đa khoa Vạn Hạnh Đà Nẵng', 7),
    coverImage: HOSPITAL_COVERS[6],
    images: buildFacilityGallery(HOSPITAL_COVERS[6], 6),
    address: {
      full: 'Số 188 Nguyễn Văn Linh, Phường Thạc Gián, Quận Thanh Khê, TP. Đà Nẵng',
      province: 'Đà Nẵng',
      district: 'Quận Thanh Khê',
      ward: 'Phường Thạc Gián',
      coordinates: { lat: 16.0594, lng: 108.2045 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '07:00 - 11:30' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:00 - 16:30' },
      { label: 'Thứ 7, Buổi sáng:', time: '07:00 - 12:00' },
      { label: 'Cấp cứu Miền Trung:', time: '24/24' }
    ],
    hotlines: [{ label: 'Cấp cứu Vạn Hạnh ĐN', number: '0236 3650 676' }],
    specialtyIds: ['tim-mach', 'tieu-hoa', 'co-xuong-khop', 'san-phu-khoa'],
    services: [
      { id: 'srv-vh-1', name: 'Khám chuyên khoa Tim mạch Vạn Hạnh', category: 'Tim mạch', price: 300000, durationMinutes: 20, bhyt: true }
    ],
    intro: 'Bệnh viện ngoài công lập uy tín hàng đầu tại TP. Đà Nẵng với hệ thống máy móc xét nghiệm tự động hóa hoàn toàn.',
    rating: 4.7,
    reviewCount: 215,
    isFeaturedHome: true
  },
  {
    id: 'bv-tue-tinh-tn',
    slug: 'bv-tue-tinh-tn',
    type: 'HOSPITAL',
    name: 'Bệnh viện Đa khoa Tuệ Tĩnh Tây Nguyên',
    slogan: 'Vì sức khỏe cộng đồng Tây Nguyên',
    logo: generateFacilityLogoSvg('Bệnh viện Đa khoa Tuệ Tĩnh', 8),
    coverImage: HOSPITAL_COVERS[7],
    images: buildFacilityGallery(HOSPITAL_COVERS[7], 0),
    address: {
      full: 'Số 52 Ngô Gia Tự, Phường Tân An, TP. Buôn Ma Thuột, Đắk Lắk',
      province: 'Đắk Lắk',
      district: 'TP. Buôn Ma Thuột',
      ward: 'Phường Tân An',
      coordinates: { lat: 12.7103, lng: 108.0678 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '06:30 - 11:30' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:00 - 17:00' },
      { label: 'Thứ 7 & Chủ nhật:', time: '07:00 - 16:30' }
    ],
    hotlines: [{ label: 'Hotline Tuệ Tĩnh', number: '0262 3950 678' }],
    specialtyIds: ['noi-tong-quat', 'san-phu-khoa', 'nhi-khoa', 'ngoai-tong-quat', 'y-hoc-co-truyen'],
    services: [
      { id: 'srv-tt-1', name: 'Khám Nội khoa tổng quát', category: 'Nội khoa', price: 180000, durationMinutes: 20, bhyt: true }
    ],
    intro: 'Bệnh viện đa khoa lớn phục vụ người dân Tây Nguyên, kết hợp y học hiện đại và y học cổ truyền phục hồi chức năng.',
    rating: 4.6,
    reviewCount: 180,
    isFeaturedHome: true
  },

  // ================= 15 PHÒNG KHÁM =================
  {
    id: 'pk-phuc-an',
    slug: 'pk-phuc-an',
    type: 'CLINIC',
    name: 'Phòng khám Đa khoa Phúc An',
    slogan: 'Chăm sóc chu đáo - An tâm sống khỏe',
    logo: generateFacilityLogoSvg('Phòng khám Đa khoa Phúc An', 9),
    coverImage: CLINIC_COVERS[0],
    images: buildFacilityGallery(CLINIC_COVERS[0], 0),
    address: {
      full: 'Số 74 Trương Định, Phường Võ Thị Sáu, Quận 3, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'Quận 3',
      ward: 'Phường Võ Thị Sáu',
      coordinates: { lat: 10.7745, lng: 106.6912 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '07:30 - 11:30' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:00 - 17:00' },
      { label: 'Thứ 7, Buổi sáng:', time: '07:30 - 12:00' }
    ],
    hotlines: [{ label: 'Tư vấn Phúc An', number: '028 3933 6688' }],
    specialtyIds: ['tieu-hoa', 'tim-mach', 'ung-buou', 'co-xuong-khop'],
    services: [
      { id: 'srv-pa-1', name: 'Nội soi dạ dày không đau chuẩn quốc tế', category: 'Tiêu hóa', price: 1600000, durationMinutes: 30, bhyt: false }
    ],
    intro: 'Trung tâm nội soi tiêu hóa và tầm soát bệnh lý mạn tính uy tín tại trung tâm Quận 3.',
    rating: 4.9,
    reviewCount: 265,
    isFeaturedHome: true
  },
  {
    id: 'pk-anh-duong',
    slug: 'pk-anh-duong',
    type: 'CLINIC',
    name: 'Phòng khám Đa khoa Ánh Dương Sài Gòn',
    slogan: 'Y khoa hiện đại, phòng ngừa chủ động',
    logo: generateFacilityLogoSvg('Phòng khám Đa khoa Ánh Dương', 10),
    coverImage: CLINIC_COVERS[1],
    images: buildFacilityGallery(CLINIC_COVERS[1], 1),
    address: {
      full: 'Số 108 Nam Kỳ Khởi Nghĩa, Quận 1, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'Quận 1',
      ward: 'Phường Bến Nghé',
      coordinates: { lat: 10.7709, lng: 106.6998 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '08:00 - 12:00' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:00 - 17:30' },
      { label: 'Thứ 7, Cả ngày:', time: '08:00 - 17:00' }
    ],
    hotlines: [{ label: 'CSKH Ánh Dương', number: '1800 6116' }],
    specialtyIds: ['nhi-khoa', 'san-phu-khoa', 'tim-mach', 'tai-mui-hong'],
    services: [
      { id: 'srv-ad-1', name: 'Khám Nhi định kỳ toàn diện', category: 'Nhi khoa', price: 390000, durationMinutes: 25, bhyt: false }
    ],
    intro: 'Phòng khám đa khoa theo định hướng y học chứng cứ, không lạm dụng kháng sinh.',
    rating: 4.8,
    reviewCount: 310,
    isFeaturedHome: true
  },
  {
    id: 'pk-hy-vong',
    slug: 'pk-hy-vong',
    type: 'CLINIC',
    name: 'Phòng khám Quốc tế Hy Vọng',
    slogan: 'Đồng hành sức khỏe trọn đời',
    logo: generateFacilityLogoSvg('Phòng khám Quốc tế Hy Vọng', 11),
    coverImage: CLINIC_COVERS[2],
    images: buildFacilityGallery(CLINIC_COVERS[2], 2),
    address: {
      full: 'Số 214 Nguyễn Văn Trỗi, Phường 11, Quận Phú Nhuận, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'Quận Phú Nhuận',
      ward: 'Phường 11',
      coordinates: { lat: 10.7932, lng: 106.6775 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '08:00 - 12:00' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:00 - 17:00' }
    ],
    hotlines: [{ label: 'Đặt lịch Hy Vọng', number: '028 3910 4545' }],
    specialtyIds: ['tieu-hoa', 'da-lieu', 'tai-mui-hong', 'nhi-khoa'],
    services: [{ id: 'srv-hv-1', name: 'Khám chuyên khoa Tai Mũi Họng ống mềm', category: 'Tai Mũi Họng', price: 420000, durationMinutes: 20, bhyt: false }],
    intro: 'Đội ngũ bác sĩ giàu kinh nghiệm tu nghiệp nước ngoài, trang bị hệ thống máy nội soi thế hệ mới.',
    rating: 4.8,
    reviewCount: 220,
    isFeaturedHome: true
  },
  {
    id: 'pk-da-lieu-saigon',
    slug: 'pk-da-lieu-saigon',
    type: 'CLINIC',
    name: 'Phòng khám Chuyên khoa Da liễu Sài Gòn',
    slogan: 'Làn da khỏe đẹp cùng bác sĩ chuyên khoa',
    logo: generateFacilityLogoSvg('Phòng khám Chuyên khoa Da liễu Sài Gòn', 12),
    coverImage: CLINIC_COVERS[3],
    images: buildFacilityGallery(CLINIC_COVERS[3], 3),
    address: {
      full: 'Số 212 Ba Tháng Hai, Phường 12, Quận 10, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'Quận 10',
      ward: 'Phường 12',
      coordinates: { lat: 10.7712, lng: 106.6721 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '08:30 - 12:00' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:30 - 19:30' },
      { label: 'Thứ 7 & Chủ nhật:', time: '08:30 - 18:00' }
    ],
    hotlines: [{ label: 'Hotline Da liễu', number: '0903 123 456' }],
    specialtyIds: ['da-lieu', 'phau-thuat-tao-hinh'],
    services: [{ id: 'srv-dl-1', name: 'Điều trị mụn chuẩn y khoa + Chiếu ánh sáng Bio-Light', category: 'Da liễu', price: 350000, durationMinutes: 45, bhyt: false }],
    intro: 'Chuyên sâu điều trị sẹo rỗ, nám da, mụn nội tiết với bác sĩ CKI Da liễu nhiều năm kinh nghiệm.',
    rating: 4.9,
    reviewCount: 340,
    isFeaturedHome: true
  },
  {
    id: 'pk-co-xuong-khop-drknee',
    slug: 'pk-co-xuong-khop-drknee',
    type: 'CLINIC',
    name: 'Phòng khám Cơ Xương Khớp & Cột Sống Phục Hưng',
    slogan: 'Vận động không đau - Sống trọn từng khoảnh khắc',
    logo: generateFacilityLogoSvg('Phòng khám Cơ Xương Khớp Phục Hưng', 13),
    coverImage: CLINIC_COVERS[4],
    images: buildFacilityGallery(CLINIC_COVERS[4], 4),
    address: {
      full: 'Số 85 Trần Não, Phường An Khánh, TP. Thủ Đức, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'TP. Thủ Đức',
      ward: 'Phường An Khánh',
      coordinates: { lat: 10.7981, lng: 106.7354 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '08:00 - 12:00' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:30 - 18:00' }
    ],
    hotlines: [{ label: 'Tư vấn Khớp Phục Hưng', number: '028 7300 2288' }],
    specialtyIds: ['co-xuong-khop', 'chan-thuong-chinh-hinh', 'phuc-hoi-chuc-nang'],
    services: [{ id: 'srv-dk-1', name: 'Tiêm huyết tương giàu tiểu cầu PRP khớp gối', category: 'Cơ xương khớp', price: 2500000, durationMinutes: 40, bhyt: false }],
    intro: 'Điều trị thoái hóa khớp, thoát vị đĩa đệm cột sống bằng phương pháp bảo tồn sinh học không xâm lấn.',
    rating: 4.8,
    reviewCount: 195,
    isFeaturedHome: true
  },
  {
    id: 'pk-tan-binh',
    slug: 'pk-tan-binh',
    type: 'CLINIC',
    name: 'Phòng khám Đa khoa Tân Bình Hà Nội',
    slogan: 'Dịch vụ chuẩn mực, công nghệ chính xác',
    logo: generateFacilityLogoSvg('Phòng khám Đa khoa Tân Bình', 14),
    coverImage: CLINIC_COVERS[5],
    images: buildFacilityGallery(CLINIC_COVERS[5], 5),
    address: {
      full: 'Số 62 Nghĩa Dũng, Phường Phúc Xá, Quận Ba Đình, Hà Nội',
      province: 'Hà Nội',
      district: 'Quận Ba Đình',
      ward: 'Phường Phúc Xá',
      coordinates: { lat: 21.0456, lng: 105.8489 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '06:00 - 12:00' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:00 - 20:00' }
    ],
    hotlines: [{ label: 'Tổng đài Tân Bình', number: '1900 565656' }],
    specialtyIds: ['xet-nghiem', 'noi-tong-quat', 'tieu-hoa'],
    services: [{ id: 'srv-tb-1', name: 'Xét nghiệm chức năng gan - thận - đường huyết', category: 'Xét nghiệm', price: 450000, durationMinutes: 15, bhyt: true }],
    intro: 'Trung tâm xét nghiệm và khám tổng quát kỹ thuật cao với hệ thống phân tích tự động chuẩn ISO.',
    rating: 4.7,
    reviewCount: 380,
    isFeaturedHome: true
  },
  {
    id: 'pk-mat-troi-nho',
    slug: 'pk-mat-troi-nho',
    type: 'CLINIC',
    name: 'Phòng khám Nhi khoa Mặt Trời Nhỏ',
    slogan: 'Đồng hành cùng mẹ và bé từ ngày đầu',
    logo: generateFacilityLogoSvg('Phòng khám Nhi Mặt Trời Nhỏ', 15),
    coverImage: CLINIC_COVERS[6],
    images: buildFacilityGallery(CLINIC_COVERS[6], 6),
    address: {
      full: 'Số 132 Lê Văn Duyệt, Phường 1, Quận Bình Thạnh, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'Quận Bình Thạnh',
      ward: 'Phường 1',
      coordinates: { lat: 10.7998, lng: 106.6961 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '08:00 - 12:00' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:30 - 19:00' }
    ],
    hotlines: [{ label: 'Hotline Mẹ & Bé', number: '028 3841 8899' }],
    specialtyIds: ['san-phu-khoa', 'nhi-khoa', 'dinh-duong'],
    services: [{ id: 'srv-mtn-1', name: 'Gói quản lý thai kỳ 3 tháng đầu', category: 'Sản khoa', price: 950000, durationMinutes: 30, bhyt: false }],
    intro: 'Không gian khám chữa bệnh thân thiện, đầy màu sắc giúp các bé không sợ hãi khi đi khám.',
    rating: 4.9,
    reviewCount: 245,
    isFeaturedHome: true
  },
  {
    id: 'pk-mat-quang-minh',
    slug: 'pk-mat-quang-minh',
    type: 'CLINIC',
    name: 'Bệnh viện Mắt Sài Gòn Quang Minh',
    slogan: 'Sáng ngời đôi mắt Việt',
    logo: generateFacilityLogoSvg('Bệnh viện Mắt Quang Minh', 16),
    coverImage: HOSPITAL_COVERS[8],
    images: buildFacilityGallery(HOSPITAL_COVERS[8], 7),
    address: {
      full: 'Số 280 Điện Biên Phủ, Phường Võ Thị Sáu, Quận 3, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'Quận 3',
      ward: 'Phường Võ Thị Sáu',
      coordinates: { lat: 10.7788, lng: 106.6872 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '07:30 - 11:30' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:00 - 16:30' }
    ],
    hotlines: [{ label: 'Đặt lịch Khám Mắt', number: '028 3932 5555' }],
    specialtyIds: ['nhan-khoa'],
    services: [{ id: 'srv-mat-1', name: 'Đo khúc xạ chuyên sâu & Chụp bản đồ giác mạc', category: 'Nhãn khoa', price: 300000, durationMinutes: 30, bhyt: false }],
    intro: 'Ứng dụng laser thế hệ mới nhất trong phẫu thuật khúc xạ ReLEx SMILE và điều trị cườm nước.',
    rating: 4.8,
    reviewCount: 160,
    isFeaturedHome: true
  },
  {
    id: 'pk-tim-mach-thang-long',
    slug: 'pk-tim-mach-thang-long',
    type: 'CLINIC',
    name: 'Phòng khám Tim Mạch Thăng Long Hà Nội',
    slogan: 'Trái tim khỏe - Cuộc sống trọn vẹn',
    logo: generateFacilityLogoSvg('Phòng khám Tim Mạch Thăng Long', 17),
    coverImage: CLINIC_COVERS[0],
    images: buildFacilityGallery(CLINIC_COVERS[0], 2),
    address: {
      full: 'Số 120 Trần Bình, Phường Mai Dịch, Quận Cầu Giấy, Hà Nội',
      province: 'Hà Nội',
      district: 'Quận Cầu Giấy',
      ward: 'Phường Mai Dịch',
      coordinates: { lat: 21.0367, lng: 105.7761 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '08:00 - 11:30' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:30 - 17:00' }
    ],
    hotlines: [{ label: 'Tư vấn Tim mạch', number: '024 3768 9999' }],
    specialtyIds: ['tim-mach', 'noi-tong-quat'],
    services: [{ id: 'srv-tm-1', name: 'Siêu âm tim Doppler màu 4 buồng + Điện tâm đồ ECG', category: 'Tim mạch', price: 450000, durationMinutes: 25, bhyt: true }],
    intro: 'Chuyên gia tim mạch nhiều năm kinh nghiệm trực tiếp thăm khám và tư vấn chế độ sinh hoạt.',
    rating: 4.7,
    reviewCount: 140,
    isFeaturedHome: true
  },
  {
    id: 'pk-nha-khoa-nu-cuoi-xanh',
    slug: 'pk-nha-khoa-nu-cuoi-xanh',
    type: 'CLINIC',
    name: 'Phòng khám Nha khoa Nụ Cười Xanh',
    slogan: 'Nụ cười tự tin - Tương lai rạng ngời',
    logo: generateFacilityLogoSvg('Phòng khám Nha khoa Nụ Cười Xanh', 18),
    coverImage: CLINIC_COVER_DENTAL, // Ảnh phòng nha khoa chuyên nghiệp Unsplash
    images: buildFacilityGallery(CLINIC_COVER_DENTAL, 3),
    address: {
      full: 'Số 79 Tú Xương, Phường Võ Thị Sáu, Quận 3, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'Quận 3',
      ward: 'Phường Võ Thị Sáu',
      coordinates: { lat: 10.7792, lng: 106.6853 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '08:00 - 12:00' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:30 - 19:30' }
    ],
    hotlines: [{ label: 'Nha khoa Nụ Cười Xanh', number: '028 7306 3838' }],
    specialtyIds: ['rang-ham-mat'],
    services: [{ id: 'srv-nk-1', name: 'Khám răng tổng quát & Cạo vôi siêu âm đánh bóng', category: 'Nha khoa', price: 250000, durationMinutes: 30, bhyt: false }],
    intro: 'Trung tâm điều trị chỉnh nha vô hình và cấy ghép Implant kỹ thuật số với tiêu chuẩn vô trùng khép kín.',
    rating: 4.9,
    reviewCount: 395,
    isFeaturedHome: true
  },
  {
    id: 'pk-y-khoa-van-nien',
    slug: 'pk-y-khoa-van-nien',
    type: 'CLINIC',
    name: 'Trung tâm Y khoa Kỹ thuật cao Vạn Niên',
    slogan: 'Chẩn đoán chính xác - Điều trị kịp thời',
    logo: generateFacilityLogoSvg('Trung tâm Y khoa Vạn Niên', 19),
    coverImage: CLINIC_COVERS[2],
    images: buildFacilityGallery(CLINIC_COVERS[2], 4),
    address: {
      full: 'Số 186 Hòa Hảo, Phường 4, Quận 10, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'Quận 10',
      ward: 'Phường 4',
      coordinates: { lat: 10.7612, lng: 106.6669 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '06:00 - 11:30' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:00 - 18:00' }
    ],
    hotlines: [{ label: 'Vạn Niên Hotline', number: '028 3927 0284' }],
    specialtyIds: ['chan-doan-hinh-anh', 'xet-nghiem', 'tieu-hoa', 'noi-tong-quat'],
    services: [{ id: 'srv-mc-1', name: 'Chụp CT Scanner 128 lát cắt vùng bụng', category: 'Chẩn đoán hình ảnh', price: 1400000, durationMinutes: 20, bhyt: true }],
    intro: 'Trung tâm chẩn đoán hình ảnh hiện đại với máy chụp MRI, CT Scanner đa lát cắt và nội soi độ phân giải cao.',
    rating: 4.6,
    reviewCount: 520,
    isFeaturedHome: true
  },
  {
    id: 'pk-phuc-hoi-an-nhien',
    slug: 'pk-phuc-hoi-an-nhien',
    type: 'CLINIC',
    name: 'Phòng khám Phục Hồi Chức Năng An Nhiên',
    slogan: 'Lấy lại nhịp sống độc lập',
    logo: generateFacilityLogoSvg('Phòng khám Phục Hồi Chức Năng An Nhiên', 20),
    coverImage: CLINIC_COVERS[3],
    images: buildFacilityGallery(CLINIC_COVERS[3], 5),
    address: {
      full: 'Số 36 Đường số 7, Phường An Phú, TP. Thủ Đức, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'TP. Thủ Đức',
      ward: 'Phường An Phú',
      coordinates: { lat: 10.8015, lng: 106.7423 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '08:00 - 12:00' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:30 - 18:00' }
    ],
    hotlines: [{ label: 'Hotline Phục hồi', number: '0908 998 776' }],
    specialtyIds: ['phuc-hoi-chuc-nang', 'co-xuong-khop'],
    services: [{ id: 'srv-ph-1', name: 'Tập vật lý trị liệu cột sống thoái hóa', category: 'Phục hồi chức năng', price: 300000, durationMinutes: 45, bhyt: false }],
    intro: 'Trang thiết bị robot tập đi và kéo giãn cột sống không trọng lực nhập khẩu từ Châu Âu.',
    rating: 4.9,
    reviewCount: 95,
    isFeaturedHome: false
  },
  {
    id: 'pk-tai-mui-hong-achau',
    slug: 'pk-tai-mui-hong-achau',
    type: 'CLINIC',
    name: 'Phòng khám Tai Mũi Họng Á Châu',
    slogan: 'Thở nhẹ nhàng - Nghe rõ ràng',
    logo: generateFacilityLogoSvg('Phòng khám Tai Mũi Họng Á Châu', 21),
    coverImage: CLINIC_COVERS[4],
    images: buildFacilityGallery(CLINIC_COVERS[4], 1),
    address: {
      full: 'Số 450 Nguyễn Thị Minh Khai, Phường 5, Quận 3, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'Quận 3',
      ward: 'Phường 5',
      coordinates: { lat: 10.7719, lng: 106.6841 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '08:00 - 12:00' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:30 - 20:00' }
    ],
    hotlines: [{ label: 'Khám TMH Á Châu', number: '028 3834 1122' }],
    specialtyIds: ['tai-mui-hong'],
    services: [{ id: 'srv-tmh-1', name: 'Nội soi hút xoang & xông mũi họng', category: 'Tai Mũi Họng', price: 280000, durationMinutes: 20, bhyt: false }],
    intro: 'Điều trị viêm mũi xoang mạn tính, viêm tai giữa tái phát và khàn tiếng kéo dài cho cả người lớn và trẻ em.',
    rating: 4.7,
    reviewCount: 180,
    isFeaturedHome: false
  },
  {
    id: 'pk-noi-tiet-saigon',
    slug: 'pk-noi-tiet-saigon',
    type: 'CLINIC',
    name: 'Phòng khám Chuyên khoa Nội tiết & Tuyến giáp Sài Gòn',
    slogan: 'Cân bằng chuyển hóa - Giữ vững năng lượng',
    logo: generateFacilityLogoSvg('Phòng khám Nội tiết Tuyến giáp', 22),
    coverImage: CLINIC_COVERS[5],
    images: buildFacilityGallery(CLINIC_COVERS[5], 6),
    address: {
      full: 'Số 175 Sư Vạn Hạnh, Phường 3, Quận 10, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'Quận 10',
      ward: 'Phường 3',
      coordinates: { lat: 10.7675, lng: 106.6719 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '07:30 - 11:30' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:00 - 17:00' }
    ],
    hotlines: [{ label: 'Tư vấn Tuyến giáp', number: '028 3830 5566' }],
    specialtyIds: ['noi-tiet'],
    services: [{ id: 'srv-nt-1', name: 'Siêu âm tuyến giáp Doppler + Xét nghiệm TSH, FT4', category: 'Nội tiết', price: 480000, durationMinutes: 25, bhyt: true }],
    intro: 'Chuyên sâu điều trị tiểu đường thai kỳ, suy giáp, bướu Basedow và béo phì rối loạn chuyển hóa.',
    rating: 4.8,
    reviewCount: 175,
    isFeaturedHome: false
  },
  {
    id: 'pk-quoc-te-an-lanh',
    slug: 'pk-quoc-te-an-lanh',
    type: 'CLINIC',
    name: 'Phòng khám Đa khoa Quốc tế An Lành',
    slogan: 'Nuôi dưỡng yêu thương - Nâng niu sức khỏe',
    logo: generateFacilityLogoSvg('Phòng khám Quốc tế An Lành', 23),
    coverImage: CLINIC_COVERS[6],
    images: buildFacilityGallery(CLINIC_COVERS[6], 2),
    address: {
      full: 'Số 28 Đại lộ Hữu Nghị, KCN VSIP 1, TP. Thuận An, Bình Dương',
      province: 'Bình Dương',
      district: 'TP. Thuận An',
      ward: 'Phường An Phú',
      coordinates: { lat: 10.9324, lng: 106.6989 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '08:00 - 12:00' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:00 - 17:00' }
    ],
    hotlines: [{ label: 'Đặt lịch An Lành', number: '1900 6765' }],
    specialtyIds: ['san-phu-khoa', 'nhi-khoa', 'noi-tong-quat'],
    services: [{ id: 'srv-al-1', name: 'Khám phụ khoa tổng quát tầm soát PAP smear', category: 'Phụ khoa', price: 420000, durationMinutes: 20, bhyt: false }],
    intro: 'Cơ sở đa khoa quốc tế phục vụ cư dân tỉnh Bình Dương và các chuyên gia nước ngoài đang công tác.',
    rating: 4.8,
    reviewCount: 205,
    isFeaturedHome: false
  },

  // ================= 3 TRUNG TÂM TIÊM CHỦNG =================
  {
    id: 'tc-medivac-tan-binh',
    slug: 'tc-medivac-tan-binh',
    type: 'VACCINATION',
    name: 'Trung tâm Tiêm chủng MediCare Care Tân Bình',
    slogan: 'Lá chắn miễn dịch cho cả gia đình',
    logo: generateFacilityLogoSvg('Trung tâm Tiêm chủng MediCare Care', 24),
    coverImage: CLINIC_COVERS[1],
    images: buildFacilityGallery(CLINIC_COVERS[1], 0),
    address: {
      full: 'Số 198 Hoàng Văn Thụ, Phường 4, Quận Tân Bình, TP. Hồ Chí Minh',
      province: 'TP. Hồ Chí Minh',
      district: 'Quận Tân Bình',
      ward: 'Phường 4',
      coordinates: { lat: 10.7994, lng: 106.6612 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '07:30 - 11:30' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:00 - 17:00' }
    ],
    hotlines: [{ label: 'Hotline MediCare Care', number: '1800 8899' }],
    specialtyIds: ['y-hoc-du-phong', 'nhi-khoa'],
    services: [
      { id: 'srv-vac-1', name: 'Tiêm vắc xin Cúm tứ giá Vaxigrip Tetra (Pháp)', category: 'Vắc xin người lớn & trẻ em', price: 350000, durationMinutes: 15, bhyt: false },
      { id: 'srv-vac-2', name: 'Tiêm vắc xin HPV Gardasil 9 (Mỹ)', category: 'Vắc xin HPV', price: 2950000, durationMinutes: 15, bhyt: false }
    ],
    noticeModalContent: 'Quý khách vui lòng cho bác sĩ khám sàng lọc biết tiền sử dị ứng, tiền sử sốt hoặc các thuốc đang uống trước khi tiêm vắc xin.',
    intro: 'Hệ thống bảo quản vắc xin đạt chuẩn GSP Châu Âu, quy trình khám sàng lọc trước tiêm 100% miễn phí.',
    rating: 4.9,
    reviewCount: 410,
    isFeaturedHome: true
  },
  {
    id: 'tc-medivac-cau-giay',
    slug: 'tc-medivac-cau-giay',
    type: 'VACCINATION',
    name: 'Trung tâm Tiêm chủng Trẻ Thơ An Lành Cầu Giấy',
    slogan: 'Vắc xin chính hãng - Khám sàng lọc tận tâm',
    logo: generateFacilityLogoSvg('Trung tâm Tiêm chủng Cầu Giấy', 25),
    coverImage: CLINIC_COVERS[3],
    images: buildFacilityGallery(CLINIC_COVERS[3], 1),
    address: {
      full: 'Số 89 Trần Thái Tông, Phường Dịch Vọng Hậu, Quận Cầu Giấy, Hà Nội',
      province: 'Hà Nội',
      district: 'Quận Cầu Giấy',
      ward: 'Phường Dịch Vọng Hậu',
      coordinates: { lat: 21.0312, lng: 105.7891 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '07:30 - 11:30' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:00 - 17:00' }
    ],
    hotlines: [{ label: 'Trẻ Thơ An Lành Hà Nội', number: '024 7300 8899' }],
    specialtyIds: ['y-hoc-du-phong', 'nhi-khoa'],
    services: [
      { id: 'srv-vac-cg-1', name: 'Gói vắc xin 0-12 tháng tuổi tiêu chuẩn', category: 'Gói tiêm cho bé', price: 15800000, durationMinutes: 30, bhyt: false }
    ],
    intro: 'Trung tâm tiêm chủng chuẩn quốc tế tại Hà Nội với phòng chờ theo dõi sau tiêm và khu vui chơi rộng rãi cho trẻ nhỏ.',
    rating: 4.9,
    reviewCount: 310,
    isFeaturedHome: true
  },
  {
    id: 'tc-medivac-hai-chau',
    slug: 'tc-medivac-hai-chau',
    type: 'VACCINATION',
    name: 'Trung tâm Tiêm chủng MediCare Care Đà Nẵng',
    slogan: 'Bảo vệ tương lai - Tiêm chủng an toàn',
    logo: generateFacilityLogoSvg('Trung tâm Tiêm chủng Hải Châu', 26),
    coverImage: CLINIC_COVERS[5],
    images: buildFacilityGallery(CLINIC_COVERS[5], 2),
    address: {
      full: 'Số 102 3 Tháng 2, Phường Thuận Phước, Quận Hải Châu, TP. Đà Nẵng',
      province: 'Đà Nẵng',
      district: 'Quận Hải Châu',
      ward: 'Phường Thuận Phước',
      coordinates: { lat: 16.0815, lng: 108.2198 }
    },
    workingHours: [
      { label: 'Thứ 2 đến Thứ 6, Buổi sáng:', time: '07:30 - 11:30' },
      { label: 'Thứ 2 đến Thứ 6, Buổi chiều:', time: '13:00 - 17:00' }
    ],
    hotlines: [{ label: 'MediCare Care Đà Nẵng', number: '0236 730 8899' }],
    specialtyIds: ['y-hoc-du-phong', 'nhi-khoa'],
    services: [
      { id: 'srv-vac-hc-1', name: 'Tiêm vắc xin Phế cầu Synflorix / Prevenar 13', category: 'Phế cầu', price: 1050000, durationMinutes: 15, bhyt: false }
    ],
    intro: 'Cung cấp đầy đủ các loại vắc xin cho trẻ em và người lớn tại Đà Nẵng, cam kết vắc xin lưu trữ lạnh tiêu chuẩn quốc tế.',
    rating: 4.8,
    reviewCount: 185,
    isFeaturedHome: false
  },
  ...EXTRA_HOSPITALS
];
