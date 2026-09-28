## Scope Change and Change Order Costs


### Definition and Scope

Scope change and change order costs are the costs incurred when the originally agreed-upon scope, specification, quantity, or terms of a make-or-buy arrangement must be modified after the initial contract or internal production plan has been finalized. In a buy arrangement, this cost category captures the administrative, negotiation, and often price-premium costs associated with formally amending a supplier contract; in a make arrangement, it captures the cost of internal re-planning, re-tooling, or re-scheduling when production scope changes after initial commitment.

**[Confirmed]** Scope change management is a well-established discipline within project and contract management, typically formalized through a change control process that governs how proposed changes are requested, evaluated, approved, priced, and implemented.

### Why Scope Change Costs Are Distinct from Ordinary Coordination Costs

**Key Points**

- Routine coordination and communication costs (addressed separately in this cost framework) cover the ongoing operational information exchange needed to execute an unchanged scope of work.
- Scope change and change order costs specifically address the cost consequence of a scope departure from what was originally contracted or planned — a materially different category because it often involves formal contractual amendment, re-pricing, and potential renegotiation leverage dynamics rather than routine operational exchange.
- [Inference] Scope change costs tend to be irregular and event-driven rather than steady-state recurring costs, making them harder to forecast precisely and better suited to probabilistic or scenario-based estimation than a simple annualized run-rate.

### Components of Scope Change and Change Order Cost

#### 1. Change Request Administration

Cost of formally documenting, submitting, and processing a change request, including the internal workflow for change evaluation and approval.

$$C_{change\_admin} = N_{change\_requests} \times H_{admin\_per\_request} \times W_{admin\_rate}$$

#### 2. Technical and Engineering Re-Evaluation

Cost of engineering time required to assess the technical impact of a proposed scope change, including redesign, re-specification, and impact analysis on adjacent systems or components.

$$C_{technical\_reeval} = N_{change\_requests} \times H_{engineering\_per\_change} \times W_{engineering\_rate}$$

#### 3. Contractual Amendment and Legal Review

Cost of legal review and formal contract amendment execution for each approved change, distinct from the original contract negotiation cost.

C_{legal\_amendment} = N_{approved\_changes} \times H_{legal\_per\_amendment} \times W_{legal\_rate}$}

#### 4. Price Premium for Post-Award Changes

**[Confirmed]** In contract management practice, suppliers frequently price post-award scope changes at a premium relative to what the same scope would have cost if included in the original competitive bid, because the change occurs outside the competitive tension of the original bidding process and the supplier holds increased negotiating leverage once already engaged (a dynamic closely related to the "fundamental transformation" concept in transaction cost economics, where a competitive ex-ante market position shifts to a small-numbers bilateral bargaining position ex-post).

$$C_{price\_premium} = \sum_{c=1}^{k} (P_{post-award,c} - P_{would-have-been-if-in-original-bid,c})$$

Where the summation runs over $k$ approved changes, and the premium term reflects the incremental price attributable specifically to the change occurring after contract award rather than during initial competitive negotiation.

**[Inference]** The magnitude of this price premium tends to be larger for changes involving specialized or asset-specific work, where the supplier's post-award leverage is greatest, and smaller for changes involving standardized or commodity elements that remain subject to competitive market pricing even after the original award.

#### 5. Schedule Disruption and Expediting Costs

Cost of schedule impacts caused by a scope change, including expediting fees, overtime labor, and the opportunity cost of delayed downstream activities dependent on the changed scope.

$$C_{schedule\_disruption} = C_{expediting\_fees} + C_{overtime\_labor} + C_{downstream\_delay\_impact}$$

#### 6. Internal Re-Planning Cost (Make-Side Equivalent)

For the make alternative, the cost of internal re-planning when production scope changes after initial commitment: re-scheduling production runs, re-tooling, and re-training staff on revised specifications.

$$C_{internal\_replanning} = H_{planning} \times W_{planning\_rate} + C_{retooling} + C_{retraining}$$

### Aggregate Scope Change and Change Order Cost Formula

$$C_{scope\_change,total} = C_{change\_admin} + C_{technical\_reeval} + C_{legal\_amendment} + C_{price\_premium} + C_{schedule\_disruption}$$

For the make-or-buy comparison, both alternatives should be evaluated for their expected scope change cost exposure over the relevant time horizon, typically estimated probabilistically given the uncertain frequency and magnitude of future scope changes:

$$E[C_{scope\_change}] = \sum_{i=1}^{n} P_i \times C_{scope\_change,i}$$

Where $P_i$ is the estimated probability of scope change scenario $i$ occurring over the contract or production term, and $C_{scope\_change,i}$ is the associated cost of that scenario, consistent with the expected value approach used elsewhere in quantitative make-or-buy analysis.

### Scope Change Cost Asymmetry Between Make and Buy

**[Inference]** A key analytical consideration in make-or-buy decisions involving activities expected to have material scope volatility (e.g., evolving specifications, uncertain final requirements, or technology in active development) is that the cost of accommodating scope change is frequently asymmetric between the make and buy alternatives:

- **Internal (make) scope change**: Generally benefits from direct management authority over the resource performing the work, which can reduce the negotiation and price-premium components of scope change cost, though internal re-planning, re-tooling, and schedule disruption costs still apply.
- **External (buy) scope change**: Generally carries the additional price-premium and contractual amendment cost components arising from the post-award bargaining dynamic described above, on top of comparable technical re-evaluation and schedule disruption costs.

This asymmetry is frequently cited as a rationale for retaining highly volatile, evolving-specification work in-house (make) rather than outsourcing it, even when a stable-specification version of the same work might otherwise favor a buy decision on pure unit-cost grounds.

### Scope Change Process Flow

```mermaid
flowchart TD
    A[Scope Change Identified] --> B[Change Request Submitted and Documented]
    B --> C[Technical / Engineering Impact Assessment]
    C --> D{Change Approved Internally?}
    D -->|No| E[Change Rejected or Deferred]
    D -->|Yes| F{Make or Buy Arrangement?}
    F -->|Make| G[Internal Re-Planning: Schedule, Tooling, Training]
    F -->|Buy| H[Formal Change Order Submitted to Supplier]
    H --> I[Supplier Price Quote for Change]
    I --> J{Price Premium Acceptable?}
    J -->|No| K[Negotiate or Escalate]
    J -->|Yes| L[Legal Review and Contract Amendment]
    K --> L
    G --> M[Implement Scope Change]
    L --> M
    M --> N[Update Total Cost of Ownership Estimate]
```

### Change Order Cost Premium Illustration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300">
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold">Post-Award Change Order Price Premium (svg_diagram)</text>
<line x1="60" y1="250" x2="660" y2="250" stroke="#333" stroke-width="2" />
<line x1="60" y1="250" x2="60" y2="50" stroke="#333" stroke-width="2" />
<text x="30" y="150" font-size="11" transform="rotate(-90 30 150)">Unit Price</text>
<rect x="140" y="180" width="120" height="70" fill="#a8d5ba" stroke="#333" stroke-width="2" />
<text x="200" y="220" text-anchor="middle" font-size="11">Original</text>
<text x="200" y="235" text-anchor="middle" font-size="11">Competitive Bid</text>
<rect x="420" y="100" width="120" height="150" fill="#e57373" stroke="#333" stroke-width="2" />
<text x="480" y="180" text-anchor="middle" font-size="11">Post-Award</text>
<text x="480" y="195" text-anchor="middle" font-size="11">Change Order</text>
<line x1="260" y1="180" x2="420" y2="100" stroke="#333" stroke-width="1.5" stroke-dasharray="4,3" />
<text x="330" y="130" text-anchor="middle" font-size="11" font-style="italic">Bargaining leverage</text>
<text x="330" y="145" text-anchor="middle" font-size="11" font-style="italic">premium</text>
<line x1="565" y1="100" x2="565" y2="180" stroke="#333" stroke-width="1" />
<line x1="558" y1="100" x2="572" y2="100" stroke="#333" stroke-width="1" />
<line x1="558" y1="180" x2="572" y2="180" stroke="#333" stroke-width="1" />
<text x="600" y="145" font-size="10">Premium</text>
</svg>

### Worked Example

A firm contracts an external supplier to produce a custom assembly under a fixed-price contract. Mid-contract, an engineering change is required to modify the assembly's mounting interface.

**Change cost breakdown:**

| Component | Amount |
| --- | --- |
| Change request administration (16 hrs at $55/hr) | $880 |
| Technical re-evaluation (24 hrs engineering at $95/hr) | $2,280 |
| Legal review and amendment (6 hrs at $250/hr) | $1,500 |
| Supplier's quoted price for the change | $18,000 |
| Estimated price if included in original competitive bid | $13,500 |
| Price premium (post-award vs. original bid) | $4,500 |
| Schedule disruption / expediting fee | $2,200 |
| **Total scope change cost** | **$11,360** (excluding base change price) |

$$C_{scope\_change,total} = 880 + 2{,}280 + 1{,}500 + 4{,}500 + 2{,}200 = \$11{,}360$$

This figure represents the cost attributable specifically to the change process and post-award leverage dynamic, over and above what the equivalent scope would have cost if correctly anticipated and included in the original contract or production plan.

### Common Pitfalls

- **Failing to anticipate scope volatility at the outset of the make-or-buy decision**: Treating the original specification as fixed and certain when historical experience suggests specifications for similar work commonly evolve, leading to underestimated total lifecycle cost for the buy alternative in particular.
- **Ignoring the post-award price premium dynamic**: Assuming that a supplier will price a mid-contract change at the same rate as the original competitive bid, when contract management experience indicates post-award changes are frequently priced at a premium due to reduced competitive pressure.
- **Treating all scope changes as equally costly regardless of asset specificity**: [Inference] A scope change affecting a highly specialized, supplier-specific element of the work is more likely to carry a large price premium than a change affecting a standardized, commodity element still subject to competitive market alternatives.
- **Omitting expected scope change cost from the initial make-or-buy business case entirely**: Excluding a probabilistic estimate of future scope change cost from the total cost of ownership model, rather than incorporating an expected-value adjustment based on the historical frequency of scope changes for similar work, can materially understate the true lifecycle cost of either alternative.

### Next Steps

- Search, Negotiation, Monitoring, and Enforcement Costs (Transaction Cost Framework)
- Asset Specificity and the Fundamental Transformation in Post-Award Bargaining
- Contract Management and Governance Costs
- Make or Buy Decision Trees and Expected Value
- Fixed-Price vs. Cost-Plus vs. Time-and-Materials Contract Structures and Change Risk
- Total Cost of Ownership (TCO) Aggregation Across Hidden Cost Categories