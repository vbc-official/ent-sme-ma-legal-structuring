#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="024"
SKILL_SLUG="ent-sme-ma-legal-structuring"
REPO_URL="https://github.com/vbc-official/ent-sme-ma-legal-structuring.git"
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
  printf '  - %s: %s\n' "Mục tiêu giao dịch" "Mua đứt 100%, mua cổ phần chi phối (> 51% hoặc >= 65%), sáp nhập pháp nhân hay chỉ mua tài sản/thương hiệu/khách hàng."
  printf '  - %s: %s\n' "Thông tin Bên mua và Công ty mục tiêu" "Loại hình doanh nghiệp, ngành nghề kinh doanh, có yếu tố nhà đầu tư nước ngoài tham gia mua hay không."
  printf '  - %s: %s\n' "Giá trị giao dịch & Tài sản chính" "Giá trị thương vụ dự kiến, doanh thu/tổng tài sản của hai bên (để kiểm tra ngưỡng tập trung kinh tế) và tài sản cốt lõi."
  printf '  - %s: %s\n' "Rủi ro đã nhận diện sơ bộ" "Tình trạng nợ thuế, tranh chấp lao động, giấy phép con hoặc hợp đồng thuê mặt bằng của công ty mục tiêu."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Báo cáo đề xuất cấu trúc giao dịch M&A tối ưu (Share Deal vs Asset Deal vs Merger)."
  printf '%s\n' "2. [ ] Danh mục yêu cầu tài liệu thẩm định pháp lý (Legal DD Checklist) cho SME."
  printf '%s\n' "3. [ ] Khung Bản điều khoản chính (Term Sheet) và danh mục Điều kiện tiên quyết (CP) mẫu."
  printf '%s\n' "4. [ ] Checklist thủ tục hành chính (M&A Approval, thông báo tập trung kinh tế, thuế chuyển nhượng, ĐKKD)."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Lựa chọn cấu trúc giao dịch (Share Deal, Asset Deal hay Merger)"
  printf '   - %s\n' "Đánh giá ưu nhược điểm: Mua vốn (giữ nguyên pháp nhân, giấy phép con, hợp đồng nhưng kế thừa rủi ro nợ ẩn) so với Mua tài sản (chỉ nhận tài sản sạch, tránh nợ ẩn nhưng phải chuyển giao hợp đồng và xin lại giấy phép)."
  printf '   - %s\n' "Nếu có nhà đầu tư nước ngoài mua vốn: kiểm tra xem có thuộc diện bắt buộc xin Văn bản chấp thuận góp vốn, mua cổ phần/phần vốn góp (M&A Approval) tại Sở Tài chính hay không."
  printf '%s\n' "2. Ký Thỏa thuận bảo mật (NDA) và Bản điều khoản chính (Term Sheet)"
  printf '   - %s\n' "Ký NDA trước khi trao đổi dữ liệu nội bộ; ký Term Sheet / MOU xác định khung giá trị, cơ chế thanh toán (Earn-out, Escrow) và thời hạn độc quyền đàm phán."
  printf '   - %s\n' "Xác định rõ các điều khoản ràng buộc pháp lý (bảo mật, độc quyền, luật áp dụng) và không ràng buộc."
  printf '%s\n' "3. Thực hiện Thẩm định pháp lý (Legal Due Diligence)"
  printf '   - %s\n' "Rà soát hồ sơ pháp lý doanh nghiệp (ĐKKD, chứng từ góp đủ vốn, điều lệ, biên bản họp), lao động, sở hữu trí tuệ, giấy phép con và các hợp đồng trọng yếu (kiểm tra điều khoản Change of Control)."
  printf '   - %s\n' "Phân loại rủi ro thành nhóm Nghiêm trọng (Deal-breaker), Trung bình (đưa vào Điều kiện tiên quyết - CP) và Nhẹ (cam đoan bảo đảm - R&W)."
  printf '%s\n' "4. Kiểm tra ngưỡng thông báo tập trung kinh tế và soạn Hợp đồng M&A"
  printf '   - %s\n' "Kiểm tra tổng tài sản, tổng doanh thu và giá trị giao dịch so với ngưỡng phải thông báo tập trung kinh tế tại Ủy ban Cạnh tranh Quốc gia."
  printf '   - %s\n' "Soạn Hợp đồng mua bán vốn góp/cổ phần (SPA) hoặc Hợp đồng sáp nhập với đầy đủ cơ chế Điều kiện tiên quyết (CP), Cam đoan bảo đảm (R&W) và Bồi thường (Indemnity)."
  printf '%s\n' "5. Hoàn tất điều kiện tiên quyết, thanh toán và thủ tục sau đóng giao dịch"
  printf '   - %s\n' "Hoàn tất thanh toán qua tài khoản ngân hàng (hoặc tài khoản phong tỏa Escrow), kê khai thuế chuyển nhượng vốn."
  printf '   - %s\n' "Thực hiện thủ tục thay đổi ĐKKD, cập nhật UBO, chuyển giao con dấu/ngân hàng và hoàn tất nghĩa vụ sau Closing."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Nguyên tắc phân bổ rủi ro: Rủi ro đã biết trước khi đóng giao dịch xử lý bằng Điều kiện tiên quyết (CP) hoặc giảm giá mua; rủi ro chưa biết/tiềm ẩn xử lý bằng Cam đoan & Bảo đảm (R&W) và giữ lại một phần tiền (Escrow/Holdback)."
  printf '  * %s\n' "Trường hợp phải xin M&A Approval (Điều 26 Luật Đầu tư 2020): Nhà đầu tư nước ngoài mua vốn làm tăng tỷ lệ sở hữu nước ngoài tại công ty có ngành nghề tiếp cận thị trường có điều kiện, hoặc đưa tỷ lệ sở hữu nước ngoài vượt mốc 50%, hoặc công ty mục tiêu có Giấy chứng nhận QSDĐ tại đảo/xã biên giới/ven biển."
  printf '  * %s\n' "Thẩm quyền thông qua Sáp nhập/Bán tài sản lớn: Thường yêu cầu >= 75% (TNHH 2TV) hoặc >= 65% (CTCP) số phiếu biểu quyết tán thành."
    ;;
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
