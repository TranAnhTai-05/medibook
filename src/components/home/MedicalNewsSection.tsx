import React, { useState } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { Search, ArrowRight, Calendar, UserCheck } from 'lucide-react';
import { NewsArticle } from '../../types';
import { ImageWithFallback } from '../ui/ImageWithFallback';

interface MedicalNewsSectionProps {
  articles: NewsArticle[];
}

export const MedicalNewsSection: React.FC<MedicalNewsSectionProps> = ({ articles }) => {
  const [activeTab, setActiveTab] = useState<'THUOC' | 'DUOC_LIEU' | 'BENH' | 'CO_THE'>('THUOC');
  const [searchQuery, setSearchQuery] = useState('');
  const navigate = useNavigate();

  const tabs: { key: 'THUOC' | 'DUOC_LIEU' | 'BENH' | 'CO_THE'; label: string }[] = [
    { key: 'THUOC', label: 'Thuốc' },
    { key: 'DUOC_LIEU', label: 'Dược liệu' },
    { key: 'BENH', label: 'Bệnh lý' },
    { key: 'CO_THE', label: 'Cơ thể & Sinh lý' }
  ];

  let filtered = articles.filter((a) => a.category === activeTab);
  if (searchQuery.trim()) {
    const q = searchQuery.toLowerCase();
    filtered = filtered.filter((a) => a.title.toLowerCase().includes(q) || a.summary.toLowerCase().includes(q));
  }

  const primaryArticle = filtered[0];
  const secondaryArticles = filtered.slice(1, 5);

  return (
    <section className="py-12 bg-white/70 border-t border-slate-100">
      <div className="max-w-[1240px] mx-auto px-4 sm:px-6">
        {/* Header with Tagline */}
        <div className="flex flex-col md:flex-row md:items-end justify-between gap-4 mb-8">
          <div>
            <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-blue-50 text-[#1A73E8] text-xs font-bold mb-2">
              <span>Chính thống — Minh bạch — Trung lập</span>
            </div>
            <h2 className="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight">
              Tin Y tế & Cẩm nang Sức khỏe
            </h2>
            <p className="text-xs sm:text-sm text-slate-500 mt-0.5">
              Nguồn kiến thức y khoa được thẩm định bởi Hội đồng Bác sĩ và Dược sĩ chuyên môn
            </p>
          </div>

          <Link
            to="/tin-tuc"
            className="text-xs sm:text-sm font-semibold text-[#1A73E8] hover:underline flex items-center gap-1 shrink-0"
          >
            <span>Xem tất cả tin</span>
            <ArrowRight className="w-4 h-4" />
          </Link>
        </div>

        {/* Filter bar: Tabs + Search */}
        <div className="flex flex-col sm:flex-row items-stretch sm:items-center justify-between gap-4 mb-8 bg-slate-50 p-2 rounded-2xl border border-slate-100">
          {/* Tabs */}
          <div className="flex items-center gap-1 overflow-x-auto no-scrollbar">
            {tabs.map((tab) => (
              <button
                key={tab.key}
                onClick={() => {
                  setActiveTab(tab.key);
                  setSearchQuery('');
                }}
                className={`px-4 py-2 text-xs sm:text-sm font-semibold rounded-xl transition-all cursor-pointer whitespace-nowrap ${
                  activeTab === tab.key
                    ? 'bg-white text-[#1A73E8] shadow-sm font-bold'
                    : 'text-slate-600 hover:text-slate-900 hover:bg-slate-100/60'
                }`}
              >
                {tab.label}
              </button>
            ))}
          </div>

          {/* Quick Search in tab */}
          <div className="relative min-w-[220px]">
            <Search className="w-4 h-4 text-slate-400 absolute left-3 top-1/2 -translate-y-1/2" />
            <input
              type="text"
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              placeholder={`Tìm trong mục ${tabs.find((t) => t.key === activeTab)?.label}...`}
              className="w-full bg-white text-xs text-slate-800 rounded-xl pl-9 pr-3 py-2 border border-slate-200 focus:outline-none focus:border-[#1A73E8]"
            />
          </div>
        </div>

        {/* 1 Big Card + 4 Small Cards Grid */}
        {primaryArticle ? (
          <div className="grid grid-cols-1 lg:grid-cols-12 gap-6">
            {/* 1 Big Card */}
            <div
              onClick={() => navigate(`/tin-tuc/${primaryArticle.slug}`)}
              className="lg:col-span-6 bg-white rounded-2xl overflow-hidden border border-slate-100 shadow-sm card-hover cursor-pointer group flex flex-col justify-between"
            >
              <div>
                <div className="h-64 w-full overflow-hidden bg-slate-100 relative">
                  <ImageWithFallback
                    src={primaryArticle.coverImage}
                    alt={primaryArticle.title}
                    fallbackType="article"
                    className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
                  />
                  <span className="absolute top-3 left-3 bg-[#1A73E8] text-white text-[11px] font-bold px-2.5 py-1 rounded-md shadow-xs">
                    {tabs.find((t) => t.key === primaryArticle.category)?.label}
                  </span>
                </div>

                <div className="p-6 space-y-3">
                  <h3 className="text-lg sm:text-xl font-bold text-slate-900 group-hover:text-[#1A73E8] transition-colors leading-snug">
                    {primaryArticle.title}
                  </h3>
                  <p className="text-xs sm:text-sm text-slate-600 line-clamp-3 leading-relaxed">
                    {primaryArticle.summary}
                  </p>
                </div>
              </div>

              <div className="px-6 pb-6 pt-0 border-t border-slate-50 flex items-center justify-between text-xs text-slate-400 pt-3">
                <span className="flex items-center gap-1.5 font-medium text-slate-600">
                  <UserCheck className="w-3.5 h-3.5 text-[#1A73E8]" />
                  <span>Tham vấn: {primaryArticle.medicalReviewer.name}</span>
                </span>
                <span className="flex items-center gap-1">
                  <Calendar className="w-3.5 h-3.5" />
                  <span>{primaryArticle.updatedAt}</span>
                </span>
              </div>
            </div>

            {/* 4 Small Cards Column */}
            <div className="lg:col-span-6 grid grid-cols-1 sm:grid-cols-2 gap-4">
              {secondaryArticles.map((art) => (
                <div
                  key={art.id}
                  onClick={() => navigate(`/tin-tuc/${art.slug}`)}
                  className="bg-white rounded-2xl overflow-hidden border border-slate-100 shadow-sm card-hover cursor-pointer group p-4 flex flex-col justify-between"
                >
                  <div className="space-y-2.5">
                    <div className="h-32 w-full rounded-xl overflow-hidden bg-slate-100 relative">
                      <ImageWithFallback
                        src={art.coverImage}
                        alt={art.title}
                        fallbackType="article"
                        className="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
                      />
                    </div>
                    <h4 className="text-sm font-bold text-slate-900 group-hover:text-[#1A73E8] transition-colors line-clamp-2 leading-snug">
                      {art.title}
                    </h4>
                  </div>

                  <div className="pt-3 border-t border-slate-50 flex flex-col gap-1 text-[11px] text-slate-500">
                    <span className="truncate text-slate-600 font-medium">
                      Tham vấn: {art.medicalReviewer.name}
                    </span>
                    <span className="text-slate-400">Cập nhật: {art.updatedAt}</span>
                  </div>
                </div>
              ))}
            </div>
          </div>
        ) : (
          <div className="text-center py-12 text-slate-500 text-sm">
            Không tìm thấy bài viết nào trong chuyên mục này.
          </div>
        )}
      </div>
    </section>
  );
};
