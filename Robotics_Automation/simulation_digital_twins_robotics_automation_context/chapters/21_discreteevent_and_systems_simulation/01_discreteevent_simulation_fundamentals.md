## Discrete-event simulation fundamentals


### Overview

Discrete-event simulation (DES) is a modeling paradigm in which the state of a system changes only at discrete points in time, triggered by the occurrence of "events," rather than evolving continuously. Between consecutive events, the system state is assumed constant. DES is foundational to modeling queuing systems, manufacturing lines, warehouse and material-handling operations, robotic work-cell scheduling, and logistics networks — anywhere the system can be decomposed into entities that arrive, wait, get processed, and depart at identifiable moments in time.

### Core Concepts

#### System State

The complete set of variables necessary to describe a system at a given instant — for example, the number of parts waiting in a queue, the status of a robot arm (idle/busy), or the contents of a buffer. The system state changes only when an event occurs.

#### Entities

The objects that flow through the simulated system: parts on a conveyor, customers in a queue, jobs on a production schedule, AGVs (automated guided vehicles) moving through a warehouse. Entities typically carry attributes (e.g., arrival time, priority, part type).

#### Events

An event is an instantaneous occurrence that changes the system state. Common event types:

- **Arrival event**: A new entity enters the system.
- **Departure/completion event**: An entity finishes service or processing and leaves a resource.
- **Start-of-service event**: An entity begins being processed by a resource.
- **Failure/repair event**: A resource (e.g., a robot or machine) breaks down or is restored.

#### Resources

Entities compete for limited resources (servers, machines, robot arms, operators). A resource has a capacity and a queue discipline (e.g., FIFO, LIFO, priority-based) governing which waiting entity it serves next.

#### The Future Event List (FEL) / Event Calendar

The FEL is a time-ordered list of scheduled future events, each tagged with its event type and scheduled time. This is the central data structure driving simulation execution.

#### Simulation Clock

A variable tracking the current simulated time. In DES, the clock does not advance uniformly; it jumps directly from one event time to the next, skipping over intervals in which nothing changes.

### The Event-Scheduling Algorithm (Next-Event Time Advance)

```mermaid
flowchart TD
    A[Initialize: clock = 0,<br/>schedule initial events] --> B[Find next event<br/>in Future Event List]
    B --> C[Advance simulation clock<br/>to that event's time]
    C --> D[Execute event logic:<br/>update system state]
    D --> E[Schedule any new future<br/>events triggered by this event]
    E --> F[Collect statistics]
    F --> G{Stopping condition<br/>met?}
    G -- No --> B
    G -- Yes --> H[Generate output reports]
```

This is known as the **next-event time-advance mechanism**, distinguishing DES from **fixed-increment time-advance** (time-stepped) simulation, where the clock advances by a constant $\Delta t$ regardless of whether an event occurs in that interval. Next-event advance is generally more computationally efficient for systems with sparse or irregular event timing, since simulated time is never spent processing intervals with no state change.

### Example: Single-Server Queue (M/M/1) Event Logic

Consider a single robot workstation processing parts one at a time from a queue.

**Arrival event logic**:

1. Schedule the next arrival event at time $t_{\text{now}} + \text{interarrival time}$.
2. If the server (robot) is idle: set server to busy, schedule a departure event at $t_{\text{now}} + \text{service time}$.
3. If the server is busy: add the entity to the queue.

**Departure event logic**:

1. If the queue is non-empty: remove the next entity from the queue, set server to busy, schedule a departure event at $t_{\text{now}} + \text{service time}$.
2. If the queue is empty: set server to idle.

```python
import heapq
import random

class DESQueueSimulation:
    def __init__(self, arrival_rate, service_rate, sim_end_time):
        self.clock = 0.0
        self.arrival_rate = arrival_rate      # lambda
        self.service_rate = service_rate      # mu
        self.sim_end_time = sim_end_time
        self.server_busy = False
        self.queue = []
        self.event_list = []  # heap of (time, event_type)
        self.stats = {"completed": 0, "total_wait": 0.0}

    def schedule(self, delay, event_type):
        heapq.heappush(self.event_list, (self.clock + delay, event_type))

    def run(self):
        self.schedule(random.expovariate(self.arrival_rate), "arrival")
        while self.event_list and self.clock < self.sim_end_time:
            self.clock, event_type = heapq.heappop(self.event_list)
            if event_type == "arrival":
                self.handle_arrival()
            elif event_type == "departure":
                self.handle_departure()
        return self.stats

    def handle_arrival(self):
        self.schedule(random.expovariate(self.arrival_rate), "arrival")
        if not self.server_busy:
            self.server_busy = True
            self.schedule(random.expovariate(self.service_rate), "departure")
        else:
            self.queue.append(self.clock)

    def handle_departure(self):
        self.stats["completed"] += 1
        if self.queue:
            arrival_time = self.queue.pop(0)
            self.stats["total_wait"] += (self.clock - arrival_time)
            self.schedule(random.expovariate(self.service_rate), "departure")
        else:
            self.server_busy = False

sim = DESQueueSimulation(arrival_rate=2.0, service_rate=3.0, sim_end_time=1000)
results = sim.run()
```

**Key Points**:

- The future event list is implemented here as a min-heap (`heapq`), which gives $O(\log n)$ insertion and extraction of the next chronological event — the standard efficient data structure choice for the FEL.
- Interarrival and service times are drawn from exponential distributions via `random.expovariate`, a common choice for modeling Poisson arrival processes and memoryless service times in queuing simulations.
- This example uses a single FIFO queue and single server; realistic robotics/manufacturing models extend this pattern with multiple resources, routing logic, and resource contention.

### World Views / Modeling Paradigms

DES models can be conceptually structured using one of three classical world views:

1. **Event-scheduling world view**: The modeler explicitly writes event routines (as in the example above) that specify what happens at each event and what future events get scheduled. Offers fine-grained control but can become complex for large models.
2. **Process-interaction world view**: The modeler describes the life cycle of an entity as it flows through a sequence of processes (arrive → queue → seize resource → delay → release resource → depart). Most modern DES software (e.g., SimPy, Arena, AnyLogic) uses this paradigm because it is more intuitive to express as sequential entity behavior, even though it is implemented internally via event scheduling.
3. **Activity-scanning world view**: At each clock advance, the simulator scans all possible activities and checks their triggering conditions, activating any whose conditions are satisfied. Less commonly used directly due to computational overhead but conceptually useful for condition-driven systems.

### Random Number Generation and Input Modeling

DES relies heavily on stochastic inputs to represent real-world variability:

- **Pseudo-random number generators (PRNGs)**: Produce reproducible streams of uniform random numbers; simulation reproducibility depends on controlling and recording the random seed.
- **Input distribution fitting**: Interarrival times, service times, and failure/repair times are typically modeled using probability distributions (exponential, normal, lognormal, triangular, empirical) fitted to historical data.
- **Common random numbers (CRN)**: A variance-reduction technique that uses the same random number streams across different simulated scenarios to enable fairer, lower-variance comparisons between alternative system configurations.

### Statistical Output Analysis

Because DES outputs are generated by stochastic processes, single-run results are not sufficient for reliable conclusions:

- **Replication**: Running the simulation multiple times with independent random number streams to estimate the sampling distribution of output metrics (e.g., mean wait time, throughput, resource utilization).
- **Warm-up period**: Many systems modeled from an empty/idle initial state exhibit non-representative transient behavior early in the run; a warm-up period is discarded from statistics collection to avoid biasing steady-state estimates.
- **Confidence intervals**: Computed across replications to quantify the precision of estimated performance metrics, typically via the sample mean and standard error across independent runs.
- **Terminating vs. steady-state simulations**: A terminating simulation has a natural, well-defined ending condition (e.g., "simulate one 8-hour shift"); a steady-state simulation aims to characterize long-run system behavior and requires careful warm-up handling and run-length selection.

### Key Performance Metrics

| Metric | Definition |
| --- | --- |
| Throughput | Number of entities processed per unit time |
| Utilization | Fraction of time a resource is busy, $\rho = \lambda / (c \cdot \mu)$ for $c$ servers |
| Average wait time in queue | Mean time an entity spends waiting before being served |
| Average time in system | Mean total time from entity arrival to departure |
| Queue length distribution | Statistical profile of the number of entities waiting over time |
| Resource idle time | Time a resource spends unoccupied, relevant for cost/efficiency analysis |

For a simple M/M/1 queue, several closed-form results exist under steady-state assumptions, useful for validating simulation output:

$$L = \frac{\rho}{1 - \rho}, \quad \rho = \frac{\lambda}{\mu}$$

where $L$ is the expected number of entities in the system, $\lambda$ is the arrival rate, and $\mu$ is the service rate. [Inference] These analytical formulas apply strictly under the classical M/M/1 assumptions (Poisson arrivals, exponential service, single server, infinite queue capacity, FIFO discipline); they should be used only as a sanity check against simulation output for systems that genuinely satisfy those assumptions, not as a substitute for simulation in more complex or realistic system configurations.

### DES Software and Tooling Landscape

- **SimPy**: A Python-based process-interaction DES framework using generator functions to represent entity processes; widely used for prototyping and educational purposes.
- **Arena**: A commercial, GUI-driven DES tool widely used in manufacturing and logistics analysis.
- **AnyLogic**: A commercial multi-method simulation platform supporting DES, agent-based, and system-dynamics modeling within a single environment, commonly used for hybrid manufacturing/logistics/robotics digital twins.
- **FlexSim**: A commercial 3D DES environment often applied to warehouse, material-handling, and factory-floor simulation.
- **SimEvents (MATLAB/Simulink)**: Integrates DES modeling with MATLAB/Simulink's broader control-systems and continuous-simulation ecosystem, useful when a robotics model needs both discrete logistics events and continuous controller dynamics.

### Relevance to Robotics and Automation

In robotics and automation contexts, discrete-event simulation is commonly used to model:

- **Work-cell and production-line throughput**: Simulating robot-arm cycle times, buffer capacities, and conveyor logic to identify bottlenecks before physical deployment.
- **AGV/AMR fleet logistics**: Modeling automated guided vehicle or autonomous mobile robot routing, charging events, and traffic contention in a warehouse.
- **Task scheduling and resource allocation**: Evaluating scheduling policies for shared robotic resources (e.g., multiple robot arms serving a shared queue of jobs).
- **Hybrid simulation with continuous robot dynamics**: DES is often combined with continuous-time physics simulation (e.g., a robot's low-level motion controller) in hybrid simulation architectures, where DES governs high-level scheduling/logistics events and a separate continuous simulator governs detailed motion — a common pattern in digital twin architectures for automated facilities.

### Common Pitfalls

- **Insufficient replications**: Drawing conclusions from a single simulation run ignores stochastic variability and can lead to incorrect comparisons between system configurations.
- **Ignoring the warm-up period**: Including transient startup behavior (e.g., an initially empty system) in steady-state statistics biases results, typically toward under-estimating queue lengths and wait times.
- **Inadequate input data validation**: Fitting distributions to insufficient or unrepresentative historical data produces a simulation that looks precise but does not reflect real system behavior.
- **Event list implementation inefficiency**: Using a naive linear-scan data structure for the future event list in large-scale models can create a performance bottleneck; a priority queue/heap structure is standard for reasonably sized models.
- **Confusing terminating and steady-state analysis**: Applying steady-state statistical methods (e.g., long warm-up periods) to an inherently terminating system (e.g., "one shift") produces methodologically inappropriate conclusions.

### Related Topics

- Process-interaction simulation frameworks (SimPy, Arena, AnyLogic)
- Queuing theory and analytical performance models
- Hybrid discrete-continuous simulation for robotic work cells
- Variance-reduction techniques (common random numbers, antithetic variates)
- Digital twin architectures combining DES with physics-based robot simulation
- AGV/AMR fleet simulation and warehouse logistics modeling
- Statistical design of simulation experiments (DOE for simulation)
- Simulation model verification and validation (V&V)