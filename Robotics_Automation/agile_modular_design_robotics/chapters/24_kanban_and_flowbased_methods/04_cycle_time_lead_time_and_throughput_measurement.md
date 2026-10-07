## Cycle Time, Lead Time, and Throughput Measurement

### Definitions and Boundaries

Precise measurement depends entirely on where the start and end boundaries are drawn on the workflow. Ambiguity in boundary definition is the most common source of inconsistent flow metrics across teams.

**Key Points**

- **Lead time**: elapsed time from when a work item is *requested* (enters the system, e.g., created in the backlog) to when it is *delivered* (reaches Done). Measures the customer-facing wait.
- **Cycle time**: elapsed time from when active work *begins* on an item (enters the first "in progress" state) to when it is Done. Measures internal process speed, excluding backlog queue time.
- **Throughput**: count of items completed per unit time (day, week, sprint). Measures delivery rate.

$$\text{Lead Time} = \text{Time}_{\text{entered Backlog}}^{-1}\big(\text{Done}\big) - \text{Time}\big(\text{Backlog entry}\big)$$



$$\text{Cycle Time} = \text{Time}\big(\text{Done}\big) - \text{Time}\big(\text{first active state entry}\big)$$

The relationship: $Lead\ Time = Queue\ Time + Cycle\ Time$, where $Queue\ Time$ is time spent in Backlog before work starts.

```mermaid
gantt
    dateFormat  YYYY-MM-DD
    title Lead Time vs Cycle Time (svg_diagram)
    section R-101
    Queue (Backlog)      :a1, 2026-09-01, 2d
    Design               :a2, after a1, 3d
    Fabrication          :a3, after a2, 6d
    Testing              :a4, after a3, 1d
```

In this example, Lead Time spans 2026-09-01 to 2026-09-12 (11 days) and Cycle Time spans the start of Design to Done (10 days); Queue Time is the initial 1-day Backlog wait.

### Boundary Selection Matters

**Key Points**

- Teams must explicitly document which states count as "start" and "end" — a common error is silently changing this definition between reporting periods, which invalidates trend comparisons.
- For robotics workflows with a Backlog → Design → Fabrication → Firmware Integration → Testing → Done pipeline, a defensible cycle-time boundary is Design-entry to Testing-exit, since Backlog reflects prioritization delay (organizational) rather than execution delay (team capacity), and post-Testing deployment/shipping delay may be logistics-bound rather than team-bound.
- Some practitioners further split "Cycle Time" into narrower sub-metrics per state (e.g., "Fabrication Cycle Time") to localize where delay accumulates, rather than relying on one end-to-end number.

### Measuring Throughput

Throughput is measured by counting Done-transitions in a fixed time window:

$$Throughput(t_1, t_2) = |\{items : \text{Done timestamp} \in [t_1, t_2]\}|$$

**Example**

Given a two-week window with the following Done timestamps: 9/1, 9/3, 9/3, 9/8, 9/10, 9/12, 9/14 → Throughput = 7 items / 14 days ≈ 0.5 items/day, or equivalently 3.5 items/week.

Throughput should be reported as a **distribution over multiple windows** (e.g., weekly counts over 12 weeks), not a single average, because a single average conceals variance that matters for forecasting:



```
Week: 1  2  3  4  5  6  7  8  9  10 11 12
Done: 3  5  2  4  6  3  1  4  5  3  4  2
```

Mean ≈ 3.5/week, but the range (1 to 6) indicates substantial variability a single-point average would hide — relevant when forecasting delivery dates for hardware milestones with hard external deadlines (e.g., a competition submission date).

### Cycle Time Distributions and Percentiles

Cycle time data is virtually never normally distributed — it is typically right-skewed, with a long tail from items that get blocked or require rework (common in physical builds awaiting parts). **Reporting a mean cycle time is therefore misleading**; percentile-based reporting is standard practice.

**Key Points**

- **50th percentile (median)**: the cycle time that half of all completed items were at or under. Represents the "typical" item.
- **85th percentile**: commonly used as a practical Service Level Expectation (SLE) — "85% of items complete within N days."
- **95th/99th percentile**: captures the tail risk, useful for identifying how bad the worst-case outlier gets.

**Example**

Given 20 completed items with cycle times (days): `1,2,2,3,3,3,4,4,4,4,5,5,5,6,6,7,8,9,12,21`

- Median (50th percentile, item 10-11 avg): 4.5 days
- 85th percentile (item 17): 8 days
- 95th percentile (item 19): 12 days

A team quoting "average cycle time is 5.4 days" masks that 1 in 20 items took 21 days — a hardware-blocked outlier that a mean obscures but a percentile table exposes.

### Cycle Time Scatterplot

The complementary visualization to the CFD for item-level (rather than aggregate) analysis: each completed item is plotted as a point, X-axis = completion date, Y-axis = that item's cycle time.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" font-family="sans-serif">
<text x="20" y="20" font-size="14" font-weight="bold">Cycle Time Scatterplot (svg_diagram)</text>
<line x1="60" y1="330" x2="600" y2="330" stroke="black" stroke-width="1.5" />
<line x1="60" y1="30" x2="60" y2="330" stroke="black" stroke-width="1.5" />
<text x="300" y="365" font-size="12">Completion Date</text>
<text x="15" y="180" font-size="12" transform="rotate(-90 15,180)">Cycle Time (days)</text>
<line x1="60" y1="120" x2="600" y2="120" stroke="#FFC107" stroke-width="1" stroke-dasharray="4" />
<text x="605" y="124" font-size="10" fill="#FFC107">85th %ile</text>
<line x1="60" y1="220" x2="600" y2="220" stroke="#4CAF50" stroke-width="1" stroke-dasharray="4" />
<text x="605" y="224" font-size="10" fill="#4CAF50">50th %ile</text>
<circle cx="90" cy="290" r="4" fill="#03A9F4" />
<circle cx="130" cy="250" r="4" fill="#03A9F4" />
<circle cx="150" cy="230" r="4" fill="#03A9F4" />
<circle cx="180" cy="260" r="4" fill="#03A9F4" />
<circle cx="210" cy="200" r="4" fill="#03A9F4" />
<circle cx="240" cy="130" r="4" fill="#03A9F4" />
<circle cx="270" cy="240" r="4" fill="#03A9F4" />
<circle cx="300" cy="90" r="4" fill="#FF5722" />
<circle cx="330" cy="210" r="4" fill="#03A9F4" />
<circle cx="360" cy="270" r="4" fill="#03A9F4" />
<circle cx="400" cy="180" r="4" fill="#03A9F4" />
<circle cx="430" cy="60" r="4" fill="#FF5722" />
<circle cx="460" cy="230" r="4" fill="#03A9F4" />
<circle cx="500" cy="250" r="4" fill="#03A9F4" />
<circle cx="540" cy="200" r="4" fill="#03A9F4" />

<text x="300" y="105" font-size="9" fill="`#FF5722`">outlier</text>

<text x="430" y="45" font-size="9" fill="`#FF5722`">outlier</text>

</svg>

**Key Points**

- Points clustering near the bottom with a low, tight band indicate predictable flow
- Outliers (orange) above the 85th percentile line warrant individual root-cause investigation — commonly a blocked/waiting state (e.g., long-lead-time component) rather than an execution problem
- A rising trend of points over time (later items taking longer) indicates degrading flow, a leading indicator that WIP is climbing or a bottleneck is emerging before it becomes visible on a CFD

### Aging WIP Chart (Complementary Real-Time View)

Unlike cycle time scatterplots, which only show *completed* items, an aging chart shows items **currently in progress**, plotting each against how long it has already been active, overlaid against the historical percentile lines. This surfaces at-risk items before they finish, which is operationally more useful for intervention than retrospective cycle-time analysis.

**Example**

If the 85th percentile cycle time is 8 days and an in-progress Fabrication item is already at day 11 with no completion in sight, the aging chart flags it immediately, whereas it would not appear in a cycle-time scatterplot until it eventually completes (possibly at day 25).

### Measurement Pitfalls

**Key Points**

- **Stopped-clock items**: an item paused (e.g., waiting on a supplier) but left in an "active" state inflates cycle time attribution to that state unless explicitly tracked with a separate Blocked sub-state.
- **Reopened items**: rework that sends an item backward in the workflow (Testing → Fabrication) complicates cycle time calculation; standard practice is to measure from the *original* first active-state entry to *final* Done, capturing full rework cost rather than resetting the clock.
- **Non-representative sample size**: percentile estimates from fewer than ~15-20 completed items are statistically unreliable for forecasting purposes. [Inference: this threshold is a common practitioner heuristic rather than a rigorously derived statistical minimum, and actual reliability depends on the underlying variance of the process.]
- **Survivorship bias in throughput**: counting only completed items ignores cancelled or abandoned items, which can understate the true resource cost of the backlog.

### Forecasting with Cycle Time and Throughput Data

Two standard Monte Carlo–style forecasting approaches build directly on these metrics:

1. **How long will N items take?** — Resample historical weekly throughput values (with replacement) repeatedly, summing until reaching N items, to build a probability distribution over completion dates.
2. **How many items finish by date D?** — Resample historical weekly throughput values repeatedly, summing over the number of weeks until D, to build a probability distribution over item counts.

Both rely on the empirical throughput distribution rather than an average, directly reusing the variance captured in the weekly throughput measurements above. This is generally more reliable than deterministic estimation-based forecasting for flow-based systems, since it captures real historical variability instead of assuming a fixed velocity. [Inference: reliability depends on the historical window being representative of future conditions — e.g., a supply chain disruption not reflected in the sampled history will not be captured.]

**Next Steps**

- Monte Carlo forecasting implementation for delivery-date probability distributions
- Service Level Expectations (SLEs) and how to set them from percentile data
- Blocked-time and waiting-time sub-state tracking
- Aging WIP charts as a real-time complement to cumulative flow diagrams
- Little's Law as the formal link between WIP, cycle time, and throughput