/**
 * Bộ sưu tập ảnh thực tế có bản quyền miễn phí từ Unsplash dành cho MediBook.
 * Đã cấu hình tối ưu kích thước, crop khuôn mặt và nén webp/jpeg tự động.
 */

const AVATAR_PARAMS = '?auto=format&fit=crop&crop=faces&w=400&h=400&q=75';
const COVER_PARAMS = '?auto=format&fit=crop&w=1200&h=600&q=75';
const GALLERY_PARAMS = '?auto=format&fit=crop&w=800&q=75';

// ================= BÁC SĨ NAM =================
export const DOCTOR_PHOTOS_MALE: string[] = [
  `https://images.unsplash.com/photo-1645066928295-2506defde470${AVATAR_PARAMS}`,
  `https://images.unsplash.com/photo-1642975967602-653d378f3b5b${AVATAR_PARAMS}`,
  `https://images.unsplash.com/photo-1612349316228-5942a9b489c2${AVATAR_PARAMS}`,
  `https://images.unsplash.com/photo-1622902046580-2b47f47f5471${AVATAR_PARAMS}`,
  `https://images.unsplash.com/photo-1612531386530-97286d97c2d2${AVATAR_PARAMS}`,
  `https://images.unsplash.com/photo-1612276529731-4b21494e6d71${AVATAR_PARAMS}`,
];

// Bác sĩ Răng - Hàm - Mặt (nam)
export const DOCTOR_PHOTO_DENTIST = `https://images.unsplash.com/photo-1730597842283-943c7986ee2c${AVATAR_PARAMS}`;

// ================= BÁC SĨ NỮ =================
export const DOCTOR_PHOTOS_FEMALE: string[] = [
  `https://images.unsplash.com/photo-1659353888906-adb3e0041693${AVATAR_PARAMS}`,
  `https://images.unsplash.com/photo-1584432810601-6c7f27d2362b${AVATAR_PARAMS}`,
  `https://images.unsplash.com/photo-1758600587683-d86675a2f6e9${AVATAR_PARAMS}`,
  `https://images.unsplash.com/photo-1758691462651-611d730c5272${AVATAR_PARAMS}`,
  `https://images.unsplash.com/photo-1758600587839-56ba05596c69${AVATAR_PARAMS}`,
];

// ================= BÁC SĨ KHÔNG RÕ GIỚI TÍNH / DÙNG LINH HOẠT =================
export const DOCTOR_PHOTOS_NEUTRAL: string[] = [
  `https://images.unsplash.com/photo-1625134673337-519d4d10b313${AVATAR_PARAMS}`,
  `https://images.unsplash.com/photo-1758691463582-11aea602cd4a${AVATAR_PARAMS}`,
];

// Tổng hợp ảnh bác sĩ nổi bật (isFeaturedHome)
export const FEATURED_DOCTOR_PHOTOS = {
  male: DOCTOR_PHOTOS_MALE,
  female: DOCTOR_PHOTOS_FEMALE,
  dentist: DOCTOR_PHOTO_DENTIST,
  neutral: DOCTOR_PHOTOS_NEUTRAL
};

// ================= BỆNH VIỆN (COVER NGOẠI CẢNH) =================
export const HOSPITAL_COVERS: string[] = [
  `https://images.unsplash.com/photo-1587351021759-3e566b6af7cc${COVER_PARAMS}`,
  `https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d${COVER_PARAMS}`,
  `https://images.unsplash.com/photo-1586773860418-d37222d8fce3${COVER_PARAMS}`,
  `https://images.unsplash.com/photo-1538108149393-fbbd81895907${COVER_PARAMS}`,
  `https://images.unsplash.com/photo-1632833239869-a37e3a5806d2${COVER_PARAMS}`,
  `https://images.unsplash.com/photo-1579684385127-1ef15d508118${COVER_PARAMS}`,
  `https://images.unsplash.com/photo-1596541223130-5d31a73fb6c6${COVER_PARAMS}`,
  `https://images.unsplash.com/photo-1504813184591-01572f98c85f${COVER_PARAMS}`,
  `https://images.unsplash.com/photo-1629909613654-28e377c37b09${COVER_PARAMS}`,
];

// ================= PHÒNG KHÁM (COVER NỘI THẤT / SẢNH CHỜ) =================
export const CLINIC_COVERS: string[] = [
  `https://images.unsplash.com/photo-1629909615184-74f495363b67${COVER_PARAMS}`,
  `https://images.unsplash.com/photo-1516549655169-df83a0774514${COVER_PARAMS}`,
  `https://images.unsplash.com/photo-1512678080530-7760d81faba6${COVER_PARAMS}`,
  `https://images.unsplash.com/photo-1666214280557-f1b5022eb634${COVER_PARAMS}`,
  `https://images.unsplash.com/photo-1666214280391-8ff5bd3c0bf0${COVER_PARAMS}`,
  `https://images.unsplash.com/photo-1631217868264-e5b90bb7e133${COVER_PARAMS}`,
  `https://images.unsplash.com/photo-1519494080410-f9aa76cb4283${COVER_PARAMS}`,
];

// Cover phòng khám Răng - Hàm - Mặt / Nha khoa chuyên biệt
export const CLINIC_COVER_DENTAL = `https://images.unsplash.com/photo-1606811841689-23dfddce3e95${COVER_PARAMS}`;

// ================= GALLERY CHI TIẾT CƠ SỞ (7 ẢNH XOAY VÒNG) =================
export const GALLERY_BASE_PHOTOS: string[] = [
  `https://images.unsplash.com/photo-1629909613654-28e377c37b09${GALLERY_PARAMS}`,
  `https://images.unsplash.com/photo-1631217868264-e5b90bb7e133${GALLERY_PARAMS}`,
  `https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d${GALLERY_PARAMS}`,
  `https://images.unsplash.com/photo-1587351021759-3e566b6af7cc${GALLERY_PARAMS}`,
  `https://images.unsplash.com/photo-1516549655169-df83a0774514${GALLERY_PARAMS}`,
  `https://images.unsplash.com/photo-1512678080530-7760d81faba6${GALLERY_PARAMS}`,
  `https://images.unsplash.com/photo-1666214280557-f1b5022eb634${GALLERY_PARAMS}`,
];

/**
 * Sinh bộ sưu tập 6 ảnh cho cơ sở: 1 ảnh cover + 5 ảnh luân phiên từ mảng GALLERY_BASE_PHOTOS
 */
export function buildFacilityGallery(coverUrl: string, seedIndex: number): string[] {
  const result: string[] = [coverUrl];
  const total = GALLERY_BASE_PHOTOS.length;
  for (let i = 0; i < 5; i++) {
    const photo = GALLERY_BASE_PHOTOS[(seedIndex + i) % total];
    if (photo !== coverUrl && !result.includes(photo)) {
      result.push(photo);
    } else {
      // Chọn ảnh kế tiếp để tránh trùng
      const nextPhoto = GALLERY_BASE_PHOTOS[(seedIndex + i + 1) % total];
      result.push(nextPhoto);
    }
  }
  return result.slice(0, 6);
}
