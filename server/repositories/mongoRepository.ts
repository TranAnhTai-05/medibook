import { MongoClient, Db } from 'mongodb';

let cachedClient: MongoClient | null = null;
let cachedDb: Db | null = null;

function getMongoUri(): string | null {
  const raw = process.env.MONGODB_URI;
  if (!raw) return null;
  const cleaned = raw.trim().replace(/^["']|["']$/g, '');
  return cleaned.startsWith('mongodb') ? cleaned : null;
}

export async function getMongoDb(): Promise<Db | null> {
  const uri = getMongoUri();
  if (!uri) return null;
  if (cachedDb) return cachedDb;
  try {
    const client = new MongoClient(uri, { serverSelectionTimeoutMS: 4000 });
    await client.connect();
    cachedClient = client;
    cachedDb = client.db();
    return cachedDb;
  } catch (err: any) {
    console.warn('[MongoDB] Connection warning:', err?.message || err);
    if (cachedClient) {
      await cachedClient.close().catch(() => {});
      cachedClient = null;
    }
    cachedDb = null;
    return null;
  }
}

export async function testMongoConnection(): Promise<{
  connected: boolean;
  engine?: string;
  database?: string;
  error?: string;
}> {
  const db = await getMongoDb();
  if (!db) {
    return { connected: false, error: 'Chưa kết nối MongoDB' };
  }
  try {
    await db.command({ ping: 1 });
    return { connected: true, engine: 'mongodb', database: db.databaseName };
  } catch (err: any) {
    return { connected: false, error: err?.message || 'Không thể ping MongoDB' };
  }
}

function stripId<T = any>(doc: any): T {
  if (!doc) return doc;
  const { _id, ...rest } = doc;
  return rest as T;
}

export const MongoRepository = {
  // ================= USERS & AUTH =================
  async syncUserProfile(data: { id: string; email: string; fullName: string; phone?: string }) {
    const db = await getMongoDb();
    if (!db) return null;
    const col = db.collection('users');
    const cleanEmail = String(data.email || '').trim().toLowerCase();
    const existing = await col.findOne({ $or: [{ id: data.id }, { email: cleanEmail }] });
    const now = new Date().toISOString();

    if (existing) {
      await col.updateOne(
        { _id: existing._id },
        {
          $set: {
            email: cleanEmail || existing.email,
            name: data.fullName || existing.name,
            phone: data.phone || existing.phone || '',
            updatedAt: now
          }
        }
      );
      const updated = await col.findOne({ _id: existing._id });
      return stripId(updated);
    }

    const newUser = {
      id: data.id,
      email: cleanEmail,
      name: data.fullName || cleanEmail.split('@')[0] || 'Người dùng',
      phone: data.phone || '',
      role: 'PATIENT',
      avatar: '',
      status: 'active',
      mustChangePassword: false,
      createdAt: now
    };
    await col.insertOne({ ...newUser });
    return newUser;
  },

  async loginUser(email: string, password: string) {
    const db = await getMongoDb();
    if (!db) return null;

    const cleanEmail = String(email || '').trim().toLowerCase();
    const cleanPassword = String(password || '');
    if (!cleanEmail || !cleanPassword) {
      return { status: 'INVALID' as const };
    }

    const userDoc = await db.collection('users').findOne({
      email: { $regex: `^${cleanEmail.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')}$`, $options: 'i' }
    });

    if (userDoc) {
      const storedPass = String(userDoc.password || userDoc.tempPassword || '');
      if (!storedPass || (storedPass !== cleanPassword && storedPass.trim() !== cleanPassword.trim())) {
        return { status: 'INVALID' as const };
      }
      if (String(userDoc.status || 'active').toLowerCase() === 'locked') {
        return { status: 'LOCKED' as const };
      }
      return {
        status: 'OK' as const,
        user: {
          id: userDoc.id,
          email: userDoc.email,
          name: userDoc.name || userDoc.fullName || 'Người dùng',
          phone: userDoc.phone || '',
          role: String(userDoc.role || 'PATIENT').toUpperCase(),
          avatar: userDoc.avatar || '',
          facilityId: userDoc.facilityId || undefined,
          doctorId: userDoc.doctorId || undefined,
          status: 'active' as const,
          mustChangePassword: Boolean(userDoc.mustChangePassword),
          createdAt: userDoc.createdAt || new Date().toISOString()
        }
      };
    }

    // Also allow logging in via doctors collection credentials (email + accountPassword)
    const docRecord = await db.collection('doctors').findOne({
      email: { $regex: `^${cleanEmail.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')}$`, $options: 'i' }
    });
    if (docRecord) {
      const storedPass = String(docRecord.accountPassword || 'Doctor@123');
      if (storedPass !== cleanPassword && storedPass.trim() !== cleanPassword.trim()) {
        return { status: 'INVALID' as const };
      }
      return {
        status: 'OK' as const,
        user: {
          id: docRecord.userId || `user-doc-${docRecord.id}`,
          email: cleanEmail,
          name: docRecord.title ? `${docRecord.title} ${docRecord.fullName}` : docRecord.fullName,
          phone: '',
          role: 'DOCTOR',
          avatar: docRecord.avatar || '',
          facilityId: docRecord.facilityId || undefined,
          doctorId: docRecord.id,
          status: 'active' as const,
          mustChangePassword: false,
          createdAt: docRecord.createdAt || new Date().toISOString()
        }
      };
    }

    return { status: 'NOT_FOUND' as const };
  },

  async getAllUsers() {
    const db = await getMongoDb();
    if (!db) return null;
    const docs = await db.collection('users').find({}).sort({ _id: -1 }).toArray();
    return docs.map((row: any) => ({
      id: row.id,
      email: row.email,
      name: row.name || row.fullName || 'Người dùng',
      phone: row.phone || '',
      role: String(row.role || 'PATIENT').toUpperCase(),
      avatar: row.avatar || '',
      facilityId: row.facilityId || undefined,
      doctorId: row.doctorId || undefined,
      status: String(row.status || 'active').toLowerCase() === 'locked' ? 'locked' : 'active',
      password: row.password || row.tempPassword || undefined,
      tempPassword: row.tempPassword || row.password || undefined,
      mustChangePassword: Boolean(row.mustChangePassword),
      createdAt: row.createdAt || new Date().toISOString()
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
    const db = await getMongoDb();
    if (!db) return null;

    const cleanEmail = String(data.email || '').trim().toLowerCase();
    const cleanPassword = String(data.password || '').trim();
    const cleanName = String(data.name || '').trim();
    const cleanPhone = String(data.phone || '').trim();
    const validRoles = ['PATIENT', 'DOCTOR', 'FACILITY_ADMIN', 'EDITOR', 'SUPER_ADMIN'];
    const role = validRoles.includes(String(data.role || '').toUpperCase())
      ? String(data.role).toUpperCase()
      : 'PATIENT';

    if (!cleanEmail || !cleanPassword || !cleanName) {
      throw new Error('Vui lòng nhập đầy đủ họ tên, email và mật khẩu.');
    }

    const col = db.collection('users');
    const exists = await col.findOne({
      email: { $regex: `^${cleanEmail.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')}$`, $options: 'i' }
    });
    if (exists) {
      const err: any = new Error('Email này đã tồn tại trong hệ thống.');
      err.code = 'EMAIL_EXISTS';
      throw err;
    }

    const newUser = {
      id: data.id || `user-${Date.now()}-${Math.random().toString(36).slice(2, 6)}`,
      email: cleanEmail,
      name: cleanName,
      phone: cleanPhone,
      role,
      avatar: '',
      status: 'active',
      password: cleanPassword,
      tempPassword: cleanPassword,
      mustChangePassword: true,
      ...(role === 'DOCTOR' && data.doctorId ? { doctorId: data.doctorId } : {}),
      ...(role === 'FACILITY_ADMIN' && data.facilityId ? { facilityId: data.facilityId } : {}),
      createdAt: new Date().toISOString()
    };

    await col.insertOne({ ...newUser });

    if (role === 'DOCTOR' && data.doctorId) {
      await db.collection('doctors').updateOne(
        { id: data.doctorId },
        { $set: { email: cleanEmail, accountPassword: cleanPassword, userId: newUser.id } }
      );
    }

    return newUser;
  },

  async updateUserStatus(id: string, status: string) {
    const db = await getMongoDb();
    if (!db) return null;
    const normalized = String(status || 'active').toLowerCase() === 'locked' ? 'locked' : 'active';
    await db.collection('users').updateOne({ id }, { $set: { status: normalized } });
    const updated = await db.collection('users').findOne({ id });
    return updated ? stripId(updated) : { id, status: normalized };
  },

  // ================= DOCTORS =================
  async getAllDoctors() {
    const db = await getMongoDb();
    if (!db) return null;
    const docs = await db.collection('doctors').find({}).sort({ _id: -1 }).toArray();
    return docs.map(stripId);
  },

  async getDoctorBySlug(slug: string) {
    const db = await getMongoDb();
    if (!db) return null;
    const doc = await db.collection('doctors').findOne({ $or: [{ slug }, { id: slug }] });
    return doc ? stripId(doc) : null;
  },

  async upsertDoctor(data: any) {
    const db = await getMongoDb();
    if (!db) return null;
    const col = db.collection('doctors');
    const now = new Date().toISOString();
    const id = data?.id || `doc-${Date.now()}-${Math.random().toString(36).slice(2, 6)}`;
    const existing = await col.findOne({ id });
    const merged = {
      ...(existing ? stripId(existing) : {}),
      ...data,
      id,
      updatedAt: now,
      createdAt: existing?.createdAt || data?.createdAt || now
    };
    await col.updateOne({ id }, { $set: merged }, { upsert: true });

    // Keep doctor login user record in sync across all roles/browsers
    if (merged.email) {
      const emailLower = String(merged.email).trim().toLowerCase();
      const password = String(merged.accountPassword || 'Doctor@123');
      const usersCol = db.collection('users');
      const existingUser = await usersCol.findOne({
        $or: [{ doctorId: id }, { email: emailLower }]
      });
      const displayName = merged.title ? `${merged.title} ${merged.fullName}` : merged.fullName;
      if (existingUser) {
        await usersCol.updateOne(
          { _id: existingUser._id },
          {
            $set: {
              email: emailLower,
              name: displayName,
              role: 'DOCTOR',
              doctorId: id,
              facilityId: merged.facilityId || existingUser.facilityId,
              avatar: merged.avatar || existingUser.avatar || '',
              password,
              tempPassword: password
            }
          }
        );
      } else {
        await usersCol.insertOne({
          id: merged.userId || `user-doc-${Date.now()}`,
          email: emailLower,
          name: displayName,
          phone: '',
          role: 'DOCTOR',
          doctorId: id,
          facilityId: merged.facilityId || undefined,
          avatar: merged.avatar || '',
          status: 'active',
          password,
          tempPassword: password,
          mustChangePassword: false,
          createdAt: now
        });
      }
    }

    return merged;
  },

  async deleteDoctor(id: string) {
    const db = await getMongoDb();
    if (!db) return null;
    await db.collection('doctors').deleteOne({ id });
    return { id, deleted: true };
  },

  // ================= DOCTOR SCHEDULES =================
  async getDoctorSchedule(doctorId: string) {
    const db = await getMongoDb();
    if (!db) return null;
    const cleanId = String(doctorId || '').trim();
    if (!cleanId) return { found: false, data: null };
    const key = `doctor_schedule_${cleanId}`;
    const doc = await db.collection('system_settings').findOne({ settingKey: key });
    if (!doc || !doc.value) return { found: false, data: null };
    return { found: true, data: { ...doc.value, doctorId: cleanId, updatedAt: doc.updatedAt } };
  },

  async saveDoctorSchedule(doctorId: string, payload: { schedule: any[]; slotDuration: number }) {
    const db = await getMongoDb();
    if (!db) return null;
    const cleanId = String(doctorId || '').trim();
    if (!cleanId || !Array.isArray(payload?.schedule)) {
      throw new Error('Dữ liệu cấu hình lịch làm việc không hợp lệ');
    }
    const key = `doctor_schedule_${cleanId}`;
    const normalized = {
      doctorId: cleanId,
      slotDuration: Number(payload.slotDuration) || 30,
      schedule: payload.schedule,
      updatedAt: new Date().toISOString()
    };
    await db.collection('system_settings').updateOne(
      { settingKey: key },
      { $set: { settingKey: key, value: normalized, updatedAt: normalized.updatedAt } },
      { upsert: true }
    );
    return normalized;
  },

  // ================= FACILITIES =================
  async getAllFacilities() {
    const db = await getMongoDb();
    if (!db) return null;
    const docs = await db.collection('facilities').find({}).toArray();
    return docs.map(stripId);
  },

  async getFacilityBySlug(slugOrId: string) {
    const db = await getMongoDb();
    if (!db) return null;
    const doc = await db.collection('facilities').findOne({ $or: [{ slug: slugOrId }, { id: slugOrId }] });
    return doc ? stripId(doc) : null;
  },

  async upsertFacility(data: any) {
    const db = await getMongoDb();
    if (!db) return null;
    const col = db.collection('facilities');
    const id = data?.id || `fac-${Date.now()}-${Math.random().toString(36).slice(2, 6)}`;
    const existing = await col.findOne({ id });
    const merged = { ...(existing ? stripId(existing) : {}), ...data, id };
    await col.updateOne({ id }, { $set: merged }, { upsert: true });
    return merged;
  },

  async deleteFacility(id: string) {
    const db = await getMongoDb();
    if (!db) return null;
    await db.collection('facilities').deleteOne({ id });
    return { id, deleted: true };
  },

  // ================= SPECIALTIES =================
  async getAllSpecialties() {
    const db = await getMongoDb();
    if (!db) return null;
    const docs = await db.collection('specialties').find({}).toArray();
    return docs.map(stripId);
  },

  async upsertSpecialty(data: any) {
    const db = await getMongoDb();
    if (!db) return null;
    const col = db.collection('specialties');
    const id = data?.id || `spec-${Date.now()}-${Math.random().toString(36).slice(2, 6)}`;
    const existing = await col.findOne({ id });
    const merged = { ...(existing ? stripId(existing) : {}), ...data, id };
    await col.updateOne({ id }, { $set: merged }, { upsert: true });
    return merged;
  },

  async deleteSpecialty(id: string) {
    const db = await getMongoDb();
    if (!db) return null;
    await db.collection('specialties').deleteOne({ id });
    return { id, deleted: true };
  },

  // ================= ARTICLES / CMS =================
  async getAllArticles() {
    const db = await getMongoDb();
    if (!db) return null;
    const docs = await db.collection('articles').find({}).sort({ _id: -1 }).toArray();
    return docs.map(stripId);
  },

  async upsertArticle(data: any) {
    const db = await getMongoDb();
    if (!db) return null;
    const col = db.collection('articles');
    const id = data?.id || `art-${Date.now()}-${Math.random().toString(36).slice(2, 6)}`;
    const existing = await col.findOne({ id });
    const merged = {
      ...(existing ? stripId(existing) : {}),
      ...data,
      id,
      publishedAt: data?.publishedAt || existing?.publishedAt || new Date().toISOString().slice(0, 10)
    };
    await col.updateOne({ id }, { $set: merged }, { upsert: true });
    return merged;
  },

  async deleteArticle(id: string) {
    const db = await getMongoDb();
    if (!db) return null;
    await db.collection('articles').deleteOne({ id });
    return { id, deleted: true };
  },

  // ================= REVIEWS =================
  async getReviews(filters?: { targetType?: string; targetId?: string; approvedOnly?: boolean }) {
    const db = await getMongoDb();
    if (!db) return null;
    const query: Record<string, any> = {};
    if (filters?.targetType) query.targetType = filters.targetType;
    if (filters?.targetId) query.targetId = filters.targetId;
    if (filters?.approvedOnly) query.isApproved = true;
    const docs = await db.collection('reviews').find(query).sort({ _id: -1 }).toArray();
    return docs.map(stripId);
  },

  async createReview(data: any) {
    const db = await getMongoDb();
    if (!db) return null;
    const newRev = {
      ...data,
      id: data?.id || `rev-${Date.now()}-${Math.random().toString(36).slice(2, 6)}`,
      rating: Number(data?.rating || 5),
      isApproved: data?.isApproved !== undefined ? Boolean(data.isApproved) : true,
      createdAt: data?.createdAt || new Date().toISOString()
    };
    await db.collection('reviews').insertOne({ ...newRev });
    return newRev;
  },

  async updateReview(id: string, updates: { isApproved?: boolean; reply?: string }) {
    const db = await getMongoDb();
    if (!db) return null;
    const setFields: Record<string, any> = {};
    if (updates.isApproved !== undefined) setFields.isApproved = Boolean(updates.isApproved);
    if (updates.reply !== undefined) setFields.reply = updates.reply;
    await db.collection('reviews').updateOne({ id }, { $set: setFields });
    const updated = await db.collection('reviews').findOne({ id });
    return updated ? stripId(updated) : null;
  },

  // ================= APPOINTMENTS =================
  async getAppointments(filters?: {
    userId?: string;
    doctorId?: string;
    facilityId?: string;
    bookingCode?: string;
    id?: string;
  }) {
    const db = await getMongoDb();
    if (!db) return null;

    const query: Record<string, any> = {};
    const andClauses: Record<string, any>[] = [];
    if (filters?.id) {
      andClauses.push({ $or: [{ id: filters.id }, { bookingCode: filters.id }] });
    }
    if (filters?.bookingCode) andClauses.push({ bookingCode: filters.bookingCode });
    if (filters?.doctorId) andClauses.push({ doctorId: filters.doctorId });
    if (filters?.facilityId) {
      const facilityDocs = await db
        .collection('doctors')
        .find({ facilityId: filters.facilityId }, { projection: { id: 1 } })
        .toArray();
      const docIds = facilityDocs.map((d: any) => d.id).filter(Boolean);
      if (docIds.length > 0) {
        andClauses.push({
          $or: [{ facilityId: filters.facilityId }, { doctorId: { $in: docIds } }]
        });
      } else {
        andClauses.push({ facilityId: filters.facilityId });
      }
    }
    if (filters?.userId) {
      andClauses.push({
        $or: [{ 'patientProfile.userId': filters.userId }, { userId: filters.userId }]
      });
    }
    if (andClauses.length === 1) {
      Object.assign(query, andClauses[0]);
    } else if (andClauses.length > 1) {
      query.$and = andClauses;
    }

    const docs = await db
      .collection('appointments')
      .find(query)
      .sort({ _id: -1 })
      .limit(500)
      .toArray();

    return docs.map(stripId);
  },

  async createAppointment(data: any) {
    const db = await getMongoDb();
    if (!db) return null;

    const col = db.collection('appointments');
    const bookingDate = String(data?.bookingDate || new Date().toISOString().slice(0, 10));
    const dateFormatted = bookingDate.replace(/-/g, '');

    const sameDayQuery: Record<string, any> = { bookingDate };
    if (data?.doctorId) sameDayQuery.doctorId = data.doctorId;
    else if (data?.facilityId) sameDayQuery.facilityId = data.facilityId;

    const sameDayCount = await col.countDocuments(sameDayQuery);
    const nextQueueNumber = sameDayCount + 1;
    const bookingCode =
      data?.bookingCode || `MB${dateFormatted}-${String(nextQueueNumber).padStart(3, '0')}`;

    const newAppt = {
      ...data,
      id: data?.id || `apt-${Date.now()}-${Math.random().toString(36).slice(2, 6)}`,
      bookingCode,
      queueNumber: Number(data?.queueNumber || nextQueueNumber),
      bookingDate,
      status: data?.status || 'CONFIRMED',
      paymentStatus: data?.paymentStatus || (data?.paymentMethod === 'AT_FACILITY' ? 'UNPAID' : 'PAID'),
      createdAt: data?.createdAt || new Date().toISOString()
    };

    await col.insertOne({ ...newAppt });
    return newAppt;
  },

  async updateAppointment(id: string, updates: Record<string, any>) {
    const db = await getMongoDb();
    if (!db) return null;

    const col = db.collection('appointments');
    const existing = await col.findOne({ $or: [{ id }, { bookingCode: id }] });
    if (!existing) return null;

    const setFields: Record<string, any> = {};
    const allowedKeys = [
      'status',
      'paymentStatus',
      'cancelReason',
      'notes',
      'diagnosis',
      'prescriptionSummary',
      'followUpDate',
      'bookingDate',
      'timeSlot',
      'shift'
    ];
    for (const k of allowedKeys) {
      if (updates[k] !== undefined) setFields[k] = updates[k];
    }
    if (updates.status === 'CANCELLED' && !existing.cancelledAt) {
      setFields.cancelledAt = new Date().toISOString();
    }
    setFields.updatedAt = new Date().toISOString();

    await col.updateOne({ _id: existing._id }, { $set: setFields });
    const updated = await col.findOne({ _id: existing._id });
    return stripId(updated);
  },

  // ================= ONLINE CONSULTATIONS =================
  async getOrCreateConsultationSession(data: {
    doctorId: string;
    patientId: string;
    patientName: string;
    patientEmail?: string;
    type?: string;
    price?: number;
  }) {
    const db = await getMongoDb();
    if (!db) return null;

    const doctorId = String(data.doctorId || '').trim();
    const patientId = String(data.patientId || '').trim();
    const patientName = String(data.patientName || 'Bệnh nhân MediBook').trim();
    if (!doctorId || !patientId) {
      throw new Error('Thiếu thông tin bác sĩ hoặc bệnh nhân');
    }

    const col = db.collection('consultation_sessions');
    const existing = await col.findOne(
      { doctorId, patientId },
      { sort: { createdAt: -1 } }
    );
    if (existing && (existing.status === 'IN_PROGRESS' || existing.status === 'WAITING')) {
      return stripId(existing);
    }

    const session = {
      id: `cons-${Date.now()}-${Math.random().toString(36).slice(2, 6)}`,
      doctorId,
      patientId,
      patientName,
      type: data.type === 'VIDEO' ? 'VIDEO' : 'CHAT',
      status: 'IN_PROGRESS',
      price: Number(data.price ?? 200000),
      createdAt: new Date().toISOString(),
      updatedAt: new Date().toISOString()
    };
    await col.insertOne({ ...session });
    return session;
  },

  async getConsultationSessions(filters: { doctorId?: string; patientId?: string }) {
    const db = await getMongoDb();
    if (!db) return null;

    const query: Record<string, any> = {};
    if (filters.doctorId) query.doctorId = filters.doctorId;
    if (filters.patientId) query.patientId = filters.patientId;

    const sessions = await db
      .collection('consultation_sessions')
      .find(query)
      .sort({ updatedAt: -1, createdAt: -1 })
      .toArray();

    return sessions.map((s: any) => ({
      ...stripId(s),
      messages: []
    }));
  },

  async getConsultationMessages(sessionId: string) {
    const db = await getMongoDb();
    if (!db) return null;
    const msgs = await db
      .collection('consultation_messages')
      .find({ sessionId })
      .sort({ timestamp: 1 })
      .toArray();
    return msgs.map(stripId);
  },

  async sendConsultationMessage(
    sessionId: string,
    data: { sender: string; content: string; attachmentUrl?: string }
  ) {
    const db = await getMongoDb();
    if (!db) return null;
    const cleanSessionId = String(sessionId || '').trim();
    const senderRole = String(data.sender || '').toUpperCase() === 'DOCTOR' ? 'DOCTOR' : 'PATIENT';
    const content = String(data.content || '').trim();
    if (!cleanSessionId || !content) {
      throw new Error('Nội dung tin nhắn không được để trống');
    }

    const now = new Date().toISOString();
    const msg = {
      id: `msg-${Date.now()}-${Math.random().toString(36).slice(2, 6)}`,
      sessionId: cleanSessionId,
      sender: senderRole,
      content,
      attachmentUrl: data.attachmentUrl || undefined,
      isRead: false,
      timestamp: now
    };
    await db.collection('consultation_messages').insertOne({ ...msg });
    await db.collection('consultation_sessions').updateOne(
      { id: cleanSessionId },
      {
        $set: {
          lastMessage: content,
          lastSender: senderRole,
          updatedAt: now,
          status: 'IN_PROGRESS'
        }
      }
    );
    return msg;
  },

  async completeConsultationSession(sessionId: string) {
    const db = await getMongoDb();
    if (!db) return null;
    const now = new Date().toISOString();
    await db.collection('consultation_sessions').updateOne(
      { id: sessionId },
      { $set: { status: 'COMPLETED', endedAt: now, updatedAt: now } }
    );
    return { id: sessionId, status: 'COMPLETED' };
  },

  // ================= SYSTEM SETTINGS, HOME SECTIONS & AUDIT LOGS =================
  async getHomeSections() {
    const db = await getMongoDb();
    if (!db) return null;
    const doc = await db.collection('system_settings').findOne({ settingKey: 'home_sections_config' });
    if (doc && Array.isArray(doc.value)) {
      return { found: true, data: doc.value };
    }
    const seeded = await db.collection('home_sections').find({}).sort({ order: 1 }).toArray();
    if (seeded.length > 0) {
      return { found: true, data: seeded.map(stripId) };
    }
    return { found: false, data: null };
  },

  async saveHomeSections(sections: any[]) {
    const db = await getMongoDb();
    if (!db) return null;
    if (!Array.isArray(sections)) throw new Error('Danh sách cấu hình trang chủ không hợp lệ');
    await db.collection('system_settings').updateOne(
      { settingKey: 'home_sections_config' },
      { $set: { settingKey: 'home_sections_config', value: sections, updatedAt: new Date().toISOString() } },
      { upsert: true }
    );
    return sections;
  },

  async getSystemSettings() {
    const db = await getMongoDb();
    if (!db) return null;
    const doc = await db.collection('system_settings').findOne({ settingKey: 'global_system_settings' });
    if (!doc || !doc.value) return { found: false, data: null };
    return { found: true, data: doc.value };
  },

  async saveSystemSettings(settings: Record<string, any>) {
    const db = await getMongoDb();
    if (!db) return null;
    const existing = await db.collection('system_settings').findOne({ settingKey: 'global_system_settings' });
    const merged = { ...(existing?.value || {}), ...settings };
    await db.collection('system_settings').updateOne(
      { settingKey: 'global_system_settings' },
      { $set: { settingKey: 'global_system_settings', value: merged, updatedAt: new Date().toISOString() } },
      { upsert: true }
    );
    return merged;
  },

  async getAuditLogs() {
    const db = await getMongoDb();
    if (!db) return null;
    const docs = await db.collection('audit_logs').find({}).sort({ timestamp: -1 }).limit(100).toArray();
    return docs.map(stripId);
  },

  async createAuditLog(data: { userEmail?: string; userRole?: string; action: string; module: string; details?: string }) {
    const db = await getMongoDb();
    if (!db) return null;
    const log = {
      id: `log-${Date.now()}-${Math.random().toString(36).slice(2, 6)}`,
      timestamp: new Date().toISOString(),
      userEmail: String(data.userEmail || 'admin@medibook.vn'),
      userRole: String(data.userRole || 'SUPER_ADMIN'),
      action: String(data.action || 'ACTION'),
      module: String(data.module || 'SYSTEM'),
      details: String(data.details || '')
    };
    await db.collection('audit_logs').insertOne({ ...log });
    return log;
  },

  async getSystemStats() {
    const db = await getMongoDb();
    if (!db) return null;
    const [activeDoctors, totalFacilities, totalAppointments, completedAppointments, totalUsers, revAgg] =
      await Promise.all([
        db.collection('doctors').countDocuments({ status: 'ACTIVE' }),
        db.collection('facilities').countDocuments({}),
        db.collection('appointments').countDocuments({}),
        db.collection('appointments').countDocuments({ status: 'COMPLETED' }),
        db.collection('users').countDocuments({}),
        db
          .collection('appointments')
          .aggregate([
            { $match: { paymentStatus: 'PAID' } },
            { $group: { _id: null, total: { $sum: { $toDouble: { $ifNull: ['$totalAmount', 0] } } } } }
          ])
          .toArray()
      ]);

    return {
      ActiveDoctors: activeDoctors,
      TotalFacilities: totalFacilities,
      TotalAppointments: totalAppointments,
      CompletedAppointments: completedAppointments,
      TotalRevenue: Number(revAgg[0]?.total || 0),
      TotalUsers: totalUsers
    };
  }
};
