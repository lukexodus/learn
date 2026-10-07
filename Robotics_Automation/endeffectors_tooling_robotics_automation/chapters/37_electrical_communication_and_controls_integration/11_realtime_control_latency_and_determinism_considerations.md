## Real-Time Control, Latency, and Determinism Considerations


### Overview

**Real-time control** means a result is correct only if it is produced both logically correctly and within a defined time bound. For end-effectors, this covers the chain from a robot or PLC decision to the physical action of a gripper, valve, spindle, or process tool, and back to a confirmed sensor reading. **Latency** is the delay between a stimulus and the response. **Jitter** is the variation of that delay or of a periodic task's timing. **Determinism** is the property that timing stays within a known, bounded range every time, including under worst-case load.

Tooling is timing-sensitive in several ways. A dispensing valve must open at the right point on a moving path. A force-controlled tool must close its loop fast enough to stay stable. A release on a moving conveyor must happen when the part is above the target. A tool-change sequence must never energize a load before verification completes. Each of these depends on how the robot controller, PLC, fieldbus, tool electronics, and actuator hardware behave in time.

**Key Points**

- Average latency is rarely the design variable. **Worst-case latency** and **jitter** are, because they set safety margins, process quality, and loop stability.
- A constant delay can usually be compensated, for example by triggering earlier along a path. Jitter cannot be compensated, so it must be reduced at the source.
- Put each control loop at the lowest level that can serve it. Fast loops (current, position, force) belong in device-local electronics. Slow decisions (sequencing, recipes) belong in PLCs and applications.
- Delay in a feedback loop consumes phase margin. Sensor filters, sampling, computation, and communication all add to it and must be summed before gains are chosen.
- Determinism is a property of the whole path: operating system scheduling, PLC scan, fieldbus cycle, network switching, clock synchronization, and the actuator's physical response.
- Measure on the real system under worst-case load. An observed maximum is only a lower bound on the true worst case, so long-duration and stress testing matter.
- Standard real-time behavior is not safety. Safety functions have separately certified response times and architectures.
- Quoted cycle times, update rates, and latencies are product-, firmware-, and configuration-dependent. Treat numbers in this text as representative and verify them against datasheets and measurements.

### Why Timing Matters for End-Effectors

| Tool function | Timing sensitivity | Consequence of excess latency or jitter |
| --- | --- | --- |
| Path-synchronous dispensing, gluing, spraying | Trigger accuracy at the millisecond level | Bead start/stop position errors, over- or under-application |
| Laser, welding, or cutting on/off | Millisecond-level synchronization with motion | Burn-through, incomplete seams, marking defects |
| Vacuum pick from a moving conveyor | Grip start relative to part position | Mis-pick, partial seal, dropped part |
| Release or placement on a moving target | Release instant relative to position | Placement offset equal to speed times timing error |
| Force- or impedance-controlled tools (polishing, deburring, insertion) | Closed loop at roughly 0.25 to 4 ms | Chatter, force overshoot, loss of stability |
| Servo gripper with force control | Inner loops at kHz rates | Overshoot on contact, crushed or slipping part |
| Screwdriving | Start/stop coordinated with feed motion | Stripped threads, cam-out, wrong depth |
| Tool changer sequencing | Ordering and verification more than speed | Make/break of loaded contacts, unlocked tool during motion |
| Tool-mounted camera or visual servoing | Latency and timestamp accuracy | Target estimate is stale, causing overshoot and oscillation |
| Safety functions (safe release, power removal) | Certified response time | Unacceptable stopping or reaction time |

### Terminology and Metrics

| Term | Definition | Notes |
| --- | --- | --- |
| Latency | Time from an event to the system's response | Specify both endpoints (for example, command output change to valve movement) |
| Response time | Latency including processing and actuator mechanics | Usually the quantity that matters for the process |
| Period, cycle time | Nominal repetition interval $T$ | Of a task, scan, or bus cycle |
| Jitter | Variation in timing | Specify which kind (see below) |
| Wake-up latency | Delay between scheduled release and actual start of a task | Characterizes the operating system |
| Execution time, WCET | Time to run a task, and its worst case | WCET is hard to prove on modern CPUs |
| Deadline | Latest allowed completion time | A miss has defined consequences (see failure detection) |
| Skew | Time offset between two nominally simultaneous events | Matters for multi-axis or multi-tool synchronization |
| Data age | Time since a sensor value was physically acquired | Includes sensor sampling, filtering, transport, and scheduling |
| Determinism | Bounded, known timing under all specified conditions | Opposite of "best effort" |

Common jitter definitions, with $T_k$ the measured $k$-th period, $T_{nom}$ the nominal period, $t_{start,k}$ the actual start time of cycle $k$, and $t_{release,k}$ its scheduled release time:

$$J_{p,k} = T_k - T_{nom}$$



$$J_{cc,k} = T_{k+1} - T_k$$



$$L_k = t_{start,k} - t_{release,k}$$

The three quantities are period jitter, cycle-to-cycle jitter, and wake-up latency. For a latency measurement set, the spread that governs process error is:

$$\Delta t = t_{max} - t_{min}$$

A timing error produces a position error proportional to speed. For tool or path speed $v$:

$$\Delta x = v \cdot t_{latency}$$



$$\Delta x_{jitter} = v\,(t_{max} - t_{min})$$

### Real-Time Classes and Timing Tiers

| Class | Meaning | Typical tooling examples |
| --- | --- | --- |
| Hard real-time | A missed deadline is a failure with unacceptable consequences | Drive current loops, safety functions, motion interpolation |
| Firm real-time | A late result is useless but tolerable occasionally | Sensor sampling for a force loop, periodic fieldbus I/O |
| Soft real-time | Late results degrade quality but still have value | Diagnostics, HMI updates, logging, many application nodes |
| Best effort | No timing guarantee | File transfers, web services, general TCP traffic |

Representative timing tiers for tooling functions ([Inference]: typical ranges, not standards):

| Tier | Response target | Typical implementation location |
| --- | --- | --- |
| Sub-100 µs | Current and torque regulation, hardware triggers | Drive electronics, FPGA, dedicated timed I/O |
| 100 µs to 1 ms | Position and velocity loops, high-rate sensor acquisition | Tool controller, servo drive, real-time core |
| 1 to 10 ms | Force and impedance loops, path-synchronous triggers, interpolation | Robot controller, isochronous PLC or motion task |
| 10 to 100 ms | Gripper handshakes, vacuum confirmation, tool-change steps | PLC logic, robot program logic |
| 100 ms and slower | Recipes, supervisory control, reporting | PLC, MES, application software |

### Control Hierarchy and Loop Placement

Control tasks are layered by timing. Each layer consumes setpoints from the layer above and reports status upward at a slower rate. A latency-sensitive loop should never depend on a slower or less deterministic layer to close.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Tool Control Loop Hierarchy (svg_diagram)</title>
<rect width="780" height="420" fill="#ffffff" />
<text x="20" y="26" font-size="15" font-weight="bold" fill="#0f172a">Tool Control Loop Hierarchy (svg_diagram)</text>
<text x="50" y="52" font-weight="bold" fill="#0f172a">Control level</text>
<text x="420" y="52" font-weight="bold" fill="#0f172a">Typical period</text>
<text x="560" y="52" font-weight="bold" fill="#0f172a">Typical location</text>
<rect x="30" y="60" width="720" height="44" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="50" y="86" fill="#0f172a">Supervisory and recipe management</text>
<text x="420" y="86" fill="#0f172a">100 ms to seconds</text>
<text x="560" y="86" fill="#0f172a">MES, SCADA, PLC</text>
<rect x="30" y="110" width="720" height="44" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="50" y="136" fill="#0f172a">Cell sequencing and tool handshakes</text>
<text x="420" y="136" fill="#0f172a">10 to 100 ms</text>
<text x="560" y="136" fill="#0f172a">PLC, robot program</text>
<rect x="30" y="160" width="720" height="44" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="50" y="186" fill="#0f172a">Motion interpolation and path triggers</text>
<text x="420" y="186" fill="#0f172a">1 to 8 ms</text>
<text x="560" y="186" fill="#0f172a">Robot controller</text>
<rect x="30" y="210" width="720" height="44" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="50" y="236" fill="#0f172a">Force, impedance, process loops</text>
<text x="420" y="236" fill="#0f172a">0.25 to 4 ms</text>
<text x="560" y="236" fill="#0f172a">Robot or tool controller</text>
<rect x="30" y="260" width="720" height="44" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="50" y="286" fill="#0f172a">Position and velocity loops</text>
<text x="420" y="286" fill="#0f172a">0.25 to 1 ms</text>
<text x="560" y="286" fill="#0f172a">Gripper or drive electronics</text>
<rect x="30" y="310" width="720" height="44" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="50" y="336" fill="#0f172a">Current and torque loop, hardware triggers</text>
<text x="420" y="336" fill="#0f172a">50 to 100 µs</text>
<text x="560" y="336" fill="#0f172a">Drive electronics, FPGA</text>
<path d="M765,66 V348" stroke="#334155" fill="none" marker-end="url(#h1)" />
<text x="20" y="384" fill="#334155">Top: slower, more flexible, more software. Bottom: faster, more deterministic, closer to hardware.</text>
<text x="20" y="402" fill="#334155">Periods are representative ranges and vary by product and configuration.</text>
</svg>

Placement rules:

1. **Keep the fastest loop closest to the actuator.** A servo gripper's position and current loops run inside the gripper, and the robot only sends setpoints and limits.
2. **Send setpoints and limits, not raw signals.** Streaming a torque value over a non-deterministic link is fragile. Sending a target with a force limit lets the device enforce it locally.
3. **Use hardware for sub-millisecond events.** Hardwired I/O, timed outputs, and capture inputs avoid software and bus variability.
4. **Make the lower layer fail safe if the upper layer stalls.** A device-local watchdog should hold, stop, or release according to the hazard analysis.

### End-to-End Latency Anatomy

A command from the robot program to a physical effect passes through serial segments. Some are nearly constant, and others vary with scheduling and network load.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Command Path Latency Chain (svg_diagram)</title>
<rect width="780" height="300" fill="#ffffff" />
<text x="20" y="26" font-size="15" font-weight="bold" fill="#0f172a">Command Path Latency Chain (svg_diagram)</text>
<rect x="20" y="50" width="108" height="64" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="74" y="76" text-anchor="middle" font-weight="bold" fill="#0f172a">Robot output</text>
<text x="74" y="94" text-anchor="middle" font-size="11" fill="#0f172a">update cycle</text>
<rect x="146" y="50" width="108" height="64" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="200" y="76" text-anchor="middle" font-weight="bold" fill="#0f172a">Bus hop 1</text>
<text x="200" y="94" text-anchor="middle" font-size="11" fill="#0f172a">robot to PLC</text>
<rect x="272" y="50" width="108" height="64" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="326" y="76" text-anchor="middle" font-weight="bold" fill="#0f172a">PLC scan</text>
<text x="326" y="94" text-anchor="middle" font-size="11" fill="#0f172a">or periodic task</text>
<rect x="398" y="50" width="108" height="64" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="452" y="76" text-anchor="middle" font-weight="bold" fill="#0f172a">Bus hop 2</text>
<text x="452" y="94" text-anchor="middle" font-size="11" fill="#0f172a">PLC to terminal</text>
<rect x="524" y="50" width="108" height="64" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="578" y="76" text-anchor="middle" font-weight="bold" fill="#0f172a">Valve terminal</text>
<text x="578" y="94" text-anchor="middle" font-size="11" fill="#0f172a">or drive output</text>
<rect x="650" y="50" width="108" height="64" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="704" y="76" text-anchor="middle" font-weight="bold" fill="#0f172a">Actuator</text>
<text x="704" y="94" text-anchor="middle" font-size="11" fill="#0f172a">mechanics, flow</text>
<path d="M128,82 H146 M254,82 H272 M380,82 H398 M506,82 H524 M632,82 H650" stroke="#334155" fill="none" marker-end="url(#l1)" />
<text x="74" y="136" text-anchor="middle" font-size="11" fill="#b45309">variable</text>
<text x="200" y="136" text-anchor="middle" font-size="11" fill="#1d4ed8">small, bounded</text>
<text x="326" y="136" text-anchor="middle" font-size="11" fill="#b45309">variable</text>
<text x="452" y="136" text-anchor="middle" font-size="11" fill="#1d4ed8">small, bounded</text>
<text x="578" y="136" text-anchor="middle" font-size="11" fill="#15803d">nearly constant</text>
<text x="704" y="136" text-anchor="middle" font-size="11" fill="#15803d">repeatable</text>
<path d="M20,170 H758" stroke="#334155" fill="none" marker-end="url(#l1)" />
<text x="20" y="192" fill="#0f172a">t_cmd = sum of segment delays (constant part can be compensated, variable part appears as jitter)</text>
<rect x="20" y="212" width="14" height="14" fill="#fef9c3" stroke="#a16207" />
<text x="42" y="224" font-size="11" fill="#0f172a">Sampled or scheduled segments (up to one period of added delay)</text>
<rect x="20" y="236" width="14" height="14" fill="#dbeafe" stroke="#1d4ed8" />
<text x="42" y="248" font-size="11" fill="#0f172a">Communication segments</text>
<rect x="20" y="260" width="14" height="14" fill="#dcfce7" stroke="#15803d" />
<text x="42" y="272" font-size="11" fill="#0f172a">Hardware segments</text>
</svg>

The command latency is the sum of the segments:

$$t_{cmd} = \sum_{i=1}^{N} t_i$$

For a segment that samples or schedules asynchronously with period $T_i$, the added delay lies anywhere in $[0,\,T_i]$ (or up to $2\,T_i$ for a PLC scan, which includes input sampling and output update). The confirmation (return) path has its own chain. A full command-and-confirm cycle is:

$$t_{cycle} = t_{cmd} + t_{physical} + t_{sense} + t_{return}$$

Here $t_{physical}$ is the actuator's mechanical or pneumatic action (for example vacuum build-up), $t_{sense}$ covers sensor response and filtering, and $t_{return}$ is the return communication and processing path.

**Worst-case versus statistical summation.** Adding every segment's maximum is a conservative bound and is appropriate for safety-relevant or deadline-critical paths. For process-quality estimates, independent segments rarely reach their maximum together, so a root-sum-square of standard deviations is often a more realistic spread estimate:

$$\sigma_{total} = \sqrt{\sum_i \sigma_i^2}$$

This assumes independence. Correlated causes (for example, one overloaded CPU delaying several tasks) break the assumption.

### Sampling, Delay, and Loop Stability

#### Delay Consumes Phase Margin

In a feedback loop with gain crossover frequency $\omega_c$ (rad/s), a pure delay $\tau$ adds phase lag without changing gain:

$$\Delta\phi = \omega_c\,\tau$$

For a loop with phase margin $PM$ (in radians) before accounting for that delay, the largest tolerable additional delay (the delay margin) is:

$$\tau_{max} = \frac{PM}{\omega_c}$$

Sources of delay in a tool control loop, each of which must be included:

| Source | Approximate contribution |
| --- | --- |
| Zero-order-hold sampling | About $T/2$ for sample period $T$ |
| Computation | Execution time from input read to output write |
| Communication, each direction | Bus or link transfer plus buffering |
| First-order low-pass filter (cutoff $f_c$) | Group delay near DC of $\frac{1}{2\pi f_c}$ |
| Moving average over $N$ samples at rate $f_s$ | $\frac{N-1}{2\,f_s}$ |
| Sensor internal filtering and conversion | Datasheet value |

**Example**

A force-controlled deburring tool has a designed loop crossover of $f_{c,loop} = 50$ Hz and a phase margin of $45°$, measured without the delays listed below.

$$\omega_c = 2\pi \times 50 = 314.2\ \text{rad/s}, \qquad PM = 45° = 0.785\ \text{rad}$$



$$\tau_{max} = \frac{0.785}{314.2} = 2.5\ \text{ms}$$

Delay sources: 1 kHz sampling ($T/2 = 0.5$ ms), computation (0.2 ms), communication (0.5 ms), and a 100 Hz force sensor low-pass filter ($\frac{1}{2\pi \times 100} = 1.59$ ms). The total is:

$$\tau_{total} = 0.5 + 0.2 + 0.5 + 1.59 = 2.79\ \text{ms}$$

This exceeds the 2.5 ms delay margin. The added phase lag is $314.2 \times 0.00279 = 0.877$ rad ($50.2°$), which leaves a slightly negative margin and an unstable or oscillatory loop.

| Option | Crossover | Filter cutoff | Total delay | Delay margin | Remaining PM |
| --- | --- | --- | --- | --- | --- |
| As designed | 50 Hz | 100 Hz | 2.79 ms | 2.5 ms | about $-5°$ |
| Lower bandwidth, wider filter | 30 Hz | 200 Hz | 0.5 + 0.2 + 0.5 + 0.80 = 2.0 ms | 4.17 ms | about $23°$ |

Lowering the loop bandwidth and raising the filter cutoff leaves a workable but still modest margin. Other levers are a faster sample rate, moving the loop closer to the sensor, and using a prediction or lead compensator. This analysis uses a single-frequency phase approximation at crossover. A full loop-shaping or simulation check is still needed.

#### Sample Rate Selection

A common design rule of thumb is to sample at roughly 10 to 20 times the closed-loop bandwidth ([Inference]: a heuristic, not a standard). Sampling above what the sensor, filters, and actuator can use adds computation and communication load without improving control.

### Jitter and Process Quality

Constant latency shifts every event by the same amount. Jitter makes the shift different each time.

**Example: path-synchronous dispensing**

Tool speed $v = 0.5$ m/s. The valve driver and nozzle have a total response of 20.5 ms on average (see the worked budget below).

$$d_{lead} = v \cdot t_{mean} = 0.5 \times 0.0205 = 10.25\ \text{mm}$$

Triggering 10.25 mm before the intended bead start compensates the average delay. If the remaining spread is $\pm 4.5$ ms:

$$\Delta x_{jitter} = 0.5 \times 0.0045 = 2.25\ \text{mm}$$

That residual error cannot be removed by shifting the trigger point. It must be reduced by removing the source of variation (for example, a faster trigger path or a hardware-timed output).

**Example: release on a moving conveyor**

Conveyor speed 0.8 m/s with 10 ms of release timing jitter gives a placement error of $0.8 \times 0.010 = 8$ mm along the direction of travel.

Where jitter comes from:

| Source | Mechanism |
| --- | --- |
| Asynchronous sampling | An event waits for the next scan, poll, or cycle |
| Scheduler preemption | Higher-priority tasks, interrupts, or kernel work delay a task |
| Shared resources | Locks, memory allocation, page faults, cache effects |
| Network queuing | Frames wait behind other traffic at switches |
| Retransmission | Lost frames recovered by higher-layer protocols |
| Mechanical variation | Valve supply pressure, temperature, wear, cylinder load |
| Power management | CPU frequency scaling, deep sleep states |

### Real-Time Operating Systems and Host Configuration

#### Platform Options

| Platform | Determinism class | Notes |
| --- | --- | --- |
| Bare-metal MCU or FPGA (tool-side) | Hard, microsecond scale | Best for fast local loops and hardware-timed outputs |
| RTOS (for example FreeRTOS, Zephyr, VxWorks, QNX, RTEMS) | Hard real-time possible | Priority-based preemptive scheduling, bounded interrupt latency |
| Linux with PREEMPT_RT | Firm to hard, depending on hardware and tuning | Real-time preemption support has been in the mainline kernel from version 6.12 onward. Verify availability for your distribution and kernel |
| Linux with a co-kernel (for example Xenomai) | Low-latency real-time domain | Separate real-time core alongside Linux |
| Stock Linux or desktop OS | Soft | Occasional multi-millisecond outliers are possible |
| Windows with a real-time extension | Vendor-specific | Often used by PC-based PLC and motion runtimes |
| Containers | Same kernel as host | Do not add determinism and can add overhead. Usable on a properly configured real-time kernel |
| Virtual machines | Added jitter unless a real-time hypervisor is used | Check vendor support |

#### Linux Real-Time Configuration Practices

Behavior varies by kernel version, hardware, and firmware, so validate on the target machine.

| Practice | Purpose |
| --- | --- |
| Use `SCHED_FIFO` or `SCHED_RR` (or `SCHED_DEADLINE`) for control threads | Fixed-priority or deadline-based preemptive scheduling |
| Lock memory (`mlockall`) and pre-fault stack and heap | Avoid page-fault latency |
| Pin control threads to isolated CPU cores | Avoid interference from other tasks |
| Use absolute-time periodic sleeps (`TIMER_ABSTIME`) | Prevent cumulative drift |
| Set interrupt affinity | Keep device interrupts off the control core |
| Use the `performance` CPU governor and limit deep C-states | Avoid frequency and wake-up latency |
| Avoid dynamic allocation, blocking I/O, and logging in the loop | Keep execution time bounded |
| Use priority-inheritance mutexes | Avoid unbounded priority inversion |
| Test with representative background load | Reveal contention that idle testing hides |

**Priority inversion.** A low-priority task holding a lock can block a high-priority task, and a medium-priority task can then preempt the low-priority holder, which delays the high-priority task for an unbounded time. Priority inheritance temporarily raises the lock holder's priority to remove the unbounded delay.

**Example**

A minimal 1 kHz periodic loop in C that sets real-time scheduling, locks memory, pins to a core, and measures its own wake-up latency and overruns:

```c
#define _GNU_SOURCE
#include <errno.h>
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>

#define NSEC_PER_SEC 1000000000LL
#define PERIOD_NS    1000000LL      /* 1 ms control period */
#define N_CYCLES     60000          /* 60 s at 1 kHz */

static void add_ns(struct timespec *t, int64_t ns)
{
    int64_t total = (int64_t)t->tv_nsec + ns;
    t->tv_sec += total / NSEC_PER_SEC;
    t->tv_nsec = total % NSEC_PER_SEC;
}

static int64_t diff_ns(const struct timespec *a, const struct timespec *b)
{
    return (int64_t)(a->tv_sec - b->tv_sec) * NSEC_PER_SEC
         + (int64_t)(a->tv_nsec - b->tv_nsec);
}

static void prefault_stack(void)
{
    volatile unsigned char buf[64 * 1024];
    memset((void *)buf, 0, sizeof(buf));
}

int main(void)
{
    struct sched_param sp = { .sched_priority = 80 };
    if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0) { perror("sched_setscheduler"); return 1; }
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0)     { perror("mlockall"); return 1; }

    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(3, &set);                         /* an isolated core, if configured */
    if (sched_setaffinity(0, sizeof(set), &set) != 0) { perror("sched_setaffinity"); return 1; }

    prefault_stack();

    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);

    int64_t min_lat = INT64_MAX, max_lat = 0;
    long overruns = 0;

    for (int i = 0; i < N_CYCLES; i++) {
        add_ns(&next, PERIOD_NS);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);

        struct timespec now;
        clock_gettime(CLOCK_MONOTONIC, &now);
        int64_t lat = diff_ns(&now, &next);   /* wake-up latency */
        if (lat < min_lat) min_lat = lat;
        if (lat > max_lat) max_lat = lat;

        /* Control work goes here: read inputs, compute, write outputs.
           No allocation, no blocking calls, no logging. */

        struct timespec done;
        clock_gettime(CLOCK_MONOTONIC, &done);
        if (diff_ns(&done, &next) > PERIOD_NS) overruns++;   /* deadline miss */
    }

    printf("wake-up latency min %lld ns, max %lld ns, overruns %ld\n",
           (long long)min_lat, (long long)max_lat, overruns);
    return 0;
}
```

Using a mutex shared between a real-time thread and a lower-priority thread requires priority inheritance:

```c
pthread_mutexattr_t attr;
pthread_mutexattr_init(&attr);
pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_INHERIT);
pthread_mutex_init(&shared_lock, &attr);
```

Host tuning and measurement commands (parameters and tool options depend on kernel and distribution):

```bash
# Example kernel command-line parameters for isolating cores 2 and 3
isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3

# Use the performance governor
echo performance | sudo tee /sys/devices/system/cpu/cpu2/cpufreq/scaling_governor

# Measure OS wake-up latency under load on all CPUs for one hour
sudo cyclictest -m -S -p 80 -i 1000 -D 1h -h 400 -q
```

`cyclictest` measures *operating system* wake-up latency. It does not include application, bus, or device latency, so it is a necessary check but not a full measurement.

Managed-language runtimes (garbage-collected Python, Java, and similar) can pause unpredictably. Keep hard-deadline loops in C, C++, or Rust with preallocated memory, and use higher-level code for supervision.

### Scheduling Analysis

For periodic tasks, analysis can show whether deadlines are met.

**Utilization.** For $n$ independent periodic tasks with execution times $C_i$ and periods $T_i$:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

For rate-monotonic scheduling (shorter period means higher priority), a sufficient (not necessary) schedulability test is:

$$U \le n\left(2^{1/n} - 1\right)$$

For earliest-deadline-first scheduling on a single processor with deadlines equal to periods, $U \le 1$ is the condition.

**Response-time analysis.** For fixed priorities, the worst-case response time of task $i$ solves the recurrence below, where $hp(i)$ is the set of higher-priority tasks and $B_i$ is the blocking time from lower-priority tasks:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

Start with $R_i = C_i$ and iterate until the value stops changing, or exceeds the deadline.

**Example**

A tool controller runs three tasks (blocking ignored):

| Task | Period $T$ | Execution $C$ | Role |
| --- | --- | --- | --- |
| $\tau_1$ | 1 ms | 0.2 ms | Force sensor read and inner control |
| $\tau_2$ | 5 ms | 1.0 ms | Process logic and fieldbus exchange |
| $\tau_3$ | 20 ms | 4.0 ms | Diagnostics and state publishing |

$$U = 0.2 + 0.2 + 0.2 = 0.6$$

The rate-monotonic bound for $n=3$ is $3(2^{1/3}-1) = 0.780$, so $0.6 \le 0.780$ and the set is schedulable. Response-time check for $\tau_3$:

$$R^{(0)} = 4.0$$



$$R^{(1)} = 4.0 + \lceil 4.0/1 \rceil(0.2) + \lceil 4.0/5 \rceil(1.0) = 4.0 + 0.8 + 1.0 = 5.8$$



$$R^{(2)} = 4.0 + \lceil 5.8/1 \rceil(0.2) + \lceil 5.8/5 \rceil(1.0) = 4.0 + 1.2 + 2.0 = 7.2$$



$$R^{(3)} = 4.0 + \lceil 7.2/1 \rceil(0.2) + \lceil 7.2/5 \rceil(1.0) = 4.0 + 1.6 + 2.0 = 7.6$$



$$R^{(4)} = 4.0 + \lceil 7.6/1 \rceil(0.2) + \lceil 7.6/5 \rceil(1.0) = 7.6$$

The iteration converges at 7.6 ms, below the 20 ms deadline. Similar checks give $R_2 = 1.4$ ms and $R_1 = 0.2$ ms. The *output jitter* of a task is related to the spread between its best-case and worst-case response times, so $\tau_2$'s output can shift by up to about 0.4 ms relative to its best case (1.0 ms) even though the deadline is met.

The execution times $C_i$ must be measured or bounded conservatively. Cache, memory-bus contention, interrupts, and frequency scaling can make observed averages misleading.

### PLC Scan-Cycle Timing

A conventional PLC executes a repeating **scan**: read inputs into an input image, execute the program, write the output image to outputs, then perform communication and housekeeping. Input and output updates happen at fixed points in the scan, so an external event arrives at an arbitrary phase.

| Quantity | Behavior |
| --- | --- |
| Best-case response | Event arrives just before the input sample, so response is roughly the program execution plus output update |
| Worst-case response | Event arrives just after the input sample, so it waits almost one scan to be read and then completes in the next, giving up to about $2\,T_{scan}$ |
| Added bus delay | Remote I/O, if not synchronized with the PLC task, adds up to one bus cycle in each direction |

A conservative end-to-end bound for a signal that enters, is processed by the PLC, and drives an output through remote I/O is:

$$t_{PLC,resp,max} \approx T_{filter} + T_{bus,in} + 2\,T_{scan} + T_{bus,out} + T_{out}$$

where $T_{filter}$ is the input filter time, $T_{bus,in}$ and $T_{bus,out}$ are the bus cycle times (add an extra cycle each if unsynchronized), and $T_{out}$ is the output module delay.

Ways to improve PLC timing for tools:

| Technique | Effect |
| --- | --- |
| Periodic (cyclic) task with a fixed interval | Predictable execution timing for time-critical logic, separate from a variable-length main scan |
| Interrupt or event task | Reacts to an input event without waiting for the next scan, subject to the PLC's interrupt latency |
| Immediate I/O instructions | Access physical I/O directly rather than through the image, where supported |
| Isochronous mode | Task, bus, and I/O are synchronized to one cycle, removing the extra bus-phase delay (for example PROFINET IRT isochronous mode, EtherCAT distributed clocks) |
| Fast or timestamped I/O modules | Hardware timestamps events and can schedule outputs at specific times |
| Technology modules | Dedicated timers, counters, and position-compare outputs |
| Offload to the tool or drive | Local logic acts without a PLC round trip |

Keep the time-critical task short and fixed in length, and avoid placing long, variable-time operations (string handling, large array loops, file access) in it. Monitor the PLC's configured and measured scan-time statistics.

### Robot Controller Interfaces and Update Rates

The robot controller has its own internal cycle, and outputs, triggers, and external interfaces are usually updated on that cycle or a multiple of it.

| Interface | Characteristic | Timing implication |
| --- | --- | --- |
| Controller digital outputs and path triggers | Evaluated each interpolation cycle, with some controllers offering distance- or time-based triggers | Trigger timing resolution is bounded by the interpolation period unless the controller interpolates the trigger point |
| Fieldbus client or adapter | Cycle set by the bus configuration | Adds the bus cycle and its phase relative to the controller |
| External motion streaming (for example RTDE on Universal Robots, RSI on KUKA, EGM on ABB) | Fixed-rate bidirectional exchange | Update rates are controller- and version-dependent [Unverified: confirm for the specific controller and software version] |
| Socket or high-level API commands | Processed in non-real-time contexts | Adds variable latency, so use for supervisory commands only |
| ROS 2 or other middleware driver | Depends on driver and network | See the middleware section |

Practical rules:

- Use the controller's native path-synchronous trigger for events that must align with motion, and measure the real trigger-to-output delay.
- Avoid inserting sleeps or program-level waits inside time-critical segments, because program execution timing is not necessarily hard real-time.
- Do not issue a high-level command from a non-real-time context at the instant of a path event. Pre-arm it and let hardware or the real-time layer fire it.

### Fieldbus and Network Determinism

#### Protocol Characteristics

| Protocol or technology | Determinism mechanism | Representative cycle behavior |
| --- | --- | --- |
| EtherCAT | Frames processed on the fly by each device, distributed clocks for synchronization | Cycles from tens of microseconds to a few milliseconds, commonly 100 µs to 1 ms |
| PROFINET RT | Prioritized real-time frames | Update times commonly from about 1 ms and up |
| PROFINET IRT | Time-scheduled bandwidth reservation with synchronization | Cycles down to about 31.25 µs |
| EtherNet/IP with CIP Sync and Motion | Producer/consumer I/O at the Requested Packet Interval (RPI), with synchronized time for motion | RPI configurable, with practical minimums depending on devices |
| Sercos, POWERLINK | Time-slotted cyclic communication | Sub-millisecond to millisecond cycles |
| Modbus TCP | Polled request/response over TCP | Non-deterministic. Typically tens of milliseconds, and spikes are possible |
| IO-Link | Master-controlled point-to-point link with fixed cycle times by transmission mode | COM1 (4.8 kbit/s) minimum cycle time of 18 ms, COM2 (38.4 kbit/s) 2.3 ms, COM3 (230.4 kbit/s) 0.4 ms. Actual cycle is device-dependent |
| TSN (Time-Sensitive Networking) | Standard Ethernet extensions for synchronized, scheduled, and preemptible traffic | Deterministic bounded latency when the whole path supports and configures the features |
| OPC UA (client/server) | Request/response over TCP | Not suitable for hard timing. OPC UA PubSub over TSN targets deterministic transport |
| Wi-Fi, cellular | Shared-medium or scheduled radio | Latency and jitter vary with interference and load. Use for non-critical data unless the specific deployment is characterized |

The figures are representative. Product specifications, device count, and configuration determine what is achievable, so check datasheets and measure. For IO-Link, the end-to-end latency of a tool-side sensor is the IO-Link device and master cycle plus the master's transfer to the fieldbus, the fieldbus cycle, and the PLC or robot scan.

#### Ethernet Timing Arithmetic

A frame on the wire occupies time proportional to its length. Including the 8-byte preamble and the 12-byte inter-frame gap, a minimum Ethernet frame is 84 bytes on the wire (672 bits), and a maximum standard frame is 1538 bytes (12304 bits). The transmission time is:

$$t_{frame} = \frac{L_{bits}}{R}$$

At $R = 100$ Mbit/s:

$$t_{min} = \frac{672}{100 \times 10^{6}} = 6.72\ \mu\text{s}, \qquad t_{max} = \frac{12304}{100 \times 10^{6}} = 123.04\ \mu\text{s}$$

For a store-and-forward path with $H$ switch hops, per-hop processing $t_{proc}$, queuing delay $t_{queue}$, and cable propagation $t_{prop}$ (about 5 ns per meter in copper):

$$t_{net} = \sum_{h=1}^{H}\left(t_{frame} + t_{proc,h} + t_{queue,h}\right) + t_{prop}$$

**Example**

A small real-time frame crosses 3 store-and-forward hops at 100 Mbit/s with 5 µs processing per hop.

- Idle network: $3 \times (6.72 + 5) \approx 35$ µs
- Worst case, with each hop blocked by one maximum-size best-effort frame already in transmission: $3 \times (6.72 + 5 + 123.04) = 3 \times 134.76 \approx 404$ µs

Non-real-time traffic on the same links can therefore add several hundred microseconds of jitter. At gigabit speed the blocking is about ten times shorter. Frame preemption, traffic scheduling, and traffic segregation address the same problem structurally.

#### Network Design Practices

| Practice | Benefit |
| --- | --- |
| Separate real-time control traffic from IT, video, and bulk traffic (separate network, VLAN with prioritization, or TSN scheduling) | Removes queuing behind bulk frames |
| Use priority tagging (IEEE 802.1p) with switches that honor it | Real-time frames bypass lower-priority queues |
| Limit hop count and avoid long daisy chains where the protocol accumulates delay | Bounds accumulated latency |
| Use managed industrial switches with known latency data | Documented, repeatable delay |
| Use wired links for control-critical tool signals | Avoids radio variability |
| Monitor lost frames, link flaps, and cycle statistics | Detects degradation before it becomes a fault |

TSN refers to a family of IEEE 802.1 and 802.3 standards. The relevant mechanisms are time synchronization (IEEE 802.1AS, a profile of PTP), scheduled traffic (IEEE 802.1Qbv, the time-aware shaper), frame preemption (IEEE 802.1Qbu with IEEE 802.3br), and seamless redundancy (IEEE 802.1CB). Benefits appear only when every device and switch on the path implements and is configured for the needed features.

For small-packet socket protocols (for example vendor gripper command strings over TCP), disable Nagle's algorithm on the sender, since it can hold small packets while waiting for acknowledgment, and delayed acknowledgments can add tens of milliseconds:

```python
import socket

def open_low_latency_socket(host, port, timeout_s=1.0):
    s = socket.create_connection((host, port), timeout=timeout_s)
    s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)   # send small packets immediately
    return s
```

Even with this, TCP retransmissions can add delay after packet loss, so TCP is not deterministic.

### Time Synchronization

When actions on different devices must align in time (multi-axis tool motion, camera trigger plus gripper, scheduled commands), they need a common time base.

| Mechanism | Description | Typical quality |
| --- | --- | --- |
| EtherCAT distributed clocks | Slaves align local clocks to a reference clock | Typically sub-microsecond in well-configured systems |
| IEEE 1588 PTP with hardware timestamping | Master-slave clock synchronization using NIC and switch timestamps | Sub-microsecond is achievable with hardware support |
| PTP with software timestamping | Timestamps taken in the OS | Tens of microseconds to worse, depending on load |
| NTP | Network time via software | Millisecond-level, unsuitable for control timing |
| Hardware trigger lines | A physical signal fires all devices simultaneously | Limited only by wiring and device response |

Time-stamping rules:

- Stamp data at **acquisition** (at the sensor or interface), not at the arrival time in software. Arrival time includes variable transport delay.
- Carry the acquisition timestamp with the data so consumers can compensate for age (for example, a camera image stamped at exposure).
- Use a monotonic clock for measuring intervals, and a synchronized clock for correlating events across devices.

### Tool-Level Timing Elements

#### Pneumatic and Solenoid Actuation

Total response is electrical (coil build-up), mechanical (valve spool), and pneumatic (flow, pressure build-up, cylinder motion). Representative solenoid valve switching times are in the range of a few milliseconds to about 20 ms ([Inference]: depends strongly on valve size and type). Tubing length and diameter affect fill time, and the cylinder's stroke time depends on load and flow restriction. Mount valves close to the actuator, use short tubes, and size flow paths for the required speed. Measure the response with a position or pressure sensor.

#### Vacuum Build-Up

An idealized evacuation time for a volume $V$ with an effective volumetric flow rate $S$ at the cup (assumed constant) from atmospheric pressure $p_0$ to a target absolute pressure $p_t$:

$$t_{evac} \approx \frac{V}{S}\ln\frac{p_0}{p_t}$$

**Example:** $V = 0.05$ L (cup plus hose), $S = 20$ L/min, $p_0 = 100$ kPa, $p_t = 40$ kPa absolute (60 kPa vacuum):

$$t_{evac} \approx \frac{0.05}{20}\ln\frac{100}{40} = 0.0025 \times 0.916\ \text{min} = 0.00229\ \text{min} \approx 137\ \text{ms}$$

Real ejectors lose flow as vacuum rises, and leaks, porous parts, and seal conditions lengthen the time, so this value is a lower bound. Include it in the grip-confirmation timeout and cycle-time estimate, along with the vacuum switch or sensor filter time.

#### Electric and Servo Grippers

The gripper's own controller closes position, velocity, and current loops internally at high rates. The robot-side interface adds communication latency to setpoints and to feedback such as "object detected." Do not assume the first status read after a command reflects the new command. A driver should wait for a moving or acknowledge indication, or apply a guard time, before accepting "in position" status.

#### Force/Torque Sensing and Filtering

A tool-mounted force/torque sensor may sample at kHz rates, but its internal filter, interface update rate, and any additional software filter add delay. Compute the total group delay of the filter chain and include it in the loop analysis above. Prefer the lightest filtering that gives acceptable noise, and consider moving the filter closer to the sensor so its delay is known and fixed.

### Design Patterns for Deterministic Tool Control

| Pattern | Idea | Benefit | Trade-off |
| --- | --- | --- | --- |
| Local fast loop | Run the inner control loop on the tool or drive, and send only setpoints and limits | Insensitive to link jitter | Needs a capable tool controller |
| Hardware trigger | Wire a timed digital output or hardware line directly from the motion layer to the tool | Microsecond-scale determinism | Less flexible, fixed wiring |
| Path-synchronous trigger | Fire an output on a path position or time offset, evaluated by the motion controller | Aligns tool action with motion | Resolution limited by the controller's cycle |
| Time-stamped scheduled action | Send "execute at time $T_0$" to a device with a synchronized clock | Converts variable network delay into a fixed known delay | Requires time sync and early delivery |
| Latency compensation by lead | Shift the trigger earlier by the known mean latency | Removes constant delay | Does not remove jitter |
| Prediction (for example a Smith predictor or state estimator) | Model the known delay in the controller | Allows higher bandwidth in a delayed loop | Needs an accurate delay and plant model |
| Interrupt or event-driven handling | React on the event instead of polling | Removes up to one polling period of delay | Interrupt latency must be bounded |
| Double buffering and staleness checks | Pass data through buffers with timestamps and reject old data | Prevents acting on stale data | Adds some state handling |
| Graceful degradation | Define reduced behavior on deadline miss | Avoids undefined actions | More states to test |

A guide for deciding where a function belongs:

```mermaid
flowchart TD
    A[Tool function to implement] --> B{Required response time under 1 ms}
    B -->|Yes| C[Hardware or device-local logic]
    B -->|No| D{Required response time under 10 ms}
    D -->|Yes| E[Robot controller or isochronous PLC task]
    D -->|No| F{Is timing jitter critical to process quality}
    F -->|Yes| G[Time-stamped scheduled action or path-synchronous trigger]
    F -->|No| H[Standard PLC or application logic with handshake]
    C --> I[Report state and result upward at a slower rate]
    E --> I
    G --> I
    H --> I
```

The time-stamped scheduled-action pattern replaces "do it now" with "do it at time $T_0$." The delivery must arrive before the execution time with margin:

$$t_{exec} - t_{send} \ge t_{net,max} + t_{margin}$$

Here $t_{net,max}$ is the worst-case network and processing latency to the device, and $t_{margin}$ covers clock error and uncertainty. The pattern turns variable delay into a constant, known one, at the cost of some added fixed latency.

```mermaid
sequenceDiagram
    autonumber
    participant R as Robot Controller
    participant N as Network
    participant T as Tool Controller
    Note over R,T: Clocks synchronized by PTP or bus distributed clocks
    R->>N: Command open valve at execute time T0 plus 25 ms
    N->>T: Frame delivered after a variable delay of 0.2 to 3 ms
    T->>T: Buffer command and compare with synchronized clock
    Note over T: Wait until local time equals T0 plus 25 ms
    T->>T: Switch output at the scheduled time
    T-->>R: Report actual execution timestamp and status
    R->>R: Compare scheduled and actual time and log deviation
```

### Middleware and ROS 2 Timing Considerations

ROS 2 is a general-purpose robotics middleware. By default it is not hard real-time, and timing depends on how the system is built and configured.

| Topic | Consideration |
| --- | --- |
| Control loop thread | Run the control loop (for example the `ros2_control` controller manager's update loop) in a real-time-scheduled thread, and keep non-real-time communication in other threads |
| Real-time safety in the loop | Avoid dynamic allocation, blocking calls, and unbounded logging in code called from the loop. Use real-time-safe buffers to exchange data |
| Executors and callback groups | Callback execution order and thread usage affect latency. A long-running callback can delay timers and subscriptions on a single-threaded executor |
| DDS middleware | Transport adds latency and jitter, and implementations differ. Use the same RMW across the system and measure |
| QoS policies | Reliability, history depth, deadline, and lifespan settings affect latency and staleness detection. The deadline QoS can signal when expected data stops arriving |
| Intra-process communication | Avoids serialization and network overhead for components in the same process |
| Tracing | Use `ros2_tracing` (LTTng-based) to measure callback durations and message latency |
| Language and memory | Prefer C++ or Rust with preallocated buffers for time-critical code, and use Python for supervisory logic |
| Network | Keep control traffic on a dedicated or prioritized network, and avoid sharing links with images or point clouds |

### Failure Detection: Watchdogs, Deadlines, and Overruns

Every real-time design needs a defined response to timing failure.

| Mechanism | Purpose | Design rule |
| --- | --- | --- |
| Heartbeat and watchdog | Detect a stalled peer or link | Watchdog time $T_{wd} \ge n\,T_{cycle} + J_{max}$, where $n$ is the number of tolerated missed updates and $J_{max}$ is the worst-case jitter |
| Deadline monitor | Detect a task that finishes too late | Count overruns and take the defined action |
| Sequence or timestamp check | Detect stale or reordered data | Reject data older than a maximum age |
| Output watchdog in the device | Put the tool in a defined state if commands stop | Configure hold, release, or stop per the hazard analysis |
| Fault latching | Prevent automatic restart after a timing fault | Require explicit recovery with verified state |

Overrun policy options:

| Policy | When appropriate |
| --- | --- |
| Skip the cycle | Soft tasks where a missed sample is tolerable |
| Repeat the last output for a limited number of cycles | Control loops that tolerate brief gaps, with a bound |
| Degrade to a reduced mode | Process tools that can continue at lower performance |
| Stop and enter a safe state | Hard-deadline functions where a miss is unacceptable |

Do not rely on the last commanded value being held indefinitely when communication drops. A held command can keep a spindle running, a valve open, or a gripper closing with no supervisor.

### Safety-Related Timing

Standard real-time behavior does not make a function safety-rated. Safety functions (E-stop, guard interlocks, safe tool release, safe power removal) use certified components and architectures, and their response time is calculated from certified data. A general form of the safety function response time is:

$$T_{SRT} = T_{sensor} + T_{comm,in} + T_{logic} + T_{comm,out} + T_{actuator}$$

Considerations:

- Safe fieldbus protocols (for example PROFIsafe, CIP Safety, FSoE) use watchdog times that must exceed the worst-case communication delay with margin, while staying short enough to meet the required response time.
- Standard handshake or sequencing signals must not be the only protection against a hazard. Safety logic independently ensures the hazardous condition cannot occur.
- The tool's safe state on loss of power, air, or communication is a hazard-analysis decision, usually implemented in hardware (spring-return valves, self-locking mechanisms).
- Relevant standards include ISO 10218-1/-2, ISO/TS 15066 for collaborative operation, ISO 13849-1, and IEC 62061. Check current editions and applicability.
- Retain the timing evidence (calculations, datasheets, test records) for the safety validation file.

### Measurement and Verification

| Method | What it measures | Notes |
| --- | --- | --- |
| Oscilloscope or logic analyzer on I/O lines | Wire-level latency and jitter from command output to device response | The most reliable method for I/O timing. Trigger on the command edge and measure the response |
| Loopback test (output wired to input) | Round-trip delay including the scan and bus | One-way delay is not necessarily half of the round trip |
| High-speed camera or position sensor | Mechanical result (finger motion, valve movement, bead start) | Captures the physical effect, which is what matters to the process |
| `cyclictest` | OS wake-up latency | Does not include application or I/O latency |
| Application timestamps with a monotonic clock | Loop period, execution time, overruns | Log efficiently, since logging itself can disturb timing |
| Packet capture with hardware timestamps | Network latency and jitter | Needs capable NICs, taps, or switches |
| `ros2_tracing` / LTTng | Callback and message latency in ROS 2 | Version- and setup-dependent |
| PLC diagnostics | Scan time (current, min, max), task jitter and overruns | Read these during worst-case operation |
| Fieldbus diagnostics | Cycle time, lost frames, clock offset, link errors | Use during long tests |

Measurement rules:

1. **Test under worst-case load.** Run vision processing, HMI activity, logging, network traffic, tool changes, and thermal soak at the same time.
2. **Test for a long duration.** Rare outliers appear over hours or days. At 1 kHz, a 24-hour run is about 86.4 million samples.
3. **Report percentiles and the maximum**, not only the mean. The observed maximum is a lower bound on the true worst case, so a clean test does not prove a bound.
4. **Record the conditions** (software versions, configuration, load, temperature) with every result.
5. **Re-measure after changes** to the OS, firmware, network, or application.

**Example**

A small script to summarize a latency log (one value in microseconds per line):

```python
#!/usr/bin/env python3
"""Summarize timing logs. Input: one latency value in microseconds per line."""
import sys
import numpy as np


def summarize(values_us, deadline_us=None):
    a = np.asarray(values_us, dtype=float)
    out = {
        "samples": int(a.size),
        "min_us": float(a.min()),
        "mean_us": float(a.mean()),
        "std_us": float(a.std(ddof=1)) if a.size > 1 else 0.0,
        "p50_us": float(np.percentile(a, 50)),
        "p99_us": float(np.percentile(a, 99)),
        "p99.9_us": float(np.percentile(a, 99.9)),
        "max_us": float(a.max()),
        "spread_us": float(a.max() - a.min()),
    }
    if deadline_us is not None:
        out["deadline_misses"] = int((a > deadline_us).sum())
    return out


if __name__ == "__main__":
    data = np.loadtxt(sys.argv[1])
    deadline = float(sys.argv[2]) if len(sys.argv) > 2 else None
    for key, value in summarize(data, deadline).items():
        print(f"{key:>16}: {value}")
```

**Output**

An illustrative result for a 1 kHz control task over one hour (values depend entirely on hardware, configuration, and load):



```
         samples: 3600000
          min_us: 4.0
         mean_us: 11.3
          std_us: 3.2
          p50_us: 10.0
          p99_us: 21.0
        p99.9_us: 34.0
          max_us: 87.0
       spread_us: 83.0
 deadline_misses: 0
```

In this example the maximum is 87 µs against a 1000 µs period, so the task has wide margin, but the 83 µs spread (not the 11 µs mean) is the figure to use when estimating timing-induced position error.

### Worked Latency Budget

Compare two ways to trigger a dispensing valve at a path position. All values are illustrative ([Inference]: replace them with datasheet and measured values). The robot's output update is assumed to follow a 4 ms interpolation cycle, and the PLC runs a 5 ms scan.

| Segment | Direct path: robot controller to valve terminal on the fieldbus | PLC-mediated path |
| --- | --- | --- |
| Robot output update | 0 to 4 ms | 0 to 4 ms |
| Bus hop, robot to PLC | not used | 1 to 2 ms |
| PLC processing | not used | 0 to 10 ms (up to $2\,T_{scan}$) |
| Bus hop to valve terminal | 1 to 2 ms | 1 to 2 ms |
| Valve switching | 9 to 11 ms | 9 to 11 ms |
| Fluid response at the nozzle | 6 to 8 ms | 6 to 8 ms |
| **Total minimum** | **16 ms** | **17 ms** |
| **Total maximum** | **25 ms** | **37 ms** |
| **Spread** | **9 ms** | **20 ms** |
| **Mean** | **20.5 ms** | **27 ms** |

At a tool speed of 0.5 m/s:

| Result | Direct path | PLC-mediated path |
| --- | --- | --- |
| Lead distance to compensate the mean ($v \cdot t_{mean}$) | 10.25 mm | 13.5 mm |
| Residual error from spread ($\pm \tfrac{1}{2}\,v\,\Delta t$) | $\pm 2.25$ mm | $\pm 5$ mm |

The PLC-mediated path is more than twice as uncertain, mostly because of the asynchronous PLC scan. Options to improve it are routing the time-critical trigger directly from the robot controller to the valve terminal, running the trigger logic in an isochronous or fast periodic PLC task, using a hardware-timed output, or sending a time-stamped scheduled command. The PLC can still supervise the process (pressure, flow, faults) without being in the trigger path.

### Commissioning and Verification Checklist

1. Document every timing-critical function with its required response time, allowed jitter, and the consequence of a miss.
2. Draw the full command and feedback path for each function, with owner and period for each segment.
3. Build a latency budget (minimum, mean, maximum) from datasheets, then replace each entry with a measurement.
4. Configure real-time scheduling, memory locking, core isolation, and power settings on any PC-based controller, and run a latency test under load.
5. Verify PLC scan time (minimum, maximum) and the configured bus cycle in all operating modes.
6. Verify clock synchronization status and offset where timestamps or scheduled actions are used.
7. Measure end-to-end timing with an oscilloscope or logic analyzer for every hardware-timed or path-synchronous function, and with a position or camera measurement for the physical result.
8. Apply and verify latency compensation (lead distance or time) and confirm that residual error is within tolerance.
9. Inject faults: unplug a cable, stall a task, load the CPU, saturate the network, drop frames. Confirm that watchdogs and device-local behavior match the hazard analysis.
10. Run a long soak test with worst-case concurrent load, and review maximum latency, overruns, lost frames, and fault counts.
11. Archive software versions, firmware versions, configuration files, and the test results with the commissioning record.
12. Re-run the timing tests after any change to the operating system, firmware, network topology, or application.

### Common Pitfalls

1. **Designing to average latency.** The worst case and the spread set margins and process error.
2. **Ignoring the asynchronous phase.** A PLC scan, polling loop, or bus cycle can add up to a full period (or two scans) of delay.
3. **Summing delays only partially.** Filters, sensor internals, and communication in both directions all consume phase margin.
4. **Closing a fast loop over a slow or jittery link.** Keep the inner loop on the device, and send setpoints and limits.
5. **Assuming a fieldbus is deterministic because it is Ethernet.** Determinism depends on the protocol, the scheduling mechanism, and the whole network path.
6. **Mixing bulk traffic and control traffic on the same links.** A single maximum-size frame can block a real-time frame for over 100 µs per hop at 100 Mbit/s.
7. **Trusting a desktop or default OS configuration.** Page faults, frequency scaling, and unrelated processes cause outliers.
8. **Doing blocking work in a real-time loop.** Allocation, logging, and I/O waits break bounded execution time.
9. **Unbounded priority inversion.** Shared locks between real-time and non-real-time code need priority inheritance or lock-free design.
10. **Reading stale status after a command.** The first reading may reflect the previous state, so use a guard time or acknowledge flag.
11. **Using arrival time instead of acquisition time.** Variable transport delay corrupts correlation and compensation.
12. **Holding the last command on communication loss.** Use device-side watchdogs and defined fail states.
13. **Treating a clean test as a proof of a bound.** An observed maximum is a lower bound, so test long and under stress.
14. **Treating standard real-time as safety.** Safety timing is established with certified components and calculations.
15. **Testing only with an idle system.** Concurrent vision, HMI, diagnostics, and network load change the results.

**Conclusion**

Real-time behavior in tooling comes from structure. Place each loop at the lowest level that can serve it, with fast loops in device electronics and slow decisions in PLCs and applications. Account for every delay, from sampling and filtering through communication and mechanics, before choosing gains and compensation. Choose communication and scheduling mechanisms for bounded worst-case latency rather than good average behavior, and use hardware or time-stamped scheduled actions where jitter would harm the process. Define what happens when timing fails, keep safety functions in a safety-rated architecture, and verify the result with measurements taken on the real system under worst-case load.

**Related Topics**

- Time-Sensitive Networking (TSN) configuration for robot cells
- IEEE 1588 PTP and EtherCAT distributed clock setup
- PREEMPT_RT and Xenomai tuning for robot controllers and tool controllers
- PLC isochronous tasks, timed outputs, and position-compare outputs
- Path-synchronous triggering and on-the-fly tool control
- Force and impedance control loop design with delay and filtering
- Smith predictors and delay-compensating control for networked tools
- `ros2_control` real-time design, executors, and DDS quality of service
- Latency budgeting and worst-case execution time analysis
- Safety function response time calculation and safe fieldbus watchdog configuration
- Oscilloscope, logic analyzer, and tracing methods for latency measurement
- Vacuum, pneumatic, and solenoid response-time modeling