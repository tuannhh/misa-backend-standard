#!/usr/bin/env bash
# Cài quy chuẩn Backend MISA cho coding agent.
#
# Cách dùng:
#   ./install.sh <agent> [thư-mục-project]
#
#   <agent>: claude | codex | cursor | vscode | kiro | antigravity | zai | deepseek | agents
#   [thư-mục-project]: bắt buộc với cursor/vscode/kiro/antigravity/zai/deepseek/agents
#                      (mặc định: thư mục hiện tại)
#
# Ví dụ:
#   ./install.sh claude                    # cài toàn máy cho Claude Code
#   ./install.sh codex                     # cài toàn máy cho Codex CLI
#   ./install.sh cursor ~/projects/my-app  # cài cho Cursor trong project my-app
#   ./install.sh agents ~/projects/my-app  # tạo/nối AGENTS.md (Antigravity, Z.ai, DeepSeek, Zed...)

set -euo pipefail

SKILL_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENT="${1:-}"
PROJECT="${2:-$(pwd)}"

if [ -z "$AGENT" ]; then
  grep '^#' "$0" | sed 's/^# \{0,1\}//' | head -14
  exit 1
fi

# Copy toàn bộ quy chuẩn vào project (docs/misa-backend-standard) để agent đọc references
copy_docs() {
  local dest="$PROJECT/docs/misa-backend-standard"
  mkdir -p "$dest"
  cp "$SKILL_DIR/AGENTS.md" "$dest/misa-backend-rules.md"
  cp -R "$SKILL_DIR/references" "$dest/"
  echo "→ Đã copy quy chuẩn vào $dest"
}

# Tạo file rule trỏ tới bộ quy chuẩn, kèm 6 nguyên tắc nền tảng inline
rule_body() {
  cat <<'EOF'
Mọi code backend cho ứng dụng MISA / MISA AMIS Platform phải tuân theo Quy chuẩn Backend MISA.

TRƯỚC KHI viết/sửa bất kỳ code backend nào (API, service, database, xử lý lỗi, bảo mật, hiệu năng,
devops), đọc: docs/misa-backend-standard/misa-backend-rules.md và các file tương ứng trong
docs/misa-backend-standard/references/ tuỳ tình huống (dự án mới / dự án cũ / thêm tính năng-sửa lỗi).

6 nguyên tắc nền tảng không có ngoại lệ:
1. Khi mục tiêu xung đột: Bảo mật > Chịu lỗi (hệ thống không sập) > Hiệu năng > Tiện lợi/tốc độ code.
2. Sửa code đúng gốc rễ + phạm vi ảnh hưởng nhỏ nhất — không vá tạm, không lan sang code không liên quan.
3. Không tự bịa, không tự suy diễn — mọi thay đổi phải có nguồn xác thực (yêu cầu, bug tái hiện, code/tài liệu trích dẫn cụ thể); không chắc thì hỏi lại hoặc đi xác minh.
4. Luôn backtest logic sau khi code xong — dò lại mọi nhánh, chạy thử thật, chạy lại test có sẵn; giao dịch đồng thời phải backtest dưới tải song song thật.
5. Bảo mật là mặc định — không bỏ qua phân quyền, không tin dữ liệu client cho trường nhạy cảm, escape/validate mọi input trước khi dùng ở ngữ cảnh khác.
6. Module hoá là mặc định — 1 hàm 1 trách nhiệm; logic dùng lại lần thứ 2 tách ngay vào common/shared/lib.

Dự án mới hoặc chưa có memory-bank/ ở gốc: dựng ngay bằng cách copy
docs/misa-backend-standard/references/21-memory-bank-template/ và điền nội dung thật (không bịa).
EOF
}

# cp trên macOS có thể in lỗi từng file nhưng vẫn trả mã thành công khi copy nhiều nguồn.
# Xác minh lại để không báo cài đặt thành công khi skill toàn máy đang cũ hoặc thiếu file.
verify_global_install() {
  local dest="$1"
  local source target
  for source in SKILL.md AGENTS.md references; do
    target="$dest/$source"
    if ! diff -qr "$SKILL_DIR/$source" "$target" >/dev/null; then
      echo "✗ Cài đặt chưa hoàn tất: $target không khớp với bản nguồn"
      return 1
    fi
  done
}

case "$AGENT" in
  claude)
    DEST="$HOME/.claude/skills/misa-backend-standard"
    rm -rf "$DEST"
    mkdir -p "$DEST"
    cp -R "$SKILL_DIR/SKILL.md" "$SKILL_DIR/AGENTS.md" "$SKILL_DIR/references" "$DEST/"
    verify_global_install "$DEST"
    echo "✓ Claude Code: đã cài skill vào $DEST"
    ;;
  codex)
    DEST="$HOME/.codex/skills/misa-backend-standard"
    rm -rf "$DEST"
    mkdir -p "$DEST"
    cp -R "$SKILL_DIR/SKILL.md" "$SKILL_DIR/AGENTS.md" "$SKILL_DIR/references" "$DEST/"
    verify_global_install "$DEST"
    echo "✓ Codex: đã cài skill vào $DEST"
    ;;
  cursor)
    copy_docs
    mkdir -p "$PROJECT/.cursor/rules"
    {
      echo "---"
      echo "description: Quy chuẩn Backend MISA — áp dụng khi viết/sửa code backend"
      echo "alwaysApply: true"
      echo "---"
      rule_body
    } > "$PROJECT/.cursor/rules/misa-backend-standard.mdc"
    echo "✓ Cursor: đã tạo .cursor/rules/misa-backend-standard.mdc"
    ;;
  vscode)
    copy_docs
    mkdir -p "$PROJECT/.github/instructions"
    {
      echo "---"
      echo "applyTo: \"**\""
      echo "---"
      rule_body
    } > "$PROJECT/.github/instructions/misa-backend-standard.instructions.md"
    echo "✓ VS Code (Copilot): đã tạo .github/instructions/misa-backend-standard.instructions.md"
    ;;
  kiro)
    copy_docs
    mkdir -p "$PROJECT/.kiro/steering"
    rule_body > "$PROJECT/.kiro/steering/misa-backend-standard.md"
    echo "✓ Kiro: đã tạo .kiro/steering/misa-backend-standard.md"
    ;;
  antigravity|zai|deepseek|agents)
    copy_docs
    if [ -f "$PROJECT/AGENTS.md" ]; then
      if ! grep -q "Quy chuẩn Backend MISA" "$PROJECT/AGENTS.md"; then
        { echo ""; echo "## Quy chuẩn Backend MISA"; echo ""; rule_body; } >> "$PROJECT/AGENTS.md"
        echo "✓ Đã nối quy chuẩn vào AGENTS.md có sẵn"
      else
        echo "✓ AGENTS.md đã có quy chuẩn Backend MISA — bỏ qua"
      fi
    else
      { echo "# AGENTS.md"; echo ""; echo "## Quy chuẩn Backend MISA"; echo ""; rule_body; } > "$PROJECT/AGENTS.md"
      echo "✓ Đã tạo AGENTS.md (Codex/Cursor/Antigravity/Z.ai/DeepSeek/Zed... đọc file này)"
    fi
    ;;
  *)
    echo "Agent không hỗ trợ: $AGENT (dùng: claude | codex | cursor | vscode | kiro | antigravity | zai | deepseek | agents)"
    exit 1
    ;;
esac
