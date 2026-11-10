import React, { useState, useEffect } from 'react';
import { useParams, Link, useNavigate } from 'react-router-dom';
import { Award, BookOpen } from 'lucide-react';
import { MedicalExpert, NewsArticle } from '../types';
import { ExpertService, ArticleService } from '../services/api';
import { ImageWithFallback } from '../components/ui/ImageWithFallback';
import { Button } from '../components/ui/Button';

export const ExpertProfilePage: React.FC = () => {
  const { slug } = useParams<{ slug: string }>();
  const navigate = useNavigate();
  const [expert, setExpert] = useState<MedicalExpert | null>(null);
  const [articles, setArticles] = useState<NewsArticle[]>([]);
  const [isLoading, setIsLoading] = useState(true);

  useEffect(() => {
    if (!slug) return;
    setIsLoading(true);
    ExpertService.getBySlug(slug).then((exp) => {
      if (exp) {
        setExpert(exp);
        window.document.title = `${exp.name} — Hội đồng Cố vấn MediBook`;
        ArticleService.getAll().then((list) => {
          setArticles(list.slice(0, 4));
        });
      }
      setIsLoading(false);
    });
  }, [slug]);

  if (isLoading) {
    return <div className="max-w-3xl mx-auto py-16 text-center text-sm text-slate-500">Đang tải hồ sơ chuyên gia...</div>;
  }

  if (!expert) {
    return (
      <div className="max-w-2xl mx-auto py-20 text-center space-y-4">
        <h2 className="text-xl font-bold text-slate-800">Không tìm thấy chuyên gia</h2>
        <Button onClick={() => navigate('/tin-tuc')}>Về trang Tin Y tế</Button>
      </div>
    );
  }

  return (
    <div className="max-w-[1000px] mx-auto px-4 sm:px-6 py-8 space-y-8">
      {/* Breadcrumb */}
      <nav className="flex items-center gap-2 text-xs text-slate-500">
        <Link to="/" className="hover:text-[#1A73E8]">Trang chủ</Link>
        <span>/</span>
        <Link to="/tin-tuc" className="hover:text-[#1A73E8]">Tin Y tế</Link>
        <span>/</span>
        <span className="font-semibold text-slate-800 truncate">{expert.name}</span>
      </nav>

      {/* Expert Profile Card */}
      <div className="bg-white rounded-3xl p-6 sm:p-8 border border-slate-100 shadow-sm flex flex-col sm:flex-row gap-6 items-center sm:items-start text-center sm:text-left">
        <ImageWithFallback
          src={expert.avatar}
          alt={expert.name}
          fallbackType="doctor"
          className="w-28 h-28 sm:w-36 sm:h-36 rounded-full object-cover ring-4 ring-blue-50 shadow-md shrink-0"
        />

        <div className="space-y-2 flex-1">
          <div className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-blue-50 text-[#1A73E8] text-xs font-bold">
            <Award className="w-4 h-4" />
            <span>{expert.title}</span>
          </div>

          <h1 className="text-2xl font-extrabold text-slate-900 tracking-tight">{expert.name}</h1>
          <p className="text-sm font-semibold text-slate-700">Chuyên môn: {expert.specialty}</p>
          <p className="text-xs text-slate-500">Nơi công tác: {expert.workplace}</p>
          <p className="text-xs sm:text-sm text-slate-600 leading-relaxed pt-2">{expert.bio}</p>
        </div>
      </div>

      {/* Reviewed Articles */}
      <div className="bg-white rounded-3xl p-6 sm:p-8 border border-slate-100 shadow-xs space-y-5">
        <div className="flex items-center justify-between pb-3 border-b border-slate-100">
          <h2 className="text-lg font-bold text-slate-900 flex items-center gap-2">
            <BookOpen className="w-5 h-5 text-[#1A73E8]" />
            <span>Các bài viết y khoa đã tham vấn & thẩm định ({articles.length})</span>
          </h2>
        </div>

        <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
          {articles.map((art) => (
            <Link
              key={art.id}
              to={`/tin-tuc/${art.slug}`}
              className="p-4 rounded-2xl bg-slate-50 hover:bg-blue-50/50 border border-slate-100 transition-colors flex gap-3.5 group"
            >
              <div className="w-16 h-16 rounded-xl overflow-hidden bg-slate-200 shrink-0">
                <ImageWithFallback
                  src={art.coverImage}
                  alt={art.title}
                  fallbackType="article"
                  className="w-full h-full object-cover"
                />
              </div>
              <div className="space-y-1">
                <h3 className="text-xs font-bold text-slate-900 group-hover:text-[#1A73E8] line-clamp-2 leading-snug">
                  {art.title}
                </h3>
                <span className="text-[11px] text-slate-400 block">{art.updatedAt}</span>
              </div>
            </Link>
          ))}
        </div>
      </div>
    </div>
  );
};
