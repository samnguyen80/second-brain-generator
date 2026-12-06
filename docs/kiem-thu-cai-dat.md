# Kiểm thử cài đặt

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
