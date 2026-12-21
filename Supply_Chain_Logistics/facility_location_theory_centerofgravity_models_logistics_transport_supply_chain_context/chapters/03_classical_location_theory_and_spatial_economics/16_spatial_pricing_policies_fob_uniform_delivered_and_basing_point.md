## Spatial Pricing Policies (FOB, Uniform Delivered, and Basing Point)


### Overview

A **spatial pricing policy** is the rule a seller uses to set the price a buyer pays as a function of the buyer's location, when shipping is costly. The rule decides who bears freight, how market areas are drawn, whether the seller can discriminate across locations, and how hard rivals compete for each other's customers. The main policies are:

- **FOB (free on board) mill pricing:** the seller quotes one price at the plant and the buyer pays all freight.
- **Uniform delivered pricing (postage-stamp pricing):** every buyer pays the same delivered price, and the seller absorbs the freight differences.
- **Basing-point pricing:** the delivered price is a base price plus freight computed from a named base point, whatever the actual shipping origin.
- **Discriminatory delivered pricing:** the seller sets a separate delivered price for each buyer location. This is the general case and a useful benchmark.

**Key Points**

- Under FOB pricing the seller's **mill net** (delivered price minus actual freight) is the same at every buyer location. The buyer faces the true freight cost.
- Under uniform delivered pricing the buyer's price is flat, so the seller's mill net **falls with distance**. Nearby buyers cross-subsidize distant ones.
- Under basing-point pricing, mill net depends on where the shipping plant sits relative to the base point. This creates **phantom freight** and **freight absorption**.
- Basing-point systems produce the same delivered price from every seller, which facilitates tacit coordination and leads to **cross-hauling** (wasteful two-way shipping of the same product).
- With competing sellers, price discrimination is often a dominant strategy but leaves sellers worse off (a prisoners' dilemma).
- The policy changes the firm's objective function. Under uniform delivered pricing the firm bears outbound freight, which links its location problem to cost-minimizing models such as the Weber problem.

### Terminology and Notation

| Symbol | Meaning |
| --- | --- |
| $x$ | Buyer location |
| $s$ | Shipping origin (plant) |
| $d(s,x)$ | Distance from $s$ to $x$ |
| $T(d)$ | Freight cost per unit over distance $d$ (linear case: $T = t\,d$) |
| $c$ | Marginal production cost at the plant (ex-works) |
| $P(x)$ | **Delivered price** paid by the buyer at $x$ |
| $n(x)$ | **Mill net** (net-back): $P(x) - T(d(s,x))$, the seller's revenue after paying freight |
| $m$ | FOB mill price |
| $p_u$ | Uniform delivered price |
| $p_b$, $b$ | Base price and basing-point location |

**Definitions**

- **Freight absorption:** the seller collects less freight from the buyer than it actually pays, so $n(x)$ falls below the base net.
- **Phantom freight:** the buyer is charged more freight than the seller actually incurs.
- **Cross-hauling:** two sellers each ship the same product into the other's natural territory, which raises total freight with no benefit.
- **Cream-skimming:** a rival serves only the nearby, high-margin buyers of a seller that charges an averaged uniform price.

### Formal Definitions of the Policies

$$P^{\text{FOB}}(x) = m + T\big(d(s,x)\big)$$



$$P^{\text{UD}}(x) = p_u \quad \text{for all } x$$



$$P^{\text{BP}}(x) = p_b + T\big(d(b,x)\big) \quad \text{(single basing point)}$$



$$P^{\text{MBP}}(x) = \min_k \Big\{p_k + T\big(d(b_k,x)\big)\Big\} \quad \text{(multiple basing points)}$$

For a plant at $s$, the mill net under each policy is:

| Policy | Mill net $n(x)$ |
| --- | --- |
| FOB | $m$ (constant) |
| Uniform delivered | $p_u - T(d(s,x))$ (falls with distance) |
| Single basing point | $p_b + T(d(b,x)) - T(d(s,x))$ |
| Discriminatory | Whatever the optimal $P(x)$ implies |

```mermaid
flowchart TD
    A["Seller quotes a price"] --> B{"Does the delivered price vary with buyer location?"}
    B -->|"Yes, by actual freight from the shipping plant"| C["FOB mill pricing: P = m + T(d from plant)"]
    B -->|"No, same price everywhere"| D["Uniform delivered pricing: P = p_u"]
    B -->|"Yes, by freight from a named base point"| E["Basing-point pricing: P = p_b + T(d from base point)"]
    B -->|"Yes, set freely buyer by buyer"| F["Discriminatory delivered pricing: P(x) optimized"]
    C --> G["Buyer bears freight; mill net is constant"]
    D --> H["Seller bears freight; mill net falls with distance"]
    E --> I["Mill net varies with plant position; phantom freight or absorption"]
    F --> J["Mill net depends on how price passes through freight"]
```

### FOB Mill Pricing

The seller quotes a mill price $m$ at the plant, and the buyer arranges and pays freight. The delivered price rises one-for-one with freight, so the buyer sees the true transport cost.

**Market boundary between two sellers (Fetter's law of market areas).** Two plants at $A$ and $B$ with mill prices $m_A$ and $m_B$ split the market where delivered prices are equal:

$$m_A + T\big(d(A,x)\big) = m_B + T\big(d(B,x)\big)$$

On a line with linear freight this gives the boundary:

$$\hat{x} = \frac{a+b}{2} + \frac{m_B - m_A}{2t}$$

This is the indifferent-consumer condition of the **Hotelling linear city model**, in which consumers are spread along a line and each buys from the seller with the lowest price plus transport cost. With equal mill prices the boundary is the midpoint. In a plane with linear freight, the boundary is a hyperbola branch when mill prices differ, and the perpendicular bisector when they are equal.

**Properties of FOB pricing**

- Each buyer is served by the seller with the lowest delivered cost, so there is no cross-hauling in a competitive setting.
- The seller's mill net is the same everywhere, so the seller has no incentive to absorb freight.
- Buyers cannot be price-discriminated by location, but they can arbitrage between each other (a near buyer can resell to a far one).
- A monopolist's market area shrinks because delivered prices rise with distance until they exceed the reservation value.

#### Worked Example: Spatial Monopolist with Unit Demand

A single plant sits on a long road with buyers spread uniformly on both sides at density 1 customer per km. Each buyer purchases one unit if the delivered price is at most the reservation value $v = \$60$. Marginal cost is $c = \$20$ and freight is $t = \$0.50$ per unit per km.

**FOB.** With mill price $m$, buyers within radius $r = (v-m)/t$ on each side purchase:

$$\pi(m) = (m-c)\cdot\frac{2(v-m)}{t} \;\Rightarrow\; m^* = \frac{v+c}{2}, \qquad r^* = \frac{v-c}{2t}, \qquad \pi^* = \frac{(v-c)^2}{2t}$$

**Uniform delivered.** The seller sets $p_u = v$ and serves every buyer whose margin $v - c - t\,d$ is non-negative, so the radius is $(v-c)/t$ and profit is $(v-c)^2/t$. (The seller is assumed free to choose its delivery radius.) With a common reservation value, this outcome coincides with the **discriminatory optimum**, because every buyer is charged exactly $v$.

**Output**

| Quantity | FOB | Uniform delivered |
| --- | --- | --- |
| Price | Mill price $40 | Delivered price $60 |
| Market radius (each side) | 40 km | 80 km |
| Customers served | 80 | 160 |
| Profit | $1,600 | $3,200 |
| Consumer surplus | $800 | $0 |
| Total welfare | $2,400 | $3,200 |

The efficient benchmark serves every buyer with $v \ge c + t\,d$, which gives total surplus $3,200. FOB therefore loses $800 (25%) to deadweight loss, because the seller restricts its market area to protect its margin. Uniform delivered pricing removes the loss but transfers all surplus to the seller. This result depends on the special assumption of a common reservation value and unit demand [Inference: with heterogeneous reservation values the ranking can change].

### Uniform Delivered Pricing

Every buyer pays the same delivered price $p_u$ regardless of distance. The seller's mill net is $p_u - T(d)$, so the seller bears all freight differences.

**Properties**

- **Cross-subsidy:** buyers near the plant pay more than their cost to serve, and distant buyers pay less.
- **Simplicity:** the buyer sees one price, which is attractive for retail, catalogs, postal services, and flat-rate or free-shipping offers.
- **No locational price competition:** because the delivered price does not depend on where the buyer is, the usual locational advantage of the nearer seller disappears. Competition becomes price-based across the whole market area [Inference].
- **Vulnerability to cream-skimming:** a rival that charges FOB or location-specific prices can undercut the uniform price for nearby buyers only, leaving the incumbent with the costly distant buyers. Uniform pricing is therefore easiest to sustain where legal, contractual, or regulatory barriers protect it (a postal monopoly is the classic case).
- **Zone pricing** is a hybrid in which the delivered price is constant within a zone and steps up between zones (parcel carriers commonly use this structure).

**Link to facility location.** Under uniform delivered pricing with fixed demand, revenue per customer does not depend on the plant's location, so maximizing profit means **minimizing total outbound freight**. This is the **Weber problem**, which places a facility to minimize total demand-weighted distance. The **center of gravity** (demand-weighted mean of the coordinates) minimizes the weighted *squared* distance and serves as a starting point or approximation. The exact Weber solution with linear freight is usually found iteratively (Weiszfeld's algorithm). Under FOB pricing, location also changes the market area and demand, so the cost-minimizing location is not generally the profit-maximizing one.

### Spatial Price Discrimination and Freight Pass-Through

A seller that sets a separate delivered price at each location solves, for each $x$:

$$P^*(x) = \arg\max_P \,\big(P - c - T(x)\big)\,q(P)$$

The key quantity is the **pass-through rate** $\rho = dP^*/dT$. The mill net $n = P^* - T$ changes with freight at rate $\rho - 1$:

- If $\rho < 1$, the seller absorbs part of the freight increase, so mill net falls with distance (**freight absorption**).
- If $\rho > 1$, the buyer is charged more than the extra freight, so mill net rises with distance.

| Demand form | Optimal delivered price | Pass-through $\rho$ |
| --- | --- | --- |
| Linear: $q = \alpha - \beta P$ | $P^* = \dfrac{\alpha/\beta + c + T}{2}$ | $\tfrac12$ (absorption) |
| Constant elasticity $\varepsilon > 1$ | $P^* = \dfrac{\varepsilon}{\varepsilon - 1}(c + T)$ | $\dfrac{\varepsilon}{\varepsilon-1} > 1$ |

This framework is associated with Hoover (1937) and later spatial-pricing work such as Beckmann (1976) and Greenhut, Norman & Hung (1987) [Unverified: confirm exact citations against the originals].

#### Worked Example: Linear Demand, Three Customers

Each customer has demand $q = 100 - 2P$. Marginal cost is $c = \$10$ and freight is $0.10 per unit per km. One customer sits at each of 0, 100, and 200 km, giving freight of $0, $10, and $20 per unit.

**Output**

| Policy | Delivered prices (0 / 100 / 200 km) | Quantities | Profit | Consumer surplus | Welfare |
| --- | --- | --- | --- | --- | --- |
| FOB ($m^*=\$25$) | $25 / $35 / $45 | 50 / 30 / 10 | $1,350 | $875 | $2,225 |
| Uniform ($p_u^*=\$35$) | $35 / $35 / $35 | 30 / 30 / 30 | $1,350 | $675 | $2,025 |
| Discriminatory | $30 / $35 / $40 | 40 / 30 / 20 | $1,450 | $725 | $2,175 |
| Marginal-cost pricing (benchmark) | $10 / $20 / $30 | 80 / 60 / 40 | $0 | $2,900 | $2,900 |

**Observations**

- All three policies cross at $35 for the middle customer.
- The discriminating seller passes through only half of each freight increase ($\rho=\tfrac12$), so its delivered price rises by $5 per $10 of freight.
- **Equivalence result.** With linear demand and every customer buying a positive quantity, FOB and uniform delivered pricing give the seller identical profit. FOB profit is $N(m-c)\big(\alpha - \beta(m+\bar{T})\big)$, where $N$ is the number of customers and $\bar T$ is average freight. Uniform profit is $N(p_u - c - \bar T)(\alpha - \beta p_u)$. Setting $p_u = m + \bar T$ makes the two expressions identical. With non-linear demand the equivalence breaks.
- In this example FOB gives the highest welfare, because quantities shift toward customers who are cheaper to serve. This ranking is specific to the example [Inference: it depends on demand curvature].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img" aria-label="Delivered price versus distance for FOB, uniform delivered, and discriminatory pricing">
<title>Delivered Price Schedules by Pricing Policy (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="15" font-family="sans-serif" font-weight="bold" fill="currentColor">Delivered Price Schedules by Pricing Policy (svg_diagram)</text>
<text x="320" y="44" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Linear-demand example: unit cost 10, freight 0.10 per unit per km</text>
<line x1="80" y1="280" x2="560" y2="280" stroke="currentColor" stroke-width="2" />
<line x1="80" y1="80" x2="80" y2="280" stroke="currentColor" stroke-width="1" />
<text x="72" y="250" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">25</text>
<text x="72" y="184" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">35</text>
<text x="72" y="117" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">45</text>
<text x="80" y="298" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">0</text>
<text x="320" y="298" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">100</text>
<text x="560" y="298" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">200</text>
<text x="320" y="318" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Distance from plant (km)</text>
<line x1="80" y1="246.7" x2="560" y2="113.3" stroke="#1f77b4" stroke-width="2.5" />
<line x1="80" y1="180" x2="560" y2="180" stroke="#2ca02c" stroke-width="2.5" />
<line x1="80" y1="213.3" x2="560" y2="146.7" stroke="#d62728" stroke-width="2.5" />
<circle cx="320" cy="180" r="5" fill="currentColor" />
<text x="568" y="117" font-size="12" font-family="sans-serif" fill="#1f77b4">FOB</text>
<text x="568" y="150" font-size="12" font-family="sans-serif" fill="#d62728">Discrim.</text>
<text x="568" y="184" font-size="12" font-family="sans-serif" fill="#2ca02c">Uniform</text>
<text x="320" y="346" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Y-axis: delivered price in USD. FOB slope 0.10, discriminatory slope 0.05, uniform slope 0.</text>
</svg>

### Competition Between Sellers: Choice of Pricing Policy

**Refresher: Bertrand competition.** In *Bertrand competition* with a homogeneous product, a firm charging above rivals' cost is undercut, so price falls to the cost of the second-most-efficient seller. Applied location by location, this is the logic of discriminatory delivered pricing.

**Setup.** Two firms sit at the ends of the market $[0,1]$ (positions 0 and 1). Consumers have unit demand with density 1 and linear freight $t\,d$. Marginal cost is zero and the market is fully covered. Each firm chooses a pricing policy (FOB or discriminatory) and then its prices, in a two-stage game of the type studied by Thisse and Vives (1988).

|  | **B: FOB** | **B: Discriminate** |
| --- | --- | --- |
| **A: FOB** | $(t/2,\; t/2)$ | $(t/8,\; 9t/16)$ |
| **A: Discriminate** | $(9t/16,\; t/8)$ | $(t/4,\; t/4)$ |

Payoffs are (A, B) profits. Discriminating is a **dominant strategy** for each firm: $9t/16 > t/2$ when the rival uses FOB, and $t/4 > t/8$ when the rival discriminates. The equilibrium is mutual discrimination, with each firm earning $t/4$ rather than the $t/2$ it would earn under mutual FOB pricing. This is a **prisoners' dilemma**.

**Derivation of the mutual-discrimination outcome.** At each location the closer firm wins at a price just below the rival's delivered cost, earning the freight-cost difference. For firm A:

$$\pi_A = \int_0^{1/2} t\,(1 - 2x)\,dx = \frac{t}{4}$$

**Welfare.** Total transport cost is the same under both policies, because each consumer is served by the nearer firm. Mutual discrimination therefore redistributes about $t/2$ of surplus from firms to consumers without changing total welfare. In this model consumers pay a total of $3t/4$ under discrimination versus $5t/4$ under FOB.

Equilibrium location results under discriminatory pricing depend on the model specification [Unverified: see the spatial-pricing literature, for example Lederer & Hurter (1986) and Hamilton, Thisse & Weskamp (1989)].

### Basing-Point Pricing

The delivered price depends on freight from a **base point**, not from the plant that actually ships. A buyer at $x$ is quoted $p_b + T(d(b,x))$ by every seller.

**Mill net and the freight bound.** For a plant at $s$ under a single basing point:

$$n(x) = p_b + T\big(d(b,x)\big) - T\big(d(s,x)\big)$$

With linear freight, $|d(b,x) - d(s,x)| \le d(b,s)$, so mill net lies within:

$$p_b - t\,d(b,s) \;\le\; n(x) \;\le\; p_b + t\,d(b,s)$$

A plant located **at** the base point earns exactly $p_b$ on every sale. A plant elsewhere earns more than $p_b$ where it ships toward the buyer's side of the base point (phantom freight) and less where it ships against it (freight absorption).

#### Worked Example: Single Basing Point

A basing point (and plant B) sits at 0 km. Plant A sits at 300 km on the same line. The base price is $p_b = \$100$ and freight is $0.20 per unit per km.

**Output**

| Buyer at (km) | Delivered price | A's actual freight | A's mill net | B's mill net | Phantom (+) or absorbed (−) for A |
| --- | --- | --- | --- | --- | --- |
| 0 | $100 | $60 | $40 | $100 | −$60 |
| 100 | $120 | $40 | $80 | $100 | −$20 |
| 300 | $160 | $0 | $160 | $100 | +$60 |
| 400 | $180 | $20 | $160 | $100 | +$60 |

The bound above is confirmed: A's mill net ranges from $40 to $160, which is $\$100 \pm 0.20\times300 = \$100 \pm \$60$.

**Comparison with FOB.** If both plants quoted an FOB mill price of $100, the nearer plant would win each sale and set the delivered price at the lower of the two FOB-delivered prices. For buyers at 300 and 400 km that price would be $100 and $120. The single basing point charges $160 and $180 because it prices as if shipping came from B. The differences, $60 each, are phantom freight.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img" aria-label="Single basing-point delivered price against the delivered costs of a basing-point plant and a plant at 300 km">
<title>Single Basing-Point Price versus Delivered Costs (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="15" font-family="sans-serif" font-weight="bold" fill="currentColor">Single Basing-Point Price versus Delivered Costs (svg_diagram)</text>
<text x="320" y="44" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Base point and plant B at 0 km, plant A at 300 km, unit cost 70, freight 0.20 per km</text>
<line x1="80" y1="300" x2="560" y2="300" stroke="currentColor" stroke-width="2" />
<line x1="80" y1="92" x2="80" y2="300" stroke="currentColor" stroke-width="1" />
<text x="72" y="288" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">70</text>
<text x="72" y="240" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">100</text>
<text x="72" y="192" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">130</text>
<text x="72" y="144" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">160</text>
<text x="72" y="96" text-anchor="end" font-size="12" font-family="sans-serif" fill="currentColor">190</text>
<text x="80" y="318" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">0</text>
<text x="200" y="318" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">100</text>
<text x="320" y="318" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">200</text>
<text x="440" y="318" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">300</text>
<text x="560" y="318" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">400</text>
<line x1="80" y1="236" x2="560" y2="108" stroke="#1f77b4" stroke-width="2.5" />
<polyline points="80,188 440,284 560,252" fill="none" stroke="#d62728" stroke-width="2.5" />
<line x1="80" y1="284" x2="560" y2="156" stroke="#2ca02c" stroke-width="2" stroke-dasharray="6,4" />
<line x1="440" y1="140" x2="440" y2="284" stroke="currentColor" stroke-width="1.5" stroke-dasharray="3,3" />
<circle cx="440" cy="140" r="4" fill="#1f77b4" />
<circle cx="440" cy="284" r="4" fill="#d62728" />
<text x="448" y="206" font-size="11" font-family="sans-serif" fill="currentColor">gap = 90 at 300 km:</text>
<text x="448" y="222" font-size="11" font-family="sans-serif" fill="currentColor">30 base margin + 60 phantom</text>
<text x="568" y="112" font-size="12" font-family="sans-serif" fill="#1f77b4">BP price</text>
<text x="568" y="160" font-size="12" font-family="sans-serif" fill="#2ca02c">B cost</text>
<text x="568" y="256" font-size="12" font-family="sans-serif" fill="#d62728">A cost</text>
<text x="320" y="340" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">X-axis: distance from base point (km). Y-axis: price or delivered cost in USD.</text>
</svg>

#### Multiple Basing Points

With several base points the delivered price is the **lowest** of the base-plus-freight quotes:

$$P^{\text{MBP}}(x) = \min_k \big\{p_k + t\,d(b_k,x)\big\}$$

For two base points at 0 and 400 km with base price $100 each and freight $0.20 per km:

| Buyer at (km) | 0 | 100 | 200 | 300 | 400 |
| --- | --- | --- | --- | --- | --- |
| Delivered price | $100 | $120 | $140 | $120 | $100 |

This schedule matches what buyers would pay at the nearer of two FOB mills charging $100. The difference is **who ships**. Under FOB the nearer mill makes the sale. Under multiple basing points both mills quote the same delivered price, so the buyer is indifferent and either mill may ship, which allows cross-hauling and tacit market sharing.

#### Cross-Hauling Cost

Two plants sit at 0 and 400 km. Each of two buyer clusters (at 50 km and 350 km) buys 100 units. Freight is $0.20 per unit per km.

| Shipping pattern | Unit-km | Freight cost |
| --- | --- | --- |
| Natural (each plant serves its nearer cluster) | 10,000 | $2,000 |
| Cross-hauled (each plant serves the far cluster) | 70,000 | $14,000 |
| **Waste from cross-hauling** | 60,000 | **$12,000** |

Under identical delivered prices, buyers have no reason to prefer one pattern, so nothing in the pricing system penalizes the wasteful one.

#### History and Economics

- **Pittsburgh Plus** was a single basing-point system in steel that priced as if all steel shipped from Pittsburgh. The Federal Trade Commission ordered the practice ended in 1924, after which the industry moved to multiple basing points.
- In *FTC v. Cement Institute* (1948), the U.S. Supreme Court upheld the FTC's finding that the multiple basing-point system in cement was an unfair method of competition. *Corn Products Refining Co. v. FTC* (1945) and *Triangle Conduit & Cable Co. v. FTC* (1948) addressed similar practices. Legal treatment varies by jurisdiction and period, and this is not legal advice.
- **Collusion view:** Stigler (1949) analyzed delivered-price systems as devices that make rivals' prices transparent and uniform at every destination, which supports coordination.
- **Competitive-efficiency views:** Haddock (1982) and Carlton (1983) are commonly cited for explanations in which basing-point-like practices arise from competition, for example as responses to demand uncertainty [Unverified: check each paper's specific argument against the original].

### Comparison of Policies

| Feature | FOB mill | Uniform delivered | Basing point | Discriminatory delivered |
| --- | --- | --- | --- | --- |
| Delivered price at $x$ | $m + T(d)$ | $p_u$ | $p_b + T(d_b)$ | Set per location |
| Freight borne by | Buyer | Seller | Buyer (computed from base point) | Seller sets split |
| Seller's mill net | Constant | Falls with distance | Depends on plant vs. base point | Depends on pass-through |
| Locational price competition | Strong | Weak (price-based) | Weak (identical quotes) | Strong, location by location |
| Cross-hauling | No | Possible | Likely | Rare under competition |
| Cream-skimming risk | Not applicable | High without barriers | Moderate | Not applicable |
| Collusion risk | Low | Moderate | High (transparent identical prices) | Lower |
| Needs arbitrage control | No | Delivery controlled by seller | Delivery controlled by seller | Yes |
| Typical use | Bulk goods, ex-works trade | Postal and retail pricing, free shipping | Historical steel and cement | Industrial contracts, negotiated delivery |

### Welfare and Efficiency Summary

- **FOB:** passes true freight cost to buyers and avoids cross-hauling. A monopolist still restricts its market area (deadweight loss of 25% in the unit-demand example).
- **Uniform delivered:** eliminates the monopoly market-area distortion in the unit-demand case but cross-subsidizes distant buyers. Distant buyers face a price below the true cost of serving them, which can encourage inefficient location choices by buyers [Inference].
- **Basing point:** adds resource waste through cross-hauling and phantom freight, and can raise prices through coordination.
- **Discriminatory:** under competition, it redistributes surplus toward consumers without changing total transport cost in the unit-demand duopoly. Its welfare effect under monopoly depends on demand curvature.

### Python Implementation

The code evaluates the linear-demand example for three policies, the single-basing-point table, and the cross-hauling waste. Output formatting is approximate.

```python
import numpy as np

# ---------- Part 1: monopolist with linear demand q = ALPHA - BETA * P ----------
ALPHA, BETA, C, T_RATE = 100.0, 2.0, 10.0, 0.10
D = np.array([0.0, 100.0, 200.0])      # one customer at each distance (km)
T = T_RATE * D                          # freight per unit

def evaluate(P):
    q = np.maximum(ALPHA - BETA * P, 0.0)
    profit = np.sum((P - C - T) * q)
    cs = np.sum(np.where(q > 0, BETA / 2 * (ALPHA / BETA - P) ** 2, 0.0))
    return q.sum(), profit, cs

grid = np.arange(C, ALPHA / BETA, 0.01)
m_best = max(grid, key=lambda m: evaluate(m + T)[1])                 # FOB mill price
p_best = max(grid, key=lambda p: evaluate(np.full_like(T, p))[1])    # uniform price
P_disc = (ALPHA / BETA + C + T) / 2                                  # pointwise optimum

policies = {
    "FOB": m_best + T,
    "Uniform": np.full_like(T, p_best),
    "Discriminatory": P_disc,
}
for name, P in policies.items():
    q, pi, cs = evaluate(P)
    print(f"{name:<15} P={np.round(P, 2)} Q={q:.0f} profit={pi:.0f} CS={cs:.0f} W={pi + cs:.0f}")

# ---------- Part 2: single basing point ----------
T_KM, PB, BASE_X, PLANT_A = 0.20, 100.0, 0.0, 300.0
print(f"\n{'x(km)':>6} {'delivered':>10} {'A net':>7} {'B net':>7} {'phantom(+)/absorbed(-)':>24}")
for x in (0, 100, 300, 400):
    P = PB + T_KM * abs(x - BASE_X)
    net_a = P - T_KM * abs(x - PLANT_A)
    net_b = P - T_KM * abs(x - BASE_X)
    phantom = T_KM * abs(x - BASE_X) - T_KM * abs(x - PLANT_A)
    print(f"{x:>6} {P:>10.1f} {net_a:>7.1f} {net_b:>7.1f} {phantom:>24.1f}")

# ---------- Part 3: cross-hauling waste ----------
units, t = 100, 0.20
natural = units * 50 + units * 50
crossed = units * 350 + units * 350
print(f"\nunit-km natural={natural}, crossed={crossed}, extra freight=${(crossed - natural) * t:.0f}")
```

**Output** (approximate)

```plaintext
FOB             P=[25. 35. 45.] Q=90 profit=1350 CS=875 W=2225
Uniform         P=[35. 35. 35.] Q=90 profit=1350 CS=675 W=2025
Discriminatory  P=[30. 35. 40.] Q=90 profit=1450 CS=725 W=2175

 x(km)  delivered   A net   B net  phantom(+)/absorbed(-)
     0      100.0    40.0   100.0                   -60.0
   100      120.0    80.0   100.0                   -20.0
   300      160.0   160.0   100.0                    60.0
   400      180.0   160.0   100.0                    60.0

unit-km natural=10000, crossed=70000, extra freight=$12000
```

### Logistics and Supply Chain Interpretation

- **Trade terms.** In Incoterms 2020, FOB applies only to sea and inland-waterway transport, with the buyer bearing main carriage cost, and FCA is the general-purpose "free carrier" analogue. DAP and DDP are delivered terms in which the seller bears transport to the destination, which resembles delivered pricing. The economic term "FOB pricing" is broader than the contractual Incoterm.
- **Parcel and e-commerce.** Flat-rate shipping and free-shipping thresholds are forms of uniform delivered pricing. Carrier zone tariffs are stepped delivered pricing.
- **Bulk commodities.** Grain, cement, fertilizer, and chemicals are often quoted FOB a named loading point plus freight differentials, and some reference-price-plus-freight conventions resemble basing-point logic [Inference: this is an analogy, and legal and market details differ by commodity].
- **Network design.** Pricing policy changes what a facility-location model should optimize. Under uniform delivered pricing, outbound freight is a firm cost, so cost-to-serve and Weber or center-of-gravity models apply directly. Under FOB, market area and demand also depend on location, so the objective must include revenue.
- **Cost-to-serve analysis.** Uniform delivered pricing hides unprofitable distant customers. Computing mill net by customer reveals where cross-subsidy is largest.
- **Compliance.** Delivered-price systems that produce identical quotes among rivals can attract competition-law scrutiny. Legal review is advisable.

### Limitations and Criticisms

- The examples use unit demand or linear demand, linear freight, and full coverage. Real freight is often concave in distance (taper) and includes fixed terminal costs.
- Pass-through results depend on the curvature of demand. Constant-elasticity and linear demand give opposite absorption patterns.
- Discrimination requires that buyers cannot resell. Delivery controlled by the seller usually prevents this, but FOB sales do not.
- The duopoly policy game fixes locations at the ends and ignores entry, capacity, and repeated interaction. Repeated interaction can sustain collusive outcomes.
- The historical basing-point debate has competing explanations, and evidence on collusive versus efficiency motives remains contested [Unverified: the weight of empirical evidence varies by industry and study].
- Product differentiation, service levels, and inventory costs are omitted.

**Conclusion**

Spatial pricing policy determines who bears freight and therefore how markets, locations, and competition behave. FOB pricing preserves the true freight signal and avoids cross-hauling, but a monopolist restricts its market area. Uniform delivered pricing makes the seller bear freight and shifts the location problem toward cost minimization. Basing-point pricing produces identical delivered prices across sellers, which creates phantom freight, absorption, cross-hauling, and a risk of tacit coordination. With competing sellers, location-specific pricing is a dominant strategy that leaves firms worse off and consumers better off.

**Related Topics**

- Spatial price discrimination and pass-through of freight costs
- Fetter's law of market areas and Lösch hexagonal market areas
- Hotelling linear city model with mill pricing
- Salop circular city model
- Weber problem and Weiszfeld's algorithm
- Center-of-gravity (centroid) location method
- Cost-to-serve analysis and zone pricing design
- Cross-hauling and freight equalization policy
- Competition law on delivered-price systems and tacit collusion
- Incoterms and delivered-price contracts