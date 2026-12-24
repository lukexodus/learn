## Horizontal Structure and Number of Tiers

### Overview

A supply network can be described along three structural dimensions. This topic covers the first, and the other two are included here as brief refreshers because they interact with it.

- **Horizontal structure:** the number of tiers across the network, meaning how many sequential layers of firms sit between the ultimate source of raw materials and the ultimate customer.
- **Vertical structure:** the number of suppliers or customers within each tier, meaning how wide each layer is.
- **Horizontal position of the focal firm:** where the company whose perspective defines the tiers sits between the two endpoints of the network.

This three-part framework is associated with Lambert and Cooper (2000). A tier is a layer of firms at the same relational distance from the focal firm. The more tiers a network has, the longer it is, and length directly affects lead time, visibility, risk propagation, demand-signal distortion, and compliance effort.

**Key Points**

- The number of tiers (depth, $D$) measures network *length*, while the number of firms per tier (width, $w_k$) measures network *breadth*.
- Tier numbers are relative to a focal firm and a product flow. The same company can be tier 1 for one product and tier 3 for another.
- Cumulative lead time, bullwhip amplification, and disruption exposure all grow with depth, and visibility into the network generally falls with depth.
- Most firms contract with and monitor tier 1 well, but many exposures (hidden concentration, regulated inputs, long-lead raw materials) sit in sub-tiers.

### Terminology and Conventions

Authors disagree about the words *horizontal* and *vertical*. This reference uses the Lambert and Cooper convention below. Always check which convention a source uses before comparing figures.

| Term | Convention used here | Alternative usage found in some literature |
| --- | --- | --- |
| Horizontal structure | Number of tiers across the network (length) | Sometimes the number of firms within a tier (breadth) |
| Vertical structure | Number of suppliers or customers within each tier (breadth) | Sometimes the number of tiers |
| Horizontal position | Location of the focal firm between the source and the customer | Same |

A related framework (Mentzer et al., 2001) distinguishes three scopes of supply chain:

- **Direct supply chain:** the focal firm, its immediate suppliers, and its immediate customers.
- **Extended supply chain:** also includes the suppliers of the immediate suppliers and the customers of the immediate customers.
- **Ultimate supply chain:** all firms from the ultimate supplier to the ultimate customer.

### Tier Naming

| Position relative to focal firm | Label | Meaning |
| --- | --- | --- |
| Focal firm | Tier 0 | The company whose perspective defines the tiers |
| Direct supplier | Tier-1 supplier | Sells directly to the focal firm |
| Supplier's supplier | Tier-2 supplier | Sells to a tier-1 supplier |
| Further upstream | Tier-$n$ supplier | $n$ hops upstream of the focal firm |
| Tier 2 and beyond | Sub-tier | Collective term for non-direct suppliers |
| Direct customer | Customer tier-1 | Buys directly from the focal firm |
| End consumer | Ultimate customer | Final point of consumption |

Logistics providers, financiers, and similar firms usually sit outside the tier counting. In the Lambert and Cooper framework they are *supporting members* that supply resources, assets, or knowledge, not *primary members* that add value to the product flow.

### Network Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" font-family="sans-serif">
<rect width="900" height="400" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="18" font-weight="bold">Horizontal Structure of a Supply Network (svg_diagram)</text>
<line x1="90" y1="62" x2="510" y2="62" stroke="#444444" stroke-width="1.5" />
<polygon points="510,62 500,57 500,67" fill="#444444" />
<text x="300" y="54" text-anchor="middle" font-size="12">Upstream: supplier tiers (material flows left to right)</text>
<line x1="510" y1="62" x2="790" y2="62" stroke="#444444" stroke-width="1.5" />
<polygon points="790,62 780,57 780,67" fill="#444444" />
<text x="650" y="54" text-anchor="middle" font-size="12">Downstream: customer tiers</text>
<g stroke="#888888" stroke-width="1.5">
<line x1="90" y1="155" x2="230" y2="120" />
<line x1="90" y1="155" x2="230" y2="190" />
<line x1="90" y1="225" x2="230" y2="190" />
<line x1="90" y1="225" x2="230" y2="260" />
<line x1="230" y1="120" x2="370" y2="120" />
<line x1="230" y1="190" x2="370" y2="120" />
<line x1="230" y1="190" x2="370" y2="190" />
<line x1="230" y1="260" x2="370" y2="260" />
<line x1="230" y1="260" x2="370" y2="190" />
<line x1="370" y1="120" x2="510" y2="190" />
<line x1="370" y1="190" x2="510" y2="190" />
<line x1="370" y1="260" x2="510" y2="190" />
<line x1="510" y1="190" x2="650" y2="155" />
<line x1="510" y1="190" x2="650" y2="225" />
<line x1="650" y1="155" x2="790" y2="120" />
<line x1="650" y1="155" x2="790" y2="190" />
<line x1="650" y1="225" x2="790" y2="190" />
<line x1="650" y1="225" x2="790" y2="260" />
</g>
<g stroke="#333333" stroke-width="1.5">
<circle cx="90" cy="155" r="14" fill="#cfe8ff" />
<circle cx="90" cy="225" r="14" fill="#cfe8ff" />
<circle cx="230" cy="120" r="14" fill="#cfe8ff" />
<circle cx="230" cy="190" r="14" fill="#cfe8ff" />
<circle cx="230" cy="260" r="14" fill="#cfe8ff" />
<circle cx="370" cy="120" r="14" fill="#c8f0c8" />
<circle cx="370" cy="190" r="14" fill="#c8f0c8" />
<circle cx="370" cy="260" r="14" fill="#c8f0c8" />
<circle cx="510" cy="190" r="18" fill="#ffe7b3" />
<circle cx="650" cy="155" r="14" fill="#e6d6f5" />
<circle cx="650" cy="225" r="14" fill="#e6d6f5" />
<circle cx="790" cy="120" r="14" fill="#f5d6d6" />
<circle cx="790" cy="190" r="14" fill="#f5d6d6" />
<circle cx="790" cy="260" r="14" fill="#f5d6d6" />
</g>
<g font-size="12" text-anchor="middle">
<text x="90" y="305">Tier 3</text>
<text x="230" y="305">Tier 2</text>
<text x="370" y="305">Tier 1</text>
<text x="510" y="305" font-weight="bold">Focal firm</text>
<text x="650" y="305">Customer T1</text>
<text x="790" y="305">Customer T2</text>
<text x="90" y="322">w = 2</text>
<text x="230" y="322">w = 3</text>
<text x="370" y="322">w = 3</text>
<text x="510" y="322">w = 1</text>
<text x="650" y="322">w = 2</text>
<text x="790" y="322">w = 3</text>
</g>
<text x="450" y="358" text-anchor="middle" font-size="12">Horizontal structure = number of tiers (here 3 upstream, 2 downstream). Vertical structure = width w per tier.</text>
<text x="450" y="378" text-anchor="middle" font-size="12">Focal firm sits at a mid-chain horizontal position.</text>
</svg>

### Formal Model

Model the network as a directed graph $G = (V, E)$ where an edge $(u, v)$ means firm $u$ supplies material, components, or services to firm $v$. Let $f$ be the focal firm.

**Tier assignment (minimum-distance convention).** The tier of an upstream firm $v$ is its shortest upstream hop distance from the focal firm:

$$t(v) = \min_{\pi \in \Pi(v, f)} |\pi|$$

where $\Pi(v, f)$ is the set of directed paths from $v$ to $f$ and $|\pi|$ is the number of edges on a path.

**Depth (number of tiers).**

$$D = \max_{v} t(v)$$

If a firm can be reached by several paths, a longest-path convention gives a different, larger tier number. Record which convention is in use. The minimum-distance convention understates how deep a firm sits on its slowest route.

**Tier width (vertical structure).**

$$w_k = \left| \{ v : t(v) = k \} \right|$$

**Branching factor.** The ratio of successive widths approximates how many new suppliers each tier introduces:

$$b_k = \frac{w_{k+1}}{w_k}$$

**Network size estimate.** If a constant average branching factor $b$ is assumed and sub-tier firms are not shared across branches, the number of suppliers up to depth $D$ is:

$$N \approx \sum_{k=1}^{D} b^k = \frac{b\,(b^{D} - 1)}{b - 1}$$

For example, $b = 5$ and $D = 4$ gives $5 + 25 + 125 + 625 = 780$ firms. Real networks usually contain fewer firms than this because suppliers are shared across branches. A sharing factor $\sigma \in (0, 1]$ can scale the estimate to $\sigma N$ [Inference: the value of $\sigma$ must be estimated empirically for each network].

**Cumulative lead time.** Let $\ell_{u,v}$ be the lead time on edge $(u, v)$ and $C(u)$ the set of customers of $u$. The longest cumulative lead time from a firm to the focal firm is:

$$LT(f) = 0, \qquad LT(u) = \max_{v \in C(u)} \left( \ell_{u,v} + LT(v) \right)$$

The network's total cumulative lead time is $\max_u LT(u)$, which corresponds to the critical path.

**Tier coverage ratio.** Visibility at tier $k$ can be expressed as the share of that tier's firms that have been identified:

$$\kappa_k = \frac{m_k}{\hat{w}_k}$$

where $m_k$ is the number of mapped firms and $\hat{w}_k$ is the estimated true tier width. For example, mapping 120 of an estimated 400 tier-2 firms gives $\kappa_2 = 0.30$.

### Determinants of the Number of Tiers

| Driver | Effect on depth | Reasoning |
| --- | --- | --- |
| Product complexity | Increases | More components and subassemblies mean more intermediate transformation steps |
| Outsourcing and specialization | Increases | Each outsourced step becomes a separate firm, and specialists subcontract further |
| Vertical integration | Decreases | Steps are internalized, so tiers collapse into one firm |
| Raw material remoteness | Increases | Extraction, refining, trading, and transport add layers before the first manufacturer |
| Industry maturity and modularity | Varies | Modular architectures add system-integrator tiers, while consolidation removes tiers |
| Geographic dispersion | Increases | Traders, forwarders, and agents appear between producing firms |
| Perishability and freshness needs | Decreases | Short shelf life pushes toward direct, short chains |
| Regulation and traceability rules | Varies | Can force direct sourcing or can add certified intermediaries |

### Illustrative Industry Patterns

These depth figures are rough, order-of-magnitude illustrations [Inference] that depend heavily on the product and on how a firm counts tiers.

| Industry | Illustrative upstream depth | Notes |
| --- | --- | --- |
| Fresh produce and local food | 2 to 3 | Grower, packer or aggregator, retailer |
| Apparel | 4 to 6 | Garment assembly, fabric, yarn, fiber, plus agents and traders |
| Automotive | 4 to 6 or more | Tier-1 system suppliers, tier-2 component makers, tier-3 materials |
| Aerospace | 5 to 7 | Deep, with few firms at some tiers and long qualification cycles |
| Consumer electronics | 6 to 8 or more | Assembly, modules, components, wafers, chemicals, minerals |

### Implications of Depth

#### Lead Time Accumulation

Cumulative lead time is set by the slowest path through all tiers, not by the tier-1 lead time the buyer sees. A focal firm that only knows its tier-1 lead time can badly underestimate how long recovery from a disruption would take.

#### Demand Distortion (Bullwhip Effect)

The **bullwhip effect** is the amplification of demand variability as orders move upstream. A commonly cited analytical result (Chen, Drezner, Ryan, and Simchi-Levi, 2000) applies to a multi-echelon chain where each echelon uses an order-up-to policy with moving-average forecasting and no information sharing. For $k$ echelons, a lower bound on the variance amplification is:

$$\frac{\mathrm{Var}(q^{k})}{\mathrm{Var}(D)} \ge \prod_{i=1}^{k} \left( 1 + \frac{2 L_i}{p} + \frac{2 L_i^{2}}{p^{2}} \right)$$

Here $L_i$ is the lead time at echelon $i$, $p$ is the number of periods in the moving average, $q^{k}$ is the order quantity placed by echelon $k$, and $D$ is end-customer demand.

**Example**

Take $L_i = 1$ and $p = 5$ at every echelon. The per-echelon factor is $1 + 2/5 + 2/25 = 1.48$.

| Echelons $k$ | Lower bound on amplification |
| --- | --- |
| 1 | 1.48 |
| 2 | 2.19 |
| 3 | 3.24 |
| 4 | 4.80 |
| 5 | 7.10 |

**Output**

Each added tier multiplies the variance, so a four-echelon chain amplifies demand variance by at least about 4.8 times under these model assumptions. Real systems depart from the model, so this is a stylized lower bound and not a forecast [Inference].

#### Visibility Decay

Visibility usually falls steeply beyond tier 1 because the focal firm has no direct contract or data-sharing arrangement with sub-tier firms. Low $\kappa_k$ values at tiers 2 and beyond are common, and they leave concentration risks and regulated inputs undiscovered.

#### Disruption Propagation

For a serial chain of $n$ tiers where tier $i$ independently fails with probability $p_i$ over a period, the probability that the chain stays intact is:

$$P_{\text{intact}} = \prod_{i=1}^{n} (1 - p_i)$$

If the same stage is sourced from $m$ independent parallel suppliers, the stage fails only if all of them fail:

$$P_{\text{stage fail}} = \prod_{j=1}^{m} p_j$$

**Example**

Four tiers each with a 5% annual disruption probability:

- Intact probability: $0.95^4 \approx 0.8145$
- Probability that at least one tier is disrupted: about 18.6%

If one tier is dual-sourced with two independent suppliers at 5% each, that stage's failure probability falls to $0.05 \times 0.05 = 0.0025$.

The independence assumption is often violated in practice, because sub-tier firms are frequently shared and regional shocks affect many firms at once.

#### Regulatory and Due-Diligence Exposure

Due-diligence regimes in several jurisdictions push companies to look beyond tier 1. Examples include Germany's Supply Chain Due Diligence Act, the US Uyghur Forced Labor Prevention Act (which requires tracing goods back toward raw-material origin), and the EU's corporate sustainability due diligence framework. Scope, thresholds, and timelines in these regimes change over time, so verify current requirements before relying on them.

### Worked Example

The Python script below builds a small five-level network (a focal OEM and four supplier tiers) from an edge list. It assigns tiers by breadth-first search, computes width per tier, identifies suppliers that serve several customers, and finds the critical path by cumulative lead time.

```python
from collections import defaultdict, deque
from functools import lru_cache

FOCAL = "OEM"
EDGES = [  # (supplier, customer, lead_time_days)
    ("A1", "OEM", 5), ("A2", "OEM", 7), ("A3", "OEM", 4),
    ("B1", "A1", 10), ("B2", "A1", 8), ("B2", "A2", 9),
    ("B3", "A2", 12), ("B4", "A3", 6),
    ("C1", "B1", 14), ("C2", "B2", 15), ("C2", "B3", 11), ("C3", "B4", 20),
    ("D1", "C1", 30), ("D1", "C2", 25), ("D2", "C3", 40),
]

suppliers_of = defaultdict(list)
customers_of = defaultdict(list)
lead = {}
for s, c, lt in EDGES:
    suppliers_of[c].append(s)
    customers_of[s].append(c)
    lead[(s, c)] = lt

# Tier assignment: shortest upstream hop distance from the focal firm
tier = {FOCAL: 0}
queue = deque([FOCAL])
while queue:
    node = queue.popleft()
    for s in suppliers_of[node]:
        if s not in tier:
            tier[s] = tier[node] + 1
            queue.append(s)

widths = defaultdict(int)
for n, t in tier.items():
    if n != FOCAL:
        widths[t] += 1

multi_customer = sorted(n for n in customers_of if len(customers_of[n]) > 1)


@lru_cache(maxsize=None)
def longest(node):
    """Longest cumulative lead time (days) and path from node to the focal firm."""
    if node == FOCAL:
        return 0, (FOCAL,)
    best = (-1, ())
    for c in customers_of[node]:
        days, path = longest(c)
        total = days + lead[(node, c)]
        if total > best[0]:
            best = (total, (node,) + path)
    return best


by_tier = defaultdict(int)
for n, t in tier.items():
    if n != FOCAL:
        by_tier[t] = max(by_tier[t], longest(n)[0])

crit_days, crit_path = max(longest(n) for n in tier if n != FOCAL)

print(f"Focal firm: {FOCAL}")
print(f"Depth (tiers): {max(tier.values())}")
print(f"Tier widths: {dict(sorted(widths.items()))}")
print(f"Suppliers: {len(tier) - 1}, Edges: {len(EDGES)}")
print(f"Multi-customer nodes: {multi_customer}")
print(f"Max cumulative lead time by tier (days): {dict(sorted(by_tier.items()))}")
print(f"Critical path ({crit_days} days): {' -> '.join(crit_path)}")
```

**Output**

```text
Focal firm: OEM
Depth (tiers): 4
Tier widths: {1: 3, 2: 4, 3: 3, 4: 2}
Suppliers: 12, Edges: 15
Multi-customer nodes: ['B2', 'C2', 'D1']
Max cumulative lead time by tier (days): {1: 7, 2: 19, 3: 31, 4: 70}
Critical path (70 days): D2 -> C3 -> B4 -> A3 -> OEM
```

**Interpretation**

- **Depth and width:** the network has 4 supplier tiers with widths 3, 4, 3, and 2, so the branching ratio $b_k$ is roughly 1.33, 0.75, and 0.67 as the network narrows toward raw materials.
- **Lead time visibility gap:** the largest tier-1 lead time is 7 days, but the true cumulative lead time is 70 days, ten times larger. A view limited to tier 1 would miss this entirely.
- **Hidden concentration:** supplier `D1` at tier 4 feeds both `C1` and `C2`, and through them it reaches two of the three tier-1 suppliers (`A1` and `A2`). A failure at `D1` would hit most of the focal firm's supply even though `D1` never appears in any tier-1 contract.
- **Critical path:** the 70-day path runs through the single-path chain `D2 -> C3 -> B4 -> A3`, which makes it a candidate for buffering or dual-sourcing.

### Mapping Procedure

1. **Define scope:** choose one product family or flow and the focal firm's perspective. Tier numbers are meaningless without both.
2. **Fix the counting convention:** decide between minimum-distance and longest-path tier assignment, and record the choice.
3. **Map tier 1 completely** from purchasing, contract, and spend data.
4. **Collect sub-tier data** through supplier disclosures, BOM-linked supplier lists, certification and audit records, and trade or shipment data where available. Data quality and coverage vary widely by source.
5. **Build the graph:** record firms, sites, materials, and flow edges, and merge duplicate entities that appear under different names.
6. **Compute structure metrics:** depth, tier widths, shared-node counts, coverage ratios, and cumulative lead time.
7. **Prioritize deeper mapping** where criticality, spend, sole-sourcing, regulatory exposure, or long lead time justify the effort.
8. **Refresh periodically,** since supplier relationships and tier positions change.

### Managing Across Tiers

Firms rarely control every tier directly. Common approaches differ in how much influence the focal firm exercises over sub-tiers:

| Approach | Description | Typical use |
| --- | --- | --- |
| Direct control | The focal firm contracts with and audits the sub-tier firm itself | Critical or scarce inputs |
| Directed sourcing | The focal firm nominates or approves sub-tier suppliers that tier-1 must buy from | Qualified materials, safety-critical parts |
| Contractual flow-down | Requirements (quality, compliance, disclosure) are cascaded through tier-1 contracts | Broad compliance coverage |
| Visibility only | Sub-tier firms are mapped and monitored but not directly managed | Lower-criticality inputs |
| Tier collapse | Vertical integration or direct sourcing removes a tier | High-risk or high-margin steps |

```mermaid
flowchart TD
    A["Start: focal firm and product family"] --> B["Map tier-1 suppliers fully"]
    B --> C{"Sub-tier spend, criticality, or regulatory exposure high?"}
    C -- No --> H["Stop: monitor via tier-1 attestations and periodic re-mapping"]
    C -- Yes --> D["Map next tier"]
    D --> E{"Single source, long lead time, or high-risk origin found?"}
    E -- Yes --> F["Escalate: dual-source, directed sourcing, or contractual flow-down"]
    E -- No --> G{"Remaining exposure material?"}
    F --> G
    G -- Yes --> D
    G -- No --> H
```

### Structural Metrics

| Metric | Definition | What it indicates |
| --- | --- | --- |
| Depth $D$ | Maximum tier index | Network length |
| Tier width $w_k$ | Firms at tier $k$ | Breadth and fragmentation |
| Branching factor $b_k$ | $w_{k+1}/w_k$ | Rate of fan-out or fan-in |
| Shared-node count | Firms serving more than one customer in the network | Hidden concentration |
| Coverage ratio $\kappa_k$ | Mapped over estimated firms at tier $k$ | Visibility quality |
| Cumulative lead time | Longest-path sum of edge lead times | Recovery and planning horizon |
| Sole-source share per tier | Fraction of nodes with a single supplier | Fragility |
| Average path length | Mean hop count across all supplier-to-focal paths | Typical depth |

### Horizontal Position of the Focal Firm

The focal firm's position changes which tiers matter most.

- **Near the source** (for example, a miner or grower): the upstream is short, the downstream is long, and the main concerns are customer demand signals, price exposure, and market access.
- **Mid-chain** (for example, an OEM): both directions are substantial, so the firm balances upstream supply risk against downstream demand variability.
- **Near the customer** (for example, a retailer or brand owner): the upstream is deep and often poorly visible, and traceability and compliance dominate.

### Common Pitfalls

- **Mixing perspectives:** counting tiers from different focal firms or products in the same analysis produces inconsistent numbers.
- **Counting a firm once:** a firm may legitimately appear at several tiers via different routes, and collapsing it to one tier hides exposure.
- **Assuming a tree:** real networks are directed graphs with shared nodes, so tree-based size estimates ($b^k$) overstate the number of firms and understate the concentration.
- **Equating contract tier with flow tier:** a supplier contracted directly may physically be several steps removed (for example, a trading intermediary), so decide whether tiers follow contracts or material transformation.
- **Treating tier depth as quality:** more tiers do not automatically mean worse performance, since specialization can improve cost and quality. The risk comes from low visibility and long cumulative lead time.
- **Ignoring supporting members:** logistics and service firms influence lead time and risk even though they are usually excluded from tier counts.
- **One-off mapping:** tier positions change as suppliers are added, dropped, or merged.

**Conclusion**

Horizontal structure, the number of tiers, describes how long a supply network is. Depth determines cumulative lead time, bullwhip amplification, disruption exposure, and how hard the network is to see, while the width of each tier and the focal firm's position shape how those effects play out. A rigorous analysis fixes a focal firm and a tier-counting convention, builds the flow graph, and measures depth, width, shared nodes, coverage, and critical-path lead time, then targets deeper mapping and risk mitigation where sub-tier exposure is material.

**Related Topics**

- Vertical structure and the number of suppliers or customers per tier
- Horizontal position of the focal firm within the network
- Direct, extended, and ultimate supply chain scopes
- Primary members and supporting members of a supply network
- Sub-tier visibility and multi-tier supplier mapping
- Bullwhip effect and information sharing across echelons
- Critical path and cumulative lead time analysis
- Supply network risk propagation and concentration analysis
- Vertical integration and tier collapse strategies
- Multi-tier due diligence and traceability requirements