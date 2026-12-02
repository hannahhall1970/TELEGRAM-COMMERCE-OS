# Deployment & runbook
Dev Mac Mini M4 ARM64, no local LLM. Native Python/Node supported versions after upstream audit; Docker Compose (ARM64 images), PostgreSQL/Redis containers, frontend Vite local, bot long polling test token. Use isolated test DB and fake codes. No production tokens. Candidate Docker services db, redis, bot, api, worker, admin-web, reverse-proxy; migration one-shot before startup, never concurrent migrations. Pin image/deps after audit, verify multiarch manifests and build both ARM64/AMD64. Do not force amd64 emulation. Target VPS initial 2–4 vCPU 4–8GB RAM, 40–80GB disk estimate not benchmark. TLS Caddy/Nginx; bind DB/Redis internal; admin behind auth, webhook path only public with secret. Staging separate bot/data/keys. CI lint/test/typecheck, PG integration/concurrency, migration smoke, security scan, frontend build, image build, manual release approval.

## Ops
Health: liveness process; readiness DB schema and required dependencies; Redis unavailable degraded mode, bulk paused; metrics checkout latency, payment mismatch count, oldest paid-undelivered age, outbox backlog, 429, backup age; alert thresholds proposed paid undelivered >5min, payment mismatch any, backup older than agreed RPO, repeated job errors. No PII in labels. Structured logs trace order/event IDs. Retention reviewed (upstream cleanup may delete finance history). Nightly encrypted DB dump + offsite, production WAL/PITR if RPO ≤15m; encrypt and secure separate key backups, test restore in isolated environment monthly. After restore freeze writes, reconcile provider history and sold allocations since snapshot, ensure no code reissued, resume owner-approved.

## Runbooks
- Deploy: freeze checkout if migration incompatible; backup; apply additive migration once; readiness; smoke test fake purchase; enable; monitor. Rollback app if compatible, otherwise forward fix or tested restore/reconcile.
- Payment incident: pause new checkout, keep ingestion durable, inspect unmatched charges, recover allocation or refund, no manual paid flip.
- Delivery outage: inspect outbox lease/attempts; restart worker, retry same allocation; notify customers, never sell allocated keys again.
- Redis outage: no correctness loss, disable broadcast and risky fallback multi-process rate limits; restore then drain.
- Backup restore: restore DB + relevant key versions in isolated env, validate counts, fingerprint/ledger checks, reconcile provider, run test, owner resumes.

Exact commands for application are intentionally not claimed working; Phase 00 establishes upstream install/test commands and Phase 01 creates compose. `scripts/fetch-upstreams.sh` only fetches source. Resource estimates require measurement on M4 and VPS.
