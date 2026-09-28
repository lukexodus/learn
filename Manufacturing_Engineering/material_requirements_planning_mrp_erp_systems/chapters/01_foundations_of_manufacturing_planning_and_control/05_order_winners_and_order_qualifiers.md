## Order Winners and Order Qualifiers


### Introduction

Manufacturing planning and control does not exist to optimize inventory or utilization in the abstract. It exists to help the firm **win and keep orders** in specific markets. **Order winners** and **order qualifiers** are the concepts, introduced by Terry Hill in his manufacturing strategy framework (*Manufacturing Strategy*, 1985), that translate market requirements into the **competitive priorities** that operations must deliver.

- **Order qualifier**: A criterion a product or firm must **meet at a minimum level to be considered** by customers at all. Failing a qualifier eliminates the firm from the competition; exceeding it yields little or no additional advantage.
- **Order winner**: A criterion that **differentiates** the firm from competitors that have already qualified, and that **wins the order** for the customer. Improvement in an order winner increases the likelihood of winning business.

The same criterion can be an order winner in one market and an order qualifier (or irrelevant) in another, and its role can change over time as competitors improve and customer expectations rise.

**Key Points**

- Qualifiers get you **onto the shortlist**; winners get you **the order**.
- Qualifiers are **threshold-type** (meet the minimum); winners are **continuous-type** (more is better, with diminishing or increasing returns depending on the market).
- Roles are **market-segment specific** and **dynamic**: winners erode into qualifiers as the market matures.
- Order winners and qualifiers drive **which manufacturing capabilities to build**, which in turn shapes process choice, inventory positioning, and the design of the planning and control system (MRP, kanban, MPS strategy).
- Classification of criteria in a real firm is a judgment supported by market data; the examples in this section are illustrative, not universal.

---

### Definitions and Formal Characterization

**Order qualifier**

A performance dimension $k$ has an order-qualifier role in segment $s$ if there exists a minimum acceptable level $q_{k,s}$ such that:

$$P(\text{firm considered} \mid x_k < q_{k,s}) \approx 0$$

where $x_k$ is the firm's performance on criterion $k$. Above $q_{k,s}$, additional performance does not materially change the probability of selection.

**Order winner**

A dimension $k$ has an order-winner role in segment $s$ if, among firms with $x_j \ge q_{j,s}$ on all qualifiers $j$, the probability of winning increases with performance on $k$:

$$\frac{\partial P(\text{win} \mid \text{qualified})}{\partial x_k} > 0$$

**Two-stage decision model (conceptual)**

1. **Screening stage**: A customer retains only suppliers satisfying all qualifiers.
2. **Selection stage**: Among the retained suppliers, the customer chooses on winners (often a weighted combination).

$$\text{Qualified set} = \{\, f : x_{k}^{f} \ge q_{k,s}\ \ \forall k \in \mathcal{Q}_s \,\}$$



$$\text{Winner} = \arg\max_{f \in \text{Qualified set}} \sum_{k \in \mathcal{W}_s} w_{k,s}\, u_k\!\left(x_k^{f}\right)$$

where $\mathcal{Q}_s$ is the set of qualifiers for segment $s$, $\mathcal{W}_s$ is the set of order winners, $w_{k,s}$ are importance weights, and $u_k$ is a utility function for criterion $k$. This is a conceptual model (a non-compensatory screen followed by a compensatory choice), not a universal empirical law; real buying behavior is often less tidy.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Order Qualifiers and Order Winners as a Two-Stage Filter (svg_diagram)</title>
<rect x="0" y="0" width="900" height="430" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">Order Qualifiers and Order Winners as a Two-Stage Filter (svg_diagram)</text>
<rect x="30" y="80" width="170" height="230" rx="8" fill="#f2f2f2" stroke="#999" />
<text x="115" y="104" text-anchor="middle" font-weight="bold">All suppliers</text>
<circle cx="70" cy="140" r="12" fill="#bbb" />
<circle cx="115" cy="140" r="12" fill="#bbb" />
<circle cx="160" cy="140" r="12" fill="#bbb" />
<circle cx="70" cy="185" r="12" fill="#bbb" />
<circle cx="115" cy="185" r="12" fill="#bbb" />
<circle cx="160" cy="185" r="12" fill="#bbb" />
<circle cx="70" cy="230" r="12" fill="#bbb" />
<circle cx="115" cy="230" r="12" fill="#bbb" />
<circle cx="160" cy="230" r="12" fill="#bbb" />
<circle cx="115" cy="275" r="12" fill="#bbb" />
<line x1="200" y1="195" x2="290" y2="195" stroke="#333" marker-end="url(#f1)" />
<rect x="290" y="80" width="200" height="230" rx="8" fill="#e8f1fb" stroke="#4a78b5" />
<text x="390" y="104" text-anchor="middle" font-weight="bold">Stage 1: Qualifiers</text>
<text x="390" y="124" text-anchor="middle" font-size="11">Pass / fail on minimum level</text>
<text x="390" y="150" text-anchor="middle" font-size="12">Quality standard met?</text>
<text x="390" y="172" text-anchor="middle" font-size="12">Certification held?</text>
<text x="390" y="194" text-anchor="middle" font-size="12">Delivery reliable enough?</text>
<text x="390" y="216" text-anchor="middle" font-size="12">Price within range?</text>
<text x="390" y="250" text-anchor="middle" font-size="11" fill="#c0392b">Fail any: eliminated</text>
<line x1="490" y1="195" x2="580" y2="195" stroke="#333" marker-end="url(#f1)" />
<text x="535" y="185" text-anchor="middle" font-size="11">shortlist</text>
<rect x="580" y="80" width="200" height="230" rx="8" fill="#dff0df" stroke="#4f9a4f" />
<text x="680" y="104" text-anchor="middle" font-weight="bold">Stage 2: Winners</text>
<text x="680" y="124" text-anchor="middle" font-size="11">Differentiation among qualified</text>
<text x="680" y="150" text-anchor="middle" font-size="12">Lowest price?</text>
<text x="680" y="172" text-anchor="middle" font-size="12">Fastest delivery?</text>
<text x="680" y="194" text-anchor="middle" font-size="12">Design flexibility?</text>
<text x="680" y="216" text-anchor="middle" font-size="12">Best service?</text>
<text x="680" y="250" text-anchor="middle" font-size="11">Better on winners: order won</text>
<line x1="780" y1="195" x2="850" y2="195" stroke="#333" marker-end="url(#f1)" />
<circle cx="868" cy="195" r="14" fill="#4f9a4f" />
<text x="868" y="228" text-anchor="middle" font-size="11">Order</text>

<text x="450" y="365" text-anchor="middle" font-size="12">Qualifier: necessary, not sufficient. Winner: differentiating, among those already qualified.</text>

<text x="450" y="387" text-anchor="middle" font-size="12">Roles vary by market segment and change over time.</text>

</svg>

---

### Competitive Priorities and Common Criteria

Order winners and qualifiers are drawn from a common set of **competitive priorities** (also called performance objectives or competitive dimensions).

| Criterion | Description | Typical Operational Measures |
| --- | --- | --- |
| **Price / Cost** | Selling price relative to alternatives; underlying unit cost | Unit cost, cost per order, total cost of ownership |
| **Quality (conformance)** | Products meet specification; low defects | Defect rate (ppm), first-pass yield, returns |
| **Quality (performance/design)** | Superior features, durability, and performance | Specification level, reliability (MTBF) |
| **Delivery speed** | Short lead time from order to receipt | Order-to-delivery lead time, quoted lead time |
| **Delivery reliability** | Meeting promised dates | On-time delivery (OTD), on-time-in-full (OTIF) |
| **Flexibility (product/mix)** | Ability to handle variety and customization | Number of options, changeover time, customization capability |
| **Flexibility (volume)** | Ability to change output rates | Volume range, time to change rate |
| **Innovation / new product speed** | Frequency and speed of introducing new products | Time to market, new products per year |
| **Service and support** | Pre-sale and after-sale support, technical help | Response time, warranty, availability of spares |
| **Brand and image** | Reputation and perceived value | Brand rank, customer perception scores |
| **Sustainability and compliance** | Environmental performance and regulatory conformity | Emissions, certifications, audit results |
| **Design/technical capability** | Engineering support, customization, collaboration | Engineering hours, design-in participation |

Two of these categories are often separated in analysis: **quality conformance** is most often a qualifier (customers expect it), while **quality performance** (design excellence) may be an order winner in premium segments.

**Key Points**

- The list is a **menu**, not a fixed taxonomy; firms and authors group criteria differently.
- Each criterion needs an **operational measure** so that "meeting the qualifier level" and "outperforming competitors" can be verified.

---

### How Order Winners and Qualifiers Behave

#### Segment specificity

The same product may serve several market segments, each with a different set of winners and qualifiers.

| Segment (illustrative) | Likely Order Winner | Likely Order Qualifiers |
| --- | --- | --- |
| Discount retail buyer of a commodity item | Price | Quality conformance, on-time delivery |
| Automotive assembler buying a standard part | Price and delivery reliability (just-in-time delivery) | Quality certification, engineering support |
| Aerospace buyer of a critical part | Quality and traceability | Certification, price within range, delivery |
| Custom equipment buyer | Design flexibility and technical capability | Quality, price within budget |
| Emergency repair customer | Delivery speed | Quality, price |
| Consumer electronics brand | Innovation and features | Quality, price band |

These are illustrative patterns, not empirical claims about any particular company.

#### Dynamics over time

Order winners tend to become order qualifiers as competitors catch up and customers come to expect the capability.

- **Quality** was an order winner for many manufacturers in some markets during the 1980s; today, basic conformance quality is an order qualifier in most markets.
- **Delivery reliability** and **short lead times** progressively shifted from winners to qualifiers in many industrial supply relationships.
- **Environmental compliance** is moving from differentiator to qualifier in many regulated markets.

```mermaid
flowchart LR
    A[Capability is rare: ORDER WINNER] --> B[Competitors adopt it]
    B --> C[Customers come to expect it]
    C --> D[Capability becomes ORDER QUALIFIER]
    D --> E[Firm must find a new order winner]
    E --> A
```

#### Asymmetric consequences

| Situation | Consequence |
| --- | --- |
| Performance below qualifier level | Order lost regardless of strength elsewhere |
| Performance at qualifier level | Firm remains in consideration; no advantage |
| Performance above qualifier level | Little or no marginal gain; resources may be wasted |
| Performance above competitors on an order winner | Increased probability of winning orders |
| Investing in a qualifier already met | Diminishing return; opportunity cost |

The strategic implication is **resource allocation**: bring qualifiers up to threshold (and hold them there), and concentrate improvement effort on the order winners.

#### Winner-to-qualifier interplay: the importance-performance view

A commonly used analytical framing places each criterion on two scales: the customer's perceived **importance** for winning orders, and the firm's **performance** relative to competitors.

| Importance for winning orders | Performance vs competitors: Better | Performance vs competitors: Similar | Performance vs competitors: Worse |
| --- | --- | --- | --- |
| High (order winner) | Maintain and leverage | Improve; opportunity | **Urgent improvement** |
| Medium | Sustain | Monitor | Improve to threshold |
| Low | Possibly over-investing | Sufficient | Acceptable |
| Qualifier | Sufficient (no extra credit) | Sufficient | **Must fix immediately** |

This is a diagnostic tool; the "gap" logic (importance versus performance) originates in service quality and operations strategy literature and is applied here in simplified form.

---

### Identifying Order Winners and Qualifiers

#### Methods

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Direct customer interviews and surveys | Ask customers what they consider when qualifying and choosing suppliers | Direct evidence | Customers may not articulate real drivers; stated versus revealed preference |
| Win/loss analysis | Analyze reasons for won and lost bids | Based on actual outcomes | Requires disciplined recording; potential bias in reasons given |
| Sales and marketing input | Use frontline knowledge of buying behavior | Fast; contextual | Subjective; may reflect anecdotes |
| Competitor benchmarking | Compare performance against competitors | Reveals relative position | Data may be incomplete |
| Historical order data analysis | Statistical analysis of quotes, prices, lead times, and outcomes | Objective | Needs sufficient data; confounded by other factors |
| Conjoint analysis | Estimate preferences from choices among profiles | Quantifies trade-offs | Requires design and sample effort |
| Scoring (importance rating) scales | Rate criteria on a scale that separates qualifiers from winners | Simple and repeatable | Depends on scale design and respondent understanding |

#### Terry Hill's scoring approach (conceptual)

Hill's approach asks marketing and customers to rate each criterion on a scale in which a **high rating means the criterion wins orders**, a **medium rating means it qualifies**, and a **low rating means it is of little importance**. A simplified illustration:

| Rating | Interpretation |
| --- | --- |
| Order winner (most important) | Wins orders; the primary reason the customer chooses the supplier |
| Order winner (important) | Wins some orders; a secondary reason |
| Order winner (worth having) | Contributes but rarely decisive |
| Qualifier | Must be at a minimum level to be considered |
| Less important | Rarely considered |

The exact scales and labels differ between texts. A practical implementation is to define your own consistent scale and apply it across products and segments.

#### Segmentation first

Order winners and qualifiers should be identified **by product-market segment**, not for the firm as a whole. A step-by-step approach:

1. Segment products and customers into groups with similar purchasing behavior.
2. For each segment, list the candidate criteria.
3. Classify each as winner, qualifier, or minor using evidence.
4. Establish the **minimum level** for each qualifier and the **target advantage** for each winner.
5. Compare current performance and competitor performance.
6. Translate gaps into operations priorities.

**Example: worksheet for a single segment**

Segment: **Regional industrial distributors buying standard hydraulic fittings**

| Criterion | Role | Minimum (qualifier) or Target (winner) | Current | Best Competitor | Gap |
| --- | --- | --- | --- | --- | --- |
| Price | Qualifier (within 5% of market) | Within 5% of market average | +3% | +2% | Meets |
| Quality conformance | Qualifier | Defects at or below 500 ppm | 350 ppm | 400 ppm | Meets |
| On-time delivery | Qualifier | 92% or above | 94% | 95% | Meets |
| Delivery speed (lead time) | **Winner** | Beat competitors by 2 or more days | 5 days | 4 days | **Behind by 1 day** |
| Product range availability from stock | **Winner** | Fill rate 98% or above | 95% | 97% | **Behind** |

Interpretation: qualifiers are satisfied, so improvement effort should concentrate on lead time and stock availability, not on further reducing defects or price.

This worksheet is a hypothetical illustration with invented numbers.

---

### Linking Order Winners and Qualifiers to Operations Strategy

Order winners drive the **manufacturing task**: the set of capabilities operations must excel at. This in turn shapes **structural decisions** (process, capacity, facilities) and **infrastructural decisions** (planning and control systems, organization, quality systems).

```mermaid
flowchart TD
    A[Corporate objectives] --> B[Marketing strategy: product-market segments]
    B --> C[Order winners and qualifiers per segment]
    C --> D[Operations strategy: priorities and capabilities]
    D --> E[Process choice and layout]
    D --> F[Capacity and inventory positioning]
    D --> G[Planning and control system design: MPS strategy, MRP, kanban]
    D --> H[Quality, supplier, and workforce policies]
    E --> I[Manufacturing performance]
    F --> I
    G --> I
    H --> I
    I -->|feedback| C
```

#### Mapping order winners to operational choices

| Order Winner | Typical Operations Emphasis | Typical Process and Planning Implications |
| --- | --- | --- |
| **Low price** | Cost efficiency, high utilization, standardization, scale | Repetitive or continuous process; make-to-stock; long production runs; level scheduling; tight inventory control; lean and pull execution where demand is stable |
| **Delivery speed** | Availability and short flow times | Finished-goods or component inventory (make-to-stock or assemble-to-order); short lead times; buffer capacity; pull replenishment; decoupling point close to customer |
| **Delivery reliability** | Schedule adherence and predictability | Realistic lead times, capacity-aware planning (RCCP/CRP), frozen zones in the MPS, accurate available-to-promise, disciplined shop-floor control |
| **Product flexibility / customization** | Adaptability and engineering capability | Job shop or batch process; make-to-order or engineer-to-order; flexible workforce and equipment; planning BOMs and modular design; more emphasis on capacity buffers than inventory |
| **Volume flexibility** | Ability to scale up and down | Capacity cushions, subcontracting relationships, cross-trained workforce; chase or hybrid production strategy in S&OP |
| **Quality (performance/design)** | Design and process capability | Tight process control, skilled workforce, supplier quality management; quality plans and traceability in ERP |
| **Innovation / speed to market** | New product introduction | Flexible processes; close design-manufacturing coupling; engineering change management; short prototype-to-production cycles |
| **Service and support** | After-sale capability | Service parts planning; independent demand for spares; field inventory management |

#### Mapping to the product-process matrix and strategy

| Order-Winner Profile | Typical Positioning | Manufacturing Strategy Type (conceptual) |
| --- | --- | --- |
| Price | High volume, low variety | Make-to-stock, focus on efficiency |
| Delivery speed | Standardized options | Make-to-stock or assemble-to-order |
| Customization | Low volume, high variety | Make-to-order or engineer-to-order |
| Design leadership | Innovative, low to medium volume | Flexible batch or project |

This mapping is a simplified guideline based on widely taught operations frameworks (including product-process matrix concepts); actual choices depend on technology, cost structure, and context.

#### Impact on the planning and control system

The MPC system is a **capability** that supports the order winners.

| Order Winner | MPC Design Implications |
| --- | --- |
| Delivery speed | Master schedule of end items or modules; finished-goods or module inventory; accurate ATP; short planning cycles; safety stock at the decoupling point |
| Delivery reliability | Conservative, capacity-checked master schedule; demand and planning time fences; strong shop-floor control and input/output control; supplier scheduling |
| Flexibility | Planning BOMs; option-level MPS; flexible routings; frequent replanning; capacity buffers; net-change MRP |
| Low cost | Large, leveled production runs; lot sizing to minimize cost; reduced expediting; inventory turns targets; pull for repetitive items |
| Quality | Lot traceability; inspection routing steps; quality holds in inventory; supplier quality data in the item and vendor master |
| Innovation | Engineering change control; phase-in and phase-out planning; short-horizon planning for new items |

**Trade-offs and focus**

Operations cannot optimize every criterion simultaneously. Investments that raise one dimension often affect others.

| Improvement Sought | Possible Adverse Effect |
| --- | --- |
| Faster delivery via finished-goods stock | Higher inventory cost and obsolescence risk |
| Greater flexibility | Lower utilization and higher unit cost |
| Lower cost via large lots | Longer lead times, less flexibility |
| Higher reliability via padded lead times | Longer quoted lead times (may harm speed as a winner) |

These are tendencies (the "trade-off" model), and some firms achieve simultaneous improvement (the "cumulative capabilities" or "sand cone" view); the extent to which trade-offs can be broken depends on technology, process innovation, and management practice. [Speculation: the degree of trade-off relaxation is context-dependent and debated in the literature.]

---

### Quantitative Illustrations

#### Delivery reliability as a qualifier: measuring against the threshold

On-time delivery percentage:

$$OTD = \frac{\text{Orders delivered on or before promised date}}{\text{Total orders delivered}} \times 100\%$$

On-time-in-full:

$$OTIF = \frac{\text{Orders delivered on time and in full quantity}}{\text{Total orders}} \times 100\%$$

If a customer's qualifier for a supplier is $OTIF \ge 95\%$, a supplier with 93% is screened out regardless of price.

#### Lead time as an order winner: sensitivity of win probability

A logistic choice model is one conceptual way to express how the probability of winning may depend on relative lead time among qualified suppliers:

$$P(\text{win}) = \frac{1}{1 + e^{-\beta\,(L_{ref} - L_{firm})}}$$

where $L_{firm}$ is the firm's quoted lead time, $L_{ref}$ is a reference (for example, the competitor average), and $\beta > 0$ captures customer sensitivity to lead time. A larger $\beta$ means lead time is a stronger winner. This is an illustrative functional form, not an empirically established relationship for any specific market.

**Example**: $\beta = 0.4$ per day, $L_{ref} = 10$ days.

| Firm lead time (days) | $L_{ref} - L_{firm}$ | $P(\text{win})$ |
| --- | --- | --- |
| 14 | -4 | $1/(1+e^{1.6}) \approx 0.168$ |
| 10 | 0 | $1/(1+e^{0}) = 0.500$ |
| 6 | 4 | $1/(1+e^{-1.6}) \approx 0.832$ |

Reducing lead time from 10 to 6 days raises the illustrative win probability from 0.50 to about 0.83 under these assumed parameters.

#### Price as a qualifier band vs. winner slope

When price is a qualifier, it acts as a step (in or out of range). When it is a winner, it acts as a slope.

$$\text{Qualifier: } u(p) = \begin{cases} 1 & p \le p_{max} \\ 0 & p > p_{max} \end{cases} \qquad \text{Winner: } u(p) = \frac{p_{max} - p}{p_{max} - p_{min}}$$

for $p_{min} \le p \le p_{max}$. The step form captures "acceptable or not"; the linear form captures "cheaper is better".

#### Cost of meeting delivery speed by inventory

Making the delivery-speed winner rely on stock has a cost. Safety stock for an item held to support immediate availability:

$$SS = z\,\sigma_{d}\sqrt{L}$$

where $z$ is the service factor, $\sigma_d$ the standard deviation of demand per period, and $L$ the replenishment lead time. Holding cost per year:

$$HC = SS \times h \times c$$

where $h$ is the annual holding cost rate and $c$ is the unit cost. If the delivery-speed winner requires a 98% cycle service level ($z \approx 2.05$) rather than 90% ($z \approx 1.28$), the safety stock rises by a factor of $2.05/1.28 \approx 1.60$, a 60% increase for that item under the model's assumptions (normal demand, constant lead time).

**Example**: $\sigma_d = 30$ units per week, $L = 4$ weeks, unit cost $50, holding cost rate 20%.

$$SS_{98\%} = 2.05 \times 30 \times 2 = 123 \text{ units}$$



$$SS_{90\%} = 1.28 \times 30 \times 2 = 76.8 \approx 77 \text{ units}$$



$$\Delta HC = (123 - 77) \times 0.20 \times 50 = 46 \times 10 = \$460 \text{ per year per item}$$

Multiplying by a product family with many items shows why a delivery-speed winner needs to be justified by the margin or volume it secures.

---

### Worked Case: Two Segments, One Plant

**Setting**: A plant produces electric motors for two segments.

| Segment | A: OEM appliance manufacturers | B: Industrial maintenance distributors |
| --- | --- | --- |
| Typical order | Large, forecastable, scheduled releases | Small, unpredictable, urgent |
| Order winner | Price (long-term contract) | Delivery speed (same-day or next-day from stock) |
| Qualifiers | Quality certification, delivery reliability, engineering support | Quality conformance, price within 10% of market |
| Competitive intensity | High on price | High on availability |

**Consequence for operations and planning**

| Element | Segment A | Segment B |
| --- | --- | --- |
| Process | High-volume dedicated line | Same components, final assembly in small lots |
| Positioning | Make-to-forecast against contract schedule | Assemble-to-order from stocked subassemblies; finished-goods stock for fast movers |
| MPS | Level, contract-based, long horizon | Short horizon, mix-driven with module-level planning |
| Inventory | Minimal finished goods; component pull from suppliers | Buffered finished-goods and module stock at the decoupling point |
| Control | Kanban for repetitive components; MRP for long-lead materials | Reorder-point on fast movers (independent demand); MRP for components of ATO items |
| Metrics | Unit cost, schedule attainment | Fill rate, order-to-ship time |

```mermaid
flowchart TD
    P[Motor plant] --> A[Segment A: OEM appliance]
    P --> B[Segment B: Distributors]
    A --> A1[Winner: price]
    A --> A2[Qualifiers: certification, reliability, engineering support]
    A1 --> A3[Dedicated high-volume line, level MPS, cost focus]
    B --> B1[Winner: delivery speed]
    B --> B2[Qualifiers: quality, price band]
    B1 --> B3[Stocked modules, ATO final assembly, fill-rate focus]
```

The same plant can operate two planning regimes because the same criteria play **different roles** in each segment. Attempting one uniform regime typically compromises one of the segments (for example, running low-cost long lots would starve Segment B's speed requirement; running for maximum availability would raise Segment A's unit cost).

This case is hypothetical and simplified for illustration.

---

### Order Winners, Qualifiers, and Related Frameworks

| Framework | Relationship |
| --- | --- |
| **Competitive priorities** (cost, quality, delivery, flexibility) | The candidate list from which winners and qualifiers are selected |
| **Product-process matrix** (Hayes and Wheelwright) | Links product variety and volume to process type; order winners explain why a firm positions itself in a given cell |
| **Focused factory** (Skinner) | Argues that plants should focus on a limited set of tasks; order winners define the task |
| **Kano model** | Customer-satisfaction analogue: "must-be" attributes resemble qualifiers; "one-dimensional" and "attractive" attributes resemble winners. The models originate in different fields and are not identical |
| **Decoupling point / customer order penetration point** | Positioning of stock and order-driven activities is chosen to deliver the winning criterion (typically speed or cost) |
| **Value proposition and market segmentation** | Marketing-side definition of what customers value; order winners translate it into operational terms |
| **Balanced scorecard and KPIs** | Metrics must measure both qualifier thresholds and winner advantage |

**Kano comparison (conceptual)**

| Kano Category | Analogous Role |
| --- | --- |
| Must-be (basic) | Order qualifier: absence causes dissatisfaction; presence does not delight |
| One-dimensional (performance) | Order winner with a continuous effect: more is better |
| Attractive (delighter) | Potential future order winner |
| Indifferent | Irrelevant criterion |

---

### ERP and MPC System Implications

The choice of order winners influences how the ERP planning and control system is configured.

| Order Winner or Qualifier | Configuration Focus (concepts; names vary by product) |
| --- | --- |
| Delivery speed | Planning strategy by item (make-to-stock or assemble-to-order), ATP/capable-to-promise checks, safety stock and reorder points on decoupling items, short planning cycles |
| Delivery reliability | Time fences, planned lead times reflecting reality, capacity checks, delivery performance reporting, exception messages |
| Flexibility | Configurable BOMs or variant configuration, planning BOMs, alternate routings, quick order entry, engineering change management |
| Cost | Lot-size procedures tuned to cost, cost roll-ups, variance analysis, inventory turnover targets, kanban or repetitive mode for stable items |
| Quality | Inspection plans, lot and serial traceability, quality holds, vendor rating |
| Service | Service-part planning, warranty and returns management, spare-parts forecasting |

**Metrics dashboard**

A minimal dashboard aligned to winners and qualifiers should show, for each segment: qualifier metrics against their thresholds (pass/fail visibility), and winner metrics against competitors or targets (trend and gap).

| Metric Type | Example | Display |
| --- | --- | --- |
| Qualifier | OTIF vs. 95% threshold | Threshold indicator |
| Qualifier | Defect ppm vs. limit | Threshold indicator |
| Winner | Quoted lead time vs. target | Trend and gap |
| Winner | Fill rate vs. best competitor | Trend and gap |

---

### Common Pitfalls and Misconceptions

| Pitfall | Explanation | Remedy |
| --- | --- | --- |
| Treating all criteria as equally important | Dilutes effort; operations tries to be best at everything | Explicitly rank winners and set qualifier thresholds |
| Assuming a qualifier is unimportant | Falling below the threshold eliminates the firm from consideration | Monitor qualifiers continuously and maintain them above threshold |
| Over-investing in qualifiers | Effort beyond the threshold gives little or no order-winning benefit | Redirect resources to winners once thresholds are safely met |
| Company-wide single classification | Different segments have different winners | Classify by product-market segment |
| Static classification | Winners erode into qualifiers as markets mature | Reassess periodically (for example, annually or upon competitive change) |
| Relying on internal opinion only | Marketing, sales, and operations may disagree; perceptions differ from customer reality | Use customer evidence, win/loss data, and competitor benchmarks |
| Ignoring operational feasibility | Winner selection that operations cannot deliver | Cross-functional workshops linking marketing view to operational capability |
| Confusing "order winner" with "most important to customers in general" | A criterion may be highly important yet qualify only (for example, safety) | Distinguish importance for qualifying from importance for winning |
| Unmeasured criteria | Cannot verify whether thresholds or advantages are met | Define operational measures and targets for each |
| Mismatch between MPC design and winners | For example, an MRP system tuned for cost when speed is the winner | Align planning parameters (positioning, lot sizes, time fences, safety stock) with winners |

---

### Practical Procedure: Applying the Concepts

1. **Segment** the product-market portfolio into groups with similar buying behavior.
2. **Gather evidence** (customer interviews, win/loss analysis, sales input, competitor benchmarking).
3. **Classify** each criterion per segment as order winner, qualifier, or minor.
4. **Quantify** qualifier thresholds and winner targets with operational measures.
5. **Assess current performance** relative to thresholds and competitors.
6. **Prioritize** actions: fix failed qualifiers first; then invest in winners.
7. **Translate** into operations decisions: process, capacity, inventory positioning, MPS strategy, MRP/kanban design, supplier policy.
8. **Configure and align** the ERP and MPC parameters and metrics.
9. **Monitor and reassess** as competitors and customers evolve.

```mermaid
flowchart TD
    S1[1. Segment markets] --> S2[2. Gather customer and competitor evidence]
    S2 --> S3[3. Classify winners and qualifiers per segment]
    S3 --> S4[4. Set thresholds and targets with measures]
    S4 --> S5[5. Assess current performance vs thresholds and competitors]
    S5 --> S6{Any qualifier below threshold?}
    S6 -->|yes| S7[Fix qualifier first]
    S6 -->|no| S8[Invest in order winners]
    S7 --> S8
    S8 --> S9[6. Align operations and MPC design]
    S9 --> S10[7. Monitor and reassess periodically]
    S10 --> S2
```

---

### Summary Table

| Concept | Order Qualifier | Order Winner |
| --- | --- | --- |
| Role | Gets the firm considered | Gets the firm the order |
| Nature | Threshold (minimum level) | Differentiator (relative advantage) |
| Effect of falling short | Eliminated from the competition | Lose to better-performing rivals |
| Effect of exceeding | Little or no additional benefit | Increased probability of winning |
| Typical examples (varies by segment) | Quality conformance, certification, acceptable delivery reliability | Price, delivery speed, flexibility, design |
| Trend over time | Winners often become qualifiers | New winners emerge |
| Strategic response | Meet and maintain | Build superior capability |
| MPC influence | Ensures baseline reliability and quality controls | Shapes positioning, planning strategy, and system design |

**Conclusion**

Order qualifiers and order winners connect the marketplace to the shop floor. Qualifiers define the **minimum performance** needed to be considered; winners define the **differentiating performance** that secures orders. Because both are **segment-specific and time-varying**, they must be identified with customer and competitor evidence, converted into measurable thresholds and targets, and revisited regularly. Operations strategy then builds capabilities around the winners while sustaining the qualifiers, and the manufacturing planning and control system (master schedule strategy, decoupling point, lot sizing, time fences, safety stock, kanban or MRP execution, and ERP configuration) is designed to deliver exactly those capabilities.

---

**Related Topics**

- Competitive priorities and operations strategy (cost, quality, delivery, flexibility)
- Terry Hill's manufacturing strategy framework and the product-market segmentation
- Product-process matrix and process choice (job shop, batch, line, continuous)
- Make-to-stock, assemble-to-order, make-to-order, and engineer-to-order positioning
- Decoupling point and customer order penetration point
- Focused factory and plant-within-a-plant concepts
- Trade-off model vs. cumulative capabilities (sand cone) model
- Master production scheduling strategy and available-to-promise
- Performance measurement aligned to strategy (balanced scorecard, KPIs)
- Kano model and voice-of-customer methods
- Win/loss analysis and competitor benchmarking
- Aligning MRP/ERP configuration to competitive priorities