## Step Cost Capacity Expansion


### Overview

Step Cost Capacity Expansion addresses a limitation explicitly flagged but not developed in the two preceding topics: the assumption of continuous, linear fixed-cost behavior that underlies the standard indifference point formula breaks down whenever capacity can only be added in discrete increments. Many real-world internal capacity costs — a shift of dedicated staff, a piece of production equipment, a server rack, a leased facility bay — cannot be scaled fractionally. Instead, total fixed cost remains constant across a defined volume range and then jumps discontinuously ("steps") upward once a capacity threshold is exceeded, requiring an entirely new unit of the underlying resource. This topic provides the specific piecewise analytical technique for correctly modeling make-or-buy indifference points under this step-fixed cost pattern, rather than relying on the single linear formula that assumes infinitely divisible capacity.

Correctly modeling step costs matters because a make-or-buy conclusion drawn from a linear model can be materially wrong precisely in the volume ranges just below and just above a capacity step, where the true cost behavior diverges most sharply from the linear approximation.

### Key Points

- **Step-fixed costs remain constant within a capacity band and then jump discontinuously at threshold volumes**, in contrast to the smoothly scaling variable costs and single fixed-cost base assumed in the standard linear indifference point model.
- **Multiple indifference points can exist** within a step-cost model — the make alternative can be favored within one capacity band, unfavored in the band immediately above a step (due to the sudden fixed-cost jump), and favored again once volume grows enough within that new band to re-amortize the additional fixed cost.
- **The "sawtooth" cost pattern** created by repeated capacity steps means average cost per unit does not decline smoothly as volume grows, but rather declines within each band and then jumps upward at each step before resuming its decline — a pattern the simple linear model cannot represent.
- **Operating near a capacity step threshold is inherently risky** — a small volume increase that crosses a step boundary can trigger a disproportionately large fixed-cost increase relative to the marginal volume gained, making step-adjacent volume ranges a particular focus for the volume sensitivity analysis introduced in the preceding topic.
- **Buy-side capacity is frequently much more finely divisible** than make-side capacity (a vendor can typically absorb incremental volume without the buyer needing to commit to a discrete capacity unit), which is itself often a structural reason why buy dominates specifically in the volume ranges just above a make-side capacity step, even when make would otherwise be favored at that volume level under a purely linear model.

### The Step-Fixed Cost Function

Rather than a single constant $FC_{\text{make}}$, step-fixed cost is represented as a function of volume:

$$FC_{\text{make}}(V) = FC_{\text{base}} + FC_{\text{step}} \times \left\lceil \frac{V}{K} \right\rceil$$

Where $FC_{\text{base}}$ is any baseline fixed cost incurred regardless of volume, $FC_{\text{step}}$ is the additional fixed cost incurred per capacity unit, $K$ is the capacity (in volume units) that each discrete capacity unit provides, and $\lceil \cdot \rceil$ denotes the ceiling function, reflecting that a fractional need for additional capacity still requires acquiring a full additional unit.

The total make cost function becomes piecewise-linear rather than purely linear:

$$TC_{\text{make}}(V) = FC_{\text{base}} + FC_{\text{step}} \times \left\lceil \frac{V}{K} \right\rceil + VC_{\text{make}} \times V$$

Within any given capacity band (i.e., for $V$ such that $(n-1)K < V \leq nK$ for integer $n$), this function behaves as an ordinary linear cost function with fixed cost $FC_{\text{base}} + n \times FC_{\text{step}}$, allowing the standard indifference point formula to be applied separately within each band against the buy alternative's cost function.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 400" font-family="Arial, sans-serif">
<text x="300" y="24" font-size="16" font-weight="bold" text-anchor="middle">Step-Fixed Cost: Sawtooth Pattern vs Buy (svg_diagram)</text>
<line x1="70" y1="350" x2="70" y2="60" stroke="#333" stroke-width="2" />
<line x1="70" y1="350" x2="560" y2="350" stroke="#333" stroke-width="2" />
<text x="20" y="210" font-size="13" transform="rotate(-90 20,210)" text-anchor="middle">Total Cost</text>
<text x="315" y="380" font-size="13" text-anchor="middle">Volume</text>

<line x1="70" y1="330" x2="560" y2="100" stroke="#c0392b" stroke-width="2.5" />
<text x="530" y="90" font-size="11" fill="#c0392b">Buy (continuous, linear)</text>

<line x1="70" y1="270" x2="200" y2="255" stroke="#1a7f37" stroke-width="2.5" />
<line x1="200" y1="255" x2="200" y2="195" stroke="#1a7f37" stroke-width="2" stroke-dasharray="3,3" />
<line x1="200" y1="195" x2="330" y2="180" stroke="#1a7f37" stroke-width="2.5" />
<line x1="330" y1="180" x2="330" y2="130" stroke="#1a7f37" stroke-width="2" stroke-dasharray="3,3" />
<line x1="330" y1="130" x2="460" y2="115" stroke="#1a7f37" stroke-width="2.5" />
<line x1="460" y1="115" x2="460" y2="75" stroke="#1a7f37" stroke-width="2" stroke-dasharray="3,3" />
<line x1="460" y1="75" x2="560" y2="65" stroke="#1a7f37" stroke-width="2.5" />
<text x="530" y="60" font-size="11" fill="#1a7f37">Make (step-fixed, sawtooth)</text>

<text x="135" y="345" font-size="9" text-anchor="middle">Band 1</text>

<text x="265" y="345" font-size="9" text-anchor="middle">Band 2</text>

<text x="395" y="345" font-size="9" text-anchor="middle">Band 3</text>

<text x="200" y="365" font-size="9" text-anchor="middle">Capacity step 1</text>

<text x="330" y="365" font-size="9" text-anchor="middle">Capacity step 2</text>

</svg>

### Piecewise Analysis Process

1. **Identify the capacity unit size ($K$) and the incremental fixed cost per unit ($FC_{\text{step}}$)** for the make alternative — e.g., one additional shift of staff covers up to 500,000 units of additional annual volume at an incremental cost of $60,000/year.
2. **Determine the number of capacity bands relevant to the plausible volume range** under consideration, based on the low-to-high volume scenarios established via the Volume Sensitivity framework.
3. **Calculate the make cost function separately within each band**, treating $FC_{\text{base}} + n \times FC_{\text{step}}$ as a constant fixed cost specific to that band.
4. **Calculate the buy cost function** (typically linear/continuous, per the standard build-up) across the same volume range.
5. **Identify the indifference point within each band** using the standard linear formula, checking whether the resulting $V^*$ actually falls within that band's valid volume range (a calculated $V^*$ falling outside its own band's range is not a genuine indifference point and should be discarded).
6. **Compile the full piecewise picture**, identifying all genuine indifference points across bands and characterizing which alternative is favored within each resulting volume sub-range.
7. **Flag volume ranges near capacity steps** as higher-risk zones warranting the downside-risk and hedging considerations introduced in the Volume Sensitivity topic, since small volume changes near a step boundary can trigger disproportionate cost consequences.

### Worked Numerical Example

An organization is evaluating internal staffing capacity for a document processing function against a per-unit vendor rate.

**Make cost structure:**

- Base fixed cost: $20,000/year (dedicated software licenses, supervisory overhead)
- Each staff capacity unit (one FTE) costs $55,000/year and can process up to 100,000 units annually
- Variable cost: $0.15/unit (consumables)

**Buy cost structure:**

- No fixed cost
- Variable cost: $0.60/unit

| Volume Range | Staff Units Required | Make Fixed Cost | Make Total Cost Formula |
| --- | --- | --- | --- |
| 0 – 100,000 | 1 | $20,000 + $55,000 = $75,000 | $75,000 + $0.15V |
| 100,001 – 200,000 | 2 | $20,000 + $110,000 = $130,000 | $130,000 + $0.15V |
| 200,001 – 300,000 | 3 | $20,000 + $165,000 = $185,000 | $185,000 + $0.15V |

**Indifference point within Band 1** ($0 \leq V \leq 100{,}000$):

$$V^*_1 = \frac{\$75,000 - \$0}{\$0.60 - \$0.15} = \frac{\$75,000}{\$0.45} \approx 166,667$$

This calculated value (166,667) exceeds Band 1's upper limit of 100,000, meaning it is not a valid indifference point within this band — buy is favored throughout the entirety of Band 1, since the make alternative's fixed cost cannot be sufficiently amortized before hitting the capacity ceiling that would require an additional, costly staff unit.

**Indifference point within Band 2** ($100{,}001 \leq V \leq 200{,}000$):

$$V^*_2 = \frac{\$130,000 - \$0}{\$0.60 - \$0.15} = \frac{\$130,000}{\$0.45} \approx 288,889$$

This value also exceeds Band 2's upper limit of 200,000 — again not valid within this band; buy remains favored throughout Band 2 as well.

**Indifference point within Band 3** ($200{,}001 \leq V \leq 300{,}000$):

$$V^*_3 = \frac{\$185,000 - \$0}{\$0.60 - \$0.15} = \frac{\$185,000}{\$0.45} \approx 411,111$$

This value exceeds even Band 3's upper limit — indicating that across this entire modeled volume range (up to 300,000 units), buy remains the cost-favored alternative at every step, since each successive capacity expansion's fixed cost is never sufficiently amortized before the next capacity ceiling is reached. This result — a genuine and decision-relevant finding — would not have been apparent from a naive single-band linear model applied only to the lowest capacity tier, which might have suggested a much lower, and invalid, crossover point.

### Worked Example: Government Document Management System

Applying step cost capacity analysis to components of a records/workflow platform serving a local government unit:

- **On-premises server capacity for document processing**: If the LGU's IT infrastructure requires discrete server unit additions (each additional server handling a fixed increment of processing or storage capacity) to scale internal document processing capability, a step-cost model comparing this against commodity cloud infrastructure (which scales far more continuously, per typical cloud provider pricing models) would likely reinforce the already-strong buy recommendation established under Supply Market Analysis and Capacity Utilization, since the cloud alternative's smooth scalability avoids the sawtooth cost inefficiency inherent in discrete on-premises capacity additions.
- **Workflow/approval routing engine development team sizing**: If the internal development team responsible for the routing engine must be expanded in discrete increments (each additional developer representing a meaningful step in both cost and capacity, given the specialized domain knowledge required, per the Innovation and Knowledge Retention topic), a step-cost model would help the LGU identify the specific change-request volume thresholds at which adding another developer becomes justified, versus volume ranges where the existing team, even if somewhat strained, remains more cost-effective than the discrete jump to additional headcount — directly relevant given this activity's already-established make decision on strategic grounds, since even a favored make decision benefits from correctly modeling its true step-cost structure for internal capacity planning purposes.
- **Physical archive digitization capacity**: If digitizing historical paper records requires renting discrete blocks of scanning equipment and temporary staff (rather than continuously scalable capacity), a step-cost model applied to the one-time archive digitization effort (introduced in the Volume Sensitivity topic) would clarify whether the total historical volume justifies one, two, or more discrete capacity blocks internally, or whether an outsourced digitization vendor's more continuously scalable pricing remains favored throughout the relevant volume range, mirroring the worked numerical example's finding that buy can dominate across an entire practically relevant range once step costs are correctly modeled.

### Common Pitfalls

- **Applying the standard linear indifference point formula to only the initial or lowest capacity tier**, producing a calculated $V^*$ that appears valid but actually falls outside that tier's true operating range, leading to an incorrect make-or-buy conclusion.
- **Ignoring the sawtooth pattern's implication for volume near step boundaries**, failing to recognize that operating just above a capacity step can be substantially less cost-efficient than operating just below it, even at only marginally higher volume.
- **Treating capacity as continuously scalable when it is genuinely discrete**, applying the simple continuous linear model from the Indifference Point topic when the underlying resource (staff, equipment, facility space) can only be added in meaningful discrete increments, materially misstating the true cost structure.
- **Failing to check whether a calculated indifference point actually falls within its own assumed capacity band**, a specific and easily overlooked arithmetic validation step that, if skipped, can produce a confidently stated but invalid crossover volume.

### Mermaid Diagram: Step Cost Capacity Analysis Process

```mermaid
flowchart TD
    A[Identify Discrete Capacity Unit Size K and Incremental Fixed Cost] --> B[Define Capacity Bands Across Plausible Volume Range]
    B --> C[Calculate Band-Specific Fixed Cost for Each Band]
    C --> D[Calculate Indifference Point Within Each Band]
    D --> E{Does Calculated V-star Fall Within Its Own Band's Range?}
    E -- No --> F[Discard as Invalid: Favored Alternative is Consistent Throughout Band]
    E -- Yes --> G[Valid Indifference Point: Favored Alternative Changes Within Band]
    F --> H[Compile Full Piecewise Picture Across All Bands]
    G --> H
    H --> I[Flag Volume Ranges Near Capacity Steps as Higher-Risk Zones]
```

### Conclusion

Step Cost Capacity Expansion provides the necessary piecewise refinement to indifference point analysis whenever internal capacity can only be added in discrete units rather than scaling continuously, replacing the single linear fixed-cost assumption with a band-by-band model that captures the true sawtooth cost pattern this discreteness produces. Critically, an indifference point calculated within one capacity band must be validated as actually falling within that band's own volume range before being treated as a genuine crossover point — a calculated value falling outside its band, as demonstrated in the worked example, indicates the favored alternative remains constant throughout that entire band rather than shifting at the naively calculated threshold. This technique is particularly consequential in volume ranges immediately above a capacity step, where a make alternative's cost-competitiveness can degrade sharply due to a newly required, only partially amortized capacity increment — precisely the volume ranges the Volume Sensitivity framework identifies as warranting the closest scrutiny and the most active consideration of hedged or staged capacity commitment approaches.

**Related Topics**

- Break Even Volume and Indifference Point Analysis (Continuous-Cost Prerequisite Model)
- Volume Sensitivity and Demand Variability
- Capacity Utilization and Scale Considerations
- Avoidable Fixed Costs and Overhead Reallocation
- Hybrid and Staged Capacity Commitment Strategies
- Applying Total Cost of Ownership to Make and Buy Alternatives