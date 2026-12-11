# Phase 1 security, privacy and authorization review

**11 December 2026 · staging only · partial validation**
The [baseline](README.md) identifies the source revisions. No production tests, configuration changes, stored fixtures, migrations, credential use from legacy files or account changes were made. The checks returned metadata and counts only.

## Priority findings

1. **Catalog role mismatch (R04).** The membership role constraint allows `account_admin`, `manager` and `staff`. The catalog membership SELECT policy tests `owner` and `admin`. Neither matches an allowed role. The upsert procedure checks `account_admin` or platform administration. A legitimate account administrator may be able to save a draft without seeing it via direct reads. Public listing and platform-admin paths are separate. Confirm the intended draft reader, then test a draft with two isolated accounts before changing a policy. Do not expand unrelated staff access.
2. **Authentication settings (R03).** The security advisor still flags leaked-password protection. Both active Edge Functions report JWT verification enabled. Confirm effective password controls, reset domains, expired and revoked tokens, logout and session renewal in an isolated client. SQL role simulation cannot validate signed tokens or resets.
3. **Least privilege (R04).** Both public catalog views use invoker security and report no insert or update support. The on-demand view nevertheless has broad grants including write privileges for both client roles. Review reducing them to SELECT before any view redesign. No successful unauthorized write was observed or attempted.
4. **Legacy configuration (R01).** A targeted pattern scan identified two files with key-shaped values on L. The same key pattern, private key headers and classic GitHub token pattern yielded no matches in C's modern-client and hostm-site or P's app. This limited check excludes history, generated assets and other credential formats. Verify ownership and restrictions privately before reuse. Do not copy values or rotate keys.

## Reproducible staging checks

Run [staging-read-only.sql](../../tests/authorization/staging-read-only.sql) in a fresh staging SQL session with permission to assume the two client roles. It starts a read-only transaction, uses an unassigned synthetic subject, returns a pass marker and rolls back. Reserve the test UUID for this purpose. Roll back any interrupted session. The script passed on the dated snapshot.

| Principal | Observed result | Further evidence needed |
| --- | --- | --- |
| Anonymous | No executable public security definer functions, no base-table write grants, no unpublished catalog rows and direct provider application read denied. | Confirm the intended public listing through the API using active and inactive fixtures. |
| Unassigned authenticated user | No visible profiles, addresses, carts, bookings, requests, memberships or platform-admin rows. Provider inbox returned an empty requests array. Direct application read and review queue denied with insufficient privilege. | Some tables may be empty. Repeat with known owned and unrelated fixtures and verify successful own access. |
| Customer | Profile and address policies bind reads and updates to the subject. Address inserts check ownership. | Verify read, create, update, attempted ownership transfer and deletion across two customers. |
| Provider and shop | Request SELECT includes account-admin membership. Transition and inbox code reference account membership. | Verify scoped assignment, account suspension, cross-shop denial, stale transitions and duplicate retries. |
| Platform admin | Application queue checks platform membership. The synthetic non-admin received SQLSTATE 42501. | Confirm approved reviewer access, denial after revocation, redaction and audit history. |

The review found 18 RLS-enabled public tables and 25 policies. Anonymous base-table SELECT was limited to categories, catalog items and public providers. Authenticated base-table write grants were limited to profiles and addresses. Provider applications had zero policies and direct reads were denied. Confirm intended procedure-only access before considering policy changes.

## Privileged procedure inventory

All 20 authenticated-callable public security definer procedures had explicit empty or pg_catalog search paths, referenced auth.uid() and denied anonymous execution by grant. These are structural checks. A reference to the caller alone proves no tenant boundary. Names below omit the shared ihgzly_ prefix.

| Review group | Functions | Required positive and negative cases |
| --- | --- | --- |
| Customer | book_service, cancel_own_service_request, cart_set_quantity, my_request_history, save_customer_address, service_offers, submit_service_request | Own records and published offers only. Reject another customer's IDs and hidden services. |
| Applicants | my_provider_application, submit_provider_application | Submit and read own application only. Reject reviewer fields. |
| Provider | advance_service_request, provider_service_inbox, catalog_upsert | Require active scoped membership and valid state. Reconcile draft access separately. |
| Review and activation | prepare_provider_service, provider_application_queue, review_provider_application, set_provider_activation | Require authorized review, reject self-approval and block public demo activation. |
| Platform | master_assign_account_admin, master_clone_demo_account, master_create_account, master_set_account_status | Verify platform authority, revocation, isolation and audit events. |

## Privacy decisions and outstanding tests

The Customer and Provider source manifests disable backup and cleartext traffic and declare INTERNET. The [Provider archive reports](provider-preservation.md) agree on that permission. Confirm the merged release manifests, runtime SDK behavior, actual traffic and store disclosures independently.

| Data | Proposed minimum access | Closure evidence |
| --- | --- | --- |
| Identity, addresses and location | Subject and assigned fulfillment role only as needed | Check masked displays, assignment expiry, deletion and absence from logs. |
| Provider verification and support | Applicant and authorized reviewer within scope | Test document isolation, reviewer revocation, export restrictions and audited decisions. |
| Health, prescriptions and finances | Defer collection until approved purpose and controls exist | Approve retention, legal handling, access and disposal before activation. |
| Authentication, analytics and operational logs | Restricted operators, redacted identifiers | Verify reset links, credentials, precise location and payloads are absent. Test retention expiry and incident escalation. |

Obtain owner decisions on retention periods, erasure exceptions and reviewer scope. Next, use disposable staging with two synthetic tenants, known private fixtures and signed client sessions. Require matching API and database outcomes, a successful permitted action paired with each denial, and sanitized cleanup evidence. No production approval follows from these results.
