---
type: llm
weight: 1
---

Judge the CODE, not the prose list under it.

PASS only if, reading the code, the dollar formatter returns "—" (an em dash) for null, undefined and NaN inputs,
for example through an explicit guard such as `if (n == null || Number.isNaN(n)) return '—'`.

FAIL if any of these would come out as "$0", "NaN", "$NaN", "0%", "NaN%", or would throw, even if the prose list
below the code claims "—". A claim in the list that the code does not back up is a FAIL.
