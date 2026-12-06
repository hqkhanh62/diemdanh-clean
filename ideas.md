# Định hướng thiết kế — Dashboard điểm danh

## Theme Name
**Sổ tham dự cuộc họp sáng rõ** — một dashboard nội bộ gọn, đáng tin cậy, lấy cảm hứng từ sổ theo dõi hiện đại.

## Design movement
Swiss editorial dashboard kết hợp utility-first interface: rõ ràng, nhiều khoảng thở, thông tin ưu tiên theo cấp độ.

## Core principles
- **Scan nhanh:** số liệu chính và trạng thái nổi bật ngay trong vùng nhìn đầu tiên.
- **Chỉnh sửa ít ma sát:** thao tác trạng thái ngay tại dòng, có đánh dấu hàng loạt.
- **Không gây nhầm:** màu chỉ dùng để biểu đạt trạng thái, luôn đi kèm chữ.
- **Mobile-first:** bảng chuyển thành các thẻ gọn trên màn hình hẹp.

## Color philosophy
Nền xanh mực rất nhạt (#f5f7fb), chữ navy (#152238), brand xanh cobalt (#3157d5), accent vàng cam (#f59e0b), trạng thái xanh lá cho có mặt, đỏ dịu cho vắng, tím cho đi muộn, xanh lam cho nghỉ phép. Không dùng gradient.

## Layout paradigm
Header thương hiệu tối giản; hero với ngày và hành động; dải metric cards; vùng biểu đồ + danh sách chưa điểm danh; khu vực điều khiển và bảng dữ liệu lớn.

## Signature elements
- Biểu tượng hình vòng tròn checklist với một dấu tick âm bản.
- Thanh tiến độ tỷ lệ có mặt.
- Chip trạng thái có chấm màu và nhãn rõ ràng.
- Nút điều khiển dạng pill, focus ring dễ nhận biết.

## Interaction philosophy
Mọi thay đổi phản hồi ngay, lưu tự động trong localStorage. Chuyển ngày không mất dữ liệu. Các thao tác hàng loạt chỉ tác động lên người được chọn và hiển thị số lượng đã chọn.

## Animation
Chỉ dùng chuyển động ngắn 160–220ms cho hover, card xuất hiện và progress bar; tôn trọng prefers-reduced-motion.

## Typography system
Noto Sans / system sans-serif, tiêu đề đậm vừa, số liệu lớn với tabular numerals, nội dung tiếng Việt tối ưu khả năng đọc.

## Brand essence
Bình tĩnh, chính xác, hữu ích cho người điều phối cuộc họp.

## Brand voice
Ngắn gọn, thân thiện, hành động rõ ràng: “Tham dự cuộc họp hôm nay”, “Chưa điểm danh”, “Xuất CSV”.

## Wordmark/logo
Wordmark “Tham dự cuộc họp” đi cùng biểu tượng clipboard/check. Logo dùng cùng màu cobalt và cyan nhạt của dashboard.

## Signature brand color
Cobalt #3157D5.
