## Hotelling Linear City Model

### Overview

The **Hotelling Linear City Model** is a foundational model of spatial competition. Consumers are spread along a line (a street, highway corridor, or rail line) and buy from the seller that gives the lowest *delivered cost*, which is the sum of the price and the transport (travel) cost. Two or more firms choose **where to locate** and, in richer versions, **what price to charge**. The model shows how location choice, price competition, and consumer transport costs interact. This is the core of competitive facility location, in contrast to single-firm models that minimize total cost.

**Key Points**

- Firms compete both in space (location) and in price.
- Consumers choose the seller with the lowest *price + transport cost*.
- Results depend strongly on the transport cost function (linear vs. quadratic) and on whether prices are fixed or endogenous.
- The "principle of minimum differentiation" (firms cluster at the center) holds only under restrictive assumptions.
- Competitive equilibrium locations are generally **not socially optimal**.

### Historical Background

| Year | Contributor | Contribution |
| --- | --- | --- |
| 1929 | Harold Hotelling | Introduced the linear city and argued firms cluster at the center ("minimum differentiation") |
| 1937 | Lerner & Singer | Analyzed spatial competition with fixed prices and the median location |
| 1941 | Smithies | Showed that elastic demand weakens the tendency to cluster |
| 1975 | Eaton & Lipsey | Showed that with three firms (fixed prices) no pure-strategy location equilibrium exists |
| 1979 | d'Aspremont, Gabszewicz & Thisse | Showed Hotelling's original price-and-location equilibrium does not exist under linear transport costs; with quadratic costs the equilibrium shows *maximum* differentiation |
| 1979 | Salop | Introduced the circular city (no endpoints) |
| 1987 | Osborne & Pitchik | Found a mixed-strategy price equilibrium for the linear-cost model |

### Model Assumptions

| Element | Standard specification |
| --- | --- |
| Space | Line segment $[0,1]$ |
| Consumers | Uniformly distributed with density 1; each buys one unit |
| Firms | Two firms, A and B, at locations $a$ and $b$ with $0 \le a \le b \le 1$ |
| Costs | Constant marginal cost $c$ (often normalized to 0), no fixed cost |
| Pricing | *Mill pricing*: each firm posts one price $p_i$ at its facility, and the consumer pays the transport cost |
| Transport cost | Linear: $t\,|x - \ell|$, or quadratic: $t\,(x - \ell)^2$, where $\ell$ is the firm's location |
| Reservation value | $v$ large enough that the market is fully covered |
| Timing | Stage 1: firms choose locations simultaneously. Stage 2: firms observe locations and choose prices simultaneously |

The solution concept is **subgame-perfect Nash equilibrium (SPNE)**, solved by backward induction. A *Nash equilibrium* is a strategy profile where no player gains by deviating unilaterally. *Subgame-perfect* means this holds in every stage of the game.

### Consumer Choice and the Indifferent Consumer

A consumer at $x$ buying from A pays $p_A + \tau(|x-a|)$, where $\tau(\cdot)$ is the transport cost function. When $a \le x \le b$, the **indifferent consumer** $\hat{x}$ satisfies:

$$p_A + \tau(\hat{x} - a) = p_B + \tau(b - \hat{x})$$

For **linear** costs:

$$\hat{x} = \frac{a+b}{2} + \frac{p_B - p_A}{2t}$$

For **quadratic** costs:

$$\hat{x} = \frac{a+b}{2} + \frac{p_B - p_A}{2t\,(b-a)}$$

Firm A serves $[0,\hat{x}]$ with demand $D_A = \hat{x}$, and firm B serves $[\hat{x},1]$ with demand $D_B = 1-\hat{x}$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" role="img" aria-label="Delivered price schedules of two firms and the indifferent consumer">
<title>Delivered Price Schedules and the Indifferent Consumer (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="15" font-family="sans-serif" font-weight="bold" fill="currentColor">Delivered Price Schedules and the Indifferent Consumer (svg_diagram)</text>
<text x="60" y="48" font-size="12" font-family="sans-serif" fill="currentColor">Delivered price = p + transport cost</text>
<line x1="60" y1="250" x2="580" y2="250" stroke="currentColor" stroke-width="2" />
<text x="60" y="270" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">0</text>
<text x="580" y="270" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">1</text>
<polyline points="60,67 164,150 320,25" fill="none" stroke="#1f77b4" stroke-width="2.5" />
<polyline points="320,25 476,150 580,67" fill="none" stroke="#d62728" stroke-width="2.5" />
<line x1="320" y1="25" x2="320" y2="250" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<circle cx="164" cy="250" r="6" fill="#1f77b4" />
<circle cx="476" cy="250" r="6" fill="#d62728" />
<text x="164" y="292" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Firm A at a</text>
<text x="476" y="292" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Firm B at b</text>
<text x="164" y="172" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#1f77b4">p_A</text>
<text x="476" y="172" text-anchor="middle" font-size="12" font-family="sans-serif" fill="#d62728">p_B</text>
<text x="326" y="240" font-size="12" font-family="sans-serif" fill="currentColor">x-hat (indifferent)</text>
<text x="110" y="232" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">buys from A</text>
<text x="530" y="232" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">buys from B</text>
</svg>

### Game Structure

```mermaid
flowchart TD
    S1["Stage 1: Firms choose locations a and b"] --> S2["Stage 2: Firms observe a, b and choose prices pA, pB"]
    S2 --> C["Consumers compare price + transport cost"]
    C --> D["Demand split at indifferent consumer x-hat"]
    D --> P["Profits: pi_i = (p_i - c) x D_i"]
    P -.->|"Backward induction: anticipate stage 2 prices when choosing locations"| S1
```

### Case 1: Fixed Prices (Location Game Only)

Assume both firms charge the same exogenous price, so only locations matter and each consumer simply patronizes the nearer firm. With $a \le b$, firm A's market share is:

$$D_A = \frac{a+b}{2}, \qquad D_B = 1 - \frac{a+b}{2}$$

**Best-response logic:**

- If $b > 1/2$, A's best response is to locate *just to the left* of B, capturing nearly everything left of $b$ (share $\approx b > 1/2$).
- If $b < 1/2$, A moves just to the right of B.
- If $b = 1/2$, A's best response is also $1/2$.

The unique pure-strategy Nash equilibrium is $a = b = 1/2$, the **median** of the consumer distribution. This is the **median-voter result**. With a non-uniform density $f(x)$, the equilibrium location is the median of $f$.

**Example**

Firms sit at $a = 0.2$ and $b = 0.7$, so A's share is $0.45$. A relocates to $0.69$ and gains share $0.695$. B then leapfrogs back toward A, and the process converges to $(0.5, 0.5)$.

**Fragility of the result**

- **Three firms:** no pure-strategy equilibrium exists (Eaton & Lipsey, 1975). The outer firms squeeze the middle one, which then jumps outside, and so on.
- **Four or more firms:** pure-strategy equilibria generally exist. For uniform density, four firms pair up at $1/4$ and $3/4$.
- **Elastic demand** (Smithies, 1941): firms at the center leave distant consumers unserved or poorly served, so firms spread out.

### Case 2: Linear Transport Costs (Two-Stage Game)

With cost $t|x-\ell|$ and zero marginal cost, the interior profit functions $\pi_A = p_A\hat{x}$ and $\pi_B = p_B(1-\hat{x})$ give the first-order conditions:

$$p_A = \frac{p_B + t(a+b)}{2}, \qquad p_B = \frac{p_A + t(2-a-b)}{2}$$

Solving yields:

$$p_A^* = \frac{t(2+a+b)}{3}, \qquad p_B^* = \frac{t(4-a-b)}{3}$$

Equilibrium demand and profit are:

$$\hat{x}^* = \frac{2+a+b}{6}, \qquad \pi_A^* = \frac{t(2+a+b)^2}{18}$$

**Existence problem.** These prices are an equilibrium only if neither firm profits from **undercutting** to capture the entire market. Take the symmetric case $a = 1-b$:

- Candidate equilibrium: $p^* = t$, profit $t/2$ each.
- A's undercutting price, just low enough to win the consumer at B's location, is $2at$, which earns almost $2at$ on the full market.
- Undercutting is profitable if $2at > t/2$, i.e. if $a > 1/4$.

A pure-strategy price equilibrium therefore exists only if firms are far enough apart (in the symmetric case, $a \le 1/4$). Within that region, $\pi_A^*$ **increases** in $a$, so each firm wants to move toward the center, which pushes the pair into the region where no price equilibrium exists.

**Conclusion (d'Aspremont, Gabszewicz & Thisse, 1979):** the two-stage game with linear transport costs has **no pure-strategy subgame-perfect equilibrium**. Hotelling's original claim of stable central clustering is not valid. A mixed-strategy equilibrium exists (Osborne & Pitchik, 1987), with firms locating at roughly $0.27$ and $0.73$ in the standard specification [Unverified: exact values depend on the model specification].

### Case 3: Quadratic Transport Costs (d'Aspremont et al.)

With cost $t(x-\ell)^2$ and marginal cost $c$, let $\Delta = b - a$.

**Stage 2 (prices).** First-order conditions:

$$2p_A = p_B + c + t\Delta(a+b), \qquad 2p_B = p_A + c + t\Delta(2-a-b)$$

Solution:

$$p_A^* = c + \frac{t\Delta(2+a+b)}{3}, \qquad p_B^* = c + \frac{t\Delta(4-a-b)}{3}$$

The resulting demand and profits are:

$$\hat{x}^* = \frac{2+a+b}{6}$$



$$\pi_A^* = \frac{t\Delta(2+a+b)^2}{18}, \qquad \pi_B^* = \frac{t\Delta(4-a-b)^2}{18}$$

Because quadratic costs make the consumer's response to price smooth, a unique price equilibrium exists for every pair $a < b$.

**Stage 1 (locations).** Differentiate A's profit with $\Delta = b - a$:

$$\frac{\partial \pi_A^*}{\partial a} = \frac{t(2+a+b)}{18}\,\big(b - 3a - 2\big)$$

Since $b \le 1$ and $a \ge 0$, we have $b - 3a - 2 < 0$ always. A's profit **decreases** as it moves toward B, so A moves to $a = 0$. By symmetry, B moves to $b = 1$.

**Equilibrium:** $(a^*, b^*) = (0, 1)$, **maximum differentiation**, with $p^* = c + t$, $\hat{x}^* = 1/2$, and $\pi^* = t/2$ per firm.

**Two opposing forces:**

- **Demand (market-share) effect:** moving toward the rival captures more customers. This pulls firms together.
- **Strategic (price-competition) effect:** proximity makes products closer substitutes and intensifies price competition. This pushes firms apart.

Under quadratic costs the strategic effect dominates.

**Full-coverage condition:** the consumer at the midpoint pays $c + t + t/4$, so the model requires $v \ge c + \tfrac{5t}{4}$.

### Welfare Analysis and Link to Facility Location Theory

A social planner minimizes total transport cost over consumers given two facilities, which is a **$p$-median problem** with $p=2$. The *$p$-median problem* chooses $p$ facility sites to minimize total demand-weighted distance. A related concept is the **center of gravity** (centroid) approach, which places a facility at the demand-weighted mean, the minimizer of total *squared* distance.

| Configuration | Mean transport cost, linear | Mean transport cost, quadratic |
| --- | --- | --- |
| Both at center $(1/2, 1/2)$ | $t/4$ | $t/12$ |
| Competitive equilibrium $(0, 1)$ (quadratic case) | $t/4$ | $t/12$ |
| Social optimum $(1/4, 3/4)$ | $t/8$ | $t/48$ |

**Key links to classical location theory:**

- Under **linear** costs, the single-facility optimum is the **median**, which is also the fixed-price Hotelling equilibrium. Under **quadratic** costs, the single-facility optimum is the **mean (center of gravity)**.
- The social optimum for two facilities places each at the median of its own half of the market, here the quartiles $1/4$ and $3/4$.
- Under quadratic costs the competitive equilibrium is **four times as costly** in transport terms as the optimum ($t/12$ vs. $t/48$): competition pushes firms too far apart.
- Under fixed prices, competition pushes firms **too close** (both at the median).

Competitive and cooperative outcomes therefore differ in both directions depending on whether price competition is present.

### Worked Numerical Example

A 100 km highway corridor has $N = 10{,}000$ customers spread uniformly, each buying one unit. Transport cost is $\tau d^2$ with $\tau = \$0.002$ per km² (a customer 50 km away bears $5). Two competing depots have marginal cost $c = \$10$ per unit, and customers' reservation value is $v = \$60$.

**Normalization.** Measuring distance in corridor lengths, $t = \tau L^2 = 0.002 \times 100^2 = \$20$.

**Output**

| Quantity | Value |
| --- | --- |
| Equilibrium locations | $a^* = 0$ km, $b^* = 100$ km (the two ends) |
| Equilibrium price | $p^* = c + t = \$30$ |
| Market split | 5,000 customers each |
| Profit per depot | $(p^*-c)\cdot N/2 = \$20 \times 5{,}000 = \$100{,}000$ |
| Full-coverage check | Midpoint customer pays $30 + 5 = \$35 \le \$60$, so the market is covered |
| Total transport cost at equilibrium | $N t/12 = \$16{,}667$ |
| Total transport cost at social optimum (25 km, 75 km) | $N t/48 = \$4{,}167$ |
| Efficiency loss from competition | $\$12{,}500$ |
| Comparison: both depots at center | Prices fall to $c = \$10$ (Bertrand), profit = 0 |

**Conclusion:** the depots avoid the center because proximity would eliminate their price margin. Their equilibrium locations cost consumers four times the minimum possible total transport cost.

### Python Implementation

The code below computes quadratic-cost equilibrium prices and profits, then checks the location best response numerically. Numerical behavior may vary with grid resolution and parameters.

```python
import numpy as np

def prices_quadratic(a, b, t=1.0, c=0.0):
    d = b - a
    pA = c + t * d * (2 + a + b) / 3
    pB = c + t * d * (4 - a - b) / 3
    return pA, pB

def demand_quadratic(a, b, pA, pB, t=1.0):
    xhat = (a + b) / 2 + (pB - pA) / (2 * t * (b - a))
    return float(np.clip(xhat, 0.0, 1.0))

def profits(a, b, t=1.0, c=0.0):
    pA, pB = prices_quadratic(a, b, t, c)
    x = demand_quadratic(a, b, pA, pB, t)
    return (pA - c) * x, (pB - c) * (1 - x)

def best_response_a(b, t=1.0, c=0.0, grid=np.linspace(0, 1, 1001)):
    best_a, best_pi = None, -np.inf
    for a in grid:
        if a >= b - 1e-9:      # keep a < b
            continue
        piA, _ = profits(a, b, t, c)
        if piA > best_pi:
            best_a, best_pi = a, piA
    return best_a, best_pi

for b in (1.0, 0.8, 0.6):
    a_star, pi = best_response_a(b)
    print(f"b={b:.1f}  best a={a_star:.3f}  profit={pi:.4f}")
```

**Output** (approximate)

```plaintext
b=1.0  best a=0.000  profit=0.5000
b=0.8  best a=0.000  profit=0.3484
b=0.6  best a=0.000  profit=0.2253
```

In every case, A's best response is the left endpoint, which confirms maximum differentiation. Note that A's profit rises as B moves further away.

### Extensions and Variants

| Variant | Key change | Main result |
| --- | --- | --- |
| **Circular city** (Salop, 1979) | Consumers on a circle, no endpoints | Symmetric equilibrium with equally spaced firms. Free entry determines the number of firms |
| **$n$ firms, fixed prices** | More than two sellers | No pure equilibrium for $n=3$. Paired clusters for $n \ge 4$ |
| **Elastic demand** | Consumers may not buy | Firms spread out. Local monopoly regions appear when $v$ is low |
| **Spatial price discrimination** (delivered pricing) | Firm sets price by consumer location | Competition resembles location-specific Bertrand pricing. Firms tend to adopt discrimination, which can lower profits (Thisse & Vives, 1988) |
| **Sequential entry** (Prescott & Visscher, 1977) | Firms enter one after another | The first mover anticipates later entrants' locations |
| **Non-uniform density** | Population clusters | Fixed-price equilibrium at the median of the density |
| **Two-dimensional space** | Plane instead of line | Pure-strategy equilibria are generally hard to obtain, depending on metric and number of firms |
| **Product-characteristic space** | Location = product attribute | Reinterprets transport cost as mismatch or taste cost |
| **Uncertainty** | Random demand or cost | Locational choices become more dispersed or more clustered depending on assumptions [Speculation] |

### Logistics and Supply Chain Interpretation

The linear city model maps onto several logistics settings (the correspondence is by analogy rather than a literal specification):

- **Competing facilities on a corridor:** fuel stations, truck stops, warehouses, or distribution centers along a highway.
- **Last-mile pickup points:** parcel lockers and collection points, where consumers bear the travel cost.
- **Transport cost parameter $t$:** can reflect fuel, time value, or freight rate per distance unit.
- **Pricing policy:** mill pricing resembles FOB (free on board) pricing, where the buyer bears freight. Delivered pricing resembles carrier-quoted landed prices.

**Practical lessons:**

- Locating next to a rival is attractive only if prices cannot respond, such as with regulated or fixed prices.
- When prices are flexible and transport cost is convex in distance, differentiation in space softens price competition.
- Competitive networks can be inefficient in total transport cost, which matters for regulators and for planners of public facilities.
- The two-facility planner's solution, one facility at the median of each half, is the benchmark for judging competitive outcomes. [Inference] Real networks with road geometry, congestion, and capacities may deviate substantially from it.

### Limitations and Criticisms

- **One-dimensional space** ignores network structure, road topology, and two-dimensional geography.
- **Uniform density and unit demand** are strong simplifications.
- **Mill pricing only** in the basic model. Delivered pricing changes the results.
- **Equilibrium non-existence** under linear costs makes predictions fragile.
- **Quadratic transport costs** are mathematically convenient but may not match real freight or travel cost functions, which are often concave in distance because of fixed terminal costs.
- **No capacity constraints, fixed costs, or entry** in the baseline model, so it omits scale economies, inventory effects, and service levels.
- **Full market coverage** is assumed, which requires a high reservation value.

**Conclusion**

The Hotelling linear city model shows that spatial competition is determined by the interplay between a demand effect (move toward rivals) and a strategic price effect (move away from rivals). Under fixed prices, firms cluster at the median. Under flexible prices with quadratic transport costs, firms maximize differentiation. Under linear costs, no pure-strategy equilibrium exists. In every case, competitive outcomes differ from the planner's $p$-median benchmark, so the model is a standard reference point for analyzing competitive facility location, corridor retail, and logistics network structure.

**Related Topics**

- Salop circular city model and free-entry equilibrium
- Spatial price discrimination and delivered pricing (Thisse–Vives)
- Eaton–Lipsey equilibrium analysis for $n$ firms
- Prescott–Visscher sequential location model
- $p$-Median and $p$-center problems as social-planner benchmarks
- Weber problem and center-of-gravity (centroid) methods
- Competitive facility location (Stackelberg and leader–follower models)
- Gravity-based and Huff-type market share models
- Hotelling models on networks and in two-dimensional space
- Product differentiation and characteristic-space models