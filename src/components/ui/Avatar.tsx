import React, { useState } from 'react';

export interface AvatarProps {
  src?: string | null;
  name?: string;
  alt?: string;
  size?: number | 'xs' | 'sm' | 'md' | 'lg' | 'xl' | '2xl';
  className?: string;
  ringColor?: string;
}

const SIZE_MAP: Record<string, number> = {
  xs: 24,
  sm: 28,
  md: 40,
  lg: 48,
  xl: 64,
  '2xl': 96
};

export const Avatar: React.FC<AvatarProps> = ({
  src,
  name,
  alt = '',
  size = 'md',
  className = '',
  ringColor
}) => {
  const [hasError, setHasError] = useState(false);
  const px = typeof size === 'number' ? size : SIZE_MAP[size] || 40;
  
  // Extract user initials
  const displayName = (name || alt || 'U').trim();
  const parts = displayName.split(/\s+/).filter(Boolean);
  const initial = parts.length > 0
    ? (parts[parts.length - 1] || 'U').charAt(0).toUpperCase()
    : 'U';

  const validSrc = src && typeof src === 'string' && src.trim().length > 0 && !src.startsWith('data:,');

  if (!validSrc || hasError) {
    return (
      <div
        className={`rounded-full bg-[#EAF2FE] text-[#1A73E8] font-bold flex items-center justify-center select-none shrink-0 border border-blue-200/60 shadow-2xs ${className}`}
        style={{
          width: `${px}px`,
          height: `${px}px`,
          fontSize: `${Math.max(10, Math.round(px * 0.4))}px`
        }}
        title={displayName}
      >
        {initial}
      </div>
    );
  }

  return (
    <img
      src={src}
      alt={alt || name || 'Avatar'}
      className={`rounded-full object-cover shrink-0 select-none ${className}`}
      style={{
        width: `${px}px`,
        height: `${px}px`
      }}
      referrerPolicy="no-referrer"
      loading="lazy"
      onError={() => setHasError(true)}
    />
  );
};
