# Decision register
Trạng thái: PROPOSED (chờ owner xác nhận), CONSTRAINT (yêu cầu đã nêu/chính sách), OPEN (cần chọn). Không phải phê duyệt triển khai.
| ID | Quyết định | Trạng thái |
|---|---|---|
| D01 | interlumpen làm nền, kentzu reference | CONSTRAINT |
| D02 | Tesulm README only, không archive | PROPOSED |
| D03 | Modular monolith, tách bot/API/worker | PROPOSED |
| D04 | PostgreSQL authority, Redis cache/FSM | PROPOSED |
| D05 | Ant Design UI duy nhất, React TS | CONSTRAINT |
| D06 | XTR trong Telegram, không ví/QR/crypto | CONSTRAINT |
| D07 | Direct per-order, single currency order | PROPOSED |
| D08 | HMAC dedup + AEAD encryption | PROPOSED |
| D09 | Durable outbox + at-least-once | PROPOSED |
| D10 | ARM64 local, no LLM local | CONSTRAINT |
| D11 | Tên shop, legal entity, catalog rights | OPEN |
| D12 | XTR price, tax/fees, settlement accounting | OPEN |
| D13 | Retention, RPO/RTO, hosting | OPEN |
| D14 | OIDC hay local admin auth + MFA | OPEN (đề xuất OIDC nếu sẵn có) |
| D15 | Reservation/approval grace 10 phút/5 phút | PROPOSED; reconcile test |
| D16 | Whole-order tier, promotion không stack mặc định | PROPOSED |
| D17 | Phạm vi file/static/manual lúc launch | OPEN |
| D18 | Website độc lập, provider VN | OPEN/P2; policy review |
| D19 | Fresh install hay migration dữ liệu | OPEN |
| D20 | Repo SHA/deps/license dự án | OPEN |

Owner ký trong review/APPROVAL.md. Mỗi thay đổi ghi ngày, lý do, impact, affected specs/tests.
