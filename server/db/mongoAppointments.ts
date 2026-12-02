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

function stripMongoId(doc: any) {
  if (!doc) return doc;
  const { _id, ...rest } = doc;
  return rest;
}

export const MongoAppointmentRepository = {
  async getAppointments(filters?: {
    userId?: string;
    doctorId?: string;
    facilityId?: string;
    bookingCode?: string;
    id?: string;
  }): Promise<any[] | null> {
    const db = await getMongoDb();
    if (!db) return null;

    const query: Record<string, any> = {};
    if (filters?.id) {
      query.$or = [{ id: filters.id }, { bookingCode: filters.id }];
    }
    if (filters?.bookingCode) {
      query.bookingCode = filters.bookingCode;
    }
    if (filters?.doctorId) {
      query.doctorId = filters.doctorId;
    }
    if (filters?.facilityId) {
      query.facilityId = filters.facilityId;
    }
    if (filters?.userId) {
      const userFilter = [
        { 'patientProfile.userId': filters.userId },
        { userId: filters.userId }
      ];
      if (query.$or) {
        query.$and = [{ $or: query.$or }, { $or: userFilter }];
        delete query.$or;
      } else {
        query.$or = userFilter;
      }
    }

    const docs = await db
      .collection('appointments')
      .find(query)
      .sort({ createdAt: -1 })
      .limit(500)
      .toArray();

    return docs.map(stripMongoId);
  },

  async createAppointment(data: any): Promise<any | null> {
    const db = await getMongoDb();
    if (!db) return null;

    const col = db.collection('appointments');
    const bookingDate = String(data?.bookingDate || new Date().toISOString().slice(0, 10));
    const dateFormatted = bookingDate.replace(/-/g, '');

    const sameDayQuery: Record<string, any> = { bookingDate };
    if (data?.doctorId) {
      sameDayQuery.doctorId = data.doctorId;
    } else if (data?.facilityId) {
      sameDayQuery.facilityId = data.facilityId;
    }

    const sameDayCount = await col.countDocuments(sameDayQuery);
    const nextQueueNumber = sameDayCount + 1;
    const bookingCode =
      data?.bookingCode ||
      `MB${dateFormatted}-${String(nextQueueNumber).padStart(3, '0')}`;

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

  async updateAppointment(id: string, updates: Record<string, any>): Promise<any | null> {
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
      if (updates[k] !== undefined) {
        setFields[k] = updates[k];
      }
    }
    if (updates.status === 'CANCELLED' && !existing.cancelledAt) {
      setFields.cancelledAt = new Date().toISOString();
    }
    setFields.updatedAt = new Date().toISOString();

    await col.updateOne({ _id: existing._id }, { $set: setFields });
    const updated = await col.findOne({ _id: existing._id });
    return stripMongoId(updated);
  }
};
