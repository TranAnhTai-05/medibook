import { NewsArticle } from '../types';

export const INITIAL_ARTICLES: NewsArticle[] = [
  // 10 Articles: THUỐC
  {
    id: 'art-1',
    slug: 'paracetamol-lieu-dung-va-nhung-luu-y-quan-trong',
    title: 'Paracetamol: Liều dùng an toàn, tương tác thuốc và cảnh báo ngộ độc gan',
    summary: 'Hướng dẫn chi tiết cách sử dụng Paracetamol đúng liều lượng cho từng lứa tuổi, các dấu hiệu quá liều cần đi cấp cứu ngay.',
    category: 'THUOC',
    coverImage: 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=800&auto=format&fit=crop&q=80',
    authorName: 'Dược sĩ Lan Phương',
    medicalReviewer: {
      name: 'TS. Dược sĩ Phạm Minh Đức',
      title: 'Trưởng ban Thẩm định Dược thư',
      avatar: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80'
    },
    updatedAt: '28/10/2026',
    tags: ['Paracetamol', 'Hạ sốt', 'Giảm đau', 'Dược lâm sàng'],
    views: 12540,
    status: 'PUBLISHED',
    references: [
      'Dược thư Quốc gia Việt Nam (2022) - Chuyên luận Paracetamol',
      'FDA Drug Safety Communication: Acetaminophen safe dosage guidelines'
    ],
    content: `
### 1. Paracetamol là thuốc gì và cơ chế hoạt động?
Paracetamol (hay acetaminophen) là hoạt chất giảm đau, hạ sốt phổ biến nhất trên thế giới. Thuốc tác động chủ yếu lên trung tâm điều nhiệt ở vùng dưới đồi gây hạ sốt, đồng thời ức chế enzym cyclooxygenase (COX) trong hệ thần kinh trung ương để giảm ngưỡng đau. Khác với nhóm NSAID (ibuprofen, aspirin), Paracetamol không có tác dụng kháng viêm đáng kể và không gây kích ứng dạ dày.

### 2. Liều dùng chuẩn cho người lớn và trẻ em
- **Người lớn**: 500mg - 1000mg/lần, cách nhau từ 4 - 6 giờ. Tuyệt đối không vượt quá **4g (4000mg)** trong vòng 24 giờ. Với người có tiền sử bệnh gan hoặc nghiện rượu, liều tối đa không quá 2g/ngày.
- **Trẻ em**: Liều tính theo cân nặng là **10 - 15mg/kg thể trọng/lần**, mỗi lần cách nhau 4 - 6 giờ. Tối đa không quá 60mg/kg/ngày. Tránh dùng thìa ăn cơm để đong siro, hãy sử dụng ống tiêm hoặc cốc đong chia vạch chuẩn y tế.

### 3. Nguy cơ ngộ độc gan khi uống đồng thời nhiều chế phẩm
Một trong những nguyên nhân hàng đầu gây suy gan cấp do thuốc là uống cùng lúc nhiều biệt dược có chứa paracetamol mà không hay biết (ví dụ: vừa uống viên sủi Panadol vừa uống gói cảm cúm Decolgen hoặc Tiffy). Hãy luôn kiểm tra thành phần hoạt chất in trên bao bì.
    `
  },
  {
    id: 'art-2',
    slug: 'khang-sinh-amoxicillin-cach-dung-dung-tranh-khang-thuoc',
    title: 'Kháng sinh Amoxicillin: Nguyên tắc uống đủ liều và phòng ngừa kháng thuốc',
    summary: 'Tại sao không được tự ý dừng kháng sinh khi vừa hết sốt? Tác dụng phụ thường gặp và cách giảm đau bụng tiêu chảy khi dùng thuốc.',
    category: 'THUOC',
    coverImage: 'https://images.unsplash.com/photo-1471864190281-a93a3070b6de?w=800&auto=format&fit=crop&q=80',
    authorName: 'Dược sĩ Thu Trang',
    medicalReviewer: {
      name: 'TS. BS Lê Ngọc Thảo',
      title: 'Cố vấn Hô hấp & Dị ứng',
      avatar: 'https://images.unsplash.com/photo-1594824813627-2c57eb54f3d2?w=150&auto=format&fit=crop&q=80'
    },
    updatedAt: '25/10/2026',
    tags: ['Kháng sinh', 'Amoxicillin', 'Kháng kháng sinh'],
    views: 9400,
    status: 'PUBLISHED',
    references: ['WHO: Antimicrobial resistance global report'],
    content: `
### Tầm quan trọng của việc hoàn thành liệu trình
Kháng sinh chỉ tiêu diệt được vi khuẩn, không có tác dụng đối với các bệnh do virus (như cảm lạnh thông thường, cúm). Khi bác sĩ chỉ định dùng trong 5-7 ngày, việc tự ý dừng ở ngày thứ 3 khi thấy triệu chứng thuyên giảm sẽ tạo điều kiện cho các chủng vi khuẩn sống sót đột biến trở nên kháng thuốc.
    `
  },
  {
    id: 'art-3',
    slug: 'thuoc-huyet-ap-amlodipine-uong-luc-nao-tot-nhat',
    title: 'Amlodipine hạ huyết áp: Nên uống vào buổi sáng hay tối?',
    summary: 'Nghiên cứu mới về nhịp sinh học huyết áp và tác dụng phụ phù chân thường gặp khi dùng thuốc chẹn kênh canxi Amlodipine.',
    category: 'THUOC',
    coverImage: 'https://images.unsplash.com/photo-1550572017-edd951b55104?w=800&auto=format&fit=crop&q=80',
    authorName: 'Bác sĩ Thanh Hải',
    medicalReviewer: {
      name: 'PGS. TS. BS Trần Quốc Bảo',
      title: 'Chuyên gia Tim mạch',
      avatar: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80'
    },
    updatedAt: '22/10/2026',
    tags: ['Huyết áp', 'Amlodipine', 'Tim mạch'],
    views: 8120,
    status: 'PUBLISHED',
    references: ['ESC/ESH Guidelines for the management of arterial hypertension'],
    content: `
Amlodipine thuộc nhóm chẹn kênh canxi dihydropyridine, có thời gian bán thải kéo dài khoảng 30-50 giờ, giúp ổn định huyết áp suốt 24 giờ. Uống vào một giờ cố định mỗi ngày là yếu tố tiên quyết.
    `
  },
  {
    id: 'art-4',
    slug: 'metformin-thuoc-dau-tay-dieu-tri-tieu-duong-type-2',
    title: 'Metformin: Thuốc đầu tay điều trị đái tháo đường Type 2 hoạt động thế nào?',
    summary: 'Tìm hiểu cách Metformin hạ đường huyết mà không gây hạ đường huyết quá mức, và cách xử trí chứng đầy hơi chướng bụng.',
    category: 'THUOC',
    coverImage: 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=800&auto=format&fit=crop&q=80',
    authorName: 'Dược sĩ Lan Phương',
    medicalReviewer: {
      name: 'BS. CKII Nguyễn Thị Thanh Hà',
      title: 'Chuyên gia Nội tiết',
      avatar: 'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=150&auto=format&fit=crop&q=80'
    },
    updatedAt: '18/10/2026',
    tags: ['Tiểu đường', 'Metformin', 'Nội tiết'],
    views: 7300,
    status: 'PUBLISHED',
    references: ['ADA Standards of Medical Care in Diabetes 2024'],
    content: 'Metformin làm tăng độ nhạy insulin tại gan và mô cơ, hạn chế tân tạo glucose tại gan.'
  },

  // 10 Articles: DƯỢC LIỆU
  {
    id: 'art-5',
    slug: 'dong-trung-ha-thao-cong-dung-that-su-va-cach-phan-biet',
    title: 'Đông trùng hạ thảo: Công dụng thật sự theo khoa học và cách nhận biết',
    summary: 'Hoạt chất Cordycepin và Adenosine trong đông trùng hạ thảo có tác dụng gì đối với hệ miễn dịch, thận và phổi?',
    category: 'DUOC_LIEU',
    coverImage: 'https://images.unsplash.com/photo-1509316975850-ff9c5deb0cd9?w=800&auto=format&fit=crop&q=80',
    authorName: 'Lương y Hoàng Nam',
    medicalReviewer: {
      name: 'TS. Dược sĩ Phạm Minh Đức',
      title: 'Trưởng ban Dược thư',
      avatar: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80'
    },
    updatedAt: '27/10/2026',
    tags: ['Đông trùng hạ thảo', 'Dược liệu quý', 'Miễn dịch'],
    views: 14200,
    status: 'PUBLISHED',
    references: ['Dược điển Việt Nam V - Tập 2 (Dược liệu)'],
    content: `
### 1. Nguồn gốc sinh học đặc biệt
Đông trùng hạ thảo bản chất là sự kết hợp cộng sinh giữa nấm Ophiocordyceps sinensis và ấu trùng loài bướm Thitarodes. Vào mùa đông, nấm ký sinh hút chất dinh dưỡng từ sâu non; sang mùa hè, nấm vươn lên khỏi mặt đất như một nhánh cỏ.

### 2. Các hoạt chất sinh học quý giá
- **Cordycepin**: Có khả năng ức chế sự phân chia bất thường của tế bào lạ, hỗ trợ chống viêm.
- **Adenosine**: Cải thiện tuần hoàn vi mạch, điều hòa nhịp tim và hỗ trợ giấc ngủ sâu.
- **Polysaccharide**: Kích hoạt đại thực bào, nâng cao sức đề kháng tự nhiên.
    `
  },
  {
    id: 'art-6',
    slug: 'sam-ngoc-linh-quoc-bao-duoc-lieu-viet-nam',
    title: 'Sâm Ngọc Linh: Quốc bảo dược liệu Việt Nam có hàm lượng saponin kỷ lục',
    summary: 'Hơn 52 hợp chất saponin đa dạng làm nên giá trị độc nhất vô nhị của loài sâm mọc ở vùng núi Ngọc Linh.',
    category: 'DUOC_LIEU',
    coverImage: 'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=800&auto=format&fit=crop&q=80',
    authorName: 'Lương y Hoàng Nam',
    medicalReviewer: {
      name: 'TS. Dược sĩ Phạm Minh Đức',
      title: 'Hội đồng Cố vấn',
      avatar: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80'
    },
    updatedAt: '20/10/2026',
    tags: ['Sâm Ngọc Linh', 'Saponin', 'Bồi bổ sức khỏe'],
    views: 11050,
    status: 'PUBLISHED',
    references: ['Nghiên cứu Hóa thực vật Sâm Việt Nam - Viện Dược liệu'],
    content: 'Sâm Ngọc Linh chứa hợp chất MR2 (Majonosid-R2) có hoạt tính chống stress tâm lý cực mạnh.'
  },
  {
    id: 'art-7',
    slug: 'tra-hoa-cuc-giup-an-than-ngu-ngon-ha-hoa',
    title: 'Trà hoa cúc: Thức uống an thần tự nhiên giải độc và làm sáng mắt',
    summary: 'Cách hãm trà hoa cúc giữ trọn tinh dầu apigenin giúp thư giãn hệ thần kinh trung ương và ngủ ngon giấc.',
    category: 'DUOC_LIEU',
    coverImage: 'https://images.unsplash.com/photo-1576092768241-dec231879fc3?w=800&auto=format&fit=crop&q=80',
    authorName: 'Thạc sĩ Thu Thủy',
    medicalReviewer: {
      name: 'BS. CKII Đoàn Thị Kim Oanh',
      title: 'Chuyên gia Y học cổ truyền',
      avatar: 'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=150&auto=format&fit=crop&q=80'
    },
    updatedAt: '15/10/2026',
    tags: ['Hoa cúc', 'Mất ngủ', 'Trà thảo mộc'],
    views: 6890,
    status: 'PUBLISHED',
    references: ['Journal of Agricultural and Food Chemistry'],
    content: 'Hoa cúc chứa chất chống oxy hóa apigenin liên kết với các thụ thể GABA trong não tạo cảm giác buồn ngủ tự nhiên.'
  },

  // 10 Articles: BỆNH
  {
    id: 'art-8',
    slug: 'trao-nguoc-da-day-thuc-quan-gerd-nguyen-nhan-va-phac-do',
    title: 'Trào ngược dạ dày thực quản (GERD): Nhận diện triệu chứng và phác đồ mới',
    summary: 'Ợ chua, nóng rát sau xương ức, ho khan kéo dài có phải trào ngược? Những thói quen sinh hoạt cần thay đổi ngay.',
    category: 'BENH',
    coverImage: 'https://images.unsplash.com/photo-1584515979956-d9f6e5d09982?w=800&auto=format&fit=crop&q=80',
    authorName: 'BS. Nguyễn Văn Hậu',
    medicalReviewer: {
      name: 'GS. TS. BS Nguyễn Gia Khánh',
      title: 'Phó Chủ tịch Hội Tiêu hóa',
      avatar: 'https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=150&auto=format&fit=crop&q=80'
    },
    updatedAt: '26/10/2026',
    tags: ['Trào ngược dạ dày', 'GERD', 'Tiêu hóa'],
    views: 18900,
    status: 'PUBLISHED',
    references: ['American College of Gastroenterology (ACG) Guidelines for GERD'],
    content: `
### 1. Cơ chế sinh bệnh
Cơ thắt thực quản dưới (LES) hoạt động như một chiếc van một chiều ngăn dịch vị trào ngược lên. Khi van này bị giãn cơ thoáng qua hoặc suy yếu, axit clohydric và pepsin sẽ tấn công niêm mạc thực quản gây tổn thương viêm, loét, thậm chí biến đổi thành thực quản Barrett tiền ung thư.

### 2. Các triệu chứng điển hình và không điển hình
- **Điển hình**: Ợ nóng (cảm giác nóng rát chạy dọc từ ức lên cổ họng), ợ chua, đắng miệng khi nằm.
- **Không điển hình**: Ho khan dai dẳng ban đêm, khàn tiếng vào buổi sáng, cảm giác nuốt nghẹn hoặc như có khối u vướng trong cổ họng (hội chứng cầu thực quản).
    `
  },
  {
    id: 'art-9',
    slug: 'tang-huyet-ap-ke-giet-nguoi-tham-lang',
    title: 'Tăng huyết áp: Kẻ giết người thầm lặng và cách kiểm soát huyết áp tại nhà',
    summary: 'Tại sao 50% người mắc tăng huyết áp không hề có triệu chứng đau đầu chóng mặt? Tiêu chuẩn chẩn đoán mới nhất.',
    category: 'BENH',
    coverImage: 'https://images.unsplash.com/photo-1579684385127-1ef15d508118?w=800&auto=format&fit=crop&q=80',
    authorName: 'BS. Trần Quốc Tuấn',
    medicalReviewer: {
      name: 'PGS. TS. BS Trần Quốc Bảo',
      title: 'Hội Tim Mạch Việt Nam',
      avatar: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80'
    },
    updatedAt: '24/10/2026',
    tags: ['Tăng huyết áp', 'Tim mạch', 'Đột quỵ'],
    views: 15300,
    status: 'PUBLISHED',
    references: ['Khuyến cáo Hội Tim Mạch Học Việt Nam (VNHA 2022)'],
    content: 'Huyết áp được định nghĩa là tăng khi đo tại phòng khám huyết áp tâm thu >= 140 mmHg hoặc tâm trương >= 90 mmHg.'
  },
  {
    id: 'art-10',
    slug: 'thoat-vi-dia-dem-that-lung-khi-nao-can-mo',
    title: 'Thoát vị đĩa đệm thắt lưng: Khi nào cần mổ và khi nào nên điều trị bảo tồn?',
    summary: 'Chỉ định phẫu thuật khẩn cấp khi có hội chứng chùm đuôi ngựa, yếu liệt bàn chân và các bài tập phục hồi chức năng an toàn.',
    category: 'BENH',
    coverImage: 'https://images.unsplash.com/photo-1587351021759-3e566b6af7cc?w=800&auto=format&fit=crop&q=80',
    authorName: 'BS. Lê Minh Quang',
    medicalReviewer: {
      name: 'TS. BS Hồ Xuân Quang',
      title: 'Chuyên gia Cột sống',
      avatar: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80'
    },
    updatedAt: '19/10/2026',
    tags: ['Thoát vị đĩa đệm', 'Đau lưng', 'Cột sống'],
    views: 11200,
    status: 'PUBLISHED',
    references: ['North American Spine Society (NASS) Guidelines'],
    content: 'Trên 85% bệnh nhân thoát vị đĩa đệm có thể hồi phục tốt sau 6-8 tuần điều trị nội khoa kết hợp vật lý trị liệu.'
  },

  // 10 Articles: CƠ THỂ
  {
    id: 'art-11',
    slug: 'he-vi-sinh-duong-ruot-bo-nao-thu-hai-cua-con-nguoi',
    title: 'Hệ vi sinh đường ruột (Microbiome): "Bộ não thứ hai" quyết định miễn dịch và tâm trạng',
    summary: 'Trục não - ruột liên lạc với nhau như thế nào qua dây thần kinh phế vị? 70% tế bào miễn dịch nằm ở hệ tiêu hóa.',
    category: 'CO_THE',
    coverImage: 'https://images.unsplash.com/photo-1512678080530-7760d81faba6?w=800&auto=format&fit=crop&q=80',
    authorName: 'TS. Sinh học Mai Lan',
    medicalReviewer: {
      name: 'GS. TS. BS Nguyễn Gia Khánh',
      title: 'Hội Tiêu hóa',
      avatar: 'https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=150&auto=format&fit=crop&q=80'
    },
    updatedAt: '28/10/2026',
    tags: ['Hệ vi sinh', 'Miễn dịch', 'Đường ruột', 'Probiotics'],
    views: 13400,
    status: 'PUBLISHED',
    references: ['Nature Reviews Gastroenterology & Hepatology'],
    content: `
Đường ruột con người chứa hơn 100 nghìn tỷ vi khuẩn thuộc hàng ngàn loài khác nhau. Chúng không chỉ tiêu hóa chất xơ thành các axit béo chuỗi ngắn (SCFA) nuôi dưỡng niêm mạc mà còn sản xuất hơn 90% lượng serotonin (hormone hạnh phúc) của toàn bộ cơ thể.
    `
  },
  {
    id: 'art-12',
    slug: 'chuc-nang-loc-cua-than-va-chi-so-gfr-noi-len-dieu-gi',
    title: 'Chức năng lọc của thận: Chỉ số eGFR và Creatinine cảnh báo giai đoạn suy thận',
    summary: 'Mỗi ngày hai quả thận lọc khoảng 180 lít huyết tương. Làm thế nào để bảo vệ cầu thận khỏi tổn thương do muối và đường?',
    category: 'CO_THE',
    coverImage: 'https://images.unsplash.com/photo-1516549655169-df83a0774514?w=800&auto=format&fit=crop&q=80',
    authorName: 'BS. Đoàn Quang Vinh',
    medicalReviewer: {
      name: 'PGS. TS. BS Trần Quốc Bảo',
      title: 'Cố vấn Y khoa',
      avatar: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80'
    },
    updatedAt: '21/10/2026',
    tags: ['Thận', 'eGFR', 'Sức khỏe tổng quát'],
    views: 8900,
    status: 'PUBLISHED',
    references: ['KDIGO Clinical Practice Guideline for Chronic Kidney Disease'],
    content: 'Chỉ số eGFR trên 90 ml/phút/1.73m2 phản ánh chức năng lọc bình thường.'
  },
  {
    id: 'art-13',
    slug: 'gan-nhiem-mo-khong-do-ruou-nguy-co-xo-gan-tiem-an',
    title: 'Gan nhiễm mỡ không do rượu (NAFLD): Nguy cơ xơ gan thầm lặng',
    summary: 'Mỡ tích tụ trong tế bào gan gây viêm và xơ hóa gan như thế nào? Chế độ ăn Địa Trung Hải giúp đảo ngược tình trạng bệnh.',
    category: 'CO_THE',
    coverImage: 'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=800&auto=format&fit=crop&q=80',
    authorName: 'BS. Nguyễn Văn Hậu',
    medicalReviewer: {
      name: 'GS. TS. BS Nguyễn Gia Khánh',
      title: 'Chuyên gia Tiêu hóa',
      avatar: 'https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=150&auto=format&fit=crop&q=80'
    },
    updatedAt: '17/10/2026',
    tags: ['Gan nhiễm mỡ', 'Giải độc gan', 'Chuyển hóa'],
    views: 9200,
    status: 'PUBLISHED',
    references: ['AASLD Practice Guidance on Nonalcoholic Fatty Liver Disease'],
    content: 'Giảm 7-10% trọng lượng cơ thể là biện pháp hiệu quả nhất để giảm mỡ và đảo ngược viêm gan.'
  },

  // 10 Articles: TIN TỨC Y TẾ
  {
    id: 'art-14',
    slug: 'bo-y-te-khuyen-cao-phong-ngua-dich-cum-mua-dong-xuan',
    title: 'Bộ Y tế khuyến cáo chủ động tiêm phòng cúm mùa và bảo vệ đường hô hấp dịp cuối năm',
    summary: 'Thời tiết chuyển mùa tạo điều kiện thuận lợi cho virus cúm A, B lây lan. Ai là đối tượng ưu tiên cần tiêm nhắc lại hàng năm?',
    category: 'TIN_TUC',
    coverImage: 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=800&auto=format&fit=crop&q=80',
    authorName: 'Ban Biên tập Y tế',
    medicalReviewer: {
      name: 'TS. BS Bùi Quang Lộc',
      title: 'Cố vấn Y tế Dự phòng',
      avatar: 'https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=150&auto=format&fit=crop&q=80'
    },
    updatedAt: '30/10/2026',
    tags: ['Tiêm chủng', 'Cúm mùa', 'Phòng dịch'],
    views: 16700,
    status: 'PUBLISHED',
    references: ['Cục Y tế Dự phòng - Bộ Y tế'],
    content: 'Khuyến cáo tiêm vắc xin cúm hàng năm cho trẻ từ 6 tháng tuổi, phụ nữ có thai và người cao tuổi.'
  }
];

// Seed remaining articles up to 40 items across categories
const EXTRA_TITLES = [
  { t: 'Vitamin D3 và K2: Bộ đôi vàng hấp thu canxi vào xương', c: 'THUOC', tag: 'Vitamin' },
  { t: 'Thuốc nhỏ mắt chứa corticoid: Cảnh báo mù lòa do glôcôm sớm', c: 'THUOC', tag: 'Mắt' },
  { t: 'Omeprazole uống trước ăn bao lâu để phát huy tối đa hiệu quả?', c: 'THUOC', tag: 'Dạ dày' },
  { t: 'Astaxanthin - Vua chất chống oxy hóa từ vi tảo biển đỏ', c: 'DUOC_LIEU', tag: 'Chống lão hóa' },
  { t: 'Gừng tươi và mật ong: Bài thuốc cổ truyền trị ho cảm lạnh', c: 'DUOC_LIEU', tag: 'Hô hấp' },
  { t: 'Lá tía tô nấu nước uống có thật sự hạ axit uric chữa gút?', c: 'DUOC_LIEU', tag: 'Gút' },
  { t: 'Củ nghệ và Curcumin nano: Khả năng chữa lành niêm mạc dạ dày', c: 'DUOC_LIEU', tag: 'Curcumin' },
  { t: 'Đái tháo đường thai kỳ: Thực đơn kiểm soát đường máu cho mẹ bầu', c: 'BENH', tag: 'Thai kỳ' },
  { t: 'Viêm xoang sàng sau: Triệu chứng đau đầu đỉnh nhức hốc mắt', c: 'BENH', tag: 'Tai Mũi Họng' },
  { t: 'Sỏi thận kích thước nào có thể tán sỏi laser qua da không đau?', c: 'BENH', tag: 'Tiết niệu' },
  { t: 'Dị ứng đạm sữa bò ở trẻ nhỏ: Dấu hiệu nhận biết và cách đổi sữa', c: 'BENH', tag: 'Nhi khoa' },
  { t: 'Suy giãn tĩnh mạch chân: Khi nào nên đi vớ áp lực y khoa?', c: 'BENH', tag: 'Mạch máu' },
  { t: 'Cơ chế hoạt động của hệ miễn dịch dịch thể và miễn dịch tế bào', c: 'CO_THE', tag: 'Miễn dịch' },
  { t: 'Nhịp tim khi nghỉ ngơi bao nhiêu là lý tưởng cho tuổi thọ dài?', c: 'CO_THE', tag: 'Tim mạch' },
  { t: 'Chu kỳ giấc ngủ REM và Non-REM: Tại sao ngủ đủ 8 tiếng vẫn mệt?', c: 'CO_THE', tag: 'Giấc ngủ' },
  { t: 'Tuyến giáp sản xuất hormone T3, T4 điều khiển năng lượng ra sao?', c: 'CO_THE', tag: 'Tuyến giáp' },
  { t: 'Phổi tự làm sạch khói bụi qua lớp lông chuyển như thế nào?', c: 'CO_THE', tag: 'Hô hấp' },
  { t: 'Bệnh viện Chợ Rẫy ghép thành công 2 tạng cùng lúc từ người hiến chết não', c: 'TIN_TUC', tag: 'Ghép tạng' },
  { t: 'Hội nghị Tim mạch Quốc tế khai mạc tại TP.HCM với hơn 3000 đại biểu', c: 'TIN_TUC', tag: 'Hội nghị Y khoa' },
  { t: 'Ứng dụng AI trong chẩn đoán hình ảnh MRI phát hiện sớm ung thư gan', c: 'TIN_TUC', tag: 'Công nghệ Y tế' },
  { t: 'Việt Nam làm chủ kỹ thuật nội soi can thiệp đường tiêu hóa hàng đầu khu vực', c: 'TIN_TUC', tag: 'Nội soi' },
  { t: 'MediBook đạt mốc 1 triệu lượt đặt khám thành công trên toàn quốc', c: 'TIN_TUC', tag: 'MediBook' },
  { t: 'Chiến dịch tầm soát đái tháo đường miễn phí cho 10.000 người cao tuổi', c: 'TIN_TUC', tag: 'Cộng đồng' },
  { t: 'Mở rộng danh mục BHYT chi trả cho các xét nghiệm tầm soát gen ung thư', c: 'TIN_TUC', tag: 'Chính sách BHYT' },
  { t: 'Lời khuyên từ chuyên gia dinh dưỡng: Ăn nhạt thế nào để không hại thận?', c: 'CO_THE', tag: 'Dinh dưỡng' },
  { t: 'Thuốc hạ mỡ máu nhóm Statin: Lợi ích tim mạch và xét nghiệm men gan', c: 'THUOC', tag: 'Mỡ máu' }
];

EXTRA_TITLES.forEach((item, idx) => {
  const idNum = 15 + idx;
  const slug = item.t
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/đ/g, 'd')
    .replace(/[^a-z0-9]/g, '-')
    .replace(/-+/g, '-');

  INITIAL_ARTICLES.push({
    id: `art-${idNum}`,
    slug: `${slug}-${idNum}`,
    title: item.t,
    summary: `Bài viết phân tích chuyên sâu về ${item.t.toLowerCase()} dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.`,
    category: item.c as any,
    coverImage: `https://picsum.photos/seed/medibook-art-${idNum}/800/500`,
    authorName: 'Ban Thư ký Y khoa MediBook',
    medicalReviewer: {
      name: 'Hội đồng Tham vấn Y khoa MediBook',
      title: 'Ban Cố vấn Chuyên môn',
      avatar: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80'
    },
    updatedAt: `${(idx % 28) + 1}/10/2026`,
    tags: [item.tag, 'Y học chứng cứ', 'Chăm sóc sức khỏe'],
    views: 4500 + (idx * 315) % 8000,
    status: 'PUBLISHED',
    references: ['Hướng dẫn chẩn đoán và điều trị - Bộ Y tế', 'The New England Journal of Medicine (NEJM)'],
    content: `
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    `
  });
});
