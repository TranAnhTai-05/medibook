import React, { useState, useEffect } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { Search, Calendar, UserCheck } from 'lucide-react';
import { NewsArticle } from '../types';
import { ArticleService } from '../services/api';
import { ImageWithFallback } from '../components/ui/ImageWithFallback';
import { Pagination } from '../components/ui/Pagination';

export const NewsListPage: React.FC = () => {
  const [articles, setArticles] = useState<NewsArticle[]>([]);
  const [selectedCat, setSelectedCat] = useState<string>('ALL');
  const [keyword, setKeyword] = useState<string>('');
  const [currentPage, setCurrentPage] = useState<number>(1);
  const navigate = useNavigate();

  useEffect(() => {
    window.document.title = 'Tin Y tế & Cẩm nang Sức khỏe — MediBook';
    ArticleService.getAll().then(setArticles);
  }, []);

  const categories = [
    { key: 'ALL', label: 'Tất cả bài viết' },
    { key: 'THUOC', label: 'Thuốc' },
    { key: 'DUOC_LIEU', label: 'Dược liệu' },
    { key: 'BENH', label: 'Bệnh lý' },
    { key: 'CO_THE', label: 'Cơ thể & Sinh lý' },
    { key: 'TIN_TUC', label: 'Tin tức Y tế' }
  ];

  let filtered = articles;
  if (selectedCat !== 'ALL') {
    filtered = filtered.filter((a) => a.category === selectedCat);
  }
  if (keyword.trim()) {
    const q = keyword.toLowerCase().trim();
    filtered = filtered.filter((a) => a.title.toLowerCase().includes(q) || a.summary.toLowerCase().includes(q));
  }

  const itemsPerPage = 9;
  const totalPages = Math.ceil(filtered.length / itemsPerPage) || 1;
  const safeCurrentPage = Math.min(Math.max(1, currentPage), totalPages);
  const paginated = filtered.slice((safeCurrentPage - 1) * itemsPerPage, safeCurrentPage * itemsPerPage);

  const featured = articles[0];

  return (
    <div className="max-w-[1240px] mx-auto px-4 sm:px-6 py-8 space-y-10">
      {/* Header */}
      <div className="text-center max-w-2xl mx-auto space-y-3">
        <span className="text-xs font-bold uppercase tracking-wider text-[#1A73E8]">
          Cổng thông tin sức khỏe
        </span>
        <h1 className="text-3xl sm:text-4xl font-extrabold text-slate-900 tracking-tight">
          Tin Y tế & Cẩm nang Sức khỏe
        </h1>
        <p className="text-xs sm:text-sm text-slate-500">
          Chính thống — Minh bạch — Trung lập. Biên soạn bởi bác sĩ và dược sĩ chuyên khoa.
        </p>

        {/* Search Input */}
        <div className="max-w-md mx-auto pt-2">
          <div className="flex items-center bg-white rounded-full border border-slate-200 shadow-sm p-1.5 pl-4">
            <Search className="w-4 h-4 text-slate-400 mr-2 shrink-0" />
            <input
              type="text"
              value={keyword}
              onChange={(e) => {
                setKeyword(e.target.value);
                setCurrentPage(1);
              }}
              placeholder="Tìm kiếm bài viết y khoa..."
              className="w-full text-xs sm:text-sm text-slate-800 focus:outline-none"
            />
          </div>
        </div>
      </div>

      {/* Featured Banner Article */}
      {featured && !keyword && selectedCat === 'ALL' && (
        <div
          onClick={() => navigate(`/tin-tuc/${featured.slug}`)}
          className="bg-white rounded-3xl overflow-hidden border border-slate-100 shadow-sm card-hover cursor-pointer grid grid-cols-1 md:grid-cols-12 group"
        >
          <div className="md:col-span-7 h-64 md:h-80 overflow-hidden bg-slate-100">
            <ImageWithFallback
              src={featured.coverImage}
              alt={featured.title}
              fallbackType="article"
              className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
            />
          </div>
          <div className="md:col-span-5 p-6 sm:p-8 flex flex-col justify-between">
            <div className="space-y-3">
              <span className="text-xs font-bold text-[#1A73E8] bg-blue-50 px-3 py-1 rounded-full">
                Tiêu điểm y khoa
              </span>
              <h2 className="text-lg sm:text-xl font-bold text-slate-900 group-hover:text-[#1A73E8] transition-colors leading-snug">
                {featured.title}
              </h2>
              <p className="text-xs sm:text-sm text-slate-600 line-clamp-3 leading-relaxed">
                {featured.summary}
              </p>
            </div>

            <div className="pt-4 border-t border-slate-100 flex items-center justify-between text-xs text-slate-400">
              <span className="flex items-center gap-1 font-medium text-slate-600">
                <UserCheck className="w-3.5 h-3.5 text-[#1A73E8]" />
                <span>{featured.medicalReviewer.name}</span>
              </span>
              <span>{featured.updatedAt}</span>
            </div>
          </div>
        </div>
      )}

      {/* Categories Tabs */}
      <div className="flex items-center gap-2 overflow-x-auto no-scrollbar pb-2">
        {categories.map((c) => (
          <button
            key={c.key}
            onClick={() => {
              setSelectedCat(c.key);
              setCurrentPage(1);
            }}
            className={`px-4 py-2 rounded-full text-xs sm:text-sm font-semibold transition-colors cursor-pointer whitespace-nowrap ${
              selectedCat === c.key
                ? 'bg-[#1A73E8] text-white shadow-sm'
                : 'bg-white text-slate-600 hover:bg-slate-100 border border-slate-200'
            }`}
          >
            {c.label}
          </button>
        ))}
      </div>

      {/* Articles Grid */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
        {paginated.map((art) => (
          <div
            key={art.id}
            onClick={() => navigate(`/tin-tuc/${art.slug}`)}
            className="bg-white rounded-2xl overflow-hidden border border-slate-100 shadow-sm card-hover cursor-pointer group flex flex-col justify-between"
          >
            <div>
              <div className="h-44 w-full overflow-hidden bg-slate-100">
                <ImageWithFallback
                  src={art.coverImage}
                  alt={art.title}
                  fallbackType="article"
                  className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
                />
              </div>

              <div className="p-5 space-y-2.5">
                <h3 className="text-sm sm:text-base font-bold text-slate-900 group-hover:text-[#1A73E8] transition-colors line-clamp-2 leading-snug">
                  {art.title}
                </h3>
                <p className="text-xs text-slate-500 line-clamp-2 leading-relaxed">
                  {art.summary}
                </p>
              </div>
            </div>

            <div className="px-5 pb-5 pt-0 border-t border-slate-50 flex items-center justify-between text-[11px] text-slate-400 pt-3">
              <span className="truncate max-w-[160px] text-slate-600 font-medium">
                {art.medicalReviewer.name}
              </span>
              <span className="flex items-center gap-1 shrink-0">
                <Calendar className="w-3 h-3" />
                <span>{art.updatedAt}</span>
              </span>
            </div>
          </div>
        ))}
      </div>

      {/* Pagination */}
      <Pagination
        currentPage={safeCurrentPage}
        totalPages={totalPages}
        onPageChange={(p) => {
          setCurrentPage(p);
          window.scrollTo({ top: 0, behavior: 'smooth' });
        }}
      />
    </div>
  );
};
