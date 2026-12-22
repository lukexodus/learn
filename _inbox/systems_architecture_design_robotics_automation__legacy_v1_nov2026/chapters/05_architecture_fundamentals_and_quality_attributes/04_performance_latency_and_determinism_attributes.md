## Performance, Latency and Determinism Attributes


### Overview

Performance, latency, and determinism are closely related quality attributes that describe how a system behaves with respect to time and resources. In robotics and automation they are often the attributes that decide whether an architecture is viable at all, because a robot interacts with the physical world, which does not wait for software to catch up. A controller that computes the correct torque command 20 ms too late can be as harmful as one that computes the wrong command.

The three attributes are distinct:

| Attribute | Question It Answers | Typical Measure |
| --- | --- | --- |
| **Performance** | How much work does the system do, and how efficiently does it use resources? | Throughput, utilization, cycle time, response time |
| **Latency** | How long does it take from a stimulus to the corresponding response? | Mean, percentile, and worst-case delay |
| **Determinism** | How predictable and repeatable is timing and behavior? | Jitter, deadline miss rate, bounded worst-case execution time |

A system can have high throughput and poor determinism (a general-purpose desktop OS running a fast perception pipeline), or low throughput and excellent determinism (a small microcontroller running a fixed-period control loop). Architects must decide which of these matter most for each part of the system and allocate structure accordingly.

**Key Points**

- Performance, latency, and determinism are **quality attributes** that must be specified with measurable scenarios, not adjectives such as "fast".
- Average values are usually insufficient for robotics. **Tail latency and worst-case behavior** typically drive safety and control stability.
- **Determinism** is about bounded and predictable timing, not about speed.
- Timing behavior is an **end-to-end property** that emerges from sensors, compute, operating system, middleware, network, and actuators together.
- Different subsystems have different timing classes (hard real-time control, soft real-time perception, best-effort analytics), and the architecture should separate them.
- Timing claims must be validated by **measurement on target hardware**, since analytical estimates depend on assumptions that may not hold.

### Core Concepts and Definitions

#### Performance

Performance describes the system's ability to complete work within resource limits. Common dimensions:

- **Throughput:** units of work per unit time (frames per second, picks per minute, messages per second).
- **Response time:** time to complete a request, including queuing.
- **Utilization:** fraction of a resource (CPU core, GPU, memory bandwidth, network link) in use.
- **Capacity:** the maximum load sustainable while still meeting timing requirements.
- **Scalability:** how performance changes as load, fleet size, or data volume grows.
- **Efficiency:** work accomplished per unit of energy, cost, or compute.

#### Latency

Latency is the elapsed time between a stimulus and its response. Related terms:

| Term | Meaning |
| --- | --- |
| **Latency** | Delay between an event and the system's response to it |
| **Response time** | Latency plus any queuing before processing begins |
| **End-to-end latency** | Delay across a full chain, for example from sensor sampling to actuator output |
| **Jitter** | Variation in latency or period from one occurrence to the next |
| **Age of information** | Time elapsed since the data used in a decision was captured |
| **Tail latency** | High-percentile latency (for example p99 or p99.99) |

The distinction between latency and age of information matters in perception pipelines. A planner may receive a message quickly but act on an image captured 80 ms earlier, so the effective delay is larger than message transport time suggests.

#### Determinism

A system is temporally deterministic when its timing behavior is bounded and predictable. Determinism is often discussed in three related senses:

- **Temporal determinism:** operations complete within known time bounds, with limited jitter.
- **Functional determinism:** the same inputs produce the same outputs.
- **Scheduling determinism:** the order and timing of task execution are predictable.

Functional determinism can hold while temporal determinism does not, and vice versa. Multithreaded software with unsynchronized shared state, floating-point reduction order differences, and non-deterministic message ordering can break functional determinism even when timing is well behaved. Behavior may vary with hardware, compiler, runtime, and library versions.

### Real-Time Classifications

"Real-time" refers to the consequence of missing a deadline, not to speed.

| Class | Consequence of Deadline Miss | Robotics Example |
| --- | --- | --- |
| **Hard real-time** | Failure is unacceptable; may cause hazard or damage | Servo current loop, safety-rated stop function |
| **Firm real-time** | Late result is useless but not catastrophic; occasional misses tolerated | Sensor fusion update, some trajectory tracking loops |
| **Soft real-time** | Late result degrades quality; value decreases with delay | Video streaming, visualization, some perception tasks |
| **Best effort** | No timing guarantee | Logging upload, offline analytics, model training |

A common architectural outcome is a **mixed-criticality system** in which hard real-time control runs on a real-time OS or dedicated microcontroller, soft real-time perception runs on a general-purpose OS with GPU acceleration, and best-effort tasks run elsewhere. Boundaries between these classes must be designed so that lower-criticality load cannot disturb higher-criticality timing.

### Timing Parameters of a Task

For periodic real-time analysis, each task is typically characterized by:

| Symbol | Meaning |
| --- | --- |
| $T_i$ | Period (or minimum inter-arrival time) |
| $C_i$ | Worst-case execution time (WCET) |
| $D_i$ | Relative deadline |
| $P_i$ | Priority |
| $R_i$ | Worst-case response time |
| $J_i$ | Release jitter |

The requirement for schedulability is that every task satisfies $R_i \le D_i$.

CPU utilization for a task set is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

For rate-monotonic scheduling with independent, preemptible periodic tasks and deadlines equal to periods, a sufficient (not necessary) utilization bound is:

$$U \le n\left(2^{1/n} - 1\right)$$

which approaches about $0.693$ as $n$ grows large. Task sets exceeding this bound may still be schedulable, and exact analysis such as response-time analysis can be used. For fixed-priority preemptive scheduling, the response time of task $i$ can be computed iteratively:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

where $hp(i)$ is the set of higher-priority tasks and $B_i$ is the worst-case blocking time caused by lower-priority tasks holding shared resources. Iteration continues until the value converges or exceeds the deadline. These analyses assume that the WCET values, blocking terms, and scheduling model reflect real behavior, which should be verified on the target platform.

For earliest-deadline-first (EDF) scheduling on a single processor with independent preemptible tasks and deadlines equal to periods, the task set is schedulable if $U \le 1$.

### End-to-End Latency Budgeting

Latency is an end-to-end property. A typical sense-plan-act chain can be budgeted as:

$$T_{e2e} = T_{sample} + T_{transport} + T_{process} + T_{queue} + T_{actuate}$$

Where each term may itself contain several stages. The budget must satisfy the requirement:

$$T_{e2e} \le T_{req}$$

For a periodic control loop at frequency $f$, the loop period is:

$$T_{loop} = \frac{1}{f}$$

A 1 kHz loop has $T_{loop} = 1\ \text{ms}$, leaving very little room for scheduling, communication, and computation.

**Worst-case end-to-end latency in sampled chains.** When several periodic stages are chained without synchronization, each stage can add up to a full period of waiting for the next sample, plus its own response time. A conservative estimate for a chain of $n$ stages is:

$$T_{e2e}^{max} \le \sum_{i=1}^{n} \left(T_i + R_i\right)$$

This is an upper-bound style estimate for asynchronous, register-based sampling chains. Actual bounds depend on the communication semantics (buffering, overwriting, event-triggered versus time-triggered), so the appropriate analysis should be chosen per architecture.

**Example**

Budget for a vision-guided pick on a conveyor (illustrative values):

| Stage | Budget |
| --- | --- |
| Camera exposure and readout | 12 ms |
| Transfer to compute | 4 ms |
| Preprocessing | 3 ms |
| Neural network inference | 18 ms |
| Pose postprocessing | 3 ms |
| Message transport to planner | 2 ms |
| Grasp planning | 8 ms |
| Trajectory handoff to controller | 2 ms |
| **Total** | **52 ms** |

If the conveyor moves at $v = 0.5\ \text{m/s}$, then a $52\ \text{ms}$ delay corresponds to a positional error of:

$$\Delta x = v \cdot T_{e2e} = 0.5 \times 0.052 = 0.026\ \text{m}$$

which is 26 mm unless the system compensates by predicting motion or timestamping sensor data. This is why latency requirements are often derived from physical quantities such as speed, stopping distance, or control bandwidth.

### Sources of Latency and Jitter

Latency and jitter arise from many layers. Identifying them is the first step toward controlling them.

| Layer | Sources |
| --- | --- |
| **Sensor** | Exposure time, readout, internal filtering, sampling rate, synchronization offsets |
| **Hardware** | Cache misses, memory bandwidth contention, bus arbitration, power management and frequency scaling, thermal throttling |
| **Operating system** | Scheduler latency, interrupt handling, priority inversion, page faults, system management interrupts, timer resolution |
| **Runtime and language** | Garbage collection, dynamic memory allocation, lazy initialization, JIT compilation |
| **Middleware** | Serialization, copies, queue depth, discovery traffic, quality-of-service settings, executor scheduling |
| **Network** | Queuing, contention, retransmission, wireless interference, switch buffering |
| **Application** | Data-dependent execution paths, unbounded loops, lock contention, large messages |
| **Machine learning inference** | Input-dependent preprocessing, GPU kernel launch and contention, batch size effects, thermal throttling |

Effects vary with platform, kernel configuration, driver versions, and load, so they should be characterized by measurement rather than assumed.

### Determinism Mechanisms and Tactics

Architectural tactics are design decisions that influence timing response. They fall into categories that address demand, resource management, and arbitration.

#### Controlling Resource Demand

- **Reduce event rate:** sample or publish only as often as needed.
- **Bound execution time:** avoid data-dependent unbounded loops in critical paths.
- **Reduce work per event:** simplify algorithms, use fixed-size buffers, downsample inputs.
- **Prioritize events:** distinguish critical from non-critical work.
- **Bound queue sizes:** prevent unbounded queue growth under overload.

#### Managing Resources

- **Increase resources:** faster cores, dedicated accelerators, additional compute nodes.
- **Introduce concurrency:** pipeline stages, parallelize independent work.
- **Replicate or cache data:** reduce remote access on critical paths.
- **Static resource allocation:** preallocate memory and threads at startup.
- **Partition resources:** dedicate CPU cores, memory regions, or network bandwidth to critical tasks.

#### Arbitrating Resources

- **Fixed-priority scheduling:** rate-monotonic or deadline-monotonic assignment.
- **Dynamic-priority scheduling:** earliest deadline first.
- **Priority inheritance or priority ceiling protocols:** limit priority inversion when tasks share resources.
- **Time-triggered scheduling:** a static schedule defines when each task and message occurs.
- **Admission control and load shedding:** reject or drop work when overloaded rather than missing critical deadlines.

#### Platform-Level Techniques

| Technique | Purpose |
| --- | --- |
| Real-time operating system (RTOS) or real-time Linux configuration (for example a PREEMPT_RT kernel) | Bounded scheduler and interrupt latency |
| CPU isolation and affinity | Keep critical tasks off cores used by other workloads |
| Memory locking and preallocation | Avoid page faults and allocation delays in loops |
| Disabling or fixing frequency scaling | Reduce timing variation from power management |
| Real-time or deterministic middleware settings | Bound message handling delay |
| Time-sensitive networking (TSN) or deterministic fieldbus such as EtherCAT | Bounded network delay and synchronization |
| Hardware timestamping and clock synchronization (for example PTP) | Accurate data age and cross-device alignment |
| Hardware offload to microcontrollers, FPGAs, or motor drives | Move hard real-time loops off general-purpose compute |

The suitability and effectiveness of each technique depends on hardware, kernel version, and configuration, and should be validated on the target system.

### Architectural Patterns for Timing

```mermaid
flowchart LR
    subgraph Non-Real-Time Domain
        PER[Perception, GPU Inference]
        PLN[Planner]
        LOG[Logging and Analytics]
    end
    subgraph Real-Time Domain
        TRJ[Trajectory Interpolator]
        CTL[Servo Control Loop]
        SAF[Safety Monitor]
    end
    SEN[Sensors] --> PER
    PER -- objects, timestamped --> PLN
    PLN -- waypoints via bounded buffer --> TRJ
    TRJ --> CTL
    CTL --> ACT[Actuators]
    ENC[Encoders] --> CTL
    ENC --> SAF
    SAF -- inhibit --> CTL
    PER -.best effort.-> LOG
```

**Explanation**

- The **non-real-time domain** performs variable-duration work such as inference and planning.
- A **bounded buffer** with a trajectory interpolator decouples the planner's variable timing from the fixed-period control loop, so the controller always has a valid setpoint even if planning is late.
- The **safety monitor** operates independently of the planner so a timing failure upstream cannot disable the protective function.
- Logging is best effort and cannot delay control.

Common timing-oriented patterns include:

| Pattern | Description | Tradeoff |
| --- | --- | --- |
| **Rate decoupling** | Slow, variable producers feed fast consumers through buffers or interpolators | Adds latency and requires staleness handling |
| **Time-triggered architecture** | Static schedule for tasks and messages | High determinism, lower flexibility |
| **Event-triggered architecture** | Tasks run in response to events | Efficient and flexible, harder to bound worst case |
| **Pipelining** | Overlap stages across successive inputs | Higher throughput, possibly higher per-item latency |
| **Watchdog and deadline monitoring** | Detect missed deadlines and trigger safe behavior | Requires defined degraded modes |
| **Timestamped data flow** | Every message carries capture time | Enables compensation, requires synchronized clocks |
| **Zero-copy and shared-memory transport** | Avoid serialization and copies for large data | Constrains process isolation and portability |
| **Separation of criticality** | Isolate hard real-time from other workloads | Added hardware or partitioning complexity |

### Throughput Versus Latency

Throughput and latency are often in tension. Common relationships:

- **Batching** improves throughput (for example, batched neural network inference) but increases per-item latency.
- **Pipelining** raises throughput but typically leaves per-item latency unchanged or slightly higher.
- **Deep queues** absorb bursts and raise utilization but add waiting time.
- **Aggressive optimization for average case** can worsen worst-case behavior.

For a stable queueing system, Little's Law relates the average number of items in the system $L$, the average arrival rate $\lambda$, and the average time an item spends in the system $W$:

$$L = \lambda W$$

Little's Law holds for a stable system in steady state and involves averages, so it does not by itself bound worst-case latency. It is nonetheless useful for reasoning about how queue depth relates to delay.

As utilization $\rho$ approaches 1, waiting time in many queueing models grows sharply. For an M/M/1 queue, the average time in system is:

$$W = \frac{1}{\mu - \lambda} = \frac{1}{\mu(1 - \rho)}$$

where $\mu$ is the service rate and $\rho = \lambda / \mu$. This model assumes Poisson arrivals and exponential service times, which real robotic workloads may not satisfy, but it illustrates why running critical resources near full utilization tends to produce long and highly variable delays.

### Specifying Timing Requirements

Timing requirements should be stated in scenario form with all six parts (source, stimulus, artifact, environment, response, response measure).

**Example**

**Control latency scenario:**

- Source: joint encoder
- Stimulus: new position sample
- Artifact: servo control loop
- Environment: normal operation, all axes active, perception load at maximum
- Response: torque command computed and written to the drive
- Response measure: latency at most 250 µs, jitter at most 20 µs, zero deadline misses over a 24-hour test

**Perception latency scenario:**

- Source: camera
- Stimulus: frame exposure completes
- Artifact: perception pipeline
- Environment: nominal lighting, up to 20 objects in view
- Response: object poses published with capture timestamp
- Response measure: p99 latency at most 50 ms from exposure end to publication

Good timing requirements specify the **statistic** (mean, percentile, maximum), the **load and environment**, the **measurement point**, and the **observation window**. "Maximum" observed in a test is not the same as a proven worst case, so for hard real-time functions the requirement should also state the analysis or evidence method used.

### Measurement and Verification

Timing attributes should be verified through a combination of methods.

| Method | Purpose |
| --- | --- |
| **Static WCET analysis** | Compute bounds on execution time for code on a known processor model |
| **Measurement-based timing analysis** | Observe execution time under stress; provides evidence but not a formal bound |
| **Schedulability analysis** | Check that task sets meet deadlines under the scheduling model |
| **Tracing** | Record scheduler, interrupt, and application events (for example with kernel tracing tools) |
| **Latency histograms** | Characterize distributions and tail behavior, not only averages |
| **Stress and soak testing** | Run under maximum load and for long durations to expose rare events |
| **Hardware-in-the-loop (HIL) testing** | Verify timing with real controllers, sensors, and networks |
| **Fault injection** | Confirm behavior when deadlines are missed or messages are delayed |

Common practices:

- Measure on the **target hardware** with the **production software configuration**, since results on a development machine may not transfer.
- Report **percentiles and maxima**, and include the test duration and load conditions.
- Use **hardware timestamps or a shared clock** when measuring across devices.
- Watch for **coordinated omission** in load tests, where slow responses suppress the sampling of further slow responses and hide tail latency.
- Repeat tests after any change to kernel, drivers, middleware, or hardware, because timing can change.

**Example: cyclic timing measurement sketch**

```python
import time
import statistics

PERIOD_NS = 1_000_000  # 1 ms target period
N = 100_000

def run_loop(work):
    deltas = []
    next_wake = time.perf_counter_ns() + PERIOD_NS
    prev = time.perf_counter_ns()
    for _ in range(N):
        work()
        # Sleep until absolute next wake time to avoid drift accumulation
        while time.perf_counter_ns() < next_wake:
            pass
        now = time.perf_counter_ns()
        deltas.append(now - prev)
        prev = now
        next_wake += PERIOD_NS
    return deltas

deltas = run_loop(lambda: None)
jitter = [abs(d - PERIOD_NS) for d in deltas]
print("mean period (ns):", statistics.mean(deltas))
print("max jitter (ns):", max(jitter))
print("p99 jitter (ns):", sorted(jitter)[int(0.99 * len(jitter))])
```

This sketch illustrates the measurement idea (absolute-time scheduling, jitter statistics) but is not suitable as a production real-time loop. A general-purpose Python interpreter on a non-real-time OS cannot provide hard real-time guarantees, and production loops are typically written in a language and runtime without unbounded pauses, on an RTOS or a real-time-configured kernel.

### Determinism in Robotics Middleware and Compute

Robotic software stacks often mix components with very different timing properties.

- **Message-passing middleware** (for example ROS 2 with DDS implementations) offers configurable quality-of-service policies such as reliability, history depth, deadline, and lifespan. Default settings favor flexibility, and achieving bounded latency typically requires deliberate configuration, careful executor design, and testing. [Inference] Achievable determinism depends heavily on the chosen middleware implementation, executor, and transport.
- **Hard real-time loops** are commonly placed outside general-purpose middleware, on a microcontroller, real-time process, or vendor motion controller, with the higher-level stack supplying setpoints.
- **GPU inference** has variable latency influenced by kernel scheduling, contention, thermal state, and input size. Fixing input shapes, preloading models, and reserving GPU resources can reduce variation, though the effect varies by platform.
- **Learned components** add data-dependent behavior. Latency budgets should account for worst-case input conditions, not only typical ones.
- **Dynamic memory allocation and logging** inside critical loops are common sources of jitter and are generally avoided or moved to non-critical threads.

### Performance Beyond Timing: Resources and Scalability

Performance also includes resource consumption and scaling behavior.

| Concern | Example Requirement | Architectural Implication |
| --- | --- | --- |
| **CPU and GPU budget** | Perception uses at most 60% of GPU under peak load | Model size, batch strategy, node allocation |
| **Memory** | Total footprint under available RAM with margin | Buffer sizing, model quantization |
| **Bandwidth** | Camera streams fit within network capacity with headroom | Compression, edge processing, topology |
| **Energy** | Runtime target on battery | Duty cycling, efficient hardware, scheduling |
| **Fleet scalability** | Central server supports a specified number of robots | Stateless services, sharding, edge autonomy |
| **Storage and logging** | Sustained write rate for recorded data | Buffering, log-level policy, dedicated storage |

Scalability requirements should specify the growth dimension (robots, sensors, map size, concurrent users) and the acceptable degradation.

### Degradation and Overload Behavior

Architectures should define what happens when timing budgets are exceeded, since overload and faults occur in practice.

- **Deadline miss handling:** define whether to skip a cycle, reuse the last value, extrapolate, or enter a safe state.
- **Graceful degradation:** reduce perception rate, resolution, or planning complexity before compromising control timing.
- **Load shedding:** drop low-priority messages or work under overload.
- **Staleness limits:** discard or flag data older than a maximum age.
- **Watchdogs:** detect stalled tasks and trigger defined responses.
- **Safe-state transitions:** define outputs and system responses when timing guarantees can no longer be met.

```mermaid
stateDiagram-v2
    [*] --> Nominal
    Nominal --> Degraded: planner deadline missed repeatedly
    Degraded --> Nominal: deadlines met for N cycles
    Degraded --> SafeStop: staleness limit exceeded
    Nominal --> SafeStop: control watchdog trip
    SafeStop --> Nominal: fault cleared and operator reset
```

### Tradeoffs with Other Quality Attributes

| Conflict | Description |
| --- | --- |
| Performance vs. modifiability | Hardware-specific tuning and tight coupling reduce flexibility |
| Latency vs. abstraction | Layers, serialization, and indirection add delay on critical paths |
| Determinism vs. utilization | Reserving margin and isolating resources leaves capacity unused |
| Determinism vs. flexibility | Static, time-triggered schedules are predictable but harder to change |
| Performance vs. security | Encryption and authentication add processing and delay |
| Performance vs. safety | Redundancy, checking, and monitoring add overhead |
| Throughput vs. latency | Batching and deep queues help throughput but increase delay |
| Determinism vs. learned autonomy | Learned components have data-dependent timing and behavior, which complicates bounding |

These tradeoffs should be recorded in architectural decision records with the alternatives considered.

### Worked Example: Collaborative Robot Stop Chain

**Example**

**Requirement:** After a person enters the protective zone, the robot must stop before the person can reach the hazard.

A simplified protective-stop time and distance budget follows the general form used in safeguarding analysis. The minimum separation distance $S$ can be expressed as:

$$S = K \cdot (T_{detect} + T_{stop}) + C$$

where $K$ is the assumed approach speed of the person, $T_{detect}$ is the detection and processing time, $T_{stop}$ is the robot stopping time, and $C$ is an additional intrusion allowance that depends on the sensing technology. The specific formulas, constants, and required values are defined by the applicable standards (for example ISO 13855 and ISO 10218 or ISO/TS 15066 for collaborative applications), and must be taken from those standards for a real safety design rather than from this illustration.

Illustrative timing allocation:

| Stage | Budget |
| --- | --- |
| Sensor detection | 30 ms |
| Safety controller processing | 10 ms |
| Stop command to drive | 5 ms |
| Mechanical/electrical stop | 80 ms |
| **Total** | **125 ms** |

Architectural consequences:

- The stop path uses a **dedicated safety controller** whose timing is analyzed independently of the general-purpose compute.
- The stop chain has a **bounded, verified worst case**, and the main planner is treated as untrusted with respect to it.
- Timing evidence comes from analysis plus **measurement across the full detection-to-halt chain**, repeated under fault conditions.
- Values above are illustrative and must be derived from the hazard analysis and applicable standards for the actual product.

### Common Pitfalls

- Specifying only average latency and ignoring tail and worst-case behavior.
- Treating the maximum observed in a test as a proven worst-case bound.
- Confusing throughput with latency, or speed with determinism.
- Running hard real-time loops on a general-purpose OS without isolation or configuration.
- Allocating memory, logging, or performing blocking I/O inside critical loops.
- Neglecting priority inversion when tasks share resources.
- Ignoring the age of data and clock synchronization in multi-device chains.
- Omitting a defined behavior for deadline misses and overload.
- Measuring on development hardware rather than target hardware and configuration.
- Running critical resources near full utilization with no margin.
- Assuming middleware defaults provide bounded latency.
- Failing to retest timing after software, kernel, driver, or hardware changes.
- Overlooking thermal throttling and power management effects on sustained performance.

### Conclusion

Performance, latency, and determinism describe how a system uses resources and behaves in time, and in robotics and automation they are frequently architecture-defining. Performance addresses throughput, utilization, and scalability; latency addresses the delay between stimulus and response across an end-to-end chain; determinism addresses whether timing is bounded and predictable. Because these attributes emerge from every layer, from sensors through operating system, middleware, network, and actuators, they cannot be added late and must be designed in through explicit scenarios, latency budgets, separation of criticality classes, scheduling and resource tactics, and defined degradation behavior. Claims about timing are only credible when supported by analysis and measurement on the target platform, with particular attention to tail behavior and worst cases.

**Related Topics**

- Real-time operating systems and real-time Linux configuration
- Scheduling theory: rate-monotonic, deadline-monotonic, and earliest-deadline-first
- Worst-case execution time analysis
- Time-sensitive networking and deterministic fieldbuses
- Clock synchronization and time-stamping (PTP)
- Middleware quality-of-service and executor design in robotics frameworks
- Mixed-criticality architectures and partitioning
- Latency measurement, tracing, and tail-latency analysis
- Queueing theory for system capacity planning
- Quality attribute scenarios and architecture tradeoff analysis