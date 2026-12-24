## Discrete Event Simulation for Manufacturing


### Overview

**Discrete Event Simulation (DES)** models a system as a sequence of **events** occurring at specific points in time. Each event changes the **system state** instantaneously, and the state is assumed constant between events. Time does not advance in fixed increments. The simulation clock jumps from one event time to the next, which makes DES very efficient for systems where activity is sparse relative to elapsed time.

Manufacturing is a natural fit for DES because production systems consist of discrete entities (parts, pallets, orders, AGVs, operators) that move through a network of resources (machines, buffers, conveyors, transporters) and experience discrete state changes (arrival, start of processing, end of processing, breakdown, repair, changeover).

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, DES is the primary tool for the logistics and flow layer of the factory:

- **Capacity planning and line balancing**: throughput, bottleneck identification, utilization
- **Layout and buffer sizing**: work-in-process (WIP) limits, conveyor lengths, storage capacity
- **Scheduling and dispatching evaluation**: comparing rules (FIFO, SPT, EDD, critical ratio) and optimization-based schedulers
- **Material handling**: AGV/AMR fleet sizing, routing, deadlock detection, forklift and crane logistics
- **Reliability and maintenance**: effect of breakdowns, preventive maintenance policies, spare parts
- **Virtual commissioning of material flow**: PLC or MES logic tested against a simulated line
- **Digital twins**: DES models synchronized with MES/SCADA/ERP data for what-if analysis and short-term forecasting
- **Co-simulation**: DES coupled to continuous-time physical models (thermal, hydraulic, multibody) and to controllers

**Key Points**

- DES advances time by **event scheduling** from a **future event list (FEL)**, not by fixed time steps.
- Randomness is central: arrival times, processing times, failures, and repair times are modeled with **probability distributions**, so results are statistical and need replication and confidence intervals.
- A valid study requires correct **input modeling** (fitting distributions to data), **warm-up handling**, **verification and validation**, and an appropriate **experimental design**.
- Core output metrics are throughput, cycle time, WIP, utilization, queue length, and on-time delivery. Little's Law links several of them.
- Classical analytic queueing models provide quick sanity checks, while DES handles the complexity (blocking, finite buffers, shared resources, setups) that analytic formulas cannot.
- For CPS use, DES is coupled to the physical and control layers through co-simulation (e.g. FMI with discrete-event semantics) or synchronized with live data in a digital twin.

### Core Concepts and Terminology

| Term | Definition | Manufacturing example |
| --- | --- | --- |
| **Entity** | A discrete object that moves through the system | Part, batch, work order, pallet, AGV |
| **Attribute** | Property attached to an entity | Part type, due date, routing step, priority |
| **Resource** | Capacity-limited element that entities seize and release | Machine, operator, fixture, AGV |
| **Queue / buffer** | Waiting area for entities denied a resource | Input buffer of a station, conveyor accumulation |
| **State variable** | Variable describing the system at a given time | Machine status (idle, busy, down), buffer content |
| **Event** | Instantaneous occurrence that may change state | Part arrival, process completion, breakdown |
| **Activity** | Operation with a known duration | Machining for 3.2 min |
| **Process** | Time-ordered sequence of events and activities for one entity | A part's complete routing |
| **Simulation clock** | Variable holding the current simulated time | $t_{now}$ |
| **Future event list (FEL)** | Time-ordered list of scheduled events | Priority queue keyed on event time |
| **Random variate** | Sample drawn from a distribution | Processing time sample |
| **Replication** | One independent run with a distinct random stream | One of 30 runs of a shift |

### World Views (Modeling Paradigms)

| World view | Idea | Strength | Limitation |
| --- | --- | --- | --- |
| **Event scheduling** | The modeler writes event routines that update state and schedule future events | Explicit and fast; the basis of many engines | Verbose for complex logic |
| **Activity scanning** | Conditions of all activities are scanned at each time step to see which can start | Natural for condition-driven logic | Slower; scanning overhead |
| **Three-phase approach** | Advance clock (A), execute bound events (B), scan conditional events (C) | Handles both time-driven and condition-driven events | More complex engine |
| **Process interaction** | The modeler writes the life cycle of an entity as a process or flow (seize, delay, release) | Most intuitive; used by most commercial tools and by Python SimPy | Needs coroutine or thread support in the engine |

Most commercial manufacturing simulators expose a **process-flow** or **object-oriented, block-based** interface that internally uses one of the above engines. The **agent-based** modeling style is related, but it focuses on autonomous decision-making entities and is often combined with DES in multi-method models.

### The DES Engine: Event-Driven Time Advance

The simulation executes a loop that always takes the earliest event from the FEL:

```mermaid
flowchart TD
    A["Initialize: clock = 0, state variables, statistics, schedule first events in FEL"] --> B{"FEL empty or end-time reached?"}
    B -->|Yes| H["Compute final statistics and stop"]
    B -->|No| C["Remove imminent event (smallest time) from FEL"]
    C --> D["Advance clock to event time"]
    D --> E["Execute event routine: update state variables"]
    E --> F["Schedule new future events into FEL"]
    F --> G["Collect statistics"]
    G --> B
```

Implementation notes:

- The FEL is typically a **priority queue** (binary heap, calendar queue, or splay tree). Insertion and removal cost $\mathcal O(\log n)$ for a heap.
- **Tie-breaking** rules for simultaneous events must be defined. Otherwise results can depend on arbitrary engine ordering.
- **Event cancellation** (for example, a scheduled breakdown that becomes irrelevant) is often implemented by marking events invalid ("lazy deletion") rather than removing them from the heap.
- Parallel and distributed DES uses **conservative** (lookahead-based) or **optimistic** (Time Warp with rollback) synchronization. These are relevant to very large models and to co-simulation.

### Stochastic Input Modeling

Input models drive the realism of the simulation. Typical manufacturing inputs and common candidate distributions:

| Input | Typical distribution(s) | Rationale |
| --- | --- | --- |
| Inter-arrival times (random arrivals) | Exponential (Poisson arrivals) | Memoryless, independent arrivals |
| Processing times (manual, variable) | Lognormal, gamma, Erlang, Weibull | Positive, right-skewed |
| Processing times (automated, nearly constant) | Constant, triangular, narrow normal (truncated) | Low variability |
| Time to failure | Exponential, Weibull | Constant or aging hazard rate |
| Time to repair | Lognormal, gamma | Positive, right-skewed |
| Batch sizes, order quantities | Discrete empirical, Poisson, geometric | Discrete counts |
| Routing choices, rework | Bernoulli, discrete empirical | Probabilistic branching |
| Yield / scrap | Bernoulli with probability $p$ | Pass or fail |

**Input-modeling procedure:**

1. Collect data (MES timestamps, machine logs, time studies). Clean outliers and separate distinct regimes (for example, product variants or shifts).
2. Check independence (autocorrelation) and stationarity. A time-dependent arrival rate calls for a **non-homogeneous Poisson process**.
3. Hypothesize candidate distributions from histograms and summary statistics (mean, coefficient of variation $c_v=\sigma/\mu$).
4. Estimate parameters (maximum likelihood or method of moments).
5. Assess goodness of fit with Q-Q plots and tests such as Kolmogorov-Smirnov, Anderson-Darling, or chi-square.
6. If no standard distribution fits, use an **empirical distribution** from the data. When data are scarce, use **triangular** or **beta-PERT** distributions from expert estimates (minimum, most likely, maximum).

**Random number generation.** Random variates are generated from uniform pseudo-random numbers $U\sim\mathcal U(0,1)$. For the exponential distribution with rate $\lambda$, the **inverse transform method** gives:

$$X = -\frac{1}{\lambda}\ln(1-U)$$

Use **independent random number streams** per stochastic source and per replication. This supports reproducibility and enables **common random numbers** (CRN) when comparing alternatives.

### Analytic Foundations Used for Validation

#### Little's Law

For a stable system in steady state:

$$L=\lambda W$$

where $L$ is the average number of entities in the system (WIP), $\lambda$ is the average arrival (equivalently, throughput) rate, and $W$ is the average time in the system (cycle time). It holds for any stable system with long-run averages and independent of distribution, which makes it a valuable consistency check on simulation output.

#### Single-Server Queues (M/M/1 and M/G/1)

For a single machine with Poisson arrivals at rate $\lambda$ and exponential service at rate $\mu$, utilization is $\rho=\lambda/\mu<1$. For the **M/M/1** queue:

$$L_q=\frac{\rho^2}{1-\rho},\qquad W_q=\frac{\rho}{\mu-\lambda}$$

For general service-time distributions (**M/G/1**), the **Pollaczek-Khinchine** formula gives:

$$W_q=\frac{\rho\,(1+c_s^2)}{2\,(1-\rho)}\cdot\frac{1}{\mu}$$

where $c_s$ is the coefficient of variation of the service time.

#### Kingman's Approximation (G/G/1)

For general arrival and service processes:

$$W_q\approx\left(\frac{c_a^2+c_s^2}{2}\right)\left(\frac{\rho}{1-\rho}\right)\frac{1}{\mu}$$

where $c_a$ and $c_s$ are the coefficients of variation of inter-arrival and service times. It shows two key factory-physics insights: queueing delay explodes as utilization approaches 100%, and it scales with variability.

#### Bottleneck and Throughput Bounds

For a serial line with station capacities $\mu_1,\dots,\mu_k$, long-run throughput cannot exceed the **bottleneck rate**:

$$TH\le\min_i \mu_i^{eff}$$

where $\mu_i^{eff}$ accounts for availability. For a machine with mean time between failures $\text{MTBF}$ and mean time to repair $\text{MTTR}$, **availability** is:

$$A=\frac{\text{MTBF}}{\text{MTBF}+\text{MTTR}}$$

and the effective rate is approximately $\mu_i A_i$. These bounds are used to sanity-check simulation output. [Inference] Finite buffers, blocking, and starvation typically push actual throughput below the bottleneck bound.

#### Overall Equipment Effectiveness (OEE)

$$\text{OEE}=\text{Availability}\times\text{Performance}\times\text{Quality}$$

DES can estimate each factor from simulated downtime, speed losses, and scrap, which links simulation output to a standard shop-floor KPI.

### Manufacturing System Elements

| Element | Typical modeling approach | Key parameters |
| --- | --- | --- |
| **Machine / workstation** | Resource with processing delay | Capacity, process time distribution, setup rules |
| **Breakdowns** | Time-based (calendar) or operation-based (use) failure events | MTBF, MTTR distributions, preemption behavior |
| **Setup / changeover** | Sequence-dependent delay when part type changes | Setup matrix, batching rules |
| **Buffers** | Finite or infinite queues | Capacity, discipline (FIFO, LIFO, priority) |
| **Blocking and starvation** | Upstream waits when downstream buffer full; downstream waits when empty | Buffer size, release policy |
| **Conveyors** | Accumulating or non-accumulating transport with speed and length | Speed, spacing, accumulation capacity |
| **AGVs / AMRs** | Transporter resources with routing, dispatching, battery state | Fleet size, speed, path network, dispatch rule |
| **Operators / shifts** | Resources with schedules, skills, and breaks | Shift calendar, skill matrix |
| **Assembly / disassembly** | Join (matching entities) and split (batch creation) | Bill of materials, kitting rules |
| **Rework / inspection** | Probabilistic routing back to earlier stations | Defect rate, inspection time |
| **Pull systems** | Kanban cards or CONWIP limits on WIP | Number of cards, replenishment rules |
| **Material supply** | Storage, replenishment triggers, supermarkets | Reorder points, lot sizes, lead times |

### Dispatching and Scheduling Rules

| Rule | Priority criterion | Typical effect |
| --- | --- | --- |
| **FIFO / FCFS** | Earliest arrival at the queue | Fair; baseline |
| **SPT** (shortest processing time) | Smallest processing time | Reduces mean flow time and WIP; can starve long jobs |
| **EDD** (earliest due date) | Earliest due date | Tends to reduce maximum lateness |
| **Slack / Critical Ratio** | Remaining time versus remaining work | Balances urgency and workload |
| **Setup-minimizing / campaign** | Same product family first | Reduces changeover loss; increases waiting for other families |
| **Priority / expedite** | Order priority attribute | Supports rush orders |

DES is the standard way to compare such rules under realistic variability. Performance rankings are system-dependent, so each candidate should be evaluated through replicated runs on the specific model.

### Simulation Study Workflow

```mermaid
flowchart TD
    A["Problem formulation: objectives, KPIs, scope, decision to support"] --> B["Conceptual model: boundaries, entities, resources, logic, assumptions"]
    B --> C["Data collection and input modeling: MES logs, time studies, distribution fitting"]
    C --> D["Model implementation in simulation tool or code"]
    D --> E["Verification: is the model implemented correctly?"]
    E --> F["Validation: does it represent the real system?"]
    F --> G{"Credible for the purpose?"}
    G -->|No| H["Refine model or input data"]
    H --> D
    G -->|Yes| I["Experimental design: scenarios, warm-up, run length, replications"]
    I --> J["Production runs and output analysis"]
    J --> K["Optimization, sensitivity analysis, and recommendations"]
    K --> L["Implementation, documentation, and digital twin integration"]
```

### Output Analysis

#### Terminating versus Non-Terminating Simulations

- **Terminating (finite-horizon)** simulations have a natural end (for example, one production shift or a fixed order batch). Each replication starts from realistic initial conditions, and results are averaged across replications.
- **Non-terminating (steady-state)** simulations estimate long-run behavior. They require **warm-up (initial transient) deletion**, because starting from an empty system biases statistics.

#### Warm-Up Determination

Common approach is **Welch's graphical method**: run several replications, average the time series of a measure across replications, smooth with a moving average, and choose the warm-up length at which the curve stabilizes. The warm-up should be chosen conservatively, and checked on the slowest-converging metric.

#### Confidence Intervals from Independent Replications

With $n$ independent replications producing outputs $Y_1,\dots,Y_n$:

$$\bar Y=\frac1n\sum_{i=1}^nY_i,\qquad S^2=\frac1{n-1}\sum_{i=1}^n(Y_i-\bar Y)^2$$



$$\bar Y\;\pm\;t_{n-1,\,1-\alpha/2}\;\frac{S}{\sqrt n}$$

The half-width shrinks as $1/\sqrt n$. To reach a target half-width $h$, an approximate replication count is:

$$n\approx\left(\frac{t_{n_0-1,\,1-\alpha/2}\,S_0}{h}\right)^2$$

where $S_0$ is the standard deviation from a pilot run of $n_0$ replications.

For a single long run, the **batch means** method divides the post-warm-up output into batches large enough to be approximately independent, and treats batch averages as observations.

#### Comparing Alternatives

- Use **common random numbers** to reduce variance of differences between alternatives, by applying the same random streams to each configuration.
- Compute a **paired-t confidence interval** on the replication-wise differences. If the interval excludes zero, the difference is statistically significant at the chosen level.
- For many alternatives, use **ranking and selection** procedures or simulation optimization. Applying multiple pairwise tests inflates the false-positive rate, so a correction (for example Bonferroni) is needed.

### Verification and Validation

| Activity | Question | Techniques |
| --- | --- | --- |
| **Verification** | Does the model do what the modeler intended? | Code review, animation and trace inspection, extreme-condition tests (zero arrivals, infinite capacity), deterministic runs, comparison with analytic results (M/M/1, Little's Law) |
| **Validation** | Does the model reflect the real system for the intended purpose? | Face validation with experts, comparison of model output to historical production data, Turing-style tests, sensitivity analysis, statistical comparison of real and simulated KPI distributions |
| **Credibility** | Will decision-makers trust the results? | Documented assumptions, stakeholder involvement, transparent limitations |

A model is validated **for a purpose**. A model valid for throughput estimation may not be valid for predicting individual order lead times.

### Worked Examples

#### Example 1: Single Machine with Breakdowns in SimPy

A single machine processes parts that arrive randomly. The machine breaks down randomly and is repaired. SimPy is a process-interaction DES library for Python (event processes are written as generator functions).

```python
import random
import statistics
import simpy

# Parameters (minutes)
MEAN_INTERARRIVAL = 5.0
MEAN_PROC = 4.0
MTBF = 120.0
MTTR = 10.0
SIM_TIME = 8 * 60 * 20     # 20 shifts of 8 hours
WARMUP = 8 * 60            # discard first shift

def run(seed):
    rnd = random.Random(seed)             # independent stream per replication
    env = simpy.Environment()
    machine = simpy.PreemptiveResource(env, capacity=1)
    stats = {"flow": [], "done": 0, "busy": 0.0}

    def failures():
        while True:
            yield env.timeout(rnd.expovariate(1.0 / MTBF))
            repair = rnd.expovariate(1.0 / MTTR)
            with machine.request(priority=0, preempt=True) as req:
                yield req                  # failure preempts the part in service
                yield env.timeout(repair)

    def part(arrival):
        remaining = rnd.expovariate(1.0 / MEAN_PROC)
        while remaining > 1e-9:
            with machine.request(priority=1, preempt=False) as req:
                yield req
                start = env.now
                try:
                    yield env.timeout(remaining)
                    remaining = 0.0
                except simpy.Interrupt:    # preempted by breakdown: resume later
                    remaining -= env.now - start
                if env.now > WARMUP:
                    stats["busy"] += env.now - start
        if arrival > WARMUP:
            stats["flow"].append(env.now - arrival)
            stats["done"] += 1

    def source():
        while True:
            yield env.timeout(rnd.expovariate(1.0 / MEAN_INTERARRIVAL))
            env.process(part(env.now))

    env.process(failures())
    env.process(source())
    env.run(until=SIM_TIME)
    horizon = SIM_TIME - WARMUP
    return (statistics.mean(stats["flow"]),
            stats["done"] / horizon,
            stats["busy"] / horizon)

results = [run(seed) for seed in range(30)]             # 30 independent replications
for i, name in enumerate(["mean flow time (min)", "throughput (parts/min)", "utilization"]):
    vals = [r[i] for r in results]
    m = statistics.mean(vals)
    hw = 2.045 * statistics.stdev(vals) / len(vals) ** 0.5   # t(0.975, 29) ~ 2.045
    print(f"{name:26s}: {m:.3f} +/- {hw:.3f} (95% CI)")
```

**Output**

The script prints the mean and 95% confidence half-width for flow time, throughput, and utilization across 30 replications. The nominal arrival rate is 0.2 parts/min and the machine's effective service rate is about $\mu A=0.25\times(120/130)\approx0.23$ parts/min, so utilization is high and flow times are expected to be considerably longer than the 4-minute mean processing time. Throughput is expected to be close to the arrival rate, because the system is stable. [Inference] Exact values depend on the random streams and on how preemption is modeled, and the SimPy API details can vary slightly across versions. The utilization here counts only processing time, so it is lower than the fraction of time the machine is unavailable for processing.

**Analytic sanity check.** Treating breakdowns as extra service time inflation (an approximation), the effective utilization is about $0.2/0.23\approx0.87$, which predicts large queueing delays. This is consistent with the Kingman insight that delay grows rapidly as utilization nears 1.

#### Example 2: Three-Station Serial Line with Finite Buffers (Blocking)

Stations $S_1\to B_1\to S_2\to B_2\to S_3$ process parts with different mean times (for example 4, 5, and 4 minutes). Buffers $B_1$ and $B_2$ hold at most $K$ parts.

```mermaid
flowchart LR
    SRC["Source (raw material)"] --> S1["Station 1: mean 4 min"]
    S1 --> B1["Buffer B1 (capacity K)"]
    B1 --> S2["Station 2: mean 5 min (bottleneck)"]
    S2 --> B2["Buffer B2 (capacity K)"]
    B2 --> S3["Station 3: mean 4 min"]
    S3 --> SNK["Sink (finished goods)"]
```

Observations from standard results (confirm by simulation for the specific distributions):

- Station 2 limits throughput to roughly $1/5$ parts/min at best.
- Station 1 becomes **blocked** whenever $B_1$ is full, so its utilization is below its own capacity.
- Station 3 is **starved** whenever $B_2$ is empty.
- Increasing $K$ reduces blocking and starvation with diminishing returns. [Inference] Throughput typically rises quickly for small $K$ and then flattens, because the buffer mainly absorbs variability and not a capacity mismatch.

```python
import random
import statistics
import simpy

def run_line(K, seed, n_parts=5000, means=(4.0, 5.0, 4.0)):
    rnd = random.Random(seed)
    env = simpy.Environment()
    b1 = simpy.Store(env, capacity=K)
    b2 = simpy.Store(env, capacity=K)
    done = []

    def station(inp, out, mean, last=False):
        while True:
            part = yield inp.get() if inp else env.timeout(0, value=env.now)
            yield env.timeout(rnd.expovariate(1.0 / mean))
            if out is not None:
                yield out.put(part)        # blocks while the downstream buffer is full
            else:
                done.append(env.now)

    def s1():
        for _ in range(n_parts):
            yield env.timeout(rnd.expovariate(1.0 / means[0]))
            yield b1.put(env.now)          # blocking after service if buffer is full

    env.process(s1())
    env.process(station(b1, b2, means[1]))
    env.process(station(b2, None, means[2], last=True))
    env.run(until=n_parts * 6)
    return len(done) / env.now

for K in (1, 2, 5, 10, 20):
    th = [run_line(K, s) for s in range(10)]
    print(f"K={K:2d}: throughput = {statistics.mean(th):.4f} parts/min")
```

**Output**

The throughput for each buffer size is printed. Values are expected to increase with $K$ toward, but not above, the bottleneck rate of about 0.2 parts/min, with diminishing gains at larger $K$. This sequence illustrates the buffer-sizing question that DES answers in practice. Exact numbers depend on the random streams, the run length, and the start-up transient that this short script does not remove.

#### Example 3: Event-Scheduling Engine from Scratch

This minimal engine shows the FEL mechanics without a library.

```python
import heapq
import itertools
import random

class Sim:
    def __init__(self):
        self.t = 0.0
        self.fel = []                       # (time, tie_breaker, callback, args)
        self._seq = itertools.count()       # deterministic tie-breaking
    def schedule(self, delay, fn, *args):
        heapq.heappush(self.fel, (self.t + delay, next(self._seq), fn, args))
    def run(self, until):
        while self.fel and self.fel[0][0] <= until:
            self.t, _, fn, args = heapq.heappop(self.fel)
            fn(*args)

rnd = random.Random(1)
sim = Sim()
state = {"busy": False, "queue": [], "served": 0, "wait": 0.0}

def arrival():
    sim.schedule(rnd.expovariate(1 / 5.0), arrival)        # next arrival
    if state["busy"]:
        state["queue"].append(sim.t)
    else:
        state["busy"] = True
        sim.schedule(rnd.expovariate(1 / 4.0), departure)

def departure():
    state["served"] += 1
    if state["queue"]:
        state["wait"] += sim.t - state["queue"].pop(0)
        sim.schedule(rnd.expovariate(1 / 4.0), departure)
    else:
        state["busy"] = False

sim.schedule(0.0, arrival)
sim.run(until=200000)
print(f"served = {state['served']}, mean wait in queue approx = {state['wait']/state['served']:.2f} min")
```

**Output**

This is an M/M/1 queue with $\lambda=0.2$ and $\mu=0.25$, so $\rho=0.8$ and the theoretical mean wait in queue is $W_q=\rho/(\mu-\lambda)=0.8/0.05=16$ min. The simulated value is expected to be near 16 minutes for a long run, with random deviation. Comparing against the closed-form value is the verification technique described earlier.

#### Example 4: AGV Fleet Sizing (Scenario Study Outline)

| Item | Setting |
| --- | --- |
| Question | How many AGVs are needed so that 95% of transport requests wait less than 2 minutes? |
| Model | Transport requests generated by stations (non-homogeneous Poisson by shift), AGVs as transporter resources on a path graph |
| Logic | Dispatch rule (nearest idle AGV or priority-based), battery state with charging trips, path-conflict or deadlock handling |
| Experiment | Fleet size from 3 to 10, 30 replications per size, common random numbers across sizes |
| KPIs | 95th percentile of request wait, AGV utilization, empty-travel ratio, charger queue length |
| Decision | Smallest fleet meeting the service target with margin for sensitivity to demand growth |

Because the KPI is a **percentile**, the study needs enough replications for stable tail estimates, and results should be reported with confidence intervals for the percentile.

### Experimental Design and Simulation Optimization

- **Scenario analysis**: manual comparison of a small set of designs.
- **Design of experiments (DOE)**: factorial or fractional-factorial designs to estimate main effects and interactions of factors such as buffer size, fleet size, and batch size.
- **Sensitivity analysis**: vary uncertain inputs (processing-time mean, failure rate) to see which inputs the output depends on.
- **Simulation optimization**: search algorithms (genetic algorithms, simulated annealing, Bayesian optimization, ranking and selection) that call the simulation as a noisy objective function. The noise means each candidate must be evaluated with multiple replications, so computational cost is substantial.
- **Metamodels (surrogates)**: regression, Gaussian-process, or neural-network approximations of simulation output used for fast what-if analysis. They need validation across the design space.

### Hybrid Modeling and Multi-Method Simulation

| Combination | Use in manufacturing |
| --- | --- |
| **DES + continuous (system dynamics or ODE)** | Material flow with tank levels, furnace temperature, or energy consumption models |
| **DES + agent-based** | Autonomous AGVs, adaptive operators, holonic or multi-agent control |
| **DES + optimization / scheduling solver** | Rolling-horizon scheduling with simulated execution |
| **DES + physics (multibody, FEM/CFD ROM)** | Robot cell cycle times derived from detailed motion models |
| **DES + machine learning** | Learned processing-time or failure predictors; reinforcement-learning dispatching trained in simulation |

In a **hybrid discrete-continuous** model, continuous state variables are integrated between events, and **state events** (for example, a tank level crossing a threshold) must be detected during integration so the engine can schedule a discrete event at the crossing time.

### Co-Simulation and DES in CPS

**Refresher.** *Co-simulation* couples separately developed simulators that exchange data at discrete communication points under a master algorithm. The **Functional Mock-up Interface (FMI)** packages a model as an FMU. The **DEVS (Discrete Event System Specification)** formalism provides a mathematically rigorous modular and hierarchical framework for discrete-event components, and is used as a basis for composing DES models with continuous models. FMI is primarily time-step oriented, and newer versions include provisions for event handling and scheduled execution. [Inference] Support for these features varies across tools, so check the FMI version and capabilities of each tool.

#### Typical Coupling Patterns

| Pattern | Coupled simulators | Exchanged data |
| --- | --- | --- |
| **Material flow and robot cell** | Factory DES and multibody model of a cell | Cycle-time results from detailed motion model feed DES processing times; DES releases parts and receives completion signals |
| **Material flow and PLC** | DES and virtual or real PLC (OPC UA) | Sensor and actuator signals; DES emulates conveyors, sensors, and parts |
| **DES and energy or thermal model** | DES with continuous energy or furnace model | Machine states drive power draw; thermal state delays start of next batch |
| **DES and MES/ERP** | Digital twin with live order and status data | Work orders and machine events in; forecasts and schedule suggestions out |
| **DES and network simulator** | Production DES and communication network model | Message delay, loss, and jitter affecting control or dispatching |

#### Challenges

- **Event timing across tools**: events must be exchanged at the correct simulation time. The master must handle events that occur between communication points, otherwise coupling introduces timing error.
- **Different time models**: discrete-event simulators jump in irregular steps, while continuous solvers use fixed or variable steps. Common strategies are co-simulation with a fixed communication step, event-triggered communication, or wrapping the DES as a DEVS-compatible component.
- **Causality and zero-lookahead**: if two simulators exchange events with zero delay, the master must order them deterministically.
- **Real-time versus simulated time**: for digital twins and virtual commissioning, the simulation clock can be synchronized to wall-clock time (soft or hard real time) or run faster than real time for forecasting.

```mermaid
flowchart LR
    ERP["ERP / MES: orders, schedules"] --> DT["Factory DES (digital twin)"]
    SCADA["SCADA / OPC UA: machine states, counters"] --> DT
    DT --> FC["What-if and forecast: throughput, due-date risk"]
    FC --> SCH["Scheduler / decision support"]
    SCH --> ERP
    DT <-->|"events, cycle times (co-simulation master)"| ROB["Robot cell model (multibody + controller)"]
    DT <-->|"machine states, power"| ENE["Energy / thermal model"]
    DT <-->|"signals"| PLC["Virtual PLC (OPC UA)"]
```

### Digital Twin Integration of DES

Typical architecture and steps for a data-driven factory twin:

1. **Data ingestion**: stream machine events (start, stop, alarm, part count) from PLC/SCADA (for example via OPC UA or MQTT) and orders from MES/ERP.
2. **State synchronization (initialization from reality)**: initialize the simulation with the current WIP locations, machine states, and order backlog, so forecasts start from the actual state and not from an empty system.
3. **Parameter updating**: re-estimate processing-time, failure, and repair distributions from recent data. Detect drift to know when input models are outdated.
4. **Forecast and what-if runs**: run many replications faster than real time to estimate completion times and risk. Results are distributions, not single numbers.
5. **Decision support**: compare scheduling and dispatching alternatives, evaluate disruptions (machine failure, rush order), and feed recommendations back to planners or the MES.
6. **Monitoring of model validity**: compare predictions with realized outcomes continuously and flag when the model diverges.

### Tools and Libraries

| Tool / Library | Type | Notes |
| --- | --- | --- |
| Siemens Plant Simulation, Tecnomatix | Commercial | Object-oriented material-flow simulation widely used in automotive and manufacturing |
| Simio, FlexSim, Arena, AnyLogic, Witness, Demo3D | Commercial | Process-flow or 3D-animation DES; AnyLogic supports multi-method (DES, agent-based, system dynamics) |
| SimPy | Open-source Python | Process-interaction DES using generators; flexible for custom logic and integration with data science tools |
| Salabim, Ciw, DESMO-J, JaamSim | Open-source | Python/Java DES frameworks; capabilities vary |
| DEVS tools (e.g. PowerDEVS, adevs, DEVSim++) | Formalism-based | Modular and hierarchical DES and hybrid modeling |
| OPC UA, MQTT clients | Connectivity | Data exchange with PLCs, SCADA, and IoT platforms |
| FMI/FMU tooling (e.g. FMPy, OpenModelica) | Interoperability | Used for coupling DES and continuous models; DES-specific support varies |

Feature sets, licensing, and integration options change between versions, so consult each tool's documentation.

### Common Pitfalls

- **Ignoring the warm-up period** in steady-state studies, which biases averages toward the empty-system start.
- **Using a single run** and treating one random outcome as the answer, instead of multiple replications with confidence intervals.
- **Using only the mean processing time** and omitting variability, which underestimates queues and WIP (see Kingman's approximation).
- **Fitting poor input distributions** or ignoring dependence, shift effects, and non-stationary arrivals.
- **Omitting breakdowns, setups, and operator availability**, producing optimistic throughput.
- **Modeling excessive detail** that adds cost and data requirements without improving decisions.
- **Skipping verification and validation**, then presenting animation as proof of correctness.
- **Confusing utilization definitions** (busy time versus available time versus scheduled time), which leads to misread bottlenecks.
- **Deadlocks** in transport and finite-buffer systems that stop the model silently or produce artificially low throughput.
- **Reusing random streams incorrectly**: sharing one stream among unrelated sources makes alternatives incomparable; correlating streams unintentionally biases results.
- **Declaring winners from overlapping confidence intervals** without a paired comparison.
- **Digital twin not re-initialized** from the real system state, so forecasts drift from reality.

**Conclusion**

Discrete Event Simulation is the central technique for analyzing and optimizing the logistics and flow behavior of manufacturing systems. Its value rests on:

- **Correct event-driven modeling**: entities, resources, queues, and an FEL-based engine that reproduces the dynamics of the real system.
- **Sound stochastic input modeling and statistical output analysis**: fitted distributions, warm-up handling, replications, confidence intervals, and common random numbers for comparisons.
- **Analytic cross-checks**: Little's Law, queueing formulas, and bottleneck bounds used for verification.
- **Rigorous verification and validation** relative to the decision being supported.
- **CPS integration**: coupling DES with controllers, physical models, and live plant data through co-simulation and digital twin architectures, so that the factory's flow layer can be forecast and optimized with realistic detail.

**Related Topics**

- Queueing theory and factory physics (Kingman, Jackson networks, CONWIP)
- DEVS formalism and hierarchical modular simulation
- Input modeling: distribution fitting, non-homogeneous Poisson processes, and correlated inputs
- Output analysis: Welch's method, batch means, and variance reduction techniques
- Simulation optimization: ranking and selection, metaheuristics, and Bayesian optimization
- Agent-based and multi-method simulation in production systems
- Production scheduling: dispatching rules, job-shop and flow-shop scheduling, and rolling-horizon scheduling
- AGV/AMR fleet management, routing, and deadlock avoidance
- Virtual commissioning: PLC and OPC UA integration with material-flow models
- FMI event handling and co-simulation master algorithms for hybrid systems
- Process mining and automated simulation model generation from event logs
- Reinforcement learning for dispatching trained in simulation
- Digital twin architectures with MES/ERP/SCADA integration
- Parallel and distributed discrete event simulation (conservative and optimistic synchronization)