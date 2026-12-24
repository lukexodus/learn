## Competitive Priorities and Order Winners


### Introduction

A supply chain cannot be excellent at everything simultaneously. Every network of tiered suppliers, manufacturers, distributors, and retailers embeds trade-offs among cost, speed, quality, flexibility, and other dimensions of performance. **Competitive priorities** are the dimensions of performance that a firm deliberately chooses to emphasize because its target customers value them. **Order winners** and **order qualifiers** are the market-facing concepts, originating in Terry Hill's manufacturing strategy work, that classify which of those dimensions actually decide purchasing outcomes and which merely determine whether a firm is considered at all.

These concepts connect market requirements to operations and supply chain design. Priorities chosen in the market must be translated into structural decisions about facilities, inventory, sourcing, transportation, and information, and then propagated to the supplier tiers that determine whether the promise can be kept.

**Key Points**

- Competitive priorities are the performance dimensions a firm elects to excel at: typically cost, quality, delivery (speed and dependability), flexibility, innovation, service, and increasingly sustainability and resilience.
- An **order winner** is a criterion that differentiates a firm's offering from competitors and wins the customer's order. An **order qualifier** is a criterion the firm must meet at a minimum level to be considered at all.
- Order winners and qualifiers are defined per market segment and shift over time. A qualifier today can become a winner tomorrow, and vice versa.
- Priorities drive structural and infrastructural choices in the supply chain. Choosing too many priorities, or priorities that contradict the chain's structure, produces strategic misfit.
- Priorities must be extended through supplier tiers, otherwise upstream capability caps downstream promises.

### Foundational Definitions

| Term | Definition | Practical question |
| --- | --- | --- |
| Competitive priority | A performance dimension the firm chooses to emphasize in order to compete | What do we want to be known for? |
| Order winner | A criterion that makes the offering preferred over competitors and directly wins orders | Why do customers pick us over others? |
| Order qualifier | A minimum-threshold criterion needed to be considered by the customer | What must we meet just to be on the shortlist? |
| Less-important criterion | A dimension customers rarely weigh in the decision | Where can we deliberately under-invest? |
| Performance objective | The measurable target set for a priority (for example, 98% on-time delivery) | How do we know we deliver on the priority? |
| Trade-off | The principle that improving one dimension tends to degrade another at a given technology and structure | What are we willing to give up? |
| Structural decisions | Long-lived, capital-intensive choices (facilities, capacity, technology, vertical integration, network design) | What is physically built? |
| Infrastructural decisions | Policies, systems, and organization (planning, quality systems, human resources, performance measurement) | How is the chain run? |
| Market segment | A group of customers sharing the same purchase criteria | For whom are the priorities defined? |

### Core Competitive Priorities

#### Cost

Cost competitiveness means delivering at a lower total cost than rivals. It is driven by economies of scale, high utilization, low inventory, low-cost sourcing, process efficiency, and waste elimination. Cost leadership requires a stable, predictable operating environment because variability forces buffer capacity and inventory.

#### Quality

Quality has two commonly separated components:

- **Product (design) quality:** the performance, features, durability, and reliability built into the design.
- **Process (conformance) quality:** consistency in meeting the specification, often measured in defects per million opportunities (DPMO) or process capability indices.

Quality is frequently a qualifier at a minimum level and a winner at a premium level.

#### Delivery

Delivery splits into at least two distinct priorities that need not move together:

- **Delivery speed:** the time between order and receipt (lead time).
- **Delivery dependability:** the proportion of orders delivered on time and in full against the promise.

A chain can be fast but unreliable, or slow but highly dependable, and customers often value dependability over raw speed.

#### Flexibility

Flexibility is multidimensional:

| Dimension | Meaning |
| --- | --- |
| Volume flexibility | Ability to increase or decrease output economically |
| Mix flexibility | Ability to change among products in the range |
| New-product (innovation) flexibility | Ability to introduce new or modified products quickly |
| Delivery flexibility | Ability to change delivery times or quantities after order |
| Customization flexibility | Ability to tailor the product to the individual customer |

#### Innovation

Innovation is the ability to bring new products, features, or services to market ahead of competitors. It places pressure on sourcing, since suppliers must co-develop, ramp quickly, and tolerate engineering change.

#### Service and Customer Experience

Service covers pre-sale support, technical assistance, warranty, returns handling, spare parts availability, and after-sales programs. In many industrial markets service is the decisive differentiator once products reach technical parity.

#### Sustainability and Resilience

Environmental performance, ethical sourcing, carbon footprint, and supply continuity increasingly appear as qualifiers (regulatory and customer-mandated thresholds) and, in some segments, as winners. They typically require sub-tier visibility and traceability.

### Order Winners and Order Qualifiers

#### The Concept

Terry Hill's framework asks, for each market segment and product family, which criteria **win orders** and which **qualify** the firm to compete. The distinction matters because the two categories call for different investment logic:

- **Qualifiers:** invest enough to reach and stay above the threshold. Investing beyond the threshold yields little additional sales benefit, though falling below it can eliminate the firm from consideration.
- **Winners:** invest to out-perform competitors. Marginal improvements translate into marginal wins.

The relationship between performance and customer response differs by category:

```mermaid
flowchart LR
    A["Customer purchase criteria for a segment"] --> B{"Is a minimum level required just to be considered?"}
    B -- "Yes" --> C["Order qualifier: meet threshold, avoid falling below"]
    B -- "No" --> D{"Does outperforming rivals change the purchase decision?"}
    D -- "Yes" --> E["Order winner: invest to differentiate"]
    D -- "No" --> F["Less-important criterion: do not over-invest"]
    C --> G{"Does exceeding the threshold change the decision?"}
    G -- "Yes" --> E
    G -- "No" --> H["Maintain at qualifying level"]
```

#### Performance Response Curves

A useful conceptual model is a response function that maps performance level $x$ on a criterion to the probability of the customer including or choosing the offering.

For an **order qualifier**, the response resembles a step or steep sigmoid at a threshold $\theta$:

$$P_{qual}(x) = \frac{1}{1 + e^{-k(x-\theta)}}$$

Here $k$ controls how sharply the customer screens. Above $\theta$ the curve flattens, which means extra performance earns little.

For an **order winner**, the response is closer to monotonic and keeps rising over the relevant range:

$$P_{win}(x) = \frac{x - x_{min}}{x_{max} - x_{min}}, \quad x_{min} \le x \le x_{max}$$

[Inference] These functional forms are teaching simplifications. Real customer response curves are estimated empirically (for example through conjoint analysis) and vary by market.

#### Illustrative Classification by Market Segment

The same criterion can occupy different roles in different segments. The classification below is stylized.

| Criterion | Commodity packaging buyer | Fashion retail buyer | Aerospace component buyer | Hospital medical-supply buyer |
| --- | --- | --- | --- | --- |
| Price | Winner | Qualifier | Qualifier | Qualifier |
| Quality | Qualifier | Qualifier | Qualifier (very high threshold) | Qualifier (regulated) |
| Delivery speed | Qualifier | Winner | Less important | Winner for urgent items |
| Delivery dependability | Winner | Qualifier | Winner | Winner |
| Flexibility (mix, volume) | Less important | Winner | Qualifier | Qualifier |
| Innovation | Less important | Winner | Qualifier | Less important |
| Service and traceability | Less important | Less important | Winner | Winner |

#### Dynamics: Winners Become Qualifiers

Order winners erode as competitors catch up. A feature once unique (for example, next-day delivery, ISO certification, or online order tracking) becomes an expected baseline. Typical migration paths:

1. A new capability is rare and wins orders.
2. Competitors imitate, and the capability becomes widespread.
3. The capability becomes a qualifier, and failure to match it loses orders.
4. The firm must identify the next winner or compete on cost.

This explains why competitive priorities must be reviewed continually and cannot be set once.

### Identifying Order Winners and Qualifiers

#### Methods

| Method | Approach | Strength | Limitation |
| --- | --- | --- | --- |
| Sales and marketing interviews | Ask account managers which criteria decide deals | Fast, low cost | Biased toward what sales believes |
| Customer surveys | Rate importance of criteria | Scalable | Stated importance often differs from real behavior |
| Win-loss analysis | Study recent wins and losses and the stated reasons | Grounded in real decisions | Needs systematic data capture |
| Conjoint analysis | Customers choose among offers with varied attribute levels | Estimates trade-offs and willingness to pay | Requires survey design effort |
| Analysis of competitor offers | Benchmark competing offers and service levels | Shows the qualification baseline | Misses customer perception |
| Tender and RFQ review | Examine scoring criteria and weights | Direct view of buyer evaluation | Only applies to formal tendering |

#### Scoring Technique

A common practical approach scores each criterion on two scales for each segment: importance in winning orders and the performance gap against the best competitor.

Let criterion $i$ have importance weight $w_i$ (with $\sum_i w_i = 1$), and let $s_i$ be the firm's score and $b_i$ the best competitor's score, each on a common scale (for example 1 to 9). The weighted competitive position is:

$$CP = \sum_{i} w_i\,(s_i - b_i)$$

A positive $CP$ indicates net advantage on the criteria that matter most to the segment.

**Example:** A segment values four criteria with weights and scores as follows.

| Criterion | Weight $w_i$ | Firm $s_i$ | Best competitor $b_i$ | Weighted gap $w_i(s_i-b_i)$ |
| --- | --- | --- | --- | --- |
| Price | 0.15 | 5 | 7 | $-0.30$ |
| Quality | 0.20 | 8 | 8 | $0.00$ |
| Delivery dependability | 0.40 | 9 | 6 | $+1.20$ |
| Customization | 0.25 | 4 | 5 | $-0.25$ |

$$CP = -0.30 + 0.00 + 1.20 - 0.25 = +0.65$$

Interpretation: Delivery dependability is the dominant winner and the firm leads on it. The firm lags on price and customization, but these carry less weight. Investment should defend the lead on dependability and bring customization and price up to qualifying levels.

#### Qualifier Gap Check

To avoid being screened out, each qualifier criterion should satisfy:

$$s_j \ge \theta_j \quad \text{for all qualifier criteria } j$$

where $\theta_j$ is the segment's minimum acceptable level. A single failed qualifier overrides high scores elsewhere.

### Trade-offs and the Focus Principle

#### Trade-offs

Within a given set of technologies and structural choices, improving one priority commonly degrades another:

| Improvement | Typical cost to other priorities |
| --- | --- |
| Lower unit cost via high utilization | Less capacity slack, reducing volume flexibility and delivery speed |
| Faster delivery via local stock | Higher inventory cost |
| Wide mix flexibility | Smaller batches, more changeovers, higher unit cost |
| Very high quality via heavy inspection | Added cost and cycle time |
| Rapid innovation | Greater engineering change, lower process stability and efficiency |

These trade-offs hold on a given efficient frontier. Moving the frontier itself, through new technology, process redesign, or postponement, can allow improvement on several dimensions at once. The "sand cone" view proposes that capabilities accumulate in sequence (quality first, then dependability, then speed, then cost efficiency), so that firms do not give up earlier capabilities as they add later ones. [Inference] Evidence for a fixed order is mixed and varies by industry.

#### Focus

Skinner's concept of the *focused factory* argues that a facility pursuing a narrow set of priorities for a defined product-market group typically outperforms one trying to meet conflicting demands. The idea extends to supply chain design:

- Assign **separate flows or nodes** to segments with different winners (for example, a high-velocity lane and a low-cost bulk lane).
- Avoid forcing a single set of policies onto products with different order winners.
- Limit the number of priorities treated as winners for any one segment. Common practice is one or at most two.

### From Priorities to Supply Chain Design

#### Translation Framework

Competitive priorities are translated into supply chain strategy through the six drivers (facilities, inventory, transportation, information, sourcing, pricing) and the supporting infrastructure.

| Priority (order winner) | Facilities | Inventory | Transportation | Information | Sourcing |
| --- | --- | --- | --- | --- | --- |
| Low cost | Few, centralized, high utilization | Low; high turns | Full-load, low-cost modes | Shared forecasts to smooth demand | Cost-based selection, long contracts, scale |
| Delivery speed | Facilities near demand | Forward-positioned stock | Fast modes, short routes | Real-time demand sensing | Nearshore or local suppliers |
| Delivery dependability | Redundant capacity at constraints | Safety stock at critical points | Reliable carriers, scheduled lanes | Visibility and exception alerts | Reliability-weighted supplier scoring |
| Flexibility (mix or volume) | Flexible capacity, modular lines | Buffer components, postponement | Variable capacity access | Rapid order-change handling | Multiple suppliers, capacity options |
| Quality | Controlled processes | Traceable lots | Protected handling | Quality data sharing | Qualified suppliers, audits, flow-down specs |
| Innovation | Pilot lines, rapid ramp-up | Small batches at launch | Premium launch logistics | Early supplier involvement | Co-development partners |
| Service | Spare parts depots, repair nodes | Service-parts stock | Time-definite delivery | Customer-facing visibility | Authorized service partners |
| Sustainability | Efficient, compliant sites | Reduced waste | Lower-emission modes | Traceability data | Audited and certified suppliers |

#### Hayes and Wheelwright Structure and Infrastructure

Structural choices (capacity, facilities, technology, vertical integration) are expensive to reverse and tend to lock in the achievable trade-off position. Infrastructural choices (planning, quality systems, workforce, measurement) can be changed faster. Misalignment commonly arises when structure favors one priority (for example, low-cost centralized plants) while infrastructure measures and rewards another (for example, delivery speed).

#### Strategic Alignment Mapping

```mermaid
flowchart TD
    A["Target market segments"] --> B["Purchase criteria: winners, qualifiers, less important"]
    B --> C["Competitive priorities and performance objectives"]
    C --> D["Supply chain strategy: structure and infrastructure"]
    D --> E["Driver settings: facilities, inventory, transportation, information, sourcing, pricing"]
    E --> F["Supplier tier requirements and flow-down"]
    F --> G["Measured performance"]
    G --> H{"Objectives met and still winning?"}
    H -- "Yes" --> I["Sustain and monitor"]
    H -- "No" --> J["Re-diagnose segments, criteria, and capabilities"]
    J --> B
```

### Extending Priorities across Tiers

A firm's order winner is only credible if every tier that materially influences it can support it. The mapping below shows how a downstream priority creates differentiated requirements upstream.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" font-family="Arial, Helvetica, sans-serif">
<rect x="1" y="1" width="718" height="328" rx="8" fill="#ffffff" stroke="#cbd5e1" />
<text x="360" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1f2937">Priority Flow-Down across Tiers (svg_diagram)</text>
<rect x="30" y="50" width="130" height="50" rx="5" fill="#fde68a" stroke="#b45309" />
<text x="95" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="#1f2937">Customer segment<tspan x="95" dy="16">Order winner</tspan></text>
<rect x="200" y="50" width="130" height="50" rx="5" fill="#dcfce7" stroke="#15803d" />
<text x="265" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="#1f2937">Focal firm<tspan x="265" dy="16">Priorities</tspan></text>
<rect x="370" y="50" width="130" height="50" rx="5" fill="#e0f2fe" stroke="#0369a1" />
<text x="435" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="#1f2937">Tier 1 supplier<tspan x="435" dy="16">Requirements</tspan></text>
<rect x="540" y="50" width="150" height="50" rx="5" fill="#e0f2fe" stroke="#0369a1" />
<text x="615" y="72" text-anchor="middle" font-size="12" font-weight="bold" fill="#1f2937">Tier 2 and Tier 3<tspan x="615" dy="16">Capabilities</tspan></text>
<line x1="160" y1="75" x2="198" y2="75" stroke="#374151" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="330" y1="75" x2="368" y2="75" stroke="#374151" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="500" y1="75" x2="538" y2="75" stroke="#374151" stroke-width="1.5" marker-end="url(#arr3)" />
<text x="95" y="132" text-anchor="middle" font-size="11" fill="#1f2937">Example: 48-hour</text>
<text x="95" y="146" text-anchor="middle" font-size="11" fill="#1f2937">custom delivery</text>
<text x="265" y="132" text-anchor="middle" font-size="11" fill="#1f2937">Regional assembly,</text>
<text x="265" y="146" text-anchor="middle" font-size="11" fill="#1f2937">postponed finishing</text>
<text x="435" y="132" text-anchor="middle" font-size="11" fill="#1f2937">Daily replenishment,</text>
<text x="435" y="146" text-anchor="middle" font-size="11" fill="#1f2937">short setup times</text>
<text x="615" y="132" text-anchor="middle" font-size="11" fill="#1f2937">Small-lot capability,</text>
<text x="615" y="146" text-anchor="middle" font-size="11" fill="#1f2937">buffer of raw material</text>
<rect x="30" y="180" width="660" height="34" rx="5" fill="#fecaca" stroke="#b91c1c" />
<text x="360" y="202" text-anchor="middle" font-size="12" fill="#1f2937">Risk: a Tier 3 supplier with 10-week lead times and minimum lot sizes caps the end promise</text>
<text x="360" y="244" text-anchor="middle" font-size="12" fill="#1f2937">Corrective options: buffer stock at the constraint tier, alternate sources, supplier development,</text>
<text x="360" y="262" text-anchor="middle" font-size="12" fill="#1f2937">or re-scoping the market promise to what the weakest critical tier can support.</text>
<text x="360" y="296" text-anchor="middle" font-size="11" fill="#6b7280">Example values are illustrative.</text>
</svg>

#### Tier-Level Mechanisms

| Mechanism | Purpose |
| --- | --- |
| Flow-down specifications | Convert the winner (for example, dependability) into measurable supplier targets such as on-time-in-full percentage |
| Supplier scorecards weighted by priority | Weight supplier evaluation toward the dimension that wins orders downstream |
| Supplier segmentation | Different engagement depth by supplier criticality (for example, strategic versus transactional) |
| Early supplier involvement | Needed when innovation or customization is the winner |
| Multi-tier visibility | Needed when dependability, traceability, or resilience matters |
| Capacity and flexibility agreements | Needed when volume or mix flexibility wins orders |

**Example:** A winner of delivery dependability (target 98% on-time-in-full) is flowed down as follows. The focal firm sets a Tier 1 on-time-in-full requirement of 99%, because in-series reliabilities compound. If three stages in series each deliver at reliability $r$, the end-to-end probability is $r^3$:

$$r_{end} = r_1 \times r_2 \times r_3$$

With $r = 0.99$ at each stage, $r_{end} \approx 0.970$. To reach 98% end to end across three equal stages, each must reach $r = 0.98^{1/3} \approx 0.9933$. This calculation assumes independence between stages and a series structure, and real failures can be correlated.

### Worked Examples

#### Example 1: Choosing Priorities for a Product Portfolio

A firm sells three product families. Applying the winner-qualifier analysis produces:

| Family | Order winner | Qualifiers | Less important | Supply chain posture |
| --- | --- | --- | --- | --- |
| Standard fasteners | Price | Quality, dependability | Customization, speed | Centralized, high-utilization plant, consolidated shipments, cost-based sourcing |
| Replacement spare parts | Availability and speed | Quality, price | Innovation | Forward stocking near customers, premium transport for urgent orders, service-level-based inventory |
| Custom engineered assemblies | Customization and engineering support | Quality, delivery dependability | Price | Flexible cells, postponement, early supplier involvement, project-based sourcing |

Running all three through a single network with one inventory and transportation policy would underserve the spare parts and custom lines while inflating the cost of fasteners. The firm should differentiate flows.

#### Example 2: Cost of Serving a Winner

A distributor considers adding a regional stocking location to shorten delivery from 5 days to 2 days for a segment in which delivery speed is the order winner.

Assumptions:

- Segment annual demand: 120,000 units, mean weekly demand about 2,308 units.
- Added regional inventory: 4,000 units at a unit value of 50 currency units (CU).
- Annual holding cost rate: 20%.
- Additional facility operating cost: 90,000 CU per year.
- Expected incremental sales from winning more orders: 12,000 units at a contribution margin of 18 CU per unit.

Annual cost of the strategy:

$$\text{Holding} = 4000 \times 50 \times 0.20 = 40{,}000 \text{ CU}$$



$$\text{Total added cost} = 40{,}000 + 90{,}000 = 130{,}000 \text{ CU}$$

Annual incremental contribution:

$$12{,}000 \times 18 = 216{,}000 \text{ CU}$$

Net annual benefit:

$$216{,}000 - 130{,}000 = 86{,}000 \text{ CU}$$

**Conclusion of the example:** Because delivery speed is the order winner for this segment, the investment adds value under these assumptions. If speed were only a qualifier, the incremental sales assumption would not hold and the same investment would likely destroy value. The sales uplift is an assumption and would need validation, for example through pilot results.

#### Example 3: Detecting a Qualifier Failure

A supplier's performance across segments:

| Segment | Required on-time-in-full threshold (qualifier) | Actual | Status |
| --- | --- | --- | --- |
| Retail chain A | 95% | 97% | Qualifies |
| Retail chain B | 98% | 96% | Fails qualifier, at risk of delisting |
| Industrial buyer C | 92% | 94% | Qualifies |

Despite superior cost, the firm risks losing Retail chain B because a qualifier is unmet. Priority investment goes to closing the dependability gap for that segment, not to further cost reduction.

### Quantitative Tooling

#### Weighted Priority Matrix in Code

The following script computes a weighted competitive position per segment and flags failed qualifiers. [Inference] The scoring approach is a screening heuristic and not a standardized method. Inputs are subjective and should be grounded in win-loss and customer evidence.

```python
from dataclasses import dataclass

@dataclass
class Criterion:
    name: str
    weight: float          # importance in winning orders, weights sum to 1
    firm: float            # firm score on 1-9 scale
    best: float            # best competitor score on 1-9 scale
    qualifier_min: float | None = None  # threshold if the criterion is a qualifier

def analyze(segment: str, criteria: list[Criterion]) -> None:
    assert abs(sum(c.weight for c in criteria) - 1.0) < 1e-9, "weights must sum to 1"
    cp = sum(c.weight * (c.firm - c.best) for c in criteria)
    failed = [c.name for c in criteria
              if c.qualifier_min is not None and c.firm < c.qualifier_min]
    print(f"Segment: {segment}")
    print(f"  Weighted competitive position: {cp:+.2f}")
    print(f"  Failed qualifiers: {failed if failed else 'none'}")

analyze("Retail chain B", [
    Criterion("Price", 0.35, 8, 6),
    Criterion("Dependability", 0.20, 6, 7, qualifier_min=7),
    Criterion("Speed", 0.30, 5, 5),
    Criterion("Quality", 0.15, 7, 7, qualifier_min=6),
])
```

**Output**



```
Segment: Retail chain B
  Weighted competitive position: +0.50
  Failed qualifiers: ['Dependability']
```

The positive overall position hides a qualifier failure. The rule is to check qualifiers first, then evaluate winners.

#### Priority Concentration Check

[Inference] A simple discipline test limits the number of criteria rated as winners per segment:

$$N_{win}(segment) \le 2$$

If more than two criteria are flagged as winners, the segment definition is probably too broad or the team has not forced hard choices. Segmentation should be refined.

### Common Failure Modes

| Failure mode | Symptom | Corrective direction |
| --- | --- | --- |
| Claiming every priority is a winner | Diluted investment, conflicting policies, weak differentiation | Force ranking; limit winners per segment |
| Treating winners as permanent | Loss of orders as rivals match capability | Reassess regularly; track qualifier migration |
| Over-investing in qualifiers | High cost with little sales effect | Hold qualifiers at threshold; redirect spend to winners |
| Confusing stated and revealed criteria | Customers say quality matters but buy on price | Use win-loss analysis and conjoint, not only surveys |
| Structure contradicts priorities | A cost-optimized network trying to win on speed | Redesign flows or segment the chain |
| Ignoring upstream tiers | Promised winner capped by a sub-tier supplier | Flow down requirements; extend visibility and supplier development |
| One-size supply chain | Same policies for all segments | Differentiate flows by segment |
| Misaligned metrics | Functions rewarded for conflicting priorities | Cross-functional KPIs tied to the winning criterion |

### Measuring Competitive Priorities

| Priority | Example metrics |
| --- | --- |
| Cost | Total landed cost, cost-to-serve, inventory turns, utilization |
| Quality | Defect rate (DPMO), first-pass yield, return rate, warranty cost |
| Delivery speed | Order-to-delivery lead time, cycle time |
| Delivery dependability | On-time-in-full percentage, perfect order rate, schedule adherence |
| Flexibility | Upside volume flex (days or percent), changeover time, mix range |
| Innovation | Time to market, percentage of revenue from new products |
| Service | Fill rate for service parts, first-time fix rate, response time |
| Sustainability and resilience | Carbon intensity, percent of mapped sub-tier suppliers, time to recover |

The perfect order rate is the product of component rates (all orders on time, in full, damage-free, with correct documentation):

$$POR = OT \times IF \times DF \times DOC$$

**Example:** With on-time 0.96, in-full 0.97, damage-free 0.99, and correct documentation 0.98, $POR = 0.96 \times 0.97 \times 0.99 \times 0.98 \approx 0.903$. Even individually strong components compound to a lower overall rate. This assumes the components are independent and each order is counted once, and definitions vary by organization.

### Implementation Roadmap

1. **Segment the market** by purchase behavior rather than product or demographic alone.
2. **Identify winners, qualifiers, and less-important criteria** per segment using win-loss data, conjoint analysis, and competitor benchmarking.
3. **Set performance objectives** for each priority with measurable targets and qualifier thresholds.
4. **Assess current capabilities** against objectives and competitors, and compute gaps.
5. **Choose structural and infrastructural responses** across the six drivers, and differentiate flows where winners differ.
6. **Flow priorities down the tiers** through specifications, scorecards, contracts, and supplier development.
7. **Align metrics and incentives** so each function and tier is measured on the priority that wins orders.
8. **Review on a fixed cadence** for qualifier migration, competitor moves, and customer shifts.

**Conclusion**

Competitive priorities express what a firm chooses to be excellent at, and the order-winner and order-qualifier distinction tells it where excellence actually changes outcomes and where meeting a threshold is enough. Because trade-offs are real, supply chains must make focused choices, differentiate flows for segments with different winners, and carry those choices through every tier that influences delivery on the promise. Priorities that are not reflected in structure, infrastructure, and supplier requirements remain statements rather than capabilities.

**Related Topics**

- Strategic fit and strategic scope
- Efficiency-responsiveness trade-off and the efficient frontier
- Supply chain segmentation and tailored fulfillment
- Focused factory and focused network design
- Hayes and Wheelwright structure and infrastructure framework
- Win-loss analysis and conjoint analysis for purchase criteria
- Decoupling points, postponement, and mass customization
- Supplier segmentation and the Kraljic matrix
- Supplier scorecards and flow-down requirements
- Sand cone model of capability accumulation
- Perfect order rate and SCOR performance attributes
- Resilience and sustainability as emerging competitive priorities