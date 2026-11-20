import { getSqlPool, sql } from '../db/mssql';

function safeParseJson<T>(raw: any, fallback: T): T {
  if (!raw || typeof raw !== 'string') return fallback;
  try {
    return JSON.parse(raw) as T;
  } catch {
    return fallback;
  }
}

function mapDoctorRow(row: any) {
  const specialties = safeParseJson<Array<{ Id: string }>>(row.SpecialtiesJson, []);
  const diseases = safeParseJson<Array<{ DiseaseName: string }>>(row.DiseasesJson, []);
  const trainings = safeParseJson<Array<{ Year?: string; Title?: string; Institution?: string; year?: string; title?: string; institution?: string }>>(row.TrainingJson, []);
  const experiences = safeParseJson<Array<{ Period?: string; Role?: string; Workplace?: string; period?: string; role?: string; workplace?: string }>>(row.ExperienceJson, []);
  const awards = safeParseJson<Array<{ Year?: string; Title?: string; year?: string; title?: string }>>(row.AwardsJson, []);

  return {
    id: row.Id,
    slug: row.Slug,
    title: row.Title || 'BS',
    fullName: row.FullName,
    gender: row.Gender === 'NU' ? 'NU' : 'NAM',
    avatar: row.Avatar || '',
    experienceYears: Number(row.ExperienceYears ?? 0),
    position: row.Position || 'Bác sĩ điều trị',
    workplace: row.Workplace || row.FacilityName || '',
    facilityId: row.FacilityId || undefined,
    userId: row.DoctorUserId || undefined,
    email: row.DoctorEmail || undefined,
    accountPassword: row.DoctorPassword || undefined,
    clinicAddress: row.ClinicAddress || row.FacilityFullAddress || '',
    specialtyIds: specialties.map((s) => s.Id).filter(Boolean),
    diseasesTreated: diseases.map((d) => d.DiseaseName).filter(Boolean),
    intro: row.Intro || '',
    training: trainings.map((t) => ({
      year: t.year ?? t.Year ?? '',
      title: t.title ?? t.Title ?? '',
      institution: t.institution ?? t.Institution ?? ''
    })),
    experience: experiences.map((e) => ({
      period: e.period ?? e.Period ?? '',
      role: e.role ?? e.Role ?? '',
      workplace: e.workplace ?? e.Workplace ?? ''
    })),
    awards: awards.map((a) => ({
      year: a.year ?? a.Year ?? '',
      title: a.title ?? a.Title ?? ''
    })),
    price: Number(row.Price ?? 0),
    onlinePrice: row.OnlinePrice != null ? Number(row.OnlinePrice) : undefined,
    bookingNotice: row.BookingNotice || undefined,
    rating: Number(row.Rating ?? 5),
    reviewCount: Number(row.ReviewCount ?? 0),
    isVerified: row.IsVerified !== undefined ? Boolean(row.IsVerified) : true,
    isFeaturedHome: Boolean(row.IsFeaturedHome),
    isOnlineConsultAvailable: row.IsOnlineConsultAvailable !== undefined ? Boolean(row.IsOnlineConsultAvailable) : true,
    isOnlineNow: Boolean(row.IsOnlineNow),
    status: (row.Status || 'ACTIVE').toUpperCase(),
    consultationsCount: Number(row.ConsultationsCount ?? 0),
    createdAt: row.CreatedAt ? new Date(row.CreatedAt).toISOString() : undefined
  };
}

function normalizeSlug(input: string, fallbackId: string): string {
  const cleaned = String(input || '')
    .toLowerCase()
    .normalize('NFD')
    .replace(/[\u0300-\u036f]/g, '')
    .replace(/đ/g, 'd')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '');
  return (cleaned || fallbackId || `bac-si-${Date.now()}`).slice(0, 115);
}

export const SqlRepository = {
  async syncUserProfile(data: {
    id: string;
    email: string;
    fullName: string;
    phone: string;
  }) {
    const pool = await getSqlPool();
    if (!pool) return null;

    await pool.request()
      .input('id', sql.NVarChar(64), data.id)
      .input('email', sql.NVarChar(256), data.email)
      .input('fullName', sql.NVarChar(256), data.fullName)
      .input('phone', sql.NVarChar(20), data.phone || null)
      .query(`
        MERGE [dbo].[Users] WITH (HOLDLOCK) AS target
        USING (SELECT @id AS [Id]) AS source
        ON target.[Id] = source.[Id]
        WHEN MATCHED THEN
          UPDATE SET
            [Email] = @email,
            [FullName] = @fullName,
            [Phone] = @phone,
            [UpdatedAt] = SYSUTCDATETIME()
        WHEN NOT MATCHED THEN
          INSERT ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [Status], [MustChangePassword])
          VALUES (@id, @email, NULL, @fullName, @phone, N'PATIENT', N'', N'active', 0);
      `);

    return { id: data.id, email: data.email };
  },

  async loginUser(email: string, password: string) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const cleanEmail = String(email || '').trim().toLowerCase();
    const cleanPassword = String(password || '');
    if (!cleanEmail || !cleanPassword) {
      return { status: 'INVALID' as const };
    }

    const res = await pool.request()
      .input('email', sql.NVarChar(256), cleanEmail)
      .query(`
        SELECT TOP 1
          [Id], [Email], [PasswordHash], [FullName], [Phone], [Role],
          [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt]
        FROM [dbo].[Users]
        WHERE LOWER([Email]) = @email;
      `);

    if (!res.recordset.length) {
      return { status: 'NOT_FOUND' as const };
    }

    const row = res.recordset[0];
    const storedPass = row.PasswordHash != null ? String(row.PasswordHash) : '';
    if (!storedPass || (storedPass !== cleanPassword && storedPass.trim() !== cleanPassword.trim())) {
      return { status: 'INVALID' as const };
    }

    if (String(row.Status || 'active').toLowerCase() === 'locked') {
      return { status: 'LOCKED' as const };
    }

    return {
      status: 'OK' as const,
      user: {
        id: row.Id,
        email: row.Email,
        name: row.FullName,
        phone: row.Phone || '',
        role: String(row.Role || 'PATIENT').toUpperCase(),
        avatar: row.Avatar || '',
        facilityId: row.FacilityId || undefined,
        doctorId: row.DoctorId || undefined,
        status: 'active' as const,
        mustChangePassword: Boolean(row.MustChangePassword),
        createdAt: row.CreatedAt ? new Date(row.CreatedAt).toISOString() : new Date().toISOString()
      }
    };
  },

  async getAllUsers() {
    const pool = await getSqlPool();
    if (!pool) return null;

    const res = await pool.request().query(`
      SELECT
        [Id], [Email], [PasswordHash], [FullName], [Phone], [Role],
        [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword], [CreatedAt]
      FROM [dbo].[Users]
      ORDER BY [CreatedAt] DESC;
    `);

    return res.recordset.map((row: any) => ({
      id: row.Id,
      email: row.Email,
      name: row.FullName,
      phone: row.Phone || '',
      role: String(row.Role || 'PATIENT').toUpperCase(),
      avatar: row.Avatar || '',
      facilityId: row.FacilityId || undefined,
      doctorId: row.DoctorId || undefined,
      status: String(row.Status || 'active').toLowerCase() === 'locked' ? 'locked' : 'active',
      password: row.PasswordHash || undefined,
      tempPassword: row.PasswordHash || undefined,
      mustChangePassword: Boolean(row.MustChangePassword),
      createdAt: row.CreatedAt ? new Date(row.CreatedAt).toISOString() : new Date().toISOString()
    }));
  },

  async createPersonnelUser(data: {
    id?: string;
    email: string;
    password: string;
    name: string;
    phone?: string;
    role: string;
    doctorId?: string;
    facilityId?: string;
  }) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const cleanEmail = String(data.email || '').trim().toLowerCase().slice(0, 256);
    const cleanPassword = String(data.password || '').trim().slice(0, 256);
    const cleanName = String(data.name || '').trim().slice(0, 256);
    const cleanPhone = String(data.phone || '').trim().slice(0, 20);
    const validRoles = ['PATIENT', 'DOCTOR', 'FACILITY_ADMIN', 'EDITOR', 'SUPER_ADMIN'];
    const role = validRoles.includes(String(data.role || '').toUpperCase())
      ? String(data.role).toUpperCase()
      : 'FACILITY_ADMIN';

    if (!cleanEmail || !cleanPassword || !cleanName) {
      throw new Error('Vui lòng điền đầy đủ họ tên, email và mật khẩu');
    }

    const transaction = new sql.Transaction(pool);
    await transaction.begin();

    try {
      const emailCheck = await new sql.Request(transaction)
        .input('email', sql.NVarChar(256), cleanEmail)
        .query(`SELECT TOP 1 [Id] FROM [dbo].[Users] WHERE LOWER([Email]) = @email;`);
      if (emailCheck.recordset.length > 0) {
        const dupErr: any = new Error('Email này đã tồn tại trong cơ sở dữ liệu.');
        dupErr.code = 'EMAIL_EXISTS';
        throw dupErr;
      }

      let validFacilityId: string | null = null;
      if (data.facilityId) {
        const facCheck = await new sql.Request(transaction)
          .input('facilityId', sql.NVarChar(64), String(data.facilityId).slice(0, 64))
          .query(`SELECT TOP 1 [Id] FROM [dbo].[Facilities] WHERE [Id] = @facilityId;`);
        if (facCheck.recordset.length > 0) validFacilityId = facCheck.recordset[0].Id;
      }

      let validDoctorId: string | null = null;
      if (data.doctorId) {
        const docCheck = await new sql.Request(transaction)
          .input('doctorId', sql.NVarChar(64), String(data.doctorId).slice(0, 64))
          .query(`SELECT TOP 1 [Id], [FacilityId] FROM [dbo].[Doctors] WHERE [Id] = @doctorId;`);
        if (docCheck.recordset.length > 0) {
          validDoctorId = docCheck.recordset[0].Id;
          if (!validFacilityId && docCheck.recordset[0].FacilityId) {
            validFacilityId = docCheck.recordset[0].FacilityId;
          }
        }
      }

      const id = String(data.id || `user-${role.toLowerCase()}-${Date.now()}`).slice(0, 64);

      await new sql.Request(transaction)
        .input('id', sql.NVarChar(64), id)
        .input('email', sql.NVarChar(256), cleanEmail)
        .input('passwordHash', sql.NVarChar(256), cleanPassword)
        .input('fullName', sql.NVarChar(256), cleanName)
        .input('phone', sql.NVarChar(20), cleanPhone || null)
        .input('role', sql.NVarChar(32), role)
        .input('facilityId', sql.NVarChar(64), role === 'FACILITY_ADMIN' || role === 'DOCTOR' ? validFacilityId : null)
        .input('doctorId', sql.NVarChar(64), role === 'DOCTOR' ? validDoctorId : null)
        .query(`
          INSERT INTO [dbo].[Users] (
            [Id], [Email], [PasswordHash], [FullName], [Phone], [Role],
            [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword]
          )
          VALUES (
            @id, @email, @passwordHash, @fullName, @phone, @role,
            N'', @facilityId, @doctorId, N'active', 1
          );
        `);

      if (role === 'FACILITY_ADMIN' && validFacilityId) {
        await new sql.Request(transaction)
          .input('adminUserId', sql.NVarChar(64), id)
          .input('facilityId', sql.NVarChar(64), validFacilityId)
          .query(`UPDATE [dbo].[Facilities] SET [AdminUserId] = @adminUserId WHERE [Id] = @facilityId;`);
      }

      await transaction.commit();

      return {
        id,
        email: cleanEmail,
        name: cleanName,
        phone: cleanPhone,
        role,
        avatar: '',
        facilityId: role === 'FACILITY_ADMIN' || role === 'DOCTOR' ? (validFacilityId || undefined) : undefined,
        doctorId: role === 'DOCTOR' ? (validDoctorId || undefined) : undefined,
        status: 'active' as const,
        password: cleanPassword,
        tempPassword: cleanPassword,
        mustChangePassword: true,
        createdAt: new Date().toISOString()
      };
    } catch (err) {
      await transaction.rollback();
      throw err;
    }
  },

  async updateUserStatus(id: string, status: string) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const cleanStatus = String(status || 'active').toLowerCase() === 'locked' ? 'locked' : 'active';
    await pool.request()
      .input('id', sql.NVarChar(64), String(id || '').slice(0, 64))
      .input('status', sql.NVarChar(20), cleanStatus)
      .query(`UPDATE [dbo].[Users] SET [Status] = @status, [UpdatedAt] = SYSUTCDATETIME() WHERE [Id] = @id;`);

    return { id, status: cleanStatus };
  },

  // DOCTORS
  async getAllDoctors() {
    const pool = await getSqlPool();
    if (!pool) return null;

    const query = `
      SELECT 
        d.*,
        f.[Name] AS FacilityName,
        f.[FullAddress] AS FacilityFullAddress,
        u.[Id] AS DoctorUserId,
        u.[Email] AS DoctorEmail,
        u.[PasswordHash] AS DoctorPassword,
        (SELECT s.[Id] FROM [dbo].[Specialties] s 
         INNER JOIN [dbo].[DoctorSpecialties] ds ON s.[Id] = ds.[SpecialtyId] 
         WHERE ds.[DoctorId] = d.[Id] FOR JSON PATH) AS SpecialtiesJson,
        (SELECT dt.[DiseaseName] FROM [dbo].[DoctorDiseases] dt 
         WHERE dt.[DoctorId] = d.[Id] FOR JSON PATH) AS DiseasesJson,
        (SELECT [Year], [Title], [Institution] FROM [dbo].[DoctorTrainings] WHERE [DoctorId] = d.[Id] FOR JSON PATH) AS TrainingJson,
        (SELECT [Period], [Role], [Workplace] FROM [dbo].[DoctorExperiences] WHERE [DoctorId] = d.[Id] FOR JSON PATH) AS ExperienceJson,
        (SELECT [Year], [Title] FROM [dbo].[DoctorAwards] WHERE [DoctorId] = d.[Id] FOR JSON PATH) AS AwardsJson
      FROM [dbo].[Doctors] d
      LEFT JOIN [dbo].[Facilities] f ON d.[FacilityId] = f.[Id]
      OUTER APPLY (
        SELECT TOP 1 [Id], [Email], [PasswordHash]
        FROM [dbo].[Users]
        WHERE [DoctorId] = d.[Id]
        ORDER BY [CreatedAt] DESC
      ) u
      ORDER BY d.[CreatedAt] DESC, d.[IsFeaturedHome] DESC, d.[Rating] DESC;
    `;
    const res = await pool.request().query(query);
    return res.recordset.map(mapDoctorRow);
  },

  async getDoctorBySlug(slug: string) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const query = `
      SELECT 
        d.*,
        f.[Name] AS FacilityName,
        f.[FullAddress] AS FacilityFullAddress,
        u.[Id] AS DoctorUserId,
        u.[Email] AS DoctorEmail,
        u.[PasswordHash] AS DoctorPassword,
        (SELECT s.[Id] FROM [dbo].[Specialties] s 
         INNER JOIN [dbo].[DoctorSpecialties] ds ON s.[Id] = ds.[SpecialtyId] 
         WHERE ds.[DoctorId] = d.[Id] FOR JSON PATH) AS SpecialtiesJson,
        (SELECT dt.[DiseaseName] FROM [dbo].[DoctorDiseases] dt 
         WHERE dt.[DoctorId] = d.[Id] FOR JSON PATH) AS DiseasesJson,
        (SELECT [Year], [Title], [Institution] FROM [dbo].[DoctorTrainings] WHERE [DoctorId] = d.[Id] FOR JSON PATH) AS TrainingJson,
        (SELECT [Period], [Role], [Workplace] FROM [dbo].[DoctorExperiences] WHERE [DoctorId] = d.[Id] FOR JSON PATH) AS ExperienceJson,
        (SELECT [Year], [Title] FROM [dbo].[DoctorAwards] WHERE [DoctorId] = d.[Id] FOR JSON PATH) AS AwardsJson
      FROM [dbo].[Doctors] d
      LEFT JOIN [dbo].[Facilities] f ON d.[FacilityId] = f.[Id]
      OUTER APPLY (
        SELECT TOP 1 [Id], [Email], [PasswordHash]
        FROM [dbo].[Users]
        WHERE [DoctorId] = d.[Id]
        ORDER BY [CreatedAt] DESC
      ) u
      WHERE d.[Slug] = @slug OR d.[Id] = @slug;
    `;
    const res = await pool.request().input('slug', sql.NVarChar, slug).query(query);
    if (!res.recordset.length) return null;

    return mapDoctorRow(res.recordset[0]);
  },

  async upsertDoctor(data: any) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const id = String(data.id || `doc-${Date.now()}`).trim().slice(0, 64);
    const fullName = String(data.fullName || '').trim();
    if (!fullName) {
      throw new Error('Thiếu họ tên bác sĩ');
    }

    const title = String(data.title || 'BS').trim().slice(0, 64);
    const gender = data.gender === 'NU' ? 'NU' : 'NAM';
    const rawStatus = String(data.status || 'ACTIVE').toUpperCase();
    const status = ['ACTIVE', 'PENDING', 'SUSPENDED'].includes(rawStatus) ? rawStatus : 'ACTIVE';
    const price = Number(data.price ?? 300000) || 0;
    const onlinePrice = data.onlinePrice != null
      ? Number(data.onlinePrice)
      : Math.round((price * 0.7) / 10000) * 10000;
    const rating = Math.min(5, Math.max(0, Number(data.rating ?? 5) || 5));
    const experienceYears = Math.max(0, Math.round(Number(data.experienceYears ?? 0) || 0));

    const transaction = new sql.Transaction(pool);
    await transaction.begin();

    try {
      // 1. Validate FacilityId foreign key
      let validFacilityId: string | null = null;
      if (data.facilityId && typeof data.facilityId === 'string') {
        const facCheck = await new sql.Request(transaction)
          .input('facilityId', sql.NVarChar(64), data.facilityId.slice(0, 64))
          .query(`SELECT TOP 1 [Id] FROM [dbo].[Facilities] WHERE [Id] = @facilityId;`);
        if (facCheck.recordset.length > 0) {
          validFacilityId = facCheck.recordset[0].Id;
        }
      }

      // 2. Ensure unique Slug
      let slug = normalizeSlug(data.slug || `${title} ${fullName}`, id);
      const slugCheck = await new sql.Request(transaction)
        .input('slug', sql.NVarChar(128), slug)
        .input('id', sql.NVarChar(64), id)
        .query(`SELECT TOP 1 [Id] FROM [dbo].[Doctors] WHERE [Slug] = @slug AND [Id] <> @id;`);
      if (slugCheck.recordset.length > 0) {
        slug = `${slug.slice(0, 110)}-${Date.now().toString(36).slice(-6)}`;
      }

      // 3. Upsert [dbo].[Doctors]
      await new sql.Request(transaction)
        .input('id', sql.NVarChar(64), id)
        .input('slug', sql.NVarChar(128), slug)
        .input('title', sql.NVarChar(64), title)
        .input('fullName', sql.NVarChar(256), fullName.slice(0, 256))
        .input('gender', sql.NVarChar(10), gender)
        .input('avatar', sql.NVarChar(sql.MAX), data.avatar || '')
        .input('experienceYears', sql.Int, experienceYears)
        .input('position', sql.NVarChar(256), String(data.position || 'Bác sĩ điều trị').slice(0, 256))
        .input('workplace', sql.NVarChar(256), String(data.workplace || '').slice(0, 256))
        .input('facilityId', sql.NVarChar(64), validFacilityId)
        .input('clinicAddress', sql.NVarChar(500), String(data.clinicAddress || '').slice(0, 500))
        .input('intro', sql.NVarChar(sql.MAX), data.intro || '')
        .input('price', sql.Decimal(18, 2), price)
        .input('onlinePrice', sql.Decimal(18, 2), onlinePrice)
        .input('bookingNotice', sql.NVarChar(sql.MAX), data.bookingNotice || null)
        .input('rating', sql.Decimal(3, 2), rating)
        .input('reviewCount', sql.Int, Math.max(0, Math.round(Number(data.reviewCount ?? 0) || 0)))
        .input('isVerified', sql.Bit, data.isVerified !== false ? 1 : 0)
        .input('isFeaturedHome', sql.Bit, data.isFeaturedHome ? 1 : 0)
        .input('isOnlineConsultAvailable', sql.Bit, data.isOnlineConsultAvailable !== false ? 1 : 0)
        .input('isOnlineNow', sql.Bit, data.isOnlineNow ? 1 : 0)
        .input('status', sql.NVarChar(20), status)
        .input('consultationsCount', sql.Int, Math.max(0, Math.round(Number(data.consultationsCount ?? 0) || 0)))
        .query(`
          MERGE [dbo].[Doctors] WITH (HOLDLOCK) AS target
          USING (SELECT @id AS [Id]) AS source
          ON target.[Id] = source.[Id]
          WHEN MATCHED THEN
            UPDATE SET
              [Slug] = @slug,
              [Title] = @title,
              [FullName] = @fullName,
              [Gender] = @gender,
              [Avatar] = @avatar,
              [ExperienceYears] = @experienceYears,
              [Position] = @position,
              [Workplace] = @workplace,
              [FacilityId] = @facilityId,
              [ClinicAddress] = @clinicAddress,
              [Intro] = @intro,
              [Price] = @price,
              [OnlinePrice] = @onlinePrice,
              [BookingNotice] = @bookingNotice,
              [Rating] = @rating,
              [ReviewCount] = @reviewCount,
              [IsVerified] = @isVerified,
              [IsFeaturedHome] = @isFeaturedHome,
              [IsOnlineConsultAvailable] = @isOnlineConsultAvailable,
              [IsOnlineNow] = @isOnlineNow,
              [Status] = @status,
              [ConsultationsCount] = @consultationsCount
          WHEN NOT MATCHED THEN
            INSERT (
              [Id], [Slug], [Title], [FullName], [Gender], [Avatar], [ExperienceYears],
              [Position], [Workplace], [FacilityId], [ClinicAddress], [Intro],
              [Price], [OnlinePrice], [BookingNotice], [Rating], [ReviewCount],
              [IsVerified], [IsFeaturedHome], [IsOnlineConsultAvailable], [IsOnlineNow],
              [Status], [ConsultationsCount]
            )
            VALUES (
              @id, @slug, @title, @fullName, @gender, @avatar, @experienceYears,
              @position, @workplace, @facilityId, @clinicAddress, @intro,
              @price, @onlinePrice, @bookingNotice, @rating, @reviewCount,
              @isVerified, @isFeaturedHome, @isOnlineConsultAvailable, @isOnlineNow,
              @status, @consultationsCount
            );
        `);

      // 4. Sync DoctorSpecialties
      if (Array.isArray(data.specialtyIds)) {
        await new sql.Request(transaction)
          .input('doctorId', sql.NVarChar(64), id)
          .query(`DELETE FROM [dbo].[DoctorSpecialties] WHERE [DoctorId] = @doctorId;`);

        const uniqueSpecs = Array.from(new Set(data.specialtyIds.filter((s: any) => typeof s === 'string' && s.trim())));
        for (const specId of uniqueSpecs) {
          await new sql.Request(transaction)
            .input('doctorId', sql.NVarChar(64), id)
            .input('specialtyId', sql.NVarChar(64), String(specId).slice(0, 64))
            .query(`
              IF EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = @specialtyId)
              BEGIN
                INSERT INTO [dbo].[DoctorSpecialties] ([DoctorId], [SpecialtyId])
                VALUES (@doctorId, @specialtyId);
              END
            `);
        }
      }

      // 5. Sync DoctorDiseases
      if (Array.isArray(data.diseasesTreated)) {
        await new sql.Request(transaction)
          .input('doctorId', sql.NVarChar(64), id)
          .query(`DELETE FROM [dbo].[DoctorDiseases] WHERE [DoctorId] = @doctorId;`);

        for (const disease of data.diseasesTreated) {
          if (typeof disease !== 'string' || !disease.trim()) continue;
          await new sql.Request(transaction)
            .input('doctorId', sql.NVarChar(64), id)
            .input('diseaseName', sql.NVarChar(256), disease.trim().slice(0, 256))
            .query(`INSERT INTO [dbo].[DoctorDiseases] ([DoctorId], [DiseaseName]) VALUES (@doctorId, @diseaseName);`);
        }
      }

      // 6. Sync DoctorTrainings
      if (Array.isArray(data.training)) {
        await new sql.Request(transaction)
          .input('doctorId', sql.NVarChar(64), id)
          .query(`DELETE FROM [dbo].[DoctorTrainings] WHERE [DoctorId] = @doctorId;`);

        for (const item of data.training) {
          if (!item?.title) continue;
          await new sql.Request(transaction)
            .input('doctorId', sql.NVarChar(64), id)
            .input('year', sql.NVarChar(20), String(item.year || '').slice(0, 20))
            .input('title', sql.NVarChar(256), String(item.title || '').slice(0, 256))
            .input('institution', sql.NVarChar(256), String(item.institution || '').slice(0, 256))
            .query(`INSERT INTO [dbo].[DoctorTrainings] ([DoctorId], [Year], [Title], [Institution]) VALUES (@doctorId, @year, @title, @institution);`);
        }
      }

      // 7. Sync DoctorExperiences
      if (Array.isArray(data.experience)) {
        await new sql.Request(transaction)
          .input('doctorId', sql.NVarChar(64), id)
          .query(`DELETE FROM [dbo].[DoctorExperiences] WHERE [DoctorId] = @doctorId;`);

        for (const item of data.experience) {
          if (!item?.role) continue;
          await new sql.Request(transaction)
            .input('doctorId', sql.NVarChar(64), id)
            .input('period', sql.NVarChar(50), String(item.period || '').slice(0, 50))
            .input('role', sql.NVarChar(256), String(item.role || '').slice(0, 256))
            .input('workplace', sql.NVarChar(256), String(item.workplace || '').slice(0, 256))
            .query(`INSERT INTO [dbo].[DoctorExperiences] ([DoctorId], [Period], [Role], [Workplace]) VALUES (@doctorId, @period, @role, @workplace);`);
        }
      }

      // 8. Sync DoctorAwards
      if (Array.isArray(data.awards)) {
        await new sql.Request(transaction)
          .input('doctorId', sql.NVarChar(64), id)
          .query(`DELETE FROM [dbo].[DoctorAwards] WHERE [DoctorId] = @doctorId;`);

        for (const item of data.awards) {
          if (!item?.title) continue;
          await new sql.Request(transaction)
            .input('doctorId', sql.NVarChar(64), id)
            .input('year', sql.NVarChar(20), String(item.year || '').slice(0, 20))
            .input('title', sql.NVarChar(256), String(item.title || '').slice(0, 256))
            .query(`INSERT INTO [dbo].[DoctorAwards] ([DoctorId], [Year], [Title]) VALUES (@doctorId, @year, @title);`);
        }
      }

      // 9. Sync Doctor Login Account in [dbo].[Users] if email is provided
      const emailLower = typeof data.email === 'string' ? data.email.trim().toLowerCase() : '';
      if (emailLower) {
        const displayName = `${title} ${fullName}`.trim().slice(0, 256);
        const passwordVal = typeof data.accountPassword === 'string' && data.accountPassword.trim()
          ? data.accountPassword.trim().slice(0, 256)
          : null;

        const existingByEmail = await new sql.Request(transaction)
          .input('email', sql.NVarChar(256), emailLower)
          .query(`SELECT TOP 1 [Id] FROM [dbo].[Users] WHERE LOWER([Email]) = @email;`);

        const existingByDoctor = await new sql.Request(transaction)
          .input('doctorId', sql.NVarChar(64), id)
          .query(`SELECT TOP 1 [Id] FROM [dbo].[Users] WHERE [DoctorId] = @doctorId;`);

        if (existingByEmail.recordset.length > 0) {
          const targetUserId = existingByEmail.recordset[0].Id;
          await new sql.Request(transaction)
            .input('userId', sql.NVarChar(64), targetUserId)
            .input('fullName', sql.NVarChar(256), displayName)
            .input('passwordHash', sql.NVarChar(256), passwordVal)
            .input('doctorId', sql.NVarChar(64), id)
            .input('facilityId', sql.NVarChar(64), validFacilityId)
            .input('avatar', sql.NVarChar(sql.MAX), data.avatar || '')
            .query(`
              UPDATE [dbo].[Users]
              SET
                [FullName] = @fullName,
                [PasswordHash] = COALESCE(@passwordHash, [PasswordHash]),
                [Role] = N'DOCTOR',
                [DoctorId] = @doctorId,
                [FacilityId] = COALESCE(@facilityId, [FacilityId]),
                [Avatar] = @avatar,
                [Status] = N'active',
                [UpdatedAt] = SYSUTCDATETIME()
              WHERE [Id] = @userId;
            `);
        } else if (existingByDoctor.recordset.length > 0) {
          const targetUserId = existingByDoctor.recordset[0].Id;
          await new sql.Request(transaction)
            .input('userId', sql.NVarChar(64), targetUserId)
            .input('email', sql.NVarChar(256), emailLower)
            .input('fullName', sql.NVarChar(256), displayName)
            .input('passwordHash', sql.NVarChar(256), passwordVal)
            .input('facilityId', sql.NVarChar(64), validFacilityId)
            .input('avatar', sql.NVarChar(sql.MAX), data.avatar || '')
            .query(`
              UPDATE [dbo].[Users]
              SET
                [Email] = @email,
                [FullName] = @fullName,
                [PasswordHash] = COALESCE(@passwordHash, [PasswordHash]),
                [FacilityId] = COALESCE(@facilityId, [FacilityId]),
                [Avatar] = @avatar,
                [UpdatedAt] = SYSUTCDATETIME()
              WHERE [Id] = @userId;
            `);
        } else {
          const newUserId = String(data.userId || `user-doc-${id}`).slice(0, 64);
          await new sql.Request(transaction)
            .input('userId', sql.NVarChar(64), newUserId)
            .input('email', sql.NVarChar(256), emailLower)
            .input('passwordHash', sql.NVarChar(256), passwordVal)
            .input('fullName', sql.NVarChar(256), displayName)
            .input('avatar', sql.NVarChar(sql.MAX), data.avatar || '')
            .input('facilityId', sql.NVarChar(64), validFacilityId)
            .input('doctorId', sql.NVarChar(64), id)
            .query(`
              IF EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Id] = @userId)
              BEGIN
                UPDATE [dbo].[Users]
                SET
                  [Email] = @email,
                  [PasswordHash] = COALESCE(@passwordHash, [PasswordHash]),
                  [FullName] = @fullName,
                  [Role] = N'DOCTOR',
                  [Avatar] = @avatar,
                  [FacilityId] = COALESCE(@facilityId, [FacilityId]),
                  [DoctorId] = @doctorId,
                  [Status] = N'active',
                  [UpdatedAt] = SYSUTCDATETIME()
                WHERE [Id] = @userId;
              END
              ELSE
              BEGIN
                INSERT INTO [dbo].[Users] (
                  [Id], [Email], [PasswordHash], [FullName], [Phone], [Role],
                  [Avatar], [FacilityId], [DoctorId], [Status], [MustChangePassword]
                )
                VALUES (
                  @userId, @email, @passwordHash, @fullName, NULL, N'DOCTOR',
                  @avatar, @facilityId, @doctorId, N'active', 1
                );
              END
            `);
        }
      }

      await transaction.commit();
      return await this.getDoctorBySlug(id);
    } catch (err) {
      await transaction.rollback();
      throw err;
    }
  },

  async deleteDoctor(id: string) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const cleanId = String(id || '').trim().slice(0, 64);
    const transaction = new sql.Transaction(pool);
    await transaction.begin();

    try {
      // Delete telehealth sessions referencing this doctor (ConsultationMessages cascades)
      await new sql.Request(transaction)
        .input('id', sql.NVarChar(64), cleanId)
        .query(`DELETE FROM [dbo].[OnlineConsultationSessions] WHERE [DoctorId] = @id;`);

      // Remove linked DOCTOR user accounts that have no patient appointments/sessions, or unlink otherwise
      await new sql.Request(transaction)
        .input('id', sql.NVarChar(64), cleanId)
        .query(`
          DELETE u
          FROM [dbo].[Users] u
          WHERE u.[DoctorId] = @id
            AND u.[Role] = N'DOCTOR'
            AND NOT EXISTS (SELECT 1 FROM [dbo].[Appointments] a WHERE a.[UserId] = u.[Id])
            AND NOT EXISTS (SELECT 1 FROM [dbo].[OnlineConsultationSessions] c WHERE c.[PatientId] = u.[Id]);

          UPDATE [dbo].[Users]
          SET [DoctorId] = NULL, [UpdatedAt] = SYSUTCDATETIME()
          WHERE [DoctorId] = @id;
        `);

      // Delete doctor record (DoctorSpecialties/Diseases/Trainings/Experiences/Awards cascade; Appointments.DoctorId -> SET NULL)
      await new sql.Request(transaction)
        .input('id', sql.NVarChar(64), cleanId)
        .query(`DELETE FROM [dbo].[Doctors] WHERE [Id] = @id;`);

      await transaction.commit();
      return { deleted: true, id: cleanId };
    } catch (err) {
      await transaction.rollback();
      throw err;
    }
  },

  // FACILITIES
  async getAllFacilities() {
    const pool = await getSqlPool();
    if (!pool) return null;

    const query = `
      SELECT 
        f.*,
        (SELECT s.[Id] FROM [dbo].[Specialties] s 
         INNER JOIN [dbo].[FacilitySpecialties] fs ON s.[Id] = fs.[SpecialtyId] 
         WHERE fs.[FacilityId] = f.[Id] FOR JSON PATH) AS SpecialtiesJson,
        (SELECT [Id], [Name], [Category], [Price], [DurationMinutes], [Bhyt] 
         FROM [dbo].[FacilityServices] WHERE [FacilityId] = f.[Id] FOR JSON PATH) AS ServicesJson,
        (SELECT [Label], [TimeRange] FROM [dbo].[FacilityWorkingHours] WHERE [FacilityId] = f.[Id] FOR JSON PATH) AS WorkingHoursJson,
        (SELECT [Label], [PhoneNumber] FROM [dbo].[FacilityHotlines] WHERE [FacilityId] = f.[Id] FOR JSON PATH) AS HotlinesJson
      FROM [dbo].[Facilities] f
      ORDER BY f.[IsFeaturedHome] DESC, f.[Rating] DESC;
    `;
    const res = await pool.request().query(query);
    return res.recordset.map((row: any) => ({
      ...row,
      specialtyIds: row.SpecialtiesJson ? JSON.parse(row.SpecialtiesJson).map((s: any) => s.Id) : [],
      services: row.ServicesJson ? JSON.parse(row.ServicesJson) : [],
      workingHours: row.WorkingHoursJson ? JSON.parse(row.WorkingHoursJson) : [],
      hotlines: row.HotlinesJson ? JSON.parse(row.HotlinesJson) : [],
      address: {
        full: row.FullAddress,
        province: row.Province,
        district: row.District,
        ward: row.Ward,
        coordinates: { lat: row.Latitude, lng: row.Longitude }
      }
    }));
  },

  // SPECIALTIES
  async getAllSpecialties() {
    const pool = await getSqlPool();
    if (!pool) return null;

    const query = `SELECT * FROM [dbo].[Specialties] ORDER BY [DisplayOrder] ASC;`;
    const res = await pool.request().query(query);
    return res.recordset;
  },

  // APPOINTMENTS
  async getAppointments(filters: { userId?: string; doctorId?: string; facilityId?: string; bookingCode?: string; id?: string }) {
    const pool = await getSqlPool();
    if (!pool) return null;

    let whereClause = '1=1';
    const req = pool.request();

    if (filters.userId) {
      whereClause += ' AND a.[UserId] = @userId';
      req.input('userId', sql.NVarChar(64), filters.userId);
    }
    if (filters.doctorId) {
      whereClause += ' AND a.[DoctorId] = @doctorId';
      req.input('doctorId', sql.NVarChar(64), filters.doctorId);
    }
    if (filters.facilityId) {
      whereClause += ' AND (a.[FacilityId] = @facilityId OR d.[FacilityId] = @facilityId)';
      req.input('facilityId', sql.NVarChar(64), filters.facilityId);
    }
    if (filters.bookingCode) {
      whereClause += ' AND (a.[BookingCode] = @bookingCode OR a.[Id] = @bookingCode)';
      req.input('bookingCode', sql.NVarChar(64), filters.bookingCode);
    }
    if (filters.id) {
      whereClause += ' AND (a.[Id] = @id OR a.[BookingCode] = @id)';
      req.input('id', sql.NVarChar(64), filters.id);
    }

    const query = `
      SELECT 
        a.*,
        CONVERT(VARCHAR(10), a.[BookingDate], 23) AS BookingDateStr,
        p.[FullName] AS PatientName,
        p.[Phone] AS PatientPhone,
        CONVERT(VARCHAR(10), p.[Dob], 23) AS PatientDobStr,
        p.[Gender] AS PatientGender,
        p.[Province] AS PatientProvince,
        p.[District] AS PatientDistrict,
        p.[Ward] AS PatientWard,
        p.[Street] AS PatientStreet,
        p.[Relationship] AS PatientRelationship,
        u.[FullName] AS UserFullName,
        u.[Phone] AS UserPhone,
        d.[FullName] AS DoctorName,
        d.[Title] AS DoctorTitle,
        d.[ClinicAddress] AS DoctorClinicAddress,
        f.[Name] AS FacilityName,
        f.[FullAddress] AS FacilityFullAddress
      FROM [dbo].[Appointments] a
      LEFT JOIN [dbo].[PatientProfiles] p ON a.[PatientProfileId] = p.[Id]
      LEFT JOIN [dbo].[Users] u ON a.[UserId] = u.[Id]
      LEFT JOIN [dbo].[Doctors] d ON a.[DoctorId] = d.[Id]
      LEFT JOIN [dbo].[Facilities] f ON a.[FacilityId] = f.[Id]
      WHERE ${whereClause}
      ORDER BY a.[BookingDate] DESC, a.[CreatedAt] DESC;
    `;
    const res = await req.query(query);
    return res.recordset.map((r: any) => {
      const bookingDateStr = r.BookingDateStr
        ? String(r.BookingDateStr).slice(0, 10)
        : String(r.BookingDate || '').slice(0, 10);
      const dobStr = r.PatientDobStr
        ? String(r.PatientDobStr).slice(0, 10)
        : String(r.PatientDob || '1995-01-01').slice(0, 10);

      return {
        id: r.Id,
        bookingCode: r.BookingCode,
        queueNumber: Number(r.QueueNumber ?? 1),
        bookingForType: r.BookingForType || 'DOCTOR',
        doctorId: r.DoctorId || undefined,
        facilityId: r.FacilityId || undefined,
        specialtyId: r.SpecialtyId || undefined,
        serviceId: r.ServiceId || undefined,
        serviceName: r.ServiceName || 'Khám chuyên khoa',
        bookingDate: bookingDateStr,
        timeSlot: r.TimeSlot || '',
        shift: r.Shift === 'AFTERNOON' ? 'AFTERNOON' : 'MORNING',
        roomName: r.RoomName || 'Phòng khám tiêu chuẩn',
        facilityName: r.FacilityName || undefined,
        clinicAddress: r.DoctorClinicAddress || r.FacilityFullAddress || undefined,
        doctorName: r.DoctorName ? `${r.DoctorTitle ? `${r.DoctorTitle} ` : ''}${r.DoctorName}` : undefined,
        symptomReason: r.SymptomReason || '',
        consultationFee: Number(r.ConsultationFee ?? 0),
        serviceFee: Number(r.ServiceFee ?? 0),
        totalAmount: Number(r.TotalAmount ?? 0),
        paymentMethod: r.PaymentMethod || 'AT_FACILITY',
        paymentStatus: r.PaymentStatus || 'UNPAID',
        status: r.Status || 'CONFIRMED',
        cancelReason: r.CancelReason || undefined,
        cancelledAt: r.CancelledAt ? new Date(r.CancelledAt).toISOString() : undefined,
        notes: r.Notes || undefined,
        prescriptionSummary: r.PrescriptionSummary || undefined,
        createdAt: r.CreatedAt ? new Date(r.CreatedAt).toISOString() : new Date().toISOString(),
        patientProfile: {
          id: r.PatientProfileId,
          userId: r.UserId,
          fullName: r.PatientName || r.UserFullName || 'Bệnh nhân MediBook',
          phone: r.PatientPhone || r.UserPhone || '',
          dob: dobStr,
          gender: r.PatientGender || 'NAM',
          relationship: r.PatientRelationship || 'BAN_THAN',
          address: {
            province: r.PatientProvince || 'TP. Hồ Chí Minh',
            district: r.PatientDistrict || 'Quận 1',
            ward: r.PatientWard || 'Phường Bến Nghé',
            street: r.PatientStreet || 'Tại nhà'
          }
        }
      };
    });
  },

  // CREATE APPOINTMENT (With Transaction + Auto-ensure User & PatientProfile)
  async createAppointment(data: any) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const transaction = new sql.Transaction(pool);
    await transaction.begin();

    try {
      const id = String(data.id || `apt-${Date.now()}`).slice(0, 64);
      const nowLocal = new Date();
      const localToday = `${nowLocal.getFullYear()}-${String(nowLocal.getMonth() + 1).padStart(2, '0')}-${String(nowLocal.getDate()).padStart(2, '0')}`;
      const bookingDate = /^\d{4}-\d{2}-\d{2}$/.test(String(data.bookingDate || '').slice(0, 10))
        ? String(data.bookingDate).slice(0, 10)
        : localToday;
      const dateFormatted = bookingDate.replace(/-/g, '');
      const profile = data.patientProfile || {};
      const userId = String(data.userId || profile.userId || `guest-${Date.now()}`).slice(0, 64);
      const patientProfileId = String(data.patientProfileId || profile.id || `prof-${Date.now()}`).slice(0, 64);
      const patientName = String(profile.fullName || data.patientName || 'Bệnh nhân MediBook').trim().slice(0, 256);
      const patientPhone = String(profile.phone || '').trim().slice(0, 20);
      const patientDob = /^\d{4}-\d{2}-\d{2}$/.test(String(profile.dob || '')) ? String(profile.dob) : '1995-01-01';
      const rawGender = String(profile.gender || 'NAM').toUpperCase();
      const patientGender = ['NAM', 'NU', 'KHAC'].includes(rawGender) ? rawGender : 'NAM';
      const rawRel = String(profile.relationship || 'BAN_THAN').toUpperCase();
      const patientRel = ['BAN_THAN', 'BO_ME', 'CON_CAI', 'VO_CHONG', 'NGUOI_THAN'].includes(rawRel) ? rawRel : 'BAN_THAN';

      // 1. Ensure [dbo].[Users] has @userId
      const userExists = await new sql.Request(transaction)
        .input('userId', sql.NVarChar(64), userId)
        .query(`SELECT TOP 1 [Id] FROM [dbo].[Users] WHERE [Id] = @userId;`);
      if (userExists.recordset.length === 0) {
        let fallbackEmail = `${userId.replace(/[^a-zA-Z0-9._-]/g, '') || 'patient'}@patient.medibook.vn`.toLowerCase().slice(0, 256);
        const emailExists = await new sql.Request(transaction)
          .input('email', sql.NVarChar(256), fallbackEmail)
          .query(`SELECT TOP 1 [Id] FROM [dbo].[Users] WHERE LOWER([Email]) = @email;`);
        if (emailExists.recordset.length > 0) {
          fallbackEmail = `${userId.replace(/[^a-zA-Z0-9._-]/g, '')}-${Date.now().toString(36)}@patient.medibook.vn`.toLowerCase().slice(0, 256);
        }
        await new sql.Request(transaction)
          .input('userId', sql.NVarChar(64), userId)
          .input('email', sql.NVarChar(256), fallbackEmail)
          .input('fullName', sql.NVarChar(256), patientName)
          .input('phone', sql.NVarChar(20), patientPhone || null)
          .query(`
            INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [Status], [MustChangePassword])
            VALUES (@userId, @email, NULL, @fullName, @phone, N'PATIENT', N'', N'active', 0);
          `);
      }

      // 2. Ensure [dbo].[PatientProfiles] has @patientProfileId
      await new sql.Request(transaction)
        .input('profileId', sql.NVarChar(64), patientProfileId)
        .input('userId', sql.NVarChar(64), userId)
        .input('fullName', sql.NVarChar(256), patientName)
        .input('dob', sql.VarChar(10), patientDob)
        .input('gender', sql.NVarChar(10), patientGender)
        .input('phone', sql.NVarChar(20), patientPhone || '0900000000')
        .input('province', sql.NVarChar(100), String(profile.address?.province || 'TP. Hồ Chí Minh').slice(0, 100))
        .input('district', sql.NVarChar(100), String(profile.address?.district || 'Quận 1').slice(0, 100))
        .input('ward', sql.NVarChar(100), String(profile.address?.ward || 'Phường Bến Nghé').slice(0, 100))
        .input('street', sql.NVarChar(256), String(profile.address?.street || 'Tại nhà').slice(0, 256))
        .input('relationship', sql.NVarChar(32), patientRel)
        .query(`
          MERGE [dbo].[PatientProfiles] WITH (HOLDLOCK) AS target
          USING (SELECT @profileId AS [Id]) AS source
          ON target.[Id] = source.[Id]
          WHEN MATCHED THEN
            UPDATE SET
              [FullName] = @fullName,
              [Phone] = @phone,
              [Dob] = CAST(@dob AS DATE),
              [Gender] = @gender
          WHEN NOT MATCHED THEN
            INSERT ([Id], [UserId], [FullName], [Dob], [Gender], [Phone], [Province], [District], [Ward], [Street], [Relationship])
            VALUES (@profileId, @userId, @fullName, CAST(@dob AS DATE), @gender, @phone, @province, @district, @ward, @street, @relationship);
        `);

      // 3. Validate optional FK references
      let validDoctorId: string | null = null;
      let doctorFacilityId: string | null = null;
      if (data.doctorId) {
        const docCheck = await new sql.Request(transaction)
          .input('doctorId', sql.NVarChar(64), String(data.doctorId).slice(0, 64))
          .query(`SELECT TOP 1 [Id], [FacilityId] FROM [dbo].[Doctors] WHERE [Id] = @doctorId;`);
        if (docCheck.recordset.length > 0) {
          validDoctorId = docCheck.recordset[0].Id;
          doctorFacilityId = docCheck.recordset[0].FacilityId || null;
        }
      }

      let validFacilityId: string | null = null;
      const requestedFacilityId = data.facilityId || doctorFacilityId;
      if (requestedFacilityId) {
        const facCheck = await new sql.Request(transaction)
          .input('facilityId', sql.NVarChar(64), String(requestedFacilityId).slice(0, 64))
          .query(`SELECT TOP 1 [Id] FROM [dbo].[Facilities] WHERE [Id] = @facilityId;`);
        if (facCheck.recordset.length > 0) validFacilityId = facCheck.recordset[0].Id;
      }

      let validSpecialtyId: string | null = null;
      if (data.specialtyId) {
        const specCheck = await new sql.Request(transaction)
          .input('specialtyId', sql.NVarChar(64), String(data.specialtyId).slice(0, 64))
          .query(`SELECT TOP 1 [Id] FROM [dbo].[Specialties] WHERE [Id] = @specialtyId;`);
        if (specCheck.recordset.length > 0) validSpecialtyId = specCheck.recordset[0].Id;
      }

      // 4. Compute queue number & unique bookingCode
      const queueRes = await new sql.Request(transaction)
        .input('doctorId', sql.NVarChar(64), validDoctorId)
        .input('facilityId', sql.NVarChar(64), validFacilityId)
        .input('bookingDate', sql.VarChar(10), bookingDate)
        .query(`
          SELECT ISNULL(MAX([QueueNumber]), 0) + 1 AS NextQueue
          FROM [dbo].[Appointments]
          WHERE [BookingDate] = CAST(@bookingDate AS DATE)
            AND ((@doctorId IS NOT NULL AND [DoctorId] = @doctorId) OR (@doctorId IS NULL AND [FacilityId] = @facilityId));
        `);
      const queueNumber = Number(data.queueNumber || queueRes.recordset[0]?.NextQueue || 1);
      let bookingCode = String(data.bookingCode || `MB${dateFormatted}-${String(queueNumber).padStart(3, '0')}`).slice(0, 50);

      const codeCheck = await new sql.Request(transaction)
        .input('bookingCode', sql.NVarChar(50), bookingCode)
        .query(`SELECT TOP 1 [Id] FROM [dbo].[Appointments] WHERE [BookingCode] = @bookingCode;`);
      if (codeCheck.recordset.length > 0) {
        bookingCode = `MB${dateFormatted}-${String(queueNumber).padStart(3, '0')}-${Date.now().toString(36).slice(-4).toUpperCase()}`.slice(0, 50);
      }

      const rawType = String(data.bookingForType || 'DOCTOR').toUpperCase();
      const bookingForType = ['DOCTOR', 'FACILITY', 'VACCINATION'].includes(rawType) ? rawType : 'DOCTOR';
      const shift = String(data.shift || '').toUpperCase() === 'AFTERNOON' ? 'AFTERNOON' : 'MORNING';
      const rawPayStatus = String(data.paymentStatus || 'UNPAID').toUpperCase();
      const paymentStatus = ['UNPAID', 'PAID', 'REFUNDED'].includes(rawPayStatus) ? rawPayStatus : 'UNPAID';

      const req = new sql.Request(transaction);
      req.input('id', sql.NVarChar(64), id);
      req.input('bookingCode', sql.NVarChar(50), bookingCode);
      req.input('queueNumber', sql.Int, queueNumber);
      req.input('patientProfileId', sql.NVarChar(64), patientProfileId);
      req.input('userId', sql.NVarChar(64), userId);
      req.input('bookingForType', sql.NVarChar(32), bookingForType);
      req.input('doctorId', sql.NVarChar(64), validDoctorId);
      req.input('facilityId', sql.NVarChar(64), validFacilityId);
      req.input('specialtyId', sql.NVarChar(64), validSpecialtyId);
      req.input('serviceId', sql.NVarChar(64), data.serviceId ? String(data.serviceId).slice(0, 64) : null);
      req.input('serviceName', sql.NVarChar(256), String(data.serviceName || 'Khám chuyên khoa').slice(0, 256));
      req.input('bookingDate', sql.VarChar(10), bookingDate);
      req.input('timeSlot', sql.NVarChar(50), String(data.timeSlot || '08:00 - 08:30').slice(0, 50));
      req.input('shift', sql.NVarChar(20), shift);
      req.input('roomName', sql.NVarChar(100), String(data.roomName || 'Phòng khám tiêu chuẩn').slice(0, 100));
      req.input('symptomReason', sql.NVarChar(sql.MAX), String(data.symptomReason || 'Khám tổng quát'));
      req.input('consultationFee', sql.Decimal(18, 2), Number(data.consultationFee || 0));
      req.input('serviceFee', sql.Decimal(18, 2), Number(data.serviceFee || 0));
      req.input('totalAmount', sql.Decimal(18, 2), Number(data.totalAmount || 0));
      req.input('paymentMethod', sql.NVarChar(32), String(data.paymentMethod || 'AT_FACILITY').slice(0, 32));
      req.input('paymentStatus', sql.NVarChar(32), paymentStatus);
      req.input('status', sql.NVarChar(32), 'CONFIRMED');

      await req.query(`
        INSERT INTO [dbo].[Appointments] (
          [Id], [BookingCode], [QueueNumber], [PatientProfileId], [UserId], [BookingForType],
          [DoctorId], [FacilityId], [SpecialtyId], [ServiceId], [ServiceName],
          [BookingDate], [TimeSlot], [Shift], [RoomName], [SymptomReason],
          [ConsultationFee], [ServiceFee], [TotalAmount], [PaymentMethod], [PaymentStatus], [Status]
        ) VALUES (
          @id, @bookingCode, @queueNumber, @patientProfileId, @userId, @bookingForType,
          @doctorId, @facilityId, @specialtyId, @serviceId, @serviceName,
          CAST(@bookingDate AS DATE), @timeSlot, @shift, @roomName, @symptomReason,
          @consultationFee, @serviceFee, @totalAmount, @paymentMethod, @paymentStatus, @status
        );
      `);

      await transaction.commit();
      const created = await this.getAppointments({ id });
      return created?.[0] || { id, bookingCode, queueNumber, ...data, status: 'CONFIRMED', createdAt: new Date().toISOString() };
    } catch (err) {
      await transaction.rollback();
      throw err;
    }
  },

  async updateAppointment(id: string, updates: {
    status?: string;
    cancelReason?: string;
    notes?: string;
    prescriptionSummary?: string;
    bookingDate?: string;
    timeSlot?: string;
    diagnosis?: string;
    followUpDate?: string;
  }) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const cleanId = String(id || '').trim().slice(0, 64);
    const existingList = await this.getAppointments({ id: cleanId });
    if (!existingList || existingList.length === 0) return null;
    const current = existingList[0];

    const validStatuses = ['CONFIRMED', 'CHECKED_IN', 'IN_CONSULTATION', 'COMPLETED', 'CANCELLED', 'NO_SHOW'];
    const nextStatus = updates.status && validStatuses.includes(updates.status.toUpperCase())
      ? updates.status.toUpperCase()
      : current.status;

    const req = pool.request()
      .input('id', sql.NVarChar(64), current.id)
      .input('status', sql.NVarChar(32), nextStatus)
      .input('cancelReason', sql.NVarChar(sql.MAX), nextStatus === 'CANCELLED' ? (updates.cancelReason || 'Người dùng hủy lịch') : (current.cancelReason || null))
      .input('cancelledAt', sql.DateTime2, nextStatus === 'CANCELLED' ? new Date() : null)
      .input('notes', sql.NVarChar(sql.MAX), updates.notes !== undefined ? updates.notes : (current.notes || null))
      .input('prescriptionSummary', sql.NVarChar(sql.MAX), updates.prescriptionSummary !== undefined ? updates.prescriptionSummary : (current.prescriptionSummary || null))
      .input('bookingDate', sql.VarChar(10), String(updates.bookingDate || current.bookingDate).slice(0, 10))
      .input('timeSlot', sql.NVarChar(50), updates.timeSlot || current.timeSlot);

    await req.query(`
      UPDATE [dbo].[Appointments]
      SET
        [Status] = @status,
        [CancelReason] = @cancelReason,
        [CancelledAt] = COALESCE(@cancelledAt, [CancelledAt]),
        [Notes] = @notes,
        [PrescriptionSummary] = @prescriptionSummary,
        [BookingDate] = CAST(@bookingDate AS DATE),
        [TimeSlot] = @timeSlot
      WHERE [Id] = @id;
    `);

    if (nextStatus === 'COMPLETED' && updates.diagnosis && current.patientProfile?.userId) {
      try {
        await pool.request()
          .input('hrId', sql.NVarChar(64), `hr-${Date.now()}`)
          .input('userId', sql.NVarChar(64), current.patientProfile.userId)
          .input('appointmentId', sql.NVarChar(64), current.id)
          .input('doctorName', sql.NVarChar(256), current.doctorName || current.doctorId || 'Bác sĩ MediBook')
          .input('diagnosis', sql.NVarChar(sql.MAX), updates.diagnosis)
          .input('prescription', sql.NVarChar(sql.MAX), updates.prescriptionSummary || '')
          .input('notes', sql.NVarChar(sql.MAX), updates.notes || '')
          .input('recordDate', sql.VarChar(10), String(current.bookingDate).slice(0, 10))
          .query(`
            INSERT INTO [dbo].[HealthRecords] ([Id], [UserId], [AppointmentId], [DoctorName], [Diagnosis], [Prescription], [Notes], [RecordDate])
            VALUES (@hrId, @userId, @appointmentId, @doctorName, @diagnosis, @prescription, @notes, CAST(@recordDate AS DATE));
          `);
      } catch (hrErr) {
        console.warn('Could not insert HealthRecord on appointment complete:', hrErr);
      }
    }

    const refreshed = await this.getAppointments({ id: current.id });
    return refreshed?.[0] || { ...current, status: nextStatus };
  },

  // ONLINE CONSULTATIONS (SQL Server Telehealth Chat)
  async getOrCreateConsultationSession(data: {
    doctorId: string;
    patientId: string;
    patientName: string;
    patientEmail?: string;
    type?: string;
    price?: number;
  }) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const doctorId = String(data.doctorId || '').trim().slice(0, 64);
    const patientId = String(data.patientId || '').trim().slice(0, 64);
    const patientName = String(data.patientName || 'Bệnh nhân MediBook').trim().slice(0, 256);
    if (!doctorId || !patientId) {
      throw new Error('Thiếu thông tin bác sĩ hoặc bệnh nhân');
    }

    const transaction = new sql.Transaction(pool);
    await transaction.begin();

    try {
      // 1. Ensure patient exists in [dbo].[Users]
      const userCheck = await new sql.Request(transaction)
        .input('patientId', sql.NVarChar(64), patientId)
        .query(`SELECT TOP 1 [Id] FROM [dbo].[Users] WHERE [Id] = @patientId;`);
      if (userCheck.recordset.length === 0) {
        const cleanEmail = (data.patientEmail && data.patientEmail.trim())
          ? data.patientEmail.trim().toLowerCase().slice(0, 256)
          : `${patientId.replace(/[^a-zA-Z0-9._-]/g, '') || 'patient'}@patient.medibook.vn`.toLowerCase().slice(0, 256);
        const emailExists = await new sql.Request(transaction)
          .input('email', sql.NVarChar(256), cleanEmail)
          .query(`SELECT TOP 1 [Id] FROM [dbo].[Users] WHERE LOWER([Email]) = @email;`);
        const finalEmail = emailExists.recordset.length > 0
          ? `${patientId.replace(/[^a-zA-Z0-9._-]/g, '')}-${Date.now().toString(36)}@patient.medibook.vn`.slice(0, 256)
          : cleanEmail;

        await new sql.Request(transaction)
          .input('patientId', sql.NVarChar(64), patientId)
          .input('email', sql.NVarChar(256), finalEmail)
          .input('fullName', sql.NVarChar(256), patientName)
          .query(`
            INSERT INTO [dbo].[Users] ([Id], [Email], [PasswordHash], [FullName], [Phone], [Role], [Avatar], [Status], [MustChangePassword])
            VALUES (@patientId, @email, NULL, @fullName, NULL, N'PATIENT', N'', N'active', 0);
          `);
      }

      // 2. Verify doctor exists in [dbo].[Doctors]
      const docCheck = await new sql.Request(transaction)
        .input('doctorId', sql.NVarChar(64), doctorId)
        .query(`SELECT TOP 1 [Id], [OnlinePrice], [Price] FROM [dbo].[Doctors] WHERE [Id] = @doctorId;`);
      if (docCheck.recordset.length === 0) {
        throw new Error('Không tìm thấy bác sĩ trong cơ sở dữ liệu');
      }

      // 3. Reuse existing active session if present, else create a new one
      const existingRes = await new sql.Request(transaction)
        .input('doctorId', sql.NVarChar(64), doctorId)
        .input('patientId', sql.NVarChar(64), patientId)
        .query(`
          SELECT TOP 1 [Id], [DoctorId], [PatientId], [PatientName], [Type], [Status], [Price], [CreatedAt]
          FROM [dbo].[OnlineConsultationSessions]
          WHERE [DoctorId] = @doctorId AND [PatientId] = @patientId
          ORDER BY CASE WHEN [Status] IN ('IN_PROGRESS', 'WAITING') THEN 0 ELSE 1 END, [CreatedAt] DESC;
        `);

      let sessionRow = existingRes.recordset[0];
      if (!sessionRow) {
        const sessionId = `cons-${Date.now()}-${Math.random().toString(36).slice(2, 6)}`.slice(0, 64);
        const sessionType = data.type === 'VIDEO' ? 'VIDEO' : 'CHAT';
        const price = Number(data.price ?? docCheck.recordset[0].OnlinePrice ?? 200000);

        await new sql.Request(transaction)
          .input('id', sql.NVarChar(64), sessionId)
          .input('doctorId', sql.NVarChar(64), doctorId)
          .input('patientId', sql.NVarChar(64), patientId)
          .input('patientName', sql.NVarChar(256), patientName)
          .input('type', sql.NVarChar(20), sessionType)
          .input('price', sql.Decimal(18, 2), price)
          .query(`
            INSERT INTO [dbo].[OnlineConsultationSessions] ([Id], [DoctorId], [PatientId], [PatientName], [Type], [Status], [Price])
            VALUES (@id, @doctorId, @patientId, @patientName, @type, N'IN_PROGRESS', @price);
          `);

        sessionRow = {
          Id: sessionId,
          DoctorId: doctorId,
          PatientId: patientId,
          PatientName: patientName,
          Type: sessionType,
          Status: 'IN_PROGRESS',
          Price: price,
          CreatedAt: new Date()
        };
      }

      await transaction.commit();
      return {
        id: sessionRow.Id,
        doctorId: sessionRow.DoctorId,
        patientId: sessionRow.PatientId,
        patientName: sessionRow.PatientName,
        type: sessionRow.Type || 'CHAT',
        status: sessionRow.Status || 'IN_PROGRESS',
        price: Number(sessionRow.Price ?? 200000),
        createdAt: sessionRow.CreatedAt ? new Date(sessionRow.CreatedAt).toISOString() : new Date().toISOString()
      };
    } catch (err) {
      await transaction.rollback();
      throw err;
    }
  },

  async getConsultationSessions(filters: { doctorId?: string; patientId?: string }) {
    const pool = await getSqlPool();
    if (!pool) return null;

    let whereClause = '1=1';
    const req = pool.request();

    if (filters.doctorId) {
      whereClause += ' AND s.[DoctorId] = @doctorId';
      req.input('doctorId', sql.NVarChar(64), filters.doctorId);
    }
    if (filters.patientId) {
      whereClause += ' AND s.[PatientId] = @patientId';
      req.input('patientId', sql.NVarChar(64), filters.patientId);
    }

    const res = await req.query(`
      SELECT
        s.[Id], s.[DoctorId], s.[PatientId], s.[PatientName], s.[Type], s.[Status], s.[Price], s.[CreatedAt], s.[EndedAt],
        m.[Content] AS LastMessage,
        m.[SenderRole] AS LastSender,
        m.[CreatedAt] AS LastMessageAt
      FROM [dbo].[OnlineConsultationSessions] s
      OUTER APPLY (
        SELECT TOP 1 [Content], [SenderRole], [CreatedAt]
        FROM [dbo].[ConsultationMessages]
        WHERE [SessionId] = s.[Id]
        ORDER BY [CreatedAt] DESC
      ) m
      WHERE ${whereClause}
      ORDER BY COALESCE(m.[CreatedAt], s.[CreatedAt]) DESC;
    `);

    return res.recordset.map((r: any) => ({
      id: r.Id,
      doctorId: r.DoctorId,
      patientId: r.PatientId,
      patientName: r.PatientName,
      type: r.Type || 'CHAT',
      status: r.Status || 'IN_PROGRESS',
      price: Number(r.Price ?? 200000),
      lastMessage: r.LastMessage || undefined,
      lastSender: r.LastSender || undefined,
      updatedAt: r.LastMessageAt ? new Date(r.LastMessageAt).toISOString() : (r.CreatedAt ? new Date(r.CreatedAt).toISOString() : undefined),
      createdAt: r.CreatedAt ? new Date(r.CreatedAt).toISOString() : new Date().toISOString(),
      messages: []
    }));
  },

  async getConsultationMessages(sessionId: string) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const res = await pool.request()
      .input('sessionId', sql.NVarChar(64), String(sessionId || '').slice(0, 64))
      .query(`
        SELECT [Id], [SessionId], [SenderRole], [Content], [AttachmentUrl], [IsRead], [CreatedAt]
        FROM [dbo].[ConsultationMessages]
        WHERE [SessionId] = @sessionId
        ORDER BY [CreatedAt] ASC;
      `);

    return res.recordset.map((r: any) => ({
      id: r.Id,
      sender: r.SenderRole === 'DOCTOR' ? 'DOCTOR' : 'PATIENT',
      content: r.Content,
      attachmentUrl: r.AttachmentUrl || undefined,
      isRead: Boolean(r.IsRead),
      timestamp: r.CreatedAt ? new Date(r.CreatedAt).toISOString() : new Date().toISOString()
    }));
  },

  async sendConsultationMessage(sessionId: string, data: { sender: string; content: string; attachmentUrl?: string }) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const cleanSessionId = String(sessionId || '').trim().slice(0, 64);
    const senderRole = String(data.sender || '').toUpperCase() === 'DOCTOR' ? 'DOCTOR' : 'PATIENT';
    const content = String(data.content || '').trim();
    if (!cleanSessionId || !content) {
      throw new Error('Nội dung tin nhắn không được để trống');
    }

    const msgId = `msg-${Date.now()}-${Math.random().toString(36).slice(2, 6)}`.slice(0, 64);
    await pool.request()
      .input('id', sql.NVarChar(64), msgId)
      .input('sessionId', sql.NVarChar(64), cleanSessionId)
      .input('senderRole', sql.NVarChar(20), senderRole)
      .input('content', sql.NVarChar(sql.MAX), content)
      .input('attachmentUrl', sql.NVarChar(500), data.attachmentUrl ? String(data.attachmentUrl).slice(0, 500) : null)
      .query(`
        INSERT INTO [dbo].[ConsultationMessages] ([Id], [SessionId], [SenderRole], [Content], [AttachmentUrl], [IsRead])
        VALUES (@id, @sessionId, @senderRole, @content, @attachmentUrl, 0);

        UPDATE [dbo].[OnlineConsultationSessions]
        SET [Status] = N'IN_PROGRESS'
        WHERE [Id] = @sessionId AND [Status] = N'WAITING';
      `);

    return {
      id: msgId,
      sender: senderRole,
      content,
      attachmentUrl: data.attachmentUrl || undefined,
      isRead: false,
      timestamp: new Date().toISOString()
    };
  },

  async completeConsultationSession(sessionId: string) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const cleanSessionId = String(sessionId || '').trim().slice(0, 64);
    await pool.request()
      .input('sessionId', sql.NVarChar(64), cleanSessionId)
      .query(`
        UPDATE [dbo].[OnlineConsultationSessions]
        SET [Status] = N'COMPLETED', [EndedAt] = SYSUTCDATETIME()
        WHERE [Id] = @sessionId;
      `);
    return { id: cleanSessionId, status: 'COMPLETED' };
  },

  // DOCTOR WEEKLY SCHEDULE (Stored in [dbo].[SystemSettings])
  async getDoctorSchedule(doctorId: string) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const cleanId = String(doctorId || '').trim().slice(0, 80);
    if (!cleanId) return { found: false, data: null };

    const settingKey = `doctor_schedule_${cleanId}`.slice(0, 100);
    const res = await pool.request()
      .input('key', sql.NVarChar(100), settingKey)
      .query(`SELECT TOP 1 [SettingValue], [UpdatedAt] FROM [dbo].[SystemSettings] WHERE [SettingKey] = @key;`);

    if (res.recordset.length === 0) {
      return { found: false, data: null };
    }

    try {
      const parsed = JSON.parse(res.recordset[0].SettingValue);
      return {
        found: true,
        data: {
          ...parsed,
          doctorId: cleanId,
          updatedAt: res.recordset[0].UpdatedAt
            ? new Date(res.recordset[0].UpdatedAt).toISOString()
            : parsed.updatedAt
        }
      };
    } catch {
      return { found: false, data: null };
    }
  },

  async saveDoctorSchedule(doctorId: string, payload: { schedule: any[]; slotDuration: number }) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const cleanId = String(doctorId || '').trim().slice(0, 80);
    if (!cleanId || !Array.isArray(payload?.schedule)) {
      throw new Error('Dữ liệu cấu hình lịch làm việc không hợp lệ');
    }

    const settingKey = `doctor_schedule_${cleanId}`.slice(0, 100);
    const normalized = {
      doctorId: cleanId,
      slotDuration: Number(payload.slotDuration) || 30,
      schedule: payload.schedule,
      updatedAt: new Date().toISOString()
    };

    await pool.request()
      .input('key', sql.NVarChar(100), settingKey)
      .input('val', sql.NVarChar(sql.MAX), JSON.stringify(normalized))
      .input('desc', sql.NVarChar(256), `Lịch làm việc định kỳ tuần của bác sĩ ${cleanId}`.slice(0, 256))
      .query(`
        MERGE [dbo].[SystemSettings] WITH (HOLDLOCK) AS target
        USING (SELECT @key AS [SettingKey]) AS source
        ON target.[SettingKey] = source.[SettingKey]
        WHEN MATCHED THEN
          UPDATE SET [SettingValue] = @val, [Description] = @desc, [UpdatedAt] = SYSUTCDATETIME()
        WHEN NOT MATCHED THEN
          INSERT ([SettingKey], [SettingValue], [Description], [UpdatedAt])
          VALUES (@key, @val, @desc, SYSUTCDATETIME());
      `);

    return normalized;
  },

  // STATS
  async getSystemStats() {
    const pool = await getSqlPool();
    if (!pool) return null;

    const query = `
      SELECT 
        (SELECT COUNT(*) FROM [dbo].[Doctors] WHERE [Status] = 'ACTIVE') AS ActiveDoctors,
        (SELECT COUNT(*) FROM [dbo].[Facilities]) AS TotalFacilities,
        (SELECT COUNT(*) FROM [dbo].[Appointments]) AS TotalAppointments,
        (SELECT COUNT(*) FROM [dbo].[Appointments] WHERE [Status] = 'COMPLETED') AS CompletedAppointments,
        (SELECT ISNULL(SUM([TotalAmount]), 0) FROM [dbo].[Appointments] WHERE [PaymentStatus] = 'PAID') AS TotalRevenue,
        (SELECT COUNT(*) FROM [dbo].[Users]) AS TotalUsers;
    `;
    const res = await pool.request().query(query);
    return res.recordset[0];
  }
};
