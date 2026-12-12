# AGENTS.md

## Scope

These instructions apply to all IhgZly recovery and modernization work in this repository.

## Working rules

- Work from a branch and use reviewable pull requests.
- Preserve legacy repositories and production data.
- Reconcile the current verified private recovery branches, including modern implementations and already tested workflows; preserve legacy code as evidence.
- IHGZLYHUB is public handoff documentation only. Keep proprietary code, private recovery evidence, infrastructure details and signing data in approved private project repositories.
- Keep Customer, Provider, Shop, Admin, API, Database, Website, Android, and iOS work clearly separated.
- Never commit credentials or customer data.
- Use staging services for all implementation and tests.
- Inspect current code, history and verified test evidence before changing anything. Run only the smallest relevant build, test, lint, and security checks for changed paths. Maintain cross-platform business contract parity, rather than independently rewriting the backend.
- Record what changed, what passed, what remains unverified, and the next action.
- Do not claim completion without reproducible evidence. Distinguish Codex environment setup, actual task execution, build, testing, approval and store availability.
- Do not deploy to production, submit store releases, change DNS, rotate keys, enable paid services, or modify account permissions without explicit owner approval.

## Priority order

1. Security and privacy
2. Authentication and authorization
3. Backend and database integrity
4. Customer/provider ordering workflow
5. Admin operations
6. Reliable builds and release pipelines
7. UI modernization and advanced features
