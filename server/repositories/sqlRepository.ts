import { getSqlPool, sql } from '../db/mssql';

export const SqlRepository = {
  // DOCTORS
  async getAllDoctors() {
    const pool = await getSqlPool();
    if (!pool) return null;

    const query = `
      SELECT 
        d.*,
        f.[Name] AS FacilityName,
        f.[FullAddress] AS FacilityFullAddress,
        (SELECT s.[Id] FROM [dbo].[Specialties] s 
         INNER JOIN [dbo].[DoctorSpecialties] ds ON s.[Id] = ds.[SpecialtyId] 
         WHERE ds.[DoctorId] = d.[Id] FOR JSON PATH) AS SpecialtiesJson,
        (SELECT dt.[DiseaseName] FROM [dbo].[DoctorDiseases] dt 
         WHERE dt.[DoctorId] = d.[Id] FOR JSON PATH) AS DiseasesJson
      FROM [dbo].[Doctors] d
      LEFT JOIN [dbo].[Facilities] f ON d.[FacilityId] = f.[Id]
      ORDER BY d.[IsFeaturedHome] DESC, d.[Rating] DESC;
    `;
    const res = await pool.request().query(query);
    return res.recordset.map((row: any) => ({
      ...row,
      specialtyIds: row.SpecialtiesJson ? JSON.parse(row.SpecialtiesJson).map((s: any) => s.Id) : [],
      diseasesTreated: row.DiseasesJson ? JSON.parse(row.DiseasesJson).map((d: any) => d.DiseaseName) : []
    }));
  },

  async getDoctorBySlug(slug: string) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const query = `
      SELECT 
        d.*,
        f.[Name] AS FacilityName,
        (SELECT s.[Id] FROM [dbo].[Specialties] s 
         INNER JOIN [dbo].[DoctorSpecialties] ds ON s.[Id] = ds.[SpecialtyId] 
         WHERE ds.[DoctorId] = d.[Id] FOR JSON PATH) AS SpecialtiesJson,
        (SELECT [Year], [Title], [Institution] FROM [dbo].[DoctorTrainings] WHERE [DoctorId] = d.[Id] FOR JSON PATH) AS TrainingJson,
        (SELECT [Period], [Role], [Workplace] FROM [dbo].[DoctorExperiences] WHERE [DoctorId] = d.[Id] FOR JSON PATH) AS ExperienceJson,
        (SELECT [Year], [Title] FROM [dbo].[DoctorAwards] WHERE [DoctorId] = d.[Id] FOR JSON PATH) AS AwardsJson
      FROM [dbo].[Doctors] d
      LEFT JOIN [dbo].[Facilities] f ON d.[FacilityId] = f.[Id]
      WHERE d.[Slug] = @slug OR d.[Id] = @slug;
    `;
    const res = await pool.request().input('slug', sql.NVarChar, slug).query(query);
    if (!res.recordset.length) return null;

    const row = res.recordset[0];
    return {
      ...row,
      specialtyIds: row.SpecialtiesJson ? JSON.parse(row.SpecialtiesJson).map((s: any) => s.Id) : [],
      training: row.TrainingJson ? JSON.parse(row.TrainingJson) : [],
      experience: row.ExperienceJson ? JSON.parse(row.ExperienceJson) : [],
      awards: row.AwardsJson ? JSON.parse(row.AwardsJson) : []
    };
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
  async getAppointments(filters: { userId?: string; doctorId?: string; facilityId?: string }) {
    const pool = await getSqlPool();
    if (!pool) return null;

    let whereClause = '1=1';
    const req = pool.request();

    if (filters.userId) {
      whereClause += ' AND a.[UserId] = @userId';
      req.input('userId', sql.NVarChar, filters.userId);
    }
    if (filters.doctorId) {
      whereClause += ' AND a.[DoctorId] = @doctorId';
      req.input('doctorId', sql.NVarChar, filters.doctorId);
    }
    if (filters.facilityId) {
      whereClause += ' AND a.[FacilityId] = @facilityId';
      req.input('facilityId', sql.NVarChar, filters.facilityId);
    }

    const query = `
      SELECT 
        a.*,
        p.[FullName] AS PatientName,
        p.[Phone] AS PatientPhone,
        p.[Dob] AS PatientDob,
        p.[Gender] AS PatientGender,
        d.[FullName] AS DoctorName,
        d.[Title] AS DoctorTitle,
        d.[Avatar] AS DoctorAvatar,
        f.[Name] AS FacilityName,
        f.[FullAddress] AS FacilityFullAddress
      FROM [dbo].[Appointments] a
      INNER JOIN [dbo].[PatientProfiles] p ON a.[PatientProfileId] = p.[Id]
      LEFT JOIN [dbo].[Doctors] d ON a.[DoctorId] = d.[Id]
      LEFT JOIN [dbo].[Facilities] f ON a.[FacilityId] = f.[Id]
      WHERE ${whereClause}
      ORDER BY a.[BookingDate] DESC, a.[CreatedAt] DESC;
    `;
    const res = await req.query(query);
    return res.recordset.map((r: any) => ({
      ...r,
      patientProfile: {
        id: r.PatientProfileId,
        userId: r.UserId,
        fullName: r.PatientName,
        phone: r.PatientPhone,
        dob: r.PatientDob,
        gender: r.PatientGender
      }
    }));
  },

  // CREATE APPOINTMENT (With Transaction)
  async createAppointment(data: any) {
    const pool = await getSqlPool();
    if (!pool) return null;

    const transaction = new sql.Transaction(pool);
    await transaction.begin();

    try {
      const id = data.id || `appt-${Date.now()}`;
      const bookingCode = data.bookingCode || `MB${Date.now().toString().slice(-6)}`;

      const req = new sql.Request(transaction);
      req.input('id', sql.NVarChar, id);
      req.input('bookingCode', sql.NVarChar, bookingCode);
      req.input('queueNumber', sql.Int, data.queueNumber || 1);
      req.input('patientProfileId', sql.NVarChar, data.patientProfileId || data.patientProfile?.id);
      req.input('userId', sql.NVarChar, data.userId || data.patientProfile?.userId);
      req.input('bookingForType', sql.NVarChar, data.bookingForType || 'DOCTOR');
      req.input('doctorId', sql.NVarChar, data.doctorId || null);
      req.input('facilityId', sql.NVarChar, data.facilityId || null);
      req.input('specialtyId', sql.NVarChar, data.specialtyId || null);
      req.input('serviceId', sql.NVarChar, data.serviceId || null);
      req.input('serviceName', sql.NVarChar, data.serviceName || 'Khám chuyên khoa');
      req.input('bookingDate', sql.Date, data.bookingDate);
      req.input('timeSlot', sql.NVarChar, data.timeSlot);
      req.input('shift', sql.NVarChar, data.shift || 'MORNING');
      req.input('roomName', sql.NVarChar, data.roomName || 'Phòng khám tiêu chuẩn');
      req.input('symptomReason', sql.NVarChar, data.symptomReason || 'Khám tổng quát');
      req.input('consultationFee', sql.Decimal(18, 2), data.consultationFee || 0);
      req.input('serviceFee', sql.Decimal(18, 2), data.serviceFee || 0);
      req.input('totalAmount', sql.Decimal(18, 2), data.totalAmount || 0);
      req.input('paymentMethod', sql.NVarChar, data.paymentMethod || 'AT_FACILITY');
      req.input('paymentStatus', sql.NVarChar, data.paymentStatus || 'UNPAID');
      req.input('status', sql.NVarChar, 'CONFIRMED');

      await req.query(`
        INSERT INTO [dbo].[Appointments] (
          [Id], [BookingCode], [QueueNumber], [PatientProfileId], [UserId], [BookingForType],
          [DoctorId], [FacilityId], [SpecialtyId], [ServiceId], [ServiceName],
          [BookingDate], [TimeSlot], [Shift], [RoomName], [SymptomReason],
          [ConsultationFee], [ServiceFee], [TotalAmount], [PaymentMethod], [PaymentStatus], [Status]
        ) VALUES (
          @id, @bookingCode, @queueNumber, @patientProfileId, @userId, @bookingForType,
          @doctorId, @facilityId, @specialtyId, @serviceId, @serviceName,
          @bookingDate, @timeSlot, @shift, @roomName, @symptomReason,
          @consultationFee, @serviceFee, @totalAmount, @paymentMethod, @paymentStatus, @status
        );
      `);

      await transaction.commit();
      return { id, bookingCode, ...data };
    } catch (err) {
      await transaction.rollback();
      throw err;
    }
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
