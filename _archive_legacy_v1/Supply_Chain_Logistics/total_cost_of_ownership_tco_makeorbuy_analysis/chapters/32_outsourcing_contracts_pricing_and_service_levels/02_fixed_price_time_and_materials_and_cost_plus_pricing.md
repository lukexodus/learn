## Fixed Price, Time and Materials, and Cost Plus Pricing


### Definition and Purpose

These are the three foundational contract pricing models used to compensate an external vendor or service provider under an outsourcing arrangement. Each model allocates **cost-overrun risk**, **scope-flexibility**, and **administrative burden** differently between buyer and vendor, which directly determines how each should be modeled in a Total Cost of Ownership (TCO) analysis and which is appropriate for a given make-or-buy decision.

- **Fixed Price (FP)**: Vendor commits to deliver a defined scope for a pre-agreed total price, regardless of actual effort or cost incurred.
- **Time and Materials (T&M)**: Buyer pays for actual labor hours (at agreed rates) plus actual material/expense costs incurred, with no cap unless explicitly negotiated.
- **Cost Plus (Cost-Plus-Fee)**: Buyer reimburses the vendor's actual allowable costs plus an agreed fee or margin (fixed fee, percentage of cost, or incentive-based fee).

### Key Points

- **Risk allocation is the primary differentiator**: FP shifts overrun risk to the vendor; T&M shifts it to the buyer; Cost Plus shares it, with the specific fee structure determining how much.
- **Scope certainty drives model selection**: Well-defined, stable scope favors Fixed Price. Exploratory, evolving, or hard-to-estimate scope favors T&M or Cost Plus.
- **Price premium reflects risk transfer**: Vendors price in a risk premium when accepting overrun exposure, so Fixed Price quotes are typically higher than a T&M estimate of the same nominal effort — this premium is the cost of risk transfer and must be captured in TCO comparisons.
- **Administrative burden differs**: T&M and Cost Plus require ongoing invoice verification, timesheet audits, and cost substantiation — a recurring transaction cost often underestimated in simple price comparisons.
- **Hybrid and variant structures are common in practice**: capped T&M, fixed-price-with-incentive-fee (FPIF), cost-plus-incentive-fee (CPIF), and milestone-based fixed price all blend elements of the three base models.

### Comparative Model Structure

| Dimension | Fixed Price | Time & Materials | Cost Plus |
| --- | --- | --- | --- |
| Overrun risk holder | Vendor | Buyer | Shared (buyer bears cost risk, fee is contained) |
| Scope definition required upfront | High | Low–Medium | Medium |
| Buyer administrative burden | Low (post-award) | High (ongoing verification) | High (cost audit/substantiation) |
| Vendor incentive | Minimize effort, control scope tightly | Maximize billable hours (misalignment risk) | Minimize true cost (if fixed fee); may inflate cost (if % of cost) |
| Best suited for | Well-defined, repeatable scope | Exploratory, R&D, evolving requirements | Government/regulated contracts, complex long-duration programs |
| Price transparency to buyer | Low (bundled into single price) | High (itemized) | High (itemized, audited) |
| Typical use case | Software migration, construction, defined deliverables | Staff augmentation, agile development, consulting | Aerospace/defense, large capital projects, R&D contracts |

### Fixed Price — Mechanics and Variants

Under Fixed Price, the vendor bears the cost variance:

$$\text{Vendor Margin} = P_{fixed} - C_{actual}$$

where $P_{fixed}$ is the agreed contract price and $C_{actual}$ is the vendor's true incurred cost. If $C_{actual}$ exceeds $P_{fixed}$, the vendor absorbs the loss (subject to change-order provisions for scope changes initiated by the buyer).

**Common variants:**

- **Firm Fixed Price (FFP)**: No price adjustment regardless of cost experience.
- **Fixed Price with Economic Price Adjustment (FP-EPA)**: Price adjusts for defined external factors (e.g., raw material index, currency fluctuation) — used in long-duration contracts to protect against uncontrollable cost drivers.
- **Fixed Price Incentive Fee (FPIF)**: A target cost and target profit are set; actual cost variance above/below target is shared between buyer and vendor per a pre-agreed share ratio, up to a ceiling price beyond which the vendor bears 100% of overrun.

### Time and Materials — Mechanics and Variants

$$\text{Cost}_{T\&M} = \sum_{i=1}^{n} h_i \cdot r_i + \sum_{j} m_j$$

where $h_i$ is hours billed by resource $i$, $r_i$ is that resource's contracted hourly/daily rate, and $m_j$ is reimbursable material or expense item $j$.

**Common variants:**

- **Not-to-Exceed (NTE) / Capped T&M**: A ceiling total is set; vendor bears risk beyond the cap, converting the arrangement to de facto Fixed Price once the cap is reached.
- **Blended Rate T&M**: A single average hourly rate is used across a team of mixed seniority, simplifying invoicing at the cost of rate transparency.

### Cost Plus — Mechanics and Variants

$$\text{Total Payment} = C_{actual} + F$$

where $F$ is the fee, which can take several forms:

- **Cost Plus Fixed Fee (CPFF)**: $F$ is a fixed dollar amount regardless of actual cost — removes incentive for the vendor to inflate costs but provides no incentive to reduce them either.
- **Cost Plus Percentage of Cost (CPPC)**: $F = k \cdot C_{actual}$ for constant $k$ — creates a perverse incentive to increase costs, since fee scales with spend; disfavored in well-governed contracts and prohibited in many public-sector procurement regulations.
- **Cost Plus Incentive Fee (CPIF)**: Fee varies based on performance against a target cost, sharing savings/overruns between buyer and vendor similar to FPIF.
- **Cost Plus Award Fee (CPAF)**: Fee includes a subjective performance-based award pool assessed periodically by the buyer.

### Risk-Reward Comparison (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 380">
\<style\>
.axis { stroke: #333; stroke-width: 1.5; }
.label { font-family: sans-serif; font-size: 13px; fill: #1a1a1a; }
.title { font-family: sans-serif; font-size: 15px; font-weight: bold; fill: #1a1a1a; }
.fp { fill: #d94f4f; }
.tm { fill: #4f8fd9; }
.cp { fill: #4fbf7c; }
\</style\>
<text x="410" y="25" text-anchor="middle" class="title">Vendor Overrun Risk vs. Buyer Cost Certainty (svg_diagram)</text>
<line x1="100" y1="320" x2="750" y2="320" class="axis" />
<line x1="100" y1="320" x2="100" y2="60" class="axis" />
<text x="425" y="355" text-anchor="middle" class="label">Buyer Cost Certainty (Low → High)</text>
<text x="60" y="190" text-anchor="middle" class="label" transform="rotate(-90 60,190)">Vendor Risk Exposure</text>
<circle cx="640" cy="110" r="28" class="fp" />
<text x="640" y="115" text-anchor="middle" fill="white" class="label">FP</text>
<text x="640" y="155" text-anchor="middle" class="label">High vendor risk,</text>
<text x="640" y="170" text-anchor="middle" class="label">high buyer certainty</text>
<circle cx="220" cy="280" r="28" class="tm" />
<text x="220" y="285" text-anchor="middle" fill="white" class="label">T&amp;M</text>
<text x="220" y="315" text-anchor="middle" class="label">Low vendor risk,</text>
<text x="140" y="330" text-anchor="middle" class="label">low buyer certainty</text>
<circle cx="430" cy="195" r="28" class="cp" />
<text x="430" y="200" text-anchor="middle" fill="white" class="label">Cost+</text>
<text x="430" y="235" text-anchor="middle" class="label">Shared risk,</text>
<text x="430" y="250" text-anchor="middle" class="label">medium certainty</text>
</svg>

### Model Selection Decision Flow (Mermaid)

```mermaid
flowchart TD
    A[Define Engagement] --> B{Is scope fully defined and stable?}
    B -- Yes --> C{Is duration short/medium?}
    C -- Yes --> D[Fixed Price]
    C -- No --> E[Fixed Price with EPA or Milestone-Based]
    B -- No --> F{Is close cost control still required?}
    F -- Yes, buyer needs visibility --> G[Cost Plus Fixed Fee or CPIF]
    F -- No, flexibility prioritized --> H{Is a cost ceiling acceptable?}
    H -- Yes --> I[Capped / Not-to-Exceed T&M]
    H -- No --> J[Standard Time and Materials]
```

### Example

A company outsources two distinct engagements to the same IT vendor:

1. **Data center migration** (well-defined scope, fixed deliverable list, 6-month timeline) → priced as **Fixed Price** at $1.8M, with a Fixed Price Incentive Fee clause sharing cost savings 70/30 (buyer/vendor) if the vendor completes under a $1.6M target cost.
2. **AI feature prototyping** (exploratory, requirements likely to evolve) → priced as **capped Time and Materials** at a blended rate of $145/hour, with a not-to-exceed ceiling of $400K over 4 months, reviewed monthly against burn rate.

The TCO comparison between these two shows the Fixed Price engagement carrying an embedded ~10–15% risk premium over the vendor's estimated cost basis [Inference: risk premium percentage is illustrative; actual premiums vary by vendor, market, and negotiating leverage], while the T&M engagement's TCO carries higher variance and requires ongoing burn-rate governance to avoid runaway costs.

### Common Pitfalls

- **Applying Fixed Price to poorly defined scope**: Forces the vendor to either pad the price heavily to cover uncertainty or aggressively resist scope changes via change orders — both inflate realized TCO or damage the relationship.
- **Applying T&M without governance**: Absent burn-rate tracking and milestone checkpoints, T&M engagements are prone to scope creep and cost overrun since the vendor has limited incentive to control hours.
- **CPPC-style incentive misalignment**: Any fee structure that scales with cost creates a structural incentive to increase spend; regulated procurement environments (e.g., U.S. federal contracting under FAR) generally prohibit percentage-of-cost fee arrangements for this reason [Unverified: specific regulatory prohibitions vary by jurisdiction and contract type].
- **Ignoring administrative TCO**: T&M and Cost Plus models require ongoing invoice/timesheet audit capacity; failing to account for this buyer-side overhead understates the true comparative cost of these models against Fixed Price.
- **Underestimating change-order cost inflation under Fixed Price**: Buyer-initiated scope changes to a Fixed Price contract typically carry a negotiating disadvantage since the vendor holds pricing leverage once work is underway.

### Related Topics

- Change Order and Scope Control Procedures
- Service Level Agreements (SLAs): Metrics, Penalties, and Credits
- Should-Cost Modeling for Vendor Price Benchmarking
- Risk Premiums in Vendor Pricing and Contract Structuring
- Earned Value Management for Cost-Plus and Incentive-Fee Contracts
- Vendor Invoice Auditing and Cost Substantiation Processes