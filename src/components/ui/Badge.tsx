import React from 'react';
import { Check, ShieldCheck } from 'lucide-react';
import { AppointmentStatus, PaymentStatus } from '../../types';

interface BadgeProps {
  children: React.ReactNode;
  variant?: 'primary' | 'success' | 'warning' | 'danger' | 'neutral' | 'verified';
  size?: 'sm' | 'md';
  className?: string;
}

export const Badge: React.FC<BadgeProps> = ({
  children,
  variant = 'neutral',
  size = 'md',
  className = ''
}) => {
  const sizeStyles = size === 'sm' ? 'text-[11px] px-2 py-0.5' : 'text-xs px-2.5 py-1';

  const variantStyles = {
    primary: 'bg-blue-50 text-[#1A73E8] border border-blue-200/60 font-medium',
    success: 'bg-emerald-50 text-emerald-700 border border-emerald-200/60 font-medium',
    warning: 'bg-amber-50 text-amber-700 border border-amber-200/60 font-medium',
    danger: 'bg-rose-50 text-rose-700 border border-rose-200/60 font-medium',
    neutral: 'bg-slate-100 text-slate-700 border border-slate-200/60 font-medium',
    verified: 'bg-blue-50 text-[#1A73E8] border border-blue-200 font-medium inline-flex items-center gap-1'
  };

  return (
    <span
      className={`inline-flex items-center rounded-md font-sans shrink-0 whitespace-nowrap ${sizeStyles} ${variantStyles[variant]} ${className}`}
    >
      {variant === 'verified' && <ShieldCheck className="w-3.5 h-3.5 text-[#1A73E8] fill-[#EAF2FE]" />}
      {children}
    </span>
  );
};

export const AppointmentStatusBadge: React.FC<{ status: AppointmentStatus }> = ({ status }) => {
  switch (status) {
    case 'CONFIRMED':
      return <Badge variant="primary">Đã xác nhận</Badge>;
    case 'CHECKED_IN':
      return <Badge variant="warning">Đã check-in</Badge>;
    case 'IN_CONSULTATION':
      return <Badge variant="warning">Đang khám</Badge>;
    case 'COMPLETED':
      return (
        <Badge variant="success" className="gap-1">
          <Check className="w-3 h-3" /> Đã khám
        </Badge>
      );
    case 'CANCELLED':
      return <Badge variant="danger">Đã hủy</Badge>;
    case 'NO_SHOW':
      return <Badge variant="neutral">Vắng mặt</Badge>;
    default:
      return <Badge variant="neutral">{status}</Badge>;
  }
};

export const PaymentStatusBadge: React.FC<{ status: PaymentStatus }> = ({ status }) => {
  switch (status) {
    case 'PAID':
      return <Badge variant="success">Đã thanh toán</Badge>;
    case 'UNPAID':
      return <Badge variant="warning">Chưa thanh toán</Badge>;
    case 'REFUNDED':
      return <Badge variant="neutral">Đã hoàn tiền</Badge>;
    default:
      return <Badge variant="neutral">{status}</Badge>;
  }
};
