## Real-Time Operating Systems for Control


### Overview

A real-time operating system (RTOS) is an operating system designed to guarantee that specified tasks complete within defined time bounds (deadlines), rather than optimizing for average-case throughput as general-purpose operating systems (Windows, standard Linux) do. In control systems, the RTOS is responsible for scheduling the control-loop task (sensor read → control computation → actuator command) with bounded, predictable latency and jitter, since control-loop stability and performance guarantees derived from control theory assume a fixed, known sampling interval.

### Hard vs. Soft vs. Firm Real-Time

**Key Points**

- **Hard real-time**: Missing a deadline constitutes a system failure with potentially catastrophic consequences (e.g., flight control surface actuation, engine ignition timing). No missed deadlines are tolerable.
- **Firm real-time**: Occasional missed deadlines are tolerable but the corresponding output becomes useless if late (e.g., a dropped video frame in a control-adjacent monitoring feed).
- **Soft real-time**: Missed deadlines degrade quality of service but do not cause failure (e.g., a UI update lagging slightly).

Most safety-critical control applications (industrial robots, automotive braking, aerospace) require hard real-time guarantees for the innermost control loop, while outer supervisory loops or logging tasks may tolerate soft real-time behavior.

### Why General-Purpose Operating Systems Are Insufficient

- **Non-deterministic scheduling**: Standard Linux/Windows schedulers optimize for fairness and throughput across many processes, permitting arbitrary preemption delays for any given task.
- **Unbounded interrupt latency**: Device driver interrupt handling can introduce unpredictable delays before a time-critical task resumes execution.
- **Priority inversion risk**: Without proper priority inheritance protocols, a low-priority task holding a shared resource can block a high-priority control task indefinitely.
- **Virtual memory paging**: Page faults introduce unpredictable execution stalls unrelated to the control algorithm's actual computational needs.

### RTOS Scheduling Fundamentals

**Key Points**

- Most RTOS schedulers use fixed-priority preemptive scheduling: the highest-priority ready task always runs, preempting any lower-priority task immediately upon becoming ready.
- **Rate Monotonic Scheduling (RMS)**: Assigns higher static priority to tasks with shorter periods; a classical schedulability sufficient condition for $n$ periodic tasks is:

$$\sum_{i=1}^{n} \frac{C_i}{T_i} \leq n(2^{1/n} - 1)$$

where $C_i$ is task $i$'s worst-case execution time and $T_i$ is its period. This bound is sufficient but not necessary — task sets can be schedulable above this bound depending on specific period/execution-time relationships. [Unverified: exact schedulability for a given task set requires exact analysis, e.g., response-time analysis, beyond this sufficient-condition heuristic.]

- **Priority inheritance / priority ceiling protocols**: Mitigate priority inversion by temporarily boosting a low-priority task's priority when it holds a resource contended by a higher-priority task.

```mermaid
gantt
    title Fixed-Priority Preemptive Scheduling Example
    dateFormat X
    axisFormat %s
    section High-Priority Control Task
    Run (period T1) :active, t1, 0, 2
    Run (period T1) :active, t2, 5, 2
    section Low-Priority Logging Task
    Preempted :crit, t3, 2, 3
    Resumed :t4, 7, 3
```

### Common RTOS Options for Control Applications

| RTOS | Typical Domain | Notes |
| --- | --- | --- |
| **VxWorks** | Aerospace, industrial, automotive | Commercial, DO-178C/safety-certifiable variants available; long deployment history in flight systems |
| **QNX** | Automotive, industrial, medical | Microkernel architecture; ISO 26262 certifiable variants |
| **FreeRTOS** | Embedded microcontrollers (motor control, IoT-adjacent control) | Open-source, lightweight, widely used on ARM Cortex-M targets |
| **Zephyr** | Embedded/IoT with real-time needs | Open-source, growing adoption, active Linux Foundation project |
| **PREEMPT_RT (Linux patch)** | Robotics, industrial PCs, HIL platforms | Patches mainline Linux kernel for bounded preemption latency; not a separate OS but a kernel configuration |
| **RTEMS** | Aerospace, spacecraft | Open-source, used in some space mission flight software |
| **eCos** | Deeply embedded, resource-constrained | Configurable, smaller footprint |

[Inference: certification status (DO-178C, ISO 26262, IEC 61508) and specific safety integrity levels vary by RTOS version and configuration; exact certification claims should be verified against the vendor's current certification documentation for the specific application domain.]

### PREEMPT_RT Linux for Robotics Control

Standard Linux, patched with PREEMPT_RT, is widely used in robotics (including many `ros2_control` deployments) because it provides:

- Fully preemptible kernel code paths, including most spinlock-protected sections converted to preemptible mutexes.
- Threaded interrupt handlers, allowing interrupt service routines to be scheduled and prioritized like ordinary real-time threads rather than running with unconditional priority.
- High-resolution timers for sub-millisecond scheduling precision.

```bash
# Typical real-time thread creation pattern (pseudocode-level illustration)
struct sched_param param;
param.sched_priority = 80;  # High fixed priority
pthread_setschedparam(thread_handle, SCHED_FIFO, &param);

# Lock memory to prevent page faults from paging/swapping
mlockall(MCL_CURRENT | MCL_FUTURE);
```

**Key Points**

- `SCHED_FIFO` and `SCHED_RR` are the POSIX real-time scheduling policies typically used for control-loop threads under PREEMPT_RT Linux; `SCHED_FIFO` runs a task to completion (or until it blocks/yields) among tasks of equal priority, while `SCHED_RR` time-slices among equal-priority tasks.
- CPU isolation (`isolcpus` kernel parameter) and IRQ affinity tuning are commonly applied alongside PREEMPT_RT to dedicate specific CPU cores exclusively to the control loop, minimizing interference from other system activity. [Inference: the degree of isolation required depends on control-loop rate and acceptable jitter tolerance for the specific application.]

### Timing Metrics Relevant to Control Loop Design

- **Latency**: Time from a triggering event (e.g., sensor sample ready) to the start of the corresponding task's execution.
- **Jitter**: Variation in the time between successive control-loop executions; excessive jitter effectively introduces a time-varying, unmodeled sampling period into the discretized control law, which can degrade stability margins or tracking performance relative to the fixed-$T_s$ design assumption.
- **Worst-Case Execution Time (WCET)**: An upper bound on how long a task's computation can take, used as an input to schedulability analysis; WCET analysis for complex code paths (branches, cache effects) can be nontrivial to determine precisely. [Unverified: WCET estimation techniques and achievable tightness vary significantly by processor architecture and code complexity.]

### Example: RTOS Task Structure for a Control Application

```c
// Illustrative structure of a periodic control task under an RTOS
void control_task(void *arg) {
    TickType_t last_wake_time = xTaskGetTickCount();
    const TickType_t period_ticks = pdMS_TO_TICKS(1);  // 1 kHz loop

    while (1) {
        sensor_data_t sensors = read_sensors();
        control_output_t cmd = compute_control_law(sensors);
        write_actuators(cmd);

        vTaskDelayUntil(&last_wake_time, period_ticks);
    }
}
```

`vTaskDelayUntil` (a FreeRTOS API, illustrative of the general pattern found across RTOSes) schedules the next execution relative to the previous wake time rather than the current time, which prevents cumulative timing drift that would otherwise occur when using a simple fixed-delay call after variable-duration computation.

### Selecting an RTOS for a Control Project

**Key Points**

- **Certification requirements**: Safety-critical domains (aerospace, automotive, medical) often mandate certified RTOSes (DO-178C, ISO 26262, IEC 61508) with corresponding certification evidence packages, which commercial RTOSes like VxWorks and QNX typically provide, contrasted against open-source options where certification evidence may need to be independently developed or is unavailable.
- **Footprint and resource constraints**: Deeply embedded microcontroller-class targets often favor lightweight options (FreeRTOS, Zephyr, eCos) over full Linux-based approaches.
- **Ecosystem and driver availability**: PREEMPT_RT Linux benefits from the broad Linux driver and software ecosystem (useful when leveraging frameworks like `ros2_control`), whereas smaller RTOSes may have narrower peripheral driver support requiring custom development.
- **Determinism requirements**: Microkernel or purpose-built RTOSes (QNX, VxWorks, FreeRTOS) generally provide tighter worst-case latency guarantees than a general-purpose kernel with real-time patches, since the latter still carries architectural legacy from a non-real-time design baseline. [Inference: the practical latency gap depends on the specific kernel version, hardware, and configuration tuning applied.]

### Common Pitfalls

- Assuming a PREEMPT_RT-patched Linux system automatically achieves hard real-time guarantees without additional configuration (CPU isolation, IRQ affinity, memory locking, disabling frequency scaling/power management features that introduce latency spikes).
- Selecting task priorities without formal schedulability analysis, risking priority inversion or missed deadlines under worst-case load conditions that do not manifest during typical testing.
- Neglecting WCET analysis and instead relying on average-case profiling, which can understate tail-latency risk in safety-critical control loops.

**Next Steps**

- Rate Monotonic Analysis and Earliest Deadline First (EDF) scheduling comparison
- PREEMPT_RT Linux configuration and latency benchmarking (e.g., `cyclictest`)
- RTOS certification standards (DO-178C, ISO 26262, IEC 61508) and qualification evidence
- Priority inversion mitigation: priority inheritance vs. priority ceiling protocols
- Time-triggered architectures as an alternative to event-triggered RTOS scheduling for control