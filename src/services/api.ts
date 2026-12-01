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
import {
  DoctorWeeklySchedule,
  createDefaultDoctorSchedule,
  computeSlotsForDate
} from '../utils/doctorSchedule';
import { INITIAL_ARTICLES } from '../data/articles';
import { INITIAL_EXPERTS } from '../data/experts';
import { INITIAL_VACCINES } from '../data/vaccines';
import { INITIAL_APPOINTMENTS } from '../data/appointments';
import { INITIAL_PATIENT_PROFILES, INITIAL_USERS } from '../data/users';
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

// ================= AUDIT LOGGING (MS SQL Server First) =================
function getCurrentActor(): { email: string; role: string } {
  if (typeof window !== 'undefined') {
    try {
      const raw = localStorage.getItem('medibook_demo_user');
      if (raw) {
        const parsed = JSON.parse(raw);
        if (parsed?.email) {
          return {
            email: parsed.email,
            role: String(parsed.role || 'SUPER_ADMIN').toUpperCase()
          };
        }
      }
    } catch {}
  }
  return {
    email: auth.currentUser?.email || 'admin@medibook.vn',
    role: 'SUPER_ADMIN'
  };
}

export async function logAudit(action: string, module: string, details: string) {
  const actor = getCurrentActor();
  try {
    if (typeof fetch !== 'undefined') {
      const res = await fetch('/api/sql/system/audit-logs', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          userEmail: actor.email,
          userRole: actor.role,
          action,
          module,
          details
        })
      });
      if (res.ok) return;
    }
  } catch (e) {
    console.warn('Could not record SQL audit log:', e);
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
const INITIAL_DOCTOR_IDS = new Set(INITIAL_DOCTORS.map((d) => d.id));

function isDoctorActive(doctor: Partial<Doctor>): boolean {
  return (doctor.status || 'ACTIVE').toUpperCase() === 'ACTIVE';
}

function getDoctorRecencyScore(doctor: Doctor): number {
  const updatedTs = doctor.updatedAt ? Date.parse(doctor.updatedAt) : NaN;
  if (!Number.isNaN(updatedTs)) return updatedTs;

  const createdTs = doctor.createdAt ? Date.parse(doctor.createdAt) : NaN;
  if (!Number.isNaN(createdTs)) return createdTs;

  const match = /^doc-(\d{10,})$/.exec(doctor.id);
  if (match) return Number(match[1]);

  return 0;
}

function isCustomRegisteredDoctor(doctor: Doctor): boolean {
  return !INITIAL_DOCTOR_IDS.has(doctor.id);
}

function sortDoctorsForDisplay(doctors: Doctor[]): Doctor[] {
  return [...doctors].sort((a, b) => {
    const aCustom = isCustomRegisteredDoctor(a);
    const bCustom = isCustomRegisteredDoctor(b);
    if (aCustom !== bCustom) return aCustom ? -1 : 1;

    const featuredDiff = Number(Boolean(b.isFeaturedHome)) - Number(Boolean(a.isFeaturedHome));
    if (featuredDiff !== 0) return featuredDiff;

    const recencyDiff = getDoctorRecencyScore(b) - getDoctorRecencyScore(a);
    if (recencyDiff !== 0) return recencyDiff;

    return 0;
  });
}

function getDeletedDoctorIds(): Set<string> {
  const list = getItem<string[]>('DELETED_DOCTORS', []);
  return new Set(Array.isArray(list) ? list : []);
}

function addDeletedDoctorId(id: string): void {
  try {
    const next = Array.from(new Set([...getDeletedDoctorIds(), id]));
    setItem('DELETED_DOCTORS', next);
  } catch (err) {
    console.warn('Could not persist deleted doctor tombstone:', err);
  }
}

function removeDeletedDoctorId(id: string): void {
  try {
    const current = getDeletedDoctorIds();
    if (!current.has(id)) return;
    current.delete(id);
    setItem('DELETED_DOCTORS', Array.from(current));
  } catch (err) {
    console.warn('Could not clear deleted doctor tombstone:', err);
  }
}

async function fetchSqlDoctors(): Promise<Doctor[] | null> {
  if (typeof fetch === 'undefined') return null;
  const controller = typeof AbortController !== 'undefined' ? new AbortController() : null;
  const timer = controller ? setTimeout(() => controller.abort(), 5000) : null;
  try {
    const response = await fetch('/api/sql/doctors', {
      cache: 'no-store',
      signal: controller?.signal
    });
    if (!response.ok) return null;
    const payload = await response.json() as { success?: boolean; data?: Doctor[] };
    if (payload?.success && Array.isArray(payload.data)) {
      return payload.data;
    }
    return null;
  } catch {
    return null;
  } finally {
    if (timer) clearTimeout(timer);
  }
}

async function syncDoctorToSql(
  doctor: Doctor,
  method: 'POST' | 'PUT'
): Promise<{ synced: boolean; status?: number; message?: string }> {
  if (typeof fetch === 'undefined') return { synced: false };
  try {
    const url = method === 'PUT'
      ? `/api/sql/doctors/${encodeURIComponent(doctor.id)}`
      : '/api/sql/doctors';
    const response = await fetch(url, {
      method,
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(doctor)
    });
    const payload = await response.json().catch(() => ({})) as { message?: string };
    if (!response.ok) {
      return { synced: false, status: response.status, message: payload?.message };
    }
    return { synced: true, status: response.status };
  } catch (err: any) {
    console.warn('Doctor SQL sync warning:', err);
    return { synced: false, message: err?.message };
  }
}

async function deleteDoctorFromSql(id: string): Promise<{ synced: boolean; status?: number; message?: string }> {
  if (typeof fetch === 'undefined') return { synced: false };
  try {
    const response = await fetch(`/api/sql/doctors/${encodeURIComponent(id)}`, {
      method: 'DELETE'
    });
    const payload = await response.json().catch(() => ({})) as { message?: string };
    if (!response.ok) {
      return { synced: false, status: response.status, message: payload?.message };
    }
    return { synced: true, status: response.status };
  } catch (err: any) {
    console.warn('Doctor SQL delete warning:', err);
    return { synced: false, message: err?.message };
  }
}

function normalizeSqlDoctor(raw: any, seed?: Doctor): Doctor | null {
  const id = String(raw?.id ?? raw?.Id ?? '').trim();
  const fullName = String(raw?.fullName ?? raw?.FullName ?? seed?.fullName ?? '').trim();
  if (!id || !fullName) return null;

  const parseArray = <T,>(val: any, fallback: T[]): T[] => {
    if (Array.isArray(val)) return val as T[];
    if (typeof val === 'string' && val.trim()) {
      try {
        const parsed = JSON.parse(val);
        return Array.isArray(parsed) ? parsed : fallback;
      } catch {
        return fallback;
      }
    }
    return fallback;
  };

  const rawSpecIds = Array.isArray(raw?.specialtyIds)
    ? raw.specialtyIds
    : parseArray<any>(raw?.SpecialtiesJson, []).map((s) => (typeof s === 'string' ? s : s?.Id)).filter(Boolean);

  const rawDiseases = Array.isArray(raw?.diseasesTreated)
    ? raw.diseasesTreated
    : parseArray<any>(raw?.DiseasesJson, []).map((d) => (typeof d === 'string' ? d : d?.DiseaseName)).filter(Boolean);

  const rawGender = raw?.gender ?? raw?.Gender ?? seed?.gender;
  const rawStatus = raw?.status ?? raw?.Status ?? seed?.status ?? 'ACTIVE';
  const rawCreatedAt = raw?.createdAt ?? raw?.CreatedAt ?? seed?.createdAt;
  const createdAtIso = rawCreatedAt ? new Date(rawCreatedAt).toISOString() : undefined;
  const legacyPlaceholderAddress = 'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM';
  const rawClinicAddr = String(raw?.clinicAddress ?? raw?.ClinicAddress ?? '').trim();
  const resolvedClinicAddr =
    rawClinicAddr && rawClinicAddr !== legacyPlaceholderAddress
      ? rawClinicAddr
      : (raw?.FacilityFullAddress || seed?.clinicAddress || rawClinicAddr || '');

  return {
    ...(seed || {}),
    id,
    slug: String(raw?.slug ?? raw?.Slug ?? seed?.slug ?? id),
    title: (raw?.title ?? raw?.Title ?? seed?.title ?? 'BS') as Doctor['title'],
    fullName,
    gender: rawGender === 'NU' ? 'NU' : 'NAM',
    avatar: raw?.avatar ?? raw?.Avatar ?? seed?.avatar ?? '',
    experienceYears: Number(raw?.experienceYears ?? raw?.ExperienceYears ?? seed?.experienceYears ?? 0),
    position: raw?.position ?? raw?.Position ?? seed?.position ?? 'Bác sĩ điều trị',
    workplace: raw?.workplace ?? raw?.Workplace ?? raw?.FacilityName ?? seed?.workplace ?? '',
    facilityId: raw?.facilityId ?? raw?.FacilityId ?? seed?.facilityId,
    facilityProvince: raw?.facilityProvince ?? raw?.FacilityProvince ?? seed?.facilityProvince,
    userId: raw?.userId ?? raw?.DoctorUserId ?? seed?.userId,
    email: raw?.email ?? raw?.DoctorEmail ?? seed?.email,
    accountPassword: raw?.accountPassword ?? raw?.DoctorPassword ?? seed?.accountPassword,
    clinicAddress: resolvedClinicAddr,
    specialtyIds: rawSpecIds.length ? rawSpecIds : (seed?.specialtyIds || []),
    diseasesTreated: rawDiseases.length ? rawDiseases : (seed?.diseasesTreated || []),
    intro: raw?.intro ?? raw?.Intro ?? seed?.intro ?? '',
    training: parseArray(raw?.training ?? raw?.TrainingJson, seed?.training || []),
    experience: parseArray(raw?.experience ?? raw?.ExperienceJson, seed?.experience || []),
    awards: parseArray(raw?.awards ?? raw?.AwardsJson, seed?.awards || []),
    price: Number(raw?.price ?? raw?.Price ?? seed?.price ?? 0),
    onlinePrice: (raw?.onlinePrice ?? raw?.OnlinePrice ?? seed?.onlinePrice) != null
      ? Number(raw?.onlinePrice ?? raw?.OnlinePrice ?? seed?.onlinePrice)
      : undefined,
    bookingNotice: raw?.bookingNotice ?? raw?.BookingNotice ?? seed?.bookingNotice,
    rating: Number(raw?.rating ?? raw?.Rating ?? seed?.rating ?? 5),
    reviewCount: Number(raw?.reviewCount ?? raw?.ReviewCount ?? seed?.reviewCount ?? 0),
    isVerified: raw?.isVerified !== undefined
      ? Boolean(raw.isVerified)
      : (raw?.IsVerified !== undefined ? Boolean(raw.IsVerified) : (seed?.isVerified ?? true)),
    isFeaturedHome: Boolean(raw?.isFeaturedHome ?? raw?.IsFeaturedHome ?? seed?.isFeaturedHome ?? false),
    isOnlineConsultAvailable: raw?.isOnlineConsultAvailable !== undefined
      ? Boolean(raw.isOnlineConsultAvailable)
      : (raw?.IsOnlineConsultAvailable !== undefined ? Boolean(raw.IsOnlineConsultAvailable) : (seed?.isOnlineConsultAvailable ?? true)),
    isOnlineNow: Boolean(raw?.isOnlineNow ?? raw?.IsOnlineNow ?? seed?.isOnlineNow ?? false),
    status: String(rawStatus).toUpperCase() as Doctor['status'],
    consultationsCount: Number(raw?.consultationsCount ?? raw?.ConsultationsCount ?? seed?.consultationsCount ?? 0),
    createdAt: createdAtIso,
    updatedAt: raw?.updatedAt ?? seed?.updatedAt
  };
}

const READ_CACHE_TTL_MS = 15_000;

interface MemoryCacheSlot<T> {
  data: T[] | null;
  ts: number;
  inFlight: Promise<T[]> | null;
}

const doctorsCache: MemoryCacheSlot<Doctor> = { data: null, ts: 0, inFlight: null };
const facilitiesCache: MemoryCacheSlot<Facility> = { data: null, ts: 0, inFlight: null };
const specialtiesCache: MemoryCacheSlot<Specialty> = { data: null, ts: 0, inFlight: null };

function invalidateMemoryCache<T>(slot: MemoryCacheSlot<T>) {
  slot.data = null;
  slot.ts = 0;
  slot.inFlight = null;
}

async function withMemoryCache<T>(slot: MemoryCacheSlot<T>, loader: () => Promise<T[]>): Promise<T[]> {
  if (slot.data && Date.now() - slot.ts < READ_CACHE_TTL_MS) {
    return slot.data;
  }
  if (slot.inFlight) {
    return slot.inFlight;
  }
  slot.inFlight = loader()
    .then((result) => {
      slot.data = result;
      slot.ts = Date.now();
      return result;
    })
    .finally(() => {
      slot.inFlight = null;
    });
  return slot.inFlight;
}

async function loadMergedDoctorsFromSource(): Promise<Doctor[]> {
  // 1. Primary source of truth: MS SQL Server (/api/sql/doctors), no Firebase dependency
  const sqlDoctors = await fetchSqlDoctors();
  if (sqlDoctors !== null) {
    const initialById = new Map(INITIAL_DOCTORS.map((d) => [d.id, d]));
    const normalizedSqlDoctors: Doctor[] = [];

    for (const remote of sqlDoctors) {
      const remoteId = String((remote as any)?.id ?? (remote as any)?.Id ?? '').trim();
      const normalized = normalizeSqlDoctor(remote, initialById.get(remoteId));
      if (normalized) {
        normalizedSqlDoctors.push(normalized);
      }
    }

    if (normalizedSqlDoctors.length > 0 || sqlDoctors.length === 0) {
      return sortDoctorsForDisplay(normalizedSqlDoctors);
    }
  }

  // 2. Fallback when SQL Server is offline (503 / unreachable): localStorage only (no Firebase)
  const deletedIds = getDeletedDoctorIds();
  const localDoctors = getItem<Doctor[]>('DOCTORS', INITIAL_DOCTORS);
  const facilityById = new Map(INITIAL_FACILITIES.map((f) => [f.id, f]));
  const validLocalDoctors: Doctor[] = [];

  for (const doctor of localDoctors) {
    if (!doctor?.id || !doctor?.fullName || deletedIds.has(doctor.id)) continue;
    const fac = doctor.facilityId ? facilityById.get(doctor.facilityId) : undefined;
    const clinicAddr = doctor.clinicAddress && doctor.clinicAddress !== 'Phòng khám Chuyên gia MediBook, Tòa nhà Y khoa TP.HCM'
      ? doctor.clinicAddress
      : (fac?.address?.full || doctor.clinicAddress || '');
    validLocalDoctors.push({
      ...doctor,
      clinicAddress: clinicAddr,
      facilityProvince: doctor.facilityProvince || fac?.address?.province,
      status: ((doctor.status || 'ACTIVE').toUpperCase() as Doctor['status'])
    });
  }

  return sortDoctorsForDisplay(validLocalDoctors);
}

async function fetchMergedDoctors(): Promise<Doctor[]> {
  return withMemoryCache(doctorsCache, loadMergedDoctorsFromSource);
}

export const DoctorService = {
  async getAll(): Promise<Doctor[]> {
    return fetchMergedDoctors();
  },

  async getForHome(): Promise<Doctor[]> {
    const all = await fetchMergedDoctors();
    return all.filter((doctor) => isDoctorActive(doctor));
  },

  async getBySlug(slug: string): Promise<Doctor | null> {
    let decodedSlug = slug;
    try {
      decodedSlug = decodeURIComponent(slug);
    } catch {
      decodedSlug = slug;
    }

    const all = await fetchMergedDoctors();
    return (
      all.find(
        (d) =>
          d.slug === slug ||
          d.slug === decodedSlug ||
          d.id === slug ||
          d.id === decodedSlug
      ) || null
    );
  },

  async getById(id: string): Promise<Doctor | null> {
    const all = await fetchMergedDoctors();
    return all.find((d) => d.id === id) || null;
  },

  async getByFacility(facilityId: string): Promise<Doctor[]> {
    const all = await fetchMergedDoctors();
    return all.filter((d) => d.facilityId === facilityId && isDoctorActive(d));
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
    let list = all.filter((d) => isDoctorActive(d));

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

    if (params.specialtyId && params.specialtyId.toLowerCase() !== 'all') {
      list = list.filter((d) => d.specialtyIds?.includes(params.specialtyId!));
    }

    if (params.province && params.province.toLowerCase() !== 'all') {
      const p = params.province.toLowerCase().trim();
      const shortP = p.replace(/^tp\.\s*/i, '').trim();
      list = list.filter((d) => {
        const hay = `${d.facilityProvince || ''} ${d.clinicAddress || ''} ${d.workplace || ''}`.toLowerCase();
        return hay.includes(p) || (shortP && hay.includes(shortP)) || (p.includes('hồ chí minh') && (hay.includes('tp.hcm') || hay.includes('hcm') || hay.includes('sài gòn')));
      });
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
          list = sortDoctorsForDisplay(list);
      }
    }

    return { doctors: list, total: list.length };
  },

  async update(id: string, updates: Partial<Doctor>): Promise<Doctor> {
    const nowIso = new Date().toISOString();
    const localList = getItem<Doctor[]>('DOCTORS', INITIAL_DOCTORS);
    const localExisting = localList.find((d) => d.id === id);
    const currentDoctors = await fetchMergedDoctors();
    const existing = currentDoctors.find((d) => d.id === id) || localExisting;

    const mergedDoctor = stripUndefined({
      ...(existing || {}),
      ...updates,
      id,
      status: ((updates.status || existing?.status || 'ACTIVE') as Doctor['status']),
      updatedAt: updates.updatedAt || nowIso
    }) as Doctor;

    removeDeletedDoctorId(id);

    const sqlRes = await syncDoctorToSql(mergedDoctor, 'PUT');
    if (!sqlRes.synced && sqlRes.status === 404) {
      throw new Error('Server backend đang chạy bản cũ chưa có API cập nhật bác sĩ SQL. Vui lòng dừng và chạy lại "npm run dev".');
    }
    if (!sqlRes.synced && sqlRes.status && sqlRes.status !== 503) {
      throw new Error(sqlRes.message || 'Không thể cập nhật bác sĩ vào SQL Server.');
    }

    try {
      const nextLocalList = localExisting
        ? localList.map((d) => (d.id === id ? mergedDoctor : d))
        : [mergedDoctor, ...localList.filter((d) => d.id !== id)];
      setItem('DOCTORS', nextLocalList);
    } catch (storageErr) {
      if (!sqlRes.synced) {
        throw storageErr;
      }
      console.warn('Could not sync updated doctor to localStorage:', storageErr);
    }

    invalidateMemoryCache(doctorsCache);
    invalidateMemoryCache(specialtiesCache);
    return mergedDoctor;
  },

  async create(doctor: Omit<Doctor, 'id'>): Promise<Doctor> {
    const nowIso = new Date().toISOString();
    const localList = getItem<Doctor[]>('DOCTORS', INITIAL_DOCTORS);
    const newId = `doc-${Date.now()}`;

    const newDoc: Doctor = stripUndefined({
      id: newId,
      ...doctor,
      status: (doctor.status || 'ACTIVE') as Doctor['status'],
      createdAt: doctor.createdAt || nowIso,
      updatedAt: doctor.updatedAt || nowIso
    });

    removeDeletedDoctorId(newDoc.id);

    const sqlRes = await syncDoctorToSql(newDoc, 'POST');
    if (!sqlRes.synced && sqlRes.status === 404) {
      throw new Error('Server backend đang chạy bản cũ chưa có API lưu bác sĩ SQL. Vui lòng dừng và chạy lại "npm run dev".');
    }
    if (!sqlRes.synced && sqlRes.status && sqlRes.status !== 503) {
      throw new Error(sqlRes.message || 'Không thể lưu bác sĩ vào SQL Server.');
    }

    try {
      setItem('DOCTORS', [newDoc, ...localList.filter((d) => d.id !== newDoc.id)]);
    } catch (storageErr) {
      if (!sqlRes.synced) {
        throw storageErr;
      }
      console.warn('Could not sync created doctor to localStorage:', storageErr);
    }

    invalidateMemoryCache(doctorsCache);
    invalidateMemoryCache(specialtiesCache);
    return newDoc;
  },

  async delete(id: string): Promise<boolean> {
    const sqlRes = await deleteDoctorFromSql(id);
    if (!sqlRes.synced && sqlRes.status === 404) {
      throw new Error('Server backend đang chạy bản cũ chưa có API xóa bác sĩ SQL. Vui lòng dừng và chạy lại "npm run dev".');
    }
    if (!sqlRes.synced && sqlRes.status && sqlRes.status !== 503) {
      throw new Error(sqlRes.message || 'Không thể xóa bác sĩ trong SQL Server.');
    }

    addDeletedDoctorId(id);

    try {
      const localList = getItem<Doctor[]>('DOCTORS', INITIAL_DOCTORS);
      setItem('DOCTORS', localList.filter((d) => d.id !== id));
    } catch (storageErr) {
      console.warn('Could not remove deleted doctor from localStorage:', storageErr);
    }

    try {
      const localUsers = getItem<User[]>('USERS', INITIAL_USERS);
      const filteredUsers = localUsers.filter((u) => u.doctorId !== id);
      if (filteredUsers.length !== localUsers.length) {
        setItem('USERS', filteredUsers);
      }
    } catch (userStorageErr) {
      console.warn('Could not remove deleted doctor user from localStorage:', userStorageErr);
    }

    invalidateMemoryCache(doctorsCache);
    invalidateMemoryCache(specialtiesCache);
    return true;
  },

  async getSchedule(doctorId: string): Promise<DoctorWeeklySchedule> {
    const cleanId = String(doctorId || '').trim();
    const localKey = `medibook_doctor_schedule_${cleanId || 'default'}`;

    if (cleanId && typeof fetch !== 'undefined') {
      try {
        const res = await fetch(`/api/sql/doctors/${encodeURIComponent(cleanId)}/schedule`, {
          cache: 'no-store'
        });
        if (res.ok) {
          const payload = await res.json() as {
            success?: boolean;
            found?: boolean;
            data?: DoctorWeeklySchedule | null;
          };
          if (payload?.success && payload.found && payload.data && Array.isArray(payload.data.schedule)) {
            try {
              localStorage.setItem(localKey, JSON.stringify(payload.data));
            } catch {}
            return payload.data;
          }
        }
      } catch (e) {
        console.warn('SQL getSchedule fallback to localStorage:', e);
      }
    }

    try {
      const saved = localStorage.getItem(localKey);
      if (saved) {
        const parsed = JSON.parse(saved);
        if (Array.isArray(parsed?.schedule)) {
          return {
            doctorId: cleanId,
            slotDuration: Number(parsed.slotDuration) || 30,
            schedule: parsed.schedule,
            updatedAt: parsed.updatedAt
          };
        }
      }
    } catch {}

    return createDefaultDoctorSchedule(cleanId);
  },

  async saveSchedule(doctorId: string, config: DoctorWeeklySchedule): Promise<DoctorWeeklySchedule> {
    const cleanId = String(doctorId || '').trim();
    const localKey = `medibook_doctor_schedule_${cleanId || 'default'}`;
    let savedResult: DoctorWeeklySchedule = {
      ...config,
      doctorId: cleanId,
      slotDuration: Number(config.slotDuration) || 30,
      updatedAt: new Date().toISOString()
    };

    if (cleanId && typeof fetch !== 'undefined') {
      try {
        const res = await fetch(`/api/sql/doctors/${encodeURIComponent(cleanId)}/schedule`, {
          method: 'PUT',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({
            schedule: savedResult.schedule,
            slotDuration: savedResult.slotDuration
          })
        });
        const payload = await res.json().catch(() => ({})) as {
          success?: boolean;
          data?: DoctorWeeklySchedule;
          message?: string;
        };
        if (res.ok && payload?.success && payload.data) {
          savedResult = payload.data;
        } else if (res.status !== 503 && res.status !== 404) {
          throw new Error(payload?.message || 'Không thể lưu lịch làm việc vào SQL Server');
        }
      } catch (err: any) {
        if (err?.message && !err.message.includes('Failed to fetch')) {
          throw err;
        }
        console.warn('SQL saveSchedule fallback to localStorage:', err);
      }
    }

    try {
      localStorage.setItem(localKey, JSON.stringify(savedResult));
      window.dispatchEvent(
        new CustomEvent('medibook:storage_updated', {
          detail: { key: 'DOCTOR_SCHEDULE', doctorId: cleanId }
        })
      );
    } catch {}

    return savedResult;
  },

  async getAvailableSlots(
    doctorId: string,
    date: string,
    overrideSchedule?: DoctorWeeklySchedule | null
  ): Promise<{ morning: string[]; afternoon: string[] }> {
    const weekly = overrideSchedule ?? (await this.getSchedule(doctorId));
    const { morning, afternoon } = computeSlotsForDate(date, weekly);
    return { morning, afternoon };
  }
};

// ================= FACILITIES API (MS SQL Server First) =================
function normalizeSqlFacility(raw: any): Facility | null {
  if (!raw || typeof raw !== 'object') return null;
  const id = String(raw.id ?? raw.Id ?? '').trim();
  const name = String(raw.name ?? raw.Name ?? '').trim();
  if (!id || !name) return null;

  const addr = raw.address || {};
  const coverImage = String(raw.coverImage ?? raw.CoverImage ?? '');
  const rawImages = Array.isArray(raw.images) ? raw.images : [];
  const rawServices = Array.isArray(raw.services) ? raw.services : [];
  const rawWorkingHours = Array.isArray(raw.workingHours) ? raw.workingHours : [];
  const rawHotlines = Array.isArray(raw.hotlines) ? raw.hotlines : [];

  return {
    id,
    slug: String(raw.slug ?? raw.Slug ?? id),
    type: (raw.type ?? raw.Type ?? 'HOSPITAL') as Facility['type'],
    name,
    slogan: String(raw.slogan ?? raw.Slogan ?? ''),
    logo: String(raw.logo ?? raw.Logo ?? ''),
    coverImage,
    images: rawImages.length > 0 ? rawImages : (coverImage ? [coverImage] : []),
    address: {
      full: String(addr.full ?? raw.FullAddress ?? ''),
      province: String(addr.province ?? raw.Province ?? 'TP. Hồ Chí Minh'),
      district: String(addr.district ?? raw.District ?? ''),
      ward: String(addr.ward ?? raw.Ward ?? ''),
      coordinates: {
        lat: Number(addr.coordinates?.lat ?? raw.Latitude ?? 10.7769),
        lng: Number(addr.coordinates?.lng ?? raw.Longitude ?? 106.7009)
      }
    },
    workingHours: rawWorkingHours.map((wh: any) => ({
      label: String(wh.label ?? wh.Label ?? ''),
      time: String(wh.time ?? wh.TimeRange ?? wh.timeRange ?? '')
    })),
    hotlines: rawHotlines.map((hl: any) => ({
      label: String(hl.label ?? hl.Label ?? ''),
      number: String(hl.number ?? hl.PhoneNumber ?? hl.phoneNumber ?? '')
    })),
    specialtyIds: Array.isArray(raw.specialtyIds) ? raw.specialtyIds : [],
    services: rawServices.map((srv: any) => ({
      id: String(srv.id ?? srv.Id ?? `srv-${Date.now()}`),
      name: String(srv.name ?? srv.Name ?? ''),
      category: String(srv.category ?? srv.Category ?? 'Khám bệnh'),
      price: Number(srv.price ?? srv.Price ?? 0),
      durationMinutes: Number(srv.durationMinutes ?? srv.DurationMinutes ?? 30),
      bhyt: Boolean(srv.bhyt ?? srv.Bhyt),
      description: srv.description ?? srv.Description ?? undefined
    })),
    noticeModalContent: raw.noticeModalContent ?? raw.NoticeModalContent ?? undefined,
    intro: String(raw.intro ?? raw.Intro ?? ''),
    rating: Number(raw.rating ?? raw.Rating ?? 5),
    reviewCount: Number(raw.reviewCount ?? raw.ReviewCount ?? 0),
    isFeaturedHome: Boolean(raw.isFeaturedHome ?? raw.IsFeaturedHome),
    adminUserId: raw.adminUserId ?? raw.AdminUserId ?? undefined
  };
}

export const FacilityService = {
  async getAll(): Promise<Facility[]> {
    return withMemoryCache(facilitiesCache, async () => {
      if (typeof fetch !== 'undefined') {
        try {
          const res = await fetch('/api/sql/facilities', { cache: 'no-store' });
          if (res.ok) {
            const payload = await res.json() as { success?: boolean; data?: any[] };
            if (payload?.success && Array.isArray(payload.data)) {
              const normalized = payload.data
                .map(normalizeSqlFacility)
                .filter((f): f is Facility => f !== null);
              try {
                // Silent cache write: passive reads must not fire storage_updated and loop UI listeners.
                setItem('FACILITIES', normalized, false);
              } catch {}
              return normalized;
            }
          }
        } catch (e) {
          console.warn('SQL facilities fallback to localStorage:', e);
        }
      }
      return getItem<Facility[]>('FACILITIES', INITIAL_FACILITIES);
    });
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
    if (facilitiesCache.data && Date.now() - facilitiesCache.ts < READ_CACHE_TTL_MS) {
      const hit = facilitiesCache.data.find((f) => f.slug === slug || f.id === slug);
      if (hit) return hit;
    }
    if (typeof fetch !== 'undefined') {
      try {
        const res = await fetch(`/api/sql/facilities/${encodeURIComponent(slug)}`, { cache: 'no-store' });
        if (res.ok) {
          const payload = await res.json() as { success?: boolean; data?: any };
          if (payload?.success && payload.data) {
            const normalized = normalizeSqlFacility(payload.data);
            if (normalized) return normalized;
          }
        }
      } catch {}
    }
    const all = await this.getAll();
    return all.find((f) => f.slug === slug || f.id === slug) || null;
  },

  async getById(id: string): Promise<Facility | null> {
    const all = await this.getAll();
    return all.find((f) => f.id === id) || null;
  },

  async update(id: string, updates: Partial<Facility>): Promise<Facility> {
    const cleanUpdates = stripUndefined(updates);
    try {
      const res = await fetch(`/api/sql/facilities/${encodeURIComponent(id)}`, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(cleanUpdates)
      });
      const payload = await res.json().catch(() => ({})) as { success?: boolean; data?: any; message?: string };
      if (res.ok && payload?.success && payload.data) {
        const saved = normalizeSqlFacility(payload.data) || ({ id, ...cleanUpdates } as Facility);
        invalidateMemoryCache(facilitiesCache);
        try {
          const list = getItem<Facility[]>('FACILITIES', INITIAL_FACILITIES);
          const existsInCache = list.some((f) => f.id === id);
          setItem('FACILITIES', existsInCache ? list.map((f) => (f.id === id ? saved : f)) : [saved, ...list]);
        } catch {}
        logAudit('UPDATE_FACILITY', 'FACILITIES', `Cập nhật cơ sở: ${saved.name || id}`);
        return saved;
      }
      if (res.status !== 503 && res.status !== 404) {
        throw new Error(payload?.message || 'Không thể cập nhật cơ sở y tế trong SQL Server.');
      }
    } catch (err: any) {
      if (err?.message && !err.message.includes('Failed to fetch')) throw err;
    }

    invalidateMemoryCache(facilitiesCache);
    const list = getItem<Facility[]>('FACILITIES', INITIAL_FACILITIES);
    const updated = list.map((f) => (f.id === id ? { ...f, ...cleanUpdates } : f));
    setItem('FACILITIES', updated);
    return updated.find((f) => f.id === id) as Facility;
  },

  async create(facility: Omit<Facility, 'id'>): Promise<Facility> {
    const cleanData = stripUndefined(facility);
    try {
      const res = await fetch('/api/sql/facilities', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(cleanData)
      });
      const payload = await res.json().catch(() => ({})) as { success?: boolean; data?: any; message?: string };
      if (res.ok && payload?.success && payload.data) {
        const saved = normalizeSqlFacility(payload.data) || ({ id: `fac-${Date.now()}`, ...cleanData } as Facility);
        invalidateMemoryCache(facilitiesCache);
        try {
          const list = getItem<Facility[]>('FACILITIES', INITIAL_FACILITIES);
          setItem('FACILITIES', [saved, ...list.filter((f) => f.id !== saved.id)]);
        } catch {}
        logAudit('CREATE_FACILITY', 'FACILITIES', `Tạo mới cơ sở: ${saved.name}`);
        return saved;
      }
      if (res.status !== 503 && res.status !== 404) {
        throw new Error(payload?.message || 'Không thể lưu cơ sở y tế vào SQL Server.');
      }
    } catch (err: any) {
      if (err?.message && !err.message.includes('Failed to fetch')) throw err;
    }

    invalidateMemoryCache(facilitiesCache);
    const list = getItem<Facility[]>('FACILITIES', INITIAL_FACILITIES);
    const newDoc: Facility = { id: `fac-${Date.now()}`, ...cleanData };
    setItem('FACILITIES', [newDoc, ...list]);
    return newDoc;
  },

  async delete(id: string): Promise<boolean> {
    try {
      const res = await fetch(`/api/sql/facilities/${encodeURIComponent(id)}`, { method: 'DELETE' });
      if (res.ok) {
        invalidateMemoryCache(facilitiesCache);
        try {
          const list = getItem<Facility[]>('FACILITIES', INITIAL_FACILITIES);
          setItem('FACILITIES', list.filter((f) => f.id !== id));
        } catch {}
        logAudit('DELETE_FACILITY', 'FACILITIES', `Xóa cơ sở: ${id}`);
        return true;
      }
      if (res.status !== 503 && res.status !== 404) {
        const payload = await res.json().catch(() => ({})) as { message?: string };
        throw new Error(payload?.message || 'Không thể xóa cơ sở y tế trong SQL Server.');
      }
    } catch (err: any) {
      if (err?.message && !err.message.includes('Failed to fetch')) throw err;
    }

    invalidateMemoryCache(facilitiesCache);
    const list = getItem<Facility[]>('FACILITIES', INITIAL_FACILITIES);
    setItem('FACILITIES', list.filter((f) => f.id !== id));
    return true;
  },

  async search(params: { keyword?: string; type?: string; province?: string; specialtyId?: string }): Promise<Facility[]> {
    let list = await this.getAll();
    if (params.type && params.type.toLowerCase() !== 'all') {
      list = list.filter((f) => f.type === params.type);
    }
    if (params.province && params.province.toLowerCase() !== 'all') {
      const p = params.province.toLowerCase().trim();
      const shortP = p.replace(/^tp\.\s*/i, '').trim();
      list = list.filter((f) => {
        const hay = `${f.address?.province || ''} ${f.address?.full || ''}`.toLowerCase();
        return hay.includes(p) || (shortP && hay.includes(shortP)) || (p.includes('hồ chí minh') && (hay.includes('tp.hcm') || hay.includes('hcm')));
      });
    }
    if (params.specialtyId && params.specialtyId.toLowerCase() !== 'all') {
      list = list.filter((f) => f.specialtyIds?.includes(params.specialtyId!));
    }
    if (params.keyword) {
      const q = params.keyword.toLowerCase().trim();
      list = list.filter((f) => f.name.toLowerCase().includes(q) || f.address?.full?.toLowerCase().includes(q));
    }
    return list;
  }
};

// ================= SPECIALTIES API (MS SQL Server First) =================
function normalizeSqlSpecialty(raw: any): Specialty | null {
  if (!raw || typeof raw !== 'object') return null;
  const id = String(raw.id ?? raw.Id ?? '').trim();
  const name = String(raw.name ?? raw.Name ?? '').trim();
  if (!id || !name) return null;
  return {
    id,
    slug: String(raw.slug ?? raw.Slug ?? id),
    name,
    iconName: String(raw.iconName ?? raw.IconName ?? 'Stethoscope'),
    colorBg: String(raw.colorBg ?? raw.ColorBg ?? '#EBF5FF'),
    description: String(raw.description ?? raw.Description ?? ''),
    order: Number(raw.order ?? raw.DisplayOrder ?? 0),
    showHome: Boolean(raw.showHome ?? raw.ShowHome ?? true),
    doctorCount: Number(raw.doctorCount ?? raw.DoctorCount ?? 0)
  };
}

export const SpecialtyService = {
  async getAll(): Promise<Specialty[]> {
    return withMemoryCache(specialtiesCache, async () => {
      if (typeof fetch !== 'undefined') {
        try {
          const res = await fetch('/api/sql/specialties', { cache: 'no-store' });
          if (res.ok) {
            const payload = await res.json() as { success?: boolean; data?: any[] };
            if (payload?.success && Array.isArray(payload.data)) {
              const normalized = payload.data
                .map(normalizeSqlSpecialty)
                .filter((s): s is Specialty => s !== null)
                .sort((a, b) => a.order - b.order);
              try {
                setItem('SPECIALTIES', normalized, false);
              } catch {}
              return normalized;
            }
          }
        } catch (e) {
          console.warn('SQL specialties fallback to localStorage:', e);
        }
      }
      const deletedIds = getDeletedDoctorIds();
      const localDoctors = getItem<Doctor[]>('DOCTORS', INITIAL_DOCTORS).filter(
        (d) => d?.id && !deletedIds.has(d.id) && isDoctorActive(d)
      );
      const localSpecialties = getItem<Specialty[]>('SPECIALTIES', INITIAL_SPECIALTIES);
      return localSpecialties
        .map((s) => ({
          ...s,
          doctorCount: localDoctors.filter((d) => d.specialtyIds?.includes(s.id) || d.specialtyIds?.includes(s.slug)).length
        }))
        .sort((a, b) => a.order - b.order);
    });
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
    const cleanUpdates = stripUndefined(updates);
    try {
      const res = await fetch(`/api/sql/specialties/${encodeURIComponent(id)}`, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(cleanUpdates)
      });
      const payload = await res.json().catch(() => ({})) as { success?: boolean; data?: any; message?: string };
      if (res.ok && payload?.success && payload.data) {
        const saved = normalizeSqlSpecialty(payload.data) || ({ id, ...cleanUpdates } as Specialty);
        invalidateMemoryCache(specialtiesCache);
        try {
          const list = getItem<Specialty[]>('SPECIALTIES', INITIAL_SPECIALTIES);
          setItem('SPECIALTIES', list.map((s) => (s.id === id ? saved : s)));
        } catch {}
        logAudit('UPDATE_SPECIALTY', 'SPECIALTIES', `Cập nhật chuyên khoa: ${saved.name || id}`);
        return saved;
      }
      if (res.status !== 503 && res.status !== 404) {
        throw new Error(payload?.message || 'Không thể cập nhật chuyên khoa trong SQL Server.');
      }
    } catch (err: any) {
      if (err?.message && !err.message.includes('Failed to fetch')) throw err;
    }

    invalidateMemoryCache(specialtiesCache);
    const list = getItem<Specialty[]>('SPECIALTIES', INITIAL_SPECIALTIES);
    const updated = list.map((s) => (s.id === id ? { ...s, ...cleanUpdates } : s));
    setItem('SPECIALTIES', updated);
    return updated.find((s) => s.id === id) as Specialty;
  },

  async create(spec: Omit<Specialty, 'id'>): Promise<Specialty> {
    const cleanData = stripUndefined(spec);
    try {
      const res = await fetch('/api/sql/specialties', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(cleanData)
      });
      const payload = await res.json().catch(() => ({})) as { success?: boolean; data?: any; message?: string };
      if (res.ok && payload?.success && payload.data) {
        const saved = normalizeSqlSpecialty(payload.data) || ({ id: `spec-${Date.now()}`, ...cleanData } as Specialty);
        invalidateMemoryCache(specialtiesCache);
        try {
          const list = getItem<Specialty[]>('SPECIALTIES', INITIAL_SPECIALTIES);
          setItem('SPECIALTIES', [...list.filter((s) => s.id !== saved.id), saved]);
        } catch {}
        logAudit('CREATE_SPECIALTY', 'SPECIALTIES', `Tạo mới chuyên khoa: ${saved.name}`);
        return saved;
      }
      if (res.status !== 503 && res.status !== 404) {
        throw new Error(payload?.message || 'Không thể tạo chuyên khoa trong SQL Server.');
      }
    } catch (err: any) {
      if (err?.message && !err.message.includes('Failed to fetch')) throw err;
    }

    invalidateMemoryCache(specialtiesCache);
    const list = getItem<Specialty[]>('SPECIALTIES', INITIAL_SPECIALTIES);
    const item: Specialty = { id: `spec-${Date.now()}`, ...cleanData };
    setItem('SPECIALTIES', [...list, item]);
    return item;
  },

  async delete(id: string): Promise<boolean> {
    try {
      const res = await fetch(`/api/sql/specialties/${encodeURIComponent(id)}`, { method: 'DELETE' });
      if (res.ok) {
        invalidateMemoryCache(specialtiesCache);
        try {
          const list = getItem<Specialty[]>('SPECIALTIES', INITIAL_SPECIALTIES);
          setItem('SPECIALTIES', list.filter((s) => s.id !== id));
        } catch {}
        logAudit('DELETE_SPECIALTY', 'SPECIALTIES', `Xóa chuyên khoa: ${id}`);
        return true;
      }
      if (res.status !== 503 && res.status !== 404) {
        const payload = await res.json().catch(() => ({})) as { message?: string };
        throw new Error(payload?.message || 'Không thể xóa chuyên khoa trong SQL Server.');
      }
    } catch (err: any) {
      if (err?.message && !err.message.includes('Failed to fetch')) throw err;
    }

    invalidateMemoryCache(specialtiesCache);
    const list = getItem<Specialty[]>('SPECIALTIES', INITIAL_SPECIALTIES);
    setItem('SPECIALTIES', list.filter((s) => s.id !== id));
    return true;
  }
};

// ================= APPOINTMENTS API (MS SQL Server First) =================
async function fetchSqlAppointments(params?: {
  userId?: string;
  doctorId?: string;
  facilityId?: string;
  bookingCode?: string;
  id?: string;
}): Promise<Appointment[] | null> {
  if (typeof fetch === 'undefined') return null;
  const qs = new URLSearchParams();
  if (params?.userId) qs.set('userId', params.userId);
  if (params?.doctorId) qs.set('doctorId', params.doctorId);
  if (params?.facilityId) qs.set('facilityId', params.facilityId);
  if (params?.bookingCode) qs.set('bookingCode', params.bookingCode);
  if (params?.id) qs.set('id', params.id);

  try {
    const url = qs.toString() ? `/api/sql/appointments?${qs.toString()}` : '/api/sql/appointments';
    const response = await fetch(url, { cache: 'no-store' });
    if (!response.ok) return null;
    const payload = await response.json() as { success?: boolean; data?: Appointment[] };
    if (payload?.success && Array.isArray(payload.data)) {
      return payload.data;
    }
    return null;
  } catch {
    return null;
  }
}

export const AppointmentService = {
  async getAll(): Promise<Appointment[]> {
    const sqlList = await fetchSqlAppointments();
    if (sqlList !== null) return sqlList;
    return getItem<Appointment[]>('APPOINTMENTS', []);
  },

  async getByPatient(userId: string): Promise<Appointment[]> {
    const sqlList = await fetchSqlAppointments({ userId });
    if (sqlList !== null) return sqlList;
    return getItem<Appointment[]>('APPOINTMENTS', [])
      .filter((a) => a.patientProfile?.userId === userId)
      .sort((a, b) => new Date(b.createdAt).getTime() - new Date(a.createdAt).getTime());
  },

  async getByDoctor(doctorId: string): Promise<Appointment[]> {
    const sqlList = await fetchSqlAppointments({ doctorId });
    if (sqlList !== null) return sqlList;
    return getItem<Appointment[]>('APPOINTMENTS', []).filter((a) => a.doctorId === doctorId);
  },

  async getByFacility(facilityId: string): Promise<Appointment[]> {
    const sqlList = await fetchSqlAppointments({ facilityId });
    if (sqlList !== null) return sqlList;
    return getItem<Appointment[]>('APPOINTMENTS', []).filter((a) => a.facilityId === facilityId);
  },

  async getByCode(bookingCode: string): Promise<Appointment | null> {
    const sqlList = await fetchSqlAppointments({ bookingCode });
    if (sqlList && sqlList.length > 0) return sqlList[0];
    return getItem<Appointment[]>('APPOINTMENTS', []).find((a) => a.bookingCode === bookingCode) || null;
  },

  async createAppointment(
    data: Omit<Appointment, 'id' | 'bookingCode' | 'queueNumber' | 'createdAt' | 'status'>
  ): Promise<Appointment> {
    const cleanData = stripUndefined(data);

    // 1. Primary: Create appointment in MS SQL Server
    try {
      const response = await fetch('/api/sql/appointments', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(cleanData)
      });
      const payload = await response.json().catch(() => ({})) as {
        success?: boolean;
        data?: Appointment;
        message?: string;
      };
      if (response.ok && payload?.success && payload.data) {
        const created = payload.data;
        try {
          const existing = getItem<Appointment[]>('APPOINTMENTS', []);
          setItem('APPOINTMENTS', [created, ...existing.filter((a) => a.id !== created.id)]);
        } catch {}
        return created;
      }
      if (response.status !== 503 && response.status !== 404) {
        throw new Error(payload?.message || 'Không thể lưu lịch khám vào cơ sở dữ liệu.');
      }
    } catch (sqlErr: any) {
      if (sqlErr?.message && !sqlErr.message.includes('Failed to fetch')) {
        throw sqlErr;
      }
      console.warn('SQL createAppointment unavailable, falling back to localStorage:', sqlErr);
    }

    // 2. Fallback when SQL Server is offline (503)
    const dateFormatted = data.bookingDate.replace(/-/g, '');
    const prefix = 'MB';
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
      ...cleanData,
      status: 'CONFIRMED',
      createdAt: new Date().toISOString()
    };
    setItem('APPOINTMENTS', [newAppt, ...existing]);
    return newAppt;
  },

  async updateStatus(
    id: string,
    status: AppointmentStatus,
    reason?: string,
    notes?: string,
    paymentStatus?: Appointment['paymentStatus']
  ): Promise<Appointment> {
    try {
      const response = await fetch(`/api/sql/appointments/${encodeURIComponent(id)}`, {
        method: 'PATCH',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          status,
          cancelReason: reason,
          notes,
          ...(paymentStatus ? { paymentStatus } : {})
        })
      });
      const payload = await response.json().catch(() => ({})) as { success?: boolean; data?: Appointment };
      if (response.ok && payload?.success && payload.data) {
        const updated = payload.data;
        try {
          const list = getItem<Appointment[]>('APPOINTMENTS', []);
          setItem('APPOINTMENTS', list.map((a) => (a.id === id ? updated : a)));
        } catch {}
        return updated;
      }
    } catch (e) {
      console.warn('SQL updateStatus fallback:', e);
    }

    const list = getItem<Appointment[]>('APPOINTMENTS', []);
    const current = list.find((a) => a.id === id);
    if (!current) throw new Error('Không tìm thấy lịch khám');
    const updated: Appointment = {
      ...current,
      status,
      ...(paymentStatus ? { paymentStatus } : {}),
      notes: notes || current.notes,
      ...(status === 'CANCELLED'
        ? { cancelReason: reason || 'Người dùng hủy lịch', cancelledAt: new Date().toISOString() }
        : {})
    };
    setItem('APPOINTMENTS', list.map((a) => (a.id === id ? updated : a)));
    return updated;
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
    try {
      const response = await fetch(`/api/sql/appointments/${encodeURIComponent(id)}`, {
        method: 'PATCH',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          status: 'COMPLETED',
          diagnosis: data.diagnosis,
          prescriptionSummary: data.prescriptionSummary || '',
          notes: data.notes || '',
          followUpDate: data.followUpDate || ''
        })
      });
      const payload = await response.json().catch(() => ({})) as { success?: boolean; data?: Appointment };
      if (response.ok && payload?.success && payload.data) {
        const updated = payload.data;
        try {
          const list = getItem<Appointment[]>('APPOINTMENTS', []);
          setItem('APPOINTMENTS', list.map((a) => (a.id === id ? updated : a)));
        } catch {}
        return updated;
      }
    } catch (e) {
      console.warn('SQL completeConsultation fallback:', e);
    }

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
            doctorName: appt.doctorName || appt.doctorId || 'Bác sĩ MediBook',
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
    try {
      const response = await fetch(`/api/sql/appointments/${encodeURIComponent(id)}`, {
        method: 'PATCH',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ bookingDate: newDate, timeSlot: newSlot })
      });
      const payload = await response.json().catch(() => ({})) as { success?: boolean; data?: Appointment };
      if (response.ok && payload?.success && payload.data) {
        const updated = payload.data;
        try {
          const list = getItem<Appointment[]>('APPOINTMENTS', []);
          setItem('APPOINTMENTS', list.map((a) => (a.id === id ? updated : a)));
        } catch {}
        return updated;
      }
    } catch (e) {
      console.warn('SQL reschedule fallback:', e);
    }

    const list = getItem<Appointment[]>('APPOINTMENTS', []);
    const current = list.find((a) => a.id === id);
    if (!current) throw new Error('Không tìm thấy lịch khám');
    const updated = { ...current, bookingDate: newDate, timeSlot: newSlot };
    setItem('APPOINTMENTS', list.map((a) => (a.id === id ? updated : a)));
    return updated;
  },

  async getById(idOrCode: string): Promise<Appointment | null> {
    const sqlList = await fetchSqlAppointments({ id: idOrCode });
    if (sqlList && sqlList.length > 0) return sqlList[0];

    try {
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
      const localList = getItem<PatientProfile[]>('PATIENT_PROFILES', INITIAL_PATIENT_PROFILES);
      return localList.filter((p) => p.userId === userId);
    }
    try {
      const snap = await getDocs(collection(db, 'users', userId, 'patientProfiles'));
      const list = snap.docs.map((d) => ({ id: d.id, ...d.data() } as PatientProfile));
      try {
        const localAll = getItem<PatientProfile[]>('PATIENT_PROFILES', []);
        const otherUsers = localAll.filter((p) => p.userId !== userId);
        setItem('PATIENT_PROFILES', [...otherUsers, ...list], false);
      } catch {}
      return list;
    } catch (e) {
      console.warn('PatientProfileService.getByUserId error:', e);
    }

    // Check local storage fallback only if Firestore fails
    try {
      const local = localStorage.getItem('medibook_patient_profiles_v1');
      if (local) {
        const parsed = JSON.parse(local) as PatientProfile[];
        return parsed.filter((p) => p.userId === userId);
      }
    } catch {}

    return userId === 'user-patient-demo'
      ? INITIAL_PATIENT_PROFILES.filter((p) => p.userId === userId)
      : [];
  },

  async create(profile: Omit<PatientProfile, 'id'>): Promise<PatientProfile> {
    const user = auth.currentUser;
    const uid = user ? user.uid : (profile.userId || getDemoUserId() || 'guest-user');
    const safeData = stripUndefined({
      ...profile,
      userId: uid,
      address: {
        province: (profile.address?.province || '').trim(),
        district: (profile.address?.district || '').trim(),
        ward: (profile.address?.ward || '').trim(),
        street: (profile.address?.street || '').trim()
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
      const nextList = [...list.filter((p) => p.id !== created.id), created];
      setItem('PATIENT_PROFILES', nextList);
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
    await updateDoc(docRef, stripUndefined(updates));
    const snap = await getDoc(docRef);
    const updatedProfile = { id: snap.id, ...snap.data() } as PatientProfile;
    try {
      const list = getItem<PatientProfile[]>('PATIENT_PROFILES', []);
      const exists = list.some((p) => p.id === id);
      const nextList = exists ? list.map((p) => (p.id === id ? updatedProfile : p)) : [...list, updatedProfile];
      setItem('PATIENT_PROFILES', nextList);
    } catch {}
    return updatedProfile;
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
    try {
      const list = getItem<PatientProfile[]>('PATIENT_PROFILES', []);
      setItem('PATIENT_PROFILES', list.filter((p) => p.id !== id));
    } catch {}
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

// ================= CONSULTATIONS API (MS SQL Server First, Human-to-Human) =================
export const ConsultationService = {
  async getOrCreateSession(
    doctorId: string,
    patientId: string,
    patientName: string,
    patientEmail?: string,
    price?: number
  ): Promise<string> {
    try {
      const response = await fetch('/api/sql/consultations/session', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ doctorId, patientId, patientName, patientEmail, price })
      });
      const payload = await response.json().catch(() => ({})) as {
        success?: boolean;
        data?: { id: string };
        message?: string;
      };
      if (response.ok && payload?.success && payload.data?.id) {
        return payload.data.id;
      }
      if (response.status === 404) {
        throw new Error('Server backend đang chạy bản cũ chưa có API tư vấn trực tuyến SQL. Vui lòng khởi động lại "npm run dev".');
      }
      if (response.status !== 503) {
        throw new Error(payload?.message || 'Không thể khởi tạo phiên tư vấn với bác sĩ.');
      }
    } catch (err: any) {
      if (err?.message && !err.message.includes('Failed to fetch')) {
        throw err;
      }
      console.warn('SQL consultation session fallback to localStorage:', err);
    }

    // Fallback when SQL Server is offline (503)
    const sessions = getItem<OnlineConsultationSession[]>('CONSULTATIONS', []);
    const existing = sessions.find((s) => s.doctorId === doctorId && s.patientId === patientId);
    if (existing) return existing.id;

    const newSession: OnlineConsultationSession = {
      id: `cons-${Date.now()}`,
      doctorId,
      patientId,
      patientName,
      type: 'CHAT',
      status: 'IN_PROGRESS',
      price: price || 200000,
      createdAt: new Date().toISOString(),
      messages: []
    };
    setItem('CONSULTATIONS', [newSession, ...sessions]);
    return newSession.id;
  },

  async getMessages(sessionId: string): Promise<Array<{
    id: string;
    sender: 'PATIENT' | 'DOCTOR' | 'SYSTEM';
    content: string;
    attachmentUrl?: string;
    timestamp: string;
    isRead: boolean;
  }>> {
    try {
      const response = await fetch(`/api/sql/consultations/${encodeURIComponent(sessionId)}/messages`, {
        cache: 'no-store'
      });
      if (response.ok) {
        const payload = await response.json() as { success?: boolean; data?: any[] };
        if (payload?.success && Array.isArray(payload.data)) {
          return payload.data;
        }
      }
    } catch (e) {
      console.warn('SQL getMessages fallback:', e);
    }

    const sessions = getItem<OnlineConsultationSession[]>('CONSULTATIONS', []);
    const found = sessions.find((s) => s.id === sessionId);
    return found?.messages || [];
  },

  async sendMessage(
    sessionId: string,
    sender: 'PATIENT' | 'DOCTOR' | 'SYSTEM',
    content: string,
    attachmentUrl?: string
  ) {
    try {
      const response = await fetch(`/api/sql/consultations/${encodeURIComponent(sessionId)}/messages`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ sender, content, attachmentUrl })
      });
      const payload = await response.json().catch(() => ({})) as {
        success?: boolean;
        data?: { id: string; sender: 'PATIENT' | 'DOCTOR'; content: string; attachmentUrl?: string; timestamp: string; isRead: boolean };
        message?: string;
      };
      if (response.ok && payload?.success && payload.data) {
        return payload.data;
      }
      if (response.status === 404) {
        throw new Error('Server backend đang chạy bản cũ chưa có API chat SQL. Vui lòng khởi động lại "npm run dev".');
      }
      if (response.status !== 503) {
        throw new Error(payload?.message || 'Không thể gửi tin nhắn.');
      }
    } catch (err: any) {
      if (err?.message && !err.message.includes('Failed to fetch')) {
        throw err;
      }
      console.warn('SQL sendMessage fallback to localStorage:', err);
    }

    const sessions = getItem<OnlineConsultationSession[]>('CONSULTATIONS', []);
    const msg = {
      id: `msg-${Date.now()}`,
      sender: sender === 'DOCTOR' ? 'DOCTOR' as const : 'PATIENT' as const,
      content,
      attachmentUrl,
      timestamp: new Date().toISOString(),
      isRead: false
    };
    const updated = sessions.map((s) =>
      s.id === sessionId ? { ...s, messages: [...(s.messages || []), msg] } : s
    );
    setItem('CONSULTATIONS', updated);
    return msg;
  },

  async completeSession(sessionId: string): Promise<void> {
    try {
      const response = await fetch(`/api/sql/consultations/${encodeURIComponent(sessionId)}/complete`, {
        method: 'PATCH'
      });
      if (response.ok) return;
    } catch (e) {
      console.warn('SQL completeSession fallback:', e);
    }

    const sessions = getItem<OnlineConsultationSession[]>('CONSULTATIONS', []);
    setItem(
      'CONSULTATIONS',
      sessions.map((s) => (s.id === sessionId ? { ...s, status: 'COMPLETED' as const } : s))
    );
  },

  async markAsRead(_sessionId: string, _messageId: string) {
    return;
  },

  async getDoctorSessions(doctorId?: string): Promise<Array<OnlineConsultationSession & {
    lastMessage?: string;
    lastSender?: string;
    updatedAt?: string;
  }>> {
    try {
      const url = doctorId
        ? `/api/sql/consultations?doctorId=${encodeURIComponent(doctorId)}`
        : '/api/sql/consultations';
      const response = await fetch(url, { cache: 'no-store' });
      if (response.ok) {
        const payload = await response.json() as { success?: boolean; data?: any[] };
        if (payload?.success && Array.isArray(payload.data)) {
          return payload.data;
        }
      }
    } catch (err) {
      console.warn('SQL getDoctorSessions fallback:', err);
    }

    const sessions = getItem<OnlineConsultationSession[]>('CONSULTATIONS', []);
    return doctorId ? sessions.filter((s) => s.doctorId === doctorId) : sessions;
  },

  async getPatientSessions(patientId: string): Promise<OnlineConsultationSession[]> {
    try {
      const response = await fetch(`/api/sql/consultations?patientId=${encodeURIComponent(patientId)}`, {
        cache: 'no-store'
      });
      if (response.ok) {
        const payload = await response.json() as { success?: boolean; data?: OnlineConsultationSession[] };
        if (payload?.success && Array.isArray(payload.data)) {
          return payload.data;
        }
      }
    } catch (err) {
      console.warn('SQL getPatientSessions fallback:', err);
    }

    const sessions = getItem<OnlineConsultationSession[]>('CONSULTATIONS', []);
    return sessions.filter((s) => s.patientId === patientId);
  }
};

// ================= REVIEWS API (MS SQL Server First) =================
export const ReviewService = {
  async getByTarget(targetType: 'DOCTOR' | 'FACILITY', targetId: string): Promise<Review[]> {
    if (typeof fetch !== 'undefined') {
      try {
        const qs = new URLSearchParams({ targetType, targetId, approvedOnly: 'true' });
        const res = await fetch(`/api/sql/reviews?${qs.toString()}`, { cache: 'no-store' });
        if (res.ok) {
          const payload = await res.json() as { success?: boolean; data?: Review[] };
          if (payload?.success && Array.isArray(payload.data)) {
            return payload.data;
          }
        }
      } catch (err) {
        console.warn('SQL ReviewService.getByTarget fallback:', err);
      }
    }
    return getItem<Review[]>('REVIEWS', INITIAL_REVIEWS).filter(
      (r) => r.targetType === targetType && r.targetId === targetId && r.isApproved
    );
  },

  async getAll(): Promise<Review[]> {
    if (typeof fetch !== 'undefined') {
      try {
        const res = await fetch('/api/sql/reviews', { cache: 'no-store' });
        if (res.ok) {
          const payload = await res.json() as { success?: boolean; data?: Review[] };
          if (payload?.success && Array.isArray(payload.data)) {
            try {
              setItem('REVIEWS', payload.data, false);
            } catch {}
            return payload.data;
          }
        }
      } catch (err) {
        console.warn('SQL ReviewService.getAll fallback:', err);
      }
    }
    return getItem<Review[]>('REVIEWS', INITIAL_REVIEWS);
  },

  async create(review: Omit<Review, 'id' | 'createdAt' | 'isApproved'>): Promise<Review> {
    const cleanData = stripUndefined(review);
    try {
      const res = await fetch('/api/sql/reviews', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ ...cleanData, userId: getDemoUserId() || auth.currentUser?.uid })
      });
      const payload = await res.json().catch(() => ({})) as { success?: boolean; data?: Review; message?: string };
      if (res.ok && payload?.success && payload.data) {
        try {
          const list = getItem<Review[]>('REVIEWS', INITIAL_REVIEWS);
          setItem('REVIEWS', [payload.data, ...list]);
        } catch {}
        logAudit('SUBMIT_REVIEW', 'REVIEWS', `Gửi đánh giá cho ${review.targetType} ${review.targetId}`);
        return payload.data;
      }
      if (res.status !== 503 && res.status !== 404) {
        throw new Error(payload?.message || 'Không thể lưu đánh giá vào SQL Server.');
      }
    } catch (err: any) {
      if (err?.message && !err.message.includes('Failed to fetch')) throw err;
    }

    const list = getItem<Review[]>('REVIEWS', INITIAL_REVIEWS);
    const newRev: Review = {
      id: `rev-${Date.now()}`,
      ...cleanData,
      createdAt: new Date().toISOString(),
      isApproved: false
    };
    setItem('REVIEWS', [newRev, ...list]);
    return newRev;
  },

  async toggleApproval(id: string, isApproved: boolean): Promise<Review> {
    try {
      const res = await fetch(`/api/sql/reviews/${encodeURIComponent(id)}`, {
        method: 'PATCH',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ isApproved })
      });
      const payload = await res.json().catch(() => ({})) as { success?: boolean; data?: Review; message?: string };
      if (res.ok && payload?.success && payload.data) {
        try {
          const list = getItem<Review[]>('REVIEWS', INITIAL_REVIEWS);
          setItem('REVIEWS', list.map((r) => (r.id === id ? payload.data! : r)));
        } catch {}
        logAudit('MODERATE_REVIEW', 'REVIEWS', `Duyệt đánh giá ${id}: ${isApproved}`);
        return payload.data;
      }
      if (res.status !== 503 && res.status !== 404) {
        throw new Error(payload?.message || 'Không thể cập nhật trạng thái đánh giá.');
      }
    } catch (err: any) {
      if (err?.message && !err.message.includes('Failed to fetch')) throw err;
    }

    const list = getItem<Review[]>('REVIEWS', INITIAL_REVIEWS);
    const updated = list.map((r) => (r.id === id ? { ...r, isApproved } : r));
    setItem('REVIEWS', updated);
    const found = updated.find((r) => r.id === id);
    if (!found) throw new Error('Không tìm thấy đánh giá');
    return found;
  },

  async reply(id: string, replyText: string): Promise<Review> {
    try {
      const res = await fetch(`/api/sql/reviews/${encodeURIComponent(id)}`, {
        method: 'PATCH',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ reply: replyText })
      });
      const payload = await res.json().catch(() => ({})) as { success?: boolean; data?: Review; message?: string };
      if (res.ok && payload?.success && payload.data) {
        try {
          const list = getItem<Review[]>('REVIEWS', INITIAL_REVIEWS);
          setItem('REVIEWS', list.map((r) => (r.id === id ? payload.data! : r)));
        } catch {}
        logAudit('REPLY_REVIEW', 'REVIEWS', `Phản hồi đánh giá ${id}`);
        return payload.data;
      }
      if (res.status !== 503 && res.status !== 404) {
        throw new Error(payload?.message || 'Không thể gửi phản hồi đánh giá.');
      }
    } catch (err: any) {
      if (err?.message && !err.message.includes('Failed to fetch')) throw err;
    }

    const list = getItem<Review[]>('REVIEWS', INITIAL_REVIEWS);
    const updated = list.map((r) => (r.id === id ? { ...r, reply: replyText } : r));
    setItem('REVIEWS', updated);
    return updated.find((r) => r.id === id) as Review;
  }
};

// ================= ARTICLES & EXPERTS API (MS SQL Server First) =================
export const ArticleService = {
  async getAll(): Promise<NewsArticle[]> {
    if (typeof fetch !== 'undefined') {
      try {
        const res = await fetch('/api/sql/articles', { cache: 'no-store' });
        if (res.ok) {
          const payload = await res.json() as { success?: boolean; data?: NewsArticle[] };
          if (payload?.success && Array.isArray(payload.data)) {
            try {
              setItem('ARTICLES', payload.data, false);
            } catch {}
            return payload.data;
          }
        }
      } catch (err) {
        console.warn('SQL ArticleService.getAll fallback:', err);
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
    const cleanData = stripUndefined(article);
    try {
      const res = await fetch('/api/sql/articles', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(cleanData)
      });
      const payload = await res.json().catch(() => ({})) as { success?: boolean; data?: NewsArticle; message?: string };
      if (res.ok && payload?.success && payload.data) {
        try {
          const list = getItem<NewsArticle[]>('ARTICLES', INITIAL_ARTICLES);
          setItem('ARTICLES', [payload.data, ...list.filter((a) => a.id !== payload.data!.id)]);
        } catch {}
        logAudit('CREATE_ARTICLE', 'ARTICLES', `Tạo bài viết: ${payload.data.title}`);
        return payload.data;
      }
      if (res.status !== 503 && res.status !== 404) {
        throw new Error(payload?.message || 'Không thể tạo bài viết trong SQL Server.');
      }
    } catch (err: any) {
      if (err?.message && !err.message.includes('Failed to fetch')) throw err;
    }

    const list = getItem<NewsArticle[]>('ARTICLES', INITIAL_ARTICLES);
    const item: NewsArticle = { id: `art-${Date.now()}`, ...cleanData };
    setItem('ARTICLES', [item, ...list]);
    return item;
  },

  async update(id: string, updates: Partial<NewsArticle>): Promise<NewsArticle> {
    const cleanUpdates = stripUndefined(updates);
    try {
      const res = await fetch(`/api/sql/articles/${encodeURIComponent(id)}`, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(cleanUpdates)
      });
      const payload = await res.json().catch(() => ({})) as { success?: boolean; data?: NewsArticle; message?: string };
      if (res.ok && payload?.success && payload.data) {
        try {
          const list = getItem<NewsArticle[]>('ARTICLES', INITIAL_ARTICLES);
          setItem('ARTICLES', list.map((a) => (a.id === id ? payload.data! : a)));
        } catch {}
        logAudit('UPDATE_ARTICLE', 'ARTICLES', `Cập nhật bài viết ${id}`);
        return payload.data;
      }
      if (res.status !== 503 && res.status !== 404) {
        throw new Error(payload?.message || 'Không thể cập nhật bài viết trong SQL Server.');
      }
    } catch (err: any) {
      if (err?.message && !err.message.includes('Failed to fetch')) throw err;
    }

    const list = getItem<NewsArticle[]>('ARTICLES', INITIAL_ARTICLES);
    const updated = list.map((a) => (a.id === id ? { ...a, ...cleanUpdates } : a));
    setItem('ARTICLES', updated);
    return updated.find((a) => a.id === id) as NewsArticle;
  },

  async delete(id: string): Promise<boolean> {
    try {
      const res = await fetch(`/api/sql/articles/${encodeURIComponent(id)}`, { method: 'DELETE' });
      if (res.ok) {
        try {
          const list = getItem<NewsArticle[]>('ARTICLES', INITIAL_ARTICLES);
          setItem('ARTICLES', list.filter((a) => a.id !== id));
        } catch {}
        logAudit('DELETE_ARTICLE', 'ARTICLES', `Xóa bài viết ${id}`);
        return true;
      }
      if (res.status !== 503 && res.status !== 404) {
        const payload = await res.json().catch(() => ({})) as { message?: string };
        throw new Error(payload?.message || 'Không thể xóa bài viết trong SQL Server.');
      }
    } catch (err: any) {
      if (err?.message && !err.message.includes('Failed to fetch')) throw err;
    }

    const list = getItem<NewsArticle[]>('ARTICLES', INITIAL_ARTICLES);
    setItem('ARTICLES', list.filter((a) => a.id !== id));
    return true;
  }
};

export const ExpertService = {
  async getAll(): Promise<MedicalExpert[]> {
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
    return INITIAL_VACCINES;
  },

  async updateStock(vaccineId: string, centerId: string, newStock: number): Promise<Vaccine> {
    const found = INITIAL_VACCINES.find((v) => v.id === vaccineId) || INITIAL_VACCINES[0];
    return {
      ...found,
      stockByCenter: { ...found.stockByCenter, [centerId]: newStock }
    };
  }
};

// ================= SYSTEM & ADMIN SETTINGS (MS SQL Server First) =================
export const SystemService = {
  async getHomeSections(): Promise<HomeSectionConfig[]> {
    if (typeof fetch !== 'undefined') {
      try {
        const res = await fetch('/api/sql/system/home-sections', { cache: 'no-store' });
        if (res.ok) {
          const payload = await res.json() as { success?: boolean; found?: boolean; data?: HomeSectionConfig[] | null };
          if (payload?.success && payload.found && Array.isArray(payload.data)) {
            const sorted = [...payload.data].sort((a, b) => a.order - b.order);
            try {
              setItem('HOME_SECTIONS', sorted, false);
            } catch {}
            return sorted;
          }
        }
      } catch (e) {
        console.warn('SQL getHomeSections fallback:', e);
      }
    }
    return getItem<HomeSectionConfig[]>('HOME_SECTIONS', INITIAL_HOME_SECTIONS).sort(
      (a, b) => a.order - b.order
    );
  },

  async saveHomeSections(sections: HomeSectionConfig[]): Promise<void> {
    try {
      const res = await fetch('/api/sql/system/home-sections', {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ sections })
      });
      if (res.ok) {
        setItem('HOME_SECTIONS', sections);
        logAudit('UPDATE_HOME_CONFIG', 'SYSTEM', 'Cập nhật bố cục trang chủ');
        return;
      }
      if (res.status !== 503 && res.status !== 404) {
        const payload = await res.json().catch(() => ({})) as { message?: string };
        throw new Error(payload?.message || 'Không thể lưu cấu hình trang chủ vào SQL Server.');
      }
    } catch (err: any) {
      if (err?.message && !err.message.includes('Failed to fetch')) throw err;
    }
    setItem('HOME_SECTIONS', sections);
  },

  async getSettings(): Promise<SystemSetting> {
    if (typeof fetch !== 'undefined') {
      try {
        const res = await fetch('/api/sql/system/settings', { cache: 'no-store' });
        if (res.ok) {
          const payload = await res.json() as { success?: boolean; found?: boolean; data?: SystemSetting | null };
          if (payload?.success && payload.found && payload.data) {
            try {
              setItem('SYSTEM_SETTINGS', payload.data, false);
            } catch {}
            return payload.data;
          }
        }
      } catch (e) {
        console.warn('SQL getSettings fallback:', e);
      }
    }
    return getItem<SystemSetting>('SYSTEM_SETTINGS', INITIAL_SYSTEM_SETTINGS);
  },

  async saveSettings(settings: SystemSetting): Promise<void> {
    try {
      const res = await fetch('/api/sql/system/settings', {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(settings)
      });
      if (res.ok) {
        setItem('SYSTEM_SETTINGS', settings);
        logAudit('UPDATE_SYSTEM_SETTINGS', 'SYSTEM', 'Cập nhật cài đặt hệ thống toàn cục');
        return;
      }
      if (res.status !== 503 && res.status !== 404) {
        const payload = await res.json().catch(() => ({})) as { message?: string };
        throw new Error(payload?.message || 'Không thể lưu cài đặt hệ thống vào SQL Server.');
      }
    } catch (err: any) {
      if (err?.message && !err.message.includes('Failed to fetch')) throw err;
    }
    setItem('SYSTEM_SETTINGS', settings);
  },

  async getAuditLogs(): Promise<AuditLog[]> {
    if (typeof fetch !== 'undefined') {
      try {
        const res = await fetch('/api/sql/system/audit-logs', { cache: 'no-store' });
        if (res.ok) {
          const payload = await res.json() as { success?: boolean; data?: AuditLog[] };
          if (payload?.success && Array.isArray(payload.data)) {
            return payload.data;
          }
        }
      } catch (err) {
        console.warn('SQL getAuditLogs fallback:', err);
      }
    }
    return getItem<AuditLog[]>('AUDIT_LOGS', INITIAL_AUDIT_LOGS);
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
