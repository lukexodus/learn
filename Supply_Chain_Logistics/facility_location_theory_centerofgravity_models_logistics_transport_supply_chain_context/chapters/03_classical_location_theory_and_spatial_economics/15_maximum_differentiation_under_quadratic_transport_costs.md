## Maximum Differentiation Under Quadratic Transport Costs

### Overview

**Maximum differentiation** is the result that two competing sellers on a line locate at the **opposite extremes** of the market, as far apart as possible, when consumers' transport costs grow with the **square** of distance and firms compete in both location and price. It was proved by d'Aspremont, Gabszewicz and Thisse (1979, *Econometrica*, "On Hotelling's 'Stability in Competition'"). It reverses the older claim that rivals cluster at the center, because once prices are endogenous, proximity intensifies price competition.

**Key Points**

- Setting: a two-stage game on a line $[0,1]$. Firms choose locations first, then prices (*mill pricing*, where the buyer pays the transport cost).
- With quadratic transport costs, a unique price equilibrium exists for every pair of locations, so backward induction is well defined.
- Equilibrium profit is proportional to the distance between the firms, so each firm gains by moving **away** from its rival.
- Each firm's best location is its own end of the market, giving $(a^*, b^*) = (0, 1)$.
- Two forces oppose each other: a **demand effect** (move toward the rival to capture customers) and a **strategic price effect** (moving closer intensifies price competition). The strategic effect dominates everywhere in this model.
- The outcome is socially inefficient: total transport cost is **four times** the planner's minimum.

### Refresher: Hotelling Linear City and Subgame-Perfect Equilibrium

In the **Hotelling linear city model**, consumers are spread uniformly along a line segment. Each buys one unit from the seller with the lowest *delivered cost* (price plus transport cost). A **Nash equilibrium** is a strategy profile in which no player gains by deviating alone. A **subgame-perfect Nash equilibrium (SPNE)** requires this in every stage of a multi-stage game, and it is found by **backward induction**: solve the last stage (prices) first, then choose earlier decisions (locations) anticipating it.

### Model Specification

| Element | Specification |
| --- | --- |
| Space | Line segment $[0,1]$ |
| Consumers | Uniform density 1, each buys exactly one unit, reservation value $v$ high enough for full market coverage |
| Firms | Two firms, A at $a$ and B at $b$, with $0 \le a \le b \le 1$ (labels chosen so A is on the left) |
| Costs | Constant marginal cost $c$, no fixed cost |
| Transport cost | $t\,(x-\ell)^2$ for a consumer at $x$ buying from a firm at $\ell$, with $t>0$ |
| Pricing | Mill pricing: each firm posts one price $p_i$ |
| Timing | Stage 1: locations chosen simultaneously. Stage 2: prices chosen simultaneously after observing locations |
| Notation | $\Delta = b - a$ is the distance between the firms |

### Demand Under Quadratic Costs

A consumer at $x$ is indifferent between the firms when:

$$p_A + t(x-a)^2 = p_B + t(x-b)^2$$

Expanding the difference of squares gives $(x-a)^2-(x-b)^2 = (b-a)(2x-a-b)$, so:

$$\hat{x} = \frac{a+b}{2} + \frac{p_B - p_A}{2t\,\Delta}$$

Firm A serves $[0,\hat{x}]$ and firm B serves $[\hat{x},1]$.

**Key Points**

- The delivered-cost difference between the firms is **linear in $x$** (the quadratic terms cancel), so exactly one indifferent consumer exists and market areas are always intervals.
- Demand $D_A = \hat{x}$ is **continuous and linear** in prices, with $\partial \hat{x}/\partial p_A = -1/(2t\Delta)$. There is no discontinuous jump from undercutting, which is the source of non-existence problems under linear transport costs. (With linear costs $t|x-\ell|$, a firm can capture the rival's entire market by a small price cut when the firms are close, and pure-strategy price equilibria can fail to exist.)
- The price sensitivity of demand **falls as $\Delta$ rises**: a larger gap between firms means a given price difference moves the boundary less. This is the mechanism behind maximum differentiation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img" aria-label="Delivered price curves of two firms at the ends of the market under quadratic transport costs">
<title>Delivered Price Curves at the Maximum-Differentiation Equilibrium (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="15" font-family="sans-serif" font-weight="bold" fill="currentColor">Delivered Price Curves at the Maximum-Differentiation Equilibrium (svg_diagram)</text>
<text x="320" y="44" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Delivered price = p + t(x - location)^2, with p = c + t at both firms</text>
<line x1="60" y1="290" x2="580" y2="290" stroke="currentColor" stroke-width="2" />
<line x1="60" y1="60" x2="60" y2="290" stroke="currentColor" stroke-width="1" />
<polyline points="60,270 112,268 164,262 216,252 268,238 320,220 372,198 424,172 476,142 528,108 580,70" fill="none" stroke="#1f77b4" stroke-width="2.5" />
<polyline points="60,70 112,108 164,142 216,172 268,198 320,220 372,238 424,252 476,262 528,268 580,270" fill="none" stroke="#d62728" stroke-width="2.5" />
<line x1="320" y1="220" x2="320" y2="290" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<circle cx="320" cy="220" r="5" fill="currentColor" />
<circle cx="60" cy="290" r="7" fill="#1f77b4" />
<circle cx="580" cy="290" r="7" fill="#d62728" />
<text x="60" y="314" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Firm A at a = 0</text>
<text x="580" y="314" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Firm B at b = 1</text>
<text x="320" y="314" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">x-hat = 1/2</text>
<text x="52" y="274" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">c + t</text>
<text x="52" y="224" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">c + 5t/4</text>
<text x="52" y="74" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">c + 2t</text>
<text x="168" y="236" font-size="12" font-family="sans-serif" fill="#1f77b4">A's delivered price</text>
<text x="430" y="236" font-size="12" font-family="sans-serif" fill="#d62728">B's delivered price</text>
<text x="320" y="340" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">The marginal consumer pays c + 5t/4, so full coverage needs v of at least c + 5t/4.</text>
</svg>

### Stage 2: Price Equilibrium

Firm A maximizes $\pi_A = (p_A - c)\,\hat{x}$ and firm B maximizes $\pi_B = (p_B - c)(1-\hat{x})$. Profit is a **concave quadratic** in the firm's own price, so the first-order condition identifies the global best response. The first-order conditions are:

$$2p_A = p_B + c + t\Delta\,(a+b), \qquad 2p_B = p_A + c + t\Delta\,(2-a-b)$$

Solving the linear system gives the unique price equilibrium for every $a < b$:

$$p_A^* = c + \frac{t\Delta\,(2+a+b)}{3}, \qquad p_B^* = c + \frac{t\Delta\,(4-a-b)}{3}$$

Equilibrium demand and profits are:

$$\hat{x}^* = \frac{2+a+b}{6}$$



$$\pi_A^* = \frac{t\Delta\,(2+a+b)^2}{18}, \qquad \pi_B^* = \frac{t\Delta\,(4-a-b)^2}{18}$$

**Key Points**

- **Markups are proportional to $\Delta$.** In the symmetric case $a = 1-b$, $p^* = c + t\Delta$.
- **Bertrand collapse at zero distance.** When $\Delta \to 0$, both prices fall to $c$ and both profits go to zero. *Bertrand competition* with identical products drives price to marginal cost because any firm charging more is undercut.
- **Differentiation is profitable.** Equilibrium profit increases in $\Delta$, so distance is a source of market power.

### Stage 1: Location Equilibrium

Substituting $\Delta = b-a$ and differentiating A's reduced-form profit with respect to its own location:

$$\frac{\partial \pi_A^*}{\partial a} = \frac{t\,(2+a+b)}{18}\,\bigl(b - 3a - 2\bigr)$$

Since $b \le 1$ and $a \ge 0$, we have $b - 3a - 2 \le -1 < 0$, so $\partial \pi_A^*/\partial a < 0$ for **every** $b$. For B:

$$\frac{\partial \pi_B^*}{\partial b} = \frac{t\,(4-a-b)}{18}\,\bigl(4 + a - 3b\bigr) > 0$$

because $4 + a - 3b \ge 1$. A's profit falls as it moves toward B, and B's profit rises as it moves away from A, regardless of the rival's position. A therefore chooses $a=0$ and B chooses $b=1$.

**Theorem (d'Aspremont, Gabszewicz & Thisse, 1979).** With uniform consumers on $[0,1]$, quadratic transport costs, and two-stage location-then-price competition, the unique SPNE is:

$$(a^*, b^*) = (0, 1), \qquad p_A^* = p_B^* = c + t, \qquad \hat{x}^* = \tfrac12, \qquad \pi_A^* = \pi_B^* = \tfrac{t}{2}$$

**No-leapfrogging check.** A firm cannot profitably jump past its rival. With B at $b=1$, no location $a > 1$ exists in the market, so the ordering $a \le b$ is preserved.

```mermaid
flowchart TD
    A["Stage 1: choose locations a and b"] --> B["Stage 2: choose prices pA and pB"]
    B --> C["Demand: one indifferent consumer x-hat, continuous in prices"]
    C --> D["Unique price equilibrium for every a < b"]
    D --> E["Reduced profit: pi_A = t(b-a)(2+a+b)^2 / 18"]
    E --> F{"Sign of d pi_A / d a"}
    F -->|"Negative for every b in [0,1]"| G["Firm A moves to a = 0"]
    F -->|"Firm B symmetric: positive for every a"| H["Firm B moves to b = 1"]
    G --> I["SPNE: a = 0, b = 1, p = c + t, profit t/2 each"]
    H --> I
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" role="img" aria-label="Equilibrium profit of firm A as a function of its own location with firm B at the right end">
<title>Equilibrium Profit of Firm A versus Its Own Location (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="15" font-family="sans-serif" font-weight="bold" fill="currentColor">Equilibrium Profit of Firm A versus Its Own Location (svg_diagram)</text>
<text x="320" y="44" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">B fixed at b = 1, t = 1: profit = (1 - a)(3 + a)^2 / 18</text>
<line x1="70" y1="250" x2="570" y2="250" stroke="currentColor" stroke-width="2" />
<line x1="70" y1="50" x2="70" y2="250" stroke="currentColor" stroke-width="1" />
<polyline points="70,50 120,58 170,68 220,81 270,96 320,114 370,135 420,159 470,186 520,216 570,250" fill="none" stroke="#1f77b4" stroke-width="2.5" />
<circle cx="70" cy="50" r="6" fill="#1f77b4" />
<text x="84" y="46" font-size="12" font-family="sans-serif" fill="currentColor">maximum at a = 0 (profit t/2)</text>
<text x="62" y="254" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">0</text>
<text x="62" y="54" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">t/2</text>
<text x="70" y="270" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">0</text>
<text x="320" y="270" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">0.5</text>
<text x="570" y="270" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">1 (at rival)</text>
<text x="320" y="296" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Firm A's location a</text>
<text x="520" y="206" font-size="12" font-family="sans-serif" fill="currentColor">profit to 0 at a = b</text>
</svg>

### Demand Effect Versus Strategic Effect

A firm's reduced-form profit depends on its location through two channels. Holding prices fixed, moving toward the rival shifts the indifferent consumer in the firm's favor (the **demand effect**). In equilibrium, the move also changes the rival's price (the **strategic effect**). By the envelope theorem, the effect of A's own price response is zero, so:

$$\frac{d\pi_A^*}{da} = \underbrace{\frac{\partial \pi_A}{\partial a}\bigg|_{p\ \text{fixed}}}_{\text{demand effect}} + \underbrace{\frac{\partial \pi_A}{\partial p_B}\cdot\frac{dp_B^*}{da}}_{\text{strategic effect}}$$

Evaluating at the price equilibrium:

$$\text{Demand effect} = \frac{t\,(2+a+b)(2+b-5a)}{18}, \qquad \text{Strategic effect} = -\frac{t\,(2+a+b)(2-a)}{9}$$

Their sum is $\frac{t(2+a+b)(b-3a-2)}{18}$, which matches the total derivative above. The strategic effect is negative because $dp_B^*/da = -2t(2-a)/3 < 0$: when A moves toward B, B's equilibrium price falls, hurting A.

**Example**

With $b = 1$ and $t = 1$:

| A's location $a$ | Demand effect | Strategic effect | Net effect |
| --- | --- | --- | --- |
| 0 | $+0.5000$ | $-0.6667$ | $-0.1667$ |
| 0.25 | $+0.3160$ | $-0.6319$ | $-0.3160$ |
| 0.50 | $+0.0972$ | $-0.5833$ | $-0.4861$ |

**Conclusion:** the demand effect is positive but always smaller in magnitude than the strategic effect, so moving toward the rival never pays. In this model, locations are strategic *complements for differentiation*: each firm uses distance as a device to soften price competition.

### Welfare Analysis

Under full coverage each consumer buys exactly one unit, so prices are pure transfers between consumers and firms. Social cost is total transport cost. A planner assigns each consumer to the nearer facility, with the boundary at $\tfrac{a+b}{2}$:

$$TC(a,b) = \frac{t}{3}\left[a^3 + (1-b)^3 + \frac{(b-a)^3}{4}\right]$$

Minimizing gives $(a,b) = (\tfrac14, \tfrac34)$, where each facility sits at the **center of gravity** (demand-weighted mean) of its own half of the market. With quadratic costs the optimal site for a given territory is its mean, which is the *centroid* solution of the two-facility problem (the planner's analogue of the $p$-median problem, in which facilities minimize total demand-weighted transport cost).

| Configuration | Total transport cost per unit mass of consumers | Relative to optimum |
| --- | --- | --- |
| Planner optimum $(\tfrac14,\tfrac34)$ | $t/48$ | 1 |
| Competitive equilibrium $(0,1)$ | $t/12$ | 4 |
| Both firms at center $(\tfrac12,\tfrac12)$ | $t/12$ | 4 |

The excess cost is $t/12 - t/48 = t/16$ per unit mass of consumers.

**Key Points**

- Competition produces **excessive differentiation**: firms are too far apart relative to the cost-minimizing layout.
- The equilibrium transport cost happens to equal the cost of the fully clustered layout, but the firms earn $t/2$ each rather than zero.
- The planner's layout is not an equilibrium: a firm at $\tfrac14$ gains by moving outward toward its end of the market.

### Worked Numerical Example

A 200 km freight corridor has $N = 20{,}000$ customers spread uniformly. Each buys one unit and bears a quadratic cost $\tau d^2$ with $\tau = \$0.001$ per km², so a customer 100 km from a depot bears $10. Two depots have marginal cost $c = \$25$ per unit, and customers' reservation value is $v = \$90$.

**Normalization.** Measuring distance in corridor lengths, $t = \tau L^2 = 0.001 \times 200^2 = \$40$.

**Output**

| Quantity | Value |
| --- | --- |
| Equilibrium depot locations | km 0 and km 200 |
| Equilibrium mill price | $p^* = c + t = \$65$ |
| Customers per depot | 10,000 |
| Profit per depot | $(65-25) \times 10{,}000 = \$400{,}000$ |
| Delivered cost at the marginal customer (km 100) | $\$65 + \$10 = \$75$ |
| Coverage check | $\$75 \le v = \$90$, so the market is covered |
| Total transport cost at equilibrium | $Nt/12 \approx \$66{,}667$ |
| Total transport cost at planner optimum (km 50 and km 150) | $Nt/48 \approx \$16{,}667$ |
| Efficiency loss from competition | $Nt/16 = \$50{,}000$ |

**Deviation test.** Suppose depot A relocates to km 20 ($a = 0.1$) while B stays at km 200. Then $\Delta = 0.9$ and the new equilibrium prices are $p_A \approx \$62.20$ and $p_B \approx \$59.80$. A's share is $\hat{x} = 3.1/6 \approx 0.517$, and its profit is about $\$384{,}400$, which is **less** than $400,000. The relocation toward the rival is unprofitable.

**Clustering comparison.** If both depots sat at km 100, Bertrand competition would push price to $c = \$25$ and profit to zero.

The coverage condition $v \ge c + \tfrac{5t}{4}$ (here $75) is necessary for the marginal customer to be served. [Unverified: whether a particular $v$ is high enough to rule out every profitable partial-coverage deviation should be checked for the specific parameters.]

### Python Implementation

The code evaluates the closed-form equilibrium, verifies the price first-order conditions by iteration, traces A's profit against its location, decomposes the demand and strategic effects, and compares total transport costs. Numerical output may differ slightly by environment and rounding.

```python
import numpy as np

def eq_prices(a, b, t=1.0, c=0.0):
    d = b - a
    return (c + t * d * (2 + a + b) / 3,
            c + t * d * (4 - a - b) / 3)

def indifferent(a, b, pA, pB, t=1.0):
    return (a + b) / 2 + (pB - pA) / (2 * t * (b - a))

def eq_profits(a, b, t=1.0, c=0.0):
    pA, pB = eq_prices(a, b, t, c)
    x = indifferent(a, b, pA, pB, t)
    return (pA - c) * x, (pB - c) * (1 - x)

def price_iteration(a, b, t=1.0, c=0.0, n=60):
    """Alternating best responses; converges because each reply has slope 1/2."""
    d = b - a
    pA = pB = c
    for _ in range(n):
        pA = (pB + c + t * d * (a + b)) / 2
        pB = (pA + c + t * d * (2 - a - b)) / 2
    return pA, pB

def effects(a, b, t=1.0):
    """(demand effect, strategic effect, total) of A moving right."""
    k = t * (2 + a + b)
    return k * (2 + b - 5 * a) / 18, -k * (2 - a) / 9, k * (b - 3 * a - 2) / 18

def transport_cost(a, b, t=1.0):
    return t / 3 * (a**3 + (1 - b)**3 + (b - a)**3 / 4)

a_, b_ = 0.0, 1.0
print("Closed-form prices :", tuple(round(p, 4) for p in eq_prices(a_, b_)))
print("Iterated prices    :", tuple(round(p, 4) for p in price_iteration(a_, b_)))
print("Equilibrium profits:", tuple(round(p, 4) for p in eq_profits(a_, b_)))

for a in (0.0, 0.10, 0.25, 0.50, 0.75):
    print(f"A at {a:.2f}, B at 1.00 -> profit A = {eq_profits(a, 1.0)[0]:.4f}")

dem, strat, tot = effects(0.0, 1.0)
print(f"demand={dem:.4f}  strategic={strat:.4f}  total={tot:.4f}")

tc_eq, tc_opt = transport_cost(0, 1), transport_cost(0.25, 0.75)
print(f"cost eq={tc_eq:.4f}  opt={tc_opt:.4f}  ratio={tc_eq / tc_opt:.1f}")
```

**Output** (approximate)

```plaintext
Closed-form prices : (1.0, 1.0)
Iterated prices    : (1.0, 1.0)
Equilibrium profits: (0.5, 0.5)
A at 0.00, B at 1.00 -> profit A = 0.5000
A at 0.10, B at 1.00 -> profit A = 0.4805
A at 0.25, B at 1.00 -> profit A = 0.4401
A at 0.50, B at 1.00 -> profit A = 0.3403
A at 0.75, B at 1.00 -> profit A = 0.1953
demand=0.5000  strategic=-0.6667  total=-0.1667
cost eq=0.0833  opt=0.0208  ratio=4.0
```

### Robustness and Extensions

| Variation | Effect on the result |
| --- | --- |
| **Linear transport costs** | No pure-strategy SPNE exists, because price equilibria fail for firms located close together. A mixed-strategy equilibrium exists |
| **Intermediate convexity** (cost $t\,d^{\alpha}$, $1<\alpha<2$) | Differentiation is generally partial rather than maximal, and rises with convexity. [Unverified: the exponent range for price-equilibrium existence and the equilibrium locations vary by source (e.g. Economides, 1986)] |
| **Locations allowed outside the market** | The boundary constraint no longer binds. The first-order conditions give $a = -\tfrac14$ and $b = \tfrac54$. [Inference: local second-order conditions hold, but global optimality, price-equilibrium existence outside the segment, and coverage were not verified] |
| **Elastic demand or low reservation value** | Firms may no longer reach the ends. Local monopoly regions weaken competition [Inference] |
| **Circular city** | No endpoints, so differentiation takes the form of equal spacing around the circle |
| **More than two firms** | Firms differentiate but cannot all occupy extremes. Equilibrium structure depends on the number of firms and entry conditions |
| **Delivered (discriminatory) pricing** | Pricing by consumer location changes competition to location-specific Bertrand pricing, so results differ materially |

### Logistics and Supply Chain Interpretation

- **Competing depots, terminals, or service points on a corridor.** If buyers bear a cost that rises faster than linearly with distance (such as time-critical delivery or spoilage risk), rivals gain market power by separating. This is an analogy to the stylized model rather than a literal fit.
- **Convexity matters.** Freight rates are commonly described as tapering with distance [Inference], whereas time, inconvenience, and risk costs borne by customers can be convex. Which curvature applies depends on who bears the cost.
- **Mill (FOB) pricing** matches the model: the customer pays the freight, so the facility's delivered advantage declines with distance.
- **Planning relevance.** A regulator or network planner can compare private equilibrium siting (ends of the corridor) with the centroid benchmark at the quartile points. The efficiency loss of $Nt/16$ quantifies the cost of excessive separation.
- [Inference] Real networks with capacities, fixed site costs, road geometry, and congestion will deviate from the idealized $(0,1)$ pattern.

### Limitations and Criticisms

- **Functional-form dependence:** the sharp prediction relies on the exactly quadratic cost; other convex forms give partial differentiation.
- **One dimension and two firms:** real markets have two-dimensional geography and many competitors.
- **Uniform density and unit demand:** non-uniform distributions and price-sensitive demand alter the locations.
- **Full coverage:** requires a reservation value above $c + 5t/4$.
- **Fixed location space $[0,1]$:** the endpoints are an assumed boundary, so the "extreme" result partly reflects that constraint.
- **Single product attribute:** the model abstracts from scale economies, capacity, service quality, and entry.
- **Simultaneous moves:** sequential entry or commitment can change the locational outcome.

**Conclusion**

Under quadratic transport costs, the two-stage Hotelling game has a unique pure-strategy SPNE in which firms occupy the two ends of the market and charge $c+t$. Moving toward a rival wins customers (demand effect) but intensifies price competition (strategic effect), and the strategic effect dominates at every configuration. The result is excessive differentiation, with total transport cost four times the planner's minimum, and it contrasts sharply with the fixed-price clustering result.

**Related Topics**

- Hotelling linear city model with linear transport costs and mixed-strategy equilibria
- Principle of minimum differentiation and the median-voter result
- Intermediate transport-cost exponents and partial differentiation
- Salop circular city model and free-entry equilibrium
- Spatial price discrimination and delivered pricing
- $p$-Median, $p$-center, and centroid problems as social-planner benchmarks
- Weber problem and center-of-gravity methods
- Competitive facility location (leader–follower and Stackelberg models)
- Sequential entry and location pre-emption
- Product differentiation and characteristic-space models