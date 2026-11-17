-- ============================================================================
-- MEDIBOOK SEED DATA FOR MICROSOFT SQL SERVER
-- Database: MediBookDb
-- Description: Dữ liệu khởi tạo chuẩn hóa quan hệ cho MediBook
-- ============================================================================

USE [MediBookDb];
GO

SET NOCOUNT ON;
GO

SET DATEFORMAT dmy;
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
    VALUES (N'user-patient-demo', N'benhnhan@demo.vn', NULL, N'Nguyễn Thanh Tùng', N'0912345678', N'PATIENT', N'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150&auto=format&fit=crop&q=80', NULL, NULL, N'active', 0, N'2026-01-10T08:00:00Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-doctor-demo')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-doctor-demo', N'bacsi@demo.vn', NULL, N'PGS. TS. BS Nguyễn Văn An', N'0987654321', N'DOCTOR', N'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=150&auto=format&fit=crop&q=80', N'bv-medicare-saigon', N'bs-nguyen-van-an', N'active', 0, N'2026-01-05T08:00:00Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-facility-demo')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-facility-demo', N'coso@demo.vn', NULL, N'Ban Quản Trị MediCare Sài Gòn', N'0901234567', N'FACILITY_ADMIN', N'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?w=150&auto=format&fit=crop&q=80', N'bv-medicare-saigon', NULL, N'active', 0, N'2026-01-02T08:00:00Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-editor-demo')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-editor-demo', N'bientap@demo.vn', NULL, N'Trần Bích Thủy (Biên tập viên)', N'0933445566', N'EDITOR', N'https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=150&auto=format&fit=crop&q=80', NULL, NULL, N'active', 0, N'2026-01-08T08:00:00Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-admin-demo')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-admin-demo', N'admin@demo.vn', NULL, N'Quản Trị Viên Hệ Thống (Super Admin)', N'0909999999', N'SUPER_ADMIN', N'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150&auto=format&fit=crop&q=80', NULL, NULL, N'active', 0, N'2025-12-01T08:00:00Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0001')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0001', N'khachhang.0001@medibook.vn', NULL, N'Phạm Gia Hùng', N'0911000001', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-01T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0002')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0002', N'khachhang.0002@medibook.vn', NULL, N'Phan Quốc Nam', N'0931000002', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-01T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0003')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0003', N'khachhang.0003@medibook.vn', NULL, N'Đặng Thị Sơn', N'0961000003', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-01T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0004')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0004', N'khachhang.0004@medibook.vn', NULL, N'Hồ Đức Trang', N'0971000004', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-01T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0005')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0005', N'khachhang.0005@medibook.vn', NULL, N'Lý Ngọc Vy', N'0981000005', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-01T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0006')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0006', N'khachhang.0006@medibook.vn', NULL, N'Lê Minh Hiếu', N'0321000006', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-01T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0007')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0007', N'khachhang.0007@medibook.vn', NULL, N'Huỳnh Anh Minh', N'0351000007', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-01T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0008')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0008', N'khachhang.0008@medibook.vn', NULL, N'Võ Hoàng Quang', N'0701000008', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-01T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0009')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0009', N'khachhang.0009@medibook.vn', NULL, N'Đỗ Thanh Tiên', N'0831000009', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-01T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0010')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0010', N'khachhang.0010@medibook.vn', NULL, N'Dương Văn Việt', N'0901000010', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-01T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0011')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0011', N'khachhang.0011@medibook.vn', NULL, N'Trần Gia Hải', N'0911000011', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-01T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0012')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0012', N'khachhang.0012@medibook.vn', NULL, N'Hoàng Quốc Long', N'0931000012', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-01T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0013')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0013', N'khachhang.0013@medibook.vn', NULL, N'Vũ Thị Phương', N'0961000013', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-01T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0014')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0014', N'khachhang.0014@medibook.vn', NULL, N'Bùi Đức Thu', N'0971000014', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-01T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0015')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0015', N'khachhang.0015@medibook.vn', NULL, N'Ngô Ngọc Uyên', N'0981000015', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-01T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0016')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0016', N'khachhang.0016@medibook.vn', NULL, N'Nguyễn Minh Giang', N'0321000016', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0017')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0017', N'khachhang.0017@medibook.vn', NULL, N'Phạm Anh Lan', N'0351000017', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0018')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0018', N'khachhang.0018@medibook.vn', NULL, N'Phan Hoàng Phong', N'0701000018', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0019')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0019', N'khachhang.0019@medibook.vn', NULL, N'Đặng Thanh Thắng', N'0831000019', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0020')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0020', N'khachhang.0020@medibook.vn', NULL, N'Hồ Văn Tuấn', N'0901000020', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0021')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0021', N'khachhang.0021@medibook.vn', NULL, N'Lý Gia Dũng', N'0911000021', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0022')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0022', N'khachhang.0022@medibook.vn', NULL, N'Lê Quốc Khánh', N'0931000022', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0023')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0023', N'khachhang.0023@medibook.vn', NULL, N'Huỳnh Thị Nhi', N'0961000023', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0024')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0024', N'khachhang.0024@medibook.vn', NULL, N'Võ Đức Tân', N'0971000024', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0025')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0025', N'khachhang.0025@medibook.vn', NULL, N'Đỗ Ngọc Trung', N'0981000025', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0026')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0026', N'khachhang.0026@medibook.vn', NULL, N'Dương Minh Bình', N'0321000026', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0027')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0027', N'khachhang.0027@medibook.vn', NULL, N'Trần Anh Hương', N'0351000027', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0028')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0028', N'khachhang.0028@medibook.vn', NULL, N'Hoàng Hoàng Nga', N'0701000028', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0029')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0029', N'khachhang.0029@medibook.vn', NULL, N'Vũ Thanh Tài', N'0831000029', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0030')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0030', N'khachhang.0030@medibook.vn', NULL, N'Bùi Văn Trí', N'0901000030', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0031')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0031', N'khachhang.0031@medibook.vn', NULL, N'Ngô Gia Yến', N'0911000031', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0032')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0032', N'khachhang.0032@medibook.vn', NULL, N'Nguyễn Quốc Hòa', N'0931000032', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0033')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0033', N'khachhang.0033@medibook.vn', NULL, N'Phạm Thị My', N'0961000033', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0034')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0034', N'khachhang.0034@medibook.vn', NULL, N'Phan Đức Quỳnh', N'0971000034', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0035')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0035', N'khachhang.0035@medibook.vn', NULL, N'Đặng Ngọc Toàn', N'0981000035', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-02T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0036')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0036', N'khachhang.0036@medibook.vn', NULL, N'Hồ Minh Vinh', N'0321000036', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0037')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0037', N'khachhang.0037@medibook.vn', NULL, N'Lý Anh Hân', N'0351000037', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0038')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0038', N'khachhang.0038@medibook.vn', NULL, N'Lê Hoàng Mai', N'0701000038', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0039')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0039', N'khachhang.0039@medibook.vn', NULL, N'Huỳnh Thanh Quân', N'0831000039', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-02T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0040')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0040', N'khachhang.0040@medibook.vn', NULL, N'Võ Văn Thủy', N'0901000040', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0041')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0041', N'khachhang.0041@medibook.vn', NULL, N'Đỗ Gia Vân', N'0911000041', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0042')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0042', N'khachhang.0042@medibook.vn', NULL, N'Dương Quốc Hà', N'0931000042', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0043')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0043', N'khachhang.0043@medibook.vn', NULL, N'Trần Thị Linh', N'0961000043', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0044')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0044', N'khachhang.0044@medibook.vn', NULL, N'Hoàng Đức Phúc', N'0971000044', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0045')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0045', N'khachhang.0045@medibook.vn', NULL, N'Vũ Ngọc Thịnh', N'0981000045', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0046')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0046', N'khachhang.0046@medibook.vn', NULL, N'Bùi Minh Tùng', N'0321000046', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0047')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0047', N'khachhang.0047@medibook.vn', NULL, N'Ngô Anh Dương', N'0351000047', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0048')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0048', N'khachhang.0048@medibook.vn', NULL, N'Nguyễn Hoàng Khoa', N'0701000048', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0049')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0049', N'khachhang.0049@medibook.vn', NULL, N'Phạm Thanh Nhung', N'0831000049', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0050')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0050', N'khachhang.0050@medibook.vn', NULL, N'Phan Văn Thảo', N'0901000050', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0051')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0051', N'khachhang.0051@medibook.vn', NULL, N'Đặng Gia Tú', N'0911000051', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0052')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0052', N'khachhang.0052@medibook.vn', NULL, N'Hồ Quốc Châu', N'0931000052', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0053')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0053', N'khachhang.0053@medibook.vn', NULL, N'Lý Thị Khang', N'0961000053', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0054')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0054', N'khachhang.0054@medibook.vn', NULL, N'Lê Đức Ngọc', N'0971000054', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0055')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0055', N'khachhang.0055@medibook.vn', NULL, N'Huỳnh Ngọc Tâm', N'0981000055', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0056')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0056', N'khachhang.0056@medibook.vn', NULL, N'Võ Minh Trinh', N'0321000056', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0057')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0057', N'khachhang.0057@medibook.vn', NULL, N'Đỗ Anh An', N'0351000057', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0058')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0058', N'khachhang.0058@medibook.vn', NULL, N'Dương Hoàng Hùng', N'0701000058', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0059')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0059', N'khachhang.0059@medibook.vn', NULL, N'Trần Thanh Nam', N'0831000059', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0060')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0060', N'khachhang.0060@medibook.vn', NULL, N'Hoàng Văn Sơn', N'0901000060', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0061')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0061', N'khachhang.0061@medibook.vn', NULL, N'Vũ Gia Trang', N'0911000061', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0062')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0062', N'khachhang.0062@medibook.vn', NULL, N'Bùi Quốc Vy', N'0931000062', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0063')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0063', N'khachhang.0063@medibook.vn', NULL, N'Ngô Thị Hiếu', N'0961000063', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-03T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0064')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0064', N'khachhang.0064@medibook.vn', NULL, N'Nguyễn Đức Minh', N'0971000064', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0065')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0065', N'khachhang.0065@medibook.vn', NULL, N'Phạm Ngọc Quang', N'0981000065', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0066')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0066', N'khachhang.0066@medibook.vn', NULL, N'Phan Minh Tiên', N'0321000066', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0067')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0067', N'khachhang.0067@medibook.vn', NULL, N'Đặng Anh Việt', N'0351000067', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0068')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0068', N'khachhang.0068@medibook.vn', NULL, N'Hồ Hoàng Hải', N'0701000068', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0069')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0069', N'khachhang.0069@medibook.vn', NULL, N'Lý Thanh Long', N'0831000069', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0070')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0070', N'khachhang.0070@medibook.vn', NULL, N'Lê Văn Phương', N'0901000070', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-04T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0071')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0071', N'khachhang.0071@medibook.vn', NULL, N'Huỳnh Gia Thu', N'0911000071', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0072')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0072', N'khachhang.0072@medibook.vn', NULL, N'Võ Quốc Uyên', N'0931000072', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0073')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0073', N'khachhang.0073@medibook.vn', NULL, N'Đỗ Thị Giang', N'0961000073', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0074')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0074', N'khachhang.0074@medibook.vn', NULL, N'Dương Đức Lan', N'0971000074', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0075')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0075', N'khachhang.0075@medibook.vn', NULL, N'Trần Ngọc Phong', N'0981000075', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0076')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0076', N'khachhang.0076@medibook.vn', NULL, N'Hoàng Minh Thắng', N'0321000076', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0077')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0077', N'khachhang.0077@medibook.vn', NULL, N'Vũ Anh Tuấn', N'0351000077', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0078')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0078', N'khachhang.0078@medibook.vn', NULL, N'Bùi Hoàng Dũng', N'0701000078', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0079')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0079', N'khachhang.0079@medibook.vn', NULL, N'Ngô Thanh Khánh', N'0831000079', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0080')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0080', N'khachhang.0080@medibook.vn', NULL, N'Nguyễn Văn Nhi', N'0901000080', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0081')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0081', N'khachhang.0081@medibook.vn', NULL, N'Phạm Gia Tân', N'0911000081', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0082')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0082', N'khachhang.0082@medibook.vn', NULL, N'Phan Quốc Trung', N'0931000082', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0083')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0083', N'khachhang.0083@medibook.vn', NULL, N'Đặng Thị Bình', N'0961000083', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0084')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0084', N'khachhang.0084@medibook.vn', NULL, N'Hồ Đức Hương', N'0971000084', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0085')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0085', N'khachhang.0085@medibook.vn', NULL, N'Lý Ngọc Nga', N'0981000085', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0086')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0086', N'khachhang.0086@medibook.vn', NULL, N'Lê Minh Tài', N'0321000086', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0087')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0087', N'khachhang.0087@medibook.vn', NULL, N'Huỳnh Anh Trí', N'0351000087', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-04T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0088')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0088', N'khachhang.0088@medibook.vn', NULL, N'Võ Hoàng Yến', N'0701000088', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0089')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0089', N'khachhang.0089@medibook.vn', NULL, N'Đỗ Thanh Hòa', N'0831000089', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0090')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0090', N'khachhang.0090@medibook.vn', NULL, N'Dương Văn My', N'0901000090', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0091')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0091', N'khachhang.0091@medibook.vn', NULL, N'Trần Gia Quỳnh', N'0911000091', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0092')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0092', N'khachhang.0092@medibook.vn', NULL, N'Hoàng Quốc Toàn', N'0931000092', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0093')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0093', N'khachhang.0093@medibook.vn', NULL, N'Vũ Thị Vinh', N'0961000093', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0094')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0094', N'khachhang.0094@medibook.vn', NULL, N'Bùi Đức Hân', N'0971000094', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0095')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0095', N'khachhang.0095@medibook.vn', NULL, N'Ngô Ngọc Mai', N'0981000095', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0096')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0096', N'khachhang.0096@medibook.vn', NULL, N'Nguyễn Minh Quân', N'0321000096', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0097')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0097', N'khachhang.0097@medibook.vn', NULL, N'Phạm Anh Thủy', N'0351000097', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0098')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0098', N'khachhang.0098@medibook.vn', NULL, N'Phan Hoàng Vân', N'0701000098', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0099')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0099', N'khachhang.0099@medibook.vn', NULL, N'Đặng Thanh Hà', N'0831000099', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0100')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0100', N'khachhang.0100@medibook.vn', NULL, N'Hồ Văn Linh', N'0901000100', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0101')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0101', N'khachhang.0101@medibook.vn', NULL, N'Lý Gia Phúc', N'0911000101', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0102')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0102', N'khachhang.0102@medibook.vn', NULL, N'Lê Quốc Thịnh', N'0931000102', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0103')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0103', N'khachhang.0103@medibook.vn', NULL, N'Huỳnh Thị Tùng', N'0961000103', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0104')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0104', N'khachhang.0104@medibook.vn', NULL, N'Võ Đức Dương', N'0971000104', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0105')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0105', N'khachhang.0105@medibook.vn', NULL, N'Đỗ Ngọc Khoa', N'0981000105', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-05T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0106')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0106', N'khachhang.0106@medibook.vn', NULL, N'Dương Minh Nhung', N'0321000106', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0107')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0107', N'khachhang.0107@medibook.vn', NULL, N'Trần Anh Thảo', N'0351000107', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0108')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0108', N'khachhang.0108@medibook.vn', NULL, N'Hoàng Hoàng Tú', N'0701000108', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0109')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0109', N'khachhang.0109@medibook.vn', NULL, N'Vũ Thanh Châu', N'0831000109', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0110')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0110', N'khachhang.0110@medibook.vn', NULL, N'Bùi Văn Khang', N'0901000110', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0111')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0111', N'khachhang.0111@medibook.vn', NULL, N'Ngô Gia Ngọc', N'0911000111', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-05T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0112')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0112', N'khachhang.0112@medibook.vn', NULL, N'Nguyễn Quốc Tâm', N'0931000112', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0113')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0113', N'khachhang.0113@medibook.vn', NULL, N'Phạm Thị Trinh', N'0961000113', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0114')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0114', N'khachhang.0114@medibook.vn', NULL, N'Phan Đức An', N'0971000114', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0115')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0115', N'khachhang.0115@medibook.vn', NULL, N'Đặng Ngọc Hùng', N'0981000115', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0116')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0116', N'khachhang.0116@medibook.vn', NULL, N'Hồ Minh Nam', N'0321000116', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0117')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0117', N'khachhang.0117@medibook.vn', NULL, N'Lý Anh Sơn', N'0351000117', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0118')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0118', N'khachhang.0118@medibook.vn', NULL, N'Lê Hoàng Trang', N'0701000118', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0119')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0119', N'khachhang.0119@medibook.vn', NULL, N'Huỳnh Thanh Vy', N'0831000119', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0120')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0120', N'khachhang.0120@medibook.vn', NULL, N'Võ Văn Hiếu', N'0901000120', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0121')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0121', N'khachhang.0121@medibook.vn', NULL, N'Đỗ Gia Minh', N'0911000121', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0122')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0122', N'khachhang.0122@medibook.vn', NULL, N'Dương Quốc Quang', N'0931000122', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0123')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0123', N'khachhang.0123@medibook.vn', NULL, N'Trần Thị Tiên', N'0961000123', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0124')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0124', N'khachhang.0124@medibook.vn', NULL, N'Hoàng Đức Việt', N'0971000124', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0125')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0125', N'khachhang.0125@medibook.vn', NULL, N'Vũ Ngọc Hải', N'0981000125', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0126')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0126', N'khachhang.0126@medibook.vn', NULL, N'Bùi Minh Long', N'0321000126', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0127')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0127', N'khachhang.0127@medibook.vn', NULL, N'Ngô Anh Phương', N'0351000127', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0128')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0128', N'khachhang.0128@medibook.vn', NULL, N'Nguyễn Hoàng Thu', N'0701000128', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0129')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0129', N'khachhang.0129@medibook.vn', NULL, N'Phạm Thanh Uyên', N'0831000129', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0130')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0130', N'khachhang.0130@medibook.vn', NULL, N'Phan Văn Giang', N'0901000130', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0131')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0131', N'khachhang.0131@medibook.vn', NULL, N'Đặng Gia Lan', N'0911000131', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0132')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0132', N'khachhang.0132@medibook.vn', NULL, N'Hồ Quốc Phong', N'0931000132', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0133')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0133', N'khachhang.0133@medibook.vn', NULL, N'Lý Thị Thắng', N'0961000133', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0134')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0134', N'khachhang.0134@medibook.vn', NULL, N'Lê Đức Tuấn', N'0971000134', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0135')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0135', N'khachhang.0135@medibook.vn', NULL, N'Huỳnh Ngọc Dũng', N'0981000135', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-06T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0136')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0136', N'khachhang.0136@medibook.vn', NULL, N'Võ Minh Khánh', N'0321000136', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0137')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0137', N'khachhang.0137@medibook.vn', NULL, N'Đỗ Anh Nhi', N'0351000137', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0138')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0138', N'khachhang.0138@medibook.vn', NULL, N'Dương Hoàng Tân', N'0701000138', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0139')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0139', N'khachhang.0139@medibook.vn', NULL, N'Trần Thanh Trung', N'0831000139', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0140')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0140', N'khachhang.0140@medibook.vn', NULL, N'Hoàng Văn Bình', N'0901000140', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-07T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0141')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0141', N'khachhang.0141@medibook.vn', NULL, N'Vũ Gia Hương', N'0911000141', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0142')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0142', N'khachhang.0142@medibook.vn', NULL, N'Bùi Quốc Nga', N'0931000142', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0143')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0143', N'khachhang.0143@medibook.vn', NULL, N'Ngô Thị Tài', N'0961000143', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0144')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0144', N'khachhang.0144@medibook.vn', NULL, N'Nguyễn Đức Trí', N'0971000144', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0145')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0145', N'khachhang.0145@medibook.vn', NULL, N'Phạm Ngọc Yến', N'0981000145', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0146')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0146', N'khachhang.0146@medibook.vn', NULL, N'Phan Minh Hòa', N'0321000146', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0147')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0147', N'khachhang.0147@medibook.vn', NULL, N'Đặng Anh My', N'0351000147', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0148')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0148', N'khachhang.0148@medibook.vn', NULL, N'Hồ Hoàng Quỳnh', N'0701000148', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0149')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0149', N'khachhang.0149@medibook.vn', NULL, N'Lý Thanh Toàn', N'0831000149', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0150')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0150', N'khachhang.0150@medibook.vn', NULL, N'Lê Văn Vinh', N'0901000150', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0151')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0151', N'khachhang.0151@medibook.vn', NULL, N'Huỳnh Gia Hân', N'0911000151', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0152')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0152', N'khachhang.0152@medibook.vn', NULL, N'Võ Quốc Mai', N'0931000152', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0153')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0153', N'khachhang.0153@medibook.vn', NULL, N'Đỗ Thị Quân', N'0961000153', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0154')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0154', N'khachhang.0154@medibook.vn', NULL, N'Dương Đức Thủy', N'0971000154', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0155')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0155', N'khachhang.0155@medibook.vn', NULL, N'Trần Ngọc Vân', N'0981000155', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0156')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0156', N'khachhang.0156@medibook.vn', NULL, N'Hoàng Minh Hà', N'0321000156', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0157')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0157', N'khachhang.0157@medibook.vn', NULL, N'Vũ Anh Linh', N'0351000157', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0158')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0158', N'khachhang.0158@medibook.vn', NULL, N'Bùi Hoàng Phúc', N'0701000158', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0159')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0159', N'khachhang.0159@medibook.vn', NULL, N'Ngô Thanh Thịnh', N'0831000159', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-07T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0160')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0160', N'khachhang.0160@medibook.vn', NULL, N'Nguyễn Văn Tùng', N'0901000160', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0161')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0161', N'khachhang.0161@medibook.vn', NULL, N'Phạm Gia Dương', N'0911000161', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0162')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0162', N'khachhang.0162@medibook.vn', NULL, N'Phan Quốc Khoa', N'0931000162', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0163')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0163', N'khachhang.0163@medibook.vn', NULL, N'Đặng Thị Nhung', N'0961000163', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0164')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0164', N'khachhang.0164@medibook.vn', NULL, N'Hồ Đức Thảo', N'0971000164', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0165')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0165', N'khachhang.0165@medibook.vn', NULL, N'Lý Ngọc Tú', N'0981000165', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0166')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0166', N'khachhang.0166@medibook.vn', NULL, N'Lê Minh Châu', N'0321000166', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0167')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0167', N'khachhang.0167@medibook.vn', NULL, N'Huỳnh Anh Khang', N'0351000167', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0168')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0168', N'khachhang.0168@medibook.vn', NULL, N'Võ Hoàng Ngọc', N'0701000168', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0169')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0169', N'khachhang.0169@medibook.vn', NULL, N'Đỗ Thanh Tâm', N'0831000169', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0170')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0170', N'khachhang.0170@medibook.vn', NULL, N'Dương Văn Trinh', N'0901000170', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0171')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0171', N'khachhang.0171@medibook.vn', NULL, N'Trần Gia An', N'0911000171', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0172')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0172', N'khachhang.0172@medibook.vn', NULL, N'Hoàng Quốc Hùng', N'0931000172', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0173')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0173', N'khachhang.0173@medibook.vn', NULL, N'Vũ Thị Nam', N'0961000173', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0174')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0174', N'khachhang.0174@medibook.vn', NULL, N'Bùi Đức Sơn', N'0971000174', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0175')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0175', N'khachhang.0175@medibook.vn', NULL, N'Ngô Ngọc Trang', N'0981000175', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-08T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0176')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0176', N'khachhang.0176@medibook.vn', NULL, N'Nguyễn Minh Vy', N'0321000176', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0177')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0177', N'khachhang.0177@medibook.vn', NULL, N'Phạm Anh Hiếu', N'0351000177', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0178')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0178', N'khachhang.0178@medibook.vn', NULL, N'Phan Hoàng Minh', N'0701000178', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0179')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0179', N'khachhang.0179@medibook.vn', NULL, N'Đặng Thanh Quang', N'0831000179', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0180')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0180', N'khachhang.0180@medibook.vn', NULL, N'Hồ Văn Tiên', N'0901000180', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0181')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0181', N'khachhang.0181@medibook.vn', NULL, N'Lý Gia Việt', N'0911000181', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0182')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0182', N'khachhang.0182@medibook.vn', NULL, N'Lê Quốc Hải', N'0931000182', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0183')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0183', N'khachhang.0183@medibook.vn', NULL, N'Huỳnh Thị Long', N'0961000183', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-08T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0184')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0184', N'khachhang.0184@medibook.vn', NULL, N'Võ Đức Phương', N'0971000184', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0185')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0185', N'khachhang.0185@medibook.vn', NULL, N'Đỗ Ngọc Thu', N'0981000185', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0186')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0186', N'khachhang.0186@medibook.vn', NULL, N'Dương Minh Uyên', N'0321000186', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0187')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0187', N'khachhang.0187@medibook.vn', NULL, N'Trần Anh Giang', N'0351000187', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0188')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0188', N'khachhang.0188@medibook.vn', NULL, N'Hoàng Hoàng Lan', N'0701000188', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0189')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0189', N'khachhang.0189@medibook.vn', NULL, N'Vũ Thanh Phong', N'0831000189', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0190')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0190', N'khachhang.0190@medibook.vn', NULL, N'Bùi Văn Thắng', N'0901000190', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0191')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0191', N'khachhang.0191@medibook.vn', NULL, N'Ngô Gia Tuấn', N'0911000191', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0192')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0192', N'khachhang.0192@medibook.vn', NULL, N'Nguyễn Quốc Dũng', N'0931000192', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0193')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0193', N'khachhang.0193@medibook.vn', NULL, N'Phạm Thị Khánh', N'0961000193', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0194')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0194', N'khachhang.0194@medibook.vn', NULL, N'Phan Đức Nhi', N'0971000194', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0195')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0195', N'khachhang.0195@medibook.vn', NULL, N'Đặng Ngọc Tân', N'0981000195', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0196')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0196', N'khachhang.0196@medibook.vn', NULL, N'Hồ Minh Trung', N'0321000196', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0197')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0197', N'khachhang.0197@medibook.vn', NULL, N'Lý Anh Bình', N'0351000197', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0198')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0198', N'khachhang.0198@medibook.vn', NULL, N'Lê Hoàng Hương', N'0701000198', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0199')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0199', N'khachhang.0199@medibook.vn', NULL, N'Huỳnh Thanh Nga', N'0831000199', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0200')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0200', N'khachhang.0200@medibook.vn', NULL, N'Võ Văn Tài', N'0901000200', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0201')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0201', N'khachhang.0201@medibook.vn', NULL, N'Đỗ Gia Trí', N'0911000201', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0202')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0202', N'khachhang.0202@medibook.vn', NULL, N'Dương Quốc Yến', N'0931000202', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0203')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0203', N'khachhang.0203@medibook.vn', NULL, N'Trần Thị Hòa', N'0961000203', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0204')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0204', N'khachhang.0204@medibook.vn', NULL, N'Hoàng Đức My', N'0971000204', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0205')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0205', N'khachhang.0205@medibook.vn', NULL, N'Vũ Ngọc Quỳnh', N'0981000205', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0206')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0206', N'khachhang.0206@medibook.vn', NULL, N'Bùi Minh Toàn', N'0321000206', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0207')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0207', N'khachhang.0207@medibook.vn', NULL, N'Ngô Anh Vinh', N'0351000207', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-09T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0208')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0208', N'khachhang.0208@medibook.vn', NULL, N'Nguyễn Hoàng Hân', N'0701000208', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0209')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0209', N'khachhang.0209@medibook.vn', NULL, N'Phạm Thanh Mai', N'0831000209', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0210')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0210', N'khachhang.0210@medibook.vn', NULL, N'Phan Văn Quân', N'0901000210', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-10T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0211')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0211', N'khachhang.0211@medibook.vn', NULL, N'Đặng Gia Thủy', N'0911000211', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0212')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0212', N'khachhang.0212@medibook.vn', NULL, N'Hồ Quốc Vân', N'0931000212', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0213')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0213', N'khachhang.0213@medibook.vn', NULL, N'Lý Thị Hà', N'0961000213', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0214')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0214', N'khachhang.0214@medibook.vn', NULL, N'Lê Đức Linh', N'0971000214', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0215')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0215', N'khachhang.0215@medibook.vn', NULL, N'Huỳnh Ngọc Phúc', N'0981000215', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0216')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0216', N'khachhang.0216@medibook.vn', NULL, N'Võ Minh Thịnh', N'0321000216', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0217')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0217', N'khachhang.0217@medibook.vn', NULL, N'Đỗ Anh Tùng', N'0351000217', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0218')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0218', N'khachhang.0218@medibook.vn', NULL, N'Dương Hoàng Dương', N'0701000218', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0219')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0219', N'khachhang.0219@medibook.vn', NULL, N'Trần Thanh Khoa', N'0831000219', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0220')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0220', N'khachhang.0220@medibook.vn', NULL, N'Hoàng Văn Nhung', N'0901000220', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0221')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0221', N'khachhang.0221@medibook.vn', NULL, N'Vũ Gia Thảo', N'0911000221', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0222')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0222', N'khachhang.0222@medibook.vn', NULL, N'Bùi Quốc Tú', N'0931000222', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0223')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0223', N'khachhang.0223@medibook.vn', NULL, N'Ngô Thị Châu', N'0961000223', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0224')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0224', N'khachhang.0224@medibook.vn', NULL, N'Nguyễn Đức Khang', N'0971000224', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0225')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0225', N'khachhang.0225@medibook.vn', NULL, N'Phạm Ngọc Ngọc', N'0981000225', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0226')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0226', N'khachhang.0226@medibook.vn', NULL, N'Phan Minh Tâm', N'0321000226', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0227')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0227', N'khachhang.0227@medibook.vn', NULL, N'Đặng Anh Trinh', N'0351000227', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0228')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0228', N'khachhang.0228@medibook.vn', NULL, N'Hồ Hoàng An', N'0701000228', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0229')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0229', N'khachhang.0229@medibook.vn', NULL, N'Lý Thanh Hùng', N'0831000229', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0230')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0230', N'khachhang.0230@medibook.vn', NULL, N'Lê Văn Nam', N'0901000230', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0231')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0231', N'khachhang.0231@medibook.vn', NULL, N'Huỳnh Gia Sơn', N'0911000231', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-10T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0232')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0232', N'khachhang.0232@medibook.vn', NULL, N'Võ Quốc Trang', N'0931000232', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0233')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0233', N'khachhang.0233@medibook.vn', NULL, N'Đỗ Thị Vy', N'0961000233', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0234')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0234', N'khachhang.0234@medibook.vn', NULL, N'Dương Đức Hiếu', N'0971000234', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0235')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0235', N'khachhang.0235@medibook.vn', NULL, N'Trần Ngọc Minh', N'0981000235', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0236')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0236', N'khachhang.0236@medibook.vn', NULL, N'Hoàng Minh Quang', N'0321000236', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0237')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0237', N'khachhang.0237@medibook.vn', NULL, N'Vũ Anh Tiên', N'0351000237', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0238')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0238', N'khachhang.0238@medibook.vn', NULL, N'Bùi Hoàng Việt', N'0701000238', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0239')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0239', N'khachhang.0239@medibook.vn', NULL, N'Ngô Thanh Hải', N'0831000239', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0240')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0240', N'khachhang.0240@medibook.vn', NULL, N'Nguyễn Văn Long', N'0901000240', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0241')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0241', N'khachhang.0241@medibook.vn', NULL, N'Phạm Gia Phương', N'0911000241', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0242')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0242', N'khachhang.0242@medibook.vn', NULL, N'Phan Quốc Thu', N'0931000242', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0243')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0243', N'khachhang.0243@medibook.vn', NULL, N'Đặng Thị Uyên', N'0961000243', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0244')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0244', N'khachhang.0244@medibook.vn', NULL, N'Hồ Đức Giang', N'0971000244', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0245')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0245', N'khachhang.0245@medibook.vn', NULL, N'Lý Ngọc Lan', N'0981000245', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-11T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0246')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0246', N'khachhang.0246@medibook.vn', NULL, N'Lê Minh Phong', N'0321000246', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0247')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0247', N'khachhang.0247@medibook.vn', NULL, N'Huỳnh Anh Thắng', N'0351000247', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0248')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0248', N'khachhang.0248@medibook.vn', NULL, N'Võ Hoàng Tuấn', N'0701000248', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0249')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0249', N'khachhang.0249@medibook.vn', NULL, N'Đỗ Thanh Dũng', N'0831000249', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0250')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0250', N'khachhang.0250@medibook.vn', NULL, N'Dương Văn Khánh', N'0901000250', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0251')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0251', N'khachhang.0251@medibook.vn', NULL, N'Trần Gia Nhi', N'0911000251', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0252')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0252', N'khachhang.0252@medibook.vn', NULL, N'Hoàng Quốc Tân', N'0931000252', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0253')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0253', N'khachhang.0253@medibook.vn', NULL, N'Vũ Thị Trung', N'0961000253', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0254')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0254', N'khachhang.0254@medibook.vn', NULL, N'Bùi Đức Bình', N'0971000254', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0255')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0255', N'khachhang.0255@medibook.vn', NULL, N'Ngô Ngọc Hương', N'0981000255', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-11T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0256')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0256', N'khachhang.0256@medibook.vn', NULL, N'Nguyễn Minh Nga', N'0321000256', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0257')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0257', N'khachhang.0257@medibook.vn', NULL, N'Phạm Anh Tài', N'0351000257', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0258')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0258', N'khachhang.0258@medibook.vn', NULL, N'Phan Hoàng Trí', N'0701000258', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0259')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0259', N'khachhang.0259@medibook.vn', NULL, N'Đặng Thanh Yến', N'0831000259', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0260')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0260', N'khachhang.0260@medibook.vn', NULL, N'Hồ Văn Hòa', N'0901000260', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0261')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0261', N'khachhang.0261@medibook.vn', NULL, N'Lý Gia My', N'0911000261', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0262')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0262', N'khachhang.0262@medibook.vn', NULL, N'Lê Quốc Quỳnh', N'0931000262', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0263')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0263', N'khachhang.0263@medibook.vn', NULL, N'Huỳnh Thị Toàn', N'0961000263', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0264')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0264', N'khachhang.0264@medibook.vn', NULL, N'Võ Đức Vinh', N'0971000264', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0265')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0265', N'khachhang.0265@medibook.vn', NULL, N'Đỗ Ngọc Hân', N'0981000265', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0266')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0266', N'khachhang.0266@medibook.vn', NULL, N'Dương Minh Mai', N'0321000266', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0267')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0267', N'khachhang.0267@medibook.vn', NULL, N'Trần Anh Quân', N'0351000267', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0268')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0268', N'khachhang.0268@medibook.vn', NULL, N'Hoàng Hoàng Thủy', N'0701000268', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0269')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0269', N'khachhang.0269@medibook.vn', NULL, N'Vũ Thanh Vân', N'0831000269', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0270')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0270', N'khachhang.0270@medibook.vn', NULL, N'Bùi Văn Hà', N'0901000270', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0271')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0271', N'khachhang.0271@medibook.vn', NULL, N'Ngô Gia Linh', N'0911000271', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0272')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0272', N'khachhang.0272@medibook.vn', NULL, N'Nguyễn Quốc Phúc', N'0931000272', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0273')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0273', N'khachhang.0273@medibook.vn', NULL, N'Phạm Thị Thịnh', N'0961000273', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0274')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0274', N'khachhang.0274@medibook.vn', NULL, N'Phan Đức Tùng', N'0971000274', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0275')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0275', N'khachhang.0275@medibook.vn', NULL, N'Đặng Ngọc Dương', N'0981000275', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0276')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0276', N'khachhang.0276@medibook.vn', NULL, N'Hồ Minh Khoa', N'0321000276', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0277')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0277', N'khachhang.0277@medibook.vn', NULL, N'Lý Anh Nhung', N'0351000277', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0278')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0278', N'khachhang.0278@medibook.vn', NULL, N'Lê Hoàng Thảo', N'0701000278', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0279')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0279', N'khachhang.0279@medibook.vn', NULL, N'Huỳnh Thanh Tú', N'0831000279', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-12T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0280')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0280', N'khachhang.0280@medibook.vn', NULL, N'Võ Văn Châu', N'0901000280', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-13T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0281')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0281', N'khachhang.0281@medibook.vn', NULL, N'Đỗ Gia Khang', N'0911000281', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0282')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0282', N'khachhang.0282@medibook.vn', NULL, N'Dương Quốc Ngọc', N'0931000282', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0283')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0283', N'khachhang.0283@medibook.vn', NULL, N'Trần Thị Tâm', N'0961000283', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0284')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0284', N'khachhang.0284@medibook.vn', NULL, N'Hoàng Đức Trinh', N'0971000284', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0285')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0285', N'khachhang.0285@medibook.vn', NULL, N'Vũ Ngọc An', N'0981000285', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0286')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0286', N'khachhang.0286@medibook.vn', NULL, N'Bùi Minh Hùng', N'0321000286', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0287')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0287', N'khachhang.0287@medibook.vn', NULL, N'Ngô Anh Nam', N'0351000287', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0288')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0288', N'khachhang.0288@medibook.vn', NULL, N'Nguyễn Hoàng Sơn', N'0701000288', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0289')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0289', N'khachhang.0289@medibook.vn', NULL, N'Phạm Thanh Trang', N'0831000289', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0290')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0290', N'khachhang.0290@medibook.vn', NULL, N'Phan Văn Vy', N'0901000290', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0291')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0291', N'khachhang.0291@medibook.vn', NULL, N'Đặng Gia Hiếu', N'0911000291', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0292')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0292', N'khachhang.0292@medibook.vn', NULL, N'Hồ Quốc Minh', N'0931000292', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0293')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0293', N'khachhang.0293@medibook.vn', NULL, N'Lý Thị Quang', N'0961000293', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0294')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0294', N'khachhang.0294@medibook.vn', NULL, N'Lê Đức Tiên', N'0971000294', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0295')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0295', N'khachhang.0295@medibook.vn', NULL, N'Huỳnh Ngọc Việt', N'0981000295', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0296')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0296', N'khachhang.0296@medibook.vn', NULL, N'Võ Minh Hải', N'0321000296', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0297')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0297', N'khachhang.0297@medibook.vn', NULL, N'Đỗ Anh Long', N'0351000297', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0298')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0298', N'khachhang.0298@medibook.vn', NULL, N'Dương Hoàng Phương', N'0701000298', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0299')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0299', N'khachhang.0299@medibook.vn', NULL, N'Trần Thanh Thu', N'0831000299', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0300')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0300', N'khachhang.0300@medibook.vn', NULL, N'Hoàng Văn Uyên', N'0901000300', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0301')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0301', N'khachhang.0301@medibook.vn', NULL, N'Vũ Gia Giang', N'0911000301', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0302')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0302', N'khachhang.0302@medibook.vn', NULL, N'Bùi Quốc Lan', N'0931000302', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0303')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0303', N'khachhang.0303@medibook.vn', NULL, N'Ngô Thị Phong', N'0961000303', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-13T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0304')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0304', N'khachhang.0304@medibook.vn', NULL, N'Nguyễn Đức Thắng', N'0971000304', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0305')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0305', N'khachhang.0305@medibook.vn', NULL, N'Phạm Ngọc Tuấn', N'0981000305', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0306')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0306', N'khachhang.0306@medibook.vn', NULL, N'Phan Minh Dũng', N'0321000306', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0307')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0307', N'khachhang.0307@medibook.vn', NULL, N'Đặng Anh Khánh', N'0351000307', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0308')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0308', N'khachhang.0308@medibook.vn', NULL, N'Hồ Hoàng Nhi', N'0701000308', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0309')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0309', N'khachhang.0309@medibook.vn', NULL, N'Lý Thanh Tân', N'0831000309', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0310')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0310', N'khachhang.0310@medibook.vn', NULL, N'Lê Văn Trung', N'0901000310', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0311')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0311', N'khachhang.0311@medibook.vn', NULL, N'Huỳnh Gia Bình', N'0911000311', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0312')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0312', N'khachhang.0312@medibook.vn', NULL, N'Võ Quốc Hương', N'0931000312', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0313')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0313', N'khachhang.0313@medibook.vn', NULL, N'Đỗ Thị Nga', N'0961000313', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0314')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0314', N'khachhang.0314@medibook.vn', NULL, N'Dương Đức Tài', N'0971000314', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0315')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0315', N'khachhang.0315@medibook.vn', NULL, N'Trần Ngọc Trí', N'0981000315', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-14T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0316')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0316', N'khachhang.0316@medibook.vn', NULL, N'Hoàng Minh Yến', N'0321000316', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0317')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0317', N'khachhang.0317@medibook.vn', NULL, N'Vũ Anh Hòa', N'0351000317', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0318')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0318', N'khachhang.0318@medibook.vn', NULL, N'Bùi Hoàng My', N'0701000318', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0319')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0319', N'khachhang.0319@medibook.vn', NULL, N'Ngô Thanh Quỳnh', N'0831000319', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0320')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0320', N'khachhang.0320@medibook.vn', NULL, N'Nguyễn Văn Toàn', N'0901000320', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0321')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0321', N'khachhang.0321@medibook.vn', NULL, N'Phạm Gia Vinh', N'0911000321', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0322')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0322', N'khachhang.0322@medibook.vn', NULL, N'Phan Quốc Hân', N'0931000322', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0323')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0323', N'khachhang.0323@medibook.vn', NULL, N'Đặng Thị Mai', N'0961000323', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0324')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0324', N'khachhang.0324@medibook.vn', NULL, N'Hồ Đức Quân', N'0971000324', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0325')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0325', N'khachhang.0325@medibook.vn', NULL, N'Lý Ngọc Thủy', N'0981000325', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0326')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0326', N'khachhang.0326@medibook.vn', NULL, N'Lê Minh Vân', N'0321000326', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0327')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0327', N'khachhang.0327@medibook.vn', NULL, N'Huỳnh Anh Hà', N'0351000327', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-14T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0328')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0328', N'khachhang.0328@medibook.vn', NULL, N'Võ Hoàng Linh', N'0701000328', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0329')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0329', N'khachhang.0329@medibook.vn', NULL, N'Đỗ Thanh Phúc', N'0831000329', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0330')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0330', N'khachhang.0330@medibook.vn', NULL, N'Dương Văn Thịnh', N'0901000330', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0331')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0331', N'khachhang.0331@medibook.vn', NULL, N'Trần Gia Tùng', N'0911000331', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0332')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0332', N'khachhang.0332@medibook.vn', NULL, N'Hoàng Quốc Dương', N'0931000332', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0333')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0333', N'khachhang.0333@medibook.vn', NULL, N'Vũ Thị Khoa', N'0961000333', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0334')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0334', N'khachhang.0334@medibook.vn', NULL, N'Bùi Đức Nhung', N'0971000334', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0335')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0335', N'khachhang.0335@medibook.vn', NULL, N'Ngô Ngọc Thảo', N'0981000335', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0336')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0336', N'khachhang.0336@medibook.vn', NULL, N'Nguyễn Minh Tú', N'0321000336', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0337')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0337', N'khachhang.0337@medibook.vn', NULL, N'Phạm Anh Châu', N'0351000337', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0338')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0338', N'khachhang.0338@medibook.vn', NULL, N'Phan Hoàng Khang', N'0701000338', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0339')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0339', N'khachhang.0339@medibook.vn', NULL, N'Đặng Thanh Ngọc', N'0831000339', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0340')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0340', N'khachhang.0340@medibook.vn', NULL, N'Hồ Văn Tâm', N'0901000340', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0341')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0341', N'khachhang.0341@medibook.vn', NULL, N'Lý Gia Trinh', N'0911000341', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0342')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0342', N'khachhang.0342@medibook.vn', NULL, N'Lê Quốc An', N'0931000342', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0343')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0343', N'khachhang.0343@medibook.vn', NULL, N'Huỳnh Thị Hùng', N'0961000343', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0344')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0344', N'khachhang.0344@medibook.vn', NULL, N'Võ Đức Nam', N'0971000344', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0345')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0345', N'khachhang.0345@medibook.vn', NULL, N'Đỗ Ngọc Sơn', N'0981000345', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0346')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0346', N'khachhang.0346@medibook.vn', NULL, N'Dương Minh Trang', N'0321000346', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0347')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0347', N'khachhang.0347@medibook.vn', NULL, N'Trần Anh Vy', N'0351000347', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0348')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0348', N'khachhang.0348@medibook.vn', NULL, N'Hoàng Hoàng Hiếu', N'0701000348', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0349')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0349', N'khachhang.0349@medibook.vn', NULL, N'Vũ Thanh Minh', N'0831000349', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0350')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0350', N'khachhang.0350@medibook.vn', NULL, N'Bùi Văn Quang', N'0901000350', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-15T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0351')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0351', N'khachhang.0351@medibook.vn', NULL, N'Ngô Gia Tiên', N'0911000351', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-15T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0352')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0352', N'khachhang.0352@medibook.vn', NULL, N'Nguyễn Quốc Việt', N'0931000352', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0353')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0353', N'khachhang.0353@medibook.vn', NULL, N'Phạm Thị Hải', N'0961000353', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0354')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0354', N'khachhang.0354@medibook.vn', NULL, N'Phan Đức Long', N'0971000354', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0355')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0355', N'khachhang.0355@medibook.vn', NULL, N'Đặng Ngọc Phương', N'0981000355', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0356')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0356', N'khachhang.0356@medibook.vn', NULL, N'Hồ Minh Thu', N'0321000356', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0357')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0357', N'khachhang.0357@medibook.vn', NULL, N'Lý Anh Uyên', N'0351000357', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0358')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0358', N'khachhang.0358@medibook.vn', NULL, N'Lê Hoàng Giang', N'0701000358', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0359')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0359', N'khachhang.0359@medibook.vn', NULL, N'Huỳnh Thanh Lan', N'0831000359', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0360')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0360', N'khachhang.0360@medibook.vn', NULL, N'Võ Văn Phong', N'0901000360', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0361')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0361', N'khachhang.0361@medibook.vn', NULL, N'Đỗ Gia Thắng', N'0911000361', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0362')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0362', N'khachhang.0362@medibook.vn', NULL, N'Dương Quốc Tuấn', N'0931000362', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0363')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0363', N'khachhang.0363@medibook.vn', NULL, N'Trần Thị Dũng', N'0961000363', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0364')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0364', N'khachhang.0364@medibook.vn', NULL, N'Hoàng Đức Khánh', N'0971000364', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0365')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0365', N'khachhang.0365@medibook.vn', NULL, N'Vũ Ngọc Nhi', N'0981000365', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0366')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0366', N'khachhang.0366@medibook.vn', NULL, N'Bùi Minh Tân', N'0321000366', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0367')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0367', N'khachhang.0367@medibook.vn', NULL, N'Ngô Anh Trung', N'0351000367', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0368')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0368', N'khachhang.0368@medibook.vn', NULL, N'Nguyễn Hoàng Bình', N'0701000368', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0369')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0369', N'khachhang.0369@medibook.vn', NULL, N'Phạm Thanh Hương', N'0831000369', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0370')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0370', N'khachhang.0370@medibook.vn', NULL, N'Phan Văn Nga', N'0901000370', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0371')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0371', N'khachhang.0371@medibook.vn', NULL, N'Đặng Gia Tài', N'0911000371', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0372')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0372', N'khachhang.0372@medibook.vn', NULL, N'Hồ Quốc Trí', N'0931000372', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0373')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0373', N'khachhang.0373@medibook.vn', NULL, N'Lý Thị Yến', N'0961000373', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0374')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0374', N'khachhang.0374@medibook.vn', NULL, N'Lê Đức Hòa', N'0971000374', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0375')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0375', N'khachhang.0375@medibook.vn', NULL, N'Huỳnh Ngọc My', N'0981000375', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-16T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0376')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0376', N'khachhang.0376@medibook.vn', NULL, N'Võ Minh Quỳnh', N'0321000376', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0377')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0377', N'khachhang.0377@medibook.vn', NULL, N'Đỗ Anh Toàn', N'0351000377', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0378')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0378', N'khachhang.0378@medibook.vn', NULL, N'Dương Hoàng Vinh', N'0701000378', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0379')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0379', N'khachhang.0379@medibook.vn', NULL, N'Trần Thanh Hân', N'0831000379', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0380')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0380', N'khachhang.0380@medibook.vn', NULL, N'Hoàng Văn Mai', N'0901000380', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0381')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0381', N'khachhang.0381@medibook.vn', NULL, N'Vũ Gia Quân', N'0911000381', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0382')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0382', N'khachhang.0382@medibook.vn', NULL, N'Bùi Quốc Thủy', N'0931000382', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0383')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0383', N'khachhang.0383@medibook.vn', NULL, N'Ngô Thị Vân', N'0961000383', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0384')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0384', N'khachhang.0384@medibook.vn', NULL, N'Nguyễn Đức Hà', N'0971000384', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0385')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0385', N'khachhang.0385@medibook.vn', NULL, N'Phạm Ngọc Linh', N'0981000385', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-17T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0386')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0386', N'khachhang.0386@medibook.vn', NULL, N'Phan Minh Phúc', N'0321000386', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0387')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0387', N'khachhang.0387@medibook.vn', NULL, N'Đặng Anh Thịnh', N'0351000387', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0388')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0388', N'khachhang.0388@medibook.vn', NULL, N'Hồ Hoàng Tùng', N'0701000388', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0389')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0389', N'khachhang.0389@medibook.vn', NULL, N'Lý Thanh Dương', N'0831000389', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0390')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0390', N'khachhang.0390@medibook.vn', NULL, N'Lê Văn Khoa', N'0901000390', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0391')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0391', N'khachhang.0391@medibook.vn', NULL, N'Huỳnh Gia Nhung', N'0911000391', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0392')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0392', N'khachhang.0392@medibook.vn', NULL, N'Võ Quốc Thảo', N'0931000392', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0393')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0393', N'khachhang.0393@medibook.vn', NULL, N'Đỗ Thị Tú', N'0961000393', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0394')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0394', N'khachhang.0394@medibook.vn', NULL, N'Dương Đức Châu', N'0971000394', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0395')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0395', N'khachhang.0395@medibook.vn', NULL, N'Trần Ngọc Khang', N'0981000395', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0396')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0396', N'khachhang.0396@medibook.vn', NULL, N'Hoàng Minh Ngọc', N'0321000396', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0397')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0397', N'khachhang.0397@medibook.vn', NULL, N'Vũ Anh Tâm', N'0351000397', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0398')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0398', N'khachhang.0398@medibook.vn', NULL, N'Bùi Hoàng Trinh', N'0701000398', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0399')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0399', N'khachhang.0399@medibook.vn', NULL, N'Ngô Thanh An', N'0831000399', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-17T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0400')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0400', N'khachhang.0400@medibook.vn', NULL, N'Nguyễn Văn Hùng', N'0901000400', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0401')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0401', N'khachhang.0401@medibook.vn', NULL, N'Phạm Gia Nam', N'0911000401', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0402')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0402', N'khachhang.0402@medibook.vn', NULL, N'Phan Quốc Sơn', N'0931000402', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0403')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0403', N'khachhang.0403@medibook.vn', NULL, N'Đặng Thị Trang', N'0961000403', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0404')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0404', N'khachhang.0404@medibook.vn', NULL, N'Hồ Đức Vy', N'0971000404', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0405')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0405', N'khachhang.0405@medibook.vn', NULL, N'Lý Ngọc Hiếu', N'0981000405', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0406')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0406', N'khachhang.0406@medibook.vn', NULL, N'Lê Minh Minh', N'0321000406', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0407')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0407', N'khachhang.0407@medibook.vn', NULL, N'Huỳnh Anh Quang', N'0351000407', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0408')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0408', N'khachhang.0408@medibook.vn', NULL, N'Võ Hoàng Tiên', N'0701000408', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0409')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0409', N'khachhang.0409@medibook.vn', NULL, N'Đỗ Thanh Việt', N'0831000409', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0410')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0410', N'khachhang.0410@medibook.vn', NULL, N'Dương Văn Hải', N'0901000410', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0411')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0411', N'khachhang.0411@medibook.vn', NULL, N'Trần Gia Long', N'0911000411', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0412')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0412', N'khachhang.0412@medibook.vn', NULL, N'Hoàng Quốc Phương', N'0931000412', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0413')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0413', N'khachhang.0413@medibook.vn', NULL, N'Vũ Thị Thu', N'0961000413', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0414')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0414', N'khachhang.0414@medibook.vn', NULL, N'Bùi Đức Uyên', N'0971000414', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0415')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0415', N'khachhang.0415@medibook.vn', NULL, N'Ngô Ngọc Giang', N'0981000415', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0416')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0416', N'khachhang.0416@medibook.vn', NULL, N'Nguyễn Minh Lan', N'0321000416', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0417')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0417', N'khachhang.0417@medibook.vn', NULL, N'Phạm Anh Phong', N'0351000417', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0418')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0418', N'khachhang.0418@medibook.vn', NULL, N'Phan Hoàng Thắng', N'0701000418', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0419')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0419', N'khachhang.0419@medibook.vn', NULL, N'Đặng Thanh Tuấn', N'0831000419', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0420')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0420', N'khachhang.0420@medibook.vn', NULL, N'Hồ Văn Dũng', N'0901000420', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-18T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0421')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0421', N'khachhang.0421@medibook.vn', NULL, N'Lý Gia Khánh', N'0911000421', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0422')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0422', N'khachhang.0422@medibook.vn', NULL, N'Lê Quốc Nhi', N'0931000422', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0423')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0423', N'khachhang.0423@medibook.vn', NULL, N'Huỳnh Thị Tân', N'0961000423', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-18T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0424')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0424', N'khachhang.0424@medibook.vn', NULL, N'Võ Đức Trung', N'0971000424', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0425')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0425', N'khachhang.0425@medibook.vn', NULL, N'Đỗ Ngọc Bình', N'0981000425', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0426')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0426', N'khachhang.0426@medibook.vn', NULL, N'Dương Minh Hương', N'0321000426', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0427')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0427', N'khachhang.0427@medibook.vn', NULL, N'Trần Anh Nga', N'0351000427', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0428')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0428', N'khachhang.0428@medibook.vn', NULL, N'Hoàng Hoàng Tài', N'0701000428', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0429')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0429', N'khachhang.0429@medibook.vn', NULL, N'Vũ Thanh Trí', N'0831000429', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0430')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0430', N'khachhang.0430@medibook.vn', NULL, N'Bùi Văn Yến', N'0901000430', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0431')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0431', N'khachhang.0431@medibook.vn', NULL, N'Ngô Gia Hòa', N'0911000431', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0432')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0432', N'khachhang.0432@medibook.vn', NULL, N'Nguyễn Quốc My', N'0931000432', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0433')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0433', N'khachhang.0433@medibook.vn', NULL, N'Phạm Thị Quỳnh', N'0961000433', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0434')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0434', N'khachhang.0434@medibook.vn', NULL, N'Phan Đức Toàn', N'0971000434', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0435')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0435', N'khachhang.0435@medibook.vn', NULL, N'Đặng Ngọc Vinh', N'0981000435', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0436')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0436', N'khachhang.0436@medibook.vn', NULL, N'Hồ Minh Hân', N'0321000436', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0437')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0437', N'khachhang.0437@medibook.vn', NULL, N'Lý Anh Mai', N'0351000437', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0438')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0438', N'khachhang.0438@medibook.vn', NULL, N'Lê Hoàng Quân', N'0701000438', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0439')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0439', N'khachhang.0439@medibook.vn', NULL, N'Huỳnh Thanh Thủy', N'0831000439', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0440')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0440', N'khachhang.0440@medibook.vn', NULL, N'Võ Văn Vân', N'0901000440', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0441')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0441', N'khachhang.0441@medibook.vn', NULL, N'Đỗ Gia Hà', N'0911000441', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0442')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0442', N'khachhang.0442@medibook.vn', NULL, N'Dương Quốc Linh', N'0931000442', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0443')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0443', N'khachhang.0443@medibook.vn', NULL, N'Trần Thị Phúc', N'0961000443', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0444')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0444', N'khachhang.0444@medibook.vn', NULL, N'Hoàng Đức Thịnh', N'0971000444', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0445')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0445', N'khachhang.0445@medibook.vn', NULL, N'Vũ Ngọc Tùng', N'0981000445', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0446')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0446', N'khachhang.0446@medibook.vn', NULL, N'Bùi Minh Dương', N'0321000446', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0447')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0447', N'khachhang.0447@medibook.vn', NULL, N'Ngô Anh Khoa', N'0351000447', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-19T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0448')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0448', N'khachhang.0448@medibook.vn', NULL, N'Nguyễn Hoàng Nhung', N'0701000448', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0449')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0449', N'khachhang.0449@medibook.vn', NULL, N'Phạm Thanh Thảo', N'0831000449', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0450')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0450', N'khachhang.0450@medibook.vn', NULL, N'Phan Văn Tú', N'0901000450', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0451')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0451', N'khachhang.0451@medibook.vn', NULL, N'Đặng Gia Châu', N'0911000451', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0452')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0452', N'khachhang.0452@medibook.vn', NULL, N'Hồ Quốc Khang', N'0931000452', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0453')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0453', N'khachhang.0453@medibook.vn', NULL, N'Lý Thị Ngọc', N'0961000453', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0454')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0454', N'khachhang.0454@medibook.vn', NULL, N'Lê Đức Tâm', N'0971000454', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0455')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0455', N'khachhang.0455@medibook.vn', NULL, N'Huỳnh Ngọc Trinh', N'0981000455', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-20T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0456')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0456', N'khachhang.0456@medibook.vn', NULL, N'Võ Minh An', N'0321000456', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0457')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0457', N'khachhang.0457@medibook.vn', NULL, N'Đỗ Anh Hùng', N'0351000457', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0458')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0458', N'khachhang.0458@medibook.vn', NULL, N'Dương Hoàng Nam', N'0701000458', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0459')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0459', N'khachhang.0459@medibook.vn', NULL, N'Trần Thanh Sơn', N'0831000459', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0460')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0460', N'khachhang.0460@medibook.vn', NULL, N'Hoàng Văn Trang', N'0901000460', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0461')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0461', N'khachhang.0461@medibook.vn', NULL, N'Vũ Gia Vy', N'0911000461', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0462')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0462', N'khachhang.0462@medibook.vn', NULL, N'Bùi Quốc Hiếu', N'0931000462', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0463')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0463', N'khachhang.0463@medibook.vn', NULL, N'Ngô Thị Minh', N'0961000463', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0464')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0464', N'khachhang.0464@medibook.vn', NULL, N'Nguyễn Đức Quang', N'0971000464', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0465')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0465', N'khachhang.0465@medibook.vn', NULL, N'Phạm Ngọc Tiên', N'0981000465', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0466')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0466', N'khachhang.0466@medibook.vn', NULL, N'Phan Minh Việt', N'0321000466', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0467')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0467', N'khachhang.0467@medibook.vn', NULL, N'Đặng Anh Hải', N'0351000467', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0468')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0468', N'khachhang.0468@medibook.vn', NULL, N'Hồ Hoàng Long', N'0701000468', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0469')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0469', N'khachhang.0469@medibook.vn', NULL, N'Lý Thanh Phương', N'0831000469', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0470')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0470', N'khachhang.0470@medibook.vn', NULL, N'Lê Văn Thu', N'0901000470', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0471')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0471', N'khachhang.0471@medibook.vn', NULL, N'Huỳnh Gia Uyên', N'0911000471', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-20T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0472')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0472', N'khachhang.0472@medibook.vn', NULL, N'Võ Quốc Giang', N'0931000472', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0473')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0473', N'khachhang.0473@medibook.vn', NULL, N'Đỗ Thị Lan', N'0961000473', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0474')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0474', N'khachhang.0474@medibook.vn', NULL, N'Dương Đức Phong', N'0971000474', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0475')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0475', N'khachhang.0475@medibook.vn', NULL, N'Trần Ngọc Thắng', N'0981000475', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0476')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0476', N'khachhang.0476@medibook.vn', NULL, N'Hoàng Minh Tuấn', N'0321000476', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0477')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0477', N'khachhang.0477@medibook.vn', NULL, N'Vũ Anh Dũng', N'0351000477', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0478')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0478', N'khachhang.0478@medibook.vn', NULL, N'Bùi Hoàng Khánh', N'0701000478', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0479')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0479', N'khachhang.0479@medibook.vn', NULL, N'Ngô Thanh Nhi', N'0831000479', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0480')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0480', N'khachhang.0480@medibook.vn', NULL, N'Nguyễn Văn Tân', N'0901000480', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0481')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0481', N'khachhang.0481@medibook.vn', NULL, N'Phạm Gia Trung', N'0911000481', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0482')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0482', N'khachhang.0482@medibook.vn', NULL, N'Phan Quốc Bình', N'0931000482', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0483')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0483', N'khachhang.0483@medibook.vn', NULL, N'Đặng Thị Hương', N'0961000483', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0484')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0484', N'khachhang.0484@medibook.vn', NULL, N'Hồ Đức Nga', N'0971000484', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0485')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0485', N'khachhang.0485@medibook.vn', NULL, N'Lý Ngọc Tài', N'0981000485', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0486')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0486', N'khachhang.0486@medibook.vn', NULL, N'Lê Minh Trí', N'0321000486', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0487')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0487', N'khachhang.0487@medibook.vn', NULL, N'Huỳnh Anh Yến', N'0351000487', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0488')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0488', N'khachhang.0488@medibook.vn', NULL, N'Võ Hoàng Hòa', N'0701000488', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0489')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0489', N'khachhang.0489@medibook.vn', NULL, N'Đỗ Thanh My', N'0831000489', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0490')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0490', N'khachhang.0490@medibook.vn', NULL, N'Dương Văn Quỳnh', N'0901000490', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-21T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0491')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0491', N'khachhang.0491@medibook.vn', NULL, N'Trần Gia Toàn', N'0911000491', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0492')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0492', N'khachhang.0492@medibook.vn', NULL, N'Hoàng Quốc Vinh', N'0931000492', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0493')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0493', N'khachhang.0493@medibook.vn', NULL, N'Vũ Thị Hân', N'0961000493', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0494')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0494', N'khachhang.0494@medibook.vn', NULL, N'Bùi Đức Mai', N'0971000494', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0495')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0495', N'khachhang.0495@medibook.vn', NULL, N'Ngô Ngọc Quân', N'0981000495', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-21T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0496')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0496', N'khachhang.0496@medibook.vn', NULL, N'Nguyễn Minh Thủy', N'0321000496', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0497')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0497', N'khachhang.0497@medibook.vn', NULL, N'Phạm Anh Vân', N'0351000497', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0498')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0498', N'khachhang.0498@medibook.vn', NULL, N'Phan Hoàng Hà', N'0701000498', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0499')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0499', N'khachhang.0499@medibook.vn', NULL, N'Đặng Thanh Linh', N'0831000499', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0500')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0500', N'khachhang.0500@medibook.vn', NULL, N'Hồ Văn Phúc', N'0901000500', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0501')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0501', N'khachhang.0501@medibook.vn', NULL, N'Lý Gia Thịnh', N'0911000501', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0502')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0502', N'khachhang.0502@medibook.vn', NULL, N'Lê Quốc Tùng', N'0931000502', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0503')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0503', N'khachhang.0503@medibook.vn', NULL, N'Huỳnh Thị Dương', N'0961000503', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0504')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0504', N'khachhang.0504@medibook.vn', NULL, N'Võ Đức Khoa', N'0971000504', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0505')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0505', N'khachhang.0505@medibook.vn', NULL, N'Đỗ Ngọc Nhung', N'0981000505', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0506')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0506', N'khachhang.0506@medibook.vn', NULL, N'Dương Minh Thảo', N'0321000506', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0507')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0507', N'khachhang.0507@medibook.vn', NULL, N'Trần Anh Tú', N'0351000507', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0508')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0508', N'khachhang.0508@medibook.vn', NULL, N'Hoàng Hoàng Châu', N'0701000508', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0509')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0509', N'khachhang.0509@medibook.vn', NULL, N'Vũ Thanh Khang', N'0831000509', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0510')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0510', N'khachhang.0510@medibook.vn', NULL, N'Bùi Văn Ngọc', N'0901000510', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0511')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0511', N'khachhang.0511@medibook.vn', NULL, N'Ngô Gia Tâm', N'0911000511', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0512')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0512', N'khachhang.0512@medibook.vn', NULL, N'Nguyễn Quốc Trinh', N'0931000512', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0513')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0513', N'khachhang.0513@medibook.vn', NULL, N'Phạm Thị An', N'0961000513', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0514')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0514', N'khachhang.0514@medibook.vn', NULL, N'Phan Đức Hùng', N'0971000514', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0515')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0515', N'khachhang.0515@medibook.vn', NULL, N'Đặng Ngọc Nam', N'0981000515', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0516')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0516', N'khachhang.0516@medibook.vn', NULL, N'Hồ Minh Sơn', N'0321000516', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0517')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0517', N'khachhang.0517@medibook.vn', NULL, N'Lý Anh Trang', N'0351000517', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0518')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0518', N'khachhang.0518@medibook.vn', NULL, N'Lê Hoàng Vy', N'0701000518', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0519')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0519', N'khachhang.0519@medibook.vn', NULL, N'Huỳnh Thanh Hiếu', N'0831000519', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-22T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0520')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0520', N'khachhang.0520@medibook.vn', NULL, N'Võ Văn Minh', N'0901000520', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0521')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0521', N'khachhang.0521@medibook.vn', NULL, N'Đỗ Gia Quang', N'0911000521', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0522')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0522', N'khachhang.0522@medibook.vn', NULL, N'Dương Quốc Tiên', N'0931000522', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0523')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0523', N'khachhang.0523@medibook.vn', NULL, N'Trần Thị Việt', N'0961000523', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0524')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0524', N'khachhang.0524@medibook.vn', NULL, N'Hoàng Đức Hải', N'0971000524', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0525')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0525', N'khachhang.0525@medibook.vn', NULL, N'Vũ Ngọc Long', N'0981000525', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-23T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0526')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0526', N'khachhang.0526@medibook.vn', NULL, N'Bùi Minh Phương', N'0321000526', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0527')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0527', N'khachhang.0527@medibook.vn', NULL, N'Ngô Anh Thu', N'0351000527', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0528')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0528', N'khachhang.0528@medibook.vn', NULL, N'Nguyễn Hoàng Uyên', N'0701000528', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0529')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0529', N'khachhang.0529@medibook.vn', NULL, N'Phạm Thanh Giang', N'0831000529', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0530')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0530', N'khachhang.0530@medibook.vn', NULL, N'Phan Văn Lan', N'0901000530', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0531')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0531', N'khachhang.0531@medibook.vn', NULL, N'Đặng Gia Phong', N'0911000531', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0532')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0532', N'khachhang.0532@medibook.vn', NULL, N'Hồ Quốc Thắng', N'0931000532', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0533')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0533', N'khachhang.0533@medibook.vn', NULL, N'Lý Thị Tuấn', N'0961000533', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0534')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0534', N'khachhang.0534@medibook.vn', NULL, N'Lê Đức Dũng', N'0971000534', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0535')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0535', N'khachhang.0535@medibook.vn', NULL, N'Huỳnh Ngọc Khánh', N'0981000535', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0536')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0536', N'khachhang.0536@medibook.vn', NULL, N'Võ Minh Nhi', N'0321000536', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0537')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0537', N'khachhang.0537@medibook.vn', NULL, N'Đỗ Anh Tân', N'0351000537', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0538')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0538', N'khachhang.0538@medibook.vn', NULL, N'Dương Hoàng Trung', N'0701000538', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0539')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0539', N'khachhang.0539@medibook.vn', NULL, N'Trần Thanh Bình', N'0831000539', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0540')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0540', N'khachhang.0540@medibook.vn', NULL, N'Hoàng Văn Hương', N'0901000540', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0541')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0541', N'khachhang.0541@medibook.vn', NULL, N'Vũ Gia Nga', N'0911000541', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0542')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0542', N'khachhang.0542@medibook.vn', NULL, N'Bùi Quốc Tài', N'0931000542', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0543')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0543', N'khachhang.0543@medibook.vn', NULL, N'Ngô Thị Trí', N'0961000543', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-23T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0544')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0544', N'khachhang.0544@medibook.vn', NULL, N'Nguyễn Đức Yến', N'0971000544', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0545')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0545', N'khachhang.0545@medibook.vn', NULL, N'Phạm Ngọc Hòa', N'0981000545', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0546')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0546', N'khachhang.0546@medibook.vn', NULL, N'Phan Minh My', N'0321000546', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0547')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0547', N'khachhang.0547@medibook.vn', NULL, N'Đặng Anh Quỳnh', N'0351000547', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0548')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0548', N'khachhang.0548@medibook.vn', NULL, N'Hồ Hoàng Toàn', N'0701000548', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0549')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0549', N'khachhang.0549@medibook.vn', NULL, N'Lý Thanh Vinh', N'0831000549', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0550')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0550', N'khachhang.0550@medibook.vn', NULL, N'Lê Văn Hân', N'0901000550', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0551')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0551', N'khachhang.0551@medibook.vn', NULL, N'Huỳnh Gia Mai', N'0911000551', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0552')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0552', N'khachhang.0552@medibook.vn', NULL, N'Võ Quốc Quân', N'0931000552', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0553')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0553', N'khachhang.0553@medibook.vn', NULL, N'Đỗ Thị Thủy', N'0961000553', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0554')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0554', N'khachhang.0554@medibook.vn', NULL, N'Dương Đức Vân', N'0971000554', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0555')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0555', N'khachhang.0555@medibook.vn', NULL, N'Trần Ngọc Hà', N'0981000555', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0556')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0556', N'khachhang.0556@medibook.vn', NULL, N'Hoàng Minh Linh', N'0321000556', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0557')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0557', N'khachhang.0557@medibook.vn', NULL, N'Vũ Anh Phúc', N'0351000557', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0558')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0558', N'khachhang.0558@medibook.vn', NULL, N'Bùi Hoàng Thịnh', N'0701000558', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0559')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0559', N'khachhang.0559@medibook.vn', NULL, N'Ngô Thanh Tùng', N'0831000559', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0560')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0560', N'khachhang.0560@medibook.vn', NULL, N'Nguyễn Văn Dương', N'0901000560', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-24T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0561')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0561', N'khachhang.0561@medibook.vn', NULL, N'Phạm Gia Khoa', N'0911000561', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0562')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0562', N'khachhang.0562@medibook.vn', NULL, N'Phan Quốc Nhung', N'0931000562', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0563')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0563', N'khachhang.0563@medibook.vn', NULL, N'Đặng Thị Thảo', N'0961000563', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0564')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0564', N'khachhang.0564@medibook.vn', NULL, N'Hồ Đức Tú', N'0971000564', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0565')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0565', N'khachhang.0565@medibook.vn', NULL, N'Lý Ngọc Châu', N'0981000565', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0566')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0566', N'khachhang.0566@medibook.vn', NULL, N'Lê Minh Khang', N'0321000566', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0567')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0567', N'khachhang.0567@medibook.vn', NULL, N'Huỳnh Anh Ngọc', N'0351000567', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-24T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0568')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0568', N'khachhang.0568@medibook.vn', NULL, N'Võ Hoàng Tâm', N'0701000568', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0569')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0569', N'khachhang.0569@medibook.vn', NULL, N'Đỗ Thanh Trinh', N'0831000569', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0570')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0570', N'khachhang.0570@medibook.vn', NULL, N'Dương Văn An', N'0901000570', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0571')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0571', N'khachhang.0571@medibook.vn', NULL, N'Trần Gia Hùng', N'0911000571', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0572')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0572', N'khachhang.0572@medibook.vn', NULL, N'Hoàng Quốc Nam', N'0931000572', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0573')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0573', N'khachhang.0573@medibook.vn', NULL, N'Vũ Thị Sơn', N'0961000573', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0574')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0574', N'khachhang.0574@medibook.vn', NULL, N'Bùi Đức Trang', N'0971000574', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0575')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0575', N'khachhang.0575@medibook.vn', NULL, N'Ngô Ngọc Vy', N'0981000575', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0576')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0576', N'khachhang.0576@medibook.vn', NULL, N'Nguyễn Minh Hiếu', N'0321000576', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0577')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0577', N'khachhang.0577@medibook.vn', NULL, N'Phạm Anh Minh', N'0351000577', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0578')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0578', N'khachhang.0578@medibook.vn', NULL, N'Phan Hoàng Quang', N'0701000578', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0579')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0579', N'khachhang.0579@medibook.vn', NULL, N'Đặng Thanh Tiên', N'0831000579', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0580')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0580', N'khachhang.0580@medibook.vn', NULL, N'Hồ Văn Việt', N'0901000580', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0581')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0581', N'khachhang.0581@medibook.vn', NULL, N'Lý Gia Hải', N'0911000581', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0582')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0582', N'khachhang.0582@medibook.vn', NULL, N'Lê Quốc Long', N'0931000582', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0583')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0583', N'khachhang.0583@medibook.vn', NULL, N'Huỳnh Thị Phương', N'0961000583', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0584')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0584', N'khachhang.0584@medibook.vn', NULL, N'Võ Đức Thu', N'0971000584', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0585')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0585', N'khachhang.0585@medibook.vn', NULL, N'Đỗ Ngọc Uyên', N'0981000585', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0586')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0586', N'khachhang.0586@medibook.vn', NULL, N'Dương Minh Giang', N'0321000586', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0587')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0587', N'khachhang.0587@medibook.vn', NULL, N'Trần Anh Lan', N'0351000587', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0588')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0588', N'khachhang.0588@medibook.vn', NULL, N'Hoàng Hoàng Phong', N'0701000588', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0589')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0589', N'khachhang.0589@medibook.vn', NULL, N'Vũ Thanh Thắng', N'0831000589', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0590')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0590', N'khachhang.0590@medibook.vn', NULL, N'Bùi Văn Tuấn', N'0901000590', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0591')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0591', N'khachhang.0591@medibook.vn', NULL, N'Ngô Gia Dũng', N'0911000591', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-25T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0592')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0592', N'khachhang.0592@medibook.vn', NULL, N'Nguyễn Quốc Khánh', N'0931000592', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0593')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0593', N'khachhang.0593@medibook.vn', NULL, N'Phạm Thị Nhi', N'0961000593', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0594')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0594', N'khachhang.0594@medibook.vn', NULL, N'Phan Đức Tân', N'0971000594', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0595')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0595', N'khachhang.0595@medibook.vn', NULL, N'Đặng Ngọc Trung', N'0981000595', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-26T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0596')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0596', N'khachhang.0596@medibook.vn', NULL, N'Hồ Minh Bình', N'0321000596', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0597')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0597', N'khachhang.0597@medibook.vn', NULL, N'Lý Anh Hương', N'0351000597', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0598')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0598', N'khachhang.0598@medibook.vn', NULL, N'Lê Hoàng Nga', N'0701000598', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0599')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0599', N'khachhang.0599@medibook.vn', NULL, N'Huỳnh Thanh Tài', N'0831000599', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0600')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0600', N'khachhang.0600@medibook.vn', NULL, N'Võ Văn Trí', N'0901000600', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0601')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0601', N'khachhang.0601@medibook.vn', NULL, N'Đỗ Gia Yến', N'0911000601', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0602')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0602', N'khachhang.0602@medibook.vn', NULL, N'Dương Quốc Hòa', N'0931000602', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0603')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0603', N'khachhang.0603@medibook.vn', NULL, N'Trần Thị My', N'0961000603', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0604')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0604', N'khachhang.0604@medibook.vn', NULL, N'Hoàng Đức Quỳnh', N'0971000604', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0605')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0605', N'khachhang.0605@medibook.vn', NULL, N'Vũ Ngọc Toàn', N'0981000605', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0606')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0606', N'khachhang.0606@medibook.vn', NULL, N'Bùi Minh Vinh', N'0321000606', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0607')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0607', N'khachhang.0607@medibook.vn', NULL, N'Ngô Anh Hân', N'0351000607', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0608')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0608', N'khachhang.0608@medibook.vn', NULL, N'Nguyễn Hoàng Mai', N'0701000608', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0609')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0609', N'khachhang.0609@medibook.vn', NULL, N'Phạm Thanh Quân', N'0831000609', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0610')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0610', N'khachhang.0610@medibook.vn', NULL, N'Phan Văn Thủy', N'0901000610', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0611')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0611', N'khachhang.0611@medibook.vn', NULL, N'Đặng Gia Vân', N'0911000611', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0612')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0612', N'khachhang.0612@medibook.vn', NULL, N'Hồ Quốc Hà', N'0931000612', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0613')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0613', N'khachhang.0613@medibook.vn', NULL, N'Lý Thị Linh', N'0961000613', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0614')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0614', N'khachhang.0614@medibook.vn', NULL, N'Lê Đức Phúc', N'0971000614', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0615')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0615', N'khachhang.0615@medibook.vn', NULL, N'Huỳnh Ngọc Thịnh', N'0981000615', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-26T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0616')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0616', N'khachhang.0616@medibook.vn', NULL, N'Võ Minh Tùng', N'0321000616', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0617')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0617', N'khachhang.0617@medibook.vn', NULL, N'Đỗ Anh Dương', N'0351000617', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0618')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0618', N'khachhang.0618@medibook.vn', NULL, N'Dương Hoàng Khoa', N'0701000618', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0619')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0619', N'khachhang.0619@medibook.vn', NULL, N'Trần Thanh Nhung', N'0831000619', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0620')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0620', N'khachhang.0620@medibook.vn', NULL, N'Hoàng Văn Thảo', N'0901000620', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0621')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0621', N'khachhang.0621@medibook.vn', NULL, N'Vũ Gia Tú', N'0911000621', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0622')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0622', N'khachhang.0622@medibook.vn', NULL, N'Bùi Quốc Châu', N'0931000622', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0623')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0623', N'khachhang.0623@medibook.vn', NULL, N'Ngô Thị Khang', N'0961000623', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0624')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0624', N'khachhang.0624@medibook.vn', NULL, N'Nguyễn Đức Ngọc', N'0971000624', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0625')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0625', N'khachhang.0625@medibook.vn', NULL, N'Phạm Ngọc Tâm', N'0981000625', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0626')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0626', N'khachhang.0626@medibook.vn', NULL, N'Phan Minh Trinh', N'0321000626', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0627')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0627', N'khachhang.0627@medibook.vn', NULL, N'Đặng Anh An', N'0351000627', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0628')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0628', N'khachhang.0628@medibook.vn', NULL, N'Hồ Hoàng Hùng', N'0701000628', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0629')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0629', N'khachhang.0629@medibook.vn', NULL, N'Lý Thanh Nam', N'0831000629', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0630')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0630', N'khachhang.0630@medibook.vn', NULL, N'Lê Văn Sơn', N'0901000630', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-27T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0631')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0631', N'khachhang.0631@medibook.vn', NULL, N'Huỳnh Gia Trang', N'0911000631', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0632')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0632', N'khachhang.0632@medibook.vn', NULL, N'Võ Quốc Vy', N'0931000632', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0633')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0633', N'khachhang.0633@medibook.vn', NULL, N'Đỗ Thị Hiếu', N'0961000633', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0634')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0634', N'khachhang.0634@medibook.vn', NULL, N'Dương Đức Minh', N'0971000634', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0635')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0635', N'khachhang.0635@medibook.vn', NULL, N'Trần Ngọc Quang', N'0981000635', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0636')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0636', N'khachhang.0636@medibook.vn', NULL, N'Hoàng Minh Tiên', N'0321000636', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0637')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0637', N'khachhang.0637@medibook.vn', NULL, N'Vũ Anh Việt', N'0351000637', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0638')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0638', N'khachhang.0638@medibook.vn', NULL, N'Bùi Hoàng Hải', N'0701000638', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0639')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0639', N'khachhang.0639@medibook.vn', NULL, N'Ngô Thanh Long', N'0831000639', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-27T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0640')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0640', N'khachhang.0640@medibook.vn', NULL, N'Nguyễn Văn Phương', N'0901000640', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0641')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0641', N'khachhang.0641@medibook.vn', NULL, N'Phạm Gia Thu', N'0911000641', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0642')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0642', N'khachhang.0642@medibook.vn', NULL, N'Phan Quốc Uyên', N'0931000642', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0643')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0643', N'khachhang.0643@medibook.vn', NULL, N'Đặng Thị Giang', N'0961000643', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0644')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0644', N'khachhang.0644@medibook.vn', NULL, N'Hồ Đức Lan', N'0971000644', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0645')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0645', N'khachhang.0645@medibook.vn', NULL, N'Lý Ngọc Phong', N'0981000645', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0646')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0646', N'khachhang.0646@medibook.vn', NULL, N'Lê Minh Thắng', N'0321000646', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0647')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0647', N'khachhang.0647@medibook.vn', NULL, N'Huỳnh Anh Tuấn', N'0351000647', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0648')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0648', N'khachhang.0648@medibook.vn', NULL, N'Võ Hoàng Dũng', N'0701000648', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0649')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0649', N'khachhang.0649@medibook.vn', NULL, N'Đỗ Thanh Khánh', N'0831000649', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0650')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0650', N'khachhang.0650@medibook.vn', NULL, N'Dương Văn Nhi', N'0901000650', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0651')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0651', N'khachhang.0651@medibook.vn', NULL, N'Trần Gia Tân', N'0911000651', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0652')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0652', N'khachhang.0652@medibook.vn', NULL, N'Hoàng Quốc Trung', N'0931000652', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0653')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0653', N'khachhang.0653@medibook.vn', NULL, N'Vũ Thị Bình', N'0961000653', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0654')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0654', N'khachhang.0654@medibook.vn', NULL, N'Bùi Đức Hương', N'0971000654', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0655')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0655', N'khachhang.0655@medibook.vn', NULL, N'Ngô Ngọc Nga', N'0981000655', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0656')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0656', N'khachhang.0656@medibook.vn', NULL, N'Nguyễn Minh Tài', N'0321000656', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0657')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0657', N'khachhang.0657@medibook.vn', NULL, N'Phạm Anh Trí', N'0351000657', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0658')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0658', N'khachhang.0658@medibook.vn', NULL, N'Phan Hoàng Yến', N'0701000658', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0659')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0659', N'khachhang.0659@medibook.vn', NULL, N'Đặng Thanh Hòa', N'0831000659', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0660')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0660', N'khachhang.0660@medibook.vn', NULL, N'Hồ Văn My', N'0901000660', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0661')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0661', N'khachhang.0661@medibook.vn', NULL, N'Lý Gia Quỳnh', N'0911000661', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0662')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0662', N'khachhang.0662@medibook.vn', NULL, N'Lê Quốc Toàn', N'0931000662', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0663')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0663', N'khachhang.0663@medibook.vn', NULL, N'Huỳnh Thị Vinh', N'0961000663', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-28T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0664')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0664', N'khachhang.0664@medibook.vn', NULL, N'Võ Đức Hân', N'0971000664', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0665')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0665', N'khachhang.0665@medibook.vn', NULL, N'Đỗ Ngọc Mai', N'0981000665', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-29T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0666')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0666', N'khachhang.0666@medibook.vn', NULL, N'Dương Minh Quân', N'0321000666', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0667')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0667', N'khachhang.0667@medibook.vn', NULL, N'Trần Anh Thủy', N'0351000667', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0668')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0668', N'khachhang.0668@medibook.vn', NULL, N'Hoàng Hoàng Vân', N'0701000668', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0669')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0669', N'khachhang.0669@medibook.vn', NULL, N'Vũ Thanh Hà', N'0831000669', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0670')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0670', N'khachhang.0670@medibook.vn', NULL, N'Bùi Văn Linh', N'0901000670', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0671')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0671', N'khachhang.0671@medibook.vn', NULL, N'Ngô Gia Phúc', N'0911000671', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0672')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0672', N'khachhang.0672@medibook.vn', NULL, N'Nguyễn Quốc Thịnh', N'0931000672', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0673')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0673', N'khachhang.0673@medibook.vn', NULL, N'Phạm Thị Tùng', N'0961000673', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0674')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0674', N'khachhang.0674@medibook.vn', NULL, N'Phan Đức Dương', N'0971000674', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0675')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0675', N'khachhang.0675@medibook.vn', NULL, N'Đặng Ngọc Khoa', N'0981000675', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0676')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0676', N'khachhang.0676@medibook.vn', NULL, N'Hồ Minh Nhung', N'0321000676', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0677')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0677', N'khachhang.0677@medibook.vn', NULL, N'Lý Anh Thảo', N'0351000677', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0678')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0678', N'khachhang.0678@medibook.vn', NULL, N'Lê Hoàng Tú', N'0701000678', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0679')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0679', N'khachhang.0679@medibook.vn', NULL, N'Huỳnh Thanh Châu', N'0831000679', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0680')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0680', N'khachhang.0680@medibook.vn', NULL, N'Võ Văn Khang', N'0901000680', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0681')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0681', N'khachhang.0681@medibook.vn', NULL, N'Đỗ Gia Ngọc', N'0911000681', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0682')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0682', N'khachhang.0682@medibook.vn', NULL, N'Dương Quốc Tâm', N'0931000682', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0683')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0683', N'khachhang.0683@medibook.vn', NULL, N'Trần Thị Trinh', N'0961000683', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0684')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0684', N'khachhang.0684@medibook.vn', NULL, N'Hoàng Đức An', N'0971000684', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0685')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0685', N'khachhang.0685@medibook.vn', NULL, N'Vũ Ngọc Hùng', N'0981000685', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0686')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0686', N'khachhang.0686@medibook.vn', NULL, N'Bùi Minh Nam', N'0321000686', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0687')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0687', N'khachhang.0687@medibook.vn', NULL, N'Ngô Anh Sơn', N'0351000687', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-29T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0688')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0688', N'khachhang.0688@medibook.vn', NULL, N'Nguyễn Hoàng Trang', N'0701000688', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0689')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0689', N'khachhang.0689@medibook.vn', NULL, N'Phạm Thanh Vy', N'0831000689', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0690')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0690', N'khachhang.0690@medibook.vn', NULL, N'Phan Văn Hiếu', N'0901000690', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0691')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0691', N'khachhang.0691@medibook.vn', NULL, N'Đặng Gia Minh', N'0911000691', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0692')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0692', N'khachhang.0692@medibook.vn', NULL, N'Hồ Quốc Quang', N'0931000692', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0693')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0693', N'khachhang.0693@medibook.vn', NULL, N'Lý Thị Tiên', N'0961000693', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0694')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0694', N'khachhang.0694@medibook.vn', NULL, N'Lê Đức Việt', N'0971000694', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0695')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0695', N'khachhang.0695@medibook.vn', NULL, N'Huỳnh Ngọc Hải', N'0981000695', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0696')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0696', N'khachhang.0696@medibook.vn', NULL, N'Võ Minh Long', N'0321000696', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0697')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0697', N'khachhang.0697@medibook.vn', NULL, N'Đỗ Anh Phương', N'0351000697', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0698')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0698', N'khachhang.0698@medibook.vn', NULL, N'Dương Hoàng Thu', N'0701000698', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0699')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0699', N'khachhang.0699@medibook.vn', NULL, N'Trần Thanh Uyên', N'0831000699', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0700')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0700', N'khachhang.0700@medibook.vn', NULL, N'Hoàng Văn Giang', N'0901000700', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-30T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0701')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0701', N'khachhang.0701@medibook.vn', NULL, N'Vũ Gia Lan', N'0911000701', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0702')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0702', N'khachhang.0702@medibook.vn', NULL, N'Bùi Quốc Phong', N'0931000702', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0703')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0703', N'khachhang.0703@medibook.vn', NULL, N'Ngô Thị Thắng', N'0961000703', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0704')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0704', N'khachhang.0704@medibook.vn', NULL, N'Nguyễn Đức Tuấn', N'0971000704', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0705')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0705', N'khachhang.0705@medibook.vn', NULL, N'Phạm Ngọc Dũng', N'0981000705', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0706')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0706', N'khachhang.0706@medibook.vn', NULL, N'Phan Minh Khánh', N'0321000706', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0707')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0707', N'khachhang.0707@medibook.vn', NULL, N'Đặng Anh Nhi', N'0351000707', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0708')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0708', N'khachhang.0708@medibook.vn', NULL, N'Hồ Hoàng Tân', N'0701000708', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0709')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0709', N'khachhang.0709@medibook.vn', NULL, N'Lý Thanh Trung', N'0831000709', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0710')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0710', N'khachhang.0710@medibook.vn', NULL, N'Lê Văn Bình', N'0901000710', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0711')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0711', N'khachhang.0711@medibook.vn', NULL, N'Huỳnh Gia Hương', N'0911000711', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-30T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0712')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0712', N'khachhang.0712@medibook.vn', NULL, N'Võ Quốc Nga', N'0931000712', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0713')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0713', N'khachhang.0713@medibook.vn', NULL, N'Đỗ Thị Tài', N'0961000713', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0714')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0714', N'khachhang.0714@medibook.vn', NULL, N'Dương Đức Trí', N'0971000714', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0715')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0715', N'khachhang.0715@medibook.vn', NULL, N'Trần Ngọc Yến', N'0981000715', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0716')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0716', N'khachhang.0716@medibook.vn', NULL, N'Hoàng Minh Hòa', N'0321000716', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0717')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0717', N'khachhang.0717@medibook.vn', NULL, N'Vũ Anh My', N'0351000717', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0718')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0718', N'khachhang.0718@medibook.vn', NULL, N'Bùi Hoàng Quỳnh', N'0701000718', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0719')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0719', N'khachhang.0719@medibook.vn', NULL, N'Ngô Thanh Toàn', N'0831000719', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0720')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0720', N'khachhang.0720@medibook.vn', NULL, N'Nguyễn Văn Vinh', N'0901000720', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0721')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0721', N'khachhang.0721@medibook.vn', NULL, N'Phạm Gia Hân', N'0911000721', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0722')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0722', N'khachhang.0722@medibook.vn', NULL, N'Phan Quốc Mai', N'0931000722', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0723')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0723', N'khachhang.0723@medibook.vn', NULL, N'Đặng Thị Quân', N'0961000723', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0724')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0724', N'khachhang.0724@medibook.vn', NULL, N'Hồ Đức Thủy', N'0971000724', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0725')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0725', N'khachhang.0725@medibook.vn', NULL, N'Lý Ngọc Vân', N'0981000725', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0726')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0726', N'khachhang.0726@medibook.vn', NULL, N'Lê Minh Hà', N'0321000726', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0727')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0727', N'khachhang.0727@medibook.vn', NULL, N'Huỳnh Anh Linh', N'0351000727', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0728')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0728', N'khachhang.0728@medibook.vn', NULL, N'Võ Hoàng Phúc', N'0701000728', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0729')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0729', N'khachhang.0729@medibook.vn', NULL, N'Đỗ Thanh Thịnh', N'0831000729', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0730')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0730', N'khachhang.0730@medibook.vn', NULL, N'Dương Văn Tùng', N'0901000730', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0731')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0731', N'khachhang.0731@medibook.vn', NULL, N'Trần Gia Dương', N'0911000731', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0732')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0732', N'khachhang.0732@medibook.vn', NULL, N'Hoàng Quốc Khoa', N'0931000732', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0733')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0733', N'khachhang.0733@medibook.vn', NULL, N'Vũ Thị Nhung', N'0961000733', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0734')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0734', N'khachhang.0734@medibook.vn', NULL, N'Bùi Đức Thảo', N'0971000734', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-01-31T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0735')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0735', N'khachhang.0735@medibook.vn', NULL, N'Ngô Ngọc Tú', N'0981000735', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-01-31T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0736')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0736', N'khachhang.0736@medibook.vn', NULL, N'Nguyễn Minh Châu', N'0321000736', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0737')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0737', N'khachhang.0737@medibook.vn', NULL, N'Phạm Anh Khang', N'0351000737', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0738')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0738', N'khachhang.0738@medibook.vn', NULL, N'Phan Hoàng Ngọc', N'0701000738', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0739')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0739', N'khachhang.0739@medibook.vn', NULL, N'Đặng Thanh Tâm', N'0831000739', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0740')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0740', N'khachhang.0740@medibook.vn', NULL, N'Hồ Văn Trinh', N'0901000740', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0741')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0741', N'khachhang.0741@medibook.vn', NULL, N'Lý Gia An', N'0911000741', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0742')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0742', N'khachhang.0742@medibook.vn', NULL, N'Lê Quốc Hùng', N'0931000742', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0743')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0743', N'khachhang.0743@medibook.vn', NULL, N'Huỳnh Thị Nam', N'0961000743', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0744')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0744', N'khachhang.0744@medibook.vn', NULL, N'Võ Đức Sơn', N'0971000744', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0745')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0745', N'khachhang.0745@medibook.vn', NULL, N'Đỗ Ngọc Trang', N'0981000745', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0746')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0746', N'khachhang.0746@medibook.vn', NULL, N'Dương Minh Vy', N'0321000746', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0747')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0747', N'khachhang.0747@medibook.vn', NULL, N'Trần Anh Hiếu', N'0351000747', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0748')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0748', N'khachhang.0748@medibook.vn', NULL, N'Hoàng Hoàng Minh', N'0701000748', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0749')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0749', N'khachhang.0749@medibook.vn', NULL, N'Vũ Thanh Quang', N'0831000749', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0750')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0750', N'khachhang.0750@medibook.vn', NULL, N'Bùi Văn Tiên', N'0901000750', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0751')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0751', N'khachhang.0751@medibook.vn', NULL, N'Ngô Gia Việt', N'0911000751', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0752')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0752', N'khachhang.0752@medibook.vn', NULL, N'Nguyễn Quốc Hải', N'0931000752', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0753')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0753', N'khachhang.0753@medibook.vn', NULL, N'Phạm Thị Long', N'0961000753', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0754')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0754', N'khachhang.0754@medibook.vn', NULL, N'Phan Đức Phương', N'0971000754', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0755')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0755', N'khachhang.0755@medibook.vn', NULL, N'Đặng Ngọc Thu', N'0981000755', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0756')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0756', N'khachhang.0756@medibook.vn', NULL, N'Hồ Minh Uyên', N'0321000756', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0757')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0757', N'khachhang.0757@medibook.vn', NULL, N'Lý Anh Giang', N'0351000757', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0758')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0758', N'khachhang.0758@medibook.vn', NULL, N'Lê Hoàng Lan', N'0701000758', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0759')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0759', N'khachhang.0759@medibook.vn', NULL, N'Huỳnh Thanh Phong', N'0831000759', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-01T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0760')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0760', N'khachhang.0760@medibook.vn', NULL, N'Võ Văn Thắng', N'0901000760', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0761')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0761', N'khachhang.0761@medibook.vn', NULL, N'Đỗ Gia Tuấn', N'0911000761', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0762')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0762', N'khachhang.0762@medibook.vn', NULL, N'Dương Quốc Dũng', N'0931000762', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0763')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0763', N'khachhang.0763@medibook.vn', NULL, N'Trần Thị Khánh', N'0961000763', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0764')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0764', N'khachhang.0764@medibook.vn', NULL, N'Hoàng Đức Nhi', N'0971000764', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0765')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0765', N'khachhang.0765@medibook.vn', NULL, N'Vũ Ngọc Tân', N'0981000765', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0766')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0766', N'khachhang.0766@medibook.vn', NULL, N'Bùi Minh Trung', N'0321000766', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0767')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0767', N'khachhang.0767@medibook.vn', NULL, N'Ngô Anh Bình', N'0351000767', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0768')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0768', N'khachhang.0768@medibook.vn', NULL, N'Nguyễn Hoàng Hương', N'0701000768', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0769')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0769', N'khachhang.0769@medibook.vn', NULL, N'Phạm Thanh Nga', N'0831000769', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0770')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0770', N'khachhang.0770@medibook.vn', NULL, N'Phan Văn Tài', N'0901000770', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-02-02T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0771')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0771', N'khachhang.0771@medibook.vn', NULL, N'Đặng Gia Trí', N'0911000771', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0772')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0772', N'khachhang.0772@medibook.vn', NULL, N'Hồ Quốc Yến', N'0931000772', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0773')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0773', N'khachhang.0773@medibook.vn', NULL, N'Lý Thị Hòa', N'0961000773', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0774')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0774', N'khachhang.0774@medibook.vn', NULL, N'Lê Đức My', N'0971000774', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0775')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0775', N'khachhang.0775@medibook.vn', NULL, N'Huỳnh Ngọc Quỳnh', N'0981000775', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0776')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0776', N'khachhang.0776@medibook.vn', NULL, N'Võ Minh Toàn', N'0321000776', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0777')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0777', N'khachhang.0777@medibook.vn', NULL, N'Đỗ Anh Vinh', N'0351000777', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0778')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0778', N'khachhang.0778@medibook.vn', NULL, N'Dương Hoàng Hân', N'0701000778', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0779')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0779', N'khachhang.0779@medibook.vn', NULL, N'Trần Thanh Mai', N'0831000779', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0780')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0780', N'khachhang.0780@medibook.vn', NULL, N'Hoàng Văn Quân', N'0901000780', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0781')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0781', N'khachhang.0781@medibook.vn', NULL, N'Vũ Gia Thủy', N'0911000781', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0782')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0782', N'khachhang.0782@medibook.vn', NULL, N'Bùi Quốc Vân', N'0931000782', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0783')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0783', N'khachhang.0783@medibook.vn', NULL, N'Ngô Thị Hà', N'0961000783', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-02T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0784')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0784', N'khachhang.0784@medibook.vn', NULL, N'Nguyễn Đức Linh', N'0971000784', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0785')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0785', N'khachhang.0785@medibook.vn', NULL, N'Phạm Ngọc Phúc', N'0981000785', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0786')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0786', N'khachhang.0786@medibook.vn', NULL, N'Phan Minh Thịnh', N'0321000786', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0787')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0787', N'khachhang.0787@medibook.vn', NULL, N'Đặng Anh Tùng', N'0351000787', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0788')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0788', N'khachhang.0788@medibook.vn', NULL, N'Hồ Hoàng Dương', N'0701000788', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0789')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0789', N'khachhang.0789@medibook.vn', NULL, N'Lý Thanh Khoa', N'0831000789', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0790')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0790', N'khachhang.0790@medibook.vn', NULL, N'Lê Văn Nhung', N'0901000790', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0791')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0791', N'khachhang.0791@medibook.vn', NULL, N'Huỳnh Gia Thảo', N'0911000791', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0792')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0792', N'khachhang.0792@medibook.vn', NULL, N'Võ Quốc Tú', N'0931000792', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0793')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0793', N'khachhang.0793@medibook.vn', NULL, N'Đỗ Thị Châu', N'0961000793', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0794')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0794', N'khachhang.0794@medibook.vn', NULL, N'Dương Đức Khang', N'0971000794', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0795')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0795', N'khachhang.0795@medibook.vn', NULL, N'Trần Ngọc Ngọc', N'0981000795', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0796')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0796', N'khachhang.0796@medibook.vn', NULL, N'Hoàng Minh Tâm', N'0321000796', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0797')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0797', N'khachhang.0797@medibook.vn', NULL, N'Vũ Anh Trinh', N'0351000797', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0798')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0798', N'khachhang.0798@medibook.vn', NULL, N'Bùi Hoàng An', N'0701000798', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0799')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0799', N'khachhang.0799@medibook.vn', NULL, N'Ngô Thanh Hùng', N'0831000799', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0800')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0800', N'khachhang.0800@medibook.vn', NULL, N'Nguyễn Văn Nam', N'0901000800', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0801')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0801', N'khachhang.0801@medibook.vn', NULL, N'Phạm Gia Sơn', N'0911000801', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0802')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0802', N'khachhang.0802@medibook.vn', NULL, N'Phan Quốc Trang', N'0931000802', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0803')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0803', N'khachhang.0803@medibook.vn', NULL, N'Đặng Thị Vy', N'0961000803', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0804')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0804', N'khachhang.0804@medibook.vn', NULL, N'Hồ Đức Hiếu', N'0971000804', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0805')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0805', N'khachhang.0805@medibook.vn', NULL, N'Lý Ngọc Minh', N'0981000805', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-02-03T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0806')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0806', N'khachhang.0806@medibook.vn', NULL, N'Lê Minh Quang', N'0321000806', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0807')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0807', N'khachhang.0807@medibook.vn', NULL, N'Huỳnh Anh Tiên', N'0351000807', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-03T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0808')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0808', N'khachhang.0808@medibook.vn', NULL, N'Võ Hoàng Việt', N'0701000808', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0809')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0809', N'khachhang.0809@medibook.vn', NULL, N'Đỗ Thanh Hải', N'0831000809', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0810')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0810', N'khachhang.0810@medibook.vn', NULL, N'Dương Văn Long', N'0901000810', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0811')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0811', N'khachhang.0811@medibook.vn', NULL, N'Trần Gia Phương', N'0911000811', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0812')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0812', N'khachhang.0812@medibook.vn', NULL, N'Hoàng Quốc Thu', N'0931000812', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0813')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0813', N'khachhang.0813@medibook.vn', NULL, N'Vũ Thị Uyên', N'0961000813', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0814')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0814', N'khachhang.0814@medibook.vn', NULL, N'Bùi Đức Giang', N'0971000814', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0815')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0815', N'khachhang.0815@medibook.vn', NULL, N'Ngô Ngọc Lan', N'0981000815', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0816')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0816', N'khachhang.0816@medibook.vn', NULL, N'Nguyễn Minh Phong', N'0321000816', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0817')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0817', N'khachhang.0817@medibook.vn', NULL, N'Phạm Anh Thắng', N'0351000817', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0818')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0818', N'khachhang.0818@medibook.vn', NULL, N'Phan Hoàng Tuấn', N'0701000818', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0819')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0819', N'khachhang.0819@medibook.vn', NULL, N'Đặng Thanh Dũng', N'0831000819', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0820')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0820', N'khachhang.0820@medibook.vn', NULL, N'Hồ Văn Khánh', N'0901000820', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0821')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0821', N'khachhang.0821@medibook.vn', NULL, N'Lý Gia Nhi', N'0911000821', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0822')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0822', N'khachhang.0822@medibook.vn', NULL, N'Lê Quốc Tân', N'0931000822', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0823')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0823', N'khachhang.0823@medibook.vn', NULL, N'Huỳnh Thị Trung', N'0961000823', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0824')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0824', N'khachhang.0824@medibook.vn', NULL, N'Võ Đức Bình', N'0971000824', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0825')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0825', N'khachhang.0825@medibook.vn', NULL, N'Đỗ Ngọc Hương', N'0981000825', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0826')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0826', N'khachhang.0826@medibook.vn', NULL, N'Dương Minh Nga', N'0321000826', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0827')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0827', N'khachhang.0827@medibook.vn', NULL, N'Trần Anh Tài', N'0351000827', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0828')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0828', N'khachhang.0828@medibook.vn', NULL, N'Hoàng Hoàng Trí', N'0701000828', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0829')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0829', N'khachhang.0829@medibook.vn', NULL, N'Vũ Thanh Yến', N'0831000829', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0830')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0830', N'khachhang.0830@medibook.vn', NULL, N'Bùi Văn Hòa', N'0901000830', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0831')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0831', N'khachhang.0831@medibook.vn', NULL, N'Ngô Gia My', N'0911000831', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-04T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0832')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0832', N'khachhang.0832@medibook.vn', NULL, N'Nguyễn Quốc Quỳnh', N'0931000832', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0833')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0833', N'khachhang.0833@medibook.vn', NULL, N'Phạm Thị Toàn', N'0961000833', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0834')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0834', N'khachhang.0834@medibook.vn', NULL, N'Phan Đức Vinh', N'0971000834', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0835')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0835', N'khachhang.0835@medibook.vn', NULL, N'Đặng Ngọc Hân', N'0981000835', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0836')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0836', N'khachhang.0836@medibook.vn', NULL, N'Hồ Minh Mai', N'0321000836', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0837')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0837', N'khachhang.0837@medibook.vn', NULL, N'Lý Anh Quân', N'0351000837', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0838')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0838', N'khachhang.0838@medibook.vn', NULL, N'Lê Hoàng Thủy', N'0701000838', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0839')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0839', N'khachhang.0839@medibook.vn', NULL, N'Huỳnh Thanh Vân', N'0831000839', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0840')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0840', N'khachhang.0840@medibook.vn', NULL, N'Võ Văn Hà', N'0901000840', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-02-05T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0841')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0841', N'khachhang.0841@medibook.vn', NULL, N'Đỗ Gia Linh', N'0911000841', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0842')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0842', N'khachhang.0842@medibook.vn', NULL, N'Dương Quốc Phúc', N'0931000842', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0843')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0843', N'khachhang.0843@medibook.vn', NULL, N'Trần Thị Thịnh', N'0961000843', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0844')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0844', N'khachhang.0844@medibook.vn', NULL, N'Hoàng Đức Tùng', N'0971000844', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0845')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0845', N'khachhang.0845@medibook.vn', NULL, N'Vũ Ngọc Dương', N'0981000845', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0846')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0846', N'khachhang.0846@medibook.vn', NULL, N'Bùi Minh Khoa', N'0321000846', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0847')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0847', N'khachhang.0847@medibook.vn', NULL, N'Ngô Anh Nhung', N'0351000847', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0848')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0848', N'khachhang.0848@medibook.vn', NULL, N'Nguyễn Hoàng Thảo', N'0701000848', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0849')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0849', N'khachhang.0849@medibook.vn', NULL, N'Phạm Thanh Tú', N'0831000849', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0850')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0850', N'khachhang.0850@medibook.vn', NULL, N'Phan Văn Châu', N'0901000850', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0851')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0851', N'khachhang.0851@medibook.vn', NULL, N'Đặng Gia Khang', N'0911000851', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0852')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0852', N'khachhang.0852@medibook.vn', NULL, N'Hồ Quốc Ngọc', N'0931000852', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0853')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0853', N'khachhang.0853@medibook.vn', NULL, N'Lý Thị Tâm', N'0961000853', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0854')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0854', N'khachhang.0854@medibook.vn', NULL, N'Lê Đức Trinh', N'0971000854', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0855')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0855', N'khachhang.0855@medibook.vn', NULL, N'Huỳnh Ngọc An', N'0981000855', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-05T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0856')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0856', N'khachhang.0856@medibook.vn', NULL, N'Võ Minh Hùng', N'0321000856', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0857')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0857', N'khachhang.0857@medibook.vn', NULL, N'Đỗ Anh Nam', N'0351000857', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0858')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0858', N'khachhang.0858@medibook.vn', NULL, N'Dương Hoàng Sơn', N'0701000858', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0859')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0859', N'khachhang.0859@medibook.vn', NULL, N'Trần Thanh Trang', N'0831000859', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0860')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0860', N'khachhang.0860@medibook.vn', NULL, N'Hoàng Văn Vy', N'0901000860', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0861')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0861', N'khachhang.0861@medibook.vn', NULL, N'Vũ Gia Hiếu', N'0911000861', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0862')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0862', N'khachhang.0862@medibook.vn', NULL, N'Bùi Quốc Minh', N'0931000862', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0863')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0863', N'khachhang.0863@medibook.vn', NULL, N'Ngô Thị Quang', N'0961000863', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0864')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0864', N'khachhang.0864@medibook.vn', NULL, N'Nguyễn Đức Tiên', N'0971000864', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0865')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0865', N'khachhang.0865@medibook.vn', NULL, N'Phạm Ngọc Việt', N'0981000865', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0866')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0866', N'khachhang.0866@medibook.vn', NULL, N'Phan Minh Hải', N'0321000866', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0867')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0867', N'khachhang.0867@medibook.vn', NULL, N'Đặng Anh Long', N'0351000867', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0868')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0868', N'khachhang.0868@medibook.vn', NULL, N'Hồ Hoàng Phương', N'0701000868', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0869')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0869', N'khachhang.0869@medibook.vn', NULL, N'Lý Thanh Thu', N'0831000869', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0870')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0870', N'khachhang.0870@medibook.vn', NULL, N'Lê Văn Uyên', N'0901000870', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0871')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0871', N'khachhang.0871@medibook.vn', NULL, N'Huỳnh Gia Giang', N'0911000871', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0872')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0872', N'khachhang.0872@medibook.vn', NULL, N'Võ Quốc Lan', N'0931000872', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0873')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0873', N'khachhang.0873@medibook.vn', NULL, N'Đỗ Thị Phong', N'0961000873', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0874')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0874', N'khachhang.0874@medibook.vn', NULL, N'Dương Đức Thắng', N'0971000874', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0875')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0875', N'khachhang.0875@medibook.vn', NULL, N'Trần Ngọc Tuấn', N'0981000875', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-02-06T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0876')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0876', N'khachhang.0876@medibook.vn', NULL, N'Hoàng Minh Dũng', N'0321000876', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0877')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0877', N'khachhang.0877@medibook.vn', NULL, N'Vũ Anh Khánh', N'0351000877', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0878')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0878', N'khachhang.0878@medibook.vn', NULL, N'Bùi Hoàng Nhi', N'0701000878', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0879')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0879', N'khachhang.0879@medibook.vn', NULL, N'Ngô Thanh Tân', N'0831000879', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-06T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0880')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0880', N'khachhang.0880@medibook.vn', NULL, N'Nguyễn Văn Trung', N'0901000880', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0881')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0881', N'khachhang.0881@medibook.vn', NULL, N'Phạm Gia Bình', N'0911000881', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0882')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0882', N'khachhang.0882@medibook.vn', NULL, N'Phan Quốc Hương', N'0931000882', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0883')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0883', N'khachhang.0883@medibook.vn', NULL, N'Đặng Thị Nga', N'0961000883', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0884')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0884', N'khachhang.0884@medibook.vn', NULL, N'Hồ Đức Tài', N'0971000884', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0885')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0885', N'khachhang.0885@medibook.vn', NULL, N'Lý Ngọc Trí', N'0981000885', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0886')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0886', N'khachhang.0886@medibook.vn', NULL, N'Lê Minh Yến', N'0321000886', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0887')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0887', N'khachhang.0887@medibook.vn', NULL, N'Huỳnh Anh Hòa', N'0351000887', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0888')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0888', N'khachhang.0888@medibook.vn', NULL, N'Võ Hoàng My', N'0701000888', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0889')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0889', N'khachhang.0889@medibook.vn', NULL, N'Đỗ Thanh Quỳnh', N'0831000889', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0890')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0890', N'khachhang.0890@medibook.vn', NULL, N'Dương Văn Toàn', N'0901000890', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0891')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0891', N'khachhang.0891@medibook.vn', NULL, N'Trần Gia Vinh', N'0911000891', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0892')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0892', N'khachhang.0892@medibook.vn', NULL, N'Hoàng Quốc Hân', N'0931000892', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0893')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0893', N'khachhang.0893@medibook.vn', NULL, N'Vũ Thị Mai', N'0961000893', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0894')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0894', N'khachhang.0894@medibook.vn', NULL, N'Bùi Đức Quân', N'0971000894', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0895')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0895', N'khachhang.0895@medibook.vn', NULL, N'Ngô Ngọc Thủy', N'0981000895', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0896')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0896', N'khachhang.0896@medibook.vn', NULL, N'Nguyễn Minh Vân', N'0321000896', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0897')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0897', N'khachhang.0897@medibook.vn', NULL, N'Phạm Anh Hà', N'0351000897', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0898')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0898', N'khachhang.0898@medibook.vn', NULL, N'Phan Hoàng Linh', N'0701000898', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0899')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0899', N'khachhang.0899@medibook.vn', NULL, N'Đặng Thanh Phúc', N'0831000899', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0900')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0900', N'khachhang.0900@medibook.vn', NULL, N'Hồ Văn Thịnh', N'0901000900', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0901')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0901', N'khachhang.0901@medibook.vn', NULL, N'Lý Gia Tùng', N'0911000901', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0902')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0902', N'khachhang.0902@medibook.vn', NULL, N'Lê Quốc Dương', N'0931000902', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0903')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0903', N'khachhang.0903@medibook.vn', NULL, N'Huỳnh Thị Khoa', N'0961000903', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-07T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0904')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0904', N'khachhang.0904@medibook.vn', NULL, N'Võ Đức Nhung', N'0971000904', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0905')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0905', N'khachhang.0905@medibook.vn', NULL, N'Đỗ Ngọc Thảo', N'0981000905', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0906')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0906', N'khachhang.0906@medibook.vn', NULL, N'Dương Minh Tú', N'0321000906', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0907')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0907', N'khachhang.0907@medibook.vn', NULL, N'Trần Anh Châu', N'0351000907', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0908')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0908', N'khachhang.0908@medibook.vn', NULL, N'Hoàng Hoàng Khang', N'0701000908', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0909')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0909', N'khachhang.0909@medibook.vn', NULL, N'Vũ Thanh Ngọc', N'0831000909', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0910')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0910', N'khachhang.0910@medibook.vn', NULL, N'Bùi Văn Tâm', N'0901000910', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-02-08T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0911')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0911', N'khachhang.0911@medibook.vn', NULL, N'Ngô Gia Trinh', N'0911000911', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0912')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0912', N'khachhang.0912@medibook.vn', NULL, N'Nguyễn Quốc An', N'0931000912', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0913')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0913', N'khachhang.0913@medibook.vn', NULL, N'Phạm Thị Hùng', N'0961000913', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0914')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0914', N'khachhang.0914@medibook.vn', NULL, N'Phan Đức Nam', N'0971000914', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0915')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0915', N'khachhang.0915@medibook.vn', NULL, N'Đặng Ngọc Sơn', N'0981000915', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0916')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0916', N'khachhang.0916@medibook.vn', NULL, N'Hồ Minh Trang', N'0321000916', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0917')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0917', N'khachhang.0917@medibook.vn', NULL, N'Lý Anh Vy', N'0351000917', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0918')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0918', N'khachhang.0918@medibook.vn', NULL, N'Lê Hoàng Hiếu', N'0701000918', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0919')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0919', N'khachhang.0919@medibook.vn', NULL, N'Huỳnh Thanh Minh', N'0831000919', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0920')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0920', N'khachhang.0920@medibook.vn', NULL, N'Võ Văn Quang', N'0901000920', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0921')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0921', N'khachhang.0921@medibook.vn', NULL, N'Đỗ Gia Tiên', N'0911000921', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0922')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0922', N'khachhang.0922@medibook.vn', NULL, N'Dương Quốc Việt', N'0931000922', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0923')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0923', N'khachhang.0923@medibook.vn', NULL, N'Trần Thị Hải', N'0961000923', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0924')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0924', N'khachhang.0924@medibook.vn', NULL, N'Hoàng Đức Long', N'0971000924', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0925')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0925', N'khachhang.0925@medibook.vn', NULL, N'Vũ Ngọc Phương', N'0981000925', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0926')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0926', N'khachhang.0926@medibook.vn', NULL, N'Bùi Minh Thu', N'0321000926', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0927')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0927', N'khachhang.0927@medibook.vn', NULL, N'Ngô Anh Uyên', N'0351000927', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-08T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0928')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0928', N'khachhang.0928@medibook.vn', NULL, N'Nguyễn Hoàng Giang', N'0701000928', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0929')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0929', N'khachhang.0929@medibook.vn', NULL, N'Phạm Thanh Lan', N'0831000929', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0930')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0930', N'khachhang.0930@medibook.vn', NULL, N'Phan Văn Phong', N'0901000930', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0931')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0931', N'khachhang.0931@medibook.vn', NULL, N'Đặng Gia Thắng', N'0911000931', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0932')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0932', N'khachhang.0932@medibook.vn', NULL, N'Hồ Quốc Tuấn', N'0931000932', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0933')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0933', N'khachhang.0933@medibook.vn', NULL, N'Lý Thị Dũng', N'0961000933', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0934')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0934', N'khachhang.0934@medibook.vn', NULL, N'Lê Đức Khánh', N'0971000934', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0935')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0935', N'khachhang.0935@medibook.vn', NULL, N'Huỳnh Ngọc Nhi', N'0981000935', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0936')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0936', N'khachhang.0936@medibook.vn', NULL, N'Võ Minh Tân', N'0321000936', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0937')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0937', N'khachhang.0937@medibook.vn', NULL, N'Đỗ Anh Trung', N'0351000937', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0938')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0938', N'khachhang.0938@medibook.vn', NULL, N'Dương Hoàng Bình', N'0701000938', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0939')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0939', N'khachhang.0939@medibook.vn', NULL, N'Trần Thanh Hương', N'0831000939', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0940')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0940', N'khachhang.0940@medibook.vn', NULL, N'Hoàng Văn Nga', N'0901000940', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0941')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0941', N'khachhang.0941@medibook.vn', NULL, N'Vũ Gia Tài', N'0911000941', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0942')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0942', N'khachhang.0942@medibook.vn', NULL, N'Bùi Quốc Trí', N'0931000942', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0943')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0943', N'khachhang.0943@medibook.vn', NULL, N'Ngô Thị Yến', N'0961000943', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0944')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0944', N'khachhang.0944@medibook.vn', NULL, N'Nguyễn Đức Hòa', N'0971000944', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0945')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0945', N'khachhang.0945@medibook.vn', NULL, N'Phạm Ngọc My', N'0981000945', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-02-09T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0946')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0946', N'khachhang.0946@medibook.vn', NULL, N'Phan Minh Quỳnh', N'0321000946', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0947')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0947', N'khachhang.0947@medibook.vn', NULL, N'Đặng Anh Toàn', N'0351000947', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0948')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0948', N'khachhang.0948@medibook.vn', NULL, N'Hồ Hoàng Vinh', N'0701000948', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0949')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0949', N'khachhang.0949@medibook.vn', NULL, N'Lý Thanh Hân', N'0831000949', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0950')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0950', N'khachhang.0950@medibook.vn', NULL, N'Lê Văn Mai', N'0901000950', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0951')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0951', N'khachhang.0951@medibook.vn', NULL, N'Huỳnh Gia Quân', N'0911000951', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-09T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0952')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0952', N'khachhang.0952@medibook.vn', NULL, N'Võ Quốc Thủy', N'0931000952', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0953')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0953', N'khachhang.0953@medibook.vn', NULL, N'Đỗ Thị Vân', N'0961000953', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0954')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0954', N'khachhang.0954@medibook.vn', NULL, N'Dương Đức Hà', N'0971000954', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0955')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0955', N'khachhang.0955@medibook.vn', NULL, N'Trần Ngọc Linh', N'0981000955', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0956')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0956', N'khachhang.0956@medibook.vn', NULL, N'Hoàng Minh Phúc', N'0321000956', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0957')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0957', N'khachhang.0957@medibook.vn', NULL, N'Vũ Anh Thịnh', N'0351000957', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0958')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0958', N'khachhang.0958@medibook.vn', NULL, N'Bùi Hoàng Tùng', N'0701000958', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0959')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0959', N'khachhang.0959@medibook.vn', NULL, N'Ngô Thanh Dương', N'0831000959', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0960')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0960', N'khachhang.0960@medibook.vn', NULL, N'Nguyễn Văn Khoa', N'0901000960', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0961')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0961', N'khachhang.0961@medibook.vn', NULL, N'Phạm Gia Nhung', N'0911000961', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0962')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0962', N'khachhang.0962@medibook.vn', NULL, N'Phan Quốc Thảo', N'0931000962', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0963')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0963', N'khachhang.0963@medibook.vn', NULL, N'Đặng Thị Tú', N'0961000963', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0964')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0964', N'khachhang.0964@medibook.vn', NULL, N'Hồ Đức Châu', N'0971000964', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0965')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0965', N'khachhang.0965@medibook.vn', NULL, N'Lý Ngọc Khang', N'0981000965', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0966')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0966', N'khachhang.0966@medibook.vn', NULL, N'Lê Minh Ngọc', N'0321000966', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0967')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0967', N'khachhang.0967@medibook.vn', NULL, N'Huỳnh Anh Tâm', N'0351000967', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0968')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0968', N'khachhang.0968@medibook.vn', NULL, N'Võ Hoàng Trinh', N'0701000968', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0969')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0969', N'khachhang.0969@medibook.vn', NULL, N'Đỗ Thanh An', N'0831000969', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0970')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0970', N'khachhang.0970@medibook.vn', NULL, N'Dương Văn Hùng', N'0901000970', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0971')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0971', N'khachhang.0971@medibook.vn', NULL, N'Trần Gia Nam', N'0911000971', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0972')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0972', N'khachhang.0972@medibook.vn', NULL, N'Hoàng Quốc Sơn', N'0931000972', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0973')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0973', N'khachhang.0973@medibook.vn', NULL, N'Vũ Thị Trang', N'0961000973', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0974')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0974', N'khachhang.0974@medibook.vn', NULL, N'Bùi Đức Vy', N'0971000974', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0975')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0975', N'khachhang.0975@medibook.vn', NULL, N'Ngô Ngọc Hiếu', N'0981000975', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-10T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0976')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0976', N'khachhang.0976@medibook.vn', NULL, N'Nguyễn Minh Minh', N'0321000976', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T00:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0977')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0977', N'khachhang.0977@medibook.vn', NULL, N'Phạm Anh Quang', N'0351000977', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T01:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0978')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0978', N'khachhang.0978@medibook.vn', NULL, N'Phan Hoàng Tiên', N'0701000978', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T02:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0979')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0979', N'khachhang.0979@medibook.vn', NULL, N'Đặng Thanh Việt', N'0831000979', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T03:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0980')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0980', N'khachhang.0980@medibook.vn', NULL, N'Hồ Văn Hải', N'0901000980', N'PATIENT', N'', NULL, NULL, N'locked', 0, N'2026-02-11T04:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0981')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0981', N'khachhang.0981@medibook.vn', NULL, N'Lý Gia Long', N'0911000981', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T05:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0982')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0982', N'khachhang.0982@medibook.vn', NULL, N'Lê Quốc Phương', N'0931000982', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T06:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0983')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0983', N'khachhang.0983@medibook.vn', NULL, N'Huỳnh Thị Thu', N'0961000983', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T07:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0984')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0984', N'khachhang.0984@medibook.vn', NULL, N'Võ Đức Uyên', N'0971000984', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T08:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0985')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0985', N'khachhang.0985@medibook.vn', NULL, N'Đỗ Ngọc Giang', N'0981000985', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T09:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0986')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0986', N'khachhang.0986@medibook.vn', NULL, N'Dương Minh Lan', N'0321000986', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T10:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0987')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0987', N'khachhang.0987@medibook.vn', NULL, N'Trần Anh Phong', N'0351000987', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T11:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0988')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0988', N'khachhang.0988@medibook.vn', NULL, N'Hoàng Hoàng Thắng', N'0701000988', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T12:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0989')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0989', N'khachhang.0989@medibook.vn', NULL, N'Vũ Thanh Tuấn', N'0831000989', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T13:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0990')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0990', N'khachhang.0990@medibook.vn', NULL, N'Bùi Văn Dũng', N'0901000990', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T14:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0991')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0991', N'khachhang.0991@medibook.vn', NULL, N'Ngô Gia Khánh', N'0911000991', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T15:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0992')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0992', N'khachhang.0992@medibook.vn', NULL, N'Nguyễn Quốc Nhi', N'0931000992', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T16:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0993')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0993', N'khachhang.0993@medibook.vn', NULL, N'Phạm Thị Tân', N'0961000993', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T17:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0994')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0994', N'khachhang.0994@medibook.vn', NULL, N'Phan Đức Trung', N'0971000994', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T18:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0995')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0995', N'khachhang.0995@medibook.vn', NULL, N'Đặng Ngọc Bình', N'0981000995', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T19:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0996')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0996', N'khachhang.0996@medibook.vn', NULL, N'Hồ Minh Hương', N'0321000996', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T20:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0997')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0997', N'khachhang.0997@medibook.vn', NULL, N'Lý Anh Nga', N'0351000997', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T21:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0998')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0998', N'khachhang.0998@medibook.vn', NULL, N'Lê Hoàng Tài', N'0701000998', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T22:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-0999')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-0999', N'khachhang.0999@medibook.vn', NULL, N'Huỳnh Thanh Trí', N'0831000999', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-11T23:00:00.000Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = N'user-1000')
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (N'user-1000', N'khachhang.1000@medibook.vn', NULL, N'Võ Văn Yến', N'0901001000', N'PATIENT', N'', NULL, NULL, N'active', 0, N'2026-02-12T00:00:00.000Z');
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
    VALUES (N'rev-8', N'DOCTOR', N'bs-nguyen-van-an', N'Trương Hoài An 8', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-11-08T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-9')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-9', N'FACILITY', N'bv-medicare-saigon', N'Lê Khánh Linh 9', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-11-07T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-10')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-10', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Bùi Văn Đạt 10', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 0, NULL, N'2026-11-06T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-11')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-11', N'FACILITY', N'bv-medicare-saigon', N'Phan Thị Diễm 11', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-11-05T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-12')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-12', N'DOCTOR', N'bs-nguyen-van-an', N'Đỗ Thành Trung 12', 4, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-11-04T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-13')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-13', N'FACILITY', N'bv-medicare-saigon', N'Lương Kiều Oanh 13', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-11-03T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-14')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-14', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Vũ Anh Tuấn 14', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-11-02T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-15')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-15', N'FACILITY', N'bv-medicare-saigon', N'Trương Hoài An 15', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 1, NULL, N'2026-11-01T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-16')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-16', N'DOCTOR', N'bs-nguyen-van-an', N'Lê Khánh Linh 16', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-10-31T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-17')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-17', N'FACILITY', N'bv-medicare-saigon', N'Bùi Văn Đạt 17', 5, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-10-30T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-18')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-18', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Phan Thị Diễm 18', 4, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-10-29T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-19')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-19', N'FACILITY', N'bv-medicare-saigon', N'Đỗ Thành Trung 19', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-10-28T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-20')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-20', N'DOCTOR', N'bs-nguyen-van-an', N'Lương Kiều Oanh 20', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 0, NULL, N'2026-10-27T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-21')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-21', N'FACILITY', N'bv-medicare-saigon', N'Vũ Anh Tuấn 21', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-10-26T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-22')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-22', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Trương Hoài An 22', 5, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-10-25T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-23')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-23', N'FACILITY', N'bv-medicare-saigon', N'Lê Khánh Linh 23', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-10-24T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-24')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-24', N'DOCTOR', N'bs-nguyen-van-an', N'Bùi Văn Đạt 24', 4, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-10-23T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-25')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-25', N'FACILITY', N'bv-medicare-saigon', N'Phan Thị Diễm 25', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 1, NULL, N'2026-10-22T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-26')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-26', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Đỗ Thành Trung 26', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-10-21T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-27')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-27', N'FACILITY', N'bv-medicare-saigon', N'Lương Kiều Oanh 27', 5, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-10-20T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-28')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-28', N'DOCTOR', N'bs-nguyen-van-an', N'Vũ Anh Tuấn 28', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-10-19T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-29')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-29', N'FACILITY', N'bv-medicare-saigon', N'Trương Hoài An 29', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-10-18T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-30')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-30', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Lê Khánh Linh 30', 4, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 0, NULL, N'2026-10-17T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-31')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-31', N'FACILITY', N'bv-medicare-saigon', N'Bùi Văn Đạt 31', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-10-16T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-32')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-32', N'DOCTOR', N'bs-nguyen-van-an', N'Phan Thị Diễm 32', 5, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-10-15T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-33')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-33', N'FACILITY', N'bv-medicare-saigon', N'Đỗ Thành Trung 33', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-10-14T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-34')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-34', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Lương Kiều Oanh 34', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-10-13T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-35')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-35', N'FACILITY', N'bv-medicare-saigon', N'Vũ Anh Tuấn 35', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 1, NULL, N'2026-10-12T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-36')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-36', N'DOCTOR', N'bs-nguyen-van-an', N'Trương Hoài An 36', 4, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-10-11T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-37')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-37', N'FACILITY', N'bv-medicare-saigon', N'Lê Khánh Linh 37', 5, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-10-10T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-38')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-38', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Bùi Văn Đạt 38', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-10-09T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-39')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-39', N'FACILITY', N'bv-medicare-saigon', N'Phan Thị Diễm 39', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-10-08T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-40')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-40', N'DOCTOR', N'bs-nguyen-van-an', N'Đỗ Thành Trung 40', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 0, NULL, N'2026-10-07T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-41')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-41', N'FACILITY', N'bv-medicare-saigon', N'Lương Kiều Oanh 41', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-10-06T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-42')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-42', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Vũ Anh Tuấn 42', 4, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-10-05T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-43')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-43', N'FACILITY', N'bv-medicare-saigon', N'Trương Hoài An 43', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-10-04T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-44')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-44', N'DOCTOR', N'bs-nguyen-van-an', N'Lê Khánh Linh 44', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-10-03T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-45')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-45', N'FACILITY', N'bv-medicare-saigon', N'Bùi Văn Đạt 45', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 1, NULL, N'2026-10-02T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-46')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-46', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Phan Thị Diễm 46', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-10-01T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-47')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-47', N'FACILITY', N'bv-medicare-saigon', N'Đỗ Thành Trung 47', 5, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-09-30T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-48')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-48', N'DOCTOR', N'bs-nguyen-van-an', N'Lương Kiều Oanh 48', 4, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-09-29T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-49')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-49', N'FACILITY', N'bv-medicare-saigon', N'Vũ Anh Tuấn 49', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-09-28T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-50')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-50', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Trương Hoài An 50', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 0, NULL, N'2026-09-27T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-51')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-51', N'FACILITY', N'bv-medicare-saigon', N'Lê Khánh Linh 51', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-09-26T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-52')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-52', N'DOCTOR', N'bs-nguyen-van-an', N'Bùi Văn Đạt 52', 5, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-09-25T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-53')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-53', N'FACILITY', N'bv-medicare-saigon', N'Phan Thị Diễm 53', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-09-24T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-54')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-54', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Đỗ Thành Trung 54', 4, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-09-23T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-55')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-55', N'FACILITY', N'bv-medicare-saigon', N'Lương Kiều Oanh 55', 5, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 1, NULL, N'2026-09-22T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-56')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-56', N'DOCTOR', N'bs-nguyen-van-an', N'Vũ Anh Tuấn 56', 5, N'Bác sĩ chuyên môn cao, tư vấn có tâm và dặn dò cẩn thận chế độ ăn uống.', 1, NULL, N'2026-09-21T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-57')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-57', N'FACILITY', N'bv-medicare-saigon', N'Trương Hoài An 57', 5, N'Cơ sở vật chất hiện đại, khang trang và sạch sẽ. Đặt qua MediBook tiện lợi vô cùng.', 1, NULL, N'2026-09-20T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-58')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-58', N'DOCTOR', N'bs-tran-thi-mai-huong', N'Lê Khánh Linh 58', 5, N'Quy trình khám nhanh gọn, kết quả xét nghiệm trả qua điện thoại rất tiện.', 1, NULL, N'2026-09-19T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-59')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-59', N'FACILITY', N'bv-medicare-saigon', N'Bùi Văn Đạt 59', 5, N'Hài lòng với trải nghiệm khám tại đây, sẽ tiếp tục đưa gia đình tới khám định kỳ.', 1, NULL, N'2026-09-18T14:53:45.454Z');
END

IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = N'rev-60')
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (N'rev-60', N'DOCTOR', N'bs-nguyen-van-an', N'Phan Thị Diễm 60', 4, N'Dịch vụ rất tốt, nhân viên thân thiện, đặt lịch đúng giờ không phải chen lấn.', 0, NULL, N'2026-09-17T14:53:45.454Z');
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
