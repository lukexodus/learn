## Cost Benefit Analysis


### Definition and Scope

Cost Benefit Analysis (CBA) is a systematic quantitative framework for evaluating whether a decision's total expected benefits exceed its total expected costs, expressed in commensurable (typically monetary) units, in order to support a go/no-go decision or a ranking among alternatives. Within the TCO and Make-or-Buy context, CBA is the synthesis step: it takes the cost side (TCO across acquisition, operation, and disposal) and the benefit side (productivity/efficiency gains, revenue and growth impacts, cost-of-quality avoidance, customer experience/retention effects, and monetizable intangible/optionality value) and combines them into a single decision-supporting output.

CBA is distinct from, but complementary to, Multi-Criteria Decision Analysis (MCDA): CBA forces every input into a common monetary unit, which is analytically powerful but can be distorting when applied to genuinely non-monetizable factors, whereas MCDA permits weighted scoring across incommensurable criteria without forcing monetization. Mature evaluation practice typically uses CBA for the monetizable core of the decision and MCDA as a complementary or overlay method for the remainder — this relationship is addressed further at the end of this topic.

### Core Structure and Formulas

**Net Benefit**

$$NB = \sum_{t=0}^{n} B_t - \sum_{t=0}^{n} C_t$$

Where $B_t$ is total benefit in period $t$ and $C_t$ is total cost in period $t$, summed across the evaluation horizon $n$.

**Net Present Value (NPV) — time-adjusted form**

Because costs and benefits typically occur at different points across the evaluation horizon, they must be discounted to a common present-value basis before comparison:

$$NPV = \sum_{t=0}^{n} \frac{B_t - C_t}{(1+r)^t}$$

Where $r$ is the discount rate (reflecting the organization's cost of capital or, in public-sector contexts, a socially appropriate discount rate set by governing fiscal policy).

**Benefit-Cost Ratio (BCR)**

$$BCR = \frac{\sum_{t=0}^{n} \frac{B_t}{(1+r)^t}}{\sum_{t=0}^{n} \frac{C_t}{(1+r)^t}}$$

A $BCR > 1$ indicates benefits exceed costs on a present-value basis; a $BCR < 1$ indicates the reverse. BCR is useful for ranking mutually exclusive alternatives of different scale, though NPV remains the theoretically preferred criterion when alternatives are directly comparable in scale, since BCR can favor a smaller high-ratio project over a larger project with greater absolute net value.

**Internal Rate of Return (IRR)**

The discount rate $r^*$ at which $NPV = 0$:

$$0 = \sum_{t=0}^{n} \frac{B_t - C_t}{(1+r^*)^t}$$

IRR expresses return as a rate rather than an absolute value, useful for comparing against a hurdle rate, but is subject to known limitations (potential multiple roots when cash flows change sign more than once, and an implicit reinvestment-rate assumption that can be unrealistic) — **[Unverified]** whether IRR or NPV is the more appropriate primary decision criterion is a long-standing methodological debate in capital budgeting literature rather than a settled question, and the choice often depends on organizational convention and the specific cash-flow pattern involved.

**Payback Period**

$$Payback = \min\{t : \sum_{i=0}^{t} (B_i - C_i) \geq 0\}$$

The period at which cumulative net benefit turns non-negative. Simple to communicate to non-technical stakeholders but ignores the time value of money (unless a discounted-payback variant is used) and ignores all value realized after the payback point, making it a useful supplementary metric but a poor sole decision criterion.

### Illustrative SVG: Discounted Cost-Benefit Timeline (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Discounted Cost-Benefit Timeline (svg_diagram)</text>
<line x1="70" y1="320" x2="720" y2="320" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="60" x2="70" y2="320" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="200" x2="720" y2="200" stroke="#999" stroke-dasharray="4,4" />
<text x="55" y="204" text-anchor="end" font-size="10">0</text>

<rect x="110" y="200" width="50" height="100" fill="#c0392b" />
<rect x="220" y="200" width="50" height="40" fill="#e74c3c" />
<rect x="330" y="200" width="50" height="35" fill="#e74c3c" />
<rect x="440" y="200" width="50" height="30" fill="#e74c3c" />
<rect x="550" y="200" width="50" height="25" fill="#e74c3c" />

<rect x="220" y="150" width="50" height="50" fill="#27ae60" />
<rect x="330" y="120" width="50" height="80" fill="#27ae60" />
<rect x="440" y="100" width="50" height="100" fill="#2ecc71" />
<rect x="550" y="90" width="50" height="110" fill="#2ecc71" />
<rect x="660" y="85" width="50" height="115" fill="#2ecc71" />

<text x="135" y="340" text-anchor="middle" font-size="11">Y0</text>

<text x="245" y="340" text-anchor="middle" font-size="11">Y1</text>

<text x="355" y="340" text-anchor="middle" font-size="11">Y2</text>

<text x="465" y="340" text-anchor="middle" font-size="11">Y3</text>

<text x="575" y="340" text-anchor="middle" font-size="11">Y4</text>

<text x="685" y="340" text-anchor="middle" font-size="11">Y5</text>

<rect x="580" y="55" width="14" height="14" fill="#c0392b" />
<text x="600" y="66" font-size="11">Discounted Cost</text>
<rect x="580" y="75" width="14" height="14" fill="#27ae60" />
<text x="600" y="86" font-size="11">Discounted Benefit</text>
</svg>

### The Standard CBA Process

```mermaid
flowchart TD
    A[Define Scope, Alternatives, and Evaluation Horizon] --> B[Identify and Categorize All Costs]
    B --> C[Identify and Categorize All Benefits]
    C --> D[Monetize Benefits Where Feasible]
    D --> E{Non-Monetizable Residual Benefits?}
    E -->|Yes| F[Flag for MCDA Overlay / Qualitative Treatment]
    E -->|No| G[Select Discount Rate]
    F --> G
    G --> H[Compute NPV / BCR / IRR / Payback]
    H --> I[Conduct Sensitivity Analysis]
    I --> J[Conduct Distributional / Equity Review if Public-Sector]
    J --> K[Present Decision-Ready Comparison Across Alternatives]
```

### Discount Rate Selection

Discount rate selection materially affects CBA outcomes, particularly for longer evaluation horizons, and should not be treated as a fixed, uncontroversial input:

- **Weighted Average Cost of Capital (WACC)**: standard for private-sector investment decisions, reflecting the organization's blended cost of debt and equity financing.
- **Social Discount Rate**: used in public-sector and civic-investment CBA, typically set by government fiscal guidance (e.g., a national treasury or budget authority's prescribed rate for public investment appraisal) rather than derived from market cost of capital, reflecting intergenerational and social-welfare considerations distinct from private capital markets.
- **Risk-Adjusted Discount Rate**: applies a premium above the base rate to reflect project-specific risk, as an alternative to (or in combination with) explicit probability-weighted scenario modeling of costs and benefits.

**[Inference]** For public-sector/LGU-context CBA specifically, the appropriate social discount rate is typically prescribed by national or local fiscal policy rather than independently derived, and should be sourced directly from the relevant governing guidance rather than assumed from private-sector WACC conventions, since the two can differ substantially and use of the wrong rate can materially distort the NPV outcome.

### Sensitivity and Scenario Analysis

Because CBA inputs (particularly benefit-side estimates, per the estimation uncertainty discussed under Valuing Intangible Benefits and Revenue and Growth Impacts) carry meaningful uncertainty, single-point CBA outputs should always be supplemented with:

- **One-way sensitivity analysis**: varying one input at a time (discount rate, key benefit estimate, key cost estimate) to identify which variables the NPV/BCR outcome is most sensitive to.
- **Scenario analysis**: computing CBA outcomes under defined conservative/base/optimistic scenarios rather than a single point estimate.
- **Break-even analysis**: identifying the value a key uncertain input (e.g., adoption rate, attributable revenue impact) would need to reach for the decision outcome to flip — useful for framing how much confidence is actually required in a contested estimate.
- **Monte Carlo simulation** (where sufficient input distribution data exists): produces a probability distribution over NPV outcomes rather than a single scenario set, offering a more complete picture of decision risk. **[Inference]** — full Monte Carlo simulation requires reasonably well-characterized probability distributions for key inputs, which may not be available for early-stage or novel investment decisions; in such cases, simpler scenario analysis is often the more defensible and communicable approach.

### Common Pitfalls

- **Asymmetric rigor**: applying rigorous, itemized costing to the cost side while using rough, optimistic estimates for the benefit side (or vice versa), producing a biased net comparison even when each side's methodology is individually reasonable.
- **Ignoring the counterfactual / status quo cost**: comparing a proposed investment's cost against zero rather than against the cost of continuing the current state (including deferred maintenance, accumulating technical debt, or ongoing inefficiency cost of the status quo).
- **Single-point estimates presented as certain**: reporting a single NPV figure without an accompanying sensitivity range, which overstates the precision of underlying benefit estimates that — per the benefit-side topics in this chapter — often carry substantial estimation uncertainty.
- **Inconsistent discount rates across alternatives**: applying a different discount rate to different alternatives being compared, which distorts the relative ranking independent of any real difference in underlying value.
- **Sunk cost inclusion**: including costs already incurred and irrecoverable regardless of the current decision, which should be excluded from a forward-looking CBA entirely, as they are irrelevant to the marginal decision at hand.
- **Ignoring distributional effects in public-sector contexts**: a positive aggregate NPV can mask significant negative impact on a specific subpopulation (e.g., citizens with limited digital access), which pure aggregate CBA does not surface without an explicit equity/distributional review layer.

### Application to Make-or-Buy Decisions

| CBA Element | "Make" Consideration | "Buy" Consideration |
| --- | --- | --- |
| Cost timing profile | Typically higher upfront cost (development), lower marginal cost per unit scaled internally | Typically lower upfront cost (licensing/subscription), but recurring cost scales with usage/contract terms |
| Benefit realization timing | Often delayed relative to buy, due to longer development lead time | Often earlier, due to faster deployment — directly affects NPV given time-value discounting |
| Discount rate sensitivity | Longer-horizon "make" investments are more sensitive to discount rate selection given cash flows further in the future | Shorter-horizon "buy" cash flows are comparatively less sensitive to discount rate assumptions |
| Terminal/disposal value | May retain reusable intellectual property, codebase, or institutional knowledge at horizon end | Typically no residual asset value at contract end; may face data-migration cost instead |

### Relationship to Multi-Criteria Decision Analysis

CBA and MCDA are complementary, not competing, frameworks, and mature Make-or-Buy evaluation practice typically integrates both rather than choosing one exclusively:

- CBA is the appropriate tool for the subset of decision criteria that are genuinely monetizable with reasonable confidence — direct costs, productivity/efficiency gains, quantifiable revenue impact, quantifiable cost-of-quality avoidance.
- MCDA is the appropriate tool for criteria that resist reliable monetization without distorting false precision — strategic alignment, equity of access, institutional trust, and other intangibles better represented as weighted ordinal scores than as a forced-fit dollar figure.
- A common integrated approach computes CBA/NPV as one weighted criterion *within* an overall MCDA framework, alongside separately scored non-monetizable criteria, rather than attempting to monetize everything or ignoring monetizable value in favor of pure qualitative scoring.

### Key Points

- CBA synthesizes the cost side (TCO) and benefit side (productivity, revenue, quality, CX, intangible, and optionality value) into commensurable monetary terms via NPV, BCR, IRR, and payback period.
- Discount rate selection is a consequential and sometimes contested input, particularly for public-sector CBA where a prescribed social discount rate typically applies rather than private-sector WACC.
- Sensitivity, scenario, break-even, and (where feasible) Monte Carlo analysis are required supplements to a single-point CBA output, given the estimation uncertainty inherent in most benefit-side inputs.
- CBA should be applied to the monetizable subset of decision criteria and combined with MCDA for genuinely non-monetizable factors, rather than forcing every criterion into a dollar figure or excluding monetizable value from a purely qualitative framework.
- Public-sector CBA requires an explicit distributional/equity review layer, since aggregate positive NPV can mask negative impact on specific subpopulations.

**Related Topics**

- Multi-Criteria Decision Analysis (MCDA) Weighting Methods
- Net Present Value and Discount Rate Selection Methodology
- Sensitivity and Scenario Analysis for Benefit Estimation
- Total Cost of Ownership: Direct vs. Indirect Cost Components
- Equity and Distributional Impact Analysis in Public-Sector Investment
- Monte Carlo Simulation for Investment Decision Risk