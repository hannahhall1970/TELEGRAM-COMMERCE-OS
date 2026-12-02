# Review findings — template
Initial known findings are OPEN, not proof of vulnerabilities.
| ID | Severity | File/evidence | Finding | Proposed resolution | Test / status |
|---|---|---|---|---|---|
| RV-001 | P0 | docs/UPSTREAM.md | SHA/source audit missing | Fetch pinned source, inspect license/deps | F00 OPEN |
| RV-002 | P0 | docs/specs/PAYMENT_SPEC.md | XTR price/settlement terms not chosen | Owner/counsel confirm | D12 OPEN |
| RV-003 | P0 | docs/SECURITY.md | Admin auth method not chosen | Decide MFA/OIDC or local | D14 OPEN |
| RV-004 | P0 | docs/DATABASE.md | Replacement schema / transition refinements | Review allocation grouping | T22 OPEN before enable |
| RV-005 | P0 | docs/COMPLIANCE.md | Distribution rights/business obligations unverified | Owner legal checklist | R5 OPEN |
| RV-006 | P0 | contracts/openapi.yaml | Partial contract only | Complete API per module, verify against spec | F11 OPEN |
| RV-007 | P0 | docs/TEST_PLAN.md | No executable tests/results | Implement and run after R3 | F18 OPEN |

Add findings with precise citation/file lines, reproducible scenario, impact, minimal fix, test, dependency, owner. Severity P0 money/stock/security/legal/release blocker; P1 functional risk; P2 improvement. Reviewer should not silently close issues or rewrite core decisions. Record resolution + evidence + reviewer identity/date.
