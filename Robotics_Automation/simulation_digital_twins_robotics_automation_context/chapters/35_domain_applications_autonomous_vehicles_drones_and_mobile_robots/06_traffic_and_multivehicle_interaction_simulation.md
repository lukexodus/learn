## Traffic and Multi-Vehicle Interaction Simulation


### Overview

**Traffic simulation** models the movement of many vehicles (and other road users) through a transportation network to study flow, congestion, safety, and the behavior of automated systems among human-driven traffic. **Multi-vehicle interaction simulation** focuses on how individual agents perceive, predict, negotiate with, and react to one another: car-following, lane changing, merging, intersection negotiation, yielding, platooning, and cooperative maneuvers.

Two related uses are distinguished throughout this topic:

- **Traffic-level analysis**: aggregate behavior (flow, density, delay, emissions, throughput) of large populations, where individual agents follow simple rules.
- **Interaction-level testing**: closed-loop evaluation of an autonomous vehicle (the **ego** vehicle) against realistic, reactive **background traffic (non-player characters, NPCs)**, where the fidelity and diversity of agent behavior determines whether test results are meaningful.

A **simulation** is a numerical model executed over time; a **digital twin** of traffic couples such a model to live detector, probe-vehicle, and signal data so it tracks a real network.

**Key Points**

- Traffic models span three abstraction levels: **macroscopic** (flow and density), **mesoscopic** (platoons, queues), and **microscopic** (individual vehicles). Multi-vehicle interaction testing relies mainly on microscopic and learned agent models.
- The central validity risk in AV testing is **behavioral realism of background agents**: non-reactive or overly cooperative agents can hide failures, while overly aggressive ones can fabricate unrealistic ones.
- Human driving is heterogeneous and stochastic: drivers differ in aggressiveness, reaction time, and rule compliance, and these distributions must be modeled.
- Robotics and automation context: the same interaction models (right-of-way negotiation, reservation-based intersection control, velocity-obstacle avoidance) apply to warehouse AMR fleets, drone traffic, and mixed human-robot environments.

### Abstraction Levels

| Level | State Variables | Typical Scale | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Macroscopic | Density $\rho(x,t)$, flow $q$, mean speed $v$ | Regional networks, highways | Fast, analytic, good for capacity and shockwaves | No individual vehicles, no interaction detail |
| Mesoscopic | Vehicle packets or platoons, queue dynamics | Urban networks, dynamic traffic assignment | Balances speed and detail | Limited lane-level behavior |
| Microscopic | Position, speed, acceleration of each vehicle | Corridors, intersections, AV testing | Individual behavior, interactions, safety metrics | Computationally heavier, needs calibration |
| Nanoscopic / sub-microscopic | Vehicle dynamics, sensors, actuation | Single-vehicle scenarios | High physical fidelity | Very costly at scale |

### Macroscopic Traffic Flow Theory

#### Fundamental Diagram

Flow $q$ (veh/h), density $k$ (veh/km), and space-mean speed $v$ (km/h) satisfy the identity:

$$q = k\,v$$

A simple speed-density relationship (Greenshields) with free-flow speed $v_f$ and jam density $k_j$:

$$v(k) = v_f\left(1 - \frac{k}{k_j}\right), \qquad q(k) = v_f\,k\left(1 - \frac{k}{k_j}\right)$$

Maximum flow (capacity) occurs at $k^* = k_j/2$ with $q_{max} = v_f k_j / 4$. Real fundamental diagrams are non-parabolic, exhibit hysteresis, and show capacity drop after breakdown; Greenshields is a teaching-level approximation.

#### Lighthill-Whitham-Richards (LWR) Model

Conservation of vehicles on a road:

$$\frac{\partial k}{\partial t} + \frac{\partial q(k)}{\partial x} = 0$$

Wave speed $w = dq/dk$: positive in free flow, negative in congested flow, giving backward-propagating **shockwaves**. The shockwave speed between two states $(k_1, q_1)$ and $(k_2, q_2)$ is:

$$w_{shock} = \frac{q_2 - q_1}{k_2 - k_1}$$

Numerical schemes: the **Godunov scheme** and the **Cell Transmission Model (CTM)**, in which each cell's flow is the minimum of upstream sending capacity and downstream receiving capacity:

$$y_i(t) = \min\big(S_i(t),\, R_{i+1}(t)\big), \quad S_i = \min(v_f k_i,\, q_{max}), \quad R_i = \min\big(q_{max},\, w(k_j - k_i)\big)$$



$$k_i(t+\Delta t) = k_i(t) + \frac{\Delta t}{\Delta x}\big(y_{i-1}(t) - y_i(t)\big)$$

#### Higher-Order Macroscopic Models

Payne-Whitham and Aw-Rascle-Zhang (ARZ) models add a momentum or velocity-dynamics equation to capture non-equilibrium effects such as stop-and-go waves; they are used less often in AV interaction testing but matter for string-stability studies.

### Microscopic Car-Following Models

Car-following models give the longitudinal acceleration of a follower as a function of its own speed, the gap to its leader, and the relative speed.

#### Intelligent Driver Model (IDM)

$$\dot{v} = a\left[1 - \left(\frac{v}{v_0}\right)^{\delta} - \left(\frac{s^*(v,\Delta v)}{s}\right)^2\right], \qquad s^*(v,\Delta v) = s_0 + vT + \frac{v\,\Delta v}{2\sqrt{a\,b}}$$

where $v_0$ is desired speed, $T$ desired time headway, $s_0$ minimum jam gap, $a$ maximum acceleration, $b$ comfortable deceleration, $s$ the bumper-to-bumper gap, and $\Delta v = v - v_{lead}$ the approach rate. IDM is collision-free in its deterministic form and widely used for background traffic.

#### Gipps Model

Safety-distance model: the follower chooses the highest speed that still permits stopping if the leader brakes:

$$v_n(t+\tau) = \min\Big\{v_n(t) + 2.5\,a_n\tau\left(1 - \tfrac{v_n(t)}{V_n}\right)\sqrt{0.025 + \tfrac{v_n(t)}{V_n}},\;\; b_n\tau + \sqrt{b_n^2\tau^2 - b_n\big[2(x_{n-1}-s_{n-1}-x_n) - v_n\tau - \tfrac{v_{n-1}^2}{\hat{b}}\big]}\Big\}$$

with reaction time $\tau$, maximum acceleration $a_n$, braking limit $b_n < 0$ (conventions vary), desired speed $V_n$, effective leader length $s_{n-1}$, and estimated leader braking $\hat{b}$ [Unverified: sign conventions differ across sources; verify against the implementation being used].

#### Optimal Velocity and Full Velocity Difference Models

$$\dot{v}_n = \kappa\big[V_{opt}(s_n) - v_n\big] + \lambda\,\Delta v_n$$

with sensitivity $\kappa$, optimal-velocity function $V_{opt}$, and relative-velocity gain $\lambda$.

#### Wiedemann Psycho-Physical Model

Used in VISSIM: drivers move among regimes (free driving, approaching, following, braking) defined by perceptual thresholds on distance and relative speed, producing realistic oscillatory following behavior.

#### Adaptive Cruise Control (ACC) and Cooperative ACC (CACC)

Constant time-gap ACC control law with desired spacing $s_{des} = s_0 + h\,v$:

$$\dot{v} = k_s\,(s - s_{des}) + k_v\,(v_{lead} - v)$$

CACC augments this with the leader's acceleration received over V2V communication, allowing shorter headways $h$ and improved **string stability**.

#### String Stability

A platoon is string stable if disturbances attenuate as they propagate upstream. For transfer function $G(s) = \dfrac{\Delta v_{i}(s)}{\Delta v_{i-1}(s)}$ between consecutive vehicles, the frequency-domain condition is:

$$\|G(j\omega)\|_\infty \le 1 \quad \forall\,\omega$$

Lack of string stability produces amplifying stop-and-go waves, and AV controllers introduced into mixed traffic can either dampen or worsen them.

#### Stochastic Extensions

Real drivers vary, so parameters are sampled per vehicle (for example, $T$, $a$, $b$, $v_0$ drawn from distributions) and acceleration noise added (Ornstein-Uhlenbeck or Gaussian). Calibration fits parameter distributions to trajectory data (NGSIM, HighD, Waymo Open Motion, and similar) [Unverified: legacy datasets such as NGSIM contain known measurement inconsistencies; use with care].

### Lateral Behavior: Lane Changing and Merging

#### MOBIL (Minimizing Overall Braking Induced by Lane changes)

A vehicle changes lane when the incentive criterion and a safety criterion both hold:

$$\underbrace{\tilde{a}_c - a_c}_{\text{own gain}} + p\,\underbrace{\big[(\tilde{a}_n - a_n) + (\tilde{a}_o - a_o)\big]}_{\text{gain of new and old followers}} > \Delta a_{th}, \qquad \tilde{a}_n \ge -b_{safe}$$

where tildes denote accelerations after the change, $c$ is the changing vehicle, $n$ and $o$ the new and old followers, $p$ the politeness factor, $\Delta a_{th}$ the threshold, and $b_{safe}$ the safe-braking limit.

#### Gap Acceptance

A driver merges if the available gap exceeds a **critical gap** $t_{cr}$, commonly modeled as a random variable (log-normal) that depends on urgency, waiting time, and relative speeds. Probability of acceptance for gap $g$:

$$P(\text{accept} \mid g) = P(t_{cr} \le g) = F_{t_{cr}}(g)$$

Forced and cooperative lane changes (a follower yields to let another merge) are modeled via speed adjustment and courtesy parameters.

#### Lane-Change Trajectory

A quintic or sinusoidal profile over duration $T_{lc}$ with lateral offset $W$:

$$y(t) = W\left[10\left(\tfrac{t}{T_{lc}}\right)^3 - 15\left(\tfrac{t}{T_{lc}}\right)^4 + 6\left(\tfrac{t}{T_{lc}}\right)^5\right]$$

which gives zero lateral velocity and acceleration at start and end.

### Intersections and Right-of-Way

| Intersection Type | Modeled Mechanism |
| --- | --- |
| Signalized | Signal phase and timing (SPaT), stop-line behavior, yellow-dilemma zone, saturation flow |
| Unsignalized (priority) | Gap acceptance on minor approaches, yielding, conflict areas |
| All-way stop | Arrival-order queuing, tie-breaking rules |
| Roundabout | Yield-on-entry, circulating-flow gap acceptance |
| Autonomous intersection management (AIM) | Reservation of space-time tiles by approaching vehicles |

**Saturation flow and delay**: for a signal approach with cycle length $C$, effective green $g$, and arrival flow $q$, the Webster uniform delay term is:

$$d_1 = \frac{0.5\,C\,\big(1 - g/C\big)^2}{1 - \min(1, X)\,g/C}, \qquad X = \frac{q\,C}{s\,g}$$

with saturation flow $s$ and degree of saturation $X$.

**Conflict point analysis**: crossing, merging, and diverging conflicts per intersection topology; simulation identifies conflict frequency and severity using surrogate safety measures.

**Reservation-based control (AIM)**: the intersection is discretized into a grid; a vehicle requests reservations of the tiles it will occupy over time intervals, and the manager grants the request only if no overlap exists with prior reservations:

$$\text{grant} \iff \forall\, (c,t) \in R_{req}:\; (c,t) \notin R_{reserved}$$

### Game-Theoretic and Learned Interaction Models

Human and AV interactions are strategic: each agent's best action depends on others' anticipated actions.

#### Game-Theoretic Formulation

For two agents with strategies $a_1, a_2$ and payoffs $u_1, u_2$, a **Nash equilibrium** $(a_1^*, a_2^*)$ satisfies:

$$u_i(a_i^*, a_{-i}^*) \ge u_i(a_i, a_{-i}^*) \quad \forall a_i,\; i \in \{1,2\}$$

Dynamic and Stackelberg (leader-follower) formulations are used for merging and lane negotiation. The classic **chicken game** captures unprotected-turn and merge conflicts: both benefit if one yields, both lose if neither does.

#### Level-k and Social-Value-Orientation Models

- **Level-k reasoning**: level-0 agents follow a naive policy; level-$k$ agents best-respond to level-$(k-1)$.
- **Social Value Orientation (SVO)** parameterizes an agent's weight on others' reward:

$$U_i = \cos(\varphi_i)\,r_i + \sin(\varphi_i)\,r_{j}$$

where $\varphi_i$ ranges from egoistic ($\varphi = 0$) through prosocial to altruistic; distributions over $\varphi$ generate behavioral diversity.

#### Learned Behavior Models

| Approach | Description | Considerations |
| --- | --- | --- |
| Behavior cloning / imitation learning | Supervised policy on logged trajectories | Distribution shift and compounding error in closed loop |
| Inverse RL / GAIL | Recover reward or match trajectory distributions | Training instability, reward ambiguity |
| Multi-agent RL | Agents learn policies through interaction | Non-stationarity, reward design |
| Transformer / diffusion trajectory models | Generate joint multi-agent futures conditioned on the scene | Data-hungry, need collision and realism filters |
| Motion-forecasting-based agents | Use forecasters (e.g., Wayformer-style) as reactive policies | Forecast-to-control gap |

Benchmarks: Waymo Open Sim Agents Challenge, nuPlan closed-loop evaluation, and Waymax evaluate realism of simulated agents [Unverified: benchmark metrics and leaderboards evolve; verify current definitions].

**Realism metrics** for generated agent behavior include: kinematic realism (speed, acceleration, jerk distributions), interaction realism (time-to-collision and collision rate distributions), map compliance (on-road, lane adherence), and distributional similarity to logged data (for example, Jensen-Shannon divergence or Wasserstein distance on feature histograms).

### Behavioral Heterogeneity

Driver populations are not homogeneous, and simulation should sample from the population.

| Dimension | Modeled As |
| --- | --- |
| Aggressiveness / style | Parameter sets (time headway, acceleration, gap threshold) or latent style variable |
| Reaction time | Distribution (for example, log-normal, mean around 1 s for perception-response, context-dependent) |
| Attention and distraction | Intermittent perception lapses, delayed responses |
| Rule compliance | Probability of speeding, red-light running, illegal turns, jaywalking |
| Vehicle class | Cars, trucks, buses, motorcycles, bicycles, scooters, with distinct dynamics and lane-use |
| Culture and region | Region-specific norms (lane discipline, horn use, informal right-of-way) |

[Inference: mismatch between the behavior distribution in simulation and the target deployment region is a leading cause of poor transfer of test results.]

### Vulnerable Road Users (VRUs)

- **Pedestrians**: social force model, gap acceptance for crossing, intention states (waiting, approaching, crossing), and group behavior.

Social force model for pedestrian $i$:

$$m_i\dot{\mathbf{v}}_i = \underbrace{m_i\frac{v_i^0\mathbf{e}_i - \mathbf{v}_i}{\tau_i}}_{\text{goal driving}} + \sum_{j\ne i}\mathbf{f}_{ij} + \sum_{W}\mathbf{f}_{iW}$$

with repulsive interaction forces $\mathbf{f}_{ij}$ (agents) and $\mathbf{f}_{iW}$ (walls/obstacles).

- **Cyclists and micromobility**: narrower lateral footprint, filtering behavior, interactions at intersections and bike lanes.
- **Interaction cues**: eye contact, gestures, and vehicle-yielding signals are hard to model; simulations often approximate with distance-to-vehicle and speed-based crossing decisions.
- **Occlusion**: pedestrians emerging from between parked cars is a recurring critical scenario.

### Simulation Architecture

```mermaid
flowchart TD
    subgraph Inputs["Inputs"]
        MAP[Road network: OpenDRIVE / Lanelet2 / SUMO net]
        DEMAND[Demand: OD matrices, routes, flows]
        SIGNAL[Signal plans / SPaT]
        BEHAV[Behavior parameter distributions]
    end
    subgraph Core["Traffic & Interaction Engine"]
        SPAWN[Spawner: arrivals, vehicle types, routes]
        DRV[Driver models: car-following, lane change, gap acceptance]
        VRU[Pedestrian & cyclist models]
        CTRL[Traffic control: signals, signs, AIM]
        LEARN[Learned / reactive agent policies]
    end
    subgraph Ego["Ego AV / Robot Stack"]
        PER[Perception]
        PRD[Prediction]
        PLN[Planning]
        ACT[Control]
    end
    subgraph Ph["Physical Layer (co-simulation)"]
        DYN[Vehicle dynamics]
        SNS[Sensor models]
    end
    subgraph Out["Outputs"]
        MET[Metrics: flow, delay, safety surrogates]
        LOG[Trajectory logs & scenario extraction]
    end
    Inputs --> Core
    Core --> Ph
    Ph --> Ego
    Ego --> Ph
    Ph --> Core
    Core --> Out
    Ego --> Out
```

**Coupling modes**

| Mode | Description | Use |
| --- | --- | --- |
| Standalone traffic simulation | Only background traffic, no detailed ego | Traffic engineering, demand studies |
| Co-simulation (e.g., SUMO + CARLA) | Traffic simulator controls background vehicles; the 3D simulator provides sensors and ego physics; synchronized each step | AV stack testing in realistic traffic |
| Embedded agents | Agent models run inside the sensor simulator | Tight coupling, lower latency |
| Log replay with reactive agents | Real logs seed initial conditions; agents become reactive on deviation | Interaction testing from real-world data |
| Distributed / HLA / FMI co-simulation | Standards-based multi-simulator orchestration | Complex multi-domain setups |

### Simulation Tools

| Tool | Type | Notable Characteristics |
| --- | --- | --- |
| SUMO | Open source microscopic/mesoscopic | TraCI control API, OSM import, multimodal, large networks |
| MATSim | Open source agent-based, activity-based | Large-scale demand and mobility modeling |
| PTV Vissim / Viswalk | Commercial microscopic | Wiedemann models, pedestrian and signal modeling |
| Aimsun Next | Commercial multi-level | Macro, meso, and micro in one platform |
| CARLA + Traffic Manager / ScenarioRunner | Open source 3D | Rule-based NPCs, OpenSCENARIO support, SUMO co-simulation bridge |
| Waymax / nuPlan simulators | Data-driven | Log-based, reactive-agent evaluation |
| MetaDrive, SMARTS, Highway-env, CommonRoad | Lightweight open source | RL and multi-agent research, fast |
| BARK | Open source behavior benchmarking | Behavior-model comparison for AV planning |
| NVIDIA DRIVE Sim / Omniverse | Commercial | Physically based sensors with traffic actors |
| BeamNG.tech | Commercial | Soft-body dynamics with traffic |
| VTD, CarMaker, dSPACE | Commercial | OEM tool chains, OpenSCENARIO, HIL integration |

[Unverified] Features, licenses, and maintenance status change frequently; verify against current documentation before selection.

### Worked Example: Microscopic IDM Traffic With a Stop-and-Go Wave

A self-contained simulation of vehicles on a ring road showing spontaneous stop-and-go wave formation and measuring flow.

**Example**

```python
import numpy as np

rng = np.random.default_rng(3)

# ---- Ring road setup ----
N = 40
L = 800.0                                 # ring circumference (m)
veh_len = 4.5
x = np.linspace(0, L, N, endpoint=False)
v = np.full(N, 8.0)
v[0] = 0.0                                # small perturbation: one vehicle stopped briefly

# ---- Heterogeneous IDM parameters per vehicle ----
v0 = rng.normal(16.0, 1.0, N).clip(12, 20)      # desired speed (m/s)
T = rng.normal(1.5, 0.15, N).clip(1.0, 2.2)     # time headway (s)
s0 = 2.0
a = rng.normal(1.2, 0.15, N).clip(0.8, 1.8)
b = rng.normal(1.8, 0.2, N).clip(1.2, 2.5)
delta = 4.0

dt, T_end = 0.1, 300.0
records = []

def idm_acc(v, gap, dv):
    s_star = s0 + v * T + v * dv / (2 * np.sqrt(a * b))
    return a * (1 - (v / v0) ** delta - (s_star / np.maximum(gap, 0.1)) ** 2)

for step in range(int(T_end / dt)):
    t = step * dt
    # Leader of vehicle i is the next vehicle ahead on the ring (index i+1 mod N), positions sorted by index
    lead_x = np.roll(x, -1)
    lead_x = np.where(lead_x < x, lead_x + L, lead_x)     # wrap-around
    gap = lead_x - x - veh_len
    dv = v - np.roll(v, -1)
    acc = idm_acc(v, gap, dv)
    if t < 5.0:
        acc[0] = -6.0 if v[0] > 0 else 0.0                # brief perturbation
    v = np.clip(v + acc * dt, 0.0, None)
    x = (x + v * dt) % L
    if step % 10 == 0:
        records.append((t, v.mean(), v.min(), v.max()))

records = np.array(records)
density = N / (L / 1000.0)                                 # veh/km
mean_v_late = records[-100:, 1].mean() * 3.6               # km/h
flow = density * mean_v_late                               # veh/h
print(f"Density: {density:.0f} veh/km | late mean speed: {mean_v_late:.1f} km/h | flow: {flow:.0f} veh/h")
print(f"Late-time speed spread (max-min): {(records[-100:,3]-records[-100:,2]).mean()*3.6:.1f} km/h")
```

**Output** (illustrative shape only)

```plaintext
Density: 50 veh/km | late mean speed: <value> km/h | flow: <value> veh/h
Late-time speed spread (max-min): <large value indicates persistent stop-and-go waves>
```

**Key Points**

- Above a critical density, a small perturbation grows into a persistent backward-propagating wave, a phenomenon studied in ring-road experiments and used to evaluate AV wave-dampening controllers.
- Replacing a fraction of vehicles with an ACC or learned controller and measuring the wave amplitude is a standard mixed-traffic experiment.
- Parameters shown are illustrative; real calibration fits distributions to trajectory data. Behavior varies with the numerical scheme, timestep, and parameter draw.

### Worked Example: Ego Vehicle Among Reactive Traffic With SUMO and TraCI

Couples an ego controller to SUMO background traffic and computes safety surrogates.

```python
import traci
import sumolib

SUMO_CMD = ["sumo", "-c", "highway.sumocfg", "--step-length", "0.1", "--collision.action", "warn"]
traci.start(SUMO_CMD)

EGO = "ego"
traci.vehicle.add(EGO, routeID="r0", typeID="ego_type", depart="0", departSpeed="20")
traci.vehicle.setSpeedMode(EGO, 0)             # disable SUMO safety checks: ego controlled externally
traci.vehicle.setLaneChangeMode(EGO, 0)        # disable automatic lane changes

min_ttc, collisions = float("inf"), 0

def ttc(gap, v_ego, v_lead):
    closing = v_ego - v_lead
    return gap / closing if closing > 0.1 else float("inf")

for step in range(3000):
    traci.simulationStep()
    if EGO not in traci.vehicle.getIDList():
        break
    v_ego = traci.vehicle.getSpeed(EGO)
    leader = traci.vehicle.getLeader(EGO, 100.0)         # (leader_id, gap) or None
    # ---- Ego policy under test: a simple constant time-gap ACC with a hard-brake fallback ----
    if leader:
        lid, gap = leader
        v_lead = traci.vehicle.getSpeed(lid)
        desired_gap = 2.0 + 1.4 * v_ego
        acc = 0.6 * (gap - desired_gap) + 0.9 * (v_lead - v_ego)
        if ttc(gap, v_ego, v_lead) < 2.0:
            acc = min(acc, -6.0)
        min_ttc = min(min_ttc, ttc(gap, v_ego, v_lead))
    else:
        acc = 0.5 * (30.0 - v_ego)
    traci.vehicle.setSpeed(EGO, max(0.0, v_ego + acc * 0.1))
    collisions += len(traci.simulation.getCollidingVehiclesIDList())

traci.close()
print(f"Minimum TTC: {min_ttc:.2f} s | collision events: {collisions}")
```

**Key Points**

- Disabling SUMO's built-in safety checks and lane-change logic for the ego prevents the simulator from silently "saving" the ego under test.
- Background vehicles remain reactive through their own car-following models, so a hard-braking or cutting-in ego triggers realistic responses.
- API details (for example, `getLeader`, `setSpeedMode` bit masks, collision reporting) vary between SUMO versions; verify against the installed release.

### Worked Example: Intersection With Reservation-Based Control

A compact space-time reservation manager for autonomous intersection management.

```python
import numpy as np
from dataclasses import dataclass

GRID = 12                           # intersection discretized into GRID x GRID tiles
TILE = 1.0                          # m
DT = 0.1                            # s time resolution

@dataclass
class Request:
    vid: int
    arrive_t: float
    entry: tuple                    # (row, col) tile at entry
    heading: tuple                  # unit step (dr, dc)
    speed: float                    # m/s
    length: float = 4.5
    width: float = 1.9

class IntersectionManager:
    def __init__(self):
        self.reserved = {}          # (row, col, t_index) -> vid

    def footprint(self, req, t_shift):
        """Tiles occupied over time for a straight crossing starting at arrive_t + t_shift."""
        tiles, r, c, t = [], req.entry[0], req.entry[1], req.arrive_t + t_shift
        step_t = TILE / max(req.speed, 0.1)
        buf = int(np.ceil((req.length + 1.0) / TILE))          # trailing occupancy plus safety buffer
        n_tiles = GRID
        for k in range(n_tiles):
            rr, cc = r + req.heading[0] * k, c + req.heading[1] * k
            for lat in (-1, 0, 1):                              # vehicle width margin
                lr, lc = (rr + lat * req.heading[1], cc + lat * req.heading[0])
                if 0 <= lr < GRID and 0 <= lc < GRID:
                    t0, t1 = t + k * step_t, t + (k + buf) * step_t
                    for ti in range(int(t0 / DT), int(t1 / DT) + 1):
                        tiles.append((lr, lc, ti))
        return tiles

    def request(self, req, max_delay=6.0, delay_step=0.2):
        """Grant the earliest conflict-free time slot; otherwise reject (vehicle must wait)."""
        delay = 0.0
        while delay <= max_delay:
            tiles = self.footprint(req, delay)
            if all(tile not in self.reserved for tile in tiles):
                for tile in tiles:
                    self.reserved[tile] = req.vid
                return delay
            delay += delay_step
        return None

mgr = IntersectionManager()
reqs = [
    Request(1, 0.0, (0, 5), (1, 0), 8.0),      # north-south
    Request(2, 0.2, (5, 0), (0, 1), 8.0),      # west-east, crosses vehicle 1's path
    Request(3, 0.4, (11, 6), (-1, 0), 8.0),    # south-north
]
for r in reqs:
    d = mgr.request(r)
    print(f"Vehicle {r.vid}: {'granted, delay %.1f s' % d if d is not None else 'rejected'}")
```

**Key Points**

- Reservation-based control achieves higher throughput than signals in idealized settings, but assumes reliable V2X communication, compliant vehicles, and no human drivers; mixed-traffic operation requires fallback and hybrid schemes.
- Real systems add clearance for tracking error, communication latency, and failure handling (a vehicle that cannot keep its reservation).
- Results are sensitive to the tile size, safety buffer, and speed assumptions.

### Surrogate Safety Metrics for Interactions

| Metric | Definition | Interpretation |
| --- | --- | --- |
| TTC | $s/\Delta v$ for closing pairs | Lower means more critical; thresholds around 1.5 to 3 s often used [Inference: thresholds are context-dependent] |
| Time headway (THW) | $s/v_{follower}$ | Following-distance adequacy |
| PET | Time between first road user leaving and second entering a conflict area | Crossing and merging conflicts |
| DRAC | Deceleration Rate to Avoid Collision: $\Delta v^2/(2s)$ | Required braking severity |
| MTTC | TTC including relative acceleration | Accounts for changing closing speed |
| TIT / TET | Time-integrated / time-exposed TTC below threshold | Aggregates exposure to risky states |
| Conflict count | Events exceeding a criticality threshold | Site-level safety evaluation |

Modified TTC including relative acceleration $\Delta a$:

$$MTTC = \frac{-\Delta v \pm \sqrt{\Delta v^2 + 2\,\Delta a\, s}}{\Delta a}$$

(choosing the smallest positive root; reduces to $s/\Delta v$ when $\Delta a \to 0$).

### Traffic-Level Performance Metrics

| Category | Metrics |
| --- | --- |
| Efficiency | Throughput (veh/h), average speed, travel time, delay, queue length, level of service |
| Stability | Speed variance, stop-and-go wave amplitude, string stability index |
| Safety | Surrogate conflict counts, hard-braking events, collision rate |
| Environment | Fuel consumption and emissions via models such as MOVES, HBEFA, or the Virginia Tech microscopic model (VT-Micro) [Unverified: model applicability by region] |
| Equity / service | Travel-time reliability, delay distribution across user groups |
| Mixed-traffic effects | Impact of AV penetration rate $\pi$ on capacity, flow stability, and safety |

Capacity as a function of AV penetration $\pi$ can be approximated by a mean headway:

$$q_{cap}(\pi) = \frac{3600}{\pi\,h_{AV} + (1-\pi)\,h_{HV}}$$

with headways $h_{AV}$ and $h_{HV}$ (veh/h) [Inference: the linear headway mix ignores platoon-formation effects; simulation is used to capture them].

### Calibration and Validation

- **Data sources**: loop detectors, floating car data, drone-derived trajectories (highD, inD, rounD), fleet logs, infrastructure cameras, and signal controller logs.
- **Calibration**: fit car-following and gap-acceptance parameters by minimizing an error measure between simulated and observed quantities, for example:

$$\min_{\boldsymbol{\theta}}\; \sqrt{\frac{1}{N}\sum_{i=1}^{N}\left(\frac{y_i^{sim}(\boldsymbol{\theta}) - y_i^{obs}}{y_i^{obs}}\right)^2}\;\;(\text{RMSPE})$$

using genetic algorithms, Bayesian optimization, or gradient-free methods; note parameter non-identifiability and equifinality (multiple parameter sets fit equally well).

- **Validation**: hold out data not used in calibration; compare distributions (speed, headway, gap acceptance, queue lengths) rather than only means; apply the **GEH statistic** for flow comparison:

$$GEH = \sqrt{\frac{2(M - C)^2}{M + C}}$$

with modeled and counted volumes $M$ and $C$ (values below 5 are commonly considered acceptable for link volumes [Unverified: guideline thresholds vary by agency]).

- **Behavioral realism check for AV testing**: compare interaction-metric distributions (TTC, headway, cut-in gaps) of simulated NPCs with those from naturalistic data.
- **Sensitivity and uncertainty analysis**: rank parameters by influence on outcome metrics and propagate uncertainty through Monte Carlo runs.
- **Replications**: run multiple random seeds and report confidence intervals:

$$\bar{x} \pm t_{n-1,\,1-\alpha/2}\frac{s}{\sqrt{n}}$$

### Interaction Scenario Types for AV Testing

| Scenario Class | Interaction Challenge | Typical Metrics |
| --- | --- | --- |
| Cut-in / cut-out | Reactive gap closing, sudden lead change | Min TTC, required deceleration |
| Merging at on-ramps | Negotiation, yielding, speed matching | Gap accepted, delay, conflicts |
| Unprotected left turn | Gap acceptance across oncoming flow | Wait time, PET, collisions |
| Four-way stop / uncontrolled junction | Ambiguous right-of-way, assertiveness | Deadlock time, priority violations |
| Roundabout entry | Yield to circulating traffic | Gap acceptance, delay |
| Pedestrian crossing | Intent inference, occlusion | Min distance, hard braking |
| Emergency vehicle | Yielding, clearing path | Response time, rule compliance |
| Lane-drop / construction zone | Zipper merge, courtesy | Throughput, conflict count |
| Platooning and truck interaction | String stability, cut-in into platoon | Headway variance |
| Aggressive or erratic drivers | Robustness to non-compliance | Collision avoidance rate |

**Reactive agent taxonomy for testing**:

| Agent Type | Behavior | Risk |
| --- | --- | --- |
| Replay (non-reactive) | Follows logged trajectory regardless of ego | Unrealistic collisions or missed interactions |
| Rule-based reactive (IDM/MOBIL) | Responds to leader and gaps | Limited behavior diversity, no strategic negotiation |
| Learned reactive | Data-driven policy conditioned on scene | Realism depends on training data, may fail off-distribution |
| Adversarial | Optimized to induce ego failure | May be unrealistic; requires likelihood and plausibility filters |
| Mixed populations | Sampling among the above and style parameters | Best coverage when calibrated to target ODD |

### Multi-Robot and Non-Road Generalization

The same interaction constructs apply beyond roads:

- **Warehouse AMR fleets**: right-of-way at aisle intersections, reservation-based conflict resolution, and deadlock avoidance are direct analogues of AIM and gap acceptance.
- **Drone traffic**: 4D trajectory deconfliction, separation minima, and detect-and-avoid interactions.
- **Mixed human-robot spaces**: social force and velocity-obstacle models for pedestrians and robots.
- **Reciprocal collision avoidance (ORCA/RVO)**: decentralized multi-agent avoidance with reciprocal velocity constraints, used for crowds, swarms, and AMRs.

### Digital Twin and Real-Time Integration

```mermaid
flowchart LR
    subgraph Real["Physical Network"]
        D1[Loop detectors & cameras]
        D2[Probe vehicles / connected vehicle data]
        D3[Signal controllers & SPaT]
        D4[V2X messages]
    end
    subgraph Twin["Traffic Digital Twin"]
        S1[State estimation & data assimilation]
        S2[Network & demand model]
        S3[Micro/meso simulation engine]
        S4[Scenario & control optimizer]
    end
    subgraph Act["Applications"]
        A1[Signal timing optimization]
        A2[Incident and congestion forecasting]
        A3[Connected/automated vehicle guidance]
        A4[AV validation with live-calibrated traffic]
    end
    Real --> S1 --> S2 --> S3 --> S4 --> Act
    Act -.approved control.-> D3
```

**State estimation** fuses sparse observations with the model, for example using an ensemble Kalman filter or particle filter over densities and speeds:

$$\hat{\mathbf{x}}_k = \hat{\mathbf{x}}_{k|k-1} + K_k\big(\mathbf{z}_k - H\hat{\mathbf{x}}_{k|k-1}\big)$$

Digital-twin applications: short-horizon congestion prediction, incident impact assessment, dynamic signal control, and generating **live-calibrated background traffic** for AV testing that matches the statistics of a specific corridor and time of day.

### Computational Considerations

- **Scale**: microscopic simulation cost grows with vehicle count and interaction density; large city-scale runs use mesoscopic or parallel/GPU implementations.
- **Time step**: typically 0.05 to 1.0 s for car-following; smaller steps for co-simulation with vehicle dynamics and sensors; step-size must resolve the fastest modeled dynamics.
- **Synchronization**: co-simulated tools must exchange state at fixed intervals; mismatched steps or latencies introduce artifacts.
- **Parallelism**: run many independent scenarios or seeds in parallel, spatially partition networks for distributed simulation, or use GPU-accelerated batched simulators for RL and large-scale scenario testing.
- **Determinism**: seed all random number generators and log configuration for reproducibility.

### Common Pitfalls

- **Non-reactive or overly cooperative NPCs**: agents that never yield, or always yield, distort safety conclusions; use a mix calibrated to naturalistic data.
- **Homogeneous drivers**: identical parameters produce unrealistically uniform flow and miss the variance that triggers conflicts.
- **Unvalidated learned agents**: generative traffic models may produce collisions, off-road motion, or implausible dynamics unless filtered and evaluated.
- **Ignoring calibration to the target ODD**: parameters tuned for one region or road type transfer poorly.
- **Time-step and integration artifacts**: coarse steps cause unrealistic collisions, oscillations, or teleporting; car-following models can become unstable outside their valid step range.
- **Boundary effects**: open-boundary insertion and removal of vehicles, or warm-up periods, bias statistics if not handled.
- **Metrics without context**: TTC thresholds and conflict counts depend on speed, road type, and vehicle class; comparing raw values across contexts misleads.
- **Perfect information for agents**: real drivers have limited perception and delayed reactions; omitting these overstates their ability to avoid conflicts.
- **Simulator "saving" the ego**: built-in collision-avoidance in traffic simulators can override the AV under test if not disabled.
- **Single-run conclusions**: stochastic interaction requires many replications and confidence intervals.
- **Extrapolating penetration-rate results**: effects of AVs on traffic depend strongly on control design, communication assumptions, and driver adaptation.

**Conclusion**

Traffic and multi-vehicle interaction simulation spans macroscopic flow theory, microscopic car-following and lane-change models, intersection and right-of-way logic, game-theoretic and learned interaction models, and vulnerable-road-user behavior. For AV and robot validation, the decisive factor is the realism, diversity, and reactivity of background agents, which must be calibrated to the target operational design domain and validated against naturalistic data. Effective practice selects the abstraction level to match the question, co-simulates traffic with detailed vehicle and sensor models where needed, evaluates with surrogate safety and efficiency metrics across many stochastic replications, and reports uncertainty. Real-world behavior varies with region, population, infrastructure, and configuration.

**Related Topics**

- Aw-Rascle-Zhang and higher-order macroscopic traffic models
- String stability analysis and CACC platoon control
- Game-theoretic planning: Stackelberg, level-k, and SVO-aware planners
- Multi-agent reinforcement learning for merging and intersection negotiation
- Generative and diffusion-based multi-agent trajectory simulation
- Waymo Open Sim Agents and nuPlan closed-loop benchmarks
- SUMO-CARLA co-simulation and OpenSCENARIO traffic-actor control
- Pedestrian dynamics: social force, ORCA, and data-driven crowd models
- Autonomous intersection management and V2X-based cooperative driving
- Traffic digital twins, data assimilation, and connected-vehicle data fusion
- Mixed-traffic impact studies: AV penetration, capacity, and safety
- Surrogate safety assessment and conflict-based safety evaluation