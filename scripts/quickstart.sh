#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="135"
SKILL_SLUG="ads-zalo-oa-lead-zns"
REPO_URL="https://github.com/vbc-official/ads-zalo-oa-lead-zns.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Tài sản Zalo Business" "Zalo Official Account (OA) đã xác thực tích vàng, Zalo Ads Account và Zalo Cloud Account (ZCA) nếu dùng ZNS."
  printf '  - %s: %s\n' "Chân dung đối tượng & Địa bàn" "Độ tuổi, giới tính, hệ điều hành (iOS/Android), vị trí (Tỉnh/Thành/Quận/Huyện hoặc bán kính km)."
  printf '  - %s: %s\n' "Mục tiêu & Phễu chuyển đổi" "Thu Lead qua Zalo Form (tải trực tiếp trong Zalo), kéo traffic về Website, hoặc tăng lượt Quan tâm OA."
  printf '  - %s: %s\n' "Mẫu nội dung ZNS dự kiến" "Kịch bản tin nhắn sau khi khách điền form (xác nhận đăng ký, gửi mã voucher, nhắc lịch tư vấn)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Cấu hình chiến dịch Zalo Form/Website Ads kèm thông số Targeting địa phương & nhân khẩu học."
  printf '%s\n' "2. [ ] Bộ mẫu nội dung Zalo Ads (Banner 1024x533, Tiêu đề, Mô tả, Câu hỏi phụ lọc Lead)."
  printf '%s\n' "3. [ ] Mẫu Template ZNS xác nhận đăng ký/nhắc lịch đạt chuẩn duyệt của Zalo."
  printf '%s\n' "4. [ ] Checklist kiểm tra điều kiện OA tích vàng, giấy phép ngành và kết nối Webhook về CRM."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
