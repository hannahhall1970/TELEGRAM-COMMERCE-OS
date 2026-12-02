# Hướng dẫn review và bàn giao

## Các cổng kiểm soát
| Gate | Điều kiện | Ai phê duyệt |
|---|---|---|
| R0 | Đọc yêu cầu, soát nhất quán specs/contract | Reviewer |
| R1 | Không còn P0, xác định policy XTR và quyền bán | Owner |
| R2 | Audit upstream tại SHA cụ thể, khóa license/deps, baseline test | Agent + owner |
| R3 | Chốt ADR, API, DB, test matrix và scope release | Owner |
| R4 | Implement theo task, có evidence test | Agent + reviewer |
| R5 | Staging, restore backup, security, compliance, owner go-live | Owner |

R0–R3 chưa hoàn thành. Trước R1 chỉ sửa tài liệu, trước R3 không phát triển feature. Có thể thực hiện audit kỹ thuật cô lập ở R2 sau đồng ý chủ dự án. Không chạy script upstream bằng token thật; không deploy production.

## Các câu hỏi chủ shop cần chốt
- Tên shop, username bot, hình thức kinh doanh và loại hàng được quyền bán.
- Giá XTR thực tế từng SKU, chính sách bảo hành/hoàn tiền và nguồn giá vốn VND.
- Phạm vi launch: chỉ mã riêng + file hay có giao thủ công? Đề xuất mã riêng trước.
- Ai làm owner, nhân viên kho/CSKH/kế toán? Nhà cung cấp nào đã ký quyền phân phối?
- Mức tải dự kiến, ngân sách VPS, RPO/RTO, retention hợp pháp.
- Có cần website bán hàng độc lập về sau? Không dùng website để né quy định thanh toán trong Telegram.

## Thứ tự đọc cho reviewer
PRD → RESEARCH/UPSTREAM → ARCHITECTURE/DATABASE → các spec → API/contracts → SECURITY/COMPLIANCE → TEST_PLAN/TASKS → DECISIONS. Đối chiếu mọi ID requirement, task, test. Review finding phải nêu file/mục, rủi ro, đề xuất và acceptance test. Không báo pass nếu chỉ đọc README.
