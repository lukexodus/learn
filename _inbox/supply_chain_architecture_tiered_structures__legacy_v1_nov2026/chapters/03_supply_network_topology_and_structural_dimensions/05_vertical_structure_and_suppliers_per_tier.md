## Vertical Structure and Suppliers per Tier

### Overview

A supply network can be described along three structural dimensions (a framework associated with Lambert and Cooper, 2000):

- **Horizontal structure:** the number of tiers, meaning how many sequential layers of firms lie between the ultimate source and the ultimate customer. This is the length of the network.
- **Vertical structure:** the number of suppliers (upstream) or customers (downstream) within each tier. This is the breadth of the network, and it is the subject of this topic.
- **Horizontal position of the focal firm:** where the company whose perspective defines the tiers sits between the two endpoints.

A **tier** is a layer of firms at the same relational distance from the focal firm. A tier-1 supplier sells directly to the focal firm, and a tier-2 supplier sells to a tier-1 supplier. The **width** of a tier, written $w_k$, is the number of distinct firms in it. Width determines how concentrated, redundant, and manageable the supply base is at each layer.

**Key Points**

- A **narrow** vertical structure has few firms per tier. It is simple to manage and gives high leverage per supplier, but it carries high concentration and single-point-of-failure risk.
- A **wide** vertical structure has many firms per tier. It gives redundancy and competitive pressure, but it adds coordination, qualification, and monitoring cost.
- Width is measured per tier and per item, not once for the whole network. A firm can be dual-sourced at tier 1 and sole-sourced at tier 3.
- Apparent diversification at tier 1 can hide convergence on a few shared sub-tier firms. Counting suppliers is not enough, so the analysis must also measure sharing and concentration.
- Most of the sourcing question reduces to a trade-off between the cost of carrying more suppliers and the expected loss from disruption.

### Terminology and Conventions

Some sources use "horizontal" and "vertical" the other way around, with vertical meaning the number of tiers. This reference follows the Lambert and Cooper convention below. Check which convention a source uses before comparing figures.

| Term | Meaning here |
| --- | --- |
| Tier width $w_k$ | Number of distinct firms at tier $k$ |
| Fan-in of a firm | Number of direct suppliers that firm has |
| Fan-out of a firm | Number of direct customers that firm has |
| Single sourcing | Buyer chooses one supplier, although others could supply the item |
| Sole sourcing | Only one supplier can supply the item (market or technical constraint) |
| Dual sourcing | Two qualified suppliers share or back up the item |
| Multiple sourcing | Three or more qualified suppliers |
| Sub-tier | Any tier beyond tier 1 |

Single and sole sourcing differ in cause. Single sourcing is a choice and can be reversed, while sole sourcing reflects market structure and is harder to change.

### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 390" width="900" height="390" font-family="sans-serif">
<rect width="900" height="390" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="18" font-weight="bold">Vertical Structure: Narrow vs Wide Tiers (svg_diagram)</text>
<line x1="450" y1="45" x2="450" y2="355" stroke="#bbbbbb" stroke-dasharray="5,5" />
<text x="220" y="62" text-anchor="middle" font-size="14" font-weight="bold">Narrow (w1=1, w2=2, w3=2)</text>
<text x="670" y="62" text-anchor="middle" font-size="14" font-weight="bold">Wide (w1=3, w2=4, w3=5)</text>
<g stroke="#888888" stroke-width="1.5">
<line x1="70" y1="150" x2="170" y2="150" />
<line x1="70" y1="250" x2="170" y2="250" />
<line x1="170" y1="150" x2="270" y2="200" />
<line x1="170" y1="250" x2="270" y2="200" />
<line x1="270" y1="200" x2="370" y2="200" />
<line x1="520" y1="100" x2="620" y2="110" />
<line x1="520" y1="150" x2="620" y2="110" />
<line x1="520" y1="150" x2="620" y2="170" />
<line x1="520" y1="200" x2="620" y2="170" />
<line x1="520" y1="200" x2="620" y2="230" />
<line x1="520" y1="250" x2="620" y2="230" />
<line x1="520" y1="250" x2="620" y2="290" />
<line x1="520" y1="300" x2="620" y2="290" />
<line x1="620" y1="110" x2="720" y2="130" />
<line x1="620" y1="170" x2="720" y2="130" />
<line x1="620" y1="170" x2="720" y2="200" />
<line x1="620" y1="230" x2="720" y2="200" />
<line x1="620" y1="230" x2="720" y2="270" />
<line x1="620" y1="290" x2="720" y2="270" />
<line x1="720" y1="130" x2="820" y2="200" />
<line x1="720" y1="200" x2="820" y2="200" />
<line x1="720" y1="270" x2="820" y2="200" />
</g>
<g stroke="#333333" stroke-width="1.5">
<circle cx="70" cy="150" r="13" fill="#cfe8ff" />
<circle cx="70" cy="250" r="13" fill="#cfe8ff" />
<circle cx="170" cy="150" r="13" fill="#c8f0c8" />
<circle cx="170" cy="250" r="13" fill="#c8f0c8" />
<circle cx="270" cy="200" r="13" fill="#e6d6f5" />
<circle cx="370" cy="200" r="17" fill="#ffe7b3" />
<circle cx="520" cy="100" r="13" fill="#cfe8ff" />
<circle cx="520" cy="150" r="13" fill="#cfe8ff" />
<circle cx="520" cy="200" r="13" fill="#cfe8ff" />
<circle cx="520" cy="250" r="13" fill="#cfe8ff" />
<circle cx="520" cy="300" r="13" fill="#cfe8ff" />
<circle cx="620" cy="110" r="13" fill="#c8f0c8" />
<circle cx="620" cy="170" r="13" fill="#c8f0c8" />
<circle cx="620" cy="230" r="13" fill="#c8f0c8" />
<circle cx="620" cy="290" r="13" fill="#c8f0c8" />
<circle cx="720" cy="130" r="13" fill="#e6d6f5" />
<circle cx="720" cy="200" r="13" fill="#e6d6f5" />
<circle cx="720" cy="270" r="13" fill="#e6d6f5" />
<circle cx="820" cy="200" r="17" fill="#ffe7b3" />
</g>
<g font-size="12" text-anchor="middle">
<text x="70" y="335">Tier 3</text>
<text x="170" y="335">Tier 2</text>
<text x="270" y="335">Tier 1</text>
<text x="370" y="335" font-weight="bold">Focal</text>
<text x="520" y="335">Tier 3</text>
<text x="620" y="335">Tier 2</text>
<text x="720" y="335">Tier 1</text>
<text x="820" y="335" font-weight="bold">Focal</text>
<text x="70" y="352">w = 2</text>
<text x="170" y="352">w = 2</text>
<text x="270" y="352">w = 1</text>
<text x="520" y="352">w = 5</text>
<text x="620" y="352">w = 4</text>
<text x="720" y="352">w = 3</text>
<text x="450" y="378">Material flows left to right. Vertical structure is the count of firms per tier.</text>
</g>
</svg>

### Formal Model

Model the network as a directed graph $G = (V, E)$ in which an edge $(u, v)$ means firm $u$ supplies firm $v$. Let $f$ be the focal firm. The **tier** of an upstream firm $v$ is its shortest upstream hop distance from $f$, written $t(v)$. The depth of the network is $D = \max_v t(v)$.

**Tier width and width profile**

$$w_k = \left| \{ v : t(v) = k \} \right|, \qquad W = [w_0, w_1, \dots, w_D], \quad w_0 = 1$$

**Supplier base size**

$$N = \sum_{k=1}^{D} w_k$$

**Fan-in and sharing.** Let $e_k$ be the number of supply edges running from tier $k+1$ firms to tier $k$ firms. Define the average number of suppliers per tier-$k$ firm and the average number of customers per tier-$(k+1)$ firm:

$$\bar{d}_k = \frac{e_k}{w_k}, \qquad \bar{c}_{k+1} = \frac{e_k}{w_{k+1}}$$

Dividing one by the other gives an exact identity for the **branching factor**:

$$b_k = \frac{w_{k+1}}{w_k} = \frac{\bar{d}_k}{\bar{c}_{k+1}}$$

The width grows when firms have many suppliers ($\bar{d}_k$ large) and shrinks when suppliers are shared across customers ($\bar{c}_{k+1}$ large). In a pure tree, every supplier serves exactly one customer, so $\bar{c}_{k+1} = 1$ and $w_{k+1} = w_k \bar{d}_k$. Real networks have $\bar{c}_{k+1} > 1$ at some tiers, which is why tree-based size estimates overstate the number of firms and understate concentration.

**Concentration within a sourcing relationship.** For a customer with $n$ suppliers holding volume shares $s_1, \dots, s_n$ (summing to 1), the Herfindahl-Hirschman Index (HHI) and the effective number of suppliers are:

$$H = \sum_{i=1}^{n} s_i^{2}, \qquad n_{\text{eff}} = \frac{1}{H}$$

The normalized form removes the dependence on $n$:

$$H^{*} = \frac{H - 1/n}{1 - 1/n}$$

With equal shares, $n_{\text{eff}} = n$. With unequal shares, $n_{\text{eff}} < n$.

**Example**

Shares of 0.5, 0.3, and 0.2 give $H = 0.25 + 0.09 + 0.04 = 0.38$, so $n_{\text{eff}} = 1/0.38 \approx 2.63$ and $H^{*} \approx 0.07$. The customer nominally has 3 suppliers but behaves like about 2.6 equal ones.

**Sole-source share of a tier**

$$\phi_k = \frac{\left| \{ v : t(v) = k,\ \text{fan-in}(v) = 1 \} \right|}{\left| \{ v : t(v) = k,\ \text{fan-in}(v) \ge 1 \} \right|}$$

Only firms that have suppliers are counted. Raw-material producers with no upstream suppliers are excluded from the denominator.

**Redundancy as vertex connectivity.** Let $\kappa(r, f)$ be the maximum number of internally node-disjoint supply paths from a source firm $r$ to the focal firm. By Menger's theorem, this equals the minimum number of intermediate firms whose removal cuts all supply from $r$ to $f$. A value of $\kappa = 1$ means a single point of failure exists somewhere on the route, even if every individual tier looks wide.

### Width Profile Archetypes

| Profile | Width pattern | Typical cause | Main implication |
| --- | --- | --- | --- |
| Expanding (fan-out) | $w_k$ rises with $k$ | Assembly of many parts, little sharing | Large supplier base, heavy monitoring burden |
| Diamond | Rises, then falls toward raw materials | Many component makers sharing a few material processors | Visible breadth at the middle hides concentration upstream |
| Hourglass (chokepoint) | A tier narrower than both neighbors | Specialized process, scale economies, scarce resource | A single tier concentrates systemic risk |
| Narrow and uniform | $w_k$ small and flat | Vertical integration, captive suppliers, strategic partnerships | Simple coordination, low redundancy |

A tier $k$ is a **chokepoint tier** when:

$$w_k < \min(w_{k-1},\, w_{k+1})$$

Whether a chokepoint is dangerous depends on substitutability, capacity, and geography, so the width alone is only a screening signal.

### Determinants of Tier Width

| Driver | Effect on width | Reasoning |
| --- | --- | --- |
| Product modularity and BOM breadth | Increases | More distinct components need more specialized suppliers |
| Commodity vs specialized inputs | Commodities widen, specialties narrow | Many firms can make standard goods, few can make qualified or patented items |
| Qualification and switching cost | Decreases | High cost of approving a supplier discourages carrying many |
| Risk strategy | Increases | Dual or multiple sourcing is a deliberate hedge |
| Purchasing consolidation | Decreases | Volume leverage and lower administration push toward fewer suppliers |
| Capacity per supplier | Varies | Small suppliers force more of them, large ones allow fewer |
| Geography, local-content and market-access rules | Increases | Regional supply may be required in each market |
| Industry concentration upstream | Decreases | A few producers may hold most capacity (for example, specialized processing steps) |
| Regulation and certification | Varies | Can limit the approved list or require multiple approved sources |

### Sourcing Strategies and the Number of Suppliers

| Strategy | Typical suppliers per item | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Single sourcing | 1 | Volume leverage, deep collaboration, low administration | Full exposure to one supplier's failure |
| Dual sourcing | 2 | Backup capability, price tension, moderate cost | Split volume, duplicated qualification |
| Multiple sourcing | 3 or more | Resilience, competitive bidding | Lower leverage, high coordination cost |
| Primary plus backup | 1 active, 1 qualified idle | Low cost with a recovery option | Backup may be slow or unproven when needed |
| Regional or portfolio sourcing | Several, by region or product | Hedges regional and demand risk | Complexity, inconsistent quality |

**Kraljic-style positioning.** The Kraljic matrix (Kraljic, 1983) classifies purchased items by profit impact and supply risk. A common mapping to supplier count is shown below. The suggested counts are rules of thumb [Inference] and should be adapted to the item.

| Item class | Profit impact | Supply risk | Typical posture on number of suppliers |
| --- | --- | --- | --- |
| Strategic | High | High | Few close partners, with qualified backup where possible |
| Leverage | High | Low | Several competing suppliers, use volume for price |
| Bottleneck | Low | High | Secure supply, qualify alternatives, hold buffer stock |
| Non-critical | Low | Low | Consolidate, simplify, automate ordering |

### Quantitative Effects of Width

#### Parallel Redundancy

If an item is sourced from $m$ suppliers and each fails independently over the period with probability $p_j$, the stage fails only if all fail:

$$P_{\text{stage fail}} = \prod_{j=1}^{m} p_j$$

With $p = 0.05$: one supplier gives 0.05, two give 0.0025, and three give 0.000125.

#### Capacity Requirements (k-out-of-m)

If at least $r$ of $m$ equal suppliers must be available to meet demand, and each is available with probability $a$:

$$P_{\text{ok}} = \sum_{j=r}^{m} \binom{m}{j} a^{j} (1-a)^{m-j}$$

**Example**

With $m = 3$, $r = 2$, and $a = 0.95$:

$$P_{\text{ok}} = 3(0.95)^2(0.05) + (0.95)^3 = 0.135375 + 0.857375 = 0.99275$$

So three suppliers, any two of which can cover demand, achieve about 99.3% availability.

#### Correlated Failures

Independence is often violated, because suppliers share regions, sub-tier inputs, or logistics routes. The **beta-factor model** from reliability engineering is a standard approximation. A fraction $\beta$ of each supplier's failures is a common-cause failure that takes out all suppliers together, and the rest is independent. For small $p$:

$$P_{\text{all fail}} \approx \beta p + \left( (1-\beta)\, p \right)^{m}$$

**Example**

With $m = 2$, $p = 0.05$, and $\beta = 0.2$:

$$P_{\text{all fail}} \approx 0.2 \times 0.05 + (0.8 \times 0.05)^2 = 0.01 + 0.0016 = 0.0116$$

This is more than four times the independent estimate of 0.0025. A modest common-cause share erases much of the apparent benefit of adding a second supplier, which is why supplier independence matters as much as supplier count.

#### Volume at Risk Under an Equal Split

If volume is split equally among $n$ suppliers that each fail independently with probability $p$, the fraction of volume lost is $X = B/n$ with $B \sim \text{Binomial}(n, p)$:

$$E[X] = p, \qquad \mathrm{Var}(X) = \frac{p(1-p)}{n}$$

Splitting does not change the expected loss. It reduces the spread of outcomes.

**Example**

With $p = 0.05$:

| Suppliers $n$ | $E[X]$ | $\mathrm{Var}(X)$ | Std. dev. | Probability of losing at least half the volume |
| --- | --- | --- | --- | --- |
| 1 | 0.05 | 0.0475 | 0.218 | 5.00% (all volume lost) |
| 4 | 0.05 | 0.011875 | 0.109 | 1.40% |

For $n = 4$, losing at least half the volume means at least 2 of 4 suppliers fail: $1 - 0.95^4 - 4(0.05)(0.95)^3 \approx 0.0140$.

#### Cost Trade-off

Let $F$ be the annual cost of carrying one supplier, $L$ the loss if the stage fails completely, and suppose splitting volume raises the unit price by a small percentage per additional supplier. The expected annual cost is:

$$C(m) = \text{Purchase}(m) + mF + L\,p^{m}$$

**Example**

Assume 100,000 units per year at a base price of $10, a price increase of 2% per additional supplier, $F = \$40{,}000$, $L = \$2{,}000{,}000$, and $p = 0.05$ with independent failures.

| Suppliers $m$ | Purchase cost | Management cost | Expected disruption loss | Total |
| --- | --- | --- | --- | --- |
| 1 | $1,000,000 | $40,000 | $100,000 | $1,140,000 |
| 2 | $1,020,000 | $80,000 | $5,000 | $1,105,000 |
| 3 | $1,040,000 | $120,000 | $250 | $1,160,250 |
| 4 | $1,060,000 | $160,000 | $12.50 | $1,220,012.50 |

**Output**

The minimum expected cost occurs at $m = 2$. Beyond two suppliers, the added carrying and price cost exceeds the shrinking expected loss. All figures are illustrative, and the optimum shifts with the loss size, failure correlation, and the true cost of qualifying and managing each supplier [Inference].

### Customer-Side Vertical Structure

The same dimension applies downstream. The number of customers per tier determines customer concentration, demand variability, and bargaining power.

- A narrow customer base (few large customers) raises dependence on a small number of buyers and exposes the focal firm to their order patterns.
- A wide customer base spreads demand risk and tends to smooth aggregate demand. It also increases the number of channels and service obligations.
- Concentration can be measured with the same $H$ and $n_{\text{eff}}$ applied to revenue shares across customers.

### Worked Example

The Python script below builds a four-tier supplier network from an edge list that records each supplier's share of its customer's input volume. It computes the width profile, the sharing-adjusted branching factor, sole-sourced firms per tier, effective supplier counts, shared nodes, and the share of the focal firm's input volume that depends on each sub-tier firm.

```python
from collections import defaultdict, deque

FOCAL = "OEM"
EDGES = [  # (supplier, customer, share of the customer's input volume)
    ("A1", "OEM", 0.5), ("A2", "OEM", 0.3), ("A3", "OEM", 0.2),
    ("B1", "A1", 0.6), ("B2", "A1", 0.4),
    ("B2", "A2", 0.5), ("B3", "A2", 0.5),
    ("B4", "A3", 1.0),
    ("C1", "B1", 1.0),
    ("C1", "B2", 0.7), ("C2", "B2", 0.3),
    ("C2", "B3", 1.0),
    ("C3", "B4", 1.0),
    ("D1", "C1", 1.0), ("D1", "C2", 1.0),
    ("D2", "C3", 1.0),
]

suppliers_of = defaultdict(dict)
customers_of = defaultdict(list)
for s, c, share in EDGES:
    suppliers_of[c][s] = share
    customers_of[s].append(c)

# Tier assignment by breadth-first search (shortest upstream hop distance)
tier = {FOCAL: 0}
queue = deque([FOCAL])
while queue:
    node = queue.popleft()
    for s in suppliers_of[node]:
        if s not in tier:
            tier[s] = tier[node] + 1
            queue.append(s)

depth = max(tier.values())
w = [sum(1 for t in tier.values() if t == k) for k in range(depth + 1)]
print(f"Width profile w_0..w_{depth}: {w}")

# Edge counts between tiers and sharing-adjusted branching
print("k  w_k  w_k+1  e_k  avg_fan_in  avg_customers  branching")
for k in range(depth):
    e_k = sum(1 for s, c, _ in EDGES if tier[s] == k + 1 and tier[c] == k)
    d_bar = e_k / w[k]
    c_bar = e_k / w[k + 1]
    print(f"{k}  {w[k]:>3}  {w[k+1]:>5}  {e_k:>3}  {d_bar:>10.2f}  {c_bar:>13.2f}  {w[k+1]/w[k]:>9.2f}")

# Sole-sourced firms by tier (only firms that have suppliers)
print("\nSole-sourced firms by tier (firms with suppliers only):")
for k in range(depth):
    firms = sorted(n for n, t in tier.items() if t == k and suppliers_of[n])
    sole = [n for n in firms if len(suppliers_of[n]) == 1]
    print(f"  tier {k}: {len(sole)} of {len(firms)} {sole}")

# Effective number of suppliers (inverse Herfindahl-Hirschman index)
def effective_suppliers(node):
    hhi = sum(share ** 2 for share in suppliers_of[node].values())
    return hhi, 1 / hhi

for node in (FOCAL, "A1", "B2"):
    hhi, n_eff = effective_suppliers(node)
    print(f"{node}: suppliers={len(suppliers_of[node])} HHI={hhi:.2f} effective={n_eff:.2f}")

# Shared nodes: suppliers that serve more than one customer
shared = sorted(n for n, cs in customers_of.items() if len(cs) > 1)
print(f"\nShared nodes (more than one customer): {shared}")

def tier1_reach(node):
    """Tier-1 firms that this node ultimately feeds."""
    seen, stack, reach = set(), [node], set()
    while stack:
        n = stack.pop()
        if n in seen:
            continue
        seen.add(n)
        if tier[n] == 1:
            reach.add(n)
        stack.extend(customers_of[n])
    return reach

exposure = {}
for n, t in tier.items():
    if t >= 2:
        exposure[n] = sum(suppliers_of[FOCAL][a] for a in tier1_reach(n))

print("Top sub-tier exposure (share of OEM input volume that depends on the node):")
for n, x in sorted(exposure.items(), key=lambda kv: (-kv[1], kv[0]))[:5]:
    print(f"  {n} (tier {tier[n]}): {x:.2f}")
```

**Output**

```text
Width profile w_0..w_4: [1, 3, 4, 3, 2]
k  w_k  w_k+1  e_k  avg_fan_in  avg_customers  branching
0    1      3    3        3.00           1.00       3.00
1    3      4    5        1.67           1.25       1.33
2    4      3    5        1.25           1.67       0.75
3    3      2    3        1.00           1.50       0.67

Sole-sourced firms by tier (firms with suppliers only):
  tier 0: 0 of 1 []
  tier 1: 1 of 3 ['A3']
  tier 2: 3 of 4 ['B1', 'B3', 'B4']
  tier 3: 3 of 3 ['C1', 'C2', 'C3']
OEM: suppliers=3 HHI=0.38 effective=2.63
A1: suppliers=2 HHI=0.52 effective=1.92
B2: suppliers=2 HHI=0.58 effective=1.72

Shared nodes (more than one customer): ['B2', 'C1', 'C2', 'D1']
Top sub-tier exposure (share of OEM input volume that depends on the node):
  B2 (tier 2): 0.80
  C1 (tier 3): 0.80
  C2 (tier 3): 0.80
  D1 (tier 4): 0.80
  B1 (tier 2): 0.50
```

**Interpretation**

- **Diamond profile:** the widths 1, 3, 4, 3, 2 peak at tier 2 and then narrow. The branching factor falls below 1 beyond tier 2 because upstream suppliers serve 1.67 and 1.50 customers on average, so the network converges toward a few raw-material sources.
- **Diversification fades with depth:** the focal firm has an effective supplier count of 2.63 at tier 1, but 7 of the 11 firms that have suppliers are sole-sourced, and every tier-3 firm depends on a single tier-4 supplier.
- **Hidden concentration:** `D1` is a tier-4 raw-material source that appears in no tier-1 contract, yet it feeds `C1` and `C2` and through them reaches `A1` and `A2`. A `D1` failure endangers 80% of the focal firm's input volume.
- **Redundancy check:** from `D1` to the focal firm there are two node-disjoint paths (`D1 -> C1 -> B1 -> A1` and `D1 -> C2 -> B3 -> A2`), so $\kappa = 2$ even though `D1` is one firm. From `D2` there is only one path through `C3`, `B4`, and `A3`, so $\kappa = 1$.

### Decision Process for Setting Supplier Count

```mermaid
flowchart TD
    S["Start: purchased item or tier relationship"] --> A{"Can multiple suppliers technically supply it?"}
    A -- No --> SOLE["Sole source: secure supply, buffer stock, long-term agreement, seek alternates"]
    A -- Yes --> B{"High supply risk or high profit impact?"}
    B -- "Low risk, low impact" --> NC["Non-critical: consolidate to few suppliers, simplify ordering"]
    B -- "High impact, low risk" --> LEV["Leverage: several competing suppliers, volume bidding"]
    B -- "High risk" --> C{"Switching or qualification cost very high?"}
    C -- Yes --> PB["Primary supplier plus qualified backup, periodic test orders"]
    C -- No --> DM["Dual or multiple sourcing, check independence of suppliers"]
    PB --> V["Verify sub-tier overlap and shared nodes"]
    DM --> V
    LEV --> V
    V --> D{"Shared sub-tier node or common region found?"}
    D -- Yes --> R["Treat as one effective supplier, diversify the shared tier or add buffer"]
    D -- No --> OK["Accept width, monitor metrics"]
```

### Structural Metrics

| Metric | Definition | What it indicates |
| --- | --- | --- |
| Tier width $w_k$ | Firms at tier $k$ | Breadth of the supply base per layer |
| Average fan-in $\bar{d}_k$ | $e_k / w_k$ | Typical number of suppliers per firm |
| Average fan-out $\bar{c}_{k+1}$ | $e_k / w_{k+1}$ | Degree of supplier sharing |
| Branching factor $b_k$ | $w_{k+1}/w_k = \bar{d}_k/\bar{c}_{k+1}$ | Whether the network fans out or converges |
| Sole-source share $\phi_k$ | Share of tier-$k$ firms with one supplier | Fragility of each tier |
| Effective suppliers $n_{\text{eff}}$ | $1/H$ | Real diversification under unequal shares |
| Shared-node count | Suppliers with more than one customer | Hidden concentration |
| Sub-tier exposure | Share of focal input volume dependent on a node | Systemic importance of a sub-tier firm |
| Vertex connectivity $\kappa$ | Node-disjoint paths from a source to the focal firm | Redundancy of a supply route |
| Coverage ratio | Mapped firms divided by estimated true firms at a tier | Reliability of the width figures themselves |

### Mapping Procedure

1. **Define scope:** choose one product family and one focal firm. Width is meaningless without both.
2. **Fix the tier convention:** use shortest-path tier assignment or longest-path assignment, and record the choice.
3. **Capture volume shares per edge,** not just the existence of a relationship, so concentration can be computed.
4. **Map tier 1 completely,** then extend into sub-tiers where spend, criticality, or regulatory exposure is high.
5. **Merge duplicate entities** that appear under different names or sites, since duplication inflates width and hides sharing.
6. **Compute widths, branching, sole-source shares, effective supplier counts, and shared nodes.**
7. **Test independence:** check whether apparently separate suppliers share sub-tier inputs, regions, or logistics routes.
8. **Choose sourcing postures per item** using item criticality and the quantitative trade-off, then refresh the map periodically.

### Common Pitfalls

- **Counting names instead of independent sources:** two tier-1 suppliers that buy from the same tier-3 firm are not independent.
- **Reading tier 1 as the whole picture:** a wide tier 1 can sit on a very narrow tier 3.
- **Ignoring volume shares:** a nominal 3-supplier arrangement with a 90% share behaves close to single sourcing.
- **Assuming tree structure:** the estimate $N \approx \sum b^k$ overstates the number of firms when suppliers are shared.
- **Averaging across items:** width differs by item, so a network-wide average hides the sole-sourced critical components.
- **Treating more suppliers as always safer:** extra suppliers add cost and complexity, and the benefit shrinks quickly when failures are correlated.
- **Treating a qualified backup as live capacity:** a backup that has never shipped may not meet volume or quality targets when needed. Actual behavior varies by supplier and item.
- **Static snapshots:** supplier relationships and shares change, so metrics can drift between mapping cycles.

**Conclusion**

Vertical structure describes how wide each tier of a supply network is. Width, sourcing strategy, and supplier independence together determine how concentrated and resilient the network is. A rigorous analysis measures width per tier and per item, uses volume shares to compute effective supplier counts, and checks sharing across tiers to find hidden single points of failure. It then sets the number of suppliers by comparing the expected cost of disruption with the cost of carrying and managing additional suppliers.

**Related Topics**

- Horizontal structure and the number of tiers
- Horizontal position of the focal firm within the network
- Single, dual, and multiple sourcing strategies
- Supplier concentration measures (HHI, effective supplier count)
- Kraljic portfolio matrix and category sourcing strategy
- Sub-tier visibility and multi-tier supplier mapping
- Common-cause failures and supplier independence analysis
- Network connectivity, Menger's theorem, and single points of failure
- Customer concentration and demand-side network structure
- Supplier qualification, switching costs, and total cost of ownership