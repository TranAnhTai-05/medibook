import React, { useState } from 'react';
import { Check } from 'lucide-react';

export interface DoctorAvatarProps {
  src?: string;
  alt?: string;
  name?: string;
  size?: number | 'xs' | 'sm' | 'md' | 'lg' | 'xl' | '2xl';
  isVerified?: boolean;
  className?: string;
  imageClassName?: string;
  badgeClassName?: string;
  onClick?: () => void;
}

const SIZE_PRESETS: Record<string, number> = {
  xs: 32,
  sm: 40,
  md: 64,
  lg: 96,
  xl: 120,
  '2xl': 144
};

/**
 * Rút trích chữ cái đại diện từ tên bác sĩ (bỏ danh xưng PGS, TS, BS...)
 */
export function getDoctorInitials(name?: string, alt?: string): string {
  const raw = name || alt || 'BS';
  const cleaned = raw.replace(/^(PGS\.|TS\.|ThS\.|BS\.|CKI|CKII|GS\.)\s*/gi, '').trim();
  const parts = cleaned.split(/\s+/).filter(Boolean);
  const lastWord = parts[parts.length - 1] || 'B';
  return lastWord.charAt(0).toUpperCase();
}

/**
 * Tối ưu hóa URL ảnh Unsplash để crop tập trung vào gương mặt
 */
export function optimizeDoctorPhotoUrl(url?: string): string {
  if (!url || typeof url !== 'string' || !url.trim()) return '';
  const trimmed = url.trim();
  if (trimmed.includes('images.unsplash.com')) {
    const baseUrl = trimmed.split('?')[0];
    return `${baseUrl}?auto=format&fit=crop&crop=faces&w=400&h=400&q=80`;
  }
  return trimmed;
}

export const DoctorAvatar: React.FC<DoctorAvatarProps> = ({
  src,
  alt = '',
  name,
  size = 120,
  isVerified = false,
  className = '',
  imageClassName = '',
  badgeClassName = '',
  onClick
}) => {
  const [hasError, setHasError] = useState(false);
  const [isLoaded, setIsLoaded] = useState(false);

  // Tính toán kích thước theo pixel
  const pixelSize = typeof size === 'number' ? size : SIZE_PRESETS[size] || 120;
  
  // Kích thước badge ≈ 23% avatar (120px -> ~28px; 96px -> ~22px; 64px -> ~16-18px; 40px -> ~14px)
  const badgeSize = Math.max(14, Math.round(pixelSize * 0.23));
  const checkIconSize = Math.max(8, Math.round(badgeSize * 0.55));
  const borderWidth = Math.max(2, Math.round(badgeSize * 0.12));
  
  const initials = getDoctorInitials(name, alt);
  const optimizedSrc = optimizeDoctorPhotoUrl(src);

  // Kích thước font chữ cái đầu
  const fontSize = Math.max(12, Math.round(pixelSize * 0.38));

  return (
    // Wrapper relative inline-block KHÔNG có overflow-hidden để badge không bị cắt
    <div
      className={`relative inline-block shrink-0 select-none ${onClick ? 'cursor-pointer' : ''} ${className}`}
      style={{ width: `${pixelSize}px`, height: `${pixelSize}px` }}
      onClick={onClick}
    >
      {/* Khối ảnh tròn có overflow-hidden */}
      <div
        className="w-full h-full rounded-full overflow-hidden bg-slate-100 border border-slate-200/90 shadow-2xs relative flex items-center justify-center"
      >
        {/* Skeleton shimmer khi đang tải */}
        {!hasError && optimizedSrc && !isLoaded && (
          <div className="absolute inset-0 bg-slate-200 animate-pulse z-0" />
        )}

        {/* Fallback khi không có ảnh hoặc ảnh bị lỗi */}
        {(!optimizedSrc || hasError) ? (
          <div
            className="w-full h-full flex items-center justify-center bg-[#EAF2FE] text-[#1A73E8] font-extrabold tracking-wider"
            style={{ fontSize: `${fontSize}px` }}
          >
            {initials}
          </div>
        ) : (
          <img
            src={optimizedSrc}
            alt={alt || name || 'Bác sĩ'}
            className={`w-full h-full object-cover transition-opacity duration-300 ${
              isLoaded ? 'opacity-100' : 'opacity-0'
            } ${imageClassName}`}
            // object-position: center 20% giúp khuôn mặt luôn căn đúng góc nhìn, không bị cắt trán
            style={{ objectPosition: 'center 20%' }}
            referrerPolicy="no-referrer"
            loading="lazy"
            onLoad={() => setIsLoaded(true)}
            onError={() => setHasError(true)}
          />
        )}
      </div>

      {/* Tích xanh xác thực là phần tử anh em đặt absolute, KHÔNG nằm trong khối overflow-hidden */}
      {isVerified && (
        <div
          className={`absolute z-10 rounded-full bg-[#1A73E8] text-white flex items-center justify-center shadow-md pointer-events-none ${badgeClassName}`}
          style={{
            bottom: '6%',
            right: '6%',
            width: `${badgeSize}px`,
            height: `${badgeSize}px`,
            border: `${borderWidth}px solid #FFFFFF`,
            boxShadow: '0 1px 3px rgba(0,0,0,0.2)'
          }}
          title="Bác sĩ đã xác thực chứng chỉ hành nghề"
          aria-label="Đã xác thực"
        >
          <Check
            className="text-white"
            style={{
              width: `${checkIconSize}px`,
              height: `${checkIconSize}px`,
              strokeWidth: 3.5
            }}
          />
        </div>
      )}
    </div>
  );
};
