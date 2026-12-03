# Motion and interaction: what moves on a dashboard, and why

A study of the motion references on [marked.dev](https://marked.dev/explore?tag=data) (3 December 2026): every ref
tagged Data (36), plus the refs tagged Chart, Table, Counter, Timeline, Status or Dashboard that were not already
in it (68), 104 in all, each a short video of a real interface with its maker credited. Each was watched as a
frame and read from its description; counts below are "refs that do it / 104".

Use this file when a dashboard needs hover, live numbers, drill-through, panels, bulk actions or any animation, and
when a critique asks "does this feel good to use?". The static rules still win: motion never moves a problem out of
the first glance, never makes a number disagree, and never adds a sentence.

## The rule: motion has a job

Every movement on a dashboard does one of three jobs. Anything else is decoration, and decoration is noise on a
screen people monitor.

1. **Show what you point at**: a hovered bar lights, its value takes the headline, a legend chip fills its arc.
2. **Show that a value changed**: a number rolls to its new value, a status icon changes shape, a new row arrives
   tinted and fades to normal.
3. **Show where something went**: a chart bar opens its table, a row opens a panel beside the list, ticked rows
   bring up a bulk bar.

Corollaries:

- **The first glance never waits.** On load, every number is already final. No count-up, no bars growing from zero,
  no charts drawing in. Animate only changes that happen after load: live data, a filter, a user action. A count-up
  on load also breaks screenshot QA (a capture lands mid-count).
- **Still until something changes** (the Quiet leading word, applied to time). Nothing loops, pulses or shimmers on
  a settled screen; the one exception is the breathing dot on "Live".
- **Morph, don't redraw.** A filter or range change moves each bar and line from its old value to its new one, so
  the eye sees what changed. A chart that wipes and redraws from zero hides the comparison it exists for.
- **Reduced motion is a real setting.** Under `prefers-reduced-motion: reduce` (web) or Reduce Motion (Apple),
  every movement becomes instant or a short opacity fade. Nothing the reader needs is carried by motion alone.

## Timing

| What moves | Duration | Easing |
|---|---|---|
| Hover highlight, selected fill, legend chip | 120–150 ms | ease-out |
| Tooltip | appears at once (100 ms fade); moves between bars with no delay | ease-out |
| Headline value on scrub | instant (the number swaps, it does not count) | none |
| A number that changed (live or after an action) | 300–500 ms roll | ease-out |
| Chart morph after a filter or range change | 300–450 ms | ease-in-out |
| Status icon changing shape | 180–240 ms | ease-in-out |
| Panel or drawer opening beside a list | 240–320 ms | `cubic-bezier(.2,.8,.2,1)` |
| Bulk-action bar in and out | 180–220 ms, slide 8–12 px + fade | ease-out in, ease-in out |
| New row arriving: tint, then fade to normal | 1.2–1.5 s | linear fade |

No spring overshoot or bounce on data: a bar that overshoots its value shows a wrong number for a moment.

## Patterns worth stealing

| Pattern | Count | Makers |
|---|---|---|
| Hover a mark: it lights, the rest stay pale, its value or breakdown shows | 10/104 | M A L, Lorenzo Cabra, Flo, Akash, Babayanski, Jubayer |
| A number that changes in place: ticking live, rolling, counting | 8/104 | Noe, Chloé, Noah, Maksym Kunytsia, Maxim Kuznetsov |
| Every mark opens what it summarises (bar → table, cell → detail, row → panel) | 6/104 | Noe, Jubayer, Moyò, Charles Postiaux |
| A total with its cap and a segmented bar by category ("175.6K of 200K") | 5/104 | Lorenzo Cabra, Flo, Maxim Kuznetsov, keshav, sucodee |
| Status shown by shape as well as colour, morphing between states | 3/104 | pablo, Kevin, Noe |
| A run shown as timed steps, condensed into a duration bar and a total | 3/104 | Charles Postiaux, Elia, Zafar Ismatullaev |
| Ticked rows bring up a floating bulk-action bar | 3/104 | Max Podgorski, Kishor, Jubayer |
| One chart, several views (line ↔ bar, donut ↔ bars ↔ treemap) | 2/104 | Akash, sucodee |
| Presented over a painting, photo or fur backdrop (counted on the frames) | 18+/104 | rico, Akanksha, BOB, Bakers Studio, Samina Rehman |

Counts come from each ref's tags, description and one frame; a ref can show several patterns. Most liked in the
sample: an agent tree with running and done cards (Flo, 3.8k), a disk scanner filling a storage bar (keshav, 3.3k),
an agent run card (Elia, 2.4k), status icons in motion (Kevin, 1.1k) and the expenses ring (Lorenzo Cabra, 897).
Motion that explains a state change outdraws decoration.

### 1. Scrub the headline

A card shows a total above a quiet bar chart. Hovering a bar lights it, dims the rest further, and **swaps the
card's headline to that bar's value and date**; leaving the chart restores the total. (M A L's cash-flow and asset
cards; Akash; Babayanski with a breakdown tooltip.)

- The label swaps with the number ("12 May" replaces "Total cash flow"), so a single day never reads as the total.
- The swap is instant; only the bar highlight fades.
- Arrow keys move the selection the same way, and the headline is an `aria-live="polite"` region.
- On touch, press and drag scrubs; lifting the finger restores the total.

### 2. The breakdown lives in the tooltip

Hovering a day's bar shows what made it: the top contributors with their share, then "Other" (Flo's usage chart
splits a day by tool; Charles Postiaux's finance chat answers with a chart whose tooltip expands to transactions).
The chart stays one series; the stack appears only on demand. Five rows at most, sorted by size, same colours as
the legend.

### 3. The legend is the control

Lorenzo Cabra's expenses ring (897 likes, the most liked Data ref): hovering a category icon fills that category's
arc and swaps the centre total to its spend. Rules that keep it honest:

- The legend chip, the arc and the centre number change together; the other arcs go grey, not invisible.
- The centre names what it shows ("Food · $612"), and the total returns when the pointer leaves.
- A ring only for five or fewer parts of a whole that matter more than their exact sizes; otherwise a segmented
  bar (components.md), which takes the same interaction.

### 4. The meter with its cap

A big number with its limit as a muted suffix ("175.6K of 200K"), one segmented bar coloured by category, a chip
legend under it, and **the action on the meter** ("Compact", "Clean up", "Upgrade"). Seen on context windows
(Lorenzo Cabra, Flo), token dashboards (Maxim Kuznetsov) and disk scanners (keshav, sucodee). It is the target tile
(components.md) for anything with a hard ceiling: quotas, storage, budgets, rate limits, seats.

- The bar turns warm only past the warning line (80% unless the product has its own), never by default.
- While the meter fills live, the number rolls and the segments grow in place; a finished scan settles and stops.

### 5. Digits that hold still

- **Tabular figures** on every number that can change: a proportional clock or counter changes width every tick and
  the row twitches (Chloé's TabularTimer shows the two side by side; one CSS property fixes it).
- **Roll, don't flash**: when a value changes, each digit slides to its new value in place (Noah's pricing card
  rolls 20 → 16; Maksym Kunytsia's ruler rolls the fee as the amount moves).
- **Never show more money than exists.** A compact or rounded balance truncates toward zero: $1,299.99 shows as
  "$1.2K", never "$1.3K" (Noe, "The living balance": round or truncate, and the digits keep their place as the
  amount changes). Exact value in the tooltip, as always.

### 6. Every signal opens something

Noe's incident log is "built as a system": a bar of incident starts opens the severity table filtered to that day;
Jubayer's cohort grid zooms into the highlighted cell. A chart on a dashboard is an index into the detail:

- Clicking a bar, cell or segment filters the table below (or opens it), and the filter shows as a removable chip.
- The URL keeps the filter, so the view can be shared and the back button undoes it.
- A row opens a side panel over the list (Moyò's transfer orders, Noe's calendar event); closing it returns to the
  same scroll position and selection.

### 7. Changes arrive visibly, and politely

- A new row slides in at the top with a soft tint of the entity hue, fading to normal over about 1.5 s (Max
  Podgorski's activity feed adds entries one by one; Elia's live visitor feed).
- **Hold the order under the pointer.** While the user hovers or has focus in a ranked list or table, new data
  queues ("3 new" pill at the top) instead of reshuffling the rows they are reading.
- A status change recolours and reshapes the item where it is (Noe's calendar block recolours when its status
  changes); it does not jump to another group until the user looks away or reloads.

### 8. Status by shape, not only colour

pablo's status indicators and Kevin's status menu give each state its own geometry: a spinning arc for running, a
hollow ring for idle, a filled check for done, a dashed circle for backlog. The icon morphs between them in about
200 ms. Colour-blind readers and greyscale screenshots still tell the states apart; red and green never carry the
meaning alone (SKILL.md → Colour follows the entity).

### 9. A run condenses into its summary

Charles Postiaux's deploy log (624 likes): each step with its timestamp and duration while it runs, then the whole
run condenses into one segmented bar ending on "Live" and the total time. Elia's agent run card does the same with
a timer and a segmented progress bar. The static form of this is the trace waterfall in components.md.

### 10. The bulk bar

Ticking a row slides a floating bar up from the bottom edge with the count and the actions ("3 selected · Approve
· Export · ✕"); unticking the last row sends it away (Max Podgorski, Kishor's compute catalog, Jubayer's bulk
approve). It floats over the table, never pushes the layout, and Escape clears the selection.

### 11. Switch views in place

A segmented toggle (Line | Bar) morphs the same data into the other form without a reload, keeping the axis and the
range (Akash's "one chart, many views"). sucodee's disk cards redraw one dataset as a donut, bars and a treemap.
Offer a second view only when it answers a different question (trend vs. comparison), not as a style switch.

## Skip these

- **Count-up and grow-in on page load**: the first glance waits for an animation (see the rule above).
- **Glow, particles and moving light on data**: a glossy wave behind stock prices, glowing particle fills, a glow
  running round the screen (George; sucodee). Fine for one confirmation moment in a payment flow; noise on a screen
  people watch all day.
- **A processing glow that never ends**: Noman's AI spreadsheet (906 likes) glows while it generates, then stops
  the moment the rows land. Copy the stop as well as the glow.
- **Pulsing KPIs and looping sparklines**: a number that is not changing does not move.
- **Painted, photo and fur backdrops** (18+/104): the frame of a post, not part of the product. The same finding as
  the concept shots in inspiration.md: keep the craft, skip the backdrop.

## Code (web)

```css
/* Every number that can change */
.tnum { font-variant-numeric: tabular-nums; }

/* One switch for the whole page */
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after { transition-duration: 1ms !important; animation: none !important; }
}
```

```tsx
// Scrub the headline: hovered bar's value and date replace the total; leaving restores it.
const [i, setI] = useState<number | null>(null);
const shown = i === null ? { label: 'Total cash flow', value: total } : { label: fmtDay(days[i].d), value: days[i].v };
<div aria-live="polite"><p className="text-[13px] text-muted">{shown.label}</p>
  <p className="tnum text-[28px] font-medium">{money.format(shown.value)}</p></div>
<div className="flex h-40 items-end gap-1" onPointerLeave={() => setI(null)}>
  {days.map((d, k) => (
    <button key={d.d} aria-label={`${fmtDay(d.d)}, ${money.format(d.v)}`} onPointerEnter={() => setI(k)} onFocus={() => setI(k)}
      className={`flex-1 rounded-t-[3px] transition-colors duration-150 ${i === k ? 'bg-money' : i === null ? 'bg-money/35' : 'bg-money/15'}`}
      style={{ height: `${(d.v / max) * 100}%` }} />
  ))}
</div>
```

```tsx
// Rolling digits: each digit is a 0–9 column moved to its value. Use only for changes after load.
function Rolling({ text }: { text: string }) {          // pass the formatted string, e.g. money.format(v)
  return <span className="tnum inline-flex overflow-hidden" aria-label={text}>
    {[...text].map((c, k) => /\d/.test(c)
      ? <span key={k} aria-hidden className="inline-block h-[1lh] overflow-hidden"><span className="flex flex-col transition-transform duration-[400ms] ease-out"
          style={{ transform: `translateY(${-Number(c)}lh)` }}>{'0123456789'.split('').map(n => <span key={n}>{n}</span>)}</span></span>
      : <span key={k} aria-hidden>{c}</span>)}
  </span>;
}
```

```ts
// Compact money that never shows more than exists: $1,299.99 → "$1.2K".
const compactMoney = new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD', notation: 'compact',
  minimumFractionDigits: 0, maximumFractionDigits: 1, roundingMode: 'trunc' });
```

Morphing charts: keep each bar's element keyed by its date (not its index) so a range change transitions the same
bar's height instead of replacing it; Recharts and ECharts do this when `animationDuration` is about 400 ms and
`isAnimationActive` / `animation` is on, and their first-render animation is turned off.

## Code (SwiftUI)

- `Text(value, format: .currency(code: "USD")).monospacedDigit().contentTransition(.numericText(value: value))`
  inside `withAnimation(.easeOut(duration: 0.4))` rolls a changed number.
- Scrub: `.chartXSelection(value: $selectedDay)` (iOS 17, macOS 14) drives the headline the same way as the web
  code; nil restores the total.
- `@Environment(\.accessibilityReduceMotion)`: when true, pass `nil` as the animation.
- Status shapes: `Image(systemName:)` with `.contentTransition(.symbolEffect(.replace))` morphs between states.

## QA

Add to the screenshot protocol (qa.md): one capture mid-scrub (headline shows a day, not the total), the bulk bar
open, a panel open over a list, and the page with reduced motion on. Check that no capture lands mid-animation on
load: take the first screenshot immediately after the page settles, and every number must already be final.
