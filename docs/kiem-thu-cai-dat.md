# Báo cáo kiểm thử installer

Chạy ngày 2026-12-04 trên macOS với PowerShell portable 7.7.0. Mọi smoke test dùng thư mục tạm dưới `/tmp`; không chạm `~/.claude`, `~/.agents`, `HOME` hay `USERPROFILE` thật.

| Lệnh | Kết quả |
|---|---|
| `bash -n install.sh` | Xanh. |
| `shellcheck install.sh` | Xanh với ShellCheck 0.12.0. |
| `python3 scripts/check-parity` | Xanh: 6 brain mẫu đều có `CLAUDE.md`, `AGENTS.md` giống byte và `CHATGPT-PROJECT.md`. |
| `od -An -tu1 install.ps1` | Xanh: không có byte nào lớn hơn `0x7F`. |
| `xxd -g 1 -l 3 install.ps1` | Xanh: ba byte đầu là `23 20 52`, không phải BOM `EF BB BF`. |
| `git archive --prefix=second-brain-generator-main/ -o /tmp/.../repo.zip $(git write-tree)` rồi `HOME=/tmp/.../home SBG_ZIP_URL=http://127.0.0.1:<port>/repo.zip bash install.sh` | Xanh. Có skill ở `.claude/skills/` và `.agents/skills/`, tài liệu, 6 mẫu, gói ChatGPT; ZIP Claude chứa `second-brain-generator/SKILL.md`. |
| Chạy lại lệnh Bash cùng HOME tạm | Xanh. Tạo đúng 1 backup `.bak-...` cho Claude và 1 cho Codex. |
| `HOME=/tmp/.../home SBG_UNINSTALL=1 bash install.sh` | Xanh. Xoá hai skill hiện hành và thư mục cài, giữ backup. |
| PowerShell portable 7.7.0: `USERPROFILE=/tmp/.../home HOME=/tmp/.../home SBG_ZIP_URL=http://127.0.0.1:<port>/repo.zip pwsh -File install.ps1` | Xanh. Cây file và ZIP đúng. |
| PowerShell portable 7.7.0: `irm http://127.0.0.1:<port>/install.ps1 \| iex` với `SBG_ZIP_URL=http://127.0.0.1:<port-khác>/repo.zip` | Xanh. Cài đúng hai skill, ZIP và tài liệu; stderr rỗng và toàn bộ output tiếng Việt hiển thị đúng. |

`install.ps1` lưu UTF-8 không BOM và chỉ có ASCII. Chuỗi tiếng Việt dùng escape `\uXXXX`, sau đó `ConvertFrom-EscapedUnicode` gọi `[regex]::Unescape` lúc chạy; `[Console]::OutputEncoding` vẫn là UTF-8. Windows PowerShell 5.1 không có trong môi trường macOS này, nhưng file ASCII loại bỏ phụ thuộc code page khi đọc source và API giải mã dùng được trên 5.1.
