/**
 * Tự sinh logo SVG cho từng cơ sở y tế (hình tròn hoặc hình khiên, màu sắc riêng biệt,
 * chữ viết tắt tên cơ sở + biểu tượng chữ thập y tế).
 * Đảm bảo không dùng logo thật của bất kỳ bệnh viện nào theo đúng quy chuẩn.
 */

const PALETTES = [
  { bg: '#1A73E8', accent: '#60A5FA', light: '#EAF2FE', text: '#FFFFFF', isShield: false },
  { bg: '#0D9488', accent: '#2DD4BF', light: '#CCFBF1', text: '#FFFFFF', isShield: true },
  { bg: '#7C3AED', accent: '#A78BFA', light: '#EDE9FE', text: '#FFFFFF', isShield: false },
  { bg: '#2563EB', accent: '#38BDF8', light: '#DBEAFE', text: '#FFFFFF', isShield: true },
  { bg: '#059669', accent: '#34D399', light: '#D1FAE5', text: '#FFFFFF', isShield: false },
  { bg: '#EA580C', accent: '#FB923C', light: '#FFEDD5', text: '#FFFFFF', isShield: true },
  { bg: '#4F46E5', accent: '#818CF8', light: '#EEF2FF', text: '#FFFFFF', isShield: false },
  { bg: '#0891B2', accent: '#22D3EE', light: '#CFFAFE', text: '#FFFFFF', isShield: true },
  { bg: '#DC2626', accent: '#F87171', light: '#FEE2E2', text: '#FFFFFF', isShield: false },
  { bg: '#D97706', accent: '#FBBF24', light: '#FEF3C7', text: '#FFFFFF', isShield: true }
];

export function getFacilityInitials(name: string): string {
  // Bỏ các từ tiền tố thông dụng như "Bệnh viện", "Phòng khám", "Trung tâm"
  const cleanName = name
    .replace(/^(Bệnh viện|Phòng khám|Trung tâm|Viện)\s+(Đa khoa\s+|Quốc tế\s+|Chuyên khoa\s+)?/i, '')
    .trim();

  const words = cleanName.split(/\s+/).filter(Boolean);
  if (words.length === 0) return 'MB';
  if (words.length === 1) return words[0].slice(0, 2).toUpperCase();
  return (words[0][0] + words[words.length - 1][0]).toUpperCase();
}

export function generateFacilityLogoSvg(name: string, index = 0): string {
  const initials = getFacilityInitials(name);
  const theme = PALETTES[Math.abs(index) % PALETTES.length];

  const svg = `
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 160 160" width="160" height="160">
  <defs>
    <linearGradient id="grad-${index}" x1="0%" y1="0%" x2="100%" y2="100%">
      <stop offset="0%" stop-color="${theme.bg}" />
      <stop offset="100%" stop-color="${theme.accent}" />
    </linearGradient>
    <filter id="shadow-${index}" x="-10%" y="-10%" width="120%" height="120%">
      <feDropShadow dx="0" dy="2" stdDeviation="3" flood-opacity="0.15" />
    </filter>
  </defs>

  ${
    theme.isShield
      ? `<path d="M80 15 C115 15, 142 32, 142 68 C142 110, 105 138, 80 148 C55 138, 18 110, 18 68 C18 32, 45 15, 80 15 Z" fill="url(#grad-${index})" filter="url(#shadow-${index})" />`
      : `<circle cx="80" cy="80" r="66" fill="url(#grad-${index})" filter="url(#shadow-${index})" />`
  }

  <!-- White medical badge backing -->
  <circle cx="80" cy="80" r="48" fill="#FFFFFF" fill-opacity="0.18" />

  <!-- Medical Cross Accent Icon -->
  <g transform="translate(80, 52) scale(0.65)" fill="${theme.text}">
    <rect x="-4" y="-14" width="8" height="28" rx="2" />
    <rect x="-14" y="-4" width="28" height="8" rx="2" />
  </g>

  <!-- Facility Name Initials -->
  <text
    x="80"
    y="108"
    font-family="-apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif"
    font-size="28"
    font-weight="800"
    letter-spacing="1"
    fill="${theme.text}"
    text-anchor="middle"
    dominant-baseline="middle"
  >${initials}</text>
</svg>
`.trim();

  return `data:image/svg+xml;utf8,${encodeURIComponent(svg)}`;
}
