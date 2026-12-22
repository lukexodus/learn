## Queueing Theory for Manufacturing Systems


### Overview

**Queueing theory** is the mathematical study of waiting lines: entities (jobs, parts, pallets, AGV requests, network packets) arrive, wait for limited resources (machines, robots, buffers, conveyors, servers), receive service, and depart. In manufacturing, queueing models explain a central empirical fact of factory physics: **variability combined with high utilization produces long waits and high work-in-process (WIP)**, even when average capacity exceeds average demand.

In Cyber-Physical Systems (CPS) and Industry 4.0, queueing models are used to:

- Predict **cycle time (flow time), throughput, WIP, utilization, and waiting time** of stations, lines, and job shops
- Size **buffers**, pallet/carrier populations, and AGV fleets
- Compare **dispatching rules** (FIFO, SPT, priority classes) and **release policies** (CONWIP, kanban, DBR)
- Quantify the effect of **machine breakdowns, setups, rework, and batching** on flow time
- Provide fast **analytical baselines** that validate discrete-event simulations and digital twins
- Model **edge/cloud computing and industrial network latency** (OPC UA, TSN, MQTT brokers) as queues

**Key Points**

- Average capacity is not enough: waiting time grows roughly like $1/(1-\rho)$ as utilization $\rho\to1$.
- Variability (of arrivals, service, failures, setups) is as important as utilization; reducing variability buys cycle time without extra capacity.
- Exact results exist for restricted classes (M/M/c, M/G/1, Jackson and Gordon–Newell networks); general systems use approximations (Kingman, decomposition) or simulation.
- Little's law links WIP, throughput, and cycle time under very mild conditions and is the most widely used sanity check.

---

### Fundamentals

#### Elements of a Queueing System

| Element | Description | Manufacturing example |
| --- | --- | --- |
| **Arrival process** | Interarrival time distribution, batch arrivals | Job releases, part arrivals from upstream |
| **Service process** | Service time distribution, setup, failures | Process time, tool changes, breakdowns |
| **Servers** | Number $c$, identical or heterogeneous | Parallel machines, robots, AGVs |
| **Capacity** | Finite buffer $K$ or infinite | Buffer slots, kanban cards |
| **Population** | Infinite (open) or finite (closed) | Open order stream vs fixed pallet count |
| **Discipline** | FIFO, LIFO, priority, processor sharing | Dispatching rule |

**Kendall notation:** $A/B/c/K/N/D$ (arrival/service/servers/capacity/population/discipline). Common symbols: **M** (Markovian, exponential), **D** (deterministic), **G** (general), **Ek** (Erlang-$k$), **H** (hyperexponential).

#### Notation and Basic Quantities

| Symbol | Meaning |
| --- | --- |
| $\lambda$ | Arrival rate (jobs per unit time) |
| $\mu$ | Service rate of one server; mean service time $\mathbb{E}[S]=1/\mu$ |
| $c$ | Number of servers |
| $\rho=\dfrac{\lambda}{c\mu}$ | Server utilization (stability requires $\rho<1$) |
| $L,\ L_q$ | Mean number in system / in queue |
| $W,\ W_q$ | Mean time in system / in queue (cycle time / waiting time) |
| $c_a^2,\ c_s^2$ | Squared coefficient of variation (SCV) of interarrival and service times, $c^2=\text{Var}[X]/\mathbb{E}[X]^2$ |

SCV reference values: deterministic $c^2=0$; Erlang-$k$ $c^2=1/k$; exponential $c^2=1$; hyperexponential $c^2>1$.

#### Little's Law

$$L=\lambda_{\text{eff}}\,W,\qquad L_q=\lambda_{\text{eff}}\,W_q$$

For a stable system in steady state, the law holds for any distribution, any discipline, and any boundary (a station, a line segment, the whole plant), provided the boundary and the definition of arrivals and sojourn time are consistent. In manufacturing form:

$$\text{WIP}=\text{TH}\times\text{CT}$$

where TH is throughput and CT is cycle time. With finite buffers, use the **effective** arrival rate $\lambda_{\text{eff}}=\lambda(1-P_{\text{block}})$.

Related relations: $W=W_q+\mathbb{E}[S]$ and $L=L_q+\lambda_{\text{eff}}\mathbb{E}[S]$ (the second term is the mean number in service).

#### Poisson Process and Exponential Distribution

A Poisson process of rate $\lambda$ has exponential interarrival times:

$$P(T>t)=e^{-\lambda t},\quad \mathbb{E}[T]=\frac{1}{\lambda},\quad \text{Var}[T]=\frac{1}{\lambda^2}$$

Properties used repeatedly: **memorylessness**, **superposition** (merging independent Poisson streams adds rates), **thinning** (random splitting preserves the Poisson property), and **PASTA** (Poisson Arrivals See Time Averages: an arriving Poisson customer sees the time-average state).

[Inference] Real arrival streams from upstream machines are often not Poisson (a deterministic or low-variability departure process from a busy station is smoother than Poisson), so Poisson assumptions are usually an approximation to be checked against data.

---

### Single-Station Models

#### Birth–Death Framework

For a continuous-time Markov chain with birth rates $\lambda_n$ and death rates $\mu_n$, detailed balance gives

$$\pi_n=\pi_0\prod_{i=1}^{n}\frac{\lambda_{i-1}}{\mu_i},\qquad \pi_0=\Big(\sum_{n\ge0}\prod_{i=1}^{n}\frac{\lambda_{i-1}}{\mu_i}\Big)^{-1}$$

Most Markovian single-station models follow by specializing $\lambda_n$ and $\mu_n$.

#### M/M/1

Single exponential server, Poisson arrivals, infinite buffer, $\rho=\lambda/\mu<1$:

$$\pi_n=(1-\rho)\rho^n,\quad L=\frac{\rho}{1-\rho},\quad L_q=\frac{\rho^2}{1-\rho},\quad W=\frac{1}{\mu-\lambda},\quad W_q=\frac{\rho}{\mu-\lambda}$$

The sojourn time is exponential with rate $\mu-\lambda$. At $\rho=0.9$, $L=9$; at $\rho=0.95$, $L=19$: **cycle time explodes as utilization approaches 1**.

#### M/M/c

$c$ parallel identical exponential servers, $\rho=\lambda/(c\mu)<1$, offered load $a=\lambda/\mu$. The probability an arrival must wait is the **Erlang-C** formula:

$$C(c,a)=\frac{\dfrac{a^c}{c!}\cdot\dfrac{1}{1-\rho}}{\displaystyle\sum_{k=0}^{c-1}\frac{a^k}{k!}+\frac{a^c}{c!}\cdot\frac{1}{1-\rho}}$$



$$W_q=\frac{C(c,a)}{c\mu-\lambda},\qquad L_q=\lambda W_q,\qquad W=W_q+\frac1\mu$$

**Pooling effect.** One shared queue feeding $c$ servers outperforms $c$ separate queues each with one server at the same total load, because idle capacity cannot coexist with waiting work. This supports pooled cells, shared AGV fleets, and cross-trained workers.

#### M/M/1/K and M/M/c/c (Finite Capacity)

For M/M/1/K ($\rho\ne1$):

$$\pi_n=\frac{(1-\rho)\rho^n}{1-\rho^{K+1}},\quad P_{\text{block}}=\pi_K=\frac{(1-\rho)\rho^K}{1-\rho^{K+1}},\quad \lambda_{\text{eff}}=\lambda(1-\pi_K)$$

For $\rho=1$, $\pi_n=1/(K+1)$. The loss system **M/M/c/c** (no waiting room) has blocking probability given by the **Erlang-B** formula

$$B(c,a)=\frac{a^c/c!}{\sum_{k=0}^{c}a^k/k!}$$

computed stably with the recursion $B(0,a)=1$, $B(k,a)=\dfrac{aB(k-1,a)}{k+aB(k-1,a)}$. Typical uses: number of fixtures or pallet positions, AGV docking bays, or connection slots in a gateway.

#### M/G/1 and the Pollaczek–Khinchine Formula

Poisson arrivals, general i.i.d. service with mean $\mathbb{E}[S]$ and second moment $\mathbb{E}[S^2]$:

$$L_q=\frac{\lambda^2\,\mathbb{E}[S^2]}{2(1-\rho)},\qquad W_q=\frac{\lambda\,\mathbb{E}[S^2]}{2(1-\rho)}$$

Using $\mathbb{E}[S^2]=\mathbb{E}[S]^2(1+c_s^2)$:

$$W_q=\frac{1+c_s^2}{2}\cdot\frac{\rho}{1-\rho}\cdot\mathbb{E}[S]$$

This is the **M/D/1** result when $c_s^2=0$ (waiting is **half** that of M/M/1) and shows that **service variability enters linearly through $(1+c_s^2)/2$**. The M/G/1 queue is the workhorse for stations with setups, rework loops, or non-exponential process times.

#### G/G/1 and the Kingman (VUT) Approximation

For general arrival and service processes, an exact closed form does not exist; the **Kingman approximation** (also written as the "VUT equation": Variability × Utilization × Time) gives

$$W_q\approx\left(\frac{c_a^2+c_s^2}{2}\right)\left(\frac{\rho}{1-\rho}\right)\mathbb{E}[S]$$

For multiple servers (Allen–Cunneen type approximation):

$$W_q(c)\approx\left(\frac{c_a^2+c_s^2}{2}\right)\frac{C(c,a)}{c\mu-\lambda}$$

[Inference] The Kingman formula is an upper-bound-like heavy-traffic approximation and is most accurate as $\rho\to1$; accuracy at moderate utilization varies with the distributions.

**Cycle time at a station:** $\text{CT}=W_q+\mathbb{E}[S]$. Factory physics decomposes it as

$$\text{CT}=\underbrace{\text{(variability factor)}}_{V}\times\underbrace{\text{(utilization factor)}}_{U}\times\underbrace{\text{(time factor)}}_{T}+\mathbb{E}[S]$$

#### Priority Queues

For M/G/1 with $P$ nonpreemptive priority classes (class 1 highest) and $\rho_k=\lambda_k\mathbb{E}[S_k]$, $\sigma_k=\sum_{i\le k}\rho_i$, the **Cobham formula** is

$$W_q^{(k)}=\frac{\sum_{i=1}^{P}\lambda_i\mathbb{E}[S_i^2]/2}{(1-\sigma_{k-1})(1-\sigma_k)}$$

Priorities reduce the waiting of urgent classes but, by the **conservation law** (for work-conserving, nonpreemptive disciplines with the same service-time distribution), cannot reduce the load-weighted average waiting. **Shortest-processing-time (SPT)** discipline minimizes the mean number in system among nonanticipative rules in M/G/1 settings but can starve long jobs. Preemptive-resume variants shift delay further onto low-priority classes.

---

### Variability Sources in Manufacturing

| Source | Effect | Effective service model |
| --- | --- | --- |
| **Natural process variation** | Increases $c_s^2$ | Use measured SCV |
| **Setups / changeovers** | Adds random time to some jobs | Compound service time |
| **Breakdowns and repairs** | Inflates mean and variance of effective process time | See formulas below |
| **Rework and scrap** | Geometric number of passes | Geometric sum of service times |
| **Batching** | Large service or move batches wait for completion | Batch-move delay terms |
| **Operator availability, starvation, blocking** | Correlated delays | Network decomposition |
| **Arrival burstiness** | Increases $c_a^2$ | Use measured arrival SCV |

#### Effective Process Time with Failures (Preemptive Outages)

For a machine with raw process time mean $t_0$, SCV $c_0^2$, availability $A=m_f/(m_f+m_r)$ (mean time to fail $m_f$, mean repair $m_r$, repair SCV $c_r^2$), the effective mean and SCV are (Hopp–Spearman):

$$t_e=\frac{t_0}{A},\qquad c_e^2=c_0^2+(1+c_r^2)\,A(1-A)\,\frac{m_r}{t_0}$$

The second term shows that **long, infrequent failures are far worse than short, frequent ones** at equal availability, because $m_r/t_0$ scales the variability inflation.

#### Rework Loops

If each pass requires service time $S$ (mean $t_0$, SCV $c_0^2$) and a job is reworked with probability $q$ (independent passes), the total service time is a geometric sum with

$$\mathbb{E}[S_{\text{tot}}]=\frac{t_0}{1-q},\qquad c_{\text{tot}}^2=c_0^2(1-q)+q$$

(using the compound geometric-sum variance formula under independence), so rework both inflates the load $\rho$ and changes the variability.

#### Batch Service and Move Batches

Process batches (all jobs processed together, for example an oven) and move batches (transfer lots) add **batch-forming delay**: a job waits for the batch to fill, then for the batch to complete. Splitting a large transfer lot into smaller lots (**lot streaming**) reduces cycle time, at the cost of more transfers and handling.

---

### Networks of Queues

#### Departure and Arrival Processes

- **Burke's theorem:** The departure process of a stable M/M/c queue is Poisson with rate $\lambda$, and the state at time $t$ is independent of departures before $t$. This underlies product-form results.
- For general stations, **Marshall's relation** for the departure SCV in a G/G/1 station:

$$c_d^2=\rho^2c_s^2+(1-\rho^2)c_a^2$$

(an approximation). High-utilization stations pass their service variability downstream; low-utilization stations pass their arrival variability.

#### Open Jackson Networks

$N$ single-class stations, external Poisson arrivals $\gamma_i$, exponential service $\mu_i$ (with $c_i$ servers), probabilistic routing $r_{ij}$ (and exit probability $1-\sum_jr_{ij}$), FCFS. The **traffic equations**

$$\lambda_i=\gamma_i+\sum_{j=1}^{N}\lambda_jr_{ji}$$

give effective arrival rates $\boldsymbol\lambda=(I-R^\top)^{-1}\boldsymbol\gamma$. If $\rho_i=\lambda_i/(c_i\mu_i)<1$ for all $i$, the stationary distribution has **product form**:

$$\pi(n_1,\dots,n_N)=\prod_{i=1}^{N}\pi_i(n_i)$$

where each $\pi_i$ is the M/M/$c_i$ marginal. Network totals follow by summing: $L=\sum_iL_i$ and $W=L/\sum_i\gamma_i$ (Little's law). Product form holds even though internal flows with feedback are generally **not** Poisson, which is a notable result.

#### Closed Gordon–Newell Networks

$N$ circulating jobs (fixed pallet or carrier population), single-server exponential stations, routing matrix $R$ (stochastic). Let $\mathbf{v}$ solve $\mathbf{v}=\mathbf{v}R$ (relative visit ratios), and $D_i=v_i/\mu_i$ the **service demand**. Then

$$\pi(\mathbf{n})=\frac{1}{G(N)}\prod_{i=1}^{M}D_i^{n_i},\qquad G(N)=\sum_{\sum n_i=N}\prod_iD_i^{n_i}$$

**Buzen's convolution algorithm** computes $G(n)$ recursively for each station; station throughput is $X_i(N)=v_i\,G(N-1)/G(N)$ (scaled by the reference station).

#### Mean Value Analysis (MVA)

MVA avoids the normalization constant. For single-server FCFS (or processor-sharing) stations with demands $D_i$, think time $Z$ (infinite-server stage) and population $n$:

$$R_i(n)=D_i\big(1+L_i(n-1)\big),\quad X(n)=\frac{n}{Z+\sum_iR_i(n)},\quad L_i(n)=X(n)\,R_i(n)$$

starting from $L_i(0)=0$. MVA gives throughput, cycle time, and queue lengths versus population, which directly supports **pallet-count sizing**.

**Asymptotic (operational) bounds:**

$$X(N)\le\min\!\left(\frac{N}{D+Z},\ \frac{1}{D_{\max}}\right),\qquad D=\sum_iD_i$$

The **critical population** $N^*=(D+Z)/D_{\max}$ marks the knee: below $N^*$ the system is population-limited, above it the bottleneck limits throughput and extra pallets only add WIP.

**Example (Python: MVA for a pallet network)**

```python
import numpy as np

def mva(D, N, Z=0.0):
    """Exact MVA for a closed network of single-server FCFS stations.
    D: service demands per cycle (array), N: max population, Z: think time."""
    D = np.asarray(D, dtype=float)
    L = np.zeros_like(D)
    out = []
    for n in range(1, N + 1):
        R = D * (1.0 + L)
        X = n / (Z + R.sum())
        L = X * R
        out.append((n, X, R.sum(), L.copy(), (X * D)))
    return out

D = [4.0, 6.0, 5.0]     # minutes of demand per pallet cycle at 3 stations
res = mva(D, 12)
Dmax, Dsum = max(D), sum(D)
print(f"Bottleneck demand {Dmax} -> max throughput {1/Dmax:.3f} pallets/min; N* = {Dsum/Dmax:.2f}")
for n, X, CT, L, U in res:
    print(f"N={n:2d}  TH={X:.4f}/min  CT={CT:6.2f} min  util={np.round(U,3)}  WIP={np.round(L,2)}")
```

**Output**

Qualitative expectation (exact digits depend on the supplied demands): throughput rises with the pallet count and saturates near $1/D_{\max}=0.167$ pallets per minute (station 2 is the bottleneck); cycle time grows roughly linearly with $N$ beyond the knee $N^*=15/6=2.5$. Beyond saturation, additional pallets increase WIP and cycle time without increasing throughput. This is the standard exact-MVA recursion, valid for the product-form assumptions stated above.

#### BCMP and Non-Product-Form Networks

**BCMP networks** extend product form to multiple job classes with processor-sharing, LCFS-preemptive, or infinite-server stations (with general service) and FCFS exponential stations. Product form fails with **finite buffers and blocking, general-service FCFS stations, priorities, batch processing, and synchronization** (assembly/fork-join). Common remedies:

- **Decomposition (parametric) methods** (Whitt's QNA, Hopp–Spearman flow-line decomposition): analyze each station as G/G/c using traffic-equation and SCV-propagation equations
- **Mean-value and diffusion approximations**
- **Fluid models** for large populations
- **Simulation** for strongly coupled or non-stationary cases

#### Traffic and SCV Propagation (Decomposition Method)

For a station fed by the (merged) output of others, with flow-splitting probabilities $p_{ji}$:

$$c_{a,i}^2=\sum_j\frac{\lambda_jp_{ji}}{\lambda_i}\Big[p_{ji}c_{d,j}^2+(1-p_{ji})\Big]\ +\ \text{(external stream terms)}$$



$$c_{d,j}^2=\rho_j^2c_{s,j}^2+(1-\rho_j^2)c_{a,j}^2$$

then each station's waiting time is given by the Kingman/Allen–Cunneen approximation, and totals by summation. [Inference] This heuristic is accurate for many acyclic networks with moderate loads, but accuracy deteriorates with strong feedback, blocking, or highly correlated flows.

---

### Serial Lines, Blocking, and Buffers

#### Flow Lines

In a **serial production line** with buffers between stations, two phenomena reduce throughput: **starvation** (station idle for lack of input) and **blocking** (station finished but cannot discharge because the downstream buffer is full).

- With **infinite buffers**, the line throughput equals the minimum station capacity (the bottleneck), and queueing delays accumulate before the bottleneck.
- With **zero buffers** and variable process times, throughput is strictly below the bottleneck rate.
- Increasing buffer capacity has **diminishing returns**: throughput approaches the infinite-buffer limit, while WIP and cycle time rise.

**Two-machine line with exponential processing and a finite buffer.** A Markov chain with states (buffer content, machine states) gives closed-form throughput. For identical machines with rate $\mu$ and buffer capacity $K$ (and blocking-after-service), the throughput is

$$\text{TH}=\mu\cdot\frac{K+1}{K+2}$$

for the reliable exponential case, showing the **buffer-throughput trade-off**: $K=0$ gives $\mu/2$, $K=1$ gives $2\mu/3$, and TH$\to\mu$ as $K\to\infty$.

**Long lines.** Exact analysis is intractable; use **decomposition (Gershwin, Dallery)**, simulation, or **aggregation** to approximate throughput and buffer levels. The **bowl phenomenon** (optimal buffer allocation concentrates more capacity near the middle of an unbalanced-free line) is a known empirical result in buffer-allocation studies.

[Unverified] Closed-form details (such as the exact $(K+1)/(K+2)$ expression) depend on the blocking convention (blocking after service versus before service) and on equal exponential rates; verify against the specific model assumptions.

#### Unreliable Lines and Availability

For a two-state machine with failure rate $\lambda_f$ and repair rate $\mu_r$:

$$A=\frac{\mu_r}{\lambda_f+\mu_r}=\frac{\text{MTTF}}{\text{MTTF}+\text{MTTR}}$$

A line without buffers has throughput bounded by $\prod_iA_i\cdot\min_i\mu_i$ in the worst case; buffers decouple failures and recover part of the loss. The **buffer needed to absorb a repair** is roughly the downstream consumption during $\text{MTTR}$, i.e. $K\gtrsim\mu_{\text{down}}\cdot\text{MTTR}$.

---

### Production Control Policies

#### CONWIP

**CONstant Work-In-Process** limits total WIP in a routing to $w$; a new job is released only when one completes. This is a closed network (Gordon–Newell/MVA applies) and gives direct control of WIP, hence of cycle time via Little's law, with throughput set by the bottleneck once $w\ge N^*$.

#### Kanban and Base-Stock Systems

A **kanban** system limits WIP per station by $k_i$ cards; a **base-stock** policy maintains a target inventory. Closed-network and finite-buffer models (including the M/M/1/K family) quantify the trade-off between service level, inventory, and throughput. **CONWIP versus kanban:** CONWIP limits the whole line (flexible, easy to run), kanban limits each station (tighter local control, more cards to tune). **POLCA and DBR** (drum–buffer–rope) are related release rules.

#### Batch-and-Queue vs One-Piece Flow

Queueing models quantify why smaller batches and reduced variability shorten cycle time: waiting time at a batch station contains a **batch-forming** term proportional to the batch size and a **batch-processing** term growing with the batch service time. For lot sizing at a setup-constrained machine, increasing batch size reduces utilization (fewer setups) but increases batch-related delay, yielding an **optimal intermediate lot size** (a U-shaped cycle-time curve).

#### Fork–Join and Assembly

Assembly stations synchronize multiple part streams; queueing analysis is harder because arrivals are correlated. Standard approaches: **fork–join bounds**, decomposition into per-part queues with synchronization delay, or simulation. For two parallel exponential servers, the mean fork–join response time $R$ satisfies $\max\!\left(\tfrac{1}{\mu-\lambda}\right)\le R\le\tfrac{1}{\mu-\lambda}\left(1+\ldots\right)$ [Unverified], with the exact two-server result given by Flatto–Hahn; consult the specific literature for the form.

---

### Non-Stationary, Transient, and Fluid Models

- **Transient analysis** of M/M/1 uses uniformization or the Kolmogorov equations; busy-period and time-to-empty results help in shift-change and ramp-up studies.
- **Time-varying arrivals** (shift patterns, daily demand): use **pointwise stationary approximation** when relaxation time is short compared to the arrival variation; otherwise use **fluid models** or simulation.
- **Fluid models** approximate queue length by $\dot q(t)=\lambda(t)-\mu\,\mathbb{1}\{q(t)>0\}$ (or $\min$-type form), giving piecewise-linear approximations useful for overloaded periods and bottleneck shifts.
- **Heavy-traffic (diffusion) approximations** show queue length scales like a reflected Brownian motion as $\rho\to1$, justifying Kingman's formula and the exponential tail of waiting time.

---

### Discrete-Event Simulation as a Companion

When assumptions of closed-form models fail (finite buffers with blocking, priorities, setup-dependent times, non-stationary arrivals, complex routing), **discrete-event simulation (DES)** is used with:

- A **future event list** (priority queue) driving a clock that jumps event to event
- **Random variate generation** by inverse transform ($X=-\ln(U)/\lambda$ for exponential), acceptance–rejection, or composition
- **Output analysis**: warm-up deletion (Welch), independent replications with confidence intervals $\bar Y\pm t_{n-1,1-\alpha/2}\,s/\sqrt n$, batch means, and variance reduction (common random numbers, antithetic variates)
- **Verification** against analytical special cases (M/M/1, M/M/c, M/G/1)

**Example (Python: M/G/1 station, simulation versus Pollaczek–Khinchine)**

```python
import random, statistics as st

def mg1(seed, lam=0.8, mean_s=1.0, cs2=2.0, n_jobs=200000, warm=20000):
    rnd = random.Random(seed)
    # Gamma service with mean mean_s and SCV cs2: shape=1/cs2, scale=mean_s*cs2
    shape, scale = 1.0 / cs2, mean_s * cs2
    t_arr, free_at, waits = 0.0, 0.0, []
    for i in range(n_jobs):
        t_arr += rnd.expovariate(lam)
        start = max(t_arr, free_at)           # Lindley recursion
        s = rnd.gammavariate(shape, scale)
        if i >= warm:
            waits.append(start - t_arr)
        free_at = start + s
    return st.mean(waits)

reps = [mg1(s) for s in range(10)]
m, sd = st.mean(reps), st.stdev(reps)
rho = 0.8 * 1.0
pk = (1 + 2.0) / 2 * rho / (1 - rho) * 1.0     # P-K: (1+cs2)/2 * rho/(1-rho) * E[S]
print(f"Simulated Wq = {m:.3f} ± {2.262*sd/len(reps)**0.5:.3f} (95% CI)  |  P-K Wq = {pk:.3f}")
```

**Output**

With $\rho=0.8$, $c_s^2=2$, and $\mathbb{E}[S]=1$, the Pollaczek–Khinchine formula gives $W_q=\tfrac{3}{2}\cdot4\cdot1=6.0$. The simulated estimate should lie close to 6.0 within its confidence interval (statistical estimate; individual runs vary with seed, run length, and warm-up). Rerunning with `cs2=0.0` (deterministic service, using a fixed $s$) should give $W_q\approx2.0$, illustrating the linear effect of service variability.

---

### Performance Evaluation Workflow

```mermaid
flowchart TD
    A[Define system boundary, routing, resources] --> B[Collect data: arrivals, process times, failures, setups]
    B --> C[Compute utilization per station and identify bottleneck]
    C --> D{Utilization below 1 everywhere?}
    D -- No --> E[Add capacity, shift load, or reduce demand]
    E --> C
    D -- Yes --> F[Estimate SCVs and effective process times]
    F --> G{Structure fits an analytical class?}
    G -- Single station --> H[M/M/c, M/G/1, Kingman]
    G -- Open product form --> I[Jackson traffic equations]
    G -- Closed pallet loop --> J[MVA / convolution / CONWIP]
    G -- General network --> K[Decomposition approximation]
    G -- Blocking, priorities, sync --> L[Discrete-event simulation]
    H --> M[Cycle time, WIP, throughput via Little's law]
    I --> M
    J --> M
    K --> M
    L --> M
    M --> N[Sensitivity: variability, buffers, batch sizes, dispatching]
    N --> O[Validate against plant or digital-twin data]
```

---

### Illustration: Cycle Time versus Utilization

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="sans-serif" font-size="12">
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold">Queueing Hockey Stick: Waiting vs Utilization (svg_diagram)</text>

<line x1="60" y1="290" x2="600" y2="290" stroke="#444" stroke-width="2" />
<line x1="60" y1="290" x2="60" y2="45" stroke="#444" stroke-width="2" />
<text x="600" y="312" text-anchor="end">utilization ρ</text>
<text x="50" y="55" text-anchor="end">Wq / E[S]</text>

<text x="60" y="308" text-anchor="middle">0</text>
<text x="195" y="308" text-anchor="middle">0.25</text>
<text x="330" y="308" text-anchor="middle">0.5</text>
<text x="465" y="308" text-anchor="middle">0.75</text>
<text x="582" y="308" text-anchor="middle">1.0</text>

<polyline fill="none" stroke="#1f77b4" stroke-width="2.5" points="60,290 150,280 240,265 330,240 420,205 465,185 510,160 540,130 560,95 575,60" />
<text x="440" y="130" fill="#1f77b4">M/M/1 (cs² = 1)</text>

<polyline fill="none" stroke="#2ca02c" stroke-width="2.5" points="60,290 150,285 240,277 330,265 420,247 465,237 510,225 540,208 560,190 575,170" />
<text x="440" y="215" fill="#2ca02c">M/D/1 (cs² = 0)</text>

<polyline fill="none" stroke="#d62728" stroke-width="2.5" points="60,290 150,272 240,248 330,210 420,160 465,125 495,90 515,60" />
<text x="300" y="168" fill="#d62728">high variability (cs² = 4)</text>

<line x1="582" y1="45" x2="582" y2="290" stroke="#888" stroke-dasharray="5,4" />
<text x="320" y="335" text-anchor="middle" fill="#555">Waiting grows without bound as ρ → 1; variability scales the whole curve (curves are schematic).</text>
</svg>

---

### Industry 4.0 Application Contexts

- **Line and cell design**: Bottleneck identification from demand $D_i$, buffer sizing from blocking/starvation analysis, and balance of utilization against cycle time targets.
- **Pallet, carrier, and AGV fleet sizing**: Closed-network (MVA) models determine how many carriers saturate throughput; Erlang-C/Erlang-B size shared transport and docking resources; AGV travel and congestion treated as additional service stations.
- **Predictive maintenance and spare-parts**: Failure/repair models inflate effective process time and SCV; M/M/c repair-crew models size maintenance staff; spare-part pools are modeled with finite-source or Erlang-type queues.
- **Digital twins and MES integration**: OPC UA/MES event streams estimate arrival and service distributions online; analytical queueing models provide fast what-if predictions of cycle time that complement slower simulation.
- **Dynamic scheduling and dispatching**: Priority and SPT policies evaluated with M/G/1 priority formulas; MDP/RL policies use queueing models as simulators.
- **Industrial networks and edge computing**: Packet queues in switches (TSN gating, priorities), OPC UA publish/subscribe brokers, and edge inference servers modeled as M/G/1 or M/M/c queues; latency bounds complemented by **network calculus** for worst-case guarantees.
- **Order promising and lead-time quoting**: Cycle-time distribution (for example, M/M/1 sojourn time is exponential with rate $\mu-\lambda$) supports lead-time percentiles and service-level targets.
- **Flexible and reconfigurable manufacturing**: Routing-probability changes update traffic equations; reconfiguration changes demands $D_i$ and new bottlenecks emerge, which can be recomputed quickly.
- **Semiconductor and high-mix low-volume fabs**: Re-entrant flows, batch tools, and strong variability make queueing-based cycle-time models (and simulation) central to capacity and WIP planning.

---

### Common Pitfalls

- **Planning on average capacity only**: Utilization near 100% yields very long waits; keep headroom or add buffers explicitly.
- **Assuming Poisson arrivals and exponential service**: Real streams differ (breakdowns, batching, scheduled releases); measure SCVs and use M/G/1 or Kingman approximations.
- **Misapplying Little's law**: Requires a stable steady state and consistent boundaries; with finite buffers use $\lambda_{\text{eff}}$, and exclude scrap or lost jobs consistently.
- **Product-form misuse**: Jackson, Gordon–Newell, and BCMP results fail with blocking, priorities, general-service FCFS, or synchronization.
- **Ignoring failures' variability effect**: Equal availability does not imply equal performance; long rare outages inflate $c_e^2$ much more than short frequent ones.
- **Ignoring rework, setups, and operator effects**: These raise both load and variability, and often explain the gap between predicted and observed cycle time.
- **Treating utilization as the objective**: High utilization is not free; cycle time and WIP rise sharply, so the goal is a balance, not 100%.
- **Single-run simulation without warm-up deletion**: Initial-transient bias and run-to-run variance produce misleading averages; use replications and confidence intervals.
- **Parameter estimation error near saturation**: Because waiting scales as $1/(1-\rho)$, a small error in $\rho$ near 1 produces a large prediction error; report sensitivity.
- **Mixing time units and rates**: Keep $\lambda$, $\mu$, and demands in consistent units (per minute versus per hour).
- **Overlooking nonstationarity**: Shift patterns, ramp-up, and campaign production violate steady-state assumptions; use transient, fluid, or simulation analysis.
- **Model–plant gap**: Unmodeled scan-cycle effects, network jitter, operator behavior, and correlated failures cause deviations; calibrate and validate against measured data.

---

### Design Checklist

1. Define the system boundary, jobs, routing, and the performance question (cycle time, throughput, WIP, service level).
2. Gather data for interarrival times, process times, setups, failures, repairs, and rework; compute means and SCVs and test independence and stationarity.
3. Compute per-station demand and utilization $\rho_i$; identify the bottleneck and verify $\rho_i<1$ everywhere.
4. Adjust process times for availability and rework (effective $t_e$, $c_e^2$).
5. Select the model class: single-station formulas (M/M/c, M/G/1, Kingman), Jackson or decomposition for open networks, MVA/CONWIP for closed loops, simulation otherwise.
6. Compute station and system metrics; use Little's law as a consistency check on WIP, throughput, and cycle time.
7. Run sensitivity analysis on variability, buffer sizes, batch sizes, and dispatching rules; prefer variability reduction before capacity addition.
8. Choose a production control policy (CONWIP, kanban, base-stock) and size its limits using closed-network or finite-buffer models.
9. Cross-check analytical predictions with a discrete-event simulation (with warm-up, replications, confidence intervals) and with plant or digital-twin data.
10. Monitor live data, re-estimate parameters on a schedule, and re-run the models when product mix, equipment, or demand changes.

---

**Conclusion**

Queueing theory explains and predicts how waiting, WIP, and cycle time arise from the interaction of utilization and variability in manufacturing systems. Exact results exist for M/M/c, M/M/1/K, M/G/1, and for product-form open (Jackson) and closed (Gordon–Newell, MVA) networks; Kingman-type approximations and decomposition methods extend the analysis to general stations and networks; and discrete-event simulation covers cases involving blocking, priorities, and synchronization. Little's law ties the quantities together and serves as a sanity check throughout. In CPS and Industry 4.0, these models support buffer and carrier sizing, bottleneck analysis, maintenance staffing, production-control design, and fast what-if analysis within digital twins. All results depend on the validity of the assumptions and the quality of fitted input data, so calibration and validation against plant data remain essential. Accuracy of approximations and computational cost vary with model structure and implementation.

**Next Steps**

- Compute M/M/c waiting times for a shared repair crew and compare the cost of an extra technician against the reduction in downtime queueing.
- Model a three-station pallet loop with MVA, find the critical population $N^*$, and verify it with a discrete-event simulation.
- Apply the effective-process-time formulas to a machine with long, rare failures versus short, frequent failures at equal availability and compare predicted cycle times.
- Build a decomposition (QNA-style) model of a five-station routing with rework and compare against simulation.
- Fit service-time distributions from an MES event log and evaluate how the measured $c_s^2$ changes the predicted cycle time with the Kingman formula.

**Related Topics**

- Discrete Event System Theory
- Timed and Stochastic Discrete Event Systems
- Continuous-Time Markov Chains and Birth–Death Processes
- Jackson, Gordon–Newell, and BCMP Networks
- Mean Value Analysis and Convolution Algorithms
- Factory Physics and Variability Analysis
- CONWIP, Kanban, and Pull Production Control
- Serial Production Lines with Finite Buffers
- Unreliable Machines and Maintenance Modeling
- Priority Queues and Dispatching Rules
- Fluid and Diffusion Approximations
- Discrete-Event Simulation and Output Analysis
- Network Calculus and Industrial Network Latency
- Markov Decision Processes for Production Control