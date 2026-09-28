## Supply Continuity Risk


### Definition and Scope

Supply continuity risk is the risk that a source of supply — whether an external supplier in a "buy" arrangement or an internal production capability in a "make" arrangement — becomes unable to deliver the required good or service, in the required quantity, quality, or timeframe, due to a disruption event. In the context of make-or-buy analysis, supply continuity risk assessment evaluates how each sourcing alternative differs in its exposure to disruption, its resilience in absorbing disruption when it occurs, and the cost consequence if continuity is actually interrupted.

**[Confirmed]** Supply continuity risk has received substantially increased attention in supply chain management and operations literature following widely documented disruption events (natural disasters, geopolitical conflict, pandemics, and critical supplier failures) that exposed the vulnerability of highly optimized, low-redundancy global supply chains, prompting many organizations to reassess the risk-adjusted total cost of their sourcing decisions rather than relying solely on unit cost comparisons.

### Why Supply Continuity Risk Belongs in Quantitative Make-or-Buy Analysis

**Key Points**

- A make-or-buy comparison based solely on expected-value unit cost, without incorporating the probability and cost consequence of a supply disruption, can favor an alternative that is cheaper on average but carries a materially higher tail risk of catastrophic disruption cost.
- [Inference] This connects directly to the risk attitude and expected utility considerations discussed under make-or-buy decision trees: an organization that is risk-averse toward supply disruption (because the consequence of a stockout is severe — lost sales, contractual penalties, reputational damage) may rationally prefer a higher-expected-cost alternative that carries lower disruption risk, even when a pure expected-value comparison favors the riskier option.
- Supply continuity risk is not a single risk but an aggregate of several distinct risk drivers, each with different likelihood profiles and different mitigation approaches.

### Categories of Supply Continuity Risk

#### 1. Single-Source Concentration Risk

Risk arising from dependence on a single supplier (or single internal production line) for a critical good or service, with no readily available alternative source if that single source fails.

$$Risk_{concentration} = P_{single\_source\_failure} \times C_{disruption\_impact}$$

**[Inference]** Single-sourcing is frequently adopted specifically because it enables better pricing, deeper relationship investment, and reduced qualification and governance cost (as discussed under multi-supplier qualification cost trade-offs), meaning the decision to single-source or multi-source is itself a risk-cost trade-off rather than a straightforward choice.

#### 2. Geographic Concentration Risk

Risk arising from sourcing a good or service from a single geographic region or facility, exposing the supply chain to region-specific disruption events: natural disasters, political instability, regulatory changes, or infrastructure failures concentrated in that location.

$$Risk_{geographic} = P_{regional\_disruption\_event} \times C_{disruption\_impact} \times (1 - Diversification_{factor})$$

Where $Diversification_{factor}$ reflects the degree to which supply is spread across multiple geographically uncorrelated locations, reducing the probability that a single regional event disrupts the entire supply base simultaneously.

#### 3. Financial Viability Risk of the Supplier

Risk that a supplier experiences financial distress or insolvency during the contract term, resulting in service interruption, quality degradation, or complete cessation of supply.

**[Confirmed]** Financial viability screening, discussed under supplier selection and qualification costs, is a standard mitigation practice specifically targeting this risk category, though ongoing financial health monitoring throughout the contract term (rather than only at initial qualification) is necessary to manage this risk over the full contract life, since a supplier's financial condition can deteriorate after initial qualification.

$$Risk_{financial} = P_{supplier\_insolvency\_over\_term} \times C_{disruption\_impact} \times C_{replacement\_sourcing\_urgency\_premium}$$

#### 4. Capacity Constraint Risk

Risk that a supplier's (or internal production line's) capacity becomes insufficient to meet the buying organization's demand, either due to the buyer's own demand growth exceeding what was originally contracted, or due to the supplier's capacity being allocated to competing customers during periods of high market demand.

$$Risk_{capacity} = P_{demand\_exceeds\_committed\_capacity} \times C_{unfulfilled\_demand\_cost}$$

#### 5. Quality and Process Failure Risk

Risk that a systemic quality failure or process breakdown at the source of supply causes an extended production halt while the root cause is identified and corrected, distinct from routine nonconformance management addressed under quality assurance and oversight costs.

$$Risk_{quality\_failure} = P_{systemic\_quality\_failure} \times C_{extended\_production\_halt\_impact}$$

#### 6. Logistics and Transportation Disruption Risk

Risk arising from disruption to the transportation and logistics infrastructure connecting the source of supply to the point of use, including port disruptions, carrier capacity shortages, and customs or border delays, particularly relevant for geographically distant or international sourcing arrangements.

$$Risk_{logistics} = P_{transportation\_disruption} \times C_{delay\_impact} \times L_{transit\_distance/complexity\_factor}$$

### Aggregate Supply Continuity Risk-Adjusted Cost Formula

$$C_{risk-adjusted} = C_{base} + \sum_{k} Risk_k$$

Where $C_{base}$ is the nominal expected cost of the sourcing alternative (unit price plus other cost categories addressed elsewhere in this framework) and the summation adds the expected cost contribution of each supply continuity risk category identified above.

This risk-adjusted cost can then be compared across make and buy alternatives on a like-for-like basis:

$$\text{Decision} = \begin{cases} \text{Make} & \text{if } C_{risk-adjusted,make} < C_{risk-adjusted,buy} \\ \text{Buy} & \text{if } C_{risk-adjusted,buy} < C_{risk-adjusted,make} \end{cases}$$

**[Inference]** Internal (make) production is not inherently immune to supply continuity risk; internal capacity constraints, internal equipment failure, and internal labor disruption (e.g., strikes, where applicable) represent analogous risk categories that should be estimated for the make alternative rather than assumed to be zero, consistent with the general principle applied throughout this cost framework of estimating comparable cost and risk categories for both alternatives rather than only for the buy side.

### Risk Mitigation Strategies and Their Cost Trade-Offs

**Key Points**

- **Multi-sourcing / dual-sourcing**: Reduces single-source concentration risk but increases qualification cost (as discussed under supplier selection and qualification costs) and may forgo volume-based pricing advantages available under single-source consolidation.
- **Geographic diversification**: Reduces geographic concentration risk but may increase coordination cost (as discussed under coordination and communication costs) and cultural/language/time zone cost if diversification spans multiple distant regions.
- **Safety stock / buffer inventory**: Reduces the immediate impact of a short-duration disruption but incurs carrying cost and does not protect against extended disruption events exceeding the buffer's coverage period.
- **Dual-source with primary/backup structure**: A hybrid approach maintaining a primary supplier for the majority of volume and a qualified backup supplier for a smaller allocation, balancing risk mitigation against the full cost of true dual-sourcing.
- [Inference] Each mitigation strategy itself carries a cost that must be weighed against the risk reduction it achieves, meaning the optimal degree of risk mitigation is itself a cost-benefit decision rather than a target of unconditionally minimizing risk regardless of cost.

### Supply Continuity Risk Assessment Flow

```mermaid
flowchart TD
    A[Identify Sourcing Alternative: Make or Buy] --> B[Assess Single-Source Concentration Risk]
    A --> C[Assess Geographic Concentration Risk]
    A --> D[Assess Supplier/Internal Financial and Capacity Risk]
    A --> E[Assess Quality/Process Failure Risk]
    A --> F[Assess Logistics and Transportation Risk]
    B --> G[Estimate Probability and Impact for Each Risk Category]
    C --> G
    D --> G
    E --> G
    F --> G
    G --> H[Sum: Total Risk-Adjusted Cost Addition]
    H --> I[Add to Base Cost to Obtain Risk-Adjusted Total Cost]
    I --> J{Compare Risk-Adjusted Cost: Make vs. Buy}
    J --> K[Evaluate Mitigation Strategies and Their Incremental Cost]
    K --> L[Select Sourcing Alternative and Mitigation Approach Balancing Cost and Risk Tolerance]
```

### Risk Category Contribution Breakdown (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320">
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold">Supply Continuity Risk Contribution by Category (svg_diagram)</text>
<rect x="80" y="60" width="560" height="30" fill="#e57373" stroke="#333" />
<text x="360" y="80" text-anchor="middle" font-size="11">Single-Source Concentration Risk</text>
<rect x="80" y="95" width="420" height="30" fill="#f0b27a" stroke="#333" />
<text x="290" y="115" text-anchor="middle" font-size="11">Geographic Concentration Risk</text>
<rect x="80" y="130" width="320" height="30" fill="#f5d76e" stroke="#333" />
<text x="240" y="150" text-anchor="middle" font-size="11">Financial Viability Risk</text>
<rect x="80" y="165" width="260" height="30" fill="#a8d5ba" stroke="#333" />
<text x="210" y="185" text-anchor="middle" font-size="11">Capacity Constraint Risk</text>
<rect x="80" y="200" width="200" height="30" fill="#a8c6d5" stroke="#333" />
<text x="180" y="220" text-anchor="middle" font-size="11">Quality/Process Failure Risk</text>
<rect x="80" y="235" width="150" height="30" fill="#c9a8d5" stroke="#333" />
<text x="155" y="255" text-anchor="middle" font-size="10">Logistics Disruption</text>
</svg>

### Worked Example

A firm compares two sourcing alternatives for a critical component: a single offshore supplier offering the lowest unit price, versus a dual-source arrangement (one offshore, one domestic backup) at a higher blended unit price.

| Risk Category | Single-Source Offshore | Dual-Source (Offshore + Domestic Backup) |
| --- | --- | --- |
| Base annual cost | $2,400,000 | $2,650,000 |
| Single-source concentration risk (est. 8% annual disruption probability, $1,800,000 impact) | $144,000 | $0 (mitigated) |
| Geographic concentration risk (est. 5% annual regional event probability, $1,200,000 impact) | $60,000 | $18,000 (reduced, not eliminated, due to backup) |
| Capacity constraint risk (est. 6% probability, $400,000 impact) | $24,000 | $8,000 |
| **Total risk-adjusted cost** | **$2,628,000** | **$2,676,000** |

Despite the dual-source alternative's higher nominal base cost ($2,650,000 vs. $2,400,000, a $250,000 premium), the substantially reduced risk exposure narrows the risk-adjusted cost gap to only $48,000/year, a figure the firm may judge well worth paying given the qualitative severity of a potential single-source disruption to a critical component.

### Common Pitfalls

- **Comparing sourcing alternatives on nominal unit cost alone**: Selecting the lowest-nominal-cost sourcing alternative without incorporating a risk-adjusted cost comparison can result in accepting a materially higher expected total cost once realistic disruption probability and impact are considered, particularly for critical or difficult-to-substitute goods and services.
- **Treating internal (make) production as inherently risk-free**: Assuming that internal production eliminates supply continuity risk entirely, without accounting for internal capacity constraints, internal equipment failure risk, or internal labor disruption risk, biases the comparison unfairly toward "make."
- **Underestimating correlated risk across seemingly diversified sources**: [Inference] Assuming that geographic or supplier diversification fully eliminates concentration risk, without recognizing that certain disruption events (e.g., a global pandemic, a widespread logistics network disruption) can affect multiple seemingly independent sources simultaneously, can overstate the risk reduction actually achieved through diversification.
- **Failing to periodically reassess risk exposure over the contract term**: Conducting supply continuity risk assessment only at the initial make-or-buy decision point, without periodically reassessing as supplier financial health, geopolitical conditions, and capacity utilization evolve over the life of the arrangement, can allow risk exposure to increase undetected after the original decision was made.

### Next Steps

- Make or Buy Decision Trees and Expected Value
- Supplier Selection and Qualification Costs
- Cultural, Language, and Time Zone Costs
- Single-Sourcing vs. Multi-Sourcing Risk and Cost Trade-Offs
- Business Continuity Planning and Disaster Recovery for Supply Chains
- Total Cost of Ownership (TCO) Aggregation Across Hidden Cost Categories