# Architecture — modular monolith

```mermaid
flowchart TD
 TG[Telegram] --> BOT[aiogram ingress]
 ADMIN[React Ant Design] --> API[FastAPI]
 BOT --> CORE[Commerce services]
 API --> CORE
 WORK[Worker processes] --> CORE
 CORE --> PG[(PostgreSQL)]
 BOT --> REDIS[(Redis FSM/cache)]
 CORE --> REDIS
 PG --> WORK
 WORK --> TG
```

## Boundary
`apps/bot` handlers, keyboards, locale, update validation; `apps/api` routes/auth/DTO; `apps/worker` outbox polling, delivery, restock, reconcile; `apps/admin-web` frontend. `commerce/{catalog,pricing,inventory,orders,payments,fulfillment,customers,suppliers,warranty,marketing,accounting,auth,shared}` domain/use cases; `infrastructure/{database,redis,telegram,providers,observability}` adapters. `migrations`, `tests`, `deploy`, `scripts`, `docs` root. Single codebase, shared domain, no cross-domain direct mutation from handlers.

## Runtime rules
- Transaction belongs to application service/use case; repository receives session. Commit order/payment/allocation/outbox together. No network calls within transaction. Publish invalidation after commit; stale cache never authorizes checkout.
- Lock order deterministically (order → inventory rows ordered by ID; multiple SKU sorted). Provider event unique first; retry deadlocks/serialization bounded. No process-local lock for inventory.
- Outbox DB leasing with claim token and lease expiry; release lock before network. Multiple workers can claim independent jobs. Delivery priority > finance recovery > restock > marketing; shared global Telegram limiter with per-chat limit. Redis outage pause bulk, protect payment and recovery. All jobs durable.
- Bot long polling dev (one consumer); webhook prod via HTTPS and secret header; precheckout fast path; acknowledge other durable events only after durable acceptance. Never use webhook and polling simultaneously. Update dedup per bot ID+update_id; payment business idempotency independently.
- Read API pagination stable sort; product search normalized accent/case, escaped wildcards, indexed normalized column. No inventory plaintext in DTO.
- Public ingress only webhook; admin API same-origin with TLS, auth, CSRF; DB/Redis private. Health liveness shallow; readiness verifies DB schema and required dependencies; no sensitive payload in metrics.

## Implementation strategy
Keep upstream running only in isolated dev audit. Introduce new service façade and migration for one vertical slice at a time, wire both clients. Disable legacy write path before enabling new one. Test baseline and rollback. No dual-writes to two competing ledgers. Once Ant Design admin reaches parity, remove/disable old SQLAdmin write routes. Use ADR to track deviations.

## Stack constraints
Python 3.11+ compatible upstream (exact versions pinned after audit); aiogram 3, async SQLAlchemy 2, Alembic, PostgreSQL 16 candidate, Redis 7 candidate; FastAPI/Pydantic; React + TS + Vite + Ant Design, React Router, TanStack Query, generated OpenAPI types; charting from Ant Design ecosystem subject to compatibility. Native ARM64/AMD64. Worker initially DB polling, no Celery/broker required; add only on measured need.
