## Single, Dual and Multiple Sourcing


### Overview

A sourcing strategy defines how many suppliers are qualified, and how many actively receive volume, for a given part number, commodity, or service. This count is a core architectural decision in a supplier base. It controls price leverage, supply continuity, supplier commitment, quality consistency, and management overhead.

The three canonical models are:

- **Single sourcing:** one supplier is selected to supply an item, even though others could be qualified.
- **Dual sourcing:** two qualified suppliers share demand, either actively or as primary and standby.
- **Multiple sourcing:** three or more suppliers are qualified and compete for volume.

**Key Points**

- The number of suppliers is a trade-off between **concentration benefits** (scale pricing, deep collaboration, simpler governance) and **diversification benefits** (resilience, competitive tension, flexibility).
- No single model is best. The right choice depends on item criticality, supply market structure, switching cost, and volume.
- Counting suppliers at Tier 1 is not enough. Independent-looking suppliers may share a Tier 2 or Tier 3 source, which creates hidden concentration.
- Risk reduction has diminishing returns. Going from one supplier to two usually gives the largest gain, and further additions help less, especially when failures are correlated.

### Terminology and Scope

Definitions vary by organization and industry, so contracts and policies should state them explicitly.

| Term | Meaning | Typical Qualified Suppliers | Notes |
| --- | --- | --- | --- |
| Sole sourcing | Only one supplier in the market can provide the item (patent, proprietary process, unique capability) | 1 (by necessity) | Buyer has no choice, so risk is managed rather than avoided |
| Single sourcing | Buyer chooses one supplier even though alternatives exist | 1 (by choice) | Deliberate strategy for depth and leverage |
| Dual sourcing | Two suppliers qualified, with volume split or a standby arrangement | 2 | Often a primary and a secondary |
| Multiple sourcing | Three or more suppliers qualified and used | 3+ | Common for standardized, low-risk items |
| Second sourcing | Qualifying an additional supplier for an item already supplied by another | +1 | Often driven by the buyer, as when a customer requires a chipmaker to license a second manufacturer |
| Parallel sourcing | Different suppliers each own different parts or programs, but each has the capability to take over others | Varies | Commonly described in automotive practice |

The sourcing decision can be applied at several levels:

- **Part number:** which suppliers can ship this exact item.
- **Commodity or category:** which suppliers cover a family of items, such as machined castings.
- **Site:** one supplier with multiple plants in different regions can add resilience that one plant cannot.
- **Region:** suppliers in different countries reduce exposure to local disasters, tariffs, or political events.

A supplier with several plants is not the same as several suppliers. A shared parent company can fail financially or operationally across all its plants.

### Position in Tiered Supply Structures

A **tiered supply structure** arranges suppliers by their distance from the buyer. Tier 1 suppliers sell directly to the buyer (OEM), Tier 2 suppliers sell to Tier 1, and Tier 3 suppliers sell to Tier 2. Sourcing strategy applies at every tier, but visibility drops with each tier.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 390" width="720" height="390" role="img" aria-labelledby="svgTitle">
<title id="svgTitle">Hidden Sub-Tier Concentration (svg_diagram)</title>
<rect x="0" y="0" width="720" height="390" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#111111">Hidden Sub-Tier Concentration (svg_diagram)</text>
<text x="12" y="76" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#555555">Tier 0</text>
<text x="12" y="166" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#555555">Tier 1</text>
<text x="12" y="290" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#555555">Tier 2</text>
<rect x="280" y="50" width="160" height="44" rx="6" fill="#dbeafe" stroke="#1e3a8a" stroke-width="1.5" />
<text x="360" y="77" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#111111">OEM / Buyer</text>
<rect x="40" y="140" width="180" height="44" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="130" y="167" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#111111">Tier 1 Supplier A</text>
<rect x="270" y="140" width="180" height="44" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="360" y="167" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#111111">Tier 1 Supplier B</text>
<rect x="500" y="140" width="180" height="44" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="590" y="167" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#111111">Tier 1 Supplier C</text>
<rect x="100" y="260" width="290" height="50" rx="6" fill="#fee2e2" stroke="#991b1b" stroke-width="1.5" />
<text x="245" y="290" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#111111">Tier 2 Source X (shared)</text>
<rect x="470" y="260" width="200" height="50" rx="6" fill="#fef9c3" stroke="#854d0e" stroke-width="1.5" />
<text x="570" y="290" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" fill="#111111">Tier 2 Source Y</text>
<line x1="330" y1="94" x2="145" y2="138" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowHead)" />
<line x1="360" y1="94" x2="360" y2="138" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowHead)" />
<line x1="390" y1="94" x2="575" y2="138" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowHead)" />
<line x1="130" y1="184" x2="170" y2="258" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowHead)" />
<line x1="360" y1="184" x2="330" y2="258" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowHead)" />
<line x1="590" y1="184" x2="570" y2="258" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowHead)" />
<text x="360" y="348" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">A and B look independent at Tier 1 but both depend on Tier 2 Source X.</text>
<text x="360" y="368" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111111">Apparent supplier count = 3; effective independent supply paths = 2.</text>
</svg>

**Key Points**

- **Hidden single points of failure:** Tier 1 dual or multiple sourcing is weakened if the suppliers share a sub-tier source, a raw material origin, or a logistics chokepoint.
- **Directed buy:** the OEM may negotiate price and select the Tier 2 supplier, then require the Tier 1 supplier to purchase from it. This is common in automotive and aerospace, where the OEM controls qualification or IP. It makes the OEM, not the Tier 1, responsible for the sub-tier sourcing decision.
- **Different strategies by tier:** Tier 1 relationships are often single or dual sourced for collaboration. Tier 3 raw materials and commodities are often multiple sourced because they are standardized and traded.
- **Mapping is a prerequisite:** effective sourcing architecture needs multi-tier mapping of the bill of materials (BOM) down to the critical sub-tier suppliers and sites.

### Single Sourcing

#### Drivers

- High volume concentration to earn volume-based pricing.
- Deep technical collaboration (co-design, early supplier involvement).
- High tooling or qualification investment that would be duplicated by a second supplier.
- Tight quality control and process stability (fewer variation sources).
- Proprietary technology or patent protection (sole sourcing).
- Lower administrative effort (one contract, one audit program, one relationship).

#### Advantages

- Strong scale economies and negotiating weight through volume consolidation.
- Higher supplier commitment to dedicated capacity, tooling, and joint improvement.
- Simplified logistics, quality assurance, and supplier development.
- Faster communication and coordinated design changes.

#### Risks

- **Supply disruption:** fire, flood, labor action, or cyber incident at the supplier stops supply entirely.
- **Dependency and holdup:** the supplier gains pricing power once the buyer has sunk switching costs.
- **Complacency:** weak competitive pressure can slow cost and quality improvement.
- **Supplier financial failure:** insolvency of the sole supplier directly halts the buyer.
- **Sub-tier exposure:** the supplier's own single sources become the buyer's hidden risk.

#### Mitigation Controls

| Control | Purpose |
| --- | --- |
| Long-term agreement with capacity reservation | Secures supply and pricing structure |
| Business continuity plan (BCP) requirement and audit | Confirms the supplier can recover |
| Buffer or safety stock at buyer or consignment site | Covers the time-to-recover |
| Tooling ownership by buyer, with step-in rights | Allows production to move if the supplier fails |
| Design data rights, escrow, or technical data packages | Enables a later second source |
| Financial health monitoring | Early warning of insolvency |
| Open-book costing and benchmark clauses | Counters dependency pricing |
| Pre-qualified "cold" alternate | Shortens time to switch |
| Change notification (product or process change notices) | Prevents silent sub-tier changes |

#### Documented Cases

- **Toyota and Aisin (1997):** a fire at the Aisin Seiki Kariya plant, a key supplier of brake proportioning valves, interrupted Toyota's Japanese production for days. Recovery relied on other suppliers quickly retooling to produce the part. Reported figures for lost output vary by source.
- **Ericsson and Nokia (2000):** a fire at a Philips semiconductor plant in Albuquerque disrupted RF chip supply. Nokia, which had alternative sources and acted quickly, was able to secure supply. Ericsson depended on that single source and reported losses on the order of hundreds of millions of US dollars. This case is widely used to contrast single and multi-source resilience.
- **Automotive semiconductor shortage (2020 to 2022):** automakers faced prolonged production cuts partly because certain chips were effectively sole sourced through a small number of foundries and the buyers had limited visibility into sub-tier dependencies.

### Dual Sourcing

Dual sourcing qualifies two suppliers for the same item. It is often the practical middle ground: it creates competitive tension and a continuity option without the heavy fragmentation of multiple sourcing.

#### Allocation Patterns

| Pattern | Description | Typical Use |
| --- | --- | --- |
| Primary and secondary split (for example 70/30 or 80/20) | Majority to a preferred supplier, remainder to a challenger | Most common structure; keeps scale with the primary while the secondary stays "warm" |
| Balanced split (50/50) | Equal shares | Low switching cost, commodity-like items, strong need for benchmarking |
| Split by product family or program | Each supplier owns different part numbers or programs and is qualified to take over the other's | Keeps scale per part and still provides a backup capability |
| Split by region | One supplier per geography | Tariff, lead time, and local-content reasons, plus regional disaster protection |
| Hot, warm, or cold standby | Hot: active share. Warm: small continuing volume. Cold: qualified but no volume | Balances cost of maintaining a secondary against recovery time |

[Inference] Splits such as 70/30 and 80/20 are common practitioner heuristics rather than a universal standard. The right split depends on the secondary's ability to scale and on the buyer's tolerance for price fragmentation.

#### Advantages

- Provides a continuity option when one supplier fails.
- Maintains price and performance benchmarking between two suppliers.
- Retains meaningful volume with each supplier, which sustains supplier commitment.
- Enables share shifting as a performance incentive.

#### Challenges

- Duplicated qualification effort, audits, and potentially tooling.
- Reduced volume per supplier, which can raise unit prices.
- Risk of **inconsistent quality** if specifications, revisions, or process controls diverge.
- A secondary that has never run meaningful volume may not scale quickly when needed.
- Both suppliers may share the same sub-tier source or the same region, which removes the intended resilience.

#### Second-Source Qualification Lifecycle

```mermaid
flowchart LR
    A[Identify candidate supplier] --> B[RFI and capability screen]
    B --> C[Site audit and financial review]
    C --> D[Sample and first article approval]
    D --> E[Pilot allocation]
    E --> F[Ramp to target share]
    F --> G[Periodic scorecard and share review]
    G -->|Performance shift| E
```

### Multiple Sourcing

Multiple sourcing maintains three or more qualified suppliers for an item or category. It is typical where items are standardized, qualification is cheap, and many capable suppliers exist.

#### Characteristics

- Frequent competitive bidding, request for quotation (RFQ), or reverse auctions.
- Arms-length relationships, often transaction-based.
- Approved vendor list (AVL) or approved manufacturer list (AML) governs who may supply.
- Flexible volume movement between suppliers based on price, availability, or performance.

#### Mechanisms

- **Framework agreements:** pre-negotiated terms with a panel of suppliers, with call-off orders.
- **Panel or preferred supplier list:** a limited set of approved suppliers with tiered preference.
- **Reverse auctions and e-sourcing events:** periodic price competition.
- **Spot buying:** opportunistic purchasing for commodities in liquid markets.
- **Catalog purchasing:** pre-approved items for indirect or MRO (maintenance, repair, and operations) categories.

#### Risks and Limits

- **Diminishing resilience returns:** each added supplier reduces independent failure probability less than the previous one, and shared causes limit gains (see the quantitative model below).
- **Lower supplier commitment:** small shares reduce suppliers' willingness to invest in tooling, capacity, or joint improvement.
- **Quality variability:** more suppliers mean more process variation to control.
- **Administrative cost:** more contracts, audits, onboarding, and performance management.
- **Tail spend growth:** many small suppliers can inflate transaction costs beyond the savings from competition.

### Comparative Analysis

| Dimension | Single | Dual | Multiple |
| --- | --- | --- | --- |
| Supply security | Lowest | Moderate to high | Highest in principle, if suppliers are truly independent |
| Price leverage | High through volume, but exposed to dependency | Balanced through benchmarking | High through competition, but lower volume per supplier |
| Relationship depth | Deepest | Moderate | Shallowest |
| Supplier investment | Highest | Moderate | Lowest |
| Qualification cost | Lowest | Moderate | Highest |
| Management complexity | Lowest | Moderate | Highest |
| Quality consistency | Easiest to control | Moderate | Hardest to control |
| Switching cost | Highest | Moderate | Lowest |
| Typical items | Proprietary, engineered, strategic | Critical or high-value items with credible alternatives | Standardized commodities, indirect, MRO |

### Selecting a Strategy

#### Portfolio Mapping

The **Kraljic Matrix** (Peter Kraljic, Harvard Business Review, 1983) classifies purchased items on two axes: profit impact and supply risk. It produces four quadrants, each with a default sourcing posture.

| Quadrant | Profit Impact | Supply Risk | Default Sourcing Posture |
| --- | --- | --- | --- |
| Non-critical (routine) | Low | Low | Multiple sourcing, catalog buying, consolidation to reduce transaction cost |
| Leverage | High | Low | Multiple or dual sourcing with competitive bidding |
| Bottleneck | Low | High | Single or dual sourcing with safety stock and alternate development |
| Strategic | High | High | Single or dual sourcing with partnership, joint risk management, and contingency plans |

#### Decision Criteria

| Criterion | Favors Single | Favors Dual | Favors Multiple |
| --- | --- | --- | --- |
| Number of capable suppliers in market | One or very few | A few | Many |
| Item criticality to production | Low or well-buffered | High | Low |
| Switching and qualification cost | Very high | Moderate | Low |
| Volume and scale economies | Strong scale effects | Moderate | Weak scale effects |
| Design or IP dependence | High | Moderate | Low |
| Regulatory qualification burden | Heavy, with an approved source | Moderate | Light |
| Geopolitical or regional risk | Low | Moderate to high | High |
| Need for supplier-led innovation | High | Moderate | Low |

A weighted scoring model can formalize the choice. For each candidate strategy $j$, compute:

$$S_j = \sum_{k} w_k x_{jk}$$

where $w_k$ is the weight of criterion $k$ and $x_{jk}$ is the score of strategy $j$ on that criterion. Weights should be set with cross-functional input from procurement, engineering, quality, and operations.

#### Decision Flow

```mermaid
flowchart TD
    A[Start with item or category] --> B{Only one capable supplier exists?}
    B -- Yes --> C[Sole sourcing with mitigation controls]
    B -- No --> D{High criticality or high switching cost?}
    D -- Yes --> E{Volume large enough to split without losing scale economies?}
    E -- Yes --> F[Dual sourcing with primary and secondary shares]
    E -- No --> G[Single sourcing with qualified standby supplier]
    D -- No --> H{Standardized item with low qualification cost?}
    H -- Yes --> I[Multiple sourcing with competitive bidding]
    H -- No --> J[Dual sourcing or small preferred panel]
```

### Quantitative Models

#### Supplier Concentration

The **Herfindahl-Hirschman Index (HHI)** measures concentration. Here it is applied to a buyer's volume shares $s_i$ across suppliers, expressed as fractions (0 to 1) rather than percentages:

$$HHI = \sum_{i=1}^{n} s_i^2$$

A value of 1.0 means a single supplier. A 70/30 split gives $0.7^2 + 0.3^2 = 0.58$, and a 40/30/30 split gives $0.34$. Lower values indicate more diversification, but HHI does not capture shared sub-tier dependencies.

#### Probability of Total Supply Loss

If supplier failures were fully independent, each with annual disruption probability $p$, the probability that all $n$ suppliers fail together would be $p^n$. This overstates resilience when failures share a cause (same region, same sub-tier source, same raw material). The **beta-factor model** splits the failure probability into a common-cause part $\beta p$ and an independent part $(1-\beta)p$:

$$P_{\text{all}}(n) \approx \beta p + \left((1-\beta)p\right)^{n}$$

where $\beta$ is the fraction of failures attributed to a common cause. The common-cause term does not shrink as $n$ grows, which is why adding suppliers has diminishing returns.

#### Coverage Ratio

When supplier $f$ fails, the remaining suppliers must cover demand $Q$ within their capacities $K_i$. The **coverage ratio** is:

$$R_f = \frac{\sum_{i \neq f} K_i}{Q}, \qquad R_{\min} = \min_f R_f$$

A value of $R_{\min} \ge 1$ means the supplier base can cover full demand after the worst single failure, ignoring ramp time. A second supplier that cannot scale gives a low $R_{\min}$ even if it is fully qualified.

#### Total Cost Comparison

$$TCO = \sum_{i=1}^{n} q_i c_i + C_{\text{admin}}(n) + P_{\text{all}}(n) \cdot L$$

where $q_i$ is the quantity from supplier $i$, $c_i$ its unit price, $C_{\text{admin}}(n)$ the annualized qualification and management cost, and $L$ the loss if all suppliers fail together. This is an expected-value view. It does not capture tail risk aversion, partial disruptions, or ramp-time losses.

#### Allocation Optimization

Volume allocation across suppliers can be framed as a mixed-integer linear program (MILP):

$$\min \sum_i c_i q_i + \sum_i F_i y_i$$

subject to:

$$\sum_i q_i = Q, \quad \ell_i y_i \le q_i \le K_i y_i, \quad q_i \le s_{\max} Q, \quad \sum_i y_i \ge m, \quad y_i \in \{0,1\}$$

Here $y_i$ indicates whether supplier $i$ is active, $F_i$ is its fixed annual cost to keep active, $\ell_i$ its minimum volume, $s_{\max}$ the maximum share cap, and $m$ the minimum number of active suppliers. Setting $m=1$, $m=2$, or $m \ge 3$ represents single, dual, or multiple sourcing, and $s_{\max}$ prevents a token second source.

**Example**

Assumptions (illustrative values, not benchmarks):

- Annual demand $Q = 1{,}000{,}000$ units.
- Annual disruption probability per supplier $p = 0.05$, common-cause fraction $\beta = 0.20$.
- Loss if all suppliers fail at once: $10,000,000.
- Unit prices fall as shares fragment: single $10.00; dual A $10.10 (70%) and B $10.50 (30\%); multiple $10.20 (40%), $10.30 (30\%), and $10.40 (30%).

| Option | Purchase Cost | Admin and Qualification | Expected Disruption Loss | Total Expected Cost |
| --- | --- | --- | --- | --- |
| Single (100%) | $10,000,000 | $50,000 | $500,000 | $10,550,000 |
| Dual (70/30) | $10,220,000 | $120,000 | $116,000 | $10,456,000 |
| Multiple (40/30/30) | $10,290,000 | $200,000 | $100,640 | $10,590,640 |

Derivation of the disruption probabilities:

- $n=1$: $0.01 + 0.04 = 0.05$
- $n=2$: $0.01 + 0.04^2 = 0.0116$
- $n=3$: $0.01 + 0.04^3 = 0.010064$

Interpretation:

- Dual sourcing has the lowest expected cost under these assumptions. Going from two to three suppliers barely reduces risk (0.0116 to 0.010064) because the common-cause term dominates, while admin and price-fragmentation costs keep rising.
- The break-even loss at which dual beats single is $L^* = \frac{10{,}340{,}000 - 10{,}050{,}000}{0.05 - 0.0116} \approx \$7{,}552{,}083$. If the loss from a total outage is below this level, single sourcing is cheaper in expectation.
- Capacity check for the dual case: if $K_A = 800{,}000$ and $K_B = 500{,}000$, then $R_A = 500{,}000 / 1{,}000{,}000 = 0.50$ and $R_B = 800{,}000 / 1{,}000{,}000 = 0.80$, so $R_{\min} = 0.50$. The $P_{\text{all}}$ model counts only total outages. Losing the primary here would still leave half of demand uncovered, so real exposure is higher than the table suggests unless the secondary can surge.

The following script reproduces the comparison. Results depend entirely on the assumptions entered, and real-world outcomes will vary.

```python
from dataclasses import dataclass

@dataclass
class Supplier:
    name: str
    price: float   # USD per unit
    share: float   # fraction of annual volume

def p_all_fail(p: float, beta: float, n: int) -> float:
    """Beta-factor model: probability that all n suppliers fail in the same period."""
    p_ccf = beta * p
    p_ind = (1 - beta) * p
    return p_ccf + p_ind ** n

def tco(suppliers, volume, admin_cost, p, beta, loss):
    purchase = sum(s.price * s.share * volume for s in suppliers)
    risk = p_all_fail(p, beta, len(suppliers)) * loss
    return purchase, admin_cost, risk, purchase + admin_cost + risk

def breakeven_loss(fixed_a, n_a, fixed_b, n_b, p, beta):
    """Loss level above which option B (more suppliers) has lower expected cost than option A."""
    return (fixed_b - fixed_a) / (p_all_fail(p, beta, n_a) - p_all_fail(p, beta, n_b))

VOLUME, P, BETA, LOSS = 1_000_000, 0.05, 0.20, 10_000_000

scenarios = {
    "Single":   ([Supplier("A", 10.00, 1.00)], 50_000),
    "Dual":     ([Supplier("A", 10.10, 0.70), Supplier("B", 10.50, 0.30)], 120_000),
    "Multiple": ([Supplier("A", 10.20, 0.40), Supplier("B", 10.30, 0.30), Supplier("C", 10.40, 0.30)], 200_000),
}

fixed = {}
for name, (suppliers, admin) in scenarios.items():
    purchase, admin_c, risk, total = tco(suppliers, VOLUME, admin, P, BETA, LOSS)
    hhi = sum(s.share ** 2 for s in suppliers)
    fixed[name] = purchase + admin_c
    print(f"{name:<9} purchase={purchase:>12,.0f} admin={admin_c:>9,.0f} "
          f"risk={risk:>9,.0f} total={total:>12,.0f} hhi={hhi:.2f}")

be = breakeven_loss(fixed["Single"], 1, fixed["Dual"], 2, P, BETA)
print(f"Break-even loss, single vs dual: {be:,.0f}")
```

**Output**

```plaintext
Single    purchase=  10,000,000 admin=   50,000 risk=  500,000 total=  10,550,000 hhi=1.00
Dual      purchase=  10,220,000 admin=  120,000 risk=  116,000 total=  10,456,000 hhi=0.58
Multiple  purchase=  10,290,000 admin=  200,000 risk=  100,640 total=  10,590,640 hhi=0.34
Break-even loss, single vs dual: 7,552,083
```

### Contracts and Governance

| Strategy | Typical Contract and Governance Elements |
| --- | --- |
| Single | Long-term agreement; capacity reservation; BCP and recovery-time commitments; step-in and tooling rights; design data escrow; open-book costing; financial monitoring; exit and transition assistance |
| Dual | Allocation rules and share-shift triggers tied to scorecards; harmonized specifications and revision control; minimum volume commitments for the secondary; cross-qualification and surge capacity commitments; shared quality plan |
| Multiple | Framework agreements; AVL or AML control; standardized terms; periodic re-bidding; supplier tiering (strategic, preferred, approved, transactional); tail-spend rules |

Supplier scorecards should feed allocation decisions. Typical dimensions are quality (for example defective parts per million), delivery performance, cost competitiveness, responsiveness, and risk indicators.

### Industry Practice

- **Automotive:** single sourcing per part number is common, supported by close collaboration and sometimes parallel sourcing across programs. Large disruptions have led several manufacturers to invest in sub-tier mapping. One widely reported example is Toyota's supplier database built after the 2011 Tōhoku earthquake.
- **Aerospace and defense:** heavy qualification (quality system standards, part approvals, design authority) makes second sourcing slow and expensive, so critical parts are often single sourced and managed through long-term contracts and buffers.
- **Pharmaceuticals:** the active pharmaceutical ingredient (API) source is typically part of a regulatory filing, so adding or changing a source requires regulatory approval. Dual API sourcing is increasingly used for resilience where the filing burden is justified.
- **Electronics and semiconductors:** advanced manufacturing nodes are effectively sole sourced for some products. Historically, buyers have required chipmakers to license second sources. A well-known example is IBM's requirement that Intel license additional manufacturers for the processors in early PCs, which is how AMD became a second source.
- **Retail, apparel, and consumer goods:** multiple sourcing across suppliers and countries is common to manage cost, capacity, and tariff exposure.

### Common Pitfalls

- **Paper second source:** a supplier listed as qualified but never run at meaningful volume, which cannot scale when needed.
- **Token share:** a 95/5 split gives the secondary no incentive to hold capacity, while the buyer still pays full qualification cost.
- **Shared sub-tier or region:** apparent diversification that collapses to one point of failure.
- **Divergent specifications:** two suppliers building to different revisions or process controls, which creates quality escapes when volume shifts.
- **Over-fragmentation:** too many suppliers for low-value items, which raises transaction cost above the savings.
- **Ignoring switching cost:** assuming volume can move instantly, when qualification, tooling, and regulatory approval take months.
- **Static decisions:** failing to revisit the strategy as volumes, suppliers, markets, or risks change.

### Implementation Roadmap

1. **Segment spend and items** using a portfolio model such as the Kraljic Matrix to identify where sourcing posture matters most.
2. **Map the supply network** to critical sub-tier suppliers, sites, and regions for strategic and bottleneck items.
3. **Assess risk and cost** per item using concentration, probability, loss, and coverage metrics.
4. **Choose a target posture** (single, dual, or multiple) with explicit criteria and documented rationale.
5. **Run sourcing events** (RFI, RFQ, or tender) and score suppliers on a weighted model.
6. **Qualify suppliers** through audits, sample approval, and pilot volumes before relying on them.
7. **Contract** with the controls matched to the chosen strategy.
8. **Allocate volume** with rules, share caps, and performance triggers.
9. **Govern and monitor** with scorecards, risk monitoring, and periodic reviews.
10. **Re-evaluate** on a defined cycle or after any major disruption.

### Key Metrics

| Metric | Purpose |
| --- | --- |
| Percentage of spend or critical parts that are single or sole sourced | Exposure to concentration |
| HHI of volume shares | Concentration level per item or category |
| Coverage ratio $R_{\min}$ | Ability to absorb the loss of one supplier |
| Time to qualify an alternate | Speed of switching |
| Time to recover and time to survive | Disruption response (time to recover is how long a node takes to return to normal. Time to survive is how long the network can keep serving demand without it) |
| Delivery performance and defect rate by supplier | Operational performance |
| Price variance versus benchmark | Cost competitiveness |
| Supplier risk score | Financial, operational, and geopolitical exposure |

**Conclusion**

Single, dual, and multiple sourcing are three points on a spectrum between concentration and diversification. Single sourcing maximizes depth and scale but concentrates risk. Dual sourcing often provides the best balance for critical items with credible alternatives. Multiple sourcing suits standardized items where competition and flexibility outweigh relationship depth. Effective decisions combine portfolio segmentation, multi-tier visibility, quantitative cost and risk modeling, and contracts and governance matched to the chosen posture. They should be revisited as conditions change.

**Related Topics**

- Kraljic Matrix and Supplier Segmentation
- Supplier Qualification and Onboarding
- Multi-Tier Supply Chain Mapping and Visibility
- Supplier Risk Assessment and Monitoring
- Supplier Base Rationalization and Consolidation
- Strategic Supplier Partnerships and Alliances
- Directed Buy and Nominated Suppliers
- Geographic Diversification, Nearshoring and China+1 Strategies
- Total Cost of Ownership Modeling
- Business Continuity and Supply Chain Resilience Planning
- Approved Vendor Lists and Approved Manufacturer Lists
- Capacity Reservation and Allocation Agreements