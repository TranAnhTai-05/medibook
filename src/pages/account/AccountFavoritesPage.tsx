import React, { useState, useEffect } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { Heart, Star, MapPin, Trash2, Stethoscope, Building2 } from 'lucide-react';
import { Doctor, Facility } from '../../types';
import { DoctorService, FacilityService, FavoriteService } from '../../services/api';
import { useAuth } from '../../context/AuthContext';
import { ImageWithFallback } from '../../components/ui/ImageWithFallback';
import { Button } from '../../components/ui/Button';
import { useToast } from '../../context/ToastContext';

export const AccountFavoritesPage: React.FC = () => {
  const { user } = useAuth();
  const { showToast } = useToast();
  const navigate = useNavigate();

  const [favoriteDoctors, setFavoriteDoctors] = useState<Doctor[]>([]);
  const [favoriteFacilities, setFavoriteFacilities] = useState<Facility[]>([]);
  const [loading, setLoading] = useState(true);

  const loadFavorites = async () => {
    if (!user?.id) return;
    try {
      const { doctorIds, facilityIds } = await FavoriteService.getFavorites(user.id);
      const [allDocs, allFacs] = await Promise.all([
        DoctorService.getAll(),
        FacilityService.getAll()
      ]);

      setFavoriteDoctors(allDocs.filter((d) => doctorIds.includes(d.id)));
      setFavoriteFacilities(allFacs.filter((f) => facilityIds.includes(f.id)));
    } catch (err) {
      console.warn('Error loading favorites:', err);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    loadFavorites();
  }, [user?.id]);

  const handleRemoveDoctor = async (docId: string) => {
    if (!user?.id) return;
    await FavoriteService.toggleFavorite(user.id, 'DOCTOR', docId);
    showToast('Đã xóa bác sĩ khỏi danh sách yêu thích', 'info');
    loadFavorites();
  };

  const handleRemoveFacility = async (facId: string) => {
    if (!user?.id) return;
    await FavoriteService.toggleFavorite(user.id, 'FACILITY', facId);
    showToast('Đã xóa cơ sở khỏi danh sách yêu thích', 'info');
    loadFavorites();
  };

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-xl font-bold text-slate-900">Bác sĩ & Cơ sở yêu thích</h1>
        <p className="text-xs text-slate-500 mt-0.5">
          Danh sách các chuyên gia và cơ sở y tế bạn đã lưu để đặt lịch nhanh
        </p>
      </div>

      {/* Doctors */}
      <div className="space-y-3">
        <div className="flex items-center justify-between">
          <h2 className="text-sm font-bold text-slate-800 uppercase tracking-wider flex items-center gap-2">
            <Stethoscope className="w-4 h-4 text-[#1A73E8]" />
            <span>Bác sĩ yêu thích ({favoriteDoctors.length})</span>
          </h2>
          <Link
            to="/dat-kham/bac-si"
            className="text-xs font-semibold text-[#1A73E8] hover:underline"
          >
            + Tìm thêm bác sĩ
          </Link>
        </div>

        {favoriteDoctors.length === 0 ? (
          <div className="bg-white rounded-3xl p-8 border border-slate-100 shadow-xs text-center space-y-2">
            <Heart className="w-10 h-10 text-slate-300 mx-auto stroke-[1.5]" />
            <p className="text-xs font-bold text-slate-700">Chưa có bác sĩ yêu thích nào</p>
            <p className="text-[11px] text-slate-400 max-w-sm mx-auto">
              Nhấn vào biểu tượng trái tim trên hồ sơ bác sĩ để lưu vào danh sách yêu thích.
            </p>
            <div className="pt-2">
              <Button
                size="sm"
                variant="outline"
                onClick={() => navigate('/dat-kham/bac-si')}
              >
                Khám phá Bác sĩ
              </Button>
            </div>
          </div>
        ) : (
          <div className="grid grid-cols-1 sm:grid-cols-3 gap-4">
            {favoriteDoctors.map((doc) => (
              <div
                key={doc.id}
                className="bg-white rounded-2xl p-4 border border-slate-100 shadow-xs flex flex-col justify-between space-y-3 relative group"
              >
                <div className="flex items-center gap-3">
                  <ImageWithFallback
                    src={doc.avatar}
                    alt={doc.fullName}
                    fallbackType="doctor"
                    className="w-12 h-12 rounded-full object-cover shrink-0"
                  />
                  <div className="truncate flex-1">
                    <p className="text-xs font-bold text-slate-900 truncate">
                      {doc.title} {doc.fullName}
                    </p>
                    <p className="text-[11px] text-slate-500 truncate">{doc.position}</p>
                    <span className="text-[10px] text-amber-600 font-semibold flex items-center gap-1 mt-0.5">
                      <Star className="w-3 h-3 fill-amber-400 text-amber-400" />
                      {doc.rating || 5.0} ({doc.reviewCount || 0})
                    </span>
                  </div>
                  <button
                    onClick={() => handleRemoveDoctor(doc.id)}
                    className="text-slate-300 hover:text-rose-500 p-1 transition-colors cursor-pointer"
                    title="Bỏ yêu thích"
                  >
                    <Trash2 className="w-3.5 h-3.5" />
                  </button>
                </div>
                <Button
                  size="sm"
                  variant="outline"
                  className="w-full text-xs"
                  onClick={() => navigate(`/dat-kham/bac-si/${doc.slug}`)}
                >
                  Đặt khám ngay
                </Button>
              </div>
            ))}
          </div>
        )}
      </div>

      {/* Facilities */}
      <div className="space-y-3 pt-4">
        <div className="flex items-center justify-between">
          <h2 className="text-sm font-bold text-slate-800 uppercase tracking-wider flex items-center gap-2">
            <Building2 className="w-4 h-4 text-emerald-600" />
            <span>Cơ sở y tế yêu thích ({favoriteFacilities.length})</span>
          </h2>
          <Link
            to="/dat-kham/benh-vien"
            className="text-xs font-semibold text-[#1A73E8] hover:underline"
          >
            + Tìm thêm cơ sở
          </Link>
        </div>

        {favoriteFacilities.length === 0 ? (
          <div className="bg-white rounded-3xl p-8 border border-slate-100 shadow-xs text-center space-y-2">
            <Building2 className="w-10 h-10 text-slate-300 mx-auto stroke-[1.5]" />
            <p className="text-xs font-bold text-slate-700">Chưa có cơ sở y tế yêu thích nào</p>
            <p className="text-[11px] text-slate-400 max-w-sm mx-auto">
              Lưu các bệnh viện hoặc phòng khám gần bạn để theo dõi lịch và đặt dịch vụ thuận tiện.
            </p>
            <div className="pt-2">
              <Button
                size="sm"
                variant="outline"
                onClick={() => navigate('/dat-kham/benh-vien')}
              >
                Xem Bệnh viện & Phòng khám
              </Button>
            </div>
          </div>
        ) : (
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
            {favoriteFacilities.map((fac) => (
              <div
                key={fac.id}
                className="bg-white rounded-2xl p-4 border border-slate-100 shadow-xs flex items-center gap-4 relative group"
              >
                <div className="w-16 h-16 rounded-xl overflow-hidden bg-slate-100 shrink-0">
                  <ImageWithFallback
                    src={fac.coverImage || fac.logo}
                    alt={fac.name}
                    fallbackType="facility"
                    className="w-full h-full object-cover"
                  />
                </div>
                <div className="truncate flex-1">
                  <div className="flex items-center justify-between">
                    <p className="text-sm font-bold text-slate-900 truncate">{fac.name}</p>
                    <button
                      onClick={() => handleRemoveFacility(fac.id)}
                      className="text-slate-300 hover:text-rose-500 p-1 cursor-pointer"
                      title="Bỏ yêu thích"
                    >
                      <Trash2 className="w-3.5 h-3.5" />
                    </button>
                  </div>
                  <p className="text-xs text-slate-500 truncate mt-0.5">{fac.address.full}</p>
                  <Link
                    to={`/dat-kham/benh-vien/${fac.slug}`}
                    className="text-xs text-[#1A73E8] font-semibold hover:underline mt-1 inline-block"
                  >
                    Xem chi tiết &rarr;
                  </Link>
                </div>
              </div>
            ))}
          </div>
        )}
      </div>
    </div>
  );
};
