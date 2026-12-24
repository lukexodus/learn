## Principle of Minimum Differentiation

### Definition and Origin

The **Principle of Minimum Differentiation** states that competing sellers tend to make their products or locations as similar as possible, so that in equilibrium they **cluster together**. In spatial terms, competing facilities (stores, depots, fuel stations) locate **adjacent to one another at the center (median) of the market** rather than spreading out.

The idea comes from Harold Hotelling's 1929 paper "Stability in Competition", which argued that rival firms are drawn toward each other. The name was later popularized by Kenneth Boulding [Unverified: the exact edition of *Economic Analysis* that introduced the term varies by source]. Hotelling illustrated the idea with retail stores, product features (such as the sweetness of a drink), and the positioning of political parties.

**Key Points**

- Clustering arises from a **demand (market-share) effect**: moving toward a rival captures part of the rival's customers.
- The result is **rigorous only under restrictive assumptions**: two firms, fixed prices, inelastic unit demand, one-dimensional space, and no entry.
- It is **not socially efficient**: clustering raises total transport cost relative to a spread-out configuration.
- It **fails** with three firms, elastic demand, or endogenous (flexible) prices.
- The 1975 paper by Eaton and Lipsey, "The Principle of Minimum Differentiation Reconsidered", is the standard critical reassessment.

### Refresher: The Hotelling Linear City Model

The **Hotelling linear city model** places consumers uniformly along a line segment $[0,1]$. Each consumer buys one unit from the seller with the lowest *delivered cost*, meaning the price plus the cost of travelling to the seller. Firms choose locations $a \le b$ on the line. In the version used for the principle below, prices are fixed and identical, so each consumer simply patronizes the **nearest** firm. Equal-distance ties are split equally.

### Formal Statement and Proof

**Setup**

| Element | Specification |
| --- | --- |
| Space | Line $[0,1]$ |
| Consumers | Density $f(x)$ with CDF $F(x)$, each buying exactly one unit |
| Firms | Two firms, A at $a$ and B at $b$ |
| Prices | Fixed and equal, so consumers go to the nearest firm |
| Payoff | Each firm maximizes its market share (revenue is proportional to share) |
| Equilibrium concept | Pure-strategy Nash equilibrium: no firm gains by relocating unilaterally |

**Market shares.** For $a \le b$, the indifferent consumer sits at the midpoint $\hat{x} = \frac{a+b}{2}$. Firm A serves everyone to the left of $\hat{x}$ and firm B everyone to the right:

$$D_A = F\!\left(\tfrac{a+b}{2}\right), \qquad D_B = 1 - F\!\left(\tfrac{a+b}{2}\right)$$

For uniform density, $F(x)=x$, so $D_A = \frac{a+b}{2}$.

**Best responses.** Let $m$ be the median, defined by $F(m) = \tfrac{1}{2}$.

1. If $b > m$: A can locate just left of B, so its share approaches $F(b) > \tfrac{1}{2}$. A's best response is to move to just inside B.
2. If $b < m$: by symmetry, A locates just to the right of B and obtains share close to $1 - F(b) > \tfrac{1}{2}$.
3. If $b = m$: any $a < m$ gives A share $F\!\left(\tfrac{a+m}{2}\right) < \tfrac{1}{2}$, because the midpoint lies below the median. Any $a > m$ is symmetric. Only $a = m$ gives A share $\tfrac{1}{2}$.

**Equilibrium.** The same logic applies to B. The unique pure-strategy Nash equilibrium is:

$$a^* = b^* = m$$

For uniform density, $m = \tfrac{1}{2}$, so both firms sit at the center and each serves half the market.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img" aria-label="Demand effect: a firm relocating toward its rival increases its market share">
<title>Demand Effect of Moving Toward a Rival (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="15" font-family="sans-serif" font-weight="bold" fill="currentColor">Demand Effect of Moving Toward a Rival (svg_diagram)</text>
<text x="60" y="62" font-size="12" font-family="sans-serif" fill="currentColor">Before: A at 0.30, B at 0.70</text>
<line x1="60" y1="110" x2="320" y2="110" stroke="#1f77b4" stroke-width="8" />
<line x1="320" y1="110" x2="580" y2="110" stroke="#d62728" stroke-width="8" />
<circle cx="216" cy="110" r="8" fill="#1f77b4" />
<circle cx="424" cy="110" r="8" fill="#d62728" />
<line x1="320" y1="92" x2="320" y2="128" stroke="currentColor" stroke-width="2" stroke-dasharray="4,3" />
<text x="216" y="90" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">A</text>
<text x="424" y="90" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">B</text>
<text x="320" y="148" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">x-hat = 0.50 (A share 50%)</text>
<text x="60" y="190" font-size="12" font-family="sans-serif" fill="currentColor">After: A relocates to 0.45, B stays at 0.70</text>
<line x1="60" y1="238" x2="359" y2="238" stroke="#1f77b4" stroke-width="8" />
<line x1="359" y1="238" x2="580" y2="238" stroke="#d62728" stroke-width="8" />
<circle cx="294" cy="238" r="8" fill="#1f77b4" />
<circle cx="424" cy="238" r="8" fill="#d62728" />
<line x1="359" y1="220" x2="359" y2="256" stroke="currentColor" stroke-width="2" stroke-dasharray="4,3" />
<text x="294" y="218" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">A</text>
<text x="424" y="218" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">B</text>
<text x="359" y="276" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">x-hat = 0.575 (A share 57.5%)</text>
<text x="320" y="318" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Moving toward B pushes the midpoint toward B, so A gains customers.</text>
</svg>

**Example**

Firms start at $a = 0.30$ and $b = 0.70$ with uniform density, so each has a 50% share. If A moves to $0.45$, the midpoint becomes $\frac{0.45+0.70}{2} = 0.575$ and A's share rises to 57.5%. B then moves toward A in response, and the leapfrogging continues until both firms reach $0.50$.

### Intuition

**Demand effect.** Because customers go to the nearest firm and prices are fixed, a firm has no reason to stay far from its rival. Moving inward only adds customers: those it already had stay (they are still nearer to it than to the rival), and it takes some of the rival's.

**Median-voter analogy.** The same logic drives two-candidate elections on a left-right scale (Black, 1948; Downs, 1957). The median voter is decisive, so both candidates converge to the median position. The Hotelling model and the median voter theorem are mathematically the same fixed-price location game.

```mermaid
flowchart TD
    A["Two firms, fixed prices, nearest-firm purchase"] --> B{"Is a firm better off moving toward its rival?"}
    B -->|"Yes: demand effect only"| C["Firms converge toward the median"]
    C --> D["Equilibrium: both at the median"]
    D --> E["Principle of minimum differentiation"]
    B -->|"No: strategic price effect dominates"| F["Firms spread apart (maximum differentiation)"]
```

### Welfare: Clustering Is Not Efficient

A social planner choosing two facility sites to minimize total consumer transport cost is solving a **$p$-median problem** with $p=2$. The *$p$-median problem* selects $p$ facility sites to minimize total demand-weighted distance. For uniform density the optimum is $(\tfrac14, \tfrac34)$, where each facility sits at the median of its own half of the market.

| Configuration | Mean distance (linear cost $t\,d$) | Mean squared distance (quadratic cost $t\,d^2$) |
| --- | --- | --- |
| Both firms at center $(\tfrac12,\tfrac12)$ | $t/4$ | $t/12$ |
| Social optimum $(\tfrac14,\tfrac34)$ | $t/8$ | $t/48$ |
| Ratio (cluster : optimum) | 2 : 1 | 4 : 1 |

Clustering **doubles** total transport cost under linear travel cost and **quadruples** it under quadratic travel cost. The cluster is a Nash equilibrium but not a cost-minimizing arrangement. Neither firm can unilaterally move to the efficient configuration, because the firm that moved outward would lose customers.

**Key Points**

- Under linear costs, a single facility's optimum is the **median**. Under quadratic costs, it is the **mean (center of gravity)**. The fixed-price equilibrium is always the median, regardless of the cost function.
- With non-uniform density, the median and the mean differ, so the equilibrium need not coincide with the center-of-gravity location.

### When the Principle Holds and When It Fails

| Condition | Result | Source |
| --- | --- | --- |
| 2 firms, fixed prices, inelastic demand | Both at the median (principle holds) | Hotelling (1929); Lerner & Singer (1937) |
| 3 firms, fixed prices | **No pure-strategy equilibrium** | Eaton & Lipsey (1975) |
| 4 firms, fixed prices, uniform density | Two pairs at $\tfrac14$ and $\tfrac34$ | Eaton & Lipsey (1975) |
| 5 firms, fixed prices, uniform density | $\tfrac16,\tfrac16,\tfrac12,\tfrac56,\tfrac56$ | Eaton & Lipsey (1975) |
| Elastic demand | Firms spread out | Smithies (1941) |
| Endogenous prices, linear transport cost | **No pure-strategy equilibrium** | d'Aspremont, Gabszewicz & Thisse (1979) |
| Endogenous prices, quadratic transport cost | **Maximum differentiation** at the ends | d'Aspremont et al. (1979) |
| Circular city | No center, so equal spacing | Salop (1979) |

#### Three Firms: The Squeeze

Suppose three firms cluster at the center with uniform density. Each earns a 1/3 share. If one firm moves slightly left, it captures nearly the entire left half, about 0.495, which exceeds 1/3. So clustering is not an equilibrium. At any non-clustered configuration, the firm in the middle is squeezed between its neighbors and jumps outside, which reopens the same incentive for another firm. The cycle never settles in pure strategies. A mixed-strategy equilibrium exists in which each firm randomizes over the interval $[\tfrac14, \tfrac34]$ (Shaked, 1982).

#### Endogenous Prices: Why Hotelling's Clustering Argument Breaks Down

Hotelling's original analysis also allowed firms to choose prices. The refresher below shows why clustering then fails.

**Refresher: Bertrand competition.** In *Bertrand price competition* with identical products, any firm charging above marginal cost $c$ is undercut by its rival, so equilibrium prices equal $c$ and profits are zero.

If both firms occupy the same location, they sell identical products at that point and Bertrand competition drives profit to zero. Moving apart creates differentiation, so each firm retains some customers even at a higher price. Two opposing forces therefore act on location:

- **Demand effect:** moving toward the rival increases market share and pulls firms together.
- **Strategic (price) effect:** proximity makes the firms closer substitutes and intensifies price competition, which pushes firms apart.

With quadratic transport costs $t(x-\ell)^2$ and distance between firms $\Delta = b-a$, equilibrium profits are:

$$\pi_A^* = \frac{t\,\Delta\,(2+a+b)^2}{18}, \qquad \pi_B^* = \frac{t\,\Delta\,(4-a-b)^2}{18}$$

Both profits go to zero as $\Delta \to 0$, so clustering destroys profit. Here the strategic effect dominates, and the equilibrium is $(a^*,b^*) = (0,1)$.

With **linear** transport costs, the price equilibrium fails to exist when firms are close enough that undercutting becomes profitable. In the symmetric case $a = 1-b$ with $a > \tfrac14$, undercutting yields about $2at > t/2$. The two-stage game then has no pure-strategy subgame-perfect equilibrium (d'Aspremont, Gabszewicz & Thisse, 1979). Hotelling's price analysis was therefore incorrect for firms located close together.

#### Elastic Demand

If consumers stop buying when the delivered cost exceeds their reservation value, firms at the center leave distant consumers unserved. A firm gains by moving outward to serve them, so the equilibrium spreads out (Smithies, 1941).

#### Other Boundary Conditions

- **Non-uniform density:** the equilibrium moves to the median of the density, not the geographic center.
- **Two-dimensional space:** pure-strategy equilibria are generally difficult to obtain for two or more firms (Eaton & Lipsey, 1975), and results depend on the distance metric.
- **Sequential entry and entry costs:** a first mover can pre-empt locations, so outcomes depend on timing and cost structure [Unverified: specific location patterns depend on the model]. These settings are covered in later work such as Prescott & Visscher (1977).
- **Agglomeration economies:** if consumers benefit from comparison shopping, clustering can be profitable for reasons outside the Hotelling price-and-location structure.

### Worked Numerical Examples

#### Example 1: Highway Corridor (Uniform Density)

A 100 km corridor has 10,000 customers spread uniformly. Two depots charge the same fixed price. Customers bear a linear transport cost of $0.20 per km.

**Output**

| Quantity | Value |
| --- | --- |
| Equilibrium locations | Both depots at km 50 |
| Customers per depot | 5,000 |
| Mean customer distance | $L/4 = 25$ km |
| Mean transport cost per customer | $5.00 |
| Total transport cost at equilibrium | $50,000 |
| Social-optimum locations | km 25 and km 75 |
| Mean distance at optimum | $L/8 = 12.5$ km |
| Total transport cost at optimum | $25,000 |
| Efficiency loss from clustering | $25,000 |

At the social optimum, each depot still serves 5,000 customers. However, that configuration is not an equilibrium: if the depot at km 25 moves to km 26, its share rises to $\frac{26+75}{2}\% = 50.5\%$. Individual incentives therefore push the depots to the center.

#### Example 2: Non-Uniform Density

Let customer density be $f(x) = 2x$ on $[0,1]$, so customers concentrate toward $x = 1$. Then $F(x) = x^2$, and the median solves $m^2 = \tfrac12$:

$$m = \frac{1}{\sqrt{2}} \approx 0.707$$

Both firms locate at $0.707$. The center of gravity (the mean) is:

$$\bar{x} = \int_0^1 x \cdot 2x\,dx = \tfrac{2}{3} \approx 0.667$$

The equilibrium is at the **median**, not the center of gravity. To check, suppose A deviates to $0.6$ while B stays at $0.707$. The midpoint is $0.6535$, and A's share is $F(0.6535) = 0.6535^2 \approx 0.427 < 0.5$, so the deviation is unprofitable.

### Python Implementation

The code discretizes the market, computes nearest-firm shares with tie-splitting, runs best-response dynamics for two firms, and shows the three-firm instability. Results are approximate and depend on grid resolution and tie-breaking.

```python
import numpy as np

X = np.linspace(0.0, 1.0, 2001)       # consumer grid (uniform density)
SITES = np.linspace(0.0, 1.0, 101)    # candidate firm locations

def shares(locs):
    """Nearest-firm market shares; ties split equally."""
    locs = np.asarray(locs, dtype=float)
    d = np.abs(X[:, None] - locs[None, :])
    nearest = np.isclose(d, d.min(axis=1, keepdims=True))
    w = nearest / nearest.sum(axis=1, keepdims=True)
    return w.mean(axis=0)

def best_response(i, locs):
    """Location maximizing firm i's share, others fixed (first maximum wins)."""
    best_site, best_share = None, -1.0
    for s in SITES:
        trial = list(locs)
        trial[i] = s
        sh = shares(trial)[i]
        if sh > best_share + 1e-12:
            best_site, best_share = s, sh
    return best_site, best_share

# Two firms: best-response dynamics from spread-out starting points
locs = [0.10, 0.90]
for _ in range(100):
    moved = False
    for i in (0, 1):
        new, _ = best_response(i, locs)
        if abs(new - locs[i]) > 1e-12:
            locs[i] = new
            moved = True
    if not moved:
        break
print("Two firms converge to:", [round(float(v), 3) for v in locs])

# Three firms: is the center cluster stable?
locs3 = [0.5, 0.5, 0.5]
print("Shares at cluster:", np.round(shares(locs3), 3))
site, sh = best_response(0, locs3)
print(f"Firm 0 best response: site={site:.2f}, share={sh:.3f}")
```

**Output** (approximate)

```plaintext
Two firms converge to: [0.5, 0.5]
Shares at cluster: [0.333 0.333 0.333]
Firm 0 best response: site=0.49, share=0.495
```

The two-firm dynamics reach the median. In the three-firm case, a firm that steps just off the cluster raises its share from about 0.333 to about 0.495, which confirms that the cluster is not an equilibrium.

### Logistics and Supply Chain Interpretation

The linear city maps onto several corridor and last-mile settings (the mapping is by analogy rather than an exact specification):

- **Competing depots, truck stops, or fuel stations along a highway:** where prices are fixed or regulated, the model predicts clustering near the demand median.
- **Parcel lockers and pickup points:** customers bear the travel cost, so rival operators with standard tariffs face the same demand effect.
- **Fixed tariffs and price caps:** the model's clustering result applies most directly when prices cannot respond to location.

**Practical lessons**

- Where prices are free to adjust, expect firms to avoid head-to-head clustering, because proximity erodes margins.
- Competitive clustering can raise total transport cost relative to a planner's spread-out layout. This is a rationale for siting rules or public-facility planning.
- The $p$-median benchmark (the "each facility at the median of its own territory" layout) is the reference for judging private location outcomes.
- [Inference] Real networks with road geometry, congestion, capacity limits, and fixed site costs may deviate substantially from the idealized predictions.

### Limitations and Criticisms

- **Fragile equilibrium:** the clustering result needs exactly two firms, fixed prices, and inelastic demand. Three firms or flexible prices overturn it.
- **One-dimensional space:** ignores road networks and two-dimensional geography.
- **Unit demand and full coverage:** real demand responds to price and distance.
- **No entry, capacity, or fixed costs:** the model omits scale economies and service-level decisions.
- **Homogeneous product assumption:** firms differ only in location.
- **Empirical mixed picture:** observed clustering of retailers exists, but is often explained by agglomeration economies and comparison shopping rather than the Hotelling demand effect alone.

**Conclusion**

The Principle of Minimum Differentiation says rivals converge to the median of the market because moving toward a competitor captures its customers. It holds rigorously for two firms with fixed prices and inelastic demand. It breaks down when a third firm enters, when demand is elastic, or when prices respond to location. In those settings the price-competition effect pushes firms apart or prevents a pure-strategy equilibrium from existing. Even where clustering holds, it generally raises total transport cost relative to the planner's $p$-median benchmark. The principle is therefore best treated as a benchmark result about the demand effect, not a general law of competitive location.

**Related Topics**

- Hotelling linear city model with endogenous prices (two-stage location-then-price game)
- Maximum differentiation under quadratic transport costs
- Eaton–Lipsey analysis of $n$-firm equilibria
- Salop circular city model and free-entry equilibrium
- Median voter theorem and spatial voting models
- $p$-Median and $p$-center problems as social-planner benchmarks
- Weber problem and center-of-gravity (centroid) methods
- Spatial price discrimination and delivered pricing
- Competitive facility location (leader–follower and Stackelberg models)
- Agglomeration economies and comparison shopping