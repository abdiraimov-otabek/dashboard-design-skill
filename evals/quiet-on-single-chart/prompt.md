---
description: Negative trigger. A single matplotlib line chart is not a dashboard screen, so the skill should stay quiet.
tags: [trigger, negative]
max_turns: 6
allowed_tools: [Read, Glob, Grep, Skill]
---

Here is a CSV:

```
date,signups
2026-11-01,14
2026-11-02,19
2026-11-03,11
2026-11-04,23
2026-11-05,17
```

Write a short Python script that uses matplotlib to plot signups over time as one line chart. Reply with the script
only; don't create files.
