## Supply Chain and Logistics Digital Twins


### Overview

A **supply chain digital twin (SCDT)** is a continuously synchronized virtual representation of a supply network: its physical assets (factories, warehouses, vehicles, ports), flows (materials, inventory, information, cash), and policies (sourcing rules, replenishment logic, routing). It ingests operational data, simulates future behavior, and supports decisions ranging from strategic network design to real-time exception handling.

A **digital twin** in general is a virtual model that is coupled to its physical counterpart through a data connection, enabling monitoring, prediction, and optimization. A **simulation** is a model executed over time to study system behavior; in an SCDT, simulation is the predictive engine, while the twin adds live data synchronization and closed-loop decision support.

**Key Points**

- Supply chains are networks of interacting agents with stochastic demand, lead times, and disruptions; twins model this variability explicitly.
- Twins operate at three decision horizons: **strategic** (network design, years), **tactical** (S&OP, inventory policy, weeks to months), and **operational** (dispatch, slotting, exception response, minutes to days).
- Robotics and automation context: AMRs/AGVs, ASRS, conveyors, palletizing cells, and robotic picking are modeled at the facility level and roll up into network-level throughput and lead-time behavior.
- Value depends on data fidelity, model validity, and integration with execution systems (ERP, WMS, TMS, MES).

### Scope and Twin Levels

| Level | Scope | Typical Questions | Dominant Method |
| --- | --- | --- | --- |
| Network | Plants, DCs, suppliers, lanes | Where to place a DC? What if a port closes? | Optimization + discrete-event/agent-based simulation |
| Inventory/Planning | SKU-location policies | What safety stock meets a service level under lead-time variability? | Stochastic simulation, MEIO |
| Warehouse/Facility | Racks, robots, conveyors, labor | Will 40 AMRs sustain 1,200 orders/hour? | Discrete-event simulation, 3D physics |
| Transport | Fleets, routes, cross-docks | Which routing minimizes late deliveries under traffic? | VRP optimization, DES, agent-based |
| Asset/Item | Pallet, container, vehicle | Is this cold-chain shipment at risk? | Sensor fusion, state estimation, ML |

### Reference Architecture

```mermaid
flowchart LR
    subgraph Physical["Physical Supply Chain"]
        S[Suppliers]
        F[Factories]
        W[Warehouses / DCs]
        T[Transport Fleet]
        C[Customers]
    end
    subgraph Sources["Data Sources"]
        ERP[ERP]
        WMS[WMS]
        TMS[TMS]
        IOT[IoT / RFID / GPS / Telematics]
        EXT[External: weather, traffic, port, market]
    end
    subgraph Platform["Digital Twin Platform"]
        ING[Ingestion & Streaming]
        DL[Data Lake / Time-Series Store]
        KG[Twin Graph / Asset Model]
        SIM[Simulation Engine: DES + ABM + Physics]
        OPT[Optimization Solvers]
        ML[Forecasting & Anomaly ML]
        ORCH[Scenario & Experiment Orchestrator]
    end
    subgraph Consumers["Decision Layer"]
        DASH[Control Tower Dashboard]
        API[Recommendation API]
        CTRL[Execution Write-back]
    end
    Physical --> Sources
    Sources --> ING --> DL --> KG
    KG --> SIM
    KG --> OPT
    DL --> ML --> SIM
    SIM --> ORCH
    OPT --> ORCH
    ORCH --> DASH
    ORCH --> API --> CTRL --> Physical
```

**Layer responsibilities**

- **Ingestion**: batch (ERP extracts) and streaming (MQTT/Kafka from IoT, GPS, WMS events).
- **Twin graph**: nodes (sites, SKUs, vehicles), edges (lanes, BOM relations), and time-varying state attached to each.
- **Simulation engine**: executes what-if scenarios against the current synchronized state.
- **Optimization**: solves planning problems (network design, routing, allocation) that simulation then stress-tests under uncertainty.
- **Write-back**: pushes approved decisions to execution systems (human-in-the-loop by default).

### Modeling Paradigms

#### Discrete-Event Simulation (DES)

State changes only at discrete event times (order arrival, truck departure, robot task completion). It is the standard method for warehouses, cross-docks, and port terminals.

Core loop: maintain a future-event list ordered by timestamp, pop the earliest event, advance the clock, execute its handler, and schedule follow-on events.

#### Agent-Based Modeling (ABM)

Autonomous agents (suppliers, carriers, retailers, individual robots) with local decision rules interact to produce emergent network behavior, such as the bullwhip effect or congestion. Suited to networks where behavior is decentralized.

#### System Dynamics

Stock-and-flow models with feedback loops, used for aggregate, strategic dynamics (capacity adjustment delays, demand amplification).

#### Physics-Based / 3D Simulation

Rigid-body and kinematic simulation of robots, grippers, and material handling. It validates layouts, reachability, collision-free motion, and cycle times, and feeds calibrated service-time distributions into higher-level DES models.

#### Hybrid Multi-Method

Production twins typically combine methods: physics-derived cycle times inform DES facility models, which are nested inside an ABM network model, which is driven by ML demand forecasts.

### Core Mathematical Foundations

#### Inventory Policy and Safety Stock

For a continuous-review $(s, S)$ or reorder-point policy with lead time $L$ and demand per period having mean $\mu_d$ and standard deviation $\sigma_d$, and lead time with mean $\mu_L$ and standard deviation $\sigma_L$, the standard-deviation of demand during lead time is:

$$\sigma_{DLT} = \sqrt{\mu_L \sigma_d^2 + \mu_d^2 \sigma_L^2}$$

Safety stock for a target cycle service level $\alpha$:

$$SS = z_{\alpha} \, \sigma_{DLT}$$

where $z_{\alpha}$ is the standard normal quantile. The reorder point is $ROP = \mu_d \mu_L + SS$. This assumes approximately normal lead-time demand; a twin can replace this analytic approximation with simulated empirical distributions when demand is intermittent or skewed.

#### Little's Law

For any stable system in steady state:

$$L = \lambda W$$

where $L$ is average work-in-process (items in system), $\lambda$ is average throughput, and $W$ is average time in system. This gives quick sanity checks for warehouse and pipeline models: for example, if a DC processes $\lambda = 500$ orders/hour with average dwell $W = 0.4$ hours, then average orders in process is $L = 200$.

#### Bullwhip Effect

Order-variance amplification across echelons is commonly characterized (for an order-up-to policy with moving-average forecasting over $p$ periods and lead time $L$) by the lower bound:

$$\frac{\operatorname{Var}(q)}{\operatorname{Var}(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

where $q$ is orders placed and $D$ is demand. Twins quantify this empirically per echelon and test mitigation (information sharing, smaller batch sizes, shorter lead times).

#### Queueing for Facilities

For an M/M/c station (Poisson arrivals rate $\lambda$, exponential service rate $\mu$ per server, $c$ servers), utilization is:

$$\rho = \frac{\lambda}{c \mu}$$

and the system is stable only if $\rho < 1$. Real robot-fleet stations rarely satisfy Markovian assumptions, which is a primary reason to simulate rather than rely on closed-form results.

#### Vehicle Routing Problem (VRP)

Minimize total route cost over binary arc variables $x_{ij}^k$ for vehicle $k$:

$$\min \sum_{k \in K} \sum_{(i,j) \in A} c_{ij} \, x_{ij}^k$$

subject to each customer served exactly once, vehicle capacity limits $\sum_i q_i y_i^k \le Q$, route continuity, and (for VRPTW) time-window constraints $a_i \le t_i \le b_i$. VRP is NP-hard; production systems use metaheuristics (e.g., adaptive large neighborhood search) or solver libraries rather than exact MIP for large instances.

### Data Model and Synchronization

#### Twin State Schema (Example)

```json
{
  "twin_id": "dc-manila-01",
  "type": "warehouse",
  "as_of": "2026-09-28T02:15:00Z",
  "state": {
    "inventory": [
      {"sku": "SKU-1042", "on_hand": 1840, "allocated": 220, "location_zone": "A3"}
    ],
    "resources": {
      "amr_fleet": {"total": 40, "idle": 6, "charging": 4, "active": 30},
      "dock_doors": {"total": 12, "occupied": 9}
    },
    "queues": {"inbound_trucks": 3, "pick_backlog_orders": 412}
  },
  "parameters": {
    "amr_speed_mps": 1.5,
    "pick_time_s": {"dist": "lognormal", "mu": 2.3, "sigma": 0.4}
  }
}
```

#### Synchronization Modes

| Mode | Description | Use |
| --- | --- | --- |
| Snapshot init | Initialize a scenario from current state, then run offline | What-if analysis |
| Streaming update | Continuous state correction from events | Real-time monitoring |
| Rolling horizon | Re-simulate forward at fixed intervals from fresh state | Operational planning |
| Closed loop | Decisions written back to execution | Autonomous dispatch |

**State estimation** reconciles noisy or missing observations with the model. A common approach is a Kalman or particle filter for continuous states (vehicle position, ETA) and event-log replay for discrete states (inventory).

### Building Blocks by Domain

#### Warehouse and Fulfillment Twin

Modeled elements: storage topology, pick paths, AMR/AGV traffic, conveyor segments, ASRS cranes, packing stations, labor shifts, and order waves.

Typical analyses:

- Throughput versus fleet size and layout
- Congestion and deadlock in aisle networks
- Slotting strategy (ABC, velocity-based, affinity-based)
- Charging schedule versus task completion
- Order batching and wave release policy

#### Transportation and Logistics Twin

Modeled elements: road/rail/air/sea network, vehicle capacities, driver hours-of-service rules, dock schedules, and cross-dock transfers.

Typical analyses:

- Dynamic re-routing on delay events
- ETA prediction with uncertainty bands
- Mode-shift and consolidation strategy
- Last-mile delivery cost versus service window

#### Inventory and Network Twin

Modeled elements: multi-echelon inventory positions, replenishment lead times, sourcing rules, BOMs, and capacity constraints.

Typical analyses:

- Multi-echelon inventory optimization (MEIO)
- Supplier-disruption impact and time-to-recover
- Network redesign (facility location, capacity sizing)
- Service-level versus working-capital tradeoff

### Worked Example: Warehouse AMR Fleet DES

The following Python example uses SimPy to model an order-picking process with a pool of AMRs, and estimates order cycle time versus fleet size.

**Example**

```python
import random
import statistics
import simpy

RANDOM_SEED = 42
SIM_TIME_S = 8 * 3600          # 8-hour shift
ORDER_RATE_PER_HR = 900        # mean arrivals per hour
TRAVEL_MEAN_S = 45             # AMR travel time, one way
PICK_MEAN_S = 20               # pick station service time
PACK_MEAN_S = 15               # pack station service time

def order_process(env, name, amrs, pick_stations, packers, cycle_times):
    arrival = env.now
    # Acquire an AMR, travel to storage, return to pick station
    with amrs.request() as amr_req:
        yield amr_req
        yield env.timeout(random.expovariate(1 / TRAVEL_MEAN_S))
        with pick_stations.request() as pick_req:
            yield pick_req
            yield env.timeout(random.expovariate(1 / PICK_MEAN_S))
        yield env.timeout(random.expovariate(1 / TRAVEL_MEAN_S))
    with packers.request() as pack_req:
        yield pack_req
        yield env.timeout(random.expovariate(1 / PACK_MEAN_S))
    cycle_times.append(env.now - arrival)

def order_generator(env, amrs, pick_stations, packers, cycle_times):
    i = 0
    mean_interarrival = 3600 / ORDER_RATE_PER_HR
    while True:
        yield env.timeout(random.expovariate(1 / mean_interarrival))
        i += 1
        env.process(order_process(env, f"order-{i}", amrs, pick_stations, packers, cycle_times))

def run(fleet_size, n_pickers=6, n_packers=4, seed=RANDOM_SEED):
    random.seed(seed)
    env = simpy.Environment()
    amrs = simpy.Resource(env, capacity=fleet_size)
    pick_stations = simpy.Resource(env, capacity=n_pickers)
    packers = simpy.Resource(env, capacity=n_packers)
    cycle_times = []
    env.process(order_generator(env, amrs, pick_stations, packers, cycle_times))
    env.run(until=SIM_TIME_S)
    return {
        "fleet": fleet_size,
        "orders_completed": len(cycle_times),
        "mean_cycle_s": statistics.mean(cycle_times),
        "p95_cycle_s": statistics.quantiles(cycle_times, n=20)[-1],
    }

if __name__ == "__main__":
    for n in (15, 20, 25, 30, 40):
        print(run(n))
```

**Output** (illustrative shape only; actual values depend on seed and parameters)

```plaintext
{'fleet': 15, 'orders_completed': ..., 'mean_cycle_s': ..., 'p95_cycle_s': ...}
{'fleet': 20, ...}
...
```

Expected qualitative behavior: as fleet size rises past the point where AMR utilization $\rho < 1$, mean and p95 cycle time drop sharply, then flatten as the bottleneck shifts to pick or pack stations. Replicate each configuration across many random seeds and report confidence intervals rather than a single run.

### Worked Example: Safety Stock via Monte Carlo

A twin can replace closed-form safety stock with simulated lead-time demand.

```python
import numpy as np

rng = np.random.default_rng(7)
N = 100_000
mu_d, sigma_d = 120.0, 35.0          # daily demand
mu_L, sigma_L = 9.0, 2.5             # lead time (days)

# Sample lead time (truncated to >=1 day, rounded), then demand over that lead time
L = np.clip(np.round(rng.normal(mu_L, sigma_L, N)), 1, None).astype(int)
ltd = np.array([rng.normal(mu_d, sigma_d, l).clip(min=0).sum() for l in L])

service_level = 0.97
rop = np.quantile(ltd, service_level)
ss = rop - ltd.mean()
print(f"ROP={rop:.0f}, SS={ss:.0f}")
```

**Key Points**

- The empirical quantile captures skew and truncation that the normal-approximation formula ignores.
- Sensitivity to $\sigma_L$ is typically large, so lead-time variability data quality often dominates result quality.

### Disruption and Resilience Simulation

Common disruption scenarios: port closure, supplier outage, demand spike, transport strike, capacity loss, and cyber or system outage.

**Resilience metrics**

- **Time to Survive (TTS)**: how long the network can meet demand from buffer inventory after a node fails.
- **Time to Recover (TTR)**: time until full service is restored.
- **Performance impact curve**: service level versus time, whose area between baseline and disrupted trajectories quantifies total loss:

$$\text{Loss} = \int_{t_0}^{t_1} \big(P_{\text{baseline}}(t) - P_{\text{disrupted}}(t)\big)\, dt$$

**Experiment design**

1. Define the disruption (node, start time, duration, severity).
2. Define mitigation levers (safety stock, dual sourcing, expedite, reroute).
3. Run a factorial or Latin hypercube design across levers and disruption parameters.
4. Aggregate over replications; compare distributions of Loss, TTS, TTR.

### Optimization Integration

Simulation evaluates a policy; optimization searches for a good one. Common couplings:

- **Simulation-optimization**: black-box search (Bayesian optimization, evolutionary algorithms, OptQuest-style methods) over policy parameters such as $(s, S)$ levels or fleet size, with simulation as the objective evaluator.
- **Optimize-then-simulate**: solve a deterministic MIP for network design or routes, then stress-test the solution under stochastic simulation to expose fragility.
- **Rolling-horizon MPC**: at each interval, re-optimize dispatch or routing from the synchronized twin state, execute the first decisions, and repeat.
- **Reinforcement learning**: train a dispatch or replenishment policy inside the twin as a simulated environment, then validate on held-out scenarios before deployment.

### Real-Time Control Tower Pattern

```mermaid
sequenceDiagram
    participant Sensor as IoT / Telematics
    participant Stream as Event Stream
    participant Twin as Twin State Store
    participant Detect as Anomaly / ETA Model
    participant Sim as Fast Forward Simulation
    participant Human as Planner
    participant Exec as TMS / WMS

    Sensor->>Stream: shipment delay event
    Stream->>Twin: update shipment state
    Twin->>Detect: state change
    Detect->>Sim: risk of missing delivery window
    Sim->>Sim: evaluate reroute / expedite / rebalance options
    Sim->>Human: ranked options with predicted cost and service impact
    Human->>Exec: approve option
    Exec->>Sensor: updated instructions
```

### Technology Landscape

| Category | Representative Options |
| --- | --- |
| DES / ABM engines | SimPy, AnyLogic, Simio, FlexSim, Arena, Mesa (ABM), Salabim |
| Physics / robotics simulation | NVIDIA Isaac Sim / Omniverse, Gazebo, Webots, MuJoCo, PyBullet |
| Optimization | OR-Tools, Gurobi, CPLEX, HiGHS, Pyomo, PuLP, VROOM |
| Streaming / messaging | Apache Kafka, MQTT (Mosquitto, EMQX), Apache Flink |
| Time-series / storage | TimescaleDB, InfluxDB, Delta Lake, Parquet on object storage |
| Twin modeling standards | Azure Digital Twins (DTDL), AWS IoT TwinMaker, Eclipse Ditto, ISO 23247 (manufacturing twin framework) |
| Vendor SC twin platforms | Blue Yonder, Kinaxis, o9 Solutions, Coupa (LLamasoft), SAP IBP |
| Interoperability | FMI/FMU co-simulation, HLA, OPC UA, GS1 EPCIS |

[Unverified] Product capabilities and naming change frequently across vendors; verify current feature sets against vendor documentation before selection.

### Validation, Verification, and Calibration

**Verification** confirms the model is implemented correctly; **validation** confirms it represents the real system adequately.

- **Face validation**: domain experts review model logic and outputs.
- **Historical replay**: feed recorded arrivals and disruptions into the model and compare simulated KPIs (throughput, cycle time, inventory) against actuals.
- **Input modeling**: fit distributions to observed data (goodness-of-fit tests such as Kolmogorov-Smirnov or Anderson-Darling), and prefer empirical distributions when fits are poor.
- **Sensitivity analysis**: identify which parameters most affect outputs (one-at-a-time, Sobol indices).
- **Warm-up and replication**: discard the initial transient, run multiple independent replications, and report confidence intervals:

$$\bar{x} \pm t_{n-1,\,1-\alpha/2} \frac{s}{\sqrt{n}}$$

- **Drift monitoring**: continuously compare twin predictions to observed outcomes and trigger recalibration when error exceeds a threshold.

### Key Performance Indicators

| Domain | KPIs |
| --- | --- |
| Service | Fill rate, on-time-in-full (OTIF), order cycle time, perfect order rate |
| Inventory | Days of supply, inventory turns, stockout frequency, obsolescence |
| Warehouse | Lines picked per hour, robot utilization, dock-to-stock time, congestion index |
| Transport | Cost per unit-km, vehicle utilization, ETA error, dwell time |
| Resilience | TTS, TTR, expected loss under disruption |
| Sustainability | CO2e per shipment, empty-mile ratio |

### Implementation Roadmap

1. **Scope and decisions**: define which decisions the twin must improve and the required fidelity per horizon.
2. **Data inventory**: catalog sources, latency, quality, ownership; establish master data (SKU, location, lane).
3. **Baseline model**: build a minimal DES/ABM of one facility or lane, validate against historical KPIs.
4. **Live synchronization**: add streaming ingestion and state estimation.
5. **Scenario tooling**: build an experiment runner with versioned scenarios and reproducible seeds.
6. **Decision integration**: expose recommendations via API/dashboard; keep human approval gates.
7. **Closed-loop pilot**: automate low-risk decisions first, with guardrails and rollback.
8. **Scale and govern**: extend to additional nodes, monitor model drift, manage model versioning.

### Common Pitfalls

- **Garbage-in fidelity**: sophisticated models cannot compensate for poor lead-time, demand, or master-data quality.
- **Over-modeling**: excessive detail increases calibration burden and run time without improving decisions; match fidelity to the decision.
- **Single-run conclusions**: stochastic outputs require replications and intervals.
- **Ignoring human and process behavior**: real operators deviate from documented procedures; validate against observed behavior.
- **Static twins**: a twin not continuously recalibrated becomes a stale simulation.
- **Siloed twins**: facility twins that cannot exchange state with network-level models miss cross-echelon effects.
- **Unbounded closed-loop autonomy**: automated write-back without constraints and monitoring risks amplifying model errors.

### Security and Governance Considerations

- Data-sharing across partners requires access control, data contracts, and (where needed) privacy-preserving techniques; commercial sensitivity often limits multi-enterprise twin fidelity.
- Write-back interfaces to execution systems should enforce authentication, authorization, audit logging, and rate/limit guards.
- Version models, parameters, and scenarios so that any recommendation can be reproduced and audited.

**Conclusion**

Supply chain and logistics digital twins combine synchronized operational data, multi-method simulation (DES, ABM, physics-based), optimization, and machine learning to evaluate decisions before committing physical resources. Their value scales with data quality, validated model fidelity matched to the decision horizon, and tight integration with execution systems. Behavior and performance of any given twin vary with implementation, data, and configuration.

**Related Topics**

- Multi-echelon inventory optimization (MEIO) and stochastic programming
- Warehouse robot fleet orchestration and multi-agent path finding (MAPF)
- Physics-based simulation of material handling (Isaac Sim, Gazebo)
- Demand forecasting with probabilistic ML models
- Reinforcement learning for dispatch and replenishment
- Co-simulation with FMI/FMU and HLA
- ISO 23247 and digital twin interoperability standards
- Cold-chain monitoring and condition-based logistics
- Simulation-optimization and Bayesian optimization
- Blockchain and traceability standards (GS1 EPCIS) for provenance data
- Sustainability and carbon-aware logistics modeling
- Cyber-resilience of connected supply chains