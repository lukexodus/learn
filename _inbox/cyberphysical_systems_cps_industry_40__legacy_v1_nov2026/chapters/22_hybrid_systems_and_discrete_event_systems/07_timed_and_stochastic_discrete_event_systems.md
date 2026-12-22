## Timed and Stochastic Discrete Event Systems


### Overview

A **logical (untimed) Discrete Event System (DES)** describes *which* event sequences are possible. A **timed DES** adds *when* events occur, attaching clocks, delays, or time bounds to events. A **stochastic DES** goes further and treats event timing (and sometimes event choice) as random, so that behavior is described by probability distributions, stochastic processes, and expected performance measures.

In Cyber-Physical Systems (CPS) and Industry 4.0, timed and stochastic DES models are used to:

- Predict **throughput, cycle time, work-in-process (WIP), utilization, and queueing delay** of production lines and logistics networks
- Size **buffers**, choose **dispatching and scheduling rules**, and locate **bottlenecks**
- Verify **real-time properties** (deadlines, bounded response) of PLC and networked control logic
- Quantify **reliability, availability, and maintenance** policies for machines subject to random failures
- Build **discrete-event simulations** and digital twins that mirror shop-floor behavior
- Evaluate communication and scheduling delays in industrial networks (for example, TSN, OPC UA publish/subscribe)

**Key Points**

- The same logical event structure can be paired with different timing semantics: deterministic delays, intervals (nondeterministic timing), or probability distributions.
- Deterministic timed event graphs are **linear in the max-plus algebra**; exponentially timed models map onto **Continuous-Time Markov Chains (CTMCs)**.
- Analytical results (product-form queueing networks, Markov analysis) are exact for restricted classes; general systems rely on **simulation** with rigorous statistical output analysis.
- Timed models enable questions that untimed models cannot express: deadlines, minimum/maximum delays, throughput, and expected waiting time.

---

### Timing Semantics for DES

| Model of time | Description | Typical formalism | Analysis |
| --- | --- | --- | --- |
| **Logical (untimed)** | Only event order | Automata, Petri nets | Language/reachability |
| **Deterministic timed** | Fixed delays or durations | Timed event graphs, max-plus, `tick` models | Algebraic, cycle-mean |
| **Interval / dense-time (nondeterministic)** | Delay anywhere in $[l,u]$ | Timed automata, time Petri nets | Zone/region abstraction, model checking |
| **Stochastic** | Random delays from distributions | Stochastic timed automata, SPN/GSPN, queueing networks | Markov analysis, simulation |
| **Hybrid (timed + continuous)** | Clocks and continuous states | Hybrid automata | Reachability |

#### Clock Structures

A **clock structure** assigns each event $\sigma\in\Sigma$ a **lifetime sequence** $\{v_{\sigma,k}\}_{k\ge1}$, the time between the $k$-th activation of $\sigma$ and its occurrence. In a deterministic model the sequence is given; in a stochastic model each lifetime is drawn from a distribution $F_\sigma$.

---

### Timed Discrete Event Systems

#### Timed Automata (Alur–Dill)

A **timed automaton** augments a finite automaton with a finite set of real-valued **clocks** $\mathcal{C}$, all evolving at rate one: $\dot c=1$.

$$\mathcal{A}=(Q,\Sigma,\mathcal{C},E,\text{Inv},q_0)$$

- $Q$: locations; $q_0$: initial location
- $E\subseteq Q\times\Sigma\times\mathcal{G}(\mathcal{C})\times 2^{\mathcal{C}}\times Q$: edges $(q,\sigma,g,r,q')$ with **guard** $g$ (conjunction of $c\bowtie k$, $\bowtie\in\{<,\le,=,\ge,>\}$) and **reset set** $r\subseteq\mathcal{C}$
- $\text{Inv}(q)$: location invariant bounding how long the system may stay in $q$

A transition is taken only if its guard holds; clocks in $r$ reset to zero. Time may elapse in $q$ only while $\text{Inv}(q)$ holds.

**Decidability.** Reachability for timed automata is decidable (PSPACE-complete) via the **region abstraction**: clock valuations are partitioned into finitely many equivalence classes (regions) determined by the integer parts of clock values and the ordering of their fractional parts. In practice, **zones** (convex sets described by difference constraints $c_i-c_j\bowtie k$, stored as **Difference Bound Matrices, DBMs**) are used, with **extrapolation (abstraction)** to guarantee termination.

**Extensions.**

| Extension | Feature |
| --- | --- |
| **Priced / weighted timed automata** | Costs accumulate at location-dependent rates; optimal reachability (energy, makespan) |
| **Timed games** | Controller vs environment; synthesize strategies (UPPAAL Tiga) |
| **Stochastic timed automata (UPPAAL SMC)** | Probabilistic delays; statistical model checking |
| **Parametric timed automata** | Unknown timing parameters; synthesize valid parameter set (undecidable in general) |

Decidability results are fragile: adding stopwatches (clocks that can pause), clock-difference updates, or unrestricted parameters generally makes reachability undecidable.

#### Time Petri Nets and Timed Petri Nets

- **Timed Petri nets**: delays attached to places or transitions (deterministic durations).
- **Time Petri nets (Merlin–Farber)**: each transition $t$ has a static interval $[\text{eft}(t),\text{lft}(t)]$; once enabled, it cannot fire before $\text{eft}$ and must fire (or be disabled) by $\text{lft}$. Analysis uses the **state class graph** (Berthomieu–Diaz), which represents sets of markings and timing constraints as polyhedra.

#### Brandin–Wonham Timed Supervisory Control

The untimed supervisory framework is extended with a `tick` event (one global clock unit). Events carry lower and upper time bounds; **forcible** events can preempt `tick`. Synthesis reuses the controllability and nonblocking fixed-point algorithm on the extended alphabet, with the additional condition that if `tick` is disabled, some forcible event must be eligible. This yields minimally restrictive supervisors that respect deadlines.

#### Timed Event Graphs and Max-Plus Algebra

A **timed event graph (TEG)** is a Petri net in which every place has exactly one input and one output transition (no conflict), with delays on places and initial tokens. Its evolution is linear in the **max-plus semiring** $\mathbb{R}_{\max}=(\mathbb{R}\cup\{-\infty\},\oplus,\otimes)$:

$$a\oplus b=\max(a,b),\qquad a\otimes b=a+b$$

Let $x_i(k)$ be the time of the $k$-th firing of transition $i$. A TEG with one-token-per-place dependencies satisfies

$$x(k+1)=A\otimes x(k)\ \oplus\ B\otimes u(k)$$

where $[A\otimes x]_i=\max_j(A_{ij}+x_j)$, and $A_{ij}$ is the delay of the place from transition $j$ to transition $i$ (or $-\infty$ if absent). Places with $m>1$ initial tokens produce higher-order recursions, reducible to first order by state augmentation.

**Cycle time and throughput.** For an irreducible matrix $A$, the **max-plus eigenvalue** equals the **maximum cycle mean** of the precedence graph $\mathcal{G}(A)$:

$$\lambda=\max_{\text{circuits }c}\frac{w(c)}{|c|_{\text{tokens}}}$$

where $w(c)$ is the total delay around the circuit and $|c|_{\text{tokens}}$ the number of tokens on it. After a transient, $x(k+1)=\lambda+x(k)$ (a periodic regime), so the **cycle time** is $\lambda$ and the **throughput** is $1/\lambda$. The circuit attaining the maximum is the **critical circuit**, identifying the bottleneck.

**Control in max-plus.** The set of inputs meeting a deadline specification has a greatest element computed by **residuation**, giving the **latest** (just-in-time) firing schedule, a model-predictive scheduling approach for production lines.

**Example (Python: max-plus recursion and cycle time)**

```python
import numpy as np

NEG = -np.inf

def mp_mul(A, x):
    """Max-plus matrix-vector product: (A ⊗ x)_i = max_j (A_ij + x_j)."""
    return np.max(A + x[None, :], axis=1)

# 3-station serial line with finite buffers (illustrative delays, in minutes)
# x = [start of station 1, start of station 2, start of station 3]
# A[i, j] = delay from firing j (previous cycle) to firing i (this cycle)
A = np.array([
    [4.0, NEG, 6.0],   # station 1 waits for own completion (4) and for station 3 to free the buffer (6)
    [5.0, 3.0, NEG],   # station 2 needs output of 1 (5) and its own completion (3)
    [NEG, 7.0, 6.0],   # station 3 needs output of 2 (7) and its own completion (6)
])

x = np.zeros(3)
hist = [x.copy()]
for k in range(60):
    x = mp_mul(A, x)
    hist.append(x.copy())
hist = np.array(hist)

lam_est = (hist[-1] - hist[-21]) / 20.0   # slope over the last 20 cycles
print("Estimated cycle time per transition:", lam_est)

# Maximum cycle mean by brute force over simple cycles (small graph)
import itertools
n = A.shape[0]
best = NEG
for L in range(1, n + 1):
    for cyc in itertools.permutations(range(n), L):
        w, ok = 0.0, True
        for a, b in zip(cyc, cyc[1:] + (cyc[0],)):
            if A[b, a] == NEG: ok = False; break
            w += A[b, a]
        if ok: best = max(best, w / L)
print("Max cycle mean (max-plus eigenvalue):", best)
```

**Output**

Qualitative expectation (exact values depend on the supplied matrix; behavior may vary with the model): the estimated per-transition slope converges to the same value as the maximum cycle mean, the cycle time $\lambda$, and the line's throughput is $1/\lambda$ parts per minute. The circuit achieving the maximum identifies the bottleneck. This is a conceptual sketch, not a validated max-plus toolbox.

---

### Stochastic Discrete Event Systems

#### Stochastic Timed Automaton and the Event Scheduling Scheme

A **stochastic timed automaton** is $(X,\Sigma,\Gamma,f,x_0,F)$ with:

- $\Gamma(x)\subseteq\Sigma$: feasible events at state $x$
- $f(x,\sigma)$: next-state function
- $F=\{F_\sigma\}$: lifetime distributions (the **stochastic clock structure**)

The **event scheduling (next-event) mechanism**:

1. At state $x$, each feasible event $\sigma\in\Gamma(x)$ has a **residual clock** $y_\sigma$.
2. The **triggering event** is $\sigma^*=\arg\min_{\sigma\in\Gamma(x)}y_\sigma$, with **interevent time** $y^*=y_{\sigma^*}$.
3. Update state $x'=f(x,\sigma^*)$; advance time by $y^*$.
4. For each $\sigma\in\Gamma(x')$: if $\sigma\ne\sigma^*$ and $\sigma\in\Gamma(x)$, set $y_\sigma\leftarrow y_\sigma-y^*$ (**old** event, clock continues); otherwise draw a **new lifetime** from $F_\sigma$ (**new** event).
5. Events that were feasible and are no longer feasible have their clocks discarded.

The resulting state process is a **Generalized Semi-Markov Process (GSMP)**. If every lifetime is exponential, the memoryless property makes the state process a **CTMC**.

#### Poisson Processes and Exponential Lifetimes

A **Poisson process** with rate $\lambda$ has independent exponential interarrival times $\text{Exp}(\lambda)$:

$$P(T>t)=e^{-\lambda t},\qquad \mathbb{E}[T]=\frac{1}{\lambda},\qquad \text{Var}[T]=\frac{1}{\lambda^2}$$

Key properties: **memorylessness**, **superposition** (sum of independent Poisson streams with rates $\lambda_i$ is Poisson with rate $\sum\lambda_i$), and **thinning** (independent random splitting yields Poisson substreams). When several exponential events compete, the probability that event $i$ occurs first is $\lambda_i/\sum_j\lambda_j$.

#### Continuous-Time Markov Chains

For a CTMC on a countable state space with **generator (rate) matrix** $Q$, where $q_{ij}\ge0$ ($i\ne j$) is the transition rate and $q_{ii}=-\sum_{j\ne i}q_{ij}$:

$$\frac{d\pi(t)}{dt}=\pi(t)\,Q$$

For an irreducible, positive-recurrent chain, the **stationary distribution** satisfies

$$\pi Q=0,\qquad \pi\mathbf{1}=1$$

Throughput of a transition class equals $\sum_{x}\pi(x)\cdot(\text{rate of that event in }x)$. **Uniformization** converts a CTMC to a discrete-time chain with $P=I+Q/\Lambda$ ($\Lambda\ge\max_i|q_{ii}|$) for transient analysis.

#### Birth–Death Processes and Queueing Basics

For a birth–death chain with birth rates $\lambda_n$ and death rates $\mu_n$, **detailed balance** gives

$$\pi_n=\pi_0\prod_{i=1}^{n}\frac{\lambda_{i-1}}{\mu_i}$$

**Kendall notation** $A/B/c/K$: arrival process, service-time distribution, number of servers, system capacity.

| Queue | Key results ($\rho=\lambda/\mu$) |
| --- | --- |
| **M/M/1** | $L=\dfrac{\rho}{1-\rho}$, $W=\dfrac{1}{\mu-\lambda}$, $L_q=\dfrac{\rho^2}{1-\rho}$ |
| **M/M/c** | Erlang-C delay probability; stable iff $\lambda<c\mu$ |
| **M/M/1/K** | Finite buffer; blocking probability $P_K=\dfrac{(1-\rho)\rho^K}{1-\rho^{K+1}}$ ($\rho\neq1$) |
| **M/M/c/c (Erlang-B)** | Loss system; blocking probability from the Erlang-B formula |
| **M/G/1** | **Pollaczek–Khinchine**: $L_q=\dfrac{\lambda^2\mathbb{E}[S^2]}{2(1-\rho)}$ |
| **G/G/1** | Kingman approximation: $W_q\approx\dfrac{\rho}{1-\rho}\cdot\dfrac{c_a^2+c_s^2}{2}\cdot\mathbb{E}[S]$ |

where $c_a^2,c_s^2$ are the squared coefficients of variation of interarrival and service times.

**Little's law.** For a stable system in steady state,

$$L=\lambda_{\text{eff}}\,W$$

(under mild conditions, independent of distributions), relating average WIP to throughput and cycle time. It applies to any boundary (a station, a line segment, or the whole plant).

[Inference] The Kingman approximation is an approximation and is most accurate in heavy traffic ($\rho\to1$); accuracy at moderate utilization varies with the distributions.

#### Queueing Networks

- **Open Jackson networks**: Poisson external arrivals, exponential service, probabilistic routing, FCFS. The steady state has **product form**: each station behaves as an independent M/M/c queue with effective arrival rates solving the **traffic equations**

$$\lambda_i=\gamma_i+\sum_{j}\lambda_j r_{ji}$$

where $\gamma_i$ is the external arrival rate and $r_{ji}$ the routing probability.

- **Closed Gordon–Newell networks**: a fixed number $N$ of circulating jobs (pallets, carriers); product form with a normalization constant $G(N)$ computed by **convolution algorithm** or **Mean Value Analysis (MVA)**.
- **BCMP networks**: product form for broader service disciplines.
- **Non-product-form networks** (blocking, finite buffers, general service times): approximations (decomposition, mean-value approximations, diffusion) or simulation.

**MVA recursion (closed network, single-server FCFS stations).** For station $i$ with mean service demand $D_i$ and population $n$:

$$R_i(n)=D_i\,\big(1+L_i(n-1)\big),\quad X(n)=\frac{n}{\sum_iR_i(n)},\quad L_i(n)=X(n)\,R_i(n)$$

**Asymptotic bounds.** Throughput $X(N)\le\min\!\left(\dfrac{N}{\sum_iD_i},\ \dfrac{1}{\max_iD_i}\right)$, and the bottleneck station is the one with maximal demand.

#### Reliability, Availability, and Maintenance Models

A machine alternating between **Up** (failure rate $\lambda_f$) and **Down** (repair rate $\mu_r$) is a two-state CTMC with steady-state availability

$$A=\frac{\mu_r}{\lambda_f+\mu_r}=\frac{\text{MTTF}}{\text{MTTF}+\text{MTTR}}$$

In **unreliable production lines**, machine breakdowns create starvation and blocking that reduce throughput below the nominal rate; buffers decouple stations at a cost in WIP. Models range from Markov analysis of two-machine lines to decomposition for long lines.

#### Stochastic Petri Nets

| Class | Firing delay | Mapping |
| --- | --- | --- |
| **SPN** | Exponential on every transition | Isomorphic to a CTMC on the reachability graph |
| **GSPN** | Exponential (timed) plus zero-delay (immediate) transitions with weights | Eliminate **vanishing markings** to obtain CTMC on tangible markings |
| **DSPN / MRSPN** | Deterministic delays added | Markov regenerative analysis |
| **Stochastic Well-formed Nets (SWN)** | Colored GSPN with symmetry | Lumped CTMC |

For an SPN with a transition $t$ of rate $\mu_t$ enabled in marking $M$, the generator entry is $q_{M,M'}=\sum_{t:M[t\rangle M'}\mu_t$. The stationary vector gives **mean token counts** $\mathbb{E}[M(p)]=\sum_M\pi(M)\,M(p)$ and **transition throughput** $\sum_{M:M[t\rangle}\pi(M)\mu_t$. Immediate-transition **conflicts** are resolved by weights (probabilities), and **vanishing markings** (those enabling an immediate transition) are eliminated before solving.

#### Markov Decision Processes and Stochastic Control

When decisions (dispatching, routing, maintenance) are added, the model becomes a **Markov Decision Process (MDP)** or its continuous-time version (**semi-Markov decision process, SMDP**). The optimal value function satisfies **Bellman's equation**:

$$V^*(x)=\min_{a\in\mathcal{A}(x)}\Big[c(x,a)+\gamma\sum_{x'}P(x'\mid x,a)V^*(x')\Big]$$

Solution methods include value iteration, policy iteration, and linear programming; **reinforcement learning** (Q-learning, policy gradient) applies when the model is unknown or too large, using simulation as the environment. In manufacturing, the typical applications are dynamic scheduling, preventive maintenance, and inventory/WIP control (for example, CONWIP and kanban policies).

---

### Discrete-Event Simulation

When analytical solutions are unavailable, **discrete-event simulation (DES-sim)** estimates performance by sampling.

#### Simulation Engine

A **future event list (FEL)** (a priority queue ordered by time) drives a global clock that jumps from event to event:



```
Initialize: clock ← 0, state ← x0, schedule initial events in FEL
While FEL not empty and clock < horizon:
    (t, event) ← pop earliest event from FEL
    update statistics over [clock, t] using current state
    clock ← t
    execute event handler: update state, schedule/cancel future events
Report estimators
```

#### Random Variate Generation

- **Inverse transform**: $X=F^{-1}(U)$, $U\sim\text{Uniform}(0,1)$; for $\text{Exp}(\lambda)$, $X=-\ln(U)/\lambda$.
- **Acceptance–rejection**, **composition**, and **convolution** for distributions without a closed-form inverse.
- Use independent, reproducible **random-number streams** per source (arrival, service, failure) to enable variance reduction and repeatable experiments.

#### Output Analysis

- **Transient vs steady-state**: use **warm-up (initial transient) deletion** (for example, Welch's graphical method) for steady-state estimates.
- **Replication/deletion method**: $n$ independent replications give a confidence interval



  $$\bar{Y}\pm t_{n-1,1-\alpha/2}\frac{s}{\sqrt{n}}$$
- **Batch means**: split one long run into batches treated as approximately independent.
- **Variance reduction**: common random numbers (comparing alternatives), antithetic variates, control variates, importance sampling (rare events such as failures).
- **Verification and validation**: compare simulation output against analytical special cases (for example, M/M/1) and against plant data.

**Example (Python: unreliable machine with finite buffer, event-driven simulation)**

```python
import heapq, random, statistics as st

def simulate(seed, horizon=20000.0, warmup=2000.0,
             arr_rate=0.9, svc_rate=1.0, fail_rate=0.02, rep_rate=0.2, buf_cap=10):
    rnd = random.Random(seed)
    expo = lambda r: rnd.expovariate(r)
    t, q, busy, up = 0.0, 0, False, True
    fel = [(expo(arr_rate), 'arr'), (expo(fail_rate), 'fail')]
    heapq.heapify(fel)
    last, area_q, served, lost = 0.0, 0.0, 0, 0
    svc_token = 0                         # invalidates stale departure events
    while fel:
        te, ev = heapq.heappop(fel)[:2] if len(fel[0]) == 2 else (None, None) or heapq.heappop(fel)
        break
    # (simplified rebuild of the loop below for clarity)
    fel = [(expo(arr_rate), 0, 'arr'), (expo(fail_rate), 0, 'fail')]
    heapq.heapify(fel)
    while fel:
        te, tok, ev = heapq.heappop(fel)
        if te > horizon: break
        if te > warmup:
            area_q += q * (te - max(last, warmup))
        last, t = te, te
        if ev == 'arr':
            heapq.heappush(fel, (t + expo(arr_rate), 0, 'arr'))
            if q + (1 if busy else 0) >= buf_cap:
                if t > warmup: lost += 1
            else:
                q += 1
        elif ev == 'dep' and tok == svc_token:
            busy = False
            if t > warmup: served += 1
        elif ev == 'fail' and up:
            up = False
            if busy:
                svc_token += 1; busy = False; q += 1   # job returns to queue
            heapq.heappush(fel, (t + expo(rep_rate), 0, 'rep'))
        elif ev == 'rep':
            up = True
            heapq.heappush(fel, (t + expo(fail_rate), 0, 'fail'))
        # start service if possible
        if up and not busy and q > 0:
            q -= 1; busy = True
            heapq.heappush(fel, (t + expo(svc_rate), svc_token, 'dep'))
    span = horizon - warmup
    return served / span, lost / span, area_q / span

runs = [simulate(s) for s in range(20)]
for name, i in (("throughput", 0), ("loss rate", 1), ("mean queue", 2)):
    vals = [r[i] for r in runs]
    m, sd = st.mean(vals), st.stdev(vals)
    print(f"{name}: {m:.4f} ± {2.093 * sd / len(vals) ** 0.5:.4f} (95% CI, n=20)")
```

**Output**

Qualitative expectation (exact values depend on parameters and seeds; results are statistical estimates, not exact values): with availability $A=\mu_r/(\lambda_f+\mu_r)\approx0.909$ and effective service capacity near $0.909\cdot\mu$, the offered load ($0.9$) approaches the effective capacity, so a nonzero loss rate and a sizable mean queue are expected. Increasing `buf_cap` reduces losses but raises WIP, illustrating the buffer trade-off. This code is a conceptual sketch; the first loop is a leftover scaffold that exits immediately and the model omits details such as preemptive-resume service and non-exponential repair times.

---

### Performance Evaluation Workflow

```mermaid
flowchart TD
    A[Define system boundary, events, resources] --> B[Choose timing semantics: deterministic, interval, stochastic]
    B --> C{Structure supports closed-form or Markov analysis?}
    C -- Deterministic, no conflict --> D[Timed event graph: max-plus cycle time]
    C -- Exponential timing, moderate state space --> E[SPN/CTMC or queueing network: solve for stationary distribution]
    C -- General distributions, complex logic --> F[Discrete-event simulation]
    C -- Real-time guarantees needed --> G[Timed automata / time Petri nets: model checking]
    D --> H[Identify bottleneck / critical circuit]
    E --> H
    F --> I[Output analysis: warm-up, replications, confidence intervals]
    I --> H
    G --> J[Verify deadlines, bounded response]
    H --> K[Optimize: buffers, dispatching, maintenance, scheduling]
    J --> K
    K --> L[Validate against plant or digital-twin data]
```

---

### Illustration: Event Scheduling and Clock Updates

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="sans-serif" font-size="12">
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold">Next-Event Mechanism and Residual Clocks (svg_diagram)</text>

<line x1="40" y1="250" x2="610" y2="250" stroke="#444" stroke-width="2" />
<text x="610" y="270" text-anchor="end">time</text>

<line x1="80" y1="240" x2="80" y2="260" stroke="#444" stroke-width="2" />
<text x="80" y="280" text-anchor="middle">t0</text>
<line x1="250" y1="240" x2="250" y2="260" stroke="#444" stroke-width="2" />
<text x="250" y="280" text-anchor="middle">t1</text>
<line x1="430" y1="240" x2="430" y2="260" stroke="#444" stroke-width="2" />
<text x="430" y="280" text-anchor="middle">t2</text>

<text x="40" y="82" font-weight="bold" fill="#1f77b4">a</text>
<rect x="80" y="70" width="170" height="16" fill="#cfe3f5" stroke="#1f77b4" />
<text x="165" y="82" text-anchor="middle" fill="#1f77b4">lifetime(a) triggers at t1</text>
<rect x="250" y="70" width="180" height="16" fill="#e6f1fb" stroke="#1f77b4" stroke-dasharray="4,3" />
<text x="340" y="82" text-anchor="middle" fill="#1f77b4">new lifetime(a)</text>

<text x="40" y="132" font-weight="bold" fill="#ff7f0e">b</text>
<rect x="80" y="120" width="350" height="16" fill="#ffe0b3" stroke="#ff7f0e" />
<text x="255" y="132" text-anchor="middle" fill="#ff7f0e">lifetime(b) triggers at t2</text>
<line x1="250" y1="112" x2="250" y2="145" stroke="#d62728" stroke-dasharray="4,3" />
<text x="258" y="158" fill="#d62728">residual clock of b continues</text>

<text x="40" y="192" font-weight="bold" fill="#2ca02c">c</text>
<rect x="250" y="180" width="120" height="16" fill="#d9f0d9" stroke="#2ca02c" />
<text x="310" y="192" text-anchor="middle" fill="#2ca02c">c newly feasible at t1</text>
<text x="320" y="225" text-anchor="middle" fill="#555">At each event: min residual clock fires; old events keep residuals; new events draw fresh lifetimes.</text>
</svg>

---

### Verification of Real-Time Properties

| Property | Formulation | Tooling |
| --- | --- | --- |
| **Bounded response** | Request followed by grant within $d$ time units | Timed automata (UPPAAL), TCTL |
| **Deadline miss freedom** | No execution where a task exceeds its deadline | Schedulability analysis, timed model checking |
| **Worst-case end-to-end latency** | Maximum over all execution paths | Network calculus, timed automata |
| **Reliability / probabilistic safety** | $P(\text{failure within }T)\le\epsilon$ | Probabilistic model checking (PRISM, Storm), statistical model checking (UPPAAL SMC) |
| **Expected cost / reward** | Expected energy, makespan, or downtime | Markov reward models, priced timed automata |

**TCTL example:** $\text{AG}\big(\text{request}\rightarrow\text{AF}_{\le 50}\,\text{grant}\big)$, meaning that on all paths, always, a request is followed by a grant within 50 time units.

**Probabilistic Computation Tree Logic (PCTL/CSL) example:** $P_{\ge0.99}[\,\Diamond_{\le100}\,\text{done}\,]$, stating that the probability of completing within 100 time units is at least 0.99. **Statistical model checking** estimates such probabilities from sampled runs with bounds such as the Chernoff–Hoeffding inequality, avoiding state-space enumeration at the cost of probabilistic (not absolute) guarantees.

---

### Industry 4.0 Application Contexts

- **Production line design**: TEG/max-plus for deterministic cycle time; queueing or simulation models for buffer sizing, takt-time balancing, and bottleneck analysis.
- **Pallet/AGV circulation (closed networks)**: Gordon–Newell and MVA to choose the number of carriers that saturates throughput without excess WIP.
- **Predictive and preventive maintenance**: Availability models and MDPs to choose maintenance intervals, trading downtime against failure risk.
- **Scheduling and dispatching**: Priced timed automata, timed games, MDP/RL for dynamic job-shop and flexible-manufacturing decisions.
- **Industrial networks and edge/cloud**: Latency and jitter models for TSN, fieldbus cycles, and OPC UA pub/sub; queueing models of edge servers.
- **PLC timing verification**: Timer and scan-cycle behavior modeled as timed automata to verify bounded response of interlocks.
- **Digital twins**: Simulation-based twins (AnyLogic, FlexSim, Plant Simulation, Simio, SimPy) synchronized with MES/OPC UA event streams for what-if analysis, with input distributions fitted from logs.
- **Process mining with timing**: Performance-annotated models (waiting times, service times) discovered from event logs; fitted distributions feed simulation.
- **Supply chain and logistics**: Stochastic models of demand, lead time, and routing for inventory and throughput studies.

---

### Tools

| Tool | Capabilities |
| --- | --- |
| **UPPAAL (incl. SMC, Tiga, Cora)** | Timed automata verification, statistical model checking, timed games, priced automata |
| **PRISM / Storm** | Probabilistic model checking of CTMCs, DTMCs, MDPs |
| **TINA / Romeo** | Time Petri nets, state class graphs |
| **GreatSPN / TimeNET / SPNP** | Stochastic and generalized stochastic Petri nets, performance measures |
| **CPN Tools** | Timed colored Petri nets, simulation and state space |
| **SimPy** | Python process-based discrete-event simulation |
| **AnyLogic, Arena, Simio, FlexSim, Tecnomatix Plant Simulation** | Commercial DES-sim for manufacturing and logistics |
| **Simulink SimEvents / Stateflow** | Combined discrete-event and time-driven simulation |
| **Max-plus toolboxes (for example, MaxPlus in Scilab, ScicosLab)** | Max-plus matrix computations, cycle-time analysis |
| **Supremica / CIF / TCT** | Timed supervisory control synthesis |
| **PM4Py / ProM** | Process mining with performance analysis |

[Unverified] Tool availability, maintenance status, and feature sets change across versions; consult each project's current documentation.

---

### Common Pitfalls

- **Assuming exponential timing everywhere**: Real service and repair times are often far from exponential (high or low variability); Markov results then mislead. Fit distributions from data and use simulation or $c_a^2,c_s^2$-based approximations.
- **Ignoring variability in cycle-time estimates**: Deterministic max-plus cycle time understates delays when durations are random; average delays plus variability increase queueing.
- **Applying Little's law to a non-stationary or poorly bounded system**: The law requires stable steady state and consistent definitions of the boundary, arrival rate, and sojourn time.
- **Utilization near 100%**: Waiting time grows like $1/(1-\rho)$; small parameter errors produce large prediction errors.
- **No warm-up deletion or single-run reporting**: Initial-transient bias and run-to-run variance yield misleading averages; use replications with confidence intervals.
- **Correlated random-number usage**: Sharing one stream across sources breaks variance-reduction methods and reproducibility.
- **Product-form misuse**: Jackson/BCMP results do not hold with finite buffers, blocking, or general service in FCFS stations; use approximations or simulation.
- **Zeno behavior in timed models**: Zero or vanishing delays in cycles can produce infinitely many events in finite time; enforce minimum delays or regularize.
- **State-space explosion in SPN/CTMC**: Reachability graphs grow rapidly; use lumping, decomposition, fluid approximations, or simulation.
- **Undecidability traps in timed models**: Stopwatches, parameters, or clock differences can make verification undecidable; stay within the decidable class or use approximate analysis.
- **Model–plant gap**: Unmodeled scan-cycle effects, network jitter, operator behavior, and correlated failures cause deviation from predictions; calibrate and validate against measured data.
- **Overfitting inputs in digital twins**: Distributions fitted to short logs may not capture rare disruptions or regime changes.

---

### Design Checklist

1. Define the question (throughput, deadline, availability, cost) and the system boundary before choosing a formalism.
2. Build the logical event model first (automaton or Petri net), then attach timing: deterministic delays, intervals, or distributions.
3. Collect data and fit distributions for arrivals, service, failures, and repairs; test goodness of fit and check dependence.
4. Select the analysis method: max-plus for conflict-free deterministic lines, queueing/CTMC for exponential models, timed automata for hard real-time, simulation for general cases.
5. Compute analytical bounds (bottleneck demand, Little's law, asymptotic bounds) as sanity checks for simulation output.
6. For simulation, set warm-up, run length, replications, random-number streams, and confidence-interval targets in advance.
7. Run sensitivity analysis on key parameters (buffer sizes, failure rates, dispatch rules) to find robust configurations.
8. Verify real-time or probabilistic requirements with model checking or statistical model checking; state assumptions and confidence levels.
9. Optimize (buffers, schedules, maintenance) using analytical formulas, simulation-based optimization, or MDP/RL, and re-verify.
10. Validate against plant or digital-twin data, and refit and re-run the models when the plant changes.

---

**Conclusion**

Timed and stochastic DES theory extends the logical DES framework with time, enabling quantitative questions about when events occur and how well a system performs. Deterministic timed event graphs are linear in max-plus algebra and give cycle time and throughput from the maximum cycle mean; timed automata and time Petri nets support real-time verification; stochastic clock structures lead to GSMPs, CTMCs, SPNs, and queueing networks with exact solutions in restricted classes (birth–death, Jackson, Gordon–Newell); and discrete-event simulation with rigorous output analysis covers the general case. Decision-making layers (MDPs, reinforcement learning, timed games) add optimal scheduling and maintenance. In CPS and Industry 4.0, these methods size buffers, locate bottlenecks, verify deadlines, and power digital twins. Results are valid only relative to the timing assumptions and fitted distributions, so validation against plant data remains essential. Computational cost and accuracy vary with model structure, tool, and implementation.

**Next Steps**

- Model a three-station line as a timed event graph, compute its critical circuit with max-plus algebra, and compare against a simulation with random durations of the same mean.
- Build an SPN of a machine with failures and a finite buffer, solve the CTMC, and compare throughput and availability with the SimPy simulation.
- Solve a closed pallet network with MVA and find the population beyond which throughput saturates.
- Model a PLC interlock with timers as a timed automaton in UPPAAL and verify a bounded-response TCTL property.
- Use statistical model checking to estimate the probability of completing an order within a deadline under random failures.

**Related Topics**

- Discrete Event System Theory
- Supervisory Control Theory
- Petri Net Analysis and Control
- Max-Plus Algebra and Timed Event Graphs
- Timed Automata and Real-Time Verification
- Continuous-Time Markov Chains and Queueing Theory
- Queueing Networks and Mean Value Analysis
- Stochastic and Generalized Stochastic Petri Nets
- Discrete-Event Simulation and Output Analysis
- Markov Decision Processes and Reinforcement Learning for Scheduling
- Probabilistic and Statistical Model Checking
- Reliability, Availability, and Maintenance Modeling
- Digital Twins and Process Mining with Performance Data
- Network Calculus and Industrial Network Latency