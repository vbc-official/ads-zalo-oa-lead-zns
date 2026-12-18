---
name: ads-zalo-oa-lead-zns
description: >-
  Kích hoạt khi: Doanh nghiệp nhắm tệp khách hàng trung niên, gia đình, B2B địa phương, y tế, nha khoa, giáo dục, bất động sản tại Việt Nam có mức độ sử dụng Zalo cao. Triển khai chiến dịch Zalo Ads (Form Lead, Website, Quan tâm OA) nhắm đúng tệp nhân khẩu học/địa phương Việt Nam và kết nối luồng gửi tin nhắn chăm sóc tự động Zalo Notification Service (ZNS) đúng quy chuẩn. Đầu ra: Cấu hình chiến dịch Zalo Form/Website Ads kèm thông số Targeting địa phương & nhân khẩu học.
---

# Chạy Zalo Ads thu Lead/OA kết hợp chăm sóc tự động Zalo ZNS

> **Nhóm chuyên môn:** Quảng cáo Trả phí Đa kênh (Paid Ads & Growth) | **Repository:** `vbc-official/ads-zalo-oa-lead-zns`

## 1. Khi nào kích hoạt
- Doanh nghiệp nhắm tệp khách hàng trung niên, gia đình, B2B địa phương, y tế, nha khoa, giáo dục, bất động sản tại Việt Nam có mức độ sử dụng Zalo cao.
- Cần kết hợp quảng cáo Zalo Form/Website với hệ thống gửi tin nhắn ZNS tự động (xác nhận lịch hẹn, mã ưu đãi, trạng thái đơn hàng) để tăng tỷ lệ phản hồi.
- Tài khoản Zalo Ads bị từ chối duyệt do lỗi hình ảnh chứa quá nhiều chữ, nội dung cam kết nhạy cảm hoặc thiếu giấy phép ngành hàng có điều kiện.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Chính sách duyệt quảng cáo Zalo Ads (quy định tỷ lệ text trên ảnh <= 20%, không dùng ảnh before-after phản cảm, giấy phép quảng cáo y tế/TPCN).
- Quy chuẩn kỹ thuật Zalo Notification Service (ZNS): chỉ gửi ZNS dựa trên SĐT đã phát sinh giao dịch/đăng ký (Tag 1-5), cấm gửi ZNS spam tiếp thị khi chưa có sự đồng ý.
- Luật Bảo vệ dữ liệu cá nhân 91/2025/QH15 & Nghị định 356/2025/NĐ-CP và quy định chống tin nhắn rác (Nghị định 91/2020/NĐ-CP) khi khai thác SĐT từ Zalo Form.

## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Tài sản Zalo Business** | Zalo Official Account (OA) đã xác thực tích vàng, Zalo Ads Account và Zalo Cloud Account (ZCA) nếu dùng ZNS. |
| **Chân dung đối tượng & Địa bàn** | Độ tuổi, giới tính, hệ điều hành (iOS/Android), vị trí (Tỉnh/Thành/Quận/Huyện hoặc bán kính km). |
| **Mục tiêu & Phễu chuyển đổi** | Thu Lead qua Zalo Form (tải trực tiếp trong Zalo), kéo traffic về Website, hoặc tăng lượt Quan tâm OA. |
| **Mẫu nội dung ZNS dự kiến** | Kịch bản tin nhắn sau khi khách điền form (xác nhận đăng ký, gửi mã voucher, nhắc lịch tư vấn). |

## 4. Quy trình thực hiện từng bước
### Bước 1: Chuẩn bị Zalo OA xác thực và kiểm tra điều kiện ngành hàng
  - Đảm bảo Zalo OA đã xác thực doanh nghiệp/hộ kinh doanh (tích vàng) để mở khóa đầy đủ tính năng Zalo Form Ads và ZNS.
  - Chuẩn bị sẵn giấy phép kinh doanh, giấy xác nhận nội dung quảng cáo (nếu thuộc nhóm Y tế, Mỹ phẩm, Thực phẩm chức năng, Giáo dục).

### Bước 2: Thiết lập chiến dịch Zalo Ads (Form Ads / Website Ads)
  - Chọn loại hình Zalo Form Ads nếu muốn tối đa hóa tỷ lệ điền SĐT (hệ thống tự động điền sẵn Tên và SĐT tài khoản Zalo của người dùng); chọn Website Ads nếu cần lọc kỹ qua Landing Page.
  - Thiết lập Targeting: tách nhóm theo Tỉnh/Thành hoặc bán kính quanh cửa hàng, chọn nhóm tuổi và thiết bị phù hợp với phân khúc giá sản phẩm.

### Bước 3: Thiết kế Banner và Copywriting chuẩn duyệt Zalo Ads
  - Thiết kế ảnh kích thước chuẩn 1024x533px (tỷ lệ 16:9 ngang), giữ tỷ lệ chữ trên ảnh dưới 20%, màu sắc rõ ràng, không chèn nút bấm giả (fake CTA button).
  - Viết tiêu đề (tối đa 90 ký tự) và mô tả (tối đa 90 ký tự) đi thẳng vào lợi ích địa phương hoặc ưu đãi cụ thể.

### Bước 4: Kết nối Webhook Zalo Form -> CRM -> Gửi tin ZNS tự động
  - Đồng bộ Lead từ Zalo Form về CRM/Google Sheet theo thời gian thực qua API/Webhook để Sale gọi chốt trong 5 phút.
  - Đăng ký duyệt mẫu Template ZNS (dạng Xác nhận đăng ký/Cập nhật lịch hẹn) và kích hoạt gửi ZNS tự động ngay khi khách bấm gửi Form thành công.

### Bước 5: Tối ưu giá thầu CPC/CPM và lọc chất lượng Lead
  - Đặt giá thầu khởi điểm ở mức gợi ý trung bình của Zalo, theo dõi CTR (>= 0.8%) và tỷ lệ nghe máy/hẹn thành công (Qualified Lead Rate).
  - Bổ sung 1-2 câu hỏi trắc nghiệm tùy chỉnh trong Zalo Form để giảm tình trạng khách bấm nhầm nút gửi SĐT.

## 5. Công thức & Quy tắc kiểm soát
- CPL (Cost per Lead) thực tế Zalo = Chi phí Ads / Số Lead hợp lệ (nghe máy và đúng nhu cầu).
- Kích thước ảnh chuẩn Zalo Ads: 1024x533 px (< 2MB), text trên ảnh <= 20% diện tích.
- Quy tắc gửi ZNS hợp lệ: Phải có Template ID được Zalo duyệt trước và phát sinh từ hành động đăng ký/giao dịch hợp pháp của người dùng.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Dùng Zalo Form mặc định không có câu hỏi phụ, khiến người dùng bấm nhầm gửi SĐT rồi khi Sale gọi lại thì báo 'không biết, không đăng ký'.
- [!] Chèn quá nhiều chữ hoặc ảnh nhạy cảm/Before-After lên banner khiến quảng cáo bị từ chối liên tục, làm chậm tiến độ chiến dịch.
- [!] Gửi tin nhắn quảng cáo hàng loạt qua ZNS cho tệp SĐT mua bên ngoài không phát sinh giao dịch, dẫn đến khóa OA và ZCA.

### Checklist đầu ra bắt buộc
- [ ] Cấu hình chiến dịch Zalo Form/Website Ads kèm thông số Targeting địa phương & nhân khẩu học.
- [ ] Bộ mẫu nội dung Zalo Ads (Banner 1024x533, Tiêu đề, Mô tả, Câu hỏi phụ lọc Lead).
- [ ] Mẫu Template ZNS xác nhận đăng ký/nhắc lịch đạt chuẩn duyệt của Zalo.
- [ ] Checklist kiểm tra điều kiện OA tích vàng, giấy phép ngành và kết nối Webhook về CRM.
