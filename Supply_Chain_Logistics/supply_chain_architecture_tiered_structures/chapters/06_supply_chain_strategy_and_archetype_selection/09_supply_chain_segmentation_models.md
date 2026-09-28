## Supply Chain Segmentation Models


### Overview

Supply Chain Segmentation is the practice of designing and operating **multiple, differentiated supply chain configurations** within a single organization, rather than running one uniform "one-size-fits-all" chain across all products, customers, and channels. Each segment is optimized against a distinct combination of demand characteristics, product attributes, and service requirements, and is often mapped to a specific supply chain archetype (Lean/Efficient, Agile, Responsive, Continuous Flow, Custom-Configured, Risk-Hedging, or Flexible).

The discipline rests on the premise that a single network design cannot simultaneously be cost-optimal for a predictable, high-volume commodity product **and** responsive enough for a volatile, high-margin innovative product. Segmentation resolves this tension by clustering products, customers, or channels into groups that share similar service-cost tradeoffs, then designing a tailored operating model for each group.

### Key Points

- Segmentation models sit **upstream of archetype selection** — the segmentation defines *what groups exist*; archetype selection defines *how each group is served*.
- The most influential and widely taught framework is Fisher's **Functional vs. Innovative Products** model, which pairs product demand characteristics with chain type (efficient vs. responsive).
- Segmentation can be applied across multiple axes simultaneously: **by product**, **by customer/channel (Cost to Serve)**, **by demand pattern (volume/variability)**, and **by supply risk**.
- A mature supply chain organization typically runs **3 to 6 concurrent segments**, each with distinct planning parameters, inventory policy, and fulfillment network design.

### Major Segmentation Frameworks

#### 1. Fisher's Functional vs. Innovative Model

Marshall Fisher's foundational framework (Harvard Business Review, "What Is the Right Supply Chain for Your Product?") segments products along two dimensions: **demand predictability** and **product life cycle**, resulting in two archetypal product classes.

| Attribute | Functional Products | Innovative Products |
| --- | --- | --- |
| Demand predictability | High, stable | Low, volatile |
| Product life cycle | Long (years) | Short (months) |
| Contribution margin | Low (5–20%) | High (20–60%) |
| Forecast error | 10% | 40–100% |
| Stockout rate | 1–2% | 10–40% |
| Ideal chain type | **Efficient** (cost-minimizing) | **Responsive** (market-mediation-focused) |

The core insight: matching an innovative product to an efficient chain (or vice versa) creates structural mismatch — efficient chains under-stock volatile demand causing lost sales, while responsive chains over-invest in flexibility for stable products, destroying margin unnecessarily.

#### 2. Cost to Serve / Customer Value Segmentation

Segments customers by the true economic cost of fulfillment relative to their value (revenue, margin, strategic importance), typically built on Activity-Based Costing. This produces a 2x2/3x3 matrix (Star/Core, Manage Cost, Efficient Serve, Liability) that determines differentiated service tiers — delivery frequency, order minimums, dedicated inventory, and account support levels. [This is documented in detail as its own syllabus item.]

#### 3. Volume-Variability Segmentation (Demand-Based)

Segments SKUs by **volume** (high/low) and **variability/predictability** (stable/volatile), often visualized as a 2x2 matrix that maps directly onto planning methodology choice:

|  | Low Variability | High Variability |
| --- | --- | --- |
| **High Volume** | Continuous Replenishment / VMI, statistical forecasting | Postponement, safety stock buffering |
| **Low Volume** | Periodic review, min-max policies | Make-to-order, Agile/pooled buffer strategies |

This segmentation directly informs **inventory policy selection** (e.g., reorder point vs. min-max vs. Kanban vs. MRP) and is closely related to **ABC/XYZ analysis**, where ABC classifies by value/volume contribution and XYZ classifies by demand variability, producing a combined 9-cell matrix (AX, AY, AZ...BZ, CZ) used for differentiated forecasting and safety stock policy.

#### 4. Supply Risk Segmentation (Kraljic Matrix)

Originally a procurement framework (Peter Kraljic, 1983), segments **purchased items/materials** by two axes: **Profit Impact** and **Supply Risk**, producing four purchasing/sourcing strategy quadrants:

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 440" font-family="Arial, sans-serif">
<text x="300" y="25" text-anchor="middle" font-size="16" font-weight="bold">Kraljic Supply Risk Segmentation Matrix (svg_diagram)</text>
<line x1="90" y1="380" x2="90" y2="60" stroke="#333" stroke-width="2" />
<line x1="90" y1="380" x2="550" y2="380" stroke="#333" stroke-width="2" />
<text x="60" y="220" text-anchor="middle" font-size="13" transform="rotate(-90 60,220)">Supply Risk</text>
<text x="320" y="415" text-anchor="middle" font-size="13">Profit Impact</text>
<line x1="320" y1="60" x2="320" y2="380" stroke="#ccc" stroke-dasharray="4" />
<line x1="90" y1="220" x2="550" y2="220" stroke="#ccc" stroke-dasharray="4" />
<rect x="90" y="220" width="230" height="160" fill="#e8f5e9" />
<text x="205" y="295" text-anchor="middle" font-size="12" font-weight="bold">Non-Critical</text>
<text x="205" y="312" text-anchor="middle" font-size="10">Low Risk / Low Impact</text>
<text x="205" y="328" text-anchor="middle" font-size="10">Automate, e-procurement</text>
<rect x="320" y="220" width="230" height="160" fill="#c8e6c9" />
<text x="435" y="295" text-anchor="middle" font-size="12" font-weight="bold">Leverage</text>
<text x="435" y="312" text-anchor="middle" font-size="10">Low Risk / High Impact</text>
<text x="435" y="328" text-anchor="middle" font-size="10">Competitive bidding</text>
<rect x="90" y="60" width="230" height="160" fill="#ffcdd2" />
<text x="205" y="135" text-anchor="middle" font-size="12" font-weight="bold">Bottleneck</text>
<text x="205" y="152" text-anchor="middle" font-size="10">High Risk / Low Impact</text>
<text x="205" y="168" text-anchor="middle" font-size="10">Secure supply, buffer stock</text>
<rect x="320" y="60" width="230" height="160" fill="#fff9c4" />
<text x="435" y="135" text-anchor="middle" font-size="12" font-weight="bold">Strategic</text>
<text x="435" y="152" text-anchor="middle" font-size="10">High Risk / High Impact</text>
<text x="435" y="168" text-anchor="middle" font-size="10">Partnership, dual-sourcing</text>
</svg>

This model complements demand-side segmentation by addressing the **supply side** — informing sourcing strategy, supplier relationship depth, and risk mitigation (dual sourcing, strategic inventory buffers) independent of customer-facing service design.

#### 5. Lee's Demand-Supply Uncertainty Framework

Hau Lee (2002) extends Fisher's model into a **2x2 matrix combining demand uncertainty and supply uncertainty**, producing four archetype recommendations:

|  | Stable Supply Process | Evolving Supply Process |
| --- | --- | --- |
| **Low Demand Uncertainty (Functional)** | **Efficient Supply Chain** | **Risk-Hedging Supply Chain** |
| **High Demand Uncertainty (Innovative)** | **Responsive Supply Chain** | **Agile Supply Chain** |

This is widely regarded as the direct bridge between segmentation and archetype selection: it explicitly names the target archetype for each segment rather than only describing product characteristics.

### Segmentation Design Process

1. **Choose segmentation axes** — product-based (Fisher), customer-based (CTS), demand-based (volume-variability/XYZ), supply-based (Kraljic), or a combined multi-axis model.
2. **Gather and classify data** — historical demand variability (coefficient of variation), margin data, transactional cost data, supplier lead time and risk data.
3. **Define segment boundaries** — statistical thresholds (e.g., CV > 0.5 = volatile) or business judgment bands.
4. **Assign each product/customer/SKU to a segment.**
5. **Map each segment to an archetype and operating policy** — inventory strategy, planning cadence (S&OP vs. MRP vs. Kanban), network design (centralized vs. postponed/decentralized), and transportation mode.
6. **Establish governance** — segments must be re-evaluated periodically (quarterly/annually), as product lifecycle stage and demand volatility shift over time (e.g., an innovative product matures into a functional one).

```mermaid
flowchart TD
    A[Products / Customers / Materials] --> B{Segmentation Axis}
    B -->|Demand Predictability| C[Fisher: Functional vs Innovative]
    B -->|Cost to Serve| D[CTS: Value vs Cost Matrix]
    B -->|Volume and Variability| E[ABC/XYZ Matrix]
    B -->|Supply Risk| F[Kraljic Matrix]
    C --> G[Lee Framework: Demand x Supply Uncertainty]
    F --> G
    G --> H[Efficient Chain]
    G --> I[Responsive Chain]
    G --> J[Risk-Hedging Chain]
    G --> K[Agile Chain]
    H --> L[Differentiated Operating Policy per Segment]
    I --> L
    J --> L
    K --> L
```

### Worked Example: Multi-Axis Segmentation

A consumer electronics distributor segments its portfolio:

| Product | Demand CV | Margin | Supply Risk | Fisher Class | Lee Archetype |
| --- | --- | --- | --- | --- | --- |
| USB Cable | 0.15 | 12% | Low | Functional | Efficient |
| Flagship Phone Launch | 0.85 | 35% | Low | Innovative | Responsive |
| Custom Rare-Earth Component | 0.20 | 18% | High | Functional | Risk-Hedging |
| Prototype Wearable | 0.90 | 45% | High | Innovative | Agile |

**Resulting design:** USB cables run on a centralized, high-efficiency network with statistical forecasting and low safety stock. The flagship phone launch uses postponement and expedited transport with elevated safety stock. The rare-earth component requires dual sourcing and strategic buffer inventory despite stable demand. The prototype wearable requires make-to-order/pooled-capacity flexibility with premium logistics.

### Common Pitfalls

- **Applying a single archetype organization-wide** — the most frequently cited strategic error; it forces a tradeoff between cost and responsiveness that segmentation is designed to avoid.
- **Segmenting only by volume** — ignoring variability leads to under-buffering volatile-but-moderate-volume items.
- **Static segment assignment** — failing to re-segment as products move through their lifecycle (innovative → functional) causes chronic over-investment in flexibility for maturing products.
- **Organizational misalignment** — segmentation is a network design decision, but without corresponding changes to planning processes, incentives, and S&OP cadence, the underlying operating model will not actually change. [Inference — this is a commonly cited implementation risk in segmentation literature, though its severity is context- and organization-dependent.]

**Related Topics**

- Customer and Cost to Serve Segmentation
- Fisher's Functional vs. Innovative Products Framework
- Lee's Uncertainty Framework and Archetype Mapping
- ABC/XYZ Inventory Classification
- Kraljic Portfolio Purchasing Model
- Postponement Strategy in Segmented Networks
- Sales and Operations Planning (S&OP) by Segment