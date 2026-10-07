## Warehouse and Last-Mile Delivery Robot Simulation


### Overview

**Warehouse robot simulation** models mobile robots (AMRs, AGVs, shuttles, robotic arms) operating inside a fulfillment or storage facility: navigation, traffic management, task allocation, picking, charging, and interaction with humans and infrastructure. **Last-mile delivery robot simulation** models sidewalk robots, road-going delivery vehicles, and drones that move goods from a local hub to the final recipient across public or semi-public space: pedestrians, crossings, curbs, weather, and customer handoff.

A **simulation** is a numerical model executed over time to predict system behavior. A **digital twin** couples such a model to live telemetry and system state (fleet manager, WMS, order stream) so that it can be used for monitoring and near-real-time what-if analysis. Both domains share a layered structure: physics and sensors at the bottom, robot autonomy (localization, planning, control) in the middle, and fleet and logistics logic (task allocation, routing, scheduling) at the top.

**Key Points**

- Warehouse simulation is dominated by **congestion, throughput, and orchestration**: hundreds of robots in shared aisles with deterministic layouts and predictable infrastructure.
- Last-mile simulation is dominated by **perception, social navigation, and open-world uncertainty**: sidewalks, pedestrians, crossings, weather, and unstructured environments.
- Fidelity should match the question: a fleet-sizing study needs a discrete-event or agent-based model, a navigation stack test needs physics and sensors, and a perception test needs photorealistic rendering.
- The two domains connect through the **network layer**: micro-fulfillment center output feeds last-mile dispatch, so integrated studies couple a facility model to a delivery model.

### Domain Comparison

| Aspect | Warehouse | Last-Mile Delivery |
| --- | --- | --- |
| Environment | Structured, indoor, known map | Semi-structured to open, outdoor, partially known map |
| Robot types | AMR, AGV, goods-to-person shuttle, conveyor, picking arm, forklift AMR | Sidewalk robot, small road vehicle, drone, van + robot hybrid |
| Dominant uncertainty | Task arrival, congestion, breakdowns, human interaction | Pedestrians, traffic, weather, GNSS quality, recipient availability |
| Key metrics | Throughput (lines/hour), utilization, order cycle time, deadlock rate | On-time delivery, cost per delivery, energy per km, interventions per km |
| Scale | 10 to 1000+ robots in one site | Tens to thousands of robots across a city |
| Typical simulator layer | Discrete-event/agent-based + 2D/3D physics | 3D physics + photorealistic sensors + traffic/pedestrian models |
| Safety framework | ISO 3691-4, ANSI/RIA R15.08, ISO 13849 | Local regulations (sidewalk permits), UL 4600-style safety cases |

### Layered Simulation Architecture

```mermaid
flowchart TD
    subgraph L4["Layer 4: Logistics & Demand"]
        ORD[Order stream / demand model]
        INV[Inventory & slotting]
        NET[Network: hubs, routes, time windows]
    end
    subgraph L3["Layer 3: Fleet Management"]
        TA[Task allocation]
        MAPF[Multi-robot path planning / traffic control]
        CHG[Charging & resource scheduling]
        FM[Fleet manager / WES / dispatcher]
    end
    subgraph L2["Layer 2: Robot Autonomy"]
        LOC[Localization / SLAM]
        PER[Perception]
        PLN[Local & global planning]
        CTL[Motion control]
    end
    subgraph L1["Layer 1: Physics & Sensors"]
        DYN[Robot dynamics & wheel-ground contact]
        SNS[Sensors: lidar, camera, IMU, wheel encoders, GNSS]
        WRLD[World: map, obstacles, humans, weather]
    end
    ORD --> TA
    INV --> TA
    NET --> TA
    TA --> MAPF --> FM
    CHG --> FM
    FM --> PLN
    LOC --> PLN
    PER --> PLN
    PLN --> CTL --> DYN
    DYN --> SNS
    WRLD --> SNS
    SNS --> LOC
    SNS --> PER
    DYN --> WRLD
```

Each layer can be simulated at different fidelity, and a single study typically holds lower layers abstract (for example, a robot modeled as a point with a speed profile) while exercising upper layers in detail.

### Robot Kinematics and Dynamics

#### Differential-Drive Model

The dominant warehouse and sidewalk platform. For wheel radius $r$, track width $b$, and wheel angular velocities $\omega_L, \omega_R$:

$$v = \frac{r(\omega_R + \omega_L)}{2}, \qquad \omega = \frac{r(\omega_R - \omega_L)}{b}$$



$$\dot{x} = v\cos\theta, \qquad \dot{y} = v\sin\theta, \qquad \dot{\theta} = \omega$$

#### Ackermann / Bicycle Model

For road-going delivery vehicles with wheelbase $L$ and steering angle $\delta$:

$$\dot{x} = v\cos\theta, \qquad \dot{y} = v\sin\theta, \qquad \dot{\theta} = \frac{v}{L}\tan\delta$$

#### Omnidirectional and Mecanum Platforms

Holonomic bases allow independent control of $(v_x, v_y, \omega)$, common in tight-aisle warehouse platforms. Wheel-ground slip is significant for mecanum wheels, so simulation should include a slip or friction model rather than ideal rolling.

#### Dynamic Constraints

Real robots have bounded velocity, acceleration, and jerk:

$$|v| \le v_{\max}, \quad |a| \le a_{\max}, \quad |\dot{a}| \le j_{\max}$$

Trapezoidal or S-curve velocity profiles are commonly used, and traffic-level simulations that ignore these limits overestimate throughput.

#### Payload, Slope, and Terrain Effects

- Payload changes mass and inertia, affecting acceleration limits and stopping distance.
- Last-mile robots must model curb climbing, slopes, and surface friction (wet pavement, gravel, snow).
- Energy consumption scales with mass, rolling resistance, and grade; a simple model is:

$$P = \left(m g\,C_{rr}\cos\alpha + m g \sin\alpha + \tfrac{1}{2}\rho C_d A v^2\right)v\Big/\eta$$

with rolling resistance coefficient $C_{rr}$, grade angle $\alpha$, drag coefficient $C_d$, frontal area $A$, and drivetrain efficiency $\eta$.

### Sensor Simulation

| Sensor | Warehouse Use | Last-Mile Use | Simulation Notes |
| --- | --- | --- | --- |
| 2D lidar | Primary localization and safety field | Obstacle detection | Raycast against static + dynamic geometry; noise, dropouts, reflective surfaces |
| 3D lidar | Forklift AMRs, pallet detection | Road and sidewalk perception | Ray-cast or ray-traced; reflectivity and rain/fog attenuation |
| RGB / depth camera | Barcode/pallet recognition, human detection | Traffic light, pedestrian, curb detection | Rasterized or ray-traced rendering; exposure, glare, motion blur |
| IMU | Odometry fusion | Odometry and tilt sensing | Bias random walk, noise density |
| Wheel encoders | Odometry | Odometry | Slip-induced error |
| GNSS | Rare (indoor) | Primary global position | Multipath, urban-canyon degradation, latency |
| Ultrasonic / bumper | Close-range safety | Close-range safety | Cone-shaped range models |
| Fiducial / QR floor markers | Grid-based localization | Rare | Detection probability vs. pose and lighting |

**Sim-to-real gap** is the systematic difference between simulated and real sensor or behavior data that causes performance in simulation to diverge from performance on the physical system. Mitigations: calibrate sensor models against measured data, apply domain randomization to lighting, textures, and noise, and validate perception on real data while using simulation primarily for planning and fleet behavior.

### Localization and Mapping Simulation

Common approaches to simulate and test:

- **Grid localization** with floor fiducials (Kiva-style systems): deterministic, low error, and the dominant approach in structured fulfillment.
- **2D lidar SLAM and AMCL** (adaptive Monte Carlo localization): particle filter with $N$ particles $\{x^{(i)}_t, w^{(i)}_t\}$:

$$w^{(i)}_t \propto w^{(i)}_{t-1}\,p(z_t \mid x^{(i)}_t, m)$$

- **Visual/lidar-inertial odometry and SLAM** for open environments.
- **GNSS + IMU + map-matching** (EKF) for outdoor delivery.

Simulation should inject localization failure modes: symmetric-aisle ambiguity ("kidnapped robot"), map changes (moved racking, seasonal changes outdoors), GNSS dropouts, and wheel slip.

### Navigation and Motion Planning

#### Global Planning

Graph-search planners on grid or lattice maps:

$$f(n) = g(n) + h(n)$$

A* uses this cost with an admissible heuristic $h(n)$ (for example, Euclidean or octile distance). Alternatives: Dijkstra, Theta* (any-angle), Hybrid A* (kinematically feasible), and state-lattice planners.

#### Local Planning and Obstacle Avoidance

| Method | Idea | Typical Use |
| --- | --- | --- |
| Dynamic Window Approach (DWA) | Sample velocity pairs within the dynamic window, score by goal progress, clearance, speed | Simple differential-drive avoidance |
| Timed Elastic Band (TEB) | Optimize a time-parametrized trajectory under constraints | Car-like and differential-drive with kinematic limits |
| Model Predictive Control (MPC) | Receding-horizon optimization over dynamics | Smooth tracking with constraint handling |
| Velocity Obstacles (VO / RVO / ORCA) | Choose velocities outside the collision cone with reciprocal assumptions | Multi-agent and pedestrian-rich scenes |
| Social force / learned policies | Model pedestrian interaction or learn from data | Sidewalk navigation |

The ORCA half-plane constraint for agent $A$ avoiding agent $B$ requires choosing new velocity $\mathbf{v}$ such that:

$$(\mathbf{v} - (\mathbf{v}_A^{opt} + \tfrac{1}{2}\mathbf{u}))\cdot \mathbf{n} \ge 0$$

where $\mathbf{u}$ is the smallest change in relative velocity that avoids collision within horizon $\tau$, and $\mathbf{n}$ is the outward normal of the velocity-obstacle boundary at the closest point.

### Multi-Robot Coordination

#### Multi-Agent Path Finding (MAPF)

MAPF seeks collision-free paths for $k$ agents on a graph $G = (V, E)$, minimizing either **makespan** (time until the last agent arrives) or **sum of costs**:

$$\min \sum_{i=1}^{k} \big|\pi_i\big| \quad \text{s.t. no vertex conflict } (\pi_i(t) = \pi_j(t)) \text{ and no edge/swap conflict}$$

Optimal MAPF is NP-hard. Common algorithms:

| Algorithm | Property |
| --- | --- |
| Conflict-Based Search (CBS) | Optimal; two-level search over constraints; scales to moderate agent counts |
| Enhanced CBS (ECBS) / bounded-suboptimal variants | Bounded suboptimality, better scalability |
| Prioritized Planning (Cooperative A*) | Fast, incomplete, priority-order dependent |
| Windowed / rolling-horizon planners (WHCA*, PIBT, LaCAM) | Scalable, online, near-real-time; [Unverified] exact scalability limits depend on map density |
| Traffic-rule / reservation-based (lane graphs) | Industry-common: predefined lanes, right-of-way, node reservations |

**Lifelong MAPF** models continuously arriving tasks (the realistic warehouse case), where agents receive new goals on completion; it is evaluated by **throughput** (tasks per timestep) rather than makespan.

#### Deadlock and Livelock

Deadlock occurs when robots wait on each other cyclically; livelock when they move without progress. Detection via wait-for-graph cycles:

$$\text{Deadlock} \iff \text{wait-for graph } W = (R, E_w) \text{ contains a cycle}$$

Simulation should stress-test dense, symmetric layouts (narrow aisles, cross-intersections, dead-end pick faces) where deadlocks arise, and measure recovery time and human-intervention rate.

#### Task Allocation

Assigning tasks (pick, transport, replenish) to robots is an assignment problem. For a cost matrix $C_{ij}$ (robot $i$, task $j$) and binary assignment variables $x_{ij}$:

$$\min \sum_{i,j} C_{ij}\,x_{ij} \quad \text{s.t.} \quad \sum_j x_{ij} \le 1, \;\; \sum_i x_{ij} = 1, \;\; x_{ij} \in \{0,1\}$$

Solved exactly by the Hungarian algorithm for single-task assignment in $O(n^3)$. Extensions: multi-task sequences (VRP-like), time windows, battery constraints, auction-based decentralized allocation, and learned dispatch policies.

### Warehouse System Modeling

#### Warehouse Topologies

| Topology | Description | Simulation Focus |
| --- | --- | --- |
| Goods-to-person (grid/shuttle) | Robots bring inventory pods or totes to stationary pick stations | Station utilization, queueing at pick stations, pod selection |
| Person-to-goods (AMR-assisted) | Robots follow or meet pickers on the floor | Picker-robot handoff, zone balancing |
| Sortation | Robots carry parcels to chutes by destination | Chute assignment, induction rate |
| Pallet / forklift AMR | Heavy loads in structured aisles | Turning radius, narrow aisle, fork and pallet handling |
| ASRS + AMR hybrid | Cranes/shuttles for storage, AMRs for transport | Interface buffers and blocking |

#### Order and Demand Model

Order arrivals are commonly modeled as a (possibly non-homogeneous) Poisson process with rate $\lambda(t)$ reflecting waves and peaks:

$$P(N(t+\Delta t) - N(t) = k) = \frac{(\lambda\Delta t)^k e^{-\lambda \Delta t}}{k!}$$

Lines per order, SKU popularity (often Zipf/ABC-like), and order-cutoff waves should be fitted to historical WMS data rather than assumed.

#### Slotting and Inventory Placement

Velocity-based slotting places fast-moving SKUs close to pick stations to shorten expected travel. Simulation compares policies (ABC, affinity-based, dynamic re-slotting) on total travel distance and throughput.

#### Throughput and Fleet Sizing

**Little's Law** provides quick sanity checks:

$$L = \lambda W$$

where $L$ is average work-in-process, $\lambda$ throughput, and $W$ average time in system. Fleet size $N$ is bounded by the required task rate and cycle time. If each robot completes a task in average cycle time $\bar{T}_c$ and utilization is $u$:

$$N \ge \frac{\lambda_{tasks}\,\bar{T}_c}{u}$$

Throughput as a function of fleet size typically shows three regimes: linear growth, saturation as station or aisle capacity binds, and possible decline from congestion (the "too many robots" effect). Simulation identifies the knee of this curve.

### Last-Mile Delivery System Modeling

#### Delivery Architecture Variants

```mermaid
flowchart LR
    MFC[Micro-fulfillment center / dark store] --> A1[Direct: sidewalk robot from hub]
    MFC --> A2[Van + robot: van as mobile depot]
    MFC --> A3[Drone: from hub to drop point]
    MFC --> A4[Parcel locker / pickup point network]
    A1 --> C[Customer]
    A2 --> C
    A3 --> C
    A4 --> C
    subgraph Uncertainty
        U1[Pedestrians & traffic]
        U2[Weather]
        U3[Recipient availability]
        U4[Connectivity & GNSS]
    end
    Uncertainty -.affects.-> A1
    Uncertainty -.affects.-> A2
    Uncertainty -.affects.-> A3
```

#### Vehicle Routing With Time Windows

The core optimization is the Capacitated Vehicle Routing Problem with Time Windows (CVRPTW). Objective for arcs $(i,j)$, vehicles $k$, and route-cost $c_{ij}$:

$$\min \sum_{k}\sum_{(i,j)} c_{ij}\,x_{ij}^k$$

subject to each customer visited once, capacity $\sum_i q_i y_i^k \le Q_k$ (small for sidewalk robots), and time windows $a_i \le t_i \le b_i$, with $t_j \ge t_i + s_i + \tau_{ij}$ (service time $s_i$, travel time $\tau_{ij}$). Battery range and charging visits add resource constraints. Practical solvers use metaheuristics (ALNS, tabu search) or OR-Tools.

For small-capacity robots, the problem is often closer to many short **round trips** from a hub, making hub-to-customer travel time and battery turnaround the dominant terms.

#### Delivery Time Uncertainty

Travel time on a sidewalk segment is stochastic: $\tau_{ij} \sim$ log-normal or empirical distribution reflecting pedestrians, crossings (traffic-light wait), and interventions. Simulation quantifies **on-time probability** rather than a point estimate:

$$P(\text{on-time}) = P\left(\sum_{e \in \text{route}} \tau_e + \sum_{c} w_c \le b_i\right)$$

where $w_c$ are crossing waits.

#### Crossing and Pedestrian Interaction

Road-crossing is the highest-risk sidewalk-robot maneuver. Model: signal-phase timing, vehicle arrival processes, pedestrian gap acceptance, and robot yield policies. Pedestrian motion models: social force, ORCA-based agents, or data-driven trajectory prediction. Robot behavior evaluated by **social compliance** metrics (personal-space intrusion, path deviation imposed on pedestrians, abrupt stops).

#### Handoff and Recipient Modeling

Recipient arrival delay, no-show probability, and unlocking failures (app, PIN, connectivity) drive failure attempts and re-delivery cost; model them as stochastic processes with configurable rates.

#### Energy and Charging

Battery state-of-charge (SoC) dynamics:

$$\frac{d\,\mathrm{SoC}}{dt} = -\frac{P(t)}{E_{cap}}$$

with $P(t)$ from the energy model above plus parasitic loads (compute, sensors). Charging policies (opportunistic, threshold-based, scheduled) are compared on fleet availability and total cost. Charging-station queueing follows M/M/c-like behavior, though simulation handles non-Markovian charge curves (constant-current/constant-voltage) directly.

### Simulation Paradigms and Tools

| Paradigm | Best For |
| --- | --- |
| Discrete-event simulation (DES) | Warehouse flow, stations, queues, fleet sizing; events at task start/end, arrivals |
| Agent-based simulation (ABS) | Emergent multi-robot behavior, human interaction, decentralized decisions |
| Continuous physics simulation | Navigation stack testing, contact, sensor pipelines |
| Hybrid | Physics-accurate robots in a small zone within a large DES/ABS network model |
| Data-driven / replay | Re-running logged missions against modified planners |

| Tool | Domain | Notable Characteristics |
| --- | --- | --- |
| NVIDIA Isaac Sim / Omniverse | Both | GPU physics, RTX sensors, USD scenes, warehouse assets, ROS 2 bridge, Isaac ROS |
| Gazebo (Classic / Harmonic) | Both | Open source; ROS integration; ODE/Bullet/DART physics; large model ecosystem |
| Webots | Both | Open source, cross-platform, ROS 2 interface |
| CoppeliaSim | Both | Multi-physics-engine support, scriptable |
| Unity / Unreal-based simulators | Last-mile | Photorealistic rendering, pedestrian crowds, traffic |
| CARLA | Last-mile (road vehicles) | Urban driving simulation with pedestrians and traffic; adaptable to delivery vehicles |
| AnyLogic / Simio / FlexSim | Warehouse | DES/ABS/hybrid with 3D visualization, commercial, logistics libraries, [Unverified] robot-specific modules vary by version |
| SimPy / Mesa | Both | Open-source Python DES and ABM libraries |
| Nav2 + Gazebo/Isaac | Both | ROS 2 navigation stack testing |
| Open-RMF | Warehouse/hospitals/buildings | Multi-fleet interoperability and traffic management for heterogeneous robot fleets |
| Vendor fleet simulators (e.g., MiR, Locus, Fetch, OTTO, Geek+) | Warehouse | Proprietary fleet-manager emulation; [Unverified] availability varies by vendor |
| SUMO / MATSim | Last-mile | Urban traffic and mobility-scale simulation for van and vehicle components |

[Unverified] Versions, licensing, and maintenance status change; verify against current project documentation before selection.

### Worked Example: Warehouse Fleet DES With Congestion

A SimPy model of a goods-to-person warehouse where AMRs fetch totes and deliver them to pick stations, with a shared aisle resource modeling congestion.

**Example**

```python
import random
import statistics
import simpy

SEED = 7
SHIFT_S = 8 * 3600
ORDERS_PER_HR = 1000
STATIONS = 8
AISLE_LANES = 6                # shared lane capacity: proxy for congestion
TRAVEL_MEAN_S = 50             # storage <-> station one-way travel
PICK_MEAN_S = 18               # human/robotic pick time at station
CHARGE_TRIGGER = 0.25          # SoC threshold
DRAIN_PER_TASK = 0.012         # SoC fraction per task
CHARGE_S = 900                 # full charge duration

class Robot:
    def __init__(self, rid):
        self.id = rid
        self.soc = random.uniform(0.6, 1.0)

def handle_order(env, order_id, robot_pool, aisle, stations, charge_bays, metrics):
    t0 = env.now
    robot = yield robot_pool.get()
    # Charge if low
    if robot.soc < CHARGE_TRIGGER:
        with charge_bays.request() as cb:
            yield cb
            yield env.timeout(CHARGE_S)
            robot.soc = 1.0
    # Travel to storage through shared aisle (congestion proxy)
    with aisle.request() as lane:
        yield lane
        yield env.timeout(random.expovariate(1 / TRAVEL_MEAN_S))
    # Deliver to a pick station
    with stations.request() as st:
        yield st
        yield env.timeout(random.expovariate(1 / PICK_MEAN_S))
    # Return trip through aisle
    with aisle.request() as lane:
        yield lane
        yield env.timeout(random.expovariate(1 / TRAVEL_MEAN_S))
    robot.soc -= DRAIN_PER_TASK
    yield robot_pool.put(robot)
    metrics["cycle"].append(env.now - t0)

def order_source(env, robot_pool, aisle, stations, charge_bays, metrics):
    i = 0
    mean_gap = 3600 / ORDERS_PER_HR
    while True:
        yield env.timeout(random.expovariate(1 / mean_gap))
        i += 1
        env.process(handle_order(env, i, robot_pool, aisle, stations, charge_bays, metrics))

def run(n_robots, seed=SEED):
    random.seed(seed)
    env = simpy.Environment()
    robot_pool = simpy.Store(env)
    for r in range(n_robots):
        robot_pool.put(Robot(r))
    aisle = simpy.Resource(env, capacity=AISLE_LANES)
    stations = simpy.Resource(env, capacity=STATIONS)
    charge_bays = simpy.Resource(env, capacity=4)
    metrics = {"cycle": []}
    env.process(order_source(env, robot_pool, aisle, stations, charge_bays, metrics))
    env.run(until=SHIFT_S)
    c = metrics["cycle"]
    return {
        "robots": n_robots,
        "completed": len(c),
        "mean_cycle_s": round(statistics.mean(c), 1) if c else None,
        "p95_cycle_s": round(statistics.quantiles(c, n=20)[-1], 1) if len(c) > 20 else None,
    }

if __name__ == "__main__":
    for n in (20, 30, 40, 60, 80):
        print(run(n))
```

**Output** (illustrative shape only)

```plaintext
{'robots': 20, 'completed': ..., 'mean_cycle_s': ..., 'p95_cycle_s': ...}
{'robots': 30, ...}
...
```

**Key Points**

- Expected qualitative behavior: cycle time falls as robots are added until aisle or station capacity binds, after which extra robots add no benefit (and in a physical system may worsen congestion).
- The single aisle resource is a coarse congestion proxy; higher-fidelity studies embed a graph-based traffic model with per-edge and per-node reservations.
- Run multiple seeds per configuration and report confidence intervals; single-run results are unreliable for stochastic models.

### Worked Example: Multi-Robot Path Planning on a Warehouse Grid

A compact prioritized (cooperative) A* planner with space-time reservations.

```python
import heapq
from itertools import count

GRID = [
    "..........",
    ".####.###.",
    "..........",
    ".###.####.",
    "..........",
]
H, W = len(GRID), len(GRID[0])
MOVES = [(0, 0), (1, 0), (-1, 0), (0, 1), (0, -1)]   # wait + 4-connected

def passable(r, c):
    return 0 <= r < H and 0 <= c < W and GRID[r][c] == "."

def plan(start, goal, reserved_v, reserved_e, t_max=60):
    """Space-time A*; reserved_v: set[(r,c,t)], reserved_e: set[(r0,c0,r1,c1,t)] for swap-conflicts."""
    h = lambda r, c: abs(r - goal[0]) + abs(c - goal[1])
    tie = count()
    open_set = [(h(*start), next(tie), 0, start, None)]
    came = {}
    g = {(start, 0): 0}
    while open_set:
        _, _, t, cur, parent = heapq.heappop(open_set)
        if cur == goal and not any((goal[0], goal[1], tt) in reserved_v for tt in range(t, t + 5)):
            path = [(cur, t)]
            key = (cur, t)
            while key in came:
                key = came[key]
                path.append(key)
            return [p for p, _ in reversed(path)]
        if t >= t_max:
            continue
        for dr, dc in MOVES:
            nxt = (cur[0] + dr, cur[1] + dc)
            if not passable(*nxt):
                continue
            if (nxt[0], nxt[1], t + 1) in reserved_v:
                continue
            if (nxt[0], nxt[1], cur[0], cur[1], t) in reserved_e:   # swap conflict
                continue
            key = (nxt, t + 1)
            if key not in g or t + 1 < g[key]:
                g[key] = t + 1
                came[key] = (cur, t)
                heapq.heappush(open_set, (t + 1 + h(*nxt), next(tie), t + 1, nxt, cur))
    return None

def prioritized_plan(agents):
    reserved_v, reserved_e, paths = set(), set(), {}
    for aid, (s, g_) in enumerate(agents):
        p = plan(s, g_, reserved_v, reserved_e)
        if p is None:
            paths[aid] = None
            continue
        paths[aid] = p
        for t, cell in enumerate(p):
            reserved_v.add((cell[0], cell[1], t))
            if t + 1 < len(p):
                nxt = p[t + 1]
                reserved_e.add((cell[0], cell[1], nxt[0], nxt[1], t))
        # hold goal cell briefly to avoid immediate re-entry
        for extra in range(1, 6):
            reserved_v.add((p[-1][0], p[-1][1], len(p) - 1 + extra))
    return paths

agents = [((0, 0), (4, 9)), ((4, 9), (0, 0)), ((2, 0), (2, 9)), ((2, 9), (2, 0))]
for aid, p in prioritized_plan(agents).items():
    print(aid, None if p is None else f"len={len(p)-1}", p[:6] if p else "")
```

**Key Points**

- Reservation of vertex (space-time) and edge (swap) conflicts prevents both same-cell and head-on crossings.
- Prioritized planning is fast but incomplete and order-sensitive; for critical layouts compare against CBS or LaCAM-style planners and measure sum-of-costs suboptimality.
- Real fleets add robot footprint, turning cost, kinodynamic limits, and execution uncertainty that grid MAPF abstracts away, so plans are executed through a traffic-management layer with replanning.

### Worked Example: Last-Mile Robot Delivery Simulation

An event-driven model of a hub dispatching sidewalk robots over a road network with stochastic travel times, crossings, and recipient no-shows.

```python
import heapq
import random
import statistics
from dataclasses import dataclass, field

random.seed(3)

@dataclass(order=True)
class Event:
    t: float
    kind: str = field(compare=False)
    data: dict = field(compare=False, default_factory=dict)

N_ROBOTS = 12
N_ORDERS = 200
SIM_END_S = 4 * 3600
SPEED_MPS = 1.6
CROSSING_WAIT = (10, 60)          # s, uniform
INTERVENTION_P_PER_KM = 0.15      # remote-assist events per km
INTERVENTION_S = (20, 90)
NO_SHOW_P = 0.06
BATTERY_KM = 20.0

def route_length_km():
    return random.uniform(0.4, 2.5)

def crossings_for(km):
    return max(0, int(random.gauss(km * 2.0, 1.0)))

def leg_time(km):
    t = km * 1000 / SPEED_MPS
    for _ in range(crossings_for(km)):
        t += random.uniform(*CROSSING_WAIT)
    if random.random() < INTERVENTION_P_PER_KM * km:
        t += random.uniform(*INTERVENTION_S)
    return t

events, queue, results = [], [], []
idle = list(range(N_ROBOTS))
batt = {r: BATTERY_KM for r in range(N_ROBOTS)}

for i in range(N_ORDERS):
    heapq.heappush(events, Event(random.uniform(0, 2.5 * 3600), "order", {"id": i}))

def dispatch(now):
    while idle and queue:
        r = idle.pop(0)
        oid, placed, km = queue.pop(0)
        if batt[r] < 2 * km:                       # needs charging
            heapq.heappush(events, Event(now + 1200, "charged", {"robot": r}))
            queue.insert(0, (oid, placed, km))
            continue
        t_out = leg_time(km)
        handoff = random.uniform(15, 60)
        no_show = random.random() < NO_SHOW_P
        t_back = leg_time(km)
        batt[r] -= 2 * km
        done = now + t_out + handoff
        heapq.heappush(events, Event(now + t_out + handoff + t_back, "return",
                                     {"robot": r, "order": oid, "placed": placed,
                                      "delivered_at": done, "failed": no_show}))

while events:
    ev = heapq.heappop(events)
    if ev.t > SIM_END_S:
        break
    if ev.kind == "order":
        queue.append((ev.data["id"], ev.t, route_length_km()))
        dispatch(ev.t)
    elif ev.kind == "return":
        idle.append(ev.data["robot"])
        results.append((ev.data["delivered_at"] - ev.data["placed"], ev.data["failed"]))
        dispatch(ev.t)
    elif ev.kind == "charged":
        batt[ev.data["robot"]] = BATTERY_KM
        idle.append(ev.data["robot"])
        dispatch(ev.t)

lat = [r[0] for r in results if not r[1]]
print(f"Completed: {len(results)}, failed handoffs: {sum(r[1] for r in results)}")
print(f"Mean delivery latency: {statistics.mean(lat)/60:.1f} min; p95: {statistics.quantiles(lat, n=20)[-1]/60:.1f} min")
```

**Key Points**

- Extend this skeleton with a real road/sidewalk graph, learned or empirical travel-time distributions, time windows, and charging-station queueing.
- Report distributions (mean, p95, on-time probability) and cost-per-delivery, not only means.
- Random parameters shown are illustrative placeholders and must be calibrated from operational data.

### ROS 2 and Simulator Integration Pattern

A typical navigation-in-simulation stack for either domain:

```mermaid
sequenceDiagram
    participant Sim as Simulator (Gazebo / Isaac Sim)
    participant Bridge as ros_gz_bridge / Isaac ROS bridge
    participant Loc as Localization (AMCL / SLAM)
    participant Nav as Nav2 (planner, controller, BT navigator)
    participant Fleet as Fleet Manager / Open-RMF adapter

    Sim->>Bridge: lidar, camera, IMU, odometry, clock
    Bridge->>Loc: /scan, /imu, /odom
    Loc->>Nav: map->odom->base_link transforms
    Fleet->>Nav: NavigateToPose goal
    Nav->>Bridge: /cmd_vel
    Bridge->>Sim: velocity command
    Sim->>Bridge: updated robot state
    Nav->>Fleet: feedback / result / failure
```

Typical setup steps (Nav2 with a simulated TurtleBot-class or custom robot):

```bash
# ROS 2 (Humble/Jazzy or later; verify against current distribution support)
sudo apt install ros-$ROS_DISTRO-navigation2 ros-$ROS_DISTRO-nav2-bringup \
                 ros-$ROS_DISTRO-ros-gz ros-$ROS_DISTRO-slam-toolbox

# Launch a simulated robot in a warehouse world (package and file names vary; illustrative)
ros2 launch nav2_bringup tb4_simulation_launch.py headless:=False

# Send a navigation goal
ros2 action send_goal /navigate_to_pose nav2_msgs/action/NavigateToPose \
  "{pose: {header: {frame_id: map}, pose: {position: {x: 5.0, y: 2.0}, orientation: {w: 1.0}}}}"
```

[Unverified] Package names, launch files, and parameters change between ROS 2 distributions and Nav2 versions; consult current documentation.

**Open-RMF** provides a standard for coordinating heterogeneous fleets: fleet adapters translate vendor APIs to a common interface, a traffic schedule detects and resolves conflicts, and a task dispatcher allocates work. Simulating an Open-RMF deployment with multiple fleet adapters against a shared traffic schedule is a common integration test.

### Human-Robot Interaction and Safety

#### Warehouse Safety Mechanisms to Simulate

- **Safety-rated lidar protective fields**: nested warning and protective zones that scale with speed; the stopping distance constraint is:

$$d_{stop} = v\,t_{react} + \frac{v^2}{2 a_{brake}} + d_{margin}$$

where $t_{react}$ includes sensor, processing, and actuator latency. Field size must exceed $d_{stop}$ at the maximum operating speed.

- **Speed and separation monitoring (SSM)** (from ISO/TS 15066 concepts): protective separation distance depends on human and robot speeds and stopping performance.
- **Zones**: restricted robot-only zones, mixed zones with reduced speed limits, and manual-override areas.
- **Emergency stop and fault handling**: E-stop propagation across the fleet, safe-state definitions, and recovery sequencing.

Relevant standards: ISO 3691-4 (driverless industrial trucks), ANSI/RIA R15.08 (industrial mobile robots), ISO 13849 (safety-related control systems), IEC 61508 (functional safety), ISO 10218 (industrial robot arms, for picking cells) [Unverified: confirm current editions and applicability].

#### Last-Mile Safety and Social Compliance

- Operating speed limits on sidewalks, yield behavior at crossings, and safe stopping distance around vulnerable road users.
- Remote-assist ("teleoperation") handoff: model operator availability, latency, and interventions per kilometer as a capacity constraint on fleet size (operators per robot).
- Fail-safe behavior on lost connectivity: stop-and-wait versus continue-to-safe-place policies.

### Metrics and Evaluation

| Category | Warehouse Metrics | Last-Mile Metrics |
| --- | --- | --- |
| Productivity | Throughput (lines/hour), order cycle time, station utilization, robot utilization | Deliveries per robot-hour, on-time rate, delivery latency |
| Efficiency | Travel distance per task, idle time, charging overhead | Energy per km, cost per delivery, empty-return fraction |
| Reliability | Deadlock count and duration, replan rate, mean time between interventions | Interventions per km, mission success rate, stuck events |
| Safety | Protective-field trips, near-miss count, minimum human distance | Minimum pedestrian distance, hard-brake events, rule violations |
| Service | Order lateness, SLA breach rate | Failed handoff rate, customer wait time |
| Scalability | Throughput vs. fleet-size curve, compute per planning cycle | Fleet size vs. operator ratio, backend latency |

**Statistical rigor**: report confidence intervals from independent replications:

$$\bar{x} \pm t_{n-1,\,1-\alpha/2}\,\frac{s}{\sqrt{n}}$$

Use common random numbers (same seeds across compared configurations) to reduce variance when comparing policies, discard warm-up transients, and vary layout, demand, and failure parameters through designed experiments (factorial, Latin hypercube).

### Digital Twin Integration

```mermaid
flowchart LR
    subgraph Real["Physical Operation"]
        R1[Robot fleet]
        R2[WMS / WES / OMS]
        R3[Fleet manager telemetry]
        R4[Facility sensors / cameras]
    end
    subgraph Twin["Digital Twin"]
        S1[State ingestion & sync]
        S2[Layout / map model]
        S3[Simulation engine DES + physics]
        S4[Scenario runner & optimizer]
    end
    subgraph Out["Decisions"]
        D1[Fleet-size & layout what-if]
        D2[Dispatch / slotting policy tuning]
        D3[Predictive alerts: congestion, battery, backlog]
    end
    Real --> S1 --> S2 --> S3 --> S4 --> Out
    Out -.approved changes.-> R3
```

Common twin use cases: peak-season capacity planning, layout changes before physical rework, testing fleet-manager software updates against historical order and telemetry replays, and predicting congestion a few minutes ahead using the twin initialized from live state.

### Validation and Calibration

- **Input modeling**: fit order arrivals, service times, and failure rates from logs; use empirical distributions when parametric fits are poor (goodness-of-fit via Kolmogorov-Smirnov or Anderson-Darling).
- **Historical replay validation**: feed recorded order streams into the model and compare simulated throughput, cycle times, and robot utilization against actuals.
- **Component validation**: verify robot kinematics, speed profiles, and turning behavior against measured tests; calibrate sensor noise from bag recordings.
- **Sensitivity analysis**: rank which parameters (travel speed, pick time, robot count, failure rate) most influence KPIs.
- **Face validation**: operations staff review animated runs for unrealistic behavior (teleporting, passing through each other, unrealistic queueing).
- **Drift monitoring**: continuously compare twin predictions to observed outcomes and recalibrate when error grows.

### Common Pitfalls

- **Ignoring dynamic limits**: point-mass robots with instant acceleration overstate throughput.
- **Congestion under-modeling**: treating aisles as infinite capacity hides the saturation knee and deadlock risk.
- **Unrealistic pedestrians**: scripted, non-reactive humans fail to exercise social navigation and produce misleading safety statistics.
- **Perfect localization and communication**: hiding localization errors, Wi-Fi/5G dead zones, and latency masks a major class of field failures.
- **Single-seed conclusions**: stochastic simulations require replications and confidence intervals.
- **Static demand**: ignoring waves, peaks, and seasonal variation leads to undersized fleets.
- **Battery blind spots**: omitting charging queues, degradation, and cold-weather capacity loss.
- **Overfitting planners to test maps**: validate on held-out layouts and randomly generated maps.
- **Scale mismatch**: algorithms that work at 20 robots may collapse at 500 in planning latency or communication load; test at target scale.
- **Neglecting the human workflow**: pick-station operators, replenishment staff, and exception handling often bound real throughput more than robot count.

**Conclusion**

Warehouse and last-mile delivery robot simulation combines physics-level robot and sensor models, navigation and multi-robot coordination algorithms, and logistics-level discrete-event or agent-based system models. Warehouse studies emphasize congestion, throughput, task allocation, and safe human-robot co-existence in structured facilities; last-mile studies emphasize perception, social navigation, crossings, energy, routing under uncertainty, and remote-assist capacity in open environments. Effective practice matches fidelity to the decision, validates models against operational data, evaluates with replicated stochastic experiments, and connects simulation to live operations through a digital twin. Actual field behavior varies with hardware, environment, configuration, and operating conditions.

**Related Topics**

- Multi-agent path finding: CBS, ECBS, PIBT, LaCAM, and lifelong MAPF benchmarks
- Open-RMF architecture and multi-fleet interoperability
- Nav2 behavior trees, costmap layers, and controller plugins
- Social navigation and pedestrian trajectory prediction
- Reinforcement learning for dispatch, traffic control, and navigation
- Goods-to-person system design and slotting optimization
- Robotic picking and manipulation simulation (grasp planning, bin picking, Isaac Sim / MuJoCo)
- Vehicle routing (CVRPTW) with OR-Tools and electric-vehicle charging constraints
- Teleoperation and remote-assist system design for delivery fleets
- Sidewalk and road-crossing regulation, permitting, and safety cases (UL 4600-style)
- Sim-to-real transfer and domain randomization for warehouse perception
- Micro-fulfillment center design and integrated network digital twins