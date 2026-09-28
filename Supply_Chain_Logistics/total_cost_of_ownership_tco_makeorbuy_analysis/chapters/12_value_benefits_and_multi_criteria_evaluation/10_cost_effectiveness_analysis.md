## Cost Effectiveness Analysis


### Definition and Scope

Cost Effectiveness Analysis (CEA) is a decision-support framework that compares alternatives by relating their cost to a single, non-monetized outcome measure, rather than requiring that outcome to be converted into monetary terms as Cost Benefit Analysis does. Where CBA answers "do the benefits exceed the costs, in dollars," CEA answers a narrower but often more tractable question: "which alternative delivers a given unit of outcome at the lowest cost" or, equivalently, "which alternative delivers the most outcome per unit of cost."

CEA is the appropriate tool specifically when the outcome of interest is real, important, and measurable, but resists credible monetization without introducing the false-precision and ethical-distortion problems discussed under Valuing Intangible Benefits — this makes CEA especially relevant in public-sector and civic-technology contexts, where core outcomes (citizens served, service-delivery time reduced, health or safety events avoided) are frequently ones stakeholders are reluctant or unable to assign a defensible dollar value to.

### CEA vs. CBA vs. MCDA — Positioning

| Framework | Outcome Unit | Best Suited For |
| --- | --- | --- |
| Cost Benefit Analysis (CBA) | Monetary (both cost and benefit) | Decisions where all material outcomes can be credibly monetized |
| Cost Effectiveness Analysis (CEA) | Cost in money; outcome in a single non-monetary unit | Decisions with one dominant, measurable, non-monetizable outcome |
| Cost Utility Analysis (CUA) | Cost in money; outcome in a utility-weighted composite unit | Decisions where outcome quality/value varies, not just outcome quantity (a CEA extension, common in health economics) |
| Multi-Criteria Decision Analysis (MCDA) | Weighted composite of multiple criteria | Decisions with several important, non-commensurable outcome dimensions |

**[Inference]** These frameworks are frequently used in combination rather than as mutually exclusive choices — a Make-or-Buy evaluation might use CEA for a dominant, clearly measurable outcome (e.g., cost per citizen transaction processed) while using MCDA to incorporate secondary intangible factors alongside that CEA result, similar to the CBA/MCDA integration pattern described in the prior topic.

### Core Formulas

**Cost-Effectiveness Ratio (CER)**

$$CER = \frac{C}{E}$$

Where $C$ is total cost (typically the TCO figure for the alternative under evaluation) and $E$ is the total outcome/effectiveness units delivered. A lower CER indicates greater cost efficiency per unit of outcome.

**Incremental Cost-Effectiveness Ratio (ICER)**

Used when comparing two alternatives directly, rather than evaluating a single alternative's absolute CER — this is the more common and more decision-relevant form in Make-or-Buy comparisons, since the choice is almost always between at least two concrete options:

$$ICER = \frac{C_B - C_A}{E_B - E_A}$$

Where $A$ and $B$ are the two alternatives being compared. The ICER expresses the additional cost required to achieve one additional unit of outcome by choosing $B$ over $A$ — a figure that can then be judged against a decision-maker's willingness-to-pay threshold per outcome unit, or used to rank multiple alternatives by efficiency frontier position.

**Effectiveness per Peso (or other currency) invested**

$$Efficiency = \frac{E}{C}$$

The inverse framing of CER, sometimes preferred for stakeholder communication since a higher number reads intuitively as "better" (more outcome per unit spent), whereas a lower CER reading as "better" can be less intuitive to non-technical audiences.

### Illustrative SVG: Cost-Effectiveness Plane (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Cost-Effectiveness Plane (svg_diagram)</text>
<line x1="380" y1="60" x2="380" y2="360" stroke="#333" stroke-width="1.5" />
<line x1="80" y1="210" x2="680" y2="210" stroke="#333" stroke-width="1.5" />

<text x="380" y="50" text-anchor="middle" font-size="11">Higher Cost</text>

<text x="380" y="380" text-anchor="middle" font-size="11">Lower Cost</text>

<text x="60" y="215" text-anchor="middle" font-size="11">Less Effective</text>

<text x="700" y="215" text-anchor="middle" font-size="11">More Effective</text>



<text x="230" y="120" text-anchor="middle" font-size="11" fill="`#c0392b`">Dominated</text>

<text x="230" y="136" text-anchor="middle" font-size="10" fill="`#c0392b`">(higher cost, less effective)</text>

<text x="530" y="120" text-anchor="middle" font-size="11" fill="`#2980b9`">Trade-off Zone</text>

<text x="530" y="136" text-anchor="middle" font-size="10" fill="`#2980b9`">(higher cost, more effective)</text>

<text x="230" y="300" text-anchor="middle" font-size="11" fill="`#2980b9`">Trade-off Zone</text>

<text x="230" y="316" text-anchor="middle" font-size="10" fill="`#2980b9`">(lower cost, less effective)</text>

<text x="530" y="300" text-anchor="middle" font-size="11" fill="#27ae60" />
<text x="530" y="300" text-anchor="middle" font-size="12" fill="#27ae60">Dominant</text>
<text x="530" y="316" text-anchor="middle" font-size="10" fill="#27ae60">(lower cost, more effective)</text>

<circle cx="230" cy="210" r="7" fill="#7f8c8d" />
<text x="230" y="195" text-anchor="middle" font-size="10">Option A (baseline)</text>
<circle cx="560" cy="280" r="7" fill="#27ae60" />
<text x="560" y="265" text-anchor="middle" font-size="10">Option B ("Buy")</text>
<circle cx="480" cy="130" r="7" fill="#2980b9" />
<text x="480" y="115" text-anchor="middle" font-size="10">Option C ("Make")</text>
</svg>

### The Cost-Effectiveness Plane and Decision Quadrants

Plotting alternatives on a two-axis plane (incremental cost on the vertical axis, incremental effectiveness on the horizontal axis, relative to a baseline or status-quo option) produces four decision zones:

- **Dominant**: lower cost and higher effectiveness than the comparator — an unambiguous choice.
- **Dominated**: higher cost and lower effectiveness than the comparator — an alternative that should be eliminated from consideration regardless of other factors.
- **Trade-off zones** (higher cost/higher effectiveness, or lower cost/lower effectiveness): the zones where ICER and willingness-to-pay-per-outcome-unit judgment are actually required, since neither alternative strictly dominates the other.

This framing is particularly useful in Make-or-Buy comparisons because it visually and analytically separates the small number of genuinely easy decisions (dominance) from the larger number of decisions requiring an explicit judgment call about how much additional cost is justified for additional outcome — making that judgment call explicit and debatable rather than implicit and hidden inside a single blended score.

### Process Flow: CEA Workflow

```mermaid
flowchart TD
    A[Define Single Dominant Outcome Measure] --> B[Confirm Outcome Resists Credible Monetization]
    B --> C[Compute TCO per Alternative]
    C --> D[Measure Effectiveness per Alternative]
    D --> E[Compute CER per Alternative]
    E --> F[Compute ICER Between Alternative Pairs]
    F --> G{Dominance Present?}
    G -->|Yes| H[Eliminate Dominated Alternative]
    G -->|No| I[Plot on Cost-Effectiveness Plane]
    I --> J[Apply Willingness-to-Pay Threshold per Outcome Unit]
    J --> K[Sensitivity Analysis on Threshold and Effectiveness Estimate]
    K --> L[Present Ranked Alternatives with Trade-off Explicit]
```

### Selecting the Effectiveness Measure

The credibility of a CEA depends heavily on selecting a single outcome measure that is genuinely the dominant concern and is measured consistently across all alternatives being compared. Common effectiveness measures in civic/public-sector technology contexts:

- **Transactions processed per period** (throughput-based)
- **Citizens/constituents served per period** (reach-based)
- **Service-delivery time reduction** (speed-based, often expressed as cost per unit of time saved)
- **Error or non-compliance incidents avoided** (quality-based, overlapping with Cost of Poor Quality but expressed in event-count rather than dollar terms)
- **Composite utility score** (when outcome quality varies meaningfully, not just quantity — this extension is formally Cost Utility Analysis, using a weighted or utility-adjusted effectiveness denominator rather than a raw count)

**[Inference]** Selecting a single dominant effectiveness measure is itself a judgment call with real consequences for the analysis outcome; when no single measure is clearly dominant and several outcome dimensions matter comparably, this is a signal that MCDA (which explicitly accommodates multiple weighted criteria) is likely the more appropriate framework than forcing a single-measure CEA.

### Common Pitfalls

- **Selecting a non-dominant outcome measure**: choosing an effectiveness measure that is easy to quantify but not actually the outcome stakeholders care most about, producing a technically rigorous but practically misleading analysis.
- **Ignoring outcome quality variation**: treating all units of the effectiveness measure as equivalent (e.g., all "transactions processed" as equally valuable) when in reality outcome quality or importance varies — a signal that Cost Utility Analysis, with a utility-weighted denominator, may be more appropriate than plain CEA.
- **Comparing ICER without a stated threshold**: computing an ICER figure without an explicit willingness-to-pay-per-outcome-unit threshold for interpretation leaves the "is this worth it" judgment implicit and unaccountable, undermining the transparency benefit CEA is meant to provide over an opaque blended score.
- **Confusing average and incremental cost-effectiveness**: using CER (average cost per unit of outcome for a single alternative) where ICER (incremental cost per incremental unit of outcome between two alternatives) is the analytically correct comparison for an actual choice between options.
- **Omitting dominance screening**: proceeding directly to trade-off judgment without first checking for dominance, which can waste decision-maker attention on a comparison that has an objectively correct answer.
- **Treating effectiveness measurement as costless and precise**: outcome measurement itself (survey administration, system instrumentation, data collection) carries cost and measurement uncertainty that should be acknowledged, paralleling the general measurement caveats discussed under Productivity and Efficiency Gains.

### Application to Make-or-Buy Decisions

| CEA Element | "Make" Consideration | "Buy" Consideration |
| --- | --- | --- |
| Outcome measurement control | Full control over what and how effectiveness is instrumented and measured | Effectiveness measurement may depend on vendor-provided reporting/analytics, potentially limiting measurement granularity |
| Cost basis for CER | TCO figure typically includes higher upfront development cost, amortized over the evaluation horizon | TCO figure typically includes licensing/subscription cost, often more linear over time |
| Effectiveness realization timing | Often delayed relative to "buy" given longer development lead time, affecting early-period CER unfavorably | Often realized earlier, producing more favorable early-period CER even if long-run CER converges or reverses |
| Dominance likelihood | More likely to be favorable on effectiveness (purpose-built fit) but unfavorable on cost in early periods | More likely to be favorable on cost and early effectiveness, less favorable on effectiveness ceiling if outcome needs diverge from vendor's design intent |

### Key Points

- CEA compares cost against a single non-monetized outcome measure, avoiding the false-precision risk of forcing an outcome into dollar terms when it genuinely resists credible monetization.
- ICER (incremental cost-effectiveness ratio) is the analytically correct measure for comparing two concrete alternatives, distinct from CER (an absolute ratio for a single alternative).
- The cost-effectiveness plane separates dominance cases (unambiguous decisions) from genuine trade-off zones requiring an explicit willingness-to-pay-per-outcome-unit judgment.
- CEA depends on selecting one genuinely dominant, consistently measurable effectiveness measure; when multiple outcome dimensions matter comparably, MCDA is typically the more appropriate framework.
- CEA and CBA are complementary rather than competing — CBA for credibly monetizable outcomes, CEA for important outcomes that resist monetization, often combined within an overall MCDA structure.

**Related Topics**

- Cost Benefit Analysis
- Multi-Criteria Decision Analysis (MCDA) Weighting Methods
- Cost Utility Analysis and Utility-Weighted Outcome Measures
- Valuing Intangible Benefits
- Sensitivity and Scenario Analysis for Benefit Estimation
- Productivity and Efficiency Gains