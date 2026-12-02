# Nghiên cứu & gap analysis

## S01 — Source nền (README, chưa chạy)
README nêu Python/aiogram 3, async SQLAlchemy/PostgreSQL, Redis tùy chọn, SQLAdmin/Starlette, Alembic. Nền tảng có catalog, giỏ, số dư, stock từng item, phân quyền, coupon, subscription thông báo. Kiến trúc upstream là một event loop, không phải worker pool tách riêng. Có các biện pháp xử lý money/stock, rate limit và audit được mô tả. Các tuyên bố này cần xác minh tại SHA cụ thể.

Điểm quan trọng: tests upstream được mô tả sử dụng SQLite in-memory; không đủ chứng minh hành vi row lock PostgreSQL. Balance/top-up hiện hữu không phải direct per-order XTR. Cần giữ migration, test, middleware hữu ích, nhưng thay logic checkout, retention, delivery và admin bằng từng lát dọc.

| Upstream vùng | Hướng xử lý | Evidence cần có |
|---|---|---|
| bot/main.py | Giữ wiring, tách process dần | handler/middleware order, shutdown |
| bot/database/models/main.py | Map goods, item_values, bought_goods, users, payments, operations | actual FK, precision, constraints |
| SQLAdmin | Tạm giữ local-only trong audit, sau đó vô hiệu write và thay React | role checks, cache invalidation |
| Payment/topup | Tắt crypto/legacy wallet, thay direct XTR | payment paths, duplicate tests |
| Promo/cart | Tái sử dụng có kiểm tra | snapshot, eligibility, rounding |
| Retention | Không auto-delete financial data tùy tiện | job schedule, legal retention |
| Restock | Giữ UX, chuyển durable jobs | commit boundary, retries |
| Tests | Giữ regression, thêm PG | actual commands, reports |

## S02 — Nghiệp vụ Việt Nam
README mô tả menu, đặt số lượng, tạo QR, admin xác nhận tiền, tự giao, kho, Google Sheet sync, broadcast. Không kết luận đối soát ngân hàng hoàn toàn tự động. Dùng cách diễn đạt tiếng Việt, quản trị đơn, quy trình import, hỗ trợ. Không mang SQLite/Node runtime, mã xác nhận chuyển khoản thủ công hoặc QR vào thanh toán hàng số Telegram. Google Sheets nếu có chỉ là staging catalog, không tự cấp giá hoặc nhập kho bí mật.

## S03 — Tesulm
README mô tả lớp service và kho, nhập/giao hàng tự động, payment abstraction. Repo có RAR; không có bằng chứng license phù hợp hoặc audit nội dung archive. Chỉ tham khảo yêu cầu nghiệp vụ; toàn bộ cơ chế chống trùng/transaction trong spec là thiết kế độc lập, không khẳng định code Tesulm đã được xác minh. Không tải, giải nén, chạy hay copy archive.

## Ma trận quyết định
| Feature | Base | Học S02 | Thiết kế mới |
|---|---|---|---|
| Bot, locale | aiogram, middleware | tiếng Việt | accent search, template |
| Catalog | goods/categories | menu | variants, SKU, quyền phân phối |
| Inventory | item_values | nhập hàng | batch, HMAC, reservations, movement |
| Pricing | promo/cart | giá hiển thị | tiers, snapshot XTR, margin guard |
| Checkout | payment primitives | chọn số lượng | direct Stars, state machine |
| Delivery | purchase history | giao tự động | outbox, same allocation retry |
| Admin | role concept | thao tác shop | React/Ant Design + API |
| Marketing | broadcast/subscriptions | thông báo | opt-in, dedup, priorities |
| Finance | operations | doanh thu | currency separated ledger |
| Warranty/supplier | audit baseline | CSKH | policies, replacement, cost |

## Baseline audit chưa thực hiện
Pin SHA; inspect license/deps/lockfiles/CI; scan secrets; inventory routes/models; map migrations; inspect payment & stock critical path; run tests with dummy credentials and restricted network; establish PG integration tests. Audit report phải ghi command, SHA, exit status, output đã che secrets. Mạng container không resolve github.com, vì vậy hồ sơ không chứa bản clone; script fetch riêng cho máy local.
