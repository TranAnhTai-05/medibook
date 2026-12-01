import { Facility } from '../types';
import { generateFacilityLogoSvg } from '../lib/svgLogo';
import { HOSPITAL_COVERS, buildFacilityGallery } from './images';

const SPECIALTY_CATALOG: { id: string; label: string; serviceName: string; category: string; price: number }[] = [
  { id: 'nhi-khoa', label: 'Nhi khoa', serviceName: 'Khám Nhi khoa tổng quát & Hô hấp trẻ em', category: 'Nhi khoa', price: 220000 },
  { id: 'san-phu-khoa', label: 'Sản phụ khoa', serviceName: 'Khám Sản Phụ khoa & Siêu âm thai 4D', category: 'Sản phụ khoa', price: 320000 },
  { id: 'da-lieu', label: 'Da liễu', serviceName: 'Khám Da liễu chuyên sâu & Soi da', category: 'Da liễu', price: 250000 },
  { id: 'tieu-hoa', label: 'Tiêu hoá', serviceName: 'Khám Tiêu hoá - Gan mật & Tư vấn nội soi', category: 'Tiêu hoá', price: 300000 },
  { id: 'co-xuong-khop', label: 'Cơ xương khớp', serviceName: 'Khám Cơ xương khớp & Đo loãng xương', category: 'Cơ xương khớp', price: 280000 },
  { id: 'di-ung-mien-dich', label: 'Dị ứng - miễn dịch', serviceName: 'Tầm soát Dị ứng & Test dị nguyên', category: 'Dị ứng - Miễn dịch', price: 350000 },
  { id: 'gay-me-hoi-suc', label: 'Gây mê hồi sức', serviceName: 'Khám tiền mê & Tư vấn giảm đau sau phẫu thuật', category: 'Gây mê hồi sức', price: 300000 },
  { id: 'tai-mui-hong', label: 'Tai - mũi - họng', serviceName: 'Khám Tai Mũi Họng & Nội soi ống mềm', category: 'Tai Mũi Họng', price: 260000 },
  { id: 'ung-buou', label: 'Ung bướu', serviceName: 'Tầm soát Ung thư sớm & Hội chẩn chuyên khoa', category: 'Ung bướu', price: 500000 },
  { id: 'tim-mach', label: 'Tim mạch', serviceName: 'Khám Tim mạch, ECG & Siêu âm Doppler tim', category: 'Tim mạch', price: 420000 },
  { id: 'lao-khoa', label: 'Lão khoa', serviceName: 'Khám Lão khoa toàn diện cho người cao tuổi', category: 'Lão khoa', price: 280000 },
  { id: 'chan-thuong-chinh-hinh', label: 'Chấn thương chỉnh hình', serviceName: 'Khám Chấn thương chỉnh hình & Tư vấn thay khớp', category: 'Chỉnh hình', price: 350000 },
  { id: 'hoi-suc-cap-cuu', label: 'Hồi sức cấp cứu', serviceName: 'Khám sàng lọc cấp cứu & Đánh giá chức năng sống', category: 'Cấp cứu', price: 320000 },
  { id: 'ngoai-tong-quat', label: 'Ngoại tổng quát', serviceName: 'Khám Ngoại tổng quát & Hội chẩn phẫu thuật nội soi', category: 'Ngoại khoa', price: 300000 },
  { id: 'y-hoc-du-phong', label: 'Y học dự phòng', serviceName: 'Tư vấn Y học dự phòng & Kiểm tra sức khỏe định kỳ', category: 'Dự phòng', price: 200000 },
  { id: 'rang-ham-mat', label: 'Răng - Hàm - Mặt', serviceName: 'Khám Răng Hàm Mặt & Chụp phim toàn hàm Panorama', category: 'Răng Hàm Mặt', price: 240000 },
  { id: 'truyen-nhiem', label: 'Truyền nhiễm', serviceName: 'Khám Bệnh truyền nhiễm, Viêm gan B - C & Sốt xuất huyết', category: 'Truyền nhiễm', price: 260000 },
  { id: 'noi-than', label: 'Nội thận', serviceName: 'Khám Nội thận, Tiết niệu & Đánh giá chức năng lọc cầu thận', category: 'Nội thận', price: 310000 },
  { id: 'noi-tiet', label: 'Nội tiết', serviceName: 'Khám Nội tiết, Tiểu đường & Siêu âm tuyến giáp', category: 'Nội tiết', price: 290000 },
  { id: 'tam-than', label: 'Tâm thần', serviceName: 'Khám Tâm thần học, Rối loạn giấc ngủ & Lo âu', category: 'Sức khỏe tâm thần', price: 360000 },
  { id: 'ho-hap', label: 'Hô hấp', serviceName: 'Khám Hô hấp, Đo hô hấp ký & Tầm soát hen - COPD', category: 'Hô hấp', price: 300000 },
  { id: 'xet-nghiem', label: 'Xét nghiệm', serviceName: 'Gói Xét nghiệm Sinh hóa máu & Tầm soát tổng quát', category: 'Xét nghiệm', price: 480000 },
  { id: 'huyet-hoc', label: 'Huyết học', serviceName: 'Khám Huyết học lâm sàng & Đánh giá đông máu', category: 'Huyết học', price: 320000 },
  { id: 'tam-ly', label: 'Tâm lý', serviceName: 'Tham vấn Tâm lý lâm sàng & Trị liệu nhận thức', category: 'Tâm lý', price: 400000 },
  { id: 'noi-than-kinh', label: 'Nội thần kinh', serviceName: 'Khám Nội thần kinh, Đau đầu mạn & Tầm soát đột quỵ', category: 'Thần kinh', price: 380000 },
  { id: 'ngon-ngu-tri-lieu', label: 'Ngôn ngữ trị liệu', serviceName: 'Đánh giá & Can thiệp Ngôn ngữ trị liệu', category: 'Ngôn ngữ trị liệu', price: 290000 },
  { id: 'phuc-hoi-chuc-nang', label: 'Phục hồi chức năng', serviceName: 'Khám & Vật lý trị liệu Phục hồi chức năng vận động', category: 'Phục hồi chức năng', price: 270000 },
  { id: 'vo-sinh-hiem-muon', label: 'Vô sinh hiếm muộn', serviceName: 'Khám & Tư vấn Hỗ trợ sinh sản IUI / IVF', category: 'Hiếm muộn', price: 450000 },
  { id: 'y-hoc-co-truyen', label: 'Y học cổ truyền', serviceName: 'Khám Đông y bắt mạch, Châm cứu & Cấy chỉ', category: 'Y học cổ truyền', price: 220000 },
  { id: 'lao-benh-phoi', label: 'Lao - bệnh phổi', serviceName: 'Khám Lao - Bệnh phổi & Chụp X-Quang ngực thẳng', category: 'Bệnh phổi', price: 280000 },
  { id: 'y-hoc-the-thao', label: 'Y học thể thao', serviceName: 'Khám Chấn thương thể thao & Phục hồi dây chằng', category: 'Y học thể thao', price: 340000 },
  { id: 'nhan-khoa', label: 'Nhãn khoa', serviceName: 'Khám Mắt chuyên sâu, Đo khúc xạ & Soi đáy mắt', category: 'Nhãn khoa', price: 250000 },
  { id: 'nam-khoa', label: 'Nam khoa', serviceName: 'Khám Nam khoa & Sức khỏe sinh sản nam giới', category: 'Nam khoa', price: 330000 },
  { id: 'ngoai-tiet-nieu', label: 'Ngoại tiết niệu', serviceName: 'Khám Ngoại tiết niệu, Sỏi thận & Tuyến tiền liệt', category: 'Tiết niệu', price: 310000 },
  { id: 'chan-doan-hinh-anh', label: 'Chẩn đoán hình ảnh', serviceName: 'Chụp MRI / CT Scanner đa lát cắt & Siêu âm màu', category: 'Chẩn đoán hình ảnh', price: 1450000 },
  { id: 'ngoai-than-kinh', label: 'Ngoại thần kinh', serviceName: 'Khám Ngoại thần kinh & Hội chẩn cột sống - sọ não', category: 'Ngoại thần kinh', price: 420000 },
  { id: 'noi-tong-quat', label: 'Nội tổng quát', serviceName: 'Khám Nội tổng quát & Sàng lọc bệnh lý mạn tính', category: 'Nội tổng quát', price: 220000 },
  { id: 'dinh-duong', label: 'Dinh dưỡng', serviceName: 'Khám Dinh dưỡng & Thiết kế thực đơn bệnh lý', category: 'Dinh dưỡng', price: 240000 },
  { id: 'ngoai-long-nguc-mach-mau', label: 'Ngoại lồng ngực - mạch máu', serviceName: 'Khám Mạch máu ngoại biên & Suy giãn tĩnh mạch', category: 'Lồng ngực - Mạch máu', price: 360000 },
  { id: 'phau-thuat-tao-hinh', label: 'Phẫu thuật tạo hình', serviceName: 'Tư vấn Phẫu thuật tạo hình & Điều trị sẹo chuyên sâu', category: 'Tạo hình thẩm mỹ', price: 400000 }
];

interface ProvinceSeedConfig {
  code: string;
  province: string;
  phonePrefix: string;
  baseLat: number;
  baseLng: number;
  locations: { district: string; ward: string; street: string }[];
  hospitalNames: { name: string; slugSuffix: string; slogan: string }[];
}

const PROVINCE_CONFIGS: ProvinceSeedConfig[] = [
  {
    code: 'hcm',
    province: 'TP. Hồ Chí Minh',
    phonePrefix: '028 38',
    baseLat: 10.7769,
    baseLng: 106.7009,
    locations: [
      { district: 'Quận 1', ward: 'Phường Bến Nghé', street: 'Số 115 Hai Bà Trưng' },
      { district: 'Quận 3', ward: 'Phường Võ Thị Sáu', street: 'Số 240 Cách Mạng Tháng Tám' },
      { district: 'Quận 5', ward: 'Phường 12', street: 'Số 386 Nguyễn Trãi' },
      { district: 'Quận 7', ward: 'Phường Tân Phú', street: 'Số 92 Nguyễn Lương Bằng' },
      { district: 'Quận 10', ward: 'Phường 14', street: 'Số 418 Thành Thái' },
      { district: 'Quận Bình Thạnh', ward: 'Phường 25', street: 'Số 142 Điện Biên Phủ' },
      { district: 'TP. Thủ Đức', ward: 'Phường Thảo Điền', street: 'Số 66 Quốc Hương' }
    ],
    hospitalNames: [
      { name: 'Bệnh viện Đa khoa Sài Gòn Nam', slugSuffix: 'da-khoa-sai-gon-nam', slogan: 'Y đức vẹn toàn - Chăm sóc chuẩn quốc tế' },
      { name: 'Bệnh viện Chuyên khoa Tim Mạch Gia Định', slugSuffix: 'tim-mach-gia-dinh', slogan: 'Trái tim khỏe mạnh - Cuộc sống an vui' },
      { name: 'Bệnh viện Phụ Sản & Nhi Đồng Tâm', slugSuffix: 'phu-san-nhi-dong-tam', slogan: 'Nâng niu mầm sống - Vẹn tròn hạnh phúc' },
      { name: 'Bệnh viện Đa khoa Phú Mỹ Hưng', slugSuffix: 'da-khoa-phu-my-hung', slogan: 'Công nghệ hiện đại - Phục vụ tận tâm' },
      { name: 'Bệnh viện Chỉnh Hình & Phục Hồi Tân Sơn Nhất', slugSuffix: 'chinh-hinh-tan-son-nhat', slogan: 'Khôi phục vận động - Trở lại cuộc sống' },
      { name: 'Bệnh viện Ung Bướu & Xạ Trị Phương Đông', slugSuffix: 'ung-buou-phuong-dong', slogan: 'Đồng hành chiến thắng bệnh hiểm nghèo' },
      { name: 'Bệnh viện Mắt & Nhãn Khoa Bến Thành', slugSuffix: 'mat-ben-thanh', slogan: 'Đôi mắt sáng khỏe - Tầm nhìn tương lai' },
      { name: 'Bệnh viện Đa khoa Quốc tế Thủ Đức', slugSuffix: 'quoc-te-thu-duc', slogan: 'Chất lượng hàng đầu khu Đông Sài Gòn' },
      { name: 'Bệnh viện Tiêu Hóa & Gan Mật Chợ Lớn', slugSuffix: 'tieu-hoa-cho-lon', slogan: 'Nội soi nhẹ nhàng - Chẩn đoán chuẩn xác' },
      { name: 'Bệnh viện Da Liễu & Thẩm Mỹ Kỳ Hòa', slugSuffix: 'da-lieu-ky-hoa', slogan: 'Làn da khỏe đẹp - Tự tin tỏa sáng' },
      { name: 'Bệnh viện Tai Mũi Họng & Hô Hấp Phú Nhuận', slugSuffix: 'tai-mui-hong-phu-nhuan', slogan: 'Hơi thở thông suốt - Sức khỏe bền lâu' },
      { name: 'Bệnh viện Răng Hàm Mặt Hoa Lư', slugSuffix: 'rang-ham-mat-hoa-lu', slogan: 'Nụ cười rạng rỡ - Chuẩn nha khoa hiện đại' },
      { name: 'Bệnh viện Nội Tiết & Đái Tháo Đường Tân Phú', slugSuffix: 'noi-tiet-tan-phu', slogan: 'Kiểm soát chuyển hóa - Sống khỏe mỗi ngày' },
      { name: 'Bệnh viện Thần Kinh & Đột Quỵ Gò Vấp', slugSuffix: 'than-kinh-go-vap', slogan: 'Can thiệp kịp thời - Bảo vệ tế bào não' },
      { name: 'Bệnh viện Đa khoa Hạnh Phúc Sài Gòn', slugSuffix: 'da-khoa-hanh-phuc-saigon', slogan: 'Chăm sóc gia đình Việt trọn niềm tin' },
      { name: 'Bệnh viện Huyết Học & Truyền Nhiễm Bình Tân', slugSuffix: 'huyet-hoc-binh-tan', slogan: 'Xét nghiệm chuyên sâu - Điều trị hiệu quả' },
      { name: 'Bệnh viện Y Học Cổ Truyền & Châm Cứu Khánh Hội', slugSuffix: 'yhct-khanh-hoi', slogan: 'Tinh hoa Đông y kết hợp Y học hiện đại' },
      { name: 'Bệnh viện Lão Khoa & Dinh Dưỡng Quận 10', slugSuffix: 'lao-khoa-quan-10', slogan: 'Tuổi vàng an khang - Trọn vẹn nghĩa tình' },
      { name: 'Bệnh viện Nam Khoa & Hiếm Muộn Thiên Phúc', slugSuffix: 'nam-khoa-thien-phuc', slogan: 'Thắp sáng hy vọng - Gắn kết yêu thương' },
      { name: 'Bệnh viện Thận & Tiết Niệu Hòa Bình HCM', slugSuffix: 'than-tiet-nieu-hoa-binh-hcm', slogan: 'Điều trị ít xâm lấn - Phục hồi nhanh chóng' },
      { name: 'Bệnh viện Đa khoa Cửa Ngõ Đông Sài Gòn', slugSuffix: 'cua-ngo-dong-saigon', slogan: 'Khám chữa bệnh BHYT thuận tiện mọi lúc' }
    ]
  },
  {
    code: 'hn',
    province: 'Hà Nội',
    phonePrefix: '024 39',
    baseLat: 21.0285,
    baseLng: 105.8542,
    locations: [
      { district: 'Quận Ba Đình', ward: 'Phường Kim Mã', street: 'Số 104 Ngọc Khánh' },
      { district: 'Quận Hoàn Kiếm', ward: 'Phường Tràng Tiền', street: 'Số 58 Hai Bà Trưng' },
      { district: 'Quận Đống Đa', ward: 'Phường Láng Thượng', street: 'Số 216 Chùa Láng' },
      { district: 'Quận Cầu Giấy', ward: 'Phường Trung Hòa', street: 'Số 165 Trần Duy Hưng' },
      { district: 'Quận Hai Bà Trưng', ward: 'Phường Bạch Mai', street: 'Số 320 Giải Phóng' },
      { district: 'Quận Thanh Xuân', ward: 'Phường Nhân Chính', street: 'Số 88 Lê Văn Lương' },
      { district: 'Quận Hà Đông', ward: 'Phường Văn Quán', street: 'Số 134 Quang Trung' }
    ],
    hospitalNames: [
      { name: 'Bệnh viện Đa khoa Quốc tế Thăng Long', slugSuffix: 'quoc-te-thang-long', slogan: 'Chuẩn y tế Thủ đô - Tận tâm phục vụ' },
      { name: 'Bệnh viện Chuyên khoa Tim Mạch Đông Đô', slugSuffix: 'tim-mach-dong-do', slogan: 'Can thiệp mạch vành chuyên sâu hàng đầu' },
      { name: 'Bệnh viện Phụ Sản & Nhi Tràng An', slugSuffix: 'phu-san-nhi-trang-an', slogan: 'Đồng hành cùng mẹ và bé yêu khỏe mạnh' },
      { name: 'Bệnh viện Đa khoa Hồ Tây', slugSuffix: 'da-khoa-ho-tay', slogan: 'Không gian xanh - Dịch vụ y tế chất lượng cao' },
      { name: 'Bệnh viện Chấn Thương Chỉnh Hình Kinh Bắc', slugSuffix: 'chinh-hinh-kinh-bac', slogan: 'Chuyên sâu phẫu thuật khớp và cột sống' },
      { name: 'Bệnh viện Ung Bướu & Xạ Trị Bạch Đằng', slugSuffix: 'ung-buou-bach-dang', slogan: 'Tầm soát chính xác - Điều trị cá thể hóa' },
      { name: 'Bệnh viện Mắt & Nhãn Khoa Hoàn Kiếm', slugSuffix: 'mat-hoan-kiem', slogan: 'Công nghệ Phaco & Lasik không chạm' },
      { name: 'Bệnh viện Đa khoa Thanh Xuân Hà Nội', slugSuffix: 'da-khoa-thanh-xuan-hn', slogan: 'Khám nhanh chóng - Thủ tục minh bạch' },
      { name: 'Bệnh viện Tiêu Hóa & Gan Mật Láng Hạ', slugSuffix: 'tieu-hoa-lang-ha', slogan: 'Nội soi NBI hiện đại không đau' },
      { name: 'Bệnh viện Da Liễu & Thẩm Mỹ Cầu Giấy', slugSuffix: 'da-lieu-cau-giay', slogan: 'Điều trị da chuẩn y khoa bền vững' },
      { name: 'Bệnh viện Tai Mũi Họng & Hô Hấp Ba Đình', slugSuffix: 'tai-mui-hong-ba-dinh', slogan: 'Chuyên gia đầu ngành Tai Mũi Họng Hà Nội' },
      { name: 'Bệnh viện Răng Hàm Mặt Cổ Loa', slugSuffix: 'rang-ham-mat-co-loa', slogan: 'Nha khoa kỹ thuật cao an toàn tuyệt đối' },
      { name: 'Bệnh viện Nội Tiết & Đái Tháo Đường Đống Đa', slugSuffix: 'noi-tiet-dong-da', slogan: 'Chẩn đoán sớm - Quản lý bệnh mạn tính toàn diện' },
      { name: 'Bệnh viện Thần Kinh & Đột Quỵ Hai Bà Trưng', slugSuffix: 'than-kinh-hai-ba-trung', slogan: 'Giờ vàng cấp cứu đột quỵ 24/7' },
      { name: 'Bệnh viện Đa khoa Hà Đông Quốc tế', slugSuffix: 'ha-dong-quoc-te', slogan: 'Chăm sóc sức khỏe toàn diện phía Tây Thủ đô' },
      { name: 'Bệnh viện Huyết Học & Truyền Nhiễm Long Biên', slugSuffix: 'huyet-hoc-long-bien', slogan: 'Chính xác trong từng kết quả cận lâm sàng' },
      { name: 'Bệnh viện Y Học Cổ Truyền Ngọc Hà', slugSuffix: 'yhct-ngoc-ha', slogan: 'Kế thừa y học dân tộc kết hợp phục hồi chức năng' },
      { name: 'Bệnh viện Lão Khoa & Dinh Dưỡng Tây Hồ', slugSuffix: 'lao-khoa-tay-ho', slogan: 'Nâng cao chất lượng sống người cao tuổi' },
      { name: 'Bệnh viện Nam Khoa & Hiếm Muộn Hồng Hà', slugSuffix: 'nam-khoa-hong-ha', slogan: 'Đồng hành giải pháp sinh sản hiện đại' },
      { name: 'Bệnh viện Thận & Tiết Niệu Việt Đức Nam', slugSuffix: 'than-tiet-nieu-viet-duc-nam', slogan: 'Công nghệ tán sỏi laser ít xâm lấn' },
      { name: 'Bệnh viện Đa khoa Hoàng Mai', slugSuffix: 'da-khoa-hoang-mai', slogan: 'Chuyên nghiệp - Minh bạch - Tận tình' }
    ]
  },
  {
    code: 'dn',
    province: 'Đà Nẵng',
    phonePrefix: '0236 38',
    baseLat: 16.0544,
    baseLng: 108.2022,
    locations: [
      { district: 'Quận Hải Châu', ward: 'Phường Hải Châu I', street: 'Số 72 Bạch Đằng' },
      { district: 'Quận Thanh Khê', ward: 'Phường Chính Gián', street: 'Số 210 Điện Biên Phủ' },
      { district: 'Quận Sơn Trà', ward: 'Phường An Hải Bắc', street: 'Số 45 Ngô Quyền' },
      { district: 'Quận Ngũ Hành Sơn', ward: 'Phường Khuê Mỹ', street: 'Số 118 Lê Văn Hiến' },
      { district: 'Quận Liên Chiểu', ward: 'Phường Hòa Khánh Bắc', street: 'Số 306 Tôn Đức Thắng' },
      { district: 'Quận Cẩm Lệ', ward: 'Phường Khuê Trung', street: 'Số 95 Cách Mạng Tháng Tám' }
    ],
    hospitalNames: [
      { name: 'Bệnh viện Đa khoa Quốc tế Sông Hàn', slugSuffix: 'quoc-te-song-han', slogan: 'Trung tâm y tế hiện đại nhất miền Trung' },
      { name: 'Bệnh viện Chuyên khoa Tim Mạch Hải Châu', slugSuffix: 'tim-mach-hai-chau', slogan: 'Chăm sóc tim mạch chuyên sâu chuẩn quốc tế' },
      { name: 'Bệnh viện Phụ Sản & Nhi Đà Nẵng Mới', slugSuffix: 'phu-san-nhi-da-nang-moi', slogan: 'An toàn sinh nở - Nâng bước trẻ thơ' },
      { name: 'Bệnh viện Đa khoa Sơn Trà', slugSuffix: 'da-khoa-son-tra', slogan: 'Phục vụ tận tâm - Khám chữa bệnh BHYT nhanh' },
      { name: 'Bệnh viện Chấn Thương Chỉnh Hình Ngũ Hành Sơn', slugSuffix: 'chinh-hinh-ngu-hanh-son', slogan: 'Điều trị chấn thương thể thao & cột sống' },
      { name: 'Bệnh viện Ung Bướu & Xạ Trị Miền Trung', slugSuffix: 'ung-buou-mien-trung', slogan: 'Chẩn đoán hình ảnh đa lát cắt hiện đại' },
      { name: 'Bệnh viện Mắt & Nhãn Khoa Bạch Đằng', slugSuffix: 'mat-bach-dang', slogan: 'Bảo vệ thị lực cho mọi lứa tuổi' },
      { name: 'Bệnh viện Đa khoa Thanh Khê', slugSuffix: 'da-khoa-thanh-khe', slogan: 'Gần dân - Tận tụy - Hiệu quả' },
      { name: 'Bệnh viện Tiêu Hóa & Gan Mật Cẩm Lệ', slugSuffix: 'tieu-hoa-cam-le', slogan: 'Nội soi tiêu hóa gây mê êm ái' },
      { name: 'Bệnh viện Da Liễu & Thẩm Mỹ Mỹ Khê', slugSuffix: 'da-lieu-my-khe', slogan: 'Điều trị da liễu chuẩn y khoa Đà Nẵng' },
      { name: 'Bệnh viện Tai Mũi Họng & Hô Hấp Liên Chiểu', slugSuffix: 'tai-mui-hong-lien-chieu', slogan: 'Thăm khám chính xác - Điều trị dứt điểm' },
      { name: 'Bệnh viện Răng Hàm Mặt Cầu Rồng', slugSuffix: 'rang-ham-mat-cau-rong', slogan: 'Nha khoa thẩm mỹ & phẫu thuật hàm mặt' },
      { name: 'Bệnh viện Nội Tiết & Đái Tháo Đường Hòa Cường', slugSuffix: 'noi-tiet-hoa-cuong', slogan: 'Theo dõi đường huyết & tuyến giáp trọn đời' },
      { name: 'Bệnh viện Thần Kinh & Đột Quỵ Tiên Sa', slugSuffix: 'than-kinh-tien-sa', slogan: 'Phát hiện sớm - Phục hồi chức năng thần kinh' },
      { name: 'Bệnh viện Đa khoa Hòa Xuân Đà Nẵng', slugSuffix: 'da-khoa-hoa-xuan', slogan: 'Khám bệnh không chờ đợi tại khu Nam Đà Nẵng' },
      { name: 'Bệnh viện Huyết Học & Truyền Nhiễm Hòa Khánh', slugSuffix: 'huyet-hoc-hoa-khanh', slogan: 'Xét nghiệm nhanh chóng - Chuẩn xác cao' },
      { name: 'Bệnh viện Y Học Cổ Truyền Non Nước', slugSuffix: 'yhct-non-nuoc', slogan: 'Trị liệu y học cổ truyền kết hợp vật lý trị liệu' },
      { name: 'Bệnh viện Lão Khoa & Dinh Dưỡng Thuận Phước', slugSuffix: 'lao-khoa-thuan-phuoc', slogan: 'Chăm sóc sức khỏe toàn diện người cao tuổi' },
      { name: 'Bệnh viện Nam Khoa & Hiếm Muộn HanMed', slugSuffix: 'nam-khoa-hanmed', slogan: 'Tư vấn bảo mật - Điều trị hiệu quả' },
      { name: 'Bệnh viện Thận & Tiết Niệu Duyên Hải', slugSuffix: 'than-tiet-nieu-duyen-hai', slogan: 'Chuyên sâu bệnh lý thận và ngoại tiết niệu' },
      { name: 'Bệnh viện Đa khoa An Hải Đà Nẵng', slugSuffix: 'da-khoa-an-hai-dn', slogan: 'Đội ngũ bác sĩ giàu kinh nghiệm - Tận tâm' }
    ]
  },
  {
    code: 'bd',
    province: 'Bình Dương',
    phonePrefix: '0274 38',
    baseLat: 10.9804,
    baseLng: 106.6519,
    locations: [
      { district: 'TP. Thủ Dầu Một', ward: 'Phường Phú Cường', street: 'Số 218 Đại lộ Bình Dương' },
      { district: 'TP. Thủ Dầu Một', ward: 'Phường Hòa Phú', street: 'Số 45 Lê Lợi, Thành phố Mới' },
      { district: 'TP. Thuận An', ward: 'Phường Lái Thiêu', street: 'Số 106 Nguyễn Văn Tiết' },
      { district: 'TP. Dĩ An', ward: 'Phường Dĩ An', street: 'Số 154 Nguyễn An Ninh' },
      { district: 'TP. Tân Uyên', ward: 'Phường Uyên Hưng', street: 'Số 78 ĐT 746' },
      { district: 'TP. Bến Cát', ward: 'Phường Mỹ Phước', street: 'Số 290 Quốc lộ 13' }
    ],
    hospitalNames: [
      { name: 'Bệnh viện Đa khoa Quốc tế Thành Phố Mới Bình Dương', slugSuffix: 'thanh-pho-moi-binh-duong', slogan: 'Tiêu chuẩn y tế xanh tại trung tâm Bình Dương' },
      { name: 'Bệnh viện Chuyên khoa Tim Mạch Thủ Dầu Một', slugSuffix: 'tim-mach-thu-dau-mot', slogan: 'Can thiệp tim mạch nhanh chóng - An toàn' },
      { name: 'Bệnh viện Phụ Sản & Nhi Bình Dương Care', slugSuffix: 'phu-san-nhi-binh-duong', slogan: 'Chăm sóc mẹ bầu và trẻ nhỏ tận tâm' },
      { name: 'Bệnh viện Đa khoa Thuận An', slugSuffix: 'da-khoa-thuan-an', slogan: 'Khám chữa bệnh chất lượng cho gia đình & chuyên gia' },
      { name: 'Bệnh viện Chấn Thương Chỉnh Hình Dĩ An', slugSuffix: 'chinh-hinh-di-an', slogan: 'Phục hồi vận động - An tâm lao động' },
      { name: 'Bệnh viện Ung Bướu & Xạ Trị Đông Nam Bộ', slugSuffix: 'ung-buou-dong-nam-bo', slogan: 'Tầm soát ung thư sớm chuẩn quốc tế' },
      { name: 'Bệnh viện Mắt & Nhãn Khoa Phú Cường', slugSuffix: 'mat-phu-cuong', slogan: 'Chăm sóc thị lực toàn diện Bình Dương' },
      { name: 'Bệnh viện Đa khoa Mỹ Phước Bến Cát', slugSuffix: 'da-khoa-my-phuoc', slogan: 'Khám BHYT thuận tiện - Bác sĩ tận tình' },
      { name: 'Bệnh viện Tiêu Hóa & Gan Mật Lái Thiêu', slugSuffix: 'tieu-hoa-lai-thieu', slogan: 'Nội soi chuẩn xác - Chi phí hợp lý' },
      { name: 'Bệnh viện Da Liễu & Thẩm Mỹ VSIP Bình Dương', slugSuffix: 'da-lieu-vsip-binh-duong', slogan: 'Giải pháp da liễu khoa học và an toàn' },
      { name: 'Bệnh viện Tai Mũi Họng & Hô Hấp Tân Uyên', slugSuffix: 'tai-mui-hong-tan-uyen', slogan: 'Phòng khám hiện đại - Điều trị hiệu quả' },
      { name: 'Bệnh viện Răng Hàm Mặt Bạch Đằng Bình Dương', slugSuffix: 'rang-ham-mat-binh-duong', slogan: 'Chăm sóc răng miệng chuẩn quốc tế' },
      { name: 'Bệnh viện Nội Tiết & Đái Tháo Đường Chánh Nghĩa', slugSuffix: 'noi-tiet-chanh-nghia', slogan: 'Quản lý tiểu đường và tuyến giáp chuyên sâu' },
      { name: 'Bệnh viện Thần Kinh & Đột Quỵ Bình Dương', slugSuffix: 'than-kinh-binh-duong', slogan: 'Cấp cứu đột quỵ kịp thời 24/7' },
      { name: 'Bệnh viện Đa khoa Hòa Lợi', slugSuffix: 'da-khoa-hoa-loi', slogan: 'Dịch vụ y tế thân thiện cho cộng đồng' },
      { name: 'Bệnh viện Huyết Học & Xét Nghiệm Phú Hòa', slugSuffix: 'huyet-hoc-phu-hoa', slogan: 'Xét nghiệm chuẩn ISO - Kết quả nhanh chóng' },
      { name: 'Bệnh viện Y Học Cổ Truyền Thủ Dầu Một', slugSuffix: 'yhct-thu-dau-mot', slogan: 'Phục hồi chức năng và y học cổ truyền chuyên sâu' },
      { name: 'Bệnh viện Lão Khoa & Dinh Dưỡng Bình Dương', slugSuffix: 'lao-khoa-binh-duong', slogan: 'Chăm sóc tận tình sức khỏe người cao tuổi' },
      { name: 'Bệnh viện Nam Khoa & Hiếm Muộn Bình Dương', slugSuffix: 'nam-khoa-binh-duong', slogan: 'Đồng hành trọn vẹn hạnh phúc gia đình' },
      { name: 'Bệnh viện Thận & Tiết Niệu Sông Bé', slugSuffix: 'than-tiet-nieu-song-be', slogan: 'Chẩn đoán sớm - Điều trị ngoại tiết niệu ít xâm lấn' },
      { name: 'Bệnh viện Đa khoa Quốc tế Nam Bình Dương', slugSuffix: 'quoc-te-nam-binh-duong', slogan: 'Kết nối chuyên gia đầu ngành TP.HCM & Bình Dương' }
    ]
  },
  {
    code: 'dl',
    province: 'Đắk Lắk',
    phonePrefix: '0262 38',
    baseLat: 12.6667,
    baseLng: 108.0378,
    locations: [
      { district: 'TP. Buôn Ma Thuột', ward: 'Phường Tân Lợi', street: 'Số 160 Phan Chu Trinh' },
      { district: 'TP. Buôn Ma Thuột', ward: 'Phường Thắng Lợi', street: 'Số 84 Lê Duẩn' },
      { district: 'TP. Buôn Ma Thuột', ward: 'Phường Tự An', street: 'Số 235 Hùng Vương' },
      { district: 'Thị xã Buôn Hồ', ward: 'Phường An Bình', street: 'Số 112 Hùng Vương' },
      { district: 'Huyện Krông Pắc', ward: 'Thị trấn Phước An', street: 'Số 68 Giải Phóng' },
      { district: 'Huyện Ea Kar', ward: 'Thị trấn Ea Kar', street: 'Số 92 Nguyễn Tất Thành' }
    ],
    hospitalNames: [
      { name: 'Bệnh viện Đa khoa Vùng Cao Nguyên Buôn Ma Thuột', slugSuffix: 'vung-cao-nguyen-bmt', slogan: 'Trung tâm y tế hiện đại khu vực Tây Nguyên' },
      { name: 'Bệnh viện Chuyên khoa Tim Mạch Đắk Lắk', slugSuffix: 'tim-mach-dak-lak', slogan: 'Chăm sóc trái tim khỏe cho đồng bào Tây Nguyên' },
      { name: 'Bệnh viện Phụ Sản & Nhi Ban Mê', slugSuffix: 'phu-san-nhi-ban-me', slogan: 'An toàn cho mẹ - Khỏe mạnh cho bé' },
      { name: 'Bệnh viện Đa khoa Tân Lợi Buôn Ma Thuột', slugSuffix: 'da-khoa-tan-loi-bmt', slogan: 'Khám bệnh nhanh chóng - Chi phí hợp lý' },
      { name: 'Bệnh viện Chấn Thương Chỉnh Hình Tây Nguyên', slugSuffix: 'chinh-hinh-tay-nguyen', slogan: 'Điều trị xương khớp & phục hồi chức năng chuyên sâu' },
      { name: 'Bệnh viện Ung Bướu & Xạ Trị Cao Nguyên', slugSuffix: 'ung-buou-cao-nguyen', slogan: 'Phát hiện sớm - Điều trị chuẩn phác đồ' },
      { name: 'Bệnh viện Mắt & Nhãn Khoa Buôn Ma Thuột', slugSuffix: 'mat-buon-ma-thuot', slogan: 'Đem lại ánh sáng bền lâu cho người bệnh' },
      { name: 'Bệnh viện Đa khoa Buôn Hồ', slugSuffix: 'da-khoa-buon-ho', slogan: 'Tận tâm phục vụ khu vực phía Bắc Đắk Lắk' },
      { name: 'Bệnh viện Tiêu Hóa & Gan Mật Đắk Lắk', slugSuffix: 'tieu-hoa-dak-lak', slogan: 'Nội soi chẩn đoán tiêu hóa chất lượng cao' },
      { name: 'Bệnh viện Da Liễu & Thẩm Mỹ Cao Nguyên', slugSuffix: 'da-lieu-cao-nguyen', slogan: 'Điều trị bệnh da liễu và chăm sóc da khoa học' },
      { name: 'Bệnh viện Tai Mũi Họng & Hô Hấp Ban Mê', slugSuffix: 'tai-mui-hong-ban-me', slogan: 'Nội soi Tai Mũi Họng & Đo hô hấp chính xác' },
      { name: 'Bệnh viện Răng Hàm Mặt Đắk Lắk', slugSuffix: 'rang-ham-mat-dak-lak', slogan: 'Nha khoa chất lượng cao tại Buôn Ma Thuột' },
      { name: 'Bệnh viện Nội Tiết & Đái Tháo Đường Tự An', slugSuffix: 'noi-tiet-tu-an', slogan: 'Theo dõi đường huyết và tuyến giáp an toàn' },
      { name: 'Bệnh viện Thần Kinh & Đột Quỵ Krông Pắc', slugSuffix: 'than-kinh-krong-pac', slogan: 'Cấp cứu & phục hồi chức năng thần kinh kịp thời' },
      { name: 'Bệnh viện Đa khoa Quốc tế Hòa Bình Đắk Lắk', slugSuffix: 'quoc-te-hoa-binh-dl', slogan: 'Dịch vụ khám chữa bệnh chất lượng cao tại Tây Nguyên' },
      { name: 'Bệnh viện Huyết Học & Truyền Nhiễm Tây Nguyên', slugSuffix: 'huyet-hoc-tay-nguyen', slogan: 'Xét nghiệm chuẩn xác - Điều trị sốt rét & truyền nhiễm' },
      { name: 'Bệnh viện Y Học Cổ Truyền Buôn Ma Thuột', slugSuffix: 'yhct-buon-ma-thuot', slogan: 'Kết hợp Đông - Tây y chăm sóc sức khỏe bền vững' },
      { name: 'Bệnh viện Lão Khoa & Dinh Dưỡng Ea Kar', slugSuffix: 'lao-khoa-ea-kar', slogan: 'Đồng hành cùng sức khỏe người cao tuổi' },
      { name: 'Bệnh viện Nam Khoa & Hiếm Muộn Ban Mê', slugSuffix: 'nam-khoa-ban-me', slogan: 'Chuyên sâu sức khỏe sinh sản gia đình' },
      { name: 'Bệnh viện Thận & Tiết Niệu Sêrêpốk', slugSuffix: 'than-tiet-nieu-serepok', slogan: 'Điều trị sỏi thận và nội thận hiện đại' },
      { name: 'Bệnh viện Đa khoa Thắng Lợi Đắk Lắk', slugSuffix: 'da-khoa-thang-loi-dl', slogan: 'Phục vụ tận tình - Hỗ trợ khám BHYT toàn diện' }
    ]
  }
];

function buildExtraHospitals(): Facility[] {
  const result: Facility[] = [];
  let globalIdx = 0;

  for (const provCfg of PROVINCE_CONFIGS) {
    for (let i = 0; i < provCfg.hospitalNames.length; i++) {
      const hInfo = provCfg.hospitalNames[i];
      const loc = provCfg.locations[i % provCfg.locations.length];
      const num = i + 1;
      const id = `bv-${provCfg.code}-${num}`;
      const slug = `bv-${provCfg.code}-${hInfo.slugSuffix}`;

      const s1 = SPECIALTY_CATALOG[(i * 2) % SPECIALTY_CATALOG.length];
      const s2 = SPECIALTY_CATALOG[(i * 2 + 1) % SPECIALTY_CATALOG.length];
      const s3 = SPECIALTY_CATALOG[(i * 2 + 13) % SPECIALTY_CATALOG.length];
      const s4 = SPECIALTY_CATALOG[(i * 2 + 27) % SPECIALTY_CATALOG.length];
      const uniqueSpecs = Array.from(new Set([s1, s2, s3, s4]));

      const coverImage = HOSPITAL_COVERS[globalIdx % HOSPITAL_COVERS.length];
      const phoneSuffix = String(2100 + globalIdx * 17).padStart(4, '0').slice(-4);
      const latOffset = (((i % 7) - 3) * 0.0085);
      const lngOffset = ((((i * 3) % 7) - 3) * 0.0095);

      result.push({
        id,
        slug,
        type: 'HOSPITAL',
        name: hInfo.name,
        slogan: hInfo.slogan,
        logo: generateFacilityLogoSvg(hInfo.name, 27 + globalIdx),
        coverImage,
        images: buildFacilityGallery(coverImage, globalIdx + 1),
        address: {
          full: `${loc.street}, ${loc.ward}, ${loc.district}, ${provCfg.province}`,
          province: provCfg.province,
          district: loc.district,
          ward: loc.ward,
          coordinates: {
            lat: Number((provCfg.baseLat + latOffset).toFixed(4)),
            lng: Number((provCfg.baseLng + lngOffset).toFixed(4))
          }
        },
        workingHours: [
          { label: 'Thứ 2 đến Thứ 6:', time: '07:00 - 17:00' },
          { label: 'Thứ 7:', time: '07:30 - 12:00' }
        ],
        hotlines: [
          { label: 'Tổng đài đặt khám', number: `${provCfg.phonePrefix}${phoneSuffix.slice(0, 2)} ${phoneSuffix.slice(2)}` }
        ],
        specialtyIds: uniqueSpecs.map((s) => s.id),
        services: uniqueSpecs.slice(0, 3).map((sp, sIdx) => ({
          id: `srv-${id}-${sIdx + 1}`,
          name: sp.serviceName,
          category: sp.category,
          price: sp.price,
          durationMinutes: sIdx === 0 ? 30 : 25,
          bhyt: sIdx !== 2
        })),
        noticeModalContent: `Quý khách vui lòng đến trước giờ hẹn 15 phút tại quầy tiếp nhận ${hInfo.name} và mang theo CCCD hoặc thẻ BHYT để hoàn tất thủ tục nhanh chóng.`,
        intro: `${hInfo.name} tọa lạc tại ${loc.district}, ${provCfg.province}, cung cấp dịch vụ thăm khám đa khoa và chuyên khoa sâu (${uniqueSpecs.map((s) => s.label).join(', ')}) với trang thiết bị y tế hiện đại và đội ngũ bác sĩ tận tâm.`,
        rating: Number((4.6 + (globalIdx % 4) * 0.1).toFixed(1)),
        reviewCount: 95 + ((globalIdx * 23) % 520),
        isFeaturedHome: false
      });

      globalIdx++;
    }
  }

  return result;
}

export const EXTRA_HOSPITALS: Facility[] = buildExtraHospitals();
