## Agent Based and System Dynamics Simulation


### Overview

**Agent-Based Modeling and Simulation (ABMS)** and **System Dynamics (SD)** are two complementary simulation paradigms for studying complex systems whose behavior emerges from interactions among components over time.

- **System Dynamics** (Jay Forrester, MIT, 1950s) is a **top-down, aggregate** approach. It represents a system as **stocks** (accumulations), **flows** (rates of change), and **feedback loops**, and is solved as a set of coupled ordinary differential equations (ODEs) or difference equations.
- **Agent-Based Modeling** is a **bottom-up, individual-level** approach. It represents a system as a population of autonomous **agents** with their own state, rules, and interactions. System-level behavior **emerges** from agent interactions and is not prescribed.

Both paradigms are positioned at a higher abstraction level than physics-based simulation (FEA, CFD, multibody dynamics) and are used where **decisions, policies, behavior, and feedback structure** dominate over detailed physics.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0**, typical applications include:

| Paradigm | Typical CPS / Industry 4.0 applications |
| --- | --- |
| **System Dynamics** | Supply-chain inventory oscillations (bullwhip effect), workforce and capacity planning, technology adoption, predictive-maintenance backlog dynamics, energy demand and storage policy, product lifecycle and quality feedback, smart-grid aggregate behavior |
| **Agent-Based** | Multi-agent production control (holonic manufacturing), AGV/AMR swarms, decentralized scheduling and negotiation, smart-grid prosumers, human-worker behavior in human-robot collaboration, logistics and traffic networks, cyber-security and attack propagation, market and customer behavior |

**Key Points**

- SD answers "how does the **aggregate** system behave over time given its feedback structure?" ABM answers "what **collective** pattern emerges from **individual** behaviors and interactions?"
- SD models are small sets of ODEs and are deterministic by default. ABM models are stochastic, heterogeneous, and spatial or network-based by nature.
- SD excels at **long-horizon policy analysis**, delays, nonlinearity, and **feedback loop** reasoning. ABM excels at **heterogeneity**, **local interaction**, adaptation, and **emergence**.
- The two can be combined in **multi-method (hybrid)** models, for example agents whose decisions depend on an SD-modeled market, and both can be coupled with DES and physical models through co-simulation.
- Both require disciplined **verification, validation, calibration**, and **sensitivity analysis**. Structural validity (does the model's mechanism represent the real mechanism?) matters as much as output fit.

### Paradigm Comparison

| Aspect | System Dynamics | Agent-Based Modeling |
| --- | --- | --- |
| **Perspective** | Top-down, aggregate | Bottom-up, individual |
| **Unit of modeling** | Stocks, flows, feedback loops | Autonomous agents, rules, environment |
| **Mathematics** | ODEs / difference equations (continuous or discretized) | Rule-based state machines, stochastic processes, networks |
| **Heterogeneity** | Handled by splitting stocks into categories (sub-scripting, arrays), which grows combinatorially | Natural: each agent has its own attributes |
| **Space and networks** | Usually absent or coarse (compartments) | Natural: grids, continuous space, GIS, networks |
| **Randomness** | Optional (usually deterministic) | Typically central; needs replications |
| **Emergence** | Arises from feedback loop dominance and delays | Arises from local interaction and adaptation |
| **Time handling** | Fixed-step numerical integration | Fixed-step (time-stepped) or event-driven |
| **Data needs** | Aggregate time series | Individual-level behavior and interaction data (often scarcer) |
| **Computational cost** | Low, independent of population size | Grows with number of agents and interactions |
| **Analysis style** | Loop dominance, equilibria, eigenvalue analysis | Statistical analysis over replications; pattern-oriented validation |
| **Typical question** | "What policy changes the long-run trajectory?" | "What individual rules and interactions produce this pattern?" |

### System Dynamics Fundamentals

#### Building Blocks

| Element | Symbol (common notation) | Meaning | Example |
| --- | --- | --- | --- |
| **Stock (level)** | Rectangle | Accumulation; state variable; integral of net flow | Finished-goods inventory, workforce, installed base |
| **Flow (rate)** | Valve on a pipe | Rate of change of a stock | Production rate, shipment rate, hiring rate |
| **Auxiliary (converter)** | Circle | Algebraic relation computed from other variables | Desired inventory, delivery delay |
| **Constant / parameter** | Plain label | Fixed input | Target cover time, delay time |
| **Information link** | Thin arrow | Information dependency (no material flow) | Inventory gap influences production |
| **Source / sink (cloud)** | Cloud | Boundary of the model | Raw-material supply, shipped goods leaving |
| **Delay** | Embedded in flows | Material or information delay | Order-to-delivery lag |

The central equation of SD is the stock integration:

$$S(t)=S(t_0)+\int_{t_0}^{t}\big(\text{inflow}(\tau)-\text{outflow}(\tau)\big)\,d\tau$$

or in differential form $\dfrac{dS}{dt}=\text{inflow}-\text{outflow}$. A model with $n$ stocks is an $n$-th order dynamic system $\dot{\mathbf x}=\mathbf f(\mathbf x,\mathbf u,t)$, which is the same mathematical class as a nonlinear state-space model used in control engineering.

#### Feedback Loops

Feedback loops are the heart of SD. They are described with **causal loop diagrams (CLDs)** using signed arrows:

- A link marked **+** means the effect changes in the **same direction** as the cause.
- A link marked **−** means the effect changes in the **opposite direction**.
- **Reinforcing loop (R)**: an even number of negative links. It amplifies change (growth or collapse).
- **Balancing loop (B)**: an odd number of negative links. It seeks a goal and counteracts change.

| Loop type | Behavior mode | Example |
| --- | --- | --- |
| Reinforcing only | Exponential growth or decline | Compounding adoption through word of mouth |
| Balancing only | Goal-seeking (exponential approach) | Inventory correction toward a target |
| Balancing with delay | Oscillation, overshoot | Supply chain ordering with lead time |
| Reinforcing and balancing (limits) | S-shaped growth | Technology adoption limited by market size |
| Reinforcing with limit then overshoot | Overshoot and collapse | Resource-depleting production |

#### Common Archetypes

| Archetype | Structure | Industry 4.0 illustration |
| --- | --- | --- |
| **Limits to growth** | Reinforcing growth loop plus balancing constraint | Throughput growth limited by a bottleneck resource |
| **Fixes that backfire** | Quick fix with delayed unintended consequence | Overtime that raises defects and rework later |
| **Shifting the burden** | Symptomatic fix weakens the fundamental solution | Reactive repairs reduce investment in predictive maintenance |
| **Eroding goals** | Goal lowered to match performance | Gradually accepted quality drift |
| **Bullwhip (delay plus amplification)** | Ordering with delays and forecast smoothing | Order variance grows upstream in a supply chain |

#### Delays

Delays are modeled as chained stocks. A **first-order material delay** with average delay time $\tau$ has outflow $= \text{stock}/\tau$:

$$\frac{dS}{dt}=I-\frac{S}{\tau}$$

Chaining $n$ such stocks, each with delay $\tau/n$, gives an **$n$-th order Erlang (Nth-order) delay**. With $n\to\infty$ it approaches a pure (pipeline) time delay. Higher-order delays produce sharper, more realistic lags and affect oscillation damping.

#### Numerical Integration

SD tools integrate the stock equations with fixed time step $\Delta t$.

- **Euler:** $S_{k+1}=S_k+\Delta t\,(\text{inflow}_k-\text{outflow}_k)$. Simple and default in most SD tools.
- **Runge-Kutta (RK4):** higher accuracy for the same step size.
- **Choosing $\Delta t$:** a common rule of thumb is $\Delta t\le \tfrac14$ to $\tfrac12$ of the smallest delay time constant in the model, and halving $\Delta t$ should not materially change the results (a numerical convergence check).

#### Equilibrium and Linear Analysis

At equilibrium $\dot{\mathbf x}=0$. For small perturbations about an equilibrium $\mathbf x^*$, the linearization is $\dot{\delta\mathbf x}=J\,\delta\mathbf x$ with Jacobian $J=\partial\mathbf f/\partial\mathbf x$. Eigenvalues of $J$ reveal stability and mode of behavior:

| Eigenvalue structure | Behavior |
| --- | --- |
| Real, negative | Smooth goal-seeking |
| Real, positive | Exponential growth (unstable) |
| Complex, negative real part | Damped oscillation |
| Complex, positive real part | Growing oscillation |

This is a bridge between SD and classical control theory.

### SD Worked Example 1: Inventory and Workforce Supply Chain Stage

A manufacturer targets a **desired inventory** that covers a fixed number of days of expected demand. Production adjusts to close the inventory gap, with a **production delay** (work-in-process pipeline).

**Model structure:**

| Variable | Type | Equation |
| --- | --- | --- |
| Inventory $I$ | Stock | $dI/dt = P_{comp} - D$ |
| Work in process $W$ | Stock | $dW/dt = P_{start} - P_{comp}$ |
| Production completion $P_{comp}$ | Flow | $W/\tau_p$ |
| Demand $D$ | Input | Step from 100 to 120 units/day at $t=10$ |
| Desired inventory $I^*$ | Auxiliary | $c\cdot D$ (target cover $c$ days) |
| Production start $P_{start}$ | Flow | $\max\!\big(0,\;D + (I^*-I)/\tau_i + (W^*-W)/\tau_w\big)$ |
| Desired WIP $W^*$ | Auxiliary | $D\,\tau_p$ |

```mermaid
flowchart LR
    PS["Production start (flow)"] --> W["WIP (stock)"]
    W --> PC["Production completion (flow)"]
    PC --> I["Inventory (stock)"]
    I --> SH["Shipments = demand (flow)"]
    I -. "inventory gap" .-> PS
    W -. "WIP gap" .-> PS
    D["Demand"] -. "forecast" .-> PS
    D --> SH
```

**Simulation code (Python, fixed-step Euler and RK45 comparison):**

```python
import numpy as np
from scipy.integrate import solve_ivp

tau_p = 8.0      # production delay (days)
tau_i = 4.0      # inventory adjustment time (days)
tau_w = 8.0      # WIP adjustment time (days)
cover = 10.0     # target inventory cover (days)

def demand(t):
    return 100.0 if t < 10.0 else 120.0

def model(t, x):
    I, W = x
    D = demand(t)
    I_star = cover * D
    W_star = D * tau_p
    P_start = max(0.0, D + (I_star - I) / tau_i + (W_star - W) / tau_w)
    P_comp = W / tau_p
    dI = P_comp - D
    dW = P_start - P_comp
    return [dI, dW]

x0 = [cover * 100.0, 100.0 * tau_p]            # start in equilibrium
t_eval = np.linspace(0.0, 150.0, 1501)
sol = solve_ivp(model, (0.0, 150.0), x0, t_eval=t_eval,
                method="RK45", max_step=0.1, rtol=1e-8, atol=1e-10)

I, W = sol.y
I_star = cover * np.array([demand(t) for t in sol.t])
print(f"peak inventory deviation from target: {np.max(np.abs(I - I_star)):.1f} units")
print(f"final inventory = {I[-1]:.1f} (target {I_star[-1]:.1f})")
```

**Output**

At $t=10$ the demand step creates an inventory shortfall because the production pipeline takes time to respond. Inventory dips below the new target, production overshoots as the pipeline fills, and the system then settles toward the new equilibrium ($I\to1200$, $W\to960$). The adjustment times $\tau_i,\tau_w$ and the delay $\tau_p$ determine whether the approach is smooth or oscillatory. [Inference] Shorter inventory adjustment times combined with long production delays generally increase overshoot and oscillation. Exact peak values depend on the parameters and integration settings. The `max(0, ...)` nonlinearity prevents negative production starts and makes the model nonlinear.

### SD Worked Example 2: Bass Diffusion (Technology or Product Adoption)

Adoption of a new technology (for example, a digital-twin platform across factories) driven by **advertising/external influence** and **word of mouth/internal influence**. With market size $N$, adopters $A$, and potential adopters $P=N-A$:

$$\frac{dA}{dt}=p\,P+q\,\frac{A}{N}\,P=\left(p+q\frac{A}{N}\right)(N-A)$$

- $p$: coefficient of innovation (external influence)
- $q$: coefficient of imitation (internal influence, reinforcing loop)

The structure combines a **reinforcing** loop (word of mouth) with a **balancing** loop (depletion of potential adopters), yielding **S-shaped growth**. The peak adoption rate occurs at time $t^*=\dfrac{1}{p+q}\ln\dfrac{q}{p}$ (for $q>p$).

```python
import numpy as np
from scipy.integrate import solve_ivp

N, p, q = 1000.0, 0.01, 0.4

def bass(t, y):
    A = y[0]
    return [(p + q * A / N) * (N - A)]

sol = solve_ivp(bass, (0, 40), [0.0], t_eval=np.linspace(0, 40, 401), rtol=1e-9)
A = sol.y[0]
rate = np.gradient(A, sol.t)
t_peak_num = sol.t[np.argmax(rate)]
t_peak_formula = np.log(q / p) / (p + q)
print(f"peak adoption rate at t = {t_peak_num:.2f} (formula {t_peak_formula:.2f})")
```

**Output**

The numerical peak time is expected to match the closed-form $t^*=\ln(q/p)/(p+q)\approx 9.0$ time units for these parameters, within the resolution of the output grid. This serves as a verification check of the numerical model against an analytic result.

### Agent-Based Modeling Fundamentals

#### Anatomy of an Agent-Based Model

| Component | Description | Example |
| --- | --- | --- |
| **Agents** | Autonomous entities with internal state, goals, and behavior rules | AGV, machine controller, worker, customer, prosumer |
| **State / attributes** | Agent-specific data | Position, battery level, task queue, trust value |
| **Behavior rules** | Decision logic, from simple if-then rules to learning | "Take nearest task," negotiate bids, avoid collisions |
| **Environment** | Space or context in which agents live | Factory floor grid, road graph, social network, market |
| **Interaction topology** | Who interacts with whom | Neighbors in space, network links, broadcast channels |
| **Scheduler** | Controls the order and timing of agent actions | Synchronous, random-order, or event-driven activation |
| **Observer / metrics** | Data collection and aggregate statistics | Mean waiting time, congestion index, fraction informed |

#### Properties of Agents

- **Autonomy**: agents decide without central control.
- **Reactivity**: agents perceive the environment and respond.
- **Pro-activeness**: agents pursue goals and initiate actions.
- **Social ability**: agents communicate and negotiate (for example, with the Contract Net Protocol).
- **Learning / adaptation** (optional): agents change behavior through experience (reinforcement learning, evolutionary updating).
- **Bounded rationality**: agents act on local, partial information and simple heuristics, not global optimization.

#### Agent Architectures

| Architecture | Description | Use |
| --- | --- | --- |
| **Reactive (stimulus-response)** | Direct mapping from percepts to actions | Swarm and flocking behavior, collision avoidance |
| **State-machine / statechart** | Discrete states with transitions triggered by events or timers | Machine or worker behavior with modes |
| **BDI (Belief-Desire-Intention)** | Agent holds beliefs, selects desires and commits to intentions | Cognitive and deliberative agents, planning |
| **Utility-based / optimizing** | Agent maximizes a utility function over options | Economic agents, bidding |
| **Learning agents** | Policy updated from experience (for example Q-learning) | Adaptive dispatching and routing |
| **Hybrid layered** | Reactive layer plus deliberative layer | Autonomous vehicles and robots |

#### Time Advance and Scheduling

| Approach | Description | Remarks |
| --- | --- | --- |
| **Time-stepped (synchronous)** | All agents update every step $\Delta t$ | Simple; sensitive to step size and update order |
| **Time-stepped, random activation** | Agent order shuffled each step | Avoids systematic order artifacts |
| **Event-driven (discrete event)** | Agents schedule their own future events | Efficient when activity is sparse; combines naturally with DES |
| **Hybrid** | Continuous physical motion between decision events | Used for robots and vehicles |

Update order and synchronization can change results, so the scheduling choice should be documented and tested for sensitivity.

#### Interaction Structures

| Topology | Description | Typical use |
| --- | --- | --- |
| **Grid / lattice** (Moore or von Neumann neighborhood) | Discrete cells | Cellular-automaton-style models |
| **Continuous 2D/3D space** | Real-valued coordinates, distance-based perception | Robot, vehicle, and crowd models |
| **Network / graph** | Nodes and links (random, small-world, scale-free) | Communication networks, supply networks, contagion |
| **GIS / road graph** | Geographic layers | Logistics and traffic |
| **Well-mixed (no space)** | Random pairing | Baseline models and comparison |

#### Emergence

**Emergent** behavior is system-level structure not explicitly coded into any agent rule. Classic examples:

- **Schelling segregation:** mild individual preferences produce strong global clustering.
- **Boids (flocking):** three local rules (separation, alignment, cohesion) produce coordinated group motion.
- **Traffic jams:** phantom jams from local driver reactions without any bottleneck.
- **Decentralized scheduling:** consistent global throughput from local bidding between machines and jobs.

### ABM Worked Example 1: Schelling-Type Self-Organization (Mesa-Style Python)

Agents of two types live on a grid. Each agent is **unhappy** if the fraction of same-type neighbors is below a **tolerance threshold**, and unhappy agents move to a random empty cell. The example shows emergence: mild preferences create strong clustering. It is analogous to self-organizing assignment problems in decentralized production systems.

```python
import random
import statistics

def schelling(size=40, density=0.8, threshold=0.35, steps=60, seed=0):
    rnd = random.Random(seed)
    cells = [(i, j) for i in range(size) for j in range(size)]
    grid = {}
    for c in cells:
        r = rnd.random()
        if r < density / 2:
            grid[c] = 0
        elif r < density:
            grid[c] = 1
    empties = set(c for c in cells if c not in grid)

    def neighbors(c):
        i, j = c
        for di in (-1, 0, 1):
            for dj in (-1, 0, 1):
                if (di or dj):
                    n = ((i + di) % size, (j + dj) % size)   # torus
                    if n in grid:
                        yield n

    def same_fraction(c):
        ns = list(neighbors(c))
        if not ns:
            return 1.0
        return sum(grid[n] == grid[c] for n in ns) / len(ns)

    history = []
    for _ in range(steps):
        agents = list(grid)
        rnd.shuffle(agents)                    # random activation order
        moved = 0
        for a in agents:
            if same_fraction(a) < threshold:
                dest = rnd.choice(tuple(empties))
                grid[dest] = grid.pop(a)
                empties.add(a)
                empties.discard(dest)
                moved += 1
        history.append(statistics.mean(same_fraction(a) for a in grid))
        if moved == 0:
            break
    return history

for th in (0.2, 0.35, 0.5):
    h = schelling(threshold=th)
    print(f"threshold={th:.2f}: mean same-type neighbor fraction {h[0]:.2f} -> {h[-1]:.2f}")
```

**Output**

The script prints the average same-type neighbor fraction at the beginning and at the end of the run for several tolerance thresholds. With a threshold well below 0.5, the final segregation level is expected to exceed what a single agent's preference requires, which is the emergent effect. Exact values depend on the random seed, grid size, and density. Results should be summarized over multiple replications, as each run is one stochastic sample.

### ABM Worked Example 2: Decentralized Task Allocation Among AGVs (Contract-Net Style)

Transport tasks appear at stations. Idle AGV agents bid for tasks based on distance, and the task goes to the lowest bid. No central scheduler exists.

```python
import math
import random
import statistics

class AGV:
    def __init__(self, uid, pos):
        self.uid, self.pos, self.busy_until = uid, pos, 0.0
        self.travelled = 0.0

def dist(a, b):
    return math.hypot(a[0] - b[0], a[1] - b[1])

def simulate(n_agv, seed, n_tasks=500, speed=1.0, arrival_rate=0.15):
    rnd = random.Random(seed)
    agvs = [AGV(i, (rnd.uniform(0, 100), rnd.uniform(0, 100))) for i in range(n_agv)]
    t, waits = 0.0, []
    for _ in range(n_tasks):
        t += rnd.expovariate(arrival_rate)                  # task arrival time
        src = (rnd.uniform(0, 100), rnd.uniform(0, 100))
        dst = (rnd.uniform(0, 100), rnd.uniform(0, 100))
        # Contract-net: every AGV computes a bid = estimated time until it can pick up
        bids = []
        for a in agvs:
            ready = max(t, a.busy_until)
            bids.append((ready + dist(a.pos, src) / speed, a))
        pickup_time, winner = min(bids, key=lambda b: b[0]) # award to best bid
        waits.append(pickup_time - t)
        leg = dist(winner.pos, src) + dist(src, dst)
        winner.travelled += leg
        winner.busy_until = pickup_time + dist(src, dst) / speed
        winner.pos = dst
    return statistics.mean(waits)

for n in (2, 3, 4, 6, 8):
    w = [simulate(n, s) for s in range(20)]
    print(f"{n} AGVs: mean wait to pickup = {statistics.mean(w):7.2f} "
          f"+/- {1.96 * statistics.stdev(w) / len(w) ** 0.5:5.2f}")
```

**Output**

Mean pickup waiting time is expected to fall as fleet size rises, with strongly diminishing returns once there are enough agents to cover demand. With too few AGVs, the system is overloaded and waiting times grow without bound over the run. The intervals are approximate 95% half-widths over 20 replications (normal approximation). The model ignores collisions, battery limits, and path congestion, so it is a conceptual illustration of decentralized allocation, not a validated fleet-sizing study.

### Designing and Building an ABM

```mermaid
flowchart TD
    A["Define purpose and questions"] --> B["Select entities, scales, and environment"]
    B --> C["Specify agent attributes, rules, and interactions (ODD protocol)"]
    C --> D["Choose scheduling and time advance"]
    D --> E["Implement model and observers"]
    E --> F["Verify: unit tests, extreme-case checks, replication of simple known results"]
    F --> G["Calibrate parameters against data"]
    G --> H["Validate: patterns at multiple levels, out-of-sample data"]
    H --> I{"Adequate for purpose?"}
    I -->|No| C
    I -->|Yes| J["Experiments: replications, sensitivity analysis, scenarios"]
    J --> K["Report with ODD documentation and uncertainty"]
```

The **ODD protocol** (Overview, Design concepts, Details) is the standard way to document an agent-based model so it can be reproduced and reviewed. It records purpose, entities and state variables, process overview and scheduling, design concepts (emergence, adaptation, learning, sensing, interaction, stochasticity, observation), initialization, input data, and submodels.

### Model Calibration, Validation, and Analysis

| Task | System Dynamics | Agent-Based |
| --- | --- | --- |
| **Verification** | Unit consistency, dimension checks, extreme-condition tests, conservation of stocks, integration-step convergence | Unit tests of agent rules, extreme-condition tests, replication of simple analytic cases, random-seed reproducibility |
| **Calibration** | Fit parameters to aggregate time series (least squares, maximum likelihood, Kalman-type estimation) | Approximate Bayesian Computation, simulated method of moments, surrogate-assisted optimization, history matching |
| **Validation** | Behavior reproduction, structure tests (boundary adequacy, parameter plausibility), policy-test response | **Pattern-oriented modeling**: reproduce several independent patterns at different scales; face validation; out-of-sample prediction |
| **Sensitivity analysis** | One-at-a-time, Monte Carlo, Latin hypercube; Morris screening | Global methods: Sobol indices, Latin hypercube sampling, Morris screening, with replications per design point |
| **Uncertainty** | Parameter uncertainty propagation | Parameter uncertainty plus intrinsic stochastic variation |

**Replications and output statistics for ABM.** Because ABM is stochastic, report means and confidence intervals over independent replications:

$$\bar Y\;\pm\;t_{n-1,\,1-\alpha/2}\,\frac{S}{\sqrt n}$$

The required number of replications depends on output variance. One check is whether the running mean and variance of key outputs have stabilized as $n$ grows.

**Sobol first-order sensitivity index** for input $X_i$ and output $Y$:

$$S_i=\frac{\operatorname{Var}\big(E[Y\mid X_i]\big)}{\operatorname{Var}(Y)}$$

It quantifies the fraction of output variance attributable to $X_i$ alone, while total-order indices also capture interactions.

### Hybrid and Multi-Method Simulation

| Combination | Pattern | Industry 4.0 example |
| --- | --- | --- |
| **SD plus ABM** | Agents act on aggregate SD state; aggregate variables computed from agent populations | Customers (agents) buy products; production capacity and inventory (SD) respond; market share emerges |
| **ABM plus DES** | Agents as decision-makers wrapped around discrete-event material flow | Autonomous AGV agents in a DES-modeled factory |
| **SD plus DES** | Strategic aggregate dynamics with detailed operational flow | Capacity investment policy (SD) driving a DES factory model |
| **ABM plus physics** | Agents with physical bodies simulated by multibody or robotics engines | Robot swarms in a physics simulator |
| **ABM / SD plus ML or optimization** | Learned agent policies; calibration and policy search | Reinforcement-learning agents trained in simulation |

#### Co-Simulation Considerations

**Refresher.** *Co-simulation* couples separately developed simulators that exchange data at communication points under a master algorithm. The **Functional Mock-up Interface (FMI)** packages a model as an **FMU** with declared inputs and outputs. **HLA (High Level Architecture, IEEE 1516)** is a standard for distributed simulation federations that is common in defense and increasingly in manufacturing simulation.

- **SD as an FMU.** SD models are ODE systems and map naturally to FMI co-simulation, with stocks as continuous states and inputs and outputs at the interface. Exported SD models are often compatible with Modelica-style or FMI tools. Support depends on the tool.
- **ABM as an FMU or federate.** Agent models are discrete, stochastic, and time-stepped or event-driven. They are exposed through an FMU or wrapper with step-wise `doStep` semantics, or through HLA/DEVS-style event exchange. Results depend on random-seed management, so each co-simulation run should fix and record seeds.
- **Time-scale separation.** SD often operates over months or years while physical models work in milliseconds. Co-simulation couples them either hierarchically (aggregate outputs from fast models feed slow models) or via multi-rate stepping.
- **Aggregation and disaggregation.** Passing information from agents to SD requires aggregation (for example, counting agents per state). The reverse direction requires disaggregation (for example, assigning a population-level rate to individual agent decisions), which must be chosen carefully to preserve conservation.
- **Determinism and reproducibility.** Stochastic ABM components require controlled random streams for repeatable co-simulation experiments.

```mermaid
flowchart LR
    M["Co-simulation master"] <--> SDM["SD model (FMU): demand, capacity, inventory policy"]
    M <--> ABM["ABM (federate or FMU): AGV, worker, customer agents"]
    M <--> DES["Factory DES: material flow"]
    M <--> PHY["Physical models: robot cell, thermal, energy"]
    SDM -->|"aggregate demand, targets"| ABM
    ABM -->|"agent counts, decisions"| SDM
    ABM -->|"dispatch commands"| DES
    DES -->|"throughput, queue states"| SDM
    PHY -->|"cycle times, power"| DES
```

### Digital Twin and Cyber-Physical Applications

| Application | Paradigm | Role |
| --- | --- | --- |
| **Decentralized production control** | ABM | Machine and product agents negotiate; evaluated in simulation before deployment on a multi-agent system (MAS) |
| **Supply-chain resilience** | SD plus ABM | Disruption propagation, inventory buffers, and ordering policies |
| **Workforce and skills** | SD | Training, attrition, and automation adoption dynamics |
| **Human-robot collaboration** | ABM | Worker behavior (fatigue, trust) and robot response |
| **Predictive-maintenance policy** | SD or ABM | Backlog dynamics, spare parts, and failure-prediction feedback |
| **Smart-grid and energy** | ABM | Prosumers, storage, and demand response with price signals |
| **Cyber-security** | ABM | Attack propagation and defense strategies across a device network |
| **Data-driven twin updates** | Both | Parameter re-estimation from streaming data; state initialization from the live system |

For a **digital twin**, the model should be **initialized from observed state** (current agent positions, inventory levels) and **recalibrated** as new data arrive, with validity monitoring that compares predictions to outcomes.

### Tools and Libraries

| Tool / Library | Paradigm | Notes |
| --- | --- | --- |
| AnyLogic | SD, ABM, DES (multi-method) | Commercial; common for hybrid industrial models |
| Vensim, Stella/iThink, Powersim | SD | Commercial SD tools; CLD and stock-flow editors |
| Insight Maker | SD, ABM | Browser-based; open-access |
| PySD | SD | Python library that translates Vensim and XMILE models; integrates with data-science workflows |
| BPTK-Py | SD, ABM | Python framework for SD and agent-based simulation |
| SciPy `solve_ivp`, Modelica tools | SD (as ODE) | Generic ODE integration; Modelica for equation-based coupling |
| NetLogo | ABM | Education and research; simple language; GUI |
| Mesa | ABM | Python framework with grids, networks, and data collection |
| Repast (Simphony, HPC), GAMA, MASON | ABM | Java- and C++-based frameworks; HPC variants for large populations |
| JADE, SPADE, JaCaMo | Multi-agent systems | Agent platforms with communication protocols; used for real MAS deployment as well as simulation |
| FMI tooling (FMPy, OpenModelica) | Co-simulation | Packaging and coupling of SD and ABM components |
| SALib, Optuna, pyabc | Analysis | Sensitivity analysis, optimization, approximate Bayesian calibration |

Feature sets and APIs evolve across versions, so consult each tool's documentation.

### Choosing Between SD, ABM, and Hybrids

| Question | Suggests |
| --- | --- |
| Is the main concern aggregate trends and feedback structure over a long horizon? | SD |
| Does behavior depend on heterogeneity among individuals or on spatial and network structure? | ABM |
| Is individual-level data available for calibration? | ABM becomes practical |
| Is only aggregate time-series data available? | SD |
| Do you need many fast what-if runs for strategy exploration? | SD (low cost) or a metamodel of ABM |
| Is individual decision logic going to be deployed in a real multi-agent control system? | ABM or MAS platform |
| Do aggregate variables strongly shape individual decisions and vice versa? | Hybrid SD plus ABM |

When agent heterogeneity is low and populations are large and well-mixed, an ABM often converges to the behavior of the corresponding SD (mean-field) model. This is a useful **cross-validation** technique: compare the ABM with its aggregate ODE counterpart in a homogeneous setting.

### Common Pitfalls

- **Choosing the paradigm by tool familiarity** instead of by the question being asked.
- **Overly detailed ABMs** whose many parameters cannot be calibrated, so results are unfalsifiable.
- **Single-run ABM conclusions**: one stochastic run is not evidence. Use replications and confidence intervals.
- **Ignoring update-order and scheduling artifacts** in time-stepped ABMs.
- **Treating emergence as proof**: reproducing one aggregate pattern does not validate the mechanisms. Use multiple patterns and structural checks.
- **Too coarse SD time step** or ignoring step-size convergence, which distorts oscillations and delays.
- **Omitting delays** or modeling them as instantaneous, which removes the oscillatory behavior that drives many real problems.
- **Unclear model boundary** in SD: excluding feedback loops that actually influence the studied variable.
- **Dimensional and unit inconsistencies** in SD equations.
- **Negative stocks** from unconstrained outflows, which violate physical conservation.
- **Non-reproducible runs** from unrecorded random seeds, versions, or parameter files.
- **Co-simulation without clear aggregation and disaggregation rules**, which breaks conservation across the SD-ABM interface.

**Conclusion**

System Dynamics and Agent-Based Simulation provide complementary lenses on complex socio-technical and cyber-physical systems. SD captures aggregate feedback, delays, and nonlinearity with compact, fast, and analyzable models, while ABM captures heterogeneity, local interaction, and emergent behavior from the bottom up. Reliable use of both rests on:

- **Fit-for-purpose paradigm choice**: SD for aggregate feedback policy questions, ABM for individual-level interaction questions, and hybrids when both scales matter.
- **Disciplined model building**: clear boundaries, documented assumptions (such as the ODD protocol for ABM), and unit and structure checks.
- **Statistical rigor**: numerical convergence for SD, and replications, confidence intervals, and global sensitivity analysis for ABM.
- **Calibration and validation** that go beyond matching a single output curve to testing mechanisms and patterns across scales.
- **CPS integration**: coupling SD and ABM components with DES, physical models, and live data through co-simulation and digital twin architectures, with controlled time scales, aggregation rules, and random seeds.

**Related Topics**

- Causal loop diagrams, stock-and-flow modeling, and loop dominance analysis
- Supply-chain dynamics and the bullwhip effect
- Control-theoretic analysis of SD models (linearization, eigenvalues, transfer functions)
- Multi-agent systems: FIPA protocols, Contract Net, BDI agents, and holonic manufacturing
- Reinforcement learning and multi-agent reinforcement learning in simulation
- Pattern-oriented modeling and the ODD protocol
- Calibration methods: Approximate Bayesian Computation and surrogate-assisted calibration
- Global sensitivity analysis: Sobol, Morris, and variance-based methods
- Network science for agent interaction topologies
- Multi-method simulation (SD, ABM, DES) and HLA/FMI-based federation
- Large-scale and parallel agent-based simulation on HPC and GPU
- Digital twin synchronization, state estimation, and model validity monitoring
- Human factors and behavioral modeling in human-robot collaboration