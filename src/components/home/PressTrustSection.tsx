import React from 'react';
import { Newspaper } from 'lucide-react';
import { INITIAL_PRESS_ARTICLES } from '../../data/system';

export const PressTrustSection: React.FC = () => {
  return (
    <section className="py-12 bg-slate-50 border-t border-slate-100">
      <div className="max-w-[1240px] mx-auto px-4 sm:px-6">
        <div className="text-center mb-8">
          <span className="text-xs font-bold uppercase tracking-wider text-[#1A73E8]">
            Báo chí truyền thông
          </span>
          <h2 className="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight mt-1">
            Tin tưởng ở MediBook
          </h2>
          <p className="text-xs sm:text-sm text-slate-500 mt-1">
            Các cơ quan báo đài chính thống đưa tin về sự phát triển của nền tảng
          </p>
        </div>

        {/* Press Carousel */}
        <div className="flex gap-5 overflow-x-auto no-scrollbar py-2 px-1">
          {INITIAL_PRESS_ARTICLES.map((art, idx) => (
            <a
              key={idx}
              href={art.url}
              target="_blank"
              rel="noreferrer noopener"
              className="w-[280px] sm:w-[320px] shrink-0 bg-white rounded-2xl p-5 border border-slate-200/80 shadow-xs hover:shadow-md hover:border-blue-200 transition-all flex flex-col justify-between group"
            >
              <div className="space-y-3">
                <div className="flex items-center gap-2">
                  <div className="w-8 h-8 rounded-lg bg-blue-50 text-[#1A73E8] flex items-center justify-center font-bold text-xs">
                    <Newspaper className="w-4 h-4" />
                  </div>
                  <span className="text-sm font-extrabold text-slate-800 tracking-tight">
                    {art.logoText}
                  </span>
                </div>
                <h4 className="text-xs sm:text-sm font-semibold text-slate-800 group-hover:text-[#1A73E8] transition-colors line-clamp-3 leading-snug">
                  &ldquo;{art.title}&rdquo;
                </h4>
              </div>
              <span className="text-[11px] font-bold text-[#1A73E8] pt-4 mt-2 border-t border-slate-50 inline-flex items-center gap-1 group-hover:underline">
                Đọc bài viết trên {art.logoText} &rarr;
              </span>
            </a>
          ))}
        </div>
      </div>
    </section>
  );
};
