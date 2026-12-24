## Real Time Operating System Considerations


### Conceptual Overview

A real-time operating system (RTOS) is an operating system whose scheduling guarantees are defined in terms of deadlines rather than average-case throughput: a real-time task is not merely "fast" but "predictably on time," meaning the worst-case execution timing is bounded and known, not just the typical or average case. For embedded robotics, this distinction matters because control loops (motor commands, balance control, safety interlocks) often have hard timing requirements where a late response is as bad as, or worse than, a wrong response — a missed control-loop deadline can mean an unstable joint, a dropped balance correction, or a failed safety interlock.

### Hard, Firm, and Soft Real-Time Classifications

Real-time requirements are not monolithic; different subsystems within the same robot typically have different tolerance for missed deadlines:

| Classification | Deadline Semantics | Robotics Example |
| --- | --- | --- |
| **Hard real-time** | Missing a deadline constitutes total system failure | Motor commutation timing, safety-critical interlocks, balance control loops on legged/humanoid robots |
| **Firm real-time** | An occasional missed deadline is tolerable but the result is then useless/discarded | A single dropped sensor sample in a redundant sensing scheme |
| **Soft real-time** | Missing a deadline degrades quality but does not cause failure | Non-critical logging, UI updates, most perception/planning computation |

**[Inference]** In practice, most robot software stacks are a heterogeneous mix of these three classifications running concurrently — a low-level motor control loop might be hard real-time, sensor fusion firm real-time, and high-level task planning soft real-time — which is precisely why real-time OS considerations in robotics are usually about architecting the system to isolate hard-real-time components from the rest, rather than making the entire software stack uniformly real-time.

### Why General-Purpose Operating Systems Fall Short

A standard general-purpose OS scheduler (such as a stock Linux kernel) optimizes for average throughput and fairness across competing processes, not for bounding worst-case latency for any single process. This creates two specific failure modes relevant to robotics control loops:

- **Scheduling jitter**: Even a high-priority process can be delayed by kernel operations that are not preemptible in a standard kernel (certain interrupt handlers, non-preemptible kernel code sections), causing variable and occasionally large delays before a time-critical task actually runs, even if it was ready to run earlier.
- **Priority inversion**: A lower-priority task holding a resource (lock) needed by a higher-priority task can block the higher-priority task indefinitely if a lower-priority task is allowed to preempt the resource-holder in the interim, unless the OS scheduler implements specific priority-inheritance protocols to prevent this.

### Approaches to Achieving Real-Time Behavior on Robotics Compute

Robotics systems commonly use one of several architectural approaches to obtain the necessary timing guarantees, each with different trade-offs between real-time strictness and general-purpose flexibility:

```mermaid
flowchart TB
    A{Real-Time Architecture Choice}

    A -->|PREEMPT_RT patched Linux| B[Single OS, patched kernel with fully preemptible critical sections and priority inheritance]
    A -->|Dedicated RTOS on separate MCU| C[Real-time control loop runs on a microcontroller-class RTOS; general compute runs Linux on a separate SoC/core]
    A -->|Xenomai / co-kernel approach| D[Real-time co-kernel runs alongside Linux, intercepting time-critical scheduling before the general-purpose kernel]
    A -->|Pure microcontroller / bare-metal| E[No OS at all, or minimal RTOS - deterministic but limited software ecosystem]

    B --> F[Trade-off: single unified software stack, moderate determinism, easiest ROS 2 integration]
    C --> G[Trade-off: strongest determinism for the control loop, requires cross-processor communication design]
    D --> H[Trade-off: strong determinism, added system complexity from co-kernel maintenance]
    E --> I[Trade-off: maximum determinism, minimal software reuse/ecosystem support]
```

### PREEMPT_RT: The Common ROS 2 Path

For ROS 2-based robotics systems specifically, PREEMPT_RT is the most commonly documented approach, since it allows the same Linux-based system running ROS 2 and its full software ecosystem to also gain substantially improved (though not absolute) real-time determinism, without requiring a fundamentally different OS or a separate microcontroller for control.

As covered under ROS2 architecture and DDS communication, achieving deterministic, real-time behavior in ROS 2 depends on more than middleware or executor choice alone: while executors, QoS policies, and PREEMPT_RT integration improve predictability, end-to-end determinism depends on OS configuration, DDS vendor, and executor design — meaning PREEMPT_RT is a necessary but not sufficient component of an end-to-end real-time ROS 2 system, and must be combined with appropriate executor and middleware configuration to realize its benefit.

### Separating Hard-Real-Time Control from General Compute

A common and often more robust architectural pattern than relying solely on a patched general-purpose kernel is to physically separate hard-real-time control from higher-level, less time-critical compute:

- **Low-level control loop**: Runs on a dedicated microcontroller or a real-time-focused co-processor, executing tight, deterministic control code (motor commutation, joint-level PID/impedance control, safety interlocks) with minimal software stack overhead and no contention from unrelated processes.
- **High-level compute**: Runs the full ROS 2/Linux software stack (perception, planning, high-level task logic) on separate, more powerful compute (as covered under embedded compute platforms for robotics), communicating with the low-level controller over a well-defined, bounded-latency interface (e.g., CAN bus, EtherCAT, or a dedicated serial protocol).

This separation means a spike in perception or planning compute load on the high-level system cannot directly compromise the timing of the underlying motor control loop, since the two run on physically distinct hardware with an intentionally narrow and predictable communication interface between them.

### micro-ROS: Extending ROS 2 Concepts to Microcontrollers

For teams wanting to keep a consistent ROS 2-style development experience even on the microcontroller-class hardware handling hard-real-time control, micro-ROS extends ROS 2 concepts (nodes, topics, a subset of the client library API) down to resource-constrained microcontroller targets, rather than requiring an entirely separate, non-ROS firmware codebase for the low-level control tier. This allows a more unified development and debugging workflow across the hard-real-time and general-compute tiers of a split architecture, at the cost of the additional software layer this abstraction introduces on the constrained target.

### System-Level Diagram: Split Architecture

```mermaid
flowchart TB
    subgraph HighLevel["High-Level Compute - General-purpose OS - Linux/PREEMPT_RT"]
        A[ROS 2 stack: Nav2, MoveIt, perception, planning]
        B[Non-real-time or soft-real-time tasks]
    end

    subgraph LowLevel["Low-Level Control - RTOS or bare-metal microcontroller"]
        C[Hard real-time control loop: motor commutation, joint PID/impedance control]
        D[Safety interlocks]
    end

    A -->|Bounded-latency interface: CAN, EtherCAT, dedicated serial| C
    C -->|State feedback| A
    D -.independent of high-level compute load.-> C

    B -.does not share hard-real-time guarantees.-> A
```

### Configuration Factors Affecting Realized Determinism

Even after selecting an RTOS approach, several configuration-level factors materially affect whether real-time guarantees are actually realized in practice, rather than being solely determined by the choice of kernel/OS:

- **CPU isolation**: Dedicating specific CPU cores exclusively to real-time tasks (isolating them from the general scheduler and interrupt handling for unrelated work) reduces contention-induced jitter.
- **Interrupt handling configuration**: Routing interrupts away from cores running time-critical tasks prevents unrelated interrupt handling from delaying real-time task execution.
- **Memory management**: Locking memory pages for real-time processes (preventing page faults during time-critical execution) and avoiding dynamic memory allocation within hard-real-time code paths reduces unpredictable timing variance.
- **DDS vendor and QoS configuration**: As noted under ROS2 architecture and DDS communication, different DDS vendors have different default behaviors and overhead characteristics relevant to real-time performance, and QoS settings (particularly around history depth and reliability) affect worst-case latency.

**[Inference]** Because determinism depends on this combination of kernel patch, CPU/interrupt configuration, memory management discipline, and middleware configuration working together, a real-time robotics system's actual timing behavior should be validated empirically on the specific target hardware and software configuration rather than assumed from the RTOS choice alone — a correctly-configured PREEMPT_RT system can plausibly outperform a poorly-configured dedicated RTOS setup in practice, and vice versa.

### Practical Design Guidance

1. Identify which specific subsystems genuinely require hard real-time guarantees (typically low-level motor/joint control and safety interlocks) versus which can tolerate soft or firm real-time behavior (typically perception and high-level planning), rather than assuming the entire system needs uniform real-time treatment.
2. For ROS 2-based systems where the full software ecosystem is valuable, prefer a PREEMPT_RT-patched Linux kernel combined with appropriate executor and QoS configuration as the default starting point, reserving a fully separate microcontroller-based control tier for cases where PREEMPT_RT's determinism proves insufficient.
3. Physically separate hard-real-time control loops onto dedicated microcontroller-class hardware when the consequences of a missed deadline are severe (e.g., legged robot balance control, safety-critical interlocks), rather than relying solely on a general-purpose compute platform's real-time patches for these functions.
4. Validate real-time behavior through actual measurement (worst-case latency and jitter under realistic concurrent load) on the target deployment hardware and software configuration, rather than relying on the RTOS/kernel choice alone as a proxy for guaranteed timing behavior.
5. Configure CPU isolation, interrupt routing, and memory locking deliberately for real-time-critical processes rather than relying on default OS configuration, since these configuration details materially affect realized determinism independent of the underlying kernel/RTOS choice.
6. Consider micro-ROS when a consistent ROS 2-style development workflow across both the high-level compute tier and the microcontroller-based control tier is valuable enough to justify its additional software layer on the constrained target.

**Related Topics / Next Steps:**

- ROS2 architecture and DDS communication (executor models, QoS, and PREEMPT_RT integration)
- Embedded compute platforms for robotics (hardware hosting both high-level and low-level control tiers)
- micro-ROS for microcontroller-class ROS 2 deployment
- CAN bus and EtherCAT communication protocols for control-loop interfaces
- Priority inheritance and priority inversion mitigation in real-time scheduling
- CPU isolation and interrupt affinity configuration for deterministic Linux systems
- Safety interlock design for hard-real-time robotic control