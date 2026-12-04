# Báo cáo kiểm thử installer

Chạy ngày 2026-12-04 trên macOS. Mọi smoke test dùng thư mục tạm dưới `/tmp`; không chạm `~/.claude`, `~/.agents`, `HOME` hay `USERPROFILE` thật.

| Lệnh | Kết quả |
|---|---|
| `bash -n install.sh` | Xanh. |
| `shellcheck install.sh` | Xanh với ShellCheck 0.12.0. |
| `python3 scripts/check-parity` | Xanh: 6 brain mẫu đều có `CLAUDE.md`, `AGENTS.md` giống byte và `CHATGPT-PROJECT.md`. |
| `git archive --prefix=second-brain-generator-main/ -o /tmp/.../repo.zip HEAD` rồi `HOME=/tmp/.../home SBG_ZIP_URL=file:///tmp/.../repo.zip bash install.sh` | Xanh. Có skill ở `.claude/skills/` và `.agents/skills/`, tài liệu, 6 mẫu, gói ChatGPT; ZIP Claude chứa `second-brain-generator/SKILL.md`. |
| Chạy lại lệnh Bash cùng HOME tạm | Xanh. Tạo đúng 1 backup `.bak-...` cho Claude và 1 cho Codex. |
| `HOME=/tmp/.../home SBG_UNINSTALL=1 bash install.sh` | Xanh. Xoá hai skill hiện hành và thư mục cài, giữ backup. |
| PowerShell portable 7.7.0: `USERPROFILE=/tmp/.../home HOME=/tmp/.../home SBG_ZIP_URL=http://127.0.0.1:<port>/repo.zip pwsh -File install.ps1` | Xanh. Cây file và ZIP đúng. |
| PowerShell portable 7.7.0: `irm http://127.0.0.1:<port>/install.ps1 \| iex` với `SBG_ZIP_URL` local | Cài/gỡ, ZIP, hai vị trí skill và backup đều xanh; tiếng Việt in đúng. Tuy nhiên pwsh 7 trên macOS in thêm chẩn đoán không dừng `﻿#` vì `Invoke-RestMethod` giữ UTF-8 BOM trước khi `iex` phân tích. |

Chưa test trên Windows thật hoặc Windows PowerShell 5.1. `install.ps1` vẫn giữ UTF-8 BOM theo yêu cầu để PowerShell 5.1 đọc tiếng Việt đúng khi chạy từ file. Điều này mâu thuẫn với đường pipe `irm | iex` ở PowerShell 7: tài liệu/case công khai khuyến nghị bỏ BOM, nhưng bỏ BOM lại làm PowerShell 5.1 dễ đọc sai tiếng Việt. Không có cách loại bỏ ký tự BOM từ bên trong script trước khi `iex` phân tích nó mà vẫn giữ nguyên one-liner đã yêu cầu.
