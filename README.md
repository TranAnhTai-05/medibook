# MEDIBOOK — Nền tảng Đặt lịch Khám bệnh Trực tuyến

Hệ thống đặt lịch khám bệnh, tư vấn trực tuyến và quản lý hồ sơ sức khỏe điện tử MediBook, kết nối 5 vai trò trên nền tảng Firebase Firestore & Authentication thời gian thực:
- **Bệnh nhân (Patient)**: Tìm kiếm bác sĩ/cơ sở y tế, đặt lịch khám nhận số thứ tự và mã phiếu, quản lý hồ sơ sức khỏe bản thân và người thân, tư vấn trực tuyến với bác sĩ thật.
- **Bác sĩ (Doctor Portal)**: Quản lý hàng đợi tiếp đón khám bệnh hôm nay, gọi số tiếp theo, hoàn tất khám và kê đơn điện tử, trả lời tư vấn trực tuyến người thật với người thật, tham vấn y khoa bài viết.
- **Quản trị Cơ sở (Facility Admin)**: Quản lý danh sách bác sĩ, lịch khám, dịch vụ và đánh giá của riêng cơ sở y tế phụ trách.
- **Biên tập viên (Editor)**: Soạn thảo bài viết y học, gửi bài sang bác sĩ chuyên khoa tham vấn trước khi xuất bản.
- **Super Admin**: Quản trị toàn bộ danh mục bệnh viện/phòng khám, bác sĩ, chuyên khoa, tài khoản & phân quyền nhân sự, kiểm toán truy vết (Audit logs) và đồng bộ hệ thống.

---

## 1. Cấu hình Firebase (`.env`)

Tạo file `.env` từ `.env.example`:

```env
# GEMINI_API_KEY: Tự động inject tại runtime
GEMINI_API_KEY="MY_GEMINI_API_KEY"

# APP_URL
APP_URL="MY_APP_URL"

# Cấu hình Firebase Web App
VITE_FIREBASE_API_KEY="AIzaSy..."
VITE_FIREBASE_AUTH_DOMAIN="upheld-surfer-6s7sz.firebaseapp.com"
VITE_FIREBASE_PROJECT_ID="upheld-surfer-6s7sz"
VITE_FIREBASE_STORAGE_BUCKET="upheld-surfer-6s7sz.firebasestorage.app"
VITE_FIREBASE_MESSAGING_SENDER_ID="387173444494"
VITE_FIREBASE_APP_ID="1:387173444494:web:02c7437a708dc5dd64d2df"
VITE_FIREBASE_DATABASE_ID="ai-studio-medibooktlchkhmb-bcceddef-f75d-4de5-b238-98677a747371"

# Danh sách Email Super Admin đầu tiên
VITE_BOOTSTRAP_ADMIN_EMAILS="tai277922@gmail.com"
```

---

## 2. Mô hình Dữ liệu Cloud Firestore

1. `users/{uid}`: Hồ sơ người dùng, vai trò (`PATIENT` | `DOCTOR` | `FACILITY_ADMIN` | `EDITOR` | `SUPER_ADMIN`), trạng thái (`active` | `locked`), liên kết `doctorId` hoặc `facilityId`.
2. `facilities/{id}`: Bệnh viện, phòng khám, trung tâm tiêm chủng (đầy đủ ảnh, hotline, địa chỉ, giờ làm việc, dịch vụ).
3. `doctors/{id}`: Hồ sơ bác sĩ (học vị, chức vụ, kinh nghiệm, đào tạo, giá khám, tài khoản liên kết).
4. `specialties/{id}`: Chuyên khoa y tế.
5. `slots/{slotId}`: Khung giờ khám với sức chứa và số lượng đã đặt.
6. `appointments/{id}`: Lịch hẹn khám (mã phiếu, số thứ tự queueNumber, hồ sơ bệnh nhân, trạng thái tiến trình khám).
7. `consultations/{id}`: Cuộc trò chuyện tư vấn trực tuyến 100% giữa bệnh nhân thật và bác sĩ thật.
8. `reviews/{id}`: Đánh giá và xếp hạng bác sĩ/cơ sở y tế sau khi hoàn thành buổi khám.
9. `posts/{id}`: Bài viết y học có sự tham vấn chuyên môn từ bác sĩ/chuyên gia.
10. `notifications/{id}`: Trung tâm thông báo thời gian thực gửi tới từng người dùng.
11. `auditLogs/{id}`: Nhật ký kiểm toán truy vết bảo mật ISO 27001/HIPAA.

---

## 3. Công cụ Quản trị & Đồng bộ

- **Chuyển dữ liệu lên hệ thống**: Vào **Admin › Cài đặt › Chuyển dữ liệu lên hệ thống (Firestore)** để đồng bộ toàn bộ danh mục ban đầu (bác sĩ, cơ sở, chuyên khoa, bài viết) lên Firestore bằng batch write an toàn (upsert theo ID/slug).
- **Kiểm tra hệ thống**: Trang **/admin/kiem-tra-he-thong** giúp Super Admin kiểm tra thời gian thực số lượng tài liệu trong từng collection và trạng thái bảo mật của Firestore.
- **Tài khoản & Phân quyền**: Trang **/admin/tai-khoan** cho phép tạo tài khoản nhân sự (bác sĩ, biên tập viên, quản lý cơ sở) qua Firebase Auth phụ mà không làm Super Admin bị đăng xuất.

## 4. Microsoft SQL Server

Database SQL Server dùng Unicode (`NVARCHAR`). Trên Windows, luôn chạy file seed với codepage UTF-8 để giữ đúng tiếng Việt:

```powershell
sqlcmd -S "localhost" -E -C -f 65001 -i ".\sql\01_schema.sql"
sqlcmd -S "localhost" -E -C -f 65001 -i ".\sql\02_seed.sql"
```

Thay `-E` bằng `-U`/`-P` nếu dùng SQL Server Authentication. Không chạy seed bằng `sqlcmd -i` mặc định vì codepage hệ thống có thể làm hỏng dấu tiếng Việt.

## 5. Chạy bằng Docker

Tạo file `.env` từ `.env.example` và điền cấu hình cần thiết, sau đó chạy:

```powershell
docker compose up --build -d
```

Mặc định ứng dụng mở tại `http://localhost:3001`. Đổi cổng host bằng biến `HOST_PORT`, ví dụ `$env:HOST_PORT=8080; docker compose up --build -d`.
Dừng ứng dụng bằng `docker compose down`. Các biến `VITE_FIREBASE_*` được dùng khi build giao diện; các biến còn lại trong `.env` được truyền vào container khi chạy.

## 6. Deploy lên Render

Tạo Blueprint mới trong Render và kết nối repository có file `render.yaml`. Điền các biến được Render yêu cầu trong phần Environment; không commit `.env` hoặc đưa bí mật vào Docker build args. Render sẽ build từ `Dockerfile` và health-check tại `/api/medical-assistant/status`.

GitLab CI chạy `npm run lint` và `npm run build` khi có commit. Để tự động deploy Render sau khi pipeline thành công trên nhánh mặc định, tạo Render Deploy Hook và lưu URL đó trong GitLab CI/CD Variables với tên `RENDER_DEPLOY_HOOK_URL` (Masked; Protected nếu nhánh mặc định được bảo vệ).

GitHub Actions workflow tại `.github/workflows/ci-cd.yml` chạy lint, production build và Docker build khi push/PR vào `main`. Để deploy lên EC2 hiện có, bật Actions variable `EC2_DEPLOY_ENABLED=true` và thêm các repository secrets `EC2_HOST`, `EC2_USER`, `EC2_SSH_KEY`, `EC2_KNOWN_HOSTS` (cùng `EC2_SSH_PORT` nếu không dùng cổng 22). Trên EC2 cần cài Docker Compose và tạo `~/bookingcare/.env` trước lần deploy đầu; workflow không gửi `.env` lên máy chủ.

Trên EC2 Ubuntu, cài Docker và Compose bằng `sudo apt update && sudo apt install -y docker.io docker-compose-v2 && sudo systemctl enable --now docker`. Workflow gọi `sudo -n docker compose`, nên user SSH cần quyền sudo không yêu cầu mật khẩu.
