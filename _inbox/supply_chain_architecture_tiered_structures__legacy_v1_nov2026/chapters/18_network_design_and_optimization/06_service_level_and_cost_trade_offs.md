## Service Level and Cost Trade Offs

### Introduction and Scope

Service level and cost are the two forces that shape every supply chain network decision. Higher service (more availability, faster delivery, more reliable promises) requires more inventory, more facilities, faster transport, or spare capacity. All of these cost money. The cost of each additional unit of service is rarely constant. It typically rises steeply as the target approaches perfection.

This topic covers how to define service precisely, how to quantify the cost of providing it through inventory, network structure, and transport speed, and how to find and evaluate the efficient frontier between cost and service. The context is tiered supply chains, where each tier's service performance and variability feed into the next.

**Key Points**

- "Service level" is ambiguous. Always specify the metric (cycle service level, fill rate, on-time-in-full, delivery window coverage) before comparing numbers.
- Cost grows faster than service as targets approach 100%. Each extra point near the top is far more expensive than one near the bottom.
- The best service level differs by product and customer segment. A uniform target over- or under-serves most segments.
- Network design trades facility, inventory, and transport costs against delivery-time coverage, and the efficient set of designs forms a Pareto frontier.
- Upstream lead-time variability raises downstream safety stock sharply, so tier-level reliability is a service-cost lever.

### Defining Service Level

| Metric | Definition | Typical use |
| --- | --- | --- |
| Cycle service level (Type 1, $\alpha$) | Probability of no stockout during a replenishment cycle | Reorder-point setting |
| Fill rate (Type 2, $\beta$) | Fraction of demand filled directly from stock | Customer-facing availability |
| On-time-in-full (OTIF) | Share of order lines delivered by the promised date and in the promised quantity | Contracts and service agreements |
| Perfect order rate | Product of component rates (on time, complete, damage-free, correct documents), assuming independence | Overall reliability |
| Order cycle time | Time from order to delivery (mean and variability) | Responsiveness |
| Coverage | Share of demand within a delivery-time window of a stocking point | Network design |

Cycle service level and fill rate are not the same. A 95% cycle service level can correspond to a fill rate well above 99%, because stockouts are usually small relative to the order quantity. The worked examples below show this.

### Cost Components That Move With Service

| Lever | Raises service by | Cost increase | Possible offset |
| --- | --- | --- | --- |
| Safety stock | Fewer stockouts | Holding, obsolescence, space | Less expediting and fewer lost sales |
| More or closer stocking points | Shorter delivery times | Fixed facility cost, extra safety stock from lost pooling, smaller inbound shipments | Lower outbound freight and transit time |
| Faster transport mode | Shorter lead time | Higher freight rate | Lower pipeline inventory and safety stock |
| Capacity buffer (plant or warehouse) | Faster response to peaks | Idle capacity | Fewer delays and overtime |
| Postponement or late customization | Availability with lower finished-goods stock | Process redesign | Reduced inventory of variants |
| Shorter order cycle (more frequent shipments) | Faster replenishment | Smaller, costlier shipments | Lower cycle stock |

### The Inventory-Service Trade-Off

For a continuous-review policy with reorder point $r$, order quantity $Q$, annual demand $D$, and demand over lead time that is approximately normal with mean $\mu_{LT}$ and standard deviation $\sigma_{LT}$:

$$r = \mu_{LT} + z\,\sigma_{LT}, \qquad SS = z\,\sigma_{LT}, \qquad \alpha = \Phi(z)$$

**Lead-time standard deviation** combines demand and lead-time variability. With mean periodic demand $\mu_d$, demand standard deviation $\sigma_d$, mean lead time $L$, and lead-time standard deviation $\sigma_L$ (in the same period units):

$$\sigma_{LT} = \sqrt{L\,\sigma_d^2 + \mu_d^2\,\sigma_L^2}$$

**Fill rate.** Define the standard normal loss function $G(z) = \varphi(z) - z\,[1-\Phi(z)]$. Expected shortage per cycle is $ESC = \sigma_{LT}\,G(z)$, and

$$\beta = 1 - \frac{\sigma_{LT}\,G(z)}{Q}$$

**Choosing the service level economically.** If each unit short costs $p$ (lost margin, penalties, expediting) and holding costs $h$ per unit per year, the cost-minimizing reorder point under this model satisfies

$$1-\Phi(z^*) = \frac{h\,Q}{p\,D}$$

The assumptions are a fixed order quantity, normal lead-time demand, and a shortage cost proportional to units short. Rearranging gives the implied shortage cost behind any service target:

$$p_{\text{implied}} = \frac{h\,Q}{D\,\bigl(1-\Phi(z)\bigr)}$$

A target that implies an unrealistic shortage cost is a signal to revisit it.

### Differentiated Service Levels by Segment

A single target ignores that holding costs, demand variability, shortage costs, and order quantities differ by product. The optimal policy sets a different $z^*$ for each item, so the marginal cost of the next unit of service roughly equals the marginal cost of a shortage everywhere. High-margin or high-penalty items get higher targets, and expensive, slow movers often get lower ones.

### Network Structure and Service

**Pooling effect.** If demand is split equally among $n$ stocking locations with independent, identically distributed demand, total safety stock is about $\sqrt{n}$ times that of a single consolidated location. Real demand is rarely equal or independent, so the effect is approximately, not exactly, a square-root law.

**Network cost structure.** As the number of stocking points grows:

- Fixed facility cost rises linearly.
- Total safety stock rises roughly with $\sqrt{n}$.
- Outbound transport cost and delivery time fall because stock sits closer to customers.
- Inbound consolidation can weaken, because supply is split into smaller shipments.

Total cost is therefore not necessarily lowest at the point of best service. Service requirements, not cost minimization alone, often determine the network size.

**Service as an optimization constraint.** For a facility location model with open decisions $z_j$, assignment shares $x_{ij}$, and coverage set $N_i=\{j : d_{ij}\le R\}$:

$$\min \sum_j f_j z_j + \sum_{i}\sum_{j} c_{ij}\,q_i\,x_{ij}$$



$$\sum_j x_{ij}=1 \;\;\forall i, \qquad x_{ij}\le z_j \;\;\forall i,j, \qquad \sum_i q_i \sum_{j\in N_i} x_{ij} \;\ge\; \alpha \sum_i q_i$$

with $z_j\in\{0,1\}$ and $x_{ij}\ge 0$. Sweeping the coverage target $\alpha$ and re-solving traces the cost-service frontier (the epsilon-constraint method). With the open set fixed, the dual value of the coverage constraint is the marginal cost of one more unit of covered demand.

### Transport Speed and Service

Faster transport shortens lead time, which reduces pipeline inventory and safety stock, but costs more per unit shipped. The inventory savings per unit from cutting transit by $\Delta t$ days, for unit value $V$ and capital rate $c_{\text{cap}}$, are approximately

$$\text{pipeline saving} = \frac{c_{\text{cap}}\,V\,\Delta t}{365}$$

For a unit worth 10, a capital rate of 10%, and 28 days faster transit, this is $0.10 \times 10 \times 28 / 365 \approx 0.077$ per unit. The faster mode is therefore justified only if its freight premium is covered by this saving plus safety-stock reduction plus avoided shortage cost. For low-value goods the premium rarely is, unless demand is time-critical.

### Worked Examples

#### Example 1: Safety Stock Versus Service Level

A product has annual demand $D=52{,}000$, lead-time demand standard deviation $\sigma_{LT}=500$, order quantity $Q=2{,}000$, and holding cost $h=10$ per unit per year (unit cost 50 at a 20% rate).

**Example**

```python
import math
from scipy.stats import norm

def G(z):                                  # standard normal loss function
    return norm.pdf(z) - z * (1 - norm.cdf(z))

D, sigma_LT, Q, h = 52_000, 500, 2_000, 10.0
for csl in [0.80, 0.85, 0.90, 0.95, 0.975, 0.99, 0.995, 0.999]:
    z = norm.ppf(csl)
    SS = z * sigma_LT
    esc = sigma_LT * G(z)                  # expected shortage per replenishment cycle
    fill = 1 - esc / Q
    print(csl, round(z, 3), round(SS), round(h * SS),
          round(100 * fill, 3), round(esc * D / Q))
```

**Output**

| Cycle service level | $z$ | Safety stock (units) | Annual holding cost | Fill rate | Units short per year | Cost per extra service point |
| --- | --- | --- | --- | --- | --- | --- |
| 80.0% | 0.842 | 421 | 4,208 | 97.209% | 1,451 | n/a |
| 85.0% | 1.036 | 518 | 5,182 | 98.058% | 1,010 | 195 |
| 90.0% | 1.282 | 641 | 6,408 | 98.816% | 615 | 245 |
| 95.0% | 1.645 | 822 | 8,224 | 99.478% | 272 | 363 |
| 97.5% | 1.960 | 980 | 9,800 | 99.764% | 123 | 630 |
| 99.0% | 2.326 | 1,163 | 11,632 | 99.915% | 44 | 1,221 |
| 99.5% | 2.576 | 1,288 | 12,879 | 99.960% | 21 | 2,495 |
| 99.9% | 3.090 | 1,545 | 15,451 | 99.993% | 4 | 6,430 |

The last column is the extra annual holding cost per percentage point of cycle service level over the previous row. The cost of a point rises by a factor of about 33 between the first step (195) and the last (6,430). Fill rate is already 99.5% at a 95% cycle service level, which shows how much the two metrics can differ.

**Effect of lead-time variability** (hand calculation with weekly demand mean 1,000, weekly demand standard deviation 250, lead time 4 weeks): with no lead-time variability, $\sigma_{LT}=\sqrt{4(250)^2}=500$. With $\sigma_L = 0.5$ week, $\sigma_{LT}=\sqrt{250{,}000+1{,}000{,}000(0.25)}\approx 707$, which raises safety stock at a 95% target from about 822 to about 1,163 units, the same as moving from 95% to 99% service at no variability. With $\sigma_L=1$ week, $\sigma_{LT}\approx 1{,}118$ and safety stock at 95% rises to about 1,839 units. Reducing supplier lead-time variability is often cheaper than holding more stock.

#### Example 2: Differentiated Versus Uniform Service Levels

Four items share the same policy structure. Shortage cost $p$ is per unit short.

| SKU | Annual demand | $\sigma_{LT}$ | $Q$ | $h$ | $p$ |
| --- | --- | --- | --- | --- | --- |
| A | 52,000 | 500 | 2,000 | 10 | 60 |
| B | 20,000 | 300 | 1,000 | 16 | 50 |
| C | 80,000 | 900 | 4,000 | 2 | 12 |
| D | 5,000 | 150 | 500 | 40 | 100 |

**Example**

```python
skus = {
 "A": dict(D=52_000, s=500, Q=2_000, h=10, p=60),
 "B": dict(D=20_000, s=300, Q=1_000, h=16, p=50),
 "C": dict(D=80_000, s=900, Q=4_000, h=2,  p=12),
 "D": dict(D=5_000,  s=150, Q=500,   h=40, p=100),
}

def cost_at(v, z):
    SS = z * v["s"]; esc = v["s"] * G(z)
    hold = v["h"] * SS
    short = v["p"] * esc * v["D"] / v["Q"]
    return hold, short, 1 - esc / v["Q"], SS

for k, v in skus.items():
    tail = v["h"] * v["Q"] / (v["p"] * v["D"])     # 1 - CSL*
    z = norm.isf(tail)
    hold, short, fill, SS = cost_at(v, z)
    p_implied_95 = v["h"] * v["Q"] / (v["D"] * 0.05)
```

**Output**

| SKU | Optimal CSL | $z$ | Safety stock | Holding | Shortage cost | Total | Fill rate | Implied $p$ at a 95% target |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A | 99.36% | 2.489 | 1,244 | 12,444 | 1,619 | 14,062 | 99.948% | 7.69 |
| B | 98.40% | 2.144 | 643 | 10,293 | 1,715 | 12,008 | 99.828% | 16.00 |
| C | 99.17% | 2.394 | 2,155 | 4,309 | 598 | 4,908 | 99.938% | 2.00 |
| D | 96.00% | 1.751 | 263 | 10,504 | 2,422 | 12,926 | 99.516% | 80.00 |

| Policy | Holding | Shortage cost | Total |
| --- | --- | --- | --- |
| Uniform 90% | 22,555 | 68,458 | 91,014 |
| Uniform 95% | 28,949 | 30,211 | 59,161 |
| Uniform 99% | 40,944 | 4,900 | 45,844 |
| Differentiated optimum | 37,550 | 6,354 | **43,904** |

- Differentiation cuts total cost by about 26% against a uniform 95% target and about 4% against a uniform 99% target.
- A uniform 95% target implies a shortage cost of 2.00 per unit for item C but 80.00 for item D, while the assumed actual values are 12 and 100. The same target is far too generous in one place and too stingy in another.
- The highest-value, highest-cost item (D) gets the lowest optimal service level, because its holding cost per unit is large relative to its annual demand.

#### Example 3: Number of Distribution Centers Versus Delivery Coverage

Ten customers are served from up to six candidate DC sites on a grid (arbitrary distance units; demand in thousand units per year).

| Customer | x | y | Demand |
| --- | --- | --- | --- |
| 1 | 10 | 80 | 120 |
| 2 | 25 | 60 | 90 |
| 3 | 15 | 20 | 150 |
| 4 | 40 | 30 | 200 |
| 5 | 55 | 70 | 160 |
| 6 | 70 | 85 | 100 |
| 7 | 80 | 45 | 180 |
| 8 | 90 | 15 | 110 |
| 9 | 60 | 10 | 130 |
| 10 | 35 | 50 | 170 |

| Candidate | S1 | S2 | S3 | S4 | S5 | S6 |
| --- | --- | --- | --- | --- | --- | --- |
| (x, y) | (20, 75) | (70, 75) | (25, 30) | (50, 45) | (85, 35) | (60, 10) |

Model assumptions: fixed cost 150,000 per DC per year; outbound transport 0.004 per unit per distance unit with each customer served from its nearest open DC; safety stock at each DC with customer weekly demand standard deviation equal to 25% of the weekly mean, independent across customers, replenishment lead time 4 weeks, $z=1.645$, $h=10$. Coverage is the share of annual demand whose nearest open DC is within 30 distance units, a proxy for a next-day delivery window. Cycle stock and inbound transport are excluded for clarity.

**Example**

```python
import math, itertools

cust = [(10,80,120),(25,60,90),(15,20,150),(40,30,200),(55,70,160),
        (70,85,100),(80,45,180),(90,15,110),(60,10,130),(35,50,170)]
sites = [(20,75),(70,75),(25,30),(50,45),(85,35),(60,10)]
fixed, rate, hh, zc, L_weeks, R = 150_000, 0.004, 10.0, 1.645, 4, 30
totD = sum(c[2] for c in cust)

def evalset(sub):
    assign = {i: min((math.hypot(x - sites[j][0], y - sites[j][1]), j) for j in sub)
              for i, (x, y, _) in enumerate(cust)}
    trans = sum(assign[i][0] * cust[i][2] * 1000 * rate for i in assign)
    var = {j: 0.0 for j in sub}
    for i in assign:                                  # independent demands: variances add
        var[assign[i][1]] += (0.25 * cust[i][2] * 1000 / 52) ** 2
    ss = sum(hh * zc * math.sqrt(L_weeks) * math.sqrt(v) for v in var.values())
    cov = sum(cust[i][2] for i in assign if assign[i][0] <= R) / totD
    return dict(fixed=fixed * len(sub), trans=trans, ss=ss,
                total=fixed * len(sub) + trans + ss, cov=cov)

allsets = [(s, evalset(s)) for p in range(1, 7)
           for s in itertools.combinations(range(6), p)]
```

**Output**

Cost-minimizing site set for each number of DCs:

| DCs | Sites | Fixed | Transport | Safety stock | Total | Coverage | Avg. distance |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | S4 | 150,000 | 183,723 | 72,639 | 406,362 | 56.7% | 32.6 |
| 2 | S4, S6 | 300,000 | 156,176 | 94,396 | 550,573 | 66.0% | 27.7 |
| 3 | S2, S3, S6 | 450,000 | 121,817 | 121,564 | 693,381 | 70.9% | 21.6 |
| 4 | S1, S2, S3, S6 | 600,000 | 97,019 | 139,728 | 836,747 | 79.4% | 17.2 |
| 5 | S1, S2, S3, S5, S6 | 750,000 | 77,989 | 155,319 | 983,308 | 100.0% | 13.8 |
| 6 | All | 900,000 | 73,536 | 173,932 | 1,147,467 | 100.0% | 13.0 |

Cheapest site set that meets each coverage target (epsilon-constraint results):

| Coverage target | Sites | Total cost | Achieved coverage | Increment over previous row |
| --- | --- | --- | --- | --- |
| at least 50% | S4 | 406,362 | 56.7% | n/a |
| at least 80% | S2, S3, S5 | 693,592 | 82.3% | +287,230 for +25.6 points |
| at least 90% | S1, S2, S3, S5 | 836,957 | 90.8% | +143,365 for +8.5 points |
| at least 95% | S1, S2, S3, S5, S6 | 983,308 | 100.0% | +146,351 for +9.2 points |

(svg_diagram) below plots every non-dominated site set against two dominated cost-minimizing sets.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 430" width="700" height="430" font-family="Arial, Helvetica, sans-serif">
<rect width="700" height="430" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Service Coverage versus Total Cost Frontier (svg_diagram)</text>
<g stroke="#dddddd" stroke-width="1">
<line x1="117.8" y1="60" x2="117.8" y2="360" />
<line x1="228.9" y1="60" x2="228.9" y2="360" />
<line x1="340" y1="60" x2="340" y2="360" />
<line x1="451.1" y1="60" x2="451.1" y2="360" />
<line x1="562.2" y1="60" x2="562.2" y2="360" />
<line x1="90" y1="300" x2="570" y2="300" />
<line x1="90" y1="240" x2="570" y2="240" />
<line x1="90" y1="180" x2="570" y2="180" />
<line x1="90" y1="120" x2="570" y2="120" />
<line x1="90" y1="60" x2="570" y2="60" />
</g>
<line x1="90" y1="360" x2="575" y2="360" stroke="#444444" stroke-width="1.5" />
<line x1="90" y1="360" x2="90" y2="55" stroke="#444444" stroke-width="1.5" />
<g font-size="11" fill="#444444" text-anchor="middle">
<text x="117.8" y="376">400</text>
<text x="228.9" y="376">600</text>
<text x="340" y="376">800</text>
<text x="451.1" y="376">1,000</text>
<text x="562.2" y="376">1,200</text>
</g>
<g font-size="11" fill="#444444" text-anchor="end">
<text x="82" y="364">50</text>
<text x="82" y="304">60</text>
<text x="82" y="244">70</text>
<text x="82" y="184">80</text>
<text x="82" y="124">90</text>
<text x="82" y="64">100</text>
</g>
<text x="330" y="396" text-anchor="middle" font-size="12" fill="#444444">Total annual cost (thousands of currency units)</text>
<text x="22" y="210" text-anchor="middle" font-size="12" fill="#444444" transform="rotate(-90 22 210)">Demand within 30 distance units of a DC (%)</text>
<polyline points="121.3,319.8 201.4,264 209.6,255.6 280.8,234.6 280.9,166.2 360.5,115.2 362.2,111 441.8,60" fill="none" stroke="#3182bd" stroke-width="1.5" />
<g fill="#3182bd">
<circle cx="121.3" cy="319.8" r="5" />
<circle cx="201.4" cy="264" r="5" />
<circle cx="209.6" cy="255.6" r="5" />
<circle cx="280.8" cy="234.6" r="5" />
<circle cx="280.9" cy="166.2" r="5" />
<circle cx="360.5" cy="115.2" r="5" />
<circle cx="362.2" cy="111" r="5" />
<circle cx="441.8" cy="60" r="5" />
</g>
<g fill="#ffffff" stroke="#e6550d" stroke-width="2">
<circle cx="360.4" cy="183.6" r="5" />
<circle cx="533" cy="60" r="5" />
</g>
<g font-size="11" fill="#222222">
<text x="130" y="323">{4}</text>
<text x="193" y="272" text-anchor="end">{4,6}</text>
<text x="218" y="252">{3,4}</text>
<text x="290" y="238">{2,3,6}</text>
<text x="290" y="170">{2,3,5}</text>
<text x="372" y="124">{1,2,3,5} and {2,3,5,6}</text>
<text x="450" y="64">{1,2,3,5,6}</text>
</g>
<g font-size="11" fill="#e6550d">
<text x="369" y="187">p=4 min-cost {1,2,3,6}</text>
<text x="533" y="80" text-anchor="middle">p=6, all sites</text>
</g>
<rect x="372" y="282" width="310" height="56" fill="#ffffff" stroke="#cccccc" />
<circle cx="390" cy="300" r="5" fill="#3182bd" />
<text x="402" y="304" font-size="11" fill="#222222">Frontier site set (numbers are site IDs)</text>
<circle cx="390" cy="322" r="5" fill="#ffffff" stroke="#e6550d" stroke-width="2" />
<text x="402" y="326" font-size="11" fill="#222222">Cost-minimizing set for its DC count, dominated</text>
<text x="330" y="418" text-anchor="middle" font-size="10" fill="#555555">Coverage = share of annual demand whose nearest open DC lies within 30 distance units</text>
</svg>

**Interpreting the results**

- **Cost-only optimization picks one DC.** Total cost rises with every added DC, because fixed and safety-stock costs grow faster than transport savings. Going from 1 to 5 DCs cuts transport cost by about 58%, but fixed plus safety-stock cost rises from 222,639 to 905,319. The service requirement, not cost minimization, justifies the larger network.
- **Pooling loss appears directly.** Safety-stock cost at five DCs (155,319) is about 2.1 times the single-DC value (72,639). The square-root law predicts about 2.2, and the difference reflects unequal demand across DCs.
- **Service-aware site choice is nearly free.** For three DCs, the cost-minimizing set covers 70.9% of demand, but swapping S6 for S5 raises coverage to 82.3% for only 211 more in annual cost. The 4-DC cost-minimizing set (79.4% coverage) is dominated by a 4-DC set with 90.8% coverage costing about 210 more.
- **Full coverage is costly.** Moving from 56.7% to 100% coverage multiplies total cost by about 2.4.
- **Diminishing return at the top.** The sixth DC adds 164,159 of annual cost and no coverage, because coverage is already complete. It only trims average distance from 13.8 to 13.0.
- [Inference] Including cycle stock and inbound transport would shift the absolute figures, but the structure (rising fixed and pooling costs against falling outbound cost) should persist. The exact crossover depends on geography and cost parameters.

### Estimating the Value of Service

The right service level depends on what service is worth. Common inputs are:

- Lost margin on unfulfilled demand, and the share of customers who wait (backorder) versus leave (lost sale)
- Contractual penalties and fines for late or short deliveries
- Expediting and premium freight cost when shortages occur
- Customer retention and lifetime value
- Price premium or market share linked to delivery speed

When these are uncertain, use the implied-cost approach. Compute the shortage cost that today's target implies, compare it to plausible values, and test a range of values for $p$ to see whether the recommended design is stable.

### Decision Framework

```mermaid
flowchart TD
    A["Define service metrics: CSL, fill rate, OTIF, delivery window"] --> B["Segment customers and products by value and variability"]
    B --> C["Build cost curves for each lever: inventory, network, transport"]
    C --> D["Generate Pareto frontier of cost versus service"]
    D --> E["Estimate value of service: margin, penalties, retention"]
    E --> F{"Marginal cost of next service point exceeds its value?"}
    F -->|"No"| G["Increase service target or add capacity"]
    F -->|"Yes"| H["Hold current target for this segment"]
    G --> D
    H --> I["Implement differentiated service policy"]
    I --> J["Monitor attained service and cost, recalibrate"]
    J --> C
```

### Tiered Supply Chain Considerations

- **Variability propagates upstream to downstream.** A Tier-1 supplier's lead-time standard deviation $\sigma_L$ enters the downstream safety stock formula multiplied by mean demand, so unreliable supply can outweigh demand uncertainty as a cost driver, as the lead-time example shows.
- **Service agreements by tier.** Define OTIF and lead-time targets with each supplier tier, and price them. A supplier with a longer or more variable lead time should be charged for the extra inventory it forces downstream.
- **Inventory positioning.** Holding stock at an upstream decoupling point (such as a component or semi-finished buffer) and finishing late can deliver the same customer service with less total inventory than holding finished goods everywhere. Multi-echelon models quantify this.
- **Visibility limits.** Tier-2 and Tier-3 performance is often only partly visible, so treat their variability as an uncertain input and test sensitivity.

### Common Pitfalls

| Pitfall | Consequence and remedy |
| --- | --- |
| Mixing service metrics (cycle service level treated as fill rate) | Wrong cost estimates; state the metric explicitly |
| Uniform service targets across all items | Over-stocking some items and under-serving others; segment and optimize |
| Ignoring lead-time variability | Understated safety stock; include $\sigma_L$ in $\sigma_{LT}$ |
| Assuming linear cost of service | Underestimates the cost of the last points; build the full cost curve |
| Measuring only cost-minimal network designs | Misses cheap service gains; evaluate the frontier |
| Using unrealistic shortage costs | Skewed targets; back out implied costs and test ranges |
| Assuming independent demand across locations | Overstates pooling benefit when demand is correlated; check correlation |
| Treating a single run as final | False precision; run sensitivity analysis on cost and service inputs |

**Conclusion**

Service and cost trade off along a curve, not a line: the first points of service are cheap and the last are very expensive. The efficient way to set service is to define metrics precisely, differentiate by segment, build explicit cost curves for inventory, network, and transport levers, and compare the marginal cost of each service step to its value. In network design, the frontier of cost against coverage often contains cheap improvements that cost-only optimization misses, and in tiered chains, reducing upstream variability can deliver service more cheaply than adding stock.

**Related Topics**

- Safety stock and reorder-point policy optimization
- Multi-echelon inventory and guaranteed-service models
- Facility location with coverage constraints (set covering, maximal covering)
- Pareto frontiers, epsilon-constraint, and multi-objective optimization
- Inventory pooling, postponement, and risk pooling strategies
- Transportation mode selection and premium freight analysis
- Service level agreements and OTIF performance measurement
- Cost-to-serve analysis and customer segmentation