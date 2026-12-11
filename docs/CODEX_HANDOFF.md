# IhgZly Codex Engineering Handoff

Date: 2026-12-11
Owner: Basem Ekladious (Sam)
Status: Recovery and modernization

## Objective

Rebuild IhgZly as a secure, modern multi-service platform while preserving verified business rules and using the legacy applications only as historical evidence.

## Verified connected resources

### GitHub

- `ihgzly/IHGZLYHUB` — proposed authoritative recovery and modernization repository.
- `ihgzly/apk` — legacy customer Android application; evidence only.
- `ihgzly/providers` — legacy provider material; evidence only.
- `ihgzly/ihgzly` — empty public repository; do not use as the source of truth.
- `ihgzly/alertdna` — separate project; exclude from IhgZly work.

### Vercel

- Project: `ihgzly-web`
- Project ID: `prj_40zS8sKvaGtnIIF5Kl7GAvNuZ0JW`
- Framework: Next.js
- Current production deployment: `dpl_a4NvjvsT9i2fQYwQdTFMo4DZCW9X`
- Current public domain: `ihgzly-web.vercel.app`
- The deployment contains recoverable source paths under `src/`, but the Vercel project is not currently Git-linked.

### Supabase

- Project: `Ihgzly new`
- Project ref: `utkfhqdybcrosjcqntnx`
- Region: `us-east-2`
- Status observed during handoff: `ACTIVE_HEALTHY`
- PostgreSQL: 17
- Treat this as staging until production approval is explicitly recorded.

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

## First Codex assignment

1. Inventory the connected repositories without modifying their default branches.
2. Recover the current `ihgzly-web` source from the verified Vercel deployment.
3. Determine what can be reused safely from `apk` and `providers`.
4. Inspect the staging Supabase schema, RLS policies, authentication, security advisors, and logs read-only.
5. Produce a component map covering customer, provider, shop, admin, API, database, website, and release pipelines.
6. Run dependency and build checks in an isolated environment.
7. Document missing source, credentials, services, and business-rule decisions.
8. Propose a phased architecture and recovery plan.
9. Make no production changes during this assignment.

## Completion evidence

The initial handoff phase is complete only when Codex provides:

- Repository inventory
- Reproducible build results
- Security and privacy findings
- Database and authorization findings
- Recoverability assessment
- Prioritized backlog
- Proposed authoritative repository structure
- Staging test plan
- Explicit list of unresolved owner decisions
