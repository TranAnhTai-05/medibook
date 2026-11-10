import React, { useState, useCallback } from 'react';
import Cropper from 'react-easy-crop';
import { Area, getCroppedImg } from '../../lib/cropImage';
import { Button } from '../ui/Button';
import { ZoomIn, ZoomOut, RotateCcw, Check, X } from 'lucide-react';

export interface ImageCropperModalProps {
  isOpen: boolean;
  imageSrc: string;
  cropShape?: 'round' | 'rect';
  aspect?: number;
  outputWidth?: number;
  outputHeight?: number;
  title?: string;
  onCropComplete: (croppedDataUrl: string) => void;
  onClose: () => void;
}

export const ImageCropperModal: React.FC<ImageCropperModalProps> = ({
  isOpen,
  imageSrc,
  cropShape = 'round',
  aspect = 1,
  outputWidth = 400,
  outputHeight = 400,
  title = 'Cắt và căn chỉnh hình ảnh',
  onCropComplete,
  onClose
}) => {
  const [crop, setCrop] = useState({ x: 0, y: 0 });
  const [zoom, setZoom] = useState(1);
  const [croppedAreaPixels, setCroppedAreaPixels] = useState<Area | null>(null);
  const [isProcessing, setIsProcessing] = useState(false);

  const onCropChange = useCallback((newCrop: { x: number; y: number }) => {
    setCrop(newCrop);
  }, []);

  const onZoomChange = useCallback((newZoom: number) => {
    setZoom(newZoom);
  }, []);

  const handleCropComplete = useCallback((_croppedArea: Area, currentCroppedAreaPixels: Area) => {
    setCroppedAreaPixels(currentCroppedAreaPixels);
  }, []);

  const handleApply = async () => {
    if (!croppedAreaPixels || !imageSrc) return;
    try {
      setIsProcessing(true);
      const croppedDataUrl = await getCroppedImg(
        imageSrc,
        croppedAreaPixels,
        outputWidth,
        outputHeight,
        0.8
      );
      onCropComplete(croppedDataUrl);
      onClose();
    } catch (err) {
      console.error('Lỗi khi cắt ảnh:', err);
      alert('Không thể cắt ảnh. Vui lòng thử lại với một ảnh khác.');
    } finally {
      setIsProcessing(false);
    }
  };

  if (!isOpen || !imageSrc) return null;

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center p-4 bg-black/70 backdrop-blur-xs animate-in fade-in duration-200">
      <div className="bg-white rounded-2xl w-full max-w-lg overflow-hidden shadow-2xl border border-slate-200 flex flex-col">
        {/* Modal Header */}
        <div className="px-5 py-4 border-b border-slate-100 flex items-center justify-between">
          <div className="flex items-center gap-2">
            <h3 className="text-base font-bold text-slate-900">{title}</h3>
            <span className="text-xs px-2 py-0.5 rounded-full bg-blue-50 text-[#1A73E8] font-semibold">
              {cropShape === 'round' ? 'Khung tròn 1:1' : aspect === 2 ? 'Khung ngang 2:1' : 'Khung vuông 1:1'}
            </span>
          </div>
          <button
            onClick={onClose}
            className="text-slate-400 hover:text-slate-600 p-1 rounded-lg hover:bg-slate-100 transition-colors"
          >
            <X className="w-5 h-5" />
          </button>
        </div>

        {/* Cropper Container */}
        <div className="relative w-full h-80 sm:h-96 bg-slate-900 select-none">
          <Cropper
            image={imageSrc}
            crop={crop}
            zoom={zoom}
            aspect={aspect}
            cropShape={cropShape}
            showGrid={true}
            onCropChange={onCropChange}
            onZoomChange={onZoomChange}
            onCropComplete={handleCropComplete}
          />
        </div>

        {/* Zoom & Control Bar */}
        <div className="px-5 py-3.5 bg-slate-50 border-t border-slate-100 flex items-center gap-4">
          <span className="text-xs font-semibold text-slate-500 flex items-center gap-1.5 shrink-0">
            <ZoomOut className="w-4 h-4 text-slate-400" />
            <span>Thu phóng:</span>
          </span>
          <input
            type="range"
            min={1}
            max={3}
            step={0.05}
            value={zoom}
            onChange={(e) => setZoom(Number(e.target.value))}
            className="w-full accent-[#1A73E8] cursor-pointer h-1.5 bg-slate-200 rounded-lg"
          />
          <span className="text-xs font-bold text-slate-700 shrink-0 flex items-center gap-1">
            <ZoomIn className="w-4 h-4 text-slate-400" />
            <span>{zoom.toFixed(1)}x</span>
          </span>
          <button
            type="button"
            onClick={() => { setZoom(1); setCrop({ x: 0, y: 0 }); }}
            className="p-1.5 rounded-lg text-slate-500 hover:text-slate-700 hover:bg-slate-200/80 transition-colors shrink-0"
            title="Đặt lại khung"
          >
            <RotateCcw className="w-4 h-4" />
          </button>
        </div>

        {/* Modal Actions */}
        <div className="px-5 py-4 border-t border-slate-100 flex items-center justify-end gap-3 bg-white">
          <Button
            type="button"
            variant="outline"
            onClick={onClose}
            disabled={isProcessing}
            className="text-slate-600 hover:bg-slate-100"
          >
            Hủy bỏ
          </Button>
          <Button
            type="button"
            onClick={handleApply}
            isLoading={isProcessing}
            disabled={isProcessing}
            className="bg-[#1A73E8] hover:bg-[#1557B0] text-white flex items-center gap-1.5"
          >
            <Check className="w-4 h-4" />
            <span>Áp dụng cắt ảnh</span>
          </Button>
        </div>
      </div>
    </div>
  );
};
