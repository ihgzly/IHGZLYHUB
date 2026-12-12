# IhgZly Codex Engineering Handoff

Date: 2026-12-11
Status: Recovery and modernization

## Objective

Rebuild IhgZly as a secure, modern multi-service platform while preserving verified business rules and using the legacy applications only as historical evidence.

## Repository and authorized resources

IHGZLYHUB is a public coordination repository. It currently contains engineering handoff documentation, not a buildable client. Do not upload proprietary source, private infrastructure identifiers, account details, internal recovery evidence or credentials here. Use the verified private IhgZly engineering repositories and owner-authorized staging services for all implementation. Preserve existing active recovery branches, source history and app identities; do not treat all recovered code as merely historical or create a competing source of truth. The current private recovery evidence is maintained separately and takes precedence over stale descriptions. Do not mix unrelated projects or accounts.

## Historical product structure

The platform includes:

1. Customer application
2. Provider/driver application
3. Shop/restaurant workflow
4. Administrative control panel
5. Backend API and database
6. Public website
7. Android and iOS release pipelines

The original backend was destroyed. Do not assume legacy endpoints, credentials, databases, or production services still exist.

## Mandatory safety rules

- Security and customer privacy take priority over speed.
- Do not delete or destructively modify legacy repositories.
- Do not write to production databases.
- Do not publish Android or iOS releases.
- Do not rotate credentials, certificates, signing keys, or DNS.
- Do not enable paid services or create incremental costs.
- Never commit secrets, private keys, service-role keys, passwords, or tokens.
- Use branches and pull requests for review.
- Prefer additive, reversible migrations.
- Verify authentication and authorization at API and database layers.
- Treat health, prescription, identity, location, and payment data as sensitive.
- Require explicit owner approval before production deployment or store submission.

## Next Codex assignment

1. Reconcile the current private recovery branch heads, already-merged work, existing test evidence, and current configuration before any edit. Do not reproduce completed inventory or unchanged tests.
2. Review the owner-authorized Apple release handoff in the private engineering context. Preserve original Customer and Provider store records and exact bundle identifiers; never create duplicate listings. Confirm actual App Review messages; do not invent feedback or publish private evidence.
3. Locate authorized editable iOS source or establish a compatible private implementation from verified backend contracts. Verify Xcode and iOS SDK submission minimums against [Apple's official requirements](https://developer.apple.com/support/upcoming-requirements/), plus [App Store Improvements](https://developer.apple.com/help/app-review/safe-and-trusted-store/app-store-improvements), [App Review Guidelines](https://developer.apple.com/app-store/review/guidelines/), [in-app account deletion](https://developer.apple.com/help/app-review/guideline-reference/5-1-1-account-deletion/) and [third-party SDK privacy requirements](https://developer.apple.com/support/third-party-SDK-requirements/).
4. Prioritize current verified release gates, not speculative future features. Align authentication, role authorization, customer/service booking, exact branch-level ordering, provider fulfillment, merchant/admin workflow, idempotent retries, shared status, deletion, Arabic/English and security across Android, iOS, web and backend. Implement only operationally supported features.
5. Use staged synthetic acceptance and reproducible build checks; reconcile privacy labels/manifests, required-reason APIs, review access, age rating, region eligibility, the exact signed app identity and current signing requirements before any submission. Report actual evidence, not assumptions.
6. Do not enable new account access, create signing/API credentials, spend, deploy, or submit to stores without applicable specific owner approval. No concurrent duplicate workers; keep the existing stage-gated automation and protected records.
7. If Codex Cloud environment setup is not yet complete, state that dependency accurately; continue independent authorized work with existing tools.

## Completion evidence

A completed engineering stage requires:

- Repository inventory
- Reproducible build results
- Security and privacy findings
- Database and authorization findings
- Recoverability assessment
- Prioritized backlog
- Proposed authoritative repository structure
- Staging test plan
- Explicit list of unresolved owner decisions
