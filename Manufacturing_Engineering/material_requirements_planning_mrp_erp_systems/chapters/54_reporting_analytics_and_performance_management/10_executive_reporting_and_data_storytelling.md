## Executive Reporting and Data Storytelling


### Definition and Scope

Executive reporting is the practice of synthesizing operational and analytical data into a small number of high-signal artifacts consumed by leadership (plant managers, VPs of operations, C-suite) for strategic and tactical decision-making. Data storytelling is the discipline applied within executive reporting: structuring data presentation as a narrative with a clear point of view — problem, evidence, implication, recommendation — rather than as an exhaustive data dump.

This differs from self-service analytics (covered separately) in audience and purpose. Self-service analytics serves operational users who need flexibility to explore; executive reporting serves a time-constrained, decision-making audience who need synthesis, not exploration. Designing executive reports as "smaller self-service dashboards" is a common failure mode — executives generally do not want to filter, pivot, or drill; they want a curated answer to "how are we doing, and what needs my attention."

### The Core Distinction: Reporting vs. Storytelling

| Attribute | Traditional Reporting | Data Storytelling |
| --- | --- | --- |
| Structure | All available metrics, comprehensively | Selected metrics supporting one narrative |
| Framing | Neutral, descriptive | Point of view: "this is what matters and why" |
| Visual density | High (dashboards with 10+ charts) | Low (1-3 visuals per key message) |
| Cognitive load on reader | High — reader does the synthesis | Low — author does the synthesis |
| Typical failure mode | "Data dump," metric overload | Cherry-picking, false narrative |

### The Narrative Arc for MRP/ERP Executive Reporting

A structured narrative for operational executive reporting typically follows:

1. **Headline metric / status**: The single number leadership cares about most (e.g., OTIF %, inventory turns, total shortage-days this week).
2. **Trend context**: Is it better or worse than last period, and against what threshold/target?
3. **Root cause / driver**: Why did it move — a specific supplier, a specific plant, a specific material category?
4. **Business impact**: What does this mean in operational or financial terms (e.g., "$X in expedite freight," "Y customer orders at risk")?
5. **Recommended action or decision required**: What, specifically, does the executive need to approve, escalate, or be aware of?

This structure exists specifically to avoid the anti-pattern of presenting a chart and leaving interpretation to the reader — in an executive context, the interpretive work belongs to the report's author, not the reader.

### Report Architecture Pattern

```mermaid
flowchart TD
    A[Certified Metrics Layer] --> B{Audience Segmentation}
    B -->|Plant Manager| C[Operational Exec Report<br/>Daily/Weekly Cadence]
    B -->|VP Operations| D[Cross-Plant Summary<br/>Weekly/Monthly Cadence]
    B -->|C-Suite| E[Strategic KPI Summary<br/>Monthly/Quarterly Cadence]

    C --> F[Headline Metric]
    C --> G[Trend + Threshold]
    C --> H[Driver Breakdown]
    C --> I[Recommended Action]

    F --> J[Narrative Report Output]
    G --> J
    H --> J
    I --> J
```

### Visual Design Principles for Executive Consumption

**1. Pre-attentive processing**: Executives scan reports in seconds. Use color, size, and position to direct attention before any reading occurs — e.g., red/amber/green status indicators, bold callout numbers, a single dominant chart rather than a grid of equally-weighted charts.

**2. Variance-to-target framing over raw trend lines**: A line chart showing "inventory turns over 12 months" requires interpretation. A bullet chart or gauge showing "current: 4.2 turns, target: 5.0, gap: -0.8" requires none. For executive audiences, prefer the latter.

**3. Annotation over legend-reading**: Directly label the point of interest on the chart ("Supplier delays drove this dip") rather than requiring the reader to cross-reference a legend and infer causation themselves.

**4. Ruthless metric selection**: A common guideline is that a single executive report should carry no more than 5-7 metrics; beyond that, synthesis is lost and the report reverts to a data dump. [Inference] the specific number varies by source and organizational context — the underlying principle (a small, fixed set of headline metrics) is the well-established part, not the exact count.

### Example: Weekly Operational Exec Summary (MRP Context)

**Headline**: OTIF this week: 87% (target: 95%, -8pts vs. target, -3pts vs. last week)

**Driver**: Plant B accounts for 70% of the shortfall, concentrated in the Electronics Components category.

**Root cause**: Two suppliers (Supplier A, Supplier C) missed promise dates on 6 purchase orders totaling 12 late line items.

**Impact**: 4 customer orders currently at risk of missing ship date; estimated $18,400 in potential expedite freight if resolved via air shipment.

**Action required**: Approve expedite spend for the 2 highest-value at-risk orders, or accept delayed ship date.

This structure demonstrates the arc above collapsed into a single-screen format — the kind of artifact meant to be read in under 60 seconds, with full supporting detail available on request but not embedded in the primary view.

### Technical Implementation Considerations

**Data layer**: Executive reports should draw from the same certified/governed metric definitions used in self-service analytics (see Self Service Analytics and Data Democratization), not a parallel, separately-maintained calculation. Divergent definitions between an executive deck and an operational dashboard is one of the most common sources of leadership distrust in reporting.

**Automation vs. narrative authorship**: Pure automation (auto-generated dashboards) handles metric computation and trend detection reliably but struggles with the "why" and "so what" layers, which typically require human (analyst) synthesis or, increasingly, LLM-assisted narrative generation constrained to the certified metric layer to avoid hallucinated causal claims.

**NLG (Natural Language Generation) for reporting**: Some modern BI tools (Power BI's "Smart Narrative" visual, Tableau's Data Stories) auto-generate textual summaries from underlying data (e.g., "Sales increased 12% driven primarily by Region X"). These are useful for the trend/driver layers but should be reviewed for correctness before executive distribution, since automated causal attribution can be statistically naive (e.g., correlation presented as driver without controlling for confounds).

**Cadence and delivery format**: Executive reports are typically push-delivered (email digest, scheduled PDF/PPT export, Slack/Teams summary) rather than pull-based (requiring the executive to open a dashboard), reflecting the audience's time constraints and the goal of minimizing the effort required to consume the artifact.

### Common Anti-Patterns

- **Dashboard-as-report**: Repurposing an operational self-service dashboard as an executive report by simply hiding some filters. The metric density and lack of narrative framing remain unsuited to the audience.
- **Vanity metrics without threshold context**: Presenting a number ("Inventory turns: 4.2") without a target or trend renders it meaningless to a reader who lacks the operational context to know if 4.2 is good or bad.
- **Burying the recommendation**: Presenting data and trends but leaving the "what should I do about this" implicit, forcing the executive to infer the ask.
- **Over-precision**: Reporting "$18,437.62 in expedite freight risk" to an executive audience signals false precision and adds cognitive load; round appropriately for the decision being supported.
- **Static, infrequently updated decks**: Building executive reporting as a manually-assembled PowerPoint each cycle, disconnected from the live certified metrics layer, reintroduces the definitional drift problem and does not scale with reporting frequency.

**Related Topics**

- KPI Selection and Threshold-Setting Frameworks for Operations Leadership
- Natural Language Generation (NLG) in Automated BI Narratives
- Variance Analysis and Root-Cause Attribution in Operational Reporting
- Dashboard Design vs. Report Design: Audience-Driven Information Architecture
- Metric Governance and the Single Source of Truth Problem