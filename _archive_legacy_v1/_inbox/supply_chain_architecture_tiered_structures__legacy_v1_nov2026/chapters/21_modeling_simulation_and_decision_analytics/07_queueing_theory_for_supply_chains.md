## Queueing Theory for Supply Chains


### Overview and Scope

Queueing theory is the mathematical study of waiting lines: how arrivals, service capacity, and variability combine to determine waiting time, work-in-process (WIP), and the probability that a buffer overflows. In a **tiered supply chain**, where Tier-3 suppliers feed Tier-2 suppliers, who feed Tier-1 suppliers, who feed the OEM or distribution network, every node has finite capacity and uncertain demand. Every node is therefore a queueing system, and the tiers form a **network of queues**.

Queueing models turn three questions into computations:

- How much capacity does a node need to hit a lead-time or service target?
- How do variability and utilization inflate lead times, and how does that inflation propagate upstream and downstream through the tiers?
- Where should buffers, priority rules, or pooled resources be placed?

### Why Queueing Models Fit Tiered Structures

| Supply chain node | "Customer" | "Server" | Typical model |
| --- | --- | --- | --- |
| Tier-3 raw material processor | Purchase orders from Tier-2 | Furnace, press, or mill | G/G/1, G/G/c |
| Tier-2 machining cell | Production lots | CNC machines | G/G/c |
| Tier-1 supplier order desk | Customer orders | Planners or order-entry staff | M/M/c |
| Tier-1 assembly line | Work orders | Assembly stations | Tandem G/G/1 network |
| Inspection or quality gate | Batches | Inspectors | M/G/1 with priorities |
| Distribution center dock | Inbound trucks | Dock doors | M/M/c, M/E_k/c |
| Port berth or customs | Vessels or containers | Berths, cranes, officers | M/E_k/c, M/G/1 priority |
| Order picking zone | Order lines | Pickers or AGVs | Closed or open network |
| Replenishment pipeline | Replenishment orders | Supplier capacity | M/G/∞, M/M/1 |
| Returns processing | Returned units | Grading stations | M/G/c |

Three structural effects make queueing analysis essential:

1. **Utilization–delay nonlinearity.** Delay grows hyperbolically as utilization approaches 1, so a small demand increase at a heavily loaded tier can inflate lead times disproportionately.
2. **Variability propagation.** The variability of a node's output (departures) becomes the variability of the next tier's input (arrivals), so variability travels along the chain.
3. **Lead-time uncertainty drives inventory.** Queueing delay at a supplier is part of replenishment lead time, and lead-time variability drives safety stock.

### Foundational Concepts

#### Kendall Notation

A queueing system is described as $A/S/c/K/N/D$:

- $A$: interarrival time distribution (M = exponential/Markovian, D = deterministic, E_k = Erlang-k, G = general)
- $S$: service time distribution (same symbols)
- $c$: number of parallel servers
- $K$: system capacity (default ∞)
- $N$: population size (default ∞)
- $D$: service discipline (default FCFS)

Example: M/G/1 is Poisson arrivals, general service, one server, infinite capacity, FCFS.

#### Arrival and Service Processes

- **Arrival rate** $\lambda$ (jobs per unit time) and **service rate** $\mu = 1/E[S]$ per server.
- **Offered load** $a = \lambda/\mu$ (in erlangs, the average number of busy servers if capacity were unlimited).
- **Utilization** $\rho = \lambda/(c\mu)$. A stable system requires $\rho < 1$.
- **Squared coefficient of variation (SCV)** of any positive random variable $X$: $c_X^2 = \mathrm{Var}(X)/E[X]^2$.

| Distribution | SCV |
| --- | --- |
| Exponential | 1 |
| Deterministic | 0 |
| Erlang-k | 1/k |
| Hyperexponential (bursty) | greater than 1 |

The SCVs of interarrival times ($c_a^2$) and service times ($c_s^2$) are the two variability levers in most approximations.

#### Performance Measures

| Symbol | Meaning |
| --- | --- |
| $L$ | Mean number in system |
| $L_q$ | Mean number waiting in queue |
| $W$ | Mean time in system (sojourn time) |
| $W_q$ | Mean waiting time before service |
| $P_{wait}$ | Probability an arrival must wait |
| $P_{block}$ | Probability an arrival is rejected (finite capacity) |

#### Little's Law

**Little's Law** states $L = \lambda W$, where $\lambda$ is the long-run effective arrival rate. It holds for any stable system, with no distributional assumptions. It also applies to sub-systems, giving $L_q = \lambda W_q$ and $W = W_q + 1/\mu$. In supply chain terms, it is the identity linking inventory, throughput, and flow time:

$$I = \lambda \cdot T$$

where $I$ is average inventory (WIP), $\lambda$ is throughput, and $T$ is average flow time.

#### Utilization–Delay Relationship

For an M/M/1 queue, the mean wait expressed in units of mean service time is $W_q/E[S] = \rho/(1-\rho)$. The curve is flat at moderate utilization and rises steeply near 1.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 310" width="500" height="310" role="img">
<title>Queueing Delay vs Utilization (svg_diagram)</title>
<rect width="500" height="310" fill="#ffffff" />
<text x="250" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Queueing Delay vs Utilization (svg_diagram)</text>
<line x1="50" y1="250" x2="460" y2="250" stroke="#333333" stroke-width="1.5" />
<line x1="50" y1="250" x2="50" y2="40" stroke="#333333" stroke-width="1.5" />
<line x1="450" y1="250" x2="450" y2="40" stroke="#bb3333" stroke-width="1" stroke-dasharray="5,4" />
<text x="448" y="36" text-anchor="end" font-family="sans-serif" font-size="10" fill="#bb3333">rho = 1 (unstable)</text>
<line x1="130" y1="250" x2="130" y2="255" stroke="#333333" />
<line x1="210" y1="250" x2="210" y2="255" stroke="#333333" />
<line x1="290" y1="250" x2="290" y2="255" stroke="#333333" />
<line x1="370" y1="250" x2="370" y2="255" stroke="#333333" />
<line x1="450" y1="250" x2="450" y2="255" stroke="#333333" />
<text x="50" y="268" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">0</text>
<text x="130" y="268" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">0.2</text>
<text x="210" y="268" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">0.4</text>
<text x="290" y="268" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">0.6</text>
<text x="370" y="268" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">0.8</text>
<text x="450" y="268" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">1.0</text>
<text x="44" y="253" text-anchor="end" font-family="sans-serif" font-size="10" fill="#333333">0</text>
<text x="44" y="218" text-anchor="end" font-family="sans-serif" font-size="10" fill="#333333">2</text>
<text x="44" y="183" text-anchor="end" font-family="sans-serif" font-size="10" fill="#333333">4</text>
<text x="44" y="148" text-anchor="end" font-family="sans-serif" font-size="10" fill="#333333">6</text>
<text x="44" y="113" text-anchor="end" font-family="sans-serif" font-size="10" fill="#333333">8</text>
<text x="44" y="78" text-anchor="end" font-family="sans-serif" font-size="10" fill="#333333">10</text>
<text x="44" y="43" text-anchor="end" font-family="sans-serif" font-size="10" fill="#333333">12</text>
<text x="250" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Utilization (rho)</text>
<text x="14" y="145" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111" transform="rotate(-90 14 145)">Wq / E[S] (M/M/1)</text>
<polyline fill="none" stroke="#1f6fb5" stroke-width="2.5" points="50,250 130,245.6 210,238.3 250,232.5 290,223.8 330,209.2 370,180 390,150.8 410,92.5 418,48.8" />
<circle cx="370" cy="180" r="4" fill="#1f6fb5" />
<circle cx="410" cy="92.5" r="4" fill="#1f6fb5" />
<text x="360" y="170" text-anchor="end" font-family="sans-serif" font-size="11" fill="#111111">rho = 0.8: 4 x E[S]</text>
<text x="400" y="95" text-anchor="end" font-family="sans-serif" font-size="11" fill="#111111">rho = 0.9: 9 x E[S]</text>
</svg>

### Single-Station Models

#### M/M/1

Poisson arrivals at rate $\lambda$, exponential service at rate $\mu$, one server, $\rho = \lambda/\mu < 1$.

$$P_n = (1-\rho)\rho^n,\qquad L = \frac{\rho}{1-\rho},\qquad L_q = \frac{\rho^2}{1-\rho}$$



$$W = \frac{1}{\mu-\lambda},\qquad W_q = \frac{\rho}{\mu-\lambda}$$

The sojourn time is exponentially distributed: $P(W > t) = e^{-(\mu-\lambda)t}$. A lead-time quote with service level $\alpha$ is therefore

$$t_\alpha = \frac{-\ln(1-\alpha)}{\mu-\lambda}$$

#### M/M/c (Erlang C)

With $a=\lambda/\mu$ and $\rho = a/c < 1$, the probability an arrival must wait is the **Erlang C** formula:

$$C(c,a)=\frac{\dfrac{a^c}{c!}\cdot\dfrac{1}{1-\rho}}{\displaystyle\sum_{n=0}^{c-1}\frac{a^n}{n!}+\frac{a^c}{c!}\cdot\frac{1}{1-\rho}}$$



$$W_q=\frac{C(c,a)}{c\mu-\lambda},\qquad L_q=\lambda W_q,\qquad W=W_q+\frac{1}{\mu}$$

The conditional waiting-time tail is $P(W_q>t)=C(c,a)\,e^{-(c\mu-\lambda)t}$.

**Example: Dock door sizing at a distribution center**

Trucks arrive at $\lambda = 6$ per hour, and mean unloading time is 30 minutes ($\mu = 2$ per hour per door), so $a = 3$.

*Four doors* ($\rho = 0.75$):

- Sum of the first terms: $1 + 3 + 4.5 + 4.5 = 13$
- Last term: $\dfrac{3^4/4!}{0.25} = 13.5$
- $C(4,3) = 13.5/26.5 = 0.509$
- $W_q = 0.509/(8-6) = 0.2547$ hr, about **15.3 minutes**
- $L_q = 6 \times 0.2547 \approx 1.53$ trucks waiting, and $W \approx 45.3$ minutes

*Five doors* ($\rho = 0.60$):

- Sum of the first terms: $16.375$; last term: $2.025/0.4 = 5.0625$
- $C(5,3) = 5.0625/21.4375 = 0.236$
- $W_q = 0.236/(10-6) \approx 0.059$ hr, about **3.5 minutes**

With three doors, $\rho = 1$ and the queue is unstable. Adding the fifth door cuts mean waiting by about 77% (from 15.3 to 3.5 minutes), which shows the nonlinear value of marginal capacity near high utilization.

#### M/M/c/c (Erlang B) and M/M/1/K

For a system with no waiting room (for example, a yard with exactly $c$ staging slots where excess arrivals are turned away), the blocking probability is the **Erlang B** formula:

$$B(c,a)=\frac{a^c/c!}{\sum_{n=0}^{c}a^n/n!}$$

The numerically stable recursion is $B(0,a)=1$ and $B(c,a)=\dfrac{a\,B(c-1,a)}{c+a\,B(c-1,a)}$. Erlang C can be computed from it as $C(c,a)=\dfrac{B(c,a)}{1-\rho\,(1-B(c,a))}$.

For a single server with total capacity $K$ (M/M/1/K) and $\rho \ne 1$:

$$P_K=\frac{(1-\rho)\rho^K}{1-\rho^{K+1}},\qquad \lambda_{eff}=\lambda(1-P_K)$$

Little's Law must use $\lambda_{eff}$, not $\lambda$.

**Example: Finite staging buffer**

Take $\lambda = 4$ per hour, $\mu = 5$ per hour ($\rho = 0.8$), and $K = 5$ pallets of buffer space:

$$P_5=\frac{0.2\times 0.8^5}{1-0.8^6}=\frac{0.065536}{0.737856}\approx 0.0888$$

About 8.9% of arrivals are blocked, so effective throughput is about 3.64 per hour.

#### M/G/1 (Pollaczek–Khinchine)

For Poisson arrivals and general service times with mean $E[S]$ and second moment $E[S^2]$:

$$W_q=\frac{\lambda E[S^2]}{2(1-\rho)}=\frac{1+c_s^2}{2}\cdot\frac{\rho}{1-\rho}\cdot E[S]$$

Special cases: M/M/1 has $c_s^2=1$. M/D/1 has $c_s^2=0$, so waiting is exactly half that of M/M/1 at the same utilization. **Service variability alone drives a proportional share of delay.**

#### G/G/1 and G/G/c Approximations

For general arrivals and service, no exact closed form exists. The widely used **Kingman (VUT) approximation** is:

$$W_q\approx\underbrace{\frac{c_a^2+c_s^2}{2}}_{V\text{ (variability)}}\cdot\underbrace{\frac{\rho}{1-\rho}}_{U\text{ (utilization)}}\cdot\underbrace{E[S]}_{T\text{ (time)}}$$

For multiple servers, the **Allen–Cunneen approximation** scales the Erlang C result:

$$W_q\approx\frac{C(c,a)}{c\mu-\lambda}\cdot\frac{c_a^2+c_s^2}{2}$$

A closed-form alternative (Sakasegawa-type) is:

$$W_q\approx\frac{\rho^{\sqrt{2(c+1)}-1}}{c(1-\rho)}\cdot\frac{c_a^2+c_s^2}{2}\cdot E[S]$$

These are approximations. Accuracy generally degrades at very low utilization, with strongly correlated arrivals, or with heavy-tailed service times, so validate them against simulation when decisions are high-stakes.

**Example: Tier-2 supplier lead-time reduction**

Take a machining cell with $E[S]=1$ hour:

| Scenario | $\rho$ | $c_a^2$ | $c_s^2$ | $W_q$ |
| --- | --- | --- | --- | --- |
| Baseline | 0.9 | 1.5 | 0.5 | $1.0\times 9\times 1 = 9.0$ hr |
| Variability reduced | 0.9 | 0.5 | 0.25 | $0.375\times 9 = 3.375$ hr |
| Utilization reduced | 0.8 | 1.5 | 0.5 | $1.0\times 4 = 4.0$ hr |

Reducing variability (smoother order release, shorter setups) or adding about 11% capacity (utilization from 0.9 to 0.8) each cut queueing delay by more than half.

#### Priority Queues

With $K$ classes served under **non-preemptive priority** (class 1 highest), Cobham's formula for M/G/1 gives the mean wait of class $k$:

$$W_q^{(k)}=\frac{W_0}{(1-\sigma_{k-1})(1-\sigma_k)},\quad W_0=\sum_{i=1}^{K}\frac{\lambda_i E[S_i^2]}{2},\quad \sigma_k=\sum_{i=1}^{k}\rho_i,\ \sigma_0=0$$

The conservation law $\sum_i \rho_i W_q^{(i)}=\dfrac{\rho\,W_0}{1-\rho}$ shows that priorities redistribute waiting but do not eliminate it.

**Example: Customs inspection with an expedited lane**

- Class 1 (expedited): $\lambda_1=2$ per hr, exponential service with mean 0.10 hr, so $E[S_1^2]=0.02$ and $\rho_1=0.2$
- Class 2 (standard): $\lambda_2=4$ per hr, exponential service with mean 0.15 hr, so $E[S_2^2]=0.045$ and $\rho_2=0.6$
- $W_0=(2\times0.02+4\times0.045)/2=0.11$ hr

Results:

- $W_q^{(1)}=0.11/(1\times0.8)=0.1375$ hr (8.25 min)
- $W_q^{(2)}=0.11/(0.8\times0.2)=0.6875$ hr (41.25 min)
- Under FCFS, every class would wait $0.11/0.2=0.55$ hr (33 min).

The conservation check holds: $0.2(0.1375)+0.6(0.6875)=0.44=0.8\times0.11/0.2$.

#### Server Vacations, Scheduled Pickups, and Batching

**Vacations.** For M/G/1 with server vacations (the server periodically leaves, as in a milk-run truck or a periodic inspection round), the decomposition result adds a term to the P-K wait:

$$W_q=\frac{\lambda E[S^2]}{2(1-\rho)}+\frac{E[V^2]}{2E[V]}$$

where $V$ is the vacation length. For a fixed pickup interval $T$, the added delay is $E[V^2]/(2E[V])=T/2$, the mean residual time until the next scheduled pickup.

**Batch formation.** If items arrive as a Poisson process at rate $\lambda$ and are released in lots of size $k$, each item waits on average $(k-1)/(2\lambda)$ for the lot to fill. The lot-release process has interarrival SCV $1/k$ (Erlang-k) but a batch size that raises the burstiness seen downstream. Batching also increases the effective service time at the next tier, so larger lots reduce setups but add formation delay and downstream variability.

#### Time-Varying Demand and Square-Root Staffing

Real demand is non-stationary (weekly, seasonal, promotional). Common remedies:

- **Pointwise stationary approximation (PSA):** evaluate a steady-state model with the arrival rate $\lambda(t)$ at each time. This works when service times are short relative to the rate of change of $\lambda(t)$.
- **Square-root staffing:** for large systems, choose servers $c\approx a+\beta\sqrt{a}$, where $a=\lambda/\mu$ and $\beta>0$ controls the delay probability (the Halfin–Whitt regime). This is a heuristic, and it works best for large $a$.

**Example:** With $\lambda=90$ order lines per hour and $\mu=3$ per picker per hour, $a=30$. With $\beta=1$: $c\approx30+\sqrt{30}\approx35.5$, so about 36 pickers.

#### Abandonment and Cancellations

If waiting customers (or backordered orders) cancel after an impatience time, the **Erlang A** model (M/M/c+M) generalizes Erlang C with an abandonment rate. It is used when backlog cancellation is a material effect, such as spot-market or e-commerce orders.

### Queueing Networks for Tiered Structures

#### Network View of the Tiers

```mermaid
flowchart LR
    EXT[External demand] --> T3[Tier-3 raw material<br/>G/G/c]
    T3 --> T2[Tier-2 component plant<br/>G/G/c]
    T2 --> T1[Tier-1 module assembly<br/>G/G/1]
    T1 --> QC[Inspection gate<br/>M/G/1 priority]
    QC -->|rework p = 0.1| T1
    QC -->|pass p = 0.9| DC[OEM DC dock doors<br/>M/M/c]
    DC --> OEM[OEM line or customers]
```

#### Open Jackson Networks

A **Jackson network** has Poisson external arrivals, exponential service, and probabilistic routing. Let $\gamma_i$ be external arrival rates and $p_{ji}$ the routing probability from node $j$ to node $i$. The **traffic equations** are:

$$\lambda_i=\gamma_i+\sum_j \lambda_j p_{ji}\quad\Longleftrightarrow\quad \boldsymbol{\lambda}=(I-P^{T})^{-1}\boldsymbol{\gamma}$$

If every node has $\rho_i=\lambda_i/(c_i\mu_i)<1$, the joint distribution has **product form**: each node behaves as an independent M/M/$c_i$ queue with arrival rate $\lambda_i$, even though internal flows with feedback are not Poisson. Total WIP is $L=\sum_i L_i$, and total flow time follows from Little's Law as $L/\sum_i\gamma_i$.

**Example: Tier-2 → Tier-1 assembly → Inspection with rework**

Routing: node 1 (Tier-2 plant) → node 2 (Tier-1 assembly) → node 3 (inspection). From node 3, 10% return to node 2 and 90% exit. External arrivals: $\gamma_1=4$ per hr. Service rates: $\mu_1=5$, $\mu_2=6$, $\mu_3=5.5$ per hr (single servers).

Traffic equations: $\lambda_1=4$; $\lambda_2=\lambda_1+0.1\lambda_3$ and $\lambda_3=\lambda_2$, so $\lambda_2=4/0.9\approx4.444$ and $\lambda_3\approx4.444$.

| Node | $\lambda_i$ | $\rho_i$ | $L_i=\rho_i/(1-\rho_i)$ |
| --- | --- | --- | --- |
| 1 (Tier-2) | 4.000 | 0.800 | 4.000 |
| 2 (Assembly) | 4.444 | 0.741 | 2.857 |
| 3 (Inspection) | 4.444 | 0.808 | 4.211 |

Total WIP is $L\approx11.07$ jobs, so by Little's Law the mean end-to-end time is $11.07/4\approx2.77$ hr. The 10% rework loop raises the load on nodes 2 and 3 by about 11%, a quality-driven capacity cost that is easy to miss when each tier is analyzed in isolation.

#### General Networks: Decomposition (QNA)

When arrivals or services are non-Markovian, **Whitt's Queueing Network Analyzer (QNA)** approximates each node as a G/G/c queue using traffic-rate equations plus **variability-flow equations**:

- **Departure SCV** of a single-server node (Marshall-type): $c_d^2=\rho^2c_s^2+(1-\rho^2)c_a^2$
- **Splitting** a stream with routing probability $p$: $c^2_{split}=p\,c_d^2+(1-p)$
- **Merging** streams (weighted by rates): $c^2_{a,j}\approx\sum_i\frac{\lambda_{ij}}{\lambda_j}c^2_{ij}$

The departure formula shows that at high utilization a node's output variability is dominated by its service variability, and at low utilization by its arrival variability. This is the quantitative mechanism by which variability crosses tier boundaries.

**Example: Two-station serial line**

Station 1: $\lambda=0.8$ per hr, $E[S_1]=1$ hr, $c_a^2=1$, $c_{s1}^2=2$ (frequent changeovers), so $\rho_1=0.8$:

- Kingman: $W_{q1}=\frac{1+2}{2}\times4\times1=6.0$ hr
- Departure SCV: $c_d^2=0.64\times2+0.36\times1=1.64$

Station 2: $E[S_2]=1$ hr, $c_{s2}^2=1$, $\rho_2=0.8$, with arrivals $c_a^2=1.64$:

- $W_{q2}=\frac{1.64+1}{2}\times4\times1=5.28$ hr

If station 2 had seen Poisson arrivals, its wait would be $4.0$ hr. Upstream variability added 1.28 hr (about 32%) to the downstream queue.

#### Closed Networks, CONWIP, and Kanban

When the number of jobs in a loop is fixed at $N$ (CONWIP or kanban cards), the system is a **closed queueing network**. **Mean Value Analysis (MVA)** for single-server stations with visit ratios $V_i$ and mean service times $s_i$ proceeds recursively for $n=1,\dots,N$:

$$W_i(n)=s_i\bigl(1+L_i(n-1)\bigr),\qquad X(n)=\frac{n}{\sum_i V_iW_i(n)},\qquad L_i(n)=X(n)\,V_i\,W_i(n)$$

with $L_i(0)=0$. Here $X(n)$ is throughput and $n/X(n)$ is cycle time.

**Example: Two-station loop with service times 1 hr and 2 hr (visit ratios 1)**

| Cards $N$ | Throughput $X$ (per hr) | Cycle time (hr) |
| --- | --- | --- |
| 1 | 0.3333 | 3.000 |
| 2 | 0.4286 | 4.667 |
| 3 | 0.4667 | 6.429 |

Throughput approaches the bottleneck rate of 0.5 per hour as $N$ grows, but cycle time grows almost linearly. This is the WIP–throughput trade-off that sets card counts.

### Queueing–Inventory Link

A replenishment pipeline is a queue. Under a one-for-one **base-stock policy** $(S-1,S)$ with base-stock level $S$, each demand triggers an order. Let $N$ be the number of outstanding orders. Then:

- On-hand inventory is $(S-N)^+$.
- Backorders are $(N-S)^+$.

**If the supplier has ample capacity** (lead time independent of load), $N$ is the number in an M/G/∞ system and is Poisson with mean $\lambda E[L]$ (Palm's theorem, as used in multi-echelon METRIC-type models).

**If the supplier is capacity-constrained** and modeled as M/M/1, then $N$ is geometric: $P(N=n)=(1-\rho)\rho^n$. This gives:

$$\text{Fill rate}=P(N<S)=1-\rho^{S},\qquad E[\text{backorders}]=\frac{\rho^{S+1}}{1-\rho}$$

The cost-minimizing $S^*$ is the smallest $S$ with $P(N\le S)\ge\dfrac{b}{b+h}$, where $b$ is the backorder cost rate and $h$ the holding cost rate per unit:

$$S^*=\left\lceil\frac{\ln\!\bigl(h/(b+h)\bigr)}{\ln\rho}\right\rceil-1$$

**Example: Capacitated Tier-1 supplier**

Take demand $\lambda=10$ per day, supplier rate $\mu=12.5$ per day ($\rho=0.8$), $h=1$ and $b=9$ (cost units per unit per day):

- Critical ratio: $b/(b+h)=0.9$, so $S^*=\lceil\ln(0.1)/\ln(0.8)\rceil-1=\lceil10.32\rceil-1=10$
- Check: $P(N\le10)=1-0.8^{11}=0.914\ge0.9$, while $S=9$ gives $0.893<0.9$
- Fill rate at $S=10$: $1-0.8^{10}\approx0.893$
- Expected backorders: $0.8^{11}/0.2\approx0.43$ units
- Mean replenishment lead time: $1/(\mu-\lambda)=0.4$ day, versus a bare service time of $1/\mu=0.08$ day, a **5× inflation** (equal to $1/(1-\rho)$)
- 95th percentile lead time: $-\ln(0.05)/2.5\approx1.2$ days

Queueing delay at the supplier is the dominant component of replenishment lead time here, and it is the reason capacity headroom at an upstream tier functions as an inventory substitute downstream.

### Pooling and Consolidation

Consolidating separate servers into a shared pool lowers waiting at the same utilization.

**Example: Two dedicated lines versus one pooled line**

Let $\mu=1$ per hour and $\rho=0.8$.

- Two separate M/M/1 queues: $W_q=\rho/(\mu-\lambda_{each})=0.8/0.2=4.0$ hr
- One pooled M/M/2 queue with $a=1.6$: $C(2,1.6)=6.4/9\approx0.711$, so $W_q=0.711/(2-1.6)\approx1.78$ hr

Pooling reduces mean waiting by about 56% in this case. The model supports centralizing inspection, shared dock doors, or flexible cross-trained cells. Real pooling has costs the model omits (transport distance, travel time, loss of specialization), so use the result as one input to the design decision.

### Parameter Estimation, Model Selection, and Validation

**Estimating parameters from data**

1. Collect timestamps (arrival, service start, service end) per entity.
2. Estimate $\lambda=1/\overline{\text{interarrival}}$ and $c_a^2$ from interarrival times, and $E[S]$ and $c_s^2$ from service durations. Service data must exclude waiting time.
3. Check Poisson fit using the index of dispersion of counts per interval (approximately 1 for Poisson) and the SCV of interarrivals (approximately 1 for exponential).
4. Separate demand into stationary periods (for example, by weekday and hour) before fitting.
5. Include setup, breakdown, and rework time in effective service times; failing to do so understates $c_s^2$.

**Model selection**

| Condition | Suggested starting model |
| --- | --- |
| Single node, Poisson-like arrivals, exponential service | M/M/1 or M/M/c |
| Single node, general service times | M/G/1, or Allen–Cunneen for multiple servers |
| Variable arrivals and services, any $c$ | Kingman or Allen–Cunneen approximation |
| Finite buffer or yard | M/M/1/K or Erlang B |
| Multiple customer classes with priority | Cobham priority formulas |
| Routing, rework, multi-tier flow | Jackson (Markovian) or QNA (general) |
| Fixed WIP loop (CONWIP, kanban) | Closed network, MVA |
| Non-stationary demand | PSA, square-root staffing, or simulation |
| Complex rules, blocking, breakdowns, batching | Discrete-event simulation |

```mermaid
flowchart TD
    A[Define node, flows and KPI] --> B{Single node or network?}
    B -->|Single node| C{Arrivals and service near Markovian?}
    B -->|Network| D{Markovian and no blocking?}
    C -->|Yes| E[Use M/M/c, Erlang B or C, M/M/1/K]
    C -->|No| F[Use M/G/1 or G/G/c approximations]
    D -->|Yes| G[Use Jackson network or MVA]
    D -->|No| H[Use QNA, then simulation]
    E --> I[Validate with data and simulation]
    F --> I
    G --> I
    H --> I
    I --> J[Run sensitivity on utilization and variability]
```

**Validation checklist**

- Compare predicted $L$, $W$, and utilization with observed values using Little's Law as a consistency check.
- Run discrete-event simulation with multiple replications, a warm-up period, and confidence intervals.
- Test sensitivity to $\rho$ near 1, where small input errors produce large output errors.

### Implementation Examples

#### Analytical Toolkit in Python

```python
import math

def erlang_b(c, a):
    b = 1.0
    for k in range(1, c + 1):
        b = a * b / (k + a * b)
    return b

def erlang_c(c, a):
    rho = a / c
    if rho >= 1:
        raise ValueError("Unstable: rho >= 1")
    b = erlang_b(c, a)
    return b / (1 - rho * (1 - b))

def mmc_metrics(lam, mu, c):
    a = lam / mu
    C = erlang_c(c, a)
    wq = C / (c * mu - lam)
    return {"rho": a / c, "P_wait": C, "Wq": wq,
            "Lq": lam * wq, "W": wq + 1 / mu, "L": lam * (wq + 1 / mu)}

def kingman(rho, ca2, cs2, es):
    return (ca2 + cs2) / 2 * rho / (1 - rho) * es

def mva(visits, service, n_max):
    m = len(service)
    L = [0.0] * m
    out = []
    for n in range(1, n_max + 1):
        W = [service[i] * (1 + L[i]) for i in range(m)]
        X = n / sum(visits[i] * W[i] for i in range(m))
        L = [X * visits[i] * W[i] for i in range(m)]
        out.append((n, X, n / X))
    return out

r = mmc_metrics(lam=6, mu=2, c=4)
print(f"P(wait) = {r['P_wait']:.4f}")
print(f"Wq = {r['Wq']*60:.2f} min")
print(f"W  = {r['W']*60:.2f} min")
print(f"Kingman baseline = {kingman(0.9, 1.5, 0.5, 1.0):.3f} hr")
print(f"Kingman improved = {kingman(0.9, 0.5, 0.25, 1.0):.3f} hr")
for n, x, ct in mva([1, 1], [1.0, 2.0], 3):
    print(f"N={n} X={x:.4f} CT={ct:.4f}")
```

**Output**



```
P(wait) = 0.5094
Wq = 15.28 min
W  = 45.28 min
Kingman baseline = 9.000 hr
Kingman improved = 3.375 hr
N=1 X=0.3333 CT=3.0000
N=2 X=0.4286 CT=4.6667
N=3 X=0.4667 CT=6.4286
```

#### Discrete-Event Simulation Check (SimPy)

```python
import random
import statistics
import simpy

def truck(env, docks, mean_service, waits):
    arrive = env.now
    with docks.request() as req:
        yield req
        waits.append(env.now - arrive)
        yield env.timeout(random.expovariate(1 / mean_service))

def arrivals(env, docks, lam, mean_service, waits):
    while True:
        yield env.timeout(random.expovariate(lam))
        env.process(truck(env, docks, mean_service, waits))

random.seed(42)
env = simpy.Environment()
docks = simpy.Resource(env, capacity=4)
waits = []
env.process(arrivals(env, docks, lam=6, mean_service=0.5, waits=waits))
env.run(until=20000)
print(f"Simulated mean wait: {statistics.mean(waits) * 60:.1f} min")
```

**Output**

The simulated mean wait should land near the analytical 15.3 minutes. The exact value varies with the random seed, run length, and library version. Production studies should add a warm-up deletion period, multiple independent replications, and confidence intervals.

### Common Pitfalls

- **Ignoring variability.** Using only mean capacity versus mean demand ($\rho<1$) hides the fact that delay depends on $c_a^2+c_s^2$ as well as on $\rho$.
- **Planning at very high utilization.** Targeting 95% or more of capacity yields very long and unpredictable lead times. A common rule of thumb is to hold critical tiers well below 90% utilization [Unverified: the right threshold depends on variability and delay targets].
- **Using Poisson arrivals everywhere.** Upstream tiers often receive batched, periodic, or correlated orders from downstream replenishment logic, so the Poisson assumption can understate burstiness [Inference].
- **Mixing waiting and service data.** Estimating service time from total time-in-system overstates $E[S]$.
- **Applying steady-state results to short horizons or non-stationary demand.** Steady-state formulas need time to converge, particularly at high $\rho$.
- **Treating network nodes as independent.** Product-form independence applies only to Jackson-type networks. Otherwise decomposition is an approximation and can be inaccurate with strong blocking or feedback.
- **Forgetting finite-capacity effects.** Blocked arrivals reduce effective throughput, and blocked upstream stations can idle even when they hold work.

### Key Points

- Every capacity-constrained node in a tiered chain is a queue, and the chain as a whole is a network of queues.
- Little's Law ($L=\lambda W$) links WIP, throughput, and flow time in any stable system.
- Delay scales as $\rho/(1-\rho)$ and is amplified by the variability factor $(c_a^2+c_s^2)/2$ (Kingman).
- Departure variability from one tier becomes arrival variability for the next, so variability reduction pays off along the chain.
- Erlang C sizes multi-server resources (dock doors, pickers), and Erlang B sizes loss systems (finite yards).
- Priority rules reallocate waiting but obey a conservation law.
- Jackson networks and MVA provide exact results for Markovian open and closed networks, and QNA supplies approximations for general ones.
- Supplier queueing delay inflates replenishment lead time (by $1/(1-\rho)$ in M/M/1), linking capacity headroom to safety stock.
- Pooling reduces waiting but has real-world costs that the pure model omits.

### Conclusion

Queueing theory gives supply chain architects a quantitative language for the relationship between capacity, variability, and lead time across tiers. Closed-form models (M/M/c, M/G/1, Kingman, Jackson, MVA) provide fast, interpretable design guidance for node sizing, buffer limits, and priority policies, while decomposition methods trace how variability propagates from tier to tier. Where assumptions break down (non-stationarity, blocking, complex dispatching rules), analytical results should serve as baselines and sanity checks for discrete-event simulation. Used together, they support defensible decisions on capacity buffers, utilization targets, lead-time quotes, and network topology.

### Related Topics

- Discrete-event simulation methodology (warm-up, replications, variance reduction)
- Bullwhip effect and order-batching analysis
- Multi-echelon inventory optimization (METRIC, guaranteed-service models)
- Factory Physics laws (WIP, cycle time, throughput relationships)
- Kanban, CONWIP, and pull-system design
- Heavy-traffic, fluid, and diffusion approximations
- Queueing networks with blocking and finite buffers
- Appointment scheduling for dock and yard management
- Stochastic capacity planning and safety capacity
- Transport queueing: port berth allocation and customs inspection modeling