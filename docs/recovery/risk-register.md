# Recovery risk register · 11 December 2026

All items are open. Roles identify proposed reviewers. P0 blocks reuse of the affected component or requires immediate preservation. P1 blocks the relevant pilot or release. P2 blocks expansion. See the [evidence](README.md) and [staging workflow](component-map.md).

| ID | Priority and reviewer | Exposure | Evidence required to close |
| --- | --- | --- | --- |
| R01 | P0 · Security | Legacy Android configuration contains key-like values. Validity and restrictions are unknown. | Privately inventory ownership and restrictions, scan candidate imports and history, and record a redacted disposition. Obtain owner approval before any rotation. |
| R02 | P0 · Privacy | Identity, location, addresses, health, prescription and payment information could cross role boundaries or enter logs. | Approve a purpose, access, retention and deletion matrix. Demonstrate redaction, erasure and tenant isolation with synthetic fixtures. |
| R03 | P0 · Identity | The leaked-password protection advisor warning remains unresolved. Session and reset behavior are unverified. | Verify effective settings, reset redirects, expiry and logout in staging. Record remediation or compensating controls and rerun the advisor. Seek approval before paid changes. |
| R04 | P0 · Database security | Twenty privileged functions are callable by authenticated users. Provider applications have no direct policy. Intended access is unproven. | Inventory grants and internal role checks per function. Test anonymous, unrelated, assigned and admin identities through API and database paths. Verify intended direct denial and authorized procedure access. |
| R05 | P0 · Release engineering | Provider previews expire December 18. Selected Customer and HostM archives expire December 25. | Before expiry, retain authorized restricted copies, compare archive hashes with GitHub and record custody. If unavailable, document loss and reproduce from the corresponding commits. |
| R06 | P0 · Backend | SQL and API behavior are distributed across branches and hosted services. Incomplete recovery could lose rules or corrupt state. | Reconcile migrations and function sources, replay on empty staging, rehearse restore, and verify constraints, duplicate submissions and concurrent transitions. |
| R07 | P1 · Operations | No public offers or listed providers. Demo data could be mistaken for real fulfillment. | Prove demo exclusion, pass the synthetic booking workflow and obtain explicit approval for a verified operator, service area, pricing and support process before a real pilot. |
| R08 | P1 · Admin | The candidate dashboard expects a missing overview procedure. | Review the SQL separately, verify least privilege and test denial, approval, suspension and audit events in staging. |
| R09 | P1 · Web | Partial Vercel files and overlapping HostM routes could break account recovery or deletion. | Recover complete source, verify rights and dependency provenance, reproduce a clean build and test route parity and rollback before any host decision. |
| R10 | P1 · Android | Earlier CI cannot certify current devices, package ownership or release signing. | Record fresh per-client CI, dependency checks, package identities, signed-device acceptance and privacy declaration review. Confirm store access without committing keys. |
| R11 | P2 · Product | Shop, courier, payment, transport and iOS readiness is unresolved. | Require separate contract, operational, privacy and rollback evidence per capability. Validate financial flows in sandbox and confirm iOS ownership first. |

## 11 December follow-up

- R01–R04 remain open. [Phase 1 checks](phase-1.md) confirmed selected denials and identified a catalog role mismatch. Track draft access under R04 until a two-account staging test establishes the intended behavior.
- R05 has [two verified Provider copies](provider-preservation.md) in restricted workspace storage. Confirm independent retention. The other archives remain outstanding.

## Review procedure

Update each item through a pull request with reviewer, date, tested revision, sanitized evidence, residual risk and next action. Treat missing proof as open. The first review should cover R01–R04 while release engineering addresses R05 before the earliest expiry.

Production deployment, store submissions, DNS or credential changes, account permission changes and paid services require explicit owner approval under [AGENTS.md](../../AGENTS.md). This inventory grants none of those approvals.
