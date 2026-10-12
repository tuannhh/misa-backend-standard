# 00 — INDEX: Cách sử dụng bộ BackEnd.SKILL

> Đây là điểm bắt đầu bắt buộc. Đọc file này trước để biết nên đọc gì tiếp theo, tuỳ vào nhiệm vụ đang được giao.

## Bộ này là gì

`BackEnd.SKILL` là bộ quy tắc backend áp dụng xuyên suốt vòng đời phát triển — không chỉ lúc khởi tạo dự án, mà cho MỌI lần thêm/sửa code sau này. Tổng quát hoá cho nhiều ngôn ngữ/framework, mặc định đề xuất Node.js/Express/MySQL nếu dự án chưa chọn công nghệ cụ thể. Được tổng hợp từ kinh nghiệm thực chiến kết hợp các chuẩn thực hành phổ biến trong ngành (OWASP, nguyên tắc thiết kế API REST, quy tắc xử lý lỗi/giao dịch cơ sở dữ liệu).

## Thứ tự đọc theo tình huống

### Tình huống 1 — Bắt đầu 1 dự án hoàn toàn mới (chưa có dòng mã nào)

1. `01-core-principles.md` — 6 nguyên tắc nền tảng, áp dụng cho mọi việc sắp làm.
2. `10-phase-init-new-project.md` — quy trình khởi tạo cụ thể.
3. Trong lúc khởi tạo, tham chiếu chéo tới các file chuyên đề khi cần: `02-security-baseline.md`, `03-error-handling-resilience.md`, `04-project-structure.md`, `05-database-rules.md`, `06-api-design.md`, `07-testing-strategy.md`, `08-performance-scaling.md`, `09-operations-reliability.md`.
4. `13-devops-lifecycle.md` — thiết lập CI/CD, quy trình xem xét mã nguồn, backup ngay từ đầu.
5. `20-memory-bank-mandate.md` + sao chép toàn bộ nội dung thư mục `21-memory-bank-template/` vào thư mục `memory-bank/` của dự án mới, điền nội dung thật vào từng file mẫu.

### Tình huống 2 — Được giao làm việc với 1 dự án cũ đã có sẵn

1. `01-core-principles.md` — đọc trước tiên, đặc biệt mục 3 (không tự bịa/tự suy diễn) vì cực kỳ quan trọng khi tiếp cận mã nguồn người khác viết.
2. `11-phase-refactor-legacy.md` — quy trình đọc hiểu, đánh giá, và refactor có kỷ luật.
3. Đọc `memory-bank/` của dự án đó (nếu đã có) trước khi đọc mã nguồn — nếu dự án chưa có `memory-bank/`, xem mục 6 của `11-phase-refactor-legacy.md` để bắt đầu dựng.
4. Tham chiếu các file chuyên đề (02 đến 09) tương ứng với phần mã nguồn đang được giao xử lý.

### Tình huống 3 — Thêm tính năng nhỏ/sửa lỗi ở dự án đang duy trì (tình huống phổ biến nhất)

1. `12-phase-maintenance.md` — đọc trước, đây là quy trình tổng hợp cho tình huống này.
2. `01-core-principles.md` nếu cần rà lại nhanh 6 nguyên tắc nền tảng.
3. File chuyên đề tương ứng với lĩnh vực đang động vào (ví dụ sửa liên quan cơ sở dữ liệu → `05-database-rules.md`, thêm endpoint mới → `06-api-design.md`, lo ngại hiệu năng → `08-performance-scaling.md`, cần thêm health-check/graceful shutdown → `09-operations-reliability.md`, chuẩn bị triển khai/rollback → `13-devops-lifecycle.md`).
4. Kết thúc nhiệm vụ: rà lại checklist ở cuối `12-phase-maintenance.md`, đặc biệt bước cập nhật `memory-bank/` của chính dự án đang làm (không phải thư mục template ở đây).

## Danh sách đầy đủ các file trong bộ này

| File | Chủ đề | Ghi chú |
|---|---|---|
| `00-INDEX.md` | Điều hướng (chính là file này) | Đọc đầu tiên |
| `01-core-principles.md` | 6 nguyên tắc nền tảng, áp dụng mọi lúc | Có kèm ví dụ code |
| `02-security-baseline.md` | Bảo mật: xác thực, phân quyền, chống injection, secrets, IDOR, SSRF, audit log, supply-chain | |
| `03-error-handling-resilience.md` | Xử lý lỗi, log, khả năng chịu lỗi | |
| `04-project-structure.md` | Cấu trúc thư mục mã nguồn + dữ liệu (public/private/temp) | |
| `05-database-rules.md` | Quy tắc thiết kế/thao tác cơ sở dữ liệu | |
| `06-api-design.md` | Quy ước thiết kế API | |
| `07-testing-strategy.md` | Chiến lược kiểm thử | |
| `08-performance-scaling.md` | Hiệu năng: cache, indexing, phân trang, hàng đợi, giới hạn payload | |
| `09-operations-reliability.md` | Vận hành: health-check, graceful shutdown, fail-fast config, observability, DI | |
| `10-phase-init-new-project.md` | Quy trình khởi tạo dự án mới | |
| `11-phase-refactor-legacy.md` | Quy trình refactor dự án cũ | |
| `12-phase-maintenance.md` | Quy trình duy trì/phát triển thường xuyên | Tình huống dùng nhiều nhất |
| `13-devops-lifecycle.md` | CI/CD, code review, rollback, backup/DR, ứng phó sự cố | |
| `20-memory-bank-mandate.md` | Quy định bắt buộc về tài liệu tri thức dự án | |
| `21-memory-bank-template/` | Bộ khung file mẫu để sao chép khi khởi tạo memory-bank | 12 file, có ví dụ mẫu đã điền |

## Nguyên tắc tổng quát khi dùng bộ này

- Toàn bộ nội dung viết bằng tiếng Việt, kèm ví dụ code/pseudocode ở những mục có logic phức tạp dễ hiểu sai (transaction+khoá dòng ở 05, escape theo ngữ cảnh ở 02, bộ xử lý lỗi tổng ở 03, hình dạng phản hồi ở 06) — các đoạn này ghi rõ là mã giả/minh hoạ, cần điều chỉnh đúng cú pháp theo ngôn ngữ/framework thực tế, không phải chép nguyên văn.
- Không coi đây là tài liệu đọc 1 lần rồi thôi — quay lại tra cứu mỗi khi cần, đặc biệt trước khi báo cáo 1 nhiệm vụ là "đã hoàn thành".
- Nếu 1 dự án cụ thể có quy tắc riêng bổ sung ngoài bộ tổng quát này, quy tắc riêng đó thuộc về `memory-bank/11-coding-rules.md` của chính dự án đó (xem template tương ứng trong `21-memory-bank-template/11-coding-rules.md`), không sửa vào bộ `BackEnd.SKILL` này.
