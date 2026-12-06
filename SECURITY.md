# Chính sách bảo mật

## Dữ liệu cá nhân
- Repo công khai chỉ chứa mã thành viên ẩn danh `TV-###`. Không lưu tên thật, số điện thoại, địa chỉ hay email của thành viên.
- Danh sách thật chỉ nằm trong `localStorage` của trình duyệt trên thiết bị người dùng và trong file sao lưu JSON do người dùng tự xuất. Không đưa file sao lưu, CSV, Excel hoặc ảnh chụp màn hình có dữ liệu thật lên GitHub (issue, PR, Pages).
- Không bao giờ push trực tiếp từ bản làm việc nội bộ; dùng `./scripts/push-github-anonymized.sh`.

## Giới hạn
Khóa Admin chỉ là khóa tiện ích phía trình duyệt (mật khẩu băm PBKDF2 có salt trong `localStorage`). Người có quyền truy cập thiết bị/trình duyệt vẫn đọc được dữ liệu. Không dùng thay cho xác thực phía máy chủ.

## Báo lỗi bảo mật
Vui lòng dùng GitHub Security Advisories (Security → Report a vulnerability) thay vì mở issue công khai.
