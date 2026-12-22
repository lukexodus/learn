## VAT Plant Analysis of Network Shapes

### Overview

**VAT analysis** is a classification technique from production and supply chain management. It labels a production or supply system as a **V-plant**, **A-plant**, or **T-plant** according to the *shape* of its product flow, meaning how the number of distinct items changes as material moves from raw inputs to finished goods. The shape tells planners where variety is created, where inventory should sit, and which planning problems to expect.

In supply network topology, the same logic applies at two scales:

- **Item level:** the shape of a product's Bill of Materials (BOM), meaning the count of distinct items at each level of the product structure.
- **Network level:** the shape of the directed graph of sites (suppliers, plants, distribution centers), where a node's out-degree and in-degree describe divergence and convergence.

**Key Points**

- **V-plant:** few inputs, many outputs (divergent).
- **A-plant:** many inputs, few outputs (convergent).
- **T-plant:** many inputs converge on a common intermediate, which then diverges into many variants (hybrid).
- The shape drives the planning approach, the placement of inventory and the decoupling point, the dominant risk, and which metrics matter.

### Shape Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" font-family="sans-serif">
<rect width="780" height="360" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-size="18" font-weight="bold">VAT Plant Shapes (svg_diagram)</text>
<text x="130" y="70" text-anchor="middle" font-size="14" font-weight="bold">V-plant: diverge</text>
<text x="370" y="70" text-anchor="middle" font-size="14" font-weight="bold">A-plant: converge</text>
<text x="640" y="70" text-anchor="middle" font-size="14" font-weight="bold">T-plant: converge, then diverge</text>
<g stroke="#666666" stroke-width="1.5">
<line x1="50" y1="195" x2="210" y2="120" />
<line x1="50" y1="195" x2="210" y2="170" />
<line x1="50" y1="195" x2="210" y2="220" />
<line x1="50" y1="195" x2="210" y2="270" />
<line x1="290" y1="120" x2="450" y2="195" />
<line x1="290" y1="170" x2="450" y2="195" />
<line x1="290" y1="220" x2="450" y2="195" />
<line x1="290" y1="270" x2="450" y2="195" />
<line x1="540" y1="120" x2="640" y2="195" />
<line x1="540" y1="170" x2="640" y2="195" />
<line x1="540" y1="220" x2="640" y2="195" />
<line x1="540" y1="270" x2="640" y2="195" />
<line x1="640" y1="195" x2="740" y2="120" />
<line x1="640" y1="195" x2="740" y2="170" />
<line x1="640" y1="195" x2="740" y2="220" />
<line x1="640" y1="195" x2="740" y2="270" />
</g>
<g stroke="#333333" stroke-width="1.5">
<circle cx="50" cy="195" r="11" fill="#cfe8ff" />
<circle cx="210" cy="120" r="11" fill="#c8f0c8" />
<circle cx="210" cy="170" r="11" fill="#c8f0c8" />
<circle cx="210" cy="220" r="11" fill="#c8f0c8" />
<circle cx="210" cy="270" r="11" fill="#c8f0c8" />
<circle cx="290" cy="120" r="11" fill="#cfe8ff" />
<circle cx="290" cy="170" r="11" fill="#cfe8ff" />
<circle cx="290" cy="220" r="11" fill="#cfe8ff" />
<circle cx="290" cy="270" r="11" fill="#cfe8ff" />
<circle cx="450" cy="195" r="11" fill="#c8f0c8" />
<circle cx="540" cy="120" r="11" fill="#cfe8ff" />
<circle cx="540" cy="170" r="11" fill="#cfe8ff" />
<circle cx="540" cy="220" r="11" fill="#cfe8ff" />
<circle cx="540" cy="270" r="11" fill="#cfe8ff" />
<circle cx="640" cy="195" r="11" fill="#ffe7b3" />
<circle cx="740" cy="120" r="11" fill="#c8f0c8" />
<circle cx="740" cy="170" r="11" fill="#c8f0c8" />
<circle cx="740" cy="220" r="11" fill="#c8f0c8" />
<circle cx="740" cy="270" r="11" fill="#c8f0c8" />
</g>
<text x="130" y="310" text-anchor="middle" font-size="12">1 raw input to many end items</text>
<text x="370" y="310" text-anchor="middle" font-size="12">many parts to few end items</text>
<text x="640" y="310" text-anchor="middle" font-size="12">common platform, late differentiation</text>
<circle cx="250" cy="341" r="7" fill="#cfe8ff" stroke="#333333" />
<text x="264" y="345" font-size="12">Raw / purchased</text>
<circle cx="400" cy="341" r="7" fill="#ffe7b3" stroke="#333333" />
<text x="414" y="345" font-size="12">Common intermediate</text>
<circle cx="570" cy="341" r="7" fill="#c8f0c8" stroke="#333333" />
<text x="584" y="345" font-size="12">End item</text>
</svg>

### Formal Definitions

Let a product structure be a directed acyclic graph where each item is a node and an edge runs from a parent to each component it consumes.

- **Raw items** ($N_R$): items with no components (purchased or extracted).
- **End items** ($N_E$): items that are not a component of any other item.
- **Interior items:** every item that is neither raw nor end.
- **Level** of an item: 0 for raw items, otherwise $1 + \max(\text{level of its components})$. This is the low-level-code convention used in MRP.
- **Width profile** $W = [w_0, w_1, \dots, w_L]$: the count of distinct items at each level.

**Divergence ratio**

$$R_d = \frac{N_E}{N_R}$$

**Degree of commonality index (DCI)**, a measure from the component-commonality literature (attributed to Collier). With $\phi_j$ the number of immediate parents of component $j$ and $\beta$ the number of distinct components:

$$DCI = \frac{\sum_{j} \phi_j}{\beta}$$

A higher DCI means components are shared across more parents, which is characteristic of T-plant platforms.

**Waist condition:** the structure has a *waist* if some interior level has a width smaller than both the raw count and the end count:

$$\min_{\ell \in \text{interior}} w_\ell < \min(N_R, N_E)$$

### Classification Rules

| Condition | Shape |
| --- | --- |
| Waist exists (interior width below both $N_R$ and $N_E$) | **T** (hourglass) |
| No waist and $R_d \ge 2$ | **V** |
| No waist and $R_d \le 0.5$ | **A** |
| No waist and $0.5 < R_d < 2$ | **I-like** (near-linear) |

The thresholds 2 and 0.5 are illustrative heuristics, not a published standard [Inference]. Calibrate them to your industry, and always sanity-check against the physical process.

```mermaid
flowchart TD
    S["Start: BOM or site flow graph"] --> C["Count raw items N_R and end items N_E"]
    C --> P["Compute width profile per level"]
    P --> W{"Interior width below min of N_R and N_E?"}
    W -- Yes --> T["T-plant: converge then diverge"]
    W -- No --> R{"Divergence ratio R_d"}
    R -- "R_d at least 2" --> V["V-plant: diverge"]
    R -- "R_d at most 0.5" --> A["A-plant: converge"]
    R -- "Between 0.5 and 2" --> I["I-like: near linear flow"]
```

### The Three Plant Shapes in Detail

#### V-Plant (Divergent)

**Structure:** a small set of raw materials is processed into a much larger set of intermediates and end items. The process often yields co-products or by-products.

**Typical industries (illustrative):** oil refining, bulk chemicals, steel and metals, pulp and paper, dairy and meat processing.

**Characteristics:**

- Process or continuous manufacturing, capital-intensive, with long changeovers.
- Joint production: producing one output forces others in fixed or semi-fixed proportions (yields).
- Upstream stages are scheduled by capacity and yield, not item by item.
- Variety is created by *process routing*, not by assembly.

**Planning challenges:**

- **Joint-product balancing:** demand for one product can generate unwanted surplus of others.
- Raw material (feedstock) purchasing is forecast-driven and exposed to commodity price volatility.
- Allocation: scarce intermediates must be allocated across competing end items.

**Joint-product requirement.** With a yield fraction $y_j$ for product $j$ and demand $d_j$, the input quantity that satisfies every product is:

$$Q = \max_j \frac{d_j}{y_j}$$

**Example**

A refinery converts crude into four fractions with yields $y_{naphtha}=0.25$, $y_{kerosene}=0.15$, $y_{gas\ oil}=0.35$, and $y_{residue}=0.25$ (summing to 1.0 in this simplified model). Demand per period is naphtha 50, kerosene 40, gas oil 50, and residue 30.

| Product | Demand $d_j$ | Yield $y_j$ | Crude needed $d_j / y_j$ |
| --- | --- | --- | --- |
| Naphtha | 50 | 0.25 | 200.00 |
| Kerosene | 40 | 0.15 | 266.67 |
| Gas oil | 50 | 0.35 | 142.86 |
| Residue | 30 | 0.25 | 120.00 |

**Output**

The binding product is kerosene, so $Q = 266.67$ units of crude. The resulting surplus is:

- Naphtha: $266.67 \times 0.25 - 50 = 16.67$
- Gas oil: $266.67 \times 0.35 - 50 = 43.33$
- Residue: $266.67 \times 0.25 - 30 = 36.67$

This surplus is the characteristic V-plant cost: satisfying the binding product forces over-production of the others, which must be stored, sold at a discount, or reprocessed.

#### A-Plant (Convergent)

**Structure:** many raw materials and components are assembled into a small number of end items. Product structures are deep and wide at the bottom.

**Typical industries (illustrative):** aircraft, shipbuilding, locomotives, heavy machinery, large capital equipment.

**Characteristics:**

- Assembly-oriented, often project-based or make-to-order.
- Each end item needs a complete set of parts, so planning is dominated by **BOM explosion** and synchronization (MRP logic).
- Long lead-time components can pace the whole build.

**Planning challenges:**

- **Shortage sensitivity:** one missing component blocks completion. If components are independently available with probabilities $p_i$:

$$P(\text{complete kit}) = \prod_{i=1}^{n} p_i$$

- Coordination of many suppliers across multiple tiers.
- Engineering changes propagate through many levels.

**Example**

A kit has 4 critical components, each 95% available: $P = 0.95^4 \approx 0.8145$, so only about 81.5% of build starts have a complete kit. Raising the weakest component to 99% matters more than marginal gains on well-performing parts.

#### T-Plant (Hybrid, Hourglass)

**Structure:** many components converge into a small number of common intermediates (a platform or base unit). That platform is then differentiated into many end-item variants late in the process.

**Typical industries (illustrative):** consumer electronics, automotive trim and accessories, apparel (greige goods then dye and finish), packaged consumer goods, configure-to-order IT hardware.

**Characteristics:**

- The waist (common intermediate) is the natural **decoupling point**: upstream is forecast-driven, downstream is order-driven.
- Delaying differentiation is called **postponement**.
- High component commonality (high DCI) across variants.

**Planning challenges:**

- Choosing the optimal waist location (earlier means more risk, later means more cost).
- Forecasting at the platform level, not the SKU level.
- Avoiding variant proliferation that erodes commonality.

**Risk-pooling benefit of postponement.** For $n$ variants with independent, identically distributed demand (standard deviation $\sigma$), the same lead time, and service factor $z$:

$$SS_{separate} = n \, z \, \sigma \qquad SS_{pooled} = z \, \sqrt{n} \, \sigma$$

**Example**

With $n=5$, $\sigma = 40$ units/week, $z = 1.65$ (about 95% cycle service), and a one-week lead time:

- Separate safety stock: $5 \times 1.65 \times 40 = 330$ units
- Pooled safety stock at the platform: $1.65 \times \sqrt{5} \times 40 \approx 148$ units
- Reduction: $1 - 1/\sqrt{5} \approx 55.3\%$

Correlated demand reduces this benefit, and real savings depend on demand distributions and cost structure [Inference].

### Comparison Summary

| Attribute | V-plant | A-plant | T-plant |
| --- | --- | --- | --- |
| Width profile | Narrow to wide | Wide to narrow | Wide, narrow waist, wide |
| $R_d$ | Well above 1 | Well below 1 | Often near 1, with a waist |
| Where variety is created | Process routing | Little (few end items) | Late-stage differentiation |
| Dominant planning problem | Joint-product balancing | Kit completeness and sync | Waist placement, forecasting at platform level |
| Typical inventory strategy | Buffer feedstock and intermediates | Buffer long-lead parts | Hold platform stock, assemble to order |
| Primary risk | Commodity price, surplus co-products | Single-component shortage | Variant proliferation, platform stock-out |
| Key metrics | Yield, utilization, surplus ratio | Kit fill rate, supplier OTIF | DCI, pooled service level, postponement lead time |

### Practical Computation

The following Python script classifies a BOM from `parent -> [(component, quantity)]` data using the rules above.

```python
from collections import defaultdict


def analyze(bom):
    children = {p: [c for c, _ in comps] for p, comps in bom.items()}
    items = set(children) | {c for cs in children.values() for c in cs}
    used = {c for cs in children.values() for c in cs}
    raw = {i for i in items if i not in children}
    end = {i for i in children if i not in used}

    level = {}

    def lvl(i):
        if i not in level:
            level[i] = 0 if i in raw else 1 + max(lvl(c) for c in children[i])
        return level[i]

    for i in items:
        lvl(i)

    widths = defaultdict(int)
    interior = defaultdict(int)
    for i, l in level.items():
        widths[l] += 1
        if i not in raw and i not in end:
            interior[l] += 1

    profile = [widths[k] for k in sorted(widths)]
    r = len(end) / len(raw)
    waist = bool(interior) and min(interior.values()) < min(len(raw), len(end))

    if waist:
        shape = "T"
    elif r >= 2:
        shape = "V"
    elif r <= 0.5:
        shape = "A"
    else:
        shape = "I"
    return len(raw), len(end), profile, r, shape


V_BOM = {
    "gasoline": [("naphtha", 1)], "jet_fuel": [("kerosene", 1)],
    "diesel": [("gas_oil", 1)], "bitumen": [("residue", 1)],
    "naphtha": [("crude", 1)], "kerosene": [("crude", 1)],
    "gas_oil": [("crude", 1)], "residue": [("crude", 1)],
}

A_BOM = {
    "aircraft_X": [("wing", 2), ("fuselage", 1), ("avionics", 1), ("landing_gear", 1)],
    "aircraft_Y": [("wing", 2), ("fuselage", 1), ("avionics", 1), ("landing_gear", 1)],
    "wing": [("aluminum", 1), ("titanium", 1)],
    "fuselage": [("aluminum", 1), ("glass", 1)],
    "avionics": [("copper", 1), ("silicon", 1)],
    "landing_gear": [("titanium", 1), ("rubber", 1)],
}

T_BOM = {
    "base_unit": [("board", 1), ("casing", 1), ("display", 1), ("battery_pack", 1)],
    "board": [("chip_a", 1), ("chip_b", 1)],
    "casing": [("steel", 1), ("plastic", 1)],
    "display": [("glass", 1)],
    "battery_pack": [("cell", 1)],
}
for v in ["S", "M", "L", "XL", "Pro"]:
    T_BOM[f"handset_{v}"] = [("base_unit", 1)]

for name, bom in [("V: refinery", V_BOM), ("A: aircraft", A_BOM), ("T: handset", T_BOM)]:
    nr, ne, profile, r, shape = analyze(bom)
    print(f"{name:<12} raw={nr} end={ne} profile={profile} R={r:.2f} -> {shape}")
```

**Output**

```text
V: refinery  raw=1 end=4 profile=[1, 4, 4] R=4.00 -> V
A: aircraft  raw=6 end=2 profile=[6, 4, 2] R=0.33 -> A
T: handset   raw=6 end=5 profile=[6, 4, 1, 5] R=0.83 -> T
```

In the handset case, the single `base_unit` at level 2 is narrower than both the raw count (6) and the end count (5), so the waist condition fires and the structure is classified as T even though $R_d$ is close to 1.

### Step-by-Step Procedure for a Real Network

1. **Define scope:** one product family, one plant, or the whole multi-tier network. Do not mix families with different structures.
2. **Extract the structure:** BOM and routing for item-level analysis, or a site-to-site material flow table for network-level analysis.
3. **Count raw, interior, and end items** and compute the width profile by level.
4. **Apply the classification rules** and compute $R_d$ and DCI.
5. **Validate physically:** confirm that the shape reflects real process behavior (for example, genuine co-production in a V-plant) and not just data artifacts.
6. **Locate the decoupling point:** the waist for T-plants, the feedstock or intermediate buffer for V-plants, and the long-lead-time component set for A-plants.
7. **Select planning policies and metrics** from the comparison table.
8. **Re-run periodically,** since new variants or engineering changes can shift a T-plant toward a V or A shape.

### Extending VAT to Network Topology

At network level, build a directed graph $G = (S, F)$ where $S$ is the set of sites and $F$ the set of material flows. For each site $s$:

- $d^{-}(s)$ = in-degree (number of upstream suppliers or feeder sites)
- $d^{+}(s)$ = out-degree (number of downstream customers or receiving sites)

A rough site-level reading:

- $d^{+}(s) \gg d^{-}(s)$: the site behaves like a **V node** (distribution, divergence).
- $d^{-}(s) \gg d^{+}(s)$: the site behaves like an **A node** (consolidation, convergence).
- High $d^{-}(s)$ and high $d^{+}(s)$ with a shared common stock: a **T node** (hub or platform site).

This site-level mapping is an interpretive extension of the item-level technique, not a formally standardized method [Inference].

### Related Shapes

- **I-plant:** a near-linear flow with roughly constant width at each level, typical of single-product sequential lines.
- **X-plant:** an informal term for structures with a strong convergence-then-divergence pattern, often used for the same situations as T-plant. Naming conventions vary by author.
- **Mixed or composite plants:** real facilities often contain several shapes in different areas, for example a V-shaped process area feeding a T-shaped packaging and configuration area.

### Common Pitfalls

- **Classifying from item counts alone:** a flat BOM with many SKUs that share a hidden common intermediate may look V-like when the real driver is T-like postponement.
- **Ignoring quantities:** width profiles count distinct items, not volumes. Weight the analysis by volume or spend when the mix is highly skewed.
- **Mixing product families:** an average across families can hide the shape of each.
- **Treating the shape as static:** product proliferation and platform strategies move plants between shapes over time.
- **Over-reliance on thresholds:** the numeric cutoffs are heuristics. Behavior may vary by industry and data quality.

**Conclusion**

VAT analysis condenses a product structure or network into one of three recognizable shapes, each with a characteristic planning problem: surplus co-products in V-plants, kit completeness in A-plants, and waist placement in T-plants. Combining the width profile, divergence ratio, and waist test gives a repeatable classification that guides inventory placement, decoupling point selection, and the planning methods that suit each shape.

**Related Topics**

- Decoupling point and push-pull boundary placement
- Postponement and late-stage differentiation strategies
- Component commonality indices and platform design
- Bill of Materials structures: single-level, indented, and where-used explosions
- Joint-production and co-product planning in process industries
- Multi-echelon inventory optimization and risk pooling
- Tiered supplier network mapping and directed graph metrics
- Supply chain structural dimensions: horizontal, vertical, and spatial complexity