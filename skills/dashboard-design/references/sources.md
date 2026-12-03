# Sources (what each is the best example of)

Studied October 2026; summaries in our own words. No affiliation with any product listed. Revisit the live ones
before a big redesign — they change.

## Books and research

Studied October 2026 through the authors' own published papers and specifications, and reputable summaries of the
books; the books themselves were not reproduced. Their rules live in [perception.md](perception.md).

- **Stephen Few** — *Information Dashboard Design* (2006/2013): the thirteen common mistakes, single-screen
  monitoring, context for every number. Papers on perceptualedge.com: "Why Most Dashboards Fail" (2007, the
  monitoring sequence; grey display with one red flag), "Practical Rules for Using Color in Charts" (2008, nine
  rules: three intensities, one hue for quantity, no red/green pairs, no effects), "Bullet Graph Design
  Specification" (2013).
- **Edward Tufte** — *The Visual Display of Quantitative Information*: data-ink, chartjunk, the lie factor, small
  multiples; sparklines from *Beautiful Evidence*.
- **Cole Nussbaumer Knaflic** — *Storytelling with Data*: declutter, preattentive attributes used sparingly, the
  "where do your eyes go first?" test.
- **Steve Wexler, Jeffrey Shaffer, Andy Cotgreave** — *The Big Book of Dashboards*: scenarios over templates; lead
  with the answer, group related metrics.
- **Cleveland & McGill** (1984, 1985) via **Nielsen Norman Group** ("Dashboards: Making Charts and Graphs Easier to
  Understand"): position and length beat area and angle; colour for categories, not magnitude; no gauges, 3D or
  treemaps on monitoring screens.
- **Tableau eye-tracking study** (2016–2018): big numbers are seen first and early; the top gets the most time;
  attention fades along repeated elements. Vendor research, directional.
- **Lisa Charlotte Muth, Datawrapper** — "Which color scale to use": sequential vs diverging (a meaningful
  midpoint), classed vs unclassed (thresholds, readable ranges).
- **IBM Carbon** — presentation vs exploration dashboards, F-pattern priority, one colour per dataset everywhere,
  white space.
- **WCAG 2.2** — 1.4.1 (colour never alone), 1.4.11 (3:1 for data marks), 1.4.3 (text in charts), 1.1.1 (a text
  alternative per chart).

## Apple (WWDC sessions: transcripts, and key frames captured from the videos)

- **Design an effective chart** (WWDC22) — marks chosen with real data; fixed vs dynamic axis ranges; about four
  gridlines at intuitive steps; the takeaway in the title; large hit areas; colour balanced, distinct by name and
  never alone; spoken labels context first.
- **Design app experiences with charts** (WWDC22) — when to chart (change over time, part of a whole, comparison);
  macro / meso / micro summaries as tappable stats; glance → interactive → expanded with continuity; familiar
  forms, deliberate differences. Its advice to describe every chart in a full sentence is moved here into the
  title's number and the tooltip, to keep screens wordless.
- **Bring accessibility to charts in your app** (WWDC21) — charts as navigable containers, audio graphs through
  `AXChartDescriptor`, interval grouping for large series, red/green and blue/yellow pairs to avoid.
- **Writing for interfaces** (WWDC22) — purpose, anticipation, context, empathy; let visuals carry meaning; specific
  action labels; empty states that guide; errors with a fix; a word list; localisation.
- **Explore pie charts and interactivity in Swift Charts** (WWDC23) — pies for casual part-to-whole, donut centre
  label, selection dimming, scrollable long series.
- **Bring Swift Charts to the third dimension** (WWDC25) — 3D only for truly three-dimensional data explored by
  rotation, where shape matters more than values.

## Designers

The 2026 study of 64 dashboard posts by designers on X (Marcel Kargul, Sajibur Rahman, Sujon, ln_dev7, Toby Belhome,
Salung Prastyo, Bagus Fikri and others), with counts and what to steal: [inspiration.md](inspiration.md).

- **Marcel Kargul** (Kargul Studio; x.com/marcelkargul) — a body of shipped dashboard work: light grey pages with
  white cards, a toolbar of pills, KPI cards with a monochrome icon square and a one-word baseline, heatmaps of
  rounded number pills, ring charts with the value in the centre and a % legend (for one share, not as gauges),
  pastel stacked bars with solid caps, dark tooltips with one big value, segmented pills for parts of a total. The
  clearest example of "the page speaks for itself".

## Analytics products (live demos)

- **Plausible** — plausible.io/plausible.io — the reference for selected-tile fill, grouped date menu with
  keyboard letters, compare in the date menu, calm single-hue chart, tooltip with both periods.
- **Fathom** — usefathom.com/demo — two-month range picker with presets rail and soft band; dotted incomplete day;
  "+ Add comparison" chip; events table with conversion rate and value columns.
- **Simple Analytics** — simpleanalytics.com/simpleanalytics.com — big light numerals, grey 0% deltas, preset pills
  above the calendar, timezone footer.
- **DataFast** — datafa.st (public demo and a trial account) — revenue bars on a right $ axis over visitors,
  source logos on sale spikes, plain-sentence Insights page (visits/days/hours to purchase, weekday×hour heatmap),
  "Now" range, suggested filter chips, sample data under empty-state overlays, "Set up with AI" copyable prompt,
  3D realtime globe, Goal/Funnel/User/Journey tabs. Case study: [case-study-datafast.md](case-study-datafast.md).
- **Pirsch** — pirsch.pirsch.io — compare menu (previous period, year over year, match day of week); list bars as
  a thin underline. Also a live example of native date inputs looking unfinished.
- **Vemetric** — app.vemetric.com/public/snappify.com — tile swatch doubling as chart legend; multi-metric overlay.
- **OpenPanel** — demo.openpanel.dev — mini bar chart per tile, natural-language filter box.
- **GoatCounter** — sparkline plus delta per row.
- **Matomo** — compare checkbox and Apply inside the period popover (otherwise dated and dense).
- **Databuddy, Cabin, Counter.dev, Swetrix, PostHog, Umami, Mixpanel** — secondary examples (preset strips,
  stacked bars, error states, percent chips).

## Revenue and SaaS

- **Baremetrics** — demo.baremetrics.com — date picker with each preset's resolved dates, "from $X" previous value
  next to the headline, MRR history row (1/3/6/12 months ago), goals bar with plain-words pacing, live money feed.
- **TrustMRR** — trustmrr.com/stats — thin 3 px line per row with % at the right; "verified" trust framing.
- **Shopify** — thin bar with value at the bar end; dotted previous-period overlay.
- **Mercury** — thin dotted-track bars in money in/out; small decimals.
- **Stripe, Lemon Squeezy, Polar, Lago, Metronome, RevenueCat, ProfitWell** — money formatting, shaded gap between
  revenue and cost (Polar), "data differs from other systems because…" honesty (RevenueCat).

## Design systems

- **Tremor** — KPI cards, area chart conventions (its BarList uses the tinted-row style to avoid).
- **shadcn/ui** — range calendar (pale band, solid end days), chart card header with range select.
- **Untitled UI** — presets column + two months, ring on today.
- **React Aria** — accessible DateRangePicker: grid roles, keyboard (arrows, PageUp/Down, Home/End).
- **Radix Themes** — segmented control (grey track, raised white thumb) for mode toggles.
- **Material 3, Ant, Carbon, Atlassian, Mantine** — typed-date switches, masked inputs, chart anatomy checklist.
- **Apple HIG (charts)** — emphasise the one series that matters; no decoration.

## Galleries

- **SaaSFrame, Dribbble** (popular "analytics dashboard", "date range picker", "KPI cards") — good for compact
  picker patterns; also the clearest catalogue of AI-looking tells to avoid (glass, neon, 3D icons, 3-slice donuts).

## Motion references (marked.dev, 3 Dec 2026)

[marked.dev](https://marked.dev/explore?tag=data) collects short videos of real interfaces, each credited to its
maker and linked to the original post. 104 refs were studied for motion.md: all 36 tagged Data, and 68 more tagged
Chart, Table, Counter, Timeline, Status or Dashboard. The makers each pattern came from are named where it is
described. The ones that taught the most:

- **Noe** — an incident log where every chart signal opens its table; "The living balance", on balances that
  round or truncate honestly while their digits hold their place; a status icon that morphs between states.
- **M A L** — cash-flow and asset cards where hovering a bar swaps the card's headline to that day.
- **Lorenzo Cabra** — an expenses ring filled from its legend (the most liked Data ref); a context meter with its
  cap and a Compact action.
- **Flo** — a usage chart whose tooltip breaks each day down by tool; a context window on a dot grid; agent trees
  and run cards.
- **Charles Postiaux** — a deploy log that condenses into a segmented duration bar ending on "Live".
- **Max Podgorski** — the floating bulk-action bar; an activity feed that adds entries one by one.
- **Zafar Ismatullaev** — a trace waterfall with a toggle that redraws waiting time to scale.
- **Chloé** — TabularTimer: the same clock in proportional and tabular figures, side by side.
- **pablo, Kevin** — status indicators with a distinct shape per state.

## Designers on X (searched 9 Nov 2026, top posts for "dashboard design" and "saas dashboard ui")

The strongest recent dashboards came from a small group posting finished screens, not templates. Look at their
live posts before a redesign; summaries are in our own words.

- **Akanksha (@uiakanksha_), "Meridian"** (9 Nov 2026) — nested target tiles with tick
  bars, stat strip with delta pills, hatched MRR movement bars, one teal area chart with a dark tooltip, grouped
  sidebar (Analytics / Planning / Workspace) with a "3/4" count on Targets. The reference for the target-tile
  pattern in components.md.
- **Marcel Kargul (@marcelkargul, Kargul Studio)** — "this is the perfect dashboard design" (Oct 2025, 1.2K likes,
  116K views): wallet cards with tick bars, purple/orange/green bars for impact, "This Month / 60D / 90D" segmented
  ranges. Also released a free Figma file of his dashboards (Oct 2026) to study spacing, type and layout.
- **rico (@_heyrico, ace design)** — "Dashboard design cheatsheet" (Feb 2026): 14 px base text, 16 px icons,
  1 / 1.2 / 1.5 strokes, medium over semibold. His dashboards pair a dark sidebar with the same tick bars.
- **Augustas (@AugustasDesign)** — design behind shadcn-based open-source layout "square-ui" (LN, @ln_dev7); a
  free Figma file and a working Next.js build exist for it.
- **Josh tried coding (@joshtriedcoding)** — borrows a small interaction from the Cloudflare dashboard that, in his
  words, makes the UI feel much better; replies compare it to Vercel's sidebar peek. Detail work, not layout.

What these share (and the skill now says): quiet light surfaces and hairlines, big numbers with their goal beside
them, thin ticked bars instead of fat solid ones, one chart in one hue, deltas as small pills, 14 px type.
What to distrust in the same results: "perfect dashboard" and "designers charge $5,000" posts with no live product,
AI-generated multi-page demos, and neon/glass concepts that rack up likes but break the honesty rules.
