# Provider preview custody record

On 2026-12-11 UTC the recovery session downloaded the original GitHub Actions ZIPs from ihgzly/providers. Both were named ihgzly-provider-preview. Each local name includes the run number to prevent collisions.

| GitHub run | Artifact ID | Source commit | Bytes | GitHub expiry UTC |
| --- | --- | --- | --- | --- |
| [48857092357](https://github.com/ihgzly/providers/actions/runs/48857092357) | 16562310770 | `e77bbbd3d589f9502c6fbfbcfab762bab4d4ca78` | 1928163 | 2026-12-18T19:22:28Z |
| [48866541166](https://github.com/ihgzly/providers/actions/runs/48866541166) | 16564188959 | `3d94b62bcd3b1e7ed241582ddeedf122592c430e` | 1934203 | 2026-12-18T20:16:25Z |

## Verification

Both downloaded lengths matched GitHub metadata. SHA-256 matched the values recorded in the [baseline](README.md) and the fresh metadata. The copies in the custody directory passed a second checksum comparison. Save this block as SHA256SUMS beside the original ZIPs and run `sha256sum -c SHA256SUMS`.

```text
2151105d4fd42642fdb68f9b31addb388ca2247164b6bc9bfdb95ae9061b0b40  provider-48857092357.zip
4894f13aefd372a9a8367d60d4bcc1a278efa564026ed85ec816c8ddf3b12bab  provider-48866541166.zip
```

Both passed `unzip -tq` with four entries each. Each contained a permissions report, debug APK, Android test APK and release AAB. Both permission reports listed INTERNET. No package was installed, signed, published or executed. Archive integrity alone does not establish binary safety or signing provenance.

## Custody and limits

The restricted cloud workspace directory `private-recovery/provider-2026-12-11/` holds both ZIPs and SHA256SUMS outside Git. Directory mode 0700, file mode 0400. Working copies on the same machine share its retention risk. No download URLs, credentials or binaries are in this repository.

Keep R05 open until durable restricted retention is verified. Recheck the two hashes after any transfer. The Customer and HostM archives are separate items due December 25.
