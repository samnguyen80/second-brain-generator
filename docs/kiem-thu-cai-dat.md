# Báo cáo kiểm thử installer

## macOS + PowerShell portable — 2026-12-04

Mọi smoke test dùng thư mục tạm dưới `/tmp`; không chạm `~/.claude`, `~/.agents`, `HOME` hay `USERPROFILE` thật.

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

## Windows 11 trên Proxmox s100 — 2026-12-06

| Hạng mục | Kết quả |
|---|---|
| Môi trường | VM tạm `tmp-win11-sbg-test` (VMID 900), Windows 11 Enterprise Evaluation ISO chính hãng, build ISO 26200.6584, UEFI + TPM 2.0, VirtIO SCSI/network, 4 vCPU, 8 GB RAM, disk 60 GB |
| Cài Windows không tương tác | Một phần: answer file đã tự nạp locale và driver VirtIO, Windows ghi image đến 77%; sau reboot VM kẹt ở UEFI `Start boot option`, guest agent không lên |
| PowerShell 5.1 / lệnh `irm ...main/install.ps1 \| iex` | Chưa chạy được: không đạt desktop/guest agent |
| Lệnh cmd PowerShell bypass | Chưa chạy được: không đạt desktop/guest agent |
| Encoding/BOM, tiếng Việt, file cài, skill, ZIP, chạy lại, gỡ cài | Chưa kiểm được trên Windows do lỗi boot trên |
| Kiểm tĩnh `install.ps1` | Đạt: ASCII, không BOM |
| `scripts/check-parity` | Đạt: 6 brain mẫu đồng bộ |
| Dọn dẹp | Đạt: đã xác nhận tên VM trước khi xoá; VMID 900 và ISO answer-file tạm đã bị xoá |

Ảnh chẩn đoán và ảnh tiến trình được lưu ngoài repo trong scratchpad của lần kiểm thử. Không có lỗi installer được quan sát vì PowerShell chưa từng chạy.

## Windows 11 trên Proxmox s100 — kiểm thử lại 2026-12-06

Lần này dùng VM tạm `tmp-win11-sbg-test` (VMID 900), Windows 11 Enterprise Evaluation build 26200 từ ISO chính hãng, q35 + OVMF Secure Boot + TPM 2.0, ổ SATA 60 GB, 4 vCPU và 8 GB RAM. Ổ SATA đứng trước CD trong thứ tự boot; sau phase 1, ISO Windows được tháo. Windows boot thành công từ ổ hệ thống, vào desktop và QEMU guest agent hoạt động. Hai thay đổi được thử cùng lúc nên không thể khẳng định riêng thay đổi nào sửa được lỗi boot vòng trước.

Các lệnh cài chạy trên Windows PowerShell 5.1.26100.6584 dưới tài khoản local `sbguser` thường, không thuộc Administrators. Stdout, stderr và mã thoát từng bước được lưu trong scratchpad của lần kiểm thử.

| Hạng mục | Kết quả |
|---|---|
| PowerShell 5.1: `irm .../main/install.ps1 \| iex` | Đạt, exit 0; stderr rỗng; stdout UTF-8 hợp lệ, có tiếng Việt đúng. |
| Lệnh cmd: `powershell -ExecutionPolicy Bypass -c "irm .../main/install.ps1 \| iex"` | Đạt, exit 0; stderr rỗng. |
| File cài, hai skill và ZIP Claude Desktop | Đạt: README, docs, examples, instructions, cả hai `SKILL.md` tồn tại; ZIP mở được và chứa `second-brain-generator/SKILL.md`. |
| Chạy lại | Đạt, exit 0; sau lệnh cmd và lần chạy lại riêng có 2 backup `.bak-*` cho mỗi skill. |
| `SBG_UNINSTALL=1` | Đạt, exit 0; thư mục cài và hai skill hiện hành đã xoá, các backup vẫn còn. |
| Dọn dẹp | Đã kiểm tên VM trước khi dừng và `qm destroy --purge`; VMID 900, 3 volume VM và ISO answer-file tạm đã xoá. Hai ISO Windows/virtio dùng chung được giữ lại. |
