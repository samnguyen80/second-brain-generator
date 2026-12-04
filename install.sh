#!/usr/bin/env bash
# Installs Second Brain Generator without requiring git or administrator rights.
set -euo pipefail

cleanup_temp() {
  if [ -n "${SBG_TEMP_DIR:-}" ] && [ -d "$SBG_TEMP_DIR" ]; then
    rm -rf "$SBG_TEMP_DIR"
  fi
}

main() {
  readonly SBG_HOME="${HOME:?HOME is required}"
  readonly SBG_INSTALL_DIR="$SBG_HOME/second-brain-generator"
  readonly CLAUDE_SKILL="$SBG_HOME/.claude/skills/second-brain-generator"
  readonly CODEX_SKILL="$SBG_HOME/.agents/skills/second-brain-generator"

  if [ "${SBG_UNINSTALL:-}" = "1" ]; then
    rm -rf "$CLAUDE_SKILL" "$CODEX_SKILL" "$SBG_INSTALL_DIR"
    printf '%s\n' 'Đã gỡ Second Brain Generator. Các thư mục .bak cũ không bị đụng tới.'
    return 0
  fi

  command -v curl >/dev/null 2>&1 || die 'Không tìm thấy curl. Hãy cài curl rồi chạy lại.'
  command -v unzip >/dev/null 2>&1 || die 'Không tìm thấy unzip. Hãy cài unzip rồi chạy lại.'
  command -v zip >/dev/null 2>&1 || die 'Không tìm thấy zip. Hãy cài zip rồi chạy lại.'

  local archive_url archive_file repo_dir stamp
  SBG_TEMP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/second-brain-generator.XXXXXX")"
  trap cleanup_temp EXIT HUP INT TERM
  archive_file="$SBG_TEMP_DIR/repo.zip"
  archive_url="${SBG_ZIP_URL:-}"
  if [ -z "$archive_url" ]; then
    if [ -n "${SBG_REF:-}" ]; then
      archive_url="https://github.com/samnguyen80/second-brain-generator/archive/${SBG_REF}.zip"
    else
      archive_url='https://github.com/samnguyen80/second-brain-generator/archive/refs/heads/main.zip'
    fi
  fi

  printf '%s\n' 'Đang tải Second Brain Generator...'
  curl --fail --silent --show-error --location --output "$archive_file" "$archive_url" \
    || die "Không tải được gói từ: $archive_url"
  unzip -q "$archive_file" -d "$SBG_TEMP_DIR/unpacked" \
    || die 'Không giải nén được gói tải về. Hãy kiểm tra mạng hoặc SBG_ZIP_URL.'
  repo_dir="$(find "$SBG_TEMP_DIR/unpacked" -mindepth 1 -maxdepth 1 -type d | head -n 1)"
  [ -n "$repo_dir" ] && [ -d "$repo_dir/skills/second-brain-generator" ] \
    || die 'Gói tải về không có skills/second-brain-generator. Hãy kiểm tra SBG_REF hoặc SBG_ZIP_URL.'
  [ -d "$repo_dir/examples" ] && [ -d "$repo_dir/docs" ] && [ -f "$repo_dir/README.md" ] \
    || die 'Gói tải về thiếu examples, docs hoặc README.md.'

  stamp="$(date +%Y%m%d-%H%M%S)-$$"
  install_skill "$repo_dir/skills/second-brain-generator" "$CLAUDE_SKILL" "$stamp"
  install_skill "$repo_dir/skills/second-brain-generator" "$CODEX_SKILL" "$stamp"

  # This directory is installer-owned reference material, not a brain the user created.
  rm -rf "$SBG_INSTALL_DIR/docs" "$SBG_INSTALL_DIR/examples" \
    "$SBG_INSTALL_DIR/README.md" "$SBG_INSTALL_DIR/second-brain-generator-skill.zip" \
    "$SBG_INSTALL_DIR/chatgpt-project-instructions.md" "$SBG_INSTALL_DIR/chatgpt-project-files"
  mkdir -p "$SBG_INSTALL_DIR"
  cp -R "$repo_dir/examples" "$SBG_INSTALL_DIR/examples"
  cp -R "$repo_dir/docs" "$SBG_INSTALL_DIR/docs"
  cp "$repo_dir/README.md" "$SBG_INSTALL_DIR/README.md"
  cp "$repo_dir/chatgpt-project-instructions.md" "$SBG_INSTALL_DIR/chatgpt-project-instructions.md"
  mkdir -p "$SBG_INSTALL_DIR/chatgpt-project-files"
  cp "$repo_dir/README.md" "$SBG_INSTALL_DIR/chatgpt-project-files/"
  cp "$repo_dir/docs/huong-dan-thiet-lap.md" "$SBG_INSTALL_DIR/chatgpt-project-files/"
  cp "$repo_dir/docs/ho-tro-ung-dung.md" "$SBG_INSTALL_DIR/chatgpt-project-files/"
  (
    cd "$repo_dir/skills"
    zip -qr "$SBG_INSTALL_DIR/second-brain-generator-skill.zip" second-brain-generator
  ) || die 'Không tạo được file ZIP cho Claude Desktop/Cowork.'

  printf '\n%s\n' 'Đã cài Second Brain Generator:'
  printf '%s\n' "- Claude Code: $CLAUDE_SKILL"
  printf '%s\n' "- Codex: $CODEX_SKILL"
  printf '%s\n' "- Brain mẫu, tài liệu và gói cài: $SBG_INSTALL_DIR"

  if command -v claude >/dev/null 2>&1; then
    printf '%s\n' '- Claude Code đã được phát hiện.'
    printf '%s\n' '  Tiếp theo: mở Terminal ở thư mục muốn đặt brain, chạy claude, rồi gõ: Tạo second brain cho tôi.'
  else
    printf '%s\n' '- Chưa thấy Claude Code. Cài chính thức rồi chạy lại nếu cần:'
    printf '%s\n' '  macOS/Linux: curl -fsSL https://claude.ai/install.sh | bash'
    printf '%s\n' '  Windows PowerShell: irm https://claude.ai/install.ps1 | iex'
  fi
  if command -v codex >/dev/null 2>&1 || app_exists '/Applications/Codex.app'; then
    printf '%s\n' '- Codex đã được phát hiện. Mở terminal tại brain rồi chạy codex; Codex sẽ đọc AGENTS.md.'
  else
    printf '%s\n' '- Chưa thấy Codex; skill đã sẵn trong ~/.agents/skills cho lần cài Codex sau.'
  fi
  if app_exists '/Applications/Claude.app'; then
    printf '%s\n' '- Claude Desktop/Cowork đã được phát hiện. Vào Customize > Skills, tải second-brain-generator-skill.zip; Cowork làm việc trực tiếp trên thư mục brain.'
  else
    printf '%s\n' '- Chưa phát hiện Claude Desktop/Cowork. Khi có ứng dụng, tải ZIP skill trong thư mục đã cài lên Customize > Skills.'
  fi
  if app_exists '/Applications/ChatGPT.app'; then
    printf '%s\n' '- ChatGPT Desktop đã được phát hiện. Tạo Project, dán chatgpt-project-instructions.md vào Project settings, rồi tải các file trong chatgpt-project-files/ lên.'
  else
    printf '%s\n' '- Chưa phát hiện ChatGPT Desktop. Khi dùng ChatGPT, tạo Project rồi dùng bộ file ChatGPT trong thư mục đã cài.'
  fi
  printf '%s\n' 'Không cần quyền admin, không sửa PATH và không gửi dữ liệu của bạn đi đâu ngoài lần tải gói này.'
}

install_skill() {
  local source_dir="$1" destination="$2" stamp="$3"
  mkdir -p "$(dirname "$destination")"
  if [ -e "$destination" ]; then
    mv "$destination" "$destination.bak-$stamp"
  fi
  cp -R "$source_dir" "$destination"
}

app_exists() {
  [ -d "$1" ]
}

die() {
  printf '%s\n' "Lỗi: $1" >&2
  exit 1
}

main "$@"
