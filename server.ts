import express, { Request, Response } from 'express';
import { createServer as createViteServer } from 'vite';
import path from 'path';
import { fileURLToPath } from 'url';
import dotenv from 'dotenv';
import { GoogleGenAI, Type } from '@google/genai';

dotenv.config();

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const app = express();
const PORT = parseInt(process.env.PORT || '3000', 10);
const isProd = process.env.NODE_ENV === 'production';

app.use(express.json({ limit: '10mb' }));

// Deterministic rule-based emergency detection for safety hardening
function detectEmergencyKeywords(text: string): { isEmergency: boolean; reason?: string } {
  const t = text.toLowerCase();
  const emergencyRules = [
    {
      regex: /đau (thắt |dữ dội |nhói |nghẹt )?ngực|đau ngực (dữ dội|thắt|dồn dập)|ngực (bị )?(đè|ép|nghẹt|thắt)/i,
      reason: 'Đau tức ngực / đau thắt ngực cấp tính'
    },
    {
      regex: /khó thở|không thở được|ngạt thở|thở dốc dồn dập|thở co rút/i,
      reason: 'Khó thở cấp tính / suy hô hấp'
    },
    {
      regex: /đột quỵ|tai biến|méo miệng|yếu (liệt )?(nửa|1 bên) người|nói đớ|mất thị lực đột ngột/i,
      reason: 'Dấu hiệu nghi ngờ đột quỵ não'
    },
    {
      regex: /mất ý thức|ngất xỉu|bất tỉnh|hôn mê/i,
      reason: 'Mất ý thức / hôn mê'
    },
    {
      regex: /co giật|lên cơn giật/i,
      reason: 'Cơn co giật'
    },
    {
      regex: /chảy máu (ồ ạt|dữ dội|không cầm)|nôn ra máu|ho ra máu/i,
      reason: 'Xuất huyết nghiêm trọng'
    },
    {
      regex: /ngộ độc|uống nhầm hóa chất|uống nhầm thuốc/i,
      reason: 'Nghi ngờ ngộ độc cấp'
    }
  ];

  for (const rule of emergencyRules) {
    if (rule.regex.test(t)) {
      return { isEmergency: true, reason: rule.reason };
    }
  }
  return { isEmergency: false };
}

// Check if valid GEMINI_API_KEY is available (accepts AIza... or AQ.... keys)
function getValidApiKey(): string | null {
  const key = process.env.GEMINI_API_KEY;
  if (!key || typeof key !== 'string') return null;
  const trimmed = key.trim();
  if (trimmed.length < 15 || trimmed === 'MY_GEMINI_API_KEY') return null;
  return trimmed;
}

// API Health / Status endpoint
app.get('/api/medical-assistant/status', (req: Request, res: Response) => {
  const key = getValidApiKey();
  res.json({
    status: 'ok',
    aiConfigured: Boolean(key),
    model: 'gemini-3.5-flash-lite'
  });
});

// Database Connection Status endpoint (Microsoft SQL Server)
app.get('/api/db/status', async (req: Request, res: Response) => {
  try {
    const { testSqlConnection } = await import('./server/db/mssql.js');
    const status = await testSqlConnection();
    res.json(status);
  } catch (err: any) {
    res.json({
      connected: false,
      error: err?.message || 'Không thể kiểm tra kết nối SQL Server'
    });
  }
});

// Sync authenticated Firebase patient profile into SQL Server
app.post('/api/sql/users', async (req: Request, res: Response) => {
  const authorization = req.get('authorization') || '';
  const idToken = authorization.startsWith('Bearer ') ? authorization.slice(7) : '';
  const apiKey = process.env.VITE_FIREBASE_API_KEY;
  const { uid, email, name, phone } = req.body || {};

  if (!idToken || !apiKey || typeof uid !== 'string' || typeof email !== 'string' || typeof name !== 'string') {
    return res.status(400).json({ error: 'INVALID_INPUT', message: 'Thông tin tài khoản không hợp lệ.' });
  }

  try {
    const identityResponse = await fetch(
      `https://identitytoolkit.googleapis.com/v1/accounts:lookup?key=${encodeURIComponent(apiKey)}`,
      {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ idToken })
      }
    );
    if (!identityResponse.ok) {
      return res.status(401).json({ error: 'INVALID_TOKEN', message: 'Phiên đăng nhập Firebase không hợp lệ.' });
    }

    const identity = await identityResponse.json() as {
      users?: Array<{ localId: string; email?: string }>;
    };
    const firebaseUser = identity.users?.[0];
    if (!firebaseUser || firebaseUser.localId !== uid || firebaseUser.email?.toLowerCase() !== email.trim().toLowerCase()) {
      return res.status(403).json({ error: 'IDENTITY_MISMATCH', message: 'Thông tin tài khoản không khớp với Firebase.' });
    }

    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const synced = await SqlRepository.syncUserProfile({
      id: uid,
      email: firebaseUser.email || email.trim().toLowerCase(),
      fullName: name.trim(),
      phone: typeof phone === 'string' ? phone.trim() : ''
    });
    if (!synced) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server.' });
    }

    return res.json({ success: true, data: synced });
  } catch (err: any) {
    console.error('SQL user sync error:', err);
    return res.status(500).json({ error: 'SQL_ERROR', message: 'Không thể lưu tài khoản vào SQL Server.' });
  }
});

// SQL API: List Users (for Admin Users Page)
app.get('/api/sql/users', async (req: Request, res: Response) => {
  res.set('Cache-Control', 'no-store');
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const users = await SqlRepository.getAllUsers();
    if (!users) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server.' });
    }
    return res.json({ success: true, data: users });
  } catch (err: any) {
    console.error('SQL getAllUsers error:', err);
    return res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

// SQL API: Create Personnel User (FACILITY_ADMIN, DOCTOR, EDITOR)
app.post('/api/sql/users/personnel', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const created = await SqlRepository.createPersonnelUser(req.body || {});
    if (!created) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server.' });
    }
    return res.json({ success: true, data: created });
  } catch (err: any) {
    if (err?.code === 'EMAIL_EXISTS') {
      return res.status(409).json({ error: 'EMAIL_EXISTS', message: err.message });
    }
    console.error('SQL createPersonnelUser error:', err);
    return res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể tạo tài khoản nhân sự.' });
  }
});

// SQL API: Update User Status (active / locked)
app.patch('/api/sql/users/:id/status', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const updated = await SqlRepository.updateUserStatus(req.params.id, req.body?.status);
    if (!updated) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server.' });
    }
    return res.json({ success: true, data: updated });
  } catch (err: any) {
    console.error('SQL updateUserStatus error:', err);
    return res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

// SQL API: Login (Doctors / Staff / SQL Users)
app.post('/api/sql/auth/login', async (req: Request, res: Response) => {
  res.set('Cache-Control', 'no-store');
  const { email, password } = req.body || {};
  if (typeof email !== 'string' || typeof password !== 'string' || !email.trim() || !password) {
    return res.status(400).json({ error: 'INVALID_INPUT', message: 'Vui lòng nhập đầy đủ email và mật khẩu.' });
  }

  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const result = await SqlRepository.loginUser(email, password);
    if (!result) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server.' });
    }
    if (result.status === 'LOCKED') {
      return res.status(403).json({ error: 'ACCOUNT_LOCKED', message: 'Tài khoản của bạn đã bị khóa. Vui lòng liên hệ quản trị viên.' });
    }
    if (result.status !== 'OK') {
      return res.status(401).json({ error: 'INVALID_CREDENTIALS', message: 'Email hoặc mật khẩu không chính xác.' });
    }
    return res.json({ success: true, data: result.user });
  } catch (err: any) {
    console.error('SQL login error:', err);
    return res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Lỗi xác thực tài khoản.' });
  }
});

// SQL API: Doctors
app.get('/api/sql/doctors', async (req: Request, res: Response) => {
  res.set('Cache-Control', 'no-store');
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const doctors = await SqlRepository.getAllDoctors();
    if (!doctors) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: doctors });
  } catch (err: any) {
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

// SQL API: Create / Upsert Doctor
app.post('/api/sql/doctors', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const saved = await SqlRepository.upsertDoctor(req.body);
    if (!saved) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: saved });
  } catch (err: any) {
    console.error('SQL create doctor error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể lưu bác sĩ vào SQL Server' });
  }
});

// SQL API: Update Doctor
app.put('/api/sql/doctors/:id', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const saved = await SqlRepository.upsertDoctor({ ...req.body, id: req.params.id });
    if (!saved) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: saved });
  } catch (err: any) {
    console.error('SQL update doctor error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể cập nhật bác sĩ trong SQL Server' });
  }
});

// SQL API: Delete Doctor
app.delete('/api/sql/doctors/:id', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const deleted = await SqlRepository.deleteDoctor(req.params.id);
    if (!deleted) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: deleted });
  } catch (err: any) {
    console.error('SQL delete doctor error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể xóa bác sĩ trong SQL Server' });
  }
});

// SQL API: Doctor Weekly Schedule (GET / PUT)
app.get('/api/sql/doctors/:id/schedule', async (req: Request, res: Response) => {
  res.set('Cache-Control', 'no-store');
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const result = await SqlRepository.getDoctorSchedule(req.params.id);
    if (!result) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    return res.json({ success: true, found: result.found, data: result.data });
  } catch (err: any) {
    console.error('SQL getDoctorSchedule error:', err);
    return res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

app.put('/api/sql/doctors/:id/schedule', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const saved = await SqlRepository.saveDoctorSchedule(req.params.id, req.body || {});
    if (!saved) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    return res.json({ success: true, data: saved });
  } catch (err: any) {
    console.error('SQL saveDoctorSchedule error:', err);
    return res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể lưu lịch làm việc vào SQL Server' });
  }
});

// SQL API: Doctor Detail
app.get('/api/sql/doctors/:slug', async (req: Request, res: Response) => {
  try {
    const { getSqlPool } = await import('./server/db/mssql.js');
    const pool = await getSqlPool();
    if (!pool) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const doctor = await SqlRepository.getDoctorBySlug(req.params.slug);
    if (!doctor) {
      return res.status(404).json({ error: 'NOT_FOUND', message: 'Không tìm thấy bác sĩ' });
    }
    res.json({ success: true, data: doctor });
  } catch (err: any) {
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

// SQL API: Facilities (CRUD)
app.get('/api/sql/facilities', async (req: Request, res: Response) => {
  res.set('Cache-Control', 'no-store');
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const facilities = await SqlRepository.getAllFacilities();
    if (!facilities) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: facilities });
  } catch (err: any) {
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

app.get('/api/sql/facilities/:slug', async (req: Request, res: Response) => {
  res.set('Cache-Control', 'no-store');
  try {
    const { getSqlPool } = await import('./server/db/mssql.js');
    const pool = await getSqlPool();
    if (!pool) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const facility = await SqlRepository.getFacilityBySlug(req.params.slug);
    if (!facility) {
      return res.status(404).json({ error: 'NOT_FOUND', message: 'Không tìm thấy cơ sở y tế' });
    }
    res.json({ success: true, data: facility });
  } catch (err: any) {
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

app.post('/api/sql/facilities', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const saved = await SqlRepository.upsertFacility(req.body || {});
    if (!saved) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: saved });
  } catch (err: any) {
    console.error('SQL create facility error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể lưu cơ sở y tế vào SQL Server' });
  }
});

app.put('/api/sql/facilities/:id', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const saved = await SqlRepository.upsertFacility({ ...(req.body || {}), id: req.params.id });
    if (!saved) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: saved });
  } catch (err: any) {
    console.error('SQL update facility error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể cập nhật cơ sở y tế trong SQL Server' });
  }
});

app.delete('/api/sql/facilities/:id', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const deleted = await SqlRepository.deleteFacility(req.params.id);
    if (!deleted) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: deleted });
  } catch (err: any) {
    console.error('SQL delete facility error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể xóa cơ sở y tế trong SQL Server' });
  }
});

// SQL API: Specialties (CRUD)
app.get('/api/sql/specialties', async (req: Request, res: Response) => {
  res.set('Cache-Control', 'no-store');
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const specialties = await SqlRepository.getAllSpecialties();
    if (!specialties) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: specialties });
  } catch (err: any) {
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

app.post('/api/sql/specialties', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const saved = await SqlRepository.upsertSpecialty(req.body || {});
    if (!saved) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: saved });
  } catch (err: any) {
    console.error('SQL create specialty error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể lưu chuyên khoa vào SQL Server' });
  }
});

app.put('/api/sql/specialties/:id', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const saved = await SqlRepository.upsertSpecialty({ ...(req.body || {}), id: req.params.id });
    if (!saved) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: saved });
  } catch (err: any) {
    console.error('SQL update specialty error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể cập nhật chuyên khoa trong SQL Server' });
  }
});

app.delete('/api/sql/specialties/:id', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const deleted = await SqlRepository.deleteSpecialty(req.params.id);
    if (!deleted) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: deleted });
  } catch (err: any) {
    console.error('SQL delete specialty error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể xóa chuyên khoa trong SQL Server' });
  }
});

// SQL API: News Articles / CMS (CRUD)
app.get('/api/sql/articles', async (req: Request, res: Response) => {
  res.set('Cache-Control', 'no-store');
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const articles = await SqlRepository.getAllArticles();
    if (!articles) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: articles });
  } catch (err: any) {
    console.error('SQL getAllArticles error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

app.post('/api/sql/articles', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const saved = await SqlRepository.upsertArticle(req.body || {});
    if (!saved) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: saved });
  } catch (err: any) {
    console.error('SQL create article error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể tạo bài viết trong SQL Server' });
  }
});

app.put('/api/sql/articles/:id', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const saved = await SqlRepository.upsertArticle({ ...(req.body || {}), id: req.params.id });
    if (!saved) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: saved });
  } catch (err: any) {
    console.error('SQL update article error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể cập nhật bài viết trong SQL Server' });
  }
});

app.delete('/api/sql/articles/:id', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const deleted = await SqlRepository.deleteArticle(req.params.id);
    if (!deleted) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: deleted });
  } catch (err: any) {
    console.error('SQL delete article error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể xóa bài viết trong SQL Server' });
  }
});

// SQL API: Reviews (CRUD)
app.get('/api/sql/reviews', async (req: Request, res: Response) => {
  res.set('Cache-Control', 'no-store');
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const { targetType, targetId, approvedOnly } = req.query;
    const reviews = await SqlRepository.getReviews({
      targetType: targetType as string | undefined,
      targetId: targetId as string | undefined,
      approvedOnly: approvedOnly === 'true'
    });
    if (!reviews) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: reviews });
  } catch (err: any) {
    console.error('SQL getReviews error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

app.post('/api/sql/reviews', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const created = await SqlRepository.createReview(req.body || {});
    if (!created) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: created });
  } catch (err: any) {
    console.error('SQL createReview error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể lưu đánh giá vào SQL Server' });
  }
});

app.patch('/api/sql/reviews/:id', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const updated = await SqlRepository.updateReview(req.params.id, req.body || {});
    if (!updated) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: updated });
  } catch (err: any) {
    console.error('SQL updateReview error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể cập nhật đánh giá trong SQL Server' });
  }
});

// SQL API: System Settings, Home Sections & Audit Logs
app.get('/api/sql/system/home-sections', async (req: Request, res: Response) => {
  res.set('Cache-Control', 'no-store');
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const result = await SqlRepository.getHomeSections();
    if (!result) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, found: result.found, data: result.data });
  } catch (err: any) {
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

app.put('/api/sql/system/home-sections', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const sections = Array.isArray(req.body) ? req.body : req.body?.sections;
    const saved = await SqlRepository.saveHomeSections(sections);
    if (!saved) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: saved });
  } catch (err: any) {
    console.error('SQL saveHomeSections error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể lưu cấu hình trang chủ' });
  }
});

app.get('/api/sql/system/settings', async (req: Request, res: Response) => {
  res.set('Cache-Control', 'no-store');
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const result = await SqlRepository.getSystemSettings();
    if (!result) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, found: result.found, data: result.data });
  } catch (err: any) {
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

app.put('/api/sql/system/settings', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const saved = await SqlRepository.saveSystemSettings(req.body || {});
    if (!saved) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: saved });
  } catch (err: any) {
    console.error('SQL saveSystemSettings error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể lưu cài đặt hệ thống' });
  }
});

app.get('/api/sql/system/audit-logs', async (req: Request, res: Response) => {
  res.set('Cache-Control', 'no-store');
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const logs = await SqlRepository.getAuditLogs();
    if (!logs) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: logs });
  } catch (err: any) {
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

app.post('/api/sql/system/audit-logs', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const created = await SqlRepository.createAuditLog(req.body || {});
    if (!created) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: created });
  } catch (err: any) {
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

// SQL API: Appointments
app.get('/api/sql/appointments', async (req: Request, res: Response) => {
  res.set('Cache-Control', 'no-store');
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const { userId, doctorId, facilityId, bookingCode, id } = req.query;
    const filters = {
      userId: userId as string,
      doctorId: doctorId as string,
      facilityId: facilityId as string,
      bookingCode: bookingCode as string,
      id: id as string
    };
    const appts = await SqlRepository.getAppointments(filters);
    if (appts) {
      return res.json({ success: true, data: appts });
    }

    // Fallback to MongoDB when MS SQL Server is not configured/offline
    const { MongoAppointmentRepository } = await import('./server/db/mongoAppointments.js');
    const mongoAppts = await MongoAppointmentRepository.getAppointments(filters);
    if (mongoAppts) {
      return res.json({ success: true, data: mongoAppts });
    }

    return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server hoặc MongoDB' });
  } catch (err: any) {
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

// SQL API: Create Appointment
app.post('/api/sql/appointments', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const created = await SqlRepository.createAppointment(req.body);
    if (created) {
      return res.json({ success: true, data: created });
    }

    // Fallback to MongoDB when MS SQL Server is not configured/offline
    const { MongoAppointmentRepository } = await import('./server/db/mongoAppointments.js');
    const mongoCreated = await MongoAppointmentRepository.createAppointment(req.body);
    if (mongoCreated) {
      return res.json({ success: true, data: mongoCreated });
    }

    return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server hoặc MongoDB' });
  } catch (err: any) {
    console.error('SQL create appointment error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

// SQL API: Update Appointment (status, notes, prescription, reschedule)
app.patch('/api/sql/appointments/:id', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const updated = await SqlRepository.updateAppointment(req.params.id, req.body || {});
    if (updated) {
      return res.json({ success: true, data: updated });
    }

    // Fallback to MongoDB when MS SQL Server is not configured/offline
    const { MongoAppointmentRepository } = await import('./server/db/mongoAppointments.js');
    const mongoUpdated = await MongoAppointmentRepository.updateAppointment(req.params.id, req.body || {});
    if (mongoUpdated) {
      return res.json({ success: true, data: mongoUpdated });
    }

    return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server hoặc không tìm thấy lịch hẹn' });
  } catch (err: any) {
    console.error('SQL update appointment error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

// SQL API: Online Consultations (Get or Create Session)
app.post('/api/sql/consultations/session', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const session = await SqlRepository.getOrCreateConsultationSession(req.body || {});
    if (!session) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: session });
  } catch (err: any) {
    console.error('SQL getOrCreateConsultationSession error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể khởi tạo phiên tư vấn' });
  }
});

// SQL API: Online Consultations List
app.get('/api/sql/consultations', async (req: Request, res: Response) => {
  res.set('Cache-Control', 'no-store');
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const { doctorId, patientId } = req.query;
    const sessions = await SqlRepository.getConsultationSessions({
      doctorId: doctorId as string,
      patientId: patientId as string
    });
    if (!sessions) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: sessions });
  } catch (err: any) {
    console.error('SQL getConsultationSessions error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

// SQL API: Consultation Messages List
app.get('/api/sql/consultations/:sessionId/messages', async (req: Request, res: Response) => {
  res.set('Cache-Control', 'no-store');
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const messages = await SqlRepository.getConsultationMessages(req.params.sessionId);
    if (!messages) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: messages });
  } catch (err: any) {
    console.error('SQL getConsultationMessages error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

// SQL API: Send Consultation Message
app.post('/api/sql/consultations/:sessionId/messages', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const msg = await SqlRepository.sendConsultationMessage(req.params.sessionId, req.body || {});
    if (!msg) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: msg });
  } catch (err: any) {
    console.error('SQL sendConsultationMessage error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message || 'Không thể gửi tin nhắn' });
  }
});

// SQL API: Complete Consultation Session
app.patch('/api/sql/consultations/:sessionId/complete', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const updated = await SqlRepository.completeConsultationSession(req.params.sessionId);
    if (!updated) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: updated });
  } catch (err: any) {
    console.error('SQL completeConsultationSession error:', err);
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

// SQL API: Stats
app.get('/api/sql/stats', async (req: Request, res: Response) => {
  try {
    const { SqlRepository } = await import('./server/repositories/sqlRepository.js');
    const stats = await SqlRepository.getSystemStats();
    if (!stats) {
      return res.status(503).json({ error: 'SQL_NOT_CONNECTED', message: 'Chưa kết nối SQL Server' });
    }
    res.json({ success: true, data: stats });
  } catch (err: any) {
    res.status(500).json({ error: 'SQL_ERROR', message: err?.message });
  }
});

// Helper: Call Gemini with model fallback and per-model timeout
async function callGemini(ai: GoogleGenAI, contents: any[], config: any) {
  const candidateModels = ['gemini-3.5-flash-lite', 'gemini-3.5-flash', 'gemini-3.8-flash', 'gemini-3-flash-preview'];
  let lastErr: any = null;

  for (const model of candidateModels) {
    try {
      const singleModelPromise = ai.models.generateContent({
        model,
        contents,
        config
      });

      const singleTimeoutPromise = new Promise<never>((_, reject) => {
        setTimeout(() => reject(new Error(`Model ${model} timed out after 10s`)), 10000);
      });

      const res = await Promise.race([singleModelPromise, singleTimeoutPromise]);
      if (res && res.text) {
        return res;
      }
    } catch (err: any) {
      lastErr = err;
      const msg = err?.message || String(err);
      console.warn(`[Gemini] Model ${model} request warning:`, msg.slice(0, 100));
      // If critical authentication failure, do not retry other models
      if (msg.includes('API_KEY_INVALID') || msg.includes('PERMISSION_DENIED') || msg.includes('403')) {
        throw err;
      }
    }
  }
  throw lastErr;
}

// Chat endpoint with real Gemini AI Integration
app.post('/api/medical-assistant/chat', async (req: Request, res: Response) => {
  try {
    const { messages = [], userMessage = '' } = req.body;

    const trimmedInput = typeof userMessage === 'string' ? userMessage.trim() : '';
    if (!trimmedInput) {
      return res.status(400).json({
        error: 'INVALID_INPUT',
        message: 'Nội dung tin nhắn không được để trống.'
      });
    }

    // Safety check first: check for critical medical emergency
    const emergencyCheck = detectEmergencyKeywords(trimmedInput);

    const apiKey = getValidApiKey();
    if (!apiKey) {
      // If emergency was detected even without API key, return deterministic emergency guidance
      if (emergencyCheck.isEmergency) {
        return res.json({
          success: true,
          data: {
            message: `⚠️ CẢNH BÁO KHẨN CẤP: Dấu hiệu bạn vừa mô tả (${emergencyCheck.reason}) có thể là tình trạng cấp cứu nguy hiểm tính mạng!\n\n👉 Vui lòng gọi ngay Cấp cứu 115 hoặc nhờ người nhà đưa đến khoa Cấp cứu bệnh viện gần nhất ngay lập tức. Tuyệt đối không tự ý lái xe hay chần chừ!`,
            intent: 'EMERGENCY',
            isEmergency: true,
            emergencyAdvice: 'Gọi cấp cứu 115 ngay. Nằm nghỉ yên tĩnh, nới lỏng quần áo và không ăn uống gì thêm trong khi đợi nhân viên y tế.',
            suggestedSpecialtyName: 'Cấp cứu - Hồi sức',
            suggestedSpecialtySlug: 'noi-tong-quat',
            shouldSuggestDoctors: false,
            doctorSearchKeyword: ''
          }
        });
      }

      return res.json({
        success: false,
        error: 'MISSING_API_KEY',
        message: 'Chưa cấu hình GEMINI_API_KEY trên máy chủ. Vui lòng cấu hình GEMINI_API_KEY trong file .env hoặc bảng Secrets để kích hoạt Trợ lý Y khoa AI thực tế.'
      });
    }

    // Initialize Gemini AI Client
    const ai = new GoogleGenAI({
      apiKey,
      httpOptions: {
        headers: {
          'User-Agent': 'aistudio-build'
        }
      }
    });

    const systemInstruction = `
Bạn là Trợ lý Y khoa AI chính thức của nền tảng y tế MediBook (Việt Nam).
Nhiệm vụ của bạn là hỗ trợ người dùng tìm hiểu thông tin sức khỏe sơ bộ, hỏi triệu chứng thông minh và định hướng chuyên khoa phù hợp một cách an toàn và chuẩn mực y tế.

CÁC NGUYÊN TẮC CỐT LÕI:

1. PHÂN BIỆT Ý ĐỊNH NGƯỜI DÙNG:
- Chào hỏi (ví dụ: "Xin chào", "Chào bạn", "Hello"): Chào lại lịch sự, tự giới thiệu ngắn gọn là Trợ lý Y khoa MediBook AI và giải thích bạn có thể giúp tìm hiểu thông tin sức khỏe hoặc định hướng chuyên khoa. KHÔNG tự đoán bệnh, KHÔNG gợi ý bác sĩ.
- Toán học / Tri thức chung / Ngoài phạm vi y tế (ví dụ: "1 + 1 bằng mấy?", "Thủ đô của Pháp là gì?"): Trả lời trực tiếp, chính xác, ngắn gọn câu hỏi của họ, sau đó nhắc nhẹ rằng bạn sẵn sàng hỗ trợ các vấn đề về sức khỏe khi cần. KHÔNG tự bịa bệnh tật hay gán bác sĩ.
- Câu hỏi về danh tính (ví dụ: "Bạn là ai?"): Giới thiệu chức năng trợ lý y khoa AI của MediBook.
- Nội dung không rõ nghĩa / ngẫu nhiên (ví dụ: "asdj123", "abcxyz", chuỗi ký tự vô nghĩa): Lịch sự thông báo bạn chưa hiểu và đề nghị người dùng mô tả rõ hơn về tình trạng sức khỏe của họ.

2. HỎI TRIỆU CHỨNG THÔNG MINH (KHI NGƯỜI DÙNG MÔ TẢ VẤN ĐỀ SỨC KHỎE):
- TUYỆT ĐỐI KHÔNG vội vàng kết luận bệnh chỉ dựa vào 1 triệu chứng ban đầu.
- Luôn kiểm tra thông tin còn thiếu: vị trí chính xác, thời gian kéo dài bao lâu, mức độ đau/khó chịu, tính chất cơn đau (âm ỉ, nhói, từng cơn), các triệu chứng đi kèm (sốt, nôn, chóng mặt,...), yếu tố làm tăng/giảm đau.
- MỖI LƯỢT CHỈ HỎI 1 ĐẾN 2 CÂU HỎI TRỌNG TÂM NHẤT, dễ trả lời, không hỏi dồn dập nhiều câu cùng lúc.
- GHI NHỚ LỊCH SỬ HỘI THOẠI: Tuyệt đối không hỏi lại những thông tin người dùng đã cung cấp ở các lượt trước (ví dụ đã biết "đau 2 ngày", "vùng trán" thì không hỏi lại thời gian hay vị trí trán nữa).
- Khi đã thu thập đủ thông tin cơ bản: Đưa ra nhận định sơ bộ mang tính tham khảo, giải thích rõ mức độ không chắc chắn, nhấn mạnh đây không phải chẩn đoán xác định và khuyên người dùng nên đi khám để bác sĩ thăm khám lâm sàng.
- TUYỆT ĐỐI KHÔNG kê đơn thuốc hay chỉ định liều lượng cụ thể.

3. XỬ LÝ CẤP CỨU NGUY CẤP (EMERGENCY):
- Nếu phát hiện dấu hiệu nguy hiểm (đau ngực dữ dội, khó thở cấp tính, ngất xỉu, co giật, méo miệng/yếu liệt nửa người, chảy máu ồ ạt, chấn thương nặng, ngộ độc,...):
  + Đặt isEmergency = true.
  + Cung cấp hướng dẫn khẩn cấp ngay: Gọi cấp cứu 115 tại Việt Nam hoặc đưa ngay đến khoa cấp cứu bệnh viện gần nhất.
  + Hướng dẫn sơ cứu ban đầu an toàn.
  + ĐẶT shouldSuggestDoctors = false (KHÔNG đề xuất đặt khám định kỳ trong tình trạng cấp cứu).

4. QUY TẮC HIỂN THỊ BÁC SĨ (shouldSuggestDoctors):
- CHỈ đặt shouldSuggestDoctors = true khi:
  (a) Người dùng chủ động yêu cầu tìm bác sĩ (ví dụ: "Tìm bác sĩ tim mạch", "Gợi ý bác sĩ cho tôi", "Tôi muốn đặt khám").
  (b) Hoặc khi đã hoàn thành các bước hỏi triệu chứng qua nhiều lượt và người dùng đồng ý/yêu cầu gặp bác sĩ.
- Các trường hợp: Chào hỏi, câu hỏi không liên quan, câu hỏi triệu chứng lượt đầu, hoặc tình huống cấp cứu -> PHẢI ĐẶT shouldSuggestDoctors = false.
- Khi shouldSuggestDoctors = true, cung cấp suggestedSpecialtySlug tương ứng với các chuyên khoa của MediBook:
  'noi-tong-quat', 'noi-tim-mach', 'noi-than-kinh', 'tieu-hoa', 'ho-hap', 'co-xuong-khop', 'nhi-khoa', 'san-phu-khoa', 'da-lieu', 'tai-mui-hong', 'mat', 'rang-ham-mat', 'tam-than', 'dinh-duong', 'ung-buou'.
- KHÔNG BAO GIỜ tự bịa tên bác sĩ, giá khám hay lịch khám trong câu trả lời văn bản. Giải thích rằng danh sách bác sĩ lấy từ cơ sở dữ liệu xác thực của MediBook.
`;

    // Map conversation history to Gemini contents
    const contents: any[] = [];
    if (Array.isArray(messages)) {
      for (const m of messages) {
        if (!m || !m.text) continue;
        const role = m.sender === 'USER' ? 'user' : 'model';
        contents.push({
          role,
          parts: [{ text: String(m.text) }]
        });
      }
    }

    // Append current user query
    contents.push({
      role: 'user',
      parts: [{ text: trimmedInput }]
    });

    const timeoutPromise = new Promise<never>((_, reject) => {
      setTimeout(() => reject(new Error('Yêu cầu AI vượt quá thời gian chờ (15s). Vui lòng thử lại.')), 15000);
    });

    const response = await Promise.race([
      callGemini(ai, contents, {
        systemInstruction,
        responseMimeType: 'application/json',
        responseSchema: {
          type: Type.OBJECT,
          properties: {
            message: {
              type: Type.STRING,
              description: 'The natural, empathetic, and professional medical conversational response in Vietnamese.'
            },
            intent: {
              type: Type.STRING,
              description: 'Intent: GREETING, GENERAL_QA, OUT_OF_SCOPE, SYMPTOM_ASSESSMENT, SPECIALTY_RECOMMENDATION, DOCTOR_SEARCH, EMERGENCY, UNKNOWN'
            },
            isEmergency: {
              type: Type.BOOLEAN,
              description: 'True only if patient presents dangerous symptoms requiring 115 emergency medical care.'
            },
            emergencyAdvice: {
              type: Type.STRING,
              description: 'Clear emergency instructions (call 115, rest, do not drive) if isEmergency is true.'
            },
            suggestedSpecialtyName: {
              type: Type.STRING,
              description: 'Specialty name in Vietnamese (e.g. Nội thần kinh, Tim mạch, Tiêu hoá), or empty string if not applicable.'
            },
            suggestedSpecialtySlug: {
              type: Type.STRING,
              description: 'Specialty slug (e.g. noi-than-kinh, noi-tim-mach, tieu-hoa, co-xuong-khop, nhi-khoa, ho-hap, noi-tong-quat), or empty string.'
            },
            shouldSuggestDoctors: {
              type: Type.BOOLEAN,
              description: 'True ONLY if user requested doctors or after thorough assessment. Must be false for greetings, QA, or emergency.'
            },
            doctorSearchKeyword: {
              type: Type.STRING,
              description: 'Keyword for doctor search if shouldSuggestDoctors is true, otherwise empty string.'
            }
          },
          required: ['message', 'intent', 'isEmergency', 'shouldSuggestDoctors']
        }
      }),
      timeoutPromise
    ]);

    const rawText = response.text || '{}';
    let parsed: any;
    try {
      parsed = JSON.parse(rawText);
    } catch {
      parsed = {
        message: rawText,
        intent: 'GENERAL_QA',
        isEmergency: false,
        shouldSuggestDoctors: false
      };
    }

    // Hardened safety: If deterministic emergency check fired, enforce emergency flags
    if (emergencyCheck.isEmergency) {
      parsed.isEmergency = true;
      parsed.shouldSuggestDoctors = false;
      if (!parsed.emergencyAdvice) {
        parsed.emergencyAdvice = 'Triệu chứng bạn vừa mô tả có thể là dấu hiệu cấp cứu y tế khẩn cấp. Hãy gọi ngay 115 hoặc đến khoa Cấp cứu của bệnh viện gần nhất để được nhân viên y tế xử trí kịp thời!';
      }
      if (!parsed.message.includes('115')) {
        parsed.message = `⚠️ CẢNH BÁO KHẨN CẤP: ${emergencyCheck.reason || 'Dấu hiệu bạn mô tả'} cần được can thiệp y tế ngay lập tức.\n\n${parsed.message}\n\n👉 Vui lòng gọi ngay 115 hoặc đến phòng cấp cứu gần nhất, không tự ý lái xe hay trì hoãn!`;
      }
    }

    return res.json({
      success: true,
      data: parsed
    });
  } catch (error: any) {
    console.error('Error in /api/medical-assistant/chat:', error);
    const errMsg = error?.message || '';
    const isOverloaded = errMsg.includes('503') || errMsg.includes('high demand') || errMsg.includes('timed out') || errMsg.includes('thời gian chờ');
    return res.json({
      success: false,
      error: 'GEMINI_API_ERROR',
      message: isOverloaded
        ? 'Dịch vụ AI của Google hiện đang có lượt truy cập cao điểm (mã 503/Timeout). Bạn vui lòng thử lại sau giây lát, hoặc có thể chọn chuyên khoa và bác sĩ trực tiếp từ danh mục của MediBook.'
        : (errMsg || 'Có lỗi xảy ra khi kết nối tới mô hình AI. Vui lòng kiểm tra lại cấu hình hoặc thử lại sau.')
    });
  }
});

// Setup Vite middleware in dev or static serving in production
async function startServer() {
  if (!isProd) {
    const vite = await createViteServer({
      server: { middlewareMode: true },
      appType: 'spa'
    });
    app.use(vite.middlewares);
  } else {
    app.use(express.static(path.resolve(__dirname, 'dist')));
    app.get('*', (req: Request, res: Response) => {
      res.sendFile(path.resolve(__dirname, 'dist', 'index.html'));
    });
  }

  app.listen(PORT, '0.0.0.0', () => {
    console.log(`MediBook server running on http://0.0.0.0:${PORT}`);
  });
}

startServer();
