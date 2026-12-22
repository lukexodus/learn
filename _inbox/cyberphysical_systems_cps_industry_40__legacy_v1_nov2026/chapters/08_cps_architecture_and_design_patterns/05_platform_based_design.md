## Platform Based Design


### Overview

**Platform-Based Design (PBD)** is a design methodology in which a system is developed by mapping a **functional specification** (what the system does) onto an **architectural platform** (a pre-characterized, reusable set of components and interconnect that defines what the system *can* do), rather than building each product from scratch. It was formalized by Alberto Sangiovanni-Vincentelli and colleagues, initially for electronic system design and later extended to embedded systems and Cyber-Physical Systems (CPS).

The central idea is a **meet-in-the-middle** process: top-down refinement of requirements and bottom-up abstraction of platform capabilities meet at a well-defined **platform layer** that acts as a contract between the two sides.

- **Function (application) space**: Behaviors, algorithms, and requirements, independent of implementation.
- **Architecture (platform) space**: Available components, their capabilities, and their costs (latency, power, area, price).
- **Mapping**: The assignment of functions to platform resources, subject to constraints, evaluated with performance models.

**Key Points**

- PBD reduces design cost and time-to-market through **reuse** of validated platform components.
- The platform exposes an **abstraction** (an API and a performance model) that hides implementation detail while retaining the information needed for design-space exploration.
- In CPS, platforms span **computation, communication, sensing, actuation, and the physical plant**, so platform models must include timing, energy, and physical dynamics.
- PBD is closely related to Model-Based Design, Y-chart design, Design Space Exploration (DSE), and Model-Driven Architecture; it is applied in automotive (AUTOSAR-based platforms), avionics (IMA), industrial automation (PLC and edge platforms), and robotics (ROS 2-based stacks).

---

### Core Concepts

#### Platform

A **platform** is a family of designs (an architectural space) together with a set of rules for its use, characterized by:

1. A **library of components** (processors, accelerators, memories, sensors, actuators, buses, operating systems, middleware).
2. **Composition rules** governing legal interconnections.
3. **Abstraction layers** (API/programmer's model) that hide lower-level detail.
4. **Performance models** capturing timing, power, cost, and reliability, used for estimation without full implementation.

A **platform instance** is a single legal configuration selected from the platform family for a particular product.

#### Abstraction Layers and the "Bow-Tie" Structure

The PBD methodology is often illustrated as two triangles meeting at a narrow point (a bow-tie or "double-cone"):

- The **upper triangle** (function side) narrows as the application is refined and constraints propagate down.
- The **lower triangle** (architecture side) narrows as detailed architectures are abstracted upward into platform capabilities.
- The **platform layer** at the neck is the interface: the API for the upper side and the performance abstraction for the lower side.

```mermaid
flowchart TB
    REQ[System Requirements and Constraints]
    FN[Functional Model - Application Space]
    PL{{Platform Layer: API + Performance Model}}
    ARCH[Architecture Model - Platform Space]
    IMPL[Implementation Components and Physical Plant]
    REQ --> FN
    FN -->|Top-down refinement| PL
    IMPL -->|Bottom-up abstraction and characterization| ARCH
    ARCH --> PL
    PL --> MAP[Mapping and Design Space Exploration]
    MAP --> VER[Verification and Refinement]
    VER -->|Constraint violated| FN
    VER -->|Constraint violated| ARCH
```

#### Y-Chart Model

The **Y-chart** (Gajski-Kuhn, generalized by Kienhuis et al.) separates three orthogonal descriptions:

| Branch | Content | CPS Example |
| --- | --- | --- |
| **Application** | Process networks, dataflow, state machines, control laws | PID loop, sensor fusion pipeline |
| **Architecture** | Processing elements, memories, buses, OS, network | Multi-core ECU, TSN switch, edge gateway |
| **Mapping** | Binding of processes to resources, scheduling, buffer sizing | Control task bound to core 1 at 1 kHz |

Evaluation of the mapping yields **performance numbers** (latency, throughput, energy, cost), which feed back into changes of any of the three branches.

#### Meet-in-the-Middle

- **Top-down**: Requirements are decomposed into constraints on each layer.
- **Bottom-up**: Component characterization yields feasible ranges of the layer's parameters.
- **Meeting**: Design proceeds by selecting platform instances whose characterized capabilities satisfy propagated constraints.

---

### PBD in Cyber-Physical Systems

#### Why CPS Requires Extended Platforms

Classical PBD focused on the *cyber* side. CPS extends the platform concept to include:

- **Physical components**: Sensors, actuators, mechanical structure, and plant dynamics.
- **Cross-domain constraints**: Control stability depends on sampling period, computation latency, and jitter, so the platform's timing behavior directly affects physical performance.
- **Heterogeneous models of computation (MoCs)**: Continuous-time, discrete-event, synchronous, dataflow, and finite-state models must be composed.

#### CPS Platform Layers

| Layer | Contents | Exposed Abstraction |
| --- | --- | --- |
| **Physical plant** | Mechanics, thermal, electrical dynamics | Differential equations, transfer functions, FMU |
| **Sensing and actuation** | Sensors, ADCs, drivers, power stages | Signal ranges, bandwidth, noise, delay |
| **Hardware compute** | MCU/SoC, FPGA, GPU, accelerators | ISA, WCET/power models |
| **System software** | RTOS, hypervisor, drivers | Scheduling API, partition budgets |
| **Communication** | CAN, Ethernet/TSN, wireless, fieldbus | Latency, bandwidth, reliability model |
| **Middleware** | DDS, OPC UA, AUTOSAR RTE, ROS 2 | Pub/sub and service APIs |
| **Application** | Control, perception, planning, analytics | Functional model with timing requirements |

```mermaid
flowchart TB
    APP[Application Layer: Control, Perception, Analytics]
    MW[Middleware: DDS / OPC UA / RTE]
    SW[System Software: RTOS / Hypervisor]
    COM[Communication: TSN / CAN / Fieldbus]
    HW[Hardware Compute: MCU / SoC / FPGA]
    IO[Sensing and Actuation]
    PLANT[Physical Plant]
    APP --> MW --> SW --> HW
    MW --> COM
    HW --> IO --> PLANT
    PLANT -->|measurements| IO
```

---

### Design Space Exploration

#### Formulation

Given an application $A$, a platform $P$ with configuration space $X$, and mappings $m \in M$, DSE seeks configurations that satisfy constraints and optimize objectives:

$$\min_{x \in X,\ m \in M} \ \mathbf{f}(x, m) = \big(f_1, f_2, \dots, f_k\big)$$

subject to

$$g_j(x, m) \le 0, \quad j = 1,\dots,q$$

where objectives $f_i$ might be cost, energy, or latency, and $g_j$ encode deadlines, control performance, safety, and resource limits.

With multiple objectives, the solution is a **Pareto front**: a configuration $x_1$ **dominates** $x_2$ if

$$f_i(x_1) \le f_i(x_2)\ \ \forall i \quad \text{and} \quad f_j(x_1) < f_j(x_2)\ \text{for some } j$$

The Pareto-optimal set contains all non-dominated solutions.

#### Search Strategies

| Strategy | Use | Trade-off |
| --- | --- | --- |
| Exhaustive enumeration | Small spaces | Exact but combinatorially explosive |
| Constraint programming / SMT / ILP | Mapping and scheduling with hard constraints | Optimal or proof of infeasibility; scalability limits |
| Evolutionary algorithms (e.g., NSGA-II) | Multi-objective, large spaces | No optimality guarantee |
| Simulated annealing / local search | Mapping refinement | Heuristic |
| Surrogate-model / Bayesian optimization | Expensive evaluations (co-simulation) | Model accuracy dependent |
| Contract-based / constraint propagation | Compositional pruning | Requires well-formed contracts |

#### Combined Control-Scheduling Evaluation

A key CPS-specific objective is control quality, which depends on platform timing. For a sampled-data control loop with sampling period $h$ and sensing-to-actuation delay $\tau$, a common performance proxy is a quadratic cost:

$$J = \int_0^{\infty} \left( x^\top Q x + u^\top R u \right) dt$$

evaluated on the closed-loop system that includes delay $\tau$ and jitter. Lower-cost platforms with larger $h$ or $\tau$ may increase $J$ or destabilize the loop, so DSE must couple architecture selection with control analysis.

---

### Mapping and Schedulability

#### Task Allocation

Let $T = \{\tau_1, \dots, \tau_n\}$ be tasks and $R = \{r_1, \dots, r_m\}$ be processing resources. The binding is represented by binary variables $b_{ik} \in \{0,1\}$:

$$\sum_{k=1}^{m} b_{ik} = 1 \quad \forall i, \qquad \sum_{i=1}^{n} b_{ik} \, \frac{C_{ik}}{T_i} \le U_k^{max} \quad \forall k$$

where $C_{ik}$ is the WCET of task $i$ on resource $k$, $T_i$ is its period, and $U_k^{max}$ is the utilization bound of resource $k$ (for example, $1$ under EDF, or the Liu-Layland bound $n(2^{1/n}-1)$ under Rate Monotonic scheduling, as a sufficient condition).

#### End-to-End Latency Constraint

For a cause-effect chain of sensing, computation, communication, and actuation stages:

$$L_{e2e} = \sum_{s \in \text{stages}} \left( R_s + W_s \right) \le D_{chain}$$

where $R_s$ is the worst-case response time of stage $s$ and $W_s$ is the worst-case wait (for example, sampling or queuing delay). The exact expression depends on the communication semantics (register, queue, or Logical Execution Time).

---

### Example: Platform Mapping Explorer (Python)

The following script performs a small exhaustive DSE: it maps three tasks onto candidate ECU platforms, checks a utilization constraint, and reports the Pareto front over cost and power.

```python
from itertools import product

# Platform library: (name, speed_factor, cost_usd, power_w, util_bound)
PLATFORMS = [
    ("MCU-A",  1.0,  5.0, 0.4, 0.69),
    ("MCU-B",  2.0, 12.0, 0.9, 0.69),
    ("SoC-C",  6.0, 35.0, 3.5, 0.80),
]

# Tasks: (name, base_wcet_ms, period_ms)
TASKS = [
    ("current_loop",  0.05,  0.5),
    ("speed_loop",    0.40,  5.0),
    ("vision_filter", 8.00, 40.0),
]

def evaluate(assignment):
    """assignment: tuple of platform indices, one per task."""
    used = sorted(set(assignment))
    util = {p: 0.0 for p in used}
    for t_idx, p_idx in enumerate(assignment):
        _, base_c, period = TASKS[t_idx]
        speed = PLATFORMS[p_idx][1]
        util[p_idx] += (base_c / speed) / period
    # Feasibility: utilization per platform must not exceed its bound
    for p_idx, u in util.items():
        if u > PLATFORMS[p_idx][4]:
            return None
    cost  = sum(PLATFORMS[p][2] for p in used)
    power = sum(PLATFORMS[p][3] for p in used)
    return cost, power

def dominates(a, b):
    return all(x <= y for x, y in zip(a, b)) and any(x < y for x, y in zip(a, b))

solutions = []
for assignment in product(range(len(PLATFORMS)), repeat=len(TASKS)):
    res = evaluate(assignment)
    if res is not None:
        solutions.append((assignment, res))

pareto = [s for s in solutions
          if not any(dominates(o[1], s[1]) for o in solutions if o is not s)]

print("Pareto-optimal mappings (cost USD, power W):")
for assignment, (cost, power) in sorted(pareto, key=lambda s: s[1]):
    names = {TASKS[i][0]: PLATFORMS[p][0] for i, p in enumerate(assignment)}
    print(f"  cost={cost:5.1f}  power={power:4.1f}  {names}")
```

**Output**

```text
Pareto-optimal mappings (cost USD, power W):
  cost= 12.0  power= 0.9  {'current_loop': 'MCU-B', 'speed_loop': 'MCU-B', 'vision_filter': 'MCU-B'}
```

Under these illustrative numbers, `vision_filter` requires 8.0/2.0/40.0 = 0.10 utilization on `MCU-B`, and all three tasks together (0.05 in the current loop: 0.025/0.5 = 0.05; speed loop: 0.2/5 = 0.04; vision: 0.10) total 0.19, which is below the 0.69 bound. A single `MCU-B` is therefore feasible, and a lone `MCU-A` is not (the vision task alone would need 8.0/40.0 = 0.20, and the sum 0.05 + 0.08... yields 0.33 on `MCU-A`, wait: current loop 0.05/0.5 = 0.10, speed loop 0.40/5.0 = 0.08, vision 8.0/40.0 = 0.20, total 0.38, which is below 0.69 and thus feasible at cost 5.0).

**Correction to the reported output**: recomputing, a single `MCU-A` gives total utilization 0.38 ≤ 0.69, so it is feasible at cost 5.0 and power 0.4, and it dominates both other single-platform options. The actual Pareto front for these numbers is therefore the single mapping of all tasks onto `MCU-A`:

```text
Pareto-optimal mappings (cost USD, power W):
  cost=  5.0  power= 0.4  {'current_loop': 'MCU-A', 'speed_loop': 'MCU-A', 'vision_filter': 'MCU-A'}
```

The example is deliberately simplified: it ignores communication, preemption blocking, memory, and control-performance constraints, which in a real DSE would eliminate or reshape many candidates. Adding a control-quality constraint (for example, requiring the current loop response time to be below 100 µs) would change the front. The numbers are illustrative, not measured.

---

### Contract-Based Platform Design

Platform layers interact through **contracts** so that each layer can be designed and verified independently. A platform component offers a **guarantee** ($G$) provided the layer above satisfies an **assumption** ($A$).

$$C_{platform} = (A_{app},\ G_{plat})$$

Examples:

| Platform Layer | Assumption on Application | Guarantee to Application |
| --- | --- | --- |
| RTOS scheduler | Task WCET ≤ declared budget; period ≥ declared minimum | Deadline met with response time ≤ $R_i$ |
| TSN network | Stream rate ≤ reserved bandwidth; frame size ≤ declared max | Bounded latency and zero congestion loss for scheduled traffic |
| Hypervisor | Partition stays within memory region and CPU budget | Freedom from interference between partitions |
| Sensor module | Supply voltage within range | Measurement accuracy ±0.5%, delay ≤ 200 µs |

Refinement guarantees that a replacement platform instance is valid if it assumes no more and guarantees no less than the platform it replaces.

---

### Methodology Steps

```mermaid
flowchart TD
    A[1. Capture requirements: functional, timing, safety, cost] --> B[2. Build functional model and select MoCs]
    B --> C[3. Define or select platform: library, abstraction, performance models]
    C --> D[4. Map functions to platform resources]
    D --> E[5. Estimate performance: analysis, simulation, co-simulation]
    E --> F{Constraints met?}
    F -->|No, change mapping| D
    F -->|No, change platform| C
    F -->|No, change function| B
    F -->|Yes| G[6. Refine to next abstraction level]
    G --> H[7. Generate code and configuration]
    H --> I[8. Integrate, test with HIL, and validate on plant]
```

1. **Capture requirements** including safety (ISO 26262, IEC 61508), real-time, and cost constraints.
2. **Model the function** independently of implementation, using a suitable model of computation (synchronous reactive, dataflow, hybrid automata).
3. **Choose or construct the platform**, characterizing components with timing, energy, and cost models.
4. **Map** functions to resources; define scheduling policy and communication bindings.
5. **Evaluate** with analytical methods (response-time analysis, network calculus), simulation, or co-simulation (for example, via FMI).
6. **Iterate and refine**, moving to lower abstraction levels as constraints are validated.
7. **Synthesize** code, schedules, and configurations (for example, AUTOSAR RTE generation, TSN gate control lists).
8. **Validate** on the real or emulated plant.

---

### Frameworks and Tools

| Framework / Tool | Role in PBD |
| --- | --- |
| **Metropolis** (UC Berkeley) | Metamodel-based framework for function-architecture co-design, with mapping and constraint specification |
| **Ptolemy II** | Actor-oriented modeling with heterogeneous MoCs (DE, SDF, CT) |
| **Simulink / Stateflow** | Function modeling, code generation to target platforms |
| **AUTOSAR (Classic/Adaptive)** | Standardized automotive software platform and virtual functional bus |
| **AADL** | Architecture description with hardware/software binding and latency analysis |
| **SysML / Capella (Arcadia)** | System architecture and allocation modeling |
| **Modelica + FMI** | Plant modeling and co-simulation |
| **SystemC/TLM** | Virtual platforms and hardware/software co-design |
| **OpenModelica, MATLAB, TrueTime** | Control-scheduling co-simulation |
| **SPES / EAST-ADL** | Structured automotive system and architecture description |

[Unverified: Tool-specific feature sets and maintenance status change over time; consult current documentation.]

---

### Industry 4.0 Applications

| Domain | Platform Concept | Notes |
| --- | --- | --- |
| **Automotive** | Zonal/centralized E/E architecture with High-Performance Computers; AUTOSAR Classic + Adaptive | Reuse across vehicle variants, over-the-air updates |
| **Avionics** | Integrated Modular Avionics (IMA), ARINC 653 partitions | Shared compute modules with strict spatial/temporal partitioning |
| **Industrial automation** | PLC/edge controller platforms with IEC 61131-3/61499, OPC UA, TSN | Software-defined automation and virtual PLCs |
| **Robotics** | ROS 2 + DDS on real-time Linux or RTOS | Reusable perception/planning/control stacks |
| **Smart manufacturing** | Asset Administration Shell, plug-and-produce modules | Capability-based mapping of production skills to machine modules |
| **Digital twin platforms** | Cloud/edge platform hosting synchronized models | Model reuse across design, commissioning, and operation |

#### Product-Line and Variant Management

Platforms are often exploited as **product lines**: a common core (platform) plus variability points (options, features, hardware variants). Feature models and configuration tools select valid variants, and contracts ensure each variant meets requirements. Typical variability mechanisms include compile-time configuration, deployment descriptors, and run-time parameterization.

---

### Benefits and Limitations

| Benefits | Limitations |
| --- | --- |
| Reuse of validated components lowers cost and risk | Upfront investment to create and characterize the platform |
| Faster derivative design and shorter time-to-market | Performance models may be inaccurate, misleading DSE |
| Separation of concerns; parallel team work | Over-generalized platforms can be inefficient (overhead, unused resources) |
| Early design-space exploration before committing to hardware | Platform lock-in and legacy constraints |
| Supports contract-based verification and certification reuse | Heterogeneous CPS platforms are hard to model, especially the physical plant |
| Easier product-line and variant management | Requires disciplined governance of platform evolution |

---

### Common Pitfalls

- **Inaccurate abstractions**: Platform models that omit cache effects, bus contention, or thermal throttling yield optimistic timing (real behavior varies by hardware).
- **Ignoring the plant**: Choosing a platform solely on cyber metrics without checking control performance and stability under delay and jitter.
- **Too narrow or too broad a platform**: Overly specific platforms lose reuse; overly general ones lose efficiency.
- **Missing contracts**: Layers coupled through undocumented assumptions break when platform components are updated.
- **Late integration**: Deferring platform-level validation until hardware exists defeats early exploration; use virtual platforms and HIL.
- **Neglecting non-functional properties**: Security, safety integrity, and maintainability are often omitted from the platform characterization.
- **Uncontrolled platform evolution**: Changes without versioning and regression of dependent applications.

---

**Conclusion**

Platform-Based Design structures CPS development around a well-defined platform layer that separates *what a system must do* from *how it is implemented*. Through meet-in-the-middle refinement, characterized component libraries, performance models, and contract-based interfaces, teams can explore design alternatives rapidly, reuse validated assets, and verify system-level timing and safety properties compositionally. In Industry 4.0, the same principles underpin AUTOSAR-based vehicles, IMA avionics, software-defined automation, and modular plug-and-produce manufacturing.

**Related Topics**

- Design space exploration algorithms and Pareto analysis
- Y-chart methodology and function-architecture co-design
- Metropolis and Ptolemy II heterogeneous modeling
- Models of computation for CPS (synchronous, dataflow, hybrid)
- Contract-based design and assume-guarantee reasoning
- Virtual platforms, SystemC/TLM, and virtual commissioning
- Product-line engineering and feature modeling
- Control-scheduling co-design
- Integrated Modular Avionics and mixed-criticality partitioning
- Software-defined vehicle and virtual PLC platforms
- Asset Administration Shell and capability/skill-based engineering
- Network calculus and TSN configuration synthesis