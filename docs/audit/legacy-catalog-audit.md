# Legacy catalog audit — v3 to v4

Source tree: `main` @ `1944ace` (`lib/data.dart`).
Generated: 2026-12-10.

## Verdict

| Total | Kept | Rejected |
| ---: | ---: | ---: |
| 742 | 0 | 742 |

Every legacy entry is rejected with reason `missing_source`: the v3 `Gun` model stores no source document (publisher, title, edition, page, URL, access date, licence status). Under the v4 provenance policy an unsourced entry cannot enter the catalog, even when its values look plausible.

The full keep/delete list is in `legacy-catalog-audit.csv` (one row per entry); the machine-readable report is `legacy-catalog-audit.json`.

## By category

| Category | Total | Kept | Rejected |
| --- | ---: | ---: | ---: |
| 手枪 | 116 | 0 | 116 |
| 步枪 | 371 | 0 | 371 |
| 精确射手步枪 | 77 | 0 | 77 |
| 狙击步枪 | 87 | 0 | 87 |
| 反器材步枪 | 18 | 0 | 18 |
| 冲锋枪 | 7 | 0 | 7 |
| 机枪 | 48 | 0 | 48 |
| 霰弹枪 | 18 | 0 | 18 |

## Data-quality flags (informational)

| Flag | Entries |
| --- | ---: |
| `no_image` | 734 |
| `no_twist` | 423 |
| `unverified_price` | 300 |
| `multi_caliber_options` | 31 |

## What v4 does instead

- Starts from a small, re-sourced set (one GLOCK 17 Gen5 entry in this build) and grows only from manufacturer, SAAMI/CIP or other licensable documents.
- Rejects a seed record at import time when its `source_ids` are empty, unresolved, or point at a prohibited/unknown licence.
- Stores facts plus provenance only; no manual tables are mirrored and no load data is reproduced without permission.

