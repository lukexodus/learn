## Safety Stock Placement Across Tiers


### Overview

**Safety stock placement** is the decision of *where* in a multi-tier supply chain to hold buffer inventory (suppliers, plants, central distribution centers, regional distribution centers, retailers), rather than only *how much* to hold at each location. Total inventory cost depends on both the amount of safety stock and the tier that holds it. Upstream units are cheaper to hold because less value has been added. Aggregated demand at upstream tiers is relatively less variable. Downstream units respond faster to customers and shield them from long replenishment times.

**Key Points**

- Placement decides which stages act as **buffers** (hold stock and quote short service times) and which act as **pass-through** stages (hold little or no safety stock).
- A stage's safety stock covers only its **net replenishment time**, the part of its lead time that suppliers' service commitments do not absorb. Placing stock at one tier shortens the exposure window of the tiers around it.
- Four forces drive placement: **risk pooling** (favors upstream), **value-added holding cost** (favors upstream), **lead-time exposure** (favors holding stock just downstream of long or uncertain lead times), and **customer response requirements** (favor downstream).
- Safety stock cost is **concave** in service times, so good solutions are **extreme**: a stage either holds stock to cover its full window or holds none. Evenly spreading stock across tiers is rarely optimal.
- Minimizing holding **cost** is not the same as minimizing **units**. The cheapest plan can hold more total units if they sit at cheaper tiers.
- Optimal placement can change discontinuously when costs, lead times, or correlations cross a threshold, so sensitivity analysis is essential.
- Standard models assume independent demand over time, deterministic lead times, and bounded (or $z$-truncated) demand. Realized service should be validated by simulation [Inference: how closely realized service tracks the nominal target depends on the demand process].

### Foundations Refresher

**Safety stock** is the buffer inventory held above expected demand to protect against uncertainty. For a stage with per-period demand standard deviation $\sigma$, safety factor $z$ (the standard normal quantile of the target cycle service level), and a coverage window of $\tau$ periods,

$$SS=z\,\sigma\sqrt{\tau}$$

**Net replenishment time** $\tau_i=SI_i+T_i-S_i$ is the window that stage $i$'s safety stock must cover. Here $T_i$ is the stage's processing or transit time, $SI_i$ is the inbound service time (the longest guaranteed service time among its suppliers), and $S_i$ is the outbound service time the stage guarantees to its customers.

**Guaranteed-service model (GSM)** is the framework (Simpson, 1958; Graves and Willems, 2000) that chooses the service times $S_i$ to minimize total safety stock holding cost, under the assumptions of bounded demand, periodic base-stock control, and deterministic lead times:

$$\min\ \sum_i h_i\,z_i\,\sigma_i\sqrt{SI_i+T_i-S_i}$$

subject to $SI_i\ge S_j$ for each supplier $j$ of stage $i$, $S_i\le SI_i+T_i$, and $S_i\le s_i$ for customer-facing stages, where $s_i$ is the externally promised service time.

**Risk pooling** is the reduction in relative demand uncertainty when demands are aggregated. For independent demands the aggregate standard deviation is $\sqrt{\sum_k\sigma_k^2}$, which is smaller than $\sum_k\sigma_k$.

**Value-added holding cost.** $h_i$ is the holding cost per unit per period of the stage's *output*, which includes the cost of everything added up to that stage. It generally rises toward the customer.

**Decoupling point.** A stage that holds buffer stock and separates forecast-driven upstream operations from demand-driven downstream operations.

### Why Placement Matters

Holding all safety stock at the customer-facing tier gives fast service, but the stock is expensive and covers the entire cumulative lead time. Holding it only at the raw-material tier is cheap per unit, but customers then wait through every downstream lead time. Real networks sit between these extremes, and the best intermediate arrangement is usually not obvious.

Placement also changes *what risk is covered*:

- Stock at an upstream tier protects against upstream lead-time and supply variability for every downstream node at once.
- Stock at a downstream tier protects only that node, but also covers local demand fluctuation instantly.
- Stock at a middle tier can cut the exposure windows of both neighbors.

### Placement Drivers

| Driver | Favors upstream / aggregated tier | Favors downstream / customer-facing tier |
| --- | --- | --- |
| **Demand correlation across sites** | Low (large pooling gain) | High (little pooling gain) |
| **Number of downstream nodes** | Many | Few |
| **Value added downstream** | Large (upstream unit is much cheaper) | Small |
| **Customer response time** | Loose | Tight |
| **Upstream lead time** | Long and deterministic (pooled exposure is large) | Short |
| **Supply variability** | Stock sits just *downstream* of the unreliable link | n/a |
| **Product variety** | High (generic stock serves many variants) | Low |
| **Shelf life or obsolescence risk** | Generic or low-risk items | Item-specific variants held minimally |
| **Transportation economics** | Consolidated inbound flows | Small frequent outbound drops are costly |
| **Disruption exposure** | Hold buffers at several tiers or sites | Single-site concentration is risky |

### Mathematical Foundation

#### Single Stage

For lead time $L$ (periods), per-period demand mean $\mu$, and standard deviation $\sigma$ (independent across periods), demand over lead time has standard deviation $\sigma\sqrt{L}$. Safety stock grows with the **square root** of the coverage window, so splitting a window of length $\tau$ into two covered windows $\tau_a+\tau_b=\tau$ costs more in units than covering it once:

$$\sqrt{\tau_a}+\sqrt{\tau_b}\ \ge\ \sqrt{\tau_a+\tau_b}$$

This is why covering a window at **one** stage is cheaper in units than covering pieces of it at several stages. The inequality is the root of the extreme-point structure described below.

#### Pooling with Correlation

If $n$ downstream nodes with equal standard deviation $\sigma$ and common pairwise correlation $\rho$ are served by one upstream stage, the upstream demand standard deviation is

$$\sigma_{agg}=\sigma\sqrt{n\left[1+(n-1)\rho\right]}$$

Per unit of downstream demand, the pooling factor is $\sqrt{[1+(n-1)\rho]/n}$. It equals $1/\sqrt{n}$ when $\rho=0$ and $1$ when $\rho=1$, and it never falls below $\sqrt{\rho}$ as $n\to\infty$ for $\rho\ge0$.

#### Supply (Lead-Time) Variability

When lead time has mean $\bar{L}$ and standard deviation $\sigma_{LT}$, demand over lead time has standard deviation

$$\sigma_{LTD}=\sqrt{\bar{L}\,\sigma^2+\mu^2\sigma_{LT}^2}$$

The demand term pools across nodes, but the lead-time term scales with $\mu^2$. If all nodes share the *same* lead-time realization (a common supplier delay), the lead-time term behaves as perfectly correlated and gains almost nothing from pooling. Placement implication: protection against shared supply variability should sit at a stage **downstream of the unreliable link**, close enough to each consumer that the delay cannot propagate, and the pooling benefit applies mainly to the demand component.

#### Concavity and Extreme Points

Each term $h_iz_i\sigma_i\sqrt{\tau_i}$ is a concave function of a linear expression in the service times. A concave objective over a polyhedron attains its minimum at a vertex. In GSM this means that in an optimal plan each stage has either $\tau_i=0$ (pass-through, no safety stock) or $S_i=0$ (serves downstream demand from stock, holding a full window). Graves and Willems (2000) exploit this to enumerate candidate service times by dynamic programming on spanning-tree networks, and Magnanti, Shen, Shu, Simchi-Levi, and Teo (2006) and Humair and Willems (2011) extend the approach to general acyclic networks.

For a serial chain whose final stage must serve customers from stock ($S_N=0$), a placement plan is therefore fully described by the **set of stocking stages**. If stocking stages are $i_1<i_2<\dots<i_m=N$, each stocking stage covers the sum of all processing times between itself and the previous stocking stage (or the start of the chain):

$$\tau_{i_k}=\sum_{j=i_{k-1}+1}^{i_k}T_j,\qquad i_0=0$$

All stages between stocking stages pass demand through.

#### Two-Tier Break-Even Rule

Consider one upstream stage with processing time $T_0$ and holding cost $h_w$ supplying $n$ identical downstream nodes, each with processing time $T_r$, holding cost $h_r$, demand standard deviation $\sigma$, correlation $\rho$, and customer service time zero. Two extreme plans:

- **Upstream stocking:** the upstream stage covers $T_0$ and each node covers $T_r$.
- **Downstream-only stocking:** each node covers $T_0+T_r$ and the upstream stage holds nothing.

Per node and per unit of $z\sigma$, the costs are

$$c_{up}=h_w\sqrt{T_0}\sqrt{\tfrac{1+(n-1)\rho}{n}}+h_r\sqrt{T_r},\qquad c_{down}=h_r\sqrt{T_0+T_r}$$

Upstream stocking is cheaper when

$$h_w\sqrt{T_0}\,\sqrt{\frac{1+(n-1)\rho}{n}}<h_r\left(\sqrt{T_0+T_r}-\sqrt{T_r}\right)$$

For independent demand ($\rho=0$), the critical number of nodes above which upstream stocking wins is

$$n^*=T_0\left(\frac{h_w}{h_r\left(\sqrt{T_0+T_r}-\sqrt{T_r}\right)}\right)^2$$

The rule shows how the drivers interact: more nodes, lower correlation, a larger holding-cost gap, and a longer upstream window all favor upstream stocking. It covers only the two extreme plans, so partial service-time quotes should still be checked against it in a full optimization.

### Worked Example: Four-Tier Serial Chain

**Example**

A four-stage serial chain:

| Stage | Name | Processing time $T$ (days) | Holding cost $h$ ($ per unit-day) |
| --- | --- | --- | --- |
| 1 | Raw material | 2 | 0.50 |
| 2 | Fabrication | 4 | 1.00 |
| 3 | Assembly | 3 | 2.50 |
| 4 | Distribution (customer-facing) | 1 | 3.00 |

Demand standard deviation is $\sigma=25$ units per day at every stage, $z=1.645$ (so $z\sigma=41.125$), raw material is available immediately ($SI_1=0$), and customers are served from stock ($S_4=0$). The stage 4 must hold stock, so the question is which of stages 1, 2, and 3 should also hold stock. That gives $2^3=8$ extreme plans.

```python
import math
from itertools import combinations

z, sigma = 1.645, 25.0
T = [2, 4, 3, 1]                 # raw material, fabrication, assembly, distribution
h = [0.50, 1.00, 2.50, 3.00]     # holding cost per unit-day of each stage's output
N = len(T)

def plan_cost(stocked):
    """Stocking stages hold stock and quote zero service time; all others pass through."""
    tau, prev = {}, -1
    for i in sorted(stocked):
        tau[i] = sum(T[prev + 1:i + 1])
        prev = i
    cost = sum(h[i] * z * sigma * math.sqrt(t) for i, t in tau.items())
    return cost, tau

plans = []
for k in range(N):
    for subset in combinations(range(N - 1), k):
        stocked = sorted(set(subset) | {N - 1})   # customer-facing stage must hold stock
        cost, tau = plan_cost(stocked)
        plans.append((cost, stocked, tau))

plans.sort(key=lambda p: p[0])
for cost, stocked, tau in plans:
    print(f"stocked={tuple(i + 1 for i in stocked)}  "
          f"tau={tuple(tau[i] for i in stocked)}  cost/day={cost:7.2f}")
```

**Output**

```text
stocked=(2, 4)  tau=(6, 4)  cost/day= 347.49
stocked=(1, 2, 4)  tau=(2, 4, 4)  cost/day= 358.08
stocked=(1, 4)  tau=(2, 8)  cost/day= 378.04
stocked=(4,)  tau=(10,)  cost/day= 390.15
stocked=(2, 3, 4)  tau=(6, 3, 1)  cost/day= 402.19
stocked=(1, 2, 3, 4)  tau=(2, 4, 3, 1)  cost/day= 412.78
stocked=(1, 3, 4)  tau=(2, 7, 1)  cost/day= 424.47
stocked=(3, 4)  tau=(9, 1)  cost/day= 431.81
```

Numerical output may vary slightly by library version and floating-point handling.

**Optimal plan: stock at Fabrication and Distribution**

| Stage | $T$ | $h$ | $SI$ | $S$ | $\tau$ | Safety stock (units) | Holding cost per day ($) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 Raw material | 2 | 0.50 | 0 | 2 | 0 | 0 | 0.00 |
| 2 Fabrication | 4 | 1.00 | 2 | 0 | 6 | 100.74 | 100.74 |
| 3 Assembly | 3 | 2.50 | 0 | 3 | 0 | 0 | 0.00 |
| 4 Distribution | 1 | 3.00 | 3 | 0 | 4 | 82.25 | 246.75 |
| **Total** |  |  |  |  |  | **183.0** | **347.49** |

**Interpretation**

- Fabrication is the **decoupling point**. It covers the long raw-material-plus-fabrication window (6 days) at a low unit holding cost. Assembly passes demand through, because its 3-day window can be absorbed by the buffer at distribution.
- The optimal plan costs about 10.9% less than holding everything at the customer-facing stage ($390.15), and about 15.8\% less than holding stock at every stage ($412.78).
- It holds *more units* than the single-stage plan (183.0 versus $41.125\sqrt{10}\approx130.1$) yet costs less, because 100.7 of those units sit at a stage whose unit cost is a third of the distribution stage's. **Cost minimization, not unit minimization, drives placement.**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" role="img">
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Optimal Safety Stock Placement, Four-Tier Serial Chain (svg_diagram)</text>
<rect x="30" y="45" width="150" height="55" rx="6" fill="#4f81bd" fill-opacity="0.3" stroke="currentColor" />
<text x="105" y="67" text-anchor="middle" font-size="12" fill="currentColor">Stage 1: Raw material</text>
<text x="105" y="85" text-anchor="middle" font-size="11" fill="currentColor">T=2, S=2, tau=0</text>
<rect x="200" y="45" width="150" height="55" rx="6" fill="#9bbb59" fill-opacity="0.45" stroke="currentColor" />
<text x="275" y="67" text-anchor="middle" font-size="12" fill="currentColor">Stage 2: Fabrication</text>
<text x="275" y="85" text-anchor="middle" font-size="11" fill="currentColor">T=4, S=0, tau=6</text>
<rect x="370" y="45" width="150" height="55" rx="6" fill="#4f81bd" fill-opacity="0.3" stroke="currentColor" />
<text x="445" y="67" text-anchor="middle" font-size="12" fill="currentColor">Stage 3: Assembly</text>
<text x="445" y="85" text-anchor="middle" font-size="11" fill="currentColor">T=3, S=3, tau=0</text>
<rect x="540" y="45" width="150" height="55" rx="6" fill="#f79646" fill-opacity="0.45" stroke="currentColor" />
<text x="615" y="67" text-anchor="middle" font-size="12" fill="currentColor">Stage 4: Distribution</text>
<text x="615" y="85" text-anchor="middle" font-size="11" fill="currentColor">T=1, S=0, tau=4</text>
<line x1="180" y1="72" x2="198" y2="72" stroke="currentColor" stroke-width="1.5" marker-end="url(#spArrow)" />
<line x1="350" y1="72" x2="368" y2="72" stroke="currentColor" stroke-width="1.5" marker-end="url(#spArrow)" />
<line x1="520" y1="72" x2="538" y2="72" stroke="currentColor" stroke-width="1.5" marker-end="url(#spArrow)" />
<line x1="30" y1="300" x2="690" y2="300" stroke="currentColor" stroke-width="1.5" />
<rect x="245" y="179" width="60" height="121" fill="#9bbb59" fill-opacity="0.6" stroke="currentColor" />
<text x="275" y="171" text-anchor="middle" font-size="12" fill="currentColor">100.7 units</text>
<rect x="585" y="201" width="60" height="99" fill="#f79646" fill-opacity="0.6" stroke="currentColor" />
<text x="615" y="193" text-anchor="middle" font-size="12" fill="currentColor">82.3 units</text>
<text x="105" y="288" text-anchor="middle" font-size="11" fill="currentColor">0 (pass-through)</text>
<text x="445" y="288" text-anchor="middle" font-size="11" fill="currentColor">0 (pass-through)</text>
<text x="360" y="322" text-anchor="middle" font-size="11" fill="currentColor">Safety stock per stage: z = 1.645, sigma = 25 per day, total holding cost 347.49 per day</text>
</svg>

**Sensitivity: holding cost at Fabrication**

Raising the Fabrication holding cost $h_2$ (all else fixed) shifts the decoupling point suddenly instead of gradually:

| $h_2$ ($ per unit-day) | Best stocking stages | Cost per day ($) |
| --- | --- | --- |
| 1.00 | (2, 4) | 347.49 |
| 1.25 | (2, 4) | 372.67 |
| 1.30 | (2, 4) | 377.71 |
| 1.35 | (1, 4) | 378.04 |
| 1.60 | (1, 4) | 378.04 |

The breakpoint is $h_2\approx1.303$, found by equating the cost of plan (2, 4) with plan (1, 4). Below it, Fabrication holds the buffer. Above it, the buffer moves to Raw material and the cost stays flat, because the optimal plan no longer involves Fabrication's holding cost. This discontinuous behavior is typical of concave placement problems [Inference: real networks with more stages and many SKUs can show similar thresholds, which makes parameter sensitivity checks important].

### Worked Example: Central Warehouse and Regional Distribution Centers

**Example**

A central warehouse (processing time $T_0=6$ days, holding cost $2.00 per unit-day, no inbound delay) supplies $n=6$ regional distribution centers. Each regional DC has $T_r=2$ days, holding cost $2.40 per unit-day, independent daily demand with $\sigma=40$ units, and a customer service time of zero. With $z=1.645$, the warehouse's demand standard deviation is $40\sqrt{6}\approx97.98$. If the warehouse quotes service time $S_0$ to the regional DCs, then the warehouse covers $\tau_0=6-S_0$ days and each regional DC covers $\tau_r=S_0+2$ days.

```python
import math

z, n, sig_r = 1.645, 6, 40.0
T0, Tr, h_w, h_r = 6, 2, 2.0, 2.4
sig_w = sig_r * math.sqrt(n)

for S0 in range(0, T0 + 1):
    tau_w, tau_r = T0 - S0, S0 + Tr
    ss_w = z * sig_w * math.sqrt(tau_w)
    ss_r = z * sig_r * math.sqrt(tau_r)
    cost = h_w * ss_w + n * h_r * ss_r
    print(f"S0={S0}  SS_w={ss_w:6.1f}  SS_r(each)={ss_r:6.1f}  cost/day={cost:8.2f}")
```

**Output**

```text
S0=0  SS_w= 394.8  SS_r(each)=  93.1  cost/day= 2129.60
S0=1  SS_w= 360.4  SS_r(each)= 114.0  cost/day= 2361.96
S0=2  SS_w= 322.4  SS_r(each)= 131.6  cost/day= 2539.75
S0=3  SS_w= 279.2  SS_r(each)= 147.1  cost/day= 2677.05
S0=4  SS_w= 227.9  SS_r(each)= 161.2  cost/day= 2776.82
S0=5  SS_w= 161.2  SS_r(each)= 174.1  cost/day= 2829.25
S0=6  SS_w=   0.0  SS_r(each)= 186.1  cost/day= 2679.99
```

Numerical output may vary slightly by library version and floating-point handling.

**Interpretation**

- Cost is **not monotonic** in $S_0$. It rises from $2,129.60 at $S_0=0$ to a peak of $2,829.25 at $S_0=5$, then falls to $2,679.99 at $S_0=6$. This is the concavity of the objective: the middle quotes split protection across both tiers and are dominated by an extreme plan.
- Stocking at the warehouse ($S_0=0$) is cheapest, with 394.8 units at the warehouse and $6\times93.1\approx558.3$ at the regions, about 953 units in total. Stocking only at the regions requires $6\times186.1\approx1{,}116.7$ units, which is more units *and* more cost.

**Break-even number of regional DCs**

Applying the two-tier break-even rule gives $n^*=6\left(\dfrac{2.0}{2.4\,(\sqrt{8}-\sqrt{2})}\right)^2\approx2.08$. Upstream stocking therefore wins for three or more regional DCs:

```python
import math
z, sig_r = 1.645, 40.0
T0, Tr, h_w, h_r = 6, 2, 2.0, 2.4

for n in [1, 2, 3, 4, 6, 10]:
    central = z*sig_r*(h_w*math.sqrt(n)*math.sqrt(T0) + n*h_r*math.sqrt(Tr))
    retail_only = z*sig_r*n*h_r*math.sqrt(T0 + Tr)
    print(f"n={n:<2d}  central={central:8.2f}  retail_only={retail_only:8.2f}")
```

**Output**

```text
n=1   central=  545.69  retail_only=  446.67
n=2   central=  902.54  retail_only=  893.33
n=3   central= 1228.33  retail_only= 1340.00
n=4   central= 1538.04  retail_only= 1786.66
n=6   central= 2129.60  retail_only= 2679.99
n=10  central= 3252.70  retail_only= 4466.65
```

**Sensitivity to correlation.** For $n=6$, upstream stocking stays optimal while $\rho$ is below the threshold where $\sqrt{(1+5\rho)/6}=\dfrac{2.4(\sqrt{8}-\sqrt{2})}{2\sqrt{6}}\approx0.693$, which gives $\rho^*=0.376$. For example, at $\rho=0.3$ the left side of the break-even inequality is about 3.16 against a right side of 3.39, so the warehouse still wins. At $\rho=0.5$ the left side is about 3.74, so holding stock only at the regional DCs becomes cheaper. Correlated demand therefore erodes the case for upstream placement even when the number of sites is unchanged.

### Worked Example: Supply Variability

**Example**

A distribution site faces daily demand with $\mu=100$ and $\sigma=30$. Replenishment lead time has mean $\bar{L}=5$ days and standard deviation $\sigma_{LT}=1.5$ days.

- Demand-only lead-time standard deviation: $\sqrt{5\times30^2}=\sqrt{4500}\approx67.08$.
- With lead-time variability: $\sigma_{LTD}=\sqrt{5\times900+100^2\times1.5^2}=\sqrt{4500+22500}=\sqrt{27000}\approx164.32$.

Supply variability dominates, by a factor of about 2.4. Now consider four such sites sharing one supplier and one shared lead-time realization (so a supplier delay hits all sites together):

| Case | Separate (sum over 4 sites) | Pooled (one stocking point) | Reduction from pooling |
| --- | --- | --- | --- |
| Demand variability only | $4\times67.08=268.33$ | $\sqrt{4\times4500}=134.16$ | 50.0% |
| Demand plus shared lead-time variability | $4\times164.32=657.27$ | $\sqrt{5\times3600+400^2\times1.5^2}=\sqrt{378000}\approx614.82$ | 6.5% |

Pooling halves the demand component but barely reduces the shared-delay component, because the aggregate mean demand ($400$) multiplies the same lead-time deviation. Placement implication: pooling alone does not protect a network from a common supplier delay. Reducing that risk calls for a buffer *downstream of the unreliable supplier link*, a second source, or lead-time improvement at the source. The numbers assume the same lead-time realization applies to all sites. Independent lead times across sites would pool both terms.

### Worked Example: Postponement and Product Variety

**Example**

A generic intermediate item (processing time 5 days, holding cost $2.00 per unit-day) is finished into $4$ variants (finishing time 1 day, holding cost $2.50 per unit-day for the finished variant). Each variant has independent daily demand with $\sigma=30$ and $z=1.645$, so $z\sigma=49.35$.

- **All stock at variant level** (each variant covers the full 6-day window): $4\times2.50\times49.35\times\sqrt{6}\approx\$1{,}208.82$ per day.
- **Postponement** (generic stock covers 5 days at aggregate $\sigma=30\sqrt{4}=60$, and each variant holds a 1-day buffer):
- Generic: $2.00\times(1.645\times60)\times\sqrt{5}=2.00\times98.7\times2.236\approx\$441.40$
- Variants: $4\times2.50\times49.35\times1=\$493.50$
- Total: about $934.90 per day

Delaying differentiation cuts the cost by about 22.7%. The generic stage pools demand across all four variants, and only the short finishing step is covered at variant level. The gain depends on variant demands being weakly correlated and on finishing being fast enough to meet customer response times.

### Stochastic-Service Perspective

GSM assumes bounded demand and an absolute service guarantee. The alternative family of **stochastic-service models** allows stockouts and backorders and optimizes fill rates or backorder penalties. For a serial system without fixed ordering costs, Clark and Scarf (1960) showed that an **echelon base-stock policy** is optimal. Echelon stock of a stage means the stock at that stage plus everything downstream, including units in transit between them. The model charges each stage its incremental (echelon) holding cost $e_j=h_j-h_{j+1}$.

Two placement insights carry over from that analysis:

- Because upstream stock is cheaper than downstream stock, the customer-facing stage stocks to a *higher* critical fractile than a stand-alone newsvendor. For a two-stage chain with backorder penalty $p$ and installation holding costs $h_1\ge h_2$, the downstream critical fractile is $(p+h_2)/(p+h_1)$, versus $p/(p+h_1)$ if stage 1 ignored the upstream stage.
- Stock at an upstream stage is only useful if it can be shipped on time, so upstream stock cannot fully replace downstream stock when transport lead times are long.

Stochastic-service models are exact for serial systems but hard to scale to general networks with many SKUs. GSM scales better and is the common basis for strategic placement, with stochastic-service formulas and simulation used to check service on critical items.

### Decision Framework

```mermaid
flowchart TD
    A["Network of stages with lead times, costs, demand variability"] --> B{"Customer response time tight?"}
    B -- "Yes" --> C["Customer-facing stage must hold stock (S = 0)"]
    B -- "No" --> D["Customer-facing stage may quote a positive service time"]
    C --> E{"Many downstream nodes with low demand correlation?"}
    D --> E
    E -- "Yes" --> F["Favor stock at the aggregating upstream stage (risk pooling)"]
    E -- "No" --> G["Favor stock at downstream nodes"]
    F --> H{"Large value added between upstream and downstream tiers?"}
    G --> H
    H -- "Yes" --> I["Push stock upstream where holding cost per unit is lower"]
    H -- "No" --> J["Placement driven mainly by lead-time windows"]
    I --> K{"Supply delays shared by all nodes?"}
    J --> K
    K -- "Yes" --> L["Add buffer downstream of unreliable link or secondary source"]
    K -- "No" --> M["Solve placement: DP for serial or tree, MIP for general networks"]
    L --> M
    M --> N["Validate by simulation and test sensitivity of the decoupling point"]
```

### Placement Heuristics

| Situation | Typical placement | Rationale |
| --- | --- | --- |
| Long, stable upstream lead time and low value added early | Hold a strategic buffer at the stage that ends the long window | Cheap units cover a long exposure window once |
| Many regional nodes, weakly correlated demand | Central stock plus small regional buffers | Pooling reduces required stock |
| Highly correlated demand across sites | Stock closer to demand | Little pooling gain, so faster response wins |
| High variety, late differentiation possible | Stock generic item upstream of customization | Variant demand pooled at the generic stage |
| Unreliable or single-source supplier | Buffer just downstream of the supplier link | Prevents delay propagation |
| Perishable or obsolescence-prone items | Minimize stock at specific variants, favor short windows | Limits write-off exposure |
| Very low-volume, lumpy demand | Central stock with expedited shipment | Normal-based formulas are weak, and pooling helps most |

### Practical Considerations

- **Cycle stock and pipeline stock.** Safety stock placement does not capture inventory driven by order quantities or transit time. Total inventory is safety stock plus cycle stock (about half the order quantity per stage) plus pipeline stock (about $\mu T_i$ per link). A placement that reduces safety stock can raise cycle stock if it forces smaller or less frequent lots.
- **Lot sizes and minimum order quantities.** Large minimum quantities upstream can make upstream buffers larger than the formula suggests.
- **Capacity constraints.** The model assumes stages can always fill orders within their quote. Tight capacity can break the service-time guarantee, and extensions add capacity limits only approximately.
- **Physical and contractual constraints.** Some tiers cannot hold stock (no storage, customer or regulatory restrictions), so certain stages must be forced to pass through or forced to hold stock.
- **Disruption resilience.** Cost-minimal plans concentrate stock at few stages. For critical items, hold strategic reserves at a second site or tier even when the cost model does not require it.
- **Multi-SKU networks.** Shared stages aggregate demand from several products using usage factors and correlation. Plans are usually computed per product family and then reconciled at shared resources.
- **Service level definition.** The $z$ factor commonly targets a cycle service level, while customers experience fill rate. The two differ, and the conversion depends on the order quantity and the demand distribution [Inference].
- **Non-stationary demand.** Seasonality changes $\sigma$ and the best placement over the year. Graves and Willems (2008) extend GSM to non-stationary demand.

### Implementation Guidance

1. **Define the network.** List stages, processing and transit times, supplier-customer links, usage factors, and holding costs that reflect cumulative value added.
2. **Estimate variability.** Compute demand standard deviation from forecast errors (not raw demand) at customer-facing stages over horizons that match the lead times. Estimate correlation across sites from forecast errors.
3. **Set service commitments.** Record the maximum service time $s_i$ promised externally at each customer-facing stage.
4. **Choose $z$ per stage** to match service targets, and document how the bounded-demand guarantee is being approximated.
5. **Solve the placement problem** with a dynamic program (serial or tree) or a mixed-integer program or heuristic (general acyclic networks).
6. **Run sensitivity analysis** on holding costs, lead times, correlation, and service targets to locate thresholds where the decoupling point jumps.
7. **Add cycle and pipeline stock** to obtain the full inventory plan.
8. **Validate by simulation** with realistic demand, lead-time variability, batching, and capacity limits, and check delivered service per stage.
9. **Translate service times into commitments.** Upstream stages must be held to the service times the optimization assumes, through contracts or internal service agreements.
10. **Review periodically.** Re-optimize when costs, lead times, demand patterns, or customer commitments change materially.

### Limitations and Assumptions

- Guaranteed service needs bounded demand. With unbounded demand and a $z$-based safety factor, delivered service is probabilistic and can fall short of the nominal target.
- The $\sqrt{\tau}$ scaling assumes demand is independent across time. Autocorrelated demand requires adjusted variance estimates.
- Lead times are deterministic in the base model. Stochastic lead times need the extended formula, and shared supply delays are not reduced by pooling.
- Extreme-point solutions can be sensitive: small parameter changes may move the decoupling point.
- Service times are integers in standard formulations, so the time discretization affects results.
- Costs here cover safety stock only. Transportation, handling, facility, and obsolescence costs can reverse a purely inventory-based placement.
- All numerical examples use the stated parameters and rounded figures, and behavior in real networks may vary.

**Conclusion**

Safety stock placement across tiers decides which stages buffer uncertainty and which pass demand through. A stage's safety stock covers only its net replenishment time, so placing a buffer at one stage shortens the exposure windows of its neighbors. The concave cost structure produces extreme plans: a few strategic buffers, usually where value added is still low and demand aggregation is high, with pass-through stages in between. The best placement depends on pooling, correlation, value-added holding costs, lead-time structure, and customer response requirements, and it can shift abruptly when those parameters cross thresholds. Sound practice computes placement with an appropriate model, checks sensitivity, adds cycle and pipeline stock, and validates delivered service by simulation.

**Related Topics**

- Guaranteed-service model and dynamic programming for serial and tree networks
- Multiechelon inventory theory and echelon base-stock policies
- Risk pooling and centralization effects
- Postponement, delayed differentiation, and component commonality
- Decoupling points and customer order penetration points
- Supply and lead-time variability in safety stock calculation
- Service level definitions: cycle service level, fill rate, and guaranteed service
- Cycle stock, pipeline stock, and lot sizing across tiers
- Inventory placement for non-stationary demand
- Simulation-based validation and resilience-oriented buffering