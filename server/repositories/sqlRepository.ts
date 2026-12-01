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

  const LEGACY_PLACEHOLDER_ADDRESS = 'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM';
  const rawClinicAddress = typeof row.ClinicAddress === 'string' ? row.ClinicAddress.trim() : '';
  const resolvedClinicAddress =
    rawClinicAddress && rawClinicAddress !== LEGACY_PLACEHOLDER_ADDRESS
      ? rawClinicAddress
      : (row.FacilityFullAddress || rawClinicAddress || '');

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
    facilityProvince: row.FacilityProvince || undefined,
    userId: row.DoctorUserId || undefined,
    email: row.DoctorEmail || undefined,
    accountPassword: row.DoctorPassword || undefined,
    clinicAddress: resolvedClinicAddress,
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

async function safeRollback(transaction: sql.Transaction | null | undefined, committed = false) {
  if (!transaction || committed) return;
  try {
    await transaction.rollback();
  } catch (rollbackErr: any) {
    if (rollbackErr?.code !== 'ENOTBEGUN' && rollbackErr?.code !== 'EABORT') {
      console.warn('[MSSQL] Transaction rollback warning:', rollbackErr?.message || rollbackErr);
    }
  }
}

function assembleFacilityRecords(sets: any[][]) {
  const [facRows = [], imgRows = [], specRows = [], srvRows = [], whRows = [], hlRows = []] = sets;

  const pushToMap = <V>(map: Map<string, V[]>, fid: string, val: V) => {
    if (!fid) return;
    let list = map.get(fid);
    if (!list) {
      list = [];
      map.set(fid, list);
    }
    list.push(val);
  };

  const imagesByFac = new Map<string, string[]>();
  for (const r of imgRows) {
    if (r.ImageUrl) pushToMap(imagesByFac, r.FacilityId, r.ImageUrl);
  }

  const specsByFac = new Map<string, string[]>();
  for (const r of specRows) {
    if (r.SpecialtyId) pushToMap(specsByFac, r.FacilityId, r.SpecialtyId);
  }

  const servicesByFac = new Map<string, any[]>();
  for (const srv of srvRows) {
    pushToMap(servicesByFac, srv.FacilityId, {
      id: srv.Id,
      name: srv.Name,
      category: srv.Category || 'Khám bệnh',
      price: Number(srv.Price ?? 0),
      durationMinutes: Number(srv.DurationMinutes ?? 30),
      bhyt: Boolean(srv.Bhyt),
      description: srv.Description || undefined
    });
  }

  const whByFac = new Map<string, { label: string; time: string }[]>();
  for (const wh of whRows) {
    pushToMap(whByFac, wh.FacilityId, {
      label: wh.Label || '',
      time: wh.TimeRange || ''
    });
  }

  const hlByFac = new Map<string, { label: string; number: string }[]>();
  for (const hl of hlRows) {
    pushToMap(hlByFac, hl.FacilityId, {
      label: hl.Label || '',
      number: hl.PhoneNumber || ''
    });
  }

  return facRows.map((row: any) => {
    const images = imagesByFac.get(row.Id) || [];
    return {
      id: row.Id,
      slug: row.Slug,
      type: row.Type || 'HOSPITAL',
      name: row.Name,
      slogan: row.Slogan || '',
      logo: row.Logo || '',
      coverImage: row.CoverImage || '',
      images: images.length > 0 ? images : (row.CoverImage ? [row.CoverImage] : []),
      address: {
        full: row.FullAddress || '',
        province: row.Province || 'TP. Hồ Chí Minh',
        district: row.District || '',
        ward: row.Ward || '',
        coordinates: {
          lat: Number(row.Latitude ?? 10.7769),
          lng: Number(row.Longitude ?? 106.7009)
        }
      },
      workingHours: whByFac.get(row.Id) || [],
      hotlines: hlByFac.get(row.Id) || [],
      specialtyIds: specsByFac.get(row.Id) || [],
      services: servicesByFac.get(row.Id) || [],
      noticeModalContent: row.NoticeModalContent || undefined,
      intro: row.Intro || '',
      rating: Number(row.Rating ?? 5),
      reviewCount: Number(row.ReviewCount ?? 0),
      isFeaturedHome: Boolean(row.IsFeaturedHome),
      adminUserId: row.AdminUserId || undefined
    };
  });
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
      await safeRollback(transaction);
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
        f.[Province] AS FacilityProvince,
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
        f.[Province] AS FacilityProvince,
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
    } catch (err) {
      await safeRollback(transaction);
      throw err;
    }
    return await this.getDoctorBySlug(id);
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
      await safeRollback(transaction);
      throw err;
    }
  },

  // FACILITIES
  async getAllFacilities() {
    const pool = await getSqlPool();
    if (!pool) return null;

    const res = await pool.request().query(`
      SELECT *
      FROM [dbo].[Facilities]
      ORDER BY [IsFeaturedHome] DESC, [CreatedAt] DESC, [Rating] DESC;

      SELECT [FacilityId], [ImageUrl]
      FROM [dbo].[FacilityImages]
      ORDER BY [FacilityId], [DisplayOrder] ASC;

      SELECT [FacilityId], [SpecialtyId]
      FROM [dbo].[FacilitySpecialties];

      SELECT [Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description]
      FROM [dbo].[FacilityServices];

      SELECT [FacilityId], [Label], [TimeRange]
      FROM [dbo].[FacilityWorkingHours];

      SELECT [FacilityId], [Label], [PhoneNumber]
      FROM [dbo].[FacilityHotlines];
    `);
    const sets = (Array.isArray(res.recordsets) ? res.recordsets : Object.values(res.recordsets)) as any[][];
    return assembleFacilityRecords(sets);
  },

  async getFacilityBySlug(slugOrId: string) {
    const pool = await getSqlPool();
    if (!pool) return null;
    const key = String(slugOrId || '').trim();
    if (!key) return null;

    const headRes = await pool.request()
      .input('key', sql.NVarChar(256), key)
      .query(`SELECT TOP 1 * FROM [dbo].[Facilities] WHERE [Slug] = @key OR [Id] = @key;`);
    const row = headRes.recordset[0];
    if (!row) return null;

    const detailRes = await pool.request()
      .input('facilityId', sql.NVarChar(64), row.Id)
      .query(`
        SELECT [FacilityId], [ImageUrl] FROM [dbo].[FacilityImages] WHERE [FacilityId] = @facilityId ORDER BY [DisplayOrder] ASC;
        SELECT [FacilityId], [SpecialtyId] FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = @facilityId;
        SELECT [Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description]
        FROM [dbo].[FacilityServices] WHERE [FacilityId] = @facilityId;
        SELECT [FacilityId], [Label], [TimeRange] FROM [dbo].[FacilityWorkingHours] WHERE [FacilityId] = @facilityId;
        SELECT [FacilityId], [Label], [PhoneNumber] FROM [dbo].[FacilityHotlines] WHERE [FacilityId] = @facilityId;
      `);
    const childSets = (Array.isArray(detailRes.recordsets) ? detailRes.recordsets : Object.values(detailRes.recordsets)) as any[][];
    const [assembled] = assembleFacilityRecords([[row], ...childSets]);
    return assembled || null;
  },

  async upsertFacility(data: any) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const id = String(data.id || `fac-${Date.now()}`).trim().slice(0, 64);
    const existing = await this.getFacilityBySlug(id);

    const name = String(data.name ?? existing?.name ?? '').trim().slice(0, 256);
    if (!name) throw new Error('Tên cơ sở y tế không được để trống');

    const rawType = String(data.type ?? existing?.type ?? 'HOSPITAL').toUpperCase();
    const type = ['HOSPITAL', 'CLINIC', 'VACCINATION'].includes(rawType) ? rawType : 'HOSPITAL';

    let slug = String(data.slug ?? existing?.slug ?? '')
      .trim()
      .toLowerCase()
      .replace(/[^a-z0-9-]+/g, '-')
      .replace(/^-+|-+$/g, '')
      .slice(0, 128);
    if (!slug) {
      slug = `co-so-${Date.now().toString(36)}`.slice(0, 128);
    }

    const address = data.address ?? existing?.address ?? {};
    const fullAddress = String(address.full ?? data.fullAddress ?? existing?.address?.full ?? 'TP. Hồ Chí Minh').slice(0, 500);
    const province = String(address.province ?? data.province ?? existing?.address?.province ?? 'TP. Hồ Chí Minh').slice(0, 100);
    const district = String(address.district ?? data.district ?? existing?.address?.district ?? 'Quận 1').slice(0, 100);
    const ward = String(address.ward ?? data.ward ?? existing?.address?.ward ?? 'Phường Bến Nghé').slice(0, 100);
    const lat = address.coordinates?.lat ?? existing?.address?.coordinates?.lat ?? 10.7769;
    const lng = address.coordinates?.lng ?? existing?.address?.coordinates?.lng ?? 106.7009;

    const transaction = new sql.Transaction(pool);
    await transaction.begin();

    try {
      const slugCheck = await new sql.Request(transaction)
        .input('slug', sql.NVarChar(128), slug)
        .input('id', sql.NVarChar(64), id)
        .query(`SELECT TOP 1 [Id] FROM [dbo].[Facilities] WHERE [Slug] = @slug AND [Id] <> @id;`);
      if (slugCheck.recordset.length > 0) {
        slug = `${slug.slice(0, 118)}-${Date.now().toString(36).slice(-4)}`;
      }

      await new sql.Request(transaction)
        .input('id', sql.NVarChar(64), id)
        .input('slug', sql.NVarChar(128), slug)
        .input('type', sql.NVarChar(32), type)
        .input('name', sql.NVarChar(256), name)
        .input('slogan', sql.NVarChar(500), String(data.slogan ?? existing?.slogan ?? '').slice(0, 500))
        .input('logo', sql.NVarChar(sql.MAX), String(data.logo ?? existing?.logo ?? ''))
        .input('coverImage', sql.NVarChar(sql.MAX), String(data.coverImage ?? existing?.coverImage ?? ''))
        .input('fullAddress', sql.NVarChar(500), fullAddress)
        .input('province', sql.NVarChar(100), province)
        .input('district', sql.NVarChar(100), district)
        .input('ward', sql.NVarChar(100), ward)
        .input('lat', sql.Decimal(10, 7), Number(lat) || 10.7769)
        .input('lng', sql.Decimal(10, 7), Number(lng) || 106.7009)
        .input('noticeModalContent', sql.NVarChar(sql.MAX), data.noticeModalContent ?? existing?.noticeModalContent ?? null)
        .input('intro', sql.NVarChar(sql.MAX), String(data.intro ?? existing?.intro ?? ''))
        .input('rating', sql.Decimal(3, 2), Number(data.rating ?? existing?.rating ?? 5.0))
        .input('reviewCount', sql.Int, Number(data.reviewCount ?? existing?.reviewCount ?? 0))
        .input('isFeaturedHome', sql.Bit, (data.isFeaturedHome ?? existing?.isFeaturedHome ?? false) ? 1 : 0)
        .input('adminUserId', sql.NVarChar(64), data.adminUserId ?? existing?.adminUserId ?? null)
        .query(`
          MERGE [dbo].[Facilities] WITH (HOLDLOCK) AS target
          USING (SELECT @id AS [Id]) AS source
          ON target.[Id] = source.[Id]
          WHEN MATCHED THEN
            UPDATE SET
              [Slug] = @slug,
              [Type] = @type,
              [Name] = @name,
              [Slogan] = @slogan,
              [Logo] = @logo,
              [CoverImage] = @coverImage,
              [FullAddress] = @fullAddress,
              [Province] = @province,
              [District] = @district,
              [Ward] = @ward,
              [Latitude] = @lat,
              [Longitude] = @lng,
              [NoticeModalContent] = @noticeModalContent,
              [Intro] = @intro,
              [Rating] = @rating,
              [ReviewCount] = @reviewCount,
              [IsFeaturedHome] = @isFeaturedHome,
              [AdminUserId] = @adminUserId
          WHEN NOT MATCHED THEN
            INSERT (
              [Id], [Slug], [Type], [Name], [Slogan], [Logo], [CoverImage],
              [FullAddress], [Province], [District], [Ward], [Latitude], [Longitude],
              [NoticeModalContent], [Intro], [Rating], [ReviewCount], [IsFeaturedHome], [AdminUserId]
            )
            VALUES (
              @id, @slug, @type, @name, @slogan, @logo, @coverImage,
              @fullAddress, @province, @district, @ward, @lat, @lng,
              @noticeModalContent, @intro, @rating, @reviewCount, @isFeaturedHome, @adminUserId
            );
        `);

      if (Array.isArray(data.images)) {
        await new sql.Request(transaction)
          .input('facilityId', sql.NVarChar(64), id)
          .query(`DELETE FROM [dbo].[FacilityImages] WHERE [FacilityId] = @facilityId;`);
        for (let i = 0; i < data.images.length; i++) {
          const url = String(data.images[i] || '').trim();
          if (!url) continue;
          await new sql.Request(transaction)
            .input('facilityId', sql.NVarChar(64), id)
            .input('imageUrl', sql.NVarChar(sql.MAX), url)
            .input('displayOrder', sql.Int, i)
            .query(`INSERT INTO [dbo].[FacilityImages] ([FacilityId], [ImageUrl], [DisplayOrder]) VALUES (@facilityId, @imageUrl, @displayOrder);`);
        }
      }

      if (Array.isArray(data.specialtyIds)) {
        await new sql.Request(transaction)
          .input('facilityId', sql.NVarChar(64), id)
          .query(`DELETE FROM [dbo].[FacilitySpecialties] WHERE [FacilityId] = @facilityId;`);
        const uniqueSpecIds = Array.from(
          new Set<string>(data.specialtyIds.map((s: any) => String(s || '').trim()).filter(Boolean))
        );
        for (const specId of uniqueSpecIds) {
          await new sql.Request(transaction)
            .input('facilityId', sql.NVarChar(64), id)
            .input('specialtyId', sql.NVarChar(64), specId.slice(0, 64))
            .query(`
              IF EXISTS (SELECT 1 FROM [dbo].[Specialties] WHERE [Id] = @specialtyId)
                INSERT INTO [dbo].[FacilitySpecialties] ([FacilityId], [SpecialtyId]) VALUES (@facilityId, @specialtyId);
            `);
        }
      }

      if (Array.isArray(data.workingHours)) {
        await new sql.Request(transaction)
          .input('facilityId', sql.NVarChar(64), id)
          .query(`DELETE FROM [dbo].[FacilityWorkingHours] WHERE [FacilityId] = @facilityId;`);
        for (const wh of data.workingHours) {
          if (!wh?.label && !wh?.time) continue;
          await new sql.Request(transaction)
            .input('facilityId', sql.NVarChar(64), id)
            .input('label', sql.NVarChar(100), String(wh.label || '').slice(0, 100))
            .input('timeRange', sql.NVarChar(100), String(wh.time || wh.timeRange || '').slice(0, 100))
            .query(`INSERT INTO [dbo].[FacilityWorkingHours] ([FacilityId], [Label], [TimeRange]) VALUES (@facilityId, @label, @timeRange);`);
        }
      }

      if (Array.isArray(data.hotlines)) {
        await new sql.Request(transaction)
          .input('facilityId', sql.NVarChar(64), id)
          .query(`DELETE FROM [dbo].[FacilityHotlines] WHERE [FacilityId] = @facilityId;`);
        for (const hl of data.hotlines) {
          if (!hl?.number && !hl?.phoneNumber) continue;
          await new sql.Request(transaction)
            .input('facilityId', sql.NVarChar(64), id)
            .input('label', sql.NVarChar(100), String(hl.label || 'Tổng đài').slice(0, 100))
            .input('phoneNumber', sql.NVarChar(50), String(hl.number || hl.phoneNumber || '').slice(0, 50))
            .query(`INSERT INTO [dbo].[FacilityHotlines] ([FacilityId], [Label], [PhoneNumber]) VALUES (@facilityId, @label, @phoneNumber);`);
        }
      }

      if (Array.isArray(data.services)) {
        await new sql.Request(transaction)
          .input('facilityId', sql.NVarChar(64), id)
          .query(`DELETE FROM [dbo].[FacilityServices] WHERE [FacilityId] = @facilityId;`);
        for (let i = 0; i < data.services.length; i++) {
          const srv = data.services[i];
          if (!srv?.name) continue;
          const srvId = String(srv.id || `srv-${id}-${i + 1}-${Date.now().toString(36)}`).slice(0, 64);
          await new sql.Request(transaction)
            .input('id', sql.NVarChar(64), srvId)
            .input('facilityId', sql.NVarChar(64), id)
            .input('name', sql.NVarChar(256), String(srv.name).slice(0, 256))
            .input('category', sql.NVarChar(100), String(srv.category || 'Khám bệnh').slice(0, 100))
            .input('price', sql.Decimal(18, 2), Number(srv.price ?? 0))
            .input('durationMinutes', sql.Int, Number(srv.durationMinutes ?? 30))
            .input('bhyt', sql.Bit, srv.bhyt ? 1 : 0)
            .input('description', sql.NVarChar(sql.MAX), srv.description ? String(srv.description) : null)
            .query(`
              INSERT INTO [dbo].[FacilityServices] ([Id], [FacilityId], [Name], [Category], [Price], [DurationMinutes], [Bhyt], [Description])
              VALUES (@id, @facilityId, @name, @category, @price, @durationMinutes, @bhyt, @description);
            `);
        }
      }

      await transaction.commit();
    } catch (err) {
      await safeRollback(transaction);
      throw err;
    }
    return await this.getFacilityBySlug(id);
  },

  async deleteFacility(id: string) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const cleanId = String(id || '').trim().slice(0, 64);
    await pool.request()
      .input('id', sql.NVarChar(64), cleanId)
      .query(`DELETE FROM [dbo].[Facilities] WHERE [Id] = @id;`);
    return { deleted: true, id: cleanId };
  },

  // SPECIALTIES
  async getAllSpecialties() {
    const pool = await getSqlPool();
    if (!pool) return null;

    const query = `
      SELECT
        s.*,
        ISNULL(dc.Cnt, 0) AS ActualDoctorCount
      FROM [dbo].[Specialties] s
      LEFT JOIN (
        SELECT ds.[SpecialtyId], COUNT(DISTINCT ds.[DoctorId]) AS Cnt
        FROM [dbo].[DoctorSpecialties] ds
        INNER JOIN [dbo].[Doctors] d ON d.[Id] = ds.[DoctorId]
        WHERE UPPER(ISNULL(d.[Status], 'ACTIVE')) = 'ACTIVE'
        GROUP BY ds.[SpecialtyId]
      ) dc ON dc.[SpecialtyId] = s.[Id]
      ORDER BY s.[DisplayOrder] ASC, s.[Name] ASC;
    `;
    const res = await pool.request().query(query);
    return res.recordset.map((row: any) => ({
      id: row.Id,
      slug: row.Slug,
      name: row.Name,
      iconName: row.IconName || 'Stethoscope',
      colorBg: row.ColorBg || '#EBF5FF',
      description: row.Description || '',
      order: Number(row.DisplayOrder ?? 0),
      showHome: Boolean(row.ShowHome),
      doctorCount: Number(row.ActualDoctorCount ?? 0)
    }));
  },

  async upsertSpecialty(data: any) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const id = String(data.id || `spec-${Date.now()}`).trim().slice(0, 64);
    const allSpecs = await this.getAllSpecialties();
    const existing = allSpecs?.find((s: any) => s.id === id) || null;

    const name = String(data.name ?? existing?.name ?? '').trim().slice(0, 256);
    if (!name) throw new Error('Tên chuyên khoa không được để trống');

    let slug = String(data.slug ?? existing?.slug ?? '')
      .trim()
      .toLowerCase()
      .replace(/[^a-z0-9-]+/g, '-')
      .replace(/^-+|-+$/g, '')
      .slice(0, 128);
    if (!slug) slug = `chuyen-khoa-${Date.now().toString(36)}`.slice(0, 128);

    const slugCheck = await pool.request()
      .input('slug', sql.NVarChar(128), slug)
      .input('id', sql.NVarChar(64), id)
      .query(`SELECT TOP 1 [Id] FROM [dbo].[Specialties] WHERE [Slug] = @slug AND [Id] <> @id;`);
    if (slugCheck.recordset.length > 0) {
      slug = `${slug.slice(0, 118)}-${Date.now().toString(36).slice(-4)}`;
    }

    await pool.request()
      .input('id', sql.NVarChar(64), id)
      .input('slug', sql.NVarChar(128), slug)
      .input('name', sql.NVarChar(256), name)
      .input('iconName', sql.NVarChar(64), String(data.iconName ?? existing?.iconName ?? 'Stethoscope').slice(0, 64))
      .input('colorBg', sql.NVarChar(32), String(data.colorBg ?? existing?.colorBg ?? '#EBF5FF').slice(0, 32))
      .input('description', sql.NVarChar(sql.MAX), String(data.description ?? existing?.description ?? ''))
      .input('displayOrder', sql.Int, Number(data.order ?? existing?.order ?? 0))
      .input('showHome', sql.Bit, (data.showHome ?? existing?.showHome ?? true) ? 1 : 0)
      .input('doctorCount', sql.Int, Number(data.doctorCount ?? existing?.doctorCount ?? 0))
      .query(`
        MERGE [dbo].[Specialties] WITH (HOLDLOCK) AS target
        USING (SELECT @id AS [Id]) AS source
        ON target.[Id] = source.[Id]
        WHEN MATCHED THEN
          UPDATE SET
            [Slug] = @slug,
            [Name] = @name,
            [IconName] = @iconName,
            [ColorBg] = @colorBg,
            [Description] = @description,
            [DisplayOrder] = @displayOrder,
            [ShowHome] = @showHome,
            [DoctorCount] = @doctorCount
        WHEN NOT MATCHED THEN
          INSERT ([Id], [Slug], [Name], [IconName], [ColorBg], [Description], [DisplayOrder], [ShowHome], [DoctorCount])
          VALUES (@id, @slug, @name, @iconName, @colorBg, @description, @displayOrder, @showHome, @doctorCount);
      `);

    const updatedList = await this.getAllSpecialties();
    return updatedList?.find((s: any) => s.id === id) || null;
  },

  async deleteSpecialty(id: string) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const cleanId = String(id || '').trim().slice(0, 64);
    await pool.request()
      .input('id', sql.NVarChar(64), cleanId)
      .query(`DELETE FROM [dbo].[Specialties] WHERE [Id] = @id;`);
    return { deleted: true, id: cleanId };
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
    let committed = false;

    const id = String(data.id || `apt-${Date.now()}`).slice(0, 64);
    let bookingCode = '';
    let queueNumber = 1;

    try {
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
        .input('province', sql.NVarChar(100), String(profile.address?.province || '').slice(0, 100))
        .input('district', sql.NVarChar(100), String(profile.address?.district || '').slice(0, 100))
        .input('ward', sql.NVarChar(100), String(profile.address?.ward || '').slice(0, 100))
        .input('street', sql.NVarChar(256), String(profile.address?.street || '').slice(0, 256))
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
      queueNumber = Number(data.queueNumber || queueRes.recordset[0]?.NextQueue || 1);
      bookingCode = String(data.bookingCode || `MB${dateFormatted}-${String(queueNumber).padStart(3, '0')}`).slice(0, 50);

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
      committed = true;
    } catch (err) {
      await safeRollback(transaction, committed);
      throw err;
    }

    const created = await this.getAppointments({ id });
    return created?.[0] || { id, bookingCode, queueNumber, ...data, status: 'CONFIRMED', createdAt: new Date().toISOString() };
  },

  async updateAppointment(id: string, updates: {
    status?: string;
    paymentStatus?: string;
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

    const validPaymentStatuses = ['UNPAID', 'PAID', 'REFUNDED'];
    const nextPaymentStatus = updates.paymentStatus && validPaymentStatuses.includes(updates.paymentStatus.toUpperCase())
      ? updates.paymentStatus.toUpperCase()
      : (current.paymentStatus || 'UNPAID');

    const req = pool.request()
      .input('id', sql.NVarChar(64), current.id)
      .input('status', sql.NVarChar(32), nextStatus)
      .input('paymentStatus', sql.NVarChar(32), nextPaymentStatus)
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
        [PaymentStatus] = @paymentStatus,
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
        const price = Number(data.price ?? 0);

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
      await safeRollback(transaction);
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

  // NEWS ARTICLES (CMS)
  async getAllArticles() {
    const pool = await getSqlPool();
    if (!pool) return null;

    const query = `
      SELECT
        a.*,
        (SELECT [TagName] FROM [dbo].[ArticleTags] WHERE [ArticleId] = a.[Id] FOR JSON PATH) AS TagsJson
      FROM [dbo].[NewsArticles] a
      ORDER BY a.[UpdatedAt] DESC, a.[CreatedAt] DESC;
    `;
    const res = await pool.request().query(query);
    return res.recordset.map((row: any) => {
      let references: string[] = [];
      if (row.ReferencesList) {
        try {
          const parsed = JSON.parse(row.ReferencesList);
          if (Array.isArray(parsed)) references = parsed.map(String);
        } catch {
          references = String(row.ReferencesList)
            .split('\n')
            .map((s) => s.trim())
            .filter(Boolean);
        }
      }

      const tags = row.TagsJson
        ? JSON.parse(row.TagsJson).map((t: any) => t.TagName).filter(Boolean)
        : [];

      return {
        id: row.Id,
        slug: row.Slug,
        title: row.Title,
        summary: row.Summary || '',
        content: row.Content || '',
        category: row.Category || 'TIN_TUC',
        coverImage: row.CoverImage || '',
        authorName: row.AuthorName || 'Ban Biên Tập MediBook',
        medicalReviewer: {
          name: row.ReviewerName || 'BS. CKII Trần Quốc Huy',
          title: row.ReviewerTitle || 'Cố vấn chuyên môn y khoa',
          avatar: row.ReviewerAvatar || ''
        },
        updatedAt: row.UpdatedAt
          ? new Date(row.UpdatedAt).toISOString()
          : (row.CreatedAt ? new Date(row.CreatedAt).toISOString() : new Date().toISOString()),
        tags,
        views: Number(row.Views ?? 0),
        status: row.Status || 'PUBLISHED',
        references
      };
    });
  },

  async upsertArticle(data: any) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const id = String(data.id || `art-${Date.now()}`).trim().slice(0, 64);
    const all = await this.getAllArticles();
    const existing = all?.find((a: any) => a.id === id) || null;

    const title = String(data.title ?? existing?.title ?? '').trim().slice(0, 500);
    if (!title) throw new Error('Tiêu đề bài viết không được để trống');

    let slug = String(data.slug ?? existing?.slug ?? '')
      .trim()
      .toLowerCase()
      .replace(/[^a-z0-9-]+/g, '-')
      .replace(/^-+|-+$/g, '')
      .slice(0, 128);
    if (!slug) slug = `tin-tuc-${Date.now().toString(36)}`.slice(0, 128);

    const validCategories = ['THUOC', 'DUOC_LIEU', 'BENH', 'CO_THE', 'TIN_TUC'];
    const rawCat = String(data.category ?? existing?.category ?? 'TIN_TUC').toUpperCase();
    const category = validCategories.includes(rawCat) ? rawCat : 'TIN_TUC';

    const validStatuses = ['DRAFT', 'PENDING', 'PUBLISHED', 'SCHEDULED'];
    const rawStatus = String(data.status ?? existing?.status ?? 'PUBLISHED').toUpperCase();
    const status = validStatuses.includes(rawStatus) ? rawStatus : 'PUBLISHED';

    const reviewer = data.medicalReviewer ?? existing?.medicalReviewer ?? {};
    const referencesArr = Array.isArray(data.references)
      ? data.references
      : (existing?.references ?? []);

    const transaction = new sql.Transaction(pool);
    await transaction.begin();

    try {
      const slugCheck = await new sql.Request(transaction)
        .input('slug', sql.NVarChar(128), slug)
        .input('id', sql.NVarChar(64), id)
        .query(`SELECT TOP 1 [Id] FROM [dbo].[NewsArticles] WHERE [Slug] = @slug AND [Id] <> @id;`);
      if (slugCheck.recordset.length > 0) {
        slug = `${slug.slice(0, 118)}-${Date.now().toString(36).slice(-4)}`;
      }

      await new sql.Request(transaction)
        .input('id', sql.NVarChar(64), id)
        .input('slug', sql.NVarChar(128), slug)
        .input('title', sql.NVarChar(500), title)
        .input('summary', sql.NVarChar(sql.MAX), String(data.summary ?? existing?.summary ?? ''))
        .input('content', sql.NVarChar(sql.MAX), String(data.content ?? existing?.content ?? ''))
        .input('category', sql.NVarChar(50), category)
        .input('coverImage', sql.NVarChar(sql.MAX), String(data.coverImage ?? existing?.coverImage ?? ''))
        .input('authorName', sql.NVarChar(256), String(data.authorName ?? existing?.authorName ?? 'Ban Biên Tập MediBook').slice(0, 256))
        .input('reviewerName', sql.NVarChar(256), reviewer?.name ? String(reviewer.name).slice(0, 256) : null)
        .input('reviewerTitle', sql.NVarChar(128), reviewer?.title ? String(reviewer.title).slice(0, 128) : null)
        .input('reviewerAvatar', sql.NVarChar(sql.MAX), reviewer?.avatar ? String(reviewer.avatar) : null)
        .input('views', sql.Int, Number(data.views ?? existing?.views ?? 0))
        .input('status', sql.NVarChar(32), status)
        .input('referencesList', sql.NVarChar(sql.MAX), JSON.stringify(referencesArr))
        .query(`
          MERGE [dbo].[NewsArticles] WITH (HOLDLOCK) AS target
          USING (SELECT @id AS [Id]) AS source
          ON target.[Id] = source.[Id]
          WHEN MATCHED THEN
            UPDATE SET
              [Slug] = @slug,
              [Title] = @title,
              [Summary] = @summary,
              [Content] = @content,
              [Category] = @category,
              [CoverImage] = @coverImage,
              [AuthorName] = @authorName,
              [ReviewerName] = @reviewerName,
              [ReviewerTitle] = @reviewerTitle,
              [ReviewerAvatar] = @reviewerAvatar,
              [Views] = @views,
              [Status] = @status,
              [ReferencesList] = @referencesList,
              [UpdatedAt] = SYSUTCDATETIME()
          WHEN NOT MATCHED THEN
            INSERT (
              [Id], [Slug], [Title], [Summary], [Content], [Category], [CoverImage],
              [AuthorName], [ReviewerName], [ReviewerTitle], [ReviewerAvatar],
              [Views], [Status], [ReferencesList]
            )
            VALUES (
              @id, @slug, @title, @summary, @content, @category, @coverImage,
              @authorName, @reviewerName, @reviewerTitle, @reviewerAvatar,
              @views, @status, @referencesList
            );
        `);

      if (Array.isArray(data.tags)) {
        await new sql.Request(transaction)
          .input('articleId', sql.NVarChar(64), id)
          .query(`DELETE FROM [dbo].[ArticleTags] WHERE [ArticleId] = @articleId;`);
        const uniqueTags = Array.from(
          new Set<string>(data.tags.map((t: any) => String(t || '').trim()).filter(Boolean))
        );
        for (const tag of uniqueTags) {
          await new sql.Request(transaction)
            .input('articleId', sql.NVarChar(64), id)
            .input('tagName', sql.NVarChar(100), tag.slice(0, 100))
            .query(`INSERT INTO [dbo].[ArticleTags] ([ArticleId], [TagName]) VALUES (@articleId, @tagName);`);
        }
      }

      await transaction.commit();
    } catch (err) {
      await safeRollback(transaction);
      throw err;
    }
    const refreshed = await this.getAllArticles();
    return refreshed?.find((a: any) => a.id === id) || null;
  },

  async deleteArticle(id: string) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const cleanId = String(id || '').trim().slice(0, 64);
    await pool.request()
      .input('id', sql.NVarChar(64), cleanId)
      .query(`DELETE FROM [dbo].[NewsArticles] WHERE [Id] = @id;`);
    return { deleted: true, id: cleanId };
  },

  // REVIEWS
  async getReviews(filters?: { targetType?: string; targetId?: string; approvedOnly?: boolean }) {
    const pool = await getSqlPool();
    if (!pool) return null;

    let whereClause = '1=1';
    const req = pool.request();
    if (filters?.targetType) {
      whereClause += ' AND [TargetType] = @targetType';
      req.input('targetType', sql.NVarChar(32), String(filters.targetType).toUpperCase());
    }
    if (filters?.targetId) {
      whereClause += ' AND [TargetId] = @targetId';
      req.input('targetId', sql.NVarChar(64), String(filters.targetId).slice(0, 64));
    }
    if (filters?.approvedOnly) {
      whereClause += ' AND [IsApproved] = 1';
    }

    const res = await req.query(`
      SELECT * FROM [dbo].[Reviews]
      WHERE ${whereClause}
      ORDER BY [CreatedAt] DESC;
    `);
    return res.recordset.map((row: any) => ({
      id: row.Id,
      targetType: row.TargetType || 'DOCTOR',
      targetId: row.TargetId,
      authorName: row.AuthorName || 'Người bệnh ẩn danh',
      rating: Number(row.Rating ?? 5),
      comment: row.Comment || '',
      createdAt: row.CreatedAt ? new Date(row.CreatedAt).toISOString() : new Date().toISOString(),
      isApproved: Boolean(row.IsApproved),
      reply: row.Reply || undefined
    }));
  },

  async createReview(data: any) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const id = String(data.id || `rev-${Date.now()}`).slice(0, 64);
    const targetType = String(data.targetType || 'DOCTOR').toUpperCase() === 'FACILITY' ? 'FACILITY' : 'DOCTOR';
    const targetId = String(data.targetId || '').trim().slice(0, 64);
    if (!targetId) throw new Error('Thiếu mã đối tượng đánh giá');

    const rating = Math.min(5, Math.max(1, Math.round(Number(data.rating ?? 5))));
    const authorName = String(data.authorName || 'Người bệnh').trim().slice(0, 256);
    const comment = String(data.comment || '').trim();
    const isApproved = data.isApproved === true ? 1 : 0;

    let validUserId: string | null = null;
    if (data.userId) {
      const uCheck = await pool.request()
        .input('uid', sql.NVarChar(64), String(data.userId).slice(0, 64))
        .query(`SELECT TOP 1 [Id] FROM [dbo].[Users] WHERE [Id] = @uid;`);
      if (uCheck.recordset.length > 0) validUserId = uCheck.recordset[0].Id;
    }

    await pool.request()
      .input('id', sql.NVarChar(64), id)
      .input('targetType', sql.NVarChar(32), targetType)
      .input('targetId', sql.NVarChar(64), targetId)
      .input('userId', sql.NVarChar(64), validUserId)
      .input('authorName', sql.NVarChar(256), authorName)
      .input('rating', sql.Int, rating)
      .input('comment', sql.NVarChar(sql.MAX), comment)
      .input('isApproved', sql.Bit, isApproved)
      .query(`
        INSERT INTO [dbo].[Reviews] ([Id], [TargetType], [TargetId], [UserId], [AuthorName], [Rating], [Comment], [IsApproved])
        VALUES (@id, @targetType, @targetId, @userId, @authorName, @rating, @comment, @isApproved);
      `);

    return {
      id,
      targetType,
      targetId,
      authorName,
      rating,
      comment,
      createdAt: new Date().toISOString(),
      isApproved: Boolean(isApproved),
      reply: undefined
    };
  },

  async updateReview(id: string, updates: { isApproved?: boolean; reply?: string }) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const cleanId = String(id || '').trim().slice(0, 64);
    const existingRes = await pool.request()
      .input('id', sql.NVarChar(64), cleanId)
      .query(`SELECT TOP 1 * FROM [dbo].[Reviews] WHERE [Id] = @id;`);
    if (existingRes.recordset.length === 0) {
      throw new Error('Không tìm thấy đánh giá');
    }
    const existing = existingRes.recordset[0];
    const nextApproved = updates.isApproved !== undefined ? (updates.isApproved ? 1 : 0) : (existing.IsApproved ? 1 : 0);
    const nextReply = updates.reply !== undefined ? updates.reply : existing.Reply;

    await pool.request()
      .input('id', sql.NVarChar(64), cleanId)
      .input('isApproved', sql.Bit, nextApproved)
      .input('reply', sql.NVarChar(sql.MAX), nextReply ?? null)
      .query(`
        UPDATE [dbo].[Reviews]
        SET [IsApproved] = @isApproved, [Reply] = @reply
        WHERE [Id] = @id;
      `);

    // Recalculate rating stats when approval status changes
    if (updates.isApproved !== undefined) {
      const targetType = existing.TargetType;
      const targetId = existing.TargetId;
      const statsRes = await pool.request()
        .input('targetType', sql.NVarChar(32), targetType)
        .input('targetId', sql.NVarChar(64), targetId)
        .query(`
          SELECT COUNT(*) AS Cnt, AVG(CAST([Rating] AS DECIMAL(5, 2))) AS AvgRating
          FROM [dbo].[Reviews]
          WHERE [TargetType] = @targetType AND [TargetId] = @targetId AND [IsApproved] = 1;
        `);
      const cnt = Number(statsRes.recordset[0]?.Cnt ?? 0);
      const avg = cnt > 0 ? Number(Number(statsRes.recordset[0]?.AvgRating ?? 5).toFixed(2)) : 5.0;

      if (targetType === 'DOCTOR') {
        await pool.request()
          .input('targetId', sql.NVarChar(64), targetId)
          .input('rating', sql.Decimal(3, 2), avg)
          .input('cnt', sql.Int, cnt)
          .query(`UPDATE [dbo].[Doctors] SET [Rating] = @rating, [ReviewCount] = @cnt WHERE [Id] = @targetId;`);
      } else if (targetType === 'FACILITY') {
        await pool.request()
          .input('targetId', sql.NVarChar(64), targetId)
          .input('rating', sql.Decimal(3, 2), avg)
          .input('cnt', sql.Int, cnt)
          .query(`UPDATE [dbo].[Facilities] SET [Rating] = @rating, [ReviewCount] = @cnt WHERE [Id] = @targetId;`);
      }
    }

    return {
      id: existing.Id,
      targetType: existing.TargetType || 'DOCTOR',
      targetId: existing.TargetId,
      authorName: existing.AuthorName || 'Người bệnh',
      rating: Number(existing.Rating ?? 5),
      comment: existing.Comment || '',
      createdAt: existing.CreatedAt ? new Date(existing.CreatedAt).toISOString() : new Date().toISOString(),
      isApproved: Boolean(nextApproved),
      reply: nextReply || undefined
    };
  },

  // HOME SECTIONS CONFIG (Stored in [dbo].[SystemSettings])
  async getHomeSections() {
    const pool = await getSqlPool();
    if (!pool) return null;

    const res = await pool.request()
      .input('key', sql.NVarChar(100), 'home_sections_config')
      .query(`SELECT TOP 1 [SettingValue] FROM [dbo].[SystemSettings] WHERE [SettingKey] = @key;`);

    if (res.recordset.length === 0) {
      return { found: false, data: null };
    }
    try {
      const parsed = JSON.parse(res.recordset[0].SettingValue);
      return { found: Array.isArray(parsed), data: Array.isArray(parsed) ? parsed : null };
    } catch {
      return { found: false, data: null };
    }
  },

  async saveHomeSections(sections: any[]) {
    const pool = await getSqlPool();
    if (!pool) return null;
    if (!Array.isArray(sections)) throw new Error('Danh sách cấu hình trang chủ không hợp lệ');

    await pool.request()
      .input('key', sql.NVarChar(100), 'home_sections_config')
      .input('val', sql.NVarChar(sql.MAX), JSON.stringify(sections))
      .input('desc', sql.NVarChar(256), 'Cấu hình bố cục các mục trên Trang chủ MediBook')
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
    return sections;
  },

  // GLOBAL SYSTEM SETTINGS (Stored in [dbo].[SystemSettings])
  async getSystemSettings() {
    const pool = await getSqlPool();
    if (!pool) return null;

    const settingKeys = [
      'companyName',
      'hotline',
      'workingHours',
      'email',
      'address',
      'businessLicense',
      'editorInCharge',
      'cancellationHoursLimit',
      'convenienceFee',
      'reservationTimeoutMinutes',
      'enabledPaymentMethods',
      'isMaintenanceMode'
    ];
    const res = await pool.request().query(`
      SELECT [SettingKey], [SettingValue]
      FROM [dbo].[SystemSettings]
      WHERE [SettingKey] IN (${settingKeys.map((k) => `N'${k}'`).join(', ')});
    `);

    if (res.recordset.length === 0) {
      return { found: false, data: null };
    }

    const map = new Map<string, string>();
    for (const row of res.recordset) {
      map.set(row.SettingKey, row.SettingValue);
    }

    let enabledPaymentMethods: any = {
      MOMO: false,
      ZALOPAY: false,
      VNPAY: false,
      ATM_CARD: false,
      AT_FACILITY: true
    };
    if (map.has('enabledPaymentMethods')) {
      try {
        enabledPaymentMethods = JSON.parse(map.get('enabledPaymentMethods')!);
      } catch {}
    }

    return {
      found: true,
      data: {
        companyName: map.get('companyName') ?? 'CÔNG TY CỔ PHẦN Y TẾ THÔNG MINH MEDIBOOK VIỆT NAM',
        hotline: map.get('hotline') ?? '1900 2805',
        workingHours: map.get('workingHours') ?? '07:00 - 21:00 (Thứ 2 - Chủ Nhật)',
        email: map.get('email') ?? 'hotro@medibook.vn',
        address: map.get('address') ?? 'TP. Hồ Chí Minh',
        businessLicense: map.get('businessLicense') ?? '',
        editorInCharge: map.get('editorInCharge') ?? '',
        cancellationHoursLimit: Number(map.get('cancellationHoursLimit') ?? 4),
        convenienceFee: Number(map.get('convenienceFee') ?? 20000),
        reservationTimeoutMinutes: Number(map.get('reservationTimeoutMinutes') ?? 10),
        enabledPaymentMethods,
        isMaintenanceMode: map.get('isMaintenanceMode') === 'true'
      }
    };
  },

  async saveSystemSettings(settings: Record<string, any>) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const allowedKeys = [
      'companyName',
      'hotline',
      'workingHours',
      'email',
      'address',
      'businessLicense',
      'editorInCharge',
      'cancellationHoursLimit',
      'convenienceFee',
      'reservationTimeoutMinutes',
      'enabledPaymentMethods',
      'isMaintenanceMode'
    ];

    const transaction = new sql.Transaction(pool);
    await transaction.begin();

    try {
      for (const key of allowedKeys) {
        if (settings[key] === undefined) continue;
        const val = typeof settings[key] === 'object'
          ? JSON.stringify(settings[key])
          : String(settings[key]);

        await new sql.Request(transaction)
          .input('key', sql.NVarChar(100), key)
          .input('val', sql.NVarChar(sql.MAX), val)
          .query(`
            MERGE [dbo].[SystemSettings] WITH (HOLDLOCK) AS target
            USING (SELECT @key AS [SettingKey]) AS source
            ON target.[SettingKey] = source.[SettingKey]
            WHEN MATCHED THEN
              UPDATE SET [SettingValue] = @val, [UpdatedAt] = SYSUTCDATETIME()
            WHEN NOT MATCHED THEN
              INSERT ([SettingKey], [SettingValue], [Description], [UpdatedAt])
              VALUES (@key, @val, N'MediBook system configuration', SYSUTCDATETIME());
          `);
      }
      await transaction.commit();
    } catch (err) {
      await safeRollback(transaction);
      throw err;
    }
    const refreshed = await this.getSystemSettings();
    return refreshed?.data || settings;
  },

  // AUDIT LOGS
  async getAuditLogs() {
    const pool = await getSqlPool();
    if (!pool) return null;

    const res = await pool.request().query(`
      SELECT TOP 100 [Id], [Timestamp], [UserEmail], [UserRole], [Action], [Module], [Details]
      FROM [dbo].[AuditLogs]
      ORDER BY [Timestamp] DESC;
    `);
    return res.recordset.map((row: any) => ({
      id: row.Id,
      timestamp: row.Timestamp ? new Date(row.Timestamp).toISOString() : new Date().toISOString(),
      userEmail: row.UserEmail || 'Hệ thống',
      userRole: row.UserRole || 'SUPER_ADMIN',
      action: row.Action || '',
      module: row.Module || 'SYSTEM',
      details: row.Details || ''
    }));
  },

  async createAuditLog(data: { userEmail?: string; userRole?: string; action: string; module: string; details?: string }) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const id = `log-${Date.now()}-${Math.random().toString(36).slice(2, 6)}`.slice(0, 64);
    const userEmail = String(data.userEmail || 'admin@medibook.vn').slice(0, 256);
    const userRole = String(data.userRole || 'SUPER_ADMIN').slice(0, 32);
    const action = String(data.action || 'ACTION').slice(0, 100);
    const moduleName = String(data.module || 'SYSTEM').slice(0, 100);
    const details = String(data.details || '');

    await pool.request()
      .input('id', sql.NVarChar(64), id)
      .input('userEmail', sql.NVarChar(256), userEmail)
      .input('userRole', sql.NVarChar(32), userRole)
      .input('action', sql.NVarChar(100), action)
      .input('module', sql.NVarChar(100), moduleName)
      .input('details', sql.NVarChar(sql.MAX), details)
      .query(`
        INSERT INTO [dbo].[AuditLogs] ([Id], [UserEmail], [UserRole], [Action], [Module], [Details])
        VALUES (@id, @userEmail, @userRole, @action, @module, @details);
      `);

    return {
      id,
      timestamp: new Date().toISOString(),
      userEmail,
      userRole,
      action,
      module: moduleName,
      details
    };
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
