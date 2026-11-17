-- ============================================================================
-- MEDIBOOK DATABASE SCHEMA FOR MICROSOFT SQL SERVER
-- Database: MediBookDb
-- Description: Chuyển đổi toàn diện từ Google Cloud Firestore sang MS SQL Server
-- Standards: Chuẩn hóa 3NF, Khóa chính (PK), Khóa ngoại (FK), Ràng buộc (CHECK, UNIQUE), Indexes
-- ============================================================================

-- 1. TẠO DATABASE (NẾU CHƯA CÓ)
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = N'MediBookDb')
BEGIN
    CREATE DATABASE [MediBookDb] COLLATE Vietnamese_CI_AS;
END
GO

USE [MediBookDb];
GO

-- ============================================================================
-- NHÓM 1: NGƯỜI DÙNG & HỒ SƠ BỆNH NHÂN
-- ============================================================================

-- Bảng: Users (Tài khoản người dùng, phân quyền RBAC)
IF OBJECT_ID(N'[dbo].[Users]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[Users] (
        [Id] NVARCHAR(64) NOT NULL,
        [Email] NVARCHAR(256) NOT NULL,
        [PasswordHash] NVARCHAR(256) NULL,
        [FullName] NVARCHAR(256) NOT NULL,
        [Phone] NVARCHAR(20) NULL,
        [Role] NVARCHAR(32) NOT NULL DEFAULT 'PATIENT',
        [Avatar] NVARCHAR(MAX) NULL,
        [FacilityId] NVARCHAR(64) NULL,
        [DoctorId] NVARCHAR(64) NULL,
        [Status] NVARCHAR(20) NOT NULL DEFAULT 'active',
        [MustChangePassword] BIT NOT NULL DEFAULT 0,
        [CreatedAt] DATETIME2(7) NOT NULL DEFAULT SYSUTCDATETIME(),
        [UpdatedAt] DATETIME2(7) NOT NULL DEFAULT SYSUTCDATETIME(),
        CONSTRAINT [PK_Users] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [UQ_Users_Email] UNIQUE NONCLUSTERED ([Email] ASC),
        CONSTRAINT [CK_Users_Role] CHECK ([Role] IN ('PATIENT', 'DOCTOR', 'FACILITY_ADMIN', 'EDITOR', 'SUPER_ADMIN')),
        CONSTRAINT [CK_Users_Status] CHECK ([Status] IN ('active', 'locked'))
    );

    CREATE NONCLUSTERED INDEX [IX_Users_Role] ON [dbo].[Users] ([Role] ASC);
    CREATE NONCLUSTERED INDEX [IX_Users_Phone] ON [dbo].[Users] ([Phone] ASC);
END
GO

-- Bảng: PatientProfiles (Hồ sơ người khám bệnh: bản thân, người thân)
IF OBJECT_ID(N'[dbo].[PatientProfiles]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[PatientProfiles] (
        [Id] NVARCHAR(64) NOT NULL,
        [UserId] NVARCHAR(64) NOT NULL,
        [FullName] NVARCHAR(256) NOT NULL,
        [Dob] DATE NOT NULL,
        [Gender] NVARCHAR(10) NOT NULL,
        [Phone] NVARCHAR(20) NOT NULL,
        [IdentityCard] NVARCHAR(50) NULL,
        [HealthInsuranceCode] NVARCHAR(50) NULL,
        [Province] NVARCHAR(100) NOT NULL,
        [District] NVARCHAR(100) NOT NULL,
        [Ward] NVARCHAR(100) NOT NULL,
        [Street] NVARCHAR(256) NOT NULL,
        [Relationship] NVARCHAR(32) NOT NULL DEFAULT 'BAN_THAN',
        [WeightKg] DECIMAL(5, 2) NULL,
        [HeightCm] DECIMAL(5, 2) NULL,
        [CreatedAt] DATETIME2(7) NOT NULL DEFAULT SYSUTCDATETIME(),
        CONSTRAINT [PK_PatientProfiles] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [FK_PatientProfiles_Users] FOREIGN KEY ([UserId]) REFERENCES [dbo].[Users] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [CK_PatientProfiles_Gender] CHECK ([Gender] IN ('NAM', 'NU', 'KHAC')),
        CONSTRAINT [CK_PatientProfiles_Relationship] CHECK ([Relationship] IN ('BAN_THAN', 'BO_ME', 'CON_CAI', 'VO_CHONG', 'NGUOI_THAN'))
    );

    CREATE NONCLUSTERED INDEX [IX_PatientProfiles_UserId] ON [dbo].[PatientProfiles] ([UserId] ASC);
    CREATE NONCLUSTERED INDEX [IX_PatientProfiles_Phone] ON [dbo].[PatientProfiles] ([Phone] ASC);
END
GO

-- Bảng: UserHealthMetrics (Chỉ số sức khỏe đo lường)
IF OBJECT_ID(N'[dbo].[UserHealthMetrics]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[UserHealthMetrics] (
        [Id] NVARCHAR(64) NOT NULL,
        [UserId] NVARCHAR(64) NOT NULL,
        [WeightKg] DECIMAL(5, 2) NULL,
        [HeightCm] DECIMAL(5, 2) NULL,
        [BloodPressure] NVARCHAR(50) NULL,
        [HeartRate] INT NULL,
        [BloodGlucose] DECIMAL(5, 2) NULL,
        [RecordedAt] DATETIME2(7) NOT NULL DEFAULT SYSUTCDATETIME(),
        CONSTRAINT [PK_UserHealthMetrics] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [FK_UserHealthMetrics_Users] FOREIGN KEY ([UserId]) REFERENCES [dbo].[Users] ([Id]) ON DELETE CASCADE
    );

    CREATE NONCLUSTERED INDEX [IX_UserHealthMetrics_UserId] ON [dbo].[UserHealthMetrics] ([UserId] ASC);
END
GO

-- ============================================================================
-- NHÓM 2: CHUYÊN KHOA, CƠ SỞ Y TẾ & DỊCH VỤ
-- ============================================================================

-- Bảng: Specialties (Danh mục chuyên khoa y tế)
IF OBJECT_ID(N'[dbo].[Specialties]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[Specialties] (
        [Id] NVARCHAR(64) NOT NULL,
        [Slug] NVARCHAR(128) NOT NULL,
        [Name] NVARCHAR(256) NOT NULL,
        [IconName] NVARCHAR(64) NOT NULL,
        [ColorBg] NVARCHAR(32) NOT NULL DEFAULT '#EBF5FF',
        [Description] NVARCHAR(MAX) NULL,
        [DisplayOrder] INT NOT NULL DEFAULT 0,
        [ShowHome] BIT NOT NULL DEFAULT 1,
        [DoctorCount] INT NOT NULL DEFAULT 0,
        CONSTRAINT [PK_Specialties] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [UQ_Specialties_Slug] UNIQUE NONCLUSTERED ([Slug] ASC)
    );

    CREATE NONCLUSTERED INDEX [IX_Specialties_Slug] ON [dbo].[Specialties] ([Slug] ASC);
END
GO

-- Bảng: Facilities (Bệnh viện, phòng khám, cơ sở y tế)
IF OBJECT_ID(N'[dbo].[Facilities]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[Facilities] (
        [Id] NVARCHAR(64) NOT NULL,
        [Slug] NVARCHAR(128) NOT NULL,
        [Type] NVARCHAR(32) NOT NULL DEFAULT 'HOSPITAL',
        [Name] NVARCHAR(256) NOT NULL,
        [Slogan] NVARCHAR(500) NULL,
        [Logo] NVARCHAR(MAX) NULL,
        [CoverImage] NVARCHAR(MAX) NULL,
        [FullAddress] NVARCHAR(500) NOT NULL,
        [Province] NVARCHAR(100) NOT NULL,
        [District] NVARCHAR(100) NOT NULL,
        [Ward] NVARCHAR(100) NOT NULL,
        [Latitude] DECIMAL(10, 7) NULL,
        [Longitude] DECIMAL(10, 7) NULL,
        [NoticeModalContent] NVARCHAR(MAX) NULL,
        [Intro] NVARCHAR(MAX) NULL,
        [Rating] DECIMAL(3, 2) NOT NULL DEFAULT 5.00,
        [ReviewCount] INT NOT NULL DEFAULT 0,
        [IsFeaturedHome] BIT NOT NULL DEFAULT 0,
        [AdminUserId] NVARCHAR(64) NULL,
        [CreatedAt] DATETIME2(7) NOT NULL DEFAULT SYSUTCDATETIME(),
        CONSTRAINT [PK_Facilities] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [UQ_Facilities_Slug] UNIQUE NONCLUSTERED ([Slug] ASC),
        CONSTRAINT [CK_Facilities_Type] CHECK ([Type] IN ('HOSPITAL', 'CLINIC', 'VACCINATION'))
    );

    CREATE NONCLUSTERED INDEX [IX_Facilities_Slug] ON [dbo].[Facilities] ([Slug] ASC);
    CREATE NONCLUSTERED INDEX [IX_Facilities_Province] ON [dbo].[Facilities] ([Province] ASC);
END
GO

-- Bảng: FacilityImages (Thư viện hình ảnh cơ sở y tế)
IF OBJECT_ID(N'[dbo].[FacilityImages]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[FacilityImages] (
        [Id] INT IDENTITY(1, 1) NOT NULL,
        [FacilityId] NVARCHAR(64) NOT NULL,
        [ImageUrl] NVARCHAR(MAX) NOT NULL,
        [DisplayOrder] INT NOT NULL DEFAULT 0,
        CONSTRAINT [PK_FacilityImages] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [FK_FacilityImages_Facilities] FOREIGN KEY ([FacilityId]) REFERENCES [dbo].[Facilities] ([Id]) ON DELETE CASCADE
    );

    CREATE NONCLUSTERED INDEX [IX_FacilityImages_FacilityId] ON [dbo].[FacilityImages] ([FacilityId] ASC);
END
GO

-- Bảng: FacilityWorkingHours (Khung giờ làm việc)
IF OBJECT_ID(N'[dbo].[FacilityWorkingHours]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[FacilityWorkingHours] (
        [Id] INT IDENTITY(1, 1) NOT NULL,
        [FacilityId] NVARCHAR(64) NOT NULL,
        [Label] NVARCHAR(100) NOT NULL,
        [TimeRange] NVARCHAR(100) NOT NULL,
        CONSTRAINT [PK_FacilityWorkingHours] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [FK_FacilityWorkingHours_Facilities] FOREIGN KEY ([FacilityId]) REFERENCES [dbo].[Facilities] ([Id]) ON DELETE CASCADE
    );

    CREATE NONCLUSTERED INDEX [IX_FacilityWorkingHours_FacilityId] ON [dbo].[FacilityWorkingHours] ([FacilityId] ASC);
END
GO

-- Bảng: FacilityHotlines (Hotline liên hệ cơ sở y tế)
IF OBJECT_ID(N'[dbo].[FacilityHotlines]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[FacilityHotlines] (
        [Id] INT IDENTITY(1, 1) NOT NULL,
        [FacilityId] NVARCHAR(64) NOT NULL,
        [Label] NVARCHAR(100) NOT NULL,
        [PhoneNumber] NVARCHAR(50) NOT NULL,
        CONSTRAINT [PK_FacilityHotlines] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [FK_FacilityHotlines_Facilities] FOREIGN KEY ([FacilityId]) REFERENCES [dbo].[Facilities] ([Id]) ON DELETE CASCADE
    );

    CREATE NONCLUSTERED INDEX [IX_FacilityHotlines_FacilityId] ON [dbo].[FacilityHotlines] ([FacilityId] ASC);
END
GO

-- Bảng: FacilityServices (Danh mục dịch vụ kỹ thuật tại cơ sở y tế)
IF OBJECT_ID(N'[dbo].[FacilityServices]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[FacilityServices] (
        [Id] NVARCHAR(64) NOT NULL,
        [FacilityId] NVARCHAR(64) NOT NULL,
        [Name] NVARCHAR(256) NOT NULL,
        [Category] NVARCHAR(100) NOT NULL,
        [Price] DECIMAL(18, 2) NOT NULL DEFAULT 0,
        [DurationMinutes] INT NOT NULL DEFAULT 30,
        [Bhyt] BIT NOT NULL DEFAULT 0,
        [Description] NVARCHAR(MAX) NULL,
        CONSTRAINT [PK_FacilityServices] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [FK_FacilityServices_Facilities] FOREIGN KEY ([FacilityId]) REFERENCES [dbo].[Facilities] ([Id]) ON DELETE CASCADE
    );

    CREATE NONCLUSTERED INDEX [IX_FacilityServices_FacilityId] ON [dbo].[FacilityServices] ([FacilityId] ASC);
END
GO

-- Bảng: FacilitySpecialties (Trung gian N-N: Cơ sở y tế <-> Chuyên khoa)
IF OBJECT_ID(N'[dbo].[FacilitySpecialties]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[FacilitySpecialties] (
        [FacilityId] NVARCHAR(64) NOT NULL,
        [SpecialtyId] NVARCHAR(64) NOT NULL,
        CONSTRAINT [PK_FacilitySpecialties] PRIMARY KEY CLUSTERED ([FacilityId] ASC, [SpecialtyId] ASC),
        CONSTRAINT [FK_FacilitySpecialties_Facilities] FOREIGN KEY ([FacilityId]) REFERENCES [dbo].[Facilities] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_FacilitySpecialties_Specialties] FOREIGN KEY ([SpecialtyId]) REFERENCES [dbo].[Specialties] ([Id]) ON DELETE CASCADE
    );
END
GO

-- ============================================================================
-- NHÓM 3: BÁC SĨ & HỒ SƠ CHUYÊN MÔN
-- ============================================================================

-- Bảng: Doctors (Danh mục Bác sĩ)
IF OBJECT_ID(N'[dbo].[Doctors]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[Doctors] (
        [Id] NVARCHAR(64) NOT NULL,
        [Slug] NVARCHAR(128) NOT NULL,
        [Title] NVARCHAR(64) NOT NULL,
        [FullName] NVARCHAR(256) NOT NULL,
        [Gender] NVARCHAR(10) NOT NULL,
        [Avatar] NVARCHAR(MAX) NULL,
        [ExperienceYears] INT NOT NULL DEFAULT 0,
        [Position] NVARCHAR(256) NULL,
        [Workplace] NVARCHAR(256) NULL,
        [FacilityId] NVARCHAR(64) NULL,
        [ClinicAddress] NVARCHAR(500) NULL,
        [Intro] NVARCHAR(MAX) NULL,
        [Price] DECIMAL(18, 2) NOT NULL DEFAULT 0,
        [OnlinePrice] DECIMAL(18, 2) NULL,
        [BookingNotice] NVARCHAR(MAX) NULL,
        [Rating] DECIMAL(3, 2) NOT NULL DEFAULT 5.00,
        [ReviewCount] INT NOT NULL DEFAULT 0,
        [IsVerified] BIT NOT NULL DEFAULT 1,
        [IsFeaturedHome] BIT NOT NULL DEFAULT 0,
        [IsOnlineConsultAvailable] BIT NOT NULL DEFAULT 0,
        [IsOnlineNow] BIT NOT NULL DEFAULT 0,
        [Status] NVARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
        [ConsultationsCount] INT NOT NULL DEFAULT 0,
        [CreatedAt] DATETIME2(7) NOT NULL DEFAULT SYSUTCDATETIME(),
        CONSTRAINT [PK_Doctors] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [UQ_Doctors_Slug] UNIQUE NONCLUSTERED ([Slug] ASC),
        CONSTRAINT [FK_Doctors_Facilities] FOREIGN KEY ([FacilityId]) REFERENCES [dbo].[Facilities] ([Id]) ON DELETE SET NULL,
        CONSTRAINT [CK_Doctors_Gender] CHECK ([Gender] IN ('NAM', 'NU')),
        CONSTRAINT [CK_Doctors_Status] CHECK ([Status] IN ('ACTIVE', 'PENDING', 'SUSPENDED'))
    );

    CREATE NONCLUSTERED INDEX [IX_Doctors_Slug] ON [dbo].[Doctors] ([Slug] ASC);
    CREATE NONCLUSTERED INDEX [IX_Doctors_FacilityId] ON [dbo].[Doctors] ([FacilityId] ASC);
    CREATE NONCLUSTERED INDEX [IX_Doctors_FullName] ON [dbo].[Doctors] ([FullName] ASC);
END
GO

-- Bảng: DoctorSpecialties (Trung gian N-N: Bác sĩ <-> Chuyên khoa)
IF OBJECT_ID(N'[dbo].[DoctorSpecialties]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[DoctorSpecialties] (
        [DoctorId] NVARCHAR(64) NOT NULL,
        [SpecialtyId] NVARCHAR(64) NOT NULL,
        CONSTRAINT [PK_DoctorSpecialties] PRIMARY KEY CLUSTERED ([DoctorId] ASC, [SpecialtyId] ASC),
        CONSTRAINT [FK_DoctorSpecialties_Doctors] FOREIGN KEY ([DoctorId]) REFERENCES [dbo].[Doctors] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_DoctorSpecialties_Specialties] FOREIGN KEY ([SpecialtyId]) REFERENCES [dbo].[Specialties] ([Id]) ON DELETE CASCADE
    );
END
GO

-- Bảng: DoctorDiseases (Danh mục bệnh điều trị)
IF OBJECT_ID(N'[dbo].[DoctorDiseases]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[DoctorDiseases] (
        [Id] INT IDENTITY(1, 1) NOT NULL,
        [DoctorId] NVARCHAR(64) NOT NULL,
        [DiseaseName] NVARCHAR(256) NOT NULL,
        CONSTRAINT [PK_DoctorDiseases] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [FK_DoctorDiseases_Doctors] FOREIGN KEY ([DoctorId]) REFERENCES [dbo].[Doctors] ([Id]) ON DELETE CASCADE
    );

    CREATE NONCLUSTERED INDEX [IX_DoctorDiseases_DoctorId] ON [dbo].[DoctorDiseases] ([DoctorId] ASC);
END
GO

-- Bảng: DoctorTrainings (Quá trình đào tạo)
IF OBJECT_ID(N'[dbo].[DoctorTrainings]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[DoctorTrainings] (
        [Id] INT IDENTITY(1, 1) NOT NULL,
        [DoctorId] NVARCHAR(64) NOT NULL,
        [Year] NVARCHAR(20) NOT NULL,
        [Title] NVARCHAR(256) NOT NULL,
        [Institution] NVARCHAR(256) NOT NULL,
        CONSTRAINT [PK_DoctorTrainings] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [FK_DoctorTrainings_Doctors] FOREIGN KEY ([DoctorId]) REFERENCES [dbo].[Doctors] ([Id]) ON DELETE CASCADE
    );

    CREATE NONCLUSTERED INDEX [IX_DoctorTrainings_DoctorId] ON [dbo].[DoctorTrainings] ([DoctorId] ASC);
END
GO

-- Bảng: DoctorExperiences (Kinh nghiệm công tác)
IF OBJECT_ID(N'[dbo].[DoctorExperiences]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[DoctorExperiences] (
        [Id] INT IDENTITY(1, 1) NOT NULL,
        [DoctorId] NVARCHAR(64) NOT NULL,
        [Period] NVARCHAR(50) NOT NULL,
        [Role] NVARCHAR(256) NOT NULL,
        [Workplace] NVARCHAR(256) NOT NULL,
        CONSTRAINT [PK_DoctorExperiences] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [FK_DoctorExperiences_Doctors] FOREIGN KEY ([DoctorId]) REFERENCES [dbo].[Doctors] ([Id]) ON DELETE CASCADE
    );

    CREATE NONCLUSTERED INDEX [IX_DoctorExperiences_DoctorId] ON [dbo].[DoctorExperiences] ([DoctorId] ASC);
END
GO

-- Bảng: DoctorAwards (Bằng khen, giải thưởng)
IF OBJECT_ID(N'[dbo].[DoctorAwards]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[DoctorAwards] (
        [Id] INT IDENTITY(1, 1) NOT NULL,
        [DoctorId] NVARCHAR(64) NOT NULL,
        [Year] NVARCHAR(20) NOT NULL,
        [Title] NVARCHAR(256) NOT NULL,
        CONSTRAINT [PK_DoctorAwards] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [FK_DoctorAwards_Doctors] FOREIGN KEY ([DoctorId]) REFERENCES [dbo].[Doctors] ([Id]) ON DELETE CASCADE
    );

    CREATE NONCLUSTERED INDEX [IX_DoctorAwards_DoctorId] ON [dbo].[DoctorAwards] ([DoctorId] ASC);
END
GO

-- ============================================================================
-- NHÓM 4: LỊCH HẸN & BỆNH ÁN
-- ============================================================================

-- Bảng: Appointments (Lịch khám bệnh)
IF OBJECT_ID(N'[dbo].[Appointments]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[Appointments] (
        [Id] NVARCHAR(64) NOT NULL,
        [BookingCode] NVARCHAR(50) NOT NULL,
        [QueueNumber] INT NOT NULL DEFAULT 1,
        [PatientProfileId] NVARCHAR(64) NOT NULL,
        [UserId] NVARCHAR(64) NOT NULL,
        [BookingForType] NVARCHAR(32) NOT NULL DEFAULT 'DOCTOR',
        [DoctorId] NVARCHAR(64) NULL,
        [FacilityId] NVARCHAR(64) NULL,
        [SpecialtyId] NVARCHAR(64) NULL,
        [ServiceId] NVARCHAR(64) NULL,
        [ServiceName] NVARCHAR(256) NOT NULL,
        [BookingDate] DATE NOT NULL,
        [TimeSlot] NVARCHAR(50) NOT NULL,
        [Shift] NVARCHAR(20) NOT NULL DEFAULT 'MORNING',
        [RoomName] NVARCHAR(100) NULL,
        [SymptomReason] NVARCHAR(MAX) NOT NULL,
        [ConsultationFee] DECIMAL(18, 2) NOT NULL DEFAULT 0,
        [ServiceFee] DECIMAL(18, 2) NOT NULL DEFAULT 0,
        [TotalAmount] DECIMAL(18, 2) NOT NULL DEFAULT 0,
        [PaymentMethod] NVARCHAR(32) NOT NULL DEFAULT 'AT_FACILITY',
        [PaymentStatus] NVARCHAR(32) NOT NULL DEFAULT 'UNPAID',
        [Status] NVARCHAR(32) NOT NULL DEFAULT 'CONFIRMED',
        [CancelReason] NVARCHAR(MAX) NULL,
        [CancelledAt] DATETIME2(7) NULL,
        [Notes] NVARCHAR(MAX) NULL,
        [PrescriptionSummary] NVARCHAR(MAX) NULL,
        [CreatedAt] DATETIME2(7) NOT NULL DEFAULT SYSUTCDATETIME(),
        CONSTRAINT [PK_Appointments] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [UQ_Appointments_BookingCode] UNIQUE NONCLUSTERED ([BookingCode] ASC),
        CONSTRAINT [FK_Appointments_PatientProfiles] FOREIGN KEY ([PatientProfileId]) REFERENCES [dbo].[PatientProfiles] ([Id]),
        CONSTRAINT [FK_Appointments_Users] FOREIGN KEY ([UserId]) REFERENCES [dbo].[Users] ([Id]),
        CONSTRAINT [FK_Appointments_Doctors] FOREIGN KEY ([DoctorId]) REFERENCES [dbo].[Doctors] ([Id]) ON DELETE SET NULL,
        CONSTRAINT [FK_Appointments_Facilities] FOREIGN KEY ([FacilityId]) REFERENCES [dbo].[Facilities] ([Id]) ON DELETE SET NULL,
        CONSTRAINT [FK_Appointments_Specialties] FOREIGN KEY ([SpecialtyId]) REFERENCES [dbo].[Specialties] ([Id]) ON DELETE SET NULL,
        CONSTRAINT [CK_Appointments_BookingForType] CHECK ([BookingForType] IN ('DOCTOR', 'FACILITY', 'VACCINATION')),
        CONSTRAINT [CK_Appointments_Shift] CHECK ([Shift] IN ('MORNING', 'AFTERNOON')),
        CONSTRAINT [CK_Appointments_PaymentStatus] CHECK ([PaymentStatus] IN ('UNPAID', 'PAID', 'REFUNDED')),
        CONSTRAINT [CK_Appointments_Status] CHECK ([Status] IN ('CONFIRMED', 'CHECKED_IN', 'IN_CONSULTATION', 'COMPLETED', 'CANCELLED', 'NO_SHOW'))
    );

    CREATE NONCLUSTERED INDEX [IX_Appointments_BookingCode] ON [dbo].[Appointments] ([BookingCode] ASC);
    CREATE NONCLUSTERED INDEX [IX_Appointments_BookingDate] ON [dbo].[Appointments] ([BookingDate] ASC);
    CREATE NONCLUSTERED INDEX [IX_Appointments_UserId] ON [dbo].[Appointments] ([UserId] ASC);
    CREATE NONCLUSTERED INDEX [IX_Appointments_DoctorId] ON [dbo].[Appointments] ([DoctorId] ASC);
    CREATE NONCLUSTERED INDEX [IX_Appointments_FacilityId] ON [dbo].[Appointments] ([FacilityId] ASC);
    CREATE NONCLUSTERED INDEX [IX_Appointments_Status] ON [dbo].[Appointments] ([Status] ASC);
END
GO

-- Bảng: AppointmentAttachments (File đính kèm kết quả xét nghiệm / đơn thuốc)
IF OBJECT_ID(N'[dbo].[AppointmentAttachments]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[AppointmentAttachments] (
        [Id] INT IDENTITY(1, 1) NOT NULL,
        [AppointmentId] NVARCHAR(64) NOT NULL,
        [FileUrl] NVARCHAR(500) NOT NULL,
        [CreatedAt] DATETIME2(7) NOT NULL DEFAULT SYSUTCDATETIME(),
        CONSTRAINT [PK_AppointmentAttachments] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [FK_AppointmentAttachments_Appointments] FOREIGN KEY ([AppointmentId]) REFERENCES [dbo].[Appointments] ([Id]) ON DELETE CASCADE
    );

    CREATE NONCLUSTERED INDEX [IX_AppointmentAttachments_AppointmentId] ON [dbo].[AppointmentAttachments] ([AppointmentId] ASC);
END
GO

-- Bảng: HealthRecords (Sổ y bạ điện tử cá nhân)
IF OBJECT_ID(N'[dbo].[HealthRecords]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[HealthRecords] (
        [Id] NVARCHAR(64) NOT NULL,
        [UserId] NVARCHAR(64) NOT NULL,
        [AppointmentId] NVARCHAR(64) NULL,
        [DoctorName] NVARCHAR(256) NOT NULL,
        [FacilityName] NVARCHAR(256) NOT NULL,
        [Diagnosis] NVARCHAR(MAX) NOT NULL,
        [Prescription] NVARCHAR(MAX) NULL,
        [TestResults] NVARCHAR(MAX) NULL,
        [VisitDate] DATE NOT NULL,
        [CreatedAt] DATETIME2(7) NOT NULL DEFAULT SYSUTCDATETIME(),
        CONSTRAINT [PK_HealthRecords] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [FK_HealthRecords_Users] FOREIGN KEY ([UserId]) REFERENCES [dbo].[Users] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_HealthRecords_Appointments] FOREIGN KEY ([AppointmentId]) REFERENCES [dbo].[Appointments] ([Id]) ON DELETE SET NULL
    );

    CREATE NONCLUSTERED INDEX [IX_HealthRecords_UserId] ON [dbo].[HealthRecords] ([UserId] ASC);
END
GO

-- ============================================================================
-- NHÓM 5: TƯ VẤN TRỰC TUYẾN & ĐÁNH GIÁ
-- ============================================================================

-- Bảng: OnlineConsultationSessions (Phiên khám trực tuyến / Telehealth)
IF OBJECT_ID(N'[dbo].[OnlineConsultationSessions]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[OnlineConsultationSessions] (
        [Id] NVARCHAR(64) NOT NULL,
        [DoctorId] NVARCHAR(64) NOT NULL,
        [PatientId] NVARCHAR(64) NOT NULL,
        [PatientName] NVARCHAR(256) NOT NULL,
        [Type] NVARCHAR(20) NOT NULL DEFAULT 'CHAT',
        [Status] NVARCHAR(32) NOT NULL DEFAULT 'WAITING',
        [Price] DECIMAL(18, 2) NOT NULL DEFAULT 0,
        [CreatedAt] DATETIME2(7) NOT NULL DEFAULT SYSUTCDATETIME(),
        [EndedAt] DATETIME2(7) NULL,
        CONSTRAINT [PK_OnlineConsultationSessions] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [FK_OnlineConsultationSessions_Doctors] FOREIGN KEY ([DoctorId]) REFERENCES [dbo].[Doctors] ([Id]),
        CONSTRAINT [FK_OnlineConsultationSessions_Users] FOREIGN KEY ([PatientId]) REFERENCES [dbo].[Users] ([Id]),
        CONSTRAINT [CK_OnlineConsultationSessions_Type] CHECK ([Type] IN ('CHAT', 'VIDEO')),
        CONSTRAINT [CK_OnlineConsultationSessions_Status] CHECK ([Status] IN ('WAITING', 'IN_PROGRESS', 'COMPLETED', 'CANCELLED'))
    );

    CREATE NONCLUSTERED INDEX [IX_OnlineConsultationSessions_DoctorId] ON [dbo].[OnlineConsultationSessions] ([DoctorId] ASC);
    CREATE NONCLUSTERED INDEX [IX_OnlineConsultationSessions_PatientId] ON [dbo].[OnlineConsultationSessions] ([PatientId] ASC);
END
GO

-- Bảng: ConsultationMessages (Tin nhắn trao đổi trong phiên tư vấn)
IF OBJECT_ID(N'[dbo].[ConsultationMessages]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[ConsultationMessages] (
        [Id] NVARCHAR(64) NOT NULL,
        [SessionId] NVARCHAR(64) NOT NULL,
        [SenderRole] NVARCHAR(20) NOT NULL,
        [Content] NVARCHAR(MAX) NOT NULL,
        [AttachmentUrl] NVARCHAR(500) NULL,
        [IsRead] BIT NOT NULL DEFAULT 0,
        [CreatedAt] DATETIME2(7) NOT NULL DEFAULT SYSUTCDATETIME(),
        CONSTRAINT [PK_ConsultationMessages] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [FK_ConsultationMessages_Sessions] FOREIGN KEY ([SessionId]) REFERENCES [dbo].[OnlineConsultationSessions] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [CK_ConsultationMessages_SenderRole] CHECK ([SenderRole] IN ('PATIENT', 'DOCTOR'))
    );

    CREATE NONCLUSTERED INDEX [IX_ConsultationMessages_SessionId] ON [dbo].[ConsultationMessages] ([SessionId] ASC);
END
GO

-- Bảng: Reviews (Đánh giá Bác sĩ / Cơ sở y tế)
IF OBJECT_ID(N'[dbo].[Reviews]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[Reviews] (
        [Id] NVARCHAR(64) NOT NULL,
        [TargetType] NVARCHAR(32) NOT NULL,
        [TargetId] NVARCHAR(64) NOT NULL,
        [UserId] NVARCHAR(64) NULL,
        [AuthorName] NVARCHAR(256) NOT NULL,
        [Rating] INT NOT NULL DEFAULT 5,
        [Comment] NVARCHAR(MAX) NOT NULL,
        [IsApproved] BIT NOT NULL DEFAULT 1,
        [Reply] NVARCHAR(MAX) NULL,
        [CreatedAt] DATETIME2(7) NOT NULL DEFAULT SYSUTCDATETIME(),
        CONSTRAINT [PK_Reviews] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [FK_Reviews_Users] FOREIGN KEY ([UserId]) REFERENCES [dbo].[Users] ([Id]) ON DELETE SET NULL,
        CONSTRAINT [CK_Reviews_TargetType] CHECK ([TargetType] IN ('DOCTOR', 'FACILITY')),
        CONSTRAINT [CK_Reviews_Rating] CHECK ([Rating] BETWEEN 1 AND 5)
    );

    CREATE NONCLUSTERED INDEX [IX_Reviews_Target] ON [dbo].[Reviews] ([TargetType] ASC, [TargetId] ASC);
END
GO

-- ============================================================================
-- NHÓM 6: TIN TỨC, TIÊM CHỦNG, CHUYÊN GIA & HỆ THỐNG
-- ============================================================================

-- Bảng: MedicalExperts (Hội đồng chuyên gia cố vấn)
IF OBJECT_ID(N'[dbo].[MedicalExperts]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[MedicalExperts] (
        [Id] NVARCHAR(64) NOT NULL,
        [Slug] NVARCHAR(128) NOT NULL,
        [Name] NVARCHAR(256) NOT NULL,
        [Title] NVARCHAR(128) NOT NULL,
        [Specialty] NVARCHAR(128) NOT NULL,
        [Avatar] NVARCHAR(MAX) NULL,
        [Bio] NVARCHAR(MAX) NULL,
        [Workplace] NVARCHAR(256) NULL,
        [PublishedArticlesCount] INT NOT NULL DEFAULT 0,
        CONSTRAINT [PK_MedicalExperts] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [UQ_MedicalExperts_Slug] UNIQUE NONCLUSTERED ([Slug] ASC)
    );
END
GO

-- Bảng: NewsArticles (Tin tức & Cẩm nang y tế)
IF OBJECT_ID(N'[dbo].[NewsArticles]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[NewsArticles] (
        [Id] NVARCHAR(64) NOT NULL,
        [Slug] NVARCHAR(128) NOT NULL,
        [Title] NVARCHAR(500) NOT NULL,
        [Summary] NVARCHAR(MAX) NOT NULL,
        [Content] NVARCHAR(MAX) NOT NULL,
        [Category] NVARCHAR(50) NOT NULL,
        [CoverImage] NVARCHAR(MAX) NULL,
        [AuthorName] NVARCHAR(256) NOT NULL,
        [ReviewerName] NVARCHAR(256) NULL,
        [ReviewerTitle] NVARCHAR(128) NULL,
        [ReviewerAvatar] NVARCHAR(MAX) NULL,
        [Views] INT NOT NULL DEFAULT 0,
        [Status] NVARCHAR(32) NOT NULL DEFAULT 'PUBLISHED',
        [ReferencesList] NVARCHAR(MAX) NULL,
        [CreatedAt] DATETIME2(7) NOT NULL DEFAULT SYSUTCDATETIME(),
        [UpdatedAt] DATETIME2(7) NOT NULL DEFAULT SYSUTCDATETIME(),
        CONSTRAINT [PK_NewsArticles] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [UQ_NewsArticles_Slug] UNIQUE NONCLUSTERED ([Slug] ASC),
        CONSTRAINT [CK_NewsArticles_Category] CHECK ([Category] IN ('THUOC', 'DUOC_LIEU', 'BENH', 'CO_THE', 'TIN_TUC')),
        CONSTRAINT [CK_NewsArticles_Status] CHECK ([Status] IN ('DRAFT', 'PENDING', 'PUBLISHED', 'SCHEDULED'))
    );

    CREATE NONCLUSTERED INDEX [IX_NewsArticles_Slug] ON [dbo].[NewsArticles] ([Slug] ASC);
    CREATE NONCLUSTERED INDEX [IX_NewsArticles_Category] ON [dbo].[NewsArticles] ([Category] ASC);
END
GO

-- Bảng: ArticleTags (Thẻ từ khóa bài viết)
IF OBJECT_ID(N'[dbo].[ArticleTags]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[ArticleTags] (
        [ArticleId] NVARCHAR(64) NOT NULL,
        [TagName] NVARCHAR(100) NOT NULL,
        CONSTRAINT [PK_ArticleTags] PRIMARY KEY CLUSTERED ([ArticleId] ASC, [TagName] ASC),
        CONSTRAINT [FK_ArticleTags_Articles] FOREIGN KEY ([ArticleId]) REFERENCES [dbo].[NewsArticles] ([Id]) ON DELETE CASCADE
    );
END
GO

-- Bảng: Vaccines (Danh mục vắc xin tiêm chủng)
IF OBJECT_ID(N'[dbo].[Vaccines]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[Vaccines] (
        [Id] NVARCHAR(64) NOT NULL,
        [Name] NVARCHAR(256) NOT NULL,
        [DiseasePrevention] NVARCHAR(MAX) NOT NULL,
        [OriginCountry] NVARCHAR(100) NOT NULL,
        [TargetAge] NVARCHAR(100) NOT NULL,
        [Price] DECIMAL(18, 2) NOT NULL DEFAULT 0,
        CONSTRAINT [PK_Vaccines] PRIMARY KEY CLUSTERED ([Id] ASC)
    );
END
GO

-- Bảng: VaccineCenterStocks (Tồn kho vắc xin theo cơ sở tiêm chủng)
IF OBJECT_ID(N'[dbo].[VaccineCenterStocks]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[VaccineCenterStocks] (
        [VaccineId] NVARCHAR(64) NOT NULL,
        [FacilityId] NVARCHAR(64) NOT NULL,
        [StockCount] INT NOT NULL DEFAULT 0,
        CONSTRAINT [PK_VaccineCenterStocks] PRIMARY KEY CLUSTERED ([VaccineId] ASC, [FacilityId] ASC),
        CONSTRAINT [FK_VaccineCenterStocks_Vaccines] FOREIGN KEY ([VaccineId]) REFERENCES [dbo].[Vaccines] ([Id]) ON DELETE CASCADE,
        CONSTRAINT [FK_VaccineCenterStocks_Facilities] FOREIGN KEY ([FacilityId]) REFERENCES [dbo].[Facilities] ([Id]) ON DELETE CASCADE
    );
END
GO

-- Bảng: AppNotifications (Thông báo gửi cho người dùng)
IF OBJECT_ID(N'[dbo].[AppNotifications]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[AppNotifications] (
        [Id] NVARCHAR(64) NOT NULL,
        [ToUserId] NVARCHAR(64) NOT NULL,
        [Type] NVARCHAR(50) NOT NULL,
        [Title] NVARCHAR(256) NOT NULL,
        [Body] NVARCHAR(MAX) NOT NULL,
        [Link] NVARCHAR(500) NULL,
        [IsRead] BIT NOT NULL DEFAULT 0,
        [CreatedAt] DATETIME2(7) NOT NULL DEFAULT SYSUTCDATETIME(),
        CONSTRAINT [PK_AppNotifications] PRIMARY KEY CLUSTERED ([Id] ASC),
        CONSTRAINT [FK_AppNotifications_Users] FOREIGN KEY ([ToUserId]) REFERENCES [dbo].[Users] ([Id]) ON DELETE CASCADE
    );

    CREATE NONCLUSTERED INDEX [IX_AppNotifications_ToUserId] ON [dbo].[AppNotifications] ([ToUserId] ASC, [IsRead] ASC);
END
GO

-- Bảng: AuditLogs (Nhật ký kiểm toán hệ thống)
IF OBJECT_ID(N'[dbo].[AuditLogs]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[AuditLogs] (
        [Id] NVARCHAR(64) NOT NULL,
        [Timestamp] DATETIME2(7) NOT NULL DEFAULT SYSUTCDATETIME(),
        [UserEmail] NVARCHAR(256) NOT NULL,
        [UserRole] NVARCHAR(32) NOT NULL,
        [Action] NVARCHAR(100) NOT NULL,
        [Module] NVARCHAR(100) NOT NULL,
        [Details] NVARCHAR(MAX) NULL,
        CONSTRAINT [PK_AuditLogs] PRIMARY KEY CLUSTERED ([Id] ASC)
    );

    CREATE NONCLUSTERED INDEX [IX_AuditLogs_Timestamp] ON [dbo].[AuditLogs] ([Timestamp] DESC);
END
GO

-- Bảng: SystemSettings (Cấu hình hệ thống - Key/Value)
IF OBJECT_ID(N'[dbo].[SystemSettings]', N'U') IS NULL
BEGIN
    CREATE TABLE [dbo].[SystemSettings] (
        [SettingKey] NVARCHAR(100) NOT NULL,
        [SettingValue] NVARCHAR(MAX) NOT NULL,
        [Description] NVARCHAR(256) NULL,
        [UpdatedAt] DATETIME2(7) NOT NULL DEFAULT SYSUTCDATETIME(),
        CONSTRAINT [PK_SystemSettings] PRIMARY KEY CLUSTERED ([SettingKey] ASC)
    );
END
GO

-- ============================================================================
-- VIEWS TIỆN ÍCH CHO SQL SERVER MANAGEMENT STUDIO (SSMS)
-- ============================================================================

-- View: Chi tiết lịch hẹn khám đầy đủ thông tin bác sĩ, phòng khám, bệnh nhân
CREATE OR ALTER VIEW [dbo].[vw_AppointmentDetails]
AS
SELECT 
    a.[Id] AS AppointmentId,
    a.[BookingCode],
    a.[BookingDate],
    a.[TimeSlot],
    a.[Shift],
    a.[RoomName],
    a.[Status] AS AppointmentStatus,
    a.[TotalAmount],
    a.[PaymentMethod],
    a.[PaymentStatus],
    p.[FullName] AS PatientName,
    p.[Phone] AS PatientPhone,
    p.[Dob] AS PatientDob,
    p.[Gender] AS PatientGender,
    d.[FullName] AS DoctorName,
    d.[Title] AS DoctorTitle,
    f.[Name] AS FacilityName,
    f.[FullAddress] AS FacilityAddress,
    s.[Name] AS SpecialtyName
FROM [dbo].[Appointments] a
INNER JOIN [dbo].[PatientProfiles] p ON a.[PatientProfileId] = p.[Id]
LEFT JOIN [dbo].[Doctors] d ON a.[DoctorId] = d.[Id]
LEFT JOIN [dbo].[Facilities] f ON a.[FacilityId] = f.[Id]
LEFT JOIN [dbo].[Specialties] s ON a.[SpecialtyId] = s.[Id];
GO

PRINT N'MediBook SQL Server Schema created successfully!';
GO
