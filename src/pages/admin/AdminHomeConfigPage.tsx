import { useState, useEffect } from 'react';
import { systemService } from '../../services/api';
import { HomeSectionConfig } from '../../types';
import { Button } from '../../components/ui/Button';
import { ArrowUp, ArrowDown, Save, ExternalLink } from 'lucide-react';
import { useToast } from '../../context/ToastContext';

export default function AdminHomeConfigPage() {
  const [sections, setSections] = useState<HomeSectionConfig[]>([]);
  const [loading, setLoading] = useState(true);
  const { showToast } = useToast();

  useEffect(() => {
    async function load() {
      setLoading(true);
      const res = await systemService.getHomeSections();
      setSections(res);
      setLoading(false);
    }
    load();
  }, []);

  const moveUp = (index: number) => {
    if (index === 0) return;
    const items = [...sections];
    const temp = items[index];
    items[index] = items[index - 1];
    items[index - 1] = temp;
    items.forEach((it, idx) => { it.order = idx + 1; });
    setSections(items);
  };

  const moveDown = (index: number) => {
    if (index === sections.length - 1) return;
    const items = [...sections];
    const temp = items[index];
    items[index] = items[index + 1];
    items[index + 1] = temp;
    items.forEach((it, idx) => { it.order = idx + 1; });
    setSections(items);
  };

  const toggleSection = (id: string) => {
    setSections(prev => prev.map(s => s.id === id ? { ...s, enabled: !s.enabled } : s));
  };

  const handleNameChange = (id: string, val: string) => {
    setSections(prev => prev.map(s => s.id === id ? { ...s, name: val } : s));
  };

  const handleSaveAll = async () => {
    await systemService.updateHomeSections(sections);
    showToast('Đã lưu cấu hình 14 khối Trang chủ thành công!', 'success');
  };

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">Cấu hình Trang chủ (14 Khối)</h1>
          <p className="text-sm text-gray-500">Điều chỉnh thứ tự hiển thị, bật/tắt khối và thay đổi nội dung các section</p>
        </div>
        <div className="flex items-center gap-2">
          <Button variant="outline" size="sm" onClick={() => window.open('/', '_blank')}>
            <ExternalLink className="w-4 h-4 mr-2" />
            Xem trước Trang chủ
          </Button>
          <Button size="sm" onClick={handleSaveAll}>
            <Save className="w-4 h-4 mr-2" />
            Lưu thay đổi
          </Button>
        </div>
      </div>

      {/* Sections List */}
      <div className="bg-white rounded-xl border border-gray-100 shadow-sm divide-y divide-gray-100 overflow-hidden">
        {loading ? (
          <div className="p-12 text-center text-gray-400">Đang tải cấu hình trang chủ...</div>
        ) : (
          sections.map((sec, idx) => (
            <div
              key={sec.id}
              className={`p-4 sm:p-5 flex flex-col md:flex-row md:items-center justify-between gap-4 transition-colors ${
                sec.enabled ? 'bg-white' : 'bg-gray-50/70 opacity-60'
              }`}
            >
              <div className="flex items-center gap-4">
                <div className="flex flex-col items-center justify-center w-8 text-xs font-bold text-gray-400">
                  #{idx + 1}
                </div>

                {/* Switch */}
                <label className="relative inline-flex items-center cursor-pointer">
                  <input
                    type="checkbox"
                    checked={sec.enabled}
                    onChange={() => toggleSection(sec.id)}
                    className="sr-only peer"
                  />
                  <div className="w-10 h-5 bg-gray-200 peer-focus:outline-none rounded-full peer peer-checked:after:translate-x-full peer-checked:after:border-white after:content-[''] after:absolute after:top-[2px] after:left-[2px] after:bg-white after:border-gray-300 after:border after:rounded-full after:h-4 after:w-4 after:transition-all peer-checked:bg-primary"></div>
                </label>

                {/* Section title & inputs */}
                <div className="flex-1 min-w-[280px]">
                  <div className="flex items-center gap-2">
                    <span className="font-mono text-[11px] text-gray-400 uppercase">{sec.id}</span>
                    <span className="text-xs font-semibold text-gray-900">{sec.name}</span>
                  </div>
                  <input
                    type="text"
                    value={sec.name}
                    onChange={(e) => handleNameChange(sec.id, e.target.value)}
                    className="w-full mt-1.5 px-3 py-1.5 text-xs bg-gray-50 border border-gray-200 rounded-lg focus:outline-none focus:ring-1 focus:ring-primary font-medium"
                    placeholder="Tên hiển thị khối"
                  />
                </div>
              </div>

              {/* Action Buttons: Up/Down */}
              <div className="flex items-center gap-2 self-end md:self-center">
                <button
                  onClick={() => moveUp(idx)}
                  disabled={idx === 0}
                  className="p-2 rounded-lg bg-gray-50 hover:bg-gray-100 text-gray-600 disabled:opacity-30 border border-gray-200"
                  title="Di chuyển lên trên"
                >
                  <ArrowUp className="w-4 h-4" />
                </button>
                <button
                  onClick={() => moveDown(idx)}
                  disabled={idx === sections.length - 1}
                  className="p-2 rounded-lg bg-gray-50 hover:bg-gray-100 text-gray-600 disabled:opacity-30 border border-gray-200"
                  title="Di chuyển xuống dưới"
                >
                  <ArrowDown className="w-4 h-4" />
                </button>
              </div>
            </div>
          ))
        )}
      </div>
    </div>
  );
}
