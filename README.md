# TG-COMMERCE — Planning & Review Base
**v0.1.0 · 02/12/2026 · DRAFT / REVIEW ONLY**

Bộ hồ sơ xây dựng shop hàng số cho người Việt trên Telegram, lấy cảm hứng từ trải nghiệm ROBOTICVN SHOP (không sao chép thương hiệu, tài sản hoặc dữ liệu của shop đó). Chưa có app chạy được; không có credentials hay hàng thật. Mục tiêu: review nhiều vòng, chủ dự án chốt, rồi agent local implement từng lát dọc trên fork đã kiểm tra.

## Bắt đầu
1. Đọc `START_HERE.md`, `docs/PRD.md`, `docs/DECISIONS.md`.
2. Gửi nguyên folder/ZIP cho AI reviewer, dùng `prompts/REVIEW_AGENT.md`. Không yêu cầu reviewer code.
3. Ghi nhận finding trong `review/FINDINGS.md`, quyết định trong `docs/DECISIONS.md`, chạy review lại cho đến khi không còn blocker.
4. Trên Mac, sau khi đồng ý lấy upstream, chạy `bash scripts/fetch-upstreams.sh` để clone hai repo MIT vào `upstream/` và ghi commit. Không chạy code upstream trước khi audit. Tesulm chỉ tham khảo README, không tải RAR.
5. Hoàn thành `review/APPROVAL.md` và audit Phase 00. Chủ dự án phê duyệt trước khi giao `prompts/IMPLEMENT_AGENT.md`.

## Phạm vi
- Source nền: interlumpen/Telegram-shop; nghiệp vụ tiếng Việt: kentzu213; kho: thiết kế riêng dựa trên bài học nghiệp vụ, không sao chép Tesulm.
- Python/aiogram, FastAPI, PostgreSQL, Redis, worker; React/TypeScript/Ant Design duy nhất cho UI. Mac Mini M4 ARM64, không AI local, Docker Compose.
- Hàng số có quyền phân phối; thanh toán trong Telegram bằng XTR. Không lấy giá VND chia theo tỷ giá giả định; không tích hợp QR thay Stars trong bot.
- Một shop, một bot, một database; chưa microservices, chưa ví nội bộ, chưa multi-tenant.

## Hồ sơ
| Nhóm | Đường dẫn |
|---|---|
| Tổng quan | START_HERE.md, AGENTS.md, docs/PRD.md |
| Nghiên cứu | docs/RESEARCH.md, docs/SOURCES.md, docs/UPSTREAM.md |
| Kỹ thuật | docs/ARCHITECTURE.md, DATABASE.md, API_SPEC.md, BOT_UX.md, ADMIN_UI.md (trong docs/) |
| Nghiệp vụ | docs/specs/ — catalog, kho, pricing, order, payment, delivery, CSKH, marketing, supplier, finance |
| Rủi ro | docs/SECURITY.md, COMPLIANCE.md, DEPLOYMENT.md, TEST_PLAN.md |
| Kế hoạch | docs/TASKS.md, DECISIONS.md, docs/adr/, review/ |
| Contract mẫu | contracts/openapi.yaml, contracts/events.json, contracts/STATE_MACHINES.md, fixtures/ |
| Agent | prompts/, scripts/ |

Hồ sơ là baseline thiết kế, không phải cam kết production-ready. Xem `docs/UPSTREAM.md` về giới hạn xác minh. Mọi ví dụ giá/ID đều giả lập. Những điểm chưa chốt được ghi là PROPOSED/OPEN; không tự suy diễn là đã phê duyệt.
