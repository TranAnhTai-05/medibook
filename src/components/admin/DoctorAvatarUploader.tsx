import React, { useState, useRef } from 'react';
import { DoctorAvatar } from '../ui/DoctorAvatar';
import { ImageCropperModal } from './ImageCropperModal';
import {
  DOCTOR_PHOTOS_MALE,
  DOCTOR_PHOTOS_FEMALE,
  DOCTOR_PHOTO_DENTIST,
  DOCTOR_PHOTOS_NEUTRAL
} from '../../data/images';
import { UploadCloud, Link as LinkIcon, Image as ImageIcon, Trash2, CheckCircle2, AlertCircle, RefreshCw } from 'lucide-react';
import { Button } from '../ui/Button';

export interface DoctorAvatarUploaderProps {
  currentAvatar: string;
  doctorName: string;
  isVerified?: boolean;
  onChange: (newAvatarUrl: string) => void;
}

export const DoctorAvatarUploader: React.FC<DoctorAvatarUploaderProps> = ({
  currentAvatar,
  doctorName,
  isVerified = true,
  onChange
}) => {
  const [activeTab, setActiveTab] = useState<'upload' | 'url' | 'library'>('upload');
  const [urlInput, setUrlInput] = useState('');
  const [isValidatingUrl, setIsValidatingUrl] = useState(false);
  const [errorMessage, setErrorMessage] = useState<string | null>(null);
  const [successNotice, setSuccessNotice] = useState<string | null>(null);

  // Cropper State
  const [cropperOpen, setCropperOpen] = useState(false);
  const [rawImageForCrop, setRawImageForCrop] = useState<string | null>(null);

  const fileInputRef = useRef<HTMLInputElement>(null);

  // 1. Xử lý File Tải lên
  const handleFileProcess = (file: File) => {
    setErrorMessage(null);
    setSuccessNotice(null);

    const validTypes = ['image/jpeg', 'image/png', 'image/webp'];
    if (!validTypes.includes(file.type)) {
      setErrorMessage('Định dạng không hợp lệ. Vui lòng chỉ tải ảnh JPG, PNG hoặc WebP.');
      return;
    }

    const MAX_SIZE = 5 * 1024 * 1024; // 5MB
    if (file.size > MAX_SIZE) {
      setErrorMessage('Dung lượng ảnh vượt quá 5MB. Vui lòng chọn ảnh nhỏ hơn.');
      return;
    }

    const reader = new FileReader();
    reader.onload = (e) => {
      const dataUrl = e.target?.result as string;
      if (dataUrl) {
        setRawImageForCrop(dataUrl);
        setCropperOpen(true);
      }
    };
    reader.onerror = () => {
      setErrorMessage('Đã xảy ra lỗi khi đọc file từ thiết bị.');
    };
    reader.readAsDataURL(file);
  };

  const onFileInputChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (file) {
      handleFileProcess(file);
    }
    // Reset file input để có thể chọn lại cùng 1 file nếu muốn
    if (e.target) e.target.value = '';
  };

  const onDragOver = (e: React.DragEvent) => {
    e.preventDefault();
  };

  const onDrop = (e: React.DragEvent) => {
    e.preventDefault();
    const file = e.dataTransfer.files?.[0];
    if (file) {
      handleFileProcess(file);
    }
  };

  // 2. Xử lý Link ảnh
  const handleValidateUrl = () => {
    const trimmed = urlInput.trim();
    if (!trimmed) {
      setErrorMessage('Vui lòng nhập đường dẫn URL ảnh.');
      return;
    }

    setErrorMessage(null);
    setIsValidatingUrl(true);

    const img = new Image();
    img.onload = () => {
      setIsValidatingUrl(false);
      onChange(trimmed);
      setSuccessNotice('Đã áp dụng đường dẫn ảnh thành công!');
      setTimeout(() => setSuccessNotice(null), 3000);
    };
    img.onerror = () => {
      setIsValidatingUrl(false);
      setErrorMessage('Không thể tải ảnh từ URL này. Hãy kiểm tra lại liên kết hoặc quyền truy cập.');
    };
    img.src = trimmed;
  };

  // 3. Chọn từ thư viện mẫu
  const allLibraryPhotos = [
    { label: 'Nam', url: DOCTOR_PHOTOS_MALE[0] },
    { label: 'Nam', url: DOCTOR_PHOTOS_MALE[1] },
    { label: 'Nam', url: DOCTOR_PHOTOS_MALE[2] },
    { label: 'Nam', url: DOCTOR_PHOTOS_MALE[3] },
    { label: 'Nam', url: DOCTOR_PHOTOS_MALE[4] },
    { label: 'Nam', url: DOCTOR_PHOTOS_MALE[5] },
    { label: 'Nha khoa', url: DOCTOR_PHOTO_DENTIST },
    { label: 'Nữ', url: DOCTOR_PHOTOS_FEMALE[0] },
    { label: 'Nữ', url: DOCTOR_PHOTOS_FEMALE[1] },
    { label: 'Nữ', url: DOCTOR_PHOTOS_FEMALE[2] },
    { label: 'Nữ', url: DOCTOR_PHOTOS_FEMALE[3] },
    { label: 'Nữ', url: DOCTOR_PHOTOS_FEMALE[4] },
    { label: 'Đa khoa', url: DOCTOR_PHOTOS_NEUTRAL[0] },
    { label: 'Đa khoa', url: DOCTOR_PHOTOS_NEUTRAL[1] },
  ];

  return (
    <div className="bg-slate-50/80 rounded-2xl p-4 sm:p-5 border border-slate-200/90 mb-5">
      <div className="flex flex-col sm:flex-row gap-5 items-start sm:items-center justify-between">
        {/* Cột trái: Preview Avatar tròn 96px */}
        <div className="flex flex-col items-center gap-2.5 shrink-0 mx-auto sm:mx-0 w-full sm:w-auto">
          <span className="text-xs font-bold text-slate-600 tracking-wide">ẢNH ĐẠI DIỆN HIỆN TẠI</span>
          <div className="p-1.5 rounded-full bg-white shadow-xs border border-slate-200">
            <DoctorAvatar
              src={currentAvatar}
              name={doctorName}
              alt={doctorName}
              size={96}
              isVerified={isVerified}
            />
          </div>
          {currentAvatar ? (
            <button
              type="button"
              onClick={() => {
                onChange('');
                setSuccessNotice('Đã xóa ảnh. Avatar chuyển về chữ cái đầu của bác sĩ.');
                setTimeout(() => setSuccessNotice(null), 3000);
              }}
              className="text-xs text-rose-600 hover:text-rose-700 font-semibold flex items-center gap-1 px-2.5 py-1 rounded-md hover:bg-rose-50 transition-colors cursor-pointer"
            >
              <Trash2 className="w-3.5 h-3.5" />
              <span>Xóa ảnh (dùng chữ cái đầu)</span>
            </button>
          ) : (
            <span className="text-[11px] text-slate-400 font-medium italic">
              Đang hiển thị chữ cái đầu
            </span>
          )}
        </div>

        {/* Cột phải: 3 tab đổi ảnh */}
        <div className="flex-1 w-full bg-white rounded-xl p-3 sm:p-4 border border-slate-200/80 shadow-2xs">
          {/* Tabs header */}
          <div className="flex items-center gap-1.5 border-b border-slate-100 pb-2.5 mb-3">
            <button
              type="button"
              onClick={() => { setActiveTab('upload'); setErrorMessage(null); }}
              className={`px-3 py-1.5 rounded-lg text-xs font-bold flex items-center gap-1.5 transition-all cursor-pointer ${
                activeTab === 'upload'
                  ? 'bg-[#1A73E8] text-white shadow-xs'
                  : 'text-slate-600 hover:bg-slate-100'
              }`}
            >
              <UploadCloud className="w-3.5 h-3.5" />
              <span>Tải lên</span>
            </button>
            <button
              type="button"
              onClick={() => { setActiveTab('url'); setErrorMessage(null); }}
              className={`px-3 py-1.5 rounded-lg text-xs font-bold flex items-center gap-1.5 transition-all cursor-pointer ${
                activeTab === 'url'
                  ? 'bg-[#1A73E8] text-white shadow-xs'
                  : 'text-slate-600 hover:bg-slate-100'
              }`}
            >
              <LinkIcon className="w-3.5 h-3.5" />
              <span>Dán link ảnh</span>
            </button>
            <button
              type="button"
              onClick={() => { setActiveTab('library'); setErrorMessage(null); }}
              className={`px-3 py-1.5 rounded-lg text-xs font-bold flex items-center gap-1.5 transition-all cursor-pointer ${
                activeTab === 'library'
                  ? 'bg-[#1A73E8] text-white shadow-xs'
                  : 'text-slate-600 hover:bg-slate-100'
              }`}
            >
              <ImageIcon className="w-3.5 h-3.5" />
              <span>Chọn từ thư viện</span>
            </button>
          </div>

          {/* Tab Content Container with Fixed Min-Height to Prevent Layout Shift */}
          <div className="min-h-[210px] flex flex-col justify-center">
            {/* Tab 1: Tải lên & Kéo thả */}
            {activeTab === 'upload' && (
              <div
                onDragOver={onDragOver}
                onDrop={onDrop}
                onClick={() => fileInputRef.current?.click()}
                className="border-2 border-dashed border-slate-200 hover:border-[#1A73E8] bg-slate-50/60 hover:bg-blue-50/30 rounded-xl p-5 text-center cursor-pointer transition-all group"
              >
                <input
                  ref={fileInputRef}
                  type="file"
                  accept="image/jpeg,image/png,image/webp"
                  onChange={onFileInputChange}
                  className="hidden"
                />
                <div className="w-10 h-10 rounded-full bg-blue-50 group-hover:bg-blue-100 text-[#1A73E8] flex items-center justify-center mx-auto mb-2 transition-colors">
                  <UploadCloud className="w-5 h-5" />
                </div>
                <p className="text-xs sm:text-sm font-bold text-slate-800">
                  Kéo thả ảnh vào đây hoặc <span className="text-[#1A73E8] underline">chọn file từ máy</span>
                </p>
                <p className="text-[11px] text-slate-400 mt-1">
                  Định dạng: JPG, PNG, WebP (Tối đa 5MB) · Tự động mở công cụ cắt ảnh tròn 1:1
                </p>
              </div>
            )}

            {/* Tab 2: Dán Link URL */}
            {activeTab === 'url' && (
              <div className="space-y-3 py-4">
                <label className="block text-xs font-semibold text-slate-700">
                  Nhập địa chỉ URL hình ảnh trực tuyến (Unsplash, CDN, ảnh công ty...)
                </label>
                <div className="flex gap-2">
                  <input
                    type="url"
                    placeholder="https://images.unsplash.com/photo-..."
                    value={urlInput}
                    onChange={(e) => setUrlInput(e.target.value)}
                    className="flex-1 px-3 py-2 text-xs rounded-lg border border-slate-200 focus:outline-hidden focus:ring-2 focus:ring-[#1A73E8] bg-slate-50/50"
                  />
                  <Button
                    type="button"
                    onClick={handleValidateUrl}
                    isLoading={isValidatingUrl}
                    className="bg-[#1A73E8] text-white text-xs px-3.5 py-2 shrink-0"
                  >
                    Xem trước & Áp dụng
                  </Button>
                </div>
                <p className="text-[11px] text-slate-400">
                  MediBook sẽ kiểm tra ảnh tải thành công trước khi áp dụng vào hồ sơ bác sĩ.
                </p>
              </div>
            )}

            {/* Tab 3: Chọn từ thư viện */}
            {activeTab === 'library' && (
              <div>
                <p className="text-xs font-semibold text-slate-600 mb-2">
                  Bấm vào ảnh chân dung bên dưới để chọn ngay:
                </p>
                <div className="grid grid-cols-4 sm:grid-cols-7 gap-2 max-h-48 overflow-y-auto overscroll-contain p-1 pr-1.5">
                  {allLibraryPhotos.map((item, idx) => {
                    const isSelected = currentAvatar === item.url;
                    return (
                      <button
                        key={idx}
                        type="button"
                        onClick={() => {
                          onChange(item.url);
                          setSuccessNotice(`Đã chọn ảnh mẫu (${item.label})`);
                          setTimeout(() => setSuccessNotice(null), 3000);
                        }}
                        className={`relative rounded-full aspect-square overflow-hidden border-2 transition-all cursor-pointer group ${
                          isSelected
                            ? 'border-[#1A73E8] ring-2 ring-blue-200 scale-105'
                            : 'border-slate-200 hover:border-blue-400 hover:scale-102'
                        }`}
                      >
                        <img
                          src={item.url}
                          alt={`Bác sĩ mẫu ${idx + 1}`}
                          className="w-full h-full object-cover"
                          style={{ objectPosition: 'center 20%' }}
                          loading="lazy"
                        />
                        {isSelected && (
                          <div className="absolute inset-0 bg-[#1A73E8]/30 flex items-center justify-center text-white">
                            <CheckCircle2 className="w-4 h-4 fill-white text-[#1A73E8]" />
                          </div>
                        )}
                      </button>
                    );
                  })}
                </div>
              </div>
            )}
          </div>

          {/* Thông báo lỗi nếu có */}
          {errorMessage && (
            <div className="mt-2.5 p-2 rounded-lg bg-rose-50 border border-rose-100 flex items-start gap-2 text-xs text-rose-700">
              <AlertCircle className="w-4 h-4 shrink-0 text-rose-500 mt-0.5" />
              <span>{errorMessage}</span>
            </div>
          )}

          {/* Thông báo thành công nếu có */}
          {successNotice && (
            <div className="mt-2.5 p-2 rounded-lg bg-emerald-50 border border-emerald-100 flex items-center gap-2 text-xs text-emerald-700">
              <CheckCircle2 className="w-4 h-4 shrink-0 text-emerald-600" />
              <span>{successNotice}</span>
            </div>
          )}
        </div>
      </div>

      {/* Modal Cắt ảnh Tròn 1:1 sau khi chọn file từ máy */}
      {rawImageForCrop && (
        <ImageCropperModal
          isOpen={cropperOpen}
          imageSrc={rawImageForCrop}
          cropShape="round"
          aspect={1}
          outputWidth={400}
          outputHeight={400}
          title="Căn chỉnh ảnh đại diện Bác sĩ"
          onCropComplete={(croppedDataUrl) => {
            onChange(croppedDataUrl);
            setSuccessNotice('Đã cắt và nén ảnh đại diện thành công!');
            setTimeout(() => setSuccessNotice(null), 3000);
          }}
          onClose={() => {
            setCropperOpen(false);
            setRawImageForCrop(null);
          }}
        />
      )}
    </div>
  );
};
