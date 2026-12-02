# Security & privacy — threat model
Assets: unsold codes, encryption/HMAC keys, Telegram token, payment charge records, admin sessions, customer data, backup. Actors: unauthenticated attacker, hostile customer, compromised staff, supplier, network/host failure. Trust boundaries Telegram webhook, browser, worker, DB, provider. S12/S13 guide secrets and crypto. No credentials bundled.

| Threat | Mitigation / verification |
|---|---|
| Forged update | HTTPS, constant-time webhook secret header validation, rate limit, dedup, validate payer/payload/amount |
| IDOR | Every order/claim scoped by authenticated user or authorized staff; T17 |
| Staff escalation | deny default, check permissions server-side, no grant beyond own, owner approval for sensitive roles |
| Credential theft | OIDC+MFA preferred or reviewed local auth Argon2id, TOTP, recovery, lockout, session rotation, CSRF |
| Inventory leak | AEAD + separate keys, HMAC fingerprint, no raw exports, decrypt only delivery path, masked admin |
| Log/metric leak | allowlist structured fields, redaction, no raw update body, token or code; test log scan |
| Import/XSS/CSV injection | strict limits, validate files, safe HTML rendering, escape formula prefixes, no macros |
| Replay/race | idempotency unique constraints, row locks, outbox leases, approved hold handling |
| SSRF | no arbitrary external URL fetching; provider allowlist, validate host/redirects |
| Dependency compromise | lockfiles, SBOM, vulnerability scan, pin images, review CI, no unknown RAR |
| DB/Redis exposure | private network, least DB role, TLS where needed, encrypted volumes and backups |
| Refund/broadcast abuse | split request/approval where possible, audit, rate limit, no real sends in staging |
| Disaster | encrypted offsite backups, key escrow separate, restore rehearsal, reconciliation before reopening |

RBAC default: Owner all with audit, Manager catalog/pricing/orders and approval limits, Warehouse import/quarantine masked, CSKH support/order read only (no unused payload), Accountant finance read/refund request (approval separate). `inventory.reveal` absent by default even for admin; exceptional break-glass dual approval/time limit/audit if later required. Never rely on UI hiding controls. MFA required for owner/staff privileged. Secrets rotation runbook: revoke token via BotFather, replace webhook secret, rotate session secrets, inventory AEAD versioned reencrypt with verification, preserve HMAC dedup continuity. Incident: freeze purchases, isolate, preserve redacted evidence, revoke affected secrets, assess disclosures, notify according to law, restore/reconcile and owner approve resume. Telegram bot chats not E2E; disclose delivery risks, do not send third-party passwords.
