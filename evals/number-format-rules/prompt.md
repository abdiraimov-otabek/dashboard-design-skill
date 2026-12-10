---
description: Does following the skill produce a number formatter that obeys its own rules (truncate, never round up; "—" for missing data)?
tags: [rules, numbers]
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

I'm building the revenue KPI tile for a dashboard in TypeScript. Write the formatting functions the tile should use
for (a) the big dollar number in compact form and (b) a share-of-total percentage. Don't create files; put the code
in your reply.

Then, under the code, list exactly the string your functions return for each of these inputs:
- dollars: 999999
- dollars: null (the API returned no value)
- dollars: NaN
- share: 0.0004 (meaning 0.0004%)
