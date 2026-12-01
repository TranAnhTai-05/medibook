import React, { useState, useEffect } from 'react';
import { Plus, Edit2, Trash2, User, Phone, MapPin } from 'lucide-react';
import { PatientProfile } from '../../types';
import { PatientProfileService } from '../../services/api';
import { useAuth } from '../../context/AuthContext';
import { useToast } from '../../context/ToastContext';
import { Button } from '../../components/ui/Button';
import { Modal } from '../../components/ui/Modal';

export const AccountProfilesPage: React.FC = () => {
  const { user } = useAuth();
  const { showToast } = useToast();

  const [profiles, setProfiles] = useState<PatientProfile[]>([]);
  const [editingProfile, setEditingProfile] = useState<PatientProfile | null>(null);
  const [isModalOpen, setIsModalOpen] = useState(false);

  const [formData, setFormData] = useState({
    fullName: '',
    dob: '',
    gender: 'NAM' as 'NAM' | 'NU' | 'KHAC',
    phone: '',
    identityCard: '',
    healthInsuranceCode: '',
    relationship: 'BAN_THAN' as any,
    province: 'TP. Hồ Chí Minh',
    district: '',
    ward: '',
    street: '',
    weight: 60,
    height: 165
  });

  const loadProfiles = () => {
    if (user) {
      PatientProfileService.getByUserId(user.id).then(setProfiles);
    }
  };

  useEffect(() => {
    loadProfiles();
    const handleStorageUpdate = (e: Event) => {
      const customEvt = e as CustomEvent;
      if (customEvt.detail?.key === 'PATIENT_PROFILES') {
        loadProfiles();
      }
    };
    window.addEventListener('medibook:storage_updated', handleStorageUpdate);
    return () => window.removeEventListener('medibook:storage_updated', handleStorageUpdate);
  }, [user]);

  const handleOpenModal = (profile?: PatientProfile) => {
    if (profile) {
      setEditingProfile(profile);
      setFormData({
        fullName: profile.fullName,
        dob: profile.dob,
        gender: profile.gender,
        phone: profile.phone,
        identityCard: profile.identityCard || '',
        healthInsuranceCode: profile.healthInsuranceCode || '',
        relationship: profile.relationship,
        province: profile.address.province || 'TP. Hồ Chí Minh',
        district: profile.address.district || '',
        ward: profile.address.ward || '',
        street: profile.address.street || '',
        weight: profile.weight || 60,
        height: profile.height || 165
      });
    } else {
      const hasSelfProfile = profiles.some((p) => p.relationship === 'BAN_THAN');
      setEditingProfile(null);
      setFormData({
        fullName: !hasSelfProfile ? (user?.name || '') : '',
        dob: '',
        gender: 'NAM',
        phone: user?.phone || '',
        identityCard: '',
        healthInsuranceCode: '',
        relationship: hasSelfProfile ? 'NGUOI_THAN' : 'BAN_THAN',
        province: 'TP. Hồ Chí Minh',
        district: '',
        ward: '',
        street: '',
        weight: 60,
        height: 165
      });
    }
    setIsModalOpen(true);
  };

  const handleSave = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!user) return;

    try {
      if (editingProfile) {
        await PatientProfileService.updateProfile(editingProfile.id, {
          fullName: formData.fullName,
          dob: formData.dob,
          gender: formData.gender,
          phone: formData.phone,
          identityCard: formData.identityCard,
          healthInsuranceCode: formData.healthInsuranceCode,
          relationship: formData.relationship,
          address: {
            province: formData.province,
            district: formData.district,
            ward: formData.ward,
            street: formData.street
          },
          weight: formData.weight,
          height: formData.height
        });
        showToast('Cập nhật hồ sơ thành công!', 'success');
      } else {
        await PatientProfileService.addProfile({
          userId: user.id,
          fullName: formData.fullName,
          dob: formData.dob,
          gender: formData.gender,
          phone: formData.phone,
          identityCard: formData.identityCard,
          healthInsuranceCode: formData.healthInsuranceCode,
          relationship: formData.relationship,
          address: {
            province: formData.province,
            district: formData.district,
            ward: formData.ward,
            street: formData.street
          },
          weight: formData.weight,
          height: formData.height
        });
        showToast('Thêm hồ sơ người thân thành công!', 'success');
      }
      setIsModalOpen(false);
      loadProfiles();
    } catch {
      showToast('Có lỗi xảy ra', 'error');
    }
  };

  const handleDelete = async (id: string) => {
    if (confirm('Bạn có chắc chắn muốn xóa hồ sơ này?')) {
      await PatientProfileService.deleteProfile(id);
      showToast('Đã xóa hồ sơ', 'info');
      loadProfiles();
    }
  };

  return (
    <div className="space-y-6">
      <div className="flex justify-between items-center">
        <div>
          <h1 className="text-xl font-bold text-slate-900">Hồ sơ bệnh nhân gia đình</h1>
          <p className="text-xs text-slate-500 mt-0.5">Quản lý danh sách hồ sơ đặt khám của bản thân và người thân</p>
        </div>
        <Button
          size="sm"
          variant="primary"
          leftIcon={<Plus className="w-4 h-4" />}
          onClick={() => handleOpenModal()}
        >
          Thêm người thân
        </Button>
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
        {profiles.length === 0 ? (
          <div className="sm:col-span-2 bg-white rounded-3xl p-8 border border-dashed border-slate-200 text-center space-y-3">
            <User className="w-10 h-10 text-slate-300 mx-auto" />
            <h3 className="text-sm font-bold text-slate-800">Bạn chưa cập nhật hồ sơ bệnh nhân nào</h3>
            <p className="text-xs text-slate-500 max-w-md mx-auto">
              Hãy thêm hồ sơ của bản thân hoặc người thân với thông tin chính xác để đặt lịch khám nhanh chóng.
            </p>
            <div>
              <Button size="sm" variant="primary" leftIcon={<Plus className="w-4 h-4" />} onClick={() => handleOpenModal()}>
                Cập nhật hồ sơ ngay
              </Button>
            </div>
          </div>
        ) : profiles.map((p) => {
          const fullAddr = [p.address?.street, p.address?.ward, p.address?.district, p.address?.province]
            .map((part) => (part || '').trim())
            .filter(Boolean)
            .join(', ');
          return (
          <div
            key={p.id}
            className="bg-white rounded-3xl p-5 border border-slate-100 shadow-xs flex flex-col justify-between space-y-4"
          >
            <div className="space-y-2 text-xs">
              <div className="flex items-center justify-between">
                <div className="flex items-center gap-2">
                  <span className="font-bold text-slate-900 text-sm">{p.fullName}</span>
                  <span className="text-[10px] font-semibold px-2 py-0.5 rounded bg-blue-50 text-[#1A73E8]">
                    {p.relationship === 'BAN_THAN' ? 'Bản thân' : p.relationship === 'CON_CAI' ? 'Con cái' : p.relationship === 'BO_ME' ? 'Bố mẹ' : 'Người thân'}
                  </span>
                </div>
              </div>

              <div className="space-y-1 text-slate-500">
                <p>Ngày sinh: <strong className="text-slate-700">{p.dob || 'Chưa cập nhật'}</strong> · {p.gender === 'NAM' ? 'Nam' : p.gender === 'NU' ? 'Nữ' : 'Khác'}</p>
                <p className="flex items-center gap-1.5">
                  <Phone className="w-3.5 h-3.5 text-slate-400" />
                  <span>{p.phone}</span>
                </p>
                {p.identityCard && <p>CCCD: {p.identityCard}</p>}
                {p.healthInsuranceCode && (
                  <p className="text-emerald-700 font-semibold">Mã BHYT: {p.healthInsuranceCode}</p>
                )}
                {fullAddr && (
                  <p className="flex items-start gap-1.5 text-slate-400">
                    <MapPin className="w-3.5 h-3.5 text-slate-400 shrink-0 mt-0.5" />
                    <span>{fullAddr}</span>
                  </p>
                )}
              </div>
            </div>

            <div className="pt-3 border-t border-slate-100 flex justify-end gap-2 text-xs">
              <button
                onClick={() => handleOpenModal(p)}
                className="p-1.5 rounded-lg text-slate-500 hover:text-[#1A73E8] hover:bg-slate-50 flex items-center gap-1 font-semibold cursor-pointer"
              >
                <Edit2 className="w-3.5 h-3.5" /> Sửa
              </button>
              {p.relationship !== 'BAN_THAN' && (
                <button
                  onClick={() => handleDelete(p.id)}
                  className="p-1.5 rounded-lg text-rose-500 hover:bg-rose-50 flex items-center gap-1 font-semibold cursor-pointer"
                >
                  <Trash2 className="w-3.5 h-3.5" /> Xóa
                </button>
              )}
            </div>
          </div>
          );
        })}
      </div>

      {/* Edit/Create Modal */}
      <Modal
        isOpen={isModalOpen}
        onClose={() => setIsModalOpen(false)}
        title={editingProfile ? 'Cập nhật hồ sơ bệnh nhân' : 'Thêm hồ sơ người thân'}
      >
        <form onSubmit={handleSave} className="space-y-3.5 text-xs">
          <div>
            <label className="block font-bold text-slate-700 mb-1">Họ và tên (*)</label>
            <input
              type="text"
              required
              value={formData.fullName}
              onChange={(e) => setFormData({ ...formData, fullName: e.target.value })}
              className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
              placeholder="Nguyễn Văn A"
            />
          </div>

          <div className="grid grid-cols-2 gap-3">
            <div>
              <label className="block font-bold text-slate-700 mb-1">Ngày sinh (*)</label>
              <input
                type="date"
                required
                value={formData.dob}
                onChange={(e) => setFormData({ ...formData, dob: e.target.value })}
                className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
              />
            </div>
            <div>
              <label className="block font-bold text-slate-700 mb-1">Giới tính (*)</label>
              <select
                value={formData.gender}
                onChange={(e) => setFormData({ ...formData, gender: e.target.value as any })}
                className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
              >
                <option value="NAM">Nam</option>
                <option value="NU">Nữ</option>
                <option value="KHAC">Khác</option>
              </select>
            </div>
          </div>

          <div className="grid grid-cols-2 gap-3">
            <div>
              <label className="block font-bold text-slate-700 mb-1">Số điện thoại (*)</label>
              <input
                type="tel"
                required
                value={formData.phone}
                onChange={(e) => setFormData({ ...formData, phone: e.target.value })}
                className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
                placeholder="0912345678"
              />
            </div>
            <div>
              <label className="block font-bold text-slate-700 mb-1">Mối quan hệ (*)</label>
              <select
                value={formData.relationship}
                onChange={(e) => setFormData({ ...formData, relationship: e.target.value as any })}
                className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
              >
                <option value="BAN_THAN">Bản thân</option>
                <option value="CON_CAI">Con cái (Nhi)</option>
                <option value="BO_ME">Bố mẹ</option>
                <option value="VO_CHONG">Vợ / Chồng</option>
                <option value="NGUOI_THAN">Người thân khác</option>
              </select>
            </div>
          </div>

          <div className="grid grid-cols-2 gap-3">
            <div>
              <label className="block font-bold text-slate-700 mb-1">Số CCCD (Tùy chọn)</label>
              <input
                type="text"
                value={formData.identityCard}
                onChange={(e) => setFormData({ ...formData, identityCard: e.target.value })}
                className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
                placeholder="079..."
              />
            </div>
            <div>
              <label className="block font-bold text-slate-700 mb-1">Mã thẻ BHYT (Tùy chọn)</label>
              <input
                type="text"
                value={formData.healthInsuranceCode}
                onChange={(e) => setFormData({ ...formData, healthInsuranceCode: e.target.value })}
                className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
                placeholder="DN4..."
              />
            </div>
          </div>

          <div className="grid grid-cols-2 gap-3">
            <div>
              <label className="block font-bold text-slate-700 mb-1">Tỉnh / Thành phố</label>
              <select
                value={formData.province}
                onChange={(e) => setFormData({ ...formData, province: e.target.value })}
                className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
              >
                <option value="TP. Hồ Chí Minh">TP. Hồ Chí Minh</option>
                <option value="Hà Nội">Hà Nội</option>
                <option value="Đà Nẵng">Đà Nẵng</option>
                <option value="Bình Dương">Bình Dương</option>
                <option value="Đắk Lắk">Đắk Lắk</option>
                <option value="Tỉnh thành khác">Tỉnh thành khác</option>
              </select>
            </div>
            <div>
              <label className="block font-bold text-slate-700 mb-1">Quận / Huyện</label>
              <input
                type="text"
                value={formData.district}
                onChange={(e) => setFormData({ ...formData, district: e.target.value })}
                className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
                placeholder="Quận / Huyện"
              />
            </div>
          </div>

          <div>
            <label className="block font-bold text-slate-700 mb-1">Địa chỉ thường trú</label>
            <input
              type="text"
              value={formData.street}
              onChange={(e) => setFormData({ ...formData, street: e.target.value })}
              className="w-full p-2.5 bg-slate-50 border border-slate-200 rounded-xl"
              placeholder="Số nhà, tên đường, phường/xã..."
            />
          </div>

          <div className="pt-3 flex justify-end gap-2">
            <Button variant="outline" type="button" onClick={() => setIsModalOpen(false)}>
              Hủy
            </Button>
            <Button variant="primary" type="submit">
              Lưu hồ sơ
            </Button>
          </div>
        </form>
      </Modal>
    </div>
  );
};
