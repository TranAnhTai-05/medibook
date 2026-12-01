import { Doctor } from '../types';
import { INITIAL_FACILITIES } from './facilities';
import {
  DOCTOR_PHOTOS_MALE,
  DOCTOR_PHOTOS_FEMALE,
  DOCTOR_PHOTO_DENTIST,
  DOCTOR_PHOTOS_NEUTRAL
} from './images';

/**
 * Danh sách bác sĩ MediBook:
 * - 60 Bác sĩ với hồ sơ chi tiết, học hàm học vị, lịch khám và chuyên khoa.
 * - Các bác sĩ nổi bật (isFeaturedHome: true) dùng ảnh chân dung Unsplash bản quyền miễn phí
 *   đúng giới tính, ảnh bác sĩ nha khoa riêng biệt, không trùng lặp giữa các card liền kề.
 * - Các bác sĩ còn lại dùng ảnh chân dung randomuser.me theo đúng giới tính nam/nữ.
 */
export const INITIAL_DOCTORS: Doctor[] = [
  {
    id: 'bs-nguyen-van-an',
    slug: 'pgs-ts-bs-nguyen-van-an',
    email: 'bacsi@demo.vn',
    accountPassword: 'Doctor@123',
    title: 'PGS. TS. BS',
    fullName: 'Nguyễn Văn An',
    gender: 'NAM',
    avatar: DOCTOR_PHOTOS_MALE[0],
    experienceYears: 28,
    position: 'Trưởng khoa Tim Mạch Can Thiệp',
    workplace: 'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn',
    facilityId: 'bv-medicare-saigon',
    clinicAddress: '182 Nguyễn Đình Chiểu, Phường Võ Thị Sáu, Quận 3, TP.HCM',
    specialtyIds: ['tim-mach', 'noi-tong-quat'],
    diseasesTreated: ['Tăng huyết áp kháng trị', 'Bệnh mạch vành', 'Rối loạn nhịp tim', 'Suy tim mạn tính', 'Xơ vữa động mạch'],
    intro: 'Phó Giáo sư, Tiến sĩ, Bác sĩ Nguyễn Văn An là một trong những chuyên gia đầu ngành trong lĩnh vực can thiệp tim mạch tại Việt Nam với hơn 28 năm kinh nghiệm lâm sàng và nghiên cứu khoa học. Từng tu nghiệp chuyên sâu can thiệp động mạch vành tại Đại học Paris Descartes (Pháp).',
    training: [
      { year: '1998', title: 'Tốt nghiệp Bác sĩ Đa khoa', institution: 'Đại học Y Dược TP.HCM' },
      { year: '2004', title: 'Thạc sĩ Y học chuyên ngành Tim mạch', institution: 'Đại học Y Dược TP.HCM' },
      { year: '2009', title: 'Tiến sĩ Y khoa', institution: 'Đại học Paris Descartes, Pháp' },
      { year: '2016', title: 'Được phong hàm Phó Giáo sư Y học', institution: 'Hội đồng Giáo sư Nhà nước' }
    ],
    experience: [
      { period: '1998 - 2008', role: 'Bác sĩ điều trị Khoa Tim Mạch', workplace: 'Bệnh viện Đa khoa An Khang' },
      { period: '2009 - 2018', role: 'Phó Trưởng khoa Tim Mạch Can Thiệp', workplace: 'Bệnh viện Đa khoa Quốc tế Minh Tâm' },
      { period: '2018 - Nay', role: 'Trưởng khoa Tim Mạch Can Thiệp', workplace: 'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn' }
    ],
    awards: [
      { year: '2015', title: 'Thầy thuốc Ưu tú do Chủ tịch nước trao tặng' },
      { year: '2020', title: 'Giải thưởng Cống hiến Y học Tim mạch Đông Nam Á' }
    ],
    price: 450000,
    onlinePrice: 300000,
    bookingNotice: 'Người bệnh vui lòng mang theo các kết quả đo ECG, siêu âm tim hoặc xét nghiệm máu trong vòng 3 tháng gần nhất nếu có.',
    rating: 4.9,
    reviewCount: 284,
    isVerified: true,
    isFeaturedHome: true,
    isOnlineConsultAvailable: true,
    isOnlineNow: true,
    status: 'ACTIVE',
    consultationsCount: 1420
  },
  {
    id: 'bs-tran-thi-mai-huong',
    slug: 'ts-bs-tran-thi-mai-huong',
    email: 'bs.maihuong@medibook.vn',
    accountPassword: 'Doctor@123',
    title: 'TS. BS',
    fullName: 'Trần Thị Mai Hương',
    gender: 'NU',
    avatar: DOCTOR_PHOTOS_FEMALE[0],
    experienceYears: 22,
    position: 'Trưởng khoa Sản Phụ Khoa & Chăm Sóc Tiền Sản',
    workplace: 'Bệnh viện Đa khoa An Khang',
    facilityId: 'bv-an-khang',
    clinicAddress: '48 Phổ Quang, Phường 2, Quận Tân Bình, TP.HCM',
    specialtyIds: ['san-phu-khoa', 'vo-sinh-hiem-muon'],
    diseasesTreated: ['Theo dõi thai kỳ nguy cơ cao', 'U xơ tử cung', 'U nang buồng trứng', 'Viêm nhiễm phụ khoa tái phát', 'Tư vấn hiếm muộn IUI/IVF'],
    intro: 'Tiến sĩ, Bác sĩ Trần Thị Mai Hương là chuyên gia sản phụ khoa giàu kinh nghiệm, mát tay trong quản lý các thai kỳ bệnh lý phức tạp như tiền sản giật, đái tháo đường thai kỳ và sảy thai liên tiếp. Bác sĩ luôn lắng nghe và thấu hiểu tâm lý của các mẹ bầu.',
    training: [
      { year: '2002', title: 'Bác sĩ Đa khoa xuất sắc', institution: 'Đại học Y Hà Nội' },
      { year: '2008', title: 'Bác sĩ Nội trú chuyên ngành Phụ Sản', institution: 'Đại học Y Hà Nội' },
      { year: '2015', title: 'Tiến sĩ Sản Phụ Khoa', institution: 'Viện Nghiên cứu Y Dược Lâm sàng' }
    ],
    experience: [
      { period: '2005 - 2016', role: 'Bác sĩ điều trị', workplace: 'Bệnh viện Phụ sản - Nhi Hạnh Phúc' },
      { period: '2016 - Nay', role: 'Trưởng khoa Sản Phụ Khoa', workplace: 'Bệnh viện Đa khoa An Khang' }
    ],
    awards: [
      { year: '2019', title: 'Bằng khen của Bộ Y tế về chăm sóc sức khỏe sinh sản' }
    ],
    price: 400000,
    onlinePrice: 280000,
    bookingNotice: 'Mẹ bầu đi khám thai vui lòng uống đủ nước trước 30 phút nếu siêu âm thai dưới 12 tuần tuổi.',
    rating: 4.95,
    reviewCount: 310,
    isVerified: true,
    isFeaturedHome: true,
    isOnlineConsultAvailable: true,
    isOnlineNow: true,
    status: 'ACTIVE',
    consultationsCount: 1980
  },
  {
    id: 'bs-le-hoang-minh',
    slug: 'bs-ckii-le-hoang-minh',
    email: 'bs.hoangminh@medibook.vn',
    accountPassword: 'Doctor@123',
    title: 'BS. CKII',
    fullName: 'Lê Hoàng Minh',
    gender: 'NAM',
    avatar: DOCTOR_PHOTOS_MALE[1],
    experienceYears: 20,
    position: 'Chuyên gia Nhi khoa & Hô hấp Trẻ em',
    workplace: 'Bệnh viện Phụ sản - Nhi Hạnh Phúc',
    facilityId: 'bv-hanh-phuc',
    clinicAddress: '68 Võ Trần Chí, Tân Kiên, Bình Chánh, TP.HCM',
    specialtyIds: ['nhi-khoa', 'ho-hap', 'di-ung-mien-dich'],
    diseasesTreated: ['Viêm phế quản co thắt', 'Hen phế quản trẻ em', 'Viêm phổi tái diễn', 'Sốt virus', 'Rối loạn tiêu hóa trẻ nhỏ'],
    intro: 'Bác sĩ CKII Lê Hoàng Minh được các phụ huynh đặc biệt yêu quý vì sự nhẹ nhàng, kiên nhẫn khi khám cho các bé và nguyên tắc hạn chế lạm dụng kháng sinh tối đa, hướng dẫn bố mẹ chăm sóc khoa học.',
    training: [
      { year: '2004', title: 'Bác sĩ Đa khoa', institution: 'Đại học Y Dược TP.HCM' },
      { year: '2011', title: 'Bác sĩ Chuyên khoa 1 Nhi', institution: 'Đại học Y Dược TP.HCM' },
      { year: '2018', title: 'Bác sĩ Chuyên khoa 2 Hô hấp Nhi', institution: 'Đại học Y khoa Phạm Ngọc Thạch' }
    ],
    experience: [
      { period: '2005 - 2017', role: 'Bác sĩ Khoa Hô Hấp Nhi', workplace: 'Bệnh viện Phụ sản - Nhi Hạnh Phúc' },
      { period: '2017 - Nay', role: 'Bác sĩ Chuyên gia Hô hấp', workplace: 'Phòng khám Nhi khoa Mặt Trời Nhỏ' }
    ],
    awards: [{ year: '2021', title: 'Bác sĩ Nhi khoa được yêu thích nhất' }],
    price: 300000,
    onlinePrice: 200000,
    bookingNotice: 'Khi cho bé đi khám, phụ huynh vui lòng mang theo sổ tiêm chủng và các đơn thuốc bé đang dùng.',
    rating: 4.9,
    reviewCount: 420,
    isVerified: true,
    isFeaturedHome: true,
    isOnlineConsultAvailable: true,
    isOnlineNow: false,
    status: 'ACTIVE',
    consultationsCount: 2450
  },
  {
    id: 'bs-pham-thi-ngoc-anh',
    slug: 'ths-bs-pham-thi-ngoc-anh',
    email: 'bs.ngocanh@medibook.vn',
    accountPassword: 'Doctor@123',
    title: 'ThS. BS',
    fullName: 'Phạm Thị Ngọc Ánh',
    gender: 'NU',
    avatar: DOCTOR_PHOTOS_FEMALE[1],
    experienceYears: 16,
    position: 'Bác sĩ Chuyên khoa Da Liễu & Thẩm Mỹ Nội Khoa',
    workplace: 'Phòng khám Chuyên khoa Da liễu Sài Gòn',
    facilityId: 'pk-da-lieu-saigon',
    clinicAddress: '212 Ba Tháng Hai, Phường 12, Quận 10, TP.HCM',
    specialtyIds: ['da-lieu', 'phau-thuat-tao-hinh'],
    diseasesTreated: ['Mụn trứng cá nặng', 'Nám da - Tàn nhang', 'Viêm da cơ địa', 'Sẹo rỗ lâu năm', 'Lão hóa da vùng mặt'],
    intro: 'Thạc sĩ Bác sĩ Phạm Thị Ngọc Ánh tốt nghiệp Đại học Y Dược TP.HCM, có nhiều năm nghiên cứu về phác đồ cá nhân hóa trong điều trị mụn và sắc tố da. Diễn giả tại nhiều hội nghị Da liễu toàn quốc.',
    training: [
      { year: '2008', title: 'Tốt nghiệp Bác sĩ Đa khoa', institution: 'Đại học Y Dược TP.HCM' },
      { year: '2014', title: 'Thạc sĩ Da liễu', institution: 'Đại học Y Dược TP.HCM' }
    ],
    experience: [
      { period: '2009 - 2018', role: 'Bác sĩ Da liễu', workplace: 'Bệnh viện Đa khoa Quốc tế Minh Tâm' },
      { period: '2018 - Nay', role: 'Chuyên gia Trưởng', workplace: 'Phòng khám Chuyên khoa Da liễu Sài Gòn' }
    ],
    awards: [{ year: '2019', title: 'Báo cáo viên xuất sắc Hội Da Liễu TP.HCM' }],
    price: 350000,
    onlinePrice: 250000,
    bookingNotice: 'Khách hàng khám da vui lòng tẩy trang nhẹ nhàng trước khi vào phòng khám để bác sĩ soi da chính xác.',
    rating: 4.88,
    reviewCount: 360,
    isVerified: true,
    isFeaturedHome: true,
    isOnlineConsultAvailable: true,
    isOnlineNow: true,
    status: 'ACTIVE',
    consultationsCount: 1650
  },
  {
    id: 'bs-vo-quoc-tuan',
    slug: 'pgs-ts-bs-vo-quoc-tuan',
    email: 'bs.quoctuan@medibook.vn',
    accountPassword: 'Doctor@123',
    title: 'PGS. TS. BS',
    fullName: 'Võ Quốc Tuấn',
    gender: 'NAM',
    avatar: DOCTOR_PHOTOS_MALE[2],
    experienceYears: 26,
    position: 'Trưởng phân khoa Tiêu Hóa - Gan Mật',
    workplace: 'Bệnh viện Đa khoa Quốc tế Minh Tâm',
    facilityId: 'bv-minh-tam',
    clinicAddress: '312 Hồng Bàng, Phường 11, Quận 5, TP.HCM',
    specialtyIds: ['tieu-hoa', 'ung-buou'],
    diseasesTreated: ['Trào ngược dạ dày thực quản GERD', 'Viêm loét dạ dày tá tràng vi khuẩn HP', 'Hội chứng ruột kích thích IBS', 'Viêm gan virus B, C', 'Tầm soát polyp đại trực tràng'],
    intro: 'Chuyên gia đầu ngành Nội tiêu hóa và Nội soi tiêu hóa can thiệp, người có công triển khai kỹ thuật cắt tách dưới niêm mạc ESD loại bỏ ung thư sớm đường tiêu hóa không cần phẫu thuật mở bụng.',
    training: [
      { year: '1997', title: 'Bác sĩ Đa khoa', institution: 'Đại học Y Dược TP.HCM' },
      { year: '2005', title: 'Tiến sĩ Y học', institution: 'Đại học Y khoa Tokyo, Nhật Bản' },
      { year: '2014', title: 'Phó Giáo sư', institution: 'Hội đồng Giáo sư Nhà nước' }
    ],
    experience: [
      { period: '2000 - Nay', role: 'Giảng viên cao cấp & Trưởng khoa', workplace: 'Bệnh viện Đa khoa Quốc tế Minh Tâm' }
    ],
    awards: [{ year: '2018', title: 'Bằng khen Thủ tướng Chính phủ' }],
    price: 500000,
    onlinePrice: 350000,
    bookingNotice: 'Bệnh nhân có nhu cầu nội soi dạ dày đại tràng cần nhịn ăn tối thiểu 6 giờ trước giờ hẹn khám.',
    rating: 4.92,
    reviewCount: 390,
    isVerified: true,
    isFeaturedHome: true,
    isOnlineConsultAvailable: true,
    isOnlineNow: false,
    status: 'ACTIVE',
    consultationsCount: 2200
  },
  {
    id: 'bs-vu-dinh-hai',
    slug: 'ts-bs-vu-dinh-hai',
    email: 'bs.dinhhai@medibook.vn',
    accountPassword: 'Doctor@123',
    title: 'TS. BS',
    fullName: 'Vũ Đình Hải',
    gender: 'NAM',
    avatar: DOCTOR_PHOTOS_MALE[3],
    experienceYears: 24,
    position: 'Trưởng khoa Cơ Xương Khớp & Cột Sống',
    workplace: 'Phòng khám Cơ Xương Khớp & Cột Sống Phục Hưng',
    facilityId: 'pk-co-xuong-khop-drknee',
    clinicAddress: '85 Trần Não, Phường An Khánh, TP. Thủ Đức, TP.HCM',
    specialtyIds: ['co-xuong-khop', 'chan-thuong-chinh-hinh', 'phuc-hoi-chuc-nang'],
    diseasesTreated: ['Thoái hóa khớp gối', 'Thoát vị đĩa đệm cột sống cổ - thắt lưng', 'Viêm khớp dạng thấp', 'Gút (Gout)', 'Đau vai gáy'],
    intro: 'Bác sĩ Vũ Đình Hải là một trong những bác sĩ tiên phong áp dụng kỹ thuật tiêm huyết tương giàu tiểu cầu PRP và tế bào sinh học trong bảo tồn khớp gối và sụn khớp không phẫu thuật.',
    training: [
      { year: '1999', title: 'Bác sĩ Đa khoa', institution: 'Đại học Y Hà Nội' },
      { year: '2008', title: 'Tiến sĩ Cơ Xương Khớp', institution: 'Đại học Quốc gia Seoul, Hàn Quốc' }
    ],
    experience: [
      { period: '2000 - 2018', role: 'Bác sĩ Khoa Khớp', workplace: 'Bệnh viện Đa khoa Phương Nam' },
      { period: '2018 - Nay', role: 'Giám đốc chuyên môn', workplace: 'Phòng khám Cơ Xương Khớp Phục Hưng' }
    ],
    awards: [{ year: '2017', title: 'Thầy thuốc tiêu biểu ngành Chấn thương Chỉnh hình' }],
    price: 450000,
    onlinePrice: 300000,
    bookingNotice: 'Người bệnh mang theo phim X-quang hoặc MRI cột sống, khớp gối đã chụp gần đây.',
    rating: 4.89,
    reviewCount: 275,
    isVerified: true,
    isFeaturedHome: true,
    isOnlineConsultAvailable: true,
    isOnlineNow: true,
    status: 'ACTIVE',
    consultationsCount: 1380
  },
  {
    id: 'bs-dang-thu-thao',
    slug: 'bs-cki-dang-thu-thao',
    email: 'bs.thuthao@medibook.vn',
    accountPassword: 'Doctor@123',
    title: 'BS. CKI',
    fullName: 'Đặng Thu Thảo',
    gender: 'NU',
    avatar: DOCTOR_PHOTOS_FEMALE[2],
    experienceYears: 14,
    position: 'Bác sĩ Chuyên khoa Tai Mũi Họng Nhi & Người Lớn',
    workplace: 'Phòng khám Tai Mũi Họng Á Châu',
    facilityId: 'pk-tai-mui-hong-achau',
    clinicAddress: '450 Nguyễn Thị Minh Khai, Phường 5, Quận 3, TP.HCM',
    specialtyIds: ['tai-mui-hong', 'nhi-khoa'],
    diseasesTreated: ['Viêm xoang mạn tính', 'Viêm VA trẻ em', 'Ù tai - Giảm thính lực', 'Viêm tai giữa mủ', 'Hạt xơ dây thanh'],
    intro: 'Bác sĩ Thu Thảo được đào tạo bài bản về nội soi Tai Mũi Họng ống mềm không đau, giúp chẩn đoán chính xác và thao tác nhẹ nhàng tối đa cho trẻ em và người nhạy cảm.',
    training: [
      { year: '2010', title: 'Bác sĩ Đa khoa', institution: 'Đại học Y Dược Cần Thơ' },
      { year: '2016', title: 'Bác sĩ Chuyên khoa 1 TMH', institution: 'Đại học Y Dược TP.HCM' }
    ],
    experience: [
      { period: '2011 - 2019', role: 'Bác sĩ TMH', workplace: 'Bệnh viện Đa khoa An Khang' },
      { period: '2019 - Nay', role: 'Bác sĩ chính', workplace: 'Phòng khám Tai Mũi Họng Á Châu' }
    ],
    awards: [{ year: '2020', title: 'Bác sĩ trẻ cống hiến vì cộng đồng' }],
    price: 280000,
    onlinePrice: 180000,
    bookingNotice: 'Khi có triệu chứng nuốt vướng hoặc đau tai dữ dội, người bệnh nên đặt khám sớm trong ngày.',
    rating: 4.85,
    reviewCount: 230,
    isVerified: true,
    isFeaturedHome: true,
    isOnlineConsultAvailable: true,
    isOnlineNow: true,
    status: 'ACTIVE',
    consultationsCount: 1120
  },
  {
    id: 'bs-ngo-duc-thang',
    slug: 'ts-bs-ngo-duc-thang',
    email: 'bs.ducthang@medibook.vn',
    accountPassword: 'Doctor@123',
    title: 'TS. BS',
    fullName: 'Ngô Đức Thắng',
    gender: 'NAM',
    avatar: DOCTOR_PHOTOS_MALE[4],
    experienceYears: 21,
    position: 'Trưởng đơn vị Nội Thần Kinh & Đột Quỵ',
    workplace: 'Bệnh viện Đa khoa Bách Khoa Quốc tế',
    facilityId: 'bv-bach-khoa',
    clinicAddress: '156 Nguyễn Hữu Cảnh, Phường 22, Quận Bình Thạnh, TP.HCM',
    specialtyIds: ['noi-than-kinh', 'lao-khoa'],
    diseasesTreated: ['Đau nửa đầu Migraine', 'Đột quỵ não', 'Động kinh', 'Bệnh Parkinson', 'Mất ngủ kinh niên'],
    intro: 'Tiến sĩ Thắng có bề dày 21 năm nghiên cứu về điện não đồ, điện cơ và điều trị các bệnh thoái hóa thần kinh trung ương ở người trưởng thành và người cao tuổi.',
    training: [
      { year: '2003', title: 'Bác sĩ Đa khoa', institution: 'Đại học Y Hà Nội' },
      { year: '2012', title: 'Tiến sĩ Thần kinh học', institution: 'Đại học Sydney, Úc' }
    ],
    experience: [
      { period: '2004 - 2017', role: 'Bác sĩ Khoa Thần Kinh', workplace: 'Bệnh viện Đa khoa Phương Nam' },
      { period: '2017 - Nay', role: 'Trưởng đơn vị Thần kinh', workplace: 'Bệnh viện Đa khoa Bách Khoa' }
    ],
    awards: [{ year: '2016', title: 'Học bổng Nghiên cứu Đột quỵ Quốc tế WSO' }],
    price: 480000,
    onlinePrice: 320000,
    bookingNotice: 'Người bệnh mất ngủ vui lòng ghi chép lại nhật ký giấc ngủ 5 ngày gần nhất trước buổi khám.',
    rating: 4.91,
    reviewCount: 198,
    isVerified: true,
    isFeaturedHome: true,
    isOnlineConsultAvailable: true,
    isOnlineNow: false,
    status: 'ACTIVE',
    consultationsCount: 950
  }
];

// Sinh thêm 52 bác sĩ chi tiết để đạt tổng cộng 60 bác sĩ
const FIRST_NAMES_MALE = ['Tuấn', 'Dũng', 'Huy', 'Thành', 'Bình', 'Hải', 'Khang', 'Tùng', 'Đức', 'Cường', 'Phúc', 'Lộc', 'Tâm', 'Nam', 'Trí', 'Bách'];
const FIRST_NAMES_FEMALE = ['Lan', 'Hương', 'Linh', 'Trang', 'Hà', 'Phương', 'Mai', 'Thảo', 'Yến', 'Quỳnh', 'Nga', 'Bích', 'Chi', 'Vy', 'Oanh', 'Hạnh'];
const MID_NAMES = ['Văn', 'Thị', 'Đình', 'Thanh', 'Hữu', 'Ngọc', 'Quang', 'Minh', 'Xuân', 'Kim'];
const LAST_NAMES = ['Nguyễn', 'Trần', 'Lê', 'Phạm', 'Hoàng', 'Huỳnh', 'Phan', 'Vũ', 'Võ', 'Đặng', 'Bùi', 'Đỗ', 'Hồ', 'Ngô', 'Dương'];

const TITLES: ('BS' | 'BS. CKI' | 'BS. CKII' | 'ThS. BS' | 'TS. BS' | 'PGS. TS. BS')[] = [
  'BS. CKI', 'ThS. BS', 'BS. CKII', 'TS. BS', 'BS', 'PGS. TS. BS'
];

const SPECIALTY_KEYS = [
  'nhi-khoa', 'san-phu-khoa', 'da-lieu', 'tieu-hoa', 'co-xuong-khop', 'di-ung-mien-dich',
  'gay-me-hoi-suc', 'tai-mui-hong', 'ung-buou', 'tim-mach', 'lao-khoa', 'chan-thuong-chinh-hinh',
  'hoi-suc-cap-cuu', 'ngoai-tong-quat', 'y-hoc-du-phong', 'rang-ham-mat', 'truyen-nhiem',
  'noi-than', 'noi-tiet', 'tam-than', 'ho-hap', 'xet-nghiem', 'huyet-hoc', 'tam-ly',
  'noi-than-kinh', 'phuc-hoi-chuc-nang', 'vo-sinh-hiem-muon', 'y-hoc-co-truyen', 'nhan-khoa',
  'nam-khoa', 'ngoai-tiet-nieu', 'chan-doan-hinh-anh', 'noi-tong-quat', 'dinh-duong',
  'ngoai-long-nguc-mach-mau', 'phau-thuat-tao-hinh'
];

const FACILITY_MAP: { id: string; name: string }[] = [
  { id: 'bv-medicare-saigon', name: 'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn' },
  { id: 'bv-an-khang', name: 'Bệnh viện Đa khoa An Khang' },
  { id: 'bv-minh-tam', name: 'Bệnh viện Đa khoa Quốc tế Minh Tâm' },
  { id: 'bv-hanh-phuc', name: 'Bệnh viện Phụ sản - Nhi Hạnh Phúc' },
  { id: 'bv-phuong-nam', name: 'Bệnh viện Đa khoa Phương Nam' },
  { id: 'bv-bach-khoa', name: 'Bệnh viện Đa khoa Bách Khoa Quốc tế' },
  { id: 'bv-van-hanh-dn', name: 'Bệnh viện Đa khoa Quốc tế Vạn Hạnh Đà Nẵng' },
  { id: 'bv-tue-tinh-tn', name: 'Bệnh viện Đa khoa Tuệ Tĩnh Tây Nguyên' },
  { id: 'pk-phuc-an', name: 'Phòng khám Đa khoa Phúc An' },
  { id: 'pk-tan-binh', name: 'Phòng khám Đa khoa Tân Bình Hà Nội' },
  { id: 'pk-quoc-te-an-lanh', name: 'Phòng khám Đa khoa Quốc tế An Lành' },
  { id: 'pk-da-lieu-saigon', name: 'Phòng khám Chuyên khoa Da liễu Sài Gòn' },
  { id: 'pk-co-xuong-khop-drknee', name: 'Phòng khám Cơ Xương Khớp & Cột Sống Phục Hưng' },
  { id: 'pk-mat-troi-nho', name: 'Phòng khám Nhi khoa Mặt Trời Nhỏ' },
  { id: 'pk-tim-mach-thang-long', name: 'Phòng khám Tim Mạch Thăng Long Hà Nội' },
  { id: 'pk-nha-khoa-nu-cuoi-xanh', name: 'Phòng khám Nha khoa Nụ Cười Xanh' }
];
const FACILITY_LOOKUP = new Map(INITIAL_FACILITIES.map((f) => [f.id, f]));

// Phân bổ ảnh Unsplash cho các bác sĩ featured tiếp theo (từ index 9 đến 20)
// Không để trùng ảnh giữa các card hiển thị cạnh nhau
let maleUnsplashIndex = 5;
let femaleUnsplashIndex = 3;
let neutralIndex = 0;

let maleRandomCounter = 9;
let femaleRandomCounter = 9;

for (let i = 9; i <= 60; i++) {
  const isFemale = i % 2 === 0;
  const lName = LAST_NAMES[i % LAST_NAMES.length];
  const mName = isFemale ? 'Thị' : MID_NAMES[i % MID_NAMES.length];
  const fName = isFemale ? FIRST_NAMES_FEMALE[i % FIRST_NAMES_FEMALE.length] : FIRST_NAMES_MALE[i % FIRST_NAMES_MALE.length];
  const fullName = `${lName} ${mName} ${fName}`;
  const title = TITLES[i % TITLES.length];
  const expYears = 8 + (i % 22);

  const isFeatured = i <= 20;

  // Bác sĩ i = 16 chuyên khoa răng-hàm-mặt để gán ảnh nha khoa đặc biệt
  const specKey1 = i === 16 ? 'rang-ham-mat' : SPECIALTY_KEYS[i % SPECIALTY_KEYS.length];
  const specKey2 = SPECIALTY_KEYS[(i + 7) % SPECIALTY_KEYS.length];
  const facObj = FACILITY_MAP[i % FACILITY_MAP.length];
  const facDetail = FACILITY_LOOKUP.get(facObj.id);

  let avatarUrl = '';

  if (isFeatured) {
    if (specKey1 === 'rang-ham-mat' || specKey2 === 'rang-ham-mat') {
      avatarUrl = DOCTOR_PHOTO_DENTIST;
    } else if (isFemale) {
      if (femaleUnsplashIndex < DOCTOR_PHOTOS_FEMALE.length) {
        avatarUrl = DOCTOR_PHOTOS_FEMALE[femaleUnsplashIndex++];
      } else {
        avatarUrl = DOCTOR_PHOTOS_NEUTRAL[neutralIndex++ % DOCTOR_PHOTOS_NEUTRAL.length];
      }
    } else {
      if (maleUnsplashIndex < DOCTOR_PHOTOS_MALE.length) {
        avatarUrl = DOCTOR_PHOTOS_MALE[maleUnsplashIndex++];
      } else {
        avatarUrl = DOCTOR_PHOTOS_NEUTRAL[neutralIndex++ % DOCTOR_PHOTOS_NEUTRAL.length];
      }
    }
  } else {
    // Các bác sĩ còn lại dùng randomuser.me theo đúng giới tính
    if (isFemale) {
      avatarUrl = `https://randomuser.me/api/portraits/women/${femaleRandomCounter}.jpg`;
      femaleRandomCounter = (femaleRandomCounter % 90) + 1;
    } else {
      avatarUrl = `https://randomuser.me/api/portraits/men/${maleRandomCounter}.jpg`;
      maleRandomCounter = (maleRandomCounter % 90) + 1;
    }
  }

  const price = 250000 + (i % 7) * 50000;
  const onlinePrice = Math.round(price * 0.7 / 10000) * 10000;
  const isOnlineNow = i % 3 === 0;

  INITIAL_DOCTORS.push({
    id: `bs-dr-${i}`,
    slug: `${title.toLowerCase().replace(/[^a-z0-9]/g, '-')}-${fullName.toLowerCase().replace(/[^a-z0-9]/g, '-')}-${i}`,
    title,
    fullName,
    gender: isFemale ? 'NU' : 'NAM',
    avatar: avatarUrl,
    experienceYears: expYears,
    position: i % 4 === 0 ? 'Trưởng Đơn vị Thăm khám' : i % 3 === 0 ? 'Phó Trưởng Khoa Khám' : 'Bác sĩ Chuyên khoa Cấp cao',
    workplace: facObj.name,
    facilityId: facObj.id,
    facilityProvince: facDetail?.address?.province,
    clinicAddress: facDetail?.address?.full || 'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM',
    specialtyIds: [specKey1, specKey2],
    diseasesTreated: [
      `Bệnh lý ${specKey1} mạn tính`,
      `Khám và tư vấn chuyên sâu ${specKey2}`,
      'Tầm soát triệu chứng lâm sàng thường gặp',
      'Đánh giá hiệu quả phác đồ dùng thuốc'
    ],
    intro: `Bác sĩ ${fullName} tốt nghiệp hệ chính quy Đại học Y Dược, có hơn ${expYears} năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.`,
    training: [
      { year: `${2024 - expYears}`, title: 'Tốt nghiệp Bác sĩ Y khoa', institution: 'Đại học Y Dược TP.HCM' },
      { year: `${2024 - expYears + 5}`, title: 'Hoàn thành chương trình Chuyên khoa', institution: 'Đại học Y Dược' }
    ],
    experience: [
      { period: `${2024 - expYears} - Nay`, role: 'Bác sĩ điều trị', workplace: facObj.name }
    ],
    awards: [
      { year: `${2020 + (i % 4)}`, title: 'Chiến sĩ thi đua cấp cơ sở ngành Y' }
    ],
    price,
    onlinePrice,
    bookingNotice: 'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.',
    rating: parseFloat((4.6 + (i % 4) * 0.1).toFixed(1)),
    reviewCount: 45 + (i * 5) % 180,
    isVerified: true,
    isFeaturedHome: isFeatured,
    isOnlineConsultAvailable: true,
    isOnlineNow,
    status: 'ACTIVE',
    consultationsCount: 300 + i * 25
  });
}
