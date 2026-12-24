## Multiechelon Inventory Theory


### Overview

A **multiechelon** (multi-level, multi-stage) inventory system is a supply network in which stock is held at several tiers, such as suppliers, plants, central distribution centers (DCs), regional DCs, and retailers. Each tier replenishes from the tier above it. **Multiechelon inventory theory** is the body of models that set stock levels, reorder policies, and service commitments jointly across tiers, rather than optimizing each location in isolation.

**Key Points**

- A tier's demand is the replenishment orders of the tier below it. This demand is usually lumpier and more variable than end-customer demand.
- A tier's effective lead time includes any stockout delay at its supplier tier, so stock levels and lead times interact across tiers.
- **Echelon stock** (a stage plus everything downstream of it) is the natural accounting unit. It yields clean decompositions of optimal policies.
- Exact optimal policies exist for serial systems (Clark and Scarf, 1960). Assembly systems reduce to serial ones under a balance assumption (Rosling, 1989). Distribution systems and general networks usually require approximations.
- Two modeling families dominate: **stochastic-service models** (backorders, fill rates; Clark-Scarf and METRIC-type models) and the **guaranteed-service model** (bounded demand and quoted service times).
- Optimal safety stock is often concentrated at a few strategic stocking points, not spread evenly across tiers.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Echelon** | A stage together with all stages downstream of it |
| **Installation stock** | On-hand inventory at a single stage only |
| **Echelon stock** | On-hand inventory at a stage and all downstream stages, plus units in transit among them |
| **Echelon inventory position** | Echelon stock plus units on order to the echelon from outside it, minus customer backorders |
| **Installation holding cost** $h_j$ | Cost to hold one unit at stage $j$ per period, which reflects value added up to and at $j$ |
| **Echelon holding cost** $e_j$ | Incremental holding cost, $e_j=h_j-h_{j+1}$ in a serial system, charged on every unit in echelon $j$ |
| **Echelon base-stock level** $S_j$ | Target echelon inventory position for stage $j$ |
| **Service time** | Time a stage quotes to its downstream customers (zero means ship from stock) |
| **Net replenishment time** | The part of a stage's lead time that safety stock must cover, because upstream service times do not absorb it |

The echelon inventory position of stage $j$ is

$$EIP_j=\sum_{k\in\mathcal{D}_j}OH_k+\sum_{k\in\mathcal{D}_j\setminus\{j\}}IT_k+OO_j-BO$$

where $\mathcal{D}_j$ is stage $j$ plus all downstream stages, $OH_k$ is on-hand stock at $k$, $IT_k$ is stock in transit into $k$ from within the echelon, $OO_j$ is stock on order to $j$ from outside the echelon, and $BO$ is customer backorders.

An **echelon base-stock policy** orders $q_j=(S_j-EIP_j)^+$ at stage $j$, limited by what the upstream stage can supply.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" role="img">
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Installation Stock vs Echelon Stock, Serial System (svg_diagram)</text>
<rect x="40" y="50" width="150" height="60" rx="6" fill="#4f81bd" fill-opacity="0.35" stroke="currentColor" />
<text x="115" y="76" text-anchor="middle" font-size="13" fill="currentColor">Stage 3</text>
<text x="115" y="95" text-anchor="middle" font-size="11" fill="currentColor">(upstream)</text>
<rect x="250" y="50" width="150" height="60" rx="6" fill="#9bbb59" fill-opacity="0.4" stroke="currentColor" />
<text x="325" y="76" text-anchor="middle" font-size="13" fill="currentColor">Stage 2</text>
<text x="325" y="95" text-anchor="middle" font-size="11" fill="currentColor">(intermediate)</text>
<rect x="460" y="50" width="150" height="60" rx="6" fill="#f79646" fill-opacity="0.4" stroke="currentColor" />
<text x="535" y="76" text-anchor="middle" font-size="13" fill="currentColor">Stage 1</text>
<text x="535" y="95" text-anchor="middle" font-size="11" fill="currentColor">(customer-facing)</text>
<line x1="190" y1="80" x2="248" y2="80" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="400" y1="80" x2="458" y2="80" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="610" y1="80" x2="668" y2="80" stroke="currentColor" stroke-width="1.5" marker-end="url(#arrow)" />
<text x="660" y="68" text-anchor="middle" font-size="11" fill="currentColor">Demand</text>
<line x1="460" y1="110" x2="460" y2="150" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="250" y1="110" x2="250" y2="200" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="40" y1="110" x2="40" y2="250" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="610" y1="110" x2="610" y2="250" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="460" y1="150" x2="610" y2="150" stroke="currentColor" stroke-width="2" />
<text x="535" y="170" text-anchor="middle" font-size="12" fill="currentColor">Echelon 1: Stage 1 only</text>
<line x1="250" y1="200" x2="610" y2="200" stroke="currentColor" stroke-width="2" />
<text x="430" y="220" text-anchor="middle" font-size="12" fill="currentColor">Echelon 2: Stages 2 and 1, plus transit between them</text>
<line x1="40" y1="250" x2="610" y2="250" stroke="currentColor" stroke-width="2" />
<text x="325" y="270" text-anchor="middle" font-size="12" fill="currentColor">Echelon 3: Stages 3, 2 and 1, plus all transit</text>
<text x="360" y="302" text-anchor="middle" font-size="11" fill="currentColor">Installation stock of a stage = on-hand at that single box only</text>
</svg>

### Why Single-Location Analysis Falls Short

Applying a standard single-location safety stock formula to each tier independently misstates both cost and service. The main reasons are:

1. **Demand propagation.** The demand a tier sees is its customers' orders, not end-customer demand. Batching, forecasting, and order-up-to rules usually amplify order variability as it moves upstream. This is the **bullwhip effect**, the growth of order variance at successive upstream tiers.
2. **Lead-time stretching.** If the supplier tier stocks out, the downstream tier's effective lead time becomes $L_j^{eff}=L_j+W_0$, where $W_0$ is the random stockout delay at the supplier. A fixed-lead-time analysis ignores this.
3. **Duplicated or misplaced protection.** Safety stock at two adjacent tiers can duplicate protection against the same uncertainty, while stock at the wrong tier can leave a risk uncovered.
4. **Cost structure.** Holding costs rise as value is added downstream, so a unit held upstream is cheaper than the same unit held downstream.

**Example**

Under an order-up-to policy with a $p$-period moving-average forecast, i.i.d. demand, and lead time $L$, the variance of orders relative to demand variance satisfies the lower bound (Chen, Drezner, Ryan, and Simchi-Levi, 2000):

$$\frac{\mathrm{Var}(q)}{\mathrm{Var}(D)}\ \ge\ 1+\frac{2L}{p}+\frac{2L^2}{p^2}$$

For $L=2$ and $p=5$ the bound is $1+0.8+0.32=2.12$. For two stages in series, each with its own forecasting and with $L=2$ and $p=5$, the amplification is at least $2.12^2\approx4.49$ under the same literature's decentralized result. If demand information is shared with both stages, the published bound is lower, which is why demand information sharing reduces upstream variability. These bounds hold only under the stated assumptions, and the notation for $L$ varies across texts.

### System Topologies and Known Results

| Topology | Structure | Typical Setting | Status of Theory |
| --- | --- | --- | --- |
| **Serial** | Each stage has one supplier and one customer | Plant, DC, retailer chain | Exact optimal echelon base-stock policy (Clark and Scarf) without fixed costs |
| **Assembly** | Each stage has many suppliers and one customer | Bill-of-materials assembly | Reduces to an equivalent serial system under a balance assumption (Rosling, 1989) |
| **Distribution (arborescent)** | Each stage has one supplier and many customers | Warehouse supplying retailers | Optimal policies are generally unknown, because the allocation problem is hard. Approximations are used |
| **General network** | Mixed convergent and divergent flows | Real multi-product networks | Heuristics, guaranteed-service MIP/DP, simulation-optimization |

### Echelon vs Installation Stock Policies

- An **installation stock policy** triggers each stage's replenishment from that stage's own inventory position only.
- An **echelon stock policy** triggers it from the stage's echelon inventory position, which uses system-wide information about everything downstream.

Echelon policies make cost accounting decomposable, because a stage's echelon stock is unaffected by internal shipments between stages. For serial and assembly systems, Axsäter and Rosling (1993) showed that the best echelon stock $(R,Q)$ policy is at least as good as the best installation stock $(R,Q)$ policy. For distribution systems neither class dominates in general.

### Deterministic Multiechelon Lot Sizing

When demand is deterministic at constant rate $D$, the problem is to choose order quantities (or reorder intervals) at each stage to balance fixed ordering costs $K_j$ against holding costs.

**Echelon holding cost.** For a serial system with installation holding costs $h_1\ge h_2\ge\dots$ (stage 1 downstream), set $e_j=h_j-h_{j+1}$. Each stage's cost can then be written in its own echelon terms.

**Lower bound.** Relaxing the requirement that stages order in coordinated multiples, and solving each stage's economic order quantity (EOQ) with its echelon holding cost, gives a lower bound on the cost of any nested policy:

$$LB=\sum_j\sqrt{2K_jD\,e_j}$$

**Power-of-two policies.** Reorder intervals are restricted to $T_j=2^{k_j}T_{base}$. Results attributed to Maxwell and Muckstadt (1985) and Roundy (1985, 1986) show:

- With a fixed base period, the policy is guaranteed within about 6% of the optimal cost.
- Optimizing the base period tightens this to about 2%.

**Example**

A two-stage serial system: stage 2 is a central DC and stage 1 is a retail DC.

- Annual demand $D=10{,}000$ units
- Ordering costs $K_1=\$50$ (retail) and $K_2=\$400$ (central)
- Installation holding costs $h_1=\$2.00$ and $h_2=\$1.20$ per unit-year, so $e_1=0.80$ and $e_2=1.20$

Lower bound: $\sqrt{2(50)(0.8)(10000)}+\sqrt{2(400)(1.2)(10000)}=894.4+3098.4=\$3{,}992.8$.

For a nested policy with $Q_2=nQ_1$, the optimal annual cost over $Q_1$ is $\sqrt{2D(K_1+K_2/n)(h_1+(n-1)h_2)}$:

| $n$ | Effective ordering cost $K_1+K_2/n$ | Effective holding rate $h_1+(n-1)h_2$ | Annual cost |
| --- | --- | --- | --- |
| 1 | $450.0 | $2.00 | $4,242.6 |
| 2 | $250.0 | $3.20 | $4,000.0 |
| 3 | $183.3 | $4.40 | $4,016.6 |
| 4 | $150.0 | $5.60 | $4,098.8 |

The best integer ratio is $n=2$, with $Q_1=1{,}250$ and $Q_2=2{,}500$. Its cost is about 0.2% above the relaxed lower bound.

**Output**

For $n=2$, the annual cost splits into ordering cost of $400 (retail) plus $1,600 (central) and holding cost of $2,000, for a total of $4,000.

### Stochastic Serial Systems: The Clark-Scarf Model

#### Setting

The Clark-Scarf (1960) model covers $N$ stages in series with these assumptions:

- Stage $N$ orders from an external supplier with unlimited supply, and stage $j$ supplies stage $j-1$.
- Stage 1 faces i.i.d. customer demand per period, and unmet demand is backordered at penalty $p$ per unit per period.
- Stage $j$ has deterministic lead time $L_j$.
- Holding costs are linear with $h_1\ge h_2\ge\dots\ge h_N\ge0$ and $h_{N+1}=0$, so $e_j=h_j-h_{j+1}\ge0$.
- There are no fixed ordering costs, and $H=\sum_je_j=h_1$.

Total cost can be rewritten as echelon holding costs on signed echelon inventory levels plus an adjusted penalty of $p+H$ on backorders. Let $D^{(l)}$ denote demand over $l$ periods and $\mu$ the mean demand per period.

#### Recursive Cost Functions

Stage 1:

$$G_1(y)=e_1\big(y-\mu(L_1+1)\big)+(p+H)\,\mathbb{E}\big[(D^{(L_1+1)}-y)^+\big]$$

For $j\ge2$:

$$G_j(y)=e_j\big(y-\mu(L_j+1)\big)+\mathbb{E}\Big[G_{j-1}\big(\min\{y-D^{(L_j)},\,S^*_{j-1}\}\big)\Big]$$

Each $G_j$ is convex, and $S_j^*=\arg\min_yG_j(y)$. Timing and notational conventions vary across textbooks, so verify against a specific source before implementing.

#### Optimal Policy

An **echelon base-stock policy** is optimal. Each stage $j$ orders up to its echelon level $S_j^*$ when upstream stock allows, and ships whatever is available otherwise. The recursion shows the multistage problem decomposes into a sequence of single-location problems. The cost function of stage $j$ embeds the downstream cost of upstream shortages through the term $\min\{\cdot,S_{j-1}^*\}$.

**Stage 1 newsvendor form.** Minimizing $G_1$ gives a critical fractile that depends only on the cost structure:

$$P\big(D^{(L_1+1)}\le S_1^*\big)=\frac{p+h_2}{p+h_1}$$

For normal demand, $S_1^*=\mu(L_1+1)+z_1\sigma\sqrt{L_1+1}$, where $z_1=\Phi^{-1}\!\big(\tfrac{p+h_2}{p+h_1}\big)$. Because upstream stock is cheaper than downstream stock, stage 1 stocks to a higher fractile than a stand-alone newsvendor with fractile $p/(p+h_1)$, since a shortage at stage 1 can be avoided by upstream stock that costs less to hold.

**Example**

Take a two-stage serial system with penalty $p=\$9$, installation holding costs $h_1=\$2$ and $h_2=\$1$ (so $e_1=e_2=1$), $L_1=1$, and normal demand with $\mu=100$, $\sigma=30$ per period.

- Clark-Scarf fractile: $\frac{9+1}{9+2}=0.909$, so $z_1=1.335$ and $S_1^*=200+1.335(30)\sqrt2\approx256.6$.
- Stand-alone newsvendor fractile: $\frac{9}{9+2}=0.818$, so $z=0.908$ and $S=200+0.908(30)\sqrt2\approx238.5$.

The upstream level $S_2^*$ requires numerical evaluation of the $G_2$ recursion.

**Extensions.** Federgruen and Zipkin (1984) extended the analysis to infinite-horizon average-cost and discounted settings. Chen and Zheng (1994) developed lower bounds for continuous-review serial systems. With fixed ordering costs at multiple stages, closed-form optimal policies are generally not known. Shang and Song (2003) showed that newsvendor solutions bracket the echelon base-stock levels in serial systems and gave a simple heuristic based on them [Unverified: the near-optimal performance reported in their numerical studies should be checked against the original paper].

### Assembly Systems: Rosling's Equivalent Serial System

In an assembly system, several upstream components feed one downstream stage. Under the **long-run balance** assumption, Rosling (1989) showed that the system is equivalent to a serial system, so Clark-Scarf results apply. The practical consequence is that component stocks can be set stage by stage with the serial recursion once components are ordered appropriately by lead time and holding cost.

### Distribution Systems: Allocation, Balance, and METRIC

#### The Allocation Problem

In a one-warehouse, $N$-retailer system, the warehouse must decide which retailers receive scarce stock when it cannot fill every order. Poor allocation creates **imbalance**: some retailers hold excess stock while others stock out. Eppen and Schrage (1981) and Federgruen and Zipkin (1984) handle this with a **balance assumption**, under which allocation can always equalize retailers' stockout probabilities. Under that assumption the system can be analyzed using echelon stock at the warehouse. When the assumption fails, exact analysis is difficult, and heuristics or simulation are used.

#### METRIC (Sherbrooke, 1968)

The METRIC family of models addresses a two-echelon distribution system with a central warehouse (index 0) and retailers $j=1,\dots,N$.

**Assumptions**

- Poisson demand with rate $\lambda_j$ at retailer $j$, and warehouse demand rate $\lambda_0=\sum_j\lambda_j$.
- One-for-one replenishment, i.e. $(S-1,S)$ base-stock policies, with backorders and first-come-first-served service at the warehouse.
- Constant lead times $L_0$ (supplier to warehouse) and $L_j$ (warehouse to retailer $j$).

**Warehouse.** By Palm's theorem, the number of units in the warehouse's replenishment pipeline is $X_0\sim\text{Poisson}(\lambda_0L_0)$. Warehouse backorders are $(X_0-S_0)^+$ with expectation

$$EBO_0(S_0)=\sum_{x>S_0}(x-S_0)P(X_0=x)=\mu P(X_0\ge S_0)-S_0P(X_0\ge S_0+1),\quad \mu=\lambda_0L_0$$

**Average stockout delay.** By Little's law,

$$W_0=\frac{EBO_0(S_0)}{\lambda_0}$$

**Retailer.** The retailer's replenishment pipeline is the demand during $L_j+W_0$. METRIC approximates it as Poisson with mean $\lambda_j(L_j+W_0)$. This matches the mean but understates the variance, because the delay is random. Graves (1985) and Axsäter (1990) developed more accurate treatments [Unverified: the size of the METRIC error depends on parameters and should be checked for a given network].

**Optimization.** Expected backorders are convex in the stock level, so greedy **marginal analysis** applies. Starting from zero, repeatedly add one unit at the location with the largest reduction in system expected backorders per dollar of unit cost, until the budget is spent. The warehouse level $S_0$ affects all retailers' backorders through $W_0$, so $S_0$ is enumerated and marginal analysis is run for each candidate.

**Example**

Two identical retailers each have demand rate $\lambda=2$ per week. Warehouse lead time $L_0=3$ weeks, retailer lead time $L=1$ week, warehouse stock $S_0=12$, retailer stock $S_r=5$.

```python
from scipy.stats import poisson

def ebo(mean, s):
    """Expected backorders E[(X - s)^+] for X ~ Poisson(mean)."""
    return mean * poisson.sf(s - 1, mean) - s * poisson.sf(s, mean)

lam = [2.0, 2.0]          # retailer demand rates per week
L_r, L_0 = 1.0, 3.0       # lead times in weeks
S_0, S_r = 12, 5          # base-stock levels

lam_0 = sum(lam)
ebo_0 = ebo(lam_0 * L_0, S_0)       # warehouse expected backorders
W_0 = ebo_0 / lam_0                  # mean stockout delay (Little's law)
mean_r = lam[0] * (L_r + W_0)       # METRIC pipeline mean at a retailer
ebo_r = ebo(mean_r, S_r)
fill_r = poisson.cdf(S_r - 1, mean_r)  # P(on-hand stock > 0), approximate

print(f"Warehouse EBO             = {ebo_0:.3f}")
print(f"Mean warehouse delay (wk) = {W_0:.3f}")
print(f"Retailer pipeline mean    = {mean_r:.3f}")
print(f"Retailer EBO              = {ebo_r:.3f}")
print(f"Retailer fill rate        = {fill_r:.3f}")
```

**Output**

Run the script to obtain the values for your library version. The quantities follow the sequence above: warehouse expected backorders determine the mean stockout delay $W_0$, which raises each retailer's effective lead time from 1.0 week to $1+W_0$ weeks, which in turn raises the retailer's pipeline mean and expected backorders. Increasing $S_0$ lowers $W_0$ and therefore lowers retailer backorders. Numerical output may vary slightly by library version and floating-point handling.

### Guaranteed-Service Model (GSM)

#### Idea

The guaranteed-service model (Simpson, 1958; Graves and Willems, 2000) replaces stockout probabilities with **quoted service times**. Each stage guarantees delivery to its downstream customers within a stated time $S_i$. A stage's safety stock covers only the part of its lead time that its upstream stages do not absorb. The model assumes bounded demand, so the guarantee is absolute, and it assumes each stage runs a periodic base-stock policy with deterministic lead times.

#### Notation

| Symbol | Meaning |
| --- | --- |
| $T_i$ | Processing (lead) time at stage $i$ |
| $S_i$ | Outbound service time stage $i$ guarantees to its customers |
| $SI_i$ | Inbound service time, the longest service time among its suppliers: $SI_i=\max_{j\in pred(i)}S_j$ |
| $\tau_i$ | Net replenishment time: $\tau_i=SI_i+T_i-S_i\ge0$ |
| $\sigma_i$ | Standard deviation of per-period demand at stage $i$ |
| $z_i$ | Safety factor for stage $i$ |
| $h_i$ | Holding cost per unit per period of stage $i$'s output |
| $s_i$ | Maximum service time promised to external customers (customer-facing stages) |

#### Safety Stock and Optimization

For i.i.d. demand, the safety stock needed to cover demand over the net replenishment time is

$$SS_i=z_i\,\sigma_i\sqrt{\tau_i}$$

The model chooses service times to minimize total safety stock holding cost:

$$\min\ \sum_i h_i\,z_i\,\sigma_i\sqrt{SI_i+T_i-S_i}$$

subject to $SI_i\ge S_j$ for every supplier $j$ of $i$, $S_i\le SI_i+T_i$, $S_i\le s_i$ for customer-facing stages, and $S_i,SI_i\ge0$ integers. The optimization drives each $SI_i$ down to the maximum supplier service time.

When a stage's demand aggregates several downstream stages with usage factors $g_{ik}$, its demand standard deviation is

$$\sigma_i=\sqrt{\sum_{k}g_{ik}^2\sigma_k^2+2\sum_{k<l}\rho_{kl}\,g_{ik}g_{il}\sigma_k\sigma_l}$$

where $\rho_{kl}$ is the correlation between the demands of downstream stages $k$ and $l$. This is the **risk pooling** effect: aggregated demand has lower relative variability than separate demands.

#### Structure of Solutions

The objective is concave in the service times, so optimal solutions lie at vertices of the feasible region. In practice this concentrates safety stock at a few stages instead of spreading it. Graves and Willems (2000) give a dynamic program for spanning-tree supply chains. General acyclic networks need mixed-integer programming or heuristics (Magnanti, Shen, Shu, Simchi-Levi, and Teo, 2006). In practice $z_i$ is commonly set to hit a target cycle service level, which turns the absolute guarantee into a probabilistic approximation [Inference: how well the approximation holds depends on the demand process].

**Example: Serial Supply Chain**

A three-stage serial chain:

- Stage 1: component fabrication (upstream), $T=3$ days
- Stage 2: subassembly, $T=2$ days
- Stage 3: final packing and distribution (customer-facing), $T=1$ day
- Holding costs per unit-day: $1.00, $1.20, $3.00 for stages 1, 2, 3
- Demand per day: $\sigma=20$, $z=1.645$, so $z\sigma=32.9$
- Raw material is available immediately ($SI_1=0$), and customers are served from stock ($S_3=0$)

```python
import math

z, sigma = 1.645, 20.0
T = [3, 2, 1]               # stage 1 (upstream) to stage 3 (customer-facing)
h = [1.0, 1.2, 3.0]
SI_first, s_cust = 0, 0

results = []
for S1 in range(0, SI_first + T[0] + 1):
    for S2 in range(0, S1 + T[1] + 1):
        S = [S1, S2, s_cust]
        SI = [SI_first, S1, S2]
        tau = [SI[i] + T[i] - S[i] for i in range(3)]
        cost = sum(h[i] * z * sigma * math.sqrt(tau[i]) for i in range(3))
        results.append((cost, S, tau))

results.sort()
for cost, S, tau in results[:4]:
    print(f"S={tuple(S)}  tau={tuple(tau)}  cost/day={cost:7.2f}")

baseline = next(c for c, S, t in results if S == [3, 5, 0])
print(f"All stock at stage 3: S=(3, 5, 0)  cost/day={baseline:7.2f}")
```

**Output**

```text
S=(3, 0, 0)  tau=(0, 5, 1)  cost/day= 186.98
S=(2, 0, 0)  tau=(1, 4, 1)  cost/day= 210.56
S=(0, 0, 0)  tau=(3, 2, 1)  cost/day= 211.52
S=(1, 0, 0)  tau=(2, 3, 1)  cost/day= 213.61
All stock at stage 3: S=(3, 5, 0)  cost/day= 241.76
```

In the best configuration, stage 1 holds no stock and quotes 3 days. Stage 2 holds $32.9\sqrt5\approx73.6$ units and ships instantly. Stage 3 holds a one-day buffer of 32.9 units. The cost is $186.98 per day, about 22.7% below holding everything at the customer-facing stage. Stage 2 covers the long upstream lead time at a lower unit holding cost than stage 3 would. These results depend on the stated assumptions and may vary in practice.

**Example: Divergent Network and Pooling**

A warehouse (stage 0) with $T_0=4$ days and $SI_0=0$ supplies four retailers, each with $T_r=1$ day and independent demand standard deviation 30 per day. Holding costs are $1.00 per unit-day at the warehouse and $1.20 at retailers, with $z=1.645$ and service time zero to customers. The aggregate warehouse demand standard deviation is $30\sqrt4=60$ per day.

| Warehouse quote $S_0$ | Warehouse $\tau_0$ | Retailer $\tau_r$ | Warehouse safety stock | Per-retailer safety stock | Cost per day |
| --- | --- | --- | --- | --- | --- |
| 0 (stock at warehouse) | 4 | 1 | 197.4 | 49.35 | $434.28 |
| 2 (split) | 2 | 3 | 139.6 | 85.5 | $549.86 |
| 4 (no warehouse stock) | 0 | 5 | 0 | 110.3 | $529.67 |

Holding the pooled buffer at the warehouse is cheapest here. The intermediate quote is the worst of the three, which illustrates the concavity of the objective.

### Stochastic-Service vs Guaranteed-Service Models

| Aspect | Stochastic-Service (e.g., Clark-Scarf, METRIC) | Guaranteed-Service (GSM) |
| --- | --- | --- |
| Demand | Unbounded, probabilistic | Bounded (or truncated by $z$) |
| Service measure | Fill rate, backorders, cycle service level | Quoted service times |
| Supply to downstream | May stock out and backorder | Assumed always met |
| Mathematical form | Convex recursions, queueing approximations | Concave minimization, DP or MIP |
| Scalability | Hard for general networks | Handles large networks and many SKUs |
| Typical use | Exact serial systems, spare parts | Strategic stock positioning, network design |

### Stock Positioning Insights

**Risk pooling** is the reduction of demand uncertainty relative to its mean when demands are aggregated. For independent demands the aggregate standard deviation is $\sqrt{\sum_i\sigma_i^2}$, which is smaller than $\sum_i\sigma_i$. Safety stock held where demand is aggregated needs less total inventory for the same service. In multiechelon design, pooling interacts with lead-time structure and value added.

| Driver | Favors Upstream Stocking | Favors Downstream Stocking |
| --- | --- | --- |
| Demand correlation across locations | Low (large pooling gain) | High (little pooling gain) |
| Value added at downstream stages | Large (upstream units are cheaper) | Small |
| Customer response-time requirement | Loose | Tight |
| Number of downstream locations | Many | Few |
| Product variety | High (generic stock is pooled across variants) | Low |
| Upstream lead time | Long (pooled exposure is large) | Short |

A common finding is a **decoupling point**: a stage that holds buffer stock and separates demand-driven downstream operations from forecast-driven upstream ones. The serial example above places this point at the subassembly stage.

### Model Selection Guide

```mermaid
flowchart TD
    A["Multiechelon design problem"] --> B{"Network topology"}
    B -- "Serial or assembly" --> C{"Fixed ordering costs significant?"}
    C -- "No" --> D["Clark-Scarf echelon base-stock or Rosling equivalent serial system"]
    C -- "Yes" --> E["Echelon (R,Q) approximations and power-of-two heuristics"]
    B -- "Distribution (divergent)" --> F{"Item and demand type"}
    F -- "Low-volume, spare or repairable parts" --> G["METRIC, Graves, Axsater one-for-one models"]
    F -- "High-volume, periodic review" --> H["Allocation-based models: Eppen-Schrage, Federgruen-Zipkin"]
    B -- "General network or many SKUs" --> I{"Service definition"}
    I -- "Bounded demand, service times" --> J["Guaranteed-service model with DP or MIP"]
    I -- "Fill-rate or backorder targets" --> K["Stochastic-service approximations or simulation-optimization"]
```

### Implementation Guidance

1. **Map the network.** Identify stages, lead times, value added at each stage, and which flows are serial, convergent, or divergent.
2. **Estimate demand.** Measure the standard deviation of forecast error per stage over relevant horizons, and estimate demand correlation across locations from forecast errors rather than raw demand.
3. **Choose the model family** using the selection guide. For strategic placement across many SKUs, start with GSM. For service-critical or low-volume items, use stochastic-service models.
4. **Compute candidate policies**, including echelon base-stock levels or service-time assignments.
5. **Validate by simulation** with realistic features the model omits, such as batching, lead-time variability, and capacity limits.
6. **Check sensitivity** to correlation, lead times, and service targets.
7. **Segment SKUs**, for example by volume and variability, so each class gets an appropriate positioning rule.
8. **Monitor and recalibrate** fill rates, days of supply, and lead-time performance as demand and network conditions change.

### Limitations and Assumptions

- Closed-form optimality results (Clark-Scarf, Rosling) assume linear costs, no fixed ordering costs, deterministic lead times, and i.i.d. demand. Results may not carry over when these fail.
- METRIC-type approximations assume Poisson demand and approximate the pipeline variance at retailers. Accuracy varies with parameters.
- GSM assumes bounded demand and stage-by-stage guaranteed service. When $z$ is used to relax this, actual service can differ from the target.
- Capacity limits, batching, lost sales, and stochastic lead times are outside the base models and need extensions or simulation.
- The $\sqrt{\tau}$ safety stock form assumes independent demand over time. Autocorrelated or nonstationary demand needs adjusted variance estimates.
- All numerical examples use stated parameters and rounded figures. Behavior in real systems may vary.

**Conclusion**

Multiechelon inventory theory shows that stocking decisions at each tier depend on the whole network. Echelon stock accounting makes optimal serial policies decomposable (Clark-Scarf), assembly systems reduce to serial ones, and distribution systems are approached through allocation and METRIC-type approximations. The guaranteed-service model supplies a scalable way to place safety stock across large networks, and it tends to concentrate stock at a few strategic stages where pooling and low holding cost combine. The right model depends on topology, demand characteristics, and how service is defined.

**Related Topics**

- Risk pooling and centralization effects
- Bullwhip effect and demand information sharing
- Safety stock calculation under demand and lead-time uncertainty
- Lateral transshipment and inventory sharing
- Network design and facility location
- Postponement and component commonality
- Continuous-review $(R,Q)$ and $(S-1,S)$ policies in multilevel systems
- Inventory placement in acyclic networks (MIP formulations)
- Simulation-optimization for multiechelon systems
- Service-level definitions: cycle service level, fill rate, and guaranteed service