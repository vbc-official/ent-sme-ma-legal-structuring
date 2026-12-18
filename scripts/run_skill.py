#!/usr/bin/env python3
"""Python runner and input validator for ent-sme-ma-legal-structuring."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "024",
  "slug": "ent-sme-ma-legal-structuring",
  "title": "Cấu trúc pháp lý mua bán sáp nhập (M&A) cho SME",
  "description": "Hướng dẫn thiết kế cấu trúc giao dịch M&A phù hợp cho doanh nghiệp vừa và nhỏ (mua cổ phần/vốn góp hay mua tài sản, sáp nhập hay hợp nhất), thực hiện thẩm định pháp lý (Legal DD) và kiểm soát điều kiện hoàn tất giao dịch.",
  "category": "Pháp lý Doanh nghiệp & Đăng ký Kinh doanh",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Mục tiêu giao dịch",
      "detail": "Mua đứt 100%, mua cổ phần chi phối (> 51% hoặc >= 65%), sáp nhập pháp nhân hay chỉ mua tài sản/thương hiệu/khách hàng."
    },
    {
      "field": "Thông tin Bên mua và Công ty mục tiêu",
      "detail": "Loại hình doanh nghiệp, ngành nghề kinh doanh, có yếu tố nhà đầu tư nước ngoài tham gia mua hay không."
    },
    {
      "field": "Giá trị giao dịch & Tài sản chính",
      "detail": "Giá trị thương vụ dự kiến, doanh thu/tổng tài sản của hai bên (để kiểm tra ngưỡng tập trung kinh tế) và tài sản cốt lõi."
    },
    {
      "field": "Rủi ro đã nhận diện sơ bộ",
      "detail": "Tình trạng nợ thuế, tranh chấp lao động, giấy phép con hoặc hợp đồng thuê mặt bằng của công ty mục tiêu."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Lựa chọn cấu trúc giao dịch (Share Deal, Asset Deal hay Merger)",
      "actions": [
        "Đánh giá ưu nhược điểm: Mua vốn (giữ nguyên pháp nhân, giấy phép con, hợp đồng nhưng kế thừa rủi ro nợ ẩn) so với Mua tài sản (chỉ nhận tài sản sạch, tránh nợ ẩn nhưng phải chuyển giao hợp đồng và xin lại giấy phép).",
        "Nếu có nhà đầu tư nước ngoài mua vốn: kiểm tra xem có thuộc diện bắt buộc xin Văn bản chấp thuận góp vốn, mua cổ phần/phần vốn góp (M&A Approval) tại Sở Tài chính hay không."
      ]
    },
    {
      "stepTitle": "Ký Thỏa thuận bảo mật (NDA) và Bản điều khoản chính (Term Sheet)",
      "actions": [
        "Ký NDA trước khi trao đổi dữ liệu nội bộ; ký Term Sheet / MOU xác định khung giá trị, cơ chế thanh toán (Earn-out, Escrow) và thời hạn độc quyền đàm phán.",
        "Xác định rõ các điều khoản ràng buộc pháp lý (bảo mật, độc quyền, luật áp dụng) và không ràng buộc."
      ]
    },
    {
      "stepTitle": "Thực hiện Thẩm định pháp lý (Legal Due Diligence)",
      "actions": [
        "Rà soát hồ sơ pháp lý doanh nghiệp (ĐKKD, chứng từ góp đủ vốn, điều lệ, biên bản họp), lao động, sở hữu trí tuệ, giấy phép con và các hợp đồng trọng yếu (kiểm tra điều khoản Change of Control).",
        "Phân loại rủi ro thành nhóm Nghiêm trọng (Deal-breaker), Trung bình (đưa vào Điều kiện tiên quyết - CP) và Nhẹ (cam đoan bảo đảm - R&W)."
      ]
    },
    {
      "stepTitle": "Kiểm tra ngưỡng thông báo tập trung kinh tế và soạn Hợp đồng M&A",
      "actions": [
        "Kiểm tra tổng tài sản, tổng doanh thu và giá trị giao dịch so với ngưỡng phải thông báo tập trung kinh tế tại Ủy ban Cạnh tranh Quốc gia.",
        "Soạn Hợp đồng mua bán vốn góp/cổ phần (SPA) hoặc Hợp đồng sáp nhập với đầy đủ cơ chế Điều kiện tiên quyết (CP), Cam đoan bảo đảm (R&W) và Bồi thường (Indemnity)."
      ]
    },
    {
      "stepTitle": "Hoàn tất điều kiện tiên quyết, thanh toán và thủ tục sau đóng giao dịch",
      "actions": [
        "Hoàn tất thanh toán qua tài khoản ngân hàng (hoặc tài khoản phong tỏa Escrow), kê khai thuế chuyển nhượng vốn.",
        "Thực hiện thủ tục thay đổi ĐKKD, cập nhật UBO, chuyển giao con dấu/ngân hàng và hoàn tất nghĩa vụ sau Closing."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc phân bổ rủi ro: Rủi ro đã biết trước khi đóng giao dịch xử lý bằng Điều kiện tiên quyết (CP) hoặc giảm giá mua; rủi ro chưa biết/tiềm ẩn xử lý bằng Cam đoan & Bảo đảm (R&W) và giữ lại một phần tiền (Escrow/Holdback).",
    "Trường hợp phải xin M&A Approval (Điều 26 Luật Đầu tư 2020): Nhà đầu tư nước ngoài mua vốn làm tăng tỷ lệ sở hữu nước ngoài tại công ty có ngành nghề tiếp cận thị trường có điều kiện, hoặc đưa tỷ lệ sở hữu nước ngoài vượt mốc 50%, hoặc công ty mục tiêu có Giấy chứng nhận QSDĐ tại đảo/xã biên giới/ven biển.",
    "Thẩm quyền thông qua Sáp nhập/Bán tài sản lớn: Thường yêu cầu >= 75% (TNHH 2TV) hoặc >= 65% (CTCP) số phiếu biểu quyết tán thành."
  ],
  "pitfalls": [
    "Mua đứt cổ phần công ty mục tiêu mà không thẩm định kỹ nợ thuế và các hợp đồng có điều khoản tự động chấm dứt khi đổi chủ sở hữu (Change of Control).",
    "Nhà đầu tư nước ngoài mua lại vốn công ty Việt Nam nhưng quên bước xin M&A Approval trước khi nộp hồ sơ thay đổi ĐKKD.",
    "Thanh toán 100% giá trị thương vụ ngay khi ký hợp đồng mà không giữ lại phần bảo đảm (Escrow) cho các nghĩa vụ thuế chưa quyết toán của bên bán."
  ],
  "checklist": [
    "Báo cáo đề xuất cấu trúc giao dịch M&A tối ưu (Share Deal vs Asset Deal vs Merger).",
    "Danh mục yêu cầu tài liệu thẩm định pháp lý (Legal DD Checklist) cho SME.",
    "Khung Bản điều khoản chính (Term Sheet) và danh mục Điều kiện tiên quyết (CP) mẫu.",
    "Checklist thủ tục hành chính (M&A Approval, thông báo tập trung kinh tế, thuế chuyển nhượng, ĐKKD)."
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
