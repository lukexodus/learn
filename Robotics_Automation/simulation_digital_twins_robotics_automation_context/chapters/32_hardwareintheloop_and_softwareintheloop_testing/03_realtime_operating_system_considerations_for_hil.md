## Real-time operating system considerations for HIL


### Conceptual Foundations

A real-time operating system (RTOS) is the software foundation on which a hardware-in-the-loop rig's plant simulation and I/O scheduling execute, and its selection and configuration directly determine whether the rig can deliver the deadline guarantees that HIL testing fundamentally depends on. The defining property required is **determinism**, not raw throughput: a HIL rig's plant simulation does not need to compute a timestep update as *fast as possible* in the average case, it needs to complete that computation and deliver the resulting sensor signals within a **fixed, guaranteed deadline, every single cycle, with bounded worst-case jitter** — a fundamentally different performance objective than the throughput-oriented scheduling goals of a general-purpose operating system.

This distinction matters because a standard, non-real-time operating system kernel exhibits **high jitter**: a task might respond very quickly at one moment and very slowly at another, for instance when the kernel is executing some other resource-intensive operation that cannot be preempted — and that variability, however small on average, is precisely what corrupts HIL test validity, since a target controller under test will react to a late or jittery sensor sample as if it reflects genuine plant behavior, potentially triggering real watchdog trips or fault responses that have nothing to do with the actual system under test.

### RTOS Categories Relevant to HIL

**Linux PREEMPT_RT.** A set of modifications applied to the standard Linux kernel that eliminate major blocking sources — removing the prolonged, non-preemptible blocking points within the mainline kernel so that the time a high-priority task can be blocked at any given moment becomes short and consistent, substantially reducing jitter and making high-priority task execution highly predictable rather than subject to occasional large delay spikes. PREEMPT_RT retains a single kernel (unlike dual-kernel approaches below), modifying the existing Linux scheduler and locking primitives rather than introducing a separate real-time execution path, which gives it the practical advantage of full compatibility with the broad Linux driver and software ecosystem at the cost of somewhat higher achievable worst-case latency than dual-kernel or dedicated RTOS approaches.

**Xenomai.** Employs a **dual-kernel architecture**, introducing a dedicated real-time core (a co-kernel) that runs alongside the standard Linux kernel within the same system. All tasks with real-time requirements are handled by this co-kernel at higher priority, effectively bypassing the standard Linux scheduler entirely; the co-kernel intercepts interrupt requests at a priority level superior to Linux and performs its own real-time scheduling, ensuring the standard Linux kernel cannot preempt or interfere with real-time task execution. This architecture typically achieves tighter worst-case latency guarantees than PREEMPT_RT, at the cost of a more specialized development and driver-porting model, since real-time tasks must be written against the co-kernel's API rather than standard Linux APIs.

**QNX.** A commercial, microkernel-based RTOS widely used in safety- and timing-critical embedded and industrial contexts, offering strong isolation between system components and well-established real-time scheduling guarantees, commonly cited alongside VxWorks and Linux PREEMPT-RT as a standard RTOS choice for HIL and embedded real-time development.

**VxWorks.** A commercial RTOS with long-standing use in aerospace, defense, and industrial real-time systems, including demonstrated use as the operating-system foundation for dedicated HIL simulation platforms — one published architecture describes a VxWorks-based HIL system employing **heterogeneous quad-core task scheduling**, in which the system management layer, model computation layer, simulation monitoring layer, and hardware interface layer are each assigned to dedicated CPU cores, combined with register-level GPIO programming to improve both simulation timeliness and result accuracy — illustrating a common HIL RTOS pattern of statically partitioning distinct rig responsibilities across separate cores rather than relying on a single core's scheduler to interleave all of them.

**RTEMS, FreeRTOS, Zephyr.** Lighter-weight RTOS options more commonly associated with resource-constrained embedded targets (the device under test itself) than with the real-time simulator side of a HIL rig, but relevant when the DUT's own embedded software runs on one of these platforms, since HIL rig design must account for the DUT's specific RTOS timing characteristics as part of validating realistic hardware/software integration behavior.

### Latency and Precision Requirements by Application

Different robotic HIL application classes carry substantially different real-time precision requirements, and RTOS/architecture selection should be matched to the specific application's latency tolerance rather than defaulting to the most aggressive available option:

| Application Class | Precision Requirement | Typical Max Latency | Common Solution |
| --- | --- | --- | --- |
| General automation / non-motion I/O | Low | Under ~500 µs | Linux PREEMPT-RT |
| AMR/AGV platforms, joint control, general robot motion control | Medium | ~125–500 µs | Linux PREEMPT-RT |
| Advanced multi-axis motion control (multi-axis servo, CNC-class pick-and-place) | High | ~10–125 µs | Xenomai (sub-100 µs) or strictly tuned/hardware-assisted PREEMPT-RT |

Humanoid robots and robotic arms are explicitly identified as a typical real-time OS application class alongside industrial motion control (EtherCAT-based) systems and AMR/AGV platforms, reflecting that contemporary HIL rig design for legged and manipulator robotics generally falls into the medium-to-high precision tiers in this table rather than the lower-precision general-automation tier, given the tight joint-control loop bandwidths typical of dynamic locomotion and manipulation.

### RTOS Selection and Timing Architecture

```mermaid
flowchart TD
    A[Identify Control Loop Rate and Latency Tolerance] --> B{Precision Tier Required}
    B -->|Low: under 500us| C[Linux PREEMPT-RT - Single Kernel]
    B -->|Medium: 125-500us| C
    B -->|High: 10-125us| D{Architecture Choice}
    D --> E[Xenomai - Dual Kernel Co-Kernel]
    D --> F[Strictly Tuned Hardware-Assisted PREEMPT-RT]
    C --> G[Configure Kernel: Remove Blocking Sources, Priority Inheritance]
    E --> H[Real-Time Tasks via Co-Kernel API, Bypass Linux Scheduler]
    F --> G
    G --> I[Multi-Core Task Partitioning]
    H --> I
    I --> J[System Management Core]
    I --> K[Model Computation Core]
    I --> L[Simulation Monitoring Core]
    I --> M[Hardware Interface / GPIO Core]
    J --> N[Deploy and Validate Timing Budget on Rig]
    K --> N
    L --> N
    M --> N
    N --> O{Deadline Met with Sufficient Margin?}
    O -->|No| P[Reduce Model Complexity, Add FPGA Offload, or Escalate Precision Tier]
    P --> D
    O -->|Yes| Q[Rig Timing Validated for Application Class]
```

### Multi-Core Task Partitioning

A recurring architectural pattern in production HIL RTOS design is **statically partitioning distinct rig responsibilities across dedicated CPU cores** rather than relying on a single core's real-time scheduler to interleave all rig functions. The VxWorks-based quad-core pattern described above illustrates the general structure: a system management layer (handling non-time-critical configuration, monitoring UI, and logging), a model computation layer (executing the actual plant dynamics update each real-time cycle), a simulation monitoring layer (collecting and exposing live telemetry without interfering with the time-critical path), and a hardware interface layer (managing I/O signal generation/acquisition, frequently down to register-level GPIO programming for the tightest possible I/O latency) — each isolated onto its own core specifically so that non-time-critical work (logging, monitoring) cannot introduce jitter into the time-critical plant computation and I/O paths.

[Inference] This partitioning approach reflects a general principle in real-time system design that applies beyond any single RTOS: isolating time-critical execution paths from non-time-critical ones — whether via dedicated cores, a dual-kernel co-kernel architecture, or careful priority/locking discipline within a single-kernel PREEMPT-RT system — is the common mechanism by which HIL rigs achieve low jitter, even though the specific implementation mechanism (core affinity, co-kernel, kernel patching) differs considerably between RTOS choices.

### Practical Example — RTOS Timing Configuration Considerations

```c
/* Illustrative structure of real-time task setup considerations for
 * a HIL plant-model execution thread under Linux PREEMPT_RT, showing
 * the categories of configuration that matter for HIL timing
 * determinism -- not a complete or directly runnable implementation. */

#include <sched.h>
#include <pthread.h>

void configure_realtime_plant_thread(pthread_t thread) {
    struct sched_param param;

    /* Use SCHED_FIFO (or SCHED_RR) rather than the default
     * time-sharing scheduler, so the plant computation thread
     * preempts lower-priority work deterministically rather than
     * competing for CPU time on a fairness basis. */
    param.sched_priority = 90;  /* high priority, below only the
                                    most critical rig watchdog task */
    pthread_setschedparam(thread, SCHED_FIFO, &param);

    /* Pin the thread to a dedicated CPU core to avoid migration-
     * induced cache effects and scheduling jitter from other cores'
     * workloads -- mirroring the multi-core partitioning pattern
     * described in production HIL RTOS architectures. */
    cpu_set_t cpuset;
    CPU_ZERO(&cpuset);
    CPU_SET(2, &cpuset);  /* dedicate core 2 to plant computation */
    pthread_setaffinity_np(thread, sizeof(cpu_set_t), &cpuset);

    /* Additional considerations not shown here but required in
     * practice: locking memory pages to prevent page-fault-induced
     * latency spikes (mlockall), pre-touching allocated memory,
     * disabling CPU frequency scaling on the dedicated core, and
     * isolating the core from the general kernel scheduler via
     * boot-time isolcpus configuration. */
}
```

This configuration pattern — real-time scheduling class selection, CPU core pinning, and memory-locking discipline — represents the general category of kernel-level tuning required to achieve deterministic timing on a PREEMPT_RT system specifically; a dual-kernel system such as Xenomai instead requires writing the time-critical logic against the co-kernel's dedicated real-time API rather than tuning the standard Linux scheduler, reflecting the architectural difference between the two approaches rather than a difference in the underlying goal.

### Distributed Timing and Synchronization

Beyond single-node RTOS scheduling, contemporary HIL rig architectures increasingly need to coordinate timing across **multiple distributed components** — a real-time simulator node, distributed telemetry collection, and one or more target devices under test — motivating additional timing-synchronization considerations layered on top of the RTOS's own local scheduling guarantees:

- **Time-synchronized networking (e.g., PTP — Precision Time Protocol)** — provides sub-microsecond-to-microsecond-level clock synchronization across distributed rig nodes, necessary when timing correlation between the plant simulator and a physically separate DUT or telemetry system must be preserved for valid test interpretation.
- **Deterministic field-bus communication layers** — protocols such as CAN, EtherCAT, serial, and MIL-STD-1553 (or comparable field buses in relevant domains) require dedicated deterministic communication-layer implementation, since generic best-effort networking stacks do not provide the timing guarantees a HIL rig's I/O path depends on.
- **Real-time middleware integration** — where the DUT itself communicates via ROS 2 or a DDS-based middleware (e.g., RTI Connext), the HIL rig's own timing architecture must account for that middleware's own latency and jitter characteristics as part of the end-to-end timing budget, rather than treating RTOS-level determinism on the simulator side alone as sufficient.

[Inference] The convergence of skills sought in current real-time/HIL engineering roles — RTOS expertise (QNX, RTEMS, FreeRTOS, VxWorks, Linux PREEMPT-RT) combined explicitly with deterministic field-bus communication, distributed telemetry timing, and real-time middleware familiarity — indicates that production HIL rig timing design is treated as a full-stack real-time systems problem spanning local RTOS scheduling, physical bus-level determinism, and distributed clock synchronization together, rather than RTOS selection alone being sufficient to guarantee rig-level timing validity.

### Common Pitfalls

- **Selecting a precision tier below the application's actual requirement** — using a general-automation-grade RTOS configuration (PREEMPT-RT with modest tuning) for a high-bandwidth multi-axis servo or CNC-class application can silently introduce rig-induced timing violations that get misattributed to the device under test.
- **Treating average-case latency as sufficient evidence of real-time suitability** — HIL timing validity depends on *worst-case* jitter bounds, not average latency; a rig that meets its deadline 99% of the time but occasionally spikes can still corrupt test results on exactly the cycles where DUT behavior is most safety-relevant.
- **Neglecting memory and I/O-path determinism alongside CPU scheduling** — page faults, dynamic memory allocation, and non-deterministic I/O driver behavior can undermine an otherwise well-configured real-time scheduler's guarantees; comprehensive RTOS tuning for HIL must address memory locking and I/O path determinism together with task scheduling priority.
- **Underestimating distributed timing synchronization needs** — as HIL rigs grow to include distributed telemetry, multiple target devices, or networked middleware, local single-node RTOS determinism alone is insufficient without corresponding network-level time synchronization (e.g., PTP) to preserve valid cross-node timing correlation.

[Unverified] Specific latency figures, priority values, and core-partitioning schemes shown here are illustrative of documented patterns rather than universal prescriptions; the correct RTOS choice and tuning configuration for a given HIL rig depends on the specific control loop bandwidth, safety criticality, and available real-time hardware platform, and should be validated empirically against the rig's own measured timing budget as described under HIL rig design and integration.

**Related Topics:**

- Hardware-in-the-loop rig design and integration as the broader context for RTOS selection
- Dual-kernel versus single-kernel real-time architecture trade-offs (Xenomai vs. PREEMPT_RT)
- Time-synchronized networking protocols (PTP) for distributed real-time test systems
- Deterministic field-bus communication layer design (CAN, EtherCAT, MIL-STD-1553)
- Multi-core task partitioning strategies for real-time simulation workloads
- Real-time middleware (ROS 2, DDS) latency characterization within HIL timing budgets