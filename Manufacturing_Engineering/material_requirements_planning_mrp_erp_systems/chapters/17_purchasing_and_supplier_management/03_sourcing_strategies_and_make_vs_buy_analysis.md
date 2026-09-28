## Sourcing Strategies and Make vs Buy Analysis


### Definition and Purpose

Sourcing Strategy encompasses the set of decisions governing *how* and *from whom* an organization acquires the goods and services it needs, spanning the choice between internal production and external procurement (Make vs. Buy), the number and structure of supplier relationships (single, multiple, or dual sourcing), and the geographic/organizational scope of the supply base (local, global, or hybrid). These decisions are foundational inputs to MRP, since the **procurement type** flag on the material master determines whether MRP generates planned production orders or planned purchase requisitions for a given item.

### Make vs. Buy Analysis

**Definition:** Make vs. Buy (also called the "sourcing decision" or "insourcing/outsourcing analysis") is the structured evaluation of whether a component, subassembly, or service should be produced internally using company resources or procured externally from a supplier.

**Quantitative Framework: Cost-Based Analysis**

The baseline quantitative comparison contrasts the **relevant costs** of each option — costs that actually change based on the decision, excluding sunk costs and unavoidable fixed costs.

$$Total\ Make\ Cost = Direct\ Materials + Direct\ Labor + Variable\ Overhead + Incremental\ Fixed\ Overhead$$



$$Total\ Buy\ Cost = Purchase\ Price \times Quantity + Incremental\ Ordering/Handling\ Costs$$

The **breakeven volume** — the quantity at which Make and Buy costs are equal — is often calculated when Make involves higher fixed costs (tooling, equipment) but lower variable cost per unit than Buy:

$$Q_{breakeven} = \frac{Fixed\ Cost_{make}}{Buy\ Price - Variable\ Cost_{make}}$$

**Example**

A component can be manufactured in-house requiring a $50,000 dedicated fixture (fixed cost) plus $8/unit variable cost, or purchased externally at $12/unit with no fixed investment.

$$Q_{breakeven} = \frac{50,000}{12 - 8} = 12,500\ units$$

Below 12,500 units annually, Buy is more economical; above that volume, Make becomes the lower-cost option. [Inference] This breakeven framework assumes stable per-unit variable costs and full utilization of the fixed investment; real capacity constraints or shared tooling across multiple products can shift the practical threshold.

### Qualitative Factors in Make vs. Buy

Cost is necessary but insufficient for a robust sourcing decision. A comprehensive analysis weighs:

| Factor | Favors Make | Favors Buy |
| --- | --- | --- |
| Core Competency | Component is central to competitive differentiation | Component is a commodity or non-core capability |
| Intellectual Property | Proprietary design/process requires internal control | No significant IP protection concern |
| Capacity Utilization | Existing idle capacity can absorb the work | Internal capacity constrained; buying avoids capital investment |
| Quality Control | Tighter control needed (e.g., safety-critical parts) | Supplier has superior specialized capability/quality systems |
| Volume/Demand Stability | High, stable, predictable volume | Low, volatile, or seasonal demand |
| Lead Time Sensitivity | Internal control shortens response time | Supplier lead time is acceptable and reliable |
| Capital Availability | Sufficient capital for tooling/equipment investment | Capital is constrained or better deployed elsewhere |
| Supplier Market Maturity | Few/unreliable qualified suppliers exist | Mature, competitive supplier market exists |

**Key Points**

- A common strategic heuristic is to **Make** items that are strategically differentiating or high-risk-to-outsource, and **Buy** items that are standardized, commoditized, or where supplier expertise exceeds internal capability — this maps closely to the logic of the **Kraljic Matrix** (see below).

### The Kraljic Portfolio Matrix

Developed to classify purchased items by two dimensions — **Profit/Supply Impact** and **Supply Risk/Complexity** — the Kraljic Matrix informs differentiated sourcing strategy per item category rather than a one-size-fits-all approach.

```mermaid
flowchart TD
    subgraph Matrix["Kraljic Portfolio Matrix"]
        direction TB
        A["Leverage Items
High Profit Impact, Low Supply Risk
Strategy: Competitive Bidding, Multiple Sourcing"]
        B["Strategic Items
High Profit Impact, High Supply Risk
Strategy: Partnership, Dual/Single Sourcing with Contracts"]
        C["Non-Critical Items
Low Profit Impact, Low Supply Risk
Strategy: Efficient Processing, Catalog/Blanket POs"]
        D["Bottleneck Items
Low Profit Impact, High Supply Risk
Strategy: Ensure Supply Continuity, Safety Stock, Dual Sourcing"]
    end
```

### Sourcing Structure Strategies

**Single Sourcing:** One supplier for a given item, by deliberate choice (not lack of alternatives).

- *Advantages:* Volume leverage/pricing, simplified relationship management, easier quality consistency, potential for deeper collaborative partnership.
- *Risks:* Supply disruption vulnerability (single point of failure), reduced negotiating leverage over time, potential complacency in supplier performance.

**Multiple Sourcing:** Two or more qualified suppliers for the same item, often allocated via a **Quota Arrangement** (percentage split).

- *Advantages:* Supply risk mitigation, competitive pricing pressure maintained, flexibility to shift volume.
- *Risks:* Diluted volume leverage, increased qualification/management overhead, potential quality/specification inconsistency across suppliers.

**Dual Sourcing:** A specific case of multiple sourcing using exactly two suppliers, commonly applied deliberately to strategic or bottleneck items (per Kraljic classification) to balance risk mitigation against the overhead of managing many suppliers.

**Sole Sourcing:** Only one supplier exists or is qualified/certified for the item (a market condition, not a strategic choice) — e.g., patented components, regulatory-approved sources in pharmaceuticals/aerospace. Carries the highest inherent supply risk and typically triggers proactive risk mitigation (extended safety stock, long-term contracts, qualification of alternates where feasible).

### Global vs. Local Sourcing

| Dimension | Global Sourcing | Local/Domestic Sourcing |
| --- | --- | --- |
| Unit Cost | Often lower (labor arbitrage, scale) | Often higher |
| Lead Time | Longer, more variable (ocean freight, customs) | Shorter, more predictable |
| Total Landed Cost | Must include freight, duties, currency risk, inventory carrying cost for longer pipelines | Generally lower hidden costs |
| Supply Chain Risk | Higher (geopolitical, currency, longer disruption recovery) | Lower |
| Responsiveness | Poor for JIT/rapid-changeover needs | Strong fit for JIT/JIS models |
| Quality/IP Control | Potentially harder to audit/enforce | Easier oversight |

**Total Cost of Ownership (TCO)** analysis is the standard framework for global sourcing decisions, since nominal unit price alone systematically understates true landed cost:

$$TCO = Purchase\ Price + Freight/Logistics + Duties/Tariffs + Inventory\ Carrying\ Cost + Quality/Risk\ Cost + Administrative\ Overhead$$

### Sourcing Decision Workflow

```mermaid
flowchart TD
    A[Identify Component/Service Need] --> B{Core Competency or Strategic Differentiator?}
    B -->|Yes| C[Lean Toward Make]
    B -->|No| D[Lean Toward Buy]
    C --> E[Calculate Make Cost: Fixed + Variable]
    D --> F[Calculate Buy Cost: Price x Volume + Landed Costs]
    E --> G[Compare at Breakeven Volume]
    F --> G
    G --> H{Qualitative Factors Favor Make?}
    H -->|Capacity, IP, Quality Control| I[Decision: Make]
    H -->|Supplier Expertise, Capital Constraint, Low Volume| J[Decision: Buy]
    I --> K[Set Material Master Procurement Type: In-House]
    J --> L[Set Material Master Procurement Type: External]
    L --> M{Kraljic Classification}
    M -->|Strategic/Bottleneck| N[Single/Dual Source, Long-Term Contract]
    M -->|Leverage/Non-Critical| O[Multiple Source, Competitive Bidding]
```

### Sourcing Strategy Decision Space (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" font-family="Arial, sans-serif">
<text x="400" y="25" text-anchor="middle" font-size="16" font-weight="bold">Make vs. Buy Cost Crossover Analysis (svg_diagram)</text>
<line x1="80" y1="320" x2="750" y2="320" stroke="#333" stroke-width="1.5" />
<line x1="80" y1="320" x2="80" y2="50" stroke="#333" stroke-width="1.5" />
<text x="415" y="360" text-anchor="middle" font-size="11">Production Volume (units)</text>
<text x="30" y="185" text-anchor="middle" font-size="11" transform="rotate(-90 30 185)">Total Cost (\$)</text>
<line x1="80" y1="290" x2="750" y2="130" stroke="#dc2626" stroke-width="2.5" />
<text x="700" y="120" font-size="11" fill="#dc2626" font-weight="bold">Buy (variable, no fixed cost)</text>
<line x1="80" y1="280" x2="750" y2="90" stroke="#2563eb" stroke-width="2.5" />
<text x="620" y="80" font-size="11" fill="#2563eb" font-weight="bold">Make (fixed + variable)</text>
<circle cx="415" cy="185" r="6" fill="#166534" />
<text x="415" y="170" text-anchor="middle" font-size="10" font-weight="bold" fill="#166534">Breakeven Point</text>
<line x1="415" y1="185" x2="415" y2="320" stroke="#166534" stroke-dasharray="4,3" />
<text x="415" y="335" text-anchor="middle" font-size="10" fill="#166534">Q = 12,500 units</text>

<text x="150" y="300" font-size="10">Below breakeven:</text>

<text x="150" y="313" font-size="10" font-weight="bold">Buy is cheaper</text>

<text x="600" y="160" font-size="10">Above breakeven:</text>

<text x="600" y="173" font-size="10" font-weight="bold">Make is cheaper</text>

</svg>

### Integration with MRP and Material Master

1. **Procurement Type Flag:** The material master's procurement type (In-House Production "E", External Procurement "F", or Both "X") directly determines whether MRP generates a **Planned Order for production** (routed to Shop Floor Control) or a **Planned Order for purchasing** (routed to Purchase Requisition creation) for that item.
2. **Special Procurement Keys:** Many ERP systems support special procurement indicators layered on top of the base procurement type — e.g., subcontracting (buy the process, supply the input material), consignment, or stock transfer from another plant — each altering how MRP nets requirements and which downstream document type it generates.
3. **Dynamic Re-evaluation:** Make vs. Buy is not a one-time decision; capacity shifts, supplier market changes, or cost structure changes should trigger periodic reassessment, with the procurement type updated in the material master to redirect MRP behavior accordingly.
4. **Sourcing Structure and Quota Arrangements:** For multi-sourced items, MRP's automatic source determination logic (via quota arrangements) allocates planned purchase requisitions across approved vendors according to the negotiated percentage split, without requiring manual buyer intervention for routine volume.

### Common Implementation Pitfalls

- **Cost-Only Analysis:** Relying solely on direct unit cost comparison while ignoring capacity utilization, quality risk, or strategic differentiation value can lead to outsourcing core capabilities that erode long-term competitive position.
- **Ignoring Total Landed Cost:** Comparing a low external unit price against internal cost without adding freight, duties, and inventory carrying cost for longer supply pipelines systematically favors "Buy" (especially global) decisions that are not actually cheaper on a TCO basis.
- **Static Sourcing Decisions:** Failing to periodically revisit Make vs. Buy as volumes, supplier markets, or internal capacity utilization change results in decisions that no longer reflect current economics.
- **Uniform Sourcing Strategy:** Applying the same sourcing approach (e.g., always multi-source, always competitive-bid) across all items regardless of Kraljic classification wastes negotiation effort on low-risk commodity items while under-protecting genuinely strategic/bottleneck items.

**Related Topics**

- Kraljic Portfolio Purchasing Model
- Total Cost of Ownership (TCO) Analysis
- Special Procurement Keys and Subcontracting in MRP
- Supplier Qualification and Risk Assessment
- Purchasing Process Overview (Procure-to-Pay Cycle)
- Capacity Requirements Planning (CRP)
- Vendor-Managed Inventory (VMI) and Consignment Stock