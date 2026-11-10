import { HomeSectionConfig, SystemSetting, AuditLog } from '../types';

export const INITIAL_HOME_SECTIONS: HomeSectionConfig[] = [
  { id: 'sec-hero', name: '1. Khối Hero tìm kiếm & Banner', enabled: true, order: 1 },
  { id: 'sec-quick-services', name: '2. Thanh dịch vụ nhanh (4 nút)', enabled: true, order: 2 },
  { id: 'sec-booking-title', name: '3. Banner Đặt lịch khám trực tuyến', enabled: true, order: 3 },
  { id: 'sec-doctor-booking', name: '4. Đặt khám bác sĩ (Carousel)', enabled: true, order: 4 },
  { id: 'sec-hospital-booking', name: '5. Đặt khám bệnh viện (Carousel)', enabled: true, order: 5 },
  { id: 'sec-clinic-booking', name: '6. Đặt khám phòng khám (Grid)', enabled: true, order: 6 },
  { id: 'sec-specialty-grid', name: '7. Đa dạng chuyên khoa khám (Grid 40 chuyên khoa)', enabled: true, order: 7 },
  { id: 'sec-online-consult', name: '8. Tư vấn trực tuyến (Bác sĩ online)', enabled: true, order: 8 },
  { id: 'sec-medical-news', name: '9. Tin Y tế (4 Tabs: Thuốc, Dược liệu, Bệnh, Cơ thể)', enabled: true, order: 9 },
  { id: 'sec-expert-council', name: '10. Đội ngũ chuyên gia & Hội đồng cố vấn', enabled: true, order: 10 },
  { id: 'sec-app-guide', name: '11. Hướng dẫn tải và sử dụng app (4 bước)', enabled: true, order: 11 },
  { id: 'sec-press-trust', name: '12. Tin tưởng ở MediBook (Báo chí truyền thông)', enabled: true, order: 12 },
  { id: 'sec-app-download', name: '13. Tải ứng dụng MediBook (Mockup điện thoại & QR)', enabled: true, order: 13 },
  { id: 'sec-data-security', name: '14. Bảo mật dữ liệu y tế (Chứng chỉ ISO, HIPAA)', enabled: true, order: 14 }
];

export const INITIAL_SYSTEM_SETTINGS: SystemSetting = {
  companyName: 'Công ty Cổ phần Công nghệ Y tế MediBook Việt Nam',
  hotline: '1900 2805',
  workingHours: '07:30 - 20:30 (Thứ 2 - Chủ nhật)',
  email: 'hotro@medibook.vn',
  address: 'Tầng 12, Tòa nhà Y Dược Quốc Tế, 180 Nguyễn Thị Minh Khai, Phường Võ Thị Sáu, Quận 3, TP. Hồ Chí Minh',
  businessLicense: 'Số ĐKKD: 0316889988 do Sở KH&ĐT TP.HCM cấp ngày 15/03/2021',
  editorInCharge: 'BS. CKII Trần Quốc Huy - Chịu trách nhiệm nội dung chuyên môn',
  cancellationHoursLimit: 4, // Số giờ trước giờ khám cho phép hủy lịch miễn phí
  convenienceFee: 20000, // Phí tiện ích MediBook
  reservationTimeoutMinutes: 10, // Thời gian giữ slot thanh toán 10:00
  enabledPaymentMethods: {
    MOMO: true,
    ZALOPAY: true,
    VNPAY: true,
    ATM_CARD: true,
    AT_FACILITY: true
  },
  isMaintenanceMode: false
};

export const INITIAL_PRESS_ARTICLES = [
  {
    logoText: 'VnExpress',
    title: 'MediBook - Giải pháp đặt lịch khám bệnh thông minh giảm tải cho bệnh viện tuyến trên',
    url: 'https://vnexpress.net'
  },
  {
    logoText: 'Tuổi Trẻ',
    title: 'Hơn 1 triệu lượt người dân đặt khám trực tuyến qua nền tảng y tế số MediBook',
    url: 'https://tuoitre.vn'
  },
  {
    logoText: 'Thanh Niên',
    title: 'Kết nối mạng lưới bác sĩ chuyên khoa và hệ thống hồ sơ sức khỏe điện tử MediBook',
    url: 'https://thanhnien.vn'
  },
  {
    logoText: 'VTV24',
    title: 'Chuyển đổi số ngành y tế: Người bệnh chủ động thời gian đi khám bệnh không chờ đợi',
    url: 'https://vtv.vn'
  },
  {
    logoText: 'Sức Khỏe & Đời Sống',
    title: 'Hội đồng chuyên môn y khoa đồng hành cùng MediBook xây dựng nguồn tin tức sức khỏe chuẩn',
    url: 'https://suckhoedoisong.vn'
  }
];

export const INITIAL_FAQS = [
  {
    id: 'faq-1',
    category: 'ĐẶT LỊCH KHÁM',
    question: 'Đặt lịch khám qua MediBook có mất thêm phí so với đến trực tiếp không?',
    answer: 'Chi phí khám bệnh được niêm yết công khai đúng với biểu giá tại các Bệnh viện và Phòng khám. MediBook áp dụng mức phí tiện ích công nghệ minh bạch (chỉ từ 0đ - 20.000đ/lượt) giúp bạn có số thứ tự trước, giảm tối đa thời gian chờ đợi tại cơ sở.'
  },
  {
    id: 'faq-2',
    category: 'ĐẶT LỊCH KHÁM',
    question: 'Khi đến bệnh viện, tôi cần làm những thủ tục gì với phiếu khám MediBook?',
    answer: 'Khi đến cơ sở y tế theo giờ hẹn, bạn chỉ cần mở phiếu khám trên ứng dụng MediBook hoặc tin nhắn/email xác nhận, đến thẳng Quầy tiếp đón ưu tiên dành riêng cho người bệnh MediBook để quét mã QR check-in và vào thẳng phòng khám.'
  },
  {
    id: 'faq-3',
    category: 'HỦY & ĐỔI LỊCH',
    question: 'Tôi có thể hủy hoặc dời lịch khám không? Có được hoàn tiền không?',
    answer: 'Bạn hoàn toàn có thể hủy hoặc đổi lịch trước giờ khám tối thiểu 4 giờ ngay trong mục "Lịch khám" của tôi. Số tiền đã thanh toán trực tuyến sẽ được hoàn tự động về phương thức thanh toán ban đầu của bạn trong 24-48 giờ làm việc.'
  },
  {
    id: 'faq-4',
    category: 'BẢO HIỂM Y TẾ',
    question: 'Khám qua MediBook có được thanh toán Bảo hiểm Y tế (BHYT) không?',
    answer: 'Có. Tại các bệnh viện và phòng khám có ký kết hợp đồng BHYT (được đánh dấu badge BHYT), bạn chỉ cần xuất trình thẻ BHYT hoặc ứng dụng VssID và CCCD tại quầy tiếp đón để được hưởng quyền lợi theo quy định hiện hành.'
  },
  {
    id: 'faq-5',
    category: 'TƯ VẤN TRỰC TUYẾN',
    question: 'Tư vấn trực tuyến qua video có được kê đơn thuốc không?',
    answer: 'Bác sĩ tư vấn có thể tư vấn định hướng, giải đáp triệu chứng và đưa ra phác đồ điều trị ban đầu hoặc tư vấn dùng các thuốc không kê đơn. Với bệnh lý cần kê đơn đặc trị, bác sĩ sẽ hướng dẫn bạn đến cơ sở y tế gần nhất để thực hiện các cận lâm sàng cần thiết.'
  }
];

export const INITIAL_AUDIT_LOGS: AuditLog[] = [
  {
    id: 'log-1',
    timestamp: '2026-11-03T03:45:10Z',
    userEmail: 'admin@demo.vn',
    userRole: 'SUPER_ADMIN',
    action: 'CẬP NHẬT CẤU HÌNH',
    module: 'Cài đặt hệ thống',
    details: 'Thay đổi thời gian giữ chỗ thanh toán thành 10 phút'
  },
  {
    id: 'log-2',
    timestamp: '2026-11-03T02:15:30Z',
    userEmail: 'bientap@demo.vn',
    userRole: 'EDITOR',
    action: 'XUẤT BẢN BÀI VIẾT',
    module: 'Tin Y tế',
    details: 'Xuất bản bài viết: "Paracetamol: Liều dùng an toàn và cảnh báo ngộ độc gan"'
  },
  {
    id: 'log-3',
    timestamp: '2026-11-02T16:20:00Z',
    userEmail: 'coso@demo.vn',
    userRole: 'FACILITY_ADMIN',
    action: 'CẬP NHẬT GIỜ LÀM VIỆC',
    module: 'Cơ sở y tế',
    details: 'Cập nhật lịch làm việc Bệnh viện MediCare Sài Gòn'
  },
  {
    id: 'log-4',
    timestamp: '2026-11-02T10:11:45Z',
    userEmail: 'admin@demo.vn',
    userRole: 'SUPER_ADMIN',
    action: 'DUYỆT BÁC SĨ',
    module: 'Bác sĩ',
    details: 'Duyệt hồ sơ hoạt động của TS. BS Ngô Đức Thắng'
  }
];
