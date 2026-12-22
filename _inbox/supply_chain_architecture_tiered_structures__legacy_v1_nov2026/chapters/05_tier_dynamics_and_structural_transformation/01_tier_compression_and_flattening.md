## Tier Compression and Flattening


### Introduction and Scope

A **tiered supply structure** organizes suppliers by their transactional distance from a focal firm (typically an OEM, brand owner, or retailer). Tier-1 suppliers sell directly to the focal firm, Tier-2 suppliers sell to Tier-1, and so on down to raw material extraction. The structure is often drawn as a pyramid because the number of firms tends to widen with depth.

**Tier compression** reduces the number of sequential intermediaries between the focal firm and the source of a good or service. **Flattening** is the broader process of reducing hierarchical depth, including the layers of authority, information, and contractual control. It often replaces layered relay with direct relationships, shared data, or platform-mediated coordination.

This topic covers definitions, mechanisms, quantitative models, implementation methods, governance design, and failure modes. All dollar figures are stylized for illustration. Actual outcomes vary with industry, contract terms, and market conditions.

### Core Definitions and Terminology

| Term | Definition | Changes Tier Depth? | Changes Span (Direct Relationships)? |
| --- | --- | --- | --- |
| Tier compression | Removing, merging, or bypassing intermediary layers so fewer sequential hand-offs separate buyer and source | Yes (decreases) | Often increases |
| Flattening | Reducing hierarchy in structure, information, or control; may keep physical tiers but give the focal firm direct commercial or data access | Sometimes | Often increases |
| Disintermediation | Eliminating an intermediary such as a distributor, trading agent, or broker | Yes | Increases |
| Directed buy (nominated sub-tier sourcing) | Focal firm negotiates price, terms, or supplier selection for a lower-tier part while a higher-tier supplier handles purchasing or assembly | Commercial layer only | Increases |
| Backward vertical integration | Focal firm or Tier-1 acquires or builds the upstream capability | Yes | Varies |
| Tier consolidation | Fewer, larger suppliers replace many parallel suppliers at a tier (supplier base rationalization, supplier M&A) | Sometimes | Decreases |
| Re-intermediation | New intermediaries appear, such as platforms, aggregators, or compliance brokers; the opposite pressure | Can increase | Can decrease |
| Tier deepening | Outsourcing adds layers; the inverse of compression | Increases | Usually decreases |
| Tier-N visibility | Ability to see suppliers beyond Tier-1; an informational capability that does not itself change depth | No | No |

**Key Points**

- Tier depth (how many hops) and span (how many direct relationships the focal firm manages) are different quantities. Compression often trades lower depth for higher span.
- Shifting more work to a Tier-1 module integrator reduces the focal firm's span but does not reduce depth and can reduce visibility.
- "Tier" can be defined by transaction proximity or by value-add layer. Informally, the automotive industry uses terms such as "Tier 0.5" for suppliers that operate very close to the OEM. Any analysis should state which definition it uses.

### Why Tiers Form and Why They Compress

#### Why Tiers Exist

Tiers exist because intermediaries perform functions that are costly for the focal firm to perform itself:

- **Specialization and scale:** component and process expertise concentrated in specialist firms.
- **Aggregation:** consolidating small orders, volumes, and shipments.
- **Integration:** assembling parts into modules or systems.
- **Risk absorption:** holding inventory, absorbing demand variability, and carrying credit risk.
- **Financing:** extending payment terms or financing lower-tier producers.
- **Local presence:** customs, language, regulatory handling, and quality inspection.
- **Search and matching:** finding, qualifying, and monitoring suppliers.

In transaction cost economics terms, a tier persists while its cost (margin plus delay) is lower than the cost of the focal firm performing the function (new transaction, coordination, and capability costs). Compression becomes attractive when that inequality reverses.

#### Drivers of Compression

- **Margin stacking:** each tier adds a markup, so cost compounds along the chain.
- **Lead-time accumulation:** sequential order processing, production, and shipping add up.
- **Bullwhip amplification:** the bullwhip effect is the amplification of demand variability as orders propagate upstream. It grows with each stage that forecasts and orders independently.
- **Disruption exposure and opacity:** shortages exposed how little focal firms knew about deep-tier concentration, such as automakers' dependence on a handful of semiconductor foundries.
- **Regulatory traceability:** due diligence and origin-tracing rules require knowledge of deep-tier sources.
- **Digital enablement:** APIs, EDI, supplier portals, and marketplaces lower the cost of direct transactions.
- **Strategic control:** securing capacity and technology for critical inputs.
- **Design simplification:** fewer parts mean fewer suppliers and fewer tiers.

### Taxonomy of Flattening: Three Dimensions

The following taxonomy is a synthesized analytical framework, not a universal industry standard. It separates three ways a structure can flatten, which often occur independently.

| Dimension | What Flattens | Typical Mechanisms | Example |
| --- | --- | --- | --- |
| Physical / transactional | Number of sequential hand-offs of goods and invoices | Direct sourcing, vertical integration, consolidation, design simplification | Buying components directly from the manufacturer instead of through a distributor |
| Informational | Layers through which demand, inventory, and risk data pass | Shared forecasts, control towers, multi-tier mapping, data spaces | Tier-1 shares Tier-3 inventory and capacity with the OEM |
| Contractual / governance | Layers through which price, terms, and quality are negotiated and enforced | Directed buy, tripartite agreements, flow-down clauses, direct audit rights | OEM negotiates a lower-tier component price while Tier-1 buys and assembles |

A structure can be **informationally flat but physically deep**. This is often the most pragmatic first step because it delivers visibility and bullwhip reduction without restructuring physical flows.

### Structural Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="900" height="440" role="img" aria-label="Tier compression before and after (svg_diagram)" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Tier Compression: Before and After (svg_diagram)</title>
<rect width="900" height="440" fill="#ffffff" />
<text x="450" y="18" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Tier Compression: Before vs After (svg_diagram)</text>
<line x1="450" y1="30" x2="450" y2="400" stroke="#bbbbbb" stroke-dasharray="4 4" />
<text x="225" y="40" text-anchor="middle" font-weight="bold" fill="#111111">Before: Deep Pyramid, Depth 4</text>
<line x1="225" y1="89" x2="90" y2="125" stroke="#555555" />
<line x1="225" y1="89" x2="225" y2="125" stroke="#555555" />
<line x1="225" y1="89" x2="360" y2="125" stroke="#555555" />
<line x1="90" y1="155" x2="70" y2="195" stroke="#555555" />
<line x1="90" y1="155" x2="170" y2="195" stroke="#555555" />
<line x1="225" y1="155" x2="270" y2="195" stroke="#555555" />
<line x1="360" y1="155" x2="370" y2="195" stroke="#555555" />
<line x1="70" y1="225" x2="70" y2="265" stroke="#555555" />
<line x1="170" y1="225" x2="170" y2="265" stroke="#555555" />
<line x1="270" y1="225" x2="270" y2="265" stroke="#555555" />
<line x1="370" y1="225" x2="370" y2="265" stroke="#555555" />
<line x1="70" y1="295" x2="90" y2="335" stroke="#555555" />
<line x1="170" y1="295" x2="90" y2="335" stroke="#555555" />
<line x1="270" y1="295" x2="225" y2="335" stroke="#555555" />
<line x1="370" y1="295" x2="360" y2="335" stroke="#555555" />
<rect x="165" y="55" width="120" height="34" rx="4" fill="#1f4e79" />
<text x="225" y="76" text-anchor="middle" fill="#ffffff">Focal Firm (OEM)</text>
<rect x="40" y="125" width="100" height="30" rx="4" fill="#2e75b6" />
<text x="90" y="145" text-anchor="middle" fill="#ffffff">Tier-1 A</text>
<rect x="175" y="125" width="100" height="30" rx="4" fill="#2e75b6" />
<text x="225" y="145" text-anchor="middle" fill="#ffffff">Tier-1 B</text>
<rect x="310" y="125" width="100" height="30" rx="4" fill="#2e75b6" />
<text x="360" y="145" text-anchor="middle" fill="#ffffff">Tier-1 C</text>
<rect x="30" y="195" width="80" height="30" rx="4" fill="#9dc3e6" />
<text x="70" y="215" text-anchor="middle" fill="#111111">Tier-2 A</text>
<rect x="130" y="195" width="80" height="30" rx="4" fill="#9dc3e6" />
<text x="170" y="215" text-anchor="middle" fill="#111111">Tier-2 B</text>
<rect x="230" y="195" width="80" height="30" rx="4" fill="#9dc3e6" />
<text x="270" y="215" text-anchor="middle" fill="#111111">Tier-2 C</text>
<rect x="330" y="195" width="80" height="30" rx="4" fill="#9dc3e6" />
<text x="370" y="215" text-anchor="middle" fill="#111111">Tier-2 D</text>
<rect x="30" y="265" width="80" height="30" rx="4" fill="#c9dff2" />
<text x="70" y="285" text-anchor="middle" fill="#111111">Tier-3 A</text>
<rect x="130" y="265" width="80" height="30" rx="4" fill="#c9dff2" />
<text x="170" y="285" text-anchor="middle" fill="#111111">Tier-3 B</text>
<rect x="230" y="265" width="80" height="30" rx="4" fill="#c9dff2" />
<text x="270" y="285" text-anchor="middle" fill="#111111">Tier-3 C</text>
<rect x="330" y="265" width="80" height="30" rx="4" fill="#c9dff2" />
<text x="370" y="285" text-anchor="middle" fill="#111111">Tier-3 D</text>
<rect x="40" y="335" width="100" height="30" rx="4" fill="#e2eefa" stroke="#9dc3e6" />
<text x="90" y="355" text-anchor="middle" fill="#111111">Tier-4 A</text>
<rect x="175" y="335" width="100" height="30" rx="4" fill="#e2eefa" stroke="#9dc3e6" />
<text x="225" y="355" text-anchor="middle" fill="#111111">Tier-4 B</text>
<rect x="310" y="335" width="100" height="30" rx="4" fill="#e2eefa" stroke="#9dc3e6" />
<text x="360" y="355" text-anchor="middle" fill="#111111">Tier-4 C</text>
<text x="225" y="390" text-anchor="middle" fill="#333333">Margins and lead times accumulate across 4 hops</text>
<text x="675" y="40" text-anchor="middle" font-weight="bold" fill="#111111">After: Compressed, Depth 2 plus Direct Link</text>
<line x1="675" y1="89" x2="575" y2="125" stroke="#555555" />
<line x1="675" y1="89" x2="775" y2="125" stroke="#555555" />
<line x1="675" y1="89" x2="675" y2="195" stroke="#c0392b" stroke-width="2" stroke-dasharray="6 4" />
<line x1="575" y1="155" x2="560" y2="195" stroke="#555555" />
<line x1="775" y1="155" x2="790" y2="195" stroke="#555555" />
<line x1="560" y1="225" x2="560" y2="255" stroke="#c77c00" stroke-dasharray="2 3" />
<line x1="675" y1="225" x2="675" y2="255" stroke="#c77c00" stroke-dasharray="2 3" />
<line x1="790" y1="225" x2="790" y2="255" stroke="#c77c00" stroke-dasharray="2 3" />
<rect x="615" y="55" width="120" height="34" rx="4" fill="#1f4e79" />
<text x="675" y="76" text-anchor="middle" fill="#ffffff">Focal Firm (OEM)</text>
<rect x="520" y="125" width="110" height="30" rx="4" fill="#2e75b6" />
<text x="575" y="145" text-anchor="middle" fill="#ffffff">Tier-1 A</text>
<rect x="720" y="125" width="110" height="30" rx="4" fill="#2e75b6" />
<text x="775" y="145" text-anchor="middle" fill="#ffffff">Tier-1 B</text>
<rect x="510" y="195" width="100" height="30" rx="4" fill="#9dc3e6" />
<text x="560" y="215" text-anchor="middle" fill="#111111">Source A</text>
<rect x="625" y="195" width="100" height="30" rx="4" fill="#9dc3e6" />
<text x="675" y="215" text-anchor="middle" fill="#111111">Source B</text>
<rect x="740" y="195" width="100" height="30" rx="4" fill="#9dc3e6" />
<text x="790" y="215" text-anchor="middle" fill="#111111">Source C</text>
<rect x="510" y="255" width="330" height="34" rx="6" fill="#fff8e1" stroke="#c77c00" stroke-dasharray="5 3" />
<text x="675" y="276" text-anchor="middle" fill="#111111">Shared visibility layer (control tower)</text>
<text x="675" y="325" text-anchor="middle" fill="#333333">Depth 4 to 2: fewer hand-offs and markups</text>
<text x="675" y="343" text-anchor="middle" fill="#333333">Direct link: Source B contracted by the OEM</text>
<text x="675" y="361" text-anchor="middle" fill="#333333">Trade-off: higher direct governance load</text>
<text x="450" y="425" text-anchor="middle" font-size="11" fill="#333333">Solid: standard supply flow | Red dashed: direct or directed-buy link | Orange dotted: shared data layer</text>
</svg>

### Compression Levers and Patterns

```mermaid
flowchart TD
    A["Deep tiered chain<br/>OEM to T1 to T2 to T3 to T4"] --> B{"Compression lever"}
    B --> C["Disintermediation<br/>Direct sourcing"]
    B --> D["Directed buy<br/>Nominated sub-tier supplier"]
    B --> E["Backward vertical integration"]
    B --> F["Tier consolidation<br/>Supplier base rationalization"]
    B --> G["Design-driven compression<br/>Part-count reduction"]
    B --> H["Platform-mediated flattening<br/>Marketplaces and digital brokers"]
    B --> I["Informational flattening<br/>Control tower and multi-tier visibility"]
    B --> J["Geographic compression<br/>Nearshoring and supplier parks"]
    C --> K["Fewer hand-offs and markups"]
    D --> L["Commercial control without changing physical flow"]
    E --> M["Control of capacity and technology"]
    F --> N["Scale and lower coordination load"]
    G --> O["Entire tiers eliminated with components"]
    H --> P["Lower search and matching cost"]
    I --> Q["Lower bullwhip and faster risk detection"]
    J --> R["Shorter physical lead times"]
```

#### Disintermediation (Direct Sourcing / Tier Bypass)

- **Mechanism:** the buyer contracts directly with the producer and bypasses a distributor, agent, trading company, or wholesaler.
- **Fits when:** the intermediary's margin is large relative to its value-add and the buyer has enough volume and capability to transact directly.
- **Benefits:** margin removal, direct allocation priority in shortages (a commonly observed pattern that varies by manufacturer), and direct technical communication.
- **Risks:** minimum order quantities, loss of the distributor's buffer inventory and credit terms, and added procurement workload.

#### Directed Buy (Nominated Sub-Tier Sourcing)

- **Mechanism:** the focal firm negotiates price, capacity, or supplier selection for a lower-tier component. A Tier-1 supplier then purchases that component at the agreed terms for assembly into its product.
- **Fits when:** a single component dominates cost or risk, or the focal firm can leverage volume across many Tier-1 suppliers.
- **Benefits:** price harmonization across Tier-1 suppliers, secured capacity, and sub-tier visibility.
- **Risks:** ambiguous quality and warranty liability (who owns a defect in a nominated part), administrative handling fees, and Tier-1 disengagement from cost reduction.
- **Note:** the physical flow often stays deep. Only the commercial layer is flattened.

#### Backward Vertical Integration and Reintegration

- **Mechanism:** the focal firm or a Tier-1 supplier acquires, builds, or forms equity joint ventures for upstream capability.
- **Examples:** automakers have used equity joint ventures with battery cell makers and direct supply or offtake agreements with chip and materials producers. Aerospace OEMs have announced reacquisition of outsourced structures suppliers, such as Boeing's 2024 agreement concerning Spirit AeroSystems. Specific arrangements change over time, so verify current status before citing them.
- **Risks:** capital intensity, capability gaps, and loss of supplier flexibility.

#### Tier Consolidation and Supplier Base Rationalization

- **Mechanism:** parallel suppliers at one tier are merged, either by the buyer consolidating volume onto fewer suppliers or by supplier-side acquisition.
- **Effect:** reduces span at that tier and administrative burden, and can shorten effective depth where consolidated suppliers cover several former tiers.
- **Risks:** increased concentration. The Herfindahl–Hirschman Index defined below helps quantify it.

#### Design-Driven Compression

- **Mechanism:** fewer parts and more integration remove entire supply branches. Examples include design for manufacture and assembly, large single-piece castings that replace many stamped parts, and integrated system-on-chip designs.
- **Effect:** the tier disappears because its product no longer exists. The remaining suppliers must supply larger and more complex units, so capability concentration rises.

#### Platform-Mediated Flattening

- **Mechanism:** digital marketplaces and direct-to-factory platforms reduce search, qualification, and matching costs, allowing buyers to reach producers without layers of agents.
- **Risk:** re-intermediation, because the platform becomes a new intermediary with its own fees, rules, and dependency.

#### Informational Flattening

- **Mechanism:** a control tower, shared forecasts, collaborative planning, and multi-tier mapping give the focal firm direct visibility into deep tiers without altering contracts.
- **Effect:** reduces information delay and bullwhip amplification and speeds disruption detection.

#### Geographic Compression

- **Mechanism:** co-location, supplier parks, and nearshoring reduce physical distance and handling steps.
- **Effect:** shorter transit and buffer requirements, and sometimes fewer logistics intermediaries. [Inference] The effect on tier depth specifically is indirect and varies by setup.

### Quantitative Foundations

#### Graph Representation and Tier Metrics

Model the supply network as a directed graph $G = (V, E)$ where an edge $(u, v)$ means $u$ supplies $v$, and $f$ is the focal firm. The tier of node $v$ is the shortest-path hop distance to $f$:

$$t(v) = d(v, f)$$

Key metrics:

- **Depth:** $D = \max_{v} t(v)$
- **Average tier:** $\bar{t} = \frac{1}{|V \setminus \{f\}|} \sum_{v \neq f} t(v)$
- **Span:** $N_1 = |\{v : t(v) = 1\}|$, the number of direct suppliers
- **Depth compression ratio:** $CR = 1 - \frac{D_{after}}{D_{before}}$
- **Flattening index:** $FI = 1 - \frac{\bar{t}_{after}}{\bar{t}_{before}}$

Where a node reaches the focal firm through several paths, shortest-path tier is a convention. Longest-path or spend-weighted definitions can give different results.

#### Margin Stacking

If tier $i$ applies markup $m_i$ to the cumulative price it pays, the focal firm's price after $k$ marked-up tiers is:

$$P_k = c_0 \prod_{i=1}^{k} (1 + m_i)$$

With base cost $c_0 = \$100$ and a uniform 12% markup:

| Marked-up Tiers | Final Price |
| --- | --- |
| 4 | $157.35 |
| 3 | $140.49 |
| 2 | $125.44 |
| 1 | $112.00 |

This is a stylized model. Real margins compensate for genuine value-add (conversion, inventory, financing, risk), and markups usually apply to value added rather than the entire cumulative price. Compression only captures the portion of margin that is not paid for real work.

#### Lead Time, Pipeline Inventory, and Safety Stock

Total sequential lead time along a path is the sum of stage lead times:

$$L_{total} = \sum_{i} L_i$$

By Little's Law, average pipeline inventory equals throughput times flow time:

$$I = \lambda \cdot L$$

With demand $\lambda = 1{,}000$ units/day, cutting lead time from 56 to 35 days reduces pipeline inventory from 56,000 to 35,000 units (a 37.5% reduction). At $50 per unit and a 20% annual carrying cost, the saving is 21,000 × $50 = $1,050,000 of tied-up capital, or about $210,000 per year.

Single-stage safety stock under a normal-demand, fixed-lead-time assumption is:

$$SS = z \, \sigma_d \sqrt{L}$$

With $z = 1.65$ (about 95% cycle service) and $\sigma_d = 200$ units/day, $L = 56$ gives $SS \approx 2{,}469$ units and $L = 35$ gives $SS \approx 1{,}952$ units, a reduction of about 21%.

#### Bullwhip Amplification

For a stage using an order-up-to policy with a moving-average forecast over $p$ periods, lead time $L$, and i.i.d. demand, the order-variance amplification has this lower bound (Chen, Drezner, Ryan, and Simchi-Levi, 2000):

$$\frac{\mathrm{Var}(q)}{\mathrm{Var}(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

For $k$ stages where each stage only sees the next stage's orders (decentralized information), the bound compounds multiplicatively:

$$\prod_{i=1}^{k} \left(1 + \frac{2L_i}{p} + \frac{2L_i^2}{p^2}\right)$$

When every stage sees the end-customer demand (centralized information), the bound uses the summed lead time:

$$1 + \frac{2\sum_i L_i}{p} + \frac{2\left(\sum_i L_i\right)^2}{p^2}$$

With $p = 5$ and $L_i = 2$ for each stage:

| Configuration | Variance Amplification Bound |
| --- | --- |
| 4 stages, decentralized | ≈ 20.2 |
| 2 stages, decentralized | ≈ 4.5 |
| 4 stages, centralized demand information | ≈ 9.3 |
| 2 stages, centralized demand information | ≈ 3.9 |

These are theoretical bounds under simplifying assumptions (stationary i.i.d. demand, specific forecasting and ordering policy). Real-world amplification varies. The pattern still shows that both physical compression (fewer stages) and informational flattening (shared demand data) reduce amplification.

#### Series Disruption Exposure

If each of $k$ serial links fails independently with probability $p_i$ over a period, the probability that at least one fails is:

$$P_{disrupt} = 1 - \prod_{i=1}^{k} (1 - p_i)$$

With $p_i = 3\%$: four links give $1 - 0.97^4 \approx 11.5\%$ and two links give $1 - 0.97^2 \approx 5.9\%$.

This assumes independence. Compression can increase correlated risk if the remaining links become single-sourced or geographically concentrated. [Inference] In practice, much of the risk benefit of compression comes from improved visibility and faster response rather than from the link count alone.

#### Supplier Concentration

The Herfindahl–Hirschman Index over supplier spend shares $s_i$ (as fractions) is:

$$HHI = \sum_i s_i^2$$

Values near 1 indicate near-single-sourcing. Track HHI before and after compression to detect concentration created by consolidation.

#### Net Benefit Model

A compression decision can be framed as:

$$\Delta NB = \Delta M + \Delta I + \Delta B + \Delta R - \Delta T - \Delta A$$

| Term | Meaning |
| --- | --- |
| $\Delta M$ | Margin savings from removed markups |
| $\Delta I$ | Inventory carrying savings from shorter lead time |
| $\Delta B$ | Savings from reduced bullwhip (excess stock, expediting, stockouts) |
| $\Delta R$ | Risk-adjusted benefit (can be negative if concentration rises) |
| $\Delta T$ | Added transaction, coordination, and governance cost |
| $\Delta A$ | Lost aggregation benefits (volume discounts, consolidated freight, supplier credit) |

Compress when $\Delta NB > 0$ and risk constraints (such as maximum HHI and minimum qualified sources) are satisfied.

### Worked Example: Distributor Bypass

**Scenario:** an electronics OEM buys 2,000,000 units per year of a power-management component through a distributor. The manufacturer's price is $3.70 and the distributor adds a 13.5% margin, giving a delivered price of about $4.20.

| Item | Calculation | Result |
| --- | --- | --- |
| Per-unit price saving | $4.20 − $3.70 | $0.50 |
| Gross annual saving | 2,000,000 × $0.50 | $1,000,000 |
| Added procurement and logistics cost (assumed) | Fixed incremental | $450,000 |
| Extra inventory (2 weeks of cover) | 2,000,000 / 52 × 2 = 76,923 units × $3.70 | $284,615 |
| Carrying cost at 20% | $284,615 × 0.20 | $56,923 |
| Net annual benefit | $1,000,000 − $450,000 − $56,923 | **$493,077** |

**Break-even volume:** with fixed cost $F$, per-unit saving $\Delta p$, and per-unit carrying increment $h$:

$$V^* = \frac{F}{\Delta p - h}$$

Here $h = \frac{2}{52} \times \$3.70 \times 0.20 \approx \$0.0285$, so $V^* = \frac{450{,}000}{0.50 - 0.0285} \approx 954{,}000$ units per year. Below that volume the bypass loses money, assuming the other inputs hold.

**Non-financial checks before proceeding:**

- Does the distributor currently hold buffer stock that the OEM would have to replace?
- Does the manufacturer grant direct-account allocation priority? This varies by supplier.
- Are credit terms, returns, and engineering support still available?
- Does the contract manufacturer (EMS) that assembles the product need to be told to purchase from the new source?

### Worked Example: Measuring Tier Depth with Python

The following code computes tier metrics for a stylized network before and after compression. The "after" network represents consolidated suppliers (a stylized model, not a one-to-one mapping of real firms). Edge direction is supplier to buyer. Behavior may vary slightly across `networkx` versions.

```python
import networkx as nx

def tier_metrics(edges, focal="OEM"):
    G = nx.DiGraph(edges)  # edge direction: supplier -> buyer
    dist = nx.shortest_path_length(G, target=focal)  # hops from each supplier to focal
    tiers = {n: d for n, d in dist.items() if n != focal}
    return {
        "depth": max(tiers.values()),
        "avg_tier": round(sum(tiers.values()) / len(tiers), 2),
        "direct_suppliers": sum(1 for d in tiers.values() if d == 1),
        "nodes": len(tiers),
    }

before = [
    ("T1A", "OEM"), ("T1B", "OEM"), ("T1C", "OEM"),
    ("T2A", "T1A"), ("T2B", "T1A"), ("T2C", "T1B"), ("T2D", "T1C"),
    ("T3A", "T2A"), ("T3B", "T2B"), ("T3C", "T2C"), ("T3D", "T2D"),
    ("T4A", "T3A"), ("T4A", "T3B"), ("T4B", "T3C"), ("T4C", "T3D"),
]

after = [
    ("T1A", "OEM"), ("T1B", "OEM"),
    ("SB", "OEM"),                      # directed-buy / direct contract
    ("SA", "T1A"), ("SC", "T1B"),
]

mb, ma = tier_metrics(before), tier_metrics(after)
print("Before:", mb)
print("After: ", ma)
print("Depth compression ratio:", round(1 - ma["depth"] / mb["depth"], 2))
print("Flattening index:", round(1 - ma["avg_tier"] / mb["avg_tier"], 2))
```

**Output**

```text
Before: {'depth': 4, 'avg_tier': 2.5, 'direct_suppliers': 3, 'nodes': 14}
After:  {'depth': 2, 'avg_tier': 1.4, 'direct_suppliers': 3, 'nodes': 5}
Depth compression ratio: 0.5
Flattening index: 0.44
```

**Interpretation:** depth halved and the average tier fell by 44%, while the span of direct relationships stayed at 3. The governance load shifted from one Tier-1 supplier (T1C) to a direct supplier (SB) rather than disappearing.

### Industry Patterns

| Sector | Compression / Flattening Pattern | Caveats |
| --- | --- | --- |
| Automotive | Directed buy of sub-tier components, direct agreements with semiconductor and battery-materials producers, equity joint ventures for cells | Quality-liability allocation; arrangements change over time |
| Consumer electronics | Brands commonly negotiate prices and capacity for strategic components directly with component makers while contract manufacturers assemble | Contract manufacturers must handle consigned or buy-sell inventory accurately |
| Apparel and retail | Direct factory sourcing that bypasses agents and trading companies, direct-to-consumer models that bypass wholesalers | Compliance and audit burden moves to the brand |
| Food and agriculture | Direct trade and farm-to-retailer programs, traceability to mills or plots | Smallholder fragmentation raises direct management cost |
| Aerospace | Tier-1 risk-sharing integrators, with selective reintegration of critical structures | Long qualification cycles limit the pace of change |
| Industrial / MRO | Mostly retained through distributors; compression rarely pays off for low-value, low-risk items | Transaction costs of direct buying exceed margin savings |

Franchise and dealer laws in some jurisdictions restrict manufacturers from selling direct to end customers. Channel conflict is therefore a legal and commercial constraint on compression in downstream tiers.

### Intermediary Functions That Must Be Preserved

Compression removes a firm, not the functions it performed. Each function must be reassigned, replaced, or deliberately dropped.

| Function | Typical Holder in Deep Chain | Replacement After Compression |
| --- | --- | --- |
| Aggregation of small orders | Distributor or consolidator | Longer-term contracts, blanket orders, consolidated freight |
| Buffer inventory | Distributor or Tier-1 | Focal firm safety stock, vendor-managed inventory, consignment |
| Credit and financing | Tier-1 supplier or distributor | Supply chain finance programs, shorter payment terms for small suppliers |
| Integration / assembly | Module Tier-1 | Retained Tier-1 for integration only, or in-house assembly |
| Quality inspection | Tier-1 incoming inspection | Focal firm audits, third-party inspection, shared quality data |
| Customs and local compliance | Agent or trading company | Customs broker, freight forwarder, internal trade compliance |
| Supplier search and qualification | Agent or Tier-1 | Procurement team, platform matching, supplier development function |
| Warranty liability | Tier-1 | Contractual allocation (explicit tripartite terms) |

### Decision Framework

Kraljic matrix refresher: it classifies purchased items on two axes, profit impact (spend or value) and supply risk, into four categories: non-critical, leverage, bottleneck, and strategic. It is a common way to decide where deeper supplier involvement pays off.

| Kraljic Category | Compression Posture |
| --- | --- |
| Strategic | Strong candidate for direct contracts, directed buy, and sub-tier visibility |
| Bottleneck | Candidate for visibility, capacity agreements, and secondary sourcing; direct sourcing where feasible |
| Leverage | Candidate where margin stacking is large and supplier alternatives exist |
| Non-critical | Usually retain intermediaries or catalogs; compression rarely repays its cost |

```mermaid
flowchart TD
    S["Identify candidate tier or intermediary"] --> V{"Is intermediary value-add greater than its cost?"}
    V -- "Yes" --> K["Retain tier and improve visibility and governance"]
    V -- "No" --> C{"Does buyer have capability and scale to transact directly?"}
    C -- "No" --> P["Use platform, consolidator, or logistics-provider alternative"]
    C -- "Yes" --> R{"Does direct contact create unacceptable concentration or capacity risk?"}
    R -- "Yes" --> M["Partial compression: dual path via tier and direct"]
    R -- "No" --> X["Full compression: direct contract or integration"]
    X --> G["Implement governance: contracts, KPIs, data integration"]
    M --> G
    P --> G
    K --> G
    G --> E["Monitor KPIs and review periodically"]
```

### Implementation Roadmap

#### Step 1: Baseline Mapping

- Build a multi-tier map from bills of materials, spend data, supplier disclosures, and, where available, trade and shipment data.
- Record for each node: tier, spend, function performed, location, and single-source status.
- Maintain consistent entity identifiers (for example, GS1 Global Location Numbers, Legal Entity Identifiers, or D-U-N-S numbers).

#### Step 2: Segment and Prioritize

- Classify commodities with the Kraljic matrix.
- Rank candidates by estimated margin stack, lead time, bullwhip exposure, and risk.

#### Step 3: Assess Intermediary Value

- Complete the function-by-function table above for each candidate tier.
- Quantify what each function costs when performed by the intermediary versus the focal firm.

#### Step 4: Build the Business Case

- Estimate $\Delta NB$ with sensitivity ranges, including break-even volume and downside scenarios.

#### Step 5: Select the Lever

- Choose among direct sourcing, directed buy, integration, consolidation, or informational flattening based on the assessment. Informational flattening is often a lower-risk first step.

#### Step 6: Design Contracts and Governance

- See the next section.

#### Step 7: Pilot, Scale, and Review

- Pilot on one commodity or region, measure against baseline KPIs, then expand.
- Define triggers for re-expansion, such as concentration thresholds or service failures.

### Governance, Contract, and Data Design

#### Contract Elements for Directed Buy and Direct Sourcing

- **Tripartite roles:** who negotiates price, who issues purchase orders, who receives and inspects, who pays.
- **Pricing mechanism:** fixed price, index-linked escalators for commodity inputs, handling fee for the Tier-1 supplier.
- **Quality and warranty allocation:** responsibility for nominated-part defects versus integration defects.
- **Capacity commitments:** forecast sharing, reservation fees, take-or-pay terms, allocation rights in shortages.
- **Flow-down clauses:** compliance, audit, and sustainability obligations that bind the sub-tier supplier directly.
- **Intellectual property and change control:** who approves engineering changes to nominated parts.
- **Exit terms:** transition support if the arrangement is dissolved.

#### Illustrative Sourcing Policy Record

```yaml
commodity: power-management-ic
kraljic_class: strategic
current_path: [OEM, EMS, distributor, manufacturer]
target_path:  [OEM, EMS, manufacturer]     # directed buy; EMS retains assembly
lever: directed_buy
constraints:
  max_supplier_share: 0.70                 # concentration cap
  min_qualified_sources: 2
  safety_stock_weeks: 4
governance:
  contract_type: tripartite
  price_mechanism: fixed_with_annual_review
  quality_owner: manufacturer_for_part, ems_for_integration
data:
  feeds: [edi_forecast, edi_asn, inventory_api]
  review_cadence_days: 30
```

#### Data and Systems

- **Integration:** EDI or API feeds for forecasts, advance shipping notices, and inventory.
- **Master data:** common supplier and product identifiers across tiers.
- **Traceability:** event-based traceability standards (for example, GS1 EPCIS) and lot-level genealogy.
- **Data sharing frameworks:** industry data spaces such as Catena-X in automotive aim to share data across tiers under agreed rules. Verify current scope and adoption before relying on them.

#### Organization

- Dedicated commodity or category managers for directly managed lower-tier suppliers.
- Supplier development resources for smaller suppliers entering a direct relationship.
- Cross-functional review among procurement, quality, logistics, finance, and legal.

### KPIs

| KPI | Definition | Direction After Compression |
| --- | --- | --- |
| Tier depth / average tier | Hop distance to source | Down |
| Span | Number of direct suppliers | Often up |
| Tier-N visibility coverage | Share of spend mapped to Tier-2 and beyond | Up |
| End-to-end lead time | Order-to-receipt across tiers | Down |
| Bullwhip ratio | $\mathrm{Var}(\text{orders})/\mathrm{Var}(\text{demand})$ per stage | Down |
| Landed cost / total cost of ownership | Price plus logistics, inventory, quality, and coordination cost | Down (target) |
| Supplier concentration (HHI) | Sum of squared spend shares | Watch for increases |
| On-time in-full (OTIF) | Delivery performance | Stable or up |
| Time-to-recover and time-to-survive | Days to restore a failed node, and days the chain can continue without it | Recover down; survive up |
| Cash conversion cycle | Working capital efficiency, including supplier terms | Monitor for supplier strain |

### Risks, Failure Modes, and Anti-Patterns

- **Counting nodes instead of functions.** Removing a firm without reassigning its inventory, credit, or quality function shifts risk onto the focal firm.
- **Paper compression.** Contracts are flattened but physical flows and information remain deep, so the expected lead-time and visibility benefits do not appear.
- **Concentration created by compression.** Fewer, larger direct suppliers can raise HHI and create single points of failure.
- **Capability gap.** The focal firm lacks the technical depth to qualify and manage lower-tier suppliers.
- **Span overload.** Added direct relationships exceed governance capacity. [Inference] Coordination cost may scale faster than linearly with relationship count, but this depends on the organization.
- **Liability ambiguity.** Directed buy without explicit quality allocation leads to disputes.
- **Supplier financial strain.** Small suppliers lose a financing intermediary and face longer payment cycles from a direct large customer.
- **Optimizing on price only.** Ignoring lead time, risk, and service cost produces a misleading business case.
- **Innovation loss.** Tier-1 integrators may contribute design and process innovation that disappears when their role is reduced.
- **Channel and legal conflict.** Distributor agreements, dealer laws, and exclusivity clauses can restrict direct sales or purchases.
- **One-way thinking.** Compression is reversible. Some firms re-add intermediaries after disruptions or capability shortfalls.

### Regulatory and Compliance Drivers

Several regimes create pressure for deep-tier traceability, which encourages both informational flattening and direct supplier relationships. Rules and application dates change, so verify current status before relying on any of them.

- **Conflict minerals reporting (US Dodd-Frank Section 1502):** due diligence extending to smelters and refiners.
- **Forced-labor import restrictions (for example, the US Uyghur Forced Labor Prevention Act):** require tracing inputs to origin.
- **Supply chain due diligence laws (for example, EU corporate sustainability due diligence rules and the German Supply Chain Due Diligence Act):** require risk-based identification of impacts along the value chain. Scope and timelines have been subject to legislative revision.
- **EU Battery Regulation:** introduces battery passports and due diligence obligations.
- **EU Deforestation Regulation:** requires geolocation traceability for certain commodities; application dates have been postponed more than once.

Regulation generally requires **visibility**, not necessarily compression. A firm can satisfy many obligations through multi-tier mapping and supplier data sharing without changing the physical structure.

### Emerging Developments

- **Multi-tier mapping tools:** commercial platforms and in-house analytics use trade data, supplier surveys, and entity resolution to infer deep-tier relationships. [Inference] Accuracy varies by sector and data availability.
- **Data spaces and digital product passports:** standardized, permissioned data exchange across tiers.
- **Regionalization and nearshoring:** shorter geographic chains, which tend to reduce transit stages and buffer needs.
- **Digital twins and control towers:** simulation of tier structures to test compression scenarios before committing.
- **Additive manufacturing for selected parts:** can replace several tiers for low-volume or spare parts, subject to qualification constraints.
- **Trade-policy-driven restructuring:** tariffs and origin rules can add tiers (re-routing, transformation steps) or force direct re-sourcing.

**Key Points**

- Compression reduces the number of sequential hand-offs (depth); flattening is the broader reduction of hierarchy in physical, informational, and contractual dimensions.
- Depth and span are different. Compression commonly lowers depth while raising the number of direct relationships.
- The quantitative case rests on margin stacking, lead-time and inventory reduction, bullwhip dampening, and risk exposure, weighed against added governance cost and lost aggregation benefits.
- Intermediaries perform functions (aggregation, buffering, financing, integration, inspection, compliance) that must be replaced when a tier is removed.
- Informational flattening is often the lowest-risk first step and delivers several benefits without restructuring physical flows.
- Compression can increase concentration risk. Track HHI, minimum qualified sources, and recovery metrics.
- Segment by criticality (for example, with the Kraljic matrix) and compress where value, risk, or margin stacking justifies it.

**Conclusion**

Tier compression and flattening are deliberate structural choices, not blanket goals. The right depth for a given commodity balances intermediary value-add against margin, delay, amplification, and opacity. Successful programs map the baseline structure, quantify net benefit with sensitivity analysis, reassign every intermediary function explicitly, design governance and contracts for the new relationships, and monitor concentration and service metrics. Many organizations combine partial physical compression for strategic items with informational flattening across the wider network.

**Related Topics**

- Multi-tier supply chain mapping and sub-tier visibility methods
- Transaction cost economics and make-versus-buy analysis
- Kraljic portfolio analysis and supplier segmentation
- Bullwhip effect quantification and mitigation
- Vendor-managed inventory and collaborative planning, forecasting, and replenishment
- Supply chain finance and supplier working capital
- Supplier concentration and resilience metrics (time-to-recover, time-to-survive)
- Directed buy and tripartite agreement design
- Platform-mediated procurement and marketplaces
- Reshoring, nearshoring, and regionalization strategy
- Tier deepening, outsourcing, and re-intermediation dynamics
- Supply chain due diligence regulation and traceability standards