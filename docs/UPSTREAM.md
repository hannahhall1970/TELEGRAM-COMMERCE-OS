# Upstream & license
- S01 https://github.com/interlumpen/Telegram-shop.git — MIT theo trang GitHub; clone làm base sau audit.
- S02 https://github.com/kentzu213/telegram-shop-bot.git — MIT theo trang GitHub; reference riêng, không merge histories.
- S03 https://github.com/Tesulm/Telegram-Bot-Shop — license chưa xác nhận; README reference only.

SHA của S01/S02: UNPINNED, chưa clone trong môi trường này (DNS GitHub không truy cập được). `scripts/fetch-upstreams.sh` chỉ clone và ghi HEAD + origin + UTC timestamp vào `upstream/LOCK.tsv`; không cài dependency/chạy code. Sau khi audit reviewer chốt SHA bằng Git và giữ immutable lock. Khi re-fetch, không tự update folder hiện có. Giữ original license/copyright trong source và notice của phần copy. Không tuyên bố bản hồ sơ này có license MIT của upstream; chưa chốt license cho dự án mới.

## Mapping nâng cấp
- Fresh install: triển khai schema mới bằng migrations sau khi xác nhận compatibility.
- Nếu có data upstream: backup, staged additive schema, map user/roles, goods→products/variants, item_values→inventory, bought_goods→legacy purchase records, payments/operations→legacy ledger. Không giả tạo order/charge ID từ dữ liệu thiếu. Xác minh số lượng, checksum, currency và lịch sử; manual exception report. Balance cũ cần owner/legal quyết định, không chuyển sang Stars tự động.
- Không sửa migration đã chạy; rollback bằng restore có kiểm thử hoặc forward fix. Không xóa data cũ trước khi nghiệm thu.

## Audit worksheet
| Hạng mục | Kết quả | Evidence |
|---|---|---|
| SHA/license | NOT RUN | |
| Dependency & secret scan | NOT RUN | |
| Baseline tests | NOT RUN | |
| PG row lock tests | NOT RUN | |
| Migration fresh/upgrade | NOT RUN | |
| Payment path | NOT RUN | |
| Admin auth/RBAC | NOT RUN | |
| ARM64 build | NOT RUN | |
