# Implementation backlog — all TODO / blocked by review
See `review/APPROVAL.md`. Dependencies are logical gates; each task needs evidence and review. P0 before launch, P1 before enable, P2 later.

| ID | Phase / task | Depends | Priority | Acceptance |
|---|---|---|---|---|
| F00 | Source clone, SHA/license, dependency/security audit | R1 | P0 | UPSTREAM worksheet |
| F01 | Baseline tests, model/route map, migration audit | F00 | P0 | T29, report |
| F02 | ADR approval, compatibility, exact pins | F01 | P0 | R3 owner signoff |
| F03 | CI/Compose ARM64 + PG/Redis test environment | F02 | P0 | T30 |
| F04 | Shared domain/service façade, migrations baseline | F03 | P0 | T29 |
| F05 | Locale, bot commands, catalog/search | F04 | P0 | T01,T02 |
| F06 | SKU/variant/rights/policy, pricing engine | F05 | P0 | T02,T03 |
| F07 | Encrypted stock/import, batch & movements | F06 | P0 | T04,T05,T25 |
| F08 | Order reservation, expiry, locking | F07 | P0 | T06,T07 |
| F09 | Stars adapter, precheck, durable ingest | F08 | P0 | T08,T09,T10 |
| F10 | Outbox, fulfillment, reconciliation | F09 | P0 | T11–T15 |
| F11 | Auth/RBAC and FastAPI contract | F04,F02 | P0 | T16,T17,T26 |
| F12 | Admin web Ant Design shell/catalog/pricing | F11,F06 | P0 | T16,T03 |
| F13 | Admin import/order/payment views | F12,F10 | P0 | T04,T16,T17 |
| F14 | Support/paysupport/refund, approve & reconcile | F10,F11 | P0 | T20,T21 |
| F15 | Restock, opt-in, broadcast queue | F07,F10,F13 | P0 | T18,T19 |
| F16 | Disable legacy unsafe write/payment paths | F13,F14 | P0 | regression + policy audit |
| F17 | Security, backup, monitoring, restore | F15,F16 | P0 | T25–T30 |
| F18 | Staging E2E and load test, legal approval | F17 | P0 | All P0 + R5 |
| F19 | Warranty replacement workflow | F14 | P1 | T22 |
| F20 | Suppliers, price cost, finance reporting | F07,F09 | P1 | T23,T24 |
| F21 | VIP/promo/referral (policy review) | F06,F09 | P1 | T31 |
| F22 | Google Sheets staging catalog | F12 | P2 | dry run/security |
| F23 | Mini App/partner API/independent web/supplier API | F18 | P2 | separate ADR |

No estimates until F01 actual source audit. Work in small vertical PRs, not a giant rewrite. F09–F10 must not be enabled for real sales until F14/F16/F17/F18. F19–F21 can be promoted before launch if owner needs them. Requirement→task trace in PRD and tests. No task marked done without evidence.
