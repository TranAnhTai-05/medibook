import React, { useState, useEffect } from 'react';
import { useParams, Link, useNavigate } from 'react-router-dom';
import {
  Calendar,
  Share2,
  BookOpen,
  ArrowRight
} from 'lucide-react';
import { NewsArticle } from '../types';
import { ArticleService } from '../services/api';
import { ImageWithFallback } from '../components/ui/ImageWithFallback';
import { Avatar } from '../components/ui/Avatar';
import { Button } from '../components/ui/Button';
import { useToast } from '../context/ToastContext';

export const NewsDetailPage: React.FC = () => {
  const { slug } = useParams<{ slug: string }>();
  const navigate = useNavigate();
  const { showToast } = useToast();

  const [article, setArticle] = useState<NewsArticle | null>(null);
  const [relatedArticles, setRelatedArticles] = useState<NewsArticle[]>([]);
  const [isLoading, setIsLoading] = useState(true);

  useEffect(() => {
    if (!slug) return;
    setIsLoading(true);
    ArticleService.getBySlug(slug).then((art) => {
      if (art) {
        setArticle(art);
        window.document.title = `${art.title} — MediBook`;
        ArticleService.getByCategory(art.category).then((list) => {
          setRelatedArticles(list.filter((a) => a.id !== art.id).slice(0, 3));
        });
      }
      setIsLoading(false);
    });
  }, [slug]);

  if (isLoading) {
    return <div className="max-w-4xl mx-auto py-16 text-center text-sm text-slate-500">Đang tải bài viết...</div>;
  }

  if (!article) {
    return (
      <div className="max-w-2xl mx-auto py-20 text-center space-y-4">
        <h2 className="text-xl font-bold text-slate-800">Không tìm thấy bài viết</h2>
        <Button onClick={() => navigate('/tin-tuc')}>Về trang Tin Y tế</Button>
      </div>
    );
  }

  const handleShare = () => {
    navigator.clipboard?.writeText(window.location.href);
    showToast('Đã sao chép link bài viết vào bộ nhớ tạm!', 'success');
  };

  return (
    <div className="max-w-[1240px] mx-auto px-4 sm:px-6 py-8 space-y-8">
      {/* Breadcrumb */}
      <nav className="flex items-center gap-2 text-xs text-slate-500">
        <Link to="/" className="hover:text-[#1A73E8]">Trang chủ</Link>
        <span>/</span>
        <Link to="/tin-tuc" className="hover:text-[#1A73E8]">Tin Y tế</Link>
        <span>/</span>
        <span className="font-semibold text-slate-800 truncate max-w-sm">{article.title}</span>
      </nav>

      {/* Main Layout: Sticky TOC (Left 3) + Content (Center 6) + Booking Sidebar (Right 3) */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-8 items-start">
        {/* Left Sticky Table of Contents (3 cols) */}
        <div className="hidden lg:block lg:col-span-3 bg-white rounded-2xl p-5 border border-slate-100 shadow-xs sticky top-24 space-y-3">
          <h4 className="text-xs font-bold uppercase tracking-wider text-slate-900 flex items-center gap-1.5">
            <BookOpen className="w-4 h-4 text-[#1A73E8]" />
            <span>Mục lục bài viết</span>
          </h4>
          <ul className="space-y-2 text-xs text-slate-600">
            <li>
              <a href="#phan-1" className="hover:text-[#1A73E8] line-clamp-1">
                1. Khái niệm & Cơ chế sinh học
              </a>
            </li>
            <li>
              <a href="#phan-2" className="hover:text-[#1A73E8] line-clamp-1">
                2. Liều dùng & Phác đồ chuẩn y khoa
              </a>
            </li>
            <li>
              <a href="#phan-3" className="hover:text-[#1A73E8] line-clamp-1">
                3. Các lưu ý & Cảnh báo an toàn
              </a>
            </li>
            <li>
              <a href="#nguon" className="hover:text-[#1A73E8] line-clamp-1">
                4. Tài liệu tham khảo chính thống
              </a>
            </li>
          </ul>

          <div className="pt-3 border-t border-slate-100">
            <button
              onClick={handleShare}
              className="w-full flex items-center justify-center gap-2 py-2 rounded-xl bg-slate-50 hover:bg-slate-100 text-xs font-semibold text-slate-700 transition-colors cursor-pointer"
            >
              <Share2 className="w-3.5 h-3.5" />
              <span>Chia sẻ bài viết</span>
            </button>
          </div>
        </div>

        {/* Center: Article Body (6 cols on lg) */}
        <div className="lg:col-span-6 bg-white rounded-3xl p-6 sm:p-8 border border-slate-100 shadow-sm space-y-6">
          <div className="space-y-3">
            <span className="text-xs font-bold text-[#1A73E8] bg-blue-50 px-3 py-1 rounded-full">
              {article.category}
            </span>
            <h1 className="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight leading-tight">
              {article.title}
            </h1>

            {/* Author & Reviewer Bar */}
            <div className="p-4 bg-slate-50 rounded-2xl flex flex-wrap items-center justify-between gap-3 text-xs">
              <div className="flex items-center gap-2">
                <Avatar
                  src={article.medicalReviewer.avatar}
                  name={article.medicalReviewer.name}
                  size={36}
                  className="ring-2 ring-blue-100"
                />
                <div>
                  <p className="font-bold text-slate-800">
                    Tham vấn y khoa: {article.medicalReviewer.name}
                  </p>
                  <p className="text-[11px] text-slate-500">{article.medicalReviewer.title}</p>
                </div>
              </div>

              <div className="flex items-center gap-1 text-slate-400">
                <Calendar className="w-3.5 h-3.5" />
                <span>Cập nhật: {article.updatedAt}</span>
              </div>
            </div>
          </div>

          {/* Lead Summary */}
          <p className="text-sm sm:text-base font-semibold text-slate-700 leading-relaxed bg-blue-50/40 p-4 rounded-2xl border-l-4 border-[#1A73E8]">
            {article.summary}
          </p>

          {/* Featured Image */}
          <div className="rounded-2xl overflow-hidden bg-slate-100 h-64 sm:h-80">
            <ImageWithFallback
              src={article.coverImage}
              alt={article.title}
              fallbackType="article"
              className="w-full h-full object-cover"
            />
          </div>

          {/* Prose Content */}
          <div className="prose prose-slate max-w-none text-xs sm:text-sm leading-relaxed space-y-4">
            <div id="phan-1">
              <h3 className="text-base sm:text-lg font-bold text-slate-900 mt-6 mb-2">
                1. Khái niệm & Cơ chế tác động
              </h3>
              <p className="text-slate-600">
                Hiểu rõ cơ chế sinh học và cách thức hoạt động của bệnh lý hoặc hoạt chất trong cơ thể là bước đầu tiên giúp người bệnh có cái nhìn khoa học, tránh tin theo những mẹo truyền miệng thiếu căn cứ.
              </p>
            </div>

            <div id="phan-2">
              <h3 className="text-base sm:text-lg font-bold text-slate-900 mt-6 mb-2">
                2. Phác đồ sử dụng & Khuyến cáo chuyên môn
              </h3>
              <p className="text-slate-600">
                {article.content}
              </p>
            </div>

            <div id="phan-3">
              <h3 className="text-base sm:text-lg font-bold text-slate-900 mt-6 mb-2">
                3. Những dấu hiệu cần đến gặp bác sĩ ngay
              </h3>
              <p className="text-slate-600">
                Không nên chủ quan tự ý kéo dài thời gian điều trị tại nhà nếu nhận thấy triệu chứng tăng nặng hoặc xuất hiện các phản ứng bất thường.
              </p>
            </div>
          </div>

          {/* References */}
          <div id="nguon" className="pt-6 border-t border-slate-100 text-xs space-y-2">
            <p className="font-bold text-slate-700">Tài liệu tham khảo chính thống:</p>
            <ul className="list-disc pl-5 text-slate-500 space-y-1">
              {article.references.map((ref, i) => (
                <li key={i}>{ref}</li>
              ))}
            </ul>
          </div>
        </div>

        {/* Right Sticky: Related Booking Box & Articles (3 cols) */}
        <div className="lg:col-span-3 space-y-6 sticky top-24">
          {/* Related Booking Card */}
          <div className="bg-gradient-to-br from-blue-50 to-indigo-50/60 rounded-3xl p-5 border border-blue-200/80 shadow-xs space-y-3">
            <span className="text-[11px] font-bold uppercase tracking-wider text-[#1A73E8]">
              Cần khám chuyên khoa?
            </span>
            <h4 className="text-sm font-bold text-slate-900">
              Đặt lịch khám cùng chuyên gia đầu ngành
            </h4>
            <p className="text-xs text-slate-500">
              Nhận số thứ tự khám ưu tiên và khung giờ khám trước tại các bệnh viện uy tín.
            </p>
            <Button
              size="sm"
              variant="primary"
              className="w-full text-xs"
              onClick={() => navigate('/dat-kham/bac-si/tim-kiem')}
            >
              Tìm bác sĩ khám &rarr;
            </Button>
          </div>

          {/* Related Articles */}
          <div className="bg-white rounded-2xl p-5 border border-slate-100 shadow-xs space-y-3">
            <h4 className="text-xs font-bold uppercase tracking-wider text-slate-800">
              Bài viết cùng chủ đề
            </h4>
            <div className="space-y-3">
              {relatedArticles.map((rel) => (
                <Link
                  key={rel.id}
                  to={`/tin-tuc/${rel.slug}`}
                  className="block group space-y-1"
                >
                  <p className="text-xs font-semibold text-slate-800 group-hover:text-[#1A73E8] transition-colors line-clamp-2">
                    {rel.title}
                  </p>
                  <span className="text-[10px] text-slate-400">{rel.updatedAt}</span>
                </Link>
              ))}
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};
