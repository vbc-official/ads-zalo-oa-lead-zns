#!/usr/bin/env python3
"""Python runner and input validator for ads-zalo-oa-lead-zns."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "135",
  "slug": "ads-zalo-oa-lead-zns",
  "title": "Chạy Zalo Ads thu Lead/OA kết hợp chăm sóc tự động Zalo ZNS",
  "description": "Triển khai chiến dịch Zalo Ads (Form Lead, Website, Quan tâm OA) nhắm đúng tệp nhân khẩu học/địa phương Việt Nam và kết nối luồng gửi tin nhắn chăm sóc tự động Zalo Notification Service (ZNS) đúng quy chuẩn.",
  "category": "Quảng cáo Trả phí Đa kênh (Paid Ads & Growth)",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Tài sản Zalo Business",
      "detail": "Zalo Official Account (OA) đã xác thực tích vàng, Zalo Ads Account và Zalo Cloud Account (ZCA) nếu dùng ZNS."
    },
    {
      "field": "Chân dung đối tượng & Địa bàn",
      "detail": "Độ tuổi, giới tính, hệ điều hành (iOS/Android), vị trí (Tỉnh/Thành/Quận/Huyện hoặc bán kính km)."
    },
    {
      "field": "Mục tiêu & Phễu chuyển đổi",
      "detail": "Thu Lead qua Zalo Form (tải trực tiếp trong Zalo), kéo traffic về Website, hoặc tăng lượt Quan tâm OA."
    },
    {
      "field": "Mẫu nội dung ZNS dự kiến",
      "detail": "Kịch bản tin nhắn sau khi khách điền form (xác nhận đăng ký, gửi mã voucher, nhắc lịch tư vấn)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Chuẩn bị Zalo OA xác thực và kiểm tra điều kiện ngành hàng",
      "actions": [
        "Đảm bảo Zalo OA đã xác thực doanh nghiệp/hộ kinh doanh (tích vàng) để mở khóa đầy đủ tính năng Zalo Form Ads và ZNS.",
        "Chuẩn bị sẵn giấy phép kinh doanh, giấy xác nhận nội dung quảng cáo (nếu thuộc nhóm Y tế, Mỹ phẩm, Thực phẩm chức năng, Giáo dục)."
      ]
    },
    {
      "stepTitle": "Thiết lập chiến dịch Zalo Ads (Form Ads / Website Ads)",
      "actions": [
        "Chọn loại hình Zalo Form Ads nếu muốn tối đa hóa tỷ lệ điền SĐT (hệ thống tự động điền sẵn Tên và SĐT tài khoản Zalo của người dùng); chọn Website Ads nếu cần lọc kỹ qua Landing Page.",
        "Thiết lập Targeting: tách nhóm theo Tỉnh/Thành hoặc bán kính quanh cửa hàng, chọn nhóm tuổi và thiết bị phù hợp với phân khúc giá sản phẩm."
      ]
    },
    {
      "stepTitle": "Thiết kế Banner và Copywriting chuẩn duyệt Zalo Ads",
      "actions": [
        "Thiết kế ảnh kích thước chuẩn 1024x533px (tỷ lệ 16:9 ngang), giữ tỷ lệ chữ trên ảnh dưới 20%, màu sắc rõ ràng, không chèn nút bấm giả (fake CTA button).",
        "Viết tiêu đề (tối đa 90 ký tự) và mô tả (tối đa 90 ký tự) đi thẳng vào lợi ích địa phương hoặc ưu đãi cụ thể."
      ]
    },
    {
      "stepTitle": "Kết nối Webhook Zalo Form -> CRM -> Gửi tin ZNS tự động",
      "actions": [
        "Đồng bộ Lead từ Zalo Form về CRM/Google Sheet theo thời gian thực qua API/Webhook để Sale gọi chốt trong 5 phút.",
        "Đăng ký duyệt mẫu Template ZNS (dạng Xác nhận đăng ký/Cập nhật lịch hẹn) và kích hoạt gửi ZNS tự động ngay khi khách bấm gửi Form thành công."
      ]
    },
    {
      "stepTitle": "Tối ưu giá thầu CPC/CPM và lọc chất lượng Lead",
      "actions": [
        "Đặt giá thầu khởi điểm ở mức gợi ý trung bình của Zalo, theo dõi CTR (>= 0.8%) và tỷ lệ nghe máy/hẹn thành công (Qualified Lead Rate).",
        "Bổ sung 1-2 câu hỏi trắc nghiệm tùy chỉnh trong Zalo Form để giảm tình trạng khách bấm nhầm nút gửi SĐT."
      ]
    }
  ],
  "rules": [
    "CPL (Cost per Lead) thực tế Zalo = Chi phí Ads / Số Lead hợp lệ (nghe máy và đúng nhu cầu).",
    "Kích thước ảnh chuẩn Zalo Ads: 1024x533 px (< 2MB), text trên ảnh <= 20% diện tích.",
    "Quy tắc gửi ZNS hợp lệ: Phải có Template ID được Zalo duyệt trước và phát sinh từ hành động đăng ký/giao dịch hợp pháp của người dùng."
  ],
  "pitfalls": [
    "Dùng Zalo Form mặc định không có câu hỏi phụ, khiến người dùng bấm nhầm gửi SĐT rồi khi Sale gọi lại thì báo 'không biết, không đăng ký'.",
    "Chèn quá nhiều chữ hoặc ảnh nhạy cảm/Before-After lên banner khiến quảng cáo bị từ chối liên tục, làm chậm tiến độ chiến dịch.",
    "Gửi tin nhắn quảng cáo hàng loạt qua ZNS cho tệp SĐT mua bên ngoài không phát sinh giao dịch, dẫn đến khóa OA và ZCA."
  ],
  "checklist": [
    "Cấu hình chiến dịch Zalo Form/Website Ads kèm thông số Targeting địa phương & nhân khẩu học.",
    "Bộ mẫu nội dung Zalo Ads (Banner 1024x533, Tiêu đề, Mô tả, Câu hỏi phụ lọc Lead).",
    "Mẫu Template ZNS xác nhận đăng ký/nhắc lịch đạt chuẩn duyệt của Zalo.",
    "Checklist kiểm tra điều kiện OA tích vàng, giấy phép ngành và kết nối Webhook về CRM."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
