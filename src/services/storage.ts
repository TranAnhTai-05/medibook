import { INITIAL_SPECIALTIES } from '../data/specialties';
import { INITIAL_FACILITIES } from '../data/facilities';
import { INITIAL_DOCTORS } from '../data/doctors';
import { INITIAL_ARTICLES } from '../data/articles';
import { INITIAL_EXPERTS } from '../data/experts';
import { INITIAL_USERS, INITIAL_PATIENT_PROFILES } from '../data/users';
import { INITIAL_APPOINTMENTS } from '../data/appointments';
import { INITIAL_REVIEWS } from '../data/reviews';
import { INITIAL_VACCINES } from '../data/vaccines';
import { INITIAL_HOME_SECTIONS, INITIAL_SYSTEM_SETTINGS, INITIAL_FAQS, INITIAL_AUDIT_LOGS } from '../data/system';

export const DATA_VERSION = 'medibook_v7_113_hospitals';

export const STORAGE_KEYS = {
  VERSION: 'medibook_data_version',
  SPECIALTIES: 'medibook_specialties_v1',
  FACILITIES: 'medibook_facilities_v1',
  DOCTORS: 'medibook_doctors_v1',
  DELETED_DOCTORS: 'medibook_deleted_doctors_v1',
  ARTICLES: 'medibook_articles_v1',
  EXPERTS: 'medibook_experts_v1',
  USERS: 'medibook_users_v1',
  PATIENT_PROFILES: 'medibook_patient_profiles_v1',
  APPOINTMENTS: 'medibook_appointments_v1',
  REVIEWS: 'medibook_reviews_v1',
  VACCINES: 'medibook_vaccines_v1',
  HOME_SECTIONS: 'medibook_home_sections_v1',
  SYSTEM_SETTINGS: 'medibook_system_settings_v1',
  FAQS: 'medibook_faqs_v1',
  AUDIT_LOGS: 'medibook_audit_logs_v1',
  CURRENT_USER: 'medibook_auth_user_v1',
  CONSULTATIONS: 'medibook_consultations_v1'
} as const;

const INITIAL_DATA_MAP: Record<string, any> = {
  [STORAGE_KEYS.SPECIALTIES]: INITIAL_SPECIALTIES,
  [STORAGE_KEYS.FACILITIES]: INITIAL_FACILITIES,
  [STORAGE_KEYS.DOCTORS]: INITIAL_DOCTORS,
  [STORAGE_KEYS.ARTICLES]: INITIAL_ARTICLES,
  [STORAGE_KEYS.EXPERTS]: INITIAL_EXPERTS,
  [STORAGE_KEYS.USERS]: INITIAL_USERS,
  [STORAGE_KEYS.PATIENT_PROFILES]: INITIAL_PATIENT_PROFILES,
  [STORAGE_KEYS.APPOINTMENTS]: INITIAL_APPOINTMENTS,
  [STORAGE_KEYS.REVIEWS]: INITIAL_REVIEWS,
  [STORAGE_KEYS.VACCINES]: INITIAL_VACCINES,
  [STORAGE_KEYS.HOME_SECTIONS]: INITIAL_HOME_SECTIONS,
  [STORAGE_KEYS.SYSTEM_SETTINGS]: INITIAL_SYSTEM_SETTINGS,
  [STORAGE_KEYS.FAQS]: INITIAL_FAQS,
  [STORAGE_KEYS.AUDIT_LOGS]: INITIAL_AUDIT_LOGS,
};

/**
 * Đặt lại toàn bộ dữ liệu mẫu trong localStorage về mặc định và cập nhật DATA_VERSION.
 */
export function resetStorageToDefault(): void {
  if (typeof window === 'undefined') return;

  try {
    localStorage.setItem(STORAGE_KEYS.VERSION, DATA_VERSION);
    localStorage.setItem(STORAGE_KEYS.SPECIALTIES, JSON.stringify(INITIAL_SPECIALTIES));
    localStorage.setItem(STORAGE_KEYS.FACILITIES, JSON.stringify(INITIAL_FACILITIES));
    localStorage.setItem(STORAGE_KEYS.DOCTORS, JSON.stringify(INITIAL_DOCTORS));
    localStorage.setItem(STORAGE_KEYS.ARTICLES, JSON.stringify(INITIAL_ARTICLES));
    localStorage.setItem(STORAGE_KEYS.EXPERTS, JSON.stringify(INITIAL_EXPERTS));
    localStorage.setItem(STORAGE_KEYS.USERS, JSON.stringify(INITIAL_USERS));
    localStorage.setItem(STORAGE_KEYS.PATIENT_PROFILES, JSON.stringify(INITIAL_PATIENT_PROFILES));
    localStorage.setItem(STORAGE_KEYS.APPOINTMENTS, JSON.stringify(INITIAL_APPOINTMENTS));
    localStorage.setItem(STORAGE_KEYS.REVIEWS, JSON.stringify(INITIAL_REVIEWS));
    localStorage.setItem(STORAGE_KEYS.VACCINES, JSON.stringify(INITIAL_VACCINES));
    localStorage.setItem(STORAGE_KEYS.HOME_SECTIONS, JSON.stringify(INITIAL_HOME_SECTIONS));
    localStorage.setItem(STORAGE_KEYS.SYSTEM_SETTINGS, JSON.stringify(INITIAL_SYSTEM_SETTINGS));
    localStorage.setItem(STORAGE_KEYS.FAQS, JSON.stringify(INITIAL_FAQS));
    localStorage.setItem(STORAGE_KEYS.AUDIT_LOGS, JSON.stringify(INITIAL_AUDIT_LOGS));
  } catch (err) {
    console.error('Lỗi khi ghi dữ liệu mẫu vào localStorage:', err);
  }
}

/**
 * Kiểm tra DATA_VERSION hoặc nếu dữ liệu cốt lõi bị rỗng/thiếu thì tự động seed lại.
 */
export function ensureStorageInitialized(): void {
  if (typeof window === 'undefined') return;

  try {
    const currentVersion = localStorage.getItem(STORAGE_KEYS.VERSION);
    const rawDoctors = localStorage.getItem(STORAGE_KEYS.DOCTORS);
    const rawSpecialties = localStorage.getItem(STORAGE_KEYS.SPECIALTIES);
    const rawFacilities = localStorage.getItem(STORAGE_KEYS.FACILITIES);

    let isDoctorsEmpty = false;
    let isSpecialtiesEmpty = false;
    let isFacilitiesEmpty = false;

    try {
      isDoctorsEmpty = !rawDoctors || JSON.parse(rawDoctors).length === 0;
      isSpecialtiesEmpty = !rawSpecialties || JSON.parse(rawSpecialties).length === 0;
      isFacilitiesEmpty = !rawFacilities || JSON.parse(rawFacilities).length === 0;
    } catch {
      isDoctorsEmpty = true;
      isSpecialtiesEmpty = true;
      isFacilitiesEmpty = true;
    }

    if (
      currentVersion !== DATA_VERSION ||
      isDoctorsEmpty ||
      isSpecialtiesEmpty ||
      isFacilitiesEmpty
    ) {
      resetStorageToDefault();
    }
  } catch (err) {
    console.error('Lỗi khởi tạo storage:', err);
  }
}

// Khởi chạy ngay khi module được nạp
ensureStorageInitialized();

export function getItem<T>(key: keyof typeof STORAGE_KEYS, defaultValue: T): T {
  if (typeof window === 'undefined') return defaultValue;

  const storageKey = STORAGE_KEYS[key];
  try {
    const raw = localStorage.getItem(storageKey);
    if (!raw) {
      // Nếu chưa có, nạp dữ liệu mẫu ban đầu nếu có
      if (INITIAL_DATA_MAP[storageKey]) {
        const initial = INITIAL_DATA_MAP[storageKey];
        localStorage.setItem(storageKey, JSON.stringify(initial));
        return initial as T;
      }
      return defaultValue;
    }

    const parsed = JSON.parse(raw);
    // Nếu dữ liệu dạng mảng nhưng rỗng, khôi phục từ initial nếu có
    if (Array.isArray(parsed) && parsed.length === 0 && INITIAL_DATA_MAP[storageKey] && INITIAL_DATA_MAP[storageKey].length > 0) {
      const initial = INITIAL_DATA_MAP[storageKey];
      localStorage.setItem(storageKey, JSON.stringify(initial));
      return initial as T;
    }

    return parsed;
  } catch (err) {
    console.error(`Lỗi đọc key ${key} từ localStorage:`, err);
    return INITIAL_DATA_MAP[storageKey] || defaultValue;
  }
}

export function setItem<T>(key: keyof typeof STORAGE_KEYS, value: T, notify = true): void {
  if (typeof window === 'undefined') return;

  try {
    localStorage.setItem(STORAGE_KEYS[key], JSON.stringify(value));
    if (notify) {
      window.dispatchEvent(new CustomEvent('medibook:storage_updated', { detail: { key, value } }));
    }
  } catch (e: any) {
    console.error('Storage error', e);
    if (e.name === 'QuotaExceededError' || e.code === 22) {
      const quotaErr = new Error('Bộ nhớ trình duyệt đã đầy, hãy dùng link ảnh thay vì tải ảnh nặng.');
      quotaErr.name = 'QuotaExceededError';
      throw quotaErr;
    }
    throw e;
  }
}

export const resetToInitialData = resetStorageToDefault;
export const initializeStorage = ensureStorageInitialized;
