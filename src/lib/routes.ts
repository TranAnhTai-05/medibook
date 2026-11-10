/**
 * MediBook Route Helpers & URL Normalization
 * Quy chuẩn tập trung mọi đường dẫn trong hệ thống để tránh lỗi gõ nhầm và 404
 */
import { FacilityType } from '../types';

export function normalizeFacilityType(
  type: FacilityType | 'benh-vien' | 'phong-kham' | 'tiem-chung' | string
): 'benh-vien' | 'phong-kham' | 'tiem-chung' {
  if (type === 'HOSPITAL' || type === 'benh-vien') return 'benh-vien';
  if (type === 'CLINIC' || type === 'phong-kham') return 'phong-kham';
  if (type === 'VACCINATION' || type === 'tiem-chung') return 'tiem-chung';
  return 'benh-vien';
}

/**
 * 1. doctorDetail(slug) → /dat-kham/bac-si/:slug
 */
export function doctorDetail(slug: string): string {
  return `/dat-kham/bac-si/${slug}`;
}

/**
 * 2. doctorBooking(slug, params?) → /dat-kham/bac-si/:slug/dat-kham?date=&time=
 */
export function doctorBooking(
  slug: string,
  params?: { date?: string; time?: string }
): string {
  const searchParams = new URLSearchParams();
  if (params?.date) searchParams.set('date', params.date);
  if (params?.time) searchParams.set('time', params.time);
  const qs = searchParams.toString();
  return `/dat-kham/bac-si/${slug}/dat-kham${qs ? `?${qs}` : ''}`;
}

/**
 * 3. facilityDetail(type, slug) → /dat-kham/{benh-vien|phong-kham|tiem-chung}/:slug
 */
export function facilityDetail(
  type: FacilityType | 'benh-vien' | 'phong-kham' | 'tiem-chung' | string,
  slug: string
): string {
  const loai = normalizeFacilityType(type);
  return `/dat-kham/${loai}/${slug}`;
}

/**
 * 4. facilityBooking(type, slug, params?) → /dat-kham/{benh-vien|phong-kham|tiem-chung}/:slug/dat-kham
 */
export function facilityBooking(
  type: FacilityType | 'benh-vien' | 'phong-kham' | 'tiem-chung' | string,
  slug: string,
  params?: { date?: string; time?: string; serviceId?: string }
): string {
  const loai = normalizeFacilityType(type);
  const searchParams = new URLSearchParams();
  if (params?.date) searchParams.set('date', params.date);
  if (params?.time) searchParams.set('time', params.time);
  if (params?.serviceId) searchParams.set('serviceId', params.serviceId);
  const qs = searchParams.toString();
  return `/dat-kham/${loai}/${slug}/dat-kham${qs ? `?${qs}` : ''}`;
}

/**
 * 5. bookingSuccess(code) → /dat-kham/phieu-kham/:code
 */
export function bookingSuccess(code: string): string {
  return `/dat-kham/phieu-kham/${code}`;
}

/**
 * 6. searchPage(type, query?) → /dat-kham/{loai}/tim-kiem
 */
export function searchPage(
  type: 'bac-si' | 'benh-vien' | 'phong-kham' | 'tiem-chung' | string,
  query?: Record<string, string | number | boolean | undefined | null>
): string {
  const loai =
    type === 'HOSPITAL'
      ? 'benh-vien'
      : type === 'CLINIC'
      ? 'phong-kham'
      : type === 'VACCINATION'
      ? 'tiem-chung'
      : type;

  const searchParams = new URLSearchParams();
  if (query) {
    Object.entries(query).forEach(([k, v]) => {
      if (v !== undefined && v !== null && v !== '') {
        searchParams.set(k, String(v));
      }
    });
  }
  const qs = searchParams.toString();
  return `/dat-kham/${loai}/tim-kiem${qs ? `?${qs}` : ''}`;
}

/**
 * Danh mục đặt khám chính (/dat-kham/bac-si, /dat-kham/benh-vien, v.v.)
 */
export function bookingCategory(
  type: 'bac-si' | 'benh-vien' | 'phong-kham' | 'tiem-chung' | string
): string {
  const loai =
    type === 'HOSPITAL'
      ? 'benh-vien'
      : type === 'CLINIC'
      ? 'phong-kham'
      : type === 'VACCINATION'
      ? 'tiem-chung'
      : type;
  return `/dat-kham/${loai}`;
}

/**
 * Tập hợp toàn bộ đối tượng ROUTES để sử dụng đồng bộ
 */
export const ROUTES = {
  home: () => '/',

  // Required core methods:
  doctorDetail,
  doctorBooking,
  facilityDetail,
  facilityBooking,
  bookingSuccess,
  searchPage,
  bookingCategory,

  // Public features & static pages:
  onlineConsult: () => '/tu-van-truc-tuyen',
  medicalAssistant: () => '/tro-ly-y-khoa',
  newsList: () => '/tin-tuc',
  newsDetail: (slug: string) => `/tin-tuc/${slug}`,
  expertProfile: (slug: string) => `/hoi-dong-chuyen-mon/${slug}`,
  about: () => '/gioi-thieu',
  contact: () => '/lien-he',
  faq: () => '/cau-hoi-thuong-gap',
  terms: () => '/dieu-khoan-su-dung',
  privacy: () => '/chinh-sach-bao-mat',
  dispute: () => '/giai-quyet-khieu-nai',
  career: () => '/tuyen-dung',
  login: () => '/dang-nhap',
  register: () => '/dang-ky',

  // Patient account portal:
  accountOverview: () => '/tai-khoan',
  accountAppointments: () => '/tai-khoan/lich-kham',
  accountProfiles: () => '/tai-khoan/ho-so',
  accountHealth: () => '/tai-khoan/suc-khoe',
  accountFavorites: () => '/tai-khoan/yeu-thich',
  accountSettings: () => '/tai-khoan/cai-dat',

  // Doctor clinical portal:
  doctorPortal: () => '/bac-si-portal',
  doctorSchedule: () => '/bac-si-portal/cau-hinh-lich',
  doctorAppointments: () => '/bac-si-portal/lich-kham',
  doctorStats: () => '/bac-si-portal/thong-ke',

  // SaaS Admin portal:
  adminDashboard: () => '/admin',
  adminAppointments: () => '/admin/lich-kham',
  adminDoctors: () => '/admin/bac-si',
  adminFacilities: () => '/admin/co-so-y-te',
  adminSpecialties: () => '/admin/chuyen-khoa',
  adminNews: () => '/admin/tin-tuc',
  adminReviews: () => '/admin/danh-gia',
  adminHomeConfig: () => '/admin/trang-chu',
  adminSettings: () => '/admin/cai-dat',

  // Dev tools
  devRoutes: () => '/dev/routes'
};
