# PRD — shop hàng số Việt Nam

## Mục tiêu và phạm vi
Khách tự tìm sản phẩm, thấy giá/tồn/bảo hành, mua theo số lượng, nhận hàng tự động, tra đơn và hỗ trợ. Owner quản trị bằng web Ant Design, giảm xử lý tay, không mất tiền/hàng khi có lỗi. Single seller, single bot. Tiếng Việt mặc định, hỗ trợ i18n. SKU thuộc quyền phân phối; không cung cấp tài khoản bị đánh cắp, license trái phép hoặc phương thức lách chính sách.

## Personas
Khách lẻ: mua nhanh, hiểu giá và hướng dẫn. Đại lý: mua nhiều, tier minh bạch. Owner: kiểm soát toàn bộ, lợi nhuận, phân quyền. Kho: import và kiểm tra tồn, không xem giao dịch nhạy cảm. CSKH: tra đơn, warranty, không đọc kho. Kế toán: ledger, refund theo phê duyệt.

## Requirements
| ID | Yêu cầu | Priority | Acceptance |
|---|---|---|---|
| R01 | Bot tiếng Việt, catalog, search có/không dấu | P0 | T01 |
| R02 | SKU, variant, mô tả, điều khoản, quyền bán | P0 | T02 |
| R03 | Giá sỉ XTR theo ngưỡng, snapshot | P0 | T03 |
| R04 | Import preview/commit, dedup toàn lịch sử, lô | P0 | T04,T05 |
| R05 | Giữ kho atomic, không bán trùng | P0 | T06,T07 |
| R06 | Direct Stars, precheckout, successful payment | P0 | T08–T11 |
| R07 | Outbox, delivery, retry, tra đơn | P0 | T12–T15 |
| R08 | Web Admin Ant Design + RBAC | P0 | T16,T17 |
| R09 | Restock opt-in, channel, broadcast throttling | P0 | T18,T19 |
| R10 | Support/paysupport, refund tối thiểu | P0 | T20,T21 |
| R11 | Warranty, thay hàng | P1 | T22 |
| R12 | Suppliers, giá vốn, finance | P1 | T23,T24 |
| R13 | Security/backup/observability | P0 | T25–T29 |
| R14 | ARM64 local/AMD64 deploy, CI | P0 | T30 |
| R15 | Promotions/VIP/referral | P1 | T31 |
| R16 | Mini App/partner API/supplier automation | P2 | ADR riêng |

P0 refund/support và điều khoản bắt buộc trước live; P1 là workflow nâng cao, không trì hoãn quyền lợi khách đã mua. Scope launch đề xuất unique key + static/file hợp pháp; chỉ bật loại đã test. VND hiển thị giá vốn hoặc tham khảo được ghi nhãn; giá thanh toán trong Telegram là XTR. Không có tỷ giá cố định tự suy diễn.

## NFR mục tiêu đề xuất (chưa benchmark)
- Precheckout p95 nội bộ <2s, hard Telegram deadline 10s; reject có lý do khi không đủ kho/DB lỗi.
- 100 concurrent checkout thử nghiệm không oversell; p95 API đọc <500ms tại tải 20 req/s trên staging, đo lại với cấu hình thật.
- 95% đơn đã thanh toán giao trong 60s ở healthy state; lỗi chuyển hàng đợi/review, không mất allocation.
- RPO ≤24h ban đầu chỉ khi owner chấp nhận; mục tiêu production tài chính ≤15 phút bằng WAL/PITR; RTO ≤4h. Không live nếu chưa diễn tập restore và đối soát sau restore.
- Accessibility: keyboard, focus, labels, contrast; responsive desktop ưu tiên, hỗ trợ mobile quản trị cơ bản.

## Không làm v1
Không microservices, multi-tenant, AI local, crypto, ví nạp, scrape/userbot, bán bằng external link để né Stars, tự động hoàn tiền một phần không được provider hỗ trợ, tích hợp thật khi chưa có giấy phép/điều khoản.
