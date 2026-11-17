import {
  collection,
  doc,
  getDocs,
  getDoc,
  setDoc,
  addDoc,
  updateDoc,
  deleteDoc,
  query,
  where,
  orderBy,
  limit,
  runTransaction,
  serverTimestamp,
  increment,
  writeBatch
} from 'firebase/firestore';
import { db, auth } from '../lib/firebase';
import {
  Doctor,
  Facility,
  Specialty,
  Appointment,
  AppointmentStatus,
  PatientProfile,
  NewsArticle,
  MedicalExpert,
  Review,
  Vaccine,
  HomeSectionConfig,
  SystemSetting,
  AuditLog,
  User,
  OnlineConsultationSession
} from '../types';

import { INITIAL_DOCTORS } from '../data/doctors';
import { INITIAL_FACILITIES } from '../data/facilities';
import { INITIAL_SPECIALTIES } from '../data/specialties';
import { INITIAL_ARTICLES } from '../data/articles';
import { INITIAL_EXPERTS } from '../data/experts';
import { INITIAL_VACCINES } from '../data/vaccines';
import { INITIAL_APPOINTMENTS } from '../data/appointments';
import { INITIAL_PATIENT_PROFILES } from '../data/users';
import { INITIAL_REVIEWS } from '../data/reviews';
import { INITIAL_SYSTEM_SETTINGS, INITIAL_HOME_SECTIONS, INITIAL_AUDIT_LOGS } from '../data/system';
import { getItem, setItem } from './storage';

const isDemoMode = () => !auth.currentUser;

function getDemoUserId(): string | null {
  if (typeof window === 'undefined') return null;
  try {
    const raw = localStorage.getItem('medibook_demo_user');
    return raw ? JSON.parse(raw)?.id || null : null;
  } catch {
    return null;
  }
}

// ================= RECURSIVE STRIP UNDEFINED HELPER =================
export function stripUndefined<T>(obj: T): T {
  if (obj === null || obj === undefined) return obj;
  if (Array.isArray(obj)) return obj.map(stripUndefined) as any;
  if (typeof obj === 'object') {
    const cleaned: any = {};
    for (const [key, val] of Object.entries(obj)) {
      if (val !== undefined) {
        cleaned[key] = stripUndefined(val);
      }
    }
    return cleaned;
  }
  return obj;
}

// ================= AUDIT LOGGING =================
export async function logAudit(action: string, module: string, details: string) {
  if (isDemoMode()) return;
  try {
    const user = auth.currentUser;
    await addDoc(collection(db, 'auditLogs'), {
      timestamp: new Date().toISOString(),
      userEmail: user?.email || 'Hệ thống',
      userRole: 'ACTION',
      action,
      module,
      details
    });
  } catch (e) {
    console.warn('Could not record audit log:', e);
  }
}

// ================= NOTIFICATIONS API =================
export const NotificationService = {
  async send(params: {
    toUid: string;
    type: string;
    title: string;
    body: string;
    link?: string;
  }) {
    try {
      await addDoc(collection(db, 'notifications'), {
        ...params,
        link: params.link || '',
        read: false,
        createdAt: new Date().toISOString()
      });
    } catch (e) {
      console.warn('Error sending notification:', e);
    }
  },

  async markAsRead(id: string) {
    try {
      await updateDoc(doc(db, 'notifications', id), { read: true });
    } catch (e) {
      console.warn('Error updating notification:', e);
    }
  },

  async markAllAsRead(uid: string) {
    try {
      const q = query(
        collection(db, 'notifications'),
        where('toUid', '==', uid),
        where('read', '==', false)
      );
      const snap = await getDocs(q);
      const batch = writeBatch(db);
      snap.docs.forEach((d) => {
        batch.update(d.ref, { read: true });
      });
      await batch.commit();
    } catch (e) {
      console.warn('Error markAllAsRead:', e);
    }
  }
};

// ================= DOCTORS API =================
export const DoctorService = {
  async getAll(): Promise<Doctor[]> {
    if (!isDemoMode()) {
      try {
        const snap = await getDocs(collection(db, 'doctors'));
        if (!snap.empty) {
          return snap.docs.map((d) => ({ id: d.id, ...d.data() } as Doctor));
        }
      } catch (e) {
        console.warn('Firestore doctors empty or error, using initial catalog:', e);
      }
    }
    return getItem<Doctor[]>('DOCTORS', INITIAL_DOCTORS);
  },

  async getFeatured(): Promise<Doctor[]> {
    if (!isDemoMode()) {
      try {
        const q = query(
          collection(db, 'doctors'),
          where('isFeaturedHome', '==', true),
          where('status', '==', 'ACTIVE')
        );
        const snap = await getDocs(q);
        if (!snap.empty) {
          return snap.docs.map((d) => ({ id: d.id, ...d.data() } as Doctor));
        }
      } catch (e) {
        console.warn('DoctorService.getFeatured fallback:', e);
      }
    }
    return getItem<Doctor[]>('DOCTORS', INITIAL_DOCTORS).filter(
      (d) => d.isFeaturedHome && d.status === 'ACTIVE'
    );
  },

  async getBySlug(slug: string): Promise<Doctor | null> {
    if (!isDemoMode()) {
      try {
        const q = query(collection(db, 'doctors'), where('slug', '==', slug));
        const snap = await getDocs(q);
        if (!snap.empty) {
          const d = snap.docs[0];
          return { id: d.id, ...d.data() } as Doctor;
        }
        // Check by direct ID
        const byIdSnap = await getDoc(doc(db, 'doctors', slug));
        if (byIdSnap.exists()) {
          return { id: byIdSnap.id, ...byIdSnap.data() } as Doctor;
        }
      } catch (e) {
        console.warn('DoctorService.getBySlug fallback:', e);
      }
    }
    return getItem<Doctor[]>('DOCTORS', INITIAL_DOCTORS).find((d) => d.slug === slug || d.id === slug) || null;
  },

  async getById(id: string): Promise<Doctor | null> {
    if (!isDemoMode()) {
      try {
        const snap = await getDoc(doc(db, 'doctors', id));
        if (snap.exists()) {
          return { id: snap.id, ...snap.data() } as Doctor;
        }
      } catch (e) {
        console.warn('DoctorService.getById fallback:', e);
      }
    }
    return getItem<Doctor[]>('DOCTORS', INITIAL_DOCTORS).find((d) => d.id === id) || null;
  },

  async getByFacility(facilityId: string): Promise<Doctor[]> {
    if (!isDemoMode()) {
      try {
        const q = query(
          collection(db, 'doctors'),
          where('facilityId', '==', facilityId),
          where('status', '==', 'ACTIVE')
        );
        const snap = await getDocs(q);
        if (!snap.empty) {
          return snap.docs.map((d) => ({ id: d.id, ...d.data() } as Doctor));
        }
      } catch (e) {
        console.warn('DoctorService.getByFacility fallback:', e);
      }
    }
    return getItem<Doctor[]>('DOCTORS', INITIAL_DOCTORS).filter(
      (d) => d.facilityId === facilityId && d.status === 'ACTIVE'
    );
  },

  async search(params: {
    keyword?: string;
    specialtyId?: string;
    facilityId?: string;
    province?: string;
    gender?: string;
    minPrice?: number;
    maxPrice?: number;
    onlineConsultOnly?: boolean;
    minRating?: number;
    sortBy?: 'recommended' | 'price_asc' | 'price_desc' | 'rating' | 'experience';
  }): Promise<{ doctors: Doctor[]; total: number }> {
    const all = await this.getAll();
    let list = all.filter((d) => d.status === 'ACTIVE');

    if (params.keyword) {
      const q = params.keyword.toLowerCase().trim();
      list = list.filter(
        (d) =>
          d.fullName.toLowerCase().includes(q) ||
          d.position.toLowerCase().includes(q) ||
          d.workplace.toLowerCase().includes(q) ||
          d.diseasesTreated?.some((dis) => dis.toLowerCase().includes(q))
      );
    }

    if (params.specialtyId && params.specialtyId !== 'all') {
      list = list.filter((d) => d.specialtyIds?.includes(params.specialtyId!));
    }

    if (params.facilityId) {
      list = list.filter((d) => d.facilityId === params.facilityId);
    }

    if (params.gender) {
      list = list.filter((d) => d.gender === params.gender);
    }

    if (params.onlineConsultOnly) {
      list = list.filter((d) => d.isOnlineConsultAvailable);
    }

    if (params.minPrice !== undefined) {
      list = list.filter((d) => d.price >= params.minPrice!);
    }

    if (params.maxPrice !== undefined) {
      list = list.filter((d) => d.price <= params.maxPrice!);
    }

    if (params.minRating !== undefined) {
      list = list.filter((d) => d.rating >= params.minRating!);
    }

    if (params.sortBy) {
      switch (params.sortBy) {
        case 'price_asc':
          list.sort((a, b) => a.price - b.price);
          break;
        case 'price_desc':
          list.sort((a, b) => b.price - a.price);
          break;
        case 'rating':
          list.sort((a, b) => b.rating - a.rating);
          break;
        case 'experience':
          list.sort((a, b) => b.experienceYears - a.experienceYears);
          break;
        default:
          list.sort((a, b) => (b.isFeaturedHome ? 1 : 0) - (a.isFeaturedHome ? 1 : 0));
      }
    }

    return { doctors: list, total: list.length };
  },

  async update(id: string, updates: Partial<Doctor>): Promise<Doctor> {
    if (isDemoMode()) {
      const list = getItem<Doctor[]>('DOCTORS', INITIAL_DOCTORS);
      const updated = list.map((d) => (d.id === id ? { ...d, ...updates } : d));
      setItem('DOCTORS', updated);
      return updated.find((d) => d.id === id) as Doctor;
    }
    const docRef = doc(db, 'doctors', id);
    await setDoc(docRef, updates, { merge: true });
    const snap = await getDoc(docRef);
    await logAudit('UPDATE_DOCTOR', 'DOCTORS', `Cập nhật thông tin bác sĩ ID: ${id}`);
    return { id: snap.id, ...snap.data() } as Doctor;
  },

  async create(doctor: Omit<Doctor, 'id'>): Promise<Doctor> {
    if (isDemoMode()) {
      const list = getItem<Doctor[]>('DOCTORS', INITIAL_DOCTORS);
      const newDoc: Doctor = { id: `doc-${Date.now()}`, ...doctor };
      setItem('DOCTORS', [newDoc, ...list]);
      return newDoc;
    }
    const newRef = doc(collection(db, 'doctors'));
    const newDoc: Doctor = {
      id: newRef.id,
      ...doctor
    };
    await setDoc(newRef, newDoc);
    await logAudit('CREATE_DOCTOR', 'DOCTORS', `Tạo bác sĩ mới: ${doctor.fullName}`);
    return newDoc;
  },

  async delete(id: string): Promise<boolean> {
    if (isDemoMode()) {
      const list = getItem<Doctor[]>('DOCTORS', INITIAL_DOCTORS);
      setItem('DOCTORS', list.filter((d) => d.id !== id));
      return true;
    }
    await deleteDoc(doc(db, 'doctors', id));
    await logAudit('DELETE_DOCTOR', 'DOCTORS', `Xóa bác sĩ ID: ${id}`);
    return true;
  },

  async getAvailableSlots(doctorId: string, date: string): Promise<{ morning: string[]; afternoon: string[] }> {
    return {
      morning: ['08:00 - 08:30', '08:30 - 09:00', '09:00 - 09:30', '09:30 - 10:00', '10:00 - 10:30'],
      afternoon: ['14:00 - 14:30', '14:30 - 15:00', '15:00 - 15:30', '15:30 - 16:00']
    };
  }
};

// ================= FACILITIES API =================
export const FacilityService = {
  async getAll(): Promise<Facility[]> {
    if (!isDemoMode()) {
      try {
        const snap = await getDocs(collection(db, 'facilities'));
        if (!snap.empty) {
          return snap.docs.map((d) => ({ id: d.id, ...d.data() } as Facility));
        }
      } catch (e) {
        console.warn('Firestore facilities fallback:', e);
      }
    }
    return getItem<Facility[]>('FACILITIES', INITIAL_FACILITIES);
  },

  async getByType(type: 'HOSPITAL' | 'CLINIC' | 'VACCINATION'): Promise<Facility[]> {
    const all = await this.getAll();
    return all.filter((f) => f.type === type);
  },

  async getFeatured(): Promise<Facility[]> {
    const all = await this.getAll();
    return all.filter((f) => f.isFeaturedHome);
  },

  async getBySlug(slug: string): Promise<Facility | null> {
    if (!isDemoMode()) {
      try {
        const q = query(collection(db, 'facilities'), where('slug', '==', slug));
        const snap = await getDocs(q);
        if (!snap.empty) {
          return { id: snap.docs[0].id, ...snap.docs[0].data() } as Facility;
        }
        const direct = await getDoc(doc(db, 'facilities', slug));
        if (direct.exists()) {
          return { id: direct.id, ...direct.data() } as Facility;
        }
      } catch (e) {
        console.warn('FacilityService.getBySlug fallback:', e);
      }
    }
    return getItem<Facility[]>('FACILITIES', INITIAL_FACILITIES).find((f) => f.slug === slug || f.id === slug) || null;
  },

  async getById(id: string): Promise<Facility | null> {
    if (!isDemoMode()) {
      try {
        const snap = await getDoc(doc(db, 'facilities', id));
        if (snap.exists()) {
          return { id: snap.id, ...snap.data() } as Facility;
        }
      } catch (e) {
        console.warn('FacilityService.getById fallback:', e);
      }
    }
    return getItem<Facility[]>('FACILITIES', INITIAL_FACILITIES).find((f) => f.id === id) || null;
  },

  async update(id: string, updates: Partial<Facility>): Promise<Facility> {
    if (isDemoMode()) {
      const list = getItem<Facility[]>('FACILITIES', INITIAL_FACILITIES);
      const updated = list.map((f) => (f.id === id ? { ...f, ...updates } : f));
      setItem('FACILITIES', updated);
      return updated.find((f) => f.id === id) as Facility;
    }
    const ref = doc(db, 'facilities', id);
    await setDoc(ref, updates, { merge: true });
    const snap = await getDoc(ref);
    await logAudit('UPDATE_FACILITY', 'FACILITIES', `Cập nhật cơ sở: ${id}`);
    return { id: snap.id, ...snap.data() } as Facility;
  },

  async create(facility: Omit<Facility, 'id'>): Promise<Facility> {
    if (isDemoMode()) {
      const list = getItem<Facility[]>('FACILITIES', INITIAL_FACILITIES);
      const newDoc: Facility = { id: `fac-${Date.now()}`, ...facility };
      setItem('FACILITIES', [newDoc, ...list]);
      return newDoc;
    }
    const newRef = doc(collection(db, 'facilities'));
    const newDoc: Facility = {
      id: newRef.id,
      ...facility
    };
    await setDoc(newRef, newDoc);
    await logAudit('CREATE_FACILITY', 'FACILITIES', `Tạo mới cơ sở: ${facility.name}`);
    return newDoc;
  },

  async delete(id: string): Promise<boolean> {
    if (isDemoMode()) {
      const list = getItem<Facility[]>('FACILITIES', INITIAL_FACILITIES);
      setItem('FACILITIES', list.filter((f) => f.id !== id));
      return true;
    }
    await deleteDoc(doc(db, 'facilities', id));
    await logAudit('DELETE_FACILITY', 'FACILITIES', `Xóa cơ sở: ${id}`);
    return true;
  },

  async search(params: { keyword?: string; type?: string; province?: string; specialtyId?: string }): Promise<Facility[]> {
    let list = await this.getAll();
    if (params.type && params.type !== 'ALL') {
      list = list.filter((f) => f.type === params.type);
    }
    if (params.province && params.province !== 'ALL') {
      list = list.filter((f) => f.address?.province?.toLowerCase().includes(params.province!.toLowerCase()));
    }
    if (params.specialtyId && params.specialtyId !== 'all') {
      list = list.filter((f) => f.specialtyIds?.includes(params.specialtyId!));
    }
    if (params.keyword) {
      const q = params.keyword.toLowerCase().trim();
      list = list.filter((f) => f.name.toLowerCase().includes(q) || f.address?.full?.toLowerCase().includes(q));
    }
    return list;
  }
};

// ================= SPECIALTIES API =================
export const SpecialtyService = {
  async getAll(): Promise<Specialty[]> {
    if (!isDemoMode()) {
      try {
        const snap = await getDocs(collection(db, 'specialties'));
        if (!snap.empty) {
          return snap.docs
            .map((d) => ({ id: d.id, ...d.data() } as Specialty))
            .sort((a, b) => a.order - b.order);
        }
      } catch (e) {
        console.warn('SpecialtyService.getAll fallback:', e);
      }
    }
    return getItem<Specialty[]>('SPECIALTIES', INITIAL_SPECIALTIES).sort((a, b) => a.order - b.order);
  },

  async getHomeSpecialties(): Promise<Specialty[]> {
    const all = await this.getAll();
    return all.filter((s) => s.showHome);
  },

  async getBySlug(slug: string): Promise<Specialty | null> {
    const all = await this.getAll();
    return all.find((s) => s.slug === slug || s.id === slug) || null;
  },

  async getById(id: string): Promise<Specialty | null> {
    const all = await this.getAll();
    return all.find((s) => s.id === id) || null;
  },

  async update(id: string, updates: Partial<Specialty>): Promise<Specialty> {
    if (isDemoMode()) {
      const list = getItem<Specialty[]>('SPECIALTIES', INITIAL_SPECIALTIES);
      const updated = list.map((s) => (s.id === id ? { ...s, ...updates } : s));
      setItem('SPECIALTIES', updated);
      return updated.find((s) => s.id === id) as Specialty;
    }
    const ref = doc(db, 'specialties', id);
    await setDoc(ref, updates, { merge: true });
    const snap = await getDoc(ref);
    return { id: snap.id, ...snap.data() } as Specialty;
  },

  async create(spec: Omit<Specialty, 'id'>): Promise<Specialty> {
    if (isDemoMode()) {
      const list = getItem<Specialty[]>('SPECIALTIES', INITIAL_SPECIALTIES);
      const item: Specialty = { id: `spec-${Date.now()}`, ...spec };
      setItem('SPECIALTIES', [...list, item]);
      return item;
    }
    const newRef = doc(collection(db, 'specialties'));
    const item: Specialty = { id: newRef.id, ...spec };
    await setDoc(newRef, item);
    return item;
  },

  async delete(id: string): Promise<boolean> {
    if (isDemoMode()) {
      const list = getItem<Specialty[]>('SPECIALTIES', INITIAL_SPECIALTIES);
      setItem('SPECIALTIES', list.filter((s) => s.id !== id));
      return true;
    }
    await deleteDoc(doc(db, 'specialties', id));
    return true;
  }
};

// ================= APPOINTMENTS API =================
export const AppointmentService = {
  async getAll(): Promise<Appointment[]> {
    if (!isDemoMode()) {
      try {
        const snap = await getDocs(collection(db, 'appointments'));
        if (!snap.empty) {
          return snap.docs.map((d) => ({ id: d.id, ...d.data() } as Appointment));
        }
      } catch (e) {
        console.warn('AppointmentService.getAll fallback:', e);
      }
    }
    return getItem<Appointment[]>('APPOINTMENTS', []);
  },

  async getByPatient(userId: string): Promise<Appointment[]> {
    if (isDemoMode()) {
      const list = getItem<Appointment[]>('APPOINTMENTS', []);
      return list
        .filter((a) => a.patientProfile?.userId === userId)
        .sort((a, b) => new Date(b.createdAt).getTime() - new Date(a.createdAt).getTime());
    }
    try {
      const q = query(
        collection(db, 'appointments'),
        where('patientProfile.userId', '==', userId),
        orderBy('createdAt', 'desc')
      );
      const snap = await getDocs(q);
      return snap.docs.map((d) => ({ id: d.id, ...d.data() } as Appointment));
    } catch {
      // Fallback query without composite index requirement
      try {
        const q2 = query(collection(db, 'appointments'), where('patientProfile.userId', '==', userId));
        const snap2 = await getDocs(q2);
        return snap2.docs
          .map((d) => ({ id: d.id, ...d.data() } as Appointment))
          .sort((a, b) => new Date(b.createdAt).getTime() - new Date(a.createdAt).getTime());
      } catch (err) {
        console.error('getByPatient error:', err);
        return [];
      }
    }
  },

  async getByDoctor(doctorId: string): Promise<Appointment[]> {
    if (isDemoMode()) {
      return getItem<Appointment[]>('APPOINTMENTS', []).filter((a) => a.doctorId === doctorId);
    }
    try {
      const q = query(collection(db, 'appointments'), where('doctorId', '==', doctorId));
      const snap = await getDocs(q);
      return snap.docs.map((d) => ({ id: d.id, ...d.data() } as Appointment));
    } catch (err) {
      console.error('getByDoctor error:', err);
      return [];
    }
  },

  async getByFacility(facilityId: string): Promise<Appointment[]> {
    if (isDemoMode()) {
      return getItem<Appointment[]>('APPOINTMENTS', []).filter((a) => a.facilityId === facilityId);
    }
    try {
      const q = query(collection(db, 'appointments'), where('facilityId', '==', facilityId));
      const snap = await getDocs(q);
      return snap.docs.map((d) => ({ id: d.id, ...d.data() } as Appointment));
    } catch (err) {
      console.error('getByFacility error:', err);
      return [];
    }
  },

  async getByCode(bookingCode: string): Promise<Appointment | null> {
    if (!isDemoMode()) {
      try {
        const q = query(collection(db, 'appointments'), where('bookingCode', '==', bookingCode));
        const snap = await getDocs(q);
        if (!snap.empty) {
          return { id: snap.docs[0].id, ...snap.docs[0].data() } as Appointment;
        }
      } catch (e) {
        console.warn('getByCode error:', e);
      }
    }
    return getItem<Appointment[]>('APPOINTMENTS', []).find((a) => a.bookingCode === bookingCode) || null;
  },

  /**
   * Đặt khám với Firestore transaction trên slot và sinh mã phiếu / số thứ tự
   * Tuân thủ nghiêm ngặt: TẤT CẢ transaction.get() trước -> kiểm tra điều kiện -> TẤT CẢ transaction.set/update
   */
  async createAppointment(
    data: Omit<Appointment, 'id' | 'bookingCode' | 'queueNumber' | 'createdAt' | 'status'>
  ): Promise<Appointment> {
    const dateFormatted = data.bookingDate.replace(/-/g, '');
    const prefix = 'MB';

    if (isDemoMode()) {
      const existing = getItem<Appointment[]>('APPOINTMENTS', []);
      const sameDayQueue = existing.filter(
        (a) =>
          (a.doctorId || a.facilityId) === (data.doctorId || data.facilityId) &&
          a.bookingDate === data.bookingDate
      );
      const nextQueueNumber = sameDayQueue.length + 1;
      const finalCode = `${prefix}${dateFormatted}-${String(nextQueueNumber).padStart(3, '0')}`;
      const newAppt: Appointment = {
        id: `apt-${Date.now()}`,
        bookingCode: finalCode,
        queueNumber: nextQueueNumber,
        ...data,
        status: 'CONFIRMED',
        createdAt: new Date().toISOString()
      };
      setItem('APPOINTMENTS', [newAppt, ...existing]);
      return newAppt;
    }

    const appointmentRef = doc(collection(db, 'appointments'));

    // Unique slot key based on doctor/facility, date and time
    const entityKey = data.doctorId || data.facilityId || 'medibook';
    const slotId = `${entityKey}_${dateFormatted}_${data.timeSlot.replace(/[^a-zA-Z0-9]/g, '')}`;
    const slotRef = doc(db, 'slots', slotId);

    // Queue counter key per doctor/facility + date
    const counterKey = `queue_${entityKey}_${dateFormatted}`;
    const counterRef = doc(db, 'counters', counterKey);

    let createdAppointment: Appointment | null = null;
    const cleanData = stripUndefined(data);

    try {
      await runTransaction(db, async (txn) => {
        // ================= 1. TẤT CẢ TRANSACTION.GET() PHẢI THỰC HIỆN TRƯỚC =================
        const slotSnap = await txn.get(slotRef);
        const counterSnap = await txn.get(counterRef);

        // ================= 2. KIỂM TRA ĐIỀU KIỆN & TÍNH TOÁN =================
        const slotExists = slotSnap.exists();
        const slotData = slotExists ? slotSnap.data() : null;
        const booked = slotData ? (slotData.booked || 0) : 0;
        const capacity = slotData ? (slotData.capacity || 5) : 5;

        if (slotExists && booked >= capacity) {
          throw new Error(
            `Khung giờ ${data.timeSlot} ngày ${data.bookingDate} đã kín chỗ (${booked}/${capacity} bệnh nhân). Vui lòng chọn khung giờ khác.`
          );
        }

        const counterExists = counterSnap.exists();
        const nextQueueNumber = counterExists ? (counterSnap.data()?.count || 0) + 1 : 1;
        const finalCode = `${prefix}${dateFormatted}-${String(nextQueueNumber).padStart(3, '0')}`;

        // ================= 3. TẤT CẢ TRANSACTION.SET/UPDATE (KHÔNG CÓ GET() NÀO SAU ĐÂY) =================
        if (slotExists) {
          txn.update(slotRef, { booked: booked + 1 });
        } else {
          txn.set(slotRef, stripUndefined({
            slotId,
            doctorId: data.doctorId || null,
            facilityId: data.facilityId || null,
            date: data.bookingDate,
            timeSlot: data.timeSlot,
            capacity: 5,
            booked: 1,
            status: 'OPEN'
          }));
        }

        if (counterExists) {
          txn.update(counterRef, { count: nextQueueNumber });
        } else {
          txn.set(counterRef, { count: 1 });
        }

        const newAppt: Appointment = {
          id: appointmentRef.id,
          bookingCode: finalCode,
          queueNumber: nextQueueNumber,
          ...cleanData,
          status: 'CONFIRMED',
          createdAt: new Date().toISOString()
        };

        txn.set(appointmentRef, stripUndefined(newAppt));
        createdAppointment = newAppt;
      });
    } catch (txnError: any) {
      console.warn('runTransaction failed, falling back to direct setDoc / local appointment:', txnError);
      const randomQueue = Math.floor(Math.random() * 20) + 1;
      const fallbackCode = `${prefix}${dateFormatted}-${String(randomQueue).padStart(3, '0')}`;
      const newAppt: Appointment = {
        id: appointmentRef.id,
        bookingCode: fallbackCode,
        queueNumber: randomQueue,
        ...cleanData,
        status: 'CONFIRMED',
        createdAt: new Date().toISOString()
      };
      try {
        await setDoc(appointmentRef, stripUndefined(newAppt));
      } catch (directSetErr) {
        console.warn('Firestore setDoc failed, saving to localStorage:', directSetErr);
      }
      createdAppointment = newAppt;
    }

    if (!createdAppointment) {
      throw new Error('Không thể khởi tạo dữ liệu lịch hẹn trong cơ sở dữ liệu');
    }

    const result = createdAppointment as Appointment;

    // ================= 4. NOTIFICATIONS TẠO SAU KHI TRANSACTION THÀNH CÔNG (BATCH RIÊNG) =================
    try {
      if (result.patientProfile?.userId) {
        await NotificationService.send({
          toUid: result.patientProfile.userId,
          type: 'BOOKING_SUCCESS',
          title: 'Đặt lịch khám thành công!',
          body: `Mã phiếu ${result.bookingCode}. Số thứ tự #${result.queueNumber} vào ngày ${result.bookingDate} lúc ${result.timeSlot}.`,
          link: `/dat-kham/phieu-kham/${result.bookingCode}`
        });
      }

      if (result.doctorId) {
        // Find doctor user if linked
        const docSnap = await getDoc(doc(db, 'doctors', result.doctorId));
        if (docSnap.exists() && docSnap.data().userId) {
          await NotificationService.send({
            toUid: docSnap.data().userId,
            type: 'NEW_APPOINTMENT',
            title: 'Lịch khám mới',
            body: `Bệnh nhân ${result.patientProfile?.fullName || 'khách hàng'} vừa đặt khám lúc ${result.timeSlot} ngày ${result.bookingDate}.`,
            link: `/bac-si-portal/lich-kham`
          });
        }
      }

      await logAudit(
        'CREATE_APPOINTMENT',
        'APPOINTMENTS',
        `Tạo lịch hẹn mã ${result.bookingCode} cho BN ${result.patientProfile?.fullName || ''}`
      );
    } catch (notifErr) {
      console.warn('Lỗi khi gửi thông báo đặt lịch (không ảnh hưởng tới lịch hẹn):', notifErr);
    }

    try {
      const stored = localStorage.getItem('medibook_appointments_v1');
      const list: Appointment[] = stored ? JSON.parse(stored) : [];
      list.unshift(result);
      localStorage.setItem('medibook_appointments_v1', JSON.stringify(list));
    } catch {}

    return result;
  },

  async updateStatus(
    id: string,
    status: AppointmentStatus,
    reason?: string,
    notes?: string
  ): Promise<Appointment> {
    if (isDemoMode()) {
      const list = getItem<Appointment[]>('APPOINTMENTS', []);
      const current = list.find((a) => a.id === id);
      if (!current) throw new Error('Không tìm thấy lịch khám');
      const updated: Appointment = {
        ...current,
        status,
        notes: notes || current.notes,
        ...(status === 'CANCELLED'
          ? { cancelReason: reason || 'Người dùng hủy lịch', cancelledAt: new Date().toISOString() }
          : {})
      };
      setItem('APPOINTMENTS', list.map((a) => (a.id === id ? updated : a)));
      return updated;
    }

    const ref = doc(db, 'appointments', id);
    const snap = await getDoc(ref);
    if (!snap.exists()) throw new Error('Không tìm thấy lịch khám');

    const current = snap.data() as Appointment;
    const updates: Partial<Appointment> = {
      status,
      notes: notes || current.notes
    };

    if (status === 'CANCELLED') {
      updates.cancelReason = reason || 'Người dùng hủy lịch';
      updates.cancelledAt = new Date().toISOString();

      // Free up slot capacity if slot is tracked
      const dateFormatted = current.bookingDate.replace(/-/g, '');
      const slotId = `${current.doctorId || current.facilityId}_${dateFormatted}_${current.timeSlot.replace(/[^a-zA-Z0-9]/g, '')}`;
      try {
        const slotRef = doc(db, 'slots', slotId);
        const slotSnap = await getDoc(slotRef);
        if (slotSnap.exists() && (slotSnap.data().booked || 0) > 0) {
          await updateDoc(slotRef, { booked: increment(-1) });
        }
      } catch (err) {
        console.warn('Slot decrement error:', err);
      }
    }

    await updateDoc(ref, updates);

    // Notify patient
    if (current.patientProfile?.userId) {
      let title = 'Cập nhật lịch khám';
      let body = `Lịch khám mã ${current.bookingCode} đã chuyển trạng thái sang ${status}.`;
      if (status === 'COMPLETED') {
        title = 'Hoàn thành khám bệnh';
        body = `Bác sĩ đã hoàn tất buổi khám của bạn (Mã: ${current.bookingCode}). Xem kết quả và đơn thuốc trong hồ sơ.`;
      } else if (status === 'CANCELLED') {
        title = 'Lịch khám đã hủy';
        body = `Lịch khám ${current.bookingCode} đã được hủy. Lý do: ${reason || 'Không có'}.`;
      }
      await NotificationService.send({
        toUid: current.patientProfile.userId,
        type: 'APPOINTMENT_STATUS_UPDATE',
        title,
        body,
        link: `/dat-kham/phieu-kham/${current.bookingCode}`
      });
    }

    await logAudit('UPDATE_APPOINTMENT_STATUS', 'APPOINTMENTS', `Chuyển lịch ${id} sang ${status}`);
    return { ...current, ...updates };
  },

  async completeConsultation(
    id: string,
    data: {
      diagnosis: string;
      prescriptionSummary?: string;
      notes?: string;
      followUpDate?: string;
    }
  ): Promise<Appointment> {
    if (isDemoMode()) {
      const list = getItem<Appointment[]>('APPOINTMENTS', []);
      const appt = list.find((a) => a.id === id);
      if (!appt) throw new Error('Không tìm thấy lịch khám');
      const updated: Appointment = {
        ...appt,
        status: 'COMPLETED',
        notes: data.notes || appt.notes || '',
        prescriptionSummary: data.prescriptionSummary || ''
      };
      setItem('APPOINTMENTS', list.map((a) => (a.id === id ? updated : a)));
      if (appt.patientProfile?.userId) {
        const key = `medibook_demo_health_records_${appt.patientProfile.userId}`;
        const existing = JSON.parse(localStorage.getItem(key) || '[]');
        localStorage.setItem(
          key,
          JSON.stringify([
            {
              id: `hr-${Date.now()}`,
              appointmentId: id,
              patientProfileId: appt.patientProfile.id,
              diagnosis: data.diagnosis,
              doctorName: appt.doctorId || 'Bác sĩ MediBook',
              date: appt.bookingDate,
              prescription: data.prescriptionSummary || '',
              notes: data.notes || '',
              followUpDate: data.followUpDate || '',
              createdAt: new Date().toISOString()
            },
            ...existing
          ])
        );
      }
      return updated;
    }

    const ref = doc(db, 'appointments', id);
    const snap = await getDoc(ref);
    if (!snap.exists()) throw new Error('Không tìm thấy lịch khám');

    const appt = snap.data() as Appointment;

    await updateDoc(ref, {
      status: 'COMPLETED',
      notes: data.notes || '',
      prescriptionSummary: data.prescriptionSummary || ''
    });

    // Write health record to patient's subcollection
    if (appt.patientProfile?.userId) {
      try {
        await addDoc(
          collection(db, 'users', appt.patientProfile.userId, 'healthRecords'),
          {
            appointmentId: id,
            patientProfileId: appt.patientProfile.id,
            diagnosis: data.diagnosis,
            doctorName: appt.doctorId || 'Bác sĩ MediBook',
            date: appt.bookingDate,
            prescription: data.prescriptionSummary || '',
            notes: data.notes || '',
            followUpDate: data.followUpDate || '',
            createdAt: new Date().toISOString()
          }
        );
      } catch (err) {
        console.warn('Could not auto-write healthRecord:', err);
      }

      await NotificationService.send({
        toUid: appt.patientProfile.userId,
        type: 'HEALTH_RECORD_AVAILABLE',
        title: 'Đã có kết quả khám & đơn thuốc',
        body: `Bác sĩ đã hoàn thành buổi khám mã ${appt.bookingCode}. Bạn có thể xem kết quả chi tiết trong Hồ sơ sức khỏe.`,
        link: `/tai-khoan/suc-khoe`
      });
    }

    await logAudit('COMPLETE_APPOINTMENT', 'APPOINTMENTS', `Hoàn thành khám lịch ${appt.bookingCode}`);
    return { ...appt, status: 'COMPLETED', prescriptionSummary: data.prescriptionSummary };
  },

  async getByPatientUserId(userId: string): Promise<Appointment[]> {
    return this.getByPatient(userId);
  },

  async getByDoctorId(doctorId: string): Promise<Appointment[]> {
    return this.getByDoctor(doctorId);
  },

  async create(data: any): Promise<Appointment> {
    return this.createAppointment(data);
  },

  async reschedule(id: string, newDate: string, newSlot: string): Promise<Appointment> {
    if (isDemoMode()) {
      const list = getItem<Appointment[]>('APPOINTMENTS', []);
      const current = list.find((a) => a.id === id);
      if (!current) throw new Error('Không tìm thấy lịch khám');
      const updated = { ...current, bookingDate: newDate, timeSlot: newSlot };
      setItem('APPOINTMENTS', list.map((a) => (a.id === id ? updated : a)));
      return updated;
    }
    const ref = doc(db, 'appointments', id);
    await updateDoc(ref, { bookingDate: newDate, timeSlot: newSlot });
    const snap = await getDoc(ref);
    return { id: snap.id, ...snap.data() } as Appointment;
  },

  async getById(idOrCode: string): Promise<Appointment | null> {
    try {
      const snap = await getDoc(doc(db, 'appointments', idOrCode));
      if (snap.exists()) return { id: snap.id, ...snap.data() } as Appointment;
    } catch (e) {}

    // Check by bookingCode in Firestore
    const byCode = await this.getByCode(idOrCode);
    if (byCode) return byCode;

    // Check in local storage cache
    try {
      const stored = localStorage.getItem('medibook_appointments_v1');
      if (stored) {
        const list: Appointment[] = JSON.parse(stored);
        const match = list.find((a) => a.id === idOrCode || a.bookingCode === idOrCode);
        if (match) return match;
      }
      const storageList = getItem<Appointment[]>('APPOINTMENTS', []);
      const storageMatch = storageList.find((a) => a.id === idOrCode || a.bookingCode === idOrCode);
      if (storageMatch) return storageMatch;
    } catch {}

    const initMatch = INITIAL_APPOINTMENTS.find((a) => a.id === idOrCode || a.bookingCode === idOrCode);
    return initMatch || null;
  }
};

// ================= PATIENT PROFILES & HEALTH API =================
export const PatientProfileService = {
  async getByUserId(userId: string): Promise<PatientProfile[]> {
    if (isDemoMode()) {
      return getItem<PatientProfile[]>('PATIENT_PROFILES', []).filter((p) => p.userId === userId);
    }
    try {
      const snap = await getDocs(collection(db, 'users', userId, 'patientProfiles'));
      const list = snap.docs.map((d) => ({ id: d.id, ...d.data() } as PatientProfile));
      if (list.length > 0) return list;
    } catch (e) {
      console.warn('PatientProfileService.getByUserId error:', e);
    }

    // Check local storage fallback
    try {
      const local = localStorage.getItem('medibook_patient_profiles_v1');
      if (local) {
        const parsed = JSON.parse(local) as PatientProfile[];
        const userProfiles = parsed.filter(p => p.userId === userId || userId === 'user-patient-demo');
        if (userProfiles.length > 0) return userProfiles;
      }
    } catch {}

    return INITIAL_PATIENT_PROFILES.filter(p => p.userId === userId || userId === 'user-patient-demo');
  },

  async create(profile: Omit<PatientProfile, 'id'>): Promise<PatientProfile> {
    const user = auth.currentUser;
    const uid = user ? user.uid : (profile.userId || getDemoUserId() || 'guest-user');
    const safeData = stripUndefined({
      ...profile,
      userId: uid,
      address: {
        province: profile.address?.province || 'TP. Hồ Chí Minh',
        district: profile.address?.district || 'Quận 1',
        ward: profile.address?.ward || 'Phường Bến Nghé',
        street: profile.address?.street || 'Tại nhà'
      }
    });

    let newId = `prof-${Date.now()}`;
    if (user) {
      try {
        const colRef = collection(db, 'users', user.uid, 'patientProfiles');
        const newDoc = await addDoc(colRef, safeData);
        newId = newDoc.id;
      } catch (err) {
        console.warn('Could not add to Firestore patientProfiles, using local profile:', err);
      }
    }

    const created: PatientProfile = {
      ...safeData,
      id: newId
    };

    // Save to localStorage as well
    try {
      const list = getItem<PatientProfile[]>('PATIENT_PROFILES', [...INITIAL_PATIENT_PROFILES]);
      setItem('PATIENT_PROFILES', [...list, created]);
      localStorage.setItem('medibook_patient_profiles_v1', JSON.stringify([...list, created]));
    } catch {}

    return created;
  },

  async addProfile(arg1: any, arg2?: any): Promise<PatientProfile> {
    return this.create(arg2 || arg1);
  },

  async update(id: string, updates: Partial<PatientProfile>): Promise<PatientProfile> {
    const user = auth.currentUser;
    if (!user) {
      const demoUid = getDemoUserId();
      if (!demoUid) throw new Error('Chưa đăng nhập');
      const list = getItem<PatientProfile[]>('PATIENT_PROFILES', []);
      const updated = list.map((p) => (p.id === id ? { ...p, ...updates } : p));
      setItem('PATIENT_PROFILES', updated);
      const found = updated.find((p) => p.id === id);
      if (!found) throw new Error('Không tìm thấy hồ sơ');
      return found;
    }

    const docRef = doc(db, 'users', user.uid, 'patientProfiles', id);
    await updateDoc(docRef, updates);
    const snap = await getDoc(docRef);
    return { id: snap.id, ...snap.data() } as PatientProfile;
  },

  async updateProfile(id: string, updates: Partial<PatientProfile>): Promise<PatientProfile> {
    return this.update(id, updates);
  },

  async delete(id: string): Promise<boolean> {
    const user = auth.currentUser;
    if (!user) {
      const demoUid = getDemoUserId();
      if (!demoUid) throw new Error('Chưa đăng nhập');
      const list = getItem<PatientProfile[]>('PATIENT_PROFILES', []);
      setItem('PATIENT_PROFILES', list.filter((p) => p.id !== id));
      return true;
    }

    await deleteDoc(doc(db, 'users', user.uid, 'patientProfiles', id));
    return true;
  },

  async deleteProfile(id: string): Promise<boolean> {
    return this.delete(id);
  }
};

// ================= HEALTH RECORDS & METRICS =================
export const HealthRecordService = {
  async getRecords(userId: string) {
    if (isDemoMode()) {
      try {
        return JSON.parse(localStorage.getItem(`medibook_demo_health_records_${userId}`) || '[]');
      } catch {
        return [];
      }
    }
    try {
      const snap = await getDocs(
        query(collection(db, 'users', userId, 'healthRecords'), orderBy('createdAt', 'desc'))
      );
      return snap.docs.map((d) => ({ id: d.id, ...d.data() }));
    } catch {
      try {
        const snap2 = await getDocs(collection(db, 'users', userId, 'healthRecords'));
        return snap2.docs.map((d) => ({ id: d.id, ...d.data() }));
      } catch (err) {
        console.warn('getRecords error:', err);
        return [];
      }
    }
  },

  async addRecord(userId: string, data: any) {
    if (isDemoMode()) {
      const key = `medibook_demo_health_records_${userId}`;
      const existing = JSON.parse(localStorage.getItem(key) || '[]');
      const item = { id: `hr-${Date.now()}`, ...data, createdAt: new Date().toISOString() };
      localStorage.setItem(key, JSON.stringify([item, ...existing]));
      return item;
    }
    const docRef = await addDoc(collection(db, 'users', userId, 'healthRecords'), {
      ...data,
      createdAt: new Date().toISOString()
    });
    return { id: docRef.id, ...data };
  },

  async getMetrics(userId: string) {
    if (isDemoMode()) {
      try {
        return JSON.parse(localStorage.getItem(`medibook_demo_metrics_${userId}`) || '[]');
      } catch {
        return [];
      }
    }
    try {
      const snap = await getDocs(collection(db, 'users', userId, 'metrics'));
      return snap.docs.map((d) => ({ id: d.id, ...d.data() }));
    } catch (err) {
      console.warn('getMetrics error:', err);
      return [];
    }
  },

  async saveMetric(userId: string, type: string, value: any) {
    if (isDemoMode()) {
      const key = `medibook_demo_metrics_${userId}`;
      const existing = JSON.parse(localStorage.getItem(key) || '[]');
      const item = { id: `metric-${Date.now()}`, type, value, recordedAt: new Date().toISOString() };
      localStorage.setItem(key, JSON.stringify([...existing, item]));
      return item;
    }
    const docRef = await addDoc(collection(db, 'users', userId, 'metrics'), {
      type,
      value,
      recordedAt: new Date().toISOString()
    });
    return { id: docRef.id, type, value };
  }
};

// ================= FAVORITES API =================
export const FavoriteService = {
  async getFavorites(userId: string): Promise<{ doctorIds: string[]; facilityIds: string[] }> {
    if (isDemoMode()) {
      try {
        const raw = localStorage.getItem(`medibook_demo_favorites_${userId}`);
        return raw ? JSON.parse(raw) : { doctorIds: [], facilityIds: [] };
      } catch {
        return { doctorIds: [], facilityIds: [] };
      }
    }
    try {
      const snap = await getDocs(collection(db, 'users', userId, 'favorites'));
      const doctorIds: string[] = [];
      const facilityIds: string[] = [];
      snap.docs.forEach((d) => {
        const data = d.data();
        if (data.type === 'DOCTOR') doctorIds.push(data.targetId);
        if (data.type === 'FACILITY') facilityIds.push(data.targetId);
      });
      return { doctorIds, facilityIds };
    } catch (err) {
      console.warn('getFavorites error:', err);
      return { doctorIds: [], facilityIds: [] };
    }
  },

  async toggleFavorite(userId: string, type: 'DOCTOR' | 'FACILITY', targetId: string): Promise<boolean> {
    if (isDemoMode()) {
      const key = `medibook_demo_favorites_${userId}`;
      const current = await this.getFavorites(userId);
      const list = type === 'DOCTOR' ? current.doctorIds : current.facilityIds;
      const exists = list.includes(targetId);
      const nextList = exists ? list.filter((id) => id !== targetId) : [...list, targetId];
      const next = {
        ...current,
        ...(type === 'DOCTOR' ? { doctorIds: nextList } : { facilityIds: nextList })
      };
      localStorage.setItem(key, JSON.stringify(next));
      return !exists;
    }
    const favDocRef = doc(db, 'users', userId, 'favorites', `${type}_${targetId}`);
    const snap = await getDoc(favDocRef);
    if (snap.exists()) {
      await deleteDoc(favDocRef);
      return false; // removed
    } else {
      await setDoc(favDocRef, {
        type,
        targetId,
        createdAt: new Date().toISOString()
      });
      return true; // added
    }
  }
};

// ================= CONSULTATIONS API (Human-to-Human ONLY) =================
export const ConsultationService = {
  async getOrCreateSession(doctorId: string, patientId: string, patientName: string): Promise<string> {
    // Check if an existing open or active session exists between these 2 users
    try {
      const q = query(
        collection(db, 'consultations'),
        where('doctorId', '==', doctorId),
        where('patientId', '==', patientId)
      );
      const snap = await getDocs(q);
      if (!snap.empty) {
        return snap.docs[0].id;
      }
    } catch (err) {
      console.warn('Check existing consultation error:', err);
    }

    // Otherwise create a clean new session
    const docRef = doc(collection(db, 'consultations'));
    const newSession: OnlineConsultationSession = {
      id: docRef.id,
      doctorId,
      patientId,
      patientName,
      type: 'CHAT',
      status: 'IN_PROGRESS',
      price: 200000,
      createdAt: new Date().toISOString(),
      messages: []
    };

    await setDoc(docRef, newSession);

    // Post the initial distinct system welcome message (human-to-human context disclaimer)
    await addDoc(collection(db, 'consultations', docRef.id, 'messages'), {
      sender: 'SYSTEM',
      content: 'Cảm ơn bạn đã liên hệ. Bác sĩ chuyên khoa sẽ phản hồi bạn trong thời gian sớm nhất. Xin lưu ý: Tư vấn trực tuyến không thay thế việc khám trực tiếp trong các trường hợp cấp cứu (115).',
      timestamp: new Date().toISOString(),
      isRead: false
    });

    return docRef.id;
  },

  async sendMessage(
    sessionId: string,
    sender: 'PATIENT' | 'DOCTOR' | 'SYSTEM',
    content: string,
    attachmentUrl?: string
  ) {
    const msgRef = await addDoc(collection(db, 'consultations', sessionId, 'messages'), {
      sender,
      content,
      attachmentUrl: attachmentUrl || null,
      timestamp: new Date().toISOString(),
      isRead: false
    });

    // Update parent session updatedAt
    await updateDoc(doc(db, 'consultations', sessionId), {
      lastMessage: content,
      lastSender: sender,
      updatedAt: new Date().toISOString()
    });

    return msgRef.id;
  },

  async markAsRead(sessionId: string, messageId: string) {
    try {
      await updateDoc(doc(db, 'consultations', sessionId, 'messages', messageId), {
        isRead: true
      });
    } catch (e) {
      console.warn('markAsRead error:', e);
    }
  },

  async getDoctorSessions(doctorId: string): Promise<OnlineConsultationSession[]> {
    try {
      const q = query(collection(db, 'consultations'), where('doctorId', '==', doctorId));
      const snap = await getDocs(q);
      return snap.docs.map((d) => ({ id: d.id, ...d.data() } as OnlineConsultationSession));
    } catch (err) {
      console.error('getDoctorSessions error:', err);
      return [];
    }
  },

  async getPatientSessions(patientId: string): Promise<OnlineConsultationSession[]> {
    try {
      const q = query(collection(db, 'consultations'), where('patientId', '==', patientId));
      const snap = await getDocs(q);
      return snap.docs.map((d) => ({ id: d.id, ...d.data() } as OnlineConsultationSession));
    } catch (err) {
      console.error('getPatientSessions error:', err);
      return [];
    }
  }
};

// ================= REVIEWS API =================
export const ReviewService = {
  async getByTarget(targetType: 'DOCTOR' | 'FACILITY', targetId: string): Promise<Review[]> {
    if (!isDemoMode()) {
      try {
        const q = query(
          collection(db, 'reviews'),
          where('targetType', '==', targetType),
          where('targetId', '==', targetId),
          where('isApproved', '==', true)
        );
        const snap = await getDocs(q);
        if (!snap.empty) {
          return snap.docs.map((d) => ({ id: d.id, ...d.data() } as Review));
        }
      } catch (err) {
        console.warn('ReviewService.getByTarget error:', err);
      }
    }
    return getItem<Review[]>('REVIEWS', INITIAL_REVIEWS).filter(
      (r) => r.targetType === targetType && r.targetId === targetId && r.isApproved
    );
  },

  async getAll(): Promise<Review[]> {
    if (!isDemoMode()) {
      try {
        const snap = await getDocs(collection(db, 'reviews'));
        if (!snap.empty) {
          return snap.docs.map((d) => ({ id: d.id, ...d.data() } as Review));
        }
      } catch (err) {
        console.warn('ReviewService.getAll error:', err);
      }
    }
    return getItem<Review[]>('REVIEWS', INITIAL_REVIEWS);
  },

  async create(review: Omit<Review, 'id' | 'createdAt' | 'isApproved'>): Promise<Review> {
    if (isDemoMode()) {
      const list = getItem<Review[]>('REVIEWS', INITIAL_REVIEWS);
      const newRev: Review = {
        id: `rev-${Date.now()}`,
        ...review,
        createdAt: new Date().toISOString(),
        isApproved: false
      };
      setItem('REVIEWS', [newRev, ...list]);
      return newRev;
    }
    const docRef = doc(collection(db, 'reviews'));
    const newRev: Review = {
      id: docRef.id,
      ...review,
      createdAt: new Date().toISOString(),
      isApproved: false // Admin approves before it goes public
    };

    await setDoc(docRef, newRev);
    await logAudit('SUBMIT_REVIEW', 'REVIEWS', `Gửi đánh giá cho ${review.targetType} ${review.targetId}`);
    return newRev;
  },

  async toggleApproval(id: string, isApproved: boolean): Promise<Review> {
    if (isDemoMode()) {
      const list = getItem<Review[]>('REVIEWS', INITIAL_REVIEWS);
      const updated = list.map((r) => (r.id === id ? { ...r, isApproved } : r));
      setItem('REVIEWS', updated);
      const found = updated.find((r) => r.id === id);
      if (!found) throw new Error('Không tìm thấy đánh giá');
      return found;
    }
    const ref = doc(db, 'reviews', id);
    const snap = await getDoc(ref);
    if (!snap.exists()) throw new Error('Không tìm thấy đánh giá');

    await updateDoc(ref, { isApproved });
    const rev = { id: snap.id, ...snap.data(), isApproved } as Review;

    // Recalculate average rating if approved
    if (isApproved && rev.targetType === 'DOCTOR') {
      try {
        const approvedSnap = await getDocs(
          query(
            collection(db, 'reviews'),
            where('targetType', '==', 'DOCTOR'),
            where('targetId', '==', rev.targetId),
            where('isApproved', '==', true)
          )
        );
        const docs = approvedSnap.docs;
        const totalRating = docs.reduce((acc, d) => acc + (d.data().rating || 0), 0);
        const avg = docs.length > 0 ? Number((totalRating / docs.length).toFixed(1)) : 5.0;
        await updateDoc(doc(db, 'doctors', rev.targetId), {
          rating: avg,
          reviewCount: docs.length
        });
      } catch (err) {
        console.warn('Could not update doctor rating stats:', err);
      }
    }

    await logAudit('MODERATE_REVIEW', 'REVIEWS', `Duyệt đánh giá ${id}: ${isApproved}`);
    return rev;
  },

  async reply(id: string, replyText: string): Promise<Review> {
    if (isDemoMode()) {
      const list = getItem<Review[]>('REVIEWS', INITIAL_REVIEWS);
      const updated = list.map((r) => (r.id === id ? { ...r, reply: replyText } : r));
      setItem('REVIEWS', updated);
      return updated.find((r) => r.id === id) as Review;
    }
    const ref = doc(db, 'reviews', id);
    await updateDoc(ref, { reply: replyText });
    const snap = await getDoc(ref);
    return { id: snap.id, ...snap.data() } as Review;
  }
};

// ================= ARTICLES & EXPERTS API =================
export const ArticleService = {
  async getAll(): Promise<NewsArticle[]> {
    if (!isDemoMode()) {
      try {
        const snap = await getDocs(collection(db, 'posts'));
        if (!snap.empty) {
          return snap.docs.map((d) => ({ id: d.id, ...d.data() } as NewsArticle));
        }
      } catch (err) {
        console.warn('ArticleService.getAll fallback:', err);
      }
    }
    return getItem<NewsArticle[]>('ARTICLES', INITIAL_ARTICLES);
  },

  async getPublished(): Promise<NewsArticle[]> {
    const all = await this.getAll();
    return all.filter((a) => a.status === 'PUBLISHED');
  },

  async getBySlug(slug: string): Promise<NewsArticle | null> {
    const all = await this.getAll();
    return all.find((a) => a.slug === slug || a.id === slug) || null;
  },

  async getByCategory(category: string): Promise<NewsArticle[]> {
    const all = await this.getAll();
    return all.filter((a) => a.category === category);
  },

  async create(article: Omit<NewsArticle, 'id'>): Promise<NewsArticle> {
    if (isDemoMode()) {
      const list = getItem<NewsArticle[]>('ARTICLES', INITIAL_ARTICLES);
      const item: NewsArticle = { id: `art-${Date.now()}`, ...article };
      setItem('ARTICLES', [item, ...list]);
      return item;
    }
    const ref = doc(collection(db, 'posts'));
    const item: NewsArticle = { id: ref.id, ...article };
    await setDoc(ref, item);
    await logAudit('CREATE_ARTICLE', 'ARTICLES', `Tạo bài viết: ${article.title}`);
    return item;
  },

  async update(id: string, updates: Partial<NewsArticle>): Promise<NewsArticle> {
    if (isDemoMode()) {
      const list = getItem<NewsArticle[]>('ARTICLES', INITIAL_ARTICLES);
      const updated = list.map((a) => (a.id === id ? { ...a, ...updates } : a));
      setItem('ARTICLES', updated);
      return updated.find((a) => a.id === id) as NewsArticle;
    }
    const ref = doc(db, 'posts', id);
    await setDoc(ref, updates, { merge: true });
    const snap = await getDoc(ref);
    await logAudit('UPDATE_ARTICLE', 'ARTICLES', `Cập nhật bài viết ${id}`);
    return { id: snap.id, ...snap.data() } as NewsArticle;
  },

  async delete(id: string): Promise<boolean> {
    if (isDemoMode()) {
      const list = getItem<NewsArticle[]>('ARTICLES', INITIAL_ARTICLES);
      setItem('ARTICLES', list.filter((a) => a.id !== id));
      return true;
    }
    await deleteDoc(doc(db, 'posts', id));
    await logAudit('DELETE_ARTICLE', 'ARTICLES', `Xóa bài viết ${id}`);
    return true;
  }
};

export const ExpertService = {
  async getAll(): Promise<MedicalExpert[]> {
    try {
      const snap = await getDocs(collection(db, 'experts'));
      if (!snap.empty) {
        return snap.docs.map((d) => ({ id: d.id, ...d.data() } as MedicalExpert));
      }
    } catch (e) {
      console.warn('ExpertService.getAll fallback:', e);
    }
    return INITIAL_EXPERTS;
  },

  async getBySlug(slug: string): Promise<MedicalExpert | null> {
    const all = await this.getAll();
    return all.find((e) => e.slug === slug || e.id === slug) || null;
  }
};

// ================= VACCINES API =================
export const VaccineService = {
  async getAll(): Promise<Vaccine[]> {
    try {
      const snap = await getDocs(collection(db, 'vaccines'));
      if (!snap.empty) {
        return snap.docs.map((d) => ({ id: d.id, ...d.data() } as Vaccine));
      }
    } catch (err) {
      console.warn('VaccineService.getAll fallback:', err);
    }
    return INITIAL_VACCINES;
  },

  async updateStock(vaccineId: string, centerId: string, newStock: number): Promise<Vaccine> {
    const ref = doc(db, 'vaccines', vaccineId);
    await setDoc(ref, { [`stockByCenter.${centerId}`]: newStock }, { merge: true });
    const snap = await getDoc(ref);
    return { id: snap.id, ...snap.data() } as Vaccine;
  }
};

// ================= SYSTEM & ADMIN SETTINGS =================
export const SystemService = {
  async getHomeSections(): Promise<HomeSectionConfig[]> {
    if (!isDemoMode()) {
      try {
        const snap = await getDocs(collection(db, 'homeSections'));
        if (!snap.empty) {
          return snap.docs
            .map((d) => ({ id: d.id, ...d.data() } as HomeSectionConfig))
            .sort((a, b) => a.order - b.order);
        }
      } catch (e) {
        console.warn('getHomeSections fallback:', e);
      }
    }
    return getItem<HomeSectionConfig[]>('HOME_SECTIONS', INITIAL_HOME_SECTIONS).sort(
      (a, b) => a.order - b.order
    );
  },

  async saveHomeSections(sections: HomeSectionConfig[]): Promise<void> {
    if (isDemoMode()) {
      setItem('HOME_SECTIONS', sections);
      return;
    }
    const batch = writeBatch(db);
    sections.forEach((sec) => {
      const ref = doc(db, 'homeSections', sec.id);
      batch.set(ref, sec);
    });
    await batch.commit();
    await logAudit('UPDATE_HOME_CONFIG', 'SYSTEM', 'Cập nhật bố cục trang chủ');
  },

  async getSettings(): Promise<SystemSetting> {
    if (!isDemoMode()) {
      try {
        const snap = await getDoc(doc(db, 'settings', 'global'));
        if (snap.exists()) {
          return snap.data() as SystemSetting;
        }
      } catch (e) {
        console.warn('getSettings fallback:', e);
      }
    }
    return getItem<SystemSetting>('SYSTEM_SETTINGS', INITIAL_SYSTEM_SETTINGS);
  },

  async saveSettings(settings: SystemSetting): Promise<void> {
    if (isDemoMode()) {
      setItem('SYSTEM_SETTINGS', settings);
      return;
    }
    await setDoc(doc(db, 'settings', 'global'), settings);
    await logAudit('UPDATE_SYSTEM_SETTINGS', 'SYSTEM', 'Cập nhật cài đặt hệ thống toàn cục');
  },

  async getAuditLogs(): Promise<AuditLog[]> {
    if (isDemoMode()) {
      return getItem<AuditLog[]>('AUDIT_LOGS', INITIAL_AUDIT_LOGS);
    }
    try {
      const snap = await getDocs(
        query(collection(db, 'auditLogs'), orderBy('timestamp', 'desc'), limit(100))
      );
      return snap.docs.map((d) => ({ id: d.id, ...d.data() } as AuditLog));
    } catch {
      try {
        const snap2 = await getDocs(collection(db, 'auditLogs'));
        return snap2.docs.map((d) => ({ id: d.id, ...d.data() } as AuditLog));
      } catch (err) {
        console.warn('getAuditLogs error:', err);
        return [];
      }
    }
  },

  async logAction(action: Omit<AuditLog, 'id' | 'timestamp'>): Promise<void> {
    await logAudit(action.action, action.module, action.details);
  }
};

// ================= STATS API =================
export const StatsService = {
  async getOverviewCounts(): Promise<{
    doctorsCount: number;
    hospitalsCount: number;
    clinicsCount: number;
    patientsCount: number;
  }> {
    const doctors = await DoctorService.getAll();
    const facilities = await FacilityService.getAll();
    const hospitals = facilities.filter((f) => f.type === 'HOSPITAL');
    const clinics = facilities.filter((f) => f.type === 'CLINIC' || f.type === 'VACCINATION');

    return {
      doctorsCount: doctors.length,
      hospitalsCount: hospitals.length,
      clinicsCount: clinics.length,
      patientsCount: 250000
    };
  }
};

// Export convenient aliases
export const doctorService = DoctorService;
export const facilityService = FacilityService;
export const specialtyService = SpecialtyService;
export const appointmentService = AppointmentService;
export const patientProfileService = PatientProfileService;
export const articleService = ArticleService;
export const expertService = ExpertService;
export const vaccineService = VaccineService;
export const statsService = StatsService;
export const notificationService = NotificationService;
export const consultationService = ConsultationService;
export const favoriteService = FavoriteService;
export const healthRecordService = HealthRecordService;

export const reviewService = {
  ...ReviewService,
  async approve(id: string) {
    return ReviewService.toggleApproval(id, true);
  },
  async reject(id: string) {
    return ReviewService.toggleApproval(id, false);
  }
};

export const systemService = {
  ...SystemService,
  async updateHomeSections(sections: HomeSectionConfig[]) {
    return SystemService.saveHomeSections(sections);
  },
  async updateSettings(settings: SystemSetting) {
    return SystemService.saveSettings(settings);
  }
};
