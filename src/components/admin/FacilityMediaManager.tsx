import React, { useState, useRef } from 'react';
import { ImageCropperModal } from './ImageCropperModal';
import {
  HOSPITAL_COVERS,
  CLINIC_COVERS,
  GALLERY_BASE_PHOTOS
} from '../../data/images';
import {
  UploadCloud,
  Link as LinkIcon,
  Image as ImageIcon,
  Trash2,
  CheckCircle2,
  AlertCircle,
  Plus,
  ArrowLeft,
  ArrowRight
} from 'lucide-react';
import { Button } from '../ui/Button';

export interface FacilityMediaManagerProps {
  logo: string;
  coverImage: string;
  images: string[];
  facilityName: string;
  facilityType: string;
  onLogoChange: (newLogo: string) => void;
  onCoverChange: (newCover: string) => void;
  onImagesChange: (newImages: string[]) => void;
}

export const FacilityMediaManager: React.FC<FacilityMediaManagerProps> = ({
  logo,
  coverImage,
  images = [],
  facilityName,
  facilityType,
  onLogoChange,
  onCoverChange,
  onImagesChange
}) => {
  const [activeSection, setActiveSection] = useState<'cover' | 'logo' | 'gallery'>('cover');

  // Tab for each section
  const [coverTab, setCoverTab] = useState<'upload' | 'url' | 'library'>('library');
  const [logoTab, setLogoTab] = useState<'upload' | 'url' | 'library'>('upload');
  const [galleryTab, setGalleryTab] = useState<'upload' | 'url' | 'library'>('library');

  // Input states
  const [coverUrlInput, setCoverUrlInput] = useState('');
  const [logoUrlInput, setLogoUrlInput] = useState('');
  const [galleryUrlInput, setGalleryUrlInput] = useState('');

  const [errorMessage, setErrorMessage] = useState<string | null>(null);
  const [noticeMessage, setNoticeMessage] = useState<string | null>(null);

  // Cropper states
  const [cropperOpen, setCropperOpen] = useState(false);
  const [rawImageForCrop, setRawImageForCrop] = useState<string | null>(null);
  const [cropTarget, setCropTarget] = useState<'logo' | 'cover' | 'gallery'>('cover');

  const fileInputRef = useRef<HTMLInputElement>(null);

  const showNotice = (msg: string) => {
    setNoticeMessage(msg);
    setTimeout(() => setNoticeMessage(null), 3000);
  };

  const handleFileProcess = (file: File, target: 'logo' | 'cover' | 'gallery') => {
    setErrorMessage(null);
    const validTypes = ['image/jpeg', 'image/png', 'image/webp'];
    if (!validTypes.includes(file.type)) {
      setErrorMessage('Định dạng không hợp lệ. Vui lòng chọn ảnh JPG, PNG hoặc WebP.');
      return;
    }
    if (file.size > 5 * 1024 * 1024) {
      setErrorMessage('Dung lượng ảnh vượt quá 5MB. Vui lòng chọn ảnh nhỏ hơn.');
      return;
    }

    const reader = new FileReader();
    reader.onload = (e) => {
      const dataUrl = e.target?.result as string;
      if (dataUrl) {
        setRawImageForCrop(dataUrl);
        setCropTarget(target);
        setCropperOpen(true);
      }
    };
    reader.readAsDataURL(file);
  };

  // Gallery actions
  const handleRemoveGalleryImage = (index: number) => {
    const updated = images.filter((_, i) => i !== index);
    onImagesChange(updated);
    showNotice('Đã xóa ảnh khỏi bộ sưu tập');
  };

  const handleMoveGalleryImage = (index: number, direction: 'left' | 'right') => {
    const targetIdx = direction === 'left' ? index - 1 : index + 1;
    if (targetIdx < 0 || targetIdx >= images.length) return;
    const updated = [...images];
    const temp = updated[index];
    updated[index] = updated[targetIdx];
    updated[targetIdx] = temp;
    onImagesChange(updated);
  };

  const availableCovers = facilityType === 'HOSPITAL' ? HOSPITAL_COVERS : CLINIC_COVERS;

  return (
    <div className="bg-slate-50 rounded-2xl p-4 sm:p-5 border border-slate-200 mb-5 space-y-4">
      {/* Navigation Pill for Media Manager */}
      <div className="flex flex-wrap items-center justify-between gap-3 border-b border-slate-200 pb-3">
        <div className="flex items-center gap-1.5 bg-white p-1 rounded-xl border border-slate-200 shadow-2xs">
          <button
            type="button"
            onClick={() => { setActiveSection('cover'); setErrorMessage(null); }}
            className={`px-3 py-1.5 rounded-lg text-xs font-bold transition-all cursor-pointer ${
              activeSection === 'cover'
                ? 'bg-[#1A73E8] text-white shadow-xs'
                : 'text-slate-600 hover:bg-slate-100'
            }`}
          >
            Ảnh bìa (Cover 2:1)
          </button>
          <button
            type="button"
            onClick={() => { setActiveSection('logo'); setErrorMessage(null); }}
            className={`px-3 py-1.5 rounded-lg text-xs font-bold transition-all cursor-pointer ${
              activeSection === 'logo'
                ? 'bg-[#1A73E8] text-white shadow-xs'
                : 'text-slate-600 hover:bg-slate-100'
            }`}
          >
            Logo cơ sở (1:1)
          </button>
          <button
            type="button"
            onClick={() => { setActiveSection('gallery'); setErrorMessage(null); }}
            className={`px-3 py-1.5 rounded-lg text-xs font-bold transition-all cursor-pointer ${
              activeSection === 'gallery'
                ? 'bg-[#1A73E8] text-white shadow-xs'
                : 'text-slate-600 hover:bg-slate-100'
            }`}
          >
            Thư viện ảnh ({images.length})
          </button>
        </div>

        {noticeMessage && (
          <span className="text-xs font-semibold text-emerald-600 flex items-center gap-1">
            <CheckCircle2 className="w-3.5 h-3.5" />
            {noticeMessage}
          </span>
        )}
      </div>

      {errorMessage && (
        <div className="p-2.5 rounded-xl bg-rose-50 border border-rose-100 text-xs text-rose-700 flex items-center gap-2">
          <AlertCircle className="w-4 h-4 text-rose-500 shrink-0" />
          <span>{errorMessage}</span>
        </div>
      )}

      {/* ================= 1. QUẢN LÝ ẢNH BÌA COVER (2:1) ================= */}
      {activeSection === 'cover' && (
        <div className="space-y-3.5">
          <div className="flex flex-col sm:flex-row gap-4 items-start">
            {/* Preview Cover 2:1 */}
            <div className="w-full sm:w-64 shrink-0">
              <span className="text-xs font-bold text-slate-700 block mb-1.5">Ảnh bìa hiện tại (2:1):</span>
              <div className="relative aspect-2/1 rounded-xl overflow-hidden border border-slate-200 bg-slate-100 shadow-xs">
                {coverImage && coverImage.trim() ? (
                  <img src={coverImage} alt="Cover Preview" className="w-full h-full object-cover" />
                ) : (
                  <div className="w-full h-full flex items-center justify-center text-xs text-slate-400">
                    Chưa có ảnh bìa
                  </div>
                )}
              </div>
            </div>

            {/* 3 Tabs thay đổi Cover */}
            <div className="flex-1 w-full bg-white rounded-xl p-3.5 border border-slate-200 shadow-2xs">
              <div className="flex items-center gap-2 border-b border-slate-100 pb-2 mb-3">
                <button
                  type="button"
                  onClick={() => setCoverTab('library')}
                  className={`px-2.5 py-1 text-xs font-bold rounded-lg cursor-pointer ${
                    coverTab === 'library' ? 'bg-[#1A73E8] text-white' : 'text-slate-600 hover:bg-slate-100'
                  }`}
                >
                  Thư viện mẫu
                </button>
                <button
                  type="button"
                  onClick={() => setCoverTab('upload')}
                  className={`px-2.5 py-1 text-xs font-bold rounded-lg cursor-pointer ${
                    coverTab === 'upload' ? 'bg-[#1A73E8] text-white' : 'text-slate-600 hover:bg-slate-100'
                  }`}
                >
                  Tải lên & Cắt 2:1
                </button>
                <button
                  type="button"
                  onClick={() => setCoverTab('url')}
                  className={`px-2.5 py-1 text-xs font-bold rounded-lg cursor-pointer ${
                    coverTab === 'url' ? 'bg-[#1A73E8] text-white' : 'text-slate-600 hover:bg-slate-100'
                  }`}
                >
                  Dán link URL
                </button>
              </div>

              {coverTab === 'library' && (
                <div className="grid grid-cols-3 sm:grid-cols-4 gap-2 max-h-40 overflow-y-auto p-1">
                  {availableCovers.map((url, i) => (
                    <button
                      key={i}
                      type="button"
                      onClick={() => { onCoverChange(url); showNotice('Đã cập nhật ảnh bìa từ thư viện'); }}
                      className={`relative aspect-2/1 rounded-lg overflow-hidden border-2 transition-all cursor-pointer ${
                        coverImage === url ? 'border-[#1A73E8] ring-2 ring-blue-200 scale-102' : 'border-slate-200 hover:border-blue-400'
                      }`}
                    >
                      <img src={url} alt={`Cover option ${i}`} className="w-full h-full object-cover" loading="lazy" />
                    </button>
                  ))}
                </div>
              )}

              {coverTab === 'upload' && (
                <div
                  onClick={() => {
                    if (fileInputRef.current) {
                      fileInputRef.current.onchange = (e: any) => {
                        const file = e.target.files?.[0];
                        if (file) handleFileProcess(file, 'cover');
                        e.target.value = '';
                      };
                      fileInputRef.current.click();
                    }
                  }}
                  className="border-2 border-dashed border-slate-200 hover:border-[#1A73E8] rounded-xl p-6 text-center cursor-pointer bg-slate-50/50 hover:bg-blue-50/20 transition-all"
                >
                  <UploadCloud className="w-8 h-8 text-[#1A73E8] mx-auto mb-1.5" />
                  <p className="text-xs font-bold text-slate-800">Bấm để tải ảnh từ máy tính (Cắt tỉ lệ chuẩn 2:1)</p>
                  <p className="text-[11px] text-slate-400 mt-0.5">Tự động nén về 1200×600 JPEG để tối ưu tốc độ tải</p>
                </div>
              )}

              {coverTab === 'url' && (
                <div className="flex gap-2">
                  <input
                    type="url"
                    placeholder="https://images.unsplash.com/photo-..."
                    value={coverUrlInput}
                    onChange={(e) => setCoverUrlInput(e.target.value)}
                    className="flex-1 px-3 py-2 text-xs rounded-lg border border-slate-200 bg-slate-50/50"
                  />
                  <Button
                    type="button"
                    onClick={() => {
                      if (coverUrlInput.trim()) {
                        onCoverChange(coverUrlInput.trim());
                        showNotice('Đã cập nhật link ảnh bìa');
                        setCoverUrlInput('');
                      }
                    }}
                    className="bg-[#1A73E8] text-white text-xs px-3 py-2 shrink-0"
                  >
                    Áp dụng
                  </Button>
                </div>
              )}
            </div>
          </div>
        </div>
      )}

      {/* ================= 2. QUẢN LÝ LOGO CƠ SỞ (1:1) ================= */}
      {activeSection === 'logo' && (
        <div className="space-y-3.5">
          <div className="flex flex-col sm:flex-row gap-4 items-start">
            {/* Preview Logo 1:1 */}
            <div className="w-28 shrink-0 flex flex-col items-center">
              <span className="text-xs font-bold text-slate-700 block mb-1.5">Logo hiện tại:</span>
              <div className="w-20 h-20 rounded-xl overflow-hidden border border-slate-200 bg-white p-2 shadow-xs flex items-center justify-center">
                {logo && logo.trim() ? (
                  <img src={logo} alt="Logo Preview" className="w-full h-full object-contain" />
                ) : (
                  <span className="text-xs text-slate-400">Chưa có</span>
                )}
              </div>
            </div>

            {/* 3 Tabs thay đổi Logo */}
            <div className="flex-1 w-full bg-white rounded-xl p-3.5 border border-slate-200 shadow-2xs">
              <div className="flex items-center gap-2 border-b border-slate-100 pb-2 mb-3">
                <button
                  type="button"
                  onClick={() => setLogoTab('upload')}
                  className={`px-2.5 py-1 text-xs font-bold rounded-lg cursor-pointer ${
                    logoTab === 'upload' ? 'bg-[#1A73E8] text-white' : 'text-slate-600 hover:bg-slate-100'
                  }`}
                >
                  Tải lên & Cắt 1:1
                </button>
                <button
                  type="button"
                  onClick={() => setLogoTab('url')}
                  className={`px-2.5 py-1 text-xs font-bold rounded-lg cursor-pointer ${
                    logoTab === 'url' ? 'bg-[#1A73E8] text-white' : 'text-slate-600 hover:bg-slate-100'
                  }`}
                >
                  Dán link URL
                </button>
              </div>

              {logoTab === 'upload' && (
                <div
                  onClick={() => {
                    if (fileInputRef.current) {
                      fileInputRef.current.onchange = (e: any) => {
                        const file = e.target.files?.[0];
                        if (file) handleFileProcess(file, 'logo');
                        e.target.value = '';
                      };
                      fileInputRef.current.click();
                    }
                  }}
                  className="border-2 border-dashed border-slate-200 hover:border-[#1A73E8] rounded-xl p-5 text-center cursor-pointer bg-slate-50/50 hover:bg-blue-50/20 transition-all"
                >
                  <UploadCloud className="w-7 h-7 text-[#1A73E8] mx-auto mb-1" />
                  <p className="text-xs font-bold text-slate-800">Tải logo cơ sở từ thiết bị (Khung vuông 1:1)</p>
                  <p className="text-[11px] text-slate-400">Nén 400×400 JPEG độ phân giải cao</p>
                </div>
              )}

              {logoTab === 'url' && (
                <div className="flex gap-2">
                  <input
                    type="url"
                    placeholder="https://domain.com/logo.png"
                    value={logoUrlInput}
                    onChange={(e) => setLogoUrlInput(e.target.value)}
                    className="flex-1 px-3 py-2 text-xs rounded-lg border border-slate-200 bg-slate-50/50"
                  />
                  <Button
                    type="button"
                    onClick={() => {
                      if (logoUrlInput.trim()) {
                        onLogoChange(logoUrlInput.trim());
                        showNotice('Đã cập nhật link logo');
                        setLogoUrlInput('');
                      }
                    }}
                    className="bg-[#1A73E8] text-white text-xs px-3 py-2 shrink-0"
                  >
                    Áp dụng
                  </Button>
                </div>
              )}
            </div>
          </div>
        </div>
      )}

      {/* ================= 3. QUẢN LÝ GALLERY BỘ SƯU TẬP (SẮP XẾP / THÊM / XÓA) ================= */}
      {activeSection === 'gallery' && (
        <div className="space-y-4">
          <div className="flex items-center justify-between">
            <span className="text-xs font-bold text-slate-700">
              Danh sách ảnh chi tiết cơ sở (sử dụng mũi tên để di chuyển thứ tự hiển thị):
            </span>
            <span className="text-xs text-slate-500 font-medium">
              Đang có {images.length} ảnh
            </span>
          </div>

          {/* Lưới hình ảnh gallery */}
          <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-6 gap-2.5">
            {images.map((imgUrl, idx) => (
              <div
                key={idx}
                className="group relative rounded-xl overflow-hidden border border-slate-200 bg-white aspect-4/3 shadow-xs flex flex-col justify-between"
              >
                <img src={imgUrl} alt={`Gallery ${idx + 1}`} className="w-full h-full object-cover" />
                <span className="absolute top-1.5 left-1.5 px-1.5 py-0.5 rounded-md bg-black/60 text-white font-bold text-[10px] backdrop-blur-xs">
                  #{idx + 1}
                </span>

                {/* Thanh thao tác nhanh đè lên ảnh */}
                <div className="absolute inset-x-0 bottom-0 bg-gradient-to-t from-black/80 via-black/40 to-transparent p-1.5 flex items-center justify-between opacity-0 group-hover:opacity-100 transition-opacity">
                  <div className="flex gap-1">
                    <button
                      type="button"
                      disabled={idx === 0}
                      onClick={() => handleMoveGalleryImage(idx, 'left')}
                      className="p-1 rounded bg-white/80 hover:bg-white text-slate-800 disabled:opacity-30 cursor-pointer"
                      title="Chuyển lên trước"
                    >
                      <ArrowLeft className="w-3 h-3" />
                    </button>
                    <button
                      type="button"
                      disabled={idx === images.length - 1}
                      onClick={() => handleMoveGalleryImage(idx, 'right')}
                      className="p-1 rounded bg-white/80 hover:bg-white text-slate-800 disabled:opacity-30 cursor-pointer"
                      title="Chuyển ra sau"
                    >
                      <ArrowRight className="w-3 h-3" />
                    </button>
                  </div>
                  <button
                    type="button"
                    onClick={() => handleRemoveGalleryImage(idx)}
                    className="p-1 rounded bg-rose-600 hover:bg-rose-700 text-white cursor-pointer"
                    title="Xóa ảnh"
                  >
                    <Trash2 className="w-3 h-3" />
                  </button>
                </div>
              </div>
            ))}
          </div>

          {/* Khối thêm ảnh mới vào gallery */}
          <div className="bg-white rounded-xl p-3.5 border border-slate-200 shadow-2xs space-y-3">
            <div className="flex items-center gap-2 border-b border-slate-100 pb-2">
              <span className="text-xs font-bold text-slate-800 flex items-center gap-1.5">
                <Plus className="w-4 h-4 text-[#1A73E8]" />
                Thêm ảnh mới vào thư viện:
              </span>
              <button
                type="button"
                onClick={() => setGalleryTab('library')}
                className={`ml-auto px-2.5 py-1 text-xs font-bold rounded-lg cursor-pointer ${
                  galleryTab === 'library' ? 'bg-[#1A73E8] text-white' : 'text-slate-600 hover:bg-slate-100'
                }`}
              >
                Ảnh có sẵn
              </button>
              <button
                type="button"
                onClick={() => setGalleryTab('upload')}
                className={`px-2.5 py-1 text-xs font-bold rounded-lg cursor-pointer ${
                  galleryTab === 'upload' ? 'bg-[#1A73E8] text-white' : 'text-slate-600 hover:bg-slate-100'
                }`}
              >
                Tải lên
              </button>
              <button
                type="button"
                onClick={() => setGalleryTab('url')}
                className={`px-2.5 py-1 text-xs font-bold rounded-lg cursor-pointer ${
                  galleryTab === 'url' ? 'bg-[#1A73E8] text-white' : 'text-slate-600 hover:bg-slate-100'
                }`}
              >
                Dán link
              </button>
            </div>

            {galleryTab === 'library' && (
              <div className="grid grid-cols-4 sm:grid-cols-7 gap-2 max-h-36 overflow-y-auto p-1">
                {GALLERY_BASE_PHOTOS.map((url, i) => (
                  <button
                    key={i}
                    type="button"
                    onClick={() => {
                      if (!images.includes(url)) {
                        onImagesChange([...images, url]);
                        showNotice('Đã thêm ảnh vào gallery');
                      } else {
                        showNotice('Ảnh này đã có trong danh sách');
                      }
                    }}
                    className="relative aspect-4/3 rounded-lg overflow-hidden border border-slate-200 hover:border-[#1A73E8] transition-all cursor-pointer hover:scale-103"
                  >
                    <img src={url} alt={`Gallery sample ${i}`} className="w-full h-full object-cover" loading="lazy" />
                  </button>
                ))}
              </div>
            )}

            {galleryTab === 'upload' && (
              <div
                onClick={() => {
                  if (fileInputRef.current) {
                    fileInputRef.current.onchange = (e: any) => {
                      const file = e.target.files?.[0];
                      if (file) handleFileProcess(file, 'gallery');
                      e.target.value = '';
                    };
                    fileInputRef.current.click();
                  }
                }}
                className="border-2 border-dashed border-slate-200 hover:border-[#1A73E8] rounded-xl p-4 text-center cursor-pointer bg-slate-50/50 hover:bg-blue-50/20 transition-all"
              >
                <UploadCloud className="w-6 h-6 text-[#1A73E8] mx-auto mb-1" />
                <p className="text-xs font-bold text-slate-800">Tải ảnh chụp thực tế cơ sở</p>
                <p className="text-[11px] text-slate-400">Hỗ trợ cắt và định dạng tự động</p>
              </div>
            )}

            {galleryTab === 'url' && (
              <div className="flex gap-2">
                <input
                  type="url"
                  placeholder="https://images.unsplash.com/photo-..."
                  value={galleryUrlInput}
                  onChange={(e) => setGalleryUrlInput(e.target.value)}
                  className="flex-1 px-3 py-2 text-xs rounded-lg border border-slate-200 bg-slate-50/50"
                />
                <Button
                  type="button"
                  onClick={() => {
                    if (galleryUrlInput.trim()) {
                      onImagesChange([...images, galleryUrlInput.trim()]);
                      showNotice('Đã thêm ảnh vào gallery');
                      setGalleryUrlInput('');
                    }
                  }}
                  className="bg-[#1A73E8] text-white text-xs px-3 py-2 shrink-0"
                >
                  Thêm vào thư viện
                </Button>
              </div>
            )}
          </div>
        </div>
      )}

      {/* Hidden file input for file picker */}
      <input ref={fileInputRef} type="file" accept="image/jpeg,image/png,image/webp" className="hidden" />

      {/* Image Cropper Modal */}
      {rawImageForCrop && (
        <ImageCropperModal
          isOpen={cropperOpen}
          imageSrc={rawImageForCrop}
          cropShape="rect"
          aspect={cropTarget === 'cover' ? 2 : cropTarget === 'logo' ? 1 : 4 / 3}
          outputWidth={cropTarget === 'cover' ? 1200 : cropTarget === 'logo' ? 400 : 800}
          outputHeight={cropTarget === 'cover' ? 600 : cropTarget === 'logo' ? 400 : 600}
          title={
            cropTarget === 'cover'
              ? 'Cắt ảnh bìa Cơ sở Y tế (Tỉ lệ 2:1)'
              : cropTarget === 'logo'
              ? 'Cắt Logo Cơ sở Y tế (Khung vuông 1:1)'
              : 'Cắt ảnh phòng khám / phòng bệnh'
          }
          onCropComplete={(croppedDataUrl) => {
            if (cropTarget === 'cover') {
              onCoverChange(croppedDataUrl);
              showNotice('Đã cắt và nén ảnh bìa 1200×600 thành công!');
            } else if (cropTarget === 'logo') {
              onLogoChange(croppedDataUrl);
              showNotice('Đã cắt và nén logo 400×400 thành công!');
            } else {
              onImagesChange([...images, croppedDataUrl]);
              showNotice('Đã thêm ảnh cắt vào bộ sưu tập!');
            }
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
