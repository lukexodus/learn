## Guaranteed Service Model

### Overview

The **Guaranteed Service Model (GSM)** is a framework for placing safety stock across the stages of a supply chain network. Each stage quotes a **guaranteed service time** to its downstream customers, a deterministic bound on how long it will take to fill an order. In exchange, demand is assumed to be **bounded**, so a stage can always honor its quote by holding enough safety stock to cover demand over the part of its lead time that its suppliers' guarantees do not absorb.

The model originated with Simpson (1958) for serial systems and was generalized by Graves and Willems (2000) to spanning-tree supply chains. Later work (Humair and Willems, 2006, 2011; Magnanti, Shen, Shu, Simchi-Levi, and Teo, 2006) extended it to general acyclic networks. Because it is tractable, it is widely used for strategic safety-stock positioning across many stages and SKUs.

**Key Points**

- Each stage $i$ chooses an **outbound service time** $S_i$ (what it promises downstream) and faces an **inbound service time** $SI_i$ (what its suppliers promise it).
- Safety stock at a stage covers demand only over the **net replenishment time** $\tau_i=SI_i+T_i-S_i$, not over the full lead time.
- Demand is bounded, so service guarantees hold with certainty. Bounds are commonly built as $\mu\tau+z\sigma\sqrt{\tau}$.
- The safety-stock cost is **concave** in the service times, so optimal solutions sit at extreme points. Safety stock concentrates at a few strategic stages rather than spreading evenly.
- The core decision is which stages hold stock and which pass demand through with a service time of zero or near zero.
- In practice $z$ is set from a target service level, which turns the absolute guarantee into a probabilistic approximation. How well that holds depends on the demand process [Inference].

### Core Assumptions

| Assumption | Meaning |
| --- | --- |
| **Bounded demand** | Demand per period never exceeds a known bound at each stage, so the guarantee is absolute |
| **Periodic base-stock policy** | Each stage reviews every period and orders up to a base-stock level |
| **Deterministic lead times** | Processing or transit time $T_i$ at each stage is known and fixed |
| **Guaranteed supplier service** | Each supplier always meets its quoted service time to downstream stages |
| **No capacity constraints** | A stage can always fill orders from stock or from supply within the quote |
| **Independent demand over time** | Used to scale variability as $\sqrt{\tau}$, as in the standard safety-stock form |
| **Single-sourcing flows** | Flows follow fixed bill-of-materials or routing structure (no dynamic sourcing) |
| **External service commitments** | Customer-facing stages have a maximum allowed service time $s_i$ |

### Notation

| Symbol | Meaning |
| --- | --- |
| $T_i$ | Processing (lead) time at stage $i$ |
| $S_i$ | Outbound service time guaranteed by stage $i$ to its customers |
| $SI_i$ | Inbound service time at stage $i$, the longest guaranteed service time among its suppliers |
| $\tau_i$ | Net replenishment time, $\tau_i=SI_i+T_i-S_i$ |
| $\sigma_i$ | Standard deviation of per-period demand at stage $i$ |
| $\mu_i$ | Mean per-period demand at stage $i$ |
| $z_i$ | Safety factor for stage $i$ |
| $h_i$ | Holding cost per unit per period of stage $i$'s output |
| $s_i$ | Maximum service time promised to external customers (customer-facing stages) |
| $g_{ij}$ | Units of stage $i$ output needed per unit of stage $j$ output (usage factor) |
| $\rho_{kl}$ | Correlation between demands of downstream stages $k$ and $l$ |

### Mechanics of the Model

#### Timeline of a Stage

An order for stage $i$ arrives at time 0. The stage must deliver by time $S_i$. It receives inputs from suppliers at time $SI_i$ (the longest supplier quote), processes for $T_i$, and finishes at $SI_i+T_i$. The gap between completion and the promised delivery time is $S_i$ units of slack that the stage absorbs through **stock already on hand**. The stage must therefore carry safety stock for the remaining window:

$$\tau_i=SI_i+T_i-S_i\ge0$$

If $\tau_i=0$, the stage needs no safety stock, because upstream quotes plus processing time fit inside its own quote. The stage acts as a pass-through with no buffering.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" role="img">
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Timeline of One Stage in the Guaranteed Service Model (svg_diagram)</text>
<line x1="60" y1="150" x2="660" y2="150" stroke="currentColor" stroke-width="1.5" marker-end="url(#gsmarrow)" />
<text x="670" y="154" font-size="12" fill="currentColor">time</text>
<line x1="60" y1="140" x2="60" y2="160" stroke="currentColor" stroke-width="2" />
<text x="60" y="176" text-anchor="middle" font-size="12" fill="currentColor">0</text>
<text x="60" y="192" text-anchor="middle" font-size="11" fill="currentColor">order arrives</text>
<rect x="60" y="90" width="180" height="34" fill="#4f81bd" fill-opacity="0.4" stroke="currentColor" />
<text x="150" y="112" text-anchor="middle" font-size="12" fill="currentColor">SI: wait for supplier</text>
<rect x="240" y="90" width="240" height="34" fill="#9bbb59" fill-opacity="0.45" stroke="currentColor" />
<text x="360" y="112" text-anchor="middle" font-size="12" fill="currentColor">T: process at stage</text>
<line x1="240" y1="140" x2="240" y2="160" stroke="currentColor" stroke-width="2" />
<text x="240" y="176" text-anchor="middle" font-size="12" fill="currentColor">SI</text>
<line x1="480" y1="140" x2="480" y2="160" stroke="currentColor" stroke-width="2" />
<text x="480" y="176" text-anchor="middle" font-size="12" fill="currentColor">SI + T</text>
<line x1="300" y1="140" x2="300" y2="160" stroke="currentColor" stroke-width="2" />
<text x="300" y="176" text-anchor="middle" font-size="12" fill="currentColor">S (quote)</text>
<rect x="300" y="210" width="180" height="30" fill="#f79646" fill-opacity="0.45" stroke="currentColor" />
<text x="390" y="230" text-anchor="middle" font-size="12" fill="currentColor">net replenishment time tau = SI + T - S</text>
<line x1="300" y1="196" x2="300" y2="210" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="480" y1="196" x2="480" y2="210" stroke="currentColor" stroke-dasharray="3 3" />
<text x="390" y="270" text-anchor="middle" font-size="11" fill="currentColor">Safety stock at the stage covers demand over tau only</text>
</svg>

#### Safety Stock

For i.i.d. demand with per-period standard deviation $\sigma_i$, the safety stock is

$$SS_i=z_i\,\sigma_i\sqrt{\tau_i}$$

The **base-stock level** is the expected demand over the net replenishment time plus a safety term:

$$B_i=\mu_i\,\tau_i+z_i\,\sigma_i\sqrt{\tau_i}\ \ (\text{plus one period of cycle demand, per timing convention})$$

Conventions for including the review period vary across sources, so verify against a specific reference before implementing.

#### Demand Aggregation and Risk Pooling

When stage $i$ supplies several downstream stages $k$ with usage factors $g_{ik}$, its demand standard deviation is

$$\sigma_i=\sqrt{\sum_{k}g_{ik}^2\sigma_k^2+2\sum_{k<l}\rho_{kl}\,g_{ik}g_{il}\sigma_k\sigma_l}$$

For independent downstream demands ($\rho_{kl}=0$) this reduces to $\sqrt{\sum_kg_{ik}^2\sigma_k^2}$, which is smaller than the linear sum $\sum_kg_{ik}\sigma_k$. This is **risk pooling**, the reduction in relative variability when demands are aggregated. Positive correlation weakens the benefit, and perfect correlation removes it. Stocking at a shared upstream stage therefore needs less safety stock for the same service than stocking separately at each downstream stage.

### Optimization Formulation

#### Serial and General Network Model

Choose $S_i$ and $SI_i$ for every stage to minimize total safety-stock holding cost:

$$\min\ \sum_i h_i\,z_i\,\sigma_i\sqrt{SI_i+T_i-S_i}$$

subject to

$$SI_i\ge S_j\quad\text{for every supplier } j \text{ of } i$$



$$S_i\le SI_i+T_i$$



$$S_i\le s_i\quad\text{for customer-facing stages}$$



$$S_i,\,SI_i\ge0\ \text{and integer}$$

In a minimizing solution each $SI_i$ equals the maximum of its suppliers' service times, so the constraint holds with equality. The holding cost $h_i$ is the cost of the stage's output value, which includes value added up to that stage. Raw-material stages therefore have low $h_i$ and finished-goods stages have high $h_i$.

#### Structure: Concavity and Extreme Points

The term $\sqrt{\tau_i}$ is concave in $\tau_i$, so the objective is a sum of concave functions of linear expressions in the decision variables. A concave function minimized over a polyhedron attains its minimum at a vertex. In GSM this means each stage's net replenishment time sits at one of a small set of values: a stage either holds **no safety stock** ($\tau_i=0$) or covers a **full lead-time window** determined by its neighbors' quotes. This explains why optimal solutions concentrate inventory at a few stages.

Graves and Willems (2000) show that for spanning trees an optimal solution has a service time $S_i$ drawn from a finite candidate set that can be enumerated by dynamic programming.

#### Solution Methods

| Network type | Method | Notes |
| --- | --- | --- |
| **Serial** | Dynamic programming over stages and service times | Polynomial in the number of stages and the largest lead time |
| **Spanning tree (assembly, distribution, or mixed trees)** | Dynamic programming (Graves and Willems, 2000) | Pseudo-polynomial. Complexity depends on lead-time magnitudes |
| **General acyclic network** | Mixed-integer programming or heuristics (Magnanti et al., 2006; Humair and Willems, 2011) | NP-hard in general. Piecewise-linear or exact formulations are used for moderate sizes |
| **Large multi-SKU networks** | Heuristics, decomposition, or solver-based MIP | Often run per SKU family with shared capacity ignored |

### Worked Example: Serial Supply Chain

**Example**

A three-stage serial chain:

- Stage 1: component fabrication (upstream), $T=3$ days
- Stage 2: subassembly, $T=2$ days
- Stage 3: final packing and distribution (customer-facing), $T=1$ day
- Holding costs per unit-day: $1.00, $1.20, $3.00 for stages 1, 2, 3
- Demand per day: $\sigma=20$ at every stage, safety factor $z=1.645$, so $z\sigma=32.9$
- Raw material is available immediately ($SI_1=0$), and customers are served from stock ($S_3=0$)

The feasible service-time combinations satisfy $S_1\in\{0,\dots,3\}$ and $S_2\in\{0,\dots,S_1+2\}$.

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

In the best configuration, stage 1 quotes 3 days and holds no stock ($\tau_1=0$). Stage 2 ships instantly and holds $32.9\sqrt5\approx73.6$ units, covering its 5-day net replenishment time. Stage 3 holds one day of buffer, 32.9 units. The cost of $186.98 per day is about 22.7% below holding everything at the customer-facing stage. Stage 2 is the **decoupling point**, the stage that separates the forecast-driven upstream from the demand-driven downstream. Results depend on the stated assumptions and may vary in practice.

### Worked Example: Divergent Network and Pooling

**Example**

A warehouse (stage 0) with processing time $T_0=4$ days and $SI_0=0$ supplies four retailers. Each retailer has $T_r=1$ day, independent demand standard deviation 30 per day, and a customer service time of zero. Holding costs are $1.00 per unit-day at the warehouse and $1.20 per unit-day at each retailer, with $z=1.645$. The warehouse demand standard deviation is $30\sqrt4=60$ per day.

The warehouse's quote $S_0$ also becomes each retailer's inbound service time, so retailer net replenishment time is $\tau_r=S_0+1-0=S_0+1$.

| Warehouse quote $S_0$ | Warehouse $\tau_0$ | Retailer $\tau_r$ | Warehouse safety stock | Per-retailer safety stock | Cost per day |
| --- | --- | --- | --- | --- | --- |
| 0 (stock at warehouse) | 4 | 1 | 197.4 | 49.35 | $434.28 |
| 2 (split) | 2 | 3 | 139.6 | 85.5 | $549.86 |
| 4 (no warehouse stock) | 0 | 5 | 0 | 110.3 | $529.67 |

```python
import math

z = 1.645
T0, Tr = 4, 1
sig_r = 30.0
n = 4
sig_w = sig_r * math.sqrt(n)
h_w, h_r = 1.0, 1.2

for S0 in [0, 2, 4]:
    tau_w = T0 - S0
    tau_r = S0 + Tr
    ss_w = z * sig_w * math.sqrt(tau_w)
    ss_r = z * sig_r * math.sqrt(tau_r)
    cost = h_w * ss_w + n * h_r * ss_r
    print(f"S0={S0}  SS_w={ss_w:6.1f}  SS_r={ss_r:6.1f}  cost/day={cost:7.2f}")
```

**Output**

```text
S0=0  SS_w= 197.4  SS_r=  49.4  cost/day= 434.28
S0=2  SS_w= 139.6  SS_r=  85.5  cost/day= 549.86
S0=4  SS_w=   0.0  SS_r= 110.3  cost/day= 529.67
```

Holding the pooled buffer at the warehouse is cheapest, because it uses the $\sqrt4=2$ pooling factor on demand and carries a lower unit holding cost than the retailers. The intermediate quote is the worst of the three, which illustrates the concavity of the objective: splitting protection across two tiers is dominated by an extreme allocation. Numerical output may vary slightly by library version and floating-point handling.

### Dynamic Programming Solution for Serial Systems

For a serial chain with stages indexed $1,\dots,N$ from upstream to downstream, define $f_i(S)$ as the minimum cost of stages $1,\dots,i$ given that stage $i$ quotes outbound service time $S$. Then

$$f_1(S)=h_1z_1\sigma_1\sqrt{SI_1+T_1-S},\qquad SI_1\ \text{given}$$



$$f_i(S)=\min_{S'\le\,S'_{max}}\left\{f_{i-1}(S')+h_iz_i\sigma_i\sqrt{S'+T_i-S}\right\}$$

subject to $S\le S'+T_i$, where $S'$ is the upstream stage's quote (the inbound service time of stage $i$). The final stage is evaluated at its external service time: the answer is $f_N(s_N)$ (or the minimum over feasible $S\le s_N$). Backtracking through the minimizing $S'$ recovers the service times. The recursion runs over at most $N$ stages and $O(T_{max})$ candidate values per stage.

```python
import math

def gsm_serial(T, h, sigma, z, SI_first, s_cust):
    """Dynamic program for a serial guaranteed-service chain.
    Stages are ordered upstream (index 0) to customer-facing (index N-1)."""
    N = len(T)
    max_S = SI_first + sum(T)
    INF = float("inf")
    f = [[INF] * (max_S + 1) for _ in range(N)]
    back = [[None] * (max_S + 1) for _ in range(N)]

    for S in range(0, min(SI_first + T[0], max_S) + 1):
        f[0][S] = h[0] * z * sigma[0] * math.sqrt(SI_first + T[0] - S)

    for i in range(1, N):
        for S in range(0, max_S + 1):
            for Sp in range(0, max_S + 1):
                if f[i - 1][Sp] == INF or S > Sp + T[i]:
                    continue
                c = f[i - 1][Sp] + h[i] * z * sigma[i] * math.sqrt(Sp + T[i] - S)
                if c < f[i][S]:
                    f[i][S] = c
                    back[i][S] = Sp

    best_S = min(range(0, s_cust + 1), key=lambda s: f[N - 1][s])
    plan = [best_S]
    for i in range(N - 1, 0, -1):
        plan.append(back[i][plan[-1]])
    return f[N - 1][best_S], list(reversed(plan))

cost, plan = gsm_serial(T=[3, 2, 1], h=[1.0, 1.2, 3.0],
                        sigma=[20.0, 20.0, 20.0], z=1.645,
                        SI_first=0, s_cust=0)
print(f"min cost/day = {cost:.2f}, service times (upstream to downstream) = {plan}")
```

**Output**

```text
min cost/day = 186.98, service times (upstream to downstream) = [3, 0, 0]
```

The DP reproduces the brute-force result from the serial example. Numerical output may vary slightly by library version and floating-point handling.

### Choosing the Safety Factor

GSM's absolute guarantee requires bounded demand, but real demand is usually unbounded. Practitioners therefore set $z$ to a target service level and treat the result as approximate.

- **Fixed $z$ across stages:** simplest, yielding the same nominal protection everywhere.
- **Stage-specific $z$:** reflects different service targets. Customer-facing stages usually carry higher $z$.
- **Truncated demand bounds:** set $z$ so that demand over $\tau$ exceeds the bound with negligible probability (for example $z=3$ for roughly 0.13% one-sided tail under normal demand).
- **Fill-rate targets:** because cycle service level and fill rate differ, a $z$ matching a given fill rate uses the normal loss function and depends on the order quantity [Inference: the conversion is demand-distribution dependent].

Because $z$ is a modeling choice, the real service delivered by a GSM plan can differ from the nominal target. Simulation is the standard way to check realized service.

### Interpreting Results

| Output of the model | Interpretation |
| --- | --- |
| $\tau_i=0$ | Stage is a pass-through. No safety stock. The stage ships on receipt |
| $S_i=0$ | Stage serves downstream demand directly from stock |
| $S_i=SI_i+T_i$ | Stage holds no stock, and quotes its full upstream-plus-processing time |
| Large $\tau_i$ with low $h_i$ | Stage is a strategic buffer, a candidate decoupling point |
| High $h_i$ near customer | Safety stock is expensive here, so the model pushes stock upstream when service allows |

### Comparison with Stochastic-Service Models

| Aspect | Guaranteed-Service Model | Stochastic-Service Models (Clark-Scarf, METRIC) |
| --- | --- | --- |
| Demand | Bounded, with $z$-based truncation in practice | Unbounded, probabilistic |
| Service measure | Quoted service times | Fill rate, backorders, cycle service level |
| Supply to downstream | Assumed always met | May stock out and backorder |
| Objective shape | Concave minimization | Convex recursions |
| Optimal policy structure | Extreme-point, concentrated stock | Echelon base-stock levels at every stage |
| Scalability | Handles large networks and many SKUs | Hard for general networks |
| Typical use | Strategic safety-stock positioning, network design | Exact serial systems, spare parts and repairables |

### Extensions

- **Stochastic lead times:** replace $\sigma\sqrt{\tau}$ with $\sqrt{\tau\sigma^2+\mu^2\sigma_{LT}^2}$ for lead-time standard deviation $\sigma_{LT}$, which treats supply variability explicitly.
- **Multiple products with shared stages:** aggregate product demands at common stages using usage factors and correlation (the aggregation formula above).
- **Capacity and batching:** base GSM excludes both. Extensions add cycle stock and lot-size terms, and some formulations add capacity constraints heuristically.
- **Nonstationary demand:** time-varying $\mu_t$ and $\sigma_t$ lead to adjusted safety-stock formulas and multi-period planning.
- **Cycle stock and pipeline inventory:** total cost combines safety stock with cycle stock (order-quantity driven) and pipeline stock $\mu T_i$.
- **Optimization of $z$ with service level costs:** stage-specific $z_i$ chosen to balance holding cost against penalty cost.
- **Multi-echelon spare parts and repair loops:** GSM variants for closed-loop supply chains exist but require assumption changes [Unverified: published formulations differ, check the source for the one you adopt].
- **Network design:** GSM is embedded in location-inventory models to evaluate stocking cost when selecting facilities.

### Model Selection Guide

```mermaid
flowchart TD
    A["Safety stock placement problem"] --> B{"Demand bounded or truncated acceptably?"}
    B -- "No, rare lumpy spare-part demand" --> C["Stochastic-service models: METRIC and Clark-Scarf"]
    B -- "Yes" --> D{"Network structure"}
    D -- "Serial" --> E["GSM dynamic program"]
    D -- "Spanning tree" --> F["Graves-Willems dynamic program"]
    D -- "General acyclic" --> G["MIP or heuristic GSM"]
    E --> H["Set z from service target"]
    F --> H
    G --> H
    H --> I["Compute service times and safety stock per stage"]
    I --> J["Validate by simulation and recalibrate"]
```

### Practical Implementation Guidance

1. **Map the network** into stages with lead times $T_i$, supplier links, usage factors $g_{ij}$, and holding costs $h_i$ that reflect cumulative value added.
2. **Estimate demand variability** at each customer-facing stage from forecast errors, not raw demand, over horizons that match the lead times.
3. **Propagate variability upstream** using the aggregation formula, and estimate correlation across downstream stages from forecast errors.
4. **Set external service times** $s_i$ from customer commitments.
5. **Choose $z_i$** per stage from service targets, and document the translation from the bounded-demand guarantee.
6. **Solve the optimization** with a dynamic program (serial or tree) or MIP (general networks).
7. **Add cycle and pipeline stock** to the total inventory plan, since GSM covers safety stock only.
8. **Simulate** realistic demand, lead-time variability, batching, and capacity to check delivered service.
9. **Review and recalibrate** as lead times, demand, costs, and customer commitments change.
10. **Treat quotes as commitments:** upstream stages must receive and honor their service times, so contracts or internal service agreements should reflect the optimized values.

### Limitations and Assumptions

- Guaranteed service requires **bounded demand**. Real demand is unbounded, so $z$-based service is probabilistic, and delivered service may differ from the nominal target.
- Deterministic lead times ignore supply-side variability unless the extension above is applied.
- The model ignores capacity constraints, batching, and lot-size effects, which can change the stage that should hold stock.
- The $\sqrt{\tau}$ scaling assumes independent demand across time. Autocorrelated demand needs adjusted variance estimates.
- Concavity produces extreme-point solutions, which are sensitive to parameter changes. Small changes in $h_i$, $T_i$, or $\sigma_i$ can move the decoupling point.
- Service times must be integers in standard formulations, and discretization affects results.
- Holding costs $h_i$ that are close across stages make the optimization less decisive.
- All numerical examples use stated parameters and rounded figures. Behavior in real systems may vary.

**Conclusion**

The Guaranteed Service Model places safety stock by choosing service times that let each stage buffer only the portion of its lead time that upstream quotes do not absorb. Its concave cost structure drives inventory to a few strategic stages, typically where value added is still low and demand aggregation (risk pooling) is high. Dynamic programming solves serial and tree networks exactly, and MIP or heuristics handle general acyclic networks. The model's strength is scalability and clear managerial output (service times and decoupling points). Its main caveat is the bounded-demand assumption, which practitioners relax with $z$-based approximations and then validate through simulation.

**Related Topics**

- Multiechelon inventory theory and echelon base-stock policies
- Risk pooling and centralization effects
- Strategic safety stock placement in acyclic networks
- Stochastic-service models: Clark-Scarf and METRIC
- Decoupling points and postponement strategies
- Service level definitions: cycle service level, fill rate, and guaranteed service
- Cycle stock, pipeline stock, and lot-sizing in networks
- Network design with inventory costs (location-inventory models)
- Simulation-based validation of safety stock plans
- Bullwhip effect and demand information sharing