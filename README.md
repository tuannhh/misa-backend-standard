# Quy chuẩn Backend MISA

Bộ quy tắc backend áp dụng xuyên suốt vòng đời phát triển của **mọi** ứng dụng MISA/AMIS — tổng
quát hoá cho nhiều ngôn ngữ/framework, không chỉ lúc khởi tạo dự án mà cho mọi lần thêm/sửa code
sau này (bug fix, feature nhỏ, refactor, maintenance).

Repo này là bản nguồn dùng để cài vào nhiều coding agent khác nhau.

## Nội dung

- [`SKILL.md`](SKILL.md) — định dạng Skill cho Claude Code.
- [`AGENTS.md`](AGENTS.md) — định dạng AGENTS.md cho Codex, Cursor, Antigravity, Z.ai, DeepSeek,
  GitHub Copilot, Zed... (nội dung tương đương `SKILL.md`).
- [`references/`](references) — 6 nguyên tắc nền tảng + các file chuyên đề (bảo mật, database, API,
  testing, hiệu năng, vận hành, các giai đoạn dự án) + mẫu `memory-bank/` bắt buộc cho mỗi dự án.
- [`docs.md`](docs.md) — prompt mẫu để dán trực tiếp vào bất kỳ chat AI nào không hỗ trợ đọc
  folder skill/AGENTS.md (ChatGPT, Gemini, chat nội bộ...).
- [`install.sh`](install.sh) — script cài tự động.

## Cài đặt

```bash
git clone <repo-url>
cd BackEnd.SKILL

./install.sh claude                    # Claude Code — cài toàn máy (~/.claude/skills)
./install.sh codex                     # Codex CLI — cài toàn máy (~/.codex/skills)
./install.sh cursor ~/projects/my-app  # Cursor — .cursor/rules trong project
./install.sh vscode ~/projects/my-app  # VS Code/GitHub Copilot — .github/instructions
./install.sh kiro ~/projects/my-app    # Kiro — .kiro/steering
./install.sh agents ~/projects/my-app  # Antigravity / Z.ai / DeepSeek / Zed / agent khác đọc AGENTS.md
```

`agent` ở lệnh cuối có thể thay bằng `antigravity`, `zai`, hoặc `deepseek` — cả 4 alias chạy cùng
một cách cài (tạo/nối `AGENTS.md` ở gốc project + copy đầy đủ `references/` vào
`docs/misa-backend-standard/`). Dùng alias đúng tên công cụ chỉ để dễ nhớ.

Nếu công cụ bạn dùng không nằm trong danh sách trên và không tự đọc `AGENTS.md`/folder skill, mở
[`docs.md`](docs.md), thay đường dẫn, rồi dán nguyên văn vào đầu phiên làm việc với agent đó.

## Cập nhật sau khi đã cài

Chạy lại đúng lệnh `install.sh` đã dùng — script tự xoá bản cũ (với `claude`/`codex`) hoặc nối thêm
phần chưa có (với `cursor`/`vscode`/`kiro`/`agents`) trước khi copy bản mới.

## Nguyên tắc sử dụng

- Đây là quy chuẩn **dùng chung cho mọi app MISA** — không sửa trực tiếp vào bộ quy chuẩn này để
  thêm quy tắc riêng của 1 dự án. Quy tắc riêng của dự án thuộc về `memory-bank/11-coding-rules.md`
  của chính dự án đó.
- Sửa/bổ sung quy chuẩn chung thì sửa trong repo này rồi chạy lại `install.sh` ở từng nơi đã cài.
