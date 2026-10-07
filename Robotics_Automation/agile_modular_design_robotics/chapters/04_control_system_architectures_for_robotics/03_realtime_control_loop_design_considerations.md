## Real-Time Control Loop Design Considerations


### Overview

A real-time control loop is a control system whose correctness depends not only on producing the correct output, but on producing it within a bounded, predictable time window. In robotics, control loops govern everything from current-level motor commutation to high-level trajectory tracking, and each operates under different timing constraints. Designing these loops correctly is essential for modular systems, where multiple independently-designed modules must each meet their own timing budget while remaining compatible with the timing assumptions of neighboring modules and the shared communication bus.

### Hard vs. Soft Real-Time Constraints

- **Hard real-time**: missing a deadline constitutes a system failure (e.g., a joint torque control loop that fails to update within its period can lead to instability or loss of position control)
- **Soft real-time**: missing a deadline degrades performance but does not cause failure (e.g., a high-level path replanning update arriving slightly late merely delays a course correction)

Design implication: safety-critical low-level control loops (torque/current control, balance stabilization) must be treated as hard real-time, while higher-level planning and perception loops can often tolerate soft real-time behavior.

### Control Loop Rate Hierarchy

Robotic systems typically implement multiple nested control loops at different rates, each layer operating an order of magnitude slower than the one it wraps:

| Loop Type | Typical Rate | Latency Tolerance |
| --- | --- | --- |
| Current/torque control | 1–20 kHz | Microseconds to low milliseconds |
| Joint position/velocity control | 100 Hz–1 kHz | Single-digit milliseconds |
| Trajectory tracking / whole-body control | 100–500 Hz | Milliseconds |
| Local planning / obstacle avoidance | 10–100 Hz | Tens of milliseconds |
| Global planning / task planning | 0.1–10 Hz | Hundreds of milliseconds to seconds |

This nesting exists because the physical dynamics being controlled (electrical, then mechanical, then task-level) have progressively slower natural timescales, and each outer loop only needs to update as fast as the dynamics it governs actually change.

### Key Design Considerations

#### 1. Loop Period and Jitter

- **Period** ($T$) is the nominal time between control updates; **jitter** is the variation in actual period from cycle to cycle
- Excessive jitter degrades control performance even if the average rate is correct, since discrete-time control algorithms (e.g., PID with a fixed assumed $\Delta t$) accumulate error when the actual timestep deviates from the assumed one
- Real-time operating systems (RTOS) or dedicated microcontroller timer interrupts are used to minimize jitter in hard real-time loops, as opposed to general-purpose OS scheduling which can introduce unpredictable delays

#### 2. Sensor-to-Actuator Latency

- Total loop latency includes sensor sampling time, communication transport time, computation time, and actuator command execution time
- $$T_{total} = T_{sense} + T_{comm} + T_{compute} + T_{actuate}$$
- In distributed modular systems, communication transport time ($T_{comm}$) across a shared bus can become a significant or dominant fraction of total loop latency, especially as module count grows and bus contention increases

#### 3. Computational Determinism

- Real-time loops require **bounded worst-case execution time (WCET)**, not just good average-case performance
- Design choices that favor determinism: fixed-size loops, avoiding dynamic memory allocation in the hot path, avoiding unbounded-time operations (e.g., certain search or optimization routines) inside hard real-time loops
- Profiling for worst-case, not typical-case, timing is necessary when validating a hard real-time loop's schedulability

#### 4. Synchronization Across Distributed Loops

- When control is distributed across modules (see distributed control architectures), each module's local loop must remain synchronized closely enough with others to avoid coordination drift
- Time-triggered protocols (e.g., time-synchronized CAN, EtherCAT's distributed clock mechanism) allow multiple physically separate control loops to remain phase-aligned
- Without synchronization, small clock drifts between modules can accumulate into significant coordination errors over time in tightly coupled tasks (e.g., multi-joint coordinated motion)

#### 5. Bus Bandwidth and Scheduling

- The communication bus carrying sensor data and actuator commands must be scheduled so higher-priority (typically faster, safety-critical) traffic is not delayed by lower-priority traffic
- Techniques include priority-based arbitration (native to CAN bus), time-division multiplexing (as in EtherCAT), and dedicating separate physical buses to different criticality classes

### Nested Control Loop Structure (svg_diagram)

```mermaid
flowchart TB
    A[Global Planning - 1 Hz] --> B[Local Planning - 50 Hz]
    B --> C[Trajectory Tracking - 200 Hz]
    C --> D[Joint Position Control - 1 kHz]
    D --> E[Current/Torque Control - 10 kHz]
    E -->|Fast Inner Loop| D
    D -->|Feedback| C
    C -->|Feedback| B
    B -->|Feedback| A
```

**Example**

```plaintext
Joint torque control loop design:
  Target loop rate: 5 kHz -> period T = 200 microseconds
  Sensor read (encoder + current sense): 20 us
  Control computation (PID + commutation): 30 us
  Actuator command write:                 10 us
  Total active time:                       60 us

  Timing margin: 200 - 60 = 140 us
  Worst-case jitter tolerance must stay well below this
  margin to guarantee the loop meets its 200 us deadline
  every cycle.
```

#### Key Points

- Real-time correctness depends on bounded, predictable timing — not merely fast average performance
- Robotic control systems use a nested hierarchy of loop rates matched to the timescale of the dynamics each loop governs
- Jitter, not just average latency, degrades discrete-time control performance and must be explicitly minimized in hard real-time loops
- In distributed modular architectures, communication latency and clock synchronization become first-class design constraints alongside computation time
- Worst-case execution time analysis, not average-case profiling, is the correct basis for validating hard real-time loop schedulability

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using general-purpose OS scheduling for hard real-time loops | Unpredictable jitter, missed deadlines | Use RTOS or dedicated timer interrupts |
| Dynamic memory allocation in control loop | Non-deterministic execution time | Preallocate buffers, avoid heap use in hot path |
| Ignoring bus contention in distributed systems | Increasing latency as modules are added | Priority-based or time-triggered bus arbitration |
| Validating only average-case timing | Rare deadline misses causing instability | Profile and design for worst-case execution time |
| Unsynchronized distributed clocks | Coordination drift in multi-module motion | Time-triggered synchronization protocols |

**Next Steps**

- Real-time operating systems (RTOS) fundamentals: FreeRTOS, RTAI, Xenomai
- PID and state-space control loop implementation details
- EtherCAT and time-triggered bus protocols for synchronized distributed control
- Worst-case execution time (WCET) analysis techniques
- Control loop stability analysis under variable latency and jitter