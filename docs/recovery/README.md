# IhgZly recovery evidence · 11 December 2026

**Decision for review.** Use IHGZLYHUB to consolidate reviewed work in small pull requests. Preserve both legacy repositories. Start with access controls and a staging booking workflow. There were no publicly listed providers or published services at inspection.

This inventory adds documentation only. It follows [AGENTS.md](../../AGENTS.md) and the [engineering handoff](../CODEX_HANDOFF.md). See the [component map](component-map.md) for dependencies and the [risk register](risk-register.md) for acceptance criteria. No code import, release, data migration or production change is included.

## Source snapshots

Git trees inspected on 11 December. Links pin the exact revisions. Use the IDs below when comparing overlapping recovery work. The default branches alone omit both modern Android candidates.

| ID | Repository and branch | Evidence |
| --- | --- | --- |
| H | [IHGZLYHUB / codex-handoff-2026-12-11](https://github.com/ihgzly/IHGZLYHUB/tree/ed635638e16d4af7f3f9944f5f30b738cea015b5) | Five files including instructions and handoff. No application or build files. |
| L | [apk / master](https://github.com/ihgzly/apk/tree/e10418b52648f3bb26e288dbdbf5bf71d93b2266) | Legacy SDK 29, Gradle 6.1.1 and bundled libraries. Use for workflow history only. |
| P0 | [providers / master](https://github.com/ihgzly/providers/tree/567f4918330d27c2bbf9233b63b2a7da66fbc008) | README only. |
| C | [apk / recovery/modern-android-client](https://github.com/ihgzly/apk/tree/f0bc57220355293b3c0f57174868edfdb1da768f) | modern-client, hostm-site, database, tests and RECOVERY_STATUS.md. |
| P | [providers / recovery/provider-android](https://github.com/ihgzly/providers/tree/32efea7b87c45e59ff988ccd426cab1657340396) | Android app, onboarding, activation, inbox and transition SQL with regression tests. |
| A | [apk / recovery/admin-control-plane](https://github.com/ihgzly/apk/tree/e8d18a73d46669a5954395e305ab38940186b4be) | hostm-site/admin and database/ihgzly-admin-control-plane.sql. |
| S | [apk / staging/restaurant-fulfillment](https://github.com/ihgzly/apk/tree/38c76c663d57f3cf51844fb10621172e3185d1a7) | Restaurant SQL, browser ordering and staging workflow. |
| M | [providers / staging/native-restaurant-provider](https://github.com/ihgzly/providers/tree/c149cd15aeab4543c3137e42f099bfdad755c89c) | Native pickup candidate and RestaurantProviderApiTest.java. |
| D | [apk / recovery/future-product-architecture](https://github.com/ihgzly/apk/tree/f1caf522f600e39cb4437b08b108eb622f38743d) | docs/IHGZLY_FUTURE_PRODUCT_ARCHITECTURE.md records bilingual, accessibility and operational goals. |

No branch heads were returned for ihgzly/ihgzly. The separate alertdna project is excluded. No original backend backup or iOS project was established from these sources. The handoff reports loss of the original backend.

## Connected services and checks

These are dated observations from the read-only assessment. Recheck before relying on live state.

- **Supabase staging, Ihgzly new.** PostgreSQL 17.12 reported healthy. The migration list contained 31 entries. All 18 public tables had row-level security (RLS) enabled. The policy catalog showed 25 policies across 17 tables. The legacy route inventory contained 69 entries. Two active Edge Functions, `ihgzly-compat` and `ihgzly-mobile-v1`, reported JWT verification enabled. A route inventory alone cannot establish endpoint behavior.
- **Authorization.** Security advisors flagged 20 authenticated-callable security definer functions, leaked-password protection and no direct policies on `ihgzly_provider_applications`. The last may be deliberate if access is procedure-only. The zero-argument `public.ihgzly_admin_overview()` in the admin design was absent from staging. Role enforcement remains untested.
- **Operations.** Aggregate counts showed one demo account, five catalog items, zero published items and zero listed providers. Log counts confirmed recent activity only. No conclusions about incidents or reliability follow from those counts.
- **Vercel.** The handoff deployment `dpl_a4NvjvsT9i2fQYwQdTFMo4DZCW9X` for ihgzly-web reported READY. Seven source paths were listed. The connector truncated both page components and style.css. No lockfile appeared in that listing. The handoff reports no Git link. Reconfirm project linkage and route ownership before consolidation.
- **Local checks.** In an isolated directory with only the recovered package manifest, Node 24.22.3 and npm 11.19.1 resolved dependencies using `npm install --package-lock-only --ignore-scripts --no-audit --no-fund`. This produced a new resolution, with no proof of deployed version parity. Node syntax checks passed on eight C website scripts and A's admin app.js. Full Next.js and Android builds, PHP behavior and device tests remain outstanding. The local Android SDK and matching toolchain were unavailable.

## Historical CI and expiring artifacts

GitHub returned successful Customer build and privacy jobs, Provider build and launch jobs, and HostM routes checks for runs 48854253939, 48857092357, 48866541166 and 48867384202. These results belong to earlier checkpoints. Rebuild each selected revision before acceptance.

Selected GitHub Actions archive metadata below records UTC expiry and SHA-256. Both Provider previews were [downloaded and verified](provider-preservation.md). Confirm durable backup before **18 December 2026 at 19:22 UTC**. Customer and HostM archives remain unverified.

| Run | Artifact | Expiry (UTC, 2026) | GitHub archive SHA-256 |
| --- | --- | --- | --- |
| [48857092357](https://github.com/ihgzly/providers/actions/runs/48857092357) | ihgzly-provider-preview | Dec 18 19:22:28 | `2151105d4fd42642fdb68f9b31addb388ca2247164b6bc9bfdb95ae9061b0b40` |
| [48866541166](https://github.com/ihgzly/providers/actions/runs/48866541166) | ihgzly-provider-preview | Dec 18 20:16:25 | `4894f13aefd372a9a8367d60d4bcc1a278efa564026ed85ec816c8ddf3b12bab` |
| [48854253939](https://github.com/ihgzly/apk/actions/runs/48854253939) | ihgzly-customer-unsigned-bundle | Dec 25 19:12:03 | `20c9e545fcd8ec2ce3ec8b1fabda33ae0ac1ee8b0127e85e4894ac64322e93df` |
| [48867384202](https://github.com/ihgzly/apk/actions/runs/48867384202) | ihgzly-hostm-verified | Dec 25 20:18:50 | `bc160f91a3ae66ac222a0e2c247e7090babbb2a383af1564134f7e9284637940` |

## Reproduction and next action

1. In a read-only clone for each source, run `git ls-tree -r --name-only <linked-sha>`. Inspect individual files with `git show <linked-sha>:<path>`. Pipe each HostM JavaScript file to `node --check --input-type=module`.
2. Compare the linked run jobs and artifact metadata with the table. Record any expiry or mismatch. Keep binaries and sensitive evidence outside Git.
3. On staging only, compare migration, function, advisor and table listings. Count public policies with `SELECT count(*), count(DISTINCT tablename) FROM pg_policies WHERE schemaname = 'public';`. Check the admin dependency with `SELECT to_regprocedure('public.ihgzly_admin_overview()');`. Record aggregates only.
4. Preserve expiring evidence in approved restricted storage. Review the [Phase 1 staging results](phase-1.md) before importing executable components.
