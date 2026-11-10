import { getSqlPool, sql } from '../server/db/mssql';
import { INITIAL_DOCTORS } from '../src/data/doctors';
import { INITIAL_FACILITIES } from '../src/data/facilities';
import { INITIAL_SPECIALTIES } from '../src/data/specialties';
import { INITIAL_USERS, INITIAL_PATIENT_PROFILES } from '../src/data/users';

async function migrateData() {
  console.log('--- BẮT ĐẦU QUÁ TRÌNH DI CHUYỂN DỮ LIỆU SANG MICROSOFT SQL SERVER ---');
  const pool = await getSqlPool();
  if (!pool) {
    console.error('Không thể kết nối đến Microsoft SQL Server. Vui lòng kiểm tra file .env (MSSQL_SERVER, MSSQL_USER, MSSQL_PASSWORD).');
    process.exit(1);
  }

  try {
    console.log('[1/4] Đồng bộ danh mục Chuyên khoa...');
    for (const s of INITIAL_SPECIALTIES) {
      await pool.request()
        .input('id', sql.NVarChar, s.id)
        .input('slug', sql.NVarChar, s.slug)
        .input('name', sql.NVarChar, s.name)
        .input('iconName', sql.NVarChar, s.iconName)
        .input('colorBg', sql.NVarChar, s.colorBg)
        .input('description', sql.NVarChar, s.description)
        .input('displayOrder', sql.Int, s.order || 0)
        .input('showHome', sql.Bit, s.showHome ? 1 : 0)
        .input('doctorCount', sql.Int, s.doctorCount || 0)
        .query(`
          IF NOT EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = @id)
          BEGIN
            INSERT INTO [dbo].[Specialties] ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
            VALUES (@id, @slug, @name, @iconName, @colorBg, @description, @displayOrder, @showHome, @doctorCount);
          END
        `);
    }

    console.log('[2/4] Đồng bộ danh mục Cơ sở y tế...');
    for (const f of INITIAL_FACILITIES) {
      await pool.request()
        .input('id', sql.NVarChar, f.id)
        .input('slug', sql.NVarChar, f.slug)
        .input('type', sql.NVarChar, f.type)
        .input('name', sql.NVarChar, f.name)
        .input('slogan', sql.NVarChar, f.slogan || '')
        .input('logo', sql.NVarChar, f.logo || '')
        .input('coverImage', sql.NVarChar, f.coverImage || '')
        .input('fullAddress', sql.NVarChar, f.address.full)
        .input('province', sql.NVarChar, f.address.province)
        .input('district', sql.NVarChar, f.address.district)
        .input('ward', sql.NVarChar, f.address.ward)
        .input('rating', sql.Decimal(3, 2), f.rating || 5)
        .input('reviewCount', sql.Int, f.reviewCount || 0)
        .input('isFeaturedHome', sql.Bit, f.isFeaturedHome ? 1 : 0)
        .query(`
          IF NOT EXISTS (SELECT 1 FROM [dbo].[Facilities] WHERE [Id] = @id)
          BEGIN
            INSERT INTO [dbo].[Facilities] ([Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage], [FullAddress], [Province], [District], [Ward], [Rating], [ReviewCount], [IsFeaturedHome])
            VALUES (@id, @slug, @type, @name, @slogan, @logo, @coverImage, @fullAddress, @province, @district, @ward, @rating, @reviewCount, @isFeaturedHome);
          END
        `);
    }

    console.log('[3/4] Đồng bộ danh bạ Bác sĩ...');
    for (const d of INITIAL_DOCTORS) {
      await pool.request()
        .input('id', sql.NVarChar, d.id)
        .input('slug', sql.NVarChar, d.slug)
        .input('title', sql.NVarChar, d.title)
        .input('fullName', sql.NVarChar, d.fullName)
        .input('gender', sql.NVarChar, d.gender)
        .input('avatar', sql.NVarChar, d.avatar || '')
        .input('experienceYears', sql.Int, d.experienceYears || 0)
        .input('position', sql.NVarChar, d.position || '')
        .input('workplace', sql.NVarChar, d.workplace || '')
        .input('facilityId', sql.NVarChar, d.facilityId || null)
        .input('clinicAddress', sql.NVarChar, d.clinicAddress || '')
        .input('intro', sql.NVarChar, d.intro || '')
        .input('price', sql.Decimal(18, 2), d.price || 0)
        .input('onlinePrice', sql.Decimal(18, 2), d.onlinePrice || null)
        .input('rating', sql.Decimal(3, 2), d.rating || 5)
        .input('reviewCount', sql.Int, d.reviewCount || 0)
        .input('isVerified', sql.Bit, d.isVerified ? 1 : 0)
        .input('isFeaturedHome', sql.Bit, d.isFeaturedHome ? 1 : 0)
        .input('status', sql.NVarChar, d.status)
        .query(`
          IF NOT EXISTS (SELECT 1 FROM [dbo].[Doctors] WHERE [Id] = @id)
          BEGIN
            INSERT INTO [dbo].[Doctors] ([Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears], [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro], [Price], [OnlinePrice], [Rating], [ReviewCount], [IsVerified], [IsFeaturedHome], [Status])
            VALUES (@id, @slug, @title, @fullName, @gender, @avatar, @experienceYears, @position, @workplace, @facilityId, @clinicAddress, @intro, @price, @onlinePrice, @rating, @reviewCount, @isVerified, @isFeaturedHome, @status);
          END
        `);
    }

    console.log('[4/4] Hoàn tất di chuyển dữ liệu cơ sở sang Microsoft SQL Server!');
  } catch (err) {
    console.error('Lỗi trong quá trình di chuyển:', err);
  } finally {
    process.exit(0);
  }
}

migrateData();
