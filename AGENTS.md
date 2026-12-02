# Quy tắc dành cho AI Agent

- Đây là hồ sơ kế hoạch; trạng thái REVIEW_ONLY. Không implement hoặc tự chuyển sang APPROVED nếu owner chưa phê duyệt.
- Sau phê duyệt, fork đúng upstream SHA; giữ LICENSE, notices, lịch sử Git. Không copy RAR Tesulm. Không ghép hai runtime Node/Python vào backend.
- Không giao lại nhiệm vụ nghiên cứu Internet cho agent local. Dùng nguồn đã ghi trong docs/SOURCES.md, báo blocker nếu cần thêm xác minh. Fetch dependency/upstream chỉ khi owner cho phép và môi trường có mạng.
- Ant Design là thư viện UI duy nhất; React + TypeScript; không Shadcn/MUI/Tailwind UI. Native ARM64, không LLM local, không Kubernetes.
- PostgreSQL là source of truth. Không thay bằng SQLite cho test concurrency. Redis không quyết định số dư, tồn kho, thanh toán.
- Hàng số trong Telegram chỉ XTR. Không fallback VietQR/crypto, không giao hàng trước successful_payment. Chỉ hàng được phép phân phối.
- Không commit secret, payload mã hàng, dữ liệu khách thật; không ghi plaintext vào log/export. Chỉ fixtures giả.
- Mọi write nghiệp vụ qua service chung, có transaction, permission, idempotency khi cần. Không gọi Telegram/network trong DB transaction.
- Không xóa ledger, không trả hàng đã tiết lộ vào kho, không sửa số dư thủ công để che lỗi.
- Không mở endpoint admin công khai không auth; kiểm tra object-level authorization server side.
- Mỗi task có plan ngắn, diff giới hạn, migration, tests, cập nhật docs, evidence thực tế. Không đánh dấu test pass nếu chưa chạy.
- Dừng tại blocker về license, policy, tiền, mất dữ liệu, security; không tự thay đổi scope. Ghi ADR khi đổi quyết định.
- Chỉ dùng staging/test bot, không thao tác production hay gửi broadcast thật nếu chưa được owner duyệt riêng.

## Definition of done
Requirement IDs và test IDs có trace; lint/typecheck/unit/integration pass; migration kiểm thử fresh và upgrade; concurrency test thật; không secret; tài liệu cập nhật; rollback/runbook; reviewer có thể tái lập. Report PASS/FAIL/NOT RUN rõ ràng.
