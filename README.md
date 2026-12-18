# Cấu trúc pháp lý mua bán sáp nhập (M&A) cho SME

> **Nhóm chuyên môn:** Pháp lý Doanh nghiệp & Đăng ký Kinh doanh | **Kho độc lập:** `vbc-official/ent-sme-ma-legal-structuring` | **Giấy phép:** MIT

Hướng dẫn thiết kế cấu trúc giao dịch M&A phù hợp cho doanh nghiệp vừa và nhỏ (mua cổ phần/vốn góp hay mua tài sản, sáp nhập hay hợp nhất), thực hiện thẩm định pháp lý (Legal DD) và kiểm soát điều kiện hoàn tất giao dịch.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Cấu trúc pháp lý mua bán sáp nhập (M&A) cho SME** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Doanh nghiệp SME muốn mua lại một công ty khác (hoặc bán lại một phần/toàn bộ công ty) để mở rộng thị phần hoặc thoái vốn.
- Cần so sánh lợi ích, rủi ro thuế và trách nhiệm nợ tiềm ẩn giữa cấu trúc Mua vốn (Share Deal) và Mua tài sản (Asset Deal).
- Cần danh mục kiểm tra thẩm định pháp lý (Legal Due Diligence) và lộ trình ký kết từ Biên bản ghi nhớ (MOU/Term Sheet) đến đóng giao dịch (Closing).

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `ent-sme-ma-legal-structuring` để thực hiện: Cấu trúc pháp lý mua bán sáp nhập (M&A) cho SME."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Cấu trúc pháp lý mua bán sáp nhập (M&A) cho SME."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Cấu trúc pháp lý mua bán sáp nhập (M&A) cho SME."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Doanh nghiệp số 59/2020/QH14 (Điều 200, 201 về Hợp nhất, Sáp nhập doanh nghiệp; các quy định chuyển nhượng vốn/cổ phần).
- Luật Cạnh tranh số 23/2018/QH14 và Nghị định 35/2020/NĐ-CP (ngưỡng thông báo tập trung kinh tế).
- Luật Đầu tư số 61/2020/QH14 (thủ tục đăng ký góp vốn, mua cổ phần, mua phần vốn góp đối với nhà đầu tư nước ngoài - M&A Approval).

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Mục tiêu giao dịch** | Mua đứt 100%, mua cổ phần chi phối (> 51% hoặc >= 65%), sáp nhập pháp nhân hay chỉ mua tài sản/thương hiệu/khách hàng. |
| **Thông tin Bên mua và Công ty mục tiêu** | Loại hình doanh nghiệp, ngành nghề kinh doanh, có yếu tố nhà đầu tư nước ngoài tham gia mua hay không. |
| **Giá trị giao dịch & Tài sản chính** | Giá trị thương vụ dự kiến, doanh thu/tổng tài sản của hai bên (để kiểm tra ngưỡng tập trung kinh tế) và tài sản cốt lõi. |
| **Rủi ro đã nhận diện sơ bộ** | Tình trạng nợ thuế, tranh chấp lao động, giấy phép con hoặc hợp đồng thuê mặt bằng của công ty mục tiêu. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Mục tiêu giao dịch": "<Mua đứt 100%, mua cổ phần chi phối (> 51% hoặc >>",
  "Thông tin Bên mua và Công ty mục tiêu": "<Loại hình doanh nghiệp, ngành nghề kinh doanh, c>",
  "Giá trị giao dịch & Tài sản chính": "<Giá trị thương vụ dự kiến, doanh thu/tổng tài sả>",
  "Rủi ro đã nhận diện sơ bộ": "<Tình trạng nợ thuế, tranh chấp lao động, giấy ph>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Lựa chọn cấu trúc giao dịch (Share Deal, Asset Deal hay Merger)
  - Đánh giá ưu nhược điểm: Mua vốn (giữ nguyên pháp nhân, giấy phép con, hợp đồng nhưng kế thừa rủi ro nợ ẩn) so với Mua tài sản (chỉ nhận tài sản sạch, tránh nợ ẩn nhưng phải chuyển giao hợp đồng và xin lại giấy phép).
  - Nếu có nhà đầu tư nước ngoài mua vốn: kiểm tra xem có thuộc diện bắt buộc xin Văn bản chấp thuận góp vốn, mua cổ phần/phần vốn góp (M&A Approval) tại Sở Tài chính hay không.

### Bước 2: Ký Thỏa thuận bảo mật (NDA) và Bản điều khoản chính (Term Sheet)
  - Ký NDA trước khi trao đổi dữ liệu nội bộ; ký Term Sheet / MOU xác định khung giá trị, cơ chế thanh toán (Earn-out, Escrow) và thời hạn độc quyền đàm phán.
  - Xác định rõ các điều khoản ràng buộc pháp lý (bảo mật, độc quyền, luật áp dụng) và không ràng buộc.

### Bước 3: Thực hiện Thẩm định pháp lý (Legal Due Diligence)
  - Rà soát hồ sơ pháp lý doanh nghiệp (ĐKKD, chứng từ góp đủ vốn, điều lệ, biên bản họp), lao động, sở hữu trí tuệ, giấy phép con và các hợp đồng trọng yếu (kiểm tra điều khoản Change of Control).
  - Phân loại rủi ro thành nhóm Nghiêm trọng (Deal-breaker), Trung bình (đưa vào Điều kiện tiên quyết - CP) và Nhẹ (cam đoan bảo đảm - R&W).

### Bước 4: Kiểm tra ngưỡng thông báo tập trung kinh tế và soạn Hợp đồng M&A
  - Kiểm tra tổng tài sản, tổng doanh thu và giá trị giao dịch so với ngưỡng phải thông báo tập trung kinh tế tại Ủy ban Cạnh tranh Quốc gia.
  - Soạn Hợp đồng mua bán vốn góp/cổ phần (SPA) hoặc Hợp đồng sáp nhập với đầy đủ cơ chế Điều kiện tiên quyết (CP), Cam đoan bảo đảm (R&W) và Bồi thường (Indemnity).

### Bước 5: Hoàn tất điều kiện tiên quyết, thanh toán và thủ tục sau đóng giao dịch
  - Hoàn tất thanh toán qua tài khoản ngân hàng (hoặc tài khoản phong tỏa Escrow), kê khai thuế chuyển nhượng vốn.
  - Thực hiện thủ tục thay đổi ĐKKD, cập nhật UBO, chuyển giao con dấu/ngân hàng và hoàn tất nghĩa vụ sau Closing.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nguyên tắc phân bổ rủi ro: Rủi ro đã biết trước khi đóng giao dịch xử lý bằng Điều kiện tiên quyết (CP) hoặc giảm giá mua; rủi ro chưa biết/tiềm ẩn xử lý bằng Cam đoan & Bảo đảm (R&W) và giữ lại một phần tiền (Escrow/Holdback).
- Trường hợp phải xin M&A Approval (Điều 26 Luật Đầu tư 2020): Nhà đầu tư nước ngoài mua vốn làm tăng tỷ lệ sở hữu nước ngoài tại công ty có ngành nghề tiếp cận thị trường có điều kiện, hoặc đưa tỷ lệ sở hữu nước ngoài vượt mốc 50%, hoặc công ty mục tiêu có Giấy chứng nhận QSDĐ tại đảo/xã biên giới/ven biển.
- Thẩm quyền thông qua Sáp nhập/Bán tài sản lớn: Thường yêu cầu >= 75% (TNHH 2TV) hoặc >= 65% (CTCP) số phiếu biểu quyết tán thành.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Mua đứt cổ phần công ty mục tiêu mà không thẩm định kỹ nợ thuế và các hợp đồng có điều khoản tự động chấm dứt khi đổi chủ sở hữu (Change of Control).
- [!] Nhà đầu tư nước ngoài mua lại vốn công ty Việt Nam nhưng quên bước xin M&A Approval trước khi nộp hồ sơ thay đổi ĐKKD.
- [!] Thanh toán 100% giá trị thương vụ ngay khi ký hợp đồng mà không giữ lại phần bảo đảm (Escrow) cho các nghĩa vụ thuế chưa quyết toán của bên bán.

### Checklist đầu ra bắt buộc
- [ ] Báo cáo đề xuất cấu trúc giao dịch M&A tối ưu (Share Deal vs Asset Deal vs Merger).
- [ ] Danh mục yêu cầu tài liệu thẩm định pháp lý (Legal DD Checklist) cho SME.
- [ ] Khung Bản điều khoản chính (Term Sheet) và danh mục Điều kiện tiên quyết (CP) mẫu.
- [ ] Checklist thủ tục hành chính (M&A Approval, thông báo tập trung kinh tế, thuế chuyển nhượng, ĐKKD).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/ent-sme-ma-legal-structuring.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\ent-sme-ma-legal-structuring` (Windows) hoặc `~/.gemini/config/plugins/ent-sme-ma-legal-structuring` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/ent-sme-ma-legal-structuring/` vào `.agents/skills/ent-sme-ma-legal-structuring` hoặc `.claude/skills/ent-sme-ma-legal-structuring`.

### Cấu trúc tệp trong Repository
```text
ent-sme-ma-legal-structuring/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/ent-sme-ma-legal-structuring/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
