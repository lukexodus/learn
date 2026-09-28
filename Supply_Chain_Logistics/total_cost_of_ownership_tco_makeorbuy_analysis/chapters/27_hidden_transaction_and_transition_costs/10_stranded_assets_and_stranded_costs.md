## Stranded Assets and Stranded Costs


### Definition and Scope

Stranded assets and stranded costs refer to fixed investments, capacity commitments, and overhead structures that lose all or part of their economic value or utilization once a make-or-buy decision shifts an activity away from the arrangement those investments were originally built to support. The term applies most directly to physical assets (equipment, facilities, specialized tooling) but extends conceptually to fixed cost structures and long-term commitments — such as long-term leases, take-or-pay contracts, or dedicated overhead capacity — that cannot be immediately or costlessly redeployed once the underlying activity is discontinued or moved externally.

**[Confirmed]** The concept of stranded assets originates most prominently in utility regulation and infrastructure economics, where it refers to capital investments made under one set of expected market or regulatory conditions that lose value when those conditions change; the same underlying logic — sunk, asset-specific investment that cannot be costlessly redeployed — applies directly to manufacturing and operational make-or-buy contexts.

### Distinction from Related Cost Categories

**Key Points**

- Stranded assets and costs are distinct from severance and restructuring costs: restructuring costs are the *transaction* costs of exiting an arrangement (severance payments, lease termination fees, legal costs), whereas stranded costs are the *residual value loss* embedded in assets and commitments that remain economically unproductive after the exit, whether or not a formal restructuring transaction occurs.
- Stranded costs are closely related to, but distinct from, sunk costs in the classical economic sense: a sunk cost is any past expenditure that cannot be recovered regardless of future decisions, whereas a stranded asset is specifically an asset that retains book value or ongoing carrying cost obligations (depreciation, lease payments, maintenance) despite no longer being productively utilized.
- [Inference] Stranded cost exposure is directly linked to the asset specificity concept in transaction cost economics: the more an asset was customized to a specific internal production activity or a specific supplier relationship, the less residual market value it retains once that activity or relationship ends, and the higher the resulting stranded cost.

### Categories of Stranded Assets and Costs

#### 1. Specialized Production Equipment and Tooling

Equipment or tooling built or purchased specifically to support internal production of a good now being sourced externally, which has little or no resale value or alternative use once internal production ceases.

$$C_{stranded\_equipment} = BookValue_{equipment} - MarketValue_{redeployment/resale}$$

**[Inference]** Highly customized, single-purpose tooling (e.g., a die or mold engineered for one specific part geometry) typically carries near-total stranded cost exposure, since such equipment has essentially no market outside the specific production context it was built for, whereas general-purpose equipment (e.g., a standard CNC machine usable across many part types) typically retains meaningful resale or redeployment value.

#### 2. Facility Capacity and Real Estate

Underutilized or vacated facility space that was sized or built to support the internal production volume of the activity now being outsourced, where the facility cannot be immediately subleased, sold, or repurposed without cost.

$$C_{stranded\_facility} = C_{ongoing\_carrying\_cost} \times T_{until\_disposition} + C_{disposition\_loss}$$

Where $C_{ongoing\_carrying\_cost}$ includes property tax, insurance, utilities, and maintenance on vacated or underutilized space, and $T_{until\_disposition}$ is the estimated time until the space is sold, subleased, or otherwise productively redeployed.

#### 3. Long-Term Supply and Utility Commitments

Take-or-pay contracts, long-term raw material supply agreements, or utility capacity commitments entered into to support internal production volume that becomes partially or wholly unneeded once the make-or-buy decision shifts volume externally.

$$C_{stranded\_commitments} = \sum_{t=1}^{T_{remaining}} \max(0, Q_{committed,t} - Q_{needed,t}) \times P_{contract,t}$$

Where the summation captures the cost of contractually committed volume in excess of actual ongoing need, over the remaining term of the commitment.

#### 4. Dedicated Overhead and Shared Service Allocation

Fixed overhead structures (e.g., a dedicated maintenance department, a shared engineering support function) originally sized to support the internal production volume of the activity now being outsourced, where the overhead cannot be proportionally reduced because it also supports other, unrelated internal activities.

**[Inference]** This category is often the most difficult to quantify precisely, because it requires isolating the portion of a shared overhead structure attributable specifically to the activity being outsourced, distinct from the portion that continues to be genuinely needed to support remaining internal operations — an allocation exercise that is inherently judgment-dependent rather than mechanically derived.

$$C_{stranded\_overhead} = C_{total\_shared\_overhead} \times \left( \frac{Allocation_{outsourced\_activity}}{Total\ Allocation} \right) \times (1 - Reduction_{achieved})$$

Where $Reduction_{achieved}$ represents the fraction of the allocated overhead that management is actually able to eliminate or redeploy, which is frequently less than 100% due to the indivisibility of shared resources (e.g., a facilities manager who oversees multiple activities cannot generally be reduced to a fractional headcount).

#### 5. Unamortized Intangible Investments

Investments in process-specific software licenses, proprietary internal tooling designs, certifications, or specialized training programs tied specifically to the internal production method now being discontinued.

$$C_{stranded\_intangibles} = UnamortizedBookValue_{intangible} - ResidualValue_{alternative\_use}$$

### Aggregate Stranded Asset and Cost Formula

$$C_{stranded,total} = C_{stranded\_equipment} + C_{stranded\_facility} + C_{stranded\_commitments} + C_{stranded\_overhead} + C_{stranded\_intangibles}$$

This figure represents a genuine economic cost of the make-or-buy transition and should be incorporated into the total cost of ownership and net present value comparison between the make and buy alternatives, even though a substantial portion of it may already be "sunk" in the classical economic sense at the moment the decision is being evaluated.

$$NPV_{buy\ decision} = \sum_{t=1}^{T} \frac{Savings_t}{(1+r)^t} - C_{restructuring,total} - C_{stranded,total}$$

**[Inference]** A frequently debated point in applying classical sunk cost logic to this category is that, while the *past* expenditure on a now-stranded asset is indeed unrecoverable and should not by itself justify continuing an inefficient make decision purely to "use up" the asset, the *ongoing* carrying costs of a stranded asset (property tax, maintenance, lease payments, insurance) are genuinely forward-looking and decision-relevant, and should be included in the comparison — the distinction between the irrecoverable historical outlay and the avoidable ongoing carrying cost is important to maintain analytically.

### The Sunk Cost Fallacy Risk in Make-or-Buy Decisions

**[Confirmed]** A well-documented behavioral bias in decision-making under the sunk cost fallacy is the tendency to continue an inferior course of action (in this context, continuing to make internally) specifically because significant past investment has already been made in the necessary equipment or facilities, even when that past investment has no bearing on the correct forward-looking economic comparison.

**[Inference]** Recognizing stranded asset exposure explicitly in the make-or-buy quantitative model serves a dual purpose: it ensures genuine forward-looking carrying costs of stranded assets are properly counted as a real cost of switching to buy, while also making the magnitude of the *already-sunk* historical investment visible and explicitly separated from the decision logic, reducing the risk that decision-makers implicitly weight the irrecoverable historical cost in a forward-looking comparison where it does not belong.

### Stranded Cost Recognition Flow

```mermaid
flowchart TD
    A[Make-or-Buy Decision Shifts Activity Externally] --> B[Inventory Assets and Commitments Tied to Discontinued Internal Activity]
    B --> C{Asset Type}
    C -->|Specialized Equipment/Tooling| D[Assess Resale/Redeployment Value]
    C -->|Facility Capacity| E[Assess Sublease/Disposition Timeline and Carrying Cost]
    C -->|Long-Term Commitments| F[Assess Excess Committed Volume vs. Remaining Term]
    C -->|Shared Overhead| G[Allocate Overhead Attributable to Discontinued Activity]
    C -->|Intangible Investments| H[Assess Unamortized Value vs. Alternative Use]
    D --> I[Sum: Total Stranded Cost Exposure]
    E --> I
    F --> I
    G --> I
    H --> I
    I --> J[Separate Irrecoverable Historical Cost from Forward-Looking Carrying Cost]
    J --> K[Incorporate Forward-Looking Carrying Cost into Make-or-Buy NPV]
    J --> L[Exclude Historical Sunk Cost from Forward-Looking Decision Logic]
```

### Stranded Cost vs. Redeployable Value (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320">
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold">Asset Specificity vs. Stranded Cost Exposure (svg_diagram)</text>
<line x1="60" y1="260" x2="660" y2="260" stroke="#333" stroke-width="2" />
<line x1="60" y1="260" x2="60" y2="50" stroke="#333" stroke-width="2" />
<text x="30" y="150" font-size="11" transform="rotate(-90 30 150)">Stranded Cost Exposure</text>
<text x="360" y="290" text-anchor="middle" font-size="11">Asset Specificity (General-Purpose → Highly Specialized)</text>
<path d="M 80 240 Q 250 200 400 130 T 640 70" fill="none" stroke="#e57373" stroke-width="3" />
<circle cx="140" cy="228" r="6" fill="#a8d5ba" />
<text x="140" y="215" text-anchor="middle" font-size="10">General CNC</text>
<text x="140" y="245" text-anchor="middle" font-size="9">Machine</text>
<circle cx="580" cy="82" r="6" fill="#e57373" />
<text x="580" y="65" text-anchor="middle" font-size="10">Single-Part</text>
<text x="580" y="100" text-anchor="middle" font-size="9">Custom Die/Mold</text>
</svg>

### Worked Example

A firm is evaluating outsourcing a machined component currently produced on a dedicated production line.

| Stranded Cost Component | Amount |
| --- | --- |
| Specialized tooling (book value $180,000; estimated scrap/resale value $15,000) | $165,000 |
| Facility space carrying cost (2,000 sq ft, estimated 18 months until sublease at $8/sq ft/month) | $288,000 |
| Long-term raw material supply commitment (2 years remaining, 30% excess volume at $120,000/year committed) | $72,000 |
| Allocated shared maintenance overhead (estimated 15% attributable, only 40% reduction achievable) | $27,000 |
| Unamortized proprietary fixture design costs | $22,000 |
| **Total stranded cost exposure** | **$574,000** |

This $574,000 stranded cost exposure must be weighed against the projected ongoing savings from outsourcing, in addition to (and distinct from) any separately calculated severance and restructuring costs, when constructing the full net present value comparison for the make-or-buy decision.

### Common Pitfalls

- **Allowing sunk historical investment to bias the forward-looking decision (sunk cost fallacy)**: Continuing to make a component internally specifically because significant past investment was made in the production line, even when the forward-looking economics clearly favor buying, is a classic application of the sunk cost fallacy that a rigorous make-or-buy analysis should explicitly guard against.
- **Ignoring genuinely forward-looking carrying costs of stranded assets**: Conversely, failing to include the ongoing carrying costs of assets that will become stranded (property tax, maintenance, lease payments) in the forward-looking comparison understates the true cost of the buy alternative.
- **Overestimating overhead reduction achievable from outsourcing**: Assuming that all allocated shared overhead will be eliminated when only a fraction is actually achievable due to the indivisibility of shared resources (e.g., a single facilities manager overseeing multiple product lines) leads to overstated projected savings.
- **Failing to inventory long-term commitments tied to internal production volume**: Overlooking take-or-pay contracts, long-term utility commitments, or raw material supply agreements sized to internal production volume can result in unanticipated stranded cost exposure discovered only after the make-or-buy decision has already been implemented.

### Next Steps

- Severance and Restructuring Costs
- Transition and Knowledge Transfer Costs
- Asset Impairment and Write-Off Accounting Treatment (GAAP/IFRS)
- Sunk Cost Fallacy and Relevant Cost Analysis in Decision-Making
- Asset Specificity and the Fundamental Transformation (Transaction Cost Economics)
- Total Cost of Ownership (TCO) Aggregation Across Hidden Cost Categories