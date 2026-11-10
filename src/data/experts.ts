import { MedicalExpert } from '../types';

export const INITIAL_EXPERTS: MedicalExpert[] = [
  {
    id: 'exp-1',
    slug: 'pgs-ts-bs-tran-quoc-bao',
    name: 'PGS. TS. BS Trần Quốc Bảo',
    title: 'Chủ tịch Hội đồng Cố vấn Y khoa MediBook',
    specialty: 'Tim mạch can thiệp & Lão khoa',
    avatar: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=300&auto=format&fit=crop&q=80',
    bio: 'Nguyên Phó Giám đốc Bệnh viện Chợ Rẫy, Chủ tịch Hội đồng cố vấn y khoa MediBook, hơn 35 năm kinh nghiệm điều trị và đào tạo chuyên sâu.',
    workplace: 'Đại học Y Dược TP.HCM',
    publishedArticlesCount: 42
  },
  {
    id: 'exp-2',
    slug: 'ts-bs-le-ngoc-thao',
    name: 'TS. BS Lê Ngọc Thảo',
    title: 'Cố vấn chuyên môn Hô hấp & Dị ứng',
    specialty: 'Hô hấp & Dị ứng Miễn dịch lâm sàng',
    avatar: 'https://images.unsplash.com/photo-1594824813627-2c57eb54f3d2?w=300&auto=format&fit=crop&q=80',
    bio: 'Chuyên gia hô hấp nhi, nguyên Trưởng khoa Hô hấp Bệnh viện Nhi Đồng 2, tác giả nhiều sách cẩm nang chăm sóc trẻ.',
    workplace: 'Bệnh viện Nhi Đồng 2',
    publishedArticlesCount: 38
  },
  {
    id: 'exp-3',
    slug: 'gs-ts-bs-nguyen-gia-khanh',
    name: 'GS. TS. BS Nguyễn Gia Khánh',
    title: 'Cố vấn chuyên môn Tiêu hóa',
    specialty: 'Tiêu hóa - Gan mật',
    avatar: 'https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=300&auto=format&fit=crop&q=80',
    bio: 'Phó Chủ tịch Hội Tiêu hóa Việt Nam, chuyên gia thẩm định các phác đồ nội soi và điều trị vi khuẩn Helicobacter Pylori kháng thuốc.',
    workplace: 'Hội Tiêu hóa Việt Nam',
    publishedArticlesCount: 56
  },
  {
    id: 'exp-4',
    slug: 'ts-duoc-si-pham-minh-duc',
    name: 'TS. Dược sĩ Phạm Minh Đức',
    title: 'Trưởng ban Thẩm định Dược thư & Dược liệu',
    specialty: 'Dược lý & Dược lâm sàng',
    avatar: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=300&auto=format&fit=crop&q=80',
    bio: 'Tiến sĩ Dược học Đại học Dược Hà Nội, phụ trách thẩm định tương tác thuốc, liều dùng an toàn và các bài viết về dược phẩm.',
    workplace: 'Viện Kiểm nghiệm Thuốc Trung ương',
    publishedArticlesCount: 47
  },
  {
    id: 'exp-5',
    slug: 'bs-ckii-doan-thi-kim-oanh',
    name: 'BS. CKII Đoàn Thị Kim Oanh',
    title: 'Cố vấn chuyên môn Sản phụ khoa',
    specialty: 'Sản phụ khoa & Y học thai nhi',
    avatar: 'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=300&auto=format&fit=crop&q=80',
    bio: 'Hơn 25 năm gắn bó với Bệnh viện Từ Dũ, chuyên gia tư vấn tiền sản và quản lý sảy thai liên tiếp.',
    workplace: 'Bệnh viện Phụ Sản Từ Dũ',
    publishedArticlesCount: 29
  },
  {
    id: 'exp-6',
    slug: 'ts-bs-vo-hoang-tri',
    name: 'TS. BS Võ Hoàng Trí',
    title: 'Cố vấn chuyên môn Thần kinh & Đột quỵ',
    specialty: 'Nội Thần kinh',
    avatar: 'https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=300&auto=format&fit=crop&q=80',
    bio: 'Giảng viên Bộ môn Thần kinh Đại học Y Dược, chuyên gia hàng đầu về các phác đồ can thiệp giờ vàng đột quỵ não.',
    workplace: 'Bệnh viện Nhân Dân 115',
    publishedArticlesCount: 34
  },
  {
    id: 'exp-7',
    slug: 'ths-bs-nguyen-mai-anh',
    name: 'ThS. BS Nguyễn Mai Anh',
    title: 'Cố vấn Chuyên khoa Da Liễu Thẩm mỹ',
    specialty: 'Da liễu & Laser thẩm mỹ',
    avatar: 'https://images.unsplash.com/photo-1594824813627-2c57eb54f3d2?w=300&auto=format&fit=crop&q=80',
    bio: 'Bác sĩ chuyên khoa Da liễu, chuyên sâu về bệnh da miễn dịch, viêm da tiếp xúc và phục hồi hàng rào bảo vệ da.',
    workplace: 'Bệnh viện Da Liễu Trung Ương',
    publishedArticlesCount: 31
  },
  {
    id: 'exp-8',
    slug: 'ts-bs-ho-xuan-quang',
    name: 'TS. BS Hồ Xuân Quang',
    title: 'Cố vấn Cơ Xương Khớp & Y học Thể thao',
    specialty: 'Chấn thương chỉnh hình',
    avatar: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=300&auto=format&fit=crop&q=80',
    bio: 'Chuyên gia bảo tồn khớp, bác sĩ tư vấn cho các đội tuyển thể thao quốc gia Việt Nam.',
    workplace: 'Bệnh viện Quân Y 175',
    publishedArticlesCount: 27
  },
  {
    id: 'exp-9',
    slug: 'bs-ckii-nguyen-thi-thanh-ha',
    name: 'BS. CKII Nguyễn Thị Thanh Hà',
    title: 'Cố vấn Dinh dưỡng & Chuyển hóa',
    specialty: 'Dinh dưỡng lâm sàng & Tiết chế',
    avatar: 'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=300&auto=format&fit=crop&q=80',
    bio: 'Nguyên Trưởng khoa Dinh dưỡng Bệnh viện Bạch Mai, tác giả nhiều chế độ ăn mẫu cho bệnh nhân thận, tiểu đường.',
    workplace: 'Viện Dinh dưỡng Quốc gia',
    publishedArticlesCount: 35
  },
  {
    id: 'exp-10',
    slug: 'ts-bs-bui-quang-loc',
    name: 'TS. BS Bùi Quang Lộc',
    title: 'Cố vấn Y tế Dự phòng & Tiêm chủng',
    specialty: 'Dịch tễ học & Vắc xin học',
    avatar: 'https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=300&auto=format&fit=crop&q=80',
    bio: 'Chuyên gia tư vấn an toàn tiêm chủng và phát triển hệ miễn dịch cộng đồng, cố vấn chương trình Tiêm chủng mở rộng.',
    workplace: 'Viện Pasteur TP.HCM',
    publishedArticlesCount: 40
  }
];
