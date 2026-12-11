# Component map

Use the [source IDs and dated observations](README.md) to trace each candidate. Paths below are proposed destinations in IHGZLYHUB. No source has been imported. Keep each transfer independently reviewable and record its original commit, license, tests and unresolved dependencies.

| Component | Evidence and proposed path | Dependency and first acceptance check |
| --- | --- | --- |
| Customer | C, `apps/customer-android/` | Auth, catalog, addresses, booking and history. Two synthetic customers can see only their own requests. |
| Provider | P, `apps/provider-android/` | Account membership, application review and assigned inbox. Only the assigned provider can advance a request. |
| Shop | S and M, `apps/shop-web/` | Merchant catalog and pickup response. Prove tenant isolation, retry safety and consistent status before adding couriers. |
| Admin | A, `apps/admin-web/` | Reconcile the missing overview procedure. Test ordinary-user denial, scoped review, activation and audit history. |
| API | C gateway and staging Edge Functions, `backend/api/` and `backend/functions/` | Recover deployed source, compare the 69 recorded routes with client calls, then classify each as retain, replace or retire. |
| Database | C, P, A and S SQL plus staging history, `database/` | Match all 31 entries to reviewed SQL. Replay additive migrations in disposable staging with synthetic fixtures. |
| Website | Vercel Next.js and C HostM, `apps/website/` | Recover complete files and compare public routes, authentication callbacks, privacy and deletion links before choosing a host. |
| Android release | C and P workflows, `.github/workflows/` | Preserve Customer com.ihgzly.app and Provider com.ihgzly.partner identities pending ownership checks. Rebuild separately with JDK 17, Gradle 8.13 and API 36. Verify installation, upgrade and signing custody. |
| iOS release | No verified source, `apps/customer-ios/` and `apps/provider-ios/` | Establish bundle identifiers, source and signing ownership. Test each client against validated contracts before considering distribution. |

## First staging workflow

Use an isolated synthetic catalog, two customers, providers from two accounts and a separate reviewer. Keep the connected demo catalog private.

1. Verify identities and membership. Deny anonymous mutations, self-promotion and cross-account reads at both API and database layers.
2. Have a reviewer approve a synthetic provider and prepare an offer. Confirm drafts remain invisible to customers.
3. Submit one booking twice with the same request identifier. Require a single booking and an authoritative event history. Reject a conflicting update from a stale client.
4. Exercise acceptance, start and completion, then rejection and cancellation on separate requests. Compare both clients after a network interruption and session renewal.
5. Verify scoped support access, redacted logs and fixture cleanup. Retain sanitized test results with the tested commit and schema version.

Owner decisions still open include the website of record, cancellation and pricing rules, pilot territory, verified operator and support escalation path. Defer money movement, sensitive health workflows and real customer traffic until the relevant controls and approvals are recorded.
