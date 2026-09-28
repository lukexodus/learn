## Focused Factories and Plant Specialization


A focused factory is a plant deliberately restricted to a narrow set of products, processes, volumes, or markets so that its equipment, workforce, systems, and management attention can be tuned to a single competitive task. The concept, introduced by Wickham Skinner in his 1974 Harvard Business Review article "The Focused Factory," argues that a plant trying to be simultaneously low-cost, flexible, fast, and innovative across a wide range of products ends up mediocre at all of them. Plant specialization extends this logic across a network: each site is assigned a distinct competitive mission, and the network as a whole covers the full product and market range. This reference covers the theory, the dimensions along which focus is achieved, the plant-within-a-plant variant, quantitative trade-offs, implementation, metrics, and failure modes.

### 1. Core Concepts

**Key Points**

- **Focus** is the deliberate limitation of a plant's task set so that manufacturing policies (equipment, layout, staffing, planning, controls, quality regime) can be internally consistent.
- The central claim is that operational trade-offs exist: capabilities such as low unit cost, short lead time, high variety, and rapid innovation tend to demand different manufacturing structures, so one structure rarely excels at all of them.
- Focus reduces **complexity**, the accumulation of variants, routings, changeovers, exceptions, and coordination requirements that inflates overhead and degrades performance.
- Specialization at the network level replaces one general-purpose plant per region with a portfolio of plants each holding a distinct mission and a clear boundary on what it does and does not make.
- The strength of the trade-off argument varies by industry and technology. Flexible automation and modular equipment can narrow some trade-offs, so focus should be justified by evidence for the specific operation rather than assumed. [Inference]

| Term | Meaning |
| --- | --- |
| Focused factory | A plant restricted to a narrow, coherent set of products, processes, or markets |
| Plant-within-a-plant (PWP) | A physically or organizationally separated focused unit inside a shared facility |
| Manufacturing task | The prioritized set of competitive demands a plant must satisfy |
| Manufacturing policies | Structural and infrastructural choices (capacity, technology, layout, workforce, planning, quality) |
| Operational trade-off | The tendency for improving one performance dimension to cost another under a given structure |
| Product-process fit | Alignment between product variety and volume and the process type used to make it |
| Complexity cost | Overhead and inefficiency that grow with variety, routings, and interfaces |

### 2. The Logic of Focus

A plant's performance emerges from how consistently its policies serve one manufacturing task.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="100%" role="img">
<title>Unfocused vs Focused Plant (svg_diagram)</title>
<text x="390" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Unfocused vs Focused Plant (svg_diagram)</text>
<text x="200" y="62" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#7f1d1d">Unfocused Plant</text>
<rect x="50" y="80" width="300" height="200" rx="10" fill="#ffebee" stroke="#c62828" />
<rect x="65" y="95" width="130" height="50" rx="6" fill="#ffcdd2" stroke="#c62828" />
<text x="130" y="115" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7f1d1d">High-volume</text>
<text x="130" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7f1d1d">standard items</text>
<rect x="205" y="95" width="130" height="50" rx="6" fill="#ffcdd2" stroke="#c62828" />
<text x="270" y="115" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7f1d1d">Custom low-volume</text>
<text x="270" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7f1d1d">orders</text>
<rect x="65" y="155" width="130" height="50" rx="6" fill="#ffcdd2" stroke="#c62828" />
<text x="130" y="175" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7f1d1d">New-product</text>
<text x="130" y="190" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7f1d1d">prototyping</text>
<rect x="205" y="155" width="130" height="50" rx="6" fill="#ffcdd2" stroke="#c62828" />
<text x="270" y="175" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7f1d1d">Rush and</text>
<text x="270" y="190" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7f1d1d">service parts</text>
<text x="200" y="240" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7f1d1d">One structure, conflicting demands:</text>
<text x="200" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7f1d1d">cost, flexibility, speed, innovation</text>
<text x="580" y="62" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1b4d1f">Focused Network</text>
<rect x="430" y="80" width="140" height="95" rx="10" fill="#e8f5e9" stroke="#2e7d32" />
<text x="500" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b4d1f">Plant A</text>
<text x="500" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b4d1f">High-volume</text>
<text x="500" y="143" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b4d1f">standard, low cost</text>
<rect x="590" y="80" width="140" height="95" rx="10" fill="#e3f2fd" stroke="#1565c0" />
<text x="660" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#0d3c73">Plant B</text>
<text x="660" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0d3c73">Custom, high mix,</text>
<text x="660" y="143" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0d3c73">short lead time</text>
<rect x="430" y="185" width="140" height="95" rx="10" fill="#fff8e1" stroke="#f9a825" />
<text x="500" y="213" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#6b4a00">Plant C</text>
<text x="500" y="233" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#6b4a00">New-product</text>
<text x="500" y="248" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#6b4a00">introduction</text>
<rect x="590" y="185" width="140" height="95" rx="10" fill="#f3e5f5" stroke="#8e24aa" />
<text x="660" y="213" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#4a1259">Plant D</text>
<text x="660" y="233" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#4a1259">Service parts and</text>
<text x="660" y="248" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#4a1259">rapid response</text>
<text x="580" y="305" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333">Each plant has one dominant mission and consistent policies</text>
</svg>

An unfocused plant must reconcile conflicting requirements inside one set of policies: a changeover-heavy schedule that serves custom orders undermines the stable flow that low-cost standard production needs. Focus resolves the conflict by separating incompatible tasks into distinct plants or units.

### 3. Dimensions of Focus

Focus can be imposed along several axes, singly or in combination.

| Dimension | Description | Example | Principal Benefit |
| --- | --- | --- | --- |
| **Product focus** | Plant makes one product family or a tightly related set | A plant dedicated to one engine family | Dedicated tooling, deep learning curve, simple routing |
| **Process / technology focus** | Plant concentrates on one process or technology | Stamping, injection molding, or wafer fabrication site | Specialized equipment and skills, high utilization |
| **Market / customer focus** | Plant serves one market segment or region | A regional plant for one geography or a key-account plant | Responsiveness, compliance with local requirements |
| **Volume focus** | Plant handles a defined volume band | High-volume standard plant versus low-volume specialty plant | Process type matched to volume |
| **Order-type focus** | Plant handles a defined order mode | Make-to-stock plant versus make-to-order or engineer-to-order plant | Planning and inventory policies match the order mode |
| **Lifecycle-stage focus** | Plant handles a stage of the product lifecycle | Pilot and launch plant versus mature-volume plant | Learning captured in one place, then transferred |
| **Performance-priority focus** | Plant optimizes one competitive priority | Low-cost, fast-response, or high-quality mission | Consistent policies aligned to a single priority |

### 4. Plant-Within-a-Plant (PWP)

When a single site cannot be split into separate facilities, focus can be achieved inside it by creating semi-autonomous units, each with its own mission, equipment, workforce, planning, and often its own metrics and management.

**Characteristics of an effective PWP**

- Clear physical or virtual boundary around dedicated equipment and space.
- Dedicated supervision and, where feasible, dedicated support functions (scheduling, quality, maintenance).
- Its own performance targets aligned to its mission.
- Defined rules for shared resources (for example a common heat-treat or paint line), including priority and cost allocation.
- Distinct policies for staffing, work rules, and schedules where the missions differ.

| Aspect | Single-Mission Plant | Plant-Within-a-Plant | Unfocused Plant |
| --- | --- | --- | --- |
| Missions | One | Several, separated | Several, blended |
| Shared infrastructure | None or limited | Selected shared resources | Everything shared |
| Management | One team | Unit-level teams under site leadership | One team, divided attention |
| Complexity exposure | Low | Moderate, contained | High |
| Fit when | Volume justifies a full site | Volume too small to split sites, or shared utilities are costly | Legacy default |

**Shared-resource governance** is the recurring difficulty in PWPs. Without explicit rules, the highest-volume unit tends to dominate scarce shared assets, and the boundaries erode.

### 5. Product-Process Alignment

Focus is closely tied to matching process type to product variety and volume. The classical product-process matrix associates process structures with variety and volume combinations.

| Process Type | Typical Variety | Typical Volume | Focus Emphasis |
| --- | --- | --- | --- |
| Project / one-off | Very high | Very low | Capability, engineering, coordination |
| Job shop | High | Low | Flexibility, skilled labor |
| Batch | Moderate | Moderate | Changeover reduction, scheduling |
| Line / repetitive | Low | High | Balance, standardization, throughput |
| Continuous flow | Very low | Very high | Utilization, reliability, cost |

Mismatches, such as forcing high-variety custom work through a rigid high-volume line, create the cost and delivery problems focus is meant to prevent. The matrix is a heuristic; hybrid and flexible-automation systems blur the diagonal.

### 6. Quantitative Trade-offs

#### 6.1 Complexity Cost

A stylized model treats plant overhead as growing with the number of product variants. With base overhead $O_0$, $V$ variants, and complexity parameters $\gamma > 0$ and $\delta > 1$:

$$O(V) = O_0 + \gamma \, V^{\delta}$$

Convexity ($\delta > 1$) captures the idea that each additional variant adds more coordination burden than the last. Splitting $V$ variants across $n$ focused plants of roughly equal variety changes total complexity overhead to:

$$O_{split} = \sum_{k=1}^{n} \left( O_0 + \gamma \, V_k^{\delta} \right), \quad \sum_k V_k = V$$

For equal splits, $V_k = V/n$, so the complexity term becomes $n \cdot \gamma (V/n)^{\delta} = \gamma V^{\delta} \, n^{1-\delta}$, which falls as $n$ rises because $\delta > 1$. The fixed overhead $n O_0$ rises with $n$, so an optimal number of focused units exists. The functional form and parameter values are modeling assumptions and would need to be estimated from the operation's own data. [Speculation]

**Example: optimal number of focused units**

```python
import numpy as np

O0 = 50.0     # fixed overhead per plant (arbitrary cost units)
gamma = 0.8   # complexity coefficient
delta = 1.6   # complexity convexity (>1)
V = 60        # total product variants

def total_overhead(n: int) -> float:
    per_plant_variants = V / n
    return n * (O0 + gamma * per_plant_variants ** delta)

ns = np.arange(1, 13)
costs = np.array([total_overhead(int(n)) for n in ns])
best = ns[np.argmin(costs)]

for n, c in zip(ns, costs):
    marker = "  <-- minimum" if n == best else ""
    print(f"n={n:2d}  total overhead={c:8.1f}{marker}")
```

**Output**

The script prints total overhead for 1 through 12 focused units and marks the minimum. With the illustrative parameters the curve falls as complexity is divided, then rises as duplicated fixed overhead dominates. The location of the minimum depends entirely on the assumed parameters.

#### 6.2 Scale Versus Focus

Focus can reduce scale within a product family. Using a power-law cost function with scale exponent $\beta < 1$, unit cost scales roughly as:

$$c(Q) = c_0 \left( \frac{Q}{Q_0} \right)^{\beta - 1}$$

where $Q$ is annual volume at the plant. Splitting volume across more plants lowers $Q$ per plant and raises unit cost through lost scale; focus benefits must outweigh this. The break-even condition compares the complexity savings $\Delta O$ against the scale penalty $\Delta S$:

$$\Delta O > \Delta S$$

Where process scale economies are strong (capital-intensive continuous processes), consolidation into a process-focused plant is favored; where complexity dominates (high-mix assembly), product or market focus is favored.

#### 6.3 Changeover Economics

Changeovers are a primary complexity cost. For a resource with $N$ product types, average changeover time $s$, and run lengths $r$, the fraction of available time lost to setup is approximately:

$$L = \frac{s}{s + r}$$

Focus reduces the number of product types and thus the frequency and length of changeovers, raising effective capacity. The relationship is approximate and ignores sequence dependence and the effect of setup reduction programs.

### 7. Network-Level Specialization

At the network level, specialization assigns each plant a distinct mission and defines flows between plants.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="100%" role="img">
<title>Specialized Network Flows (svg_diagram)</title>
<text x="390" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Specialized Network Flows (svg_diagram)</text>
<rect x="30" y="70" width="150" height="70" rx="10" fill="#e3f2fd" stroke="#1565c0" />
<text x="105" y="98" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#0d3c73">Component Plant</text>
<text x="105" y="116" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0d3c73">Process-focused,</text>
<text x="105" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0d3c73">high scale</text>
<rect x="30" y="180" width="150" height="70" rx="10" fill="#fff8e1" stroke="#f9a825" />
<text x="105" y="208" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#6b4a00">Pilot / NPI Plant</text>
<text x="105" y="226" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#6b4a00">Lifecycle-focused,</text>
<text x="105" y="240" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#6b4a00">launches products</text>
<rect x="320" y="70" width="150" height="70" rx="10" fill="#e8f5e9" stroke="#2e7d32" />
<text x="395" y="98" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b4d1f">Assembly Plant EU</text>
<text x="395" y="116" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b4d1f">Market-focused,</text>
<text x="395" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b4d1f">short lead time</text>
<rect x="320" y="180" width="150" height="70" rx="10" fill="#e8f5e9" stroke="#2e7d32" />
<text x="395" y="208" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b4d1f">Assembly Plant NA</text>
<text x="395" y="226" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b4d1f">Market-focused,</text>
<text x="395" y="240" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b4d1f">short lead time</text>
<rect x="600" y="125" width="150" height="70" rx="10" fill="#fce4ec" stroke="#c2185b" />
<text x="675" y="153" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#7a0d3a">Customers</text>
<text x="675" y="171" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7a0d3a">Regional demand</text>
<line x1="180" y1="105" x2="318" y2="105" stroke="#444" stroke-width="2" marker-end="url(#ar3)" />
<line x1="180" y1="120" x2="318" y2="205" stroke="#444" stroke-width="2" marker-end="url(#ar3)" />
<line x1="105" y1="180" x2="105" y2="142" stroke="#444" stroke-width="2" stroke-dasharray="5 4" marker-end="url(#ar3)" />
<line x1="470" y1="105" x2="598" y2="145" stroke="#444" stroke-width="2" marker-end="url(#ar3)" />
<line x1="470" y1="215" x2="598" y2="175" stroke="#444" stroke-width="2" marker-end="url(#ar3)" />
<text x="105" y="272" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#555">Dashed: process transfer after launch</text>
</svg>

**Network-level implications**

- **Inter-plant logistics rises.** Specialized plants ship components and intermediates across the network, adding freight, inventory, and coordination.
- **Interdependence increases.** A disruption at a specialized upstream plant can halt several downstream plants, so concentration risk must be managed (for example through qualified backup capacity).
- **Transfer pricing and performance measurement** become important because value is created jointly across plants.
- **Planning integration** is required so that the network schedule reflects each plant's constraints and mission.

### 8. Relationship to Plant Roles

Focus and role definition are complementary. A role (lead, source, server, swing) describes the plant's strategic function; focus describes how narrowly the plant limits its scope in order to fulfill that role well.

| Plant Role | Typical Focus Emphasis |
| --- | --- |
| Lead / Center of Excellence | Lifecycle focus (launch and process development) |
| Source / Low-Cost | Product or process focus at high volume |
| Server / Market-Facing | Market focus; limited variant range for the region |
| Flex / Swing | Deliberately broad; focus is on flexibility itself |

The swing plant is an intentional exception: its mission is breadth and backup, so measuring it on unit cost alone contradicts its role.

### 9. Implementation Approach

1. **Diagnose the current state.** Map products, routings, volumes, changeover data, and cost by plant. Identify which products create disproportionate complexity (low volume, high customization, unusual routings).
2. **Define competitive priorities.** Decide, by segment, which priority wins orders (cost, delivery speed, customization, quality, innovation). Focus follows the dominant priority per segment.
3. **Segment products and orders.** Cluster by volume, variability, demand pattern, and process similarity. Common tools include volume-variability analysis and routing similarity clustering.
4. **Choose focus dimensions.** Select the axes (product, process, market, volume, order type) that produce coherent, internally consistent plants.
5. **Design the structure.** Decide between separate plants, plant-within-a-plant, or a hybrid, considering shared assets, site constraints, and capital.
6. **Reassign work and align policies.** Move products to the designated plants and align equipment, layout, workforce, planning rules, quality regime, and metrics with each mission.
7. **Manage the transition.** Plan requalification, technology transfer, inventory buffers, and workforce implications; run parallel production where risk warrants.
8. **Institutionalize boundaries.** Establish rules that prevent scope creep, including gatekeeping for new products entering a focused plant.

**Example: simple volume-variability segmentation**

```python
import pandas as pd

df = pd.DataFrame({
    "sku":        ["A1", "A2", "B1", "B2", "C1", "C2", "D1"],
    "annual_vol": [90000, 75000, 4000, 2500, 300, 150, 12000],
    "demand_cv":  [0.15, 0.20, 0.55, 0.60, 1.10, 1.30, 0.35],   # coefficient of variation
})

def segment(row):
    high_vol = row["annual_vol"] >= 50000
    stable   = row["demand_cv"] <= 0.5
    if high_vol and stable:
        return "Focus: high-volume standard plant"
    if not high_vol and not stable:
        return "Focus: high-mix responsive plant"
    return "Focus: mid-volume batch plant"

df["assignment"] = df.apply(segment, axis=1)
print(df[["sku", "annual_vol", "demand_cv", "assignment"]].to_string(index=False))
```

**Output**



```
sku  annual_vol  demand_cv                          assignment
 A1       90000       0.15  Focus: high-volume standard plant
 A2       75000       0.20  Focus: high-volume standard plant
 B1        4000       0.55     Focus: high-mix responsive plant
 B2        2500       0.60     Focus: high-mix responsive plant
 C1         300       1.10     Focus: high-mix responsive plant
 C2         150       1.30     Focus: high-mix responsive plant
 D1       12000       0.35      Focus: mid-volume batch plant
```

The thresholds are illustrative; real segmentation would use the operation's own data and additional attributes such as routing similarity and customization level.

### 10. Performance Measurement in Focused Plants

Metrics should reflect each plant's mission, and the mission determines which metrics are primary.

| Focus Type | Primary Metrics | Watch-Outs |
| --- | --- | --- |
| High-volume, low-cost | Unit cost, OEE, scrap, throughput | Over-optimizing utilization at the expense of resilience |
| High-mix, responsive | Lead time, on-time delivery, changeover time, flexibility | Applying unit-cost targets meant for volume plants |
| New-product introduction | Time to launch, yield ramp, transfer success | Penalizing for low utilization |
| Market-focused | Service level, lead time to region, compliance | Local suboptimization of network cost |

**Overall equipment effectiveness** is a common building block for line-focused plants:

$$OEE = A \times P \times Q$$

where $A$ is availability, $P$ is performance rate, and $Q$ is quality rate. Focus is expected to improve all three by reducing changeovers, stabilizing processes, and concentrating expertise, although the improvement magnitude is operation-specific and should be measured rather than presumed.

### 11. Benefits and Costs

| Benefits | Costs and Risks |
| --- | --- |
| Lower complexity and overhead | Loss of scale if volume is fragmented |
| Higher productivity through stable, repetitive work | Higher inter-plant logistics and inventory |
| Faster learning and quality improvement | Greater interdependence and concentration risk |
| Clearer accountability and simpler management | Reduced ability to absorb demand swings within one plant |
| Better alignment of technology and skills to task | Transition and requalification cost |
| Easier benchmarking across like plants | Potential loss of cross-product knowledge sharing |

### 12. Common Pitfalls

- **Focusing on the wrong axis.** Splitting by product when process commonality (shared, expensive equipment) argues for process focus, or the reverse, yields duplicated capital without complexity relief.
- **Scope creep.** Focused plants gradually accept "just one more" product or customer, eroding the simplification. Without gatekeeping rules, the plant reverts toward an unfocused state.
- **Fragmenting below efficient scale.** Over-splitting volume raises unit cost beyond what complexity savings recover.
- **Ignoring shared resources in PWPs.** Unresolved allocation of shared equipment lets one unit dominate and undermines separation.
- **Uniform metrics.** Applying one KPI set to plants with different missions penalizes the wrong behavior.
- **Underestimating logistics and interdependence.** Specialization shifts cost from the plant to the network; ignoring inter-plant flows hides real cost and risk.
- **Concentration risk left unmanaged.** A sole-source specialized plant is a single point of failure; backup qualification is often neglected.
- **Treating focus as permanent.** Changes in demand, technology, or product mix can invalidate the original focus logic; periodic reassessment is needed.
- **Assuming trade-offs that no longer hold.** Flexible automation may allow some plants to combine capabilities that previously conflicted, so blanket specialization can forgo value. [Inference]
- **Cultural and workforce friction.** Consolidating or relocating work affects labor arrangements and morale; transition plans that ignore this can erode expected gains.

### 13. Diagnostic Checklist

- Can each plant's mission be stated in a single sentence?
- Do equipment, layout, workforce, planning, and metrics all serve that mission consistently?
- Which products or orders create the most complexity, and are they in the right plant?
- Is there an explicit rule governing what may and may not enter each focused plant?
- Have volume splits been checked against efficient scale?
- Are inter-plant logistics, inventory, and transfer pricing included in the business case?
- Is concentration risk assessed, with backup capacity for critical specialized plants?
- Are shared resources in any plant-within-a-plant governed by explicit allocation rules?
- Are metrics differentiated by plant mission?
- Is there a scheduled review of whether the original focus logic still holds?

**Conclusion**

Focused factories and plant specialization apply a single principle: consistency of purpose produces better operational performance than breadth. By restricting each plant, or each unit within a plant, to a coherent task along product, process, market, volume, order-type, or lifecycle dimensions, organizations reduce complexity, concentrate learning, and align policies and metrics with the competitive priority that matters. The gains must be weighed against lost scale, increased inter-plant logistics, and greater interdependence, and they hold most strongly where genuine operational trade-offs persist. Sustaining focus requires explicit boundaries, mission-specific metrics, and periodic review as products, technology, and demand evolve.

**Related Topics**

- Plant Network Design and Role Definition
- Product-Process Matrix and Process Selection
- Complexity Management and Variant Reduction
- Modular Product Architecture and Postponement
- Setup Reduction and Changeover Optimization
- Make-to-Stock, Make-to-Order, and Engineer-to-Order Strategies
- Inter-Plant Logistics and Transfer Pricing
- Concentration Risk and Backup Capacity Planning