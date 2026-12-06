# Hướng dẫn sử dụng Dashboard điểm danh cuộc họp

Tài liệu này hướng dẫn người dùng cuối sử dụng Dashboard điểm danh cuộc họp trên máy tính và điện thoại, đặc biệt là điện thoại Samsung với trình duyệt Brave.

## 1. Mở dashboard

Mở đường dẫn dashboard bằng trình duyệt trên máy tính hoặc điện thoại. Nên sử dụng địa chỉ HTTPS hoặc địa chỉ `localhost` khi chạy thử trên máy tính để các tính năng camera, Service Worker và PWA hoạt động đầy đủ.

Trên điện thoại Samsung, có thể dùng Brave, Chrome hoặc trình duyệt hỗ trợ PWA và camera.

## 2. Cài dashboard trên điện thoại Samsung

1. Mở dashboard bằng Brave.
2. Chờ trang tải hoàn tất.
3. Mở menu của Brave.
4. Chọn **Add to Home screen** hoặc **Thêm vào màn hình chính**.
5. Xác nhận cài đặt.
6. Mở dashboard từ biểu tượng trên màn hình chính.

Sau khi cài, dashboard có thể tiếp tục hoạt động khi mất mạng nếu các tài nguyên đã được tải và lưu vào bộ nhớ đệm của trình duyệt.

Không nên xóa dữ liệu trang web hoặc bộ nhớ ứng dụng nếu chưa xuất file sao lưu.

## 3. Chọn ngày họp

Ở phần ngày họp, chọn ngày cần điểm danh. Mỗi ngày có dữ liệu trạng thái riêng.

Khi đổi ngày:

- Danh sách trạng thái được tải theo ngày mới.
- Dữ liệu của ngày cũ không bị xóa.
- Có thể quay lại ngày trước để xem hoặc chỉnh sửa.

## 4. Điểm danh thủ công

Trong bảng danh sách, mỗi thành viên có hai phần thao tác:

- **Cập nhật nhanh**: các nút đánh dấu Có mặt, Vắng, Muộn, Nghỉ phép hoặc Bỏ.
- **Trạng thái**: hiển thị trạng thái hiện tại của thành viên.

Để điểm danh:

1. Tìm thành viên trong danh sách.
2. Nhấn nút trạng thái tương ứng trong cột **Cập nhật nhanh**.
3. Kiểm tra kết quả ở cột **Trạng thái**.

Trạng thái được tự động lưu ngay sau khi bấm nút. Dashboard cập nhật lại số liệu và hiển thị thông báo **Đã tự động lưu**; không cần tải lại trang.

Trạng thái có ý nghĩa:

- **Có mặt**: thành viên đã tham dự.
- **Vắng**: không tham dự.
- **Đi muộn**: có tham dự nhưng đến muộn.
- **Nghỉ phép**: đã được phép vắng.
- **Chưa điểm danh**: chưa ghi nhận trạng thái.

## 5. Tìm kiếm và lọc danh sách

### Tìm kiếm

Nhập tên hoặc mã thành viên vào ô tìm kiếm. Danh sách sẽ được lọc ngay khi nhập.

### Lọc theo trạng thái

Mở danh sách lọc để chỉ hiển thị:

- Tất cả trạng thái.
- Chưa điểm danh.
- Có mặt.
- Vắng.
- Đi muộn.
- Nghỉ phép.

### Chọn nhiều thành viên

1. Tích vào ô chọn ở đầu mỗi hàng.
2. Hoặc dùng ô chọn tất cả ở tiêu đề bảng.
3. Chọn trạng thái trong phần cập nhật hàng loạt.
4. Dashboard áp dụng trạng thái cho các thành viên đã chọn.

## 6. Điểm danh bằng mã QR

### Cho phép camera

Lần đầu sử dụng chức năng QR:

1. Nhấn **Quét mã QR**.
2. Khi trình duyệt hỏi quyền camera, chọn **Cho phép**.
3. Đưa mã QR vào khung camera.
4. Giữ điện thoại ổn định cho đến khi hệ thống nhận mã.

Mã QR có thể chứa mã số thành viên hoặc định dạng mã được dashboard hỗ trợ. Khi nhận diện thành công, thành viên sẽ được đánh dấu **Có mặt**.

### Nếu không mở được camera

Kiểm tra các điều kiện sau:

- Dashboard đang mở bằng HTTPS hoặc localhost.
- Brave đã được cấp quyền sử dụng camera.
- Camera không đang bị ứng dụng khác sử dụng.
- Trình duyệt đã được cập nhật.
- Điện thoại không bật chế độ chặn camera cho trang web.

Nếu trình duyệt không hỗ trợ quét QR tự động, nhập mã thành viên vào ô nhập thủ công trong cửa sổ QR rồi xác nhận.

## 7. Quản lý danh sách thành viên

Chức năng quản lý danh sách nằm trong phần **Admin**.

### Thiết lập Admin lần đầu

1. Nhấn nút **Admin**.
2. Nhập mật khẩu mới có ít nhất 6 ký tự.
3. Nhập lại mật khẩu.
4. Xác nhận thiết lập.

Mật khẩu được lưu dưới dạng hash trên thiết bị hiện tại. Mật khẩu không tự động đồng bộ sang thiết bị khác.

### Thêm thành viên

1. Mở phần Admin.
2. Nhập tên thành viên mới.
3. Nhấn **Thêm**.
4. Dashboard tự cấp mã số tiếp theo.

### Chỉnh sửa thành viên

1. Mở phần Admin.
2. Sửa tên trong danh sách.
3. Nhấn **Lưu danh sách**.

Không nên đổi mã số của thành viên nếu mã QR đang sử dụng mã số cũ.

### Xóa thành viên

1. Mở phần Admin.
2. Nhấn nút xóa bên cạnh thành viên.
3. Xác nhận thao tác.

Dữ liệu điểm danh cũ của thành viên bị xóa sẽ không còn hiển thị theo danh sách hiện tại. Hãy tạo bản sao lưu trước khi xóa.

## 8. Sao lưu dữ liệu

Nên sao lưu thường xuyên, đặc biệt trước khi:

- Xóa dữ liệu trình duyệt.
- Gỡ ứng dụng PWA.
- Đổi điện thoại.
- Cập nhật hoặc khôi phục trình duyệt.
- Thay đổi danh sách thành viên.

Cách sao lưu:

1. Mở **Admin**.
2. Chọn **Xuất bản sao lưu**.
3. Lưu file JSON vào vị trí riêng tư, chẳng hạn bộ nhớ an toàn hoặc nơi lưu trữ nội bộ.
4. Không đăng file sao lưu lên GitHub, nhóm chat công khai hoặc dịch vụ chia sẻ công khai vì file có thể chứa họ tên và lịch sử điểm danh.

## 9. Khôi phục dữ liệu

1. Mở **Admin** trên thiết bị đích.
2. Chọn **Nhập bản sao lưu**.
3. Chọn file JSON đã lưu.
4. Đọc cảnh báo và xác nhận.
5. Kiểm tra lại danh sách, ngày họp và trạng thái điểm danh.

Khôi phục sẽ ghi đè danh sách và dữ liệu hiện có trên thiết bị. Hãy xuất bản sao lưu hiện tại trước khi nhập file mới.

## 10. Xuất báo cáo

Dashboard hỗ trợ xuất báo cáo theo ngày họp.

### Xuất Excel

1. Chọn đúng ngày họp.
2. Nhấn nút xuất Excel.
3. Mở file bằng Microsoft Excel, Google Sheets hoặc ứng dụng bảng tính tương thích.

### Xuất PDF

1. Chọn đúng ngày họp.
2. Nhấn nút xuất PDF.
3. Trong hộp thoại in, chọn **Save as PDF** hoặc **Lưu dưới dạng PDF**.
4. Chọn nơi lưu file riêng tư.

Báo cáo có thể chứa họ tên và trạng thái tham dự. Không chia sẻ công khai nếu chưa ẩn danh dữ liệu.

## 11. Kiểm tra cập nhật

Dashboard có thể thông báo khi có phiên bản mới.

Để kiểm tra thủ công:

1. Nhấn **Kiểm tra cập nhật**.
2. Chờ thông báo hoàn tất.
3. Nếu có bản mới, chọn áp dụng cập nhật.
4. Đóng và mở lại dashboard nếu giao diện chưa thay đổi.

Nếu điện thoại vẫn hiển thị giao diện cũ:

1. Mở dashboard bằng trình duyệt Brave.
2. Nhấn biểu tượng khóa hoặc thông tin trang ở thanh địa chỉ.
3. Mở cài đặt trang web.
4. Xóa dữ liệu của riêng trang dashboard.
5. Mở lại dashboard và kiểm tra cập nhật.

Chỉ xóa dữ liệu trình duyệt sau khi đã xuất bản sao lưu JSON, vì dữ liệu điểm danh được lưu cục bộ trên thiết bị.

## 12. Xử lý sự cố thường gặp

### Danh sách chưa cập nhật

- Nhấn **Kiểm tra cập nhật**.
- Đóng hoàn toàn tab hoặc ứng dụng PWA rồi mở lại.
- Kiểm tra kết nối mạng trong lần cập nhật đầu tiên.
- Không xóa dữ liệu trang web nếu chưa có bản sao lưu.

### Camera không hoạt động

- Cấp quyền camera cho Brave.
- Kiểm tra dashboard đang chạy trên HTTPS.
- Đóng ứng dụng khác đang dùng camera.
- Dùng chức năng nhập mã QR thủ công.

### Dữ liệu biến mất

- Kiểm tra đang chọn đúng ngày họp.
- Không dùng chế độ duyệt web riêng tư nếu muốn giữ dữ liệu lâu dài.
- Khôi phục từ file JSON gần nhất.
- Kiểm tra đúng hồ sơ trình duyệt và đúng thiết bị.

### Không đăng nhập được Admin

Mật khẩu Admin được lưu riêng trên từng thiết bị và trình duyệt. Nếu đã xóa dữ liệu trang web hoặc đổi hồ sơ trình duyệt, thiết lập Admin cũ có thể không còn. Hãy sử dụng bản sao lưu để khôi phục dữ liệu; việc khôi phục dữ liệu không khôi phục mật khẩu Admin cũ.

## 13. Lưu ý bảo mật

Dashboard lưu dữ liệu trên thiết bị và không phải là hệ thống quản lý người dùng phía máy chủ. Mật khẩu Admin hiện tại chỉ là lớp khóa thao tác giao diện trên thiết bị.

Người dùng cần:

- Giữ điện thoại và tài khoản trình duyệt an toàn.
- Không chia sẻ file backup hoặc báo cáo có dữ liệu thật.
- Không đưa tên thật vào issue, pull request hoặc repository công khai.
- Sao lưu trước mọi thao tác xóa hoặc đặt lại trình duyệt.
- Báo cho người quản trị nếu phát hiện dữ liệu hiển thị sai hoặc file bị chia sẻ nhầm.

## 14. Checklist nhanh trước cuộc họp

- [ ] Đã mở đúng dashboard.
- [ ] Đã chọn đúng ngày họp.
- [ ] Danh sách thành viên đã được kiểm tra.
- [ ] Camera và quyền QR đã hoạt động.
- [ ] Đã có bản sao lưu gần nhất.
- [ ] Điện thoại đủ pin nếu dùng quét QR.
- [ ] Đã thử ít nhất một mã QR hoặc thao tác điểm danh thủ công.

## 15. Checklist sau cuộc họp

- [ ] Kiểm tra số lượng Có mặt, Vắng, Muộn và Nghỉ phép.
- [ ] Xử lý các thành viên còn Chưa điểm danh.
- [ ] Xuất báo cáo nếu cần.
- [ ] Xuất bản sao lưu JSON.
- [ ] Lưu báo cáo và bản sao lưu ở nơi riêng tư.
