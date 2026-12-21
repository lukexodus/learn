## Scope of Supply Chain Management, Logistics and Transport


### Overview

Supply Chain Management (SCM), logistics, and transport are nested but distinct disciplines. Confusing them leads to poor trade-off decisions, because each level optimizes different variables over different time horizons. This reference defines each scope, shows how they nest, and connects each to the three-way trade-off between **cost**, **speed**, and **resilience** that governs every logistics design decision.

**Key Points**

- **Supply Chain Management (SCM)** is the strategic coordination of all flows (materials, information, and finance) across a network of organizations, from raw material sourcing to final consumption and return.
- **Logistics** is the part of SCM that plans, implements, and controls the efficient forward and reverse flow and storage of goods, services, and related information between the point of origin and the point of consumption.
- **Transport** is the physical movement of goods between nodes. It is one function within logistics, usually the largest single cost component.
- Scope determines which trade-offs are visible. A transport manager sees freight rate versus transit time; a supply chain executive also sees supplier concentration risk, inventory working capital, and network design.

### Definitions and Nesting

The Council of Supply Chain Management Professionals (CSCMP) defines SCM as encompassing the planning and management of all activities involved in sourcing, procurement, conversion, and logistics management, including coordination and collaboration with channel partners. Logistics management is described there as a subset of SCM. Exact wording varies across standards bodies and textbooks; the nesting relationship is the stable idea.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" font-family="sans-serif">
<title>Nested Scope: SCM, Logistics, Transport (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Nested Scope: SCM, Logistics, Transport (svg_diagram)</text>
<rect x="20" y="40" width="600" height="345" rx="18" fill="#eaf2fb" stroke="#2b6cb0" stroke-width="2" />
<text x="40" y="68" font-size="14" font-weight="bold" fill="#2b6cb0">Supply Chain Management (strategic, cross-enterprise)</text>
<text x="40" y="88" font-size="12" fill="#2b6cb0">Sourcing, supplier relationships, demand planning, network design, finance, returns</text>
<rect x="60" y="105" width="520" height="260" rx="16" fill="#e6f6ec" stroke="#2f855a" stroke-width="2" />
<text x="80" y="132" font-size="14" font-weight="bold" fill="#2f855a">Logistics (tactical and operational flow management)</text>
<text x="80" y="152" font-size="12" fill="#2f855a">Warehousing, inventory control, order fulfillment, packaging, reverse logistics</text>
<rect x="110" y="175" width="420" height="170" rx="14" fill="#fff5e6" stroke="#c05621" stroke-width="2" />
<text x="130" y="202" font-size="14" font-weight="bold" fill="#c05621">Transport (physical movement)</text>
<text x="130" y="224" font-size="12" fill="#c05621">Modes: road, rail, sea, air, pipeline, intermodal</text>
<text x="130" y="244" font-size="12" fill="#c05621">Decisions: mode choice, carrier selection, routing, load planning</text>
<text x="130" y="264" font-size="12" fill="#c05621">Metrics: cost per ton-km, transit time, on-time delivery</text>
<text x="130" y="300" font-size="12" fill="#744210">Primary trade-off: freight rate vs. transit time vs. reliability</text>
</svg>

### Scope of Supply Chain Management

SCM spans the whole network, including organizations the firm does not own. Its core activity areas are:

| Domain | Typical Decisions | Time Horizon |
| --- | --- | --- |
| Strategy and network design | Number and location of plants and distribution centers, make-vs-buy, sourcing regions | Years |
| Sourcing and procurement | Supplier selection, contracts, single vs. multi-sourcing | Months to years |
| Planning (demand and supply) | Forecasting, sales and operations planning (S&OP), capacity planning | Weeks to months |
| Manufacturing and conversion | Production scheduling, postponement, lot sizing | Days to weeks |
| Logistics execution | Inventory, warehousing, transport, fulfillment | Hours to days |
| Reverse flows | Returns, remanufacturing, recycling, disposal | Ongoing |
| Information and finance | Visibility, EDI/API integration, payment terms, working capital | Continuous |

**The Three Flows**

1. **Material flow**: goods moving downstream from suppliers to customers, and upstream for returns.
2. **Information flow**: orders, forecasts, shipment status, and inventory positions in both directions.
3. **Financial flow**: invoices, payments, credit terms, and cost of inventory financing.

A common SCM failure is optimizing material flow alone while information delay causes demand amplification (the bullwhip effect).

### Scope of Logistics

Logistics is concerned with getting the right product to the right place at the right time at an acceptable cost. It is usually divided into:

- **Inbound logistics**: moving materials from suppliers to production or storage.
- **Outbound logistics**: moving finished goods from the firm to customers or distribution channels.
- **Reverse logistics**: moving goods backward from consumer to producer for returns, repair, or recycling.
- **Third-party logistics (3PL)**: outsourcing some or all logistics functions to a specialist provider.
- **Fourth-party logistics (4PL)**: a provider that orchestrates multiple 3PLs and technology on behalf of the shipper.

**Core Logistics Functions**

| Function | Description | Main Cost Driver |
| --- | --- | --- |
| Transportation | Movement between nodes | Distance, weight, mode, fuel |
| Warehousing | Storage, handling, cross-docking | Space, labor, automation |
| Inventory management | Stock levels, safety stock, replenishment | Carrying cost, obsolescence |
| Order processing | Order capture to dispatch | Systems, labor, error rate |
| Packaging and unitization | Protection and handling efficiency | Materials, damage rate |
| Customer service level | Fill rate, lead time, order accuracy | Inventory and responsiveness investment |

### Scope of Transport

Transport creates **place utility** (goods are where they are needed) and, indirectly, **time utility** (they arrive when needed). Its scope covers modes, infrastructure, vehicles, operators, and regulation.

**Transport Modes**

| Mode | Cost per Ton-km | Speed | Reliability | Typical Use |
| --- | --- | --- | --- | --- |
| Road | Medium | Medium to high (door-to-door) | High for short and medium haul | Last mile, regional distribution |
| Rail | Low | Medium | Medium (schedule and terminal dependent) | Bulk, long-distance overland |
| Sea | Very low | Low | Medium (port congestion, weather) | Intercontinental containers and bulk |
| Air | Very high | Very high | High (but capacity-constrained) | High-value, perishable, urgent |
| Pipeline | Low (after capital cost) | Low, continuous | Very high | Liquids and gases |
| Intermodal | Low to medium | Medium | Variable (transfer points) | Combining modes via containers |

The ranking above is a general qualitative pattern. Actual cost and speed vary with route, season, fuel prices, regulation, and infrastructure quality, so any real decision requires current rate data.

**Transport Decisions by Level**

- **Strategic**: fleet ownership versus leasing, modal infrastructure investment, long-term carrier contracts.
- **Tactical**: mode and carrier selection, network routing structure (direct, hub-and-spoke, milk run).
- **Operational**: vehicle routing, load consolidation, scheduling, dock appointment management.

### How Scope Shapes the Cost–Speed–Resilience Trade-Off

The three objectives conflict at every level, but the levers differ.

- **Cost**: total landed cost, including freight, handling, inventory carrying, duties, and the cost of failures.
- **Speed**: order-to-delivery lead time and responsiveness to demand changes.
- **Resilience**: the ability to absorb and recover from disruptions such as port closures, supplier failure, extreme weather, or demand shocks.

| Scope Level | Cost Levers | Speed Levers | Resilience Levers |
| --- | --- | --- | --- |
| Transport | Slower mode, full-truckload consolidation | Faster mode, direct routing | Multiple carriers, alternate routes, modal flexibility |
| Logistics | Centralized warehousing, lean inventory | Forward-positioned stock, regional DCs | Safety stock, buffer capacity, redundant facilities |
| SCM | Low-cost-country sourcing, scale | Near-shoring, postponement | Dual sourcing, supplier diversification, supply chain visibility |

**Key Points**

- A decision that improves one objective at transport level can degrade another at SCM level. Shifting from air to sea cuts freight cost but lengthens lead time, which raises pipeline inventory and safety stock needs.
- Resilience typically carries a visible cost (redundancy, buffer inventory) and an invisible benefit (avoided losses), which makes it systematically underfunded when evaluated only on short-term cost.
- Total cost of ownership must be evaluated across scope levels rather than within a single function.

### Worked Example: Mode Choice Across Scopes

A manufacturer ships 20 tons of components from a port to a plant 1,200 km away. The decision framework compares total logistics cost rather than freight rate alone.

**Total cost model**

$$C_{total} = C_{freight} + C_{inventory} + C_{stockout}$$

where the inventory carrying cost for in-transit and safety stock is approximated by

$$C_{inventory} = V \cdot i \cdot \frac{T}{365}$$

with $V$ the value of goods in transit, $i$ the annual inventory carrying rate, and $T$ the transit time in days. Safety stock effects are omitted here for simplicity.

**Assumed inputs (illustrative only, not market data)**

| Parameter | Road | Rail |
| --- | --- | --- |
| Freight cost ($) | 3,600 | 2,400 |
| Transit time $T$ (days) | 2 | 5 |
| Cargo value $V$ ($) | 400,000 | 400,000 |
| Carrying rate $i$ | 20% | 20% |
| Expected stockout cost ($) | 100 | 600 |

**Calculation**

Road: $C_{inventory} = 400000 \times 0.20 \times \frac{2}{365} \approx 438$, so $C_{total} \approx 3600 + 438 + 100 = 4138$.

Rail: $C_{inventory} = 400000 \times 0.20 \times \frac{5}{365} \approx 1096$, so $C_{total} \approx 2400 + 1096 + 600 = 4096$.

**Output**

| Mode | Freight | Inventory | Stockout | Total |
| --- | --- | --- | --- | --- |
| Road | 3,600 | 438 | 100 | 4,138 |
| Rail | 2,400 | 1,096 | 600 | 4,096 |

**Conclusion**

Rail is marginally cheaper under these assumed inputs, yet the difference is small enough that a modest change in reliability or stockout cost reverses the result. The cheaper-freight option is not automatically the cheaper total option, and a resilience-oriented firm might still choose road or split volume across both modes. The numbers are hypothetical and illustrate method, not real rates.

### Calculation Sketch in Code

```python
def total_cost(freight, value, carry_rate, transit_days, stockout_cost):
    inventory = value * carry_rate * transit_days / 365
    return freight + inventory + stockout_cost

options = {
    "road": dict(freight=3600, transit_days=2, stockout_cost=100),
    "rail": dict(freight=2400, transit_days=5, stockout_cost=600),
}

for mode, p in options.items():
    cost = total_cost(value=400_000, carry_rate=0.20, **p)
    print(f"{mode}: {cost:,.0f}")
```

**Output**

```text
road: 4,138
rail: 4,096
```

### Stakeholders Across the Scope

| Stakeholder | Role | Primary Concern |
| --- | --- | --- |
| Suppliers | Provide materials and components | Payment terms, order stability |
| Manufacturers | Convert inputs to products | Throughput, quality, input availability |
| Carriers and 3PLs | Provide transport and logistics services | Asset utilization, margins |
| Distributors and retailers | Hold stock and serve end customers | Availability, shelf turnover |
| Customers | Consume products | Price, delivery time, reliability |
| Regulators and ports | Control infrastructure and compliance | Safety, customs, emissions |

### Process Flow Across Scope

```mermaid
flowchart LR
    S[Suppliers] -->|Inbound logistics| M[Manufacturing]
    M -->|Outbound logistics| D[Distribution Centers]
    D -->|Last-mile transport| C[Customers]
    C -.->|Reverse logistics| D
    D -.->|Returns / recycling| M
    I[(Information Flow)] --- S
    I --- M
    I --- D
    I --- C
    F[(Financial Flow)] --- C
    F --- D
    F --- M
    F --- S
```

### Common Scope Boundaries and Misconceptions

- **"Logistics and SCM are the same."** Logistics focuses on flow efficiency inside and between firms; SCM adds supplier strategy, collaboration, and network design.
- **"Transport cost is logistics cost."** Transport is often the largest logistics cost component, but inventory carrying, warehousing, and administration frequently account for a substantial remainder. Proportions vary by industry and region.
- **"Faster is always better."** Speed has diminishing returns and rising marginal cost; matching speed to product value and demand variability is the actual objective.
- **"Resilience means holding more inventory."** Inventory is one lever. Flexibility (multi-sourcing, modal options, postponement) and visibility are others.

### Measuring Performance by Scope

| Scope | Example Metrics |
| --- | --- |
| Transport | Cost per ton-km, on-time delivery rate, load factor, damage rate |
| Logistics | Order fill rate, perfect order rate, inventory turns, warehouse cost per unit |
| SCM | Cash-to-cash cycle time, total supply chain cost as % of revenue, supplier concentration index, time-to-recover from disruption |

Metric definitions differ across organizations, so comparisons should confirm that the same definition and boundary are used.

### Conclusion

Supply chain management defines the widest scope: the strategic design and coordination of material, information, and financial flows across a multi-party network. Logistics operationalizes those flows through storage, inventory, and movement. Transport executes the physical movement at the base of the structure. Because cost, speed, and resilience trade off differently at each level, sound decisions require evaluating total system impact rather than optimizing any single function in isolation.

**Related Topics**

- Total cost of ownership and total landed cost modeling
- Inventory theory: safety stock, reorder points, and the bullwhip effect
- Supply chain network design and facility location
- Intermodal transport and container logistics
- Supply chain risk management and resilience metrics
- Lean versus agile versus resilient supply chain strategies
- 3PL and 4PL outsourcing models
- Reverse logistics and circular supply chains