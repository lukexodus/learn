## Mass, Power, Latency and Compute Budgets


### Overview

A **resource budget** is a quantified allocation of a limited system resource across the elements that consume it, tracked from early concept through verification. Four budgets dominate the architecture of robots and automation systems:

- **Mass budget**: total mass and its distribution, which drives actuator sizing, battery capacity, structural design, transportability, and safety (kinetic energy).
- **Power and energy budget**: instantaneous power draw and cumulative energy use, which drive battery size, thermal design, runtime, and electrical distribution.
- **Latency budget**: the allocation of an end-to-end time limit (for example sensor-to-actuator reaction time) across processing and communication stages.
- **Compute budget**: allocation of processor cycles, memory, storage, and bandwidth across software functions, subject to timing and safety partitioning constraints.

These budgets are **coupled**. Added compute raises power, which raises battery mass, which raises actuator load and power again. Faster perception lowers latency but raises compute and power. A budget process makes these couplings visible so that trade studies (make versus buy, architecture selection, design space exploration) can be evaluated against consistent numbers.

**Key Points**

- Budgets are allocations against requirements, tracked with explicit margins and updated as design maturity increases.
- Each entry should carry a *maturity-dependent uncertainty*: an estimate is not a measurement, and growth allowances should shrink only as evidence improves.
- Budgets are coupled, so changing one requires re-evaluating the others.
- A budget records *allocation and status*; it does not by itself prove the requirement is met. Verification by test and measurement is still required.

---

### Budgeting Workflow

```mermaid
flowchart TD
    A["Derive budget requirements from mission and ODD"] --> B["Decompose into subsystem allocations"]
    B --> C["Estimate each item: basis of estimate and maturity"]
    C --> D["Apply growth allowance and system margin"]
    D --> E["Roll up and compare to requirement"]
    E --> F{"Within limit with margin?"}
    F -- "No" --> G["Trade study: reduce demand, reallocate, or relax requirement"]
    G --> B
    F -- "Yes" --> H["Baseline and track through design reviews"]
    H --> I["Replace estimates with measurements"]
    I --> J["Update margins, re-verify coupled budgets"]
    J --> E
```

#### Terminology

| Term | Meaning |
| --- | --- |
| Requirement (limit) | Maximum allowed value of the resource |
| Allocation | Portion of the limit assigned to a subsystem or item |
| Current best estimate (CBE) | Best current value for an item, from calculation, analysis, or measurement |
| Maximum expected value (MEV) | CBE plus growth allowance for that item's maturity |
| Contingency / growth allowance | Item-level reserve reflecting estimate uncertainty |
| System margin | Reserve held at system level above MEV, against unknown unknowns and requirement growth |
| Basis of estimate (BOE) | Documented source and method for each value |

The relationship is:

$$\text{MEV}_i = \text{CBE}_i \cdot (1 + g_i), \qquad
\text{Margin} = \frac{\text{Limit} - \sum_i \text{MEV}_i}{\text{Limit}}$$

where $g_i$ is the growth allowance fraction for item $i$. Specific growth percentages and margin thresholds vary by organization, industry, and program phase; the values used below are illustrative, and a project should adopt its own policy.

#### Maturity-Based Growth Allowances

| Maturity of estimate | Typical basis | Illustrative growth $g_i$ |
| --- | --- | --- |
| Concept | Analogy or parametric guess | High (for example 20% to 30%) |
| Preliminary design | Calculation from a model | Moderate (for example 10% to 20%) |
| Detailed design | CAD or circuit-level analysis, vendor datasheet | Lower (for example 5% to 10%) |
| Off-the-shelf, datasheet | Vendor specification | Low, but verify against measurement |
| Measured | Weighed or measured on hardware | Minimal (measurement uncertainty only) |

[Unverified: the percentage ranges above are illustrative conventions; adopt values from your organization's policy or applicable standards.]

---

### Mass Budget

#### Structure

A mass budget is a hierarchical roll-up (system, subsystem, assembly, component) with, for each item: quantity, unit mass, total, growth allowance, MEV, and source.

$$m_{total} = \sum_{i} n_i \, m_i, \qquad
m_{MEV} = \sum_i n_i \, m_i (1 + g_i)$$

Include often-forgotten items: cabling and connectors, fasteners, adhesives, thermal interface material, coatings, fluids, packaging, labeling, and calibration fixtures carried on the robot.

#### Center of Gravity and Inertia

Mass distribution matters as much as total mass for mobile and dynamic systems. The combined center of gravity and inertia about a reference point are:

$$\mathbf{r}_{cg} = \frac{\sum_i m_i \mathbf{r}_i}{\sum_i m_i}, \qquad
\mathbf{I} = \sum_i \left( \mathbf{I}_i + m_i \left( \lVert \mathbf{d}_i \rVert^2 \mathbf{E}_3 - \mathbf{d}_i \mathbf{d}_i^{T} \right) \right)$$

where $\mathbf{d}_i = \mathbf{r}_i - \mathbf{r}_{cg}$, $\mathbf{I}_i$ is the item's own inertia tensor about its center, and $\mathbf{E}_3$ is the $3\times3$ identity matrix (parallel-axis theorem). Stability limits such as tip-over depend on CG height and wheelbase:

$$a_{tip} = g \cdot \frac{b}{2 h_{cg}}$$

for lateral acceleration on a vehicle of track width $b$ with CG height $h_{cg}$, under a rigid-body simplification that ignores suspension compliance.

#### Coupling: Payload Fraction

For a mobile or aerial robot, payload fraction shows how added mass consumes capacity:

$$\text{payload fraction} = \frac{m_{payload}}{m_{total}}$$

**Example**

A mobile manipulator has a mass limit of 45 kg (illustrative), including payload.

| Item | Qty | Unit mass (kg) | CBE (kg) | Growth | MEV (kg) | Basis |
| --- | --- | --- | --- | --- | --- | --- |
| Chassis and drivetrain | 1 | 12.0 | 12.00 | 10% | 13.20 | CAD estimate |
| Battery pack | 1 | 8.0 | 8.00 | 5% | 8.40 | Vendor datasheet |
| Arm (3 joints) | 1 | 6.5 | 6.50 | 15% | 7.48 | Preliminary design |
| Compute module + enclosure | 1 | 1.8 | 1.80 | 5% | 1.89 | Vendor datasheet |
| Sensors (lidar, camera) | 1 | 1.4 | 1.40 | 5% | 1.47 | Vendor datasheet |
| Cabling and fasteners | 1 | 1.5 | 1.50 | 25% | 1.88 | Analogy |
| Payload (rated) | 1 | 5.0 | 5.00 | 0% | 5.00 | Requirement |
| **Total** |  |  | **36.20** |  | **39.32** |  |

$$\text{Margin} = \frac{45 - 39.32}{45} = 0.126 \;\; (12.6\%)$$

The design fits with 12.6% margin under these assumptions. Cabling carries the highest growth allowance because it is estimated by analogy, and it is also the item most commonly underestimated. Because the battery and arm scale with total mass through coupling, any increase should be propagated (see the coupling section) rather than absorbed into margin.

---

### Power and Energy Budget

#### Power Roll-Up

Power is budgeted per operating mode, because loads are not all active simultaneously.

$$P_{mode} = \sum_i \frac{P_{i,mode}}{\eta_{conv,i}}$$

where $P_{i,mode}$ is the load's power in that mode and $\eta_{conv,i}$ is the efficiency of the converter feeding it. Report both average and **peak** power, since peaks size the battery current, connectors, and converters, while averages size energy.

Actuator electrical power for a joint delivering mechanical power $P_{mech}$ is:

$$P_{elec} = \frac{P_{mech}}{\eta_{motor}\,\eta_{driver}\,\eta_{gear}} + P_{holding}$$

Holding torque under gravity load can consume substantial power in geared or direct-drive joints without brakes, so brake and gearing choices affect the budget.

#### Energy and Runtime

Energy over a duty cycle with mode fractions $\phi_m$ (summing to 1):

$$\bar{P} = \sum_m \phi_m P_m, \qquad E = \bar{P}\, T$$

Required battery capacity for runtime $T$ with usable depth-of-discharge fraction $\text{DoD}$ and pack-level efficiency $\eta_{pack}$:

$$E_{battery} = \frac{\bar{P}\, T}{\text{DoD}\cdot \eta_{pack}}$$

Usable capacity falls with low temperature, high discharge rate, and aging. Derating factors should come from cell datasheets and testing, not from a generic assumption.

**Example**

A delivery robot operates in three modes (illustrative figures):

| Mode | Power (W) | Duty fraction |
| --- | --- | --- |
| Drive | 180 | 0.50 |
| Idle / wait (compute, sensors on) | 60 | 0.30 |
| Manipulate | 140 | 0.20 |

$$\bar{P} = 0.5(180) + 0.3(60) + 0.2(140) = 90 + 18 + 28 = 136\ \text{W}$$

For an 8 h shift with $\text{DoD} = 0.80$ and $\eta_{pack} = 0.95$:

$$E_{battery} = \frac{136 \times 8}{0.80 \times 0.95} = \frac{1088}{0.76} = 1431.6\ \text{Wh}$$

At an assumed pack-level specific energy of 150 Wh/kg, that pack would have a mass of about $1431.6 / 150 = 9.5$ kg. This is the coupling between the power and mass budgets: an 8 h requirement fixes battery mass, which then raises drive power through the added weight. The specific energy used is an assumption to be replaced with the selected cell and pack data.

#### Peak Power and Distribution

Check that the battery can deliver peak current without excessive voltage sag, that converters have headroom, and that protection devices (fuses, breakers) coordinate with cable ratings. Peak occurrences across loads (for example simultaneous drive acceleration and arm motion) should be analyzed for worst-case coincidence, not just the average.

$$I_{peak} = \frac{P_{peak}}{V_{min}}$$

where $V_{min}$ is the lowest expected pack voltage under load.

#### Thermal Coupling

Nearly all consumed electrical power ends up as heat. A steady-state estimate of temperature rise for an enclosure with thermal resistance $R_{th}$ (K/W) to ambient is:

$$\Delta T \approx P_{diss} \, R_{th}$$

Compute modules and motor drivers often throttle or fail above a rated junction or case temperature, so the power budget must be paired with a thermal check, particularly for sealed enclosures. This model is a steady-state, lumped simplification; transients and airflow effects require more detailed analysis.

---

### Latency Budget

#### End-to-End Formulation

End-to-end reaction latency is the sum of stage latencies along the critical path, from physical event to physical response:

$$L_{total} = L_{sense} + L_{transport} + L_{perception} + L_{planning} + L_{control} + L_{actuation}$$

Each stage includes both processing time and any waiting time (buffering, scheduling, sampling delay). Latency should be treated as a **distribution**, with the budget applied to a high percentile or the worst case, depending on safety criticality, rather than to the mean.

#### Components of Stage Latency

| Contributor | Notes |
| --- | --- |
| Sensor exposure and readout | Camera exposure plus readout, lidar scan period, IMU filter delay |
| Sensor sampling delay | On average half a sample period for asynchronous sampling; up to one full period worst case |
| Transport | Serialization, bus arbitration, network queuing, driver and middleware overhead |
| Processing | Algorithm execution time, including variability from data-dependent workload |
| Scheduling | Waiting for the next periodic task activation; preemption by higher-priority tasks |
| Synchronization | Waiting to align multiple sensors or frames |
| Actuation | Driver command latency, current loop settling, mechanical response, brake engagement |

For a periodic pipeline where each stage is sampled at period $T_s$ and reads the latest value from the previous stage, worst-case latency can accumulate roughly one period per stage in addition to processing time:

$$L_{worst} \approx \sum_{s} \left( C_s + T_s \right)$$

where $C_s$ is stage execution time. This bound is a simplification; exact end-to-end analysis depends on the scheduling model, communication semantics, and whether stages are synchronized.

#### Latency Requirement from Safety

A stopping requirement bounds acceptable latency. For a vehicle at speed $v$ with achievable deceleration $a$ and allowed stopping distance $d_{allowed}$:

$$d_{stop} = v \, L_{total} + \frac{v^2}{2a} \le d_{allowed}
\;\;\Rightarrow\;\;
L_{total} \le \frac{d_{allowed} - v^2/(2a)}{v}$$

**Example**

A mobile robot moves at $v = 2\ \text{m/s}$ with $a = 2\ \text{m/s}^2$ and must stop within $d_{allowed} = 2.0\ \text{m}$ of detecting an obstacle:

$$L_{total} \le \frac{2.0 - 4/4}{2} = \frac{1.0}{2} = 0.50\ \text{s}$$

Allocation across stages (illustrative), with worst-case values:

| Stage | Allocation (ms) | Basis |
| --- | --- | --- |
| Sensing (exposure, readout, sampling) | 80 | Sensor datasheet plus half-period average taken conservatively as full period |
| Transport and middleware | 40 | Measured bus and message latency |
| Perception (detection, tracking) | 150 | Profiled worst-case on target hardware |
| Planning / decision | 100 | Profiled worst-case |
| Control and command | 30 | Loop period plus computation |
| Actuation (driver, brake engagement) | 50 | Vendor specification |
| **Sum** | **450** |  |
| **Margin** | **50 (10%)** |  |

The sum is 450 ms against a 500 ms limit. Note that this assumes constant deceleration and ignores brake ramp-up and surface variation, so the real margin is smaller than it appears; the allowed stopping distance itself should include such effects.

A **fast path** (for example, a dedicated safety controller reading a safety-rated distance sensor) can have a much smaller latency than the full perception-planning chain, and safety-relevant reactions are often assigned to that path so that they do not depend on the slow, variable stages.

#### Jitter and Determinism

Mean latency is not sufficient. Jitter (variation) can violate a control loop's assumptions, since control design typically assumes bounded, approximately constant delay. Sources include garbage collection, non-real-time operating system scheduling, shared caches and memory bandwidth, network contention, and variable-time algorithms. Mitigations include real-time scheduling, priority isolation, static memory allocation, bounded-time algorithms, and time-triggered communication.

#### Control Loop Delay

Delay in a feedback loop reduces phase margin. For a loop with gain crossover frequency $\omega_c$ and total loop delay $\tau$, the phase lost is approximately:

$$\Delta\phi = -\omega_c\,\tau \;\;(\text{radians})$$

so a delay budget for a control loop follows from the phase margin that can be spared. This linear-analysis approximation applies near crossover for constant delay.

---

### Compute Budget

#### Resources to Budget

| Resource | Metrics |
| --- | --- |
| CPU | Utilization per core, worst-case execution time (WCET), cycles per task |
| GPU / accelerator | Throughput (operations per second), kernel time, memory footprint |
| Memory | Peak resident memory, memory bandwidth |
| Storage | Capacity and write rate (logging, maps) |
| Network / bus | Bandwidth per link, message rates, latency |
| Power | Watts under load, as tied to the power budget |

#### Real-Time Schedulability

For periodic tasks $\tau_i$ with worst-case execution time $C_i$ and period $T_i$, processor utilization is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

Under rate-monotonic scheduling on a single core with implicit deadlines, a sufficient (not necessary) schedulability test is the Liu and Layland bound:

$$U \le n \left( 2^{1/n} - 1 \right)$$

which approaches about 0.693 as $n$ grows. Under earliest-deadline-first scheduling with implicit deadlines on a single core, $U \le 1$ is necessary and sufficient. Multicore, shared-resource contention, blocking, and non-preemptable sections require more sophisticated analysis, and measured WCET is difficult to obtain reliably on modern processors with caches and shared memory [Inference: measured maxima are lower bounds on true WCET, so safety margins are advisable].

**Example**

Tasks on one core (illustrative measurements):

| Task | $C_i$ (ms) | $T_i$ (ms) | $U_i$ |
| --- | --- | --- | --- |
| Servo loop | 0.2 | 1 | 0.200 |
| State estimation | 1.5 | 10 | 0.150 |
| Local planner | 12 | 50 | 0.240 |
| Safety monitor | 0.5 | 5 | 0.100 |

$$U = 0.200 + 0.150 + 0.240 + 0.100 = 0.690$$

For $n = 4$, the Liu and Layland bound is $4(2^{1/4} - 1) = 0.757$, so $U = 0.690$ passes the sufficient test. Adding a perception task at $U = 0.15$ would give $U = 0.84$, exceeding the sufficient bound (though not necessarily unschedulable), which would call for exact response-time analysis or moving perception to another core or accelerator.

```python
import math

def rm_bound(n):
    return n * (2 ** (1.0 / n) - 1)

def utilization(tasks):
    """tasks: list of (C_ms, T_ms)."""
    return sum(c / t for c, t in tasks)

def response_time_analysis(tasks):
    """Exact worst-case response time for fixed-priority preemptive tasks.
    tasks: list of (C, T) sorted by priority, highest first (rate-monotonic:
    shortest period first). Deadline assumed equal to period.
    Returns list of (response_time, meets_deadline)."""
    results = []
    for i, (c_i, t_i) in enumerate(tasks):
        r = c_i
        while True:
            interference = sum(math.ceil(r / t_j) * c_j for c_j, t_j in tasks[:i])
            r_next = c_i + interference
            if r_next == r:
                break
            if r_next > t_i:          # exceeds deadline, no fixpoint within deadline
                r = r_next
                break
            r = r_next
        results.append((r, r <= t_i))
    return results

tasks = sorted([(0.2, 1), (0.5, 5), (1.5, 10), (12, 50)], key=lambda x: x[1])
print("U =", round(utilization(tasks), 3), " RM bound =", round(rm_bound(len(tasks)), 3))
print(response_time_analysis(tasks))
```

The response-time routine assumes independent periodic tasks, fixed priorities, no blocking, and negligible context-switch cost; real systems require those terms to be added.

#### Accelerator and Throughput Sizing

For neural-network or vision workloads, a first-order sizing uses operations per inference and required rate:

$$\text{required throughput} = \text{ops per inference} \times \text{inference rate}$$

Achieved throughput is a fraction of a device's peak, dependent on memory bandwidth, model architecture, precision, and software stack. Use **measured** latency on the target device with the actual model and input size, not vendor peak figures, and check both mean and tail latency. Memory footprint (model weights plus activations plus buffers) must fit in device memory, and memory bandwidth can be the binding constraint.

#### Bandwidth Budget

For sensor streams, raw data rate is:

$$R = \text{width} \times \text{height} \times \text{bytes per pixel} \times \text{frame rate}$$

**Example**

A $1920 \times 1080$ camera at 3 bytes per pixel and 30 frames per second:

$$R = 1920 \times 1080 \times 3 \times 30 = 186{,}624{,}000\ \text{bytes/s} \approx 187\ \text{MB/s} \approx 1.49\ \text{Gbit/s}$$

Four such cameras produce roughly 6 Gbit/s uncompressed, which exceeds a single gigabit link and motivates compression, on-sensor processing, or higher-bandwidth interfaces. Compression adds latency and compute, so it trades bandwidth against the other budgets. Network utilization should be kept below a fraction of link capacity to control queuing delay; the acceptable fraction depends on traffic type and protocol.

---

### Coupling Between Budgets

```mermaid
flowchart LR
    COMP["Compute load"] -->|"watts"| PWR["Power draw"]
    PWR -->|"battery energy"| MASS["Mass"]
    PWR -->|"heat"| THERM["Thermal design"]
    THERM -->|"heat sinks, fans"| MASS
    MASS -->|"actuator load"| PWR
    COMP -->|"execution time"| LAT["Latency"]
    LAT -->|"faster hardware or offload"| COMP
    SENS["Sensor resolution and rate"] -->|"bandwidth, processing"| COMP
    SENS -->|"exposure, readout"| LAT
    SENS -->|"watts, mass"| PWR
    SENS --> MASS
```

#### Mass–Power Feedback Loop

For a system where battery mass scales with energy and energy scales with mass through drive power, the budget can be treated as a fixed-point problem. Let the non-battery mass be $m_0$, the specific energy of the pack be $e$ (Wh/kg), drive power scale with total mass as $P = P_0 + k\,m$, runtime $T$, and efficiency factor $\eta = \text{DoD}\cdot\eta_{pack}$:

$$m = m_0 + m_b, \qquad m_b = \frac{(P_0 + k\,m)\,T}{e\,\eta}$$

Solving:

$$m = \frac{m_0 + \dfrac{P_0 T}{e\,\eta}}{1 - \dfrac{k\,T}{e\,\eta}}, \qquad \text{valid only if } \frac{k\,T}{e\,\eta} < 1$$

**Example**

Let $m_0 = 25\ \text{kg}$, $P_0 = 60\ \text{W}$, $k = 3\ \text{W/kg}$, $T = 8\ \text{h}$, $e = 150\ \text{Wh/kg}$, $\eta = 0.76$ (illustrative):

$$\frac{kT}{e\eta} = \frac{3 \times 8}{150 \times 0.76} = \frac{24}{114} = 0.2105, \qquad
\frac{P_0 T}{e\eta} = \frac{480}{114} = 4.21\ \text{kg}$$



$$m = \frac{25 + 4.21}{1 - 0.2105} = \frac{29.21}{0.7895} = 37.0\ \text{kg}$$

Battery mass is $m_b = 37.0 - 25 = 12.0\ \text{kg}$, versus 4.2 kg if the mass-dependent power growth were ignored. This shows why propagating coupling matters. The linear power-versus-mass model is a simplification; real drive power depends on speed profile, terrain, and payload.

```python
def solve_mass_power(m0, P0, k, T, e, eta):
    """Closed-form total mass for a linear power(mass) model. Returns None if infeasible."""
    a = k * T / (e * eta)
    if a >= 1.0:
        return None   # mass growth outpaces battery benefit: no solution
    return (m0 + P0 * T / (e * eta)) / (1.0 - a)

print(round(solve_mass_power(25, 60, 3, 8, 150, 0.76), 2))   # 37.0
```

#### Compute–Power–Latency Trade

Moving perception to a more powerful accelerator can reduce $L_{perception}$ but raises $P$ (and heat and mass of cooling). Offloading to a remote server saves onboard power but adds network latency and jitter and introduces a dependence on connectivity, which may be unacceptable for safety-relevant reactions. Model compression (quantization, pruning, smaller architectures) reduces compute, power, and latency together at a cost in accuracy, which must be validated against the perception requirement.

| Lever | Mass | Power | Latency | Compute | Notes |
| --- | --- | --- | --- | --- | --- |
| Larger battery | Up | Up (heavier) | Neutral | Neutral | Longer runtime |
| Faster accelerator | Up (cooling) | Up | Down | Up capacity | Check thermal limit |
| Lower sensor resolution | Neutral | Down | Down | Down | May degrade detection range |
| Model quantization | Neutral | Down | Down | Down | Accuracy validation required |
| Edge-to-cloud offload | Down | Down (onboard) | Up, variable | Down onboard | Connectivity dependence |
| Higher-efficiency actuators | Up or neutral | Down | Neutral | Neutral | Cost increase |
| Lightweight structure | Down | Down | Neutral | Neutral | Stiffness and cost trade |

---

### Margin Policy and Tracking

Margins should be tied to maturity and criticality, and consumed on a schedule rather than ad hoc.

| Program phase | Typical status of estimates | Margin behavior |
| --- | --- | --- |
| Concept | Parametric, analogy | Largest margin held |
| Preliminary design | Calculations and models | Margin reduced as calculations replace analogies |
| Detailed design | CAD, schematics, vendor data | Margin reduced further |
| Build and integration | Measurements on hardware | Margin approaches measurement uncertainty plus unknowns |
| Operations | Field data | Margin covers degradation and change |

Track for each budget: CBE, MEV, limit, margin, and **margin trend** across reviews. A margin that shrinks steadily is an early warning even if it remains positive. Define **trigger points** (for example, margin below a threshold at a milestone) that automatically prompt a trade study or descope.

```python
from dataclasses import dataclass
from typing import List

@dataclass
class BudgetItem:
    name: str
    qty: int
    unit_value: float      # kg, W, ms, or utilization fraction
    growth: float          # fractional growth allowance
    basis: str

    @property
    def cbe(self) -> float:
        return self.qty * self.unit_value

    @property
    def mev(self) -> float:
        return self.cbe * (1.0 + self.growth)

def rollup(items: List[BudgetItem], limit: float):
    cbe = sum(i.cbe for i in items)
    mev = sum(i.mev for i in items)
    margin = (limit - mev) / limit
    return {"CBE": cbe, "MEV": mev, "margin": margin,
            "ok": mev <= limit}

items = [
    BudgetItem("chassis", 1, 12.0, 0.10, "CAD"),
    BudgetItem("battery", 1, 8.0, 0.05, "datasheet"),
    BudgetItem("arm", 1, 6.5, 0.15, "preliminary"),
]
print(rollup(items, limit=45.0))
```

This roll-up sums simple additive quantities. Latency along a critical path, peak power under coincident loads, and schedulability are not plain sums, so those budgets need their own roll-up logic (path analysis, coincidence analysis, response-time analysis).

---

### Verification and Measurement

| Budget | Verification method |
| --- | --- |
| Mass | Weigh components and assemblies; measure CG and inertia on a balance or pendulum fixture; reconcile with the CAD model |
| Power | Measure current and voltage per mode with a calibrated meter or data logger; capture peaks with adequate sampling bandwidth; test at temperature extremes and battery states of charge |
| Latency | Timestamp at each stage with a common, synchronized clock; use hardware triggers or loopback (for example, light-to-motion measurement); report percentiles and maxima over long runs and under load |
| Compute | Profile on target hardware under representative and worst-case input; measure tail latency, memory, and thermal throttling over sustained operation |
| Bandwidth | Monitor link utilization and dropped messages under peak traffic |

Measurement uncertainty should be recorded, and measured values should replace estimates in the roll-up as soon as they are available. Verify at **system level** under realistic combined load, since individually acceptable components can interact badly (for example, simultaneous compute peak and motor peak causing voltage sag and a brownout reset).

---

### Robotics Application Notes

- **Manipulators**: mass and inertia at the distal links strongly influence joint torque and power; moving mass proximally (for example, placing actuators near the base) reduces required torque at the cost of transmission complexity.
- **Mobile robots**: battery mass, drive power, and runtime form the dominant coupled loop; rolling resistance and speed profile should come from representative duty cycles rather than steady cruise.
- **Aerial robots**: hover power scales strongly with mass, so the feedback in the mass–power loop is much stronger, and $kT/(e\eta)$ approaching 1 signals an infeasible design.
- **Perception-heavy systems**: compute and sensor bandwidth often dominate power and latency budgets; compare candidate perception pipelines using measured latency on target hardware.
- **Human-shared environments**: latency and stopping-distance budgets are tied to safety requirements, and the applicable standards and their clauses should be verified rather than assumed.
- **Fleet and cloud-connected systems**: budget separately for onboard and offboard compute, and define degraded behavior when connectivity is lost.

---

### Common Pitfalls

- **Budgeting only nominal values**: ignoring peaks, worst-case latency, and tail behavior.
- **Adding latency means instead of worst cases**: hides jitter that violates control or safety assumptions.
- **Omitting small items**: cabling, connectors, fasteners, and thermal hardware collectively consume significant mass and power.
- **Ignoring coupling**: fixing one budget in isolation, then discovering it broke another.
- **Datasheet power taken as typical**: vendor figures can be idle, peak, or best-case; measure under real load.
- **Using vendor peak throughput for compute sizing**: achieved throughput on the real model is usually lower.
- **No maturity-based growth**: applying the same allowance to measured and guessed values, or none at all.
- **Consuming margin silently**: unlogged growth until the margin disappears at integration.
- **Ignoring thermal limits**: a power budget met on paper but violated by throttling in a sealed enclosure.
- **Ignoring degradation**: battery aging, low-temperature capacity loss, and connector wear reduce end-of-life margins.
- **Treating the budget as verification**: an allocation is a plan, and only measurement shows the requirement is met.
- **Relying on offload for safety-relevant latency**: dependence on variable network conditions for time-critical reactions.

---

### Documentation Template

1. Requirements and their source (mission, ODD, safety requirement) for each budget.
2. Hierarchical allocation to subsystems and owners.
3. For each item: quantity, CBE, growth allowance, MEV, basis of estimate, and maturity.
4. Operating modes, duty cycles, and coincidence assumptions (power).
5. Critical-path definition, stage allocations, and percentile or worst-case basis (latency).
6. Task set, WCET method, scheduling model, and utilization (compute).
7. Coupling assumptions and the propagation of changes among budgets.
8. Margin policy, current margins, and trend across reviews.
9. Verification plan, measurements, and measurement uncertainty.
10. Trigger points and the trade studies or descopes they initiate.

---

### Related Topics

- Decision Analysis and Multi Criteria Methods
- Design Space Exploration
- Multi Objective Optimization and Pareto Fronts
- Sensitivity and Uncertainty Analysis
- Make versus Buy Analysis
- Battery Sizing and Power System Design
- Thermal Management for Robotic Systems
- Real-Time Scheduling and Worst-Case Execution Time Analysis
- Latency Budgeting and Timing Analysis
- Edge Inference Optimization and Model Compression