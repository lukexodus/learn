## Factory and Process Simulation


### Scope and Motivation

**Discrete Event Simulation (DES)** models a system as a sequence of **events** occurring at discrete points in time. Between events, the system state is assumed not to change, so the simulation clock jumps from one event time to the next rather than advancing in fixed increments. This contrasts with continuous-time, fixed-step physics simulation, where state is integrated at every time step.

DES is the dominant technique for modeling **factories, warehouses, logistics networks, and robotic work cells**, where behavior is driven by discrete occurrences: a part arrives, a robot finishes a pick, a machine fails, a battery is depleted, an AMR (autonomous mobile robot) reaches a station.

| Question | How DES helps |
| --- | --- |
| What is the throughput of this line? | Simulate production over a long horizon and measure completed units per hour |
| Where is the bottleneck? | Measure utilization, queue lengths, and blocking/starving per resource |
| How many robots, buffers, or AMRs are needed? | Sweep capacity and compare cost against performance |
| What happens when a machine fails? | Inject stochastic failures and repairs, measure the impact on throughput and lead time |
| Does a new dispatching or scheduling rule help? | Compare policies under identical random scenarios |
| How does a layout change affect flow? | Re-run with modified routing and travel times |
| Is the design robust to demand variability? | Run stochastic demand scenarios with replications |

**Where DES fits among simulation paradigms:**

| Paradigm | Time handling | State | Typical robotics/automation use |
| --- | --- | --- | --- |
| Physics simulation (rigid body, contact) | Fixed small time step | Continuous | Manipulator dynamics, grasping, locomotion |
| Discrete Event Simulation | Event-driven clock jumps | Discrete changes at events | Production lines, work cells, fleet logistics, queues |
| System dynamics | Fixed step integration of stocks and flows | Continuous aggregate | High-level supply and inventory dynamics |
| Agent-based simulation | Step or event driven | Per-agent state and rules | Fleet behavior, human-robot interaction, emergent flow |
| Hybrid / multi-method | Combination | Mixed | Digital twins combining physics detail with DES-level flow |

Real projects often combine paradigms: DES models the factory flow, while physics-based simulation supplies cycle-time distributions (for example, a robot's pick-and-place duration) for individual stations.

### Core Concepts

#### System State, Entities, Resources, and Events

| Concept | Definition | Factory example |
| --- | --- | --- |
| **Entity** | A dynamic object that flows through the system | Work piece, pallet, order, AMR task |
| **Resource** | A limited-capacity element entities compete for | Machine, robot, operator, buffer slot, conveyor segment |
| **Attribute** | A property of an entity | Part type, priority, due date, routing |
| **State variable** | Quantity describing the system at a time | Queue lengths, machine status (idle/busy/down), inventory |
| **Event** | An instantaneous occurrence that may change state | Arrival, start of processing, end of processing, failure, repair |
| **Activity** | A time-consuming operation with known duration once started | Machining, transport, assembly |
| **Process** | A sequence of activities and events an entity experiences | Arrive → queue → machine → inspect → ship |
| **Queue** | Waiting area governed by a discipline | FIFO, LIFO, priority, shortest-processing-time |

#### The Event-Scheduling Mechanism

A DES engine maintains:

1. A **simulation clock** $t$.
2. A **future event list (FEL)**, a priority queue of scheduled events ordered by event time.
3. The **system state**.
4. **Event handlers**, procedures that update state and schedule further events.
5. **Statistics collectors**.

The core loop:

```mermaid
flowchart TD
    A[Initialize clock, state, FEL, schedule first events] --> B{FEL empty or stop condition met?}
    B -- Yes --> Z[Finalize statistics and stop]
    B -- No --> C[Remove imminent event with smallest time from FEL]
    C --> D[Advance clock to event time]
    D --> E[Execute event handler: update state]
    E --> F[Schedule new future events]
    F --> G[Update statistics]
    G --> B
```

The FEL is typically implemented as a **binary heap**, giving $O(\log n)$ insertion and removal for $n$ pending events. Calendar queues and similar structures can give near-$O(1)$ amortized performance for large event sets, which matters at very large scale [Inference: benefit depends on event-time distribution].

**Tie-breaking.** When several events share the same timestamp, the engine must apply a deterministic rule (for example, a priority field followed by insertion order). Without one, results can change between runs or implementations, which undermines reproducibility.

#### World Views (Simulation Strategies)

| Strategy | Idea | Notes |
| --- | --- | --- |
| **Event scheduling** | Model written as event handlers that schedule other events | Explicit, efficient, can become hard to read for complex flows |
| **Process interaction** | Model written as a process per entity ("arrive, wait for resource, hold, release") | Most natural for factories; implemented via coroutines or threads |
| **Activity scanning** | At each step, scan activities for start conditions | Simple but inefficient |
| **Three-phase approach** | Advance time (A phase), execute bound events (B phase), then scan conditional events (C phase) | Used in several classical engines |

Process-interaction libraries (SimPy in Python, for example) are common because the code reads like the physical process.

#### Time Advance: Next-Event vs. Fixed-Increment

Next-event time advance skips idle periods, so computational cost scales with the **number of events**, not simulated duration. Fixed-increment advance costs scale with duration divided by step size, which is wasteful when events are sparse and imprecise when events fall between ticks. For a factory with events every few seconds simulated over a month, next-event advance is typically far cheaper.

### Probability and Statistics Foundations

#### Input Modeling

DES results are only as credible as the **input distributions**. Typical stochastic inputs:

| Input | Common distributions | Notes |
| --- | --- | --- |
| Inter-arrival times | Exponential (Poisson arrivals), Erlang, empirical | Exponential assumes memoryless arrivals; verify against data |
| Processing / cycle times | Normal (truncated), lognormal, triangular, gamma, Erlang, empirical | Positive support is required; truncate or choose positive-support distributions |
| Time to failure | Exponential, Weibull | Weibull captures wear-out ($\beta > 1$) |
| Time to repair | Lognormal, gamma, empirical | Often right-skewed |
| Routing / yield | Bernoulli, categorical | Probabilities from historical data |
| Batch sizes | Discrete empirical | From order data |

**Input analysis workflow:**

1. Collect data (timestamps from a MES, PLC logs, or time studies), with attention to censoring and measurement resolution.
2. Check independence and stationarity (plot against time, autocorrelation).
3. Fit candidate distributions (maximum likelihood), and assess with goodness-of-fit tests (Kolmogorov–Smirnov, Anderson–Darling, chi-squared) and visual tools (Q–Q plots).
4. If no parametric family fits, use an **empirical distribution** or bootstrap from observed data.
5. If data are unavailable, use expert estimates such as triangular distributions $(a, m, b)$ and document the assumption, then test sensitivity.

**Example**: Fitting a distribution to observed cycle times

```python
import numpy as np
from scipy import stats

rng = np.random.default_rng(42)
observed = rng.lognormal(mean=np.log(30.0), sigma=0.25, size=500)   # stand-in for measured data

shape, loc, scale = stats.lognorm.fit(observed, floc=0)             # fix location at 0
ks = stats.kstest(observed, "lognorm", args=(shape, loc, scale))

print(f"sigma={shape:.3f}, median={scale:.2f}")
print(f"KS statistic={ks.statistic:.3f}, p-value={ks.pvalue:.3f}")
```

**Output** (approximate; depends on the random draw)

```text
sigma=0.25, median=30.0
KS statistic=0.03, p-value=0.9
```

A KS test with parameters estimated from the same data is optimistic, since the p-value assumes known parameters. Treat it as a screening tool and combine it with visual checks.

#### Random Number Generation

Pseudo-random streams drive stochastic behavior. Good practice:

- Use a high-quality generator (for example PCG64 or Mersenne Twister) and independent streams per source of randomness (arrivals, processing times, failures), derived from a master seed.
- Use **common random numbers (CRN)** when comparing alternative designs: feeding both alternatives the same random streams reduces variance of the *difference*, so smaller effects are detectable.
- Generate variates from uniforms $U \sim \text{Uniform}(0,1)$ by the **inverse transform** method:

$$X = F^{-1}(U)$$

For the exponential distribution with rate $\lambda$, $F(x) = 1 - e^{-\lambda x}$, so

$$X = -\frac{1}{\lambda}\ln(1 - U)$$

```python
import numpy as np

rng = np.random.default_rng(123)
lam = 0.5                                   # rate: mean = 2.0 time units
u = rng.uniform(size=100_000)
x = -np.log1p(-u) / lam                     # inverse transform (log1p(-u) = ln(1-u))
print(round(x.mean(), 2))
```

**Output** (approximate)

```text
2.0
```

#### Output Analysis

DES output is a **stochastic process**, and a single run is one sample path. Conclusions require statistical treatment.

**Terminating vs. non-terminating simulations:**

| Type | Definition | Example | Approach |
| --- | --- | --- | --- |
| **Terminating** | Natural end event, defined start state | One shift, one order batch, a day with empty start | Independent replications from the same initial conditions |
| **Non-terminating (steady-state)** | No natural end; interest in long-run behavior | Continuous production line | Warm-up deletion, long runs, batch means, or replication-deletion |

**Warm-up (initialization bias).** Starting empty and idle biases early statistics. The initial transient is discarded (**warm-up period**), often identified graphically with Welch's method, which plots moving averages of the output across replications and picks the point where they stabilize.

**Independent replications.** Run $n$ replications with independent random streams. For a performance measure with replication means $Y_1, \dots, Y_n$:

$$\bar{Y} = \frac{1}{n}\sum_{i=1}^{n} Y_i, \qquad S^2 = \frac{1}{n-1}\sum_{i=1}^{n}(Y_i - \bar{Y})^2$$

The $(1-\alpha)$ confidence interval for the true mean is

$$\bar{Y} \pm t_{n-1,\,1-\alpha/2}\,\frac{S}{\sqrt{n}}$$

The half-width $h = t_{n-1,\,1-\alpha/2}\,S/\sqrt{n}$ shrinks as $1/\sqrt{n}$. To reach a target half-width $h^*$ from a pilot estimate $S_0$, a rough sample size is

$$n \ge \left(\frac{t\,S_0}{h^*}\right)^2$$

with $t$ approximately $1.96$ for large $n$ at 95% confidence (iterate with the $t$ distribution for small $n$).

**Batch means** (for one long steady-state run): split post-warm-up output into $b$ batches, treat batch means as approximately independent, and apply the same confidence interval formula. Batch size must be large enough that batch means are nearly uncorrelated.

**Comparing alternatives.** Use **paired** comparisons with CRN: compute the per-replication difference $D_i = Y_i^{A} - Y_i^{B}$ and a confidence interval on $\bar{D}$. If the interval excludes zero, the difference is statistically distinguishable at the chosen level. For many alternatives, apply multiple-comparison corrections (Bonferroni) or ranking-and-selection procedures.

### Queueing Theory Foundations

Analytical queueing models provide **sanity checks** for DES and quick approximations.

**Kendall notation** $A/S/c/K/N/D$: arrival process / service process / number of servers / capacity / population / discipline. Examples: M/M/1 (Markovian arrivals and service, one server), M/G/1, G/G/c.

**Utilization** of a $c$-server station with arrival rate $\lambda$ and service rate $\mu$ per server:

$$\rho = \frac{\lambda}{c\,\mu}$$

Stability requires $\rho < 1$. As $\rho \to 1$, queues grow without bound, and waiting times blow up non-linearly.

**M/M/1 results** (steady state):

$$L = \frac{\rho}{1-\rho}, \qquad W = \frac{1}{\mu - \lambda}, \qquad L_q = \frac{\rho^2}{1-\rho}, \qquad W_q = \frac{\rho}{\mu - \lambda}$$

**Little's Law** holds for a wide class of stable systems regardless of distributions:

$$L = \lambda\,W$$

where $L$ is the average number in the system, $\lambda$ the average arrival (throughput) rate, and $W$ the average time in the system. In factory terms, **WIP = throughput × cycle time**. It is a valuable validation check: if a DES violates Little's Law beyond statistical noise, the model or measurement has a bug.

**Variability and the Kingman (VUT) approximation** for a G/G/1 queue:

$$W_q \approx \left(\frac{c_a^2 + c_s^2}{2}\right)\left(\frac{\rho}{1-\rho}\right)\,\mu^{-1}$$

where $c_a$ and $c_s$ are the coefficients of variation of inter-arrival and service times. The three factors (Variability, Utilization, Time) show why high utilization and high variability together cause long queues, a core insight for line design: reducing variability is often as effective as adding capacity.

**Example**: Validating a simulation against M/M/1 theory

```python
import random

def simulate_mm1(lam, mu, n_customers, seed):
    rng = random.Random(seed)
    t_arrive = 0.0
    server_free_at = 0.0
    total_wait = 0.0
    for _ in range(n_customers):
        t_arrive += rng.expovariate(lam)                 # next arrival
        start = max(t_arrive, server_free_at)            # wait if server busy
        total_wait += start - t_arrive                   # queue wait
        server_free_at = start + rng.expovariate(mu)     # service completes
    return total_wait / n_customers

lam, mu = 0.8, 1.0                                       # rho = 0.8
sim = simulate_mm1(lam, mu, n_customers=500_000, seed=7)
theory = (lam / mu) / (mu - lam)                         # Wq = rho / (mu - lam)
print(f"simulated Wq={sim:.2f}, theoretical Wq={theory:.2f}")
```

**Output** (approximate)

```text
simulated Wq=4.0, theoretical Wq=4.00
```

This uses the Lindley recursion rather than an explicit event list, and it matches theory within sampling error for a long run. Warm-up bias is small here because of the large sample, though a rigorous study would still address it.

### Building a DES Model

#### Modeling Workflow

```mermaid
flowchart LR
    A[Define objectives and KPIs] --> B[Conceptual model: scope, assumptions, level of detail]
    B --> C[Collect and analyze input data]
    C --> D[Build computer model]
    D --> E[Verification: is it built right?]
    E --> F[Validation: is it the right model?]
    F --> G[Design experiments]
    G --> H[Run, analyze outputs]
    H --> I[Decisions and documentation]
    F -- Fails --> B
    H -- Need more detail --> B
```

**Verification** checks that the implementation matches the conceptual model (debugging, tracing, unit tests, deterministic special cases, Little's Law, comparison with queueing formulas). **Validation** checks that the model represents reality adequately for the purpose (comparison with historical throughput or cycle-time data, face validation with domain experts, extreme-condition tests).

#### Level of Detail

Model only what influences the decision. Typical choices:

| Aspect | Coarse | Detailed | Guidance |
| --- | --- | --- | --- |
| Robot cycle | Sampled duration distribution | Full motion planning and physics | Use physics-derived duration distributions unless collisions/dynamics change flow |
| Transport | Fixed travel time | Path planning, traffic, congestion | Detail matters when congestion is the question |
| Failures | MTBF/MTTR distributions | Component-level degradation | Start coarse unless maintenance policy is the focus |
| Operators | Resource with a shift calendar | Skill, fatigue, walking paths | Add only if labor drives the outcome |

#### Core KPIs

| KPI | Definition |
| --- | --- |
| Throughput (TH) | Completed units per unit time |
| Cycle time (CT) | Time an entity spends from entry to exit |
| Work-in-process (WIP) | Number of entities in the system |
| Utilization | Fraction of time a resource is busy, $U = T_{busy}/T_{total}$ |
| Blocking / starving | Time a machine is idle because downstream is full / upstream is empty |
| Queue length and wait time | Average and percentile |
| On-time delivery | Fraction of orders meeting due dates |
| Overall Equipment Effectiveness (OEE) | $\text{Availability} \times \text{Performance} \times \text{Quality}$ |

Report **percentiles** (for example the 95th percentile of cycle time) in addition to means, because customer-facing performance is often governed by tails.

### Implementation with SimPy

SimPy is a process-based DES framework for Python that uses generator functions as processes. Core primitives:

| Primitive | Purpose |
| --- | --- |
| `simpy.Environment` | Clock and event queue |
| `env.process(gen)` | Register a process |
| `env.timeout(delay)` | Wait for simulated time |
| `simpy.Resource(env, capacity)` | Server(s) with FIFO queue |
| `simpy.PriorityResource` | Priority queue for requests |
| `simpy.PreemptiveResource` | Requests can preempt lower-priority users |
| `simpy.Container` | Continuous quantity (tank, bulk material) |
| `simpy.Store` / `FilterStore` / `PriorityStore` | Discrete items (parts, pallets, buffers) |
| `env.run(until=T)` | Advance the clock |

API details vary between SimPy versions, so confirm against the installed release.

#### Example 1: Single Machine with Queue

```python
import simpy
import random
import statistics

def part_source(env, machine, arrival_mean, proc_mean, waits, rng):
    i = 0
    while True:
        yield env.timeout(rng.expovariate(1.0 / arrival_mean))
        i += 1
        env.process(part(env, i, machine, proc_mean, waits, rng))

def part(env, pid, machine, proc_mean, waits, rng):
    arrive = env.now
    with machine.request() as req:
        yield req                                        # wait for the machine
        waits.append(env.now - arrive)                   # record queue wait
        yield env.timeout(rng.expovariate(1.0 / proc_mean))   # processing

def run(seed, sim_time=10_000.0, arrival_mean=10.0, proc_mean=8.0):
    rng = random.Random(seed)
    env = simpy.Environment()
    machine = simpy.Resource(env, capacity=1)
    waits = []
    env.process(part_source(env, machine, arrival_mean, proc_mean, waits, rng))
    env.run(until=sim_time)
    return statistics.mean(waits)

results = [run(seed) for seed in range(30)]              # 30 independent replications
mean = statistics.mean(results)
sd = statistics.stdev(results)
half = 2.045 * sd / len(results) ** 0.5                  # t_{29, 0.975} ≈ 2.045
print(f"mean wait = {mean:.2f} ± {half:.2f}  (theory Wq = 32.00)")
```

**Output** (approximate)

```text
mean wait = 31.5 ± 2.0  (theory Wq = 32.00)
```

Here $\lambda = 0.1$, $\mu = 0.125$, $\rho = 0.8$, and M/M/1 theory gives $W_q = \rho/(\mu-\lambda) = 32$. The simulation starts empty and runs for a finite horizon, so a slight negative bias from the initial transient is expected, and a warm-up period would refine the comparison.

#### Example 2: Serial Production Line with Finite Buffers, Failures, and Repairs

A three-station line with finite buffers between stations, where blocking and starving arise naturally. Failures use a simple model in which a machine may fail while processing and then be repaired before completing the part.

```python
import simpy
import random
import statistics
from dataclasses import dataclass, field

@dataclass
class Station:
    name: str
    proc_mean: float
    mtbf: float                 # mean time between failures (operating time)
    mttr: float                 # mean time to repair
    busy_time: float = 0.0
    down_time: float = 0.0

class Line:
    def __init__(self, env, stations, buffer_cap, rng):
        self.env = env
        self.rng = rng
        self.stations = stations
        # buffers[i] sits between station i and i+1; buffers[0] is the input
        self.buffers = [simpy.Store(env, capacity=buffer_cap) for _ in stations]
        self.done = []          # cycle times of completed parts
        for i, st in enumerate(stations):
            env.process(self.machine(i, st))

    def machine(self, i, st):
        env, rng = self.env, self.rng
        in_buf = self.buffers[i]
        out_buf = self.buffers[i + 1] if i + 1 < len(self.buffers) else None
        while True:
            part_birth = yield in_buf.get()                    # starves if empty
            remaining = rng.expovariate(1.0 / st.proc_mean)
            while remaining > 0:
                ttf = rng.expovariate(1.0 / st.mtbf)           # operating time to next failure
                work = min(remaining, ttf)
                yield env.timeout(work)
                st.busy_time += work
                remaining -= work
                if remaining > 0:                              # failure interrupts the job
                    repair = rng.expovariate(1.0 / st.mttr)
                    yield env.timeout(repair)
                    st.down_time += repair
            if out_buf is not None:
                yield out_buf.put(part_birth)                  # blocks if downstream is full
            else:
                self.done.append(env.now - part_birth)

def source(env, line, rng, arrival_mean):
    while True:
        yield env.timeout(rng.expovariate(1.0 / arrival_mean))
        yield line.buffers[0].put(env.now)                     # entity carries its birth time

def run(seed, horizon=50_000.0, warmup=5_000.0):
    rng = random.Random(seed)
    env = simpy.Environment()
    stations = [Station("S1", 9.0, 400.0, 20.0),
                Station("S2", 10.0, 300.0, 25.0),
                Station("S3", 9.5, 500.0, 15.0)]
    line = Line(env, stations, buffer_cap=5, rng=rng)
    env.process(source(env, line, rng, arrival_mean=12.0))
    env.run(until=warmup)
    n0 = len(line.done)                                        # discard warm-up completions
    env.run(until=horizon)
    completed = line.done[n0:]
    th = len(completed) / (horizon - warmup)
    ct = statistics.mean(completed) if completed else float("nan")
    return th, ct

reps = [run(s) for s in range(20)]
th = statistics.mean(r[0] for r in reps)
ct = statistics.mean(r[1] for r in reps)
print(f"throughput = {th*60:.2f} parts/hour-equivalent units, mean cycle time = {ct:.1f}")
```

**Notes on this model:**

- `Store(capacity=...)` creates finite buffers, so `put` blocks when full (**blocking**) and `get` blocks when empty (**starving**).
- Failures are modeled with operating-time-based failure clocks, so a machine can only fail while working. Other conventions exist (calendar-time failures, failures while idle) and give different availability, so the convention should match the plant's data collection.
- The warm-up deletion here uses a simple drop of completions before `warmup`. Parts in progress at the cut-off keep their original birth time, which introduces minor bias that a careful study would handle.
- The unit in the output line is whatever the time unit of the model implies. Scale it explicitly to the plant's units when reporting.
- Because the source is unbounded relative to the line, the first buffer can fill, and the source will then block. If the physical system would instead lose or reject arrivals, model that explicitly.

#### Example 3: Batch Experiment with Common Random Numbers

```python
import statistics

def run_design(buffer_cap, seed):
    # Same seed for each design = same random stream seeds (CRN); the streams
    # diverge as the designs' event sequences diverge, so CRN is only partially
    # effective unless distinct streams are dedicated to each random source.
    return simulate_line(buffer_cap=buffer_cap, seed=seed)   # user-defined, returns throughput

seeds = range(30)
a = [run_design(2, s) for s in seeds]
b = [run_design(8, s) for s in seeds]

diffs = [y - x for x, y in zip(a, b)]
mean_d = statistics.mean(diffs)
half = 2.045 * statistics.stdev(diffs) / len(diffs) ** 0.5
print(f"throughput gain from larger buffers: {mean_d:.4f} ± {half:.4f}")
```

To make CRN effective, assign **dedicated random streams to each stochastic source** (arrivals, each machine's processing times, each machine's failures). Then the same entity sees the same sampled processing time under both designs, even when event ordering differs.

```python
import numpy as np

def make_streams(master_seed, names):
    children = np.random.SeedSequence(master_seed).spawn(len(names))
    return {n: np.random.default_rng(c) for n, c in zip(names, children)}

streams = make_streams(2026, ["arrivals", "S1_proc", "S2_proc", "S3_proc",
                              "S1_fail", "S2_fail", "S3_fail"])
```

### Common Factory Modeling Elements

#### Machine States and Availability

A typical machine state machine:

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Setup: part of new type arrives
    Idle --> Processing: part available, no setup needed
    Setup --> Processing: setup complete
    Processing --> Blocked: output buffer full
    Blocked --> Idle: part released downstream
    Processing --> Idle: part complete, input empty
    Processing --> Down: failure
    Idle --> Down: failure (if idle failures modeled)
    Down --> Idle: repair complete
    Idle --> Off: shift end / planned stop
    Off --> Idle: shift start
```

Inherent availability from reliability parameters:

$$A = \frac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$$

Effective capacity of a machine is its nominal rate times availability (and times any speed or quality factors). This simple relation gives a quick **upper bound** on line throughput: the line cannot exceed its slowest station's effective rate.

#### Buffers

Buffers decouple stations and absorb variability. Effects of buffer size:

- Zero buffers: tight coupling; any stoppage propagates immediately (blocking/starving).
- Small buffers: large gains in throughput for small increases in capacity, then diminishing returns.
- Large buffers: raise WIP and cycle time (Little's Law) while giving little additional throughput.

The **buffer allocation problem** (where to place a limited number of buffer slots) is usually solved by simulation-based search.

#### Bottleneck Identification

Heuristics, in increasing sophistication:

1. Highest utilization (misleading when failures and blocking mask the true constraint).
2. Longest queue upstream, starving downstream.
3. **Active period method**: the station with the longest uninterrupted active period (not waiting for parts or blocked) at a given time is the momentary bottleneck. Shifting bottlenecks are common.
4. Sensitivity analysis: improve each station by a small amount in simulation and measure the throughput change.

#### Transport: Conveyors, AGVs, and AMRs

Material handling often dominates cycle time in robotic factories. Modeling options:

| Approach | Description | Use |
| --- | --- | --- |
| Fixed delay | Transport time as a distribution | Early studies, uncongested paths |
| Network model | Graph of nodes/edges with edge lengths and speeds | Routing and travel-time estimates |
| Capacity-constrained edges | Edges, intersections, and docking points as resources | Congestion and deadlock studies |
| Traffic control logic | Reservation, zone locking, priority rules | Fleet management policy evaluation |
| Detailed kinematics | Vehicle dynamics and local planning | When path-following details affect flow |

**AMR fleet example**: modeling a task-dispatch policy.

```python
import simpy
import random
import math

class Fleet:
    def __init__(self, env, n_robots, graph_dist, rng):
        self.env = env
        self.dist = graph_dist                   # function: (node_a, node_b) -> distance
        self.rng = rng
        self.idle = simpy.Store(env)             # pool of idle robots (robot id, location)
        for r in range(n_robots):
            self.idle.put((r, "depot"))
        self.speed = 1.2                         # m/s
        self.trip_times = []

    def execute(self, task):
        robot_id, loc = yield self.idle.get()                    # wait for a free robot
        t0 = self.env.now
        yield self.env.timeout(self.dist(loc, task["pick"]) / self.speed)
        yield self.env.timeout(self.rng.uniform(5, 10))          # load time
        yield self.env.timeout(self.dist(task["pick"], task["drop"]) / self.speed)
        yield self.env.timeout(self.rng.uniform(5, 10))          # unload time
        self.trip_times.append(self.env.now - task["created"])
        self.idle.put((robot_id, task["drop"]))                  # robot becomes idle at the drop

def task_generator(env, fleet, rng, nodes, mean_gap):
    while True:
        yield env.timeout(rng.expovariate(1.0 / mean_gap))
        pick, drop = rng.sample(nodes, 2)
        env.process(fleet.execute({"pick": pick, "drop": drop, "created": env.now}))
```

In this sketch, tasks are served in the order robots become available (effectively FIFO with the nearest-agnostic robot assignment). Alternative dispatch rules (nearest idle robot, battery-aware, priority-based) change the model's `idle` selection logic, and comparing them under CRN is a classic DES study. Congestion, battery charging, and path conflicts are omitted here and would be added as resources and events if they matter to the question.

### Scheduling and Dispatching Rules

Local dispatching rules decide which waiting job a machine processes next:

| Rule | Selects | Typical effect |
| --- | --- | --- |
| FIFO / FCFS | Earliest arrival | Fair, simple baseline |
| SPT (Shortest Processing Time) | Smallest processing time | Minimizes mean flow time in single-machine settings; can starve long jobs |
| EDD (Earliest Due Date) | Earliest due date | Reduces maximum lateness |
| Critical Ratio | Smallest (time remaining to due)/(work remaining) | Balances urgency and remaining work |
| Slack-based (least slack) | Smallest slack | Prioritizes urgent jobs |
| Setup-aware (same family first) | Jobs sharing the current setup | Reduces setup time at the cost of fairness |
| Priority with aging | Priority plus waiting-time boost | Prevents starvation |

**Example**: Priority dispatching using `PriorityResource`

```python
import simpy

def job(env, name, machine, priority, proc_time, log):
    arrive = env.now
    with machine.request(priority=priority) as req:      # lower number = higher priority
        yield req
        log.append((name, round(env.now - arrive, 1)))
        yield env.timeout(proc_time)

env = simpy.Environment()
machine = simpy.PriorityResource(env, capacity=1)
log = []
env.process(job(env, "A", machine, priority=2, proc_time=5, log=log))
env.process(job(env, "B", machine, priority=1, proc_time=5, log=log))   # arrives same time, higher priority
env.process(job(env, "C", machine, priority=0, proc_time=5, log=log))
env.run()
print(log)
```

**Output**

```text
[('A', 0.0), ('C', 5.0), ('B', 10.0)]
```

Job A grabs the machine first because it requested first when the machine was free. Then C (priority 0) is served before B (priority 1). The example shows that priorities only reorder jobs **waiting in the queue** and do not preempt a running job unless a `PreemptiveResource` is used.

### Scaling Up: Performance and Architecture

#### Computational Cost

- Cost scales roughly with the number of events times $\log$ of FEL size.
- Many replications are **embarrassingly parallel**: each replication is independent, so they can run across processes, containers, or cluster nodes.
- Avoid heavyweight per-event logging in production runs. Aggregate statistics online (running sums, Welford's algorithm for variance) instead of storing every observation when unnecessary.

**Welford's online algorithm** for mean and variance (numerically stable):

```python
class RunningStats:
    def __init__(self):
        self.n = 0
        self.mean = 0.0
        self.m2 = 0.0

    def add(self, x: float):
        self.n += 1
        delta = x - self.mean
        self.mean += delta / self.n
        self.m2 += delta * (x - self.mean)

    @property
    def variance(self):
        return self.m2 / (self.n - 1) if self.n > 1 else float("nan")
```

#### Parallel Replications

```python
from concurrent.futures import ProcessPoolExecutor
import numpy as np

def replicate(args):
    master_seed, idx = args
    ss = np.random.SeedSequence(master_seed).spawn(idx + 1)[idx]   # deterministic per-replication stream
    return run_model(np.random.default_rng(ss))                    # user-defined, returns KPI dict

if __name__ == "__main__":
    jobs = [(2026, i) for i in range(200)]
    with ProcessPoolExecutor() as pool:
        out = list(pool.map(replicate, jobs))
    # Sort by index implicitly via map ordering, then aggregate in a fixed order
```

Because the stream for replication $i$ depends only on the master seed and $i$, results are independent of worker count and scheduling, which keeps experiments reproducible.

#### Parallel Discrete Event Simulation (PDES)

A single huge model can itself be partitioned across processors. Two classical synchronization families:

| Approach | Idea | Trade-off |
| --- | --- | --- |
| **Conservative** | A logical process (LP) processes an event only when it is provably safe (no earlier event can arrive), using lookahead | No rollbacks; performance depends on lookahead, deadlock handling via null messages |
| **Optimistic (Time Warp)** | LPs process events speculatively and roll back on causality violations | Exploits parallelism aggressively; needs state saving and anti-messages |

PDES helps for very large models (city-scale logistics, large networks). For typical factory studies, running many independent replications in parallel is simpler and usually sufficient.

### Connecting DES to Other Simulation and to Real Systems

#### Hybrid Modeling with Physics Simulation

A frequent pattern: use a physics or motion-planning simulator to characterize each robot task, then feed the resulting duration distribution to the DES.

```python
import numpy as np

# Durations (seconds) from many physics-simulated pick-and-place trials,
# varying object pose, gripper tolerance, and grasp success/retry behavior
physics_durations = np.load("pickplace_durations.npy")

def sample_cycle_time(rng):
    # Bootstrap from empirical physics results
    return rng.choice(physics_durations)
```

Pitfalls: ensure that the physics trial distribution matches the conditions the DES will see (part mix, pose variability), and that correlations (for example, longer cycles after a regrasp) are not lost when sampling independently.

#### Co-simulation

DES can exchange data with continuous or physics models through co-simulation standards such as FMI (Functional Mock-up Interface) with a master algorithm, or via middleware (ROS 2 topics, message queues). Key design decisions are the synchronization step, the clock authority, and how continuous events (a threshold crossing) are mapped to discrete events.

#### Digital Twin Operation

A DES-based digital twin of a factory is updated from MES, ERP, and PLC data:

- **State initialization:** load the current WIP positions, machine states, and queue contents from live data into the simulation, so a forward run starts from "now" rather than empty.
- **Parameter updating:** re-estimate cycle-time and failure distributions from recent data.
- **Short-horizon prediction:** run many stochastic replications forward from the current state to predict completion times, with confidence intervals.
- **What-if and rescheduling:** evaluate candidate schedules or dispatch policies from the live state, then recommend the best.

Initial-state fidelity matters: remaining processing times of in-progress jobs and partial repair times must be handled explicitly (for example, by sampling residual times from the appropriate **equilibrium (residual-life) distribution** rather than a fresh full duration).

#### Standards and Tools

| Tool / standard | Notes |
| --- | --- |
| SimPy (Python) | Open-source process-based DES; scriptable and easy to parallelize |
| Salabim, ciw (Python) | Alternative Python DES / queueing libraries |
| JaamSim, AnyLogic, Simio, FlexSim, Siemens Plant Simulation, Arena | Commercial and free GUI-based DES/multi-method tools; capabilities, licensing, and integration options vary, so confirm against current documentation |
| DEVS formalism | Formal model specification for discrete event systems, supporting hierarchical composition and simulator-independent models |
| FMI / SSP | Standards for model exchange and co-simulation |
| OPC UA, MQTT | Common industrial interfaces for feeding live data to a DES-based twin |

### Verification and Validation Techniques

| Technique | Purpose |
| --- | --- |
| Event tracing / animation | Inspect event sequences by hand on small scenarios |
| Deterministic special cases | Set all times constant and compare to hand calculation |
| Analytical cross-checks | M/M/1, M/M/c, Little's Law, bottleneck bounds |
| Conservation checks | Entities created = completed + in system; no entity lost or duplicated |
| Extreme-condition tests | Zero arrivals, enormous buffers, infinite speed, certain failure |
| Sensitivity analysis | Vary inputs, check responses move in the expected direction |
| Historical comparison | Compare simulated KPIs with logged production data using statistical tests or interval overlap |
| Face validation | Walk domain experts through animations and results |
| Turing-style test | Experts attempt to distinguish simulated from real output reports |

**Example**: Conservation and Little's Law assertions

```python
def check_invariants(created, completed, in_system, th, ct, wip, tol=0.05):
    assert created == completed + in_system, "entity conservation violated"
    littles_wip = th * ct
    assert abs(littles_wip - wip) <= tol * max(1.0, wip), \
        f"Little's Law mismatch: TH*CT={littles_wip:.2f} vs WIP={wip:.2f}"
```

Tolerances for Little's Law checks depend on run length and warm-up handling, since finite-horizon boundary effects introduce small discrepancies.

### Experiment Design and Optimization

#### Factorial Experiments

Vary factors (buffer size, number of robots, dispatch rule) across levels, run replications at each design point, and analyze main effects and interactions.

| Design | When to use |
| --- | --- |
| Full factorial | Few factors and levels |
| Fractional factorial | Many factors, screening for important ones |
| Latin hypercube / space-filling | Continuous parameters, metamodel fitting |
| One-factor-at-a-time | Quick exploration; misses interactions |

#### Simulation Optimization

Search for the best configuration subject to constraints, for example minimize cost subject to throughput $\geq$ target. Approaches:

- **Metamodels** (regression, Gaussian process surrogates) fitted to simulation runs, then optimized.
- **Ranking and selection** for a small discrete set of alternatives.
- **Metaheuristics** (genetic algorithms, simulated annealing, local search) and **Bayesian optimization** for larger spaces.
- **Stochastic approximation / gradient estimation** where applicable.

Noise is the central difficulty: every objective evaluation is a random variable, so comparisons need enough replications, and the final candidate should be re-evaluated with fresh independent replications to avoid selection bias (the "winner's curse").

### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" role="img" aria-label="Discrete event simulation engine and experiment pipeline">
<title>Discrete Event Simulation Engine and Experiment Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="800" height="420" fill="#fafafa" stroke="#cccccc" />
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Discrete Event Simulation Engine and Experiment Pipeline (svg_diagram)</text>
<rect x="30" y="50" width="220" height="130" rx="6" fill="#dbe9ff" stroke="#3366aa" />
<text x="140" y="72" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Inputs</text>
<text x="140" y="95" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Layout, routings, resources</text>
<text x="140" y="113" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Fitted input distributions</text>
<text x="140" y="131" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Demand, shifts, failure data</text>
<text x="140" y="149" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Seeds and experiment design</text>
<rect x="290" y="50" width="250" height="210" rx="6" fill="#eef7ee" stroke="#4a8a4a" />
<text x="415" y="72" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">DES Engine</text>
<rect x="305" y="85" width="220" height="38" rx="4" fill="#ffffff" stroke="#4a8a4a" />
<text x="415" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Future event list (priority queue)</text>
<rect x="305" y="132" width="220" height="38" rx="4" fill="#ffffff" stroke="#4a8a4a" />
<text x="415" y="155" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Clock + event handlers / processes</text>
<rect x="305" y="179" width="220" height="38" rx="4" fill="#ffffff" stroke="#4a8a4a" />
<text x="415" y="202" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">State: resources, queues, entities</text>
<text x="415" y="244" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">independent seeded RNG streams</text>
<rect x="580" y="50" width="190" height="130" rx="6" fill="#fff2d9" stroke="#b07a1a" />
<text x="675" y="72" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Outputs</text>
<text x="675" y="95" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Throughput, cycle time, WIP</text>
<text x="675" y="113" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Utilization, blocking, starving</text>
<text x="675" y="131" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Event traces (optional)</text>
<text x="675" y="149" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Per-replication KPI records</text>
<line x1="250" y1="115" x2="290" y2="115" stroke="#444444" stroke-width="1.5" marker-end="url(#de1)" />
<line x1="540" y1="115" x2="580" y2="115" stroke="#444444" stroke-width="1.5" marker-end="url(#de1)" />
<rect x="130" y="300" width="540" height="90" rx="6" fill="#f3e8ff" stroke="#7a4aaa" />
<text x="400" y="322" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Experiment Layer</text>
<text x="400" y="344" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Parallel replications, warm-up deletion, confidence intervals</text>
<text x="400" y="362" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Paired comparison with common random numbers, design sweeps, optimization</text>
<text x="400" y="380" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Verification, validation, and sensitivity analysis</text>
<line x1="675" y1="180" x2="560" y2="300" stroke="#444444" stroke-width="1.5" marker-end="url(#de1)" />
<line x1="240" y1="300" x2="150" y2="180" stroke="#444444" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#de1)" />
</svg>

### Worked Example: Sizing a Robotic Welding Cell

**Scenario.** A cell has an incoming conveyor, two welding robots, an inspection station, and an outgoing conveyor. Target: at least 55 parts per hour with 95% of parts finishing within 12 minutes of entering the cell. Question: do we need a second inspection station, and how large should the buffer in front of inspection be?

**Step 1: Objectives and KPIs.** Throughput ≥ 55/h; 95th percentile cycle time ≤ 12 min; minimize equipment and buffer cost.

**Step 2: Conceptual model.**

- Entities: parts with a variant attribute (two variants with different weld times).
- Resources: 2 welding robots (parallel, share a queue), 1 or 2 inspection stations, a buffer of $B$ slots before inspection.
- Processes: arrival → weld queue → weld → buffer → inspect → exit.
- Stochastic elements: arrivals, weld times by variant, inspection times, robot failures, rework (inspection failure routes the part back to a robot with probability $p_r$).

**Step 3: Input data.** From PLC logs: weld cycle times per variant (fit lognormal), inspection times (fit gamma), MTBF/MTTR per robot (Weibull for time-to-failure and lognormal for repair, fitted from maintenance logs), rework probability from quality records.

**Step 4: Build and verify.** Implement in a DES library. Verify with deterministic runs (constant times), compare a simplified configuration (no failures, one station) to M/M/1 and M/M/c formulas, and check entity conservation and Little's Law.

**Step 5: Validate.** Run the baseline configuration for a representative shift pattern. Compare simulated throughput, cycle-time percentiles, and robot utilization against last quarter's logged values using confidence intervals. Investigate discrepancies (for example, unmodeled operator interventions), refine, and repeat.

**Step 6: Design the experiment.**

| Factor | Levels |
| --- | --- |
| Inspection stations | 1, 2 |
| Buffer slots $B$ | 2, 5, 10 |
| Dispatch rule at inspection | FIFO, shortest-inspection-first |

Twelve design points × 30 replications each, with a 2-hour warm-up and a 40-hour measurement window per replication (steady-state analysis, since production runs continuously across shifts), using CRN across design points.

**Step 7: Analyze.** For each design point compute mean throughput and the 95th percentile cycle time with confidence intervals (percentiles across replications, or via batch/bootstrapping). Use paired differences versus the baseline. Report the minimal-cost design that meets both targets with statistical confidence.

**Step 8: Sensitivity and robustness.** Vary demand (±10%), failure rates (±20%), and rework probability to see whether the chosen design remains feasible. Designs that satisfy the targets only at nominal values are fragile.

**Step 9: Document and hand over.** Record assumptions, data sources, versions, seeds, and results; archive the model and run manifest so the study can be reproduced when conditions change.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Single long run or single replication, no confidence interval | Conclusions that vanish on rerun | Independent replications with confidence intervals |
| Ignoring warm-up in steady-state studies | Biased low queue lengths and cycle times | Welch's method, delete initial transient |
| Wrong input distributions (e.g., normal for positive times) | Negative durations, unrealistic tails | Choose positive-support distributions, validate with data |
| Using means only | Tail behavior and service levels hidden | Report percentiles and distributions |
| Utilization near 1 modeled with short runs | Non-stationary, unstable output | Check stability ($\rho<1$), lengthen runs, or model finite horizon explicitly |
| Shared random stream across sources | Changing one component alters unrelated randomness; CRN ineffective | Dedicated streams per source |
| Unmodeled blocking and starving | Throughput overestimated | Finite buffers and explicit blocking behavior |
| Ignoring correlation in inputs | Underestimated variability (e.g., failure bursts, batch arrivals) | Use correlated or empirical sampling, validate autocorrelation |
| Failure model mismatch (calendar vs. operating time, idle failures) | Availability differs from plant data | Match the failure convention to how data are collected |
| Treating mean throughput of an unstable system as meaningful | Output depends on run length | Verify convergence and stability |
| Overly detailed model | Long development time, slow runs, no extra insight | Match detail to the decision |
| Overly coarse transport model | Congestion and deadlocks missed | Add capacity-constrained travel when flow is the question |
| Unvalidated model used for decisions | Confident but wrong recommendations | Validate against real data, document limits of applicability |
| Selecting the best of many noisy designs without re-evaluation | Optimistic bias in the winner's performance | Fresh replications for final comparison |
| Nondeterministic tie-breaking | Run-to-run differences with identical seeds | Deterministic event ordering rules |
| Starting empty in a twin forecast | Predictions ignore the actual current state | Initialize from live WIP, machine states, and residual times |
| Neglecting human factors and shift calendars | Utilization and capacity overestimated | Model calendars, breaks, absenteeism where relevant |

### Practical Checklist

1. Define the decision to be supported and the KPIs that measure it.
2. Choose the simplest model detail that can answer the question; hybridize with physics models only where needed.
3. Collect and fit input distributions; document assumptions where data are unavailable.
4. Use dedicated, seeded RNG streams per random source.
5. Implement finite buffers, blocking, starving, failures, and calendars explicitly when relevant.
6. Define deterministic tie-breaking for simultaneous events.
7. Verify with deterministic cases, analytical formulas, conservation checks, and Little's Law.
8. Validate against logged plant data using statistical comparison.
9. Classify the study as terminating or steady-state, and set warm-up and run length accordingly.
10. Run enough independent replications for the required precision, in parallel.
11. Compare alternatives with paired designs and common random numbers.
12. Report means and percentiles with confidence intervals.
13. Perform sensitivity analysis on uncertain inputs.
14. Re-evaluate final candidates with fresh replications.
15. Archive the model, data version, seeds, and results for reproducibility.

**Key Points**

- DES advances time by jumping between events held in a future event list, so cost scales with the number of events, not simulated duration, making it the natural paradigm for factory flow, queues, and fleet logistics.
- Models are built from entities, resources, queues, events, and processes, with finite buffers, failures, setups, and transport producing blocking, starving, and bottleneck dynamics.
- Credibility rests on input modeling, verification, and validation: fit distributions to data, check against analytical results (M/M/1, Little's Law), and compare with historical plant data.
- Simulation output is stochastic, so use independent replications or batch means, discard warm-up in steady-state studies, and report confidence intervals and percentiles.
- Little's Law ($L = \lambda W$) and the Kingman approximation give powerful sanity checks and intuition about the interaction of utilization and variability.
- Common random numbers and dedicated RNG streams make comparisons of alternatives statistically efficient and reproducible.
- Replications are embarrassingly parallel, which makes them well suited to containerized, headless execution on clusters.
- DES complements physics simulation: physics models provide task-level duration distributions, and DES evaluates system-level flow and policies.
- In digital twin use, a DES model is initialized from live shop-floor state and run forward with stochastic replications to predict outcomes and evaluate schedules.
- Tool capabilities and APIs vary by product and version, so verify details against current documentation.

**Conclusion**

Discrete event simulation gives automation engineers a disciplined way to reason about systems whose behavior is dominated by queues, shared resources, variability, and failures. Its event-driven clock makes long-horizon, large-scale studies tractable, and its stochastic nature forces explicit treatment of uncertainty through replication, confidence intervals, and sensitivity analysis. A trustworthy study follows a full pipeline: define the decision and KPIs, fit inputs from data, build at an appropriate level of detail, verify against theory and invariants, validate against real plant behavior, design experiments with common random numbers, and report results with statistical rigor. Combined with physics-based task models, parallel execution, and live-data initialization in a digital twin, DES supports capacity planning, bottleneck removal, dispatch-policy selection, and short-horizon prediction for robotic factories and logistics systems.

**Related Topics**

- Queueing networks, Jackson networks, and mean-value analysis for production lines
- Stochastic input modeling, copulas, and non-stationary arrival processes
- Output analysis methods: Welch's procedure, batch means, regenerative method, and quantile estimation
- Variance reduction techniques: common random numbers, antithetic variates, control variates
- Simulation optimization: metamodeling, Bayesian optimization, ranking and selection
- DEVS formalism and hierarchical, modular model composition
- Parallel and distributed discrete event simulation (conservative and Time Warp)
- Hybrid simulation: DES with agent-based, system dynamics, and physics models
- AGV/AMR fleet management, traffic control, and deadlock avoidance
- Production scheduling, dispatching rules, and reinforcement-learning-based scheduling
- Reliability modeling: Weibull analysis, preventive maintenance policies, and OEE decomposition
- DES-based digital twins: state initialization, MES/ERP integration, and rolling-horizon rescheduling