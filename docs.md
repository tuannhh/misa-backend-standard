Đọc và tuân theo toàn bộ bộ quy tắc backend tại thư mục:
<Đường dẫn chứa folder skill>

Yêu cầu bắt buộc:

1. Đọc file `00-INDEX.md` trước tiên — file này chỉ dẫn thứ tự đọc các file còn lại tuỳ theo tình
huống công việc (khởi tạo dự án mới / refactor dự án cũ / duy trì phát triển thường xuyên).

2. Dựa vào tình huống công việc hiện tại (tôi sẽ nói rõ bên dưới, hoặc bạn tự xác định qua ngữ
cảnh), đọc đủ các file được INDEX chỉ định cho đúng tình huống đó — không bỏ qua file nào trong danh
sách, kể cả khi có vẻ không liên quan trực tiếp.

3. Từ giờ trở đi, MỌI quyết định viết/sửa code trong dự án này phải tuân theo đúng các nguyên tắc đã
đọc — không chỉ đọc 1 lần rồi quên, mà phải quay lại tra cứu file tương ứng mỗi khi cần (ví dụ: sắp
sửa cơ sở dữ liệu → đọc lại 05-database-rules.md; sắp thêm endpoint → đọc lại 06-api-design.md).

4. Đặc biệt tuân thủ nghiêm các nguyên tắc xuyên suốt sau (không có ngoại lệ):
    - Bảo mật > khả năng chịu lỗi > hiệu năng > tiện lợi, khi các mục tiêu xung đột nhau.
    - Không tự bịa, không tự suy diễn khi thiếu thông tin — hỏi lại tôi hoặc xác minh trực tiếp qua
code/tài liệu, không đoán rồi trình bày như chắc chắn.
    - Mọi thay đổi phải backtest lại trước khi báo "đã xong".
    - Dự án này BẮT BUỘC có thư mục memory-bank/ tại gốc dự án, cập nhật song song mỗi khi code thay
đổi — nếu dự án chưa có, dựng ngay bằng cách copy nội dung từ `21-memory-bank-template/` trong bộ
skill, điền nội dung thật (không bịa).
    - Nếu khởi tạo dự án hoàn toàn mới và tôi chưa chỉ định công nghệ, đề xuất mặc định Node.js LTS +
Express + MySQL 8.0 theo đúng 10-phase-init-new-project.md mục 1 — và phải chủ động hỏi tôi các
quyết định kiến trúc khó đổi (cơ chế xác thực, cách ly dữ liệu đa tổ chức, chiến lược lưu trữ tệp,
thiết kế multi-pod/Kubernetes) theo đúng mục 3 của file đó, không tự ý chọn ngầm.

5. Trước khi báo cáo bất kỳ nhiệm vụ code nào là "đã hoàn thành", tự rà lại checklist ở cuối các
file liên quan đã đọc — đặc biệt checklist ở 12-phase-maintenance.md.

Xác nhận đã đọc xong 00-INDEX.md và các file cần thiết, tóm tắt ngắn gọn (dưới 100 từ) những gì bạn
hiểu về tình huống công việc hiện tại và các file đã đọc, trước khi bắt đầu code.