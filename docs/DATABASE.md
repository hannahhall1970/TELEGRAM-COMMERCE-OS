# Database logical design (review draft, not executable migrations)
Use UUID for domain records, BIGINT Telegram IDs, timestamptz UTC; currency amounts BIGINT nonnegative except signed ledger entries; quantities integer positive. FK restrict financial history; soft archive catalog. All tenant scope single shop, `bot_id` for external update uniqueness. Use CHECK and unique constraints, not only application checks.

| Table | Key columns / constraints |
|---|---|
| categories | id, parent_id FK nullable, name, slug unique, active; prevent cycles |
| products | id, category_id, name, normalized_name, description, status, rights_ref, policy_id; archive |
| product_variants | id, product_id, sku unique, fulfillment_type, xtr_price, max_qty, active, version |
| price_tiers | variant_id, customer_group_id nullable, min_qty, unit_amount, currency; unique tier scope (handle NULL explicitly) |
| customer_groups | id, name unique |
| customers | id, telegram_id unique, group_id, locale, blocked, created_at |
| customer_preferences | customer_id PK, marketing_opt_in, consent_at, locale |
| promotions | id, code unique, type, value, validity, max_uses, stack_policy |
| promotion_redemptions | promotion_id, customer_id, order_id unique by campaign+order, state |
| suppliers | id, name, rights_ref, status, contact_encrypted |
| supplier_products | supplier_id, variant_id, external_sku, cost_vnd; unique pair |
| purchase_orders | id, supplier_id, state, currency, total, external_ref |
| inventory_batches | id, variant_id, supplier_id, import_id unique, unit_cost_vnd, accepted_count, created_by |
| inventory_items | id, variant_id, batch_id, fingerprint, key_version, ciphertext, nonce, state, reservation_id nullable, created_at; unique fingerprint per canonical namespace |
| reservations | id, order_id, state, expires_at, checkout_hold_until; active per order |
| inventory_movements | id, inventory_item_id, old_state,new_state, reason, actor, order_id, created_at |
| orders | id, public_code unique, customer_id, currency, total, order_state, payment_state, delivery_state, expires_at, version, terms_version |
| order_items | id, order_id, variant_id, quantity, unit_amount, line_total, name_snapshot, pricing_snapshot, warranty_snapshot; positive quantities |
| order_events | id, order_id, from_state,to_state, reason, actor, created_at |
| payment_attempts | id, order_id, invoice_payload unique, expected_amount, currency, state, approved_at |
| payment_events | id, provider, event_key, sanitized_meta, processed_at; unique(provider,event_key) |
| payments | id, attempt_id, order_id, provider, external_id, amount,currency,state; unique(provider,external_id) |
| refunds | id, payment_id, requested_by, approved_by, state, provider_ref, reason; one active full refund per payment |
| financial_entries | id, source_type,source_id,entry_type,currency,signed_amount,created_at; unique source+entry+currency |
| fulfillments | id, order_item_id, inventory_item_id nullable, unit_index, state, allocated_at; unique(order_item_id,unit_index), unique inventory_item_id if non-null |
| delivery_attempts | id, fulfillment/group id, attempt_no, provider_message_id, state, last_error_code, timestamps |
| warranty_policies | id, version, terms_text, period_seconds, exclusions |
| warranty_claims | id, order_item_id, customer_id, reason, state, evidence_ref, opened_at |
| replacements | id, claim_id, old_fulfillment_id, new_fulfillment_id, reason; unique new item |
| campaigns | id, kind, template_version, state, author, approved_by |
| stock_subscriptions | customer_id,variant_id, enabled; unique pair |
| notification_jobs | id, campaign_id/event_id, customer_id, state, next_attempt_at; unique event+recipient+template |
| staff, roles, permissions | ids, identity_subject unique, role/permission codes unique |
| staff_roles, role_permissions | composite PK associations |
| audit_logs | id, actor,action,target_type,target_id,redacted_diff,correlation_id,time; append-only |
| outbox_events | id,event_type,dedup_key unique,payload_refs,state,attempts,available_at,lease_until,claim_token |
| processed_updates | bot_id,update_id,received_at; composite PK |
| settings | key, value, version; never store secrets here |

## Invariants/indexes
- Inventory available partial index `(variant_id,id) WHERE state='AVAILABLE'`; reserved expiry index on reservations; `(state,available_at)` outbox; orders `(customer_id,created_at,id)`, payments charge unique. Fingerprint scope across historical sold/revoked records, not per batch. Preserve fingerprint tombstone under approved retention.
- `line_total = quantity * unit_amount`, order total equals sum validated inside service transaction; cross-row invariant tested. Single order currency XTR. Cost VND snapshot per allocated item/lote; not mixed into XTR ledger.
- Reservation and inventory state change together; no sold item without allocation. For replacements model separate delivery unit/group (resolve schema detail in review); old allocation remains immutable, new unique item references claim. No raw code in outbox/events.
- Audit append, no ordinary user delete; legal retention/access reviewed. FK restrictions prevent orphan payments. Indexes and query plans verified under real PG.

## Allocation transaction sketch
```sql
SELECT id FROM inventory_items
WHERE variant_id = :variant AND state = 'AVAILABLE'
ORDER BY id LIMIT :qty FOR UPDATE SKIP LOCKED;
```
If selected count < qty rollback entire order reservation (can retry briefly for transient locks); otherwise update exactly selected rows with reservation id and insert movement records. Never use this query as a global stock count. Expiry and payment both lock order then reservation and items; payment can only allocate reserved rows or atomically re-reserve under late-payment policy. No direct SQL migration supplied before upstream audit. Validate checks, indexes, data backfill, repeatable migration on fresh and copied test DB.
