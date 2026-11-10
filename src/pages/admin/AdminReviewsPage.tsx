import { useState, useEffect } from 'react';
import { reviewService } from '../../services/api';
import { Review } from '../../types';
import { Button } from '../../components/ui/Button';
import { Badge } from '../../components/ui/Badge';
import { Star, Check, EyeOff, Reply, Search } from 'lucide-react';
import { useToast } from '../../context/ToastContext';

export default function AdminReviewsPage() {
  const [reviews, setReviews] = useState<Review[]>([]);
  const [loading, setLoading] = useState(true);
  const [search, setSearch] = useState('');
  const [replyModalReview, setReplyModalReview] = useState<Review | null>(null);
  const [replyText, setReplyText] = useState('');
  const { showToast } = useToast();

  useEffect(() => {
    async function load() {
      setLoading(true);
      const res = await reviewService.getAll();
      setReviews(res);
      setLoading(false);
    }
    load();
  }, []);

  const filtered = reviews.filter(r =>
    r.authorName.toLowerCase().includes(search.toLowerCase()) ||
    r.comment.toLowerCase().includes(search.toLowerCase())
  );

  const handleApprove = async (id: string) => {
    await reviewService.approve(id);
    setReviews(prev => prev.map(r => r.id === id ? { ...r, isApproved: true } : r));
    showToast('success', 'Đã duyệt công khai đánh giá của người bệnh');
  };

  const handleReject = async (id: string) => {
    await reviewService.reject(id);
    setReviews(prev => prev.map(r => r.id === id ? { ...r, isApproved: false } : r));
    showToast('info', 'Đã ẩn đánh giá');
  };

  const handleSendReply = async () => {
    if (!replyModalReview || !replyText.trim()) return;
    await reviewService.reply(replyModalReview.id, replyText);
    setReviews(prev => prev.map(r => r.id === replyModalReview.id ? { ...r, reply: replyText } : r));
    setReplyModalReview(null);
    setReplyText('');
    showToast('success', 'Đã gửi phản hồi chính thức từ Cơ sở y tế / Bác sĩ');
  };

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-gray-900">Kiểm duyệt Đánh giá & Phản hồi</h1>
          <p className="text-sm text-gray-500">Xem xét và phản hồi các đánh giá từ bệnh nhân sau lượt khám thực tế</p>
        </div>
      </div>

      {/* Search */}
      <div className="bg-white p-4 rounded-xl border border-gray-100 shadow-sm flex items-center justify-between gap-4">
        <div className="relative flex-1 max-w-md">
          <Search className="w-4 h-4 text-gray-400 absolute left-3 top-1/2 -translate-y-1/2" />
          <input
            type="text"
            placeholder="Tìm theo tên bệnh nhân, nội dung nhận xét..."
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            className="w-full pl-9 pr-3 py-2 text-xs bg-gray-50 border border-gray-200 rounded-lg focus:outline-none focus:ring-1 focus:ring-primary"
          />
        </div>
        <span className="text-xs text-gray-400">Tổng cộng {filtered.length} đánh giá</span>
      </div>

      {/* Review List */}
      <div className="space-y-3">
        {loading ? (
          <div className="text-center py-12 text-gray-400">Đang tải đánh giá...</div>
        ) : filtered.length === 0 ? (
          <div className="text-center py-12 text-gray-400">Không có đánh giá nào</div>
        ) : (
          filtered.map(rev => (
            <div key={rev.id} className="bg-white p-5 rounded-2xl border border-gray-100 shadow-sm space-y-3">
              <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-2">
                <div className="flex items-center gap-3">
                  <div className="w-9 h-9 rounded-full bg-blue-100 text-primary font-bold flex items-center justify-center text-xs">
                    {rev.authorName.charAt(0)}
                  </div>
                  <div>
                    <span className="font-bold text-gray-900 text-sm block">{rev.authorName}</span>
                    <span className="text-xs text-gray-400">{rev.createdAt?.slice(0, 10)} · Đã khám thực tế</span>
                  </div>
                </div>

                <div className="flex items-center gap-3">
                  <div className="flex items-center gap-1 bg-amber-50 px-2.5 py-1 rounded-lg">
                    {[...Array(5)].map((_, i) => (
                      <Star
                        key={i}
                        className={`w-3.5 h-3.5 ${i < rev.rating ? 'fill-amber-400 text-amber-400' : 'text-gray-200'}`}
                      />
                    ))}
                    <span className="text-xs font-bold text-amber-700 ml-1">{rev.rating}.0</span>
                  </div>

                  <Badge variant={rev.isApproved ? 'success' : 'danger'}>
                    {rev.isApproved ? 'Đã duyệt' : 'Đã ẩn'}
                  </Badge>
                </div>
              </div>

              <p className="text-xs text-gray-700 bg-gray-50/70 p-3 rounded-xl leading-relaxed">
                "{rev.comment}"
              </p>

              {rev.reply && (
                <div className="ml-4 pl-3 border-l-2 border-primary/40 bg-blue-50/40 p-2.5 rounded-r-xl text-xs">
                  <span className="font-bold text-primary block mb-0.5">Phản hồi từ CSYT / Bác sĩ:</span>
                  <p className="text-gray-600">{rev.reply}</p>
                </div>
              )}

              <div className="flex items-center justify-end gap-2 pt-2 border-t border-gray-100">
                <Button
                  size="sm"
                  variant="outline"
                  onClick={() => {
                    setReplyModalReview(rev);
                    setReplyText(rev.reply || '');
                  }}
                >
                  <Reply className="w-3.5 h-3.5 mr-1.5" />
                  {rev.reply ? 'Sửa phản hồi' : 'Phản hồi'}
                </Button>

                {!rev.isApproved ? (
                  <Button size="sm" onClick={() => handleApprove(rev.id)}>
                    <Check className="w-3.5 h-3.5 mr-1.5" />
                    Duyệt công khai
                  </Button>
                ) : (
                  <Button size="sm" variant="ghost" onClick={() => handleReject(rev.id)}>
                    <EyeOff className="w-3.5 h-3.5 mr-1.5 text-red-500" />
                    Ẩn
                  </Button>
                )}
              </div>
            </div>
          ))
        )}
      </div>

      {/* Reply Modal */}
      {replyModalReview && (
        <div className="fixed inset-0 z-50 bg-black/50 flex items-center justify-center p-4">
          <div className="bg-white rounded-2xl max-w-md w-full p-6 shadow-xl">
            <h3 className="font-bold text-gray-900 text-sm mb-2">
              Phản hồi đánh giá của {replyModalReview.authorName}
            </h3>
            <p className="text-xs text-gray-500 mb-4 bg-gray-50 p-2.5 rounded-lg italic">
              "{replyModalReview.comment}"
            </p>

            <textarea
              rows={4}
              value={replyText}
              onChange={(e) => setReplyText(e.target.value)}
              placeholder="Nhập nội dung phản hồi chính thức từ bệnh viện/phòng khám/bác sĩ..."
              className="w-full px-3 py-2 text-xs bg-gray-50 border border-gray-200 rounded-lg focus:outline-none focus:ring-1 focus:ring-primary mb-4"
            />

            <div className="flex justify-end gap-2">
              <Button variant="ghost" size="sm" onClick={() => setReplyModalReview(null)}>
                Hủy
              </Button>
              <Button size="sm" onClick={handleSendReply}>
                Gửi phản hồi
              </Button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
