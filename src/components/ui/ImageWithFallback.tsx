import React, { useState } from 'react';
import { Building2, Stethoscope } from 'lucide-react';

interface ImageWithFallbackProps extends React.ImgHTMLAttributes<HTMLImageElement> {
  fallbackType?: 'doctor' | 'facility' | 'article' | 'general';
  fallbackText?: string;
}

export const ImageWithFallback: React.FC<ImageWithFallbackProps> = ({
  src,
  alt = '',
  className = '',
  fallbackType = 'general',
  fallbackText,
  ...props
}) => {
  const [hasError, setHasError] = useState(false);
  const [isLoaded, setIsLoaded] = useState(false);

  // Extract initial for doctor fallback circle
  const getDoctorInitial = () => {
    const raw = fallbackText || alt;
    if (!raw) return 'BS';
    const cleaned = raw.replace(/^(PGS\.|TS\.|ThS\.|BS\.|CKI|CKII|GS\.)\s*/gi, '').trim();
    const parts = cleaned.split(/\s+/).filter(Boolean);
    const lastWord = parts[parts.length - 1] || 'B';
    return lastWord.charAt(0).toUpperCase();
  };

  const validSrc = Boolean(src && typeof src === 'string' && src.trim().length > 0);

  if (hasError || !validSrc) {
    if (fallbackType === 'doctor') {
      return (
        <div
          className={`flex items-center justify-center bg-[#EAF2FE] text-[#1A73E8] font-bold select-none overflow-hidden ${className}`}
          style={{ minWidth: '40px', minHeight: '40px' }}
        >
          <span className="text-xl sm:text-2xl tracking-wider">{getDoctorInitial()}</span>
        </div>
      );
    }

    if (fallbackType === 'facility') {
      return (
        <div
          className={`flex flex-col items-center justify-center bg-gradient-to-br from-blue-50 via-sky-50 to-indigo-100 text-slate-400 p-3 overflow-hidden ${className}`}
        >
          <Building2 className="w-8 h-8 text-[#1A73E8]/60 mb-1" />
          {fallbackText && (
            <span className="text-[11px] text-center text-slate-500 line-clamp-1 px-1 font-medium">
              {fallbackText}
            </span>
          )}
        </div>
      );
    }

    return (
      <div
        className={`flex flex-col items-center justify-center bg-slate-100 text-slate-400 p-2 overflow-hidden ${className}`}
      >
        <Stethoscope className="w-6 h-6 text-slate-300 mb-1" />
        {fallbackText && (
          <span className="text-[11px] text-center text-slate-500 line-clamp-1 px-1 font-medium">
            {fallbackText}
          </span>
        )}
      </div>
    );
  }

  // Preserve object-fit and position while wrapping in a shimmer skeleton container
  const isCircle = className.includes('rounded-full');
  const roundedClass = isCircle ? 'rounded-full' : className.includes('rounded-') ? '' : 'rounded-none';

  return (
    <div className={`relative isolate overflow-hidden ${className} ${roundedClass}`}>
      {/* Skeleton Shimmer while loading */}
      {!isLoaded && (
        <div className="absolute inset-0 bg-slate-200/80 animate-pulse z-0" />
      )}
      <img
        src={src}
        alt={alt}
        className={`w-full h-full ${className.includes('object-contain') ? 'object-contain' : 'object-cover'} ${className.includes('object-top') ? 'object-top' : ''} transition-opacity duration-300 ${isLoaded ? 'opacity-100' : 'opacity-0'} relative z-1`}
        referrerPolicy="no-referrer"
        loading="lazy"
        onLoad={() => setIsLoaded(true)}
        onError={() => setHasError(true)}
        {...props}
      />
    </div>
  );
};
