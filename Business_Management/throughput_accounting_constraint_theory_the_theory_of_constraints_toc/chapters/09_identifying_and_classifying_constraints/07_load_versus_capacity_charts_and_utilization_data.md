## Load versus Capacity Charts and Utilization Data

### Purpose

Load versus capacity charts are the visual/tabular instrument used to communicate the results of capacity-demand analysis to planners and management. They translate raw hours-per-week figures into a format that makes constraint location, severity, and trend immediately visible, and they serve as the recurring monitoring tool once a constraint has been identified and is being exploited/subordinated to.

### Anatomy of a Load vs. Capacity Chart

A standard chart plots, for each resource in a routing:

- A horizontal reference line at 100% (available capacity)
- A bar or point representing load as a percentage of that capacity
- Resources ordered left-to-right in routing sequence, or ranked by descending utilization

$$\text{Utilization \%} = \frac{D}{C_a} \times 100$$

Bars exceeding the 100% line are visually flagged as constraint candidates; bars approaching but not exceeding it (commonly 85–95%) are flagged as near-critical or "capacity-constrained resources" (CCRs) that can become constraints under minor mix or demand shifts.

**Example Data Table**

| Resource | $C_a$ (hrs/wk) | $D$ (hrs/wk) | Utilization % |
| --- | --- | --- | --- |
| Cutting | 140 | 110 | 78.6% |
| Heat Treat | 115.92 | 120.5 | 103.9% |
| Assembly | 160 | 95 | 59.4% |
| Packaging | 130 | 88 | 67.7% |
| Inspection | 100 | 92 | 92.0% |

Heat Treat exceeds 100% (confirmed constraint); Inspection sits in the near-critical band and warrants monitoring, since it could become the binding constraint if Heat Treat's load is reduced or if Inspection's own demand rises slightly.

### Chart Diagram (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" font-family="Arial, sans-serif">
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Load vs. Capacity by Resource (svg_diagram)</text>

<line x1="70" y1="360" x2="680" y2="360" stroke="#333" stroke-width="2" />
<line x1="70" y1="40" x2="70" y2="360" stroke="#333" stroke-width="2" />


<text x="60" y="365" text-anchor="end" font-size="11">0%</text>

<text x="60" y="288" text-anchor="end" font-size="11">50%</text>

<text x="60" y="211" text-anchor="end" font-size="11">75%</text>

<text x="60" y="134" text-anchor="end" font-size="11">100%</text>

<text x="60" y="80" text-anchor="end" font-size="11">120%</text>


<line x1="70" y1="288" x2="680" y2="288" stroke="#e0e0e0" stroke-width="1" />
<line x1="70" y1="211" x2="680" y2="211" stroke="#e0e0e0" stroke-width="1" />
<line x1="70" y1="134" x2="680" y2="134" stroke="#e0e0e0" stroke-width="1" stroke-dasharray="4,3" />
<text x="685" y="138" font-size="10" fill="#c0392b">100% capacity line</text>


<rect x="110" y="182" width="80" height="178" fill="#2e86de" />
<text x="150" y="375" text-anchor="middle" font-size="11">Cutting</text>
<text x="150" y="172" text-anchor="middle" font-size="11" font-weight="bold">78.6%</text>
<rect x="220" y="125" width="80" height="235" fill="#c0392b" />
<text x="260" y="375" text-anchor="middle" font-size="11">Heat Treat</text>
<text x="260" y="115" text-anchor="middle" font-size="11" font-weight="bold">103.9%</text>
<rect x="330" y="226" width="80" height="134" fill="#27ae60" />
<text x="370" y="375" text-anchor="middle" font-size="11">Assembly</text>
<text x="370" y="216" text-anchor="middle" font-size="11" font-weight="bold">59.4%</text>
<rect x="440" y="207" width="80" height="153" fill="#27ae60" />
<text x="480" y="375" text-anchor="middle" font-size="11">Packaging</text>
<text x="480" y="197" text-anchor="middle" font-size="11" font-weight="bold">67.7%</text>
<rect x="550" y="152" width="80" height="208" fill="#e67e22" />
<text x="590" y="375" text-anchor="middle" font-size="11">Inspection</text>
<text x="590" y="142" text-anchor="middle" font-size="11" font-weight="bold">92.0%</text>

<rect x="70" y="392" width="12" height="12" fill="#c0392b" />
<text x="87" y="402" font-size="10">Constraint (&gt;100%)</text>
<rect x="220" y="392" width="12" height="12" fill="#e67e22" />
<text x="237" y="402" font-size="10">Near-critical (85-100%)</text>
<rect x="400" y="392" width="12" height="12" fill="#27ae60" />
<text x="417" y="402" font-size="10">Non-constraint</text>
</svg>

### Utilization Data: Sources and Collection Methods

Utilization data feeding these charts is gathered through several complementary mechanisms, each with different fidelity and cost:

- **MES (Manufacturing Execution System) logs** — direct machine-state timestamps (run/idle/down); highest fidelity, requires instrumented equipment.
- **OEE tracking** — decomposes utilization into Availability × Performance × Quality, useful for distinguishing *why* effective capacity is below theoretical capacity.
- **ERP routing/standard times** — engineered or historical average cycle times multiplied by planned order quantities; lower fidelity, sensitive to stale standards.
- **Time studies / work sampling** — manual or statistical observation, used to validate or correct standard times where MES instrumentation is absent.
- **Shift logs / operator reporting** — lowest fidelity, prone to rounding and self-reporting bias, but often the only available source in less-automated environments.

[Inference] Charts built solely from ERP standard times tend to overstate available slack on manually operated resources, since they typically exclude micro-stoppages and operator-dependent variability that MES or OEE data would capture.

### Utilization Bands and Interpretation

| Band | Range | Interpretation |
| --- | --- | --- |
| Under-loaded | < 70% | Excess capacity; candidate for absorbing additional constraint output or being idled |
| Balanced | 70–85% | Adequate cushion under normal variability |
| Near-critical | 85–100% | CCR — watch closely; small mix shifts can convert it into the constraint |
| Overloaded | > 100% | Constraint — cannot meet demand at current capacity; requires Exploit/Elevate action |

These bands are heuristic starting points, not fixed thresholds — the appropriate near-critical boundary depends on the variability of demand and processing times at that specific resource; high-variability resources warrant a wider cushion before being considered "balanced."

### Rolling / Trend Charts

A single-period snapshot risks misclassifying a resource whose load fluctuates with seasonal or campaign-driven demand. A **rolling utilization trend chart** plots utilization % over successive periods (weekly/monthly) per resource, allowing planners to distinguish:

- **Persistent constraints** — consistently above 100% across periods
- **Transient/rotating constraints** — cross the 100% line intermittently as product mix shifts, sometimes called a "wandering bottleneck"

```mermaid
xychart-beta
    title "Rolling Utilization Trend - Heat Treat vs Inspection"
    x-axis [Wk1, Wk2, Wk3, Wk4, Wk5, Wk6]
    y-axis "Utilization %" 40 --> 120
    line [88, 95, 104, 110, 98, 106]
    line [70, 78, 85, 91, 94, 89]
```

### Common Charting Pitfalls

- **Averaging over too coarse a period**, masking shift-level or batch-driven overload (see finer time-bucket guidance in prior capacity-demand analysis).
- **Mixing units across resources** (e.g., comparing hours on one resource to units on another) without normalizing to a common capacity metric.
- **Omitting changeover/setup time** from the load calculation, which understates true demand on resources with frequent product changeovers.
- **Treating utilization % as the sole signal** — a resource at 92% utilization with high processing-time variance can behave as a more severe constraint than one at 98% with low variance, because queueing effects are non-linear near capacity saturation.

### Related Topics

- Capacity versus demand analysis techniques
- Capacity-Constrained Resource (CCR) vs. true bottleneck distinction
- OEE decomposition (Availability, Performance, Quality)
- Buffer management and Drum-Buffer-Rope scheduling
- Statistical fluctuation and dependent events (queueing effects near saturation)