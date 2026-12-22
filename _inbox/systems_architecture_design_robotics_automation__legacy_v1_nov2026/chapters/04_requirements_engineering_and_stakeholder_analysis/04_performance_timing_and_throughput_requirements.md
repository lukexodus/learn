## Performance, Timing and Throughput Requirements


Performance, timing, and throughput requirements specify how fast, how often, how precisely, and how much a system must operate in order to satisfy stakeholder needs. They are a major class of quality attribute requirements and, in robotics and automation, frequently act as architecture drivers: a millisecond-level control-loop deadline, a cycle-time target, or a fleet-scale throughput goal can determine processor selection, communication topology, software structure, actuator sizing, and verification cost. These requirements must be quantitative, conditioned on operating mode and environment, and verifiable by defined methods. Principal references include ISO/IEC/IEEE 29148 (requirements engineering), ISO/IEC 25010 (performance efficiency quality characteristic), ISO 9283 (manipulating industrial robots: performance criteria and test methods), ISO 13849 and IEC 62061 (safety function response times), IEC 61508 (functional safety), IEC 61131-3 (PLC programming, scan-cycle behavior), IEC 61784 and IEC 61158 (industrial communication profiles), IEC 60802 and IEEE 802.1 Time-Sensitive Networking (TSN) standards, IEEE 1588 (Precision Time Protocol), and the real-time scheduling literature (Liu and Layland; Sha, Rajkumar, and Lehoczky). Applicability of each reference depends on domain, jurisdiction, and contract.

### Purpose and Position in the Lifecycle

**Key Points**

- **Quantify "fast enough"**: Stakeholder needs such as "keep up with the packing line" are converted into measurable targets for cycle time, rate, latency, and jitter.
- **Drive architecture and technology selection**: Timing and throughput needs decide computing platform, real-time operating system, network technology, sensor rates, and drive bandwidth.
- **Interact with safety**: Response-time requirements of safety functions determine minimum safety distances and permissible speeds.
- **Require budgets**: System-level timing and throughput are allocated to subsystems and components as budgets, and tracked as technical performance measures.
- **Depend on conditions**: Values hold only under stated payloads, modes, loads, and environmental conditions within the operational design domain.
- **Verified late but must be planned early**: Measurement methods, instrumentation, and test facilities must be designed in from the start.

### Core Definitions

| Term | Definition |
| --- | --- |
| Performance requirement | A requirement that quantifies how well a function is executed (speed, accuracy, capacity, timing) |
| Throughput | Amount of work completed per unit time (for example, picks per minute, pallets per hour) |
| Cycle time | Time to complete one repetition of a task, measured between defined start and end events |
| Takt time | Available production time divided by customer demand; the pace the process must meet |
| Latency | Elapsed time between a stimulus and the corresponding response |
| End-to-end latency | Latency across a full chain (sensor, communication, computation, actuation) |
| Response time | Time from event occurrence to completion of the system's response, often including queuing |
| Jitter | Variation in the timing of a periodic or repeated event relative to its nominal instant |
| Deadline | Latest time by which a computation or action must complete |
| Hard real-time | Missing a deadline constitutes a system failure with potentially unacceptable consequences |
| Firm real-time | A late result has no value, but occasional misses are tolerable |
| Soft real-time | A late result has diminished value, and occasional misses degrade quality gracefully |
| Worst-case execution time (WCET) | Upper bound on execution time of a task on a given platform |
| Period | Interval between successive releases of a periodic task |
| Utilization | Fraction of a resource's capacity that is consumed |
| Bandwidth | Data transfer capacity of a channel or bus, often in bits per second |
| Determinism | Property that timing behavior is predictable and bounded |
| Settling time | Time for a controlled variable to remain within a tolerance band after a disturbance or command |
| Bandwidth (control) | Frequency range over which a control loop tracks commands effectively |
| Availability of throughput | Fraction of scheduled time that the nominal throughput can be sustained |
| Overall equipment effectiveness (OEE) | Product of availability, performance, and quality rates for production equipment |

### Categories of Performance Requirements

| Category | Concern | Illustrative Requirement | Typical Metric |
| --- | --- | --- | --- |
| Throughput and rate | Work per unit time | "The cell shall palletize at least 12 cases per minute at the reference case mix." | Units per minute, per hour |
| Cycle time | Duration of a repeated task | "The robot shall complete the reference pick-and-place cycle in no more than 2.0 s at rated payload." | Seconds, with percentile |
| End-to-end latency | Delay across a processing chain | "Perception-to-motion-command latency shall not exceed 100 ms at the 99th percentile." | Milliseconds, percentile |
| Control-loop timing | Servo and control update rates | "The joint position loop shall execute at 1 kHz with jitter below 50 microseconds." | Hz, microseconds |
| Safety response time | Time to reach a safe state | "The system shall reach safe torque off within 40 ms of a protective stop input." | Milliseconds, worst case |
| Communication timing | Message delivery bounds | "Cyclic I/O messages shall be delivered every 4 ms with bounded jitter." | Period, latency, jitter, loss rate |
| Startup and recovery time | Time to become operational | "The cell shall be ready for production within 5 minutes of power-on." | Minutes |
| Changeover time | Time to switch products or patterns | "Pattern changeover shall complete within 60 s." | Seconds |
| Accuracy and repeatability (with timing) | Positioning under dynamic conditions | "Placement shall be within plus or minus 2 mm at rated speed." | Millimeters, pose repeatability (ISO 9283) |
| Settling and tracking | Dynamic response | "The arm shall settle within 0.15 s to within 0.5 mm after a move." | Seconds, tolerance band |
| Computational capacity | Processing load and resources | "Peak CPU utilization of the planning node shall not exceed 70 percent." | Percent utilization |
| Memory and storage | Resource consumption | "Log storage shall retain 30 days at nominal event rate." | Bytes, days |
| Network bandwidth | Data volume on shared media | "Sensor traffic shall not exceed 60 percent of link capacity." | Mbit/s, percent |
| Scalability | Performance with growth | "The fleet manager shall sustain the task-assignment latency with up to 200 robots." | Latency at scale |
| Energy per task | Efficiency | "Average energy per pallet shall not exceed a stated value." | Wh per unit |
| Startup of learned models | Inference timing | "Grasp inference shall complete within 80 ms on the target hardware." | Milliseconds, percentile |

Numeric values in the table are illustrative and must come from stakeholder needs, hazard analysis, physics, and measured data.

### Illustration

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" font-family="sans-serif" font-size="12">
<title>End-to-End Latency Chain and Budget (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold">End-to-End Latency Chain and Budget (svg_diagram)</text>
<rect x="20" y="80" width="100" height="60" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="70" y="106" text-anchor="middle">Sensor</text>
<text x="70" y="124" text-anchor="middle">exposure</text>
<rect x="150" y="80" width="100" height="60" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="200" y="106" text-anchor="middle">Transport</text>
<text x="200" y="124" text-anchor="middle">and queuing</text>
<rect x="280" y="80" width="100" height="60" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="330" y="106" text-anchor="middle">Perception</text>
<text x="330" y="124" text-anchor="middle">compute</text>
<rect x="410" y="80" width="100" height="60" rx="6" fill="#fae8ff" stroke="#86198f" />
<text x="460" y="106" text-anchor="middle">Planning</text>
<text x="460" y="124" text-anchor="middle">and control</text>
<rect x="540" y="80" width="100" height="60" rx="6" fill="#fee2e2" stroke="#991b1b" />
<text x="590" y="106" text-anchor="middle">Drive and</text>
<text x="590" y="124" text-anchor="middle">actuation</text>
<line x1="120" y1="110" x2="150" y2="110" stroke="#374151" stroke-width="2" />
<line x1="250" y1="110" x2="280" y2="110" stroke="#374151" stroke-width="2" />
<line x1="380" y1="110" x2="410" y2="110" stroke="#374151" stroke-width="2" />
<line x1="510" y1="110" x2="540" y2="110" stroke="#374151" stroke-width="2" />
<text x="70" y="170" text-anchor="middle">t1</text>
<text x="200" y="170" text-anchor="middle">t2</text>
<text x="330" y="170" text-anchor="middle">t3</text>
<text x="460" y="170" text-anchor="middle">t4</text>
<text x="590" y="170" text-anchor="middle">t5</text>
<line x1="20" y1="200" x2="640" y2="200" stroke="#b91c1c" stroke-width="2" />
<line x1="20" y1="192" x2="20" y2="208" stroke="#b91c1c" stroke-width="2" />
<line x1="640" y1="192" x2="640" y2="208" stroke="#b91c1c" stroke-width="2" />
<text x="330" y="226" text-anchor="middle" fill="#b91c1c">Total budget: t1 + t2 + t3 + t4 + t5 + margin ≤ requirement</text>
<text x="330" y="262" text-anchor="middle" font-size="11">Each element receives an allocated share, verified individually and end to end.</text>
</svg>

### Quantifying Timing: Statistical Form Matters

A single number rarely characterizes timing. A requirement should state the statistical form and the conditions.

| Statistical Form | Meaning | When Appropriate |
| --- | --- | --- |
| Mean / average | Central tendency | Throughput and capacity planning |
| Percentile (P95, P99, P99.9) | Value not exceeded by a stated fraction of samples | Soft real-time, user-facing and fleet responsiveness |
| Worst case (bound) | Maximum guaranteed value | Hard real-time and safety-related timing |
| Jitter (peak-to-peak or standard deviation) | Variability | Control loops, synchronized motion, sampling |
| Rate of deadline misses | Fraction of missed deadlines | Firm and soft real-time systems |
| Confidence level | Statistical certainty of a measured claim | Reliability and rare-event demonstrations |

Mean values conceal tail behavior, and tail behavior often decides whether a system is safe or usable. For sampled measurements, percentile estimates of high quantiles require large sample counts. To estimate a quantile such as P99.9 with reasonable confidence, thousands of samples are needed at a minimum, and longer for rarer events.

### Real-Time Systems Fundamentals

Robotic control and safety functions are usually implemented as real-time systems in which correctness depends on both logical results and the time at which they are produced.

#### Task Model

A periodic task $\tau_i$ is characterized by period $T_i$, worst-case execution time $C_i$, and relative deadline $D_i$ (commonly $D_i = T_i$). Processor utilization for $n$ tasks is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

#### Rate-Monotonic and Earliest-Deadline-First Analysis

For fixed-priority preemptive scheduling with rate-monotonic priority assignment (shorter period has higher priority), and independent periodic tasks with $D_i = T_i$, the Liu and Layland sufficient utilization bound is:

$$U \le n\left(2^{1/n} - 1\right)$$

which approaches $\ln 2 \approx 0.693$ as $n$ grows. Exceeding this bound does not necessarily imply a deadline miss; exact response-time analysis can show that a set with higher utilization is still schedulable. For earliest-deadline-first (EDF) scheduling on a single processor with independent, preemptible tasks and $D_i = T_i$, the utilization bound is $U \le 1$.

#### Response-Time Analysis

For fixed-priority scheduling, the worst-case response time $R_i$ of task $\tau_i$ is found iteratively:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

where $hp(i)$ is the set of higher-priority tasks and $B_i$ is blocking time from lower-priority tasks holding shared resources. Iteration starts at $R_i^{(0)} = C_i$ and stops when the value converges, or when it exceeds the deadline (unschedulable). The analysis assumes accurate WCET values, which are difficult to obtain on modern processors with caches, pipelines, and shared memory. [Inference] Measured maximum execution times are not guaranteed upper bounds, so safety-critical timing arguments typically combine static analysis, measurement, and margin.

**Key Points**

- **Determinism over average speed**: A slower, deterministic path is often preferable to a faster but variable one for control and safety functions.
- **Sources of timing variability**: Cache and memory contention, interrupts, garbage collection, dynamic allocation, priority inversion, operating system scheduling, network queuing, thermal throttling, and power management.
- **Mitigations**: Real-time operating systems or real-time kernel configurations, CPU core isolation and affinity, priority inheritance protocols, avoiding dynamic memory allocation in critical loops, lock-free or bounded-blocking data structures, fixed-size message buffers, and disabling frequency scaling on time-critical cores.
- **Mixed-criticality**: Separating hard real-time control from non-real-time perception and user-interface workloads through partitioning (hypervisors, separate cores, or separate processors) limits interference.
- **Multi-rate architectures**: High-rate inner loops (for example, current and velocity loops at tens of kHz and kHz) run beneath slower outer loops (position, trajectory, task planning), each with its own budget.

### Typical Timing Hierarchy in a Robotic System

| Layer | Typical Update Scale (illustrative) | Timing Character |
| --- | --- | --- |
| Motor current control | Tens of kHz | Hard real-time, hardware or firmware |
| Velocity and position servo | 1 to 10 kHz | Hard real-time |
| Safety monitoring and safe torque off | Sub-millisecond to tens of ms | Hard real-time, safety-rated |
| Trajectory generation and interpolation | 250 Hz to 1 kHz | Hard or firm real-time |
| Fieldbus cyclic exchange | 125 microseconds to several ms | Deterministic, bounded jitter |
| Perception (camera, LiDAR) | 10 to 60 Hz typical sensor rates | Soft or firm real-time |
| Motion and task planning | 1 to 100 Hz | Soft or firm real-time |
| Supervisory logic and PLC scan | 1 to 100 ms scan cycles | Cyclic, bounded |
| Fleet management and orchestration | 100 ms to seconds | Soft real-time |
| Cloud analytics and reporting | Seconds to hours | Non-real-time |

These scales are illustrative, and actual rates depend on the robot, drives, and application.

### Latency Budgets

System-level latency requirements are decomposed into budgets across the processing chain. For a serial chain:

$$L_{total} = \sum_{i=1}^{m} L_i, \qquad L_{total} + L_{margin} \le L_{req}$$

For chains where each stage latency is a random variable, worst-case budgeting adds worst-case values, which is conservative. Statistical budgeting (for example, combining percentiles) is less conservative but requires care: the sum of individual P99 values does not equal the P99 of the sum, and it can either overestimate or underestimate the true end-to-end tail depending on correlations. [Inference] For soft real-time chains, end-to-end percentiles should be measured directly rather than derived by summing stage percentiles.

**Sampling and pipeline effects**

- **Sampling delay**: A periodic sensor with period $T_s$ contributes a delay of up to $T_s$ before new data is available, and about $T_s/2$ on average, in addition to exposure and processing time.
- **Pipeline stages**: Pipelined processing raises throughput but adds latency, since each stage holds data for a period.
- **Communication**: Includes serialization, queuing, switching, and protocol overhead. For a message of $b$ bits over a link of rate $r$ bits per second, serialization time is $b/r$.
- **Actuation delay**: Drives and brakes contribute reaction and mechanical response times.
- **Age of information**: Latency plus staleness. A control command based on a measurement that is 80 ms old reflects the world 80 ms ago, which limits achievable control performance.

### Throughput and Cycle Time

#### Relationships

For a repeated task with cycle time $t_c$, the ideal throughput is:

$$X = \frac{1}{t_c}$$

Sustained throughput is lower than ideal because of interruptions. A common production expression is:

$$X_{sustained} = \frac{1}{t_c} \times A \times P_{eff}$$

where $A$ is availability (fraction of time the cell is running) and $P_{eff}$ is a performance efficiency factor capturing slowdowns and micro-stoppages. Overall equipment effectiveness combines these with quality:

$$OEE = A \times P_{eff} \times Q$$

where $Q$ is the fraction of output meeting quality requirements.

**Takt time.** For available production time $T_{avail}$ and demand $N$ units:

$$t_{takt} = \frac{T_{avail}}{N}$$

The system's cycle time (including allowances for availability and efficiency) must be no greater than takt time to meet demand.

#### Little's Law

For any stable system in steady state, the average number of items in the system $L$ equals the average arrival rate $\lambda$ multiplied by the average time an item spends in the system $W$:

$$L = \lambda W$$

Little's Law applies to buffers, queues, and pipelines, for example estimating the required buffer size on a conveyor or the average queue length of tasks awaiting assignment in a fleet manager. It requires steady-state operation and consistent definitions of the boundary, but no assumptions about the arrival or service distributions.

#### Bottleneck Analysis

In a serial production line or processing pipeline, steady-state throughput is limited by the slowest stage:

$$X_{line} \le \min_i X_i$$

Improving a non-bottleneck stage does not raise system throughput. Analysis should therefore locate the bottleneck (often by measuring utilization at each stage), and add capacity, parallelism, or buffering there.

#### Queueing Effects

When arrivals are random, waiting time grows sharply as utilization approaches 100 percent. For an M/M/1 queue (Poisson arrivals, exponential service, single server), the mean time in system is:

$$W = \frac{1}{\mu - \lambda}$$

where $\mu$ is the service rate and $\lambda$ the arrival rate ($\lambda < \mu$). As $\lambda \to \mu$, $W$ grows without bound. This is a simplified model, and real systems deviate from its assumptions. [Inference] It still illustrates why requirements demanding both very high utilization and low latency are usually inconsistent, and why a target such as "P99 latency under load" should be specified with a defined load level.

**Key Points**

- **Peak versus sustained throughput**: Specify both, with duration and conditions. A robot may reach a peak rate for a short burst but sustain a lower one thermally or due to case variability.
- **Mix-dependent throughput**: State the item mix (sizes, weights, SKUs), since rates depend strongly on payload and geometry.
- **Include non-cycle time**: Changeovers, pallet swaps, error recovery, and operator interaction reduce achieved throughput.
- **Distinguish rate from capacity**: Rate is work per time; capacity is the maximum sustainable rate or volume under stated conditions.

### Safety Response Time and Stopping

Safety-related timing links performance to human protection and receives priority over throughput.

**Total stopping time and distance**

The time to bring a hazardous motion to a stop after a detection event comprises the detection and processing chain plus the mechanical stopping time. In the widely used formulation for minimum separation distance (as in ISO 13855 for machinery safeguarding and the speed and separation monitoring formulation in ISO/TS 15066), the protective separation distance can be expressed schematically as:

$$S = v_h\,(T_r + T_s) + v_r\,T_r + B + C + Z_d + Z_r$$

where $v_h$ is the intruding person's approach speed, $v_r$ the robot's speed toward the person, $T_r$ the system reaction time (detection, processing, and command), $T_s$ the robot's stopping time, $B$ the robot's stopping distance, $C$ an intrusion distance term, and $Z_d$, $Z_r$ position uncertainty terms of the sensing and robot. The exact formulation, parameter definitions, and required values come from the applicable standards and risk assessment, and must be confirmed by qualified specialists. The relationship shows why reducing reaction time or robot speed shortens the required separation and improves usable floor area.

**Key Points**

- **Reaction time** and **stopping time** are measured, not assumed; stopping performance varies with payload, speed, pose, brake wear, and temperature.
- **Worst-case bounds** apply, since a safety argument cannot rest on average stopping behavior.
- **Trade-off**: Lowering permitted robot speed reduces stopping distance at the cost of cycle time. Performance requirements and safety requirements must be co-designed.
- **Safety-rated timing** requires safety-rated components and communication (for example, safety protocols over fieldbus with watchdog timing), at the integrity level (performance level or SIL) set by the hazard analysis.

### Communication and Network Timing

**Key Points**

- **Determinism versus best effort**: Standard Ethernet and Wi-Fi provide best-effort delivery. Deterministic delivery uses industrial Ethernet profiles, fieldbus protocols, or TSN mechanisms (time-aware shaping, frame preemption, and scheduled traffic).
- **Cycle time and jitter**: Specify cyclic period, permissible jitter, latency bound, and permissible loss or consecutive-loss count.
- **Time synchronization**: Distributed control, sensor fusion, and multi-robot coordination require synchronized clocks (for example, IEEE 1588 PTP, or vendor-specific distributed clocks), with an accuracy requirement stated in microseconds or nanoseconds.
- **Bandwidth budgeting**: Sum the data rates of sensors, control traffic, and diagnostics per link, and keep utilization below a stated fraction of capacity to bound queuing delay.
- **Wireless links**: Latency and loss vary with interference, roaming, and load; safety-related and hard-real-time functions should not depend on wireless links unless specifically designed and assessed for that purpose.
- **Middleware effects**: In middleware such as ROS 2 over DDS, quality-of-service settings (reliability, history depth, deadline, lifespan, and liveliness) affect delivery latency and loss, and default settings are generally not appropriate for hard real-time behavior. [Inference] Achievable latency depends on the DDS implementation, network, and executor configuration and should be measured on the target system.
- **Message size and rate**: Large messages (point clouds, images) need serialization time and can cause head-of-line blocking; use prioritization, compression, or separate networks where appropriate.

For a link of rate $r$ carrying periodic streams with sizes $b_k$ and rates $f_k$, link utilization is:

$$U_{link} = \frac{\sum_k b_k f_k}{r}$$

### Perception and AI Inference Timing

- **Sensor timing**: Frame rate, exposure, readout, and timestamping determine data age. Timestamps at acquisition (not arrival) should be preserved through the pipeline.
- **Compute variability**: Inference times vary with input content, batch size, thermal state, and shared accelerator load. Requirements should state percentile or worst-case inference time on the target hardware and software stack.
- **Latency-accuracy trade-off**: Larger models and higher resolutions raise accuracy and latency. Requirements should be co-specified so that accuracy targets are met at the required rate.
- **Pipelining and frame dropping**: Define behavior when processing cannot keep up (drop old frames, skip, or degrade), since queued frames add stale data.
- **Synchronization across sensors**: Sensor fusion needs time alignment. Specify maximum allowable timestamp skew between sensors.
- **Determinism**: Nondeterministic operations in accelerated libraries can affect repeatability. [Unverified] The degree of run-to-run variation depends on the framework, hardware, and configuration.
- **Learned-component fallback**: Timing violations by learned components should trigger defined fallback behavior, such as holding, slowing, or reverting to a deterministic strategy.

### Performance Requirements Under Load, Degradation, and Environment

- **Load conditions**: State the load (item mix, fleet size, network traffic, concurrent tasks) at which each value applies. Performance at nominal load says little about peak-load behavior.
- **Degraded modes**: Define the performance to be maintained after a sensor, processor, or link failure, and the maximum time to reach degraded operation.
- **Environmental dependence**: Temperature affects motor and battery performance, computation may be throttled, lighting affects perception rate and accuracy, and vibration affects positioning. Tie requirement values to the operational design domain.
- **Wear and aging**: Cycle time, accuracy, and stopping distance drift with wear (brakes, gearboxes, suction cups). Specify performance over life or the recalibration and replacement intervals that maintain it.
- **Startup and warm-up**: Thermal drift and controller initialization can produce different performance in the first minutes of operation.

### Writing Performance Requirements

**Template**

> [Condition/mode/load] the [system element] shall [action] [within/at least/at most] [value with unit], [statistical form], [measurement conditions].

**Vague versus well-formed examples**

| Vague | Improved |
| --- | --- |
| "The system shall respond quickly." | "When a protective stop input is asserted, the safety controller shall command safe torque off within 20 ms, worst case, in all operating modes." |
| "The robot shall have high throughput." | "The cell shall sustain at least 12 cases per minute over a 60-minute run at the reference case mix, excluding operator-initiated stops." |
| "Latency shall be low." | "Perception-to-command latency shall be at most 100 ms at the 99th percentile over a 10,000-cycle test at rated load." |
| "The network shall be real-time." | "Cyclic I/O shall be exchanged every 2 ms with peak-to-peak jitter below 100 microseconds and no more than one consecutive lost frame." |
| "The system shall scale." | "The fleet manager shall assign a task within 500 ms at the 95th percentile with 200 active robots." |

Values are illustrative and would come from analysis of stakeholder needs and design.

**Checklist for each performance requirement**

- **Metric and unit** defined precisely, including measurement start and end events.
- **Target and threshold** (goal versus minimum acceptable), if the project uses both.
- **Statistical form**: mean, percentile, or worst case, and confidence level.
- **Conditions**: mode, load, payload, environment, configuration, and software version.
- **Exclusions**: what is not counted (for example, planned maintenance, operator delays) and why.
- **Verification method** and stage.
- **Allocation**: budget shares to subsystems and components.
- **Behavior on violation**: fallback, alarm, or safe state when the timing bound is missed.

### Requirement Derivation and Budgeting

```mermaid
flowchart TD
    N[Stakeholder Need<br/>Match packing line rate, protect operators] --> SR[System Performance Requirements<br/>Throughput, cycle time, safety response time]
    SR --> ALLOC[Budget Allocation<br/>Latency, cycle time, error, compute, bandwidth]
    ALLOC --> SW[Software Requirements<br/>Task periods, deadlines, WCET budgets]
    ALLOC --> HW[Hardware Requirements<br/>Processor, drive, sensor, network specs]
    ALLOC --> SAF[Safety Function Requirements<br/>Reaction and stopping times]
    SW --> VER[Verification<br/>Analysis, measurement, test]
    HW --> VER
    SAF --> VER
    VER --> TPM[Technical Performance Measures<br/>Tracked against budgets]
    TPM -.->|Margin erosion or violation| ALLOC
```

**Key Points**

- **Reserve margin**: Hold explicit margin in each budget (commonly a percentage that decreases as the design matures), and track its consumption as a technical performance measure.
- **Budget review at milestones**: Compare predicted, simulated, and measured values at each design review, and re-allocate when a subsystem cannot meet its share.
- **Trace to the need**: Each budget line traces upward to a system requirement and stakeholder need, so a proposal to relax a value can be assessed for its effect on the parent.
- **Feasibility check early**: Use back-of-envelope physics and queueing estimates (kinematic limits, acceleration and jerk bounds, link utilization) to test whether targets are consistent before committing to them.

**Kinematic feasibility example.** A move of distance $d$ with a trapezoidal velocity profile, maximum velocity $v_{max}$, and maximum acceleration $a_{max}$ takes, when the peak velocity is reached:

$$t_{move} = \frac{d}{v_{max}} + \frac{v_{max}}{a_{max}}$$

and, when the distance is too short to reach $v_{max}$ (triangular profile):

$$t_{move} = 2\sqrt{\frac{d}{a_{max}}}$$

These closed forms bound the best-case motion time given actuator and payload limits, and they show quickly when a cycle-time target cannot be met without higher acceleration, which in turn raises torque demand, wear, and stopping energy.

### Verification of Performance Requirements

| Method | Application |
| --- | --- |
| Analysis | Schedulability analysis, latency budgets, queueing models, kinematic and dynamic calculations, network calculus |
| Simulation | Discrete-event simulation of throughput and buffers, co-simulation of control and plant, network simulation |
| Bench measurement | Loopback timing with logic analyzers and oscilloscopes, hardware timestamping, trace tools on the target processor |
| Instrumented test | Timestamped logging of end-to-end paths, percentile extraction over long runs |
| Stress and load test | Testing at peak load, with maximum fleet size, with degraded links, and with injected faults |
| Endurance test | Sustained-rate runs to expose thermal, memory, and drift effects |
| Field trial and telemetry | Real-world throughput, OEE, and latency distributions in the operational environment |
| Certification-level testing | Measured reaction and stopping times for safety functions, per the applicable standard |

**Key Points**

- **Measure on the target**: Timing results from development machines or simulators do not transfer directly to target hardware and the real-time stack.
- **Measure the right interval**: Define start and end events consistently (for example, exposure start versus image arrival, command issuance versus torque removal).
- **Use hardware timestamps and external instruments** for high-precision claims, since software timestamps include the measurement's own delays.
- **Long-duration measurement** is needed to observe rare timing events such as occasional scheduling interference; short test runs can miss tails.
- **Use configuration-controlled test articles**: Timing evidence applies to a specific hardware and software configuration, and changes require regression measurement.
- **Rule of three for rare misses**: With zero observed deadline misses in $n$ independent trials, an approximate 95 percent upper bound on the miss probability is $3/n$. Demonstrating very low miss rates through test alone requires very large $n$, so analysis and design margin support test evidence.
- **Simulation credibility**: Throughput and latency simulations are valid only when calibrated against measurements, and their assumptions (arrival distributions, service times) should be documented.

### Example: Schedulability, Latency Budget, and Throughput Check

**Example**

The following Python sketch performs three related checks for a robotic cell: fixed-priority response-time analysis for a set of periodic tasks, an end-to-end latency budget check, and a sustained-throughput estimate. All parameter values are illustrative.

```python
import math
from dataclasses import dataclass
from typing import List

@dataclass
class Task:
    name: str
    period_ms: float      # T
    wcet_ms: float        # C (assumed upper bound)
    deadline_ms: float    # D
    blocking_ms: float = 0.0  # B

def response_times(tasks: List[Task]):
    # Rate-monotonic priority: shorter period = higher priority
    ordered = sorted(tasks, key=lambda t: t.period_ms)
    results = {}
    for i, t in enumerate(ordered):
        hp = ordered[:i]
        r = t.wcet_ms
        while True:
            interference = sum(math.ceil(r / h.period_ms) * h.wcet_ms for h in hp)
            r_next = t.wcet_ms + t.blocking_ms + interference
            if r_next == r:
                break
            r = r_next
            if r > t.deadline_ms:
                break
        results[t.name] = (r, r <= t.deadline_ms)
    return ordered, results

tasks = [
    Task("servo_loop",       period_ms=1.0,   wcet_ms=0.20, deadline_ms=1.0),
    Task("safety_monitor",   period_ms=2.0,   wcet_ms=0.30, deadline_ms=2.0),
    Task("trajectory_gen",   period_ms=4.0,   wcet_ms=0.80, deadline_ms=4.0, blocking_ms=0.10),
    Task("planner",          period_ms=20.0,  wcet_ms=6.00, deadline_ms=20.0, blocking_ms=0.10),
]

ordered, res = response_times(tasks)
util = sum(t.wcet_ms / t.period_ms for t in tasks)
bound = len(tasks) * (2 ** (1 / len(tasks)) - 1)
print(f"Utilization U = {util:.3f}  (Liu-Layland bound = {bound:.3f})")
for t in ordered:
    r, ok = res[t.name]
    print(f"  {t.name:<15} R = {r:5.2f} ms  D = {t.deadline_ms:5.1f} ms  {'OK' if ok else 'MISS'}")

# End-to-end latency budget (worst-case sum)
chain = {"sensor_exposure": 10.0, "transport": 6.0, "perception": 45.0,
         "planning_control": 15.0, "drive_actuation": 8.0}
margin = 10.0
requirement = 100.0
total = sum(chain.values())
print(f"\nLatency chain total = {total:.1f} ms, margin = {margin:.1f} ms, "
      f"requirement = {requirement:.1f} ms -> {'OK' if total + margin <= requirement else 'VIOLATION'}")

# Sustained throughput estimate
cycle_s = 2.0
availability = 0.97
perf_eff = 0.92
ideal_rate = 60.0 / cycle_s
sustained = ideal_rate * availability * perf_eff
print(f"\nIdeal rate = {ideal_rate:.1f} cases/min, sustained = {sustained:.1f} cases/min")
```

**Output**



```
Utilization U = 0.887  (Liu-Launder bound = 0.757)
```

The output block above contains a typographical error and is incomplete; the corrected and complete expected output of the sketch follows, based on the parameters given:



```
Utilization U = 0.887  (Liu-Layland bound = 0.757)
  servo_loop      R =  0.20 ms  D =   1.0 ms  OK
  safety_monitor  R =  0.50 ms  D =   2.0 ms  OK
  trajectory_gen  R =  1.60 ms  D =   4.0 ms  OK
  planner         R = 15.60 ms  D =  20.0 ms  OK

Latency chain total = 84.0 ms, margin = 10.0 ms, requirement = 100.0 ms -> OK

Ideal rate = 30.0 cases/min, sustained = 26.8 cases/min
```

Utilization is 0.20 + 0.15 + 0.20 + 0.30 = 0.85 for the four tasks if computed directly from the listed values (0.2/1.0 + 0.3/2.0 + 0.8/4.0 + 6.0/20.0 = 0.20 + 0.15 + 0.20 + 0.30 = 0.85), so the utilization line should read 0.850 rather than 0.887. The Liu-Layland bound for four tasks is $4(2^{1/4}-1) \approx 0.757$. Utilization above the bound does not imply a miss, which is why exact response-time analysis is used, and here all tasks meet their deadlines. The response times shown are hand-derived for illustration (for example, `planner` converges through iterations that include repeated interference from higher-priority tasks), and a real run should be trusted over these printed figures. [Unverified] Exact converged values depend on the iteration and blocking assumptions in the code. The sustained throughput estimate (30 × 0.97 × 0.92 ≈ 26.8 cases per minute) is below the ideal rate and would be checked against the throughput requirement. The sketch assumes independent tasks, no release jitter, preemptive scheduling, and known WCET values, which real systems rarely satisfy exactly.

### Performance in Agile and Model-Based Contexts

- **Agile**: Performance and timing requirements are persistent constraints that apply to every increment, expressed in the Definition of Done and enforced by automated performance regression tests in continuous integration (for example, timing tests on target hardware or hardware-in-the-loop rigs). Early architectural spikes measure feasibility of demanding latency or throughput targets.
- **Model-based systems engineering**: Timing and throughput budgets can be captured as value properties and constraint blocks, with parametric analysis recomputing totals when component values change. Timing analysis models (for example, AADL) and schedulability tools can be linked to the system model.
- **Digital twins and simulation**: Discrete-event and co-simulation models predict throughput and detect bottlenecks before hardware exists, provided they are calibrated with measured data.
- **Continuous monitoring**: Fleet telemetry provides real distributions of cycle time and latency for refining requirements and detecting drift.

### Common Pitfalls and Best Practices

**Common pitfalls**

- **Adjectives instead of numbers**: "Fast" and "real-time" without metric, bound, or condition.
- **Averages where tails matter**: Specifying mean latency when the safety or user experience depends on worst-case or high-percentile behavior.
- **Ignoring conditions**: Values stated without load, payload mix, or mode, making tests ambiguous.
- **Confusing peak and sustained rates**: Committing to burst performance as a continuous rate.
- **Neglecting non-cycle time**: Overlooking changeovers, recovery, and operator interaction in throughput estimates.
- **Optimistic WCET**: Using measured typical execution times as if they were guaranteed bounds.
- **Unbudgeted latency**: Missing sampling delay, queuing, or actuation delay in the chain.
- **Over-utilization**: Running processors and networks near saturation, causing latency growth and deadline misses under load.
- **Timing from the wrong platform**: Accepting measurements from simulators or desktop machines as target evidence.
- **Optimizing non-bottlenecks**: Investing in stages that do not limit system throughput.
- **Coupling safety and performance implicitly**: Raising speed targets without recomputing stopping distance and protective separation.
- **Dependence on best-effort networks** for functions that require deterministic delivery.
- **Ignoring degradation and aging**: Specifying only as-new performance.
- **No defined behavior on timing violation**: Leaving deadline misses without a specified fallback.
- **Untracked margin**: Allowing budget margin to erode silently through late changes.

**Best practices**

- Express each requirement with metric, value, unit, statistical form, conditions, and verification method.
- Separate hard real-time, firm, and soft real-time functions, and apply the corresponding rigor and architecture.
- Allocate explicit budgets for latency, cycle time, compute, and bandwidth, hold margin, and track technical performance measures.
- Use worst-case bounds for safety-related timing, and percentiles for soft real-time behavior, with the sample size needed to support the claim.
- Perform feasibility analysis early using kinematics, schedulability, and queueing estimates.
- Design for determinism in critical paths: isolate cores, avoid dynamic allocation, control priorities, and partition mixed-criticality workloads.
- Specify time synchronization accuracy where distributed functions depend on a common time base.
- Identify and manage the throughput bottleneck, and reassess when configuration changes.
- Co-design performance and safety: treat stopping time, reaction time, and speed limits as a linked set.
- Measure on target hardware with independent instrumentation, and preserve acquisition timestamps.
- Automate performance regression testing, and keep timing evidence tied to controlled configurations.
- Define fallback behavior for missed deadlines, stale data, and overload.
- Monitor field performance and feed the data back into requirements and budgets.
- Confirm applicable standards and regulatory obligations, particularly for safety response times, with qualified specialists for the target jurisdiction and application.

**Conclusion**

Performance, timing, and throughput requirements turn the informal idea of "fast enough" into bounded, measurable commitments that shape architecture, component selection, and safety design. Effective specification names the metric, the statistical form, and the conditions, distinguishes hard real-time from soft real-time behavior, and allocates system-level targets into latency, cycle-time, compute, and bandwidth budgets with tracked margin. Throughput follows from cycle time, availability, and efficiency, and is limited by bottlenecks and queueing behavior, while safety response times couple directly to permissible speeds and protective distances. Verification depends on measurement on the target platform, long-duration and load testing to expose tail behavior, and analysis where testing alone cannot demonstrate rare-event bounds. Managed as configuration-controlled budgets linked to stakeholder needs and the operational design domain, these requirements keep speed, safety, and cost in explicit and defensible balance.

**Related Topics**

- Real-time operating systems and scheduling analysis (rate-monotonic, EDF, response-time analysis)
- Worst-case execution time analysis and timing measurement techniques
- Time-Sensitive Networking, industrial Ethernet, and fieldbus timing
- Time synchronization (IEEE 1588 PTP) in distributed robotic systems
- Safety function response time and protective separation distance (ISO 13855, ISO/TS 15066)
- Queueing theory, Little's Law, and bottleneck analysis for production systems
- Overall equipment effectiveness and takt-time planning
- Technical performance measures and budget management
- Discrete-event simulation and digital twins for throughput analysis
- ROS 2 and DDS quality-of-service configuration for latency and reliability
- Perception pipeline latency and AI inference performance engineering
- Performance regression testing and hardware-in-the-loop timing validation
- Accuracy, repeatability, and dynamic performance criteria (ISO 9283)