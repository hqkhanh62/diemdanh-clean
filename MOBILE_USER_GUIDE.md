# Hướng dẫn sử dụng Dashboard trên điện thoại

Tài liệu này dành cho người dùng sử dụng Dashboard điểm danh cuộc họp trên điện thoại, đặc biệt là Samsung với trình duyệt Brave.

## 1. Mở dashboard trên điện thoại

1. Mở Brave.
2. Nhập đường dẫn dashboard.
3. Chờ trang tải hoàn tất.
4. Nếu trình duyệt hỏi quyền camera, chỉ chọn **Cho phép** khi bạn cần quét mã QR.

Nên sử dụng đường dẫn HTTPS. Camera, Service Worker và chế độ PWA có thể không hoạt động đầy đủ nếu mở file HTML trực tiếp từ bộ nhớ điện thoại.

## 2. Cài lên màn hình chính Samsung

1. Mở dashboard bằng Brave.
2. Nhấn menu ba chấm.
3. Chọn **Add to Home screen** hoặc **Thêm vào màn hình chính**.
4. Xác nhận cài đặt.
5. Mở dashboard từ biểu tượng trên màn hình chính.

Dashboard lưu trạng thái điểm danh trong bộ nhớ của trình duyệt trên thiết bị. Không xóa dữ liệu trang web trước khi tạo file sao lưu.

## 3. Bố cục khi dùng màn hình dọc

Trên màn hình điện thoại, bảng được sắp xếp theo thứ tự:

```text
Họ và tên | Cập nhật nhanh | Trạng thái
```

- Cột **Họ và tên** hiển thị đầy đủ tên; tên dài có thể tự xuống dòng.
- Cột **Cập nhật nhanh** chứa các nút thao tác.
- Cột **Trạng thái** hiển thị trạng thái hiện tại của thành viên.
- Bộ lọc trạng thái nằm trong tiêu đề cột **Trạng thái**.
- Trên màn hình rất hẹp, các cột chọn hàng và STT có thể được ẩn để dành chỗ cho thao tác chính.

Nếu chưa thấy bố cục mới, hãy làm theo phần [Cập nhật phiên bản](#10-cập-nhật-phiên-bản).

## 4. Chọn ngày họp

Ở phần **Ngày điểm danh**, nhấn vào ô ngày và chọn ngày họp.

Mỗi ngày có dữ liệu điểm danh riêng. Khi đổi ngày:

- Trạng thái của ngày mới được tải lên.
- Dữ liệu của ngày cũ không bị xóa.
- Có thể quay lại ngày cũ để xem hoặc chỉnh sửa.

## 5. Điểm danh bằng nút cập nhật nhanh

Trong mỗi dòng thành viên, cột **Cập nhật nhanh** có các nút:

- **Có mặt**
- **Vắng**
- **Muộn**
- **Nghỉ phép**
- **Bỏ**

Cách thực hiện:

1. Tìm tên thành viên.
2. Nhấn nút tương ứng.
3. Kiểm tra cột **Trạng thái** ở cùng dòng.
4. Chờ thông báo **Đã tự động lưu**.

Nút đang được chọn sẽ được làm nổi bật. Không cần tải lại trang sau mỗi lần điểm danh.

## 6. Lọc danh sách theo trạng thái

Bộ lọc nằm trong cột **Trạng thái**, ngay dưới tiêu đề cột.

1. Nhấn dropdown **Tất cả**.
2. Chọn một trạng thái:
   - Tất cả
   - Chưa điểm danh
   - Có mặt
   - Vắng
   - Đi muộn
   - Nghỉ phép
3. Dashboard chỉ hiển thị các thành viên phù hợp.

Để hiển thị lại toàn bộ danh sách, chọn **Tất cả**.

## 7. Tìm kiếm thành viên

1. Nhấn ô **Tìm theo tên...**.
2. Nhập một phần tên.
3. Danh sách sẽ lọc ngay khi nhập.

Có thể kết hợp tìm kiếm với bộ lọc trạng thái để tìm nhanh các thành viên chưa điểm danh hoặc đã vắng.

## 8. Điểm danh bằng mã QR

### Cho phép camera

1. Nhấn **Quét QR**.
2. Khi Brave hỏi quyền camera, chọn **Cho phép**.
3. Đưa mã QR vào khung quét.
4. Giữ điện thoại ổn định trong vài giây.
5. Khi nhận diện thành công, thành viên được đánh dấu **Có mặt**.

### Nếu camera không hoạt động

- Kiểm tra quyền camera của Brave.
- Đảm bảo dashboard mở bằng HTTPS.
- Đóng ứng dụng khác đang sử dụng camera.
- Kiểm tra điện thoại không bật chặn camera cho trang web.
- Dùng ô nhập mã thủ công trong cửa sổ QR.

Mã có thể ở dạng mã thành viên được dashboard hỗ trợ, chẳng hạn `DD:1`, hoặc chỉ số thành viên.

## 9. Tự động lưu dữ liệu

Sau khi nhấn nút trạng thái hoặc quét QR, dashboard sẽ tự động:

1. Lưu dữ liệu vào bộ nhớ trình duyệt.
2. Cập nhật nhãn trạng thái.
3. Cập nhật các số liệu tổng hợp.
4. Hiển thị thông báo **Đã tự động lưu**.

Không cần nhấn nút lưu và không cần tải lại trang.

Tuy nhiên, tự động lưu trên thiết bị không thay thế cho việc xuất bản sao lưu định kỳ.

## 10. Cập nhật phiên bản

Khi có bản cập nhật:

1. Nhấn nút **Cập nhật** ở phía trên màn hình.
2. Chờ kiểm tra hoàn tất.
3. Nếu có thông báo mới, chọn **Cập nhật ngay**.
4. Đóng hoàn toàn PWA.
5. Mở lại từ biểu tượng trên màn hình chính.

Nếu giao diện vẫn cũ:

1. Mở dashboard trong Brave.
2. Nhấn menu ba chấm.
3. Vào **Settings** hoặc **Cài đặt trang web**.
4. Xóa dữ liệu của riêng trang dashboard.
5. Mở lại dashboard.

Trước khi xóa dữ liệu trang web, phải xuất file sao lưu JSON theo hướng dẫn bên dưới.

## 11. Sao lưu dữ liệu trên điện thoại

Nên sao lưu trước khi đổi điện thoại, xóa dữ liệu Brave, gỡ PWA hoặc thay đổi danh sách.

1. Nhấn **Admin**.
2. Nhập mật khẩu Admin.
3. Nhấn **Sao lưu JSON**.
4. Chọn nơi lưu file riêng tư.
5. Ghi nhớ vị trí file để có thể khôi phục sau này.

File sao lưu có thể chứa họ tên và lịch sử điểm danh. Không gửi file này vào nhóm công khai, không commit lên GitHub và không tải lên website công khai.

## 12. Khôi phục dữ liệu trên điện thoại khác

1. Mở dashboard trên điện thoại mới.
2. Mở **Admin**.
3. Chọn **Khôi phục JSON**.
4. Chọn file sao lưu.
5. Đọc cảnh báo ghi đè dữ liệu.
6. Xác nhận khôi phục.
7. Kiểm tra lại ngày họp, danh sách và trạng thái.

Khôi phục dữ liệu không khôi phục mật khẩu Admin cũ. Mật khẩu Admin được lưu riêng theo trình duyệt và thiết bị.

## 13. Quản lý thành viên bằng Admin

### Thêm thành viên

1. Mở **Admin**.
2. Nhập tên thành viên mới.
3. Nhấn **Thêm thành viên**.
4. Kiểm tra mã QR hoặc mã thành viên được cấp.
5. Xuất sao lưu sau khi thay đổi.

### Sửa tên

1. Mở **Admin**.
2. Sửa tên trong danh sách.
3. Nhấn **Lưu thay đổi danh sách**.

Mã thành viên được giữ nguyên khi sửa tên. Nếu mã QR cũ đang được phát hành, không nên tự ý thay đổi ID.

### Xóa thành viên

Trước khi xóa, hãy xuất sao lưu. Dữ liệu cũ của thành viên bị xóa có thể không còn hiển thị trong danh sách hiện tại.

## 14. Xuất báo cáo trên điện thoại

### Xuất CSV hoặc Excel

1. Chọn đúng ngày họp.
2. Nhấn nút xuất CSV hoặc Excel.
3. Chọn ứng dụng mở file hoặc thư mục lưu.

### Xuất PDF

1. Chọn đúng ngày họp.
2. Nhấn **PDF**.
3. Trong hộp thoại in của Android, chọn **Save as PDF**.
4. Chọn thư mục lưu riêng tư.

Báo cáo có thể chứa họ tên và trạng thái tham dự. Chỉ gửi cho người có quyền xem.

## 15. Xử lý lỗi nhanh

### Nút cập nhật không nằm dưới tiêu đề Cập nhật nhanh

1. Nhấn **Cập nhật**.
2. Chọn cập nhật mới nếu được hỏi.
3. Đóng hoàn toàn PWA.
4. Mở lại dashboard.
5. Kiểm tra lại thứ tự:

```text
Cập nhật nhanh: các nút Có mặt, Vắng, Muộn, Nghỉ phép, Bỏ
Trạng thái: dropdown lọc và trạng thái hiện tại
```

### Tên dài bị cắt

Cập nhật phiên bản mới. Ở bản mới, tên dài sẽ tự xuống dòng thay vì hiển thị dấu `...`.

### Không thấy dữ liệu sau khi mở lại

- Kiểm tra đúng ngày họp.
- Kiểm tra đúng trình duyệt và hồ sơ Brave.
- Không dùng chế độ riêng tư nếu muốn lưu dữ liệu.
- Khôi phục từ file JSON gần nhất.

### Không đăng nhập được Admin

Mật khẩu Admin được lưu riêng trên từng thiết bị. Xóa dữ liệu trang web hoặc đổi hồ sơ trình duyệt có thể làm mất thiết lập Admin cũ. Hãy dùng bản sao lưu dữ liệu và thiết lập lại mật khẩu trên thiết bị mới.

## 16. Lưu ý bảo mật

- Không chia sẻ công khai file JSON, CSV, Excel hoặc PDF có họ tên thật.
- Không chụp màn hình có thông tin thành viên để đăng lên mạng xã hội.
- Không lưu file sao lưu trong thư mục chia sẻ công khai.
- Khóa màn hình điện thoại và bảo vệ tài khoản trình duyệt.
- Luôn tạo bản sao lưu trước khi xóa dữ liệu hoặc cập nhật lớn.

## 17. Checklist sử dụng nhanh

### Trước cuộc họp

- [ ] Đã mở đúng dashboard.
- [ ] Đã chọn đúng ngày.
- [ ] Đã kiểm tra danh sách thành viên.
- [ ] Đã cấp quyền camera nếu dùng QR.
- [ ] Đã có bản sao lưu gần nhất.

### Trong cuộc họp

- [ ] Nhấn đúng nút trong cột **Cập nhật nhanh**.
- [ ] Kiểm tra cột **Trạng thái** sau mỗi lần cập nhật.
- [ ] Chờ thông báo **Đã tự động lưu**.
- [ ] Dùng dropdown trong cột **Trạng thái** để lọc người chưa điểm danh.

### Sau cuộc họp

- [ ] Kiểm tra các thành viên còn chưa điểm danh.
- [ ] Xuất báo cáo nếu cần.
- [ ] Xuất bản sao lưu JSON.
- [ ] Lưu báo cáo và bản sao lưu ở nơi riêng tư.
