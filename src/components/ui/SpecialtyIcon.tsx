import React from 'react';
import {
  Baby,
  Heart,
  Sparkles,
  Utensils,
  Bone,
  Shield,
  Activity,
  Zap,
  Scissors,
  Smile,
  Biohazard,
  Droplet,
  Pill,
  Brain,
  Wind,
  FlaskConical,
  Eye,
  Stethoscope,
  Apple,
  Leaf,
  Footprints,
  Umbrella,
  Headphones,
  Users,
  ShieldAlert,
  GitMerge,
  Gem,
  Waves,
  Scan,
  Cpu
} from 'lucide-react';

interface SpecialtyIconProps {
  iconName: string;
  name?: string;
  colorBg?: string;
  size?: number; // default 80
}

export const SpecialtyIcon: React.FC<SpecialtyIconProps> = ({
  iconName,
  name = '',
  colorBg = '#EAF2FE',
  size = 80
}) => {
  // Pastel organic blob SVG paths
  const blobPaths = [
    'M42.2,-64.1C53.7,-58.5,61.4,-45.5,67.8,-32C74.2,-18.5,79.2,-4.5,76.5,8.4C73.8,21.3,63.3,33.1,52.3,42.5C41.3,51.9,29.8,59,16.8,64.2C3.8,69.5,-10.7,73,-24.1,69.4C-37.5,65.8,-49.7,55.2,-58.4,42.4C-67,29.7,-72,14.8,-71.4,0.3C-70.8,-14.1,-64.6,-28.3,-55.1,-39.8C-45.7,-51.4,-33,-60.3,-19.7,-64.5C-6.5,-68.8,7.3,-68.4,21.5,-66.6C35.7,-64.8,50.3,-61.7,42.2,-64.1Z',
    'M45.7,-61.4C59.2,-54.3,70.2,-41.4,74.5,-26.3C78.8,-11.2,76.4,6.2,70.1,21.5C63.8,36.8,53.5,50,40.4,59.3C27.2,68.6,11.2,74,-3.8,75.9C-18.8,77.8,-32.8,76.1,-44.7,68.4C-56.6,60.7,-66.4,46.9,-71.5,31.8C-76.6,16.7,-77,0.3,-73.4,-14.8C-69.8,-29.9,-62.2,-43.7,-50.8,-51.2C-39.4,-58.7,-24.3,-60,-9.2,-60.1C5.8,-60.3,32.2,-68.5,45.7,-61.4Z'
  ];

  // Pick deterministic blob variation
  const blobPath = blobPaths[(iconName.charCodeAt(0) || 0) % blobPaths.length];

  const renderIcon = () => {
    const iconProps = { className: 'w-7 h-7 text-[#1A73E8]', strokeWidth: 2 };
    switch (iconName) {
      case 'baby': return <Baby {...iconProps} />;
      case 'female': return <Sparkles {...iconProps} />;
      case 'sparkles': return <Sparkles {...iconProps} />;
      case 'utensils': return <Utensils {...iconProps} />;
      case 'bone': return <Bone {...iconProps} />;
      case 'shield': return <Shield {...iconProps} />;
      case 'activity': return <Activity {...iconProps} />;
      case 'zap': return <Zap {...iconProps} />;
      case 'scissors': return <Scissors {...iconProps} />;
      case 'smile': return <Smile {...iconProps} />;
      case 'biohazard': return <Biohazard {...iconProps} />;
      case 'droplet':
      case 'drop': return <Droplet {...iconProps} />;
      case 'pill': return <Pill {...iconProps} />;
      case 'brain': return <Brain {...iconProps} />;
      case 'wind': return <Wind {...iconProps} />;
      case 'flask-conical': return <FlaskConical {...iconProps} />;
      case 'eye': return <Eye {...iconProps} />;
      case 'apple': return <Apple {...iconProps} />;
      case 'leaf': return <Leaf {...iconProps} />;
      case 'footprints': return <Footprints {...iconProps} />;
      case 'umbrella': return <Umbrella {...iconProps} />;
      case 'headset':
      case 'headphones': return <Headphones {...iconProps} />;
      case 'users': return <Users {...iconProps} />;
      case 'shield-alert':
      case 'shield-plus': return <ShieldAlert {...iconProps} />;
      case 'heart-pulse':
      case 'heart': return <Heart {...iconProps} />;
      case 'git-merge': return <GitMerge {...iconProps} />;
      case 'gem': return <Gem {...iconProps} />;
      case 'waves': return <Waves {...iconProps} />;
      case 'scan': return <Scan {...iconProps} />;
      case 'cpu':
      case 'network': return <Cpu {...iconProps} />;
      default: return <Stethoscope {...iconProps} />;
    }
  };

  return (
    <div
      className="relative flex items-center justify-center shrink-0 transition-transform duration-300 group-hover:scale-110"
      style={{ width: `${size}px`, height: `${size}px` }}
    >
      {/* Pastel organic blob */}
      <svg
        viewBox="0 0 200 200"
        className="absolute inset-0 w-full h-full opacity-90 drop-shadow-sm transition-transform duration-300"
      >
        <g transform="translate(100 100)">
          <path d={blobPath} fill={colorBg} />
        </g>
      </svg>
      {/* Centered flat iconography */}
      <div className="relative z-10 flex items-center justify-center">
        {renderIcon()}
      </div>
    </div>
  );
};
