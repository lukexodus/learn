## Discrete-Event and System Dynamics Simulation


### Conceptual Overview

Discrete-event simulation (DES) and system dynamics (SD) are two complementary simulation paradigms used in digital twins of processes, logistics, and organizational systems where the phenomena of interest are not naturally described by continuous physics equations (unlike FEA/CFD) but instead by how entities move through a system over time, or how aggregate quantities evolve through feedback loops. Both are especially relevant to digital twins of manufacturing lines, supply chains, warehouses, and business processes, where the object being twinned is a workflow or a stock-and-flow system rather than a physical structure governed by conservation PDEs.

**Discrete-event simulation** models a system as a sequence of discrete events occurring at specific points in time, where the system state changes only at those event instants (a part arrives at a machine, a machine finishes processing, a truck departs a dock). Between events, nothing in the model state changes, which is what distinguishes DES computationally from continuous-time physics simulation. **System dynamics** instead models a system as continuous stocks (accumulations, such as inventory level or workforce headcount) connected by flows (rates of change), governed by feedback loops, and is typically solved via numerical integration of coupled differential equations — closer in mathematical form to the continuous ODE-based physics models covered elsewhere, but applied to managerial, economic, and process-level quantities rather than physical fields.

### Key Points

- **DES models discrete entities and events**: Customers, parts, messages, or vehicles flow through a network of queues, servers, and decision points; the simulation clock advances event-to-event rather than at fixed time steps.
- **SD models continuous stocks and flows**: Aggregate quantities (inventory, population, backlog) change continuously according to differential equations derived from feedback structure, typically solved with fixed or adaptive time-step numerical integration (Euler, Runge-Kutta).
- **Complementary scope**: DES is well suited to operational, entity-level detail (individual parts, individual orders) with stochastic variability; SD is well suited to strategic, aggregate-level behavior (overall inventory trends, workforce dynamics) where feedback loops and delays dominate behavior.
- **Stochasticity is central to DES**: Most DES models incorporate random variation (arrival times, processing times, failure rates) drawn from probability distributions, requiring multiple simulation replications to characterize expected performance and variability.
- **Feedback loops are central to SD**: SD explicitly models reinforcing loops (which amplify change) and balancing loops (which counteract change), and is particularly suited to explaining counterintuitive system behavior arising from delays and feedback (e.g., the bullwhip effect in supply chains).
- **Hybrid simulation**: Many digital twins of complex operations combine DES, SD, and agent-based modeling (ABM) — DES for detailed operational flow, SD for strategic/aggregate dynamics, ABM for individually adaptive decision-making entities — within a single hybrid simulation framework.

### Discrete-Event Simulation: Core Mechanics

**The three-phase / event-scheduling worldview.** A DES engine typically maintains a future event list (FEL) — a time-ordered queue of scheduled events — and advances simulated time by repeatedly popping the next event, executing its associated logic (which may schedule further future events), and updating system state, rather than stepping through time uniformly.

```mermaid
flowchart TD
    A[Initialize: system state, future event list, simulation clock = 0] --> B[Select next event: earliest time in future event list]
    B --> C[Advance simulation clock to event time]
    C --> D[Execute event logic: update state, collect statistics]
    D --> E[Schedule any new future events triggered by this event]
    E --> F{Future event list empty or stop condition met?}
    F -->|No| B
    F -->|Yes| G[Generate output statistics: utilization, queue length, throughput]
```

**Core modeling constructs:**

| Construct | Description |
| --- | --- |
| Entity | The discrete object flowing through the system (a part, a customer, a message) |
| Attribute | Entity-specific data (priority, type, arrival time) carried with the entity |
| Resource | A constrained capacity that entities compete for (a machine, an operator, a dock door) |
| Queue | Where entities wait when a required resource is unavailable |
| Event | A discrete occurrence that changes system state (arrival, service completion, breakdown) |
| Activity/Delay | A time duration between two events (processing time, transit time) |

**Example: Single-server queueing system.** A canonical DES example — a single machine processing arriving parts — models arrival events and service-completion events, with the machine's state (idle/busy) and the queue length as the tracked system state:

```mermaid
sequenceDiagram
    participant Clock as Simulation Clock
    participant FEL as Future Event List
    participant State as System State
    Clock->>FEL: Pop earliest event (Arrival at t=2.3)
    FEL->>State: Part arrives; machine idle -> starts service
    State->>FEL: Schedule Service Completion at t=2.3+processing_time
    State->>FEL: Schedule next Arrival at t=2.3+interarrival_time
    Clock->>FEL: Pop earliest event (Service Completion at t=5.1)
    FEL->>State: Part departs; machine becomes idle or pulls next from queue
```

Interarrival and service times in such models are typically sampled from probability distributions fit to observed data (exponential for memoryless arrivals, lognormal or gamma for processing times), making each simulation run a single stochastic realization — hence the standard practice of running many independent replications and reporting confidence intervals on output metrics (average queue length, utilization, throughput) rather than a single deterministic number.

### System Dynamics: Core Mechanics

**Stock-and-flow structure.** SD models represent the system as stocks (state variables that accumulate over time) connected by flows (rates that increase or decrease stocks), governed by a system of first-order differential equations:

$$\frac{d(\text{Stock})}{dt} = \text{Inflow rate} - \text{Outflow rate}$$

For example, a simple inventory model:

$$\frac{dI(t)}{dt} = P(t) - S(t)$$

where $I(t)$ is inventory level, $P(t)$ is production rate, and $S(t)$ is sales/shipment rate — each of which may itself depend on other stocks, delays, and decision rules elsewhere in the model, creating the feedback structure SD is designed to capture.

**Causal loop diagrams** are the qualitative modeling tool used before building the quantitative stock-and-flow model, mapping out reinforcing (R) and balancing (B) feedback loops:

```mermaid
flowchart LR
    A[Inventory Level] -->|"-"| B[Perceived Shortage]
    B -->|"+"| C[Production Order Rate]
    C -->|"+ (after delay)"| A
    A -->|"+"| D[Shipment Rate]
    D -->|"-"| A
    subgraph Balancing Loop B1
        A
        B
        C
    end
```

Delays between cause and effect (a production order placed today doesn't add inventory until manufacturing lead time has passed) are a central source of the oscillatory or counterintuitive behavior SD models are used to explain, most famously the **bullwhip effect**, where small fluctuations in end-customer demand amplify into large swings in upstream orders and inventory as they propagate through a multi-tier supply chain, driven by order-based decision rules interacting with information and material delays.

### Illustrative Comparison: DES vs. SD Output Character

`Discrete-event vs. system dynamics output character (svg_diagram)`

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 240">
<text x="10" y="20" font-size="13" font-family="sans-serif" fill="#222">Discrete-event vs. system dynamics output character (svg_diagram)</text>
<text x="20" y="45" font-size="11" font-family="sans-serif" fill="#555">DES: queue length over time (step function, stochastic)</text>
<polyline points="20,90 60,90 60,70 100,70 100,100 140,100 140,60 180,60 180,85 220,85 220,50 260,50" fill="none" stroke="#2c7fb8" stroke-width="2" />
<line x1="20" y1="110" x2="260" y2="110" stroke="#999" stroke-width="1" />
<text x="20" y="125" font-size="9" font-family="sans-serif" fill="#777">time (event-driven jumps)</text>
<text x="20" y="160" font-size="11" font-family="sans-serif" fill="#555">SD: inventory level over time (smooth, oscillatory)</text>
<path d="M20,200 C60,170 100,230 140,200 C180,170 220,230 260,200" fill="none" stroke="#c0392b" stroke-width="2" />
<line x1="20" y1="200" x2="260" y2="200" stroke="#999" stroke-width="1" stroke-dasharray="3,3" />
<text x="20" y="230" font-size="9" font-family="sans-serif" fill="#777">time (continuous integration)</text>
</svg>

### Hybrid Simulation for Digital Twins

Because real operational systems combine detailed transactional behavior with strategic/aggregate feedback, digital twins of supply chains, factories, and business processes increasingly employ **hybrid simulation** — combining DES, SD, and often agent-based modeling (ABM) within one coherent model:

```mermaid
flowchart TD
    A[System Dynamics layer: strategic inventory policy, workforce planning, demand forecast feedback] -->|sets parameters/targets| B[Discrete-Event layer: individual order fulfillment, machine-level processing, queueing]
    B -->|aggregated throughput, utilization stats| A
    C[Agent-Based layer: individual customer/supplier decision behavior] -->|generates order events| B
    C -->|responds to| A
```

A common pattern: SD governs slow-changing strategic parameters (target inventory levels, hiring policy) that constrain and inform a DES model handling detailed operational execution (individual order processing, machine scheduling), with aggregated DES output metrics feeding back to update the SD layer's assumptions — allowing the digital twin to represent both "what is happening on the floor right now" and "how the overall system is trending strategically" within a single simulation.

### Example: Simple DES Implementation Pattern

```python
import heapq
import random

class Event:
    def __init__(self, time, event_type, data=None):
        self.time = time
        self.event_type = event_type
        self.data = data

    def __lt__(self, other):
        return self.time < other.time

def run_single_server_queue(sim_end_time, arrival_rate, service_rate, seed=42):
    random.seed(seed)
    clock = 0.0
    future_events = []
    queue = []
    server_busy = False
    stats = {"total_wait": 0.0, "customers_served": 0}

    # Schedule first arrival
    heapq.heappush(future_events, Event(random.expovariate(arrival_rate), "arrival"))

    while future_events and clock < sim_end_time:
        event = heapq.heappop(future_events)
        clock = event.time

        if event.event_type == "arrival":
            if not server_busy:
                server_busy = True
                service_time = random.expovariate(service_rate)
                heapq.heappush(future_events, Event(clock + service_time, "departure"))
                stats["customers_served"] += 1
            else:
                queue.append(clock)  # record arrival time for wait calculation
            # Schedule next arrival
            heapq.heappush(future_events, Event(clock + random.expovariate(arrival_rate), "arrival"))

        elif event.event_type == "departure":
            if queue:
                arrival_time = queue.pop(0)
                stats["total_wait"] += clock - arrival_time
                service_time = random.expovariate(service_rate)
                heapq.heappush(future_events, Event(clock + service_time, "departure"))
                stats["customers_served"] += 1
            else:
                server_busy = False

    return stats

results = run_single_server_queue(sim_end_time=1000, arrival_rate=0.8, service_rate=1.0)
print(f"Customers served: {results['customers_served']}")
print(f"Average wait: {results['total_wait'] / max(results['customers_served'], 1):.3f}")
```

This event-scheduling pattern — a priority queue (future event list) ordered by event time, with each event handler potentially scheduling new future events — is the structural core of virtually all DES engines, from lightweight custom implementations to commercial platforms (Arena, AnyLogic, Simio, FlexSim).

### DES vs. SD: When to Use Which

| Consideration | Favors DES | Favors SD |
| --- | --- | --- |
| Level of detail needed | Individual entity-level (specific orders, specific machines) | Aggregate/strategic-level trends |
| Time horizon | Operational (hours to weeks) | Strategic (months to years) |
| Variability/stochasticity important | Yes — explicit random variation matters | Often modeled deterministically or with simplified noise |
| Feedback and delay-driven behavior central | Secondary concern | Primary concern (this is SD's core strength) |
| Resource contention and queueing detail | Explicit and central | Abstracted or absent |
| Policy/what-if exploration at strategic level | Possible but computationally heavier per scenario | Well suited — fast to re-run under different policies |

### Common Pitfalls

- **Single-replication DES conclusions**: Drawing conclusions from a single stochastic DES run without multiple replications and confidence intervals risks mistaking random variation for a real effect.
- **Ignoring warm-up/transient bias in DES**: Including the initial transient period (before the system reaches steady-state behavior, e.g., starting from an empty queue) in output statistics can bias results; standard practice is to discard a warm-up period or use appropriate initialization.
- **Omitting delays in SD models**: Underestimating or omitting information and material delays in a system dynamics model is a common source of the model failing to reproduce real oscillatory or bullwhip-type behavior observed in the actual system.
- **Using DES where SD is more appropriate (or vice versa)**: Attempting to answer a strategic, feedback-driven question (e.g., long-run workforce sizing policy) with a purely operational DES model, or attempting to capture detailed queueing/resource contention with an aggregate SD model, generally produces a poor fit between model structure and the question being asked.
- **Neglecting model validation against real operational data**: As with physics-based models, DES and SD models require validation (throughput, queue lengths, or trend behavior compared against real system measurements) before being trusted as a digital twin component for decision-making.

### Related Topics

- Agent-based modeling and hybrid simulation frameworks
- Queueing theory fundamentals (M/M/1, M/G/1 systems)
- Bullwhip effect and supply chain dynamics
- Monte Carlo methods and simulation output analysis (confidence intervals, replication design)
- Multi-twin federation and twin-of-twins (composing DES/SD models with physics-based twins)
- Digital twins for process and supply chain optimization