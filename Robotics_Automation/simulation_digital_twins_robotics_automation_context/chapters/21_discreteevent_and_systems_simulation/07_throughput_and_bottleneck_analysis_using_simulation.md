## Throughput and bottleneck analysis using simulation

### Overview

Throughput and bottleneck analysis uses simulation models — most commonly discrete-event simulation — to identify the constraining resource(s) that limit a production, logistics, or automation system's overall output rate, and to quantify how changes to capacity, buffering, or scheduling would affect that rate. A **bottleneck** is the resource whose capacity most directly limits system-wide throughput; unlike a purely analytical approach, simulation captures the dynamic, often shifting nature of bottlenecks under variability, correlated resource interactions, and complex routing that closed-form formulas cannot easily represent.

### Core Concepts

#### Throughput

The rate at which a system produces completed output — parts per hour, orders per day, cycles per minute. Throughput is bounded above by the system's **theoretical capacity** (the maximum possible rate if every resource ran at 100% utilization with zero variability) but in practice falls below this due to queuing, variability, blocking, and starvation effects.

#### Bottleneck

The resource or process step with the least spare capacity relative to demand — the constraint that, if relieved, would increase overall system throughput the most. A system may have a single dominant bottleneck or several near-bottlenecks of similar severity, and — critically — **the bottleneck can shift over time** as conditions change (e.g., as product mix changes, as equipment degrades, or as upstream/downstream buffer levels fluctuate).

#### Utilization

The fraction of available time a resource is actively busy processing work:

$$\rho = \frac{\text{Busy time}}{\text{Total available time}}$$

High utilization is a necessary but not sufficient indicator of a bottleneck — a resource can have high utilization due to being the true constraint, or due to inefficient scheduling/starvation patterns elsewhere in the system, making simulation-based analysis more reliable than utilization alone.

#### Blocking and Starvation

- **Blocking**: A resource finishes processing an item but cannot release it (and therefore cannot begin the next item) because the downstream buffer is full — an artifact of the *downstream* constraint propagating backward.
- **Starvation**: A resource is idle not because it lacks capacity but because no work has arrived from upstream — an artifact of an *upstream* constraint propagating forward.

Distinguishing true bottleneck utilization from blocking-induced or starvation-induced idle time is essential; a resource with low apparent utilization might still be a hidden bottleneck if much of its idle time is actually blocking-induced (waiting to unload) rather than a genuine lack of demand.

### Bottleneck Identification Workflow

```mermaid
flowchart TD
    A[Build/validate simulation<br/>model of system] --> B[Run baseline simulation<br/>with multiple replications]
    B --> C[Collect per-resource<br/>utilization, queue length,<br/>blocking, starvation stats]
    C --> D{Resource with highest<br/>utilization AND largest<br/>upstream queue?}
    D -- Identified --> E[Candidate bottleneck]
    E --> F[Sensitivity test: increase<br/>candidate resource capacity]
    F --> G{System throughput<br/>increases proportionally?}
    G -- Yes --> H[Confirmed bottleneck]
    G -- No, marginal gain --> I[Re-run analysis:<br/>bottleneck likely shifted]
    I --> C
    D -- Multiple candidates<br/>similar utilization --> J[Investigate near-bottleneck<br/>cluster / shifting bottleneck]
```

### Analytical Foundations Supporting Simulation-Based Analysis

#### Theory of Constraints (TOC)

The Theory of Constraints, associated with Eliyahu Goldratt, frames overall system throughput as governed by its single most limiting constraint (the bottleneck), and proposes a five-step focusing process: identify the constraint, exploit it (maximize its utilization without capital investment), subordinate all other resources to the constraint's pace, elevate the constraint (invest in additional capacity), and then repeat the process as the bottleneck shifts elsewhere. Simulation is a natural tool for the "exploit" and "elevate" steps, since it allows testing capacity or scheduling changes on the candidate bottleneck without physically altering the real system first.

#### Little's Law as a Bottleneck Diagnostic

Little's Law, $L = \lambda W$ (average number in system equals arrival rate times average time in system), provides a useful cross-check: if simulated throughput $\lambda$ is far below the theoretical capacity of the identified bottleneck resource, this discrepancy signals that variability, blocking, or a shifting/secondary bottleneck is suppressing achievable throughput below the naive capacity estimate.

#### Utilization vs. Theoretical Maximum Throughput

For a resource with processing rate $\mu$ (in items per unit time), the theoretical maximum throughput contribution is $\mu$ itself; however, actual achievable system throughput under variability and multi-resource interaction is generally lower than the naive minimum of individual resource capacities, a gap that grows with increasing process-time variability — a phenomenon well captured by discrete-event simulation but poorly captured by simple deterministic capacity arithmetic.

### Simulation-Based Bottleneck Detection Methods

#### 1. Utilization Ranking

The simplest approach: rank all resources by simulated utilization and flag the highest as the primary bottleneck candidate. **Limitation**: high utilization alone does not confirm a true bottleneck, since blocking-induced busy time or starvation-induced idle time can distort raw utilization figures without reflecting genuine capacity constraint.

#### 2. Active Period / Shifting Bottleneck Detection Method

A more rigorous approach classifies each resource's status at every simulated instant into categories (actively processing, blocked, starved, idle-available, under repair) and identifies, at each moment in simulated time, which resource is the "active" bottleneck — the one whose busy (non-blocked, non-starved) time most directly limits throughput at that instant. Aggregating this over the full simulation run reveals the **percentage of time each resource holds bottleneck status**, directly capturing the reality that bottlenecks frequently shift among a small set of near-critical resources rather than residing permanently at one station.

#### 3. Sensitivity / What-If Capacity Testing

The most decisive simulation-based confirmation method: incrementally increase a candidate bottleneck resource's capacity (add a server, reduce its processing time, increase shift hours) and re-run the simulation. If system-wide throughput increases substantially and proportionally, the candidate is confirmed as the (or a) true bottleneck; if throughput barely changes, the true constraint lies elsewhere (or has shifted to a different resource as a result of the change).

#### 4. Queue Length / Buffer Accumulation Analysis

Persistently long, growing, or consistently near-full queues immediately upstream of a resource are a strong simulated signature of a downstream bottleneck; conversely, a resource that is rarely starved but frequently blocked typically points to a bottleneck immediately downstream of it rather than at that resource itself.

### Example: Simulation-Based Bottleneck Analysis in Python (SimPy)

```python
import simpy
import random
import statistics

class WorkStation:
    def __init__(self, env, name, service_time_mean, capacity=1):
        self.env = env
        self.name = name
        self.resource = simpy.Resource(env, capacity=capacity)
        self.service_time_mean = service_time_mean
        self.busy_time = 0.0
        self.blocked_time = 0.0

    def process_part(self, part_id, downstream=None):
        with self.resource.request() as req:
            yield req
            start = self.env.now
            service_time = random.expovariate(1 / self.service_time_mean)
            yield self.env.timeout(service_time)
            self.busy_time += service_time

            if downstream:
                block_start = self.env.now
                yield self.env.process(downstream.process_part(part_id))
                self.blocked_time += max(0, self.env.now - block_start - downstream.service_time_mean)


def part_generator(env, stations, interarrival_mean):
    part_id = 0
    while True:
        yield env.timeout(random.expovariate(1 / interarrival_mean))
        part_id += 1
        env.process(stations[0].process_part(part_id, downstream=stations[1] if len(stations) > 1 else None))

env = simpy.Environment()
station_a = WorkStation(env, "Station A", service_time_mean=4.0)
station_b = WorkStation(env, "Station B", service_time_mean=6.0)  # slower: likely bottleneck
env.process(part_generator(env, [station_a, station_b], interarrival_mean=5.0))

SIM_TIME = 1000
env.run(until=SIM_TIME)

for station in [station_a, station_b]:
    utilization = station.busy_time / SIM_TIME
    print(f"{station.name}: utilization={utilization:.2%}, "
          f"blocked_time={station.blocked_time:.1f}")
```

**Key Points**:

- Station B has a longer mean service time (6.0 vs. 4.0) with the same arrival rate, making it the intended bottleneck in this constructed example; a real analysis would confirm this via the reported utilization figures rather than assuming it from the input parameters alone.
- Tracking `blocked_time` on the upstream station (Station A) alongside utilization on the downstream station (Station B) illustrates how blocking propagates backward from a true bottleneck — Station A's blocked time is a diagnostic signal pointing at Station B, not a separate constraint at Station A itself.
- This simplified example uses a single replication; robust bottleneck conclusions require multiple independent replications with different random seeds, as with any stochastic discrete-event simulation, to ensure the identified bottleneck is not an artifact of one particular random realization.

### Key Performance Indicators for Bottleneck Analysis

| Metric | What It Reveals |
| --- | --- |
| Resource utilization | Candidate bottleneck ranking (necessary but not sufficient) |
| Queue length (upstream of resource) | Sustained congestion pointing to a downstream constraint |
| Blocking time | Indicates the true constraint lies further downstream |
| Starvation time | Indicates the true constraint lies further upstream |
| Throughput sensitivity to capacity change | Definitive confirmation of a true bottleneck |
| Cycle time / flow time | Overall system responsiveness, influenced disproportionately by the bottleneck |
| Work-in-process (WIP) | Via Little's Law, connects throughput and flow time; excessive WIP often accumulates just upstream of the bottleneck |

### Common Bottleneck Patterns in Production and Robotics Systems

- **Fixed physical bottleneck**: A single resource (e.g., one robot arm performing the slowest operation in a line) consistently constrains throughput regardless of demand pattern — the classic, stable bottleneck case.
- **Shifting/floating bottleneck**: Under variable demand mix, changing product routing, or equipment degradation over time, the constraining resource changes across the simulated horizon — common in flexible manufacturing systems and mixed-model robotic assembly lines.
- **Transient bottleneck**: A resource is the bottleneck only during specific time windows (e.g., a shared charging station for an AGV fleet becomes the bottleneck only during peak-demand periods when many vehicles compete for limited charging slots).
- **Policy-induced bottleneck**: The apparent capacity constraint is not physical but arises from a scheduling policy, priority rule, or batch-size decision; simulation-based what-if testing of alternative policies (without any physical capacity investment) can sometimes resolve these at much lower cost than "elevating" a physical resource.

### Applications in Robotics and Automation

- **Robot work-cell line balancing**: Identifying which station in a multi-robot assembly or processing line constrains overall line throughput, informing decisions about task reallocation, cycle-time reduction, or parallel-station investment.
- **AGV/AMR fleet and charging-station sizing**: Determining whether fleet size, charging-station count, or intersection/aisle congestion is the binding constraint on material-flow throughput in a warehouse or factory.
- **Buffer sizing between automated stations**: Using simulated blocking/starvation patterns to right-size in-line buffers, balancing capital cost against the throughput loss caused by insufficient buffering.
- **Mixed human-robot line analysis**: Comparing simulated utilization and blocking patterns between human-operated and robotic stations on a shared line to identify whether automation investment would relieve the true system constraint or merely shift it elsewhere.
- **Preventive maintenance and downtime scheduling**: Simulating the throughput impact of scheduled robot maintenance windows to determine whether maintenance timing should be optimized around the identified bottleneck resource specifically.

### Common Pitfalls

- **Relying on utilization alone without blocking/starvation decomposition**: Can misidentify a resource as the bottleneck when its high apparent utilization is actually driven by blocking from a downstream constraint.
- **Treating the bottleneck as fixed over the entire analysis horizon**: Assuming a single, permanent bottleneck when the true system exhibits a shifting bottleneck under variable demand or degrading equipment can lead to capacity investments that fail to improve throughput as expected.
- **Basing conclusions on a single simulation replication**: Stochastic variability means a single run's identified bottleneck may not be statistically robust; multiple replications (as with any DES analysis) are required for reliable conclusions.
- **Ignoring correlated variability across resources**: Real systems often have correlated disruptions (e.g., a shared power or network dependency affecting multiple stations simultaneously); models that treat resource failures or slowdowns as fully independent can understate true system-level bottleneck risk.
- **Over-investing in the current bottleneck without anticipating the next one**: Per Theory of Constraints, elevating one bottleneck typically causes the constraint to shift elsewhere; simulation-based re-analysis after any capacity change is necessary rather than treating the first identified bottleneck as a one-time, permanent fix.

### Related Topics

- Discrete-event simulation fundamentals
- Queueing theory for production and logistics systems
- Theory of Constraints and five-step focusing process
- Discrete-event simulation tools and platforms
- Line balancing and production scheduling optimization
- Little's Law and work-in-process analysis
- Monte Carlo methods for uncertainty and risk simulation
- Buffer sizing and blocking/starvation analysis in manufacturing systems