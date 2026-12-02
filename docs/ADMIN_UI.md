# Admin Web — React + TypeScript + Ant Design only
Use ConfigProvider locale vi_VN, Layout/Sider/Menu, theme tokens, responsive breakpoints; routing via React Router; TanStack Query, OpenAPI-generated types. No alternative component library. Ant Design Charts optional after dependency audit. Same-origin API, no secret in client localStorage; accessible form labels, keyboard and focus restoration. Server pagination/filter/sort, no fake KPI. Empty/error/loading states and permission-aware controls; API always enforces independently.

| Route | Screen | Components/actions |
|---|---|---|
| /dashboard | Overview | Statistic, Card, Table; XTR and VND separate, freshness |
| /categories | Tree | Tree, TreeSelect, Drawer; prevent cycles |
| /products | Catalog | Table, Form, Tabs, variant editor, archive/preview |
| /pricing | Tiers | Form.List, InputNumber integer, preview qty, audit |
| /inventory | Stock | Table, filters SKU/batch/state, mask codes, quarantine |
| /inventory/import | Import wizard | Steps: Upload→Preview→Confirm→Result, invalid row report masked |
| /batches | Lô hàng | Table, detail Drawer, costs restricted |
| /suppliers | Nhà cung cấp | Form, rights proof refs, status |
| /orders | Orders | Table, state filters, detail Timeline, retry same allocation |
| /payments | Payments | currency, charge ID masked, mismatch review, no manual paid |
| /refunds | Refunds | request/approve queue, confirmation, audit |
| /warranty | Claims | evidence references, replace/refund, history |
| /customers | Customers | profile, opt-in, group, block |
| /promotions | Campaign rules | time/tier validation, preview |
| /broadcasts | Broadcast | segment/count, preview, test, approve, pause/resume |
| /templates | Template | variable allowlist, live preview with fake data |
| /analytics | Finance | XTR sales/refunds; VND costs/settlements separately |
| /staff | Staff/RBAC | role matrix, prevent privilege escalation |
| /audit | Audit | redacted actor/action filters, controlled export |
| /settings | Settings | branding, policies, integration status, no token reveal |
| /health | Health | last job, queue age, dependency health, backup age |

## Important flows
Import: upload bounded file to protected temp storage → preview token + summary/row errors → choose supplier/cost → confirm with idempotency key → result + restock event. No raw keys in response. Order details show snapshot, state timelines, charge, allocations masked, delivery attempts. Retry only if paid and not refunded, same item; manual review if ambiguous. Refund requires reason and permission, approval if separate staff; no delete payment. Pricing requires optimistic version and preview, 409 on stale edit. Bulk actions require count confirmation; default deny when no permission.

## UI acceptance
Tests: unauthorized route/server direct call denied; responsive 390/1280px; Vietnamese labels, currency display exact; data loading/errors retriable; forms validate server errors; no raw payload in table/export/browser storage; stale version warning; data tables show filter/search/paging; no alternate UI kits.
