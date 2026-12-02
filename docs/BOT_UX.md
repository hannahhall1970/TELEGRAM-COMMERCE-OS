# Bot UX — Vietnamese first
Default locale vi, fallback en. All text keys in locales; format UTC→Asia/Ho_Chi_Minh, DD/MM/YYYY HH:mm; VND thousands separator dot, XTR integer with ⭐. Search Unicode NFC, casefold and diacritics mapping đ→d for display search only (never normalize secrets this way).

| Command | Result |
|---|---|
| /start, /menu | Welcome, catalog, search, orders, support, preferences |
| /catalog | Categories → variant list, stable pagination |
| /search | FSM input; back/cancel; escape wildcards |
| /hot, /new | Popular and recent restock; no fake stats |
| /cart | Draft quantities, reprice at checkout |
| /orders, /profile | Own purchases and preferences |
| /warranty, /refund | Own order selection, ticket status |
| /support, /paysupport | Contact and payment dispute workflow |
| /language | vi/en |
| /terms, /privacy | Published version and link/text |
| /notifications | Opt in/out, categories and product subscriptions |

## Purchase journey
Start → category/search → product card (name, SKU, description, stock snapshot, price XTR, tiers, warranty, max qty) → quantity 1/5/10/custom → revalidate quote → show exact XTR and terms → confirm → create reservation/invoice → precheckout → successful payment → receipt/order code → same allocated item(s) + instruction → /orders. If out of stock show subscribe button; no autocharge. If price changes, re-quote explicitly. Draft and confirm callbacks contain short opaque server-side IDs, bound to user and expiry; Telegram callback_data <=64 bytes. Answer callback quickly; edit message when safe. Deep link start payload opaque SKU alias, no secret; channel button deep-links to bot and always requotes.

## Example copy (fictional)
🔥 PHẦN MỀM CÓ HÀNG MỚI
🎁 License DEMO 12 tháng
💰 Giá: 100 ⭐
🎉 Từ 10: 95 ⭐ · Từ 20: 90 ⭐
📦 Tồn kho lúc thông báo: 162 · Vừa nhập: 100
🛡 Bảo hành: xem điều khoản
👇 Mua ngay / Theo dõi sản phẩm

Order confirmation: Mã DH-DEMO01 — 20 × 90 ⭐ = 1.800 ⭐. Đọc điều khoản / Xác nhận / Hủy. Do not show VND as a payable amount for Telegram sale. Payment pending: explain expiry and no duplicate charge. Paid delivery delayed: “Đã nhận thanh toán. Đơn đang được xử lý, không cần thanh toán lại.” Failure: support ticket with order code, no raw error. Delivery in private chat only, user warned not to share key. /orders reveals own allocated data on authenticated request only; Telegram messages are not end-to-end encrypted by default; avoid passwords/third-party account credentials.

## Admin commands
Prefer web admin. Minimal /admin status and owner notification; legacy stock edits disabled once API live. All admin actions verify role on server; no reliance on username. Broadcast never by default to every user; use consent or requested stock alerts.
