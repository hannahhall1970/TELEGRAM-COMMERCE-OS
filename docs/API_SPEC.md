# API contract — target design
`contracts/openapi.yaml` is an initial representative contract (not exhaustive or executable implementation). JSON, `/api/v1`; admin same-origin session cookie Secure/HttpOnly/SameSite + CSRF for unsafe methods, auth choice pending D14. Object access checks in service; public webhook separate. Use request correlation ID, no plaintext inventory or payment secrets. Errors `{code,message,request_id,details?}`; 400 validation/422 field errors, 401 auth, 403 denied, 404 missing/foreign customer resource, 409 stale version/idempotency collision/stock conflict, 429 throttle, 503 unavailable. Cursor pagination `items,next_cursor` with stable `(created_at,id)` or `(name,id)`. Filter allowlists. Idempotency-Key for mutation requests requiring replay safety, stored scoped to actor/operation/request hash; server-generated for Telegram confirmation. PATCH version via If-Match or body version (choose one consistently; proposal body version). API returns currency explicit and integer amounts; no client-provided cost/price trusted for checkout.

| Method | Path | Permission / action |
|---|---|---|
| GET/POST | /products | catalog.read/write |
| GET/PATCH | /products/{id} | catalog.read/write |
| GET/POST | /categories | catalog.read/write |
| GET/PATCH | /variants/{id} | catalog.read/write |
| GET/PUT | /variants/{id}/price-tiers | pricing.read/write |
| GET | /inventory | stock.read, masked |
| POST | /inventory/import/preview | stock.import |
| POST | /inventory/import/commit | stock.import + idempotency |
| GET | /inventory/batches | stock.read |
| POST | /inventory/{id}/quarantine | stock.quarantine |
| GET | /orders | orders.read |
| GET | /orders/{id} | orders.read |
| POST | /orders/{id}/retry-delivery | delivery.retry |
| POST | /orders/{id}/refund | refund.request, no direct paid edit |
| POST | /refunds/{id}/approve | refund.approve |
| GET | /payments | finance.read |
| GET/PATCH | /customers/{id} | customers.read/write |
| GET/POST | /suppliers | suppliers.read/write |
| GET/PATCH | /warranty/{id} | support.read/write |
| POST | /broadcasts | marketing.write |
| POST | /broadcasts/{id}/approve | marketing.approve |
| POST | /broadcasts/{id}/pause | marketing.write |
| GET | /analytics/overview | analytics.read |
| GET | /audit-logs | audit.read |
| GET/POST | /staff | staff.manage |
| GET/PATCH | /settings | settings.manage |
| GET | /health, /ready | no secrets, internal preferred |

Bot uses shared application service directly, not public customer API in v1. Internal service signatures: quote(customer,lines), create_order(quote_id,customer,idempotency_key), precheckout(payload,payer,amount,currency), ingest_payment(event), reserve(order,lines), allocate_paid(order,charge), request_refund(charge,actor,reason), dispatch(job). DTOs immutable, explicit actor context. Add contract endpoints per task, regenerate TS types and test response against schemas. No production API until D14 approved and CSRF/RBAC tests pass.
