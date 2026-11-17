import { useState, useEffect } from 'react';
import { specialtyService } from '../../services/api';
import { Specialty } from '../../types';
import { SpecialtyIcon } from '../../components/ui/SpecialtyIcon';
import { Button } from '../../components/ui/Button';
import { Search, ArrowUp, ArrowDown, Edit2, X } from 'lucide-react';
import { useToast } from '../../context/ToastContext';

export default function AdminSpecialtiesPage() {
  const [specialties, setSpecialties] = useState<Specialty[]>([]);
  const [search, setSearch] = useState('');
  const [loading, setLoading] = useState(true);
  const { showToast } = useToast();

  // Edit modal
  const [editingSpecialty, setEditingSpecialty] = useState<Specialty | null>(null);
  const [nameInput, setNameInput] = useState('');

  useEffect(() => {
    async function load() {
      setLoading(true);
      const res = await specialtyService.getAll();
      setSpecialties(res);
      setLoading(false);
    }
    load();
  }, []);

  // Khóa cuộn trang nền khi mở modal để chống giật trang
  useEffect(() => {
    if (editingSpecialty) {
      const originalOverflow = document.body.style.overflow;
      document.body.style.overflow = 'hidden';
      return () => {
        document.body.style.overflow = originalOverflow;
      };
    }
  }, [editingSpecialty]);

  const moveUp = async (id: string) => {
    const index = specialties.findIndex(s => s.id === id);
    if (index <= 0) return;
    const items = [...specialties];
    const temp = items[index];
    items[index] = items[index - 1];
    items[index - 1] = temp;
    const reordered = items.map((s, idx) => ({ ...s, order: idx + 1 }));
    setSpecialties(reordered);
    try {
      await Promise.all([
        specialtyService.update(reordered[index - 1].id, { order: reordered[index - 1].order }),
        specialtyService.update(reordered[index].id, { order: reordered[index].order })
      ]);
      showToast('success', 'Đã đổi thứ tự hiển thị chuyên khoa');
    } catch {
      showToast('error', 'Không thể lưu thứ tự chuyên khoa');
    }
  };

  const moveDown = async (id: string) => {
    const index = specialties.findIndex(s => s.id === id);
    if (index < 0 || index >= specialties.length - 1) return;
    const items = [...specialties];
    const temp = items[index];
    items[index] = items[index + 1];
    items[index + 1] = temp;
    const reordered = items.map((s, idx) => ({ ...s, order: idx + 1 }));
    setSpecialties(reordered);
    try {
      await Promise.all([
        specialtyService.update(reordered[index].id, { order: reordered[index].order }),
        specialtyService.update(reordered[index + 1].id, { order: reordered[index + 1].order })
      ]);
      showToast('success', 'Đã đổi thứ tự hiển thị chuyên khoa');
    } catch {
      showToast('error', 'Không thể lưu thứ tự chuyên khoa');
    }
  };

  const toggleHome = async (id: string) => {
    const target = specialties.find(s => s.id === id);
    if (!target) return;
    const nextShowHome = !target.showHome;
    setSpecialties(prev => prev.map(s => s.id === id ? { ...s, showHome: nextShowHome } : s));
    try {
      await specialtyService.update(id, { showHome: nextShowHome });
      showToast('success', 'Đã cập nhật trạng thái hiển thị chuyên khoa');
    } catch {
      showToast('error', 'Không thể cập nhật trạng thái chuyên khoa');
    }
  };

  const handleEdit = (sp: Specialty) => {
    setEditingSpecialty(sp);
    setNameInput(sp.name);
  };

  const handleSaveEdit = async () => {
    if (!editingSpecialty) return;
    try {
      await specialtyService.update(editingSpecialty.id, { name: nameInput });
      setSpecialties(prev => prev.map(s => s.id === editingSpecialty.id ? { ...s, name: nameInput } : s));
      setEditingSpecialty(null);
      showToast('success', 'Đã lưu tên chuyên khoa thành công');
    } catch {
      showToast('error', 'Không thể lưu tên chuyên khoa');
    }
  };

  const filtered = specialties.filter(s => s.name.toLowerCase().includes(search.toLowerCase()));

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">Quản lý Chuyên khoa (40 chuyên khoa)</h1>
          <p className="text-sm text-gray-500">Cấu hình thứ tự hiển thị, huy hiệu nổi bật và biểu tượng minh họa pastel</p>
        </div>
      </div>

      {/* Filter */}
      <div className="bg-white p-4 rounded-xl border border-gray-100 shadow-sm flex items-center justify-between gap-4">
        <div className="relative flex-1 max-w-sm">
          <Search className="w-4 h-4 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
          <input
            type="text"
            placeholder="Tìm tên chuyên khoa..."
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            className="w-full pl-9 pr-3 py-2 text-xs bg-gray-50 border border-gray-200 rounded-lg focus:outline-none focus:ring-1 focus:ring-primary"
          />
        </div>
        <span className="text-xs text-gray-500">
          Đang hiển thị {filtered.length} / {specialties.length} chuyên khoa
        </span>
      </div>

      {/* Table */}
      <div className="bg-white rounded-xl border border-gray-100 shadow-sm overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full text-left text-xs text-gray-600">
            <thead className="bg-gray-50 font-semibold text-gray-500 uppercase border-b border-gray-100">
              <tr>
                <th className="px-4 py-3.5 w-16">Thứ tự</th>
                <th className="px-4 py-3.5">Biểu tượng & Tên chuyên khoa</th>
                <th className="px-4 py-3.5">Đường dẫn slug</th>
                <th className="px-4 py-3.5 text-center">Nổi bật trang chủ</th>
                <th className="px-4 py-3.5 text-center">Đổi vị trí</th>
                <th className="px-4 py-3.5 text-right">Sửa</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-gray-100">
              {loading ? (
                <tr>
                  <td colSpan={6} className="text-center py-10 text-gray-400">Đang tải chuyên khoa...</td>
                </tr>
              ) : (
                filtered.map((item, index) => (
                  <tr key={item.id} className="hover:bg-blue-50/20 transition-colors">
                    <td className="px-4 py-3.5 font-bold text-gray-400 text-center">
                      #{index + 1}
                    </td>
                    <td className="px-4 py-3.5">
                      <div className="flex items-center gap-3">
                        <SpecialtyIcon iconName={item.iconName} name={item.name} size={36} />
                        <div>
                          <span className="font-bold text-gray-900 text-sm block">{item.name}</span>
                          <span className="text-[11px] text-gray-400">{item.doctorCount || 12} bác sĩ trực tuyến</span>
                        </div>
                      </div>
                    </td>
                    <td className="px-4 py-3.5 font-mono text-gray-500">
                      /chuyen-khoa/{item.slug}
                    </td>
                    <td className="px-4 py-3.5 text-center">
                      <label className="relative inline-flex items-center cursor-pointer">
                        <input
                          type="checkbox"
                          checked={item.showHome}
                          onChange={() => toggleHome(item.id)}
                          className="sr-only peer"
                        />
                        <div className="w-9 h-5 bg-gray-200 peer-focus:outline-none rounded-full peer peer-checked:after:translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[2px] after:left-[2px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-4 after:w-4 after:transition-all peer-checked:bg-primary"></div>
                      </label>
                    </td>
                    <td className="px-4 py-3.5 text-center space-x-1">
                      <button
                        onClick={() => moveUp(item.id)}
                        disabled={specialties.findIndex(s => s.id === item.id) === 0}
                        className="p-1 rounded text-gray-400 hover:text-gray-700 disabled:opacity-30"
                        title="Đẩy lên"
                      >
                        <ArrowUp className="w-4 h-4" />
                      </button>
                      <button
                        onClick={() => moveDown(item.id)}
                        disabled={specialties.findIndex(s => s.id === item.id) === specialties.length - 1}
                        className="p-1 rounded text-gray-400 hover:text-gray-700 disabled:opacity-30"
                        title="Đẩy xuống"
                      >
                        <ArrowDown className="w-4 h-4" />
                      </button>
                    </td>
                    <td className="px-4 py-3.5 text-right">
                      <button
                        onClick={() => handleEdit(item)}
                        className="p-1.5 rounded-lg text-gray-400 hover:text-primary hover:bg-gray-100"
                      >
                        <Edit2 className="w-4 h-4" />
                      </button>
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>
      </div>

      {/* Edit Specialty Modal */}
      {editingSpecialty && (
        <div className="fixed inset-0 z-50 bg-black/50 flex items-center justify-center p-4 overscroll-contain">
          <div className="bg-white rounded-2xl max-w-sm w-full p-6 shadow-xl overscroll-contain animate-in fade-in zoom-in-95 duration-150">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100 mb-4">
              <h3 className="font-bold text-gray-900 text-sm">Chỉnh sửa chuyên khoa</h3>
              <button
                type="button"
                onClick={() => setEditingSpecialty(null)}
                className="cursor-pointer p-1 text-gray-400 hover:text-gray-600"
              >
                <X className="w-4 h-4" />
              </button>
            </div>

            <div className="space-y-3">
              <div>
                <label className="text-xs font-semibold text-gray-700 block mb-1">Tên chuyên khoa</label>
                <input
                  type="text"
                  value={nameInput}
                  onChange={(e) => setNameInput(e.target.value)}
                  className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                />
              </div>
            </div>

            <div className="mt-5 flex justify-end gap-2">
              <Button type="button" variant="ghost" size="sm" onClick={() => setEditingSpecialty(null)}>Hủy</Button>
              <Button type="button" size="sm" onClick={handleSaveEdit}>Lưu</Button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
