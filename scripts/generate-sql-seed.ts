import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);
import { INITIAL_USERS, INITIAL_PATIENT_PROFILES } from '../src/data/users';
import { INITIAL_SPECIALTIES } from '../src/data/specialties';
import { INITIAL_FACILITIES } from '../src/data/facilities';
import { INITIAL_DOCTORS } from '../src/data/doctors';
import { INITIAL_ARTICLES } from '../src/data/articles';
import { INITIAL_EXPERTS } from '../src/data/experts';
import { INITIAL_VACCINES } from '../src/data/vaccines';
import { INITIAL_SYSTEM_SETTINGS, INITIAL_HOME_SECTIONS } from '../src/data/system';
import { INITIAL_REVIEWS } from '../src/data/reviews';

function esc(val: any): string {
  if (val === null || val === undefined) return 'NULL';
  if (typeof val === 'boolean') return val ? '1' : '0';
  if (typeof val === 'number') return isNaN(val) ? '0' : String(val);
  const s = String(val).replace(/'/g, "''");
  return `N'${s}'`;
}

let sql = `-- ============================================================================
-- MEDIBOOK SEED DATA FOR MICROSOFT SQL SERVER
-- Database: MediBookDb
-- Description: Dữ liệu khởi tạo chuẩn hóa quan hệ cho MediBook
-- Windows: run with sqlcmd -f 65001 to preserve Vietnamese text.
-- ============================================================================

USE [MediBookDb];
GO

SET NOCOUNT ON;
GO

PRINT N'Seeding Specialties...';
`;

for (const s of INITIAL_SPECIALTIES) {
  sql += `
IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = ${esc(s.id)})
BEGIN
    INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
    VALUES (${esc(s.id)}, ${esc(s.slug)}, ${esc(s.name)}, ${esc(s.iconName)}, ${esc(s.colorBg)}, ${esc(s.description)}, ${s.order || 0}, ${esc(s.showHome)}, ${s.doctorCount || 0});
END
`;
}

sql += `\nPRINT N'Seeding Users...';\n`;
for (const u of INITIAL_USERS) {
  sql += `
IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = ${esc(u.id)})
BEGIN
    INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt])
    VALUES (${esc(u.id)}, ${esc(u.email)}, NULL, ${esc(u.name)}, ${esc(u.phone)}, ${esc(u.role)}, ${esc(u.avatar)}, ${esc(u.facilityId)}, ${esc(u.doctorId)}, ${esc(u.status || 'active')}, 0, ${esc(u.createdAt)});
END
`;
}

sql += `\nPRINT N'Seeding Facilities...';\n`;
for (const f of INITIAL_FACILITIES) {
  sql += `
IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = ${esc(f.id)})
BEGIN
    INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude], [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId])
    VALUES (${esc(f.id)}, ${esc(f.slug)}, ${esc(f.type)}, ${esc(f.name)}, ${esc(f.slogan)}, ${esc(f.logo)}, ${esc(f.coverImage)}, ${esc(f.address.full)}, ${esc(f.address.province)}, ${esc(f.address.district)}, ${esc(f.address.ward)}, ${f.address.coordinates?.lat || 'NULL'}, ${f.address.coordinates?.lng || 'NULL'}, ${esc(f.noticeModalContent)}, ${esc(f.intro)}, ${f.rating || 5}, ${f.reviewCount || 0}, ${esc(f.isFeaturedHome)}, ${esc(f.adminUserId)});
END
`;

  // Working hours
  if (Array.isArray(f.workingHours)) {
    for (const wh of f.workingHours) {
      sql += `INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (${esc(f.id)}, ${esc(wh.label)}, ${esc(wh.time)});\n`;
    }
  }

  // Hotlines
  if (Array.isArray(f.hotlines)) {
    for (const hl of f.hotlines) {
      sql += `INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (${esc(f.id)}, ${esc(hl.label)}, ${esc(hl.number)});\n`;
    }
  }

  // Services
  if (Array.isArray(f.services)) {
    for (const sv of f.services) {
      sql += `
IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilityServices] WHERE [Id] = ${esc(sv.id)})
BEGIN
    INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
    VALUES (${esc(sv.id)}, ${esc(f.id)}, ${esc(sv.name)}, ${esc(sv.category)}, ${sv.price || 0}, ${sv.durationMinutes || 30}, ${esc(sv.bhyt)}, ${esc(sv.description)});
END
`;
    }
  }

  // Specialties
  if (Array.isArray(f.specialtyIds)) {
    for (const spId of f.specialtyIds) {
      sql += `
IF NOT EXISTS (SELECT 1 FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = ${esc(f.id)} AND [SpecialtyId] = ${esc(spId)})
BEGIN
    INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (${esc(f.id)}, ${esc(spId)});
END
`;
    }
  }
}

sql += `\nPRINT N'Seeding Doctors...';\n`;
for (const d of INITIAL_DOCTORS) {
  sql += `
IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = ${esc(d.id)})
BEGIN
    INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow], [Status], [ConsultationsCount])
    VALUES (${esc(d.id)}, ${esc(d.slug)}, ${esc(d.title)}, ${esc(d.fullName)}, ${esc(d.gender)}, ${esc(d.avatar)}, ${d.experienceYears || 0}, ${esc(d.position)}, ${esc(d.workplace)}, ${esc(d.facilityId)}, ${esc(d.clinicAddress)}, ${esc(d.intro)}, ${d.price || 0}, ${esc(d.onlinePrice)}, ${esc(d.bookingNotice)}, ${d.rating || 5}, ${d.reviewCount || 0}, ${esc(d.isVerified)}, ${esc(d.isFeaturedHome)}, ${esc(d.isOnlineConsultAvailable)}, ${esc(d.isOnlineNow)}, ${esc(d.status)}, ${d.consultationsCount || 0});
END
`;

  // Doctor specialties
  if (Array.isArray(d.specialtyIds)) {
    for (const spId of d.specialtyIds) {
      sql += `
IF NOT EXISTS (SELECT 1 FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = ${esc(d.id)} AND [SpecialtyId] = ${esc(spId)})
BEGIN
    INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId]) VALUES (${esc(d.id)}, ${esc(spId)});
END
`;
    }
  }

  // Diseases treated
  if (Array.isArray(d.diseasesTreated)) {
    for (const dis of d.diseasesTreated) {
      sql += `INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (${esc(d.id)}, ${esc(dis)});\n`;
    }
  }

  // Trainings
  if (Array.isArray(d.training)) {
    for (const tr of d.training) {
      sql += `INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (${esc(d.id)}, ${esc(tr.year)}, ${esc(tr.title)}, ${esc(tr.institution)});\n`;
    }
  }

  // Experiences
  if (Array.isArray(d.experience)) {
    for (const ex of d.experience) {
      sql += `INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (${esc(d.id)}, ${esc(ex.period)}, ${esc(ex.role)}, ${esc(ex.workplace)});\n`;
    }
  }

  // Awards
  if (Array.isArray(d.awards)) {
    for (const aw of d.awards) {
      sql += `INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (${esc(d.id)}, ${esc(aw.year)}, ${esc(aw.title)});\n`;
    }
  }
}

sql += `\nPRINT N'Seeding Patient Profiles...';\n`;
for (const p of INITIAL_PATIENT_PROFILES) {
  sql += `
IF NOT EXISTS (SELECT 1 FROM [dbo].[PatientProfiles] WHERE [Id] = ${esc(p.id)})
BEGIN
    INSERT INTO [dbo].[PatientProfiles] ([Id], [UserId], [FullName], [Dob], [Gender], [Phone], [IdentityCard], [HealthInsuranceCode], [Province], [District], [Ward], [Street], [Relationship], [WeightKg], [HeightCm])
    VALUES (${esc(p.id)}, ${esc(p.userId)}, ${esc(p.fullName)}, ${esc(p.dob)}, ${esc(p.gender)}, ${esc(p.phone)}, ${esc(p.identityCard)}, ${esc(p.healthInsuranceCode)}, ${esc(p.address.province)}, ${esc(p.address.district)}, ${esc(p.address.ward)}, ${esc(p.address.street)}, ${esc(p.relationship)}, ${p.weight || 'NULL'}, ${p.height || 'NULL'});
END
`;
}

sql += `\nPRINT N'Seeding Experts...';\n`;
for (const exp of INITIAL_EXPERTS) {
  sql += `
IF NOT EXISTS (SELECT 1 FROM [dbo].[MedicalExperts] WHERE [Id] = ${esc(exp.id)})
BEGIN
    INSERT INTO [dbo].[MedicalExperts] ([Id], [Slug], [Name], [Title], [Specialty], [Avatar], [Bio], [Workplace], [PublishedArticlesCount])
    VALUES (${esc(exp.id)}, ${esc(exp.slug)}, ${esc(exp.name)}, ${esc(exp.title)}, ${esc(exp.specialty)}, ${esc(exp.avatar)}, ${esc(exp.bio)}, ${esc(exp.workplace)}, ${exp.publishedArticlesCount || 0});
END
`;
}

sql += `\nPRINT N'Seeding Vaccines...';\n`;
for (const v of INITIAL_VACCINES) {
  sql += `
IF NOT EXISTS (SELECT 1 FROM [dbo].[Vaccines] WHERE [Id] = ${esc(v.id)})
BEGIN
    INSERT INTO [dbo].[Vaccines] ([Id], [Name], [DiseasePrevention], [OriginCountry], [TargetAge], [Price])
    VALUES (${esc(v.id)}, ${esc(v.name)}, ${esc(v.diseasePrevention)}, ${esc(v.originCountry)}, ${esc(v.targetAge)}, ${v.price || 0});
END
`;
  if (v.stockByCenter) {
    for (const [facilityId, count] of Object.entries(v.stockByCenter)) {
      sql += `
IF NOT EXISTS (SELECT 1 FROM [dbo].[VaccineCenterStocks] WHERE [VaccineId] = ${esc(v.id)} AND [FacilityId] = ${esc(facilityId)})
BEGIN
    INSERT INTO [dbo].[VaccineCenterStocks] ([VaccineId], [FacilityId], [StockCount]) VALUES (${esc(v.id)}, ${esc(facilityId)}, ${count});
END
`;
    }
  }
}

sql += `\nPRINT N'Seeding Articles...';\n`;
for (const art of INITIAL_ARTICLES) {
  sql += `
IF NOT EXISTS (SELECT 1 FROM [dbo].[NewsArticles] WHERE [Id] = ${esc(art.id)})
BEGIN
    INSERT INTO [dbo].[NewsArticles] ([Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage], [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar], [Views], [Status], [ReferencesList], [CreatedAt], [UpdatedAt])
    VALUES (${esc(art.id)}, ${esc(art.slug)}, ${esc(art.title)}, ${esc(art.summary)}, ${esc(art.content)}, ${esc(art.category)}, ${esc(art.coverImage)}, ${esc(art.authorName)}, ${esc(art.medicalReviewer?.name)}, ${esc(art.medicalReviewer?.title)}, ${esc(art.medicalReviewer?.avatar)}, ${art.views || 0}, ${esc(art.status || 'PUBLISHED')}, ${esc(JSON.stringify(art.references || []))}, ${esc(art.updatedAt)}, ${esc(art.updatedAt)});
END
`;
  if (Array.isArray(art.tags)) {
    for (const tg of art.tags) {
      sql += `
IF NOT EXISTS (SELECT 1 FROM [dbo].[ArticleTags] WHERE [ArticleId] = ${esc(art.id)} AND [TagName] = ${esc(tg)})
BEGIN
    INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (${esc(art.id)}, ${esc(tg)});
END
`;
    }
  }
}

sql += `\nPRINT N'Seeding Reviews...';\n`;
for (const r of INITIAL_REVIEWS) {
  sql += `
IF NOT EXISTS (SELECT 1 FROM [dbo].[Reviews] WHERE [Id] = ${esc(r.id)})
BEGIN
    INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [AuthorName], [Rating], [Comment], [IsApproved], [Reply], [CreatedAt])
    VALUES (${esc(r.id)}, ${esc(r.targetType)}, ${esc(r.targetId)}, ${esc(r.authorName)}, ${r.rating || 5}, ${esc(r.comment)}, ${esc(r.isApproved)}, ${esc(r.reply)}, ${esc(r.createdAt)});
END
`;
}

sql += `\nPRINT N'Seeding System Settings...';\n`;
for (const [k, v] of Object.entries(INITIAL_SYSTEM_SETTINGS)) {
  const valStr = typeof v === 'object' ? JSON.stringify(v) : String(v);
  sql += `
IF NOT EXISTS (SELECT 1 FROM [dbo].[SystemSettings] WHERE [SettingKey] = ${esc(k)})
BEGIN
    INSERT INTO [dbo].[SystemSettings] ([SettingKey], [SettingValue], [Description]) VALUES (${esc(k)}, ${esc(valStr)}, N'MediBook system configuration');
END
`;
}

sql += `\nPRINT N'MediBook Database Seeded Successfully!';\nGO\n`;

fs.writeFileSync(path.resolve(__dirname, '../sql/02_seed.sql'), sql, 'utf8');
console.log('Seed SQL written successfully, total length:', sql.length);
