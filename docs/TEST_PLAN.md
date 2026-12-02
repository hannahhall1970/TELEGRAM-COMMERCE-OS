# Test plan & acceptance matrix
All tests NOT RUN (planning package). Unit for pure pricing/validation; integration actual PostgreSQL, Redis and mocked Telegram; concurrency separate sessions/processes; E2E test bot/isolated staging; never real customer/keys. Use deterministic seeds and fixtures. Capture commands, SHA, exit status, redacted logs and timing. SQLite only for existing upstream regressions, not locking evidence.

| ID | Scenario | Expected |
|---|---|---|
| T01 | Search có dấu/không dấu, pagination | Same intended matches, no duplicate page |
| T02 | Invalid/disabled SKU or category cycle | Reject, existing order snapshots intact |
| T03 | Qty 9/10/19/20/25, changed price | Correct tier, integer XTR, explicit requote |
| T04 | Duplicate historical sold code, concurrent imports | One accepted item, no plaintext |
| T05 | 10k rows, malformed/oversize/CSV injection | Accurate report, bounded processing |
| T06 | 100 customers compete for one key | ≤1 reservation, no negative inventory |
| T07 | 100 distinct keys, multisku insufficient, expiry race | No duplicate allocation, rollback all |
| T08 | Precheckout wrong buyer/payload/currency/amount | Reject within 10s, no delivery |
| T09 | Successful payment event replay x10 | One charge/ledger/allocation |
| T10 | Distinct charge same order, delayed after expiry | Durable exception, no second allocation |
| T11 | Crash between payment commit and worker | Outbox recovered |
| T12 | Crash after send before DB ack | Same allocation, duplicate message tolerated/review |
| T13 | Partial multi-unit delivery | Retry missing groups only, stable allocation |
| T14 | User blocked bot / invalid media | Review, no restock |
| T15 | Duplicate/expired lease jobs | No new allocation, valid claim token updates |
| T16 | Admin routes/permission/CSRF | Deny unauthorized actions, UI states correct |
| T17 | Customer A asks order B | No disclosure, 404/deny |
| T18 | Restock commit vs rollback, unsubscribed | One event per commit, skip opted-out |
| T19 | 429 retry_after, bulk vs delivery | Respect limit, priority delivery |
| T20 | /paysupport and refund approval | Ticket and traceable request |
| T21 | Replayed refund, timeout ambiguity | One reversal, reconcile UNKNOWN, no restock |
| T22 | Duplicate replacement, invalid claim | Single approved replacement allocation |
| T23 | Two supplier batches with different cost | Correct snapshot, rights gating |
| T24 | XTR/VND reporting and settlement mismatch | Separate currencies, discrepancy flagged |
| T25 | Token/log/CSV injection/SSRF scan | No secrets, unsafe input blocked |
| T26 | Forged webhook and duplicate update | Rejected/dedup independently of charge |
| T27 | Backup+restore including keys | Counts, decrypt sample, reconcile since backup |
| T28 | Redis/network outage | Correctness intact, bulk pause, recover |
| T29 | Migration fresh/upgrade and failure | No data loss, verified rollback plan |
| T30 | ARM64 Mac + AMD64 CI build | Native images, no mandatory x86 emulation |
| T31 | Promo usage race / group fallback | Limit enforced, no stacking by default |

## Fault injection plan
Kill process before commit, after commit, after claim, before send, after send; repeat identical events and reorder them. Artificial 429/403/timeout from fake Telegram. Run 100 concurrent PostgreSQL sessions for stock contention with bounded pool, assert DB invariants and ledger totals after every scenario. Simulate price update and expiry worker against precheckout/payment. Reconcile after restore before unfreezing. Benchmark proposed NFRs with metrics, report p50/p95/p99, error rate, hardware and dataset. Failure blocks release for P0; P1 tests required before enabling corresponding feature.

## Release checklist
P0 all pass, policy and rights verified, SHA/deps pinned, no critical/high unresolved exploitable security findings, no plaintext fixture leak, migration/restore drill pass, staging invoice/payment/refund using test environment verified, alert/runbooks tested, owner acceptance. No claims of actual test results in planning stage.
