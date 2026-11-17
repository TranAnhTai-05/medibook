import { useState, useEffect } from 'react';
import { articleService, expertService } from '../../services/api';
import { NewsArticle, MedicalExpert } from '../../types';
import { Button } from '../../components/ui/Button';
import {
  Search, Plus, Edit2, Trash2, CheckCircle2, UserCheck, X
} from 'lucide-react';
import { useToast } from '../../context/ToastContext';

export default function AdminNewsPage() {
  const [articles, setArticles] = useState<NewsArticle[]>([]);
  const [experts, setExperts] = useState<MedicalExpert[]>([]);
  const [loading, setLoading] = useState(true);
  const [categoryFilter, setCategoryFilter] = useState('ALL');
  const [search, setSearch] = useState('');
  const { showToast } = useToast();

  // Create / Edit modal
  const [isModalOpen, setIsModalOpen] = useState(false);
  const [editingArticle, setEditingArticle] = useState<NewsArticle | null>(null);

  const [formData, setFormData] = useState({
    title: '',
    category: 'TIN_TUC' as NewsArticle['category'],
    summary: '',
    content: '',
    reviewerName: '',
    authorName: 'Ban Biên Tập Y Khoa MediBook',
    tags: 'sức khỏe, y tế',
  });

  useEffect(() => {
    async function load() {
      setLoading(true);
      const [arts, exps] = await Promise.all([
        articleService.getAll(),
        expertService.getAll()
      ]);
      setArticles(arts);
      setExperts(exps);
      setLoading(false);
    }
    load();
  }, []);

  // Khóa cuộn trang nền khi mở modal để chống giật trang
  useEffect(() => {
    if (isModalOpen) {
      const originalOverflow = document.body.style.overflow;
      document.body.style.overflow = 'hidden';
      return () => {
        document.body.style.overflow = originalOverflow;
      };
    }
  }, [isModalOpen]);

  const filtered = articles.filter(art => {
    const matchCategory = categoryFilter === 'ALL' || art.category === categoryFilter;
    const matchSearch = art.title.toLowerCase().includes(search.toLowerCase()) ||
                        (art.authorName || '').toLowerCase().includes(search.toLowerCase());
    return matchCategory && matchSearch;
  });

  const handleOpenAdd = () => {
    setEditingArticle(null);
    setFormData({
      title: '',
      category: 'TIN_TUC',
      summary: '',
      content: '## 1. Giới thiệu tổng quan\n\nThông tin chi tiết về nội dung y khoa...',
      reviewerName: experts[0]?.name || 'Nguyễn Tri Thức',
      authorName: 'Ban Biên Tập Y Khoa MediBook',
      tags: 'sức khỏe, điều trị',
    });
    setIsModalOpen(true);
  };

  const handleOpenEdit = (art: NewsArticle) => {
    setEditingArticle(art);
    setFormData({
      title: art.title,
      category: art.category,
      summary: art.summary,
      content: art.content,
      reviewerName: art.medicalReviewer?.name || '',
      authorName: art.authorName,
      tags: art.tags?.join(', ') || '',
    });
    setIsModalOpen(true);
  };

  const handleSave = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!formData.title.trim()) {
      showToast('Vui lòng nhập tiêu đề bài viết', 'error');
      return;
    }

    try {
      if (editingArticle) {
        const updates: Partial<NewsArticle> = {
          title: formData.title,
          category: formData.category,
          summary: formData.summary,
          content: formData.content,
          authorName: formData.authorName,
          medicalReviewer: {
            ...editingArticle.medicalReviewer,
            name: formData.reviewerName,
          }
        };
        const updated = await articleService.update(editingArticle.id, updates);
        setArticles(prev => prev.map(a => a.id === editingArticle.id ? updated : a));
        showToast(`Đã cập nhật bài viết: ${formData.title}`, 'success');
      } else {
        const newArtData: Omit<NewsArticle, 'id'> = {
          slug: formData.title.toLowerCase().replace(/\s+/g, '-'),
          title: formData.title,
          category: formData.category,
          coverImage: 'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=600&auto=format&fit=crop&q=80',
          authorName: formData.authorName,
          medicalReviewer: {
            name: formData.reviewerName,
            title: 'Hội đồng tham vấn y khoa',
            avatar: 'https://images.unsplash.com/photo-1622253692010-333f2da6031d?w=100&auto=format&fit=crop&q=80'
          },
          updatedAt: new Date().toISOString().split('T')[0],
          summary: formData.summary,
          content: formData.content,
          tags: formData.tags.split(',').map(t => t.trim()).filter(Boolean),
          views: 1,
          status: 'PUBLISHED',
          references: ['Bộ Y Tế Việt Nam', 'WHO Guidelines']
        };
        const created = await articleService.create(newArtData);
        setArticles(prev => [created, ...prev]);
        showToast(`Đã xuất bản bài viết mới: ${formData.title}`, 'success');
      }
      setIsModalOpen(false);
    } catch (err: any) {
      showToast(err?.message || 'Không thể lưu bài viết', 'error');
    }
  };

  const handleDelete = async (id: string, title: string) => {
    if (!confirm(`Bạn có chắc muốn xóa bài viết "${title}"?`)) return;
    try {
      await articleService.delete(id);
      setArticles(prev => prev.filter(a => a.id !== id));
      showToast('Đã xóa bài viết', 'success');
    } catch (err: any) {
      showToast(err?.message || 'Không thể xóa bài viết', 'error');
    }
  };

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">Quản trị Tin Y tế & CMS</h1>
          <p className="text-sm text-gray-500">Quản lý kho bài viết, kiến thức thuốc, bệnh học và hội đồng kiểm duyệt chuyên môn</p>
        </div>
        <Button onClick={handleOpenAdd}>
          <Plus className="w-4 h-4 mr-2" />
          Viết bài mới
        </Button>
      </div>

      {/* Tabs */}
      <div className="flex border-b border-gray-200 gap-6 text-sm font-semibold">
        {[
          { key: 'ALL', label: 'Tất cả bài viết' },
          { key: 'THUOC', label: 'Thuốc' },
          { key: 'DUOC_LIEU', label: 'Dược liệu' },
          { key: 'BENH', label: 'Bệnh học' },
          { key: 'CO_THE', label: 'Cơ thể người' },
          { key: 'TIN_TUC', label: 'Tin tức y tế' },
        ].map(tab => (
          <button
            key={tab.key}
            onClick={() => setCategoryFilter(tab.key)}
            className={`pb-3 border-b-2 transition-colors ${
              categoryFilter === tab.key
                ? 'border-primary text-primary'
                : 'border-transparent text-gray-500 hover:text-gray-900'
            }`}
          >
            {tab.label}
          </button>
        ))}
      </div>

      {/* Search Bar */}
      <div className="bg-white p-4 rounded-xl border border-gray-100 shadow-sm flex items-center justify-between gap-4">
        <div className="relative flex-1 max-w-md">
          <Search className="w-4 h-4 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
          <input
            type="text"
            placeholder="Tìm theo tiêu đề, tác giả..."
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            className="w-full pl-9 pr-3 py-2 text-xs bg-gray-50 border border-gray-200 rounded-lg focus:outline-none focus:ring-1 focus:ring-primary"
          />
        </div>
        <span className="text-xs text-gray-400">Tổng cộng {filtered.length} bài viết</span>
      </div>

      {/* Articles Table */}
      <div className="bg-white rounded-xl border border-gray-100 shadow-sm overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full text-left text-xs text-gray-600">
            <thead className="bg-gray-50 font-semibold text-gray-500 uppercase border-b border-gray-100">
              <tr>
                <th className="px-4 py-3.5">Bài viết</th>
                <th className="px-4 py-3.5">Chuyên mục</th>
                <th className="px-4 py-3.5">Người tham vấn y khoa</th>
                <th className="px-4 py-3.5">Lượt xem</th>
                <th className="px-4 py-3.5">Trạng thái</th>
                <th className="px-4 py-3.5 text-right">Thao tác</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-gray-100">
              {loading ? (
                <tr>
                  <td colSpan={6} className="text-center py-10 text-gray-400">Đang tải bài viết...</td>
                </tr>
              ) : filtered.length === 0 ? (
                <tr>
                  <td colSpan={6} className="text-center py-10 text-gray-400">Không có bài viết phù hợp</td>
                </tr>
              ) : (
                filtered.map((art) => (
                  <tr key={art.id} className="hover:bg-blue-50/20 transition-colors">
                    <td className="px-4 py-3.5 max-w-xs">
                      <div className="font-bold text-gray-900 text-sm line-clamp-1">{art.title}</div>
                      <div className="text-[11px] text-gray-400 mt-0.5 line-clamp-1">{art.summary}</div>
                    </td>
                    <td className="px-4 py-3.5">
                      <span className="px-2.5 py-1 rounded bg-blue-50 text-primary font-semibold text-[11px]">
                        {art.category === 'THUOC' ? 'Thuốc' :
                         art.category === 'DUOC_LIEU' ? 'Dược liệu' :
                         art.category === 'BENH' ? 'Bệnh' :
                         art.category === 'CO_THE' ? 'Cơ thể' : 'Tin tức'}
                      </span>
                    </td>
                    <td className="px-4 py-3.5">
                      <div className="flex items-center gap-1.5 text-gray-800 font-medium">
                        <UserCheck className="w-3.5 h-3.5 text-emerald-600 flex-shrink-0" />
                        <span>{art.medicalReviewer?.name || 'Hội đồng y khoa'}</span>
                      </div>
                      <span className="text-[10px] text-gray-400 block">{art.authorName}</span>
                    </td>
                    <td className="px-4 py-3.5 font-bold text-gray-800">
                      {art.views?.toLocaleString('vi-VN') || '1,240'}
                    </td>
                    <td className="px-4 py-3.5">
                      <span className="inline-flex items-center gap-1 text-[11px] font-semibold text-emerald-600 bg-emerald-50 px-2 py-0.5 rounded-full">
                        <CheckCircle2 className="w-3 h-3" /> Đã xuất bản
                      </span>
                    </td>
                    <td className="px-4 py-3.5 text-right space-x-1">
                      <button
                        onClick={() => handleOpenEdit(art)}
                        className="p-1.5 rounded-lg text-gray-400 hover:text-primary hover:bg-gray-100"
                        title="Chỉnh sửa"
                      >
                        <Edit2 className="w-4 h-4" />
                      </button>
                      <button
                        onClick={() => handleDelete(art.id, art.title)}
                        className="p-1.5 rounded-lg text-gray-400 hover:text-red-600 hover:bg-red-50"
                        title="Xóa"
                      >
                        <Trash2 className="w-4 h-4" />
                      </button>
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>
      </div>

      {/* Modal Add / Edit Article */}
      {isModalOpen && (
        <div className="fixed inset-0 z-50 bg-black/50 flex items-center justify-center p-4 overscroll-contain">
          <div className="bg-white rounded-2xl max-w-2xl w-full p-6 shadow-xl max-h-[90vh] overflow-y-auto overscroll-contain animate-in fade-in zoom-in-95 duration-150">
            <div className="flex items-center justify-between pb-3 border-b border-gray-100">
              <h3 className="font-bold text-gray-900 text-base">
                {editingArticle ? 'Chỉnh sửa bài viết' : 'Soạn bài viết y khoa mới'}
              </h3>
              <button
                type="button"
                onClick={() => setIsModalOpen(false)}
                className="cursor-pointer p-1 text-gray-400 hover:text-gray-600"
              >
                <X className="w-5 h-5 text-gray-400" />
              </button>
            </div>

            <form onSubmit={handleSave} className="py-4 space-y-3.5 text-xs">
              <div className="grid grid-cols-3 gap-3">
                <div className="col-span-2">
                  <label className="font-semibold text-gray-700 block mb-1">Tiêu đề bài viết</label>
                  <input
                    type="text"
                    required
                    value={formData.title}
                    onChange={(e) => setFormData({ ...formData, title: e.target.value })}
                    placeholder="Hướng dẫn sử dụng thuốc Paracetamol đúng cách..."
                    className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                  />
                </div>
                <div>
                  <label className="font-semibold text-gray-700 block mb-1">Chuyên mục</label>
                  <select
                    value={formData.category}
                    onChange={(e) => setFormData({ ...formData, category: e.target.value as any })}
                    className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                  >
                    <option value="THUOC">Thuốc</option>
                    <option value="DUOC_LIEU">Dược liệu</option>
                    <option value="BENH">Bệnh học</option>
                    <option value="CO_THE">Cơ thể</option>
                    <option value="TIN_TUC">Tin tức y tế</option>
                  </select>
                </div>
              </div>

              <div>
                <label className="font-semibold text-gray-700 block mb-1">Bác sĩ / Chuyên gia kiểm duyệt</label>
                <select
                  value={formData.reviewerName}
                  onChange={(e) => setFormData({ ...formData, reviewerName: e.target.value })}
                  className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                >
                  {experts.map(exp => (
                    <option key={exp.id} value={`${exp.title} ${exp.name}`}>
                      {exp.title} {exp.name} - {exp.specialty}
                    </option>
                  ))}
                </select>
              </div>

              <div>
                <label className="font-semibold text-gray-700 block mb-1">Tóm tắt ngắn (Lead paragraph)</label>
                <textarea
                  rows={2}
                  value={formData.summary}
                  onChange={(e) => setFormData({ ...formData, summary: e.target.value })}
                  placeholder="Nội dung tóm tắt hiển thị trên danh sách và thẻ xem trước..."
                  className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs"
                />
              </div>

              <div>
                <label className="font-semibold text-gray-700 block mb-1">Nội dung bài viết (Định dạng Markdown)</label>
                <textarea
                  rows={6}
                  value={formData.content}
                  onChange={(e) => setFormData({ ...formData, content: e.target.value })}
                  className="w-full px-3 py-2 bg-gray-50 border border-gray-200 rounded-lg text-xs font-mono"
                />
              </div>

              <div className="pt-3 border-t border-gray-100 flex justify-end gap-2">
                <Button type="button" variant="ghost" size="sm" onClick={() => setIsModalOpen(false)}>
                  Hủy bỏ
                </Button>
                <Button type="submit" size="sm">
                  {editingArticle ? 'Lưu bài viết' : 'Xuất bản bài viết'}
                </Button>
              </div>
            </form>
          </div>
        </div>
      )}
    </div>
  );
}
