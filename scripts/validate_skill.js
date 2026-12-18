#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
