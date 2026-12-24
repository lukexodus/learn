## Newsvendor and Perishable Models


### Overview

The **newsvendor model** is the foundational single-period stocking model. A decision-maker commits to a quantity $Q$ before demand $D$ is known. Unsold units are salvaged at a loss, and unmet demand is lost opportunity. **Perishable inventory models** generalize the same trade-off to multiple periods, where stock ages, expires, or decays and the relevant state includes the age profile of inventory.

In tiered supply chains (suppliers, manufacturers, distribution centers, retail nodes), these models answer a positioning question at every tier: how much stock to commit, at which node, and how fresh it must be on arrival. The newsvendor result is also the building block of many multiechelon policies, because each stocking location faces a local version of the underage-versus-overage trade-off.

**Key Points**

- The optimal newsvendor quantity is a **critical fractile** of the demand distribution, determined only by the ratio of underage cost to total (underage plus overage) cost.
- Service level (the in-stock probability) and fill rate (the fraction of demand satisfied) are different metrics, and the newsvendor solution directly controls the first.
- Perishability with a fixed lifetime of $m$ periods is a dynamic program whose state is the age profile of inventory. It reduces to the newsvendor when $m = 1$.
- Pooling stock at an upstream tier reduces required safety stock by roughly $\sqrt{n}$ for $n$ independent, identical locations. Perishability and transit time erode the freshness advantage of holding stock upstream.
- Contracts (buyback, revenue sharing) can restore system-optimal ordering in a decentralized supplier-retailer pair, which the newsvendor structure makes analytically tractable.

### Where These Models Sit in Tiered Supply Chain Structures

```mermaid
flowchart LR
    S["Tier 2 Supplier or Plant: production lot, shelf life starts"] -->|"transit time T1, shelf life consumed"| D["Tier 1 Distribution Center: pooled stock, allocation, dwell time"]
    D -->|"transit time T2"| R1["Store A: local newsvendor or base-stock"]
    D -->|"transit time T2"| R2["Store B: local newsvendor or base-stock"]
    D -->|"transit time T2"| R3["Store C: local newsvendor or base-stock"]
    R1 --> C1["Uncertain demand A"]
    R2 --> C2["Uncertain demand B"]
    R3 --> C3["Uncertain demand C"]
```

| Tier | Typical decision | Applicable model |
| --- | --- | --- |
| Retail or point-of-use | Order quantity or order-up-to level per cycle | Newsvendor, periodic-review base-stock with perishability |
| Distribution center | Pooled stock level and allocation to downstream nodes | Pooled newsvendor, two-stage allocation (commit, then allocate) |
| Manufacturer or plant | Production quantity before demand is realized | Newsvendor with capacity or yield uncertainty |
| Supplier-buyer interface | Wholesale price, buyback or revenue-sharing terms | Newsvendor-based contract coordination |
| Cold chain or time-critical lanes | Shelf-life budgeting across tiers | Fixed-lifetime perishable models, remaining-shelf-life rules |

### Classical Single-Period Newsvendor

#### Assumptions

1. A single selling period with one ordering opportunity before demand is observed.
2. Demand $D$ is a random variable with known CDF $F$ and density $f$ (or PMF if discrete).
3. Unit purchase or production cost $c$, selling price $p$, and salvage value $v$ for leftover units, with $v < c < p$.
4. Unmet demand is lost (no backorders). An optional goodwill penalty $g$ per lost sale can be added.
5. The decision-maker maximizes expected profit (risk-neutral).
6. No fixed ordering cost and no capacity limit (relaxed in the extensions).

#### Notation

| Symbol | Meaning |
| --- | --- |
| $Q$ | Order (stocking) quantity |
| $D$, $F$, $f$ | Random demand, its CDF and density |
| $\mu$, $\sigma$ | Mean and standard deviation of demand |
| $p$, $c$, $v$, $g$ | Price, unit cost, salvage value, goodwill penalty per lost sale |
| $C_u$ | Underage cost: loss from one unit too few, $C_u = p - c + g$ |
| $C_o$ | Overage cost: loss from one unit too many, $C_o = c - v$ (add any disposal cost) |
| $\phi$, $\Phi$ | Standard normal PDF and CDF |
| $z$ | Standard normal safety factor, $z = (Q-\mu)/\sigma$ |
| $L(z)$ | Standard normal loss function, $L(z) = \phi(z) - z\,[1-\Phi(z)]$ |
| $(x)^+$ | $\max(x, 0)$ |

#### Profit Function and Derivation

Expected profit as a function of $Q$ is:

$$\pi(Q) = p\,E[\min(Q,D)] + v\,E[(Q-D)^+] - cQ - g\,E[(D-Q)^+]$$

Using $E[Q] = \mu + E[(Q-D)^+] - E[(D-Q)^+]$, this is equivalent to:

$$\pi(Q) = (p-c)\,\mu - C_o\,E[(Q-D)^+] - C_u\,E[(D-Q)^+] \quad \text{with } C_u = p-c+g,\; C_o = c-v$$

Differentiating with $\frac{d}{dQ}E[\min(Q,D)] = 1-F(Q)$ and $\frac{d}{dQ}E[(Q-D)^+] = F(Q)$:

$$\pi'(Q) = C_u\,[1-F(Q)] - C_o\,F(Q), \qquad \pi''(Q) = -(C_u + C_o)\,f(Q) \le 0$$

The profit is concave in $Q$, so the first-order condition is sufficient.

#### Critical Fractile Solution

Setting $\pi'(Q^*) = 0$ gives:

$$F(Q^*) = \frac{C_u}{C_u + C_o} = \frac{p - c + g}{p - v + g}$$

The right-hand side is the **critical ratio** (CR). The optimal quantity is the CR-quantile of demand: $Q^* = F^{-1}(\text{CR})$. Intuitively, you add units until the probability of selling the marginal unit equals the ratio of its cost of being short to the total cost of being wrong.

#### Visual Intuition

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" role="img" aria-labelledby="nvTitle">
<title id="nvTitle">Critical Fractile Solution (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Critical Fractile Solution (svg_diagram)</text>
<polygon points="80,250 80,244.6 100,240.4 120,234 140,224.3 160,211 180,193.4 200,172 220,147.4 240,122 260,97.8 280,78 300,64.5 320,60 340,64.5 360,78 371,88.1 371,250" fill="#4C9BE8" fill-opacity="0.4" stroke="none" />
<polygon points="371,250 371,88.1 380,97.8 400,122 420,147.4 440,172 460,193.4 480,211 500,224.3 520,234 540,240.4 560,244.6 560,250" fill="#E8794C" fill-opacity="0.4" stroke="none" />
<polyline points="80,244.6 100,240.4 120,234 140,224.3 160,211 180,193.4 200,172 220,147.4 240,122 260,97.8 280,78 300,64.5 320,60 340,64.5 360,78 380,97.8 400,122 420,147.4 440,172 460,193.4 480,211 500,224.3 520,234 540,240.4 560,244.6" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="80" y1="250" x2="560" y2="250" stroke="currentColor" stroke-width="1.5" />
<line x1="371" y1="88" x2="371" y2="250" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" />
<line x1="320" y1="246" x2="320" y2="254" stroke="currentColor" stroke-width="1.5" />
<text x="320" y="270" text-anchor="middle" font-size="13" fill="currentColor">mean</text>
<text x="371" y="270" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Q*</text>
<text x="385" y="58" font-size="12" fill="currentColor">Q* = mean + z x sigma</text>
<text x="320" y="292" text-anchor="middle" font-size="13" fill="currentColor">Demand D (units)</text>
<rect x="70" y="302" width="14" height="14" fill="#4C9BE8" fill-opacity="0.5" />
<text x="92" y="314" font-size="12" fill="currentColor">Demand at or below Q*: probability = Cu / (Cu + Co)</text>
<rect x="70" y="322" width="14" height="14" fill="#E8794C" fill-opacity="0.5" />
<text x="92" y="334" font-size="12" fill="currentColor">Demand above Q* (stockout): probability = Co / (Cu + Co)</text>
</svg>

#### Closed Forms for Normal Demand

For $D \sim N(\mu, \sigma^2)$, with $z^* = \Phi^{-1}(\text{CR})$:

$$Q^* = \mu + z^*\sigma$$



$$E[\text{lost sales}] = \sigma L(z), \qquad E[\text{sales}] = \mu - \sigma L(z), \qquad E[\text{leftover}] = \sigma\,[z + L(z)]$$



$$\text{Fill rate} = 1 - \frac{\sigma L(z)}{\mu}$$

For $g = 0$, the optimal expected profit simplifies to:

$$\pi^* = C_u\,\mu - (C_u + C_o)\,\sigma\,\phi(z^*)$$

#### Discrete Demand

For integer demand, the optimal quantity is the smallest integer $Q$ such that $F(Q) \ge \text{CR}$. Equivalently, order the $Q$-th unit if and only if $P(D \ge Q) \ge \dfrac{C_o}{C_u + C_o}$.

#### Service Metrics: Cycle Service Level versus Fill Rate

| Metric | Definition | Newsvendor link |
| --- | --- | --- |
| Cycle service level (in-stock probability) | $P(D \le Q)$ | Equals CR at the optimum, $F(Q^*)$ |
| Fill rate | $E[\min(Q,D)]/\mu$ | Higher than CR in most practical cases, since a stockout typically leaves part of demand served |
| Expected leftover | $E[(Q-D)^+]$ | Drives salvage, disposal, and waste |

Fill rate is usually the contractually relevant metric. If a target fill rate is mandated instead of a cost trade-off, solve $\sigma L(z) = (1-\beta)\mu$ for $z$, where $\beta$ is the target fill rate.

**Example**

A retailer sells a seasonal product with demand $D \sim N(1000, 200^2)$. Price $p = \$25$, cost $c = \$10$, salvage $v = \$4$, and no goodwill penalty.

- $C_u = 25 - 10 = \$15$ and $C_o = 10 - 4 = \$6$
- $\text{CR} = 15/(15+6) = 0.7143$, so $z^* \approx 0.566$
- $Q^* = 1000 + 0.566 \times 200 \approx 1{,}113$ units
- Expected lost sales $\approx 200 \times L(0.566) \approx 35.6$ units
- Expected leftover $\approx 148.8$ units
- Fill rate $\approx 96.4\%$ (compared with a 71.4% in-stock probability)
- Expected profit $\approx \$13{,}572$
- Ordering the mean ($Q = 1000$) instead yields roughly $13,325, about 1.8% lower, because the asymmetric costs (CR above 0.5) justify positive safety stock.

#### Python Implementation (Normal and Discrete Demand)

```python
from statistics import NormalDist
import math

def newsvendor_normal(mu, sigma, p, c, v, g=0.0):
    Cu = p - c + g
    Co = c - v
    CR = Cu / (Cu + Co)
    N = NormalDist()
    z = N.inv_cdf(CR)
    Q = mu + z * sigma
    L = N.pdf(z) - z * (1 - N.cdf(z))     # standard normal loss function
    lost = sigma * L
    sales = mu - lost
    left = Q - sales
    profit = p * sales + v * left - c * Q - g * lost
    fill = sales / mu
    return dict(Cu=Cu, Co=Co, CR=CR, z=z, Q=Q, lost=lost,
                sales=sales, left=left, profit=profit, fill=fill)

r = newsvendor_normal(1000, 200, 25, 10, 4)
for k, vv in r.items():
    print(f"{k}: {vv:.4f}")
```

**Output**

```plaintext
Cu: 15.0000
Co: 6.0000
CR: 0.7143
z: 0.5659
Q: 1113.1898
lost: 35.6412
sales: 964.3588
left: 148.8309
profit: 13572.3968
fill: 0.9644
```

For discrete demand (Poisson with mean 10, same costs), the smallest $Q$ with $F(Q) \ge 0.7143$ is found by scanning the CDF:

```python
def pois_cdf(k, lam):
    return sum(math.exp(-lam) * lam**i / math.factorial(i) for i in range(k + 1))

CR = 15 / 21
q = 0
while pois_cdf(q, 10) < CR:
    q += 1
print("Poisson Q*:", q, "F(Q*-1)=", round(pois_cdf(q-1, 10), 4),
      "F(Q*)=", round(pois_cdf(q, 10), 4), "CR=", round(CR, 4))
```

**Output**

```plaintext
Poisson Q*: 12 F(Q*-1)= 0.6968 F(Q*)= 0.7916 CR= 0.7143
```

Results depend on numerical precision and the specific floating-point and library implementation, so small differences in the last digits are normal.

### Extensions of the Single-Period Model

#### Goodwill, Disposal, and Holding Adjustments

- A **goodwill (shortage) penalty** $g$ raises $C_u$ and shifts $Q^*$ upward.
- A **disposal cost** $d$ for leftovers makes the effective salvage $v - d$, which raises $C_o$ and shifts $Q^*$ downward.
- A **negative salvage value** is allowed and models costly disposal of hazardous or expired goods.

#### Fixed Ordering Cost

With a setup cost $K$ in the single-period model, the optimal policy takes an $(s, S)$ form. Let $G(y)$ be the expected cost of having $y$ units available. Then $S$ minimizes $G$, which reproduces the newsvendor solution, and $s$ solves $G(s) = G(S) + K$. If starting inventory is above $s$, order nothing.

#### Budget-Constrained Multiproduct Newsvendor

For products $i = 1,\dots,n$ with shared budget $B$ ($\sum_i c_i Q_i \le B$), a Lagrange multiplier $\lambda \ge 0$ on the budget gives, for the case $g = 0$:

$$F_i(Q_i^*) = \frac{p_i - c_i(1+\lambda)}{p_i - v_i}$$

The multiplier $\lambda$ is found by line search so that the budget holds with equality (if binding). Each product's critical fractile is reduced, which trims stock for the products with the lowest margin relative to variance.

#### Price-Dependent Demand

When demand responds to price (for example, $D(p) = y(p) + \varepsilon$ with additive noise), the retailer chooses price and quantity jointly. The decision is often reparameterized in terms of a stocking factor $z = Q - y(p)$, and optimal price is lower than the deterministic-demand price when uncertainty is present, under additive-demand conditions [Inference: the direction of the price effect depends on the demand model and holds for standard additive specifications].

#### Risk-Averse Objectives

Under CVaR or concave-utility objectives, a risk-averse decision-maker generally orders **less** than the risk-neutral critical fractile, because the loss from overstocking (a certain cost) receives more weight than the forgone profit from understocking.

#### Distribution-Free (Minimax) Rule

When only $\mu$ and $\sigma$ are known, Scarf's rule gives the order quantity that maximizes the worst-case expected profit over all demand distributions with that mean and standard deviation:

$$Q^{\text{Scarf}} = \mu + \frac{\sigma}{2}\left(\sqrt{\frac{C_u}{C_o}} - \sqrt{\frac{C_o}{C_u}}\right)$$

For the running example, $C_u/C_o = 2.5$, so $Q^{\text{Scarf}} \approx 1000 + 100 \times (1.581 - 0.632) \approx 1{,}095$ units. The rule holds when the resulting quantity is nonnegative. A modified version applies for very skewed cost ratios (Gallego and Moon, 1993).

#### Learning Demand from Censored Sales

Observed sales equal $\min(Q, D)$, so stockout periods reveal only that $D \ge Q$. Standard approaches include Bayesian updating of the demand distribution (Scarf's Bayesian newsvendor), Kaplan-Meier style estimators for censored data, and active exploration (ordering above the myopic optimum to learn). Using sales as if they were demand biases the estimate downward and leads to systematic understocking.

#### Data-Driven (Quantile Loss) Formulation

The newsvendor cost is a scaled quantile (pinball) loss. With $\tau = \text{CR}$ and $\rho_\tau(u) = u\,(\tau - \mathbb{1}[u<0])$:

$$C_u (D-Q)^+ + C_o (Q-D)^+ = (C_u + C_o)\,\rho_\tau(D - Q)$$

So minimizing empirical newsvendor cost across historical samples (or across features via quantile regression) directly yields the optimal order quantity without a parametric demand model.

### Multi-Tier Newsvendor Systems

#### Double Marginalization and Supply Contracts

A **wholesale-price-only contract** sets a transfer price $w > c$. A retailer facing price $p$ and salvage $v$ uses:

$$\text{CR}_{\text{retailer}} = \frac{p - w}{p - v} < \frac{p - c}{p - v} = \text{CR}_{\text{system}}$$

The retailer therefore orders less than the integrated (system-optimal) quantity. This inefficiency is called **double marginalization**. In the running example with $w = \$14$, $\text{CR}_{\text{retailer}} = 11/21 \approx 0.524$, so the retailer orders about 1,012 units instead of 1,113.

**Buyback contract** (Pasternack, 1985): the supplier repurchases leftovers at price $b$. The retailer's critical ratio becomes:

$$\text{CR}_{\text{retailer}} = \frac{p - w}{p - b}$$

Setting this equal to the system ratio gives the coordinating wholesale price:

$$w = p - \frac{(p-b)(p-c)}{p-v}$$

With $b = \$10$ in the running example, $w \approx \$14.29$, and the retailer's critical ratio is 0.7143, identical to the system's.

**Revenue-sharing contract** (Cachon and Lariviere, 2005): the retailer keeps a fraction $\varphi$ of revenue (including salvage) and pays wholesale price $w$. The retailer's ratio is $(\varphi p - w)/(\varphi (p - v))$, and coordination requires $w = \varphi\,c$.

Coordination restores the system-optimal quantity, but the division of profit between tiers depends on the contract parameters and is negotiated separately.

```python
p, c, v, b = 25, 10, 4, 10
w = p - (p - b) * (p - c) / (p - v)
print("buyback w:", round(w, 4), "CR retailer:", round((p - w) / (p - b), 4))
```

**Output**

```plaintext
buyback w: 14.2857 CR retailer: 0.7143
```

#### Risk Pooling and Centralization

**Risk pooling** means aggregating demand across locations so that independent fluctuations partially cancel. For $n$ locations with demand $D_i$ (standard deviation $\sigma_i$, correlation $\rho_{ij}$):

$$\sigma_{\text{pool}}^2 = \sum_i \sigma_i^2 + 2\sum_{i<j}\rho_{ij}\,\sigma_i\sigma_j$$

For $n$ identical, independent locations with standard deviation $\sigma$ each, $\sigma_{\text{pool}} = \sqrt{n}\,\sigma$. The newsvendor safety stock $z\sigma$ scales accordingly.

**Example**

Four stores, each with demand mean 100 and standard deviation 30, independent, and $\text{CR} = 0.7143$ ($z \approx 0.566$):

- Decentralized safety stock: $4 \times 0.566 \times 30 \approx 68$ units
- Pooled safety stock at a distribution center: $0.566 \times \sqrt{4} \times 30 \approx 34$ units
- Reduction: $1 - 1/\sqrt{4} = 50\%$

The benefit falls as demand correlation $\rho$ rises and vanishes as $\rho \to 1$. Pooling also adds a transit leg from the central node to each store, which consumes shelf life for perishables.

#### Two-Stage Commit-then-Allocate Systems

A central node (for example, a distribution center acting as a transshipment point) commits total stock $Y$ before demand is known, then allocates to $n$ downstream locations after demand is observed. When stock is insufficient, an **equal-fractile allocation** equalizes each location's shortage probability, as in the Eppen and Schrage line of work. This structure underlies postponement strategies, where final differentiation (packaging, labeling, configuration) occurs after demand is revealed, converting several location-level newsvendors into one pooled newsvendor plus a cheaper allocation step.

### Perishable Inventory Models

#### Taxonomy of Perishability

| Type | Mechanism | Examples | Modeling approach |
| --- | --- | --- | --- |
| Fixed lifetime | Each unit has a known maximum shelf life of $m$ periods | Blood platelets, packaged dairy, vaccines | Dynamic program on age profile |
| Random lifetime | Unit lifetime is a random variable | Some produce, biologics | Markov or age-structured models |
| Continuous deterioration | Stock decays at a rate proportional to on-hand stock | Volatile chemicals, some pharmaceuticals | Differential-equation EOQ variants |
| Value decay | Utility or price falls over time, with no hard expiry | Fashion, technology, newspapers | Markdown and dynamic pricing models |

The single-period perishable problem with lifetime $m = 1$ is exactly the newsvendor model.

#### Multi-Period Fixed-Lifetime Model

Consider periodic review, lifetime $m$ periods, and immediate delivery (zero lead time). The state at the start of a period is the vector $\mathbf{x} = (x_1, \dots, x_{m-1})$, where $x_i$ is the number of units with $i$ periods of life remaining. An order of $q$ units arrives with $m$ periods of life. Demand is served using an **issuing policy**:

- **FIFO**: oldest units are issued first, which minimizes outdating for a given order sequence.
- **LIFO**: freshest units are issued first. This occurs in practice when customers select the freshest item from a shelf, and it raises outdating [commonly reported in the perishables literature; magnitude is context-dependent].

Per-period cost components are purchase $cq$, holding $h$ on ending inventory, shortage penalty $\pi$ per lost sale (or lost margin), and an outdating (disposal) cost $\theta$ per expired unit. The Bellman equation takes the form:

$$V_t(\mathbf{x}) = \min_{q \ge 0}\; E_D\left[\, c\,q + h\,I_{\text{end}} + \pi\,(D - \text{avail})^+ + \theta\,W + \gamma\,V_{t+1}(\mathbf{x}') \,\right]$$

where $W$ is the number of units outdating, $I_{\text{end}}$ is ending inventory, and $\gamma$ is a discount factor.

The state dimension grows with the lifetime $m$ and with the lead time $L$ (pipeline orders must also be tracked), so exact solutions suffer from the **curse of dimensionality**. For instance, with lifetime $m = 3$ and lead time $L = 2$, the state already includes two stock-age components and an in-transit order.

#### Special Case: Two-Period Lifetime

For $m = 2$, FIFO issuing, and zero lead time, let $x$ be the units with one period of life left at the start of the period. Then:

$$W = (x - D)^+, \qquad x' = \big(q - (D - x)^+\big)^+$$

and the profit-maximizing Bellman equation (price $p$ per unit sold) is:

$$V(x) = \max_{q \ge 0}\; E_D\Big[\, p\min(D, x+q) - c\,q - h\,x' - \theta\,(x - D)^+ + \gamma\,V(x') \,\Big]$$

```python
import math
import numpy as np

lam, Dmax = 10, 40
pmf = np.array([math.exp(-lam) * lam**d / math.factorial(d) for d in range(Dmax + 1)])
pmf[-1] += 1 - pmf.sum()                       # put truncated tail mass on Dmax
p, c, h, theta, gamma = 25.0, 10.0, 1.0, 2.0, 0.95
Xmax, Qmax = 30, 30
V = np.zeros(Xmax + 1)
policy = np.zeros(Xmax + 1, dtype=int)

for it in range(2000):                         # value iteration
    Vn = np.zeros_like(V)
    for x in range(Xmax + 1):
        best, bq = -1e18, 0
        for q in range(Qmax + 1):
            ev = 0.0
            for d in range(Dmax + 1):
                sales = min(d, x + q)
                outdate = max(x - d, 0)
                xn = min(max(q - max(d - x, 0), 0), Xmax)
                rew = p * sales - c * q - h * xn - theta * outdate
                ev += pmf[d] * (rew + gamma * V[xn])
            if ev > best:
                best, bq = ev, q
        Vn[x] = best
        policy[x] = bq
    if np.max(np.abs(Vn - V)) < 1e-6:
        V = Vn
        break
    V = Vn

print("iterations:", it + 1)
for x in [0, 2, 4, 6, 8, 10, 12, 14]:
    print(f"x={x:2d}  q*={policy[x]:2d}  y=x+q={x+policy[x]:2d}  V={V[x]:.2f}")
```

**Output**

```plaintext
iterations: 367
x= 0  q*=14  y=x+q=14  V=2794.64
x= 2  q*=12  y=x+q=14  V=2814.64
x= 4  q*=10  y=x+q=14  V=2834.58
x= 6  q*= 8  y=x+q=14  V=2853.92
x= 8  q*= 6  y=x+q=14  V=2870.73
x=10  q*= 4  y=x+q=14  V=2882.66
x=12  q*= 2  y=x+q=14  V=2889.25
x=14  q*= 0  y=x+q=14  V=2891.86
```

For these parameters the computed policy has an **order-up-to (base-stock) form** with $y^* = 14$: order enough to bring the total available stock to 14 units. By contrast, the single-period newsvendor with the same price and cost, zero salvage, and Poisson(10) demand targets 11 units, because with a second period of life a leftover unit retains value rather than being scrapped immediately. [Inference: the base-stock structure here is specific to these parameters; for general fixed-lifetime problems the optimal policy depends on the full age vector and is not in general a simple order-up-to rule.] Iteration counts and values depend on the discount factor, truncation of the demand range, and the convergence tolerance.

#### Practical Heuristics

Exact dynamic programs are rarely solvable at realistic scale, so practice relies on approximations:

- **Newsvendor over the protection period**: for review period $R$ and lead time $L$, set an order-up-to level $S = F_{D(R+L)}^{-1}(\text{CR}_{\text{eff}})$, where demand over $R+L$ periods has mean $(R+L)\mu$ and standard deviation $\sigma\sqrt{R+L}$ for independent, identically distributed demand.
- **Effective critical ratio**: increase the overage cost to include expected outdating and holding costs, $C_o^{\text{eff}} = (c - v) + \theta\,P(\text{outdate}) + h\,E[\text{holding time}]$, then apply the fractile formula. [Inference: this is a common practical approximation that reduces but does not eliminate the gap to the optimal policy.]
- **Age-based thresholds**: cap the stock of older units or reduce orders in proportion to existing aged inventory.
- **Simulation-optimization**: evaluate candidate base-stock levels by Monte Carlo under realistic issuing behavior.

#### Continuous Deterioration (Ghare-Schrader Type)

When on-hand stock decays at rate $\theta$ proportional to inventory, with constant demand rate $D$:

$$\frac{dI(t)}{dt} = -D - \theta\,I(t), \qquad I(T) = 0$$



$$I(t) = \frac{D}{\theta}\left(e^{\theta(T-t)} - 1\right), \qquad Q = I(0) = \frac{D}{\theta}\left(e^{\theta T} - 1\right)$$

With setup cost $K$, unit cost $c$, and holding cost $h$ per unit per unit time, the average cost rate per cycle length $T$ is:

$$C(T) = \frac{1}{T}\left[K + c\,\frac{D}{\theta}\left(e^{\theta T} - 1\right) + h\,\frac{D}{\theta}\left(\frac{e^{\theta T} - 1}{\theta} - T\right)\right]$$

The optimal $T^*$ has no simple closed form and is found numerically.

```python
import math
D, th, K, cc, hh = 200.0, 0.10, 100.0, 5.0, 0.5

def cost(T):
    Q = D/th*(math.exp(th*T)-1)
    hold = hh*D/th*((math.exp(th*T)-1)/th - T)
    return (K + cc*Q + hold)/T, Q

bestT, bestC, T = None, 1e18, 0.01
while T < 10:                                  # simple grid search, step 0.001
    cT, Q = cost(T)
    if cT < bestC:
        bestC, bestT = cT, T
    T += 0.001

Teoq = math.sqrt(2*K/(hh*D))
print("Deteriorating: T*=", round(bestT, 3), "Q*=", round(cost(bestT)[1], 1),
      "cost rate=", round(bestC, 2))
print("Classic EOQ T=", round(Teoq, 3), "Q=", round(D*Teoq, 1))
print("Deteriorating cost at classic EOQ T:", round(cost(Teoq)[0], 2))
```

**Output**

```plaintext
Deteriorating: T*= 0.968 Q*= 203.3 cost rate= 1203.31
Classic EOQ T= 1.414 Q= 282.8
Deteriorating cost at classic EOQ T: 1219.04
```

Deterioration shortens the optimal cycle (0.968 time units versus 1.414) and reduces the batch size. Using the classic EOQ cycle under deterioration costs about 1.3% more in this instance. Grid-search results depend on the step size and search range.

#### Markdown and Dynamic Pricing

For value-decay goods, leftovers can be sold at a markdown price $p_m$ into a residual demand $D_2$. The salvage value becomes endogenous:

$$v_{\text{eff}}(Q) = \frac{p_m\,E[\min((Q-D_1)^+, D_2)]}{E[(Q-D_1)^+]}$$

Because $v_{\text{eff}}$ falls as $Q$ rises (more leftovers saturate the markdown demand), the overage cost increases with $Q$, and the optimal stocking quantity can be solved numerically. Markdown opportunities generally raise the optimal initial stock and expected profit compared with fixed salvage.

### Perishability across Supply Chain Tiers

Each transit or dwell step between tiers consumes shelf life. If a product has an initial shelf life $m_0$, transit time $\tau_1$ to the distribution center, dwell time $\tau_2$ there, and transit time $\tau_3$ to the store, the remaining shelf life (RSL) at the store is:

$$\text{RSL}_{\text{store}} = m_0 - \tau_1 - \tau_2 - \tau_3$$

**Example**

A product with a 21-day shelf life spends 2 days in transit to the distribution center, 3 days in dwell, and 1 day in transit to the store, so it arrives with 15 days remaining. If the retailer requires at least two-thirds of the shelf life (14 days) on receipt, the product passes, but with only 1 day of slack, so any added dwell beyond that would trigger rejection.

| Design lever | Effect on freshness | Effect on pooling and cost |
| --- | --- | --- |
| Hold stock at the distribution center | Increases dwell and consumes shelf life | Gains risk-pooling benefit (about $\sqrt{n}$ safety stock reduction) |
| Cross-dock (little or no dwell) | Preserves shelf life | Reduces buffering ability |
| Shorter replenishment cycles to stores | Fresher arrivals, smaller batches | Higher transport and handling cost |
| Allocate FIFO by age across tiers | Reduces outdating | Needs age-level visibility |
| Differentiate stocking by shelf-life class | Matches slow sellers with long-life stock | More complex planning |

[Inference] Because pooling and freshness pull in opposite directions, the best tier for holding stock is typically further downstream for short-lifetime products and further upstream for long-lifetime products with highly variable demand.

```mermaid
flowchart TD
    A["Stocking decision"] --> B{"One selling period or product obsolete after one cycle?"}
    B -->|"Yes"| C["Classical newsvendor with critical fractile"]
    B -->|"No"| D{"Does stock lose value with age?"}
    D -->|"No"| E["Periodic review base-stock or s S policy"]
    D -->|"Fixed shelf life m"| F["Fixed-lifetime perishable model: DP or heuristic"]
    D -->|"Continuous decay"| G["Deteriorating inventory model"]
    D -->|"Value decay"| H["Markdown or dynamic pricing model"]
    C --> I{"Multiple locations or tiers?"}
    F --> I
    I -->|"Yes"| J["Pooling, allocation, and contract coordination"]
    I -->|"No"| K["Single-node policy"]
```

### Common Pitfalls

- **Confusing in-stock probability with fill rate.** The critical ratio is the probability of not stocking out. Fill rate is typically higher.
- **Using sales as demand.** Censoring at $Q$ biases demand estimates downward and perpetuates understocking.
- **Ignoring forecast error.** The relevant $\sigma$ is the standard deviation of forecast error over the lead time plus review period, not the raw standard deviation of historical demand.
- **Setting overage cost from purchase cost alone.** Handling, disposal, markdown, and holding costs belong in $C_o$.
- **Assuming FIFO when customers behave LIFO.** Actual issuing behavior changes outdating rates materially.
- **Pooling without a freshness check.** Central stock may satisfy variance reduction but violate remaining-shelf-life receiving rules.
- **Treating contract parameters as free.** Coordinating contracts require agreement on how profit is divided, and the supplier's participation constraint must hold.

**Conclusion**

The newsvendor model supplies the core logic of inventory positioning under uncertainty: stock to the quantile determined by the ratio of underage to total mismatch cost. Perishability adds the age dimension, turning a single decision into a dynamic problem where shelf life, lead time, issuing policy, and tier-to-tier transit time determine how much stock can usefully be held and where. In tiered supply chains, these models combine with pooling, allocation, and contract design to decide how much buffer to place at each echelon and how to keep it fresh enough to sell. Behavior of heuristics and numerical results varies with the demand distribution, cost structure, and implementation details, so policies are best validated by simulation under realistic demand and issuing behavior.

**Related Topics**

- Multiechelon base-stock policies and the Clark-Scarf decomposition
- Guaranteed-service and stochastic-service models for safety stock placement
- Periodic-review $(R, S)$ and $(s, S)$ policies with lead times
- Risk pooling, transshipment, and postponement strategies
- Supply contract design: buyback, revenue sharing, quantity flexibility
- Remaining-shelf-life constraints in cold chain and pharmaceutical distribution
- Dynamic pricing and markdown optimization for perishables
- Censored demand estimation and the data-driven (quantile regression) newsvendor
- Blood platelet and vaccine inventory management
- Simulation-optimization for fixed-lifetime inventory policies