import { Review } from '../types';

export const INITIAL_REVIEWS: Review[] = [
  {
    id: 'rev-1',
    targetType: 'DOCTOR',
    targetId: 'bs-nguyen-van-an',
    authorName: 'Trần Văn Mạnh',
    rating: 5,
    comment: 'Bác sĩ An giải thích rất chi tiết về tình trạng hẹp động mạch vành của tôi. Sau khi điều chỉnh thuốc 2 tuần, huyết áp tôi đã ổn định 120/80 và hết hẳn tức ngực.',
    createdAt: '2026-10-25T10:30:00Z',
    isApproved: true,
    reply: 'Cảm ơn anh Mạnh đã tin tưởng. Chúc anh giữ tinh thần lạc quan và nhớ tái khám đúng hẹn.'
  },
  {
    id: 'rev-2',
    targetType: 'DOCTOR',
    targetId: 'bs-nguyen-van-an',
    authorName: 'Nguyễn Thị Hải Yến',
    rating: 5,
    comment: 'Đặt lịch qua MediBook có số thứ tự trước nên không phải chờ đợi mệt mỏi. Bác sĩ ân cần, thăm hỏi kỹ lưỡng.',
    createdAt: '2026-10-20T15:45:00Z',
    isApproved: true
  },
  {
    id: 'rev-3',
    targetType: 'DOCTOR',
    targetId: 'bs-tran-thi-mai-huong',
    authorName: 'Hoàng Ngọc Bích',
    rating: 5,
    comment: 'Bác sĩ Mai Hương khám thai rất kỹ, đo từng chỉ số cho bé và động viên mẹ bầu. Phòng khám sạch sẽ, máy siêu âm nét rõ.',
    createdAt: '2026-10-28T09:15:00Z',
    isApproved: true,
    reply: 'Chúc hai mẹ con thật nhiều sức khỏe và vượt cạn thuận lợi nhé!'
  },
  {
    id: 'rev-4',
    targetType: 'DOCTOR',
    targetId: 'bs-le-hoang-minh',
    authorName: 'Phạm Thu Trang',
    rating: 5,
    comment: 'Bác sĩ Minh rất kiên nhẫn với các bé nhỏ. Con mình sợ khám mà bác dỗ khéo lắm, kê thuốc uống 2 hôm là đỡ ho hẳn.',
    createdAt: '2026-10-26T16:20:00Z',
    isApproved: true
  },
  {
    id: 'rev-5',
    targetType: 'FACILITY',
    targetId: 'bv-medicare-saigon',
    authorName: 'Lê Hoàng Long',
    rating: 5,
    comment: 'Bệnh viện chuẩn quốc tế, cơ sở vật chất đẹp như khách sạn 5 sao. Nhân viên lễ tân hướng dẫn tận tình từ bãi đỗ xe.',
    createdAt: '2026-10-27T11:00:00Z',
    isApproved: true,
    reply: 'Cảm ơn quý khách đã tin tưởng dịch vụ tại MediCare Sài Gòn.'
  },
  {
    id: 'rev-6',
    targetType: 'FACILITY',
    targetId: 'bv-an-khang',
    authorName: 'Đặng Thanh Thảo',
    rating: 5,
    comment: 'Dịch vụ tại An Khang rất chuyên nghiệp. Đặt lịch trên web đến nơi quẹt mã QR là vào khám ngay không cần bốc số.',
    createdAt: '2026-10-24T14:10:00Z',
    isApproved: true
  },
  {
    id: 'rev-7',
    targetType: 'FACILITY',
    targetId: 'tc-medivac-tan-binh',
    authorName: 'Ngô Thu Hà',
    rating: 5,
    comment: 'Trung tâm tiêm chủng sạch sẽ, bác sĩ sàng lọc rất kỹ trước khi tiêm. Bé tiêm xong được theo dõi 30 phút có khu vui chơi rộng.',
    createdAt: '2026-10-29T10:00:00Z',
    isApproved: true
  }
];

// Helper to seed more reviews to 100+
const REVIEW_AUTHORS = ['Vũ Anh Tuấn', 'Trương Hoài An', 'Lê Khánh Linh', 'Bùi Văn Đạt', 'Phan Thị Diễm', 'Đỗ Thành Trung', 'Lương Kiều Oanh'];
const REVIEW_COMMENTS = [
  'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.',
  'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.',
  'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.',
  'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.',
  'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.'
];

for (let i = 8; i <= 60; i++) {
  const author = REVIEW_AUTHORS[i % REVIEW_AUTHORS.length];
  const comment = REVIEW_COMMENTS[i % REVIEW_COMMENTS.length];
  const isDoctor = i % 2 === 0;
  INITIAL_REVIEWS.push({
    id: `rev-${i}`,
    targetType: isDoctor ? 'DOCTOR' : 'FACILITY',
    targetId: isDoctor ? (i % 4 === 0 ? 'bs-nguyen-van-an' : 'bs-tran-thi-mai-huong') : 'bv-medicare-saigon',
    authorName: `${author} ${i}`,
    rating: (i % 6 === 0) ? 4 : 5,
    comment,
    createdAt: new Date(Date.now() - i * 86400000).toISOString(),
    isApproved: i % 10 !== 0 // 10% pending review in admin
  });
}
