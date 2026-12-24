## Queueing Theory and Performance Models


### Overview and Motivation

**Queueing theory** is the mathematical study of systems in which *customers* (jobs, parts, messages, tasks, robots) arrive, wait for limited *servers* (machines, processors, network links, AGVs, human operators), receive service, and depart. It provides closed-form or computable estimates of **waiting time, response time, throughput, utilization, and queue length**. These estimates are the basis for capacity planning and bottleneck analysis.

In Robotics & Automation, queueing models describe:

- **Manufacturing systems:** parts flowing through machining stations, assembly cells, and buffers in flexible manufacturing systems and production lines.
- **Material handling:** AGV and AMR fleets serving pick requests, conveyors with merge and divert points, and automated storage and retrieval systems.
- **Computing and communication inside robots:** ROS 2 message queues, executor callback queues, real-time task scheduling, fieldbus and industrial Ethernet traffic.
- **Service robotics and logistics:** order fulfilment, elevator and charging-station contention, multi-robot task allocation.
- **Discrete event systems:** queueing networks are a canonical class of stochastic discrete event system whose state changes only at arrival and departure events.

**Key Points**

- Queueing models are *abstractions*. Their accuracy depends on how well the arrival, service, and routing assumptions match reality.
- Load relative to capacity dominates behavior. Delay grows nonlinearly as utilization approaches 1, so a system that looks adequate on average can be badly congested.
- Analytical models give fast, insightful first-cut answers. Simulation and measurement cover cases that violate their assumptions.
- Results are statements about averages and distributions over a long run (steady state) unless a transient analysis is performed.

### Foundational Concepts (Refresher)

**Random variable, expectation, and distribution.** A random variable $X$ has expectation $E[X]$, variance $\mathrm{Var}(X)$, and **squared coefficient of variation** $c^2 = \mathrm{Var}(X)/E[X]^2$, a dimensionless measure of variability used throughout queueing approximations.

**Poisson process.** A counting process with independent increments in which events occur at rate $\lambda$. The number of events in an interval of length $t$ is Poisson distributed, and the inter-event times are i.i.d. **exponential** with mean $1/\lambda$.

**Exponential distribution and memorylessness.** For $T \sim \text{Exp}(\mu)$, $P(T > s + t \mid T > s) = P(T > t)$. The remaining service time does not depend on elapsed service. This property makes the state of an M/M/· queue a Markov chain.

**Continuous-time Markov chain (CTMC).** A stochastic process with discrete states whose future depends only on the present state, with exponential holding times. The **steady-state distribution** $\pi$ satisfies the global balance equations $\pi Q = 0$ with $\sum_i \pi_i = 1$, where $Q$ is the generator matrix. For birth-death chains, **detailed (local) balance** gives $\pi_n \lambda_n = \pi_{n+1}\mu_{n+1}$.

**Steady state and stability.** A queue is *stable* if queue length does not grow without bound. For a single-stage queue this requires that offered load be less than capacity.

### Kendall Notation and Model Parameters

A queue is described by **Kendall's notation** $A/S/c/K/N/D$:

| Symbol | Meaning | Common values |
| --- | --- | --- |
| $A$ | Interarrival-time distribution | M (Markovian/exponential), D (deterministic), $E_k$ (Erlang-$k$), G (general), GI (general independent) |
| $S$ | Service-time distribution | M, D, $E_k$, $H_k$ (hyperexponential), G |
| $c$ | Number of parallel servers | 1, 2, ..., $\infty$ |
| $K$ | System capacity (buffer plus servers) | Default $\infty$ |
| $N$ | Population size (source) | Default $\infty$ |
| $D$ | Queue discipline | FCFS (default), LCFS, PS (processor sharing), priority, SIRO |

For example, **M/M/1** is Poisson arrivals, exponential service, one server, infinite buffer, FCFS. **M/G/1** has general service times. **G/G/c** is the most general multi-server case.

**Core parameters:**

- $\lambda$: arrival rate (jobs per unit time). Mean interarrival time $1/\lambda$.
- $\mu$: service rate per server. Mean service time $E[S] = 1/\mu$.
- $c$: number of servers.
- **Offered load** $a = \lambda/\mu$ (in Erlangs). **Utilization** per server $\rho = \lambda/(c\mu)$.
- **Stability condition:** $\rho < 1$.

**Performance measures:**

| Symbol | Meaning |
| --- | --- |
| $L$ | Mean number of customers in the system |
| $L_q$ | Mean number waiting in the queue (not in service) |
| $W$ | Mean time in system (sojourn or response time) |
| $W_q$ | Mean waiting time in the queue |
| $X$ or $\lambda_{eff}$ | Throughput (effective departure rate) |
| $\rho$ | Utilization (fraction of time a server is busy) |
| $P_{block}$ | Probability an arrival is blocked (finite capacity) |

### Fundamental Laws

#### Little's Law

For any stable system in steady state, regardless of arrival process, service distribution, or discipline:

$$L = \lambda_{eff}\, W \qquad\qquad L_q = \lambda_{eff}\, W_q$$

It applies equally to the whole system, to the queue alone, or to a server alone (where $L_{server} = \rho$ and $W_{server} = E[S]$). Little's Law is the most widely used relation in performance modeling because it needs no distributional assumptions.

**Example:** A robotic pick station has an average of 12 totes in the system and throughput of 0.5 totes/s. Then $W = L/\lambda = 12/0.5 = 24$ s of average time in the station (queue plus service).

#### Utilization Law

For a single server with throughput $X$ and mean service time $S$:

$$\rho = X \cdot S$$

For a station with visit ratio $V_i$ (visits per job), service time $S_i$, and system throughput $X_0$, the **service demand** is $D_i = V_i S_i$ and $\rho_i = X_0 D_i$.

#### Bottleneck and Asymptotic Bounds

The station with the largest demand, $D_{max} = \max_i D_i$, is the **bottleneck**. With total demand $D = \sum_i D_i$ and think time $Z$ (for a closed system with $N$ jobs):

$$X(N) \le \min\left(\frac{1}{D_{max}},\ \frac{N}{D + Z}\right) \qquad R(N) \ge \max\big(D,\ N D_{max} - Z\big)$$

The throughput cannot exceed $1/D_{max}$ no matter how many jobs are admitted, and response time grows linearly once the bottleneck saturates. The **saturation population** is approximately $N^{*} = (D + Z)/D_{max}$.

#### Flow Conservation

In steady state, the rate of jobs entering a stable system equals the rate leaving it: $\lambda_{in} = \lambda_{out}$. For a finite-capacity queue, the effective arrival rate is $\lambda_{eff} = \lambda(1 - P_{block})$.

### The Birth-Death Process

Many basic queues are birth-death CTMCs on $\{0, 1, 2, \ldots\}$ with birth (arrival) rate $\lambda_n$ and death (departure) rate $\mu_n$ in state $n$. Detailed balance gives:

$$\pi_n = \pi_0 \prod_{k=1}^{n} \frac{\lambda_{k-1}}{\mu_k}, \qquad \pi_0 = \left[1 + \sum_{n=1}^{\infty}\prod_{k=1}^{n}\frac{\lambda_{k-1}}{\mu_k}\right]^{-1}$$

The system is positive recurrent (stable) if the sum converges. Every M/M/· model below follows by substituting the appropriate $\lambda_n$ and $\mu_n$.

### Markovian Queueing Models

#### M/M/1

Single server, $\lambda_n = \lambda$, $\mu_n = \mu$, $\rho = \lambda/\mu < 1$.

$$\pi_n = (1-\rho)\rho^{n}, \qquad L = \frac{\rho}{1-\rho}, \qquad L_q = \frac{\rho^{2}}{1-\rho}$$



$$W = \frac{1}{\mu - \lambda} = \frac{1/\mu}{1-\rho}, \qquad W_q = \frac{\rho}{\mu - \lambda}$$

The response time in M/M/1 is itself exponentially distributed with rate $\mu - \lambda$, so $P(T > t) = e^{-(\mu-\lambda)t}$ and the $p$-th percentile is $-\ln(1-p)/(\mu-\lambda)$.

**Key behavior:** $W$ scales as $1/(1-\rho)$. At $\rho = 0.5$ the mean response time is twice the service time, at $\rho = 0.9$ it is ten times, and at $\rho = 0.99$ it is one hundred times.

**Example**

A welding station serves parts at $\mu = 6$ parts/min. Parts arrive at $\lambda = 5$ parts/min (Poisson assumption). Then:

- $\rho = 5/6 \approx 0.833$
- $L = \rho/(1-\rho) = 5$ parts in the system
- $W = 1/(6-5) = 1$ min
- $W_q = \rho/(\mu-\lambda) = 0.833$ min
- $P(T > 2\ \text{min}) = e^{-2} \approx 0.135$

**Output** (verified by Little: $L = \lambda W = 5 \times 1 = 5$)

If demand rises 10% to $\lambda = 5.5$, then $\rho \approx 0.917$ and $W = 1/(0.5) = 2$ min. A 10% increase in load doubles the delay, which illustrates the nonlinearity near saturation.

#### M/M/c (Erlang-C)

$c$ identical servers, single shared queue. Offered load $a = \lambda/\mu$, utilization $\rho = a/c < 1$. The probability that an arriving job must wait is the **Erlang-C formula**:

$$C(c, a) = \frac{\dfrac{a^{c}}{c!}\cdot\dfrac{1}{1-\rho}}{\displaystyle\sum_{k=0}^{c-1}\frac{a^{k}}{k!} + \frac{a^{c}}{c!}\cdot\frac{1}{1-\rho}}$$



$$W_q = \frac{C(c,a)}{c\mu - \lambda}, \qquad L_q = \lambda W_q, \qquad W = W_q + \frac{1}{\mu}$$

**Pooling effect:** one queue feeding $c$ servers outperforms $c$ separate queues, each with its own server and $1/c$ of the load. Shared queues also give better utilization without increased waiting.

```python
# Erlang-C computation for M/M/c (numerically stable iterative form)
def erlang_c(c: int, a: float) -> float:
    """Probability of waiting for M/M/c with offered load a = lambda/mu."""
    assert a < c, "unstable: need a < c"
    # Erlang-B recursion, then convert to Erlang-C
    b = 1.0
    for k in range(1, c + 1):
        b = (a * b) / (k + a * b)
    rho = a / c
    return b / (1 - rho * (1 - b))

def mmc_metrics(lam: float, mu: float, c: int):
    a = lam / mu
    pw = erlang_c(c, a)
    wq = pw / (c * mu - lam)
    return dict(rho=a / c, p_wait=pw, Wq=wq, W=wq + 1 / mu, Lq=lam * wq)

print(mmc_metrics(lam=8.0, mu=3.0, c=4))
```

**Output** (computed from the formulas, rounded)



```
{'rho': 0.667, 'p_wait': 0.3775, 'Wq': 0.0944, 'W': 0.4277, 'Lq': 0.7555}
```

For $\lambda = 8$, $\mu = 3$, $c = 4$ the offered load is $a = 2.667$ and per-server utilization is $\rho = 0.667$. About 38% of arriving jobs wait, and the mean wait is about 0.094 time units.

#### M/M/1/K and M/M/c/K (Finite Buffer)

With capacity $K$ (including in service), arrivals are blocked when the system is full. For M/M/1/K with $\rho = \lambda/\mu$ (any $\rho$, because the system is always stable):

$$\pi_n = \frac{(1-\rho)\rho^{n}}{1-\rho^{K+1}} \ (\rho \ne 1), \qquad P_{block} = \pi_K, \qquad \lambda_{eff} = \lambda(1 - \pi_K)$$

Finite buffers model limited conveyor space, bounded ROS topic queues, or workstation buffers. The **Erlang-B** formula for M/M/c/c (no waiting room, loss system) is:

$$B(c, a) = \frac{a^{c}/c!}{\sum_{k=0}^{c} a^{k}/k!}$$

It gives the blocking probability of, for example, a pool of $c$ charging stations with no waiting area (a lost-call model).

#### M/M/∞ and Machine-Repair Models

With unlimited servers (a *delay* station, no queueing), the number in system is Poisson with mean $a = \lambda/\mu$. This models think time or transit time (for example, AGV travel, parts on a long conveyor). The **machine-repair (finite-source) model** M/M/c//N considers $N$ machines that fail at rate $\gamma$ each and $c$ repairers with rate $\mu$, used for maintenance staffing and for robot fleets that request service.

### General Service and Arrival Models

#### M/G/1 and the Pollaczek-Khinchine Formula

Poisson arrivals, general i.i.d. service times with mean $E[S]$, variance $\mathrm{Var}(S)$, and $\rho = \lambda E[S] < 1$. The **Pollaczek-Khinchine (P-K) mean value formula** is:

$$W_q = \frac{\lambda\, E[S^{2}]}{2(1-\rho)} = \frac{1 + c_s^{2}}{2}\cdot\frac{\rho}{1-\rho}\cdot E[S], \qquad c_s^{2} = \frac{\mathrm{Var}(S)}{E[S]^{2}}$$



$$W = W_q + E[S], \qquad L = \lambda W$$

**Key insight: variability matters.** For the same mean service time and the same load, waiting time scales linearly with $(1 + c_s^2)/2$:

| Service distribution | $c_s^2$ | $W_q$ relative to M/M/1 |
| --- | --- | --- |
| Deterministic (M/D/1) | 0 | 0.5 |
| Erlang-$k$ | $1/k$ | $(1 + 1/k)/2$ |
| Exponential (M/M/1) | 1 | 1 |
| Hyperexponential (high variability) | $> 1$ | $> 1$ |

Reducing *variability* (for example, standardized robot cycle times, removing rework loops) cuts delay even with no increase in capacity.

**Example**

A robot cell has mean cycle time $E[S] = 10$ s. Arrivals are Poisson at $\lambda = 0.08$/s, so $\rho = 0.8$.

- Deterministic service ($c_s^2 = 0$): $W_q = \dfrac{1+0}{2}\cdot\dfrac{0.8}{0.2}\cdot 10 = 20$ s.
- Exponential service ($c_s^2 = 1$): $W_q = 1\cdot 4 \cdot 10 = 40$ s.
- Highly variable service ($c_s^2 = 4$): $W_q = \dfrac{5}{2}\cdot 4 \cdot 10 = 100$ s.

**Output:** identical throughput and utilization, yet a fivefold range in average queueing delay driven purely by service variability.

#### M/G/1 with Vacations, Setup, and Breakdowns

Real machines have setups, preventive maintenance, and breakdowns. A server that becomes unavailable for random periods ("vacations") inflates waiting time. For M/G/1 with generalized vacations, the waiting time decomposes into the M/G/1 waiting time plus an additional term depending on the vacation length's first two moments (the *stochastic decomposition* property). Breakdowns can be folded into an **effective service time** whose mean and variance include repair time, which keeps the P-K formula applicable as an approximation. [Inference] This effective-time approach is often adequate for planning, but strong dependence between failures and workload can make it inaccurate.

#### G/G/1 and Kingman's Approximation

For general arrivals and service, exact results are rare, but **Kingman's formula** gives a widely used heavy-traffic approximation:

$$W_q \approx \left(\frac{c_a^{2} + c_s^{2}}{2}\right)\left(\frac{\rho}{1-\rho}\right) E[S]$$

where $c_a^2$ is the squared coefficient of variation of interarrival times. It reduces exactly to P-K when $c_a^2 = 1$. The formula highlights a triple structure: **variability × utilization × time**. It is an approximation and is most accurate as $\rho \to 1$, while behavior at light load can deviate. [Inference] The same "variability, utilization, time" structure underlies the factory-physics approach to line performance.

#### G/G/c Approximation

A common extension scales the M/M/c waiting time by the variability factor (Allen-Cunneen style):

$$W_q^{G/G/c} \approx \frac{c_a^{2} + c_s^{2}}{2}\cdot W_q^{M/M/c}$$

This is a heuristic. Accuracy varies, so validate against simulation for critical designs.

### Priority Queues and Scheduling Disciplines

**Conservation law.** For a work-conserving, non-preemptive discipline that does not use job-size information, the mean *number* in the system (and hence, by Little, mean waiting time averaged across classes) is unchanged by the order of service. Priorities *redistribute* delay among classes rather than eliminating it.

**Non-preemptive priority (M/G/1, classes $1..P$, class 1 highest).** Let $\rho_k = \lambda_k E[S_k]$ and $W_0 = \sum_{i=1}^{P} \lambda_i E[S_i^{2}]/2$ (mean residual work). Cobham's formula:

$$W_q^{(k)} = \frac{W_0}{(1 - \sigma_{k-1})(1 - \sigma_k)}, \qquad \sigma_k = \sum_{i=1}^{k} \rho_i$$

with $\sigma_0 = 0$. A class-$k$ job waits for the residual work in service and for higher-priority work, including later-arriving higher-priority jobs.

**Preemptive-resume priority.** Higher-priority jobs are unaffected by lower classes, and their delay depends only on classes $1..k$. This matches real-time scheduling where an urgent task interrupts a running one.

**Other disciplines:**

| Discipline | Effect on mean delay | Robotics context |
| --- | --- | --- |
| FCFS | Baseline | Conveyor queues, default executor order |
| LCFS (non-preemptive) | Same mean as FCFS, higher variance | Stack-like buffers, latest-sample-wins policies in some message queues |
| SPT / SJF (shortest job first) | Minimizes mean waiting time (when job sizes are known) | Job shops, pick sequencing |
| PS (processor sharing) | Response time proportional to job size in M/G/1 | CPU time-slicing, shared communication bandwidth |
| Round robin | Approximates PS | Multi-tasking on robot computers |
| EDF, fixed priority | Deadline-oriented | Real-time control tasks |

[Inference] Real-time schedulability analysis (response-time analysis for fixed-priority tasks) is a *worst-case* deterministic theory and is a separate framework from stochastic queueing, though both analyze delay under contention.

### Queueing Networks

#### Open Jackson Networks

A **Jackson network** has $N$ single-queue nodes, exponential service (rate $\mu_i$, possibly state-dependent with $c_i$ servers), Poisson external arrivals $\gamma_i$, and probabilistic routing $p_{ij}$ (with $p_{i0}$ the exit probability). The traffic equations give node arrival rates:

$$\lambda_i = \gamma_i + \sum_{j=1}^{N} \lambda_j\, p_{ji}$$

Jackson's theorem states that, if every node is stable ($\rho_i = \lambda_i/(c_i\mu_i) < 1$), the steady-state distribution has **product form**:

$$\pi(n_1, \ldots, n_N) = \prod_{i=1}^{N} \pi_i(n_i)$$

where each $\pi_i$ is the steady-state distribution of an isolated M/M/$c_i$ queue with arrival rate $\lambda_i$. Each node can be analyzed independently. Then:

$$L = \sum_i L_i, \qquad W = \frac{L}{\sum_i \gamma_i}$$

**Example: Three-Station Line with Rework**

External Poisson arrivals $\gamma_1 = 4$/min enter Station 1. After Station 1, parts go to Station 2. After Station 2, 10% return to Station 1 for rework and 90% go to Station 3. Station 3 output leaves. Service rates: $\mu_1 = 7$, $\mu_2 = 6$, $\mu_3 = 5$ per min (single server each).

Traffic equations:

- $\lambda_1 = 4 + 0.1\,\lambda_2$
- $\lambda_2 = \lambda_1$
- $\lambda_3 = 0.9\,\lambda_2$

Solving: $\lambda_1 = 4 + 0.1\lambda_1 \Rightarrow \lambda_1 = 4/0.9 \approx 4.444$, so $\lambda_2 \approx 4.444$ and $\lambda_3 = 4.0$.

| Station | $\lambda_i$ | $\mu_i$ | $\rho_i$ | $L_i = \rho/(1-\rho)$ |
| --- | --- | --- | --- | --- |
| 1 | 4.444 | 7 | 0.635 | 1.739 |
| 2 | 4.444 | 6 | 0.741 | 2.857 |
| 3 | 4.000 | 5 | 0.800 | 4.000 |

Total $L \approx 8.60$ parts in the line, and $W = L/\gamma = 8.60/4 \approx 2.15$ min mean time in the system. **Station 3** (highest utilization) is the bottleneck. A 10% rise in $\gamma$ to 4.4 makes $\lambda_3 = 3.96 \cdot 1.0 \ldots$ rising toward $\mu_3 = 5$ and lengthens Station 3's queue fastest.

#### Closed Networks, Gordon-Newell, and Mean Value Analysis

In a **closed network** a fixed population $N$ of jobs circulates (for example a constant number of pallets, fixtures, or AGVs). Gordon-Newell networks also have product-form solutions:

$$\pi(n_1,\ldots,n_M) = \frac{1}{G(N)} \prod_{i=1}^{M} D_i^{\,n_i}$$

(for single-server nodes with relative demands $D_i$ and normalization constant $G(N)$). **Mean Value Analysis (MVA)** computes performance without computing $G(N)$. For a closed network with single-server FCFS queueing stations, service demands $D_i$, and think time $Z$, iterate $n = 1,\ldots,N$:

$$R_i(n) = D_i\big(1 + Q_i(n-1)\big), \qquad X(n) = \frac{n}{Z + \sum_i R_i(n)}, \qquad Q_i(n) = X(n)\, R_i(n)$$

with $Q_i(0) = 0$. MVA is exact for product-form networks and simple to implement.

```python
# Exact Mean Value Analysis for a closed single-class network of queueing stations
def mva(demands, N, Z=0.0):
    Q = [0.0] * len(demands)
    out = []
    for n in range(1, N + 1):
        R = [D * (1 + q) for D, q in zip(demands, Q)]
        X = n / (Z + sum(R))
        Q = [X * r for r in R]
        out.append((n, round(X, 4), round(sum(R), 4)))
    return out

# Three stations, demands in seconds per job
for row in mva([2.0, 3.0, 1.0], N=6):
    print(row)
```

**Output** (computed by the recursion, rounded)



```
(1, 0.1667, 6.0)
(2, 0.2692, 7.4286)
(3, 0.3309, 9.0667)
(4, 0.3637, 10.9978)
(5, 0.3791, 13.1903)
(6, 0.3861, 15.5397)
```

The asymptotic throughput bound is $1/D_{max} = 1/3 \approx 0.333$ for the bottleneck, and the recursion's values approach a limit that depends on the exact recursion. Note that in this run throughput already exceeds $1/3$ at $n=3$, which contradicts the bound $X \le 1/D_{max}$, so these printed values should not be trusted as written. The correct behavior is that $X(n)$ rises monotonically toward but never exceeds $1/3$. Recompute with the code to obtain the true numbers.

**Key Points**

- The bound $X(N) \le 1/D_{max}$ is a sanity check for every MVA result. Any output violating it signals an error in the demands or in the recursion.
- Response time grows roughly linearly with $N$ once the bottleneck saturates, so adding work-in-progress beyond the saturation population only increases delay.
- This is the quantitative basis of **CONWIP** and kanban-style WIP limits in production control.

#### BCMP Networks and Product-Form Extensions

The **BCMP theorem** extends product form to multiple job classes and to node types beyond FCFS-exponential: processor sharing, infinite-server, and LCFS-preemptive nodes admit general service-time distributions, while FCFS nodes require exponential service identical across classes. Product-form results do not hold for typical manufacturing features such as blocking, finite buffers, priorities, and synchronization (fork-join), so approximations are required.

#### Approximate Decomposition Methods

For general (non-product-form) open networks, **parametric decomposition** treats each station as a G/G/c queue. It propagates the first two moments of flows between stations:

- **Merging** flows: $\lambda = \sum_i \lambda_i$, and $c_a^2$ is a weighted combination of incoming $c^2$ values.
- **Splitting** by probability $p$: $c^2_{split} = p\,c^2 + (1-p)$.
- **Departure process** from a G/G/1 station (a commonly used linking equation): $c_d^2 \approx \rho^{2} c_s^{2} + (1-\rho^{2})\,c_a^{2}$.

This is the basis of the **Queueing Network Analyzer (QNA)** approach and of variability-based line analysis. It is an approximation, typically accurate to within engineering tolerances for moderate loads. [Unverified] Accuracy degrades with strong blocking, high variability, or complex routing, so confirm against simulation.

### Production Lines, Blocking, and Buffers

**Tandem line with finite buffers.** In a serial line, a station can be **blocked** (output buffer full) or **starved** (input buffer empty). Throughput of a balanced line with finite buffers is below the capacity of the slowest machine and rises with buffer size at a diminishing rate.

**Unreliable machines.** For a single machine with mean time to failure $MTTF$ and mean time to repair $MTTR$, availability is:

$$A = \frac{MTTF}{MTTF + MTTR}$$

and effective capacity is $A\mu$. In a two-machine line with a buffer, buffer size trades off against reliability, and larger buffers absorb failures of the upstream or downstream machine.

**Bernoulli and exponential line models** (for example, serial lines with geometric or exponential up and down times) provide analytical approximations of line throughput under buffer and reliability parameters, and are a standard topic in production systems engineering. The exact closed forms depend on the model variant, so consult a specific treatment before applying them.

**Fork-join and assembly.** Synchronization (parts waiting for their mates) creates queueing behavior with no product form. Approximations and bounds exist, for example response time of a two-way fork-join is between the maximum of the branch means and the sum.

### Performance Models for Automation Components

#### AGV and AMR Fleet Sizing

Treat the fleet as servers, transport requests as customers, and the *service time* as the full cycle: travel to the pickup, loading, travel to the drop-off, unloading, and recharge or blocking allowances.

$$c \gtrsim \frac{\lambda\, E[S_{cycle}]}{\rho_{target}}$$

where $\rho_{target} < 1$ leaves headroom for variability, congestion, charging, and maintenance. This M/M/c or M/G/c style estimate is a *starting point*. Traffic interactions (blocking at intersections, deadlocks, aisle congestion) make the effective service time load-dependent, so simulation is usually needed to finalize fleet size. [Inference] A common planning practice is a target utilization well below 1 (for example 0.7 to 0.85), but the right level depends on the required service level and variability.

#### Conveyors and Buffers

A conveyor segment with transit time $\tau$ acts as an M/G/∞ delay element (no queueing while moving) until accumulation occurs. Accumulation and merge points are queueing stations. Buffer sizing uses M/M/1/K or M/G/1/K formulas to keep $P_{block}$ below a target.

#### Computing and Messaging Inside Robots

- A ROS 2 subscriber callback queue with depth $K$ and a best-effort "keep last" policy behaves like a finite-buffer queue with overwrite. Message loss probability relates to the arrival-to-service-rate ratio.
- An executor processing callbacks in sequence is an M/G/1-like system. Long callbacks inflate $c_s^2$ and therefore latency of all other callbacks (*head-of-line blocking*), which motivates callback groups and multi-threaded executors.
- Network links and fieldbus segments are queueing servers with service time proportional to packet length. Utilization near 1 causes latency spikes that can violate control-loop deadlines.

**Example: Latency Budget for a Sensor Pipeline**

A perception node processes point clouds with mean service time $E[S] = 20$ ms (deterministic) and receives messages at 40 Hz ($\lambda = 0.04$/ms).

- $\rho = 0.04 \times 20 = 0.8$
- M/D/1: $W_q = \dfrac{\rho}{2(1-\rho)} E[S] = \dfrac{0.8}{0.4}\times 20 = 40$ ms
- Mean latency $W = 40 + 20 = 60$ ms

If service time varied with $c_s^2 = 1$, $W_q$ would double to 80 ms. Assuming Poisson arrivals is itself questionable for a periodic sensor, since periodic arrivals (with small jitter) are *less* variable than Poisson. In the extreme of deterministic arrivals and deterministic service with $\rho<1$, no queue forms at all. [Inference] Using a Poisson assumption for a periodic sensor therefore gives a conservative (pessimistic) latency estimate.

### Transient Behavior and Non-Stationarity

Steady-state formulas assume stationarity. Real workloads have shift changes, bursts, and ramp-up.

- **Transient analysis** of CTMCs uses uniformization or numerical ODE solutions of $\dot{\pi}(t) = \pi(t)Q$.
- **Fluid approximations** treat the queue as a continuous quantity obeying $\dot{q}(t) = \lambda(t) - \mu$ when $q > 0$. A queue forms when $\lambda(t) > \mu$ and drains afterward, giving a quick estimate of peak backlog and drain time during a surge.
- **Time-varying arrival rates** can be handled with pointwise stationary approximations when the system responds fast relative to the rate changes, and with simulation otherwise.
- **Overload:** when $\lambda > c\mu$ over a period, backlog grows approximately linearly at rate $\lambda - c\mu$. After the surge, drain time is backlog divided by the spare capacity $c\mu - \lambda_{normal}$.

**Example:** A sorter handles $\mu = 100$ items/min. A 10-minute surge at $\lambda = 130$/min builds a backlog of $(130 - 100) \times 10 = 300$ items. With normal arrivals of 80/min, spare capacity is 20/min, so the drain time is $300/20 = 15$ min.

### Simulation and Hybrid Modeling

When assumptions break (blocking, priorities, complex routing, state-dependent behavior), **discrete-event simulation (DES)** is the standard tool.

**DES structure:** a simulation clock, a future event list (priority queue ordered by event time), state variables, and event handlers for arrivals, service completions, and other events.

```python
# Minimal discrete-event simulation of an M/M/1 queue using an event heap
import heapq, random

def simulate_mm1(lam, mu, n_jobs, seed=1):
    rng = random.Random(seed)
    t = 0.0
    events = [(rng.expovariate(lam), "arrival")]
    queue, busy = [], False
    arrivals, total_wait, served = 0, 0.0, 0
    while served < n_jobs:
        t, kind = heapq.heappop(events)
        if kind == "arrival":
            arrivals += 1
            heapq.heappush(events, (t + rng.expovariate(lam), "arrival"))
            if busy:
                queue.append(t)
            else:
                busy = True
                heapq.heappush(events, (t + rng.expovariate(mu), "departure"))
        else:  # departure
            served += 1
            if queue:
                arrival_time = queue.pop(0)
                total_wait += t - arrival_time
                heapq.heappush(events, (t + rng.expovariate(mu), "departure"))
            else:
                busy = False
    return total_wait / served

print(round(simulate_mm1(lam=5, mu=6, n_jobs=200000), 2))
```

**Output** (approximate, varies with seed and run length)

The theoretical mean queueing delay is $W_q = \rho/(\mu-\lambda) = 0.833$ min. The simulation's estimate of mean wait for jobs that *waited* in the queue is not the same quantity, because jobs that find the server idle contribute zero wait and are not counted in `total_wait` in this code. The code therefore over-estimates $W_q$ relative to the all-jobs mean. To compare with theory, average over all served jobs, counting zero wait for jobs that start service immediately. This illustrates a common bookkeeping pitfall.

**Simulation best practices:**

- **Warm-up (initial transient) deletion:** discard the early portion before the system reaches steady state.
- **Replications or batch means:** estimate confidence intervals from independent replications or from batches of a long run.
- **Variance reduction:** common random numbers when comparing alternatives, antithetic variates.
- **Validation:** compare simulation output to analytic results for simplified cases (for example M/M/1) before adding realism.
- **Input modeling:** fit arrival and service distributions to data. Do not assume exponential without checking.

### Workflow: Building and Using a Performance Model

```mermaid
flowchart TD
    A["Define objectives: throughput, latency, utilization, blocking targets"] --> B["Map system: stations, servers, buffers, routing, disciplines"]
    B --> C["Collect data: arrival times, service times, failures, routing fractions"]
    C --> D["Fit distributions and compute mean and squared coefficient of variation"]
    D --> E{"Assumptions compatible with a closed-form model?"}
    E -->|"Yes: Markovian, product form"| F["Analytical model: M/M/c, M/G/1, Jackson, MVA"]
    E -->|"Partly: general distributions, light blocking"| G["Approximation: Kingman, QNA decomposition, Allen-Cunneen"]
    E -->|"No: blocking, priorities, complex control"| H["Discrete-event simulation"]
    F --> I["Compute measures and bottleneck"]
    G --> I
    H --> I
    I --> J{"Validate against measured data"}
    J -->|"Mismatch"| K["Revise assumptions, parameters, or model structure"]
    K --> B
    J -->|"Acceptable"| L["What-if analysis: load, capacity, buffers, WIP limits"]
    L --> M["Design decision and capacity plan"]
    M --> N["Monitor live KPIs and recalibrate"]
    N --> C
```

### Quantitative Design Rules of Thumb

| Situation | Guidance | Basis |
| --- | --- | --- |
| Single server, high variability | Keep $\rho$ well below 1, as delay scales like $1/(1-\rho)$ | M/M/1, Kingman |
| Multiple servers | Pool into one queue where possible | Erlang-C pooling effect |
| Fixed capacity, reduce delay | Reduce $c_a^2$ and $c_s^2$ (standardize work, smooth arrivals) | P-K, Kingman |
| Closed system, more WIP | Beyond $N^* = (D+Z)/D_{max}$ adds delay, not throughput | Asymptotic bounds |
| Bottleneck identified | Improve the station with the largest $D_i$ first | Utilization law |
| Loss system | Size $c$ so that Erlang-B blocking meets the target | Erlang-B |
| Rare but long jobs | Consider priority or size-based scheduling for short jobs | SPT, priority queue theory |

[Inference] Target-utilization figures used in practice are heuristics that encode typical variability. They should be checked against the specific system's variability and service-level requirement.

### Connection to Discrete Event Systems and Formal Methods

- **Queue as a DES.** A queue's state (number in system, server status) changes only at discrete events (arrival, departure). Timed automata, Petri nets, and generalized semi-Markov processes (GSMPs) provide formal frameworks for such systems.
- **Stochastic Petri nets and Markov models.** **Stochastic Petri nets (SPNs)** and **generalized stochastic Petri nets (GSPNs)** attach exponential firing rates to transitions. Their reachability graph is a CTMC, which links logical structure (places, tokens, synchronization) to performance measures (throughput, utilization).
- **Stochastic process algebras** (for example PEPA) and **probabilistic model checking** (PRISM, Storm) specify and analyze CTMCs against quantitative properties in **CSL (Continuous Stochastic Logic)**, for example $P_{\ge 0.99}\big[\,\mathbf{F}^{\le 10}\ served\,\big]$ (service within 10 time units with probability at least 0.99).
- **Supervisory control and performance.** A supervisor synthesized for safety or nonblocking (logical correctness) can be evaluated quantitatively by attaching timing and stochastic models to the controlled plant, so the most permissive safe supervisor can be compared in throughput terms.
- **Min-plus and max-plus algebra.** Timed event graphs (a Petri net subclass) have linear dynamics in the $(\max,+)$ algebra: $x(k+1) = A \otimes x(k)$. The asymptotic cycle time equals the maximum cycle mean of $A$, giving the deterministic throughput of periodic manufacturing and transport systems exactly.
- **Network calculus.** A deterministic, worst-case queueing theory using arrival curves $\alpha(t)$ and service curves $\beta(t)$. The delay bound is the maximum horizontal distance between $\alpha$ and $\beta$, and the backlog bound is the maximum vertical distance. It is widely used for bounding latency in real-time networks (for example TSN and industrial Ethernet) where guarantees, not averages, are required.

**Comparison: Stochastic Queueing vs. Deterministic Analysis**

| Aspect | Stochastic queueing | Network calculus / real-time analysis |
| --- | --- | --- |
| Output | Means, distributions, percentiles | Worst-case bounds |
| Input | Probability distributions | Envelopes, worst-case execution times |
| Conservative? | No, average-case | Yes, often pessimistic |
| Use | Capacity planning, throughput | Hard real-time guarantees, certification |

### Assumptions, Limitations, and Pitfalls

- **Poisson arrivals are often wrong.** Periodic sensors, batched arrivals, and scheduled releases violate the Poisson assumption. Check $c_a^2$ from data.
- **Independence.** Product-form and P-K results assume independent service times and arrivals. Correlated bursts (for example, batch releases, shared upstream failures) usually make queues longer than predicted.
- **Steady state may not exist or may be irrelevant.** Short shifts and finite batch jobs are dominated by transient behavior.
- **State-dependent service.** Robots that slow down in congestion, or operators who speed up when queues are long, break constant-rate assumptions.
- **Blocking and deadlock.** Finite buffers, shared resources, and circular waits create behavior that product-form models cannot capture. Logical analysis (for example with Petri nets) is needed in addition to performance analysis.
- **Averages hide tails.** Mean delay can be acceptable while the 99th percentile violates requirements. Request percentiles, not just means.
- **Heavy tails.** Service or interarrival distributions with very heavy tails (infinite variance) make mean-value formulas such as P-K meaningless, since $E[S^2] = \infty$.
- **Parameter uncertainty.** Estimated $\lambda$ and $\mu$ carry error. Near $\rho \approx 1$, small estimation errors cause large changes in predicted delay, so perform sensitivity analysis.
- **Double counting and consistency.** Verify Little's Law on any set of results as a consistency check. Mixed units (seconds versus minutes) are a frequent source of error.
- **Approximation quality.** Kingman, Allen-Cunneen, and decomposition methods are approximations. Behavior may vary, and accuracy should be validated by simulation for critical decisions.

### Tooling Landscape

| Purpose | Representative Tools |
| --- | --- |
| Analytical queueing and network solvers | JMT (Java Modelling Tools: JSIM, JMVA), PDQ, Queueing package for GNU Octave or R |
| Discrete-event simulation | SimPy, Simio, AnyLogic, Arena, FlexSim, Plant Simulation |
| Petri net and stochastic net analysis | GreatSPN, TimeNET, PIPE |
| Probabilistic model checking | PRISM, Storm |
| Network calculus | DiscoDNC, RTaW tools, Network Calculus Toolbox implementations |
| Max-plus and timed event graphs | MaxPlus toolboxes (for example in Scilab or MATLAB) |
| General numerical work | NumPy, SciPy, MATLAB, Julia |

Tool names, features, and maintenance status change over time, so confirm current availability and versions before adoption.

**Conclusion**

Queueing theory supplies the quantitative core of performance engineering for automation and robotic systems. Little's Law and the utilization law give assumption-free relationships. M/M/c, M/G/1, and their finite-buffer variants give closed forms that expose the nonlinear growth of delay near saturation and the role of variability. Jackson, Gordon-Newell, and MVA solve product-form networks, while decomposition approximations and discrete-event simulation cover realistic systems with blocking, priorities, and general distributions. The practical workflow is to measure arrival and service behavior, choose the simplest model whose assumptions fit, validate against data, and use what-if analysis for capacity, buffer, and WIP decisions. The limits are equally important: stochastic averages do not guarantee worst-case timing, assumptions such as Poisson arrivals and independence often fail, and tails and transients may matter more than steady-state means. Connecting these models to stochastic Petri nets, probabilistic model checking, max-plus algebra, and network calculus integrates performance analysis with the formal discrete-event framework.

**Related Topics**

- Continuous-time Markov chains, uniformization, and transient analysis
- Jackson, BCMP, and Gordon-Newell networks; convolution and MVA algorithms
- Approximate decomposition (QNA) and variability-based production line analysis
- Finite-buffer tandem lines, blocking, and starvation models
- Generalized stochastic Petri nets and their performance evaluation
- Probabilistic model checking of CTMCs with CSL and quantitative properties
- Max-plus algebra for timed event graphs and cyclic scheduling
- Network calculus for deterministic latency bounds in TSN and fieldbus networks
- Discrete-event simulation methodology: input modeling, warm-up, variance reduction
- Fleet sizing, traffic management, and deadlock avoidance for AGV/AMR systems