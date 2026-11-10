-- ============================================================================
-- MEDIBOOK SEED DATA FOR MICROSOFT SQL SERVER
-- Database: MediBookDb
-- Description: Dữ liệu khởi tạo chuẩn hóa quan hệ cho MediBook
-- ============================================================================

USE [MediBookDb];
GO

SET NOCOUNT ON;
GO

PRINT N'Seeding Specialties...';

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'nhi-khoa')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'nhi-khoa', N'nhi-khoa', N'Nhi khoa', N'baby', N'#FEF3C7', N'Chăm sóc sức khỏe toàn diện cho trẻ sơ sinh và trẻ nhỏ', 1, 1, 16);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'san-phu-khoa')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'san-phu-khoa', N'san-phu-khoa', N'Sản phụ khoa', N'female', N'#FCE7F3', N'Khám thai, quản lý thai kỳ, điều trị các bệnh lý phụ khoa', 2, 1, 14);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'da-lieu')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'da-lieu', N'da-lieu', N'Da liễu', N'sparkles', N'#E0F2FE', N'Điều trị mụn, nám, viêm da, bệnh vảy nến và thẩm mỹ da', 3, 1, 12);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'tieu-hoa')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'tieu-hoa', N'tieu-hoa', N'Tiêu hoá', N'utensils', N'#DCFCE7', N'Nội soi dạ dày, đại tràng, điều trị gan mật, trào ngược', 4, 1, 11);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'co-xuong-khop')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'co-xuong-khop', N'co-xuong-khop', N'Cơ xương khớp', N'bone', N'#EDE9FE', N'Thoái hóa khớp, thoát vị đĩa đệm, đau thần kinh tọa, loãng xương', 5, 1, 10);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'di-ung-mien-dich')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'di-ung-mien-dich', N'di-ung-mien-dich', N'Dị ứng - miễn dịch', N'shield', N'#FEE2E2', N'Viêm mũi dị ứng, mày đay, hen phế quản, rối loạn miễn dịch', 6, 1, 7);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'gay-me-hoi-suc')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'gay-me-hoi-suc', N'gay-me-hoi-suc', N'Gây mê hồi sức', N'heart-pulse', N'#E0E7FF', N'Tư vấn giảm đau sau phẫu thuật, an thần thủ thuật an toàn', 7, 1, 6);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'tai-mui-hong')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'tai-mui-hong', N'tai-mui-hong', N'Tai - mũi - họng', N'headset', N'#FEF9C3', N'Viêm xoang, viêm amidan, ù tai, phẫu thuật nội soi Tai Mũi Họng', 8, 1, 13);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'ung-buou')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'ung-buou', N'ung-buou', N'Ung bướu', N'activity', N'#F3E8FF', N'Tầm soát ung thư sớm, hội chẩn đa chuyên khoa, điều trị đích', 9, 1, 9);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'tim-mach')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'tim-mach', N'tim-mach', N'Tim mạch', N'heart', N'#FFE4E6', N'Tăng huyết áp, mạch vành, rối loạn nhịp tim, siêu âm Doppler tim', 10, 1, 15);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'lao-khoa')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'lao-khoa', N'lao-khoa', N'Lão khoa', N'users', N'#F1F5F9', N'Chăm sóc đa bệnh lý mạn tính ở người cao tuổi, phục hồi trí nhớ', 11, 1, 8);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'chan-thuong-chinh-hinh')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'chan-thuong-chinh-hinh', N'chan-thuong-chinh-hinh', N'Chấn thương chỉnh hình', N'shield-alert', N'#FFEDD5', N'Gãy xương, tổn thương dây chằng, phẫu thuật thay khớp háng, khớp gối', 12, 1, 9);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'hoi-suc-cap-cuu')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'hoi-suc-cap-cuu', N'hoi-suc-cap-cuu', N'Hồi sức cấp cứu', N'zap', N'#FEE2E2', N'Xử trí khẩn cấp các ca tai biến, ngộ độc, suy hô hấp cấp', 13, 1, 7);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'ngoai-tong-quat')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'ngoai-tong-quat', N'ngoai-tong-quat', N'Ngoại tổng quát', N'scissors', N'#E0F2FE', N'Phẫu thuật tiêu hoá, cắt túi mật, thoát vị bẹn, viêm ruột thừa', 14, 1, 8);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'y-hoc-du-phong')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'y-hoc-du-phong', N'y-hoc-du-phong', N'Y học dự phòng', N'umbrella', N'#DCFCE7', N'Tư vấn tiêm chủng, phòng chống dịch bệnh truyền nhiễm cộng đồng', 15, 1, 5);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'rang-ham-mat')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'rang-ham-mat', N'rang-ham-mat', N'Răng - Hàm - Mặt', N'smile', N'#FEF3C7', N'Niềng răng, cấy ghép Implant, nhổ răng khôn không đau, nha chu', 16, 1, 14);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'truyen-nhiem')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'truyen-nhiem', N'truyen-nhiem', N'Truyền nhiễm', N'biohazard', N'#FEE2E2', N'Sốt xuất huyết, cúm mùa, viêm gan virus B - C, bệnh nhiệt đới', 17, 1, 6);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'noi-than')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'noi-than', N'noi-than', N'Nội thận', N'droplet', N'#E0E7FF', N'Suy thận mạn, viêm cầu thận, lọc máu chu kỳ, quản lý sau ghép thận', 18, 1, 6);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'noi-tiet')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'noi-tiet', N'noi-tiet', N'Nội tiết', N'pill', N'#FDF4FF', N'Đái tháo đường, bướu cổ tuyến giáp, rối loạn chuyển hóa lipid', 19, 1, 10);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'tam-than')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'tam-than', N'tam-than', N'Tâm thần', N'brain', N'#EDE9FE', N'Trầm cảm, rối loạn lo âu, mất ngủ kéo dài, tâm thần phân liệt', 20, 1, 7);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'ho-hap')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'ho-hap', N'ho-hap', N'Hô hấp', N'wind', N'#E0F2FE', N'Hen suyễn, COPD phổi tắc nghẽn mạn tính, viêm phế quản, giãn phế quản', 21, 1, 11);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'xet-nghiem')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'xet-nghiem', N'xet-nghiem', N'Xét nghiệm', N'flask-conical', N'#F1F5F9', N'Xét nghiệm sinh hóa máu, huyết học, miễn dịch học, sinh học phân tử', 22, 1, 8);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'huyet-hoc')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'huyet-hoc', N'huyet-hoc', N'Huyết học', N'drop', N'#FFE4E6', N'Thiếu máu mạn tính, rối loạn đông máu, bệnh lý tủy xương, thalassemia', 23, 1, 5);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'tam-ly')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'tam-ly', N'tam-ly', N'Tâm lý', N'sparkle', N'#FEF9C3', N'Tham vấn tâm lý trẻ em, thanh thiếu niên, liệu pháp nhận thức hành vi', 24, 1, 9);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'noi-than-kinh')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'noi-than-kinh', N'noi-than-kinh', N'Nội thần kinh', N'network', N'#E0E7FF', N'Đau đầu mạn tính, động kinh, đột quỵ, Parkinson, bệnh lý thần kinh ngoại biên', 25, 0, 10);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'ngon-ngu-tri-lieu')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'ngon-ngu-tri-lieu', N'ngon-ngu-tri-lieu', N'Ngôn ngữ trị liệu', N'message-circle', N'#F0FDF4', N'Can thiệp chậm nói, nói ngọng, rối loạn nuốt sau tai biến', 26, 0, 4);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'phuc-hoi-chuc-nang')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'phuc-hoi-chuc-nang', N'phuc-hoi-chuc-nang', N'Phục hồi chức năng - Vật lý trị liệu', N'footprints', N'#FEF3C7', N'Tập vận động sau mổ, xoa bóp bấm huyệt, laser trị liệu cột sống', 27, 0, 8);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'vo-sinh-hiem-muon')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'vo-sinh-hiem-muon', N'vo-sinh-hiem-muon', N'Vô sinh hiếm muộn', N'heart-handshake', N'#FCE7F3', N'Bơm tinh trùng IUI, thụ tinh ống nghiệm IVF, bảo tồn khả năng sinh sản', 28, 0, 9);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'y-hoc-co-truyen')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'y-hoc-co-truyen', N'y-hoc-co-truyen', N'Y học cổ truyền', N'leaf', N'#DCFCE7', N'Bắt mạch đông y, châm cứu, cấy chỉ, thuốc nam điều hòa khí huyết', 29, 0, 11);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'lao-benh-phoi')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'lao-benh-phoi', N'lao-benh-phoi', N'Lao - bệnh phổi', N'shield-plus', N'#E0F2FE', N'Chẩn đoán và điều trị bệnh lao phổi, lao ngoài phổi, kháng thuốc', 30, 0, 5);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'y-hoc-the-thao')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'y-hoc-the-thao', N'y-hoc-the-thao', N'Y học thể thao', N'trophy', N'#FFEDD5', N'Tối ưu hóa thể lực, điều trị chấn thương dây chằng sụn chêm cho VĐV', 31, 0, 6);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'nhan-khoa')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'nhan-khoa', N'nhan-khoa', N'Nhãn khoa', N'eye', N'#E0E7FF', N'Mổ mắt cận thị Lasik/SMILE, đục thủy tinh thể Phaco, glôcôm', 32, 0, 12);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'nam-khoa')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'nam-khoa', N'nam-khoa', N'Nam khoa', N'male', N'#DBEAFE', N'Yếu sinh lý, rối loạn cương dương, xuất tinh sớm, mãn dục nam', 33, 0, 8);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'ngoai-tiet-nieu')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'ngoai-tiet-nieu', N'ngoai-tiet-nieu', N'Ngoại tiết niệu', N'waves', N'#DCFCE7', N'Tán sỏi thận laser qua da, phì đại tiền liệt tuyến, bàng quang', 34, 0, 7);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'chan-doan-hinh-anh')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'chan-doan-hinh-anh', N'chan-doan-hinh-anh', N'Chẩn đoán hình ảnh', N'scan', N'#F1F5F9', N'Chụp cộng hưởng từ MRI, CT Scanner đa lát cắt, siêu âm màu 4D', 35, 0, 10);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'ngoai-than-kinh')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'ngoai-than-kinh', N'ngoai-than-kinh', N'Ngoại thần kinh', N'cpu', N'#EDE9FE', N'Phẫu thuật u não, u tủy sống, can thiệp phình mạch máu não vi phẫu', 36, 0, 7);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'noi-tong-quat')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'noi-tong-quat', N'noi-tong-quat', N'Nội tổng quát', N'stethoscope', N'#E0EDFD', N'Khám kiểm tra sức khỏe định kỳ, sàng lọc bệnh lý tổng thể', 37, 0, 18);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'dinh-duong')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'dinh-duong', N'dinh-duong', N'Dinh dưỡng', N'apple', N'#FEF3C7', N'Tư vấn thực đơn dinh dưỡng trẻ suy dinh dưỡng, béo phì, bệnh lý', 38, 0, 9);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'ngoai-long-nguc-mach-mau')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'ngoai-long-nguc-mach-mau', N'ngoai-long-nguc-mach-mau', N'Ngoại lồng ngực - mạch máu', N'git-merge', N'#FFE4E6', N'Laser điều trị suy giãn tĩnh mạch chi dưới, phẫu thuật lồng ngực', 39, 0, 6);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = N'phau-thuat-tao-hinh')
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (N'phau-thuat-tao-hinh', N'phau-thuat-tao-hinh', N'Phẫu thuật tạo hình (thẩm mỹ)', N'gem', N'#FCE7F3', N'Tạo hình mắt hai mí, nâng mũi cấu trúc, xử lý sẹo xấu sau chấn thương', 40, 0, 11);
END

PRINT N'Seeding Users...';

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-patient-demo')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-patient-demo', N'benhnhan@demo.vn', NULL, N'Nguyễn Thanh Tùng', N'0912345678', N'PATIENT', N'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150&auto=format&fit=crop&q=80', NULL, NULL, 'active', 0, N'2026-01-10T08:00:00Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-doctor-demo')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-doctor-demo', N'bacsi@demo.vn', NULL, N'PGS. TS. BS Nguyễn Văn An', N'0987654321', N'DOCTOR', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', N'bv-medicare-saigon', N'bs-nguyen-van-an', 'active', 0, N'2026-01-05T08:00:00Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-facility-demo')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-facility-demo', N'coso@demo.vn', NULL, N'Ban Quản Trị MediCare Sài Gòn', N'0901234567', N'FACILITY_ADMIN', N'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?w=150&auto=format&fit=crop&q=80', N'bv-medicare-saigon', NULL, 'active', 0, N'2026-01-02T08:00:00Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-editor-demo')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-editor-demo', N'bientap@demo.vn', NULL, N'Trần Bích Thủy (Biên tập viên)', N'0933445566', N'EDITOR', N'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=150&auto=format&fit=crop&q=80', NULL, NULL, 'active', 0, N'2026-01-08T08:00:00Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-admin-demo')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-admin-demo', N'admin@demo.vn', NULL, N'Quản Trị Viên Hệ Thống (Super Admin)', N'0909999999', N'SUPER_ADMIN', N'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&auto=format&fit=crop&q=80', NULL, NULL, 'active', 0, N'2025-12-01T08:00:00Z');
END

PRINT N'Seeding Facilities...';

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'bv-medicare-saigon')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'bv-medicare-saigon', N'bv-medicare-saigon', N'HOSPITAL', N'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn', N'Chuẩn mực quốc tế - Chăm sóc tận tâm', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-1%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%230D9488%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%232DD4BF%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-1%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Cpath%20d%3D%22M80%2015%20C115%2015%2C%20142%2032%2C%20142%2068%20C142%20110%2C%20105%20138%2C%2080%20148%20C55%20138%2C%2018%20110%2C%2018%2068%20C18%2032%2C%2045%2015%2C%2080%2015%20Z%22%20fill%3D%22url(%23grad-1)%22%20filter%3D%22url(%23shadow-1)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3EQG%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1587351021759-3e566b6af7cc?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 182 Nguyễn Đình Chiểu, Phường Võ Thị Sáu, Quận 3, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'Quận 3', N'Phường Võ Thị Sáu', 10.7769, 106.6908, N'Quý khách vui lòng đến trước giờ hẹn 15 phút tại Quầy tiếp đón Tầng 1 (Khu A) để hoàn tất thủ tục và đo chỉ số sinh hiệu. Mang theo CCCD và thẻ BHYT (nếu có).', N'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn là bệnh viện đa khoa hạng 1 với trang thiết bị tối tân nhập khẩu từ Đức và Mỹ, hội tụ các chuyên gia đầu ngành trong và ngoài nước.', 4.9, 384, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-medicare-saigon', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'07:00 - 11:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-medicare-saigon', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:00 - 16:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-medicare-saigon', N'Thứ 7 & Chủ nhật:', N'07:30 - 12:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-medicare-saigon', N'Khoa Cấp cứu tiếp nhận:', N'Trực 24/7');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'bv-medicare-saigon', N'Tổng đài đặt khám', N'1900 2805');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'bv-medicare-saigon', N'Cấp cứu 24/7', N'028 3930 1115');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-1', N'bv-medicare-saigon', N'Khám Nội Tim mạch chuyên sâu', N'Khám chuyên khoa', 350000, 20, 1, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-2')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-2', N'bv-medicare-saigon', N'Nội soi thực quản - dạ dày gây mê', N'Nội soi chẩn đoán', 1850000, 45, 1, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-3')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-3', N'bv-medicare-saigon', N'Khám thai định kỳ & Siêu âm 4D', N'Sản phụ khoa', 450000, 25, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-4')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-4', N'bv-medicare-saigon', N'Chụp MRI toàn thân 3.0 Tesla', N'Chẩn đoán hình ảnh', 3200000, 40, 1, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-medicare-saigon' AND [SpecialtyId] = N'tim-mach')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-medicare-saigon', N'tim-mach');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-medicare-saigon' AND [SpecialtyId] = N'tieu-hoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-medicare-saigon', N'tieu-hoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-medicare-saigon' AND [SpecialtyId] = N'san-phu-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-medicare-saigon', N'san-phu-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-medicare-saigon' AND [SpecialtyId] = N'nhi-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-medicare-saigon', N'nhi-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-medicare-saigon' AND [SpecialtyId] = N'co-xuong-khop')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-medicare-saigon', N'co-xuong-khop');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-medicare-saigon' AND [SpecialtyId] = N'ung-buou')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-medicare-saigon', N'ung-buou');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-medicare-saigon' AND [SpecialtyId] = N'chan-thuong-chinh-hinh')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-medicare-saigon', N'chan-thuong-chinh-hinh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'bv-an-khang')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'bv-an-khang', N'bv-an-khang', N'HOSPITAL', N'Bệnh viện Đa khoa An Khang', N'Chuyên gia hàng đầu - Phục vụ chu đáo', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-2%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%237C3AED%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%23A78BFA%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-2%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2266%22%20fill%3D%22url(%23grad-2)%22%20filter%3D%22url(%23shadow-2)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3EAK%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 48 Phổ Quang, Phường 2, Quận Tân Bình, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'Quận Tân Bình', N'Phường 2', 10.8034, 106.6661, N'Bệnh viện áp dụng thẻ BHYT toàn quốc không cần giấy chuyển tuyến đối với một số dịch vụ nội trú. Khách hàng vui lòng xuất trình CCCD gắn chip.', N'Hệ thống Bệnh viện Đa khoa An Khang quy tụ đội ngũ chuyên gia đầu ngành, làm chủ các kỹ thuật phẫu thuật nội soi và hỗ trợ sinh sản hiện đại.', 4.8, 420, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-an-khang', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'07:00 - 11:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-an-khang', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:30 - 16:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-an-khang', N'Thứ 7, Buổi sáng:', N'07:00 - 12:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-an-khang', N'Cấp cứu & Sản phụ khoa:', N'Trực 24/24');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'bv-an-khang', N'Đặt hẹn khám An Khang', N'028 7102 6789');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-ak-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-ak-1', N'bv-an-khang', N'Khám & Tư vấn Hiếm muộn IVF', N'Hỗ trợ sinh sản', 500000, 30, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-ak-2')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-ak-2', N'bv-an-khang', N'Khám Cơ xương khớp & đo mật độ xương', N'Cơ xương khớp', 400000, 20, 1, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-an-khang' AND [SpecialtyId] = N'vo-sinh-hiem-muon')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-an-khang', N'vo-sinh-hiem-muon');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-an-khang' AND [SpecialtyId] = N'san-phu-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-an-khang', N'san-phu-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-an-khang' AND [SpecialtyId] = N'nhi-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-an-khang', N'nhi-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-an-khang' AND [SpecialtyId] = N'co-xuong-khop')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-an-khang', N'co-xuong-khop');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-an-khang' AND [SpecialtyId] = N'tim-mach')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-an-khang', N'tim-mach');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'bv-minh-tam')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'bv-minh-tam', N'bv-minh-tam', N'HOSPITAL', N'Bệnh viện Đa khoa Quốc tế Minh Tâm', N'Tiên phong đào tạo - Chuẩn mực y khoa', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-3%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%232563EB%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%2338BDF8%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-3%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Cpath%20d%3D%22M80%2015%20C115%2015%2C%20142%2032%2C%20142%2068%20C142%20110%2C%20105%20138%2C%2080%20148%20C55%20138%2C%2018%20110%2C%2018%2068%20C18%2032%2C%2045%2015%2C%2080%2015%20Z%22%20fill%3D%22url(%23grad-3)%22%20filter%3D%22url(%23shadow-3)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3EQT%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1586773860418-d37222d8fce3?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 312 Hồng Bàng, Phường 11, Quận 5, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'Quận 5', N'Phường 11', 10.7554, 106.6582, N'Người bệnh đặt lịch trực tuyến qua MediBook sẽ được cấp số thứ tự ưu tiên và vào thẳng phòng khám theo đúng khung giờ hẹn.', N'Bệnh viện Đa khoa Quốc tế Minh Tâm là một trong những trung tâm y tế lớn nhất khu vực phía Nam, kết hợp đào tạo học thuật và điều trị chuyên sâu.', 4.7, 910, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-minh-tam', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'05:00 - 11:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-minh-tam', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:00 - 16:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-minh-tam', N'Thứ 7, Buổi sáng:', N'05:00 - 11:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-minh-tam', N'Cấp cứu Minh Tâm:', N'Trực 24/7');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'bv-minh-tam', N'CSKH Minh Tâm', N'1900 7178');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-mt-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-mt-1', N'bv-minh-tam', N'Khám chuyên gia Giáo sư / Phó giáo sư', N'Khám theo yêu cầu', 400000, 15, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-mt-2')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-mt-2', N'bv-minh-tam', N'Nội soi can thiệp đường tiêu hóa', N'Nội soi', 2100000, 40, 1, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-minh-tam' AND [SpecialtyId] = N'tieu-hoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-minh-tam', N'tieu-hoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-minh-tam' AND [SpecialtyId] = N'tim-mach')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-minh-tam', N'tim-mach');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-minh-tam' AND [SpecialtyId] = N'noi-than-kinh')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-minh-tam', N'noi-than-kinh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-minh-tam' AND [SpecialtyId] = N'tai-mui-hong')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-minh-tam', N'tai-mui-hong');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-minh-tam' AND [SpecialtyId] = N'da-lieu')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-minh-tam', N'da-lieu');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-minh-tam' AND [SpecialtyId] = N'noi-tiet')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-minh-tam', N'noi-tiet');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'bv-hanh-phuc')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'bv-hanh-phuc', N'bv-hanh-phuc', N'HOSPITAL', N'Bệnh viện Phụ sản - Nhi Hạnh Phúc', N'Nâng niu mầm sống - Trao trọn niềm tin', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-4%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%23059669%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%2334D399%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-4%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2266%22%20fill%3D%22url(%23grad-4)%22%20filter%3D%22url(%23shadow-4)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3EPP%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1538108149393-fbbd81895907?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 68 Võ Trần Chí, Tân Kiên, Huyện Bình Chánh, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'Huyện Bình Chánh', N'Xã Tân Kiên', 10.7022, 106.5714, N'Trẻ em dưới 6 tuổi có BHYT được hưởng 100% chi phí trong danh mục bảo hiểm. Vui lòng mang giấy khai sinh hoặc mã định danh của bé.', N'Bệnh viện Phụ sản - Nhi Hạnh Phúc được xây dựng theo mô hình bệnh viện xanh thân thiện, với đầy đủ các khoa lâm sàng cho mẹ bầu và bệnh nhi.', 4.8, 312, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-hanh-phuc', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'07:00 - 11:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-hanh-phuc', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:00 - 16:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-hanh-phuc', N'Thứ 7 & CN, Khám ngoài giờ:', N'07:00 - 16:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-hanh-phuc', N'Khoa Cấp cứu Nhi:', N'Trực 24/7');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'bv-hanh-phuc', N'Hotline đặt lịch Nhi', N'1900 1217');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-hp-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-hp-1', N'bv-hanh-phuc', N'Khám Nhi tổng quát chất lượng cao', N'Nhi khoa', 200000, 20, 1, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-hp-2')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-hp-2', N'bv-hanh-phuc', N'Tư vấn dinh dưỡng chuyên biệt cho trẻ biếng ăn', N'Dinh dưỡng', 250000, 30, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-hanh-phuc' AND [SpecialtyId] = N'nhi-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-hanh-phuc', N'nhi-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-hanh-phuc' AND [SpecialtyId] = N'dinh-duong')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-hanh-phuc', N'dinh-duong');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-hanh-phuc' AND [SpecialtyId] = N'ho-hap')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-hanh-phuc', N'ho-hap');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-hanh-phuc' AND [SpecialtyId] = N'tam-ly')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-hanh-phuc', N'tam-ly');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-hanh-phuc' AND [SpecialtyId] = N'san-phu-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-hanh-phuc', N'san-phu-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'bv-phuong-nam')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'bv-phuong-nam', N'bv-phuong-nam', N'HOSPITAL', N'Bệnh viện Đa khoa Phương Nam', N'Nơi gửi trọn niềm tin sức khỏe thủ đô', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-5%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%23EA580C%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%23FB923C%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-5%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Cpath%20d%3D%22M80%2015%20C115%2015%2C%20142%2032%2C%20142%2068%20C142%20110%2C%20105%20138%2C%2080%20148%20C55%20138%2C%2018%20110%2C%2018%2068%20C18%2032%2C%2045%2015%2C%2080%2015%20Z%22%20fill%3D%22url(%23grad-5)%22%20filter%3D%22url(%23shadow-5)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3EPN%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1632833239869-a37e3a5806d2?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 26 Châu Văn Liêm, Phường Phú Đô, Quận Nam Từ Liêm, Hà Nội', N'Hà Nội', N'Quận Nam Từ Liêm', N'Phường Phú Đô', 21.0118, 105.7725, NULL, N'Bệnh viện thông minh chuẩn khách sạn nghỉ dưỡng tại Hà Nội với khuôn viên xanh mát và tiện ích chăm sóc y khoa tiêu chuẩn cao.', 4.9, 290, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-phuong-nam', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'07:30 - 12:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-phuong-nam', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:30 - 17:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-phuong-nam', N'Thứ 7 & Chủ nhật:', N'07:30 - 17:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-phuong-nam', N'Cấp cứu & Sản:', N'24/24');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'bv-phuong-nam', N'CSKH Phương Nam Hà Nội', N'024 3927 5568');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-pn-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-pn-1', N'bv-phuong-nam', N'Khám Đa khoa tổng quát VIP', N'Gói khám', 600000, 30, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-phuong-nam' AND [SpecialtyId] = N'san-phu-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-phuong-nam', N'san-phu-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-phuong-nam' AND [SpecialtyId] = N'nhi-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-phuong-nam', N'nhi-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-phuong-nam' AND [SpecialtyId] = N'da-lieu')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-phuong-nam', N'da-lieu');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-phuong-nam' AND [SpecialtyId] = N'tieu-hoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-phuong-nam', N'tieu-hoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-phuong-nam' AND [SpecialtyId] = N'rang-ham-mat')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-phuong-nam', N'rang-ham-mat');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'bv-bach-khoa')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'bv-bach-khoa', N'bv-bach-khoa', N'HOSPITAL', N'Bệnh viện Đa khoa Bách Khoa Quốc tế', N'Kết nối tinh hoa - Tận tâm chăm sóc', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-6%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%234F46E5%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%23818CF8%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-6%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2266%22%20fill%3D%22url(%23grad-6)%22%20filter%3D%22url(%23shadow-6)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3EBK%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1579684385127-1ef15d508118?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 156 Nguyễn Hữu Cảnh, Phường 22, Quận Bình Thạnh, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'Quận Bình Thạnh', N'Phường 22', 10.7951, 106.7219, NULL, N'Đạt kiểm định chất lượng y tế cao cấp, Bệnh viện Đa khoa Bách Khoa sở hữu phòng mổ Hybrid vô trùng áp lực dương và đội ngũ chuyên gia đầu ngành.', 4.9, 450, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-bach-khoa', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'08:00 - 12:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-bach-khoa', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:00 - 17:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-bach-khoa', N'Thứ 7, Buổi sáng:', N'08:00 - 12:00');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'bv-bach-khoa', N'Tổng đài Bách Khoa', N'028 3622 1166');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-bk-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-bk-1', N'bv-bach-khoa', N'Tầm soát ung thư sớm toàn diện', N'Ung bướu', 4500000, 60, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-bach-khoa' AND [SpecialtyId] = N'ung-buou')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-bach-khoa', N'ung-buou');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-bach-khoa' AND [SpecialtyId] = N'tim-mach')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-bach-khoa', N'tim-mach');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-bach-khoa' AND [SpecialtyId] = N'san-phu-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-bach-khoa', N'san-phu-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-bach-khoa' AND [SpecialtyId] = N'chan-thuong-chinh-hinh')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-bach-khoa', N'chan-thuong-chinh-hinh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'bv-van-hanh-dn')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'bv-van-hanh-dn', N'bv-van-hanh-dn', N'HOSPITAL', N'Bệnh viện Đa khoa Quốc tế Vạn Hạnh Đà Nẵng', N'Tận tâm chăm sóc sức khỏe miền Trung', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-7%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%230891B2%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%2322D3EE%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-7%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Cpath%20d%3D%22M80%2015%20C115%2015%2C%20142%2032%2C%20142%2068%20C142%20110%2C%20105%20138%2C%2080%20148%20C55%20138%2C%2018%20110%2C%2018%2068%20C18%2032%2C%2045%2015%2C%2080%2015%20Z%22%20fill%3D%22url(%23grad-7)%22%20filter%3D%22url(%23shadow-7)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3EVN%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1596541223130-5d31a73fb6c6?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 188 Nguyễn Văn Linh, Phường Thạc Gián, Quận Thanh Khê, TP. Đà Nẵng', N'Đà Nẵng', N'Quận Thanh Khê', N'Phường Thạc Gián', 16.0594, 108.2045, NULL, N'Bệnh viện ngoài công lập uy tín hàng đầu tại TP. Đà Nẵng với hệ thống máy móc xét nghiệm tự động hóa hoàn toàn.', 4.7, 215, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-van-hanh-dn', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'07:00 - 11:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-van-hanh-dn', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:00 - 16:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-van-hanh-dn', N'Thứ 7, Buổi sáng:', N'07:00 - 12:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-van-hanh-dn', N'Cấp cứu Miền Trung:', N'24/24');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'bv-van-hanh-dn', N'Cấp cứu Vạn Hạnh ĐN', N'0236 3650 676');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-vh-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-vh-1', N'bv-van-hanh-dn', N'Khám chuyên khoa Tim mạch Vạn Hạnh', N'Tim mạch', 300000, 20, 1, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-van-hanh-dn' AND [SpecialtyId] = N'tim-mach')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-van-hanh-dn', N'tim-mach');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-van-hanh-dn' AND [SpecialtyId] = N'tieu-hoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-van-hanh-dn', N'tieu-hoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-van-hanh-dn' AND [SpecialtyId] = N'co-xuong-khop')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-van-hanh-dn', N'co-xuong-khop');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-van-hanh-dn' AND [SpecialtyId] = N'san-phu-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-van-hanh-dn', N'san-phu-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'bv-tue-tinh-tn')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'bv-tue-tinh-tn', N'bv-tue-tinh-tn', N'HOSPITAL', N'Bệnh viện Đa khoa Tuệ Tĩnh Tây Nguyên', N'Vì sức khỏe cộng đồng Tây Nguyên', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-8%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%23DC2626%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%23F87171%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-8%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2266%22%20fill%3D%22url(%23grad-8)%22%20filter%3D%22url(%23shadow-8)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3ETT%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1504813184591-01572f98c85f?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 52 Ngô Gia Tự, Phường Tân An, TP. Buôn Ma Thuột, Đắk Lắk', N'Đắk Lắk', N'TP. Buôn Ma Thuột', N'Phường Tân An', 12.7103, 108.0678, NULL, N'Bệnh viện đa khoa lớn phục vụ người dân Tây Nguyên, kết hợp y học hiện đại và y học cổ truyền phục hồi chức năng.', 4.6, 180, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-tue-tinh-tn', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'06:30 - 11:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-tue-tinh-tn', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:00 - 17:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'bv-tue-tinh-tn', N'Thứ 7 & Chủ nhật:', N'07:00 - 16:30');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'bv-tue-tinh-tn', N'Hotline Tuệ Tĩnh', N'0262 3950 678');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-tt-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-tt-1', N'bv-tue-tinh-tn', N'Khám Nội khoa tổng quát', N'Nội khoa', 180000, 20, 1, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-tue-tinh-tn' AND [SpecialtyId] = N'noi-tong-quat')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-tue-tinh-tn', N'noi-tong-quat');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-tue-tinh-tn' AND [SpecialtyId] = N'san-phu-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-tue-tinh-tn', N'san-phu-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-tue-tinh-tn' AND [SpecialtyId] = N'nhi-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-tue-tinh-tn', N'nhi-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-tue-tinh-tn' AND [SpecialtyId] = N'ngoai-tong-quat')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-tue-tinh-tn', N'ngoai-tong-quat');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'bv-tue-tinh-tn' AND [SpecialtyId] = N'y-hoc-co-truyen')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'bv-tue-tinh-tn', N'y-hoc-co-truyen');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'pk-phuc-an')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'pk-phuc-an', N'pk-phuc-an', N'CLINIC', N'Phòng khám Đa khoa Phúc An', N'Chăm sóc chu đáo - An tâm sống khỏe', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-9%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%23D97706%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%23FBBF24%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-9%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Cpath%20d%3D%22M80%2015%20C115%2015%2C%20142%2032%2C%20142%2068%20C142%20110%2C%20105%20138%2C%2080%20148%20C55%20138%2C%2018%20110%2C%2018%2068%20C18%2032%2C%2045%2015%2C%2080%2015%20Z%22%20fill%3D%22url(%23grad-9)%22%20filter%3D%22url(%23shadow-9)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3EPA%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1629909615184-74f495363b67?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 74 Trương Định, Phường Võ Thị Sáu, Quận 3, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'Quận 3', N'Phường Võ Thị Sáu', 10.7745, 106.6912, NULL, N'Trung tâm nội soi tiêu hóa và tầm soát bệnh lý mạn tính uy tín tại trung tâm Quận 3.', 4.9, 265, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-phuc-an', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'07:30 - 11:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-phuc-an', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:00 - 17:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-phuc-an', N'Thứ 7, Buổi sáng:', N'07:30 - 12:00');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'pk-phuc-an', N'Tư vấn Phúc An', N'028 3933 6688');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-pa-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-pa-1', N'pk-phuc-an', N'Nội soi dạ dày không đau chuẩn quốc tế', N'Tiêu hóa', 1600000, 30, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-phuc-an' AND [SpecialtyId] = N'tieu-hoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-phuc-an', N'tieu-hoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-phuc-an' AND [SpecialtyId] = N'tim-mach')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-phuc-an', N'tim-mach');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-phuc-an' AND [SpecialtyId] = N'ung-buou')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-phuc-an', N'ung-buou');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-phuc-an' AND [SpecialtyId] = N'co-xuong-khop')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-phuc-an', N'co-xuong-khop');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'pk-anh-duong')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'pk-anh-duong', N'pk-anh-duong', N'CLINIC', N'Phòng khám Đa khoa Ánh Dương Sài Gòn', N'Y khoa hiện đại, phòng ngừa chủ động', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-10%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%231A73E8%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%2360A5FA%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-10%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2266%22%20fill%3D%22url(%23grad-10)%22%20filter%3D%22url(%23shadow-10)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3E%C3%81D%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1516549655169-df83a0774514?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 108 Nam Kỳ Khởi Nghĩa, Quận 1, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'Quận 1', N'Phường Bến Nghé', 10.7709, 106.6998, NULL, N'Phòng khám đa khoa theo định hướng y học chứng cứ, không lạm dụng kháng sinh.', 4.8, 310, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-anh-duong', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'08:00 - 12:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-anh-duong', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:00 - 17:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-anh-duong', N'Thứ 7, Cả ngày:', N'08:00 - 17:00');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'pk-anh-duong', N'CSKH Ánh Dương', N'1800 6116');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-ad-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-ad-1', N'pk-anh-duong', N'Khám Nhi định kỳ toàn diện', N'Nhi khoa', 390000, 25, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-anh-duong' AND [SpecialtyId] = N'nhi-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-anh-duong', N'nhi-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-anh-duong' AND [SpecialtyId] = N'san-phu-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-anh-duong', N'san-phu-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-anh-duong' AND [SpecialtyId] = N'tim-mach')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-anh-duong', N'tim-mach');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-anh-duong' AND [SpecialtyId] = N'tai-mui-hong')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-anh-duong', N'tai-mui-hong');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'pk-hy-vong')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'pk-hy-vong', N'pk-hy-vong', N'CLINIC', N'Phòng khám Quốc tế Hy Vọng', N'Đồng hành sức khỏe trọn đời', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-11%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%230D9488%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%232DD4BF%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-11%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Cpath%20d%3D%22M80%2015%20C115%2015%2C%20142%2032%2C%20142%2068%20C142%20110%2C%20105%20138%2C%2080%20148%20C55%20138%2C%2018%20110%2C%2018%2068%20C18%2032%2C%2045%2015%2C%2080%2015%20Z%22%20fill%3D%22url(%23grad-11)%22%20filter%3D%22url(%23shadow-11)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3EHV%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1512678080530-7760d81faba6?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 214 Nguyễn Văn Trỗi, Phường 11, Quận Phú Nhuận, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'Quận Phú Nhuận', N'Phường 11', 10.7932, 106.6775, NULL, N'Đội ngũ bác sĩ giàu kinh nghiệm tu nghiệp nước ngoài, trang bị hệ thống máy nội soi thế hệ mới.', 4.8, 220, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-hy-vong', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'08:00 - 12:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-hy-vong', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:00 - 17:00');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'pk-hy-vong', N'Đặt lịch Hy Vọng', N'028 3910 4545');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-hv-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-hv-1', N'pk-hy-vong', N'Khám chuyên khoa Tai Mũi Họng ống mềm', N'Tai Mũi Họng', 420000, 20, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-hy-vong' AND [SpecialtyId] = N'tieu-hoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-hy-vong', N'tieu-hoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-hy-vong' AND [SpecialtyId] = N'da-lieu')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-hy-vong', N'da-lieu');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-hy-vong' AND [SpecialtyId] = N'tai-mui-hong')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-hy-vong', N'tai-mui-hong');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-hy-vong' AND [SpecialtyId] = N'nhi-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-hy-vong', N'nhi-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'pk-da-lieu-saigon')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'pk-da-lieu-saigon', N'pk-da-lieu-saigon', N'CLINIC', N'Phòng khám Chuyên khoa Da liễu Sài Gòn', N'Làn da khỏe đẹp cùng bác sĩ chuyên khoa', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-12%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%237C3AED%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%23A78BFA%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-12%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2266%22%20fill%3D%22url(%23grad-12)%22%20filter%3D%22url(%23shadow-12)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3EDG%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1666214280557-f1b5022eb634?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 212 Ba Tháng Hai, Phường 12, Quận 10, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'Quận 10', N'Phường 12', 10.7712, 106.6721, NULL, N'Chuyên sâu điều trị sẹo rỗ, nám da, mụn nội tiết với bác sĩ CKI Da liễu nhiều năm kinh nghiệm.', 4.9, 340, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-da-lieu-saigon', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'08:30 - 12:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-da-lieu-saigon', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:30 - 19:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-da-lieu-saigon', N'Thứ 7 & Chủ nhật:', N'08:30 - 18:00');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'pk-da-lieu-saigon', N'Hotline Da liễu', N'0903 123 456');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-dl-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-dl-1', N'pk-da-lieu-saigon', N'Điều trị mụn chuẩn y khoa + Chiếu ánh sáng Bio-Light', N'Da liễu', 350000, 45, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-da-lieu-saigon' AND [SpecialtyId] = N'da-lieu')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-da-lieu-saigon', N'da-lieu');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-da-lieu-saigon' AND [SpecialtyId] = N'phau-thuat-tao-hinh')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-da-lieu-saigon', N'phau-thuat-tao-hinh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'pk-co-xuong-khop-drknee')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'pk-co-xuong-khop-drknee', N'pk-co-xuong-khop-drknee', N'CLINIC', N'Phòng khám Cơ Xương Khớp & Cột Sống Phục Hưng', N'Vận động không đau - Sống trọn từng khoảnh khắc', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-13%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%232563EB%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%2338BDF8%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-13%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Cpath%20d%3D%22M80%2015%20C115%2015%2C%20142%2032%2C%20142%2068%20C142%20110%2C%20105%20138%2C%2080%20148%20C55%20138%2C%2018%20110%2C%2018%2068%20C18%2032%2C%2045%2015%2C%2080%2015%20Z%22%20fill%3D%22url(%23grad-13)%22%20filter%3D%22url(%23shadow-13)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3ECH%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1666214280391-8ff5bd3c0bf0?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 85 Trần Não, Phường An Khánh, TP. Thủ Đức, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'TP. Thủ Đức', N'Phường An Khánh', 10.7981, 106.7354, NULL, N'Điều trị thoái hóa khớp, thoát vị đĩa đệm cột sống bằng phương pháp bảo tồn sinh học không xâm lấn.', 4.8, 195, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-co-xuong-khop-drknee', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'08:00 - 12:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-co-xuong-khop-drknee', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:30 - 18:00');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'pk-co-xuong-khop-drknee', N'Tư vấn Khớp Phục Hưng', N'028 7300 2288');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-dk-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-dk-1', N'pk-co-xuong-khop-drknee', N'Tiêm huyết tương giàu tiểu cầu PRP khớp gối', N'Cơ xương khớp', 2500000, 40, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-co-xuong-khop-drknee' AND [SpecialtyId] = N'co-xuong-khop')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-co-xuong-khop-drknee', N'co-xuong-khop');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-co-xuong-khop-drknee' AND [SpecialtyId] = N'chan-thuong-chinh-hinh')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-co-xuong-khop-drknee', N'chan-thuong-chinh-hinh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-co-xuong-khop-drknee' AND [SpecialtyId] = N'phuc-hoi-chuc-nang')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-co-xuong-khop-drknee', N'phuc-hoi-chuc-nang');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'pk-tan-binh')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'pk-tan-binh', N'pk-tan-binh', N'CLINIC', N'Phòng khám Đa khoa Tân Bình Hà Nội', N'Dịch vụ chuẩn mực, công nghệ chính xác', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-14%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%23059669%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%2334D399%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-14%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2266%22%20fill%3D%22url(%23grad-14)%22%20filter%3D%22url(%23shadow-14)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3ETB%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1631217868264-e5b90bb7e133?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 62 Nghĩa Dũng, Phường Phúc Xá, Quận Ba Đình, Hà Nội', N'Hà Nội', N'Quận Ba Đình', N'Phường Phúc Xá', 21.0456, 105.8489, NULL, N'Trung tâm xét nghiệm và khám tổng quát kỹ thuật cao với hệ thống phân tích tự động chuẩn ISO.', 4.7, 380, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-tan-binh', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'06:00 - 12:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-tan-binh', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:00 - 20:00');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'pk-tan-binh', N'Tổng đài Tân Bình', N'1900 565656');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-tb-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-tb-1', N'pk-tan-binh', N'Xét nghiệm chức năng gan - thận - đường huyết', N'Xét nghiệm', 450000, 15, 1, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-tan-binh' AND [SpecialtyId] = N'xet-nghiem')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-tan-binh', N'xet-nghiem');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-tan-binh' AND [SpecialtyId] = N'noi-tong-quat')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-tan-binh', N'noi-tong-quat');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-tan-binh' AND [SpecialtyId] = N'tieu-hoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-tan-binh', N'tieu-hoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'pk-mat-troi-nho')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'pk-mat-troi-nho', N'pk-mat-troi-nho', N'CLINIC', N'Phòng khám Nhi khoa Mặt Trời Nhỏ', N'Đồng hành cùng mẹ và bé từ ngày đầu', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-15%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%23EA580C%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%23FB923C%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-15%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Cpath%20d%3D%22M80%2015%20C115%2015%2C%20142%2032%2C%20142%2068%20C142%20110%2C%20105%20138%2C%2080%20148%20C55%20138%2C%2018%20110%2C%2018%2068%20C18%2032%2C%2045%2015%2C%2080%2015%20Z%22%20fill%3D%22url(%23grad-15)%22%20filter%3D%22url(%23shadow-15)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3ENN%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1519494080410-f9aa76cb4283?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 132 Lê Văn Duyệt, Phường 1, Quận Bình Thạnh, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'Quận Bình Thạnh', N'Phường 1', 10.7998, 106.6961, NULL, N'Không gian khám chữa bệnh thân thiện, đầy màu sắc giúp các bé không sợ hãi khi đi khám.', 4.9, 245, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-mat-troi-nho', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'08:00 - 12:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-mat-troi-nho', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:30 - 19:00');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'pk-mat-troi-nho', N'Hotline Mẹ & Bé', N'028 3841 8899');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-mtn-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-mtn-1', N'pk-mat-troi-nho', N'Gói quản lý thai kỳ 3 tháng đầu', N'Sản khoa', 950000, 30, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-mat-troi-nho' AND [SpecialtyId] = N'san-phu-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-mat-troi-nho', N'san-phu-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-mat-troi-nho' AND [SpecialtyId] = N'nhi-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-mat-troi-nho', N'nhi-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-mat-troi-nho' AND [SpecialtyId] = N'dinh-duong')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-mat-troi-nho', N'dinh-duong');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'pk-mat-quang-minh')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'pk-mat-quang-minh', N'pk-mat-quang-minh', N'CLINIC', N'Bệnh viện Mắt Sài Gòn Quang Minh', N'Sáng ngời đôi mắt Việt', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-16%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%234F46E5%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%23818CF8%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-16%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2266%22%20fill%3D%22url(%23grad-16)%22%20filter%3D%22url(%23shadow-16)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3EMM%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1629909613654-28e377c37b09?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 280 Điện Biên Phủ, Phường Võ Thị Sáu, Quận 3, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'Quận 3', N'Phường Võ Thị Sáu', 10.7788, 106.6872, NULL, N'Ứng dụng laser thế hệ mới nhất trong phẫu thuật khúc xạ ReLEx SMILE và điều trị cườm nước.', 4.8, 160, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-mat-quang-minh', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'07:30 - 11:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-mat-quang-minh', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:00 - 16:30');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'pk-mat-quang-minh', N'Đặt lịch Khám Mắt', N'028 3932 5555');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-mat-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-mat-1', N'pk-mat-quang-minh', N'Đo khúc xạ chuyên sâu & Chụp bản đồ giác mạc', N'Nhãn khoa', 300000, 30, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-mat-quang-minh' AND [SpecialtyId] = N'nhan-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-mat-quang-minh', N'nhan-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'pk-tim-mach-thang-long')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'pk-tim-mach-thang-long', N'pk-tim-mach-thang-long', N'CLINIC', N'Phòng khám Tim Mạch Thăng Long Hà Nội', N'Trái tim khỏe - Cuộc sống trọn vẹn', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-17%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%230891B2%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%2322D3EE%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-17%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Cpath%20d%3D%22M80%2015%20C115%2015%2C%20142%2032%2C%20142%2068%20C142%20110%2C%20105%20138%2C%2080%20148%20C55%20138%2C%2018%20110%2C%2018%2068%20C18%2032%2C%2045%2015%2C%2080%2015%20Z%22%20fill%3D%22url(%23grad-17)%22%20filter%3D%22url(%23shadow-17)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3ETL%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1629909615184-74f495363b67?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 120 Trần Bình, Phường Mai Dịch, Quận Cầu Giấy, Hà Nội', N'Hà Nội', N'Quận Cầu Giấy', N'Phường Mai Dịch', 21.0367, 105.7761, NULL, N'Chuyên gia tim mạch nhiều năm kinh nghiệm trực tiếp thăm khám và tư vấn chế độ sinh hoạt.', 4.7, 140, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-tim-mach-thang-long', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'08:00 - 11:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-tim-mach-thang-long', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:30 - 17:00');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'pk-tim-mach-thang-long', N'Tư vấn Tim mạch', N'024 3768 9999');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-tm-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-tm-1', N'pk-tim-mach-thang-long', N'Siêu âm tim Doppler màu 4 buồng + Điện tâm đồ ECG', N'Tim mạch', 450000, 25, 1, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-tim-mach-thang-long' AND [SpecialtyId] = N'tim-mach')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-tim-mach-thang-long', N'tim-mach');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-tim-mach-thang-long' AND [SpecialtyId] = N'noi-tong-quat')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-tim-mach-thang-long', N'noi-tong-quat');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'pk-nha-khoa-nu-cuoi-xanh')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'pk-nha-khoa-nu-cuoi-xanh', N'pk-nha-khoa-nu-cuoi-xanh', N'CLINIC', N'Phòng khám Nha khoa Nụ Cười Xanh', N'Nụ cười tự tin - Tương lai rạng ngời', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-18%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%23DC2626%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%23F87171%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-18%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2266%22%20fill%3D%22url(%23grad-18)%22%20filter%3D%22url(%23shadow-18)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3ENX%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1606811841689-23dfddce3e95?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 79 Tú Xương, Phường Võ Thị Sáu, Quận 3, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'Quận 3', N'Phường Võ Thị Sáu', 10.7792, 106.6853, NULL, N'Trung tâm điều trị chỉnh nha vô hình và cấy ghép Implant kỹ thuật số với tiêu chuẩn vô trùng khép kín.', 4.9, 395, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-nha-khoa-nu-cuoi-xanh', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'08:00 - 12:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-nha-khoa-nu-cuoi-xanh', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:30 - 19:30');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'pk-nha-khoa-nu-cuoi-xanh', N'Nha khoa Nụ Cười Xanh', N'028 7306 3838');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-nk-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-nk-1', N'pk-nha-khoa-nu-cuoi-xanh', N'Khám răng tổng quát & Cạo vôi siêu âm đánh bóng', N'Nha khoa', 250000, 30, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-nha-khoa-nu-cuoi-xanh' AND [SpecialtyId] = N'rang-ham-mat')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-nha-khoa-nu-cuoi-xanh', N'rang-ham-mat');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'pk-y-khoa-van-nien')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'pk-y-khoa-van-nien', N'pk-y-khoa-van-nien', N'CLINIC', N'Trung tâm Y khoa Kỹ thuật cao Vạn Niên', N'Chẩn đoán chính xác - Điều trị kịp thời', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-19%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%23D97706%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%23FBBF24%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-19%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Cpath%20d%3D%22M80%2015%20C115%2015%2C%20142%2032%2C%20142%2068%20C142%20110%2C%20105%20138%2C%2080%20148%20C55%20138%2C%2018%20110%2C%2018%2068%20C18%2032%2C%2045%2015%2C%2080%2015%20Z%22%20fill%3D%22url(%23grad-19)%22%20filter%3D%22url(%23shadow-19)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3EYN%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1512678080530-7760d81faba6?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 186 Hòa Hảo, Phường 4, Quận 10, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'Quận 10', N'Phường 4', 10.7612, 106.6669, NULL, N'Trung tâm chẩn đoán hình ảnh hiện đại với máy chụp MRI, CT Scanner đa lát cắt và nội soi độ phân giải cao.', 4.6, 520, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-y-khoa-van-nien', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'06:00 - 11:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-y-khoa-van-nien', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:00 - 18:00');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'pk-y-khoa-van-nien', N'Vạn Niên Hotline', N'028 3927 0284');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-mc-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-mc-1', N'pk-y-khoa-van-nien', N'Chụp CT Scanner 128 lát cắt vùng bụng', N'Chẩn đoán hình ảnh', 1400000, 20, 1, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-y-khoa-van-nien' AND [SpecialtyId] = N'chan-doan-hinh-anh')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-y-khoa-van-nien', N'chan-doan-hinh-anh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-y-khoa-van-nien' AND [SpecialtyId] = N'xet-nghiem')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-y-khoa-van-nien', N'xet-nghiem');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-y-khoa-van-nien' AND [SpecialtyId] = N'tieu-hoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-y-khoa-van-nien', N'tieu-hoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-y-khoa-van-nien' AND [SpecialtyId] = N'noi-tong-quat')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-y-khoa-van-nien', N'noi-tong-quat');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'pk-phuc-hoi-an-nhien')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'pk-phuc-hoi-an-nhien', N'pk-phuc-hoi-an-nhien', N'CLINIC', N'Phòng khám Phục Hồi Chức Năng An Nhiên', N'Lấy lại nhịp sống độc lập', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-20%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%231A73E8%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%2360A5FA%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-20%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2266%22%20fill%3D%22url(%23grad-20)%22%20filter%3D%22url(%23shadow-20)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3EPN%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1666214280557-f1b5022eb634?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 36 Đường số 7, Phường An Phú, TP. Thủ Đức, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'TP. Thủ Đức', N'Phường An Phú', 10.8015, 106.7423, NULL, N'Trang thiết bị robot tập đi và kéo giãn cột sống không trọng lực nhập khẩu từ Châu Âu.', 4.9, 95, 0, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-phuc-hoi-an-nhien', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'08:00 - 12:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-phuc-hoi-an-nhien', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:30 - 18:00');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'pk-phuc-hoi-an-nhien', N'Hotline Phục hồi', N'0908 998 776');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-ph-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-ph-1', N'pk-phuc-hoi-an-nhien', N'Tập vật lý trị liệu cột sống thoái hóa', N'Phục hồi chức năng', 300000, 45, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-phuc-hoi-an-nhien' AND [SpecialtyId] = N'phuc-hoi-chuc-nang')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-phuc-hoi-an-nhien', N'phuc-hoi-chuc-nang');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-phuc-hoi-an-nhien' AND [SpecialtyId] = N'co-xuong-khop')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-phuc-hoi-an-nhien', N'co-xuong-khop');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'pk-tai-mui-hong-achau')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'pk-tai-mui-hong-achau', N'pk-tai-mui-hong-achau', N'CLINIC', N'Phòng khám Tai Mũi Họng Á Châu', N'Thở nhẹ nhàng - Nghe rõ ràng', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-21%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%230D9488%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%232DD4BF%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-21%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Cpath%20d%3D%22M80%2015%20C115%2015%2C%20142%2032%2C%20142%2068%20C142%20110%2C%20105%20138%2C%2080%20148%20C55%20138%2C%2018%20110%2C%2018%2068%20C18%2032%2C%2045%2015%2C%2080%2015%20Z%22%20fill%3D%22url(%23grad-21)%22%20filter%3D%22url(%23shadow-21)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3ETC%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1666214280391-8ff5bd3c0bf0?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 450 Nguyễn Thị Minh Khai, Phường 5, Quận 3, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'Quận 3', N'Phường 5', 10.7719, 106.6841, NULL, N'Điều trị viêm mũi xoang mạn tính, viêm tai giữa tái phát và khàn tiếng kéo dài cho cả người lớn và trẻ em.', 4.7, 180, 0, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-tai-mui-hong-achau', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'08:00 - 12:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-tai-mui-hong-achau', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:30 - 20:00');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'pk-tai-mui-hong-achau', N'Khám TMH Á Châu', N'028 3834 1122');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-tmh-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-tmh-1', N'pk-tai-mui-hong-achau', N'Nội soi hút xoang & xông mũi họng', N'Tai Mũi Họng', 280000, 20, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-tai-mui-hong-achau' AND [SpecialtyId] = N'tai-mui-hong')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-tai-mui-hong-achau', N'tai-mui-hong');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'pk-noi-tiet-saigon')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'pk-noi-tiet-saigon', N'pk-noi-tiet-saigon', N'CLINIC', N'Phòng khám Chuyên khoa Nội tiết & Tuyến giáp Sài Gòn', N'Cân bằng chuyển hóa - Giữ vững năng lượng', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-22%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%237C3AED%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%23A78BFA%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-22%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2266%22%20fill%3D%22url(%23grad-22)%22%20filter%3D%22url(%23shadow-22)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3ENG%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1631217868264-e5b90bb7e133?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 175 Sư Vạn Hạnh, Phường 3, Quận 10, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'Quận 10', N'Phường 3', 10.7675, 106.6719, NULL, N'Chuyên sâu điều trị tiểu đường thai kỳ, suy giáp, bướu Basedow và béo phì rối loạn chuyển hóa.', 4.8, 175, 0, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-noi-tiet-saigon', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'07:30 - 11:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-noi-tiet-saigon', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:00 - 17:00');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'pk-noi-tiet-saigon', N'Tư vấn Tuyến giáp', N'028 3830 5566');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-nt-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-nt-1', N'pk-noi-tiet-saigon', N'Siêu âm tuyến giáp Doppler + Xét nghiệm TSH, FT4', N'Nội tiết', 480000, 25, 1, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-noi-tiet-saigon' AND [SpecialtyId] = N'noi-tiet')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-noi-tiet-saigon', N'noi-tiet');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'pk-quoc-te-an-lanh')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'pk-quoc-te-an-lanh', N'pk-quoc-te-an-lanh', N'CLINIC', N'Phòng khám Đa khoa Quốc tế An Lành', N'Nuôi dưỡng yêu thương - Nâng niu sức khỏe', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-23%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%232563EB%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%2338BDF8%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-23%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Cpath%20d%3D%22M80%2015%20C115%2015%2C%20142%2032%2C%20142%2068%20C142%20110%2C%20105%20138%2C%2080%20148%20C55%20138%2C%2018%20110%2C%2018%2068%20C18%2032%2C%2045%2015%2C%2080%2015%20Z%22%20fill%3D%22url(%23grad-23)%22%20filter%3D%22url(%23shadow-23)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3EAL%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1519494080410-f9aa76cb4283?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 28 Đại lộ Hữu Nghị, KCN VSIP 1, TP. Thuận An, Bình Dương', N'Bình Dương', N'TP. Thuận An', N'Phường An Phú', 10.9324, 106.6989, NULL, N'Cơ sở đa khoa quốc tế phục vụ cư dân tỉnh Bình Dương và các chuyên gia nước ngoài đang công tác.', 4.8, 205, 0, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-quoc-te-an-lanh', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'08:00 - 12:00');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'pk-quoc-te-an-lanh', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:00 - 17:00');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'pk-quoc-te-an-lanh', N'Đặt lịch An Lành', N'1900 6765');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-al-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-al-1', N'pk-quoc-te-an-lanh', N'Khám phụ khoa tổng quát tầm soát PAP smear', N'Phụ khoa', 420000, 20, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-quoc-te-an-lanh' AND [SpecialtyId] = N'san-phu-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-quoc-te-an-lanh', N'san-phu-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-quoc-te-an-lanh' AND [SpecialtyId] = N'nhi-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-quoc-te-an-lanh', N'nhi-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'pk-quoc-te-an-lanh' AND [SpecialtyId] = N'noi-tong-quat')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'pk-quoc-te-an-lanh', N'noi-tong-quat');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'tc-medivac-tan-binh')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'tc-medivac-tan-binh', N'tc-medivac-tan-binh', N'VACCINATION', N'Trung tâm Tiêm chủng MediCare Care Tân Bình', N'Lá chắn miễn dịch cho cả gia đình', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-24%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%23059669%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%2334D399%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-24%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2266%22%20fill%3D%22url(%23grad-24)%22%20filter%3D%22url(%23shadow-24)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3ETC%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1516549655169-df83a0774514?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 198 Hoàng Văn Thụ, Phường 4, Quận Tân Bình, TP. Hồ Chí Minh', N'TP. Hồ Chí Minh', N'Quận Tân Bình', N'Phường 4', 10.7994, 106.6612, N'Quý khách vui lòng cho bác sĩ khám sàng lọc biết tiền sử dị ứng, tiền sử sốt hoặc các thuốc đang uống trước khi tiêm vắc xin.', N'Hệ thống bảo quản vắc xin đạt chuẩn GSP Châu Âu, quy trình khám sàng lọc trước tiêm 100% miễn phí.', 4.9, 410, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'tc-medivac-tan-binh', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'07:30 - 11:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'tc-medivac-tan-binh', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:00 - 17:00');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'tc-medivac-tan-binh', N'Hotline MediCare Care', N'1800 8899');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-vac-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-vac-1', N'tc-medivac-tan-binh', N'Tiêm vắc xin Cúm tứ giá Vaxigrip Tetra (Pháp)', N'Vắc xin người lớn & trẻ em', 350000, 15, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-vac-2')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-vac-2', N'tc-medivac-tan-binh', N'Tiêm vắc xin HPV Gardasil 9 (Mỹ)', N'Vắc xin HPV', 2950000, 15, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'tc-medivac-tan-binh' AND [SpecialtyId] = N'y-hoc-du-phong')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'tc-medivac-tan-binh', N'y-hoc-du-phong');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'tc-medivac-tan-binh' AND [SpecialtyId] = N'nhi-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'tc-medivac-tan-binh', N'nhi-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'tc-medivac-cau-giay')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'tc-medivac-cau-giay', N'tc-medivac-cau-giay', N'VACCINATION', N'Trung tâm Tiêm chủng Trẻ Thơ An Lành Cầu Giấy', N'Vắc xin chính hãng - Khám sàng lọc tận tâm', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-25%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%23EA580C%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%23FB923C%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-25%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Cpath%20d%3D%22M80%2015%20C115%2015%2C%20142%2032%2C%20142%2068%20C142%20110%2C%20105%20138%2C%2080%20148%20C55%20138%2C%2018%20110%2C%2018%2068%20C18%2032%2C%2045%2015%2C%2080%2015%20Z%22%20fill%3D%22url(%23grad-25)%22%20filter%3D%22url(%23shadow-25)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3ETG%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1666214280557-f1b5022eb634?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 89 Trần Thái Tông, Phường Dịch Vọng Hậu, Quận Cầu Giấy, Hà Nội', N'Hà Nội', N'Quận Cầu Giấy', N'Phường Dịch Vọng Hậu', 21.0312, 105.7891, NULL, N'Trung tâm tiêm chủng chuẩn quốc tế tại Hà Nội với phòng chờ theo dõi sau tiêm và khu vui chơi rộng rãi cho trẻ nhỏ.', 4.9, 310, 1, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'tc-medivac-cau-giay', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'07:30 - 11:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'tc-medivac-cau-giay', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:00 - 17:00');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'tc-medivac-cau-giay', N'Trẻ Thơ An Lành Hà Nội', N'024 7300 8899');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-vac-cg-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-vac-cg-1', N'tc-medivac-cau-giay', N'Gói vắc xin 0-12 tháng tuổi tiêu chuẩn', N'Gói tiêm cho bé', 15800000, 30, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'tc-medivac-cau-giay' AND [SpecialtyId] = N'y-hoc-du-phong')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'tc-medivac-cau-giay', N'y-hoc-du-phong');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'tc-medivac-cau-giay' AND [SpecialtyId] = N'nhi-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'tc-medivac-cau-giay', N'nhi-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = N'tc-medivac-hai-chau')
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (N'tc-medivac-hai-chau', N'tc-medivac-hai-chau', N'VACCINATION', N'Trung tâm Tiêm chủng MediCare Care Đà Nẵng', N'Bảo vệ tương lai - Tiêm chủng an toàn', N'data:image/svg+xml;utf8,%3Csvg%20xmlns%3D%22http%3A%2F%2Fwww.w3.org%2F2000%2Fsvg%22%20viewBox%3D%220%200%20160%20160%22%20width%3D%22160%22%20height%3D%22160%22%3E%0A%20%20%3Cdefs%3E%0A%20%20%20%20%3ClinearGradient%20id%3D%22grad-26%22%20x1%3D%220%25%22%20y1%3D%220%25%22%20x2%3D%22100%25%22%20y2%3D%22100%25%22%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%220%25%22%20stop-color%3D%22%234F46E5%22%20%2F%3E%0A%20%20%20%20%20%20%3Cstop%20offset%3D%22100%25%22%20stop-color%3D%22%23818CF8%22%20%2F%3E%0A%20%20%20%20%3C%2FlinearGradient%3E%0A%20%20%20%20%3Cfilter%20id%3D%22shadow-26%22%20x%3D%22-10%25%22%20y%3D%22-10%25%22%20width%3D%22120%25%22%20height%3D%22120%25%22%3E%0A%20%20%20%20%20%20%3CfeDropShadow%20dx%3D%220%22%20dy%3D%222%22%20stdDeviation%3D%223%22%20flood-opacity%3D%220.15%22%20%2F%3E%0A%20%20%20%20%3C%2Ffilter%3E%0A%20%20%3C%2Fdefs%3E%0A%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2266%22%20fill%3D%22url(%23grad-26)%22%20filter%3D%22url(%23shadow-26)%22%20%2F%3E%0A%0A%20%20%3C!--%20White%20medical%20badge%20backing%20--%3E%0A%20%20%3Ccircle%20cx%3D%2280%22%20cy%3D%2280%22%20r%3D%2248%22%20fill%3D%22%23FFFFFF%22%20fill-opacity%3D%220.18%22%20%2F%3E%0A%0A%20%20%3C!--%20Medical%20Cross%20Accent%20Icon%20--%3E%0A%20%20%3Cg%20transform%3D%22translate(80%2C%2052)%20scale(0.65)%22%20fill%3D%22%23FFFFFF%22%3E%0A%20%20%20%20%3Crect%20x%3D%22-4%22%20y%3D%22-14%22%20width%3D%228%22%20height%3D%2228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%20%20%3Crect%20x%3D%22-14%22%20y%3D%22-4%22%20width%3D%2228%22%20height%3D%228%22%20rx%3D%222%22%20%2F%3E%0A%20%20%3C%2Fg%3E%0A%0A%20%20%3C!--%20Facility%20Name%20Initials%20--%3E%0A%20%20%3Ctext%0A%20%20%20%20x%3D%2280%22%0A%20%20%20%20y%3D%22108%22%0A%20%20%20%20font-family%3D%22-apple-system%2C%20BlinkMacSystemFont%2C%20''Segoe%20UI''%2C%20Roboto%2C%20Helvetica%2C%20Arial%2C%20sans-serif%22%0A%20%20%20%20font-size%3D%2228%22%0A%20%20%20%20font-weight%3D%22800%22%0A%20%20%20%20letter-spacing%3D%221%22%0A%20%20%20%20fill%3D%22%23FFFFFF%22%0A%20%20%20%20text-anchor%3D%22middle%22%0A%20%20%20%20dominant-baseline%3D%22middle%22%0A%20%20%3ETC%3C%2Ftext%3E%0A%3C%2Fsvg%3E', N'https://images.unsplash.com/photo-1631217868264-e5b90bb7e133?auto=format&fit=crop&w=1200&h=600&q=75', N'Số 102 3 Tháng 2, Phường Thuận Phước, Quận Hải Châu, TP. Đà Nẵng', N'Đà Nẵng', N'Quận Hải Châu', N'Phường Thuận Phước', 16.0815, 108.2198, NULL, N'Cung cấp đầy đủ các loại vắc xin cho trẻ em và người lớn tại Đà Nẵng, cam kết vắc xin lưu trữ lạnh tiêu chuẩn quốc tế.', 4.8, 185, 0, NULL);
END
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'tc-medivac-hai-chau', N'Thứ 2 đến Thứ 6, Buổi sáng:', N'07:30 - 11:30');
INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (N'tc-medivac-hai-chau', N'Thứ 2 đến Thứ 6, Buổi chiều:', N'13:00 - 17:00');
INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (N'tc-medivac-hai-chau', N'MediCare Care Đà Nẵng', N'0236 730 8899');

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = N'srv-vac-hc-1')
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (N'srv-vac-hc-1', N'tc-medivac-hai-chau', N'Tiêm vắc xin Phế cầu Synflorix / Prevenar 13', N'Phế cầu', 1050000, 15, 0, NULL);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'tc-medivac-hai-chau' AND [SpecialtyId] = N'y-hoc-du-phong')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'tc-medivac-hai-chau', N'y-hoc-du-phong');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = N'tc-medivac-hai-chau' AND [SpecialtyId] = N'nhi-khoa')
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (N'tc-medivac-hai-chau', N'nhi-khoa');
END

PRINT N'Seeding Doctors...';

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-nguyen-van-an')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-nguyen-van-an', N'pgs-ts-bs-nguyen-van-an', N'PGS. TS. BS', N'Nguyễn Văn An', N'NAM', N'https://images.unsplash.com/photo-1645066928295-2506defde470?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 28, N'Trưởng khoa Tim Mạch Can Thiệp', N'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn', N'bv-medicare-saigon', N'182 Nguyễn Đình Chiểu, Phường Võ Thị Sáu, Quận 3, TP.HCM', N'Phó Giáo sư, Tiến sĩ, Bác sĩ Nguyễn Văn An là một trong những chuyên gia đầu ngành trong lĩnh vực can thiệp tim mạch tại Việt Nam với hơn 28 năm kinh nghiệm lâm sàng và nghiên cứu khoa học. Từng tu nghiệp chuyên sâu can thiệp động mạch vành tại Đại học Paris Descartes (Pháp).', 450000, 300000, N'Người bệnh vui lòng mang theo các kết quả đo ECG, siêu âm tim hoặc xét nghiệm máu trong vòng 3 tháng gần nhất nếu có.', 4.9, 284, 1, 1, 1, 1, N'ACTIVE', 1420);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-nguyen-van-an' AND [SpecialtyId] = N'tim-mach')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-nguyen-van-an', N'tim-mach');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-nguyen-van-an' AND [SpecialtyId] = N'noi-tong-quat')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-nguyen-van-an', N'noi-tong-quat');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-nguyen-van-an', N'Tăng huyết áp kháng trị');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-nguyen-van-an', N'Bệnh mạch vành');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-nguyen-van-an', N'Rối loạn nhịp tim');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-nguyen-van-an', N'Suy tim mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-nguyen-van-an', N'Xơ vữa động mạch');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-nguyen-van-an', N'1998', N'Tốt nghiệp Bác sĩ Đa khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-nguyen-van-an', N'2004', N'Thạc sĩ Y học chuyên ngành Tim mạch', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-nguyen-van-an', N'2009', N'Tiến sĩ Y khoa', N'Đại học Paris Descartes, Pháp');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-nguyen-van-an', N'2016', N'Được phong hàm Phó Giáo sư Y học', N'Hội đồng Giáo sư Nhà nước');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-nguyen-van-an', N'1998 - 2008', N'Bác sĩ điều trị Khoa Tim Mạch', N'Bệnh viện Đa khoa An Khang');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-nguyen-van-an', N'2009 - 2018', N'Phó Trưởng khoa Tim Mạch Can Thiệp', N'Bệnh viện Đa khoa Quốc tế Minh Tâm');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-nguyen-van-an', N'2018 - Nay', N'Trưởng khoa Tim Mạch Can Thiệp', N'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-nguyen-van-an', N'2015', N'Thầy thuốc Ưu tú do Chủ tịch nước trao tặng');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-nguyen-van-an', N'2020', N'Giải thưởng Cống hiến Y học Tim mạch Đông Nam Á');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-tran-thi-mai-huong')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-tran-thi-mai-huong', N'ts-bs-tran-thi-mai-huong', N'TS. BS', N'Trần Thị Mai Hương', N'NU', N'https://images.unsplash.com/photo-1659353888906-adb3e0041693?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 22, N'Trưởng khoa Sản Phụ Khoa & Chăm Sóc Tiền Sản', N'Bệnh viện Đa khoa An Khang', N'bv-an-khang', N'48 Phổ Quang, Phường 2, Quận Tân Bình, TP.HCM', N'Tiến sĩ, Bác sĩ Trần Thị Mai Hương là chuyên gia sản phụ khoa giàu kinh nghiệm, mát tay trong quản lý các thai kỳ bệnh lý phức tạp như tiền sản giật, đái tháo đường thai kỳ và sảy thai liên tiếp. Bác sĩ luôn lắng nghe và thấu hiểu tâm lý của các mẹ bầu.', 400000, 280000, N'Mẹ bầu đi khám thai vui lòng uống đủ nước trước 30 phút nếu siêu âm thai dưới 12 tuần tuổi.', 4.95, 310, 1, 1, 1, 1, N'ACTIVE', 1980);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-tran-thi-mai-huong' AND [SpecialtyId] = N'san-phu-khoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-tran-thi-mai-huong', N'san-phu-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-tran-thi-mai-huong' AND [SpecialtyId] = N'vo-sinh-hiem-muon')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-tran-thi-mai-huong', N'vo-sinh-hiem-muon');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-tran-thi-mai-huong', N'Theo dõi thai kỳ nguy cơ cao');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-tran-thi-mai-huong', N'U xơ tử cung');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-tran-thi-mai-huong', N'U nang buồng trứng');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-tran-thi-mai-huong', N'Viêm nhiễm phụ khoa tái phát');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-tran-thi-mai-huong', N'Tư vấn hiếm muộn IUI/IVF');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-tran-thi-mai-huong', N'2002', N'Bác sĩ Đa khoa xuất sắc', N'Đại học Y Hà Nội');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-tran-thi-mai-huong', N'2008', N'Bác sĩ Nội trú chuyên ngành Phụ Sản', N'Đại học Y Hà Nội');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-tran-thi-mai-huong', N'2015', N'Tiến sĩ Sản Phụ Khoa', N'Viện Nghiên cứu Y Dược Lâm sàng');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-tran-thi-mai-huong', N'2005 - 2016', N'Bác sĩ điều trị', N'Bệnh viện Phụ sản - Nhi Hạnh Phúc');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-tran-thi-mai-huong', N'2016 - Nay', N'Trưởng khoa Sản Phụ Khoa', N'Bệnh viện Đa khoa An Khang');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-tran-thi-mai-huong', N'2019', N'Bằng khen của Bộ Y tế về chăm sóc sức khỏe sinh sản');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-le-hoang-minh')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-le-hoang-minh', N'bs-ckii-le-hoang-minh', N'BS. CKII', N'Lê Hoàng Minh', N'NAM', N'https://images.unsplash.com/photo-1642975967602-653d378f3b5b?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 20, N'Chuyên gia Nhi khoa & Hô hấp Trẻ em', N'Bệnh viện Phụ sản - Nhi Hạnh Phúc', N'bv-hanh-phuc', N'68 Võ Trần Chí, Tân Kiên, Bình Chánh, TP.HCM', N'Bác sĩ CKII Lê Hoàng Minh được các phụ huynh đặc biệt yêu quý vì sự nhẹ nhàng, kiên nhẫn khi khám cho các bé và nguyên tắc hạn chế lạm dụng kháng sinh tối đa, hướng dẫn bố mẹ chăm sóc khoa học.', 300000, 200000, N'Khi cho bé đi khám, phụ huynh vui lòng mang theo sổ tiêm chủng và các đơn thuốc bé đang dùng.', 4.9, 420, 1, 1, 1, 0, N'ACTIVE', 2450);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-le-hoang-minh' AND [SpecialtyId] = N'nhi-khoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-le-hoang-minh', N'nhi-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-le-hoang-minh' AND [SpecialtyId] = N'ho-hap')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-le-hoang-minh', N'ho-hap');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-le-hoang-minh' AND [SpecialtyId] = N'di-ung-mien-dich')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-le-hoang-minh', N'di-ung-mien-dich');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-le-hoang-minh', N'Viêm phế quản co thắt');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-le-hoang-minh', N'Hen phế quản trẻ em');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-le-hoang-minh', N'Viêm phổi tái diễn');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-le-hoang-minh', N'Sốt virus');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-le-hoang-minh', N'Rối loạn tiêu hóa trẻ nhỏ');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-le-hoang-minh', N'2004', N'Bác sĩ Đa khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-le-hoang-minh', N'2011', N'Bác sĩ Chuyên khoa 1 Nhi', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-le-hoang-minh', N'2018', N'Bác sĩ Chuyên khoa 2 Hô hấp Nhi', N'Đại học Y khoa Phạm Ngọc Thạch');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-le-hoang-minh', N'2005 - 2017', N'Bác sĩ Khoa Hô Hấp Nhi', N'Bệnh viện Phụ sản - Nhi Hạnh Phúc');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-le-hoang-minh', N'2017 - Nay', N'Bác sĩ Chuyên gia Hô hấp', N'Phòng khám Nhi khoa Mặt Trời Nhỏ');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-le-hoang-minh', N'2021', N'Bác sĩ Nhi khoa được yêu thích nhất');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-pham-thi-ngoc-anh')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-pham-thi-ngoc-anh', N'ths-bs-pham-thi-ngoc-anh', N'ThS. BS', N'Phạm Thị Ngọc Ánh', N'NU', N'https://images.unsplash.com/photo-1584432810601-6c7f27d2362b?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 16, N'Bác sĩ Chuyên khoa Da Liễu & Thẩm Mỹ Nội Khoa', N'Phòng khám Chuyên khoa Da liễu Sài Gòn', N'pk-da-lieu-saigon', N'212 Ba Tháng Hai, Phường 12, Quận 10, TP.HCM', N'Thạc sĩ Bác sĩ Phạm Thị Ngọc Ánh tốt nghiệp Đại học Y Dược TP.HCM, có nhiều năm nghiên cứu về phác đồ cá nhân hóa trong điều trị mụn và sắc tố da. Diễn giả tại nhiều hội nghị Da liễu toàn quốc.', 350000, 250000, N'Khách hàng khám da vui lòng tẩy trang nhẹ nhàng trước khi vào phòng khám để bác sĩ soi da chính xác.', 4.88, 360, 1, 1, 1, 1, N'ACTIVE', 1650);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-pham-thi-ngoc-anh' AND [SpecialtyId] = N'da-lieu')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-pham-thi-ngoc-anh', N'da-lieu');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-pham-thi-ngoc-anh' AND [SpecialtyId] = N'phau-thuat-tao-hinh')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-pham-thi-ngoc-anh', N'phau-thuat-tao-hinh');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-pham-thi-ngoc-anh', N'Mụn trứng cá nặng');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-pham-thi-ngoc-anh', N'Nám da - Tàn nhang');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-pham-thi-ngoc-anh', N'Viêm da cơ địa');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-pham-thi-ngoc-anh', N'Sẹo rỗ lâu năm');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-pham-thi-ngoc-anh', N'Lão hóa da vùng mặt');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-pham-thi-ngoc-anh', N'2008', N'Tốt nghiệp Bác sĩ Đa khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-pham-thi-ngoc-anh', N'2014', N'Thạc sĩ Da liễu', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-pham-thi-ngoc-anh', N'2009 - 2018', N'Bác sĩ Da liễu', N'Bệnh viện Đa khoa Quốc tế Minh Tâm');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-pham-thi-ngoc-anh', N'2018 - Nay', N'Chuyên gia Trưởng', N'Phòng khám Chuyên khoa Da liễu Sài Gòn');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-pham-thi-ngoc-anh', N'2019', N'Báo cáo viên xuất sắc Hội Da Liễu TP.HCM');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-vo-quoc-tuan')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-vo-quoc-tuan', N'pgs-ts-bs-vo-quoc-tuan', N'PGS. TS. BS', N'Võ Quốc Tuấn', N'NAM', N'https://images.unsplash.com/photo-1612349316228-5942a9b489c2?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 26, N'Trưởng phân khoa Tiêu Hóa - Gan Mật', N'Bệnh viện Đa khoa Quốc tế Minh Tâm', N'bv-minh-tam', N'312 Hồng Bàng, Phường 11, Quận 5, TP.HCM', N'Chuyên gia đầu ngành Nội tiêu hóa và Nội soi tiêu hóa can thiệp, người có công triển khai kỹ thuật cắt tách dưới niêm mạc ESD loại bỏ ung thư sớm đường tiêu hóa không cần phẫu thuật mở bụng.', 500000, 350000, N'Bệnh nhân có nhu cầu nội soi dạ dày đại tràng cần nhịn ăn tối thiểu 6 giờ trước giờ hẹn khám.', 4.92, 390, 1, 1, 1, 0, N'ACTIVE', 2200);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-vo-quoc-tuan' AND [SpecialtyId] = N'tieu-hoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-vo-quoc-tuan', N'tieu-hoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-vo-quoc-tuan' AND [SpecialtyId] = N'ung-buou')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-vo-quoc-tuan', N'ung-buou');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-vo-quoc-tuan', N'Trào ngược dạ dày thực quản GERD');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-vo-quoc-tuan', N'Viêm loét dạ dày tá tràng vi khuẩn HP');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-vo-quoc-tuan', N'Hội chứng ruột kích thích IBS');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-vo-quoc-tuan', N'Viêm gan virus B, C');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-vo-quoc-tuan', N'Tầm soát polyp đại trực tràng');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-vo-quoc-tuan', N'1997', N'Bác sĩ Đa khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-vo-quoc-tuan', N'2005', N'Tiến sĩ Y học', N'Đại học Y khoa Tokyo, Nhật Bản');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-vo-quoc-tuan', N'2014', N'Phó Giáo sư', N'Hội đồng Giáo sư Nhà nước');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-vo-quoc-tuan', N'2000 - Nay', N'Giảng viên cao cấp & Trưởng khoa', N'Bệnh viện Đa khoa Quốc tế Minh Tâm');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-vo-quoc-tuan', N'2018', N'Bằng khen Thủ tướng Chính phủ');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-vu-dinh-hai')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-vu-dinh-hai', N'ts-bs-vu-dinh-hai', N'TS. BS', N'Vũ Đình Hải', N'NAM', N'https://images.unsplash.com/photo-1622902046580-2b47f47f5471?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 24, N'Trưởng khoa Cơ Xương Khớp & Cột Sống', N'Phòng khám Cơ Xương Khớp & Cột Sống Phục Hưng', N'pk-co-xuong-khop-drknee', N'85 Trần Não, Phường An Khánh, TP. Thủ Đức, TP.HCM', N'Bác sĩ Vũ Đình Hải là một trong những bác sĩ tiên phong áp dụng kỹ thuật tiêm huyết tương giàu tiểu cầu PRP và tế bào sinh học trong bảo tồn khớp gối và sụn khớp không phẫu thuật.', 450000, 300000, N'Người bệnh mang theo phim X-quang hoặc MRI cột sống, khớp gối đã chụp gần đây.', 4.89, 275, 1, 1, 1, 1, N'ACTIVE', 1380);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-vu-dinh-hai' AND [SpecialtyId] = N'co-xuong-khop')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-vu-dinh-hai', N'co-xuong-khop');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-vu-dinh-hai' AND [SpecialtyId] = N'chan-thuong-chinh-hinh')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-vu-dinh-hai', N'chan-thuong-chinh-hinh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-vu-dinh-hai' AND [SpecialtyId] = N'phuc-hoi-chuc-nang')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-vu-dinh-hai', N'phuc-hoi-chuc-nang');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-vu-dinh-hai', N'Thoái hóa khớp gối');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-vu-dinh-hai', N'Thoát vị đĩa đệm cột sống cổ - thắt lưng');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-vu-dinh-hai', N'Viêm khớp dạng thấp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-vu-dinh-hai', N'Gút (Gout)');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-vu-dinh-hai', N'Đau vai gáy');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-vu-dinh-hai', N'1999', N'Bác sĩ Đa khoa', N'Đại học Y Hà Nội');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-vu-dinh-hai', N'2008', N'Tiến sĩ Cơ Xương Khớp', N'Đại học Quốc gia Seoul, Hàn Quốc');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-vu-dinh-hai', N'2000 - 2018', N'Bác sĩ Khoa Khớp', N'Bệnh viện Đa khoa Phương Nam');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-vu-dinh-hai', N'2018 - Nay', N'Giám đốc chuyên môn', N'Phòng khám Cơ Xương Khớp Phục Hưng');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-vu-dinh-hai', N'2017', N'Thầy thuốc tiêu biểu ngành Chấn thương Chỉnh hình');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dang-thu-thao')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dang-thu-thao', N'bs-cki-dang-thu-thao', N'BS. CKI', N'Đặng Thu Thảo', N'NU', N'https://images.unsplash.com/photo-1758600587683-d86675a2f6e9?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 14, N'Bác sĩ Chuyên khoa Tai Mũi Họng Nhi & Người Lớn', N'Phòng khám Tai Mũi Họng Á Châu', N'pk-tai-mui-hong-achau', N'450 Nguyễn Thị Minh Khai, Phường 5, Quận 3, TP.HCM', N'Bác sĩ Thu Thảo được đào tạo bài bản về nội soi Tai Mũi Họng ống mềm không đau, giúp chẩn đoán chính xác và thao tác nhẹ nhàng tối đa cho trẻ em và người nhạy cảm.', 280000, 180000, N'Khi có triệu chứng nuốt vướng hoặc đau tai dữ dội, người bệnh nên đặt khám sớm trong ngày.', 4.85, 230, 1, 1, 1, 1, N'ACTIVE', 1120);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dang-thu-thao' AND [SpecialtyId] = N'tai-mui-hong')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dang-thu-thao', N'tai-mui-hong');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dang-thu-thao' AND [SpecialtyId] = N'nhi-khoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dang-thu-thao', N'nhi-khoa');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dang-thu-thao', N'Viêm xoang mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dang-thu-thao', N'Viêm VA trẻ em');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dang-thu-thao', N'Ù tai - Giảm thính lực');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dang-thu-thao', N'Viêm tai giữa mủ');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dang-thu-thao', N'Hạt xơ dây thanh');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dang-thu-thao', N'2010', N'Bác sĩ Đa khoa', N'Đại học Y Dược Cần Thơ');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dang-thu-thao', N'2016', N'Bác sĩ Chuyên khoa 1 TMH', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dang-thu-thao', N'2011 - 2019', N'Bác sĩ TMH', N'Bệnh viện Đa khoa An Khang');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dang-thu-thao', N'2019 - Nay', N'Bác sĩ chính', N'Phòng khám Tai Mũi Họng Á Châu');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dang-thu-thao', N'2020', N'Bác sĩ trẻ cống hiến vì cộng đồng');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-ngo-duc-thang')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-ngo-duc-thang', N'ts-bs-ngo-duc-thang', N'TS. BS', N'Ngô Đức Thắng', N'NAM', N'https://images.unsplash.com/photo-1612531386530-97286d97c2d2?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 21, N'Trưởng đơn vị Nội Thần Kinh & Đột Quỵ', N'Bệnh viện Đa khoa Bách Khoa Quốc tế', N'bv-bach-khoa', N'156 Nguyễn Hữu Cảnh, Phường 22, Quận Bình Thạnh, TP.HCM', N'Tiến sĩ Thắng có bề dày 21 năm nghiên cứu về điện não đồ, điện cơ và điều trị các bệnh thoái hóa thần kinh trung ương ở người trưởng thành và người cao tuổi.', 480000, 320000, N'Người bệnh mất ngủ vui lòng ghi chép lại nhật ký giấc ngủ 5 ngày gần nhất trước buổi khám.', 4.91, 198, 1, 1, 1, 0, N'ACTIVE', 950);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-ngo-duc-thang' AND [SpecialtyId] = N'noi-than-kinh')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-ngo-duc-thang', N'noi-than-kinh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-ngo-duc-thang' AND [SpecialtyId] = N'lao-khoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-ngo-duc-thang', N'lao-khoa');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-ngo-duc-thang', N'Đau nửa đầu Migraine');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-ngo-duc-thang', N'Đột quỵ não');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-ngo-duc-thang', N'Động kinh');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-ngo-duc-thang', N'Bệnh Parkinson');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-ngo-duc-thang', N'Mất ngủ kinh niên');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-ngo-duc-thang', N'2003', N'Bác sĩ Đa khoa', N'Đại học Y Hà Nội');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-ngo-duc-thang', N'2012', N'Tiến sĩ Thần kinh học', N'Đại học Sydney, Úc');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-ngo-duc-thang', N'2004 - 2017', N'Bác sĩ Khoa Thần Kinh', N'Bệnh viện Đa khoa Phương Nam');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-ngo-duc-thang', N'2017 - Nay', N'Trưởng đơn vị Thần kinh', N'Bệnh viện Đa khoa Bách Khoa');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-ngo-duc-thang', N'2016', N'Học bổng Nghiên cứu Đột quỵ Quốc tế WSO');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-9')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-9', N'ts--bs---ng-kim-c--ng-9', N'TS. BS', N'Đặng Kim Cường', N'NAM', N'https://images.unsplash.com/photo-1612276529731-4b21494e6d71?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 17, N'Phó Trưởng Khoa Khám', N'Phòng khám Đa khoa Ánh Dương Sài Gòn', N'pk-anh-duong', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Đặng Kim Cường tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 17 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 350000, 240000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.7, 90, 1, 1, 1, 1, N'ACTIVE', 525);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-9' AND [SpecialtyId] = N'tim-mach')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-9', N'tim-mach');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-9' AND [SpecialtyId] = N'truyen-nhiem')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-9', N'truyen-nhiem');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-9', N'Bệnh lý tim-mach mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-9', N'Khám và tư vấn chuyên sâu truyen-nhiem');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-9', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-9', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-9', N'2007', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-9', N'2012', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-9', N'2007 - Nay', N'Bác sĩ điều trị', N'Phòng khám Đa khoa Ánh Dương Sài Gòn');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-9', N'2021', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-10')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-10', N'bs-b-i-th--nga-10', N'BS', N'Bùi Thị Nga', N'NU', N'https://images.unsplash.com/photo-1758691462651-611d730c5272?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 18, N'Bác sĩ Chuyên khoa Cấp cao', N'Phòng khám Quốc tế Hy Vọng', N'pk-hy-vong', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Bùi Thị Nga tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 18 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 400000, 280000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.8, 95, 1, 1, 1, 0, N'ACTIVE', 550);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-10' AND [SpecialtyId] = N'lao-khoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-10', N'lao-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-10' AND [SpecialtyId] = N'noi-than')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-10', N'noi-than');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-10', N'Bệnh lý lao-khoa mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-10', N'Khám và tư vấn chuyên sâu noi-than');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-10', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-10', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-10', N'2006', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-10', N'2011', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-10', N'2006 - Nay', N'Bác sĩ điều trị', N'Phòng khám Quốc tế Hy Vọng');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-10', N'2022', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-11')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-11', N'pgs--ts--bs----th--l-c-11', N'PGS. TS. BS', N'Đỗ Thị Lộc', N'NAM', N'https://images.unsplash.com/photo-1625134673337-519d4d10b313?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 19, N'Bác sĩ Chuyên khoa Cấp cao', N'Phòng khám Chuyên khoa Da liễu Sài Gòn', N'pk-da-lieu-saigon', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Đỗ Thị Lộc tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 19 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 450000, 320000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.9, 100, 1, 1, 1, 0, N'ACTIVE', 575);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-11' AND [SpecialtyId] = N'chan-thuong-chinh-hinh')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-11', N'chan-thuong-chinh-hinh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-11' AND [SpecialtyId] = N'noi-tiet')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-11', N'noi-tiet');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-11', N'Bệnh lý chan-thuong-chinh-hinh mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-11', N'Khám và tư vấn chuyên sâu noi-tiet');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-11', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-11', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-11', N'2005', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-11', N'2010', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-11', N'2005 - Nay', N'Bác sĩ điều trị', N'Phòng khám Chuyên khoa Da liễu Sài Gòn');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-11', N'2023', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-12')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-12', N'bs--cki-h--th--chi-12', N'BS. CKI', N'Hồ Thị Chi', N'NU', N'https://images.unsplash.com/photo-1758600587839-56ba05596c69?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 20, N'Trưởng Đơn vị Thăm khám', N'Phòng khám Cơ Xương Khớp & Cột Sống Phục Hưng', N'pk-co-xuong-khop-drknee', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Hồ Thị Chi tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 20 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 500000, 350000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.6, 105, 1, 1, 1, 1, N'ACTIVE', 600);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-12' AND [SpecialtyId] = N'hoi-suc-cap-cuu')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-12', N'hoi-suc-cap-cuu');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-12' AND [SpecialtyId] = N'tam-than')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-12', N'tam-than');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-12', N'Bệnh lý hoi-suc-cap-cuu mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-12', N'Khám và tư vấn chuyên sâu tam-than');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-12', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-12', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-12', N'2004', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-12', N'2009', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-12', N'2004 - Nay', N'Bác sĩ điều trị', N'Phòng khám Cơ Xương Khớp & Cột Sống Phục Hưng');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-12', N'2020', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-13')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-13', N'ths--bs-ng--thanh-nam-13', N'ThS. BS', N'Ngô Thanh Nam', N'NAM', N'https://images.unsplash.com/photo-1758691463582-11aea602cd4a?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 21, N'Bác sĩ Chuyên khoa Cấp cao', N'Phòng khám Nhi khoa Mặt Trời Nhỏ', N'pk-mat-troi-nho', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Ngô Thanh Nam tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 21 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 550000, 390000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.7, 110, 1, 1, 1, 0, N'ACTIVE', 625);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-13' AND [SpecialtyId] = N'ngoai-tong-quat')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-13', N'ngoai-tong-quat');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-13' AND [SpecialtyId] = N'ho-hap')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-13', N'ho-hap');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-13', N'Bệnh lý ngoai-tong-quat mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-13', N'Khám và tư vấn chuyên sâu ho-hap');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-13', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-13', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-13', N'2003', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-13', N'2008', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-13', N'2003 - Nay', N'Bác sĩ điều trị', N'Phòng khám Nhi khoa Mặt Trời Nhỏ');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-13', N'2021', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-14')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-14', N'bs--ckii-d--ng-th--oanh-14', N'BS. CKII', N'Dương Thị Oanh', N'NU', N'https://images.unsplash.com/photo-1625134673337-519d4d10b313?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 22, N'Bác sĩ Chuyên khoa Cấp cao', N'Bệnh viện Mắt Sài Gòn Quang Minh', N'pk-mat-quang-minh', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Dương Thị Oanh tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 22 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 250000, 180000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.8, 115, 1, 1, 1, 0, N'ACTIVE', 650);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-14' AND [SpecialtyId] = N'y-hoc-du-phong')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-14', N'y-hoc-du-phong');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-14' AND [SpecialtyId] = N'xet-nghiem')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-14', N'xet-nghiem');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-14', N'Bệnh lý y-hoc-du-phong mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-14', N'Khám và tư vấn chuyên sâu xet-nghiem');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-14', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-14', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-14', N'2002', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-14', N'2007', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-14', N'2002 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Mắt Sài Gòn Quang Minh');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-14', N'2022', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-15')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-15', N'ts--bs-nguy-n-ng-c-b-ch-15', N'TS. BS', N'Nguyễn Ngọc Bách', N'NAM', N'https://images.unsplash.com/photo-1730597842283-943c7986ee2c?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 23, N'Phó Trưởng Khoa Khám', N'Phòng khám Nha khoa Nụ Cười Xanh', N'pk-nha-khoa-nu-cuoi-xanh', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Nguyễn Ngọc Bách tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 23 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 300000, 210000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.9, 120, 1, 1, 1, 1, N'ACTIVE', 675);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-15' AND [SpecialtyId] = N'rang-ham-mat')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-15', N'rang-ham-mat');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-15' AND [SpecialtyId] = N'huyet-hoc')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-15', N'huyet-hoc');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-15', N'Bệnh lý rang-ham-mat mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-15', N'Khám và tư vấn chuyên sâu huyet-hoc');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-15', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-15', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-15', N'2001', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-15', N'2006', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-15', N'2001 - Nay', N'Bác sĩ điều trị', N'Phòng khám Nha khoa Nụ Cười Xanh');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-15', N'2023', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-16')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-16', N'bs-tr-n-th--lan-16', N'BS', N'Trần Thị Lan', N'NU', N'https://images.unsplash.com/photo-1730597842283-943c7986ee2c?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 24, N'Trưởng Đơn vị Thăm khám', N'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn', N'bv-medicare-saigon', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Trần Thị Lan tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 24 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 350000, 240000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.6, 125, 1, 1, 1, 0, N'ACTIVE', 700);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-16' AND [SpecialtyId] = N'rang-ham-mat')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-16', N'rang-ham-mat');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-16' AND [SpecialtyId] = N'tam-ly')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-16', N'tam-ly');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-16', N'Bệnh lý rang-ham-mat mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-16', N'Khám và tư vấn chuyên sâu tam-ly');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-16', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-16', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-16', N'2000', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-16', N'2005', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-16', N'2000 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-16', N'2020', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-17')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-17', N'pgs--ts--bs-l--minh-d-ng-17', N'PGS. TS. BS', N'Lê Minh Dũng', N'NAM', N'https://images.unsplash.com/photo-1758691463582-11aea602cd4a?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 25, N'Bác sĩ Chuyên khoa Cấp cao', N'Bệnh viện Đa khoa An Khang', N'bv-an-khang', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Lê Minh Dũng tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 25 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 400000, 280000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.7, 130, 1, 1, 1, 0, N'ACTIVE', 725);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-17' AND [SpecialtyId] = N'noi-than')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-17', N'noi-than');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-17' AND [SpecialtyId] = N'noi-than-kinh')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-17', N'noi-than-kinh');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-17', N'Bệnh lý noi-than mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-17', N'Khám và tư vấn chuyên sâu noi-than-kinh');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-17', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-17', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-17', N'1999', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-17', N'2004', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-17', N'1999 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa An Khang');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-17', N'2021', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-18')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-18', N'bs--cki-ph-m-th--linh-18', N'BS. CKI', N'Phạm Thị Linh', N'NU', N'https://images.unsplash.com/photo-1625134673337-519d4d10b313?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 26, N'Phó Trưởng Khoa Khám', N'Bệnh viện Đa khoa Quốc tế Minh Tâm', N'bv-minh-tam', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Phạm Thị Linh tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 26 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 450000, 320000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.8, 135, 1, 1, 1, 1, N'ACTIVE', 750);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-18' AND [SpecialtyId] = N'noi-tiet')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-18', N'noi-tiet');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-18' AND [SpecialtyId] = N'phuc-hoi-chuc-nang')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-18', N'phuc-hoi-chuc-nang');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-18', N'Bệnh lý noi-tiet mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-18', N'Khám và tư vấn chuyên sâu phuc-hoi-chuc-nang');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-18', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-18', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-18', N'1998', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-18', N'2003', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-18', N'1998 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Quốc tế Minh Tâm');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-18', N'2022', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-19')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-19', N'ths--bs-ho-ng-kim-th-nh-19', N'ThS. BS', N'Hoàng Kim Thành', N'NAM', N'https://images.unsplash.com/photo-1758691463582-11aea602cd4a?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 27, N'Bác sĩ Chuyên khoa Cấp cao', N'Bệnh viện Phụ sản - Nhi Hạnh Phúc', N'bv-hanh-phuc', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Hoàng Kim Thành tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 27 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 500000, 350000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.9, 140, 1, 1, 1, 0, N'ACTIVE', 775);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-19' AND [SpecialtyId] = N'tam-than')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-19', N'tam-than');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-19' AND [SpecialtyId] = N'vo-sinh-hiem-muon')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-19', N'vo-sinh-hiem-muon');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-19', N'Bệnh lý tam-than mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-19', N'Khám và tư vấn chuyên sâu vo-sinh-hiem-muon');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-19', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-19', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-19', N'1997', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-19', N'2002', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-19', N'1997 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Phụ sản - Nhi Hạnh Phúc');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-19', N'2023', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-20')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-20', N'bs--ckii-hu-nh-th--h--20', N'BS. CKII', N'Huỳnh Thị Hà', N'NU', N'https://images.unsplash.com/photo-1625134673337-519d4d10b313?auto=format&fit=crop&crop=faces&w=400&h=400&q=75', 28, N'Trưởng Đơn vị Thăm khám', N'Bệnh viện Đa khoa Phương Nam', N'bv-phuong-nam', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Huỳnh Thị Hà tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 28 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 550000, 390000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.6, 145, 1, 1, 1, 0, N'ACTIVE', 800);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-20' AND [SpecialtyId] = N'ho-hap')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-20', N'ho-hap');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-20' AND [SpecialtyId] = N'y-hoc-co-truyen')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-20', N'y-hoc-co-truyen');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-20', N'Bệnh lý ho-hap mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-20', N'Khám và tư vấn chuyên sâu y-hoc-co-truyen');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-20', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-20', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-20', N'1996', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-20', N'2001', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-20', N'1996 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Phương Nam');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-20', N'2020', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-21')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-21', N'ts--bs-phan-th--h-i-21', N'TS. BS', N'Phan Thị Hải', N'NAM', N'https://randomuser.me/api/portraits/men/9.jpg', 29, N'Phó Trưởng Khoa Khám', N'Bệnh viện Đa khoa Bách Khoa Quốc tế', N'bv-bach-khoa', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Phan Thị Hải tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 29 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 250000, 180000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.7, 150, 1, 0, 1, 1, N'ACTIVE', 825);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-21' AND [SpecialtyId] = N'xet-nghiem')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-21', N'xet-nghiem');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-21' AND [SpecialtyId] = N'nhan-khoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-21', N'nhan-khoa');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-21', N'Bệnh lý xet-nghiem mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-21', N'Khám và tư vấn chuyên sâu nhan-khoa');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-21', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-21', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-21', N'1995', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-21', N'2000', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-21', N'1995 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Bách Khoa Quốc tế');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-21', N'2021', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-22')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-22', N'bs-v--th--mai-22', N'BS', N'Vũ Thị Mai', N'NU', N'https://randomuser.me/api/portraits/women/9.jpg', 8, N'Bác sĩ Chuyên khoa Cấp cao', N'Bệnh viện Đa khoa Quốc tế Vạn Hạnh Đà Nẵng', N'bv-van-hanh-dn', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Vũ Thị Mai tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 8 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 300000, 210000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.8, 155, 1, 0, 1, 0, N'ACTIVE', 850);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-22' AND [SpecialtyId] = N'huyet-hoc')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-22', N'huyet-hoc');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-22' AND [SpecialtyId] = N'nam-khoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-22', N'nam-khoa');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-22', N'Bệnh lý huyet-hoc mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-22', N'Khám và tư vấn chuyên sâu nam-khoa');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-22', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-22', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-22', N'2016', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-22', N'2021', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-22', N'2016 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Quốc tế Vạn Hạnh Đà Nẵng');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-22', N'2022', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-23')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-23', N'pgs--ts--bs-v--thanh-t-ng-23', N'PGS. TS. BS', N'Võ Thanh Tùng', N'NAM', N'https://randomuser.me/api/portraits/men/10.jpg', 9, N'Bác sĩ Chuyên khoa Cấp cao', N'Bệnh viện Đa khoa Tuệ Tĩnh Tây Nguyên', N'bv-tue-tinh-tn', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Võ Thanh Tùng tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 9 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 350000, 240000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.9, 160, 1, 0, 1, 0, N'ACTIVE', 875);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-23' AND [SpecialtyId] = N'tam-ly')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-23', N'tam-ly');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-23' AND [SpecialtyId] = N'ngoai-tiet-nieu')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-23', N'ngoai-tiet-nieu');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-23', N'Bệnh lý tam-ly mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-23', N'Khám và tư vấn chuyên sâu ngoai-tiet-nieu');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-23', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-23', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-23', N'2015', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-23', N'2020', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-23', N'2015 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Tuệ Tĩnh Tây Nguyên');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-23', N'2023', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-24')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-24', N'bs--cki---ng-th--y-n-24', N'BS. CKI', N'Đặng Thị Yến', N'NU', N'https://randomuser.me/api/portraits/women/10.jpg', 10, N'Trưởng Đơn vị Thăm khám', N'Phòng khám Đa khoa Phúc An', N'pk-phuc-an', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Đặng Thị Yến tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 10 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 400000, 280000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.6, 165, 1, 0, 1, 1, N'ACTIVE', 900);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-24' AND [SpecialtyId] = N'noi-than-kinh')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-24', N'noi-than-kinh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-24' AND [SpecialtyId] = N'chan-doan-hinh-anh')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-24', N'chan-doan-hinh-anh');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-24', N'Bệnh lý noi-than-kinh mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-24', N'Khám và tư vấn chuyên sâu chan-doan-hinh-anh');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-24', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-24', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-24', N'2014', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-24', N'2019', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-24', N'2014 - Nay', N'Bác sĩ điều trị', N'Phòng khám Đa khoa Phúc An');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-24', N'2020', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-25')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-25', N'ths--bs-b-i-ng-c-c--ng-25', N'ThS. BS', N'Bùi Ngọc Cường', N'NAM', N'https://randomuser.me/api/portraits/men/11.jpg', 11, N'Bác sĩ Chuyên khoa Cấp cao', N'Phòng khám Đa khoa Ánh Dương Sài Gòn', N'pk-anh-duong', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Bùi Ngọc Cường tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 11 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 450000, 320000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.7, 170, 1, 0, 1, 0, N'ACTIVE', 925);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-25' AND [SpecialtyId] = N'phuc-hoi-chuc-nang')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-25', N'phuc-hoi-chuc-nang');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-25' AND [SpecialtyId] = N'noi-tong-quat')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-25', N'noi-tong-quat');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-25', N'Bệnh lý phuc-hoi-chuc-nang mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-25', N'Khám và tư vấn chuyên sâu noi-tong-quat');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-25', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-25', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-25', N'2013', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-25', N'2018', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-25', N'2013 - Nay', N'Bác sĩ điều trị', N'Phòng khám Đa khoa Ánh Dương Sài Gòn');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-25', N'2021', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-26')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-26', N'bs--ckii----th--nga-26', N'BS. CKII', N'Đỗ Thị Nga', N'NU', N'https://randomuser.me/api/portraits/women/11.jpg', 12, N'Bác sĩ Chuyên khoa Cấp cao', N'Phòng khám Quốc tế Hy Vọng', N'pk-hy-vong', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Đỗ Thị Nga tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 12 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 500000, 350000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.8, 175, 1, 0, 1, 0, N'ACTIVE', 950);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-26' AND [SpecialtyId] = N'vo-sinh-hiem-muon')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-26', N'vo-sinh-hiem-muon');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-26' AND [SpecialtyId] = N'dinh-duong')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-26', N'dinh-duong');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-26', N'Bệnh lý vo-sinh-hiem-muon mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-26', N'Khám và tư vấn chuyên sâu dinh-duong');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-26', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-26', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-26', N'2012', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-26', N'2017', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-26', N'2012 - Nay', N'Bác sĩ điều trị', N'Phòng khám Quốc tế Hy Vọng');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-26', N'2022', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-27')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-27', N'ts--bs-h--minh-l-c-27', N'TS. BS', N'Hồ Minh Lộc', N'NAM', N'https://randomuser.me/api/portraits/men/12.jpg', 13, N'Phó Trưởng Khoa Khám', N'Phòng khám Chuyên khoa Da liễu Sài Gòn', N'pk-da-lieu-saigon', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Hồ Minh Lộc tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 13 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 550000, 390000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.9, 180, 1, 0, 1, 1, N'ACTIVE', 975);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-27' AND [SpecialtyId] = N'y-hoc-co-truyen')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-27', N'y-hoc-co-truyen');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-27' AND [SpecialtyId] = N'ngoai-long-nguc-mach-mau')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-27', N'ngoai-long-nguc-mach-mau');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-27', N'Bệnh lý y-hoc-co-truyen mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-27', N'Khám và tư vấn chuyên sâu ngoai-long-nguc-mach-mau');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-27', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-27', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-27', N'2011', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-27', N'2016', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-27', N'2011 - Nay', N'Bác sĩ điều trị', N'Phòng khám Chuyên khoa Da liễu Sài Gòn');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-27', N'2023', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-28')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-28', N'bs-ng--th--chi-28', N'BS', N'Ngô Thị Chi', N'NU', N'https://randomuser.me/api/portraits/women/12.jpg', 14, N'Trưởng Đơn vị Thăm khám', N'Phòng khám Cơ Xương Khớp & Cột Sống Phục Hưng', N'pk-co-xuong-khop-drknee', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Ngô Thị Chi tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 14 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 250000, 180000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.6, 185, 1, 0, 1, 0, N'ACTIVE', 1000);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-28' AND [SpecialtyId] = N'nhan-khoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-28', N'nhan-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-28' AND [SpecialtyId] = N'phau-thuat-tao-hinh')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-28', N'phau-thuat-tao-hinh');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-28', N'Bệnh lý nhan-khoa mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-28', N'Khám và tư vấn chuyên sâu phau-thuat-tao-hinh');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-28', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-28', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-28', N'2010', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-28', N'2015', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-28', N'2010 - Nay', N'Bác sĩ điều trị', N'Phòng khám Cơ Xương Khớp & Cột Sống Phục Hưng');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-28', N'2020', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-29')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-29', N'pgs--ts--bs-d--ng-kim-nam-29', N'PGS. TS. BS', N'Dương Kim Nam', N'NAM', N'https://randomuser.me/api/portraits/men/13.jpg', 15, N'Bác sĩ Chuyên khoa Cấp cao', N'Phòng khám Nhi khoa Mặt Trời Nhỏ', N'pk-mat-troi-nho', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Dương Kim Nam tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 15 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 300000, 210000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.7, 190, 1, 0, 1, 0, N'ACTIVE', 1025);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-29' AND [SpecialtyId] = N'nam-khoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-29', N'nam-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-29' AND [SpecialtyId] = N'nhi-khoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-29', N'nhi-khoa');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-29', N'Bệnh lý nam-khoa mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-29', N'Khám và tư vấn chuyên sâu nhi-khoa');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-29', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-29', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-29', N'2009', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-29', N'2014', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-29', N'2009 - Nay', N'Bác sĩ điều trị', N'Phòng khám Nhi khoa Mặt Trời Nhỏ');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-29', N'2021', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-30')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-30', N'bs--cki-nguy-n-th--oanh-30', N'BS. CKI', N'Nguyễn Thị Oanh', N'NU', N'https://randomuser.me/api/portraits/women/13.jpg', 16, N'Phó Trưởng Khoa Khám', N'Bệnh viện Mắt Sài Gòn Quang Minh', N'pk-mat-quang-minh', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Nguyễn Thị Oanh tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 16 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 350000, 240000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.8, 195, 1, 0, 1, 1, N'ACTIVE', 1050);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-30' AND [SpecialtyId] = N'ngoai-tiet-nieu')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-30', N'ngoai-tiet-nieu');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-30' AND [SpecialtyId] = N'san-phu-khoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-30', N'san-phu-khoa');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-30', N'Bệnh lý ngoai-tiet-nieu mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-30', N'Khám và tư vấn chuyên sâu san-phu-khoa');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-30', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-30', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-30', N'2008', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-30', N'2013', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-30', N'2008 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Mắt Sài Gòn Quang Minh');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-30', N'2022', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-31')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-31', N'ths--bs-tr-n-th--b-ch-31', N'ThS. BS', N'Trần Thị Bách', N'NAM', N'https://randomuser.me/api/portraits/men/14.jpg', 17, N'Bác sĩ Chuyên khoa Cấp cao', N'Phòng khám Nha khoa Nụ Cười Xanh', N'pk-nha-khoa-nu-cuoi-xanh', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Trần Thị Bách tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 17 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 400000, 280000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.9, 200, 1, 0, 1, 0, N'ACTIVE', 1075);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-31' AND [SpecialtyId] = N'chan-doan-hinh-anh')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-31', N'chan-doan-hinh-anh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-31' AND [SpecialtyId] = N'da-lieu')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-31', N'da-lieu');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-31', N'Bệnh lý chan-doan-hinh-anh mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-31', N'Khám và tư vấn chuyên sâu da-lieu');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-31', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-31', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-31', N'2007', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-31', N'2012', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-31', N'2007 - Nay', N'Bác sĩ điều trị', N'Phòng khám Nha khoa Nụ Cười Xanh');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-31', N'2023', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-32')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-32', N'bs--ckii-l--th--lan-32', N'BS. CKII', N'Lê Thị Lan', N'NU', N'https://randomuser.me/api/portraits/women/14.jpg', 18, N'Trưởng Đơn vị Thăm khám', N'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn', N'bv-medicare-saigon', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Lê Thị Lan tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 18 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 450000, 320000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.6, 205, 1, 0, 1, 0, N'ACTIVE', 1100);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-32' AND [SpecialtyId] = N'noi-tong-quat')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-32', N'noi-tong-quat');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-32' AND [SpecialtyId] = N'tieu-hoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-32', N'tieu-hoa');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-32', N'Bệnh lý noi-tong-quat mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-32', N'Khám và tư vấn chuyên sâu tieu-hoa');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-32', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-32', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-32', N'2006', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-32', N'2011', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-32', N'2006 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-32', N'2020', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-33')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-33', N'ts--bs-ph-m-thanh-d-ng-33', N'TS. BS', N'Phạm Thanh Dũng', N'NAM', N'https://randomuser.me/api/portraits/men/15.jpg', 19, N'Phó Trưởng Khoa Khám', N'Bệnh viện Đa khoa An Khang', N'bv-an-khang', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Phạm Thanh Dũng tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 19 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 500000, 350000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.7, 210, 1, 0, 1, 1, N'ACTIVE', 1125);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-33' AND [SpecialtyId] = N'dinh-duong')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-33', N'dinh-duong');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-33' AND [SpecialtyId] = N'co-xuong-khop')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-33', N'co-xuong-khop');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-33', N'Bệnh lý dinh-duong mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-33', N'Khám và tư vấn chuyên sâu co-xuong-khop');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-33', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-33', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-33', N'2005', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-33', N'2010', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-33', N'2005 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa An Khang');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-33', N'2021', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-34')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-34', N'bs-ho-ng-th--linh-34', N'BS', N'Hoàng Thị Linh', N'NU', N'https://randomuser.me/api/portraits/women/15.jpg', 20, N'Bác sĩ Chuyên khoa Cấp cao', N'Bệnh viện Đa khoa Quốc tế Minh Tâm', N'bv-minh-tam', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Hoàng Thị Linh tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 20 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 550000, 390000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.8, 215, 1, 0, 1, 0, N'ACTIVE', 1150);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-34' AND [SpecialtyId] = N'ngoai-long-nguc-mach-mau')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-34', N'ngoai-long-nguc-mach-mau');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-34' AND [SpecialtyId] = N'di-ung-mien-dich')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-34', N'di-ung-mien-dich');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-34', N'Bệnh lý ngoai-long-nguc-mach-mau mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-34', N'Khám và tư vấn chuyên sâu di-ung-mien-dich');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-34', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-34', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-34', N'2004', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-34', N'2009', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-34', N'2004 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Quốc tế Minh Tâm');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-34', N'2022', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-35')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-35', N'pgs--ts--bs-hu-nh-ng-c-th-nh-35', N'PGS. TS. BS', N'Huỳnh Ngọc Thành', N'NAM', N'https://randomuser.me/api/portraits/men/16.jpg', 21, N'Bác sĩ Chuyên khoa Cấp cao', N'Bệnh viện Phụ sản - Nhi Hạnh Phúc', N'bv-hanh-phuc', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Huỳnh Ngọc Thành tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 21 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 250000, 180000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.9, 220, 1, 0, 1, 0, N'ACTIVE', 1175);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-35' AND [SpecialtyId] = N'phau-thuat-tao-hinh')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-35', N'phau-thuat-tao-hinh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-35' AND [SpecialtyId] = N'gay-me-hoi-suc')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-35', N'gay-me-hoi-suc');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-35', N'Bệnh lý phau-thuat-tao-hinh mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-35', N'Khám và tư vấn chuyên sâu gay-me-hoi-suc');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-35', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-35', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-35', N'2003', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-35', N'2008', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-35', N'2003 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Phụ sản - Nhi Hạnh Phúc');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-35', N'2023', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-36')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-36', N'bs--cki-phan-th--h--36', N'BS. CKI', N'Phan Thị Hà', N'NU', N'https://randomuser.me/api/portraits/women/16.jpg', 22, N'Trưởng Đơn vị Thăm khám', N'Bệnh viện Đa khoa Phương Nam', N'bv-phuong-nam', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Phan Thị Hà tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 22 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 300000, 210000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.6, 45, 1, 0, 1, 1, N'ACTIVE', 1200);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-36' AND [SpecialtyId] = N'nhi-khoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-36', N'nhi-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-36' AND [SpecialtyId] = N'tai-mui-hong')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-36', N'tai-mui-hong');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-36', N'Bệnh lý nhi-khoa mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-36', N'Khám và tư vấn chuyên sâu tai-mui-hong');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-36', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-36', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-36', N'2002', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-36', N'2007', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-36', N'2002 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Phương Nam');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-36', N'2020', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-37')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-37', N'ths--bs-v--minh-h-i-37', N'ThS. BS', N'Vũ Minh Hải', N'NAM', N'https://randomuser.me/api/portraits/men/17.jpg', 23, N'Bác sĩ Chuyên khoa Cấp cao', N'Bệnh viện Đa khoa Bách Khoa Quốc tế', N'bv-bach-khoa', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Vũ Minh Hải tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 23 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 350000, 240000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.7, 50, 1, 0, 1, 0, N'ACTIVE', 1225);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-37' AND [SpecialtyId] = N'san-phu-khoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-37', N'san-phu-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-37' AND [SpecialtyId] = N'ung-buou')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-37', N'ung-buou');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-37', N'Bệnh lý san-phu-khoa mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-37', N'Khám và tư vấn chuyên sâu ung-buou');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-37', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-37', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-37', N'2001', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-37', N'2006', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-37', N'2001 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Bách Khoa Quốc tế');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-37', N'2021', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-38')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-38', N'bs--ckii-v--th--mai-38', N'BS. CKII', N'Võ Thị Mai', N'NU', N'https://randomuser.me/api/portraits/women/17.jpg', 24, N'Bác sĩ Chuyên khoa Cấp cao', N'Bệnh viện Đa khoa Quốc tế Vạn Hạnh Đà Nẵng', N'bv-van-hanh-dn', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Võ Thị Mai tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 24 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 400000, 280000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.8, 55, 1, 0, 1, 0, N'ACTIVE', 1250);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-38' AND [SpecialtyId] = N'da-lieu')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-38', N'da-lieu');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-38' AND [SpecialtyId] = N'tim-mach')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-38', N'tim-mach');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-38', N'Bệnh lý da-lieu mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-38', N'Khám và tư vấn chuyên sâu tim-mach');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-38', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-38', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-38', N'2000', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-38', N'2005', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-38', N'2000 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Quốc tế Vạn Hạnh Đà Nẵng');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-38', N'2022', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-39')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-39', N'ts--bs---ng-kim-t-ng-39', N'TS. BS', N'Đặng Kim Tùng', N'NAM', N'https://randomuser.me/api/portraits/men/18.jpg', 25, N'Phó Trưởng Khoa Khám', N'Bệnh viện Đa khoa Tuệ Tĩnh Tây Nguyên', N'bv-tue-tinh-tn', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Đặng Kim Tùng tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 25 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 450000, 320000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.9, 60, 1, 0, 1, 1, N'ACTIVE', 1275);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-39' AND [SpecialtyId] = N'tieu-hoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-39', N'tieu-hoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-39' AND [SpecialtyId] = N'lao-khoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-39', N'lao-khoa');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-39', N'Bệnh lý tieu-hoa mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-39', N'Khám và tư vấn chuyên sâu lao-khoa');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-39', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-39', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-39', N'1999', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-39', N'2004', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-39', N'1999 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Tuệ Tĩnh Tây Nguyên');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-39', N'2023', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-40')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-40', N'bs-b-i-th--y-n-40', N'BS', N'Bùi Thị Yến', N'NU', N'https://randomuser.me/api/portraits/women/18.jpg', 26, N'Trưởng Đơn vị Thăm khám', N'Phòng khám Đa khoa Phúc An', N'pk-phuc-an', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Bùi Thị Yến tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 26 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 500000, 350000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.6, 65, 1, 0, 1, 0, N'ACTIVE', 1300);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-40' AND [SpecialtyId] = N'co-xuong-khop')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-40', N'co-xuong-khop');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-40' AND [SpecialtyId] = N'chan-thuong-chinh-hinh')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-40', N'chan-thuong-chinh-hinh');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-40', N'Bệnh lý co-xuong-khop mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-40', N'Khám và tư vấn chuyên sâu chan-thuong-chinh-hinh');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-40', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-40', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-40', N'1998', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-40', N'2003', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-40', N'1998 - Nay', N'Bác sĩ điều trị', N'Phòng khám Đa khoa Phúc An');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-40', N'2020', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-41')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-41', N'pgs--ts--bs----th--c--ng-41', N'PGS. TS. BS', N'Đỗ Thị Cường', N'NAM', N'https://randomuser.me/api/portraits/men/19.jpg', 27, N'Bác sĩ Chuyên khoa Cấp cao', N'Phòng khám Đa khoa Ánh Dương Sài Gòn', N'pk-anh-duong', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Đỗ Thị Cường tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 27 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 550000, 390000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.7, 70, 1, 0, 1, 0, N'ACTIVE', 1325);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-41' AND [SpecialtyId] = N'di-ung-mien-dich')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-41', N'di-ung-mien-dich');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-41' AND [SpecialtyId] = N'hoi-suc-cap-cuu')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-41', N'hoi-suc-cap-cuu');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-41', N'Bệnh lý di-ung-mien-dich mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-41', N'Khám và tư vấn chuyên sâu hoi-suc-cap-cuu');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-41', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-41', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-41', N'1997', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-41', N'2002', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-41', N'1997 - Nay', N'Bác sĩ điều trị', N'Phòng khám Đa khoa Ánh Dương Sài Gòn');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-41', N'2021', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-42')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-42', N'bs--cki-h--th--nga-42', N'BS. CKI', N'Hồ Thị Nga', N'NU', N'https://randomuser.me/api/portraits/women/19.jpg', 28, N'Phó Trưởng Khoa Khám', N'Phòng khám Quốc tế Hy Vọng', N'pk-hy-vong', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Hồ Thị Nga tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 28 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 250000, 180000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.8, 75, 1, 0, 1, 1, N'ACTIVE', 1350);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-42' AND [SpecialtyId] = N'gay-me-hoi-suc')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-42', N'gay-me-hoi-suc');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-42' AND [SpecialtyId] = N'ngoai-tong-quat')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-42', N'ngoai-tong-quat');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-42', N'Bệnh lý gay-me-hoi-suc mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-42', N'Khám và tư vấn chuyên sâu ngoai-tong-quat');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-42', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-42', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-42', N'1996', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-42', N'2001', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-42', N'1996 - Nay', N'Bác sĩ điều trị', N'Phòng khám Quốc tế Hy Vọng');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-42', N'2022', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-43')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-43', N'ths--bs-ng--thanh-l-c-43', N'ThS. BS', N'Ngô Thanh Lộc', N'NAM', N'https://randomuser.me/api/portraits/men/20.jpg', 29, N'Bác sĩ Chuyên khoa Cấp cao', N'Phòng khám Chuyên khoa Da liễu Sài Gòn', N'pk-da-lieu-saigon', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Ngô Thanh Lộc tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 29 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 300000, 210000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.9, 80, 1, 0, 1, 0, N'ACTIVE', 1375);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-43' AND [SpecialtyId] = N'tai-mui-hong')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-43', N'tai-mui-hong');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-43' AND [SpecialtyId] = N'y-hoc-du-phong')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-43', N'y-hoc-du-phong');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-43', N'Bệnh lý tai-mui-hong mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-43', N'Khám và tư vấn chuyên sâu y-hoc-du-phong');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-43', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-43', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-43', N'1995', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-43', N'2000', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-43', N'1995 - Nay', N'Bác sĩ điều trị', N'Phòng khám Chuyên khoa Da liễu Sài Gòn');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-43', N'2023', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-44')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-44', N'bs--ckii-d--ng-th--chi-44', N'BS. CKII', N'Dương Thị Chi', N'NU', N'https://randomuser.me/api/portraits/women/20.jpg', 8, N'Trưởng Đơn vị Thăm khám', N'Phòng khám Cơ Xương Khớp & Cột Sống Phục Hưng', N'pk-co-xuong-khop-drknee', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Dương Thị Chi tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 8 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 350000, 240000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.6, 85, 1, 0, 1, 0, N'ACTIVE', 1400);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-44' AND [SpecialtyId] = N'ung-buou')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-44', N'ung-buou');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-44' AND [SpecialtyId] = N'rang-ham-mat')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-44', N'rang-ham-mat');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-44', N'Bệnh lý ung-buou mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-44', N'Khám và tư vấn chuyên sâu rang-ham-mat');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-44', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-44', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-44', N'2016', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-44', N'2021', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-44', N'2016 - Nay', N'Bác sĩ điều trị', N'Phòng khám Cơ Xương Khớp & Cột Sống Phục Hưng');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-44', N'2020', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-45')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-45', N'ts--bs-nguy-n-ng-c-nam-45', N'TS. BS', N'Nguyễn Ngọc Nam', N'NAM', N'https://randomuser.me/api/portraits/men/21.jpg', 9, N'Phó Trưởng Khoa Khám', N'Phòng khám Nhi khoa Mặt Trời Nhỏ', N'pk-mat-troi-nho', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Nguyễn Ngọc Nam tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 9 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 400000, 280000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.7, 90, 1, 0, 1, 1, N'ACTIVE', 1425);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-45' AND [SpecialtyId] = N'tim-mach')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-45', N'tim-mach');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-45' AND [SpecialtyId] = N'truyen-nhiem')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-45', N'truyen-nhiem');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-45', N'Bệnh lý tim-mach mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-45', N'Khám và tư vấn chuyên sâu truyen-nhiem');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-45', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-45', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-45', N'2015', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-45', N'2020', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-45', N'2015 - Nay', N'Bác sĩ điều trị', N'Phòng khám Nhi khoa Mặt Trời Nhỏ');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-45', N'2021', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-46')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-46', N'bs-tr-n-th--oanh-46', N'BS', N'Trần Thị Oanh', N'NU', N'https://randomuser.me/api/portraits/women/21.jpg', 10, N'Bác sĩ Chuyên khoa Cấp cao', N'Bệnh viện Mắt Sài Gòn Quang Minh', N'pk-mat-quang-minh', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Trần Thị Oanh tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 10 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 450000, 320000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.8, 95, 1, 0, 1, 0, N'ACTIVE', 1450);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-46' AND [SpecialtyId] = N'lao-khoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-46', N'lao-khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-46' AND [SpecialtyId] = N'noi-than')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-46', N'noi-than');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-46', N'Bệnh lý lao-khoa mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-46', N'Khám và tư vấn chuyên sâu noi-than');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-46', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-46', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-46', N'2014', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-46', N'2019', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-46', N'2014 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Mắt Sài Gòn Quang Minh');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-46', N'2022', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-47')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-47', N'pgs--ts--bs-l--minh-b-ch-47', N'PGS. TS. BS', N'Lê Minh Bách', N'NAM', N'https://randomuser.me/api/portraits/men/22.jpg', 11, N'Bác sĩ Chuyên khoa Cấp cao', N'Phòng khám Nha khoa Nụ Cười Xanh', N'pk-nha-khoa-nu-cuoi-xanh', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Lê Minh Bách tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 11 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 500000, 350000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.9, 100, 1, 0, 1, 0, N'ACTIVE', 1475);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-47' AND [SpecialtyId] = N'chan-thuong-chinh-hinh')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-47', N'chan-thuong-chinh-hinh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-47' AND [SpecialtyId] = N'noi-tiet')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-47', N'noi-tiet');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-47', N'Bệnh lý chan-thuong-chinh-hinh mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-47', N'Khám và tư vấn chuyên sâu noi-tiet');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-47', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-47', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-47', N'2013', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-47', N'2018', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-47', N'2013 - Nay', N'Bác sĩ điều trị', N'Phòng khám Nha khoa Nụ Cười Xanh');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-47', N'2023', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-48')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-48', N'bs--cki-ph-m-th--lan-48', N'BS. CKI', N'Phạm Thị Lan', N'NU', N'https://randomuser.me/api/portraits/women/22.jpg', 12, N'Trưởng Đơn vị Thăm khám', N'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn', N'bv-medicare-saigon', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Phạm Thị Lan tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 12 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 550000, 390000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.6, 105, 1, 0, 1, 1, N'ACTIVE', 1500);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-48' AND [SpecialtyId] = N'hoi-suc-cap-cuu')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-48', N'hoi-suc-cap-cuu');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-48' AND [SpecialtyId] = N'tam-than')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-48', N'tam-than');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-48', N'Bệnh lý hoi-suc-cap-cuu mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-48', N'Khám và tư vấn chuyên sâu tam-than');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-48', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-48', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-48', N'2012', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-48', N'2017', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-48', N'2012 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Quốc tế MediCare Sài Gòn');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-48', N'2020', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-49')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-49', N'ths--bs-ho-ng-kim-d-ng-49', N'ThS. BS', N'Hoàng Kim Dũng', N'NAM', N'https://randomuser.me/api/portraits/men/23.jpg', 13, N'Bác sĩ Chuyên khoa Cấp cao', N'Bệnh viện Đa khoa An Khang', N'bv-an-khang', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Hoàng Kim Dũng tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 13 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 250000, 180000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.7, 110, 1, 0, 1, 0, N'ACTIVE', 1525);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-49' AND [SpecialtyId] = N'ngoai-tong-quat')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-49', N'ngoai-tong-quat');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-49' AND [SpecialtyId] = N'ho-hap')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-49', N'ho-hap');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-49', N'Bệnh lý ngoai-tong-quat mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-49', N'Khám và tư vấn chuyên sâu ho-hap');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-49', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-49', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-49', N'2011', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-49', N'2016', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-49', N'2011 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa An Khang');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-49', N'2021', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-50')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-50', N'bs--ckii-hu-nh-th--linh-50', N'BS. CKII', N'Huỳnh Thị Linh', N'NU', N'https://randomuser.me/api/portraits/women/23.jpg', 14, N'Bác sĩ Chuyên khoa Cấp cao', N'Bệnh viện Đa khoa Quốc tế Minh Tâm', N'bv-minh-tam', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Huỳnh Thị Linh tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 14 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 300000, 210000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.8, 115, 1, 0, 1, 0, N'ACTIVE', 1550);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-50' AND [SpecialtyId] = N'y-hoc-du-phong')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-50', N'y-hoc-du-phong');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-50' AND [SpecialtyId] = N'xet-nghiem')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-50', N'xet-nghiem');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-50', N'Bệnh lý y-hoc-du-phong mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-50', N'Khám và tư vấn chuyên sâu xet-nghiem');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-50', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-50', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-50', N'2010', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-50', N'2015', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-50', N'2010 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Quốc tế Minh Tâm');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-50', N'2022', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-51')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-51', N'ts--bs-phan-th--th-nh-51', N'TS. BS', N'Phan Thị Thành', N'NAM', N'https://randomuser.me/api/portraits/men/24.jpg', 15, N'Phó Trưởng Khoa Khám', N'Bệnh viện Phụ sản - Nhi Hạnh Phúc', N'bv-hanh-phuc', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Phan Thị Thành tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 15 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 350000, 240000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.9, 120, 1, 0, 1, 1, N'ACTIVE', 1575);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-51' AND [SpecialtyId] = N'rang-ham-mat')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-51', N'rang-ham-mat');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-51' AND [SpecialtyId] = N'huyet-hoc')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-51', N'huyet-hoc');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-51', N'Bệnh lý rang-ham-mat mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-51', N'Khám và tư vấn chuyên sâu huyet-hoc');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-51', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-51', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-51', N'2009', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-51', N'2014', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-51', N'2009 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Phụ sản - Nhi Hạnh Phúc');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-51', N'2023', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-52')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-52', N'bs-v--th--h--52', N'BS', N'Vũ Thị Hà', N'NU', N'https://randomuser.me/api/portraits/women/24.jpg', 16, N'Trưởng Đơn vị Thăm khám', N'Bệnh viện Đa khoa Phương Nam', N'bv-phuong-nam', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Vũ Thị Hà tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 16 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 400000, 280000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.6, 125, 1, 0, 1, 0, N'ACTIVE', 1600);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-52' AND [SpecialtyId] = N'truyen-nhiem')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-52', N'truyen-nhiem');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-52' AND [SpecialtyId] = N'tam-ly')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-52', N'tam-ly');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-52', N'Bệnh lý truyen-nhiem mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-52', N'Khám và tư vấn chuyên sâu tam-ly');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-52', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-52', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-52', N'2008', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-52', N'2013', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-52', N'2008 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Phương Nam');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-52', N'2020', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-53')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-53', N'pgs--ts--bs-v--thanh-h-i-53', N'PGS. TS. BS', N'Võ Thanh Hải', N'NAM', N'https://randomuser.me/api/portraits/men/25.jpg', 17, N'Bác sĩ Chuyên khoa Cấp cao', N'Bệnh viện Đa khoa Bách Khoa Quốc tế', N'bv-bach-khoa', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Võ Thanh Hải tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 17 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 450000, 320000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.7, 130, 1, 0, 1, 0, N'ACTIVE', 1625);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-53' AND [SpecialtyId] = N'noi-than')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-53', N'noi-than');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-53' AND [SpecialtyId] = N'noi-than-kinh')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-53', N'noi-than-kinh');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-53', N'Bệnh lý noi-than mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-53', N'Khám và tư vấn chuyên sâu noi-than-kinh');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-53', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-53', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-53', N'2007', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-53', N'2012', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-53', N'2007 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Bách Khoa Quốc tế');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-53', N'2021', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-54')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-54', N'bs--cki---ng-th--mai-54', N'BS. CKI', N'Đặng Thị Mai', N'NU', N'https://randomuser.me/api/portraits/women/25.jpg', 18, N'Phó Trưởng Khoa Khám', N'Bệnh viện Đa khoa Quốc tế Vạn Hạnh Đà Nẵng', N'bv-van-hanh-dn', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Đặng Thị Mai tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 18 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 500000, 350000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.8, 135, 1, 0, 1, 1, N'ACTIVE', 1650);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-54' AND [SpecialtyId] = N'noi-tiet')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-54', N'noi-tiet');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-54' AND [SpecialtyId] = N'phuc-hoi-chuc-nang')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-54', N'phuc-hoi-chuc-nang');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-54', N'Bệnh lý noi-tiet mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-54', N'Khám và tư vấn chuyên sâu phuc-hoi-chuc-nang');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-54', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-54', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-54', N'2006', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-54', N'2011', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-54', N'2006 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Quốc tế Vạn Hạnh Đà Nẵng');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-54', N'2022', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-55')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-55', N'ths--bs-b-i-ng-c-t-ng-55', N'ThS. BS', N'Bùi Ngọc Tùng', N'NAM', N'https://randomuser.me/api/portraits/men/26.jpg', 19, N'Bác sĩ Chuyên khoa Cấp cao', N'Bệnh viện Đa khoa Tuệ Tĩnh Tây Nguyên', N'bv-tue-tinh-tn', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Bùi Ngọc Tùng tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 19 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 550000, 390000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.9, 140, 1, 0, 1, 0, N'ACTIVE', 1675);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-55' AND [SpecialtyId] = N'tam-than')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-55', N'tam-than');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-55' AND [SpecialtyId] = N'vo-sinh-hiem-muon')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-55', N'vo-sinh-hiem-muon');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-55', N'Bệnh lý tam-than mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-55', N'Khám và tư vấn chuyên sâu vo-sinh-hiem-muon');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-55', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-55', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-55', N'2005', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-55', N'2010', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-55', N'2005 - Nay', N'Bác sĩ điều trị', N'Bệnh viện Đa khoa Tuệ Tĩnh Tây Nguyên');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-55', N'2023', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-56')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-56', N'bs--ckii----th--y-n-56', N'BS. CKII', N'Đỗ Thị Yến', N'NU', N'https://randomuser.me/api/portraits/women/26.jpg', 20, N'Trưởng Đơn vị Thăm khám', N'Phòng khám Đa khoa Phúc An', N'pk-phuc-an', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Đỗ Thị Yến tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 20 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 250000, 180000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.6, 145, 1, 0, 1, 0, N'ACTIVE', 1700);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-56' AND [SpecialtyId] = N'ho-hap')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-56', N'ho-hap');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-56' AND [SpecialtyId] = N'y-hoc-co-truyen')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-56', N'y-hoc-co-truyen');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-56', N'Bệnh lý ho-hap mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-56', N'Khám và tư vấn chuyên sâu y-hoc-co-truyen');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-56', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-56', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-56', N'2004', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-56', N'2009', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-56', N'2004 - Nay', N'Bác sĩ điều trị', N'Phòng khám Đa khoa Phúc An');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-56', N'2020', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-57')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-57', N'ts--bs-h--minh-c--ng-57', N'TS. BS', N'Hồ Minh Cường', N'NAM', N'https://randomuser.me/api/portraits/men/27.jpg', 21, N'Phó Trưởng Khoa Khám', N'Phòng khám Đa khoa Ánh Dương Sài Gòn', N'pk-anh-duong', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Hồ Minh Cường tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 21 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 300000, 210000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.7, 150, 1, 0, 1, 1, N'ACTIVE', 1725);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-57' AND [SpecialtyId] = N'xet-nghiem')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-57', N'xet-nghiem');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-57' AND [SpecialtyId] = N'nhan-khoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-57', N'nhan-khoa');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-57', N'Bệnh lý xet-nghiem mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-57', N'Khám và tư vấn chuyên sâu nhan-khoa');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-57', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-57', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-57', N'2003', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-57', N'2008', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-57', N'2003 - Nay', N'Bác sĩ điều trị', N'Phòng khám Đa khoa Ánh Dương Sài Gòn');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-57', N'2021', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-58')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-58', N'bs-ng--th--nga-58', N'BS', N'Ngô Thị Nga', N'NU', N'https://randomuser.me/api/portraits/women/27.jpg', 22, N'Bác sĩ Chuyên khoa Cấp cao', N'Phòng khám Quốc tế Hy Vọng', N'pk-hy-vong', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Ngô Thị Nga tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 22 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 350000, 240000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.8, 155, 1, 0, 1, 0, N'ACTIVE', 1750);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-58' AND [SpecialtyId] = N'huyet-hoc')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-58', N'huyet-hoc');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-58' AND [SpecialtyId] = N'nam-khoa')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-58', N'nam-khoa');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-58', N'Bệnh lý huyet-hoc mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-58', N'Khám và tư vấn chuyên sâu nam-khoa');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-58', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-58', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-58', N'2002', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-58', N'2007', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-58', N'2002 - Nay', N'Bác sĩ điều trị', N'Phòng khám Quốc tế Hy Vọng');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-58', N'2022', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-59')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-59', N'pgs--ts--bs-d--ng-kim-l-c-59', N'PGS. TS. BS', N'Dương Kim Lộc', N'NAM', N'https://randomuser.me/api/portraits/men/28.jpg', 23, N'Bác sĩ Chuyên khoa Cấp cao', N'Phòng khám Chuyên khoa Da liễu Sài Gòn', N'pk-da-lieu-saigon', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Dương Kim Lộc tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 23 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 400000, 280000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.9, 160, 1, 0, 1, 0, N'ACTIVE', 1775);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-59' AND [SpecialtyId] = N'tam-ly')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-59', N'tam-ly');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-59' AND [SpecialtyId] = N'ngoai-tiet-nieu')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-59', N'ngoai-tiet-nieu');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-59', N'Bệnh lý tam-ly mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-59', N'Khám và tư vấn chuyên sâu ngoai-tiet-nieu');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-59', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-59', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-59', N'2001', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-59', N'2006', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-59', N'2001 - Nay', N'Bác sĩ điều trị', N'Phòng khám Chuyên khoa Da liễu Sài Gòn');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-59', N'2023', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = N'bs-dr-60')
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (N'bs-dr-60', N'bs--cki-nguy-n-th--chi-60', N'BS. CKI', N'Nguyễn Thị Chi', N'NU', N'https://randomuser.me/api/portraits/women/28.jpg', 24, N'Trưởng Đơn vị Thăm khám', N'Phòng khám Cơ Xương Khớp & Cột Sống Phục Hưng', N'pk-co-xuong-khop-drknee', N'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM', N'Bác sĩ Nguyễn Thị Chi tốt nghiệp hệ chính quy Đại học Y Dược, có hơn 24 năm kinh nghiệm trong chẩn đoán và điều trị bệnh nhân. Luôn tận tâm, chu đáo và theo dõi sát sao tiến triển bệnh.', 450000, 320000, N'Vui lòng đến trước 10 phút để kiểm tra thông tin và huyết áp trước khi vào phòng khám.', 4.6, 165, 1, 0, 1, 1, N'ACTIVE', 1800);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-60' AND [SpecialtyId] = N'noi-than-kinh')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-60', N'noi-than-kinh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = N'bs-dr-60' AND [SpecialtyId] = N'chan-doan-hinh-anh')
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (N'bs-dr-60', N'chan-doan-hinh-anh');
END
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-60', N'Bệnh lý noi-than-kinh mạn tính');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-60', N'Khám và tư vấn chuyên sâu chan-doan-hinh-anh');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-60', N'Tầm soát triệu chứng lâm sàng thường gặp');
INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (N'bs-dr-60', N'Đánh giá hiệu quả phác đồ dùng thuốc');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-60', N'2000', N'Tốt nghiệp Bác sĩ Y khoa', N'Đại học Y Dược TP.HCM');
INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (N'bs-dr-60', N'2005', N'Hoàn thành chương trình Chuyên khoa', N'Đại học Y Dược');
INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (N'bs-dr-60', N'2000 - Nay', N'Bác sĩ điều trị', N'Phòng khám Cơ Xương Khớp & Cột Sống Phục Hưng');
INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (N'bs-dr-60', N'2020', N'Chiến sĩ thi đua cấp cơ sở ngành Y');

PRINT N'Seeding Patient Profiles...';

IF NOT EXISTS (SELECT 1 FROM [dbo].[PatientProfiles] WHERE [Id] = N'prof-self')
BEGIN
    INSERT INTO [dbo].[PatientProfiles] ([Id], [UserId], [FullName], [Dob], [Gender], [Phone], [IdentityCard], [HealthInsuranceCode], [Province], [District], [Ward], [Street], [Relationship], [WeightKg], [HeightCm])
    VALUES (N'prof-self', N'user-patient-demo', N'Nguyễn Thanh Tùng', N'1988-06-15', N'NAM', N'0912345678', N'079088001234', N'DN4790123456789', N'TP. Hồ Chí Minh', N'Quận 3', N'Phường Võ Thị Sáu', N'124 Điện Biên Phủ', N'BAN_THAN', 68, 172);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[PatientProfiles] WHERE [Id] = N'prof-mom')
BEGIN
    INSERT INTO [dbo].[PatientProfiles] ([Id], [UserId], [FullName], [Dob], [Gender], [Phone], [IdentityCard], [HealthInsuranceCode], [Province], [District], [Ward], [Street], [Relationship], [WeightKg], [HeightCm])
    VALUES (N'prof-mom', N'user-patient-demo', N'Lê Thị Thu Cúc', N'1960-03-20', N'NU', N'0913888999', N'079160005678', N'HT3791600056789', N'TP. Hồ Chí Minh', N'Quận 3', N'Phường Võ Thị Sáu', N'124 Điện Biên Phủ', N'BO_ME', 55, 156);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[PatientProfiles] WHERE [Id] = N'prof-child')
BEGIN
    INSERT INTO [dbo].[PatientProfiles] ([Id], [UserId], [FullName], [Dob], [Gender], [Phone], [IdentityCard], [HealthInsuranceCode], [Province], [District], [Ward], [Street], [Relationship], [WeightKg], [HeightCm])
    VALUES (N'prof-child', N'user-patient-demo', N'Nguyễn Minh Khang (Bé Bon)', N'2021-09-12', N'NAM', N'0912345678', NULL, N'TE1792100099887', N'TP. Hồ Chí Minh', N'Quận 3', N'Phường Võ Thị Sáu', N'124 Điện Biên Phủ', N'CON_CAI', 16.5, 102);
END

PRINT N'Seeding Experts...';

IF NOT EXISTS (SELECT 1 FROM [dbo].[MedicalExperts] WHERE [Id] = N'exp-1')
BEGIN
    INSERT INTO [dbo].[MedicalExperts] ([Id], [Slug], [Name], [Title], [Specialty], [Avatar], [Bio], [Workplace], [PublishedArticlesCount])
    VALUES (N'exp-1', N'pgs-ts-bs-tran-quoc-bao', N'PGS. TS. BS Trần Quốc Bảo', N'Chủ tịch Hội đồng Cố vấn Y khoa MediBook', N'Tim mạch can thiệp & Lão khoa', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=300&auto=format&fit=crop&q=80', N'Nguyên Phó Giám đốc Bệnh viện Chợ Rẫy, Chủ tịch Hội đồng cố vấn y khoa MediBook, hơn 35 năm kinh nghiệm điều trị và đào tạo chuyên sâu.', N'Đại học Y Dược TP.HCM', 42);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[MedicalExperts] WHERE [Id] = N'exp-2')
BEGIN
    INSERT INTO [dbo].[MedicalExperts] ([Id], [Slug], [Name], [Title], [Specialty], [Avatar], [Bio], [Workplace], [PublishedArticlesCount])
    VALUES (N'exp-2', N'ts-bs-le-ngoc-thao', N'TS. BS Lê Ngọc Thảo', N'Cố vấn chuyên môn Hô hấp & Dị ứng', N'Hô hấp & Dị ứng Miễn dịch lâm sàng', N'https://images.unsplash.com/photo-1594824813627-2c57eb54f3d2?w=300&auto=format&fit=crop&q=80', N'Chuyên gia hô hấp nhi, nguyên Trưởng khoa Hô hấp Bệnh viện Nhi Đồng 2, tác giả nhiều sách cẩm nang chăm sóc trẻ.', N'Bệnh viện Nhi Đồng 2', 38);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[MedicalExperts] WHERE [Id] = N'exp-3')
BEGIN
    INSERT INTO [dbo].[MedicalExperts] ([Id], [Slug], [Name], [Title], [Specialty], [Avatar], [Bio], [Workplace], [PublishedArticlesCount])
    VALUES (N'exp-3', N'gs-ts-bs-nguyen-gia-khanh', N'GS. TS. BS Nguyễn Gia Khánh', N'Cố vấn chuyên môn Tiêu hóa', N'Tiêu hóa - Gan mật', N'https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=300&auto=format&fit=crop&q=80', N'Phó Chủ tịch Hội Tiêu hóa Việt Nam, chuyên gia thẩm định các phác đồ nội soi và điều trị vi khuẩn Helicobacter Pylori kháng thuốc.', N'Hội Tiêu hóa Việt Nam', 56);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[MedicalExperts] WHERE [Id] = N'exp-4')
BEGIN
    INSERT INTO [dbo].[MedicalExperts] ([Id], [Slug], [Name], [Title], [Specialty], [Avatar], [Bio], [Workplace], [PublishedArticlesCount])
    VALUES (N'exp-4', N'ts-duoc-si-pham-minh-duc', N'TS. Dược sĩ Phạm Minh Đức', N'Trưởng ban Thẩm định Dược thư & Dược liệu', N'Dược lý & Dược lâm sàng', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=300&auto=format&fit=crop&q=80', N'Tiến sĩ Dược học Đại học Dược Hà Nội, phụ trách thẩm định tương tác thuốc, liều dùng an toàn và các bài viết về dược phẩm.', N'Viện Kiểm nghiệm Thuốc Trung ương', 47);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[MedicalExperts] WHERE [Id] = N'exp-5')
BEGIN
    INSERT INTO [dbo].[MedicalExperts] ([Id], [Slug], [Name], [Title], [Specialty], [Avatar], [Bio], [Workplace], [PublishedArticlesCount])
    VALUES (N'exp-5', N'bs-ckii-doan-thi-kim-oanh', N'BS. CKII Đoàn Thị Kim Oanh', N'Cố vấn chuyên môn Sản phụ khoa', N'Sản phụ khoa & Y học thai nhi', N'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=300&auto=format&fit=crop&q=80', N'Hơn 25 năm gắn bó với Bệnh viện Từ Dũ, chuyên gia tư vấn tiền sản và quản lý sảy thai liên tiếp.', N'Bệnh viện Phụ Sản Từ Dũ', 29);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[MedicalExperts] WHERE [Id] = N'exp-6')
BEGIN
    INSERT INTO [dbo].[MedicalExperts] ([Id], [Slug], [Name], [Title], [Specialty], [Avatar], [Bio], [Workplace], [PublishedArticlesCount])
    VALUES (N'exp-6', N'ts-bs-vo-hoang-tri', N'TS. BS Võ Hoàng Trí', N'Cố vấn chuyên môn Thần kinh & Đột quỵ', N'Nội Thần kinh', N'https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=300&auto=format&fit=crop&q=80', N'Giảng viên Bộ môn Thần kinh Đại học Y Dược, chuyên gia hàng đầu về các phác đồ can thiệp giờ vàng đột quỵ não.', N'Bệnh viện Nhân Dân 115', 34);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[MedicalExperts] WHERE [Id] = N'exp-7')
BEGIN
    INSERT INTO [dbo].[MedicalExperts] ([Id], [Slug], [Name], [Title], [Specialty], [Avatar], [Bio], [Workplace], [PublishedArticlesCount])
    VALUES (N'exp-7', N'ths-bs-nguyen-mai-anh', N'ThS. BS Nguyễn Mai Anh', N'Cố vấn Chuyên khoa Da Liễu Thẩm mỹ', N'Da liễu & Laser thẩm mỹ', N'https://images.unsplash.com/photo-1594824813627-2c57eb54f3d2?w=300&auto=format&fit=crop&q=80', N'Bác sĩ chuyên khoa Da liễu, chuyên sâu về bệnh da miễn dịch, viêm da tiếp xúc và phục hồi hàng rào bảo vệ da.', N'Bệnh viện Da Liễu Trung Ương', 31);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[MedicalExperts] WHERE [Id] = N'exp-8')
BEGIN
    INSERT INTO [dbo].[MedicalExperts] ([Id], [Slug], [Name], [Title], [Specialty], [Avatar], [Bio], [Workplace], [PublishedArticlesCount])
    VALUES (N'exp-8', N'ts-bs-ho-xuan-quang', N'TS. BS Hồ Xuân Quang', N'Cố vấn Cơ Xương Khớp & Y học Thể thao', N'Chấn thương chỉnh hình', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=300&auto=format&fit=crop&q=80', N'Chuyên gia bảo tồn khớp, bác sĩ tư vấn cho các đội tuyển thể thao quốc gia Việt Nam.', N'Bệnh viện Quân Y 175', 27);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[MedicalExperts] WHERE [Id] = N'exp-9')
BEGIN
    INSERT INTO [dbo].[MedicalExperts] ([Id], [Slug], [Name], [Title], [Specialty], [Avatar], [Bio], [Workplace], [PublishedArticlesCount])
    VALUES (N'exp-9', N'bs-ckii-nguyen-thi-thanh-ha', N'BS. CKII Nguyễn Thị Thanh Hà', N'Cố vấn Dinh dưỡng & Chuyển hóa', N'Dinh dưỡng lâm sàng & Tiết chế', N'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=300&auto=format&fit=crop&q=80', N'Nguyên Trưởng khoa Dinh dưỡng Bệnh viện Bạch Mai, tác giả nhiều chế độ ăn mẫu cho bệnh nhân thận, tiểu đường.', N'Viện Dinh dưỡng Quốc gia', 35);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[MedicalExperts] WHERE [Id] = N'exp-10')
BEGIN
    INSERT INTO [dbo].[MedicalExperts] ([Id], [Slug], [Name], [Title], [Specialty], [Avatar], [Bio], [Workplace], [PublishedArticlesCount])
    VALUES (N'exp-10', N'ts-bs-bui-quang-loc', N'TS. BS Bùi Quang Lộc', N'Cố vấn Y tế Dự phòng & Tiêm chủng', N'Dịch tễ học & Vắc xin học', N'https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=300&auto=format&fit=crop&q=80', N'Chuyên gia tư vấn an toàn tiêm chủng và phát triển hệ miễn dịch cộng đồng, cố vấn chương trình Tiêm chủng mở rộng.', N'Viện Pasteur TP.HCM', 40);
END

PRINT N'Seeding Vaccines...';

IF NOT EXISTS (SELECT 1 FROM [dbo].[Vaccines] WHERE [Id] = N'vac-1')
BEGIN
    INSERT INTO [dbo].[Vaccines] ([Id], [Name], [DiseasePrevention], [OriginCountry], [TargetAge], [Price])
    VALUES (N'vac-1', N'Vaxigrip Tetra (Pháp)', N'Phòng 4 chủng cúm mùa nguy hiểm (A/H1N1, A/H3N2, B/Yamagata, B/Victoria)', N'Sanofi Pasteur (Pháp)', N'Trẻ từ 6 tháng tuổi & người lớn mọi lứa tuổi', 350000);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-1' AND [FacilityId] = N'tc-medivac-tan-binh')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-1', N'tc-medivac-tan-binh', 120);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-1' AND [FacilityId] = N'tc-medivac-cau-giay')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-1', N'tc-medivac-cau-giay', 95);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-1' AND [FacilityId] = N'tc-medivac-hai-chau')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-1', N'tc-medivac-hai-chau', 80);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Vaccines] WHERE [Id] = N'vac-2')
BEGIN
    INSERT INTO [dbo].[Vaccines] ([Id], [Name], [DiseasePrevention], [OriginCountry], [TargetAge], [Price])
    VALUES (N'vac-2', N'Gardasil 9 (Mỹ)', N'Phòng ung thư cổ tử cung, âm đạo, hậu môn, mụn cóc sinh dục do 9 tuýp HPV (6, 11, 16, 18, 31, 33, 45, 52, 58)', N'MSD (Mỹ)', N'Nam và nữ từ 9 đến 45 tuổi', 2950000);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-2' AND [FacilityId] = N'tc-medivac-tan-binh')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-2', N'tc-medivac-tan-binh', 210);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-2' AND [FacilityId] = N'tc-medivac-cau-giay')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-2', N'tc-medivac-cau-giay', 180);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-2' AND [FacilityId] = N'tc-medivac-hai-chau')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-2', N'tc-medivac-hai-chau', 140);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Vaccines] WHERE [Id] = N'vac-3')
BEGIN
    INSERT INTO [dbo].[Vaccines] ([Id], [Name], [DiseasePrevention], [OriginCountry], [TargetAge], [Price])
    VALUES (N'vac-3', N'Prevenar 13 (Bỉ)', N'Phòng viêm phổi, viêm màng não, nhiễm trùng huyết và viêm tai giữa do phế cầu khuẩn Streptococcus pneumoniae', N'Pfizer (Bỉ)', N'Trẻ từ 6 tuần tuổi & người lớn suy giảm miễn dịch, người cao tuổi', 1290000);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-3' AND [FacilityId] = N'tc-medivac-tan-binh')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-3', N'tc-medivac-tan-binh', 150);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-3' AND [FacilityId] = N'tc-medivac-cau-giay')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-3', N'tc-medivac-cau-giay', 110);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-3' AND [FacilityId] = N'tc-medivac-hai-chau')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-3', N'tc-medivac-hai-chau', 90);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Vaccines] WHERE [Id] = N'vac-4')
BEGIN
    INSERT INTO [dbo].[Vaccines] ([Id], [Name], [DiseasePrevention], [OriginCountry], [TargetAge], [Price])
    VALUES (N'vac-4', N'Infanrix Hexa 6 trong 1 (Bỉ)', N'Bạch hầu, ho gà, uốn ván, bại liệt, viêm gan B và viêm màng não do Hib', N'GSK (Bỉ)', N'Trẻ từ 2 tháng đến 24 tháng tuổi', 1050000);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-4' AND [FacilityId] = N'tc-medivac-tan-binh')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-4', N'tc-medivac-tan-binh', 85);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-4' AND [FacilityId] = N'tc-medivac-cau-giay')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-4', N'tc-medivac-cau-giay', 90);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-4' AND [FacilityId] = N'tc-medivac-hai-chau')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-4', N'tc-medivac-hai-chau', 60);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Vaccines] WHERE [Id] = N'vac-5')
BEGIN
    INSERT INTO [dbo].[Vaccines] ([Id], [Name], [DiseasePrevention], [OriginCountry], [TargetAge], [Price])
    VALUES (N'vac-5', N'Rotarix (Bỉ)', N'Phòng viêm dạ dày ruột cấp, tiêu chảy cấp do Rotavirus gây ra', N'GSK (Bỉ)', N'Trẻ sơ sinh từ 6 đến 24 tuần tuổi', 820000);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-5' AND [FacilityId] = N'tc-medivac-tan-binh')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-5', N'tc-medivac-tan-binh', 60);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-5' AND [FacilityId] = N'tc-medivac-cau-giay')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-5', N'tc-medivac-cau-giay', 75);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-5' AND [FacilityId] = N'tc-medivac-hai-chau')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-5', N'tc-medivac-hai-chau', 50);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Vaccines] WHERE [Id] = N'vac-6')
BEGIN
    INSERT INTO [dbo].[Vaccines] ([Id], [Name], [DiseasePrevention], [OriginCountry], [TargetAge], [Price])
    VALUES (N'vac-6', N'Engerix B 1ml (Bỉ)', N'Phòng bệnh viêm gan B và các biến chứng xơ gan, ung thư gan', N'GSK (Bỉ)', N'Thanh thiếu niên từ 19 tuổi & người lớn', 240000);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-6' AND [FacilityId] = N'tc-medivac-tan-binh')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-6', N'tc-medivac-tan-binh', 300);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-6' AND [FacilityId] = N'tc-medivac-cau-giay')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-6', N'tc-medivac-cau-giay', 250);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-6' AND [FacilityId] = N'tc-medivac-hai-chau')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-6', N'tc-medivac-hai-chau', 200);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Vaccines] WHERE [Id] = N'vac-7')
BEGIN
    INSERT INTO [dbo].[Vaccines] ([Id], [Name], [DiseasePrevention], [OriginCountry], [TargetAge], [Price])
    VALUES (N'vac-7', N'Meningo BC (Cuba)', N'Phòng bệnh viêm màng não mô cầu nhóm B và C', N'Finlay Institute (Cuba)', N'Trẻ từ 3 tháng tuổi & người lớn đến 45 tuổi', 290000);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-7' AND [FacilityId] = N'tc-medivac-tan-binh')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-7', N'tc-medivac-tan-binh', 140);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-7' AND [FacilityId] = N'tc-medivac-cau-giay')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-7', N'tc-medivac-cau-giay', 100);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-7' AND [FacilityId] = N'tc-medivac-hai-chau')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-7', N'tc-medivac-hai-chau', 75);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Vaccines] WHERE [Id] = N'vac-8')
BEGIN
    INSERT INTO [dbo].[Vaccines] ([Id], [Name], [DiseasePrevention], [OriginCountry], [TargetAge], [Price])
    VALUES (N'vac-8', N'Varilrix (Bỉ)', N'Phòng bệnh thủy đậu (trái rạ) và các biến chứng bội nhiễm da, viêm phổi', N'GSK (Bỉ)', N'Trẻ từ 9 tháng tuổi & người lớn chưa từng mắc', 940000);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-8' AND [FacilityId] = N'tc-medivac-tan-binh')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-8', N'tc-medivac-tan-binh', 110);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-8' AND [FacilityId] = N'tc-medivac-cau-giay')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-8', N'tc-medivac-cau-giay', 95);
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = N'vac-8' AND [FacilityId] = N'tc-medivac-hai-chau')
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (N'vac-8', N'tc-medivac-hai-chau', 70);
END

PRINT N'Seeding Articles...';

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-1')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-1', N'paracetamol-lieu-dung-va-nhung-luu-y-quan-trong', N'Paracetamol: Liều dùng an toàn, tương tác thuốc và cảnh báo ngộ độc gan', N'Hướng dẫn chi tiết cách sử dụng Paracetamol đúng liều lượng cho từng lứa tuổi, các dấu hiệu quá liều cần đi cấp cứu ngay.', N'
### 1. Paracetamol là thuốc gì và cơ chế hoạt động?
Paracetamol (hay acetaminophen) là hoạt chất giảm đau, hạ sốt phổ biến nhất trên thế giới. Thuốc tác động chủ yếu lên trung tâm điều nhiệt ở vùng dưới đồi gây hạ sốt, đồng thời ức chế enzym cyclooxygenase (COX) trong hệ thần kinh trung ương để giảm ngưỡng đau. Khác với nhóm NSAID (ibuprofen, aspirin), Paracetamol không có tác dụng kháng viêm đáng kể và không gây kích ứng dạ dày.

### 2. Liều dùng chuẩn cho người lớn và trẻ em
- **Người lớn**: 500mg - 1000mg/lần, cách nhau từ 4 - 6 giờ. Tuyệt đối không vượt quá **4g (4000mg)** trong vòng 24 giờ. Với người có tiền sử bệnh gan hoặc nghiện rượu, liều tối đa không quá 2g/ngày.
- **Trẻ em**: Liều tính theo cân nặng là **10 - 15mg/kg thể trọng/lần**, mỗi lần cách nhau 4 - 6 giờ. Tối đa không quá 60mg/kg/ngày. Tránh dùng thìa ăn cơm để đong siro, hãy sử dụng ống tiêm hoặc cốc đong chia vạch chuẩn y tế.

### 3. Nguy cơ ngộ độc gan khi uống đồng thời nhiều chế phẩm
Một trong những nguyên nhân hàng đầu gây suy gan cấp do thuốc là uống cùng lúc nhiều biệt dược có chứa paracetamol mà không hay biết (ví dụ: vừa uống viên sủi Panadol vừa uống gói cảm cúm Decolgen hoặc Tiffy). Hãy luôn kiểm tra thành phần hoạt chất in trên bao bì.
    ', N'THUOC', N'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=800&auto=format&fit=crop&q=80', N'Dược sĩ Lan Phương', N'TS. Dược sĩ Phạm Minh Đức', N'Trưởng ban Thẩm định Dược thư', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 12540, N'PUBLISHED', N'["Dược thư Quốc gia Việt Nam (2022) - Chuyên luận Paracetamol","FDA Drug Safety Communication: Acetaminophen safe dosage guidelines"]', N'28/10/2026', N'28/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-1' AND [TagName] = N'Paracetamol')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-1', N'Paracetamol');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-1' AND [TagName] = N'Hạ sốt')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-1', N'Hạ sốt');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-1' AND [TagName] = N'Giảm đau')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-1', N'Giảm đau');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-1' AND [TagName] = N'Dược lâm sàng')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-1', N'Dược lâm sàng');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-2')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-2', N'khang-sinh-amoxicillin-cach-dung-dung-tranh-khang-thuoc', N'Kháng sinh Amoxicillin: Nguyên tắc uống đủ liều và phòng ngừa kháng thuốc', N'Tại sao không được tự ý dừng kháng sinh khi vừa hết sốt? Tác dụng phụ thường gặp và cách giảm đau bụng tiêu chảy khi dùng thuốc.', N'
### Tầm quan trọng của việc hoàn thành liệu trình
Kháng sinh chỉ tiêu diệt được vi khuẩn, không có tác dụng đối với các bệnh do virus (như cảm lạnh thông thường, cúm). Khi bác sĩ chỉ định dùng trong 5-7 ngày, việc tự ý dừng ở ngày thứ 3 khi thấy triệu chứng thuyên giảm sẽ tạo điều kiện cho các chủng vi khuẩn sống sót đột biến trở nên kháng thuốc.
    ', N'THUOC', N'https://images.unsplash.com/photo-1471864190281-a93a3070b6de?w=800&auto=format&fit=crop&q=80', N'Dược sĩ Thu Trang', N'TS. BS Lê Ngọc Thảo', N'Cố vấn Hô hấp & Dị ứng', N'https://images.unsplash.com/photo-1594824813627-2c57eb54f3d2?w=150&auto=format&fit=crop&q=80', 9400, N'PUBLISHED', N'["WHO: Antimicrobial resistance global report"]', N'25/10/2026', N'25/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-2' AND [TagName] = N'Kháng sinh')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-2', N'Kháng sinh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-2' AND [TagName] = N'Amoxicillin')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-2', N'Amoxicillin');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-2' AND [TagName] = N'Kháng kháng sinh')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-2', N'Kháng kháng sinh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-3')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-3', N'thuoc-huyet-ap-amlodipine-uong-luc-nao-tot-nhat', N'Amlodipine hạ huyết áp: Nên uống vào buổi sáng hay tối?', N'Nghiên cứu mới về nhịp sinh học huyết áp và tác dụng phụ phù chân thường gặp khi dùng thuốc chẹn kênh canxi Amlodipine.', N'
Amlodipine thuộc nhóm chẹn kênh canxi dihydropyridine, có thời gian bán thải kéo dài khoảng 30-50 giờ, giúp ổn định huyết áp suốt 24 giờ. Uống vào một giờ cố định mỗi ngày là yếu tố tiên quyết.
    ', N'THUOC', N'https://images.unsplash.com/photo-1550572017-edd951b55104?w=800&auto=format&fit=crop&q=80', N'Bác sĩ Thanh Hải', N'PGS. TS. BS Trần Quốc Bảo', N'Chuyên gia Tim mạch', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 8120, N'PUBLISHED', N'["ESC/ESH Guidelines for the management of arterial hypertension"]', N'22/10/2026', N'22/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-3' AND [TagName] = N'Huyết áp')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-3', N'Huyết áp');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-3' AND [TagName] = N'Amlodipine')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-3', N'Amlodipine');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-3' AND [TagName] = N'Tim mạch')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-3', N'Tim mạch');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-4')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-4', N'metformin-thuoc-dau-tay-dieu-tri-tieu-duong-type-2', N'Metformin: Thuốc đầu tay điều trị đái tháo đường Type 2 hoạt động thế nào?', N'Tìm hiểu cách Metformin hạ đường huyết mà không gây hạ đường huyết quá mức, và cách xử trí chứng đầy hơi chướng bụng.', N'Metformin làm tăng độ nhạy insulin tại gan và mô cơ, hạn chế tân tạo glucose tại gan.', N'THUOC', N'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=800&auto=format&fit=crop&q=80', N'Dược sĩ Lan Phương', N'BS. CKII Nguyễn Thị Thanh Hà', N'Chuyên gia Nội tiết', N'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=150&auto=format&fit=crop&q=80', 7300, N'PUBLISHED', N'["ADA Standards of Medical Care in Diabetes 2024"]', N'18/10/2026', N'18/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-4' AND [TagName] = N'Tiểu đường')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-4', N'Tiểu đường');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-4' AND [TagName] = N'Metformin')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-4', N'Metformin');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-4' AND [TagName] = N'Nội tiết')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-4', N'Nội tiết');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-5')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-5', N'dong-trung-ha-thao-cong-dung-that-su-va-cach-phan-biet', N'Đông trùng hạ thảo: Công dụng thật sự theo khoa học và cách nhận biết', N'Hoạt chất Cordycepin và Adenosine trong đông trùng hạ thảo có tác dụng gì đối với hệ miễn dịch, thận và phổi?', N'
### 1. Nguồn gốc sinh học đặc biệt
Đông trùng hạ thảo bản chất là sự kết hợp cộng sinh giữa nấm Ophiocordyceps sinensis và ấu trùng loài bướm Thitarodes. Vào mùa đông, nấm ký sinh hút chất dinh dưỡng từ sâu non; sang mùa hè, nấm vươn lên khỏi mặt đất như một nhánh cỏ.

### 2. Các hoạt chất sinh học quý giá
- **Cordycepin**: Có khả năng ức chế sự phân chia bất thường của tế bào lạ, hỗ trợ chống viêm.
- **Adenosine**: Cải thiện tuần hoàn vi mạch, điều hòa nhịp tim và hỗ trợ giấc ngủ sâu.
- **Polysaccharide**: Kích hoạt đại thực bào, nâng cao sức đề kháng tự nhiên.
    ', N'DUOC_LIEU', N'https://images.unsplash.com/photo-1509316975850-ff9c5deb0cd9?w=800&auto=format&fit=crop&q=80', N'Lương y Hoàng Nam', N'TS. Dược sĩ Phạm Minh Đức', N'Trưởng ban Dược thư', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 14200, N'PUBLISHED', N'["Dược điển Việt Nam V - Tập 2 (Dược liệu)"]', N'27/10/2026', N'27/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-5' AND [TagName] = N'Đông trùng hạ thảo')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-5', N'Đông trùng hạ thảo');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-5' AND [TagName] = N'Dược liệu quý')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-5', N'Dược liệu quý');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-5' AND [TagName] = N'Miễn dịch')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-5', N'Miễn dịch');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-6')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-6', N'sam-ngoc-linh-quoc-bao-duoc-lieu-viet-nam', N'Sâm Ngọc Linh: Quốc bảo dược liệu Việt Nam có hàm lượng saponin kỷ lục', N'Hơn 52 hợp chất saponin đa dạng làm nên giá trị độc nhất vô nhị của loài sâm mọc ở vùng núi Ngọc Linh.', N'Sâm Ngọc Linh chứa hợp chất MR2 (Majonosid-R2) có hoạt tính chống stress tâm lý cực mạnh.', N'DUOC_LIEU', N'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=800&auto=format&fit=crop&q=80', N'Lương y Hoàng Nam', N'TS. Dược sĩ Phạm Minh Đức', N'Hội đồng Cố vấn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 11050, N'PUBLISHED', N'["Nghiên cứu Hóa thực vật Sâm Việt Nam - Viện Dược liệu"]', N'20/10/2026', N'20/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-6' AND [TagName] = N'Sâm Ngọc Linh')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-6', N'Sâm Ngọc Linh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-6' AND [TagName] = N'Saponin')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-6', N'Saponin');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-6' AND [TagName] = N'Bồi bổ sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-6', N'Bồi bổ sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-7')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-7', N'tra-hoa-cuc-giup-an-than-ngu-ngon-ha-hoa', N'Trà hoa cúc: Thức uống an thần tự nhiên giải độc và làm sáng mắt', N'Cách hãm trà hoa cúc giữ trọn tinh dầu apigenin giúp thư giãn hệ thần kinh trung ương và ngủ ngon giấc.', N'Hoa cúc chứa chất chống oxy hóa apigenin liên kết với các thụ thể GABA trong não tạo cảm giác buồn ngủ tự nhiên.', N'DUOC_LIEU', N'https://images.unsplash.com/photo-1576092768241-dec231879fc3?w=800&auto=format&fit=crop&q=80', N'Thạc sĩ Thu Thủy', N'BS. CKII Đoàn Thị Kim Oanh', N'Chuyên gia Y học cổ truyền', N'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=150&auto=format&fit=crop&q=80', 6890, N'PUBLISHED', N'["Journal of Agricultural and Food Chemistry"]', N'15/10/2026', N'15/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-7' AND [TagName] = N'Hoa cúc')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-7', N'Hoa cúc');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-7' AND [TagName] = N'Mất ngủ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-7', N'Mất ngủ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-7' AND [TagName] = N'Trà thảo mộc')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-7', N'Trà thảo mộc');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-8')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-8', N'trao-nguoc-da-day-thuc-quan-gerd-nguyen-nhan-va-phac-do', N'Trào ngược dạ dày thực quản (GERD): Nhận diện triệu chứng và phác đồ mới', N'Ợ chua, nóng rát sau xương ức, ho khan kéo dài có phải trào ngược? Những thói quen sinh hoạt cần thay đổi ngay.', N'
### 1. Cơ chế sinh bệnh
Cơ thắt thực quản dưới (LES) hoạt động như một chiếc van một chiều ngăn dịch vị trào ngược lên. Khi van này bị giãn cơ thoáng qua hoặc suy yếu, axit clohydric và pepsin sẽ tấn công niêm mạc thực quản gây tổn thương viêm, loét, thậm chí biến đổi thành thực quản Barrett tiền ung thư.

### 2. Các triệu chứng điển hình và không điển hình
- **Điển hình**: Ợ nóng (cảm giác nóng rát chạy dọc từ ức lên cổ họng), ợ chua, đắng miệng khi nằm.
- **Không điển hình**: Ho khan dai dẳng ban đêm, khàn tiếng vào buổi sáng, cảm giác nuốt nghẹn hoặc như có khối u vướng trong cổ họng (hội chứng cầu thực quản).
    ', N'BENH', N'https://images.unsplash.com/photo-1584515979956-d9f6e5d09982?w=800&auto=format&fit=crop&q=80', N'BS. Nguyễn Văn Hậu', N'GS. TS. BS Nguyễn Gia Khánh', N'Phó Chủ tịch Hội Tiêu hóa', N'https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=150&auto=format&fit=crop&q=80', 18900, N'PUBLISHED', N'["American College of Gastroenterology (ACG) Guidelines for GERD"]', N'26/10/2026', N'26/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-8' AND [TagName] = N'Trào ngược dạ dày')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-8', N'Trào ngược dạ dày');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-8' AND [TagName] = N'GERD')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-8', N'GERD');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-8' AND [TagName] = N'Tiêu hóa')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-8', N'Tiêu hóa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-9')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-9', N'tang-huyet-ap-ke-giet-nguoi-tham-lang', N'Tăng huyết áp: Kẻ giết người thầm lặng và cách kiểm soát huyết áp tại nhà', N'Tại sao 50% người mắc tăng huyết áp không hề có triệu chứng đau đầu chóng mặt? Tiêu chuẩn chẩn đoán mới nhất.', N'Huyết áp được định nghĩa là tăng khi đo tại phòng khám huyết áp tâm thu >= 140 mmHg hoặc tâm trương >= 90 mmHg.', N'BENH', N'https://images.unsplash.com/photo-1579684385127-1ef15d508118?w=800&auto=format&fit=crop&q=80', N'BS. Trần Quốc Tuấn', N'PGS. TS. BS Trần Quốc Bảo', N'Hội Tim Mạch Việt Nam', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 15300, N'PUBLISHED', N'["Khuyến cáo Hội Tim Mạch Học Việt Nam (VNHA 2022)"]', N'24/10/2026', N'24/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-9' AND [TagName] = N'Tăng huyết áp')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-9', N'Tăng huyết áp');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-9' AND [TagName] = N'Tim mạch')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-9', N'Tim mạch');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-9' AND [TagName] = N'Đột quỵ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-9', N'Đột quỵ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-10')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-10', N'thoat-vi-dia-dem-that-lung-khi-nao-can-mo', N'Thoát vị đĩa đệm thắt lưng: Khi nào cần mổ và khi nào nên điều trị bảo tồn?', N'Chỉ định phẫu thuật khẩn cấp khi có hội chứng chùm đuôi ngựa, yếu liệt bàn chân và các bài tập phục hồi chức năng an toàn.', N'Trên 85% bệnh nhân thoát vị đĩa đệm có thể hồi phục tốt sau 6-8 tuần điều trị nội khoa kết hợp vật lý trị liệu.', N'BENH', N'https://images.unsplash.com/photo-1587351021759-3e566b6af7cc?w=800&auto=format&fit=crop&q=80', N'BS. Lê Minh Quang', N'TS. BS Hồ Xuân Quang', N'Chuyên gia Cột sống', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 11200, N'PUBLISHED', N'["North American Spine Society (NASS) Guidelines"]', N'19/10/2026', N'19/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-10' AND [TagName] = N'Thoát vị đĩa đệm')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-10', N'Thoát vị đĩa đệm');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-10' AND [TagName] = N'Đau lưng')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-10', N'Đau lưng');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-10' AND [TagName] = N'Cột sống')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-10', N'Cột sống');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-11')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-11', N'he-vi-sinh-duong-ruot-bo-nao-thu-hai-cua-con-nguoi', N'Hệ vi sinh đường ruột (Microbiome): "Bộ não thứ hai" quyết định miễn dịch và tâm trạng', N'Trục não - ruột liên lạc với nhau như thế nào qua dây thần kinh phế vị? 70% tế bào miễn dịch nằm ở hệ tiêu hóa.', N'
Đường ruột con người chứa hơn 100 nghìn tỷ vi khuẩn thuộc hàng ngàn loài khác nhau. Chúng không chỉ tiêu hóa chất xơ thành các axit béo chuỗi ngắn (SCFA) nuôi dưỡng niêm mạc mà còn sản xuất hơn 90% lượng serotonin (hormone hạnh phúc) của toàn bộ cơ thể.
    ', N'CO_THE', N'https://images.unsplash.com/photo-1512678080530-7760d81faba6?w=800&auto=format&fit=crop&q=80', N'TS. Sinh học Mai Lan', N'GS. TS. BS Nguyễn Gia Khánh', N'Hội Tiêu hóa', N'https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=150&auto=format&fit=crop&q=80', 13400, N'PUBLISHED', N'["Nature Reviews Gastroenterology & Hepatology"]', N'28/10/2026', N'28/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-11' AND [TagName] = N'Hệ vi sinh')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-11', N'Hệ vi sinh');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-11' AND [TagName] = N'Miễn dịch')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-11', N'Miễn dịch');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-11' AND [TagName] = N'Đường ruột')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-11', N'Đường ruột');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-11' AND [TagName] = N'Probiotics')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-11', N'Probiotics');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-12')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-12', N'chuc-nang-loc-cua-than-va-chi-so-gfr-noi-len-dieu-gi', N'Chức năng lọc của thận: Chỉ số eGFR và Creatinine cảnh báo giai đoạn suy thận', N'Mỗi ngày hai quả thận lọc khoảng 180 lít huyết tương. Làm thế nào để bảo vệ cầu thận khỏi tổn thương do muối và đường?', N'Chỉ số eGFR trên 90 ml/phút/1.73m2 phản ánh chức năng lọc bình thường.', N'CO_THE', N'https://images.unsplash.com/photo-1516549655169-df83a0774514?w=800&auto=format&fit=crop&q=80', N'BS. Đoàn Quang Vinh', N'PGS. TS. BS Trần Quốc Bảo', N'Cố vấn Y khoa', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 8900, N'PUBLISHED', N'["KDIGO Clinical Practice Guideline for Chronic Kidney Disease"]', N'21/10/2026', N'21/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-12' AND [TagName] = N'Thận')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-12', N'Thận');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-12' AND [TagName] = N'eGFR')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-12', N'eGFR');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-12' AND [TagName] = N'Sức khỏe tổng quát')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-12', N'Sức khỏe tổng quát');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-13')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-13', N'gan-nhiem-mo-khong-do-ruou-nguy-co-xo-gan-tiem-an', N'Gan nhiễm mỡ không do rượu (NAFLD): Nguy cơ xơ gan thầm lặng', N'Mỡ tích tụ trong tế bào gan gây viêm và xơ hóa gan như thế nào? Chế độ ăn Địa Trung Hải giúp đảo ngược tình trạng bệnh.', N'Giảm 7-10% trọng lượng cơ thể là biện pháp hiệu quả nhất để giảm mỡ và đảo ngược viêm gan.', N'CO_THE', N'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=800&auto=format&fit=crop&q=80', N'BS. Nguyễn Văn Hậu', N'GS. TS. BS Nguyễn Gia Khánh', N'Chuyên gia Tiêu hóa', N'https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=150&auto=format&fit=crop&q=80', 9200, N'PUBLISHED', N'["AASLD Practice Guidance on Nonalcoholic Fatty Liver Disease"]', N'17/10/2026', N'17/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-13' AND [TagName] = N'Gan nhiễm mỡ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-13', N'Gan nhiễm mỡ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-13' AND [TagName] = N'Giải độc gan')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-13', N'Giải độc gan');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-13' AND [TagName] = N'Chuyển hóa')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-13', N'Chuyển hóa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-14')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-14', N'bo-y-te-khuyen-cao-phong-ngua-dich-cum-mua-dong-xuan', N'Bộ Y tế khuyến cáo chủ động tiêm phòng cúm mùa và bảo vệ đường hô hấp dịp cuối năm', N'Thời tiết chuyển mùa tạo điều kiện thuận lợi cho virus cúm A, B lây lan. Ai là đối tượng ưu tiên cần tiêm nhắc lại hàng năm?', N'Khuyến cáo tiêm vắc xin cúm hàng năm cho trẻ từ 6 tháng tuổi, phụ nữ có thai và người cao tuổi.', N'TIN_TUC', N'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=800&auto=format&fit=crop&q=80', N'Ban Biên tập Y tế', N'TS. BS Bùi Quang Lộc', N'Cố vấn Y tế Dự phòng', N'https://images.unsplash.com/photo-1537368910025-700350fe46c7?w=150&auto=format&fit=crop&q=80', 16700, N'PUBLISHED', N'["Cục Y tế Dự phòng - Bộ Y tế"]', N'30/10/2026', N'30/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-14' AND [TagName] = N'Tiêm chủng')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-14', N'Tiêm chủng');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-14' AND [TagName] = N'Cúm mùa')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-14', N'Cúm mùa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-14' AND [TagName] = N'Phòng dịch')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-14', N'Phòng dịch');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-15')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-15', N'vitamin-d3-va-k2-bo-doi-vang-hap-thu-canxi-vao-xuong-15', N'Vitamin D3 và K2: Bộ đôi vàng hấp thu canxi vào xương', N'Bài viết phân tích chuyên sâu về vitamin d3 và k2: bộ đôi vàng hấp thu canxi vào xương dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'THUOC', N'https://picsum.photos/seed/medibook-art-15/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 4500, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'1/10/2026', N'1/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-15' AND [TagName] = N'Vitamin')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-15', N'Vitamin');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-15' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-15', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-15' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-15', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-16')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-16', N'thuoc-nho-mat-chua-corticoid-canh-bao-mu-loa-do-glocom-som-16', N'Thuốc nhỏ mắt chứa corticoid: Cảnh báo mù lòa do glôcôm sớm', N'Bài viết phân tích chuyên sâu về thuốc nhỏ mắt chứa corticoid: cảnh báo mù lòa do glôcôm sớm dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'THUOC', N'https://picsum.photos/seed/medibook-art-16/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 4815, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'2/10/2026', N'2/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-16' AND [TagName] = N'Mắt')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-16', N'Mắt');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-16' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-16', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-16' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-16', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-17')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-17', N'omeprazole-uong-truoc-an-bao-lau-de-phat-huy-toi-da-hieu-qua--17', N'Omeprazole uống trước ăn bao lâu để phát huy tối đa hiệu quả?', N'Bài viết phân tích chuyên sâu về omeprazole uống trước ăn bao lâu để phát huy tối đa hiệu quả? dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'THUOC', N'https://picsum.photos/seed/medibook-art-17/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 5130, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'3/10/2026', N'3/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-17' AND [TagName] = N'Dạ dày')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-17', N'Dạ dày');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-17' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-17', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-17' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-17', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-18')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-18', N'astaxanthin-vua-chat-chong-oxy-hoa-tu-vi-tao-bien-do-18', N'Astaxanthin - Vua chất chống oxy hóa từ vi tảo biển đỏ', N'Bài viết phân tích chuyên sâu về astaxanthin - vua chất chống oxy hóa từ vi tảo biển đỏ dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'DUOC_LIEU', N'https://picsum.photos/seed/medibook-art-18/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 5445, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'4/10/2026', N'4/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-18' AND [TagName] = N'Chống lão hóa')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-18', N'Chống lão hóa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-18' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-18', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-18' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-18', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-19')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-19', N'gung-tuoi-va-mat-ong-bai-thuoc-co-truyen-tri-ho-cam-lanh-19', N'Gừng tươi và mật ong: Bài thuốc cổ truyền trị ho cảm lạnh', N'Bài viết phân tích chuyên sâu về gừng tươi và mật ong: bài thuốc cổ truyền trị ho cảm lạnh dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'DUOC_LIEU', N'https://picsum.photos/seed/medibook-art-19/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 5760, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'5/10/2026', N'5/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-19' AND [TagName] = N'Hô hấp')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-19', N'Hô hấp');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-19' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-19', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-19' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-19', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-20')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-20', N'la-tia-to-nau-nuoc-uong-co-that-su-ha-axit-uric-chua-gut--20', N'Lá tía tô nấu nước uống có thật sự hạ axit uric chữa gút?', N'Bài viết phân tích chuyên sâu về lá tía tô nấu nước uống có thật sự hạ axit uric chữa gút? dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'DUOC_LIEU', N'https://picsum.photos/seed/medibook-art-20/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 6075, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'6/10/2026', N'6/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-20' AND [TagName] = N'Gút')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-20', N'Gút');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-20' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-20', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-20' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-20', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-21')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-21', N'cu-nghe-va-curcumin-nano-kha-nang-chua-lanh-niem-mac-da-day-21', N'Củ nghệ và Curcumin nano: Khả năng chữa lành niêm mạc dạ dày', N'Bài viết phân tích chuyên sâu về củ nghệ và curcumin nano: khả năng chữa lành niêm mạc dạ dày dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'DUOC_LIEU', N'https://picsum.photos/seed/medibook-art-21/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 6390, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'7/10/2026', N'7/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-21' AND [TagName] = N'Curcumin')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-21', N'Curcumin');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-21' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-21', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-21' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-21', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-22')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-22', N'dai-thao-duong-thai-ky-thuc-don-kiem-soat-duong-mau-cho-me-bau-22', N'Đái tháo đường thai kỳ: Thực đơn kiểm soát đường máu cho mẹ bầu', N'Bài viết phân tích chuyên sâu về đái tháo đường thai kỳ: thực đơn kiểm soát đường máu cho mẹ bầu dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'BENH', N'https://picsum.photos/seed/medibook-art-22/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 6705, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'8/10/2026', N'8/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-22' AND [TagName] = N'Thai kỳ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-22', N'Thai kỳ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-22' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-22', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-22' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-22', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-23')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-23', N'viem-xoang-sang-sau-trieu-chung-dau-dau-dinh-nhuc-hoc-mat-23', N'Viêm xoang sàng sau: Triệu chứng đau đầu đỉnh nhức hốc mắt', N'Bài viết phân tích chuyên sâu về viêm xoang sàng sau: triệu chứng đau đầu đỉnh nhức hốc mắt dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'BENH', N'https://picsum.photos/seed/medibook-art-23/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 7020, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'9/10/2026', N'9/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-23' AND [TagName] = N'Tai Mũi Họng')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-23', N'Tai Mũi Họng');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-23' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-23', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-23' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-23', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-24')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-24', N'soi-than-kich-thuoc-nao-co-the-tan-soi-laser-qua-da-khong-dau--24', N'Sỏi thận kích thước nào có thể tán sỏi laser qua da không đau?', N'Bài viết phân tích chuyên sâu về sỏi thận kích thước nào có thể tán sỏi laser qua da không đau? dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'BENH', N'https://picsum.photos/seed/medibook-art-24/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 7335, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'10/10/2026', N'10/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-24' AND [TagName] = N'Tiết niệu')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-24', N'Tiết niệu');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-24' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-24', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-24' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-24', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-25')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-25', N'di-ung-dam-sua-bo-o-tre-nho-dau-hieu-nhan-biet-va-cach-doi-sua-25', N'Dị ứng đạm sữa bò ở trẻ nhỏ: Dấu hiệu nhận biết và cách đổi sữa', N'Bài viết phân tích chuyên sâu về dị ứng đạm sữa bò ở trẻ nhỏ: dấu hiệu nhận biết và cách đổi sữa dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'BENH', N'https://picsum.photos/seed/medibook-art-25/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 7650, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'11/10/2026', N'11/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-25' AND [TagName] = N'Nhi khoa')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-25', N'Nhi khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-25' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-25', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-25' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-25', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-26')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-26', N'suy-gian-tinh-mach-chan-khi-nao-nen-di-vo-ap-luc-y-khoa--26', N'Suy giãn tĩnh mạch chân: Khi nào nên đi vớ áp lực y khoa?', N'Bài viết phân tích chuyên sâu về suy giãn tĩnh mạch chân: khi nào nên đi vớ áp lực y khoa? dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'BENH', N'https://picsum.photos/seed/medibook-art-26/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 7965, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'12/10/2026', N'12/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-26' AND [TagName] = N'Mạch máu')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-26', N'Mạch máu');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-26' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-26', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-26' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-26', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-27')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-27', N'co-che-hoat-dong-cua-he-mien-dich-dich-the-va-mien-dich-te-bao-27', N'Cơ chế hoạt động của hệ miễn dịch dịch thể và miễn dịch tế bào', N'Bài viết phân tích chuyên sâu về cơ chế hoạt động của hệ miễn dịch dịch thể và miễn dịch tế bào dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'CO_THE', N'https://picsum.photos/seed/medibook-art-27/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 8280, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'13/10/2026', N'13/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-27' AND [TagName] = N'Miễn dịch')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-27', N'Miễn dịch');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-27' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-27', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-27' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-27', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-28')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-28', N'nhip-tim-khi-nghi-ngoi-bao-nhieu-la-ly-tuong-cho-tuoi-tho-dai--28', N'Nhịp tim khi nghỉ ngơi bao nhiêu là lý tưởng cho tuổi thọ dài?', N'Bài viết phân tích chuyên sâu về nhịp tim khi nghỉ ngơi bao nhiêu là lý tưởng cho tuổi thọ dài? dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'CO_THE', N'https://picsum.photos/seed/medibook-art-28/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 8595, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'14/10/2026', N'14/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-28' AND [TagName] = N'Tim mạch')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-28', N'Tim mạch');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-28' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-28', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-28' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-28', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-29')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-29', N'chu-ky-giac-ngu-rem-va-non-rem-tai-sao-ngu-du-8-tieng-van-met--29', N'Chu kỳ giấc ngủ REM và Non-REM: Tại sao ngủ đủ 8 tiếng vẫn mệt?', N'Bài viết phân tích chuyên sâu về chu kỳ giấc ngủ rem và non-rem: tại sao ngủ đủ 8 tiếng vẫn mệt? dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'CO_THE', N'https://picsum.photos/seed/medibook-art-29/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 8910, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'15/10/2026', N'15/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-29' AND [TagName] = N'Giấc ngủ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-29', N'Giấc ngủ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-29' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-29', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-29' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-29', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-30')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-30', N'tuyen-giap-san-xuat-hormone-t3-t4-dieu-khien-nang-luong-ra-sao--30', N'Tuyến giáp sản xuất hormone T3, T4 điều khiển năng lượng ra sao?', N'Bài viết phân tích chuyên sâu về tuyến giáp sản xuất hormone t3, t4 điều khiển năng lượng ra sao? dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'CO_THE', N'https://picsum.photos/seed/medibook-art-30/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 9225, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'16/10/2026', N'16/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-30' AND [TagName] = N'Tuyến giáp')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-30', N'Tuyến giáp');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-30' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-30', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-30' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-30', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-31')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-31', N'phoi-tu-lam-sach-khoi-bui-qua-lop-long-chuyen-nhu-the-nao--31', N'Phổi tự làm sạch khói bụi qua lớp lông chuyển như thế nào?', N'Bài viết phân tích chuyên sâu về phổi tự làm sạch khói bụi qua lớp lông chuyển như thế nào? dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'CO_THE', N'https://picsum.photos/seed/medibook-art-31/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 9540, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'17/10/2026', N'17/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-31' AND [TagName] = N'Hô hấp')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-31', N'Hô hấp');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-31' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-31', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-31' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-31', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-32')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-32', N'benh-vien-cho-ray-ghep-thanh-cong-2-tang-cung-luc-tu-nguoi-hien-chet-nao-32', N'Bệnh viện Chợ Rẫy ghép thành công 2 tạng cùng lúc từ người hiến chết não', N'Bài viết phân tích chuyên sâu về bệnh viện chợ rẫy ghép thành công 2 tạng cùng lúc từ người hiến chết não dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'TIN_TUC', N'https://picsum.photos/seed/medibook-art-32/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 9855, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'18/10/2026', N'18/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-32' AND [TagName] = N'Ghép tạng')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-32', N'Ghép tạng');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-32' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-32', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-32' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-32', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-33')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-33', N'hoi-nghi-tim-mach-quoc-te-khai-mac-tai-tp-hcm-voi-hon-3000-dai-bieu-33', N'Hội nghị Tim mạch Quốc tế khai mạc tại TP.HCM với hơn 3000 đại biểu', N'Bài viết phân tích chuyên sâu về hội nghị tim mạch quốc tế khai mạc tại tp.hcm với hơn 3000 đại biểu dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'TIN_TUC', N'https://picsum.photos/seed/medibook-art-33/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 10170, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'19/10/2026', N'19/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-33' AND [TagName] = N'Hội nghị Y khoa')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-33', N'Hội nghị Y khoa');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-33' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-33', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-33' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-33', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-34')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-34', N'ung-dung-ai-trong-chan-doan-hinh-anh-mri-phat-hien-som-ung-thu-gan-34', N'Ứng dụng AI trong chẩn đoán hình ảnh MRI phát hiện sớm ung thư gan', N'Bài viết phân tích chuyên sâu về ứng dụng ai trong chẩn đoán hình ảnh mri phát hiện sớm ung thư gan dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'TIN_TUC', N'https://picsum.photos/seed/medibook-art-34/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 10485, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'20/10/2026', N'20/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-34' AND [TagName] = N'Công nghệ Y tế')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-34', N'Công nghệ Y tế');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-34' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-34', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-34' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-34', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-35')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-35', N'viet-nam-lam-chu-ky-thuat-noi-soi-can-thiep-duong-tieu-hoa-hang-dau-khu-vuc-35', N'Việt Nam làm chủ kỹ thuật nội soi can thiệp đường tiêu hóa hàng đầu khu vực', N'Bài viết phân tích chuyên sâu về việt nam làm chủ kỹ thuật nội soi can thiệp đường tiêu hóa hàng đầu khu vực dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'TIN_TUC', N'https://picsum.photos/seed/medibook-art-35/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 10800, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'21/10/2026', N'21/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-35' AND [TagName] = N'Nội soi')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-35', N'Nội soi');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-35' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-35', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-35' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-35', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-36')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-36', N'medibook-dat-moc-1-trieu-luot-dat-kham-thanh-cong-tren-toan-quoc-36', N'MediBook đạt mốc 1 triệu lượt đặt khám thành công trên toàn quốc', N'Bài viết phân tích chuyên sâu về medibook đạt mốc 1 triệu lượt đặt khám thành công trên toàn quốc dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'TIN_TUC', N'https://picsum.photos/seed/medibook-art-36/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 11115, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'22/10/2026', N'22/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-36' AND [TagName] = N'MediBook')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-36', N'MediBook');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-36' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-36', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-36' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-36', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-37')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-37', N'chien-dich-tam-soat-dai-thao-duong-mien-phi-cho-10-000-nguoi-cao-tuoi-37', N'Chiến dịch tầm soát đái tháo đường miễn phí cho 10.000 người cao tuổi', N'Bài viết phân tích chuyên sâu về chiến dịch tầm soát đái tháo đường miễn phí cho 10.000 người cao tuổi dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'TIN_TUC', N'https://picsum.photos/seed/medibook-art-37/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 11430, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'23/10/2026', N'23/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-37' AND [TagName] = N'Cộng đồng')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-37', N'Cộng đồng');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-37' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-37', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-37' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-37', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-38')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-38', N'mo-rong-danh-muc-bhyt-chi-tra-cho-cac-xet-nghiem-tam-soat-gen-ung-thu-38', N'Mở rộng danh mục BHYT chi trả cho các xét nghiệm tầm soát gen ung thư', N'Bài viết phân tích chuyên sâu về mở rộng danh mục bhyt chi trả cho các xét nghiệm tầm soát gen ung thư dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'TIN_TUC', N'https://picsum.photos/seed/medibook-art-38/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 11745, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'24/10/2026', N'24/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-38' AND [TagName] = N'Chính sách BHYT')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-38', N'Chính sách BHYT');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-38' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-38', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-38' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-38', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-39')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-39', N'loi-khuyen-tu-chuyen-gia-dinh-duong-an-nhat-the-nao-de-khong-hai-than--39', N'Lời khuyên từ chuyên gia dinh dưỡng: Ăn nhạt thế nào để không hại thận?', N'Bài viết phân tích chuyên sâu về lời khuyên từ chuyên gia dinh dưỡng: ăn nhạt thế nào để không hại thận? dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'CO_THE', N'https://picsum.photos/seed/medibook-art-39/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 12060, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'25/10/2026', N'25/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-39' AND [TagName] = N'Dinh dưỡng')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-39', N'Dinh dưỡng');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-39' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-39', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-39' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-39', N'Chăm sóc sức khỏe');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = N'art-40')
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (N'art-40', N'thuoc-ha-mo-mau-nhom-statin-loi-ich-tim-mach-va-xet-nghiem-men-gan-40', N'Thuốc hạ mỡ máu nhóm Statin: Lợi ích tim mạch và xét nghiệm men gan', N'Bài viết phân tích chuyên sâu về thuốc hạ mỡ máu nhóm statin: lợi ích tim mạch và xét nghiệm men gan dưới góc nhìn y học chứng cứ hiện đại, có sự tham vấn của các bác sĩ chuyên khoa MediBook.', N'
Nội dung bài viết được biên soạn dựa trên các tài liệu y khoa chính thống từ Bộ Y tế và các tạp chí uy tín quốc tế, nhằm cung cấp kiến thức chuẩn xác, dễ hiểu cho người dân trong việc chủ động bảo vệ sức khỏe bản thân và gia đình.
    ', N'THUOC', N'https://picsum.photos/seed/medibook-art-40/800/500', N'Ban Thư ký Y khoa MediBook', N'Hội đồng Tham vấn Y khoa MediBook', N'Ban Cố vấn Chuyên môn', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', 12375, N'PUBLISHED', N'["Hướng dẫn chẩn đoán và điều trị - Bộ Y tế","The New England Journal of Medicine (NEJM)"]', N'26/10/2026', N'26/10/2026');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-40' AND [TagName] = N'Mỡ máu')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-40', N'Mỡ máu');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-40' AND [TagName] = N'Y học chứng cứ')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-40', N'Y học chứng cứ');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = N'art-40' AND [TagName] = N'Chăm sóc sức khỏe')
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (N'art-40', N'Chăm sóc sức khỏe');
END

PRINT N'Seeding Reviews...';

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-1')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-1', N'DOCTOR', N'bs-nguyen-van-an', N'Trần Văn Mạnh', 5, N'Bác sĩ An giải thích rất chi tiết về tình trạng hẹp động mạch vành của tôi. Sau khi điều chỉnh thuốc 2 tuần, huyết áp tôi đã ổn định 120/80 và hết hẳn tức ngực.', 1, N'Cảm ơn anh Mạnh đã tin tưởng. Chúc anh giữ tinh thần lạc quan và nhớ tái khám đúng hẹn.', N'2026-10-25T10:30:00Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-2')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-2', N'DOCTOR', N'bs-nguyen-van-an', N'Nguyễn Thị Hải Yến', 5, N'Đặt lịch qua MediBook có số thứ tự trước nên không phải chờ đợi mệt mỏi. Bác sĩ ân cần, thăm hỏi kỹ lưỡng.', 1, NULL, N'2026-10-20T15:45:00Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-3')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-3', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Hoàng Ngọc Bích', 5, N'Bác sĩ Mai Hương khám thai rất kỹ, đo từng chỉ số cho bé và động viên mẹ bầu. Phòng khám sạch sẽ, máy siêu âm nét rõ.', 1, N'Chúc hai mẹ con thật nhiều sức khỏe và vượt cạn thuận lợi nhé!', N'2026-10-28T09:15:00Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-4')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-4', N'DOCTOR', N'bs-le-hoang-minh', N'Phạm Thu Trang', 5, N'Bác sĩ Minh rất kiên nhẫn với các bé nhỏ. Con mình sợ khám mà bác dỗ khéo lắm, kê thuốc uống 2 hôm là đỡ ho hẳn.', 1, NULL, N'2026-10-26T16:20:00Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-5')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-5', N'FACILITY', N'bv-medicare-saigon', N'Lê Hoàng Long', 5, N'Bệnh viện chuẩn quốc tế, cơ sở vật chất đẹp như khách sạn 5 sao. Nhân viên lễ tân hướng dẫn tận tình từ bãi đỗ xe.', 1, N'Cảm ơn quý khách đã tin tưởng dịch vụ tại MediCare Sài Gòn.', N'2026-10-27T11:00:00Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-6')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-6', N'FACILITY', N'bv-an-khang', N'Đặng Thanh Thảo', 5, N'Dịch vụ tại An Khang rất chuyên nghiệp. Đặt lịch trên web đến nơi quẹt mã QR là vào khám ngay không cần bốc số.', 1, NULL, N'2026-10-24T14:10:00Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-7')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-7', N'FACILITY', N'tc-medivac-tan-binh', N'Ngô Thu Hà', 5, N'Trung tâm tiêm chủng sạch sẽ, bác sĩ sàng lọc rất kỹ trước khi tiêm. Bé tiêm xong được theo dõi 30 phút có khu vui chơi rộng.', 1, NULL, N'2026-10-29T10:00:00Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-8')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-8', N'DOCTOR', N'bs-nguyen-van-an', N'Trương Hoài An 8', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-11-01T14:53:24.319Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-9')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-9', N'FACILITY', N'bv-medicare-saigon', N'Lê Khánh Linh 9', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-10-31T14:53:24.319Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-10')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-10', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Bùi Văn Đạt 10', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 0, NULL, N'2026-10-30T14:53:24.319Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-11')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-11', N'FACILITY', N'bv-medicare-saigon', N'Phan Thị Diễm 11', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-10-29T14:53:24.319Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-12')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-12', N'DOCTOR', N'bs-nguyen-van-an', N'Đỗ Thành Trung 12', 4, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-10-28T14:53:24.319Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-13')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-13', N'FACILITY', N'bv-medicare-saigon', N'Lương Kiều Oanh 13', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-10-27T14:53:24.319Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-14')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-14', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Vũ Anh Tuấn 14', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-10-26T14:53:24.319Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-15')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-15', N'FACILITY', N'bv-medicare-saigon', N'Trương Hoài An 15', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 1, NULL, N'2026-10-25T14:53:24.319Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-16')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-16', N'DOCTOR', N'bs-nguyen-van-an', N'Lê Khánh Linh 16', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-10-24T14:53:24.319Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-17')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-17', N'FACILITY', N'bv-medicare-saigon', N'Bùi Văn Đạt 17', 5, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-10-23T14:53:24.319Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-18')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-18', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Phan Thị Diễm 18', 4, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-10-22T14:53:24.319Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-19')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-19', N'FACILITY', N'bv-medicare-saigon', N'Đỗ Thành Trung 19', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-10-21T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-20')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-20', N'DOCTOR', N'bs-nguyen-van-an', N'Lương Kiều Oanh 20', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 0, NULL, N'2026-10-20T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-21')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-21', N'FACILITY', N'bv-medicare-saigon', N'Vũ Anh Tuấn 21', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-10-19T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-22')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-22', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Trương Hoài An 22', 5, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-10-18T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-23')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-23', N'FACILITY', N'bv-medicare-saigon', N'Lê Khánh Linh 23', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-10-17T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-24')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-24', N'DOCTOR', N'bs-nguyen-van-an', N'Bùi Văn Đạt 24', 4, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-10-16T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-25')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-25', N'FACILITY', N'bv-medicare-saigon', N'Phan Thị Diễm 25', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 1, NULL, N'2026-10-15T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-26')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-26', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Đỗ Thành Trung 26', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-10-14T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-27')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-27', N'FACILITY', N'bv-medicare-saigon', N'Lương Kiều Oanh 27', 5, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-10-13T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-28')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-28', N'DOCTOR', N'bs-nguyen-van-an', N'Vũ Anh Tuấn 28', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-10-12T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-29')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-29', N'FACILITY', N'bv-medicare-saigon', N'Trương Hoài An 29', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-10-11T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-30')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-30', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Lê Khánh Linh 30', 4, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 0, NULL, N'2026-10-10T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-31')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-31', N'FACILITY', N'bv-medicare-saigon', N'Bùi Văn Đạt 31', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-10-09T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-32')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-32', N'DOCTOR', N'bs-nguyen-van-an', N'Phan Thị Diễm 32', 5, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-10-08T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-33')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-33', N'FACILITY', N'bv-medicare-saigon', N'Đỗ Thành Trung 33', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-10-07T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-34')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-34', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Lương Kiều Oanh 34', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-10-06T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-35')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-35', N'FACILITY', N'bv-medicare-saigon', N'Vũ Anh Tuấn 35', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 1, NULL, N'2026-10-05T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-36')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-36', N'DOCTOR', N'bs-nguyen-van-an', N'Trương Hoài An 36', 4, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-10-04T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-37')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-37', N'FACILITY', N'bv-medicare-saigon', N'Lê Khánh Linh 37', 5, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-10-03T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-38')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-38', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Bùi Văn Đạt 38', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-10-02T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-39')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-39', N'FACILITY', N'bv-medicare-saigon', N'Phan Thị Diễm 39', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-10-01T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-40')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-40', N'DOCTOR', N'bs-nguyen-van-an', N'Đỗ Thành Trung 40', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 0, NULL, N'2026-09-30T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-41')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-41', N'FACILITY', N'bv-medicare-saigon', N'Lương Kiều Oanh 41', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-09-29T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-42')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-42', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Vũ Anh Tuấn 42', 4, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-09-28T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-43')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-43', N'FACILITY', N'bv-medicare-saigon', N'Trương Hoài An 43', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-09-27T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-44')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-44', N'DOCTOR', N'bs-nguyen-van-an', N'Lê Khánh Linh 44', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-09-26T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-45')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-45', N'FACILITY', N'bv-medicare-saigon', N'Bùi Văn Đạt 45', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 1, NULL, N'2026-09-25T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-46')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-46', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Phan Thị Diễm 46', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-09-24T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-47')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-47', N'FACILITY', N'bv-medicare-saigon', N'Đỗ Thành Trung 47', 5, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-09-23T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-48')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-48', N'DOCTOR', N'bs-nguyen-van-an', N'Lương Kiều Oanh 48', 4, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-09-22T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-49')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-49', N'FACILITY', N'bv-medicare-saigon', N'Vũ Anh Tuấn 49', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-09-21T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-50')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-50', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Trương Hoài An 50', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 0, NULL, N'2026-09-20T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-51')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-51', N'FACILITY', N'bv-medicare-saigon', N'Lê Khánh Linh 51', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-09-19T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-52')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-52', N'DOCTOR', N'bs-nguyen-van-an', N'Bùi Văn Đạt 52', 5, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-09-18T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-53')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-53', N'FACILITY', N'bv-medicare-saigon', N'Phan Thị Diễm 53', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-09-17T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-54')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-54', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Đỗ Thành Trung 54', 4, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-09-16T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-55')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-55', N'FACILITY', N'bv-medicare-saigon', N'Lương Kiều Oanh 55', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 1, NULL, N'2026-09-15T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-56')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-56', N'DOCTOR', N'bs-nguyen-van-an', N'Vũ Anh Tuấn 56', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-09-14T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-57')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-57', N'FACILITY', N'bv-medicare-saigon', N'Trương Hoài An 57', 5, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-09-13T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-58')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-58', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Lê Khánh Linh 58', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-09-12T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-59')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-59', N'FACILITY', N'bv-medicare-saigon', N'Bùi Văn Đạt 59', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-09-11T14:53:24.320Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-60')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-60', N'DOCTOR', N'bs-nguyen-van-an', N'Phan Thị Diễm 60', 4, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 0, NULL, N'2026-09-10T14:53:24.320Z');
END

PRINT N'Seeding System Settings...';

IF NOT EXISTS (SELECT 1 FROM [dbo].[SystemSettings] WHERE [SettingKey] = N'companyName')
BEGIN
    INSERT INTO [dbo].[SystemSettings] ([SettingKey], [SettingValue], [Description]) VALUES (N'companyName', N'Công ty Cổ phần Công nghệ Y tế MediBook Việt Nam', N'MediBook system configuration');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[SystemSettings] WHERE [SettingKey] = N'hotline')
BEGIN
    INSERT INTO [dbo].[SystemSettings] ([SettingKey], [SettingValue], [Description]) VALUES (N'hotline', N'1900 2805', N'MediBook system configuration');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[SystemSettings] WHERE [SettingKey] = N'workingHours')
BEGIN
    INSERT INTO [dbo].[SystemSettings] ([SettingKey], [SettingValue], [Description]) VALUES (N'workingHours', N'07:30 - 20:30 (Thứ 2 - Chủ nhật)', N'MediBook system configuration');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[SystemSettings] WHERE [SettingKey] = N'email')
BEGIN
    INSERT INTO [dbo].[SystemSettings] ([SettingKey], [SettingValue], [Description]) VALUES (N'email', N'hotro@medibook.vn', N'MediBook system configuration');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[SystemSettings] WHERE [SettingKey] = N'address')
BEGIN
    INSERT INTO [dbo].[SystemSettings] ([SettingKey], [SettingValue], [Description]) VALUES (N'address', N'Tầng 12, Tòa nhà Y Dược Quốc Tế, 180 Nguyễn Thị Minh Khai, Phường Võ Thị Sáu, Quận 3, TP. Hồ Chí Minh', N'MediBook system configuration');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[SystemSettings] WHERE [SettingKey] = N'businessLicense')
BEGIN
    INSERT INTO [dbo].[SystemSettings] ([SettingKey], [SettingValue], [Description]) VALUES (N'businessLicense', N'Số ĐKKD: 0316889988 do Sở KH&ĐT TP.HCM cấp ngày 15/03/2021', N'MediBook system configuration');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[SystemSettings] WHERE [SettingKey] = N'editorInCharge')
BEGIN
    INSERT INTO [dbo].[SystemSettings] ([SettingKey], [SettingValue], [Description]) VALUES (N'editorInCharge', N'BS. CKII Trần Quốc Huy - Chịu trách nhiệm nội dung chuyên môn', N'MediBook system configuration');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[SystemSettings] WHERE [SettingKey] = N'cancellationHoursLimit')
BEGIN
    INSERT INTO [dbo].[SystemSettings] ([SettingKey], [SettingValue], [Description]) VALUES (N'cancellationHoursLimit', N'4', N'MediBook system configuration');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[SystemSettings] WHERE [SettingKey] = N'convenienceFee')
BEGIN
    INSERT INTO [dbo].[SystemSettings] ([SettingKey], [SettingValue], [Description]) VALUES (N'convenienceFee', N'20000', N'MediBook system configuration');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[SystemSettings] WHERE [SettingKey] = N'reservationTimeoutMinutes')
BEGIN
    INSERT INTO [dbo].[SystemSettings] ([SettingKey], [SettingValue], [Description]) VALUES (N'reservationTimeoutMinutes', N'10', N'MediBook system configuration');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[SystemSettings] WHERE [SettingKey] = N'enabledPaymentMethods')
BEGIN
    INSERT INTO [dbo].[SystemSettings] ([SettingKey], [SettingValue], [Description]) VALUES (N'enabledPaymentMethods', N'{"MOMO":true,"ZALOPAY":true,"VNPAY":true,"ATM_CARD":true,"AT_FACILITY":true}', N'MediBook system configuration');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[SystemSettings] WHERE [SettingKey] = N'isMaintenanceMode')
BEGIN
    INSERT INTO [dbo].[SystemSettings] ([SettingKey], [SettingValue], [Description]) VALUES (N'isMaintenanceMode', N'false', N'MediBook system configuration');
END

PRINT N'MediBook Database Seeded Successfully!';
GO
