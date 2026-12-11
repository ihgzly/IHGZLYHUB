# AGENTS.md

## Scope

These instructions apply to all IhgZly recovery and modernization work in this repository.

## Working rules

- Work from a branch and use reviewable pull requests.
- Preserve legacy repositories and production data.
- Treat `ihgzly/apk` and `ihgzly/providers` as historical evidence, not production-ready code.
- Use `ihgzly/IHGZLYHUB` as the proposed source of truth unless the owner approves another repository.
- Keep Customer, Provider, Shop, Admin, API, Database, Website, Android, and iOS work clearly separated.
- Never commit credentials or customer data.
- Use staging services for all implementation and tests.
- Run the smallest relevant build, test, lint, and security checks after each change.
- Record what changed, what passed, what remains unverified, and the next action.
- Do not claim completion without reproducible evidence.
- Do not deploy to production, submit store releases, change DNS, rotate keys, enable paid services, or modify account permissions without explicit owner approval.

## Priority order

1. Security and privacy
2. Authentication and authorization
3. Backend and database integrity
4. Customer/provider ordering workflow
5. Admin operations
6. Reliable builds and release pipelines
7. UI modernization and advanced features
