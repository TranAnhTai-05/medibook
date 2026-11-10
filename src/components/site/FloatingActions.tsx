import React, { useState, useEffect } from 'react';
import { Phone, ArrowUp, Bot } from 'lucide-react';
import { useNavigate } from 'react-router-dom';

export const FloatingActions: React.FC = () => {
  const [showTopBtn, setShowTopBtn] = useState(false);
  const navigate = useNavigate();

  useEffect(() => {
    const handleScroll = () => {
      setShowTopBtn(window.scrollY > 350);
    };
    window.addEventListener('scroll', handleScroll);
    return () => window.removeEventListener('scroll', handleScroll);
  }, []);

  const scrollToTop = () => {
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  return (
    <div className="fixed bottom-6 right-6 z-40 flex flex-col items-center gap-3">
      {/* Scroll to top */}
      {showTopBtn && (
        <button
          onClick={scrollToTop}
          className="w-11 h-11 rounded-full bg-white text-slate-700 shadow-lg border border-slate-200 flex items-center justify-center hover:bg-slate-50 hover:text-[#1A73E8] transition-all cursor-pointer animate-in fade-in"
          aria-label="Lên đầu trang"
        >
          <ArrowUp className="w-5 h-5" />
        </button>
      )}

      {/* AI Symptom Assistant Trigger */}
      <button
        onClick={() => navigate('/tro-ly-y-khoa')}
        className="group relative flex items-center gap-2 bg-gradient-to-r from-purple-600 to-indigo-600 text-white px-4 py-3 rounded-full shadow-xl hover:shadow-purple-500/30 hover:scale-105 active:scale-95 transition-all cursor-pointer"
        aria-label="Trợ lý y khoa AI"
      >
        <Bot className="w-5 h-5 animate-pulse" />
        <span className="text-xs font-bold whitespace-nowrap hidden sm:inline">
          Hỏi Trợ lý AI
        </span>
      </button>

      {/* Quick Hotline */}
      <a
        href="tel:19002805"
        className="w-12 h-12 rounded-full bg-emerald-600 text-white shadow-xl flex items-center justify-center hover:bg-emerald-700 hover:scale-105 active:scale-95 transition-all"
        aria-label="Gọi tổng đài 1900 2805"
        title="Tổng đài MediBook 1900 2805"
      >
        <Phone className="w-5 h-5" />
      </a>
    </div>
  );
};
