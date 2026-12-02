# State machines — review draft
Separate state axes; no generic status setter. Commands validate transition under lock; emit order event. REVIEW is an exception flag/state, not evidence of payment. Terminal business state cannot erase financial entries.

| Axis | From | Event | To | Guard / action |
|---|---|---|---|---|
| order | CREATED | invoice created | PENDING_PAYMENT | reservation active |
| order | PENDING_PAYMENT | expire/cancel | EXPIRED/CANCELLED | no approved ambiguous attempt; release |
| payment attempt | CREATED | precheck approved | APPROVED | exact amount/user, hold |
| payment attempt | CREATED | precheck rejected | REJECTED | stale/invalid |
| payment | UNPAID | valid success | PAID | persist charge, ledger, allocate or review |
| payment | UNPAID | invalid/late/extra charge | REVIEW | durable exception; reconcile/refund |
| order | PENDING_PAYMENT | valid paid allocated | PROCESSING | durable outbox |
| order | EXPIRED/CANCELLED | late charge | REVIEW | reacquire only under approved policy |
| delivery | NOT_STARTED | worker claim | IN_PROGRESS | paid, allocated, not refund-blocked |
| delivery | IN_PROGRESS | partial success | PARTIAL | retain same allocation |
| delivery | IN_PROGRESS/PARTIAL | all confirmed | DELIVERED | record message refs |
| delivery | IN_PROGRESS/PARTIAL | retry exhausted | FAILED | review and support |
| delivery | FAILED | approved retry | IN_PROGRESS | same allocation, not refunded |
| order | PROCESSING | all delivered | COMPLETED | no exception |
| refund | NONE | request | REQUESTED | specific charge + reason |
| refund | REQUESTED | approved | PENDING | permission, outbox |
| refund | PENDING | timeout | UNKNOWN | reconcile, no blind retry |
| refund | PENDING/UNKNOWN | provider confirmed | REFUNDED | reversing entry once |
| refund | REQUESTED/PENDING | rejected or definitive failure | REJECTED/FAILED | evidence required |
| inventory | IMPORTED | accepted | AVAILABLE | valid/unique |
| inventory | IMPORTED/AVAILABLE | invalid | QUARANTINED | movement |
| inventory | AVAILABLE | reserve | RESERVED | row lock |
| inventory | RESERVED | release | AVAILABLE | not paid/approved ambiguous |
| inventory | RESERVED | allocate paid | SOLD | unique allocation |
| inventory | SOLD | revoke | REVOKED | verified, never resale |

Refund of extra charge does not change primary order paid status. Refund primary accepted charge can move order to REFUNDED when confirmed; retained delivery state shows historic disclosure. Use refund records per charge; derive aggregate payment state with explicit tests. Exact transitions and enums need reviewer sign-off before migration.
