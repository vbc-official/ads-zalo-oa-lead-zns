# Chạy Zalo Ads thu Lead/OA kết hợp chăm sóc tự động Zalo ZNS

> **Nhóm chuyên môn:** Quảng cáo Trả phí Đa kênh (Paid Ads & Growth) | **Kho độc lập:** `vbc-official/ads-zalo-oa-lead-zns` | **Giấy phép:** MIT

Triển khai chiến dịch Zalo Ads (Form Lead, Website, Quan tâm OA) nhắm đúng tệp nhân khẩu học/địa phương Việt Nam và kết nối luồng gửi tin nhắn chăm sóc tự động Zalo Notification Service (ZNS) đúng quy chuẩn.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Chạy Zalo Ads thu Lead/OA kết hợp chăm sóc tự động Zalo ZNS** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp nhắm tệp khách hàng trung niên, gia đình, B2B địa phương, y tế, nha khoa, giáo dục, bất động sản tại Việt Nam có mức độ sử dụng Zalo cao.
- Cần kết hợp quảng cáo Zalo Form/Website với hệ thống gửi tin nhắn ZNS tự động (xác nhận lịch hẹn, mã ưu đãi, trạng thái đơn hàng) để tăng tỷ lệ phản hồi.
- Tài khoản Zalo Ads bị từ chối duyệt do lỗi hình ảnh chứa quá nhiều chữ, nội dung cam kết nhạy cảm hoặc thiếu giấy phép ngành hàng có điều kiện.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ads-zalo-oa-lead-zns` để thực hiện: Chạy Zalo Ads thu Lead/OA kết hợp chăm sóc tự động Zalo ZNS."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Chạy Zalo Ads thu Lead/OA kết hợp chăm sóc tự động Zalo ZNS."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Chạy Zalo Ads thu Lead/OA kết hợp chăm sóc tự động Zalo ZNS."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Chính sách duyệt quảng cáo Zalo Ads (quy định tỷ lệ text trên ảnh <= 20%, không dùng ảnh before-after phản cảm, giấy phép quảng cáo y tế/TPCN).
- Quy chuẩn kỹ thuật Zalo Notification Service (ZNS): chỉ gửi ZNS dựa trên SĐT đã phát sinh giao dịch/đăng ký (Tag 1-5), cấm gửi ZNS spam tiếp thị khi chưa có sự đồng ý.
- Luật Bảo vệ dữ liệu cá nhân 91/2025/QH15 & Nghị định 356/2025/NĐ-CP và quy định chống tin nhắn rác (Nghị định 91/2020/NĐ-CP) khi khai thác SĐT từ Zalo Form.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Tài sản Zalo Business** | Zalo Official Account (OA) đã xác thực tích vàng, Zalo Ads Account và Zalo Cloud Account (ZCA) nếu dùng ZNS. |
| **Chân dung đối tượng & Địa bàn** | Độ tuổi, giới tính, hệ điều hành (iOS/Android), vị trí (Tỉnh/Thành/Quận/Huyện hoặc bán kính km). |
| **Mục tiêu & Phễu chuyển đổi** | Thu Lead qua Zalo Form (tải trực tiếp trong Zalo), kéo traffic về Website, hoặc tăng lượt Quan tâm OA. |
| **Mẫu nội dung ZNS dự kiến** | Kịch bản tin nhắn sau khi khách điền form (xác nhận đăng ký, gửi mã voucher, nhắc lịch tư vấn). |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Tài sản Zalo Business": "<Zalo Official Account (OA) đã xác thực tích vàng>",
  "Chân dung đối tượng & Địa bàn": "<Độ tuổi, giới tính, hệ điều hành (iOS/Android), >",
  "Mục tiêu & Phễu chuyển đổi": "<Thu Lead qua Zalo Form (tải trực tiếp trong Zalo>",
  "Mẫu nội dung ZNS dự kiến": "<Kịch bản tin nhắn sau khi khách điền form (xác n>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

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

## 6. Công thức, Định mức & Quy tắc kiểm soát

- CPL (Cost per Lead) thực tế Zalo = Chi phí Ads / Số Lead hợp lệ (nghe máy và đúng nhu cầu).
- Kích thước ảnh chuẩn Zalo Ads: 1024x533 px (< 2MB), text trên ảnh <= 20% diện tích.
- Quy tắc gửi ZNS hợp lệ: Phải có Template ID được Zalo duyệt trước và phát sinh từ hành động đăng ký/giao dịch hợp pháp của người dùng.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Dùng Zalo Form mặc định không có câu hỏi phụ, khiến người dùng bấm nhầm gửi SĐT rồi khi Sale gọi lại thì báo 'không biết, không đăng ký'.
- [!] Chèn quá nhiều chữ hoặc ảnh nhạy cảm/Before-After lên banner khiến quảng cáo bị từ chối liên tục, làm chậm tiến độ chiến dịch.
- [!] Gửi tin nhắn quảng cáo hàng loạt qua ZNS cho tệp SĐT mua bên ngoài không phát sinh giao dịch, dẫn đến khóa OA và ZCA.

### Checklist đầu ra bắt buộc
- [ ] Cấu hình chiến dịch Zalo Form/Website Ads kèm thông số Targeting địa phương & nhân khẩu học.
- [ ] Bộ mẫu nội dung Zalo Ads (Banner 1024x533, Tiêu đề, Mô tả, Câu hỏi phụ lọc Lead).
- [ ] Mẫu Template ZNS xác nhận đăng ký/nhắc lịch đạt chuẩn duyệt của Zalo.
- [ ] Checklist kiểm tra điều kiện OA tích vàng, giấy phép ngành và kết nối Webhook về CRM.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ads-zalo-oa-lead-zns.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ads-zalo-oa-lead-zns` (Windows) hoặc `~/.gemini/config/plugins/ads-zalo-oa-lead-zns` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ads-zalo-oa-lead-zns/` vào `.agents/skills/ads-zalo-oa-lead-zns` hoặc `.claude/skills/ads-zalo-oa-lead-zns`.

### Cấu trúc tệp trong Repository
```text
ads-zalo-oa-lead-zns/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ads-zalo-oa-lead-zns/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
