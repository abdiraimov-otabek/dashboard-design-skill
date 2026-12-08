# SwiftUI (iOS, iPadOS, macOS)

The rules in SKILL.md and the patterns in components.md hold on every platform. This file maps them to SwiftUI and
Swift Charts, and replaces the browser QA with a simulator one. Targets iOS 17 / macOS 14 and later.

## Tokens

- Colours live in the asset catalog with Any and Dark appearances: `Accent` (traffic, people, selection), `Money`
  (revenue), `Warn` (below threshold), `Up`, `Down`. Everything else is semantic: `.primary`, `.secondary`,
  `.tertiary`, separators from `Color(.separator)` (iOS) / `Color(nsColor: .separatorColor)` (macOS).
- Tints are the token with opacity: selection `Color.accentColor.opacity(0.06)`, range band `.opacity(0.10)`,
  share-bar track `.quaternary`.
- Numbers: `.monospacedDigit()` on every changing value; text styles (`.title`, `.headline`, `.caption`) so Dynamic
  Type works, never fixed point sizes for text.

## Numbers

```swift
extension Double {
    var compact: String { formatted(.number.notation(.compactName).precision(.fractionLength(0...1)).rounded(rule: .towardZero)) } // 1.2K; 999,999 → 999.9K, never 1M
    var usd: String { formatted(.currency(code: "USD").precision(.fractionLength(0))) }
    /// Share of a total in percent: never "0.0%" for a real but tiny share. Locale-aware ("0,5 %" in French).
    var share: String {
        func percent(_ v: Double, _ digits: Int) -> String {
            (v / 100).formatted(.percent.precision(.fractionLength(digits)).rounded(rule: .toNearestOrAwayFromZero))
        }
        return self == 0 ? percent(0, 0) : self < 0.1 ? "<" + percent(0.1, 1) : percent(self, self < 0.95 ? 1 : 0)
    }
}
```

The delta rule is the same as the web one: no previous value → nothing; previous under ~5 → "was 1" in
`.secondary`; otherwise a signed percentage in `Up` / `Down`, `±0%` in `.secondary`.

## KPI tile and the selected fill

```swift
struct KPITile: View {
    let label: String, value: String, explain: String, delta: Text?, series: [Double]   // delta: "▲ 13% vs Sep"
    let selected: Bool, money: Bool
    var tint: Color { money ? Color("Money") : .accentColor }
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack { Text(label).fontWeight(selected ? .medium : .regular); Spacer(); delta }.font(.subheadline)
            Text(value).font(.title.weight(.semibold)).monospacedDigit().foregroundStyle(selected ? .primary : .secondary)
            Sparkline(values: series, color: selected ? tint : .secondary)   // same window as the main chart
        }
        .padding(12)
        .background(selected ? tint.opacity(0.06) : .clear, in: .rect(cornerRadius: 12))
        .overlay { if selected { RoundedRectangle(cornerRadius: 12).strokeBorder(tint.opacity(0.22)) } }
        .contentShape(.rect)
        .help(explain)                                  // the explanation is a tooltip, never a sub-line
        .accessibilityHint(explain)
        .accessibilityAddTraits(selected ? [.isButton, .isSelected] : .isButton)
    }
}
```

Tiles sit in one container divided by hairlines (`Divider()` between them), not as separate floating cards.

## Charts (Swift Charts)

```swift
Chart {
    ForEach(previous) { p in                                     // the period before: grey, dashed, behind
        LineMark(x: .value("Day", p.day), y: .value("Value", p.value), series: .value("Period", "Before"))
            .foregroundStyle(.gray.opacity(0.6)).lineStyle(StrokeStyle(lineWidth: 1.5, dash: [4, 3]))
    }
    ForEach(current) { p in
        AreaMark(x: .value("Day", p.day), y: .value("Value", p.value), series: .value("Period", "Now"))
            .foregroundStyle(.linearGradient(colors: [tint.opacity(0.15), tint.opacity(0)], startPoint: .top, endPoint: .bottom))
        LineMark(x: .value("Day", p.day), y: .value("Value", p.value), series: .value("Period", "Now"))
            .foregroundStyle(tint).lineStyle(StrokeStyle(lineWidth: 2))
    }
    if let day = selectedDay {                                   // hover / scrub hairline with the value
        RuleMark(x: .value("Day", day)).foregroundStyle(.secondary.opacity(0.4))
            .annotation(position: .top, overflowResolution: .init(x: .fit, y: .disabled)) { Tooltip(day: day) }
    }
}
.chartYScale(domain: 0...ticks.last!)                            // ticks = niceTicks(max), ported from snippets.md
.chartYAxis { AxisMarks(position: .leading, values: ticks) { AxisGridLine(); AxisValueLabel() } }
.chartXAxis { AxisMarks(values: .automatic(desiredCount: 6)) }
.chartXSelection(value: $selectedDay)
```

- Round ticks: pass explicit `values:` from a ported `niceTicks`; `.automatic(desiredCount:)` alone can still land
  on odd values.
- Today's incomplete bucket: draw the last segment as its own `LineMark` series with `dash: [2, 3]`.
- Revenue view: `BarMark` for money on a second scale reads well; keep the visitors line on top.
- Sparkline: the same `Chart` with `.chartXAxis(.hidden)`, `.chartYAxis(.hidden)`, height ~32, no area or a faint one.
- Accessibility: give marks `.accessibilityLabel` / `.accessibilityValue`, or a full `.accessibilityChartDescriptor`
  so VoiceOver users get Audio Graphs.

## Ranked list with a slim share bar

```swift
HStack(spacing: 10) {
    icon.frame(width: 16)
    Text(name).lineLimit(1)
    Spacer()
    Text(count, format: .number).monospacedDigit()
    Text(sharePercent.share).font(.caption).foregroundStyle(.secondary).frame(width: 44, alignment: .trailing)
}
.padding(.vertical, 8)
.overlay(alignment: .bottom) {
    GeometryReader { g in
        Capsule().fill(.quaternary)
            .overlay(alignment: .leading) { Capsule().fill(tint.opacity(0.75)).frame(width: max(2, g.size.width * barFraction)) }
    }
    .frame(height: 3)
}
```

## Heatmap (classes × days)

```swift
Grid(horizontalSpacing: 6, verticalSpacing: 6) {
    ForEach(rows) { row in
        GridRow {
            Text(row.name).font(.subheadline.weight(.semibold)).foregroundStyle(.secondary).help(row.owner)
            ForEach(row.cells.indices, id: \.self) { i in
                if let rate = row.cells[i] {
                    Text("\(Int(rate.rounded()))").font(.caption.weight(.semibold)).monospacedDigit()
                        .frame(maxWidth: .infinity, minHeight: 34)
                        .background(tierFill(rate), in: .rect(cornerRadius: 9))
                        .foregroundStyle(.primary)                         // never accent text on an accent tint
                        .underline(rate < 85)                              // non-colour cue for the problem tier
                } else {                                                   // not marked: the cell is the action
                    Button { remind(row) } label: { Image(systemName: "bell").frame(maxWidth: .infinity, minHeight: 34) }
                        .buttonStyle(.plain).foregroundStyle(Color("Warn"))
                        .overlay(RoundedRectangle(cornerRadius: 9).strokeBorder(Color("Warn"), style: StrokeStyle(lineWidth: 1.5, dash: [4, 3])))
                        .accessibilityLabel("\(row.name): not marked. Remind \(row.owner)")
                }
            }
        }
    }
}

func tierFill(_ rate: Double) -> Color {                                   // intensity grows toward the problem
    rate >= 95 ? .accentColor.opacity(0.07) : rate >= 90 ? .accentColor.opacity(0.15)
        : rate >= 85 ? .accentColor.opacity(0.26) : Color("Warn").opacity(0.30)
}
```

## Bullet graph

```swift
Chart {
    ForEach(ranges.indices.reversed(), id: \.self) { i in                // good (light) behind, poor (dark) in front
        BarMark(xStart: .value("From", 0), xEnd: .value("To", ranges[i]), y: .value("Metric", label), height: .ratio(1))
            .foregroundStyle(.primary.opacity([0.40, 0.25, 0.10][i]))
    }
    BarMark(xStart: .value("From", 0), xEnd: .value("Value", value), y: .value("Metric", label), height: .ratio(0.33))
        .foregroundStyle(.primary)
    RuleMark(x: .value("Target", target)).foregroundStyle(.primary).lineStyle(StrokeStyle(lineWidth: 2))
}
.chartXScale(domain: 0...max).chartYAxis(.hidden).frame(height: 28)
```

## Selection, scrolling, donut

```swift
Chart(days) { d in
    BarMark(x: .value("Day", d.date, unit: .day), y: .value("Sales", d.sales))
    if let selected, Calendar.current.isDate(d.date, inSameDayAs: selected) {
        RuleMark(x: .value("Selected", selected, unit: .day))
            .foregroundStyle(.gray.opacity(0.3)).zIndex(-1)
            .annotation(position: .top, overflowResolution: .init(x: .fit(to: .chart), y: .disabled)) {
                ValuePopover(day: d)                           // big exact value, muted date line
            }
    }
}
.chartXSelection(value: $selected)                             // hover on macOS, touch on iOS
.chartScrollableAxes(.horizontal)                              // a year of days scrolls; 30 are visible
.chartXVisibleDomain(length: 3600 * 24 * 30)
```

Donut, when one share is the point: `SectorMark(angle:, innerRadius: .ratio(0.618), angularInset: 1.5)`
with `.cornerRadius(5)`, the headline value centred through `chartBackground` and the plot frame, and unselected
sectors at `.opacity(0.3)` under `chartAngleSelection`.

## Accessibility

- Swift Charts gives every mark an accessibility element and an audio graph; set `.accessibilityLabel` /
  `.accessibilityValue` per mark, context first and spelled out ("June 1", "36 pancakes").
- Custom charts adopt `AXChart` and return an `AXChartDescriptor`: title, a one- or two-sentence summary, axis
  descriptors with a `valueDescriptionProvider` that adds units, and one `AXDataSeriesDescriptor` per series
  (`isContinuous: true` for lines).
- Read `@Environment(\.accessibilityDifferentiateWithoutColor)` (add shapes), `\.colorSchemeContrast` (stronger
  colours) and `\.accessibilityReduceTransparency`.

## Date range

- A `Menu` (or `Picker` with `.menu` style) of presets with a checkmark on the active one: Today, 7 / 30 / 90 days,
  12 months, Yesterday, This week, This month, Last month, then "Custom range…".
- Custom range opens a sheet (iOS) or popover (macOS) with the one-month grid from snippets.md ported to a
  `LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 0), count: 7))`: soft band between solid
  circular end days, today's dot, future days disabled, "12 days" + Apply. Two graphical `DatePicker`s for start
  and end are the acceptable fallback; `MultiDatePicker` picks separate days, not a range.
- On iPhone the sheet uses `.presentationDetents([.medium, .large])`.

## Layout

- Panels: `LazyVGrid(columns: [GridItem(.adaptive(minimum: 320), spacing: 16)])` grows columns with the window,
  the native form of "width grows with the screen" (a resizable Mac window, iPad split view).
- KPI strip: `ViewThatFits` from one row of tiles to a 2-column `Grid`; at accessibility text sizes
  (`dynamicTypeSize.isAccessibilitySize`) stack label and value vertically instead of truncating.
- iPhone navigation: a `TabView` with at most 5 tabs, or a `NavigationStack` list; never a sideways-scrolling row.
- macOS: `NavigationSplitView` sidebar + content; toolbar holds the range menu and filter.

## States

- Loading: `.redacted(reason: .placeholder)` on the real layout.
- Empty: `ContentUnavailableView` with one action, or sample data with a clear "Sample" badge.
- Stale (new range loading): keep the old content at `.opacity(0.4)` with `.allowsHitTesting(false)`; cancel or
  ignore older `Task`s (`.task(id: range)` cancels the previous one automatically).
- Error: one banner for the screen, not one per card.
- Motion: number tweens (`.contentTransition(.numericText())`) only when `accessibilityReduceMotion` is false.

## QA pass (simulator)

After every UI change: build, run, screenshot, look, fix. Before the full pass, check known totals (qa.md): a
fixed sample dataset with hand-computed answers, and an XCTest per component (tile, chart data, list rows) that
fails on a mismatch. Then the full pass:

```bash
xcrun simctl boot "iPhone 16 Pro"                                             # and a small one (iPhone SE) and an iPad
xcrun simctl ui booted appearance dark                                        # then light
xcrun simctl ui booted content_size accessibility-extra-extra-extra-large    # biggest Dynamic Type; reset to large
xcrun simctl io booted screenshot ~/Desktop/qa-iphone-dark-ax5.png
```

- Sizes: smallest iPhone, largest iPhone, iPad portrait and landscape; Mac at a narrow and a wide window
  (`screencapture -l <windowID>` or `ImageRenderer` on the view in a test).
- One pass with Increase Contrast (`xcrun simctl ui booted increase_contrast enabled`) and one with Reduce Motion
  on (Settings › Accessibility › Motion in the simulator).
- Open every screenshot and run the consistency checks and smell table from qa.md; they apply unchanged.
- `#Preview` with fixed sample data for each state (empty, tiny data, loading, error) catches most issues before
  the simulator.

## Funnel, cohorts, uptime

```swift
// Funnel: horizontal bars, widths = share of step 1; the worst drop takes the warm colour.
Chart(steps) { s in
    BarMark(x: .value("People", s.count), y: .value("Step", s.label))
        .foregroundStyle(s.id == worstStep ? Color.orange : Color.accentColor)
        .annotation(position: .trailing) { Text(s.count, format: .number.notation(.compactName)).font(.caption).monospacedDigit() }
}
.chartXAxis(.hidden)

// Cohort grid: RectangleMark per (cohort, week); future weeks are simply absent, never 0.
Chart(cells) { c in
    RectangleMark(x: .value("Week", c.week), y: .value("Cohort", c.cohort))
        .foregroundStyle(Color.accentColor.opacity(c.pct >= 40 ? 0.7 : c.pct >= 25 ? 0.4 : c.pct >= 15 ? 0.2 : 0.08))
        .annotation(position: .overlay) { Text("\(Int(c.pct))%").font(.caption2).monospacedDigit() }
}

// Uptime: one capsule per day, grey unless degraded or down.
HStack(spacing: 2) {
    ForEach(days) { d in
        Capsule().fill(d.state == .down ? Color.red : d.state == .degraded ? Color.orange : Color.secondary.opacity(0.25))
            .frame(height: 28).help("\(d.date.formatted(date: .abbreviated, time: .omitted)): \(d.note)")
    }
}
.accessibilityElement(children: .ignore).accessibilityLabel("\(name): \(pct, specifier: "%.2f")% uptime")
```

## Trace waterfall

```swift
// One BarMark per step on a shared time axis: xStart/xEnd in seconds from the run's start.
Chart(steps) { s in
    BarMark(xStart: .value("Start", s.start), xEnd: .value("End", s.start + s.duration), y: .value("Step", s.name))
        .foregroundStyle(s.failed ? Color.orange : s.isWait ? Color.secondary.opacity(0.3) : Color.accentColor)
        .annotation(position: .trailing) { Text(s.duration, format: .number.precision(.fractionLength(1))).font(.caption).monospacedDigit() }
}
.chartXAxisLabel("s")
```

Motion on Apple platforms (rolling numbers, scrub, reduced motion, status symbols): motion.md → Code (SwiftUI).
