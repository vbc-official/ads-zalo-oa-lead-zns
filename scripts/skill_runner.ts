import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
