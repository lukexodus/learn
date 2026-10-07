## Queueing theory for production and logistics systems


### Overview

Queueing theory is the mathematical study of waiting lines: how entities (parts, orders, vehicles, robots) arrive at a system, wait for service, are processed by one or more servers, and depart. In production and logistics contexts — factory work cells, warehouse pick stations, AGV/AMR traffic, order fulfillment pipelines — queueing theory provides closed-form and approximate analytical models that complement discrete-event simulation: it delivers fast, formula-based estimates of throughput, wait time, and utilization, useful for early-stage system sizing before committing to detailed simulation or physical deployment.

### Core Components of a Queueing System

- **Arrival process**: How entities enter the system, typically characterized by an interarrival time distribution.
- **Queue (waiting line)**: Where entities wait when all servers are busy; characterized by capacity (finite or infinite) and discipline (FIFO, LIFO, priority, shortest-processing-time).
- **Service mechanism**: One or more servers, each characterized by a service time distribution.
- **Number of servers**: Single-server or multi-server (parallel) configurations.
- **Population source**: Finite (e.g., a fixed fleet of AGVs cycling through the system) or infinite (e.g., unlimited incoming customer orders).
- **Queue discipline**: The rule determining which waiting entity is served next.

### Kendall's Notation

Queueing systems are classified using Kendall's notation: $A/S/c/K/N/D$

| Symbol | Meaning |
| --- | --- |
| $A$ | Arrival process distribution (e.g., $M$ = Markovian/Poisson, $D$ = deterministic, $G$ = general) |
| $S$ | Service time distribution (same distribution codes as $A$) |
| $c$ | Number of servers |
| $K$ | System capacity (queue + service), omitted if infinite |
| $N$ | Population size, omitted if infinite |
| $D$ | Queue discipline, omitted if FIFO |

For example, **M/M/1** denotes Poisson arrivals, exponential service times, a single server, infinite capacity, infinite population, and FIFO discipline — the canonical building block of queueing analysis.

### The M/M/1 Queue

For a single-server queue with Poisson arrivals at rate $\lambda$ and exponential service times at rate $\mu$, define the traffic intensity (utilization):

$$\rho = \frac{\lambda}{\mu}, \quad \rho < 1 \text{ required for a stable (non-diverging) queue}$$

Steady-state performance measures:

$$P_0 = 1 - \rho \quad \text{(probability system is empty)}$$



$$L = \frac{\rho}{1 - \rho} \quad \text{(expected number in system)}$$



$$L_q = \frac{\rho^2}{1 - \rho} \quad \text{(expected number in queue)}$$



$$W = \frac{L}{\lambda} = \frac{1}{\mu - \lambda} \quad \text{(expected time in system)}$$



$$W_q = \frac{L_q}{\lambda} = \frac{\rho}{\mu - \lambda} \quad \text{(expected wait time in queue)}$$

These relationships are tied together by **Little's Law**, one of the most important results in queueing theory, applicable far beyond the M/M/1 case:

$$L = \lambda W$$

Little's Law holds for essentially any stable queueing system in steady state, regardless of the arrival process, service distribution, or number of servers — it requires only that the system be stable (arrival rate does not exceed service capacity) and that long-run averages are well-defined. This makes it a powerful sanity check applicable to production lines, warehouses, and general work-in-process (WIP) systems: WIP = throughput rate × average flow time.

### The M/M/c Queue (Multi-Server)

For $c$ parallel identical servers, each with rate $\mu$, define $\rho = \lambda / (c\mu)$ as the per-server utilization (requiring $\rho < 1$ for stability). The steady-state probability of an empty system is:

$$P_0 = \left[ \sum_{n=0}^{c-1} \frac{(\lambda/\mu)^n}{n!} + \frac{(\lambda/\mu)^c}{c!} \cdot \frac{1}{1-\rho} \right]^{-1}$$

The expected queue length uses the **Erlang C formula**:

$$L_q = \frac{P_0 (\lambda/\mu)^c \rho}{c!(1-\rho)^2}$$

with $W_q = L_q / \lambda$ and $W = W_q + 1/\mu$ following from Little's Law. Multi-server models are directly applicable to production/logistics scenarios such as multiple parallel robot arms serving a shared job queue, multiple loading docks, or multiple pick stations.

### The M/G/1 Queue (General Service Times)

When service times follow a general (non-exponential) distribution with mean $1/\mu$ and variance $\sigma^2$, the **Pollaczek-Khinchine formula** gives the expected queue length:

$$L_q = \frac{\rho^2 (1 + C_s^2)}{2(1-\rho)} \quad \text{where } C_s^2 = \frac{\sigma^2 \mu^2}{1}$$

Here $C_s^2$ is the squared coefficient of variation of the service time distribution. This formula is particularly relevant in production settings where processing times are often deterministic or low-variance (e.g., a robot with a fixed, repeatable cycle time) rather than exponential — since exponential service times are the highest-variance case among distributions with the same mean, **assuming M/M/1 exponential service when actual service times are closer to deterministic will systematically overestimate wait times**. When service time is fully deterministic ($C_s^2 = 0$), this reduces to the M/D/1 formula:

$$L_q^{M/D/1} = \frac{\rho^2}{2(1-\rho)}$$

exactly half the M/M/1 queue length at the same utilization — a materially important distinction for robotic work cells, which often have highly repeatable (low-variance) cycle times compared to human-operated stations.

### Diagram: Queueing System Structure

```mermaid
flowchart LR
    A[Arrivals<br/>rate λ] --> B[Queue<br/>discipline: FIFO/priority]
    B --> C1[Server 1<br/>rate μ]
    B --> C2[Server 2<br/>rate μ]
    B --> C3[Server c<br/>rate μ]
    C1 --> D[Departures]
    C2 --> D
    C3 --> D
    E[Balking: arrival<br/>refuses to join] -.-> A
    F[Reneging: waiting<br/>entity gives up] -.-> B
```

### Finite-Capacity and Finite-Population Models

- **M/M/1/K**: A single-server queue with finite system capacity $K$ (queue + in-service). Arrivals that find the system full are blocked/lost rather than waiting indefinitely — directly relevant to buffer-limited production lines and finite conveyor/staging areas.
- **M/M/c/c (Erlang loss system / Erlang B)**: No queueing is allowed at all; an arrival either finds a free server immediately or is lost. Relevant for systems with zero buffer capacity, such as a robot cell with no input staging.
- **Finite-population (machine-repair) models**: When the "arrival population" is itself finite and cyclic — e.g., a fixed fleet of $N$ machines that periodically fail and require repair by a shared team of repair technicians, or a fixed fleet of AGVs cycling between charging and active duty — finite-source queueing models apply, since the arrival rate effectively decreases as more of the finite population is already in the system.

### Priority Queueing Disciplines

Real production and logistics systems frequently prioritize certain jobs:

- **Non-preemptive priority**: A higher-priority job waits for the current job to finish before being served next, but does not interrupt an in-progress lower-priority job.
- **Preemptive priority**: A higher-priority arrival immediately interrupts a lower-priority job in service.
- **Shortest processing time (SPT) first**: Minimizes mean flow time across all jobs, a well-known result in scheduling theory, though it can starve long jobs indefinitely without additional fairness mechanisms (aging).

For an M/G/1 queue with non-preemptive priority classes, the waiting time for class $k$ depends on the aggregate workload from all higher-priority classes plus any job currently in service, illustrating how introducing priority reduces wait time for high-priority jobs at the direct expense of increasing it for low-priority jobs — the total system-wide wait time (weighted appropriately) is generally not reduced simply by adding prioritization.

### Networks of Queues

Production and logistics systems are rarely single isolated queues; they are **networks of queues** where the output of one station is the (possibly probabilistically routed) input of another.

- **Open queueing networks**: Entities arrive from and depart to outside the system (e.g., raw material entering a factory, finished goods leaving). **Jackson's theorem** provides conditions under which each node in an open network of M/M/c-type queues can be analyzed independently as if it were an isolated M/M/c queue with an effective arrival rate derived from the network's routing structure — a substantial analytical simplification for multi-stage production lines.
- **Closed queueing networks**: A fixed number of entities circulate perpetually within the system with no external arrivals or departures — a natural model for a fixed fleet of AGVs, kanban-card-based pull production systems, or pallet/tote circulation in a warehouse.
- **Routing probabilities**: In a network, after completing service at node $i$, an entity moves to node $j$ with probability $p_{ij}$ (or exits the network), requiring traffic-equation solving to determine each node's effective arrival rate.

### Example: Estimating a Robot Work-Cell Queue with Python

```python
import math

def mmc_metrics(arrival_rate, service_rate, servers):
    """Compute M/M/c steady-state queueing metrics."""
    lam, mu, c = arrival_rate, service_rate, servers
    rho = lam / (c * mu)
    if rho >= 1:
        raise ValueError("System unstable: utilization must be < 1")

    a = lam / mu  # offered load in Erlangs
    sum_terms = sum((a ** n) / math.factorial(n) for n in range(c))
    last_term = (a ** c) / (math.factorial(c) * (1 - rho))
    p0 = 1 / (sum_terms + last_term)

    lq = (p0 * (a ** c) * rho) / (math.factorial(c) * (1 - rho) ** 2)
    wq = lq / lam
    w = wq + 1 / mu
    l = lam * w

    return {
        "utilization": rho,
        "P0_empty": p0,
        "Lq_avg_queue_length": lq,
        "Wq_avg_wait_time": wq,
        "W_avg_time_in_system": w,
        "L_avg_number_in_system": l,
    }

# Example: 3 parallel robot arms, jobs arrive at 8/hr, each arm serves 3.5/hr
metrics = mmc_metrics(arrival_rate=8.0, service_rate=3.5, servers=3)
print(metrics)
```

**Key Points**:

- Utilization $\rho$ must remain strictly below 1 for a stable steady state; as $\rho \to 1$, queue length and wait time grow without bound (a nonlinear, not proportional, relationship), which is why production systems are rarely designed to run at or near 100% planned capacity.
- The offered load $a = \lambda/\mu$ (measured in Erlangs) represents the average number of servers that would be busy if there were no queueing constraint, and is the natural input to multi-server capacity planning.
- Behavior of this formula set is specific to the M/M/c assumptions (Poisson arrivals, exponential service); production systems with scheduled or deterministic arrivals/service require either the general M/G/c approximations or discrete-event simulation for accurate results. [Unverified for non-Markovian cases]

### Applying Queueing Theory vs. Discrete-Event Simulation

| Consideration | Queueing Theory (analytical) | Discrete-Event Simulation |
| --- | --- | --- |
| Speed | Instant (closed-form formulas) | Requires computation/runtime |
| Assumptions | Often requires Markovian/simplifying assumptions | Can model arbitrary complexity |
| Complex routing, breakdowns, shift schedules | Difficult or intractable analytically | Naturally represented |
| Early-stage sizing/what-if | Fast, useful for order-of-magnitude estimates | Slower but higher fidelity |
| Validation role | Sanity-checks simulation output for simplified sub-cases | Validates/extends beyond queueing-theory assumptions |

In practice, queueing theory and discrete-event simulation are complementary: queueing formulas provide quick, defensible back-of-envelope capacity estimates and a sanity check against simulation results, while discrete-event simulation captures the full complexity (finite buffers, breakdowns, complex routing, shift patterns, batch processing) that closed-form queueing models cannot represent.

### Applications in Production and Logistics

- **Work-cell and machine capacity planning**: Sizing the number of parallel robot stations needed to meet a target throughput and wait-time service level.
- **Warehouse pick-station and dock-door sizing**: Determining the number of parallel pick or loading resources needed given order/truck arrival patterns.
- **AGV/AMR fleet sizing**: Using closed queueing network models (entities circulate within a fixed-size fleet) to estimate the number of vehicles needed to sustain a target material-flow rate.
- **Buffer/staging area sizing**: Using finite-capacity queueing models (M/M/1/K) to size in-line buffers between production stages, balancing blocking probability against capital cost.
- **Call-center/customer-service analogs applied to maintenance dispatch**: Erlang C-style models are also used to size robot-maintenance technician teams given expected failure rates.

### Common Pitfalls

- **Assuming exponential service times without validation**: Robotic and automated processes often have low-variance, near-deterministic cycle times; applying M/M/1 formulas in place of M/D/1 or M/G/1 substantially overestimates wait times and queue lengths.
- **Ignoring finite buffer capacity**: Applying infinite-capacity formulas to a system with a small physical buffer misses blocking effects that materially change throughput.
- **Treating a multi-stage line as independent single queues without verifying Jackson network conditions**: Feedback loops, non-Poisson external arrivals, or non-exponential service can invalidate the independence assumption underlying simple network decomposition.
- **Designing to run near $\rho = 1$**: Because queue length and wait time grow nonlinearly as utilization approaches 1, even small increases in arrival rate near full utilization produce disproportionately large wait-time increases.
- **Neglecting reneging and balking in service-level design**: Real systems where entities can abandon a queue (reneging) or refuse to join it when it looks too long (balking) behave differently from idealized infinite-patience queueing models.

### Related Topics

- Discrete-event simulation fundamentals
- Little's Law and work-in-process analysis
- Jackson networks and open/closed queueing network analysis
- AGV/AMR fleet sizing and warehouse logistics simulation
- Erlang B and Erlang C formulas for capacity planning
- Production line buffer sizing and blocking probability
- Scheduling theory and priority dispatch rules
- Hybrid simulation combining queueing analytics with discrete-event models