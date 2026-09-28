## Real-Time Constraints and Determinism

<syllabot_broad_topic/>

### Overview

Real-time constraints and determinism are the properties that distinguish Cyber-Physical Systems (CPS) computation from general-purpose computing: correctness in a CPS depends not only on producing the right output but on producing it within a bounded, predictable time window. A control decision that is logically correct but delivered late can be as harmful as one that is simply wrong, because the physical process being controlled does not wait for the computation to finish.

**Key Points**

- Real-time correctness has two components: logical correctness (right answer) and temporal correctness (delivered on time).
- Determinism refers to the predictability of timing and behavior, not merely the absence of randomness in outputs.
- Real-time systems are classified by the consequence of missing a deadline, not by raw speed.

### Real-Time Does Not Mean "Fast"

A common misconception is that "real-time" implies high speed. In fact, real-time refers to **predictable, bounded response time relative to the physical process's requirements** — which may be microseconds (power electronics switching), milliseconds (motor control), or minutes (large thermal or chemical processes). A system that responds in 10 minutes, reliably and within a specified deadline every time, is real-time if the physical process tolerates that timescale; a system that responds in 10 milliseconds most of the time but occasionally takes 500 ms is not real-time if the process requires consistent sub-20ms response.

### Classification of Real-Time Systems

Real-time systems are conventionally classified by the severity of consequence when a deadline is missed:

| Class | Definition | Example |
| --- | --- | --- |
| Hard Real-Time | Missing a deadline constitutes total system failure, potentially catastrophic | Automotive airbag deployment controller, aircraft flight control surface actuation |
| Firm Real-Time | Missing a deadline renders that particular result useless, but the system continues operating | A single dropped video frame in a machine-vision inspection line |
| Soft Real-Time | Missing a deadline degrades quality of service but does not cause failure | Non-critical telemetry logging to a dashboard |

**[Inference]** This three-tier classification (hard/firm/soft) is a widely taught convention in real-time systems literature, though exact terminology and boundary definitions vary somewhat between textbooks and industry standards.

### Determinism: Timing and Behavioral

Determinism in CPS computation has two related but distinct meanings:

**1. Temporal determinism** — the guarantee that a computation completes within a known, bounded time (worst-case execution time, or WCET), regardless of input data or system load. This is what enables a system to be certified as meeting hard real-time deadlines.

**2. Behavioral determinism** — the guarantee that, given the same inputs and initial state, the system always produces the same output. This is important for verification, testing, and reproducibility, but is a separate property from timing determinism; a system can be behaviorally deterministic yet have highly variable execution time (e.g., due to cache effects or branch prediction), and vice versa.

$$\text{WCET} = \max_{\text{all execution paths, all inputs}} \big(\text{execution time of program } P\big)$$

Formal WCET analysis — used in safety-certified CPS such as avionics — computes this bound through static analysis of the program's control flow and the target processor's timing model, explicitly accounting for worst-case cache misses, pipeline stalls, and interrupt latency, rather than relying on empirical timing measurements alone.

### Sources of Non-Determinism in Computing Platforms

Modern general-purpose computing hardware and software stacks introduce several sources of timing variability that must be controlled or bounded in real-time CPS design:

- **CPU caching and pipelining:** Cache hits/misses and branch mispredictions cause instruction execution time to vary depending on prior execution history.
- **Operating system scheduling:** Preemption by higher-priority tasks, interrupt handling, and non-deterministic scheduler behavior in general-purpose OSes (e.g., standard Linux) introduce jitter.
- **Dynamic memory allocation:** Garbage collection (in managed-runtime languages) and heap fragmentation introduce unpredictable pauses.
- **Network communication:** Variable queuing delay, retransmissions, and congestion in shared networks introduce jitter in networked CPS.

### Engineering Approaches to Achieving Determinism

**Real-Time Operating Systems (RTOS):** Unlike general-purpose operating systems, an RTOS (e.g., FreeRTOS, VxWorks, QNX) is designed around priority-based preemptive scheduling with bounded worst-case scheduling latency, enabling schedulability analysis to formally guarantee that all tasks meet their deadlines under specified load conditions.

**Rate-Monotonic Scheduling (RMS):** A classical fixed-priority scheduling algorithm in which tasks with shorter periods are assigned higher priority. For a set of $n$ independent periodic tasks with utilization $U = \sum_{i=1}^n \frac{C_i}{T_i}$ (where $C_i$ is worst-case execution time and $T_i$ is period), the Liu and Layland (1973) schedulability bound states that all deadlines are guaranteed to be met if:

$$U \leq n\left(2^{1/n} - 1\right)$$

This bound approaches $\ln 2 \approx 0.693$ as $n \to \infty$, meaning total CPU utilization under 69.3% guarantees schedulability under standard RMS assumptions (independent tasks, deadlines equal to periods).

**Deterministic networking:** Protocols such as Time-Sensitive Networking (TSN, an IEEE 802.1 standard set) and EtherCAT provide bounded, predictable latency over Ethernet by using time-synchronized transmission schedules, in contrast to standard best-effort Ethernet.

**Static memory allocation:** Avoiding dynamic (heap) allocation during real-time operation in favor of pre-allocated, fixed-size memory pools eliminates allocation-time variability and fragmentation-related pauses.

### Timing Diagram: Deadline Compliance

```mermaid
gantt
    title Task Execution Relative to Deadline (Hard Real-Time)
    dateFormat X
    axisFormat %L ms
    section Compliant Cycle
    Sensing        :0, 2
    Computation    :2, 6
    Actuation      :6, 8
    Deadline       :milestone, 10, 0
    section Missed Cycle (Failure)
    Sensing        :20, 22
    Computation    :22, 30
    Actuation      :30, 33
    Deadline       :milestone, 30, 0
```

### Example: Automotive Airbag Controller

An airbag deployment controller must detect a collision (via accelerometer data), determine deployment necessity, and fire the pyrotechnic actuator within a strict deadline — typically on the order of tens of milliseconds from crash onset — because delayed deployment provides no occupant protection benefit and may even increase injury risk. This is a textbook hard real-time system: the WCET of the collision-detection algorithm must be formally bounded and verified against the deadline under worst-case processor load, and the system is typically implemented on a dedicated microcontroller running a certified RTOS rather than a general-purpose operating system, specifically to eliminate the scheduling non-determinism described above.

By contrast, a factory floor dashboard that logs machine temperature to a cloud database every second is a soft real-time system: an occasional delayed or dropped log entry degrades data completeness but does not endanger the process or equipment.

### Verification of Real-Time Properties

Because real-time correctness cannot be established through testing alone (testing can reveal deadline violations but cannot prove their absence across all possible execution paths and inputs), safety-critical CPS rely on formal timing analysis techniques including:

- Static WCET analysis tools that model processor microarchitecture
- Schedulability analysis (e.g., response-time analysis for fixed-priority preemptive scheduling)
- Formal verification via timed automata, which extend standard automata with clock variables to model and verify timing constraints

**[Unverified]** The specific certification standards required (e.g., DO-178C for avionics, ISO 26262 for automotive) vary by industry and jurisdiction; readers implementing safety-critical real-time CPS should consult the applicable domain-specific standard rather than relying on general real-time systems theory alone.

**Related Topics**

- Real-time operating system (RTOS) architecture and scheduling algorithms
- Worst-case execution time (WCET) static analysis techniques
- Time-Sensitive Networking (TSN) and deterministic industrial Ethernet
- Timed automata and formal verification of timing properties
- Safety certification standards for real-time CPS (DO-178C, ISO 26262, IEC 61508)