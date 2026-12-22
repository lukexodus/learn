## Time Triggered Architectures and Cyclic Executives


### Overview

A **time-triggered (TT)** system initiates every activity (task execution, message transmission, sensor sampling, actuator output) at **predetermined points in time** taken from a globally known schedule. An **event-triggered (ET)** system instead reacts to events (interrupts, message arrivals) as they occur, and a scheduler (typically priority-based) arbitrates among the resulting demands. The two paradigms trade flexibility against predictability.

The simplest and oldest realization of the time-triggered idea is the **cyclic executive**: a single control loop that calls a fixed sequence of procedures at fixed times, repeating forever. Cyclic executives and their descendants (table-driven schedulers, time-triggered operating systems, time-triggered networks such as TTEthernet, FlexRay, and TTP) underpin many safety-critical systems in avionics, automotive, railway, and industrial automation, because the timing behavior can be **verified before deployment by inspection of a static table**, with no run-time scheduling decisions to analyze.

This reference covers:

- the time-triggered versus event-triggered paradigms and their trade-offs;
- cyclic executive structure: major cycle, minor cycle (frame), and frame constraints;
- schedule construction, including the frame-size rules, task slicing, and a worked example;
- implementation patterns in C (timer-driven loop, table-driven dispatcher, overrun detection);
- handling aperiodic work, interrupts, and mode changes;
- time-triggered communication (TDMA buses, TTEthernet, FlexRay, TSN) and clock synchronization;
- time-triggered operating systems and standards (OSEK/AUTOSAR schedule tables, ARINC 653);
- fault tolerance and error containment;
- a robotics case study, comparison with fixed-priority scheduling, and common pitfalls.

**Key Points**

- In a TT system, the schedule *is* the proof: if the table is feasible and each task's WCET fits its slot, deadlines are met by construction.
- Predictability and determinism come at the price of flexibility: changing a task parameter usually means recomputing the whole schedule.
- Cyclic executives need no preemption, semaphores, or priority protocols for tasks within a frame, because the schedule serializes access.
- The WCET assumption is load-bearing: an overrun in one slot shifts or corrupts every later slot unless it is detected and contained.

---

### Time-Triggered versus Event-Triggered

| Aspect | Time-triggered | Event-triggered |
| --- | --- | --- |
| Activation | Global clock, static schedule | Interrupts, message arrival, external events |
| Scheduling decisions | Made offline | Made online (priority-based or dynamic) |
| Timing verification | Inspect the table, check WCET fits | Schedulability analysis (response time analysis, utilization tests) |
| Jitter | Very low, bounded by clock and dispatch accuracy | Depends on interference, blocking, and preemption |
| Responsiveness to sporadic events | Limited to polling at known instants, latency up to one polling period | Immediate (subject to priority and blocking) |
| Resource sharing | Serialized by schedule, often no locks needed | Needs resource protocols (priority inheritance, ceiling) |
| Flexibility, dynamic load | Low: schedule is rigid | High: adapts to load and arrivals |
| Processor utilization | Can be lower, because slots are sized for WCET and aperiodic capacity is reserved | Can be higher under typical load |
| Composability | High: subsystems can be integrated if their time windows do not overlap | Lower: interactions through shared priorities and resources |
| Fault containment | Natural: a babbling node cannot occupy others' slots (with bus guardians) | Needs explicit budget enforcement and rate limiting |
| Certification | Often easier to argue (determinism) | Possible, requires more analysis evidence |

Kopetz (a principal proponent of the time-triggered approach) frames the choice in terms of **state versus event information**: time-triggered systems exchange periodic *state* messages (the latest value of an observation), whereas event-triggered systems exchange *event* messages (every occurrence matters, queues are needed). State messages are idempotent, avoid queue overflow, and simplify replica determinism, while event messages preserve every occurrence at the cost of buffering and flow control.

Many real systems are **hybrid**: a time-triggered core for control loops and safety functions, with event-triggered extensions (for example, polling servers, interrupt-driven I/O with bounded rates, or event-triggered traffic in dedicated bus windows).

---

### The Cyclic Executive

#### Structure

A cyclic executive repeats a **major cycle** (also called the hyperperiod or macro cycle) made up of a fixed number of equal-length **minor cycles** (also called **frames**). At the start of each frame, a timer interrupt (or a hardware clock tick) releases the frame's procedures, which run in a fixed order to completion. If the frame's work finishes early, the processor idles until the next frame boundary.

```mermaid
flowchart TD
    A["Timer tick: frame k begins"] --> B["Run procedures assigned to frame k<br/>in fixed order, to completion"]
    B --> C{"Overrun?<br/>Next tick already arrived"}
    C -->|Yes| D["Overrun handler<br/>log, degrade, or safe state"]
    C -->|No| E["Idle until next tick"]
    D --> F["k = (k + 1) mod F"]
    E --> F
    F --> A
```

Key properties:

- **No preemption** of the application procedures (only the clock interrupt and short ISRs), so no context-switch cost beyond a procedure call, and no data races between procedures that run sequentially.
- **Shared data** between procedures needs no locks, because they never execute concurrently.
- **Static memory** use is typical, with a single stack.
- The schedule is a **table** of (frame, procedure) assignments computed offline.

#### Terminology and parameters

| Symbol | Meaning |
| --- | --- |
| $T_i$ | Period of task $\tau_i$ |
| $C_i$ | WCET of task $\tau_i$ |
| $D_i$ | Relative deadline of task $\tau_i$ |
| $H$ | Major cycle, $H = \mathrm{lcm}(T_1, \dots, T_n)$ |
| $f$ | Frame (minor cycle) length |
| $F$ | Number of frames in the major cycle, $F = H/f$ |

#### Frame size constraints

The classical constraints (Baker and Shaw, 1989; popularized by Liu, *Real-Time Systems*, 2000) for choosing $f$ are:

1. **A frame must fit the longest task** (so no task needs to be split):

$$f \ge \max_i C_i$$

2. **The major cycle must be a whole number of frames** (equivalently, $f$ divides $H$):

$$\left\lfloor \frac{H}{f} \right\rfloor = \frac{H}{f}$$

3. **At least one full frame must lie between each task's release and its deadline**, so that the scheduler can see the job released before the frame boundary at which it is placed and still finish it in time:

$$2f - \gcd(T_i, f) \le D_i \quad \text{for all } i$$

Constraint 3 follows from worst-case alignment: in the worst case a job is released just after a frame starts and cannot be scheduled until the next frame starts (because the executive only dispatches at frame boundaries), and it must complete by the end of a frame that falls within its deadline.

Constraints 1 to 3 may be mutually incompatible for a given task set. When they are, split a long task into several shorter sub-tasks (**task slicing**), which relaxes constraint 1 at the cost of manually partitioning code, or adjust periods slightly (for example, shorten a period to a harmonic value, which is always safe for the task's rate requirement).

**Practical note.** Choosing **harmonic periods** (each period an integer multiple of the shortest period, for example 1, 2, 4, 8, 16 ms) gives $H = T_{\max}$, makes frame selection trivial ($f = T_{\min}$), and shrinks the schedule table.

#### Schedule construction as a packing problem

Once $f$ is chosen, the problem is to assign each *job* of each task (one per period in $H$) to a frame within its **release-to-deadline window** such that the total execution time in every frame is at most $f$. This is a bin-packing-like assignment problem and is NP-hard in general, but small instances are solved by:

- **Heuristics:** earliest-deadline-first filling, first-fit decreasing by WCET, or assigning the longest tasks first.
- **Exact methods:** integer linear programming (ILP), constraint programming, or SAT/SMT solvers, which can also optimize secondary objectives (minimize jitter of output tasks, balance frame loads, minimize slicing).
- **Network-flow formulations** for the case where all tasks can be sliced arbitrarily (Baker and Shaw's cyclic executive formulation uses a flow-based construction).

An ILP formulation: let $x_{j,k} \in \{0, 1\}$ indicate that job $j$ is placed in frame $k$, $C_j$ its WCET, and $[a_j, b_j]$ the range of feasible frames derived from its release and deadline. Then:

$$\sum_{k=a_j}^{b_j} x_{j,k} = 1 \quad \forall j, \qquad \sum_{j} C_j\, x_{j,k} \le f - \sigma \quad \forall k$$

where $\sigma$ is the per-frame overhead reserved for the dispatcher and timer ISR. Precedence constraints (a control task must run after its sensor task) become ordering constraints $k_{\mathrm{control}} \ge k_{\mathrm{sensor}}$ with in-frame order specified in the table.

---

### Worked Example

Four periodic tasks (times in ms, implicit deadlines $D_i = T_i$):

| Task | $T_i$ | $C_i$ | $U_i$ |
| --- | --- | --- | --- |
| $\tau_1$ | 4 | 1 | 0.250 |
| $\tau_2$ | 5 | 1.8 | 0.360 |
| $\tau_3$ | 20 | 1 | 0.050 |
| $\tau_4$ | 20 | 2 | 0.100 |

Total utilization $U = 0.76$.

**Major cycle:** $H = \mathrm{lcm}(4, 5, 20, 20) = 20$ ms.

**Frame size candidates.**

- Constraint 1: $f \ge \max C_i = 2$.
- Constraint 2: $f$ must divide 20, so $f \in \{2, 4, 5, 10, 20\}$ (given $f \ge 2$).
- Constraint 3: $2f - \gcd(T_i, f) \le D_i$ for all $i$.

Check $f = 4$: for $\tau_1$ ($T=4$, $\gcd(4,4)=4$): $8 - 4 = 4 \le 4$ ✓. For $\tau_2$ ($T=5$, $\gcd(5,4)=1$): $8 - 1 = 7 \le 5$ ✗. Fails.

Check $f = 2$: for $\tau_1$: $\gcd(4,2)=2$, $4 - 2 = 2 \le 4$ ✓. For $\tau_2$: $\gcd(5,2)=1$, $4 - 1 = 3 \le 5$ ✓. For $\tau_3, \tau_4$: $\gcd(20,2)=2$, $4 - 2 = 2 \le 20$ ✓. All satisfied, so $f = 2$ ms works, giving $F = 10$ frames.

Check $f = 5$: for $\tau_1$ ($\gcd(4,5)=1$): $10 - 1 = 9 \le 4$ ✗. Fails.

So $f = 2$ ms is the only candidate satisfying all constraints.

**Feasibility concern.** With $f = 2$, $\tau_2$ has $C = 1.8$ ms, leaving only 0.2 ms in any frame where it runs, and $\tau_4$ ($C = 2$) fills a frame entirely. The packing must place, over 10 frames of 2 ms (20 ms of capacity, 15.2 ms demanded over the major cycle):

- $\tau_1$: 5 jobs of 1 ms (one per 4 ms window).
- $\tau_2$: 4 jobs of 1.8 ms (one per 5 ms window).
- $\tau_3$: 1 job of 1 ms.
- $\tau_4$: 1 job of 2 ms.

Total demand is $5(1) + 4(1.8) + 1 + 2 = 15.2$ ms, within the 20 ms capacity, but individual frames hold at most 2 ms, and placing a 1.8 ms job in a frame leaves only 0.2 ms, so no other task (all need at least 1 ms) can share that frame. Placement windows (frame indices 0 to 9, frame $k$ covers $[2k, 2k+2)$):

| Job | Release | Deadline | Feasible frames |
| --- | --- | --- | --- |
| $\tau_1$ jobs | 0, 4, 8, 12, 16 | 4, 8, 12, 16, 20 | released at $r$ may run in the frame starting at or after $r$ and ending by $r+4$: frames $\{r/2, r/2+1\}$ |
| $\tau_2$ jobs | 0, 5, 10, 15 | 5, 10, 15, 20 | frame must start at or after $r$ and end by $r + 5$ |
| $\tau_3$, $\tau_4$ | 0 | 20 | any frame |

Because $\tau_2$'s releases (0, 5, 10, 15) are not multiples of 2, a job released at 5 can first run in the frame starting at 6 (frame 3) and must end by 10, so frames 3 or 4; the job released at 15 can run in frames 8 (starting at 16) or 9 (ending by 20 means frame 9 ends exactly at 20, which is allowed). The assignment below is feasible:

| Frame | Start (ms) | Contents | Load (ms) |
| --- | --- | --- | --- |
| 0 | 0 | $\tau_2$ (job 0) | 1.8 |
| 1 | 2 | $\tau_1$ (job 0), $\tau_3$ | 2.0 |
| 2 | 4 | $\tau_1$ (job 1) | 1.0 |
| 3 | 6 | $\tau_2$ (job 1) | 1.8 |
| 4 | 8 | $\tau_1$ (job 2) | 1.0 |
| 5 | 10 | $\tau_2$ (job 2) | 1.8 |
| 6 | 12 | $\tau_1$ (job 3) | 1.0 |
| 7 | 14 | $\tau_4$ | 2.0 |
| 8 | 16 | $\tau_1$ (job 4) | 1.0 |
| 9 | 18 | $\tau_2$ (job 3) | 1.8 |

Verification of windows:

- $\tau_1$ job 0 (release 0, deadline 4): frame 1 (ends at 4) ✓. Job 1 (release 4, deadline 8): frame 2 (ends at 6) ✓. Job 2 (release 8, deadline 12): frame 4 (ends at 10) ✓. Job 3 (release 12, deadline 16): frame 6 (ends at 14) ✓. Job 4 (release 16, deadline 20): frame 8 (ends at 18) ✓.
- $\tau_2$ job 0 (release 0, deadline 5): frame 0 ✓. Job 1 (release 5, deadline 10): frame 3 starts at 6 ≥ 5, ends at 8 ≤ 10 ✓. Job 2 (release 10, deadline 15): frame 5 starts at 10, ends at 12 ✓. Job 3 (release 15, deadline 20): frame 9 starts at 18 ≥ 15, ends at 20 ≤ 20 ✓.
- $\tau_3$ and $\tau_4$: any frame within $[0, 20]$ ✓.

The schedule is feasible but tight (two frames at 100% load, some at 90%), and a 1.8 ms WCET with a 2 ms frame leaves only 10% margin. Remedies include slicing $\tau_2$ into two 0.9 ms sub-tasks to pack more flexibly, using a faster processor, or reducing $C_2$.

> The release-to-frame mapping above assumes a job is dispatched at the first frame boundary at or after its release. A job released mid-frame is *not* started until the next boundary, which is why constraint 3 charges up to one extra frame.

---

### Implementation Patterns

#### Pattern 1: Timer-driven frame loop

```c
#include <stdint.h>
#include <stdbool.h>

#define NUM_FRAMES 10

typedef void (*Proc)(void);

extern void sensor_read(void);
extern void control_law(void);
extern void estimator(void);
extern void telemetry(void);
extern void actuator_write(void);

/* Static schedule table: NULL-terminated list per frame. Computed offline. */
static const Proc schedule[NUM_FRAMES][4] = {
    /* 0 */ { sensor_read, control_law, actuator_write, 0 },
    /* 1 */ { sensor_read, estimator,   control_law,    actuator_write },
    /* ... remaining frames generated by the offline schedule tool ... */
};

static volatile uint32_t tick_pending = 0;   /* set by timer ISR */
static volatile uint32_t overruns     = 0;

/* Timer ISR: fires every frame period (hardware timer, auto-reload) */
void timer_isr(void) {
    if (tick_pending) {
        overruns++;          /* previous frame still running: overrun */
    }
    tick_pending = 1;
}

void cyclic_executive(void) {
    uint32_t frame = 0;
    for (;;) {
        while (!tick_pending) { /* idle: could enter low-power wait */ }
        tick_pending = 0;

        for (int i = 0; i < 4 && schedule[frame][i]; ++i) {
            schedule[frame][i]();       /* run to completion */
        }

        frame = (frame + 1u) % NUM_FRAMES;
    }
}
```

Notes on behavior:

- The timer must be driven by a hardware **auto-reload** so that frame boundaries do not drift (a software re-arm inside the loop accumulates the loop's own latency).
- `tick_pending` and `overruns` are shared between the ISR and the loop, so on real hardware they need atomic access or appropriate memory barriers for the platform.
- The "idle" wait should use a low-power wait-for-interrupt instruction where available, bearing in mind that wake-up latency from deep sleep states adds jitter to the frame start.

#### Pattern 2: POSIX absolute-time loop (Linux, PREEMPT_RT)

```c
#define _GNU_SOURCE
#include <time.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

#define FRAME_NS   2000000L          /* 2 ms minor cycle */
#define NUM_FRAMES 10
#define NSEC_PER_SEC 1000000000L

typedef void (*Proc)(void);
extern const Proc schedule[NUM_FRAMES][4];

static inline void add_ns(struct timespec *t, long ns) {
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) { t->tv_nsec -= NSEC_PER_SEC; t->tv_sec++; }
}

static inline int64_t diff_ns(const struct timespec *a, const struct timespec *b) {
    return (int64_t)(a->tv_sec - b->tv_sec) * NSEC_PER_SEC + (a->tv_nsec - b->tv_nsec);
}

void run_executive(void) {
    struct timespec next, now;
    clock_gettime(CLOCK_MONOTONIC, &next);
    add_ns(&next, FRAME_NS);
    uint32_t frame = 0;
    uint64_t overruns = 0;

    for (;;) {
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);

        for (int i = 0; i < 4 && schedule[frame][i]; ++i) {
            schedule[frame][i]();
        }

        add_ns(&next, FRAME_NS);                 /* absolute schedule: no drift */
        clock_gettime(CLOCK_MONOTONIC, &now);
        if (diff_ns(&now, &next) > 0) {          /* frame work ended after next boundary */
            overruns++;
            /* application policy: log, skip frames, degrade, or safe-stop */
        }
        frame = (frame + 1u) % NUM_FRAMES;
    }
}
```

This requires the usual real-time setup (SCHED_FIFO, pinned core, `mlockall`, interrupt affinity). A user-space cyclic executive on a general-purpose kernel provides soft timing guarantees only, and the achieved jitter should be measured on the target.

#### Pattern 3: Table-driven dispatcher with time offsets

When several tasks per frame must start at precise offsets (for example, an actuator output at a fixed time to minimize output jitter), the table stores a **start offset** and optional **latest finish time**:

```c
typedef struct {
    uint32_t offset_us;       /* start offset within frame */
    uint32_t budget_us;       /* WCET-based budget */
    void   (*proc)(void);
} Slot;
```

The dispatcher waits for the offset (using a hardware timer compare) before calling the procedure, measures its elapsed time, and flags a budget violation. Fixed output instants minimize **output jitter**, which is often more valuable for control than minimizing average latency.

---

### Dealing with Aperiodic and Sporadic Work

Pure cyclic executives handle only periodic work. Practical systems need to deal with sporadic events (button, fault signal, message arrival).

| Technique | Description | Trade-off |
| --- | --- | --- |
| Polling task | A periodic task checks a flag or queue every period $T_p$ | Worst-case event latency is $T_p$ plus execution of the polling task, and CPU is consumed even when no events occur |
| Slack stealing | Execute aperiodic work in slack left in frames, using precomputed slack per frame | Good response time, needs offline slack computation |
| Reserved aperiodic budget | Each frame reserves a fixed budget for aperiodic work | Bounded impact, wasted capacity if unused |
| Interrupt handler plus deferred processing | ISR does minimal work (set a flag, copy data), the real processing happens in a scheduled slot | ISR frequency must be bounded (minimum inter-arrival time), and its time is included in every frame's overhead |
| Hybrid: TT core plus ET periphery | Safety loops run time-triggered, event-driven services run in designated windows or on another core | Requires clear temporal partitioning |

**Interrupts and the schedule.** Every interrupt that can preempt a frame steals time from it. Either include a worst-case ISR budget (rate times maximum duration) in each frame's capacity ($f - \sigma$), or restrict interrupts to the clock tick and a small number of rate-limited sources. An unbounded interrupt source (for example, an unrate-limited network interface) can break the timing argument.

---

### Overrun Detection and Containment

A cyclic executive's weakness is that one overrunning procedure delays all subsequent ones. Defenses:

1. **Frame-boundary detection:** compare the timer tick count with the loop counter (as in Pattern 1) and flag an overrun when the tick arrives before the frame completes.
2. **Per-slot budgets:** time every procedure against its budget (hardware timer or cycle counter), flag violations immediately, and consider an abort mechanism where safe.
3. **Hardware watchdog:** a watchdog serviced only at a defined point of a correctly completed major cycle (or frame) resets or safes the system if the executive hangs. Service it conditionally (for example, only if a sequence of progress flags from each critical task is set) so that a stuck task is not masked by a healthy loop.
4. **Overrun policy:** decide in advance. Options include skipping the next frame's non-critical work, aborting the offending procedure at a safe point, switching to a degraded schedule, or entering a safe state. The policy must preserve data consistency.
5. **Monitoring:** log the frame index, the offending procedure, and the elapsed time for post-mortem analysis.

These mechanisms connect directly to mixed-criticality design: a trusted dispatcher with enforced budgets is what allows a lower-assurance procedure to share a frame with a higher-assurance one.

---

### Mode Changes

Real systems have operating modes (startup, nominal, degraded, shutdown, calibration), each with a different task set. In TT systems, each mode has its **own schedule table**. A mode change switches from one table to another.

Design rules:

- **Switch only at a defined instant**, typically the end of the major cycle (or of a frame in schedules designed for it), so the old table finishes consistently.
- **Precompute all tables** and the allowed transitions offline, including transition tables when direct switching would violate timing.
- **Define the state handover:** data produced by the old mode that the new mode consumes must be in a consistent, known state. Tasks present in both modes should keep the same phase where possible to avoid output jitter spikes.
- **Safe-state table:** keep one minimal schedule that the system can always switch to on a detected fault.
- **Latency of the change** is up to one major cycle, which bounds how quickly a mode request takes effect. For urgent transitions (emergency stop), use a dedicated fast path (hardware or an interrupt-driven safe-state action) rather than waiting for the cycle boundary.

AUTOSAR OS and OSEK use this idea in the form of **schedule tables** with explicit start, synchronization, and next-table chaining.

---

### Time-Triggered Communication

The time-triggered idea extends to networks. Each node transmits only in **statically assigned time slots** (TDMA, time-division multiple access), so the network schedule is known in advance, message latency and jitter are bounded by construction, and a faulty node cannot disturb others' slots if a **bus guardian** enforces the slot assignment.

| Technology | Principle | Typical domain | Notes |
| --- | --- | --- | --- |
| TTP/C (Time-Triggered Protocol) | TDMA with a membership service and fault-tolerant clock sync | Avionics, railway | Integrated fault tolerance and membership agreement |
| FlexRay | Static TDMA segment plus dynamic segment (event-triggered minislot access) | Automotive (chassis, powertrain) | Hybrid, static slots for critical signals |
| TTEthernet (SAE AS6802) | Ethernet with time-triggered, rate-constrained, and best-effort traffic classes | Avionics, space, industrial | Mixed-criticality traffic on one network |
| TSN (IEEE 802.1Qbv time-aware shaper) | Gate control lists open and close queues on a cyclic schedule, synchronized by 802.1AS | Industrial automation, automotive Ethernet | Needs network-wide time sync and schedule configuration |
| EtherCAT / PROFINET IRT | Master-driven cyclic exchange, with distributed clocks or scheduled isochronous phases | Motion control | Cyclic master schedules with sub-microsecond synchronization in distributed-clock setups [exact figures depend on hardware and configuration] |
| ARINC 664 (AFDX) | Virtual links with bandwidth allocation gaps | Avionics | Rate-constrained, not strictly time-triggered |
| CAN (time-triggered CAN, TTCAN) | Basic cycle with exclusive and arbitrating windows | Automotive, industrial | Adds a time-triggered layer over CAN arbitration |

**Network schedule synthesis.** For TSN and TTEthernet, the gate control list (or TT schedule) is computed offline, often via SMT or ILP solvers, subject to constraints on end-to-end latency, frame isolation, and link capacity. The schedule must be consistent across all switches and end systems.

```mermaid
flowchart LR
    A["Sensor node<br/>transmits in slot 1"] --> B["Time-triggered switch<br/>gate opens per schedule"]
    B --> C["Controller node<br/>receives, computes in task slot"]
    C --> D["Controller transmits<br/>command in slot 2"]
    D --> E["Time-triggered switch<br/>gate opens per schedule"]
    E --> F["Actuator node<br/>applies output at fixed instant"]
```

---

### Clock Synchronization

A distributed time-triggered system requires a **global time base** with bounded precision. Without it, the slot assignments of different nodes drift apart and messages collide or miss their windows.

Key concepts:

| Concept | Meaning |
| --- | --- |
| Precision $\Pi$ | Maximum offset between any two correct clocks at any instant |
| Accuracy | Offset relative to an external reference (UTC or GPS) |
| Drift rate $\rho$ | Maximum rate deviation of a local oscillator from real time (for example $10^{-5}$ for a typical crystal) |
| Resynchronization interval $R_{\mathrm{int}}$ | Period between synchronization rounds |

The precision achievable is approximately

$$\Pi \approx \epsilon + 2\rho R_{\mathrm{int}}$$

where $\epsilon$ is the reading error (message delay uncertainty). A longer resynchronization interval allows more drift, so there is a direct trade-off between synchronization traffic and precision. The **sparse time base** concept (Kopetz) discretizes time into globally agreed ticks that are coarser than the precision, which gives all nodes a consistent view of "simultaneous" events.

Common protocols:

- **IEEE 1588 PTP** (Precision Time Protocol), with hardware timestamping in NICs and switches, sub-microsecond accuracy in well-engineered networks [depends on hardware support and network conditions].
- **IEEE 802.1AS (gPTP)**, the profile used by TSN and automotive Ethernet.
- **Fault-tolerant averaging (for example the Welch-Lynch algorithm or FTA)** used in TTP and FlexRay, which tolerates up to $k$ faulty clocks by discarding the $k$ largest and smallest readings before averaging.
- **Dedicated sync signals** (a hardware pulse such as a SYNC0 output in EtherCAT distributed clocks) for tight multi-axis alignment.

**Byzantine clock faults.** A faulty node can report different times to different peers. Fault-tolerant sync algorithms need enough nodes (for example, $n \ge 3k + 1$ for $k$ arbitrary faults in the general case) or authenticated or guardian-based mechanisms. Dual-channel and star-coupler topologies in TTP and TTEthernet exist partly for this reason.

---

### Time-Triggered Operating Systems and Standards

| System / Standard | Relationship to time-triggered design |
| --- | --- |
| OSEK/VDX and AUTOSAR Classic OS | Schedule tables (static activation of tasks at offsets), timing protection (execution budget and inter-arrival enforcement), counters and alarms |
| ARINC 653 | Time-partitioned and space-partitioned avionics OS: a fixed major frame divided into partition windows, with each partition scheduling its own processes internally |
| TTP-OS / TTE-OS (commercial TT kernels) | Table-driven dispatch integrated with TT communication [Unverified: current product availability and naming] |
| Rubus (Arcticus / Volvo) | Component model with off-line scheduling, static and event-triggered tasks [Unverified: current status] |
| PikeOS, VxWorks 653, INTEGRITY-178 | Partitioning kernels with time windows (ARINC 653 style) |
| Linux with PREEMPT_RT, isolated cores | Can implement a TT loop in user space with absolute timers, but timing guarantees depend on configuration and measured latency |
| Xenomai / RTAI co-kernel | Dual-kernel approach for tighter latency than mainline Linux |

AUTOSAR schedule tables illustrate the concept compactly: a schedule table consists of **expiry points** at fixed offsets from the table start, each activating tasks or setting events, with a defined duration after which the table either stops, repeats, or chains to the next table. Synchronization with a global time source can adjust the table's expiry points by stretching or shortening intervals within configured bounds.

---

### Fault Tolerance in Time-Triggered Systems

The TT approach supports strong fault-tolerance architectures because the **time of every expected message is known**, and absence of a message at its slot is itself a detectable error.

- **Fail-silent nodes:** a node that detects its own error stops transmitting, which peers see as a missing message in the slot (a *detectable* omission failure).
- **Replica determinism:** redundant replicas receive the same inputs at the same instants and compute the same outputs, so voting is meaningful. TT systems make this natural because inputs are sampled at agreed instants and messages carry state.
- **Triple Modular Redundancy (TMR):** three replicas plus a voter mask a single faulty replica. In TT architectures, the voter acts at a fixed instant.
- **Bus guardians:** independent hardware that opens a node's transmit path only during its slot, preventing a babbling idiot node from monopolizing the bus.
- **Membership service:** all correct nodes agree on which nodes are alive, within a bounded time after a failure (provided by TTP/C).
- **Dual channel:** two physically separate channels carry redundant frames.

**Error containment regions.** Time-triggered design aligns with the idea of **fault containment units**: each unit (node) is an independent region whose fault must not propagate through the schedule or the network. The a-priori known schedule is the means of checking and enforcing this.

---

### Fixed-Priority versus Cyclic Executive

| Criterion | Cyclic executive / TT table | Fixed-priority preemptive |
| --- | --- | --- |
| Scheduling cost at run time | Table lookup | Priority queue operations, context switches |
| Analysis | Construct feasible table (offline), check by inspection | Response time analysis (exact for the classical model) |
| Task period flexibility | Harmonic periods strongly preferred | Any periods |
| Long tasks | Must be sliced to fit frames | Preemption handles them naturally |
| Adding a task | Recompute the schedule | Re-run analysis, usually local |
| Sporadic events | Polling or reserved slack | Natural via interrupts and sporadic servers |
| Output jitter | Very low possible (fixed instants) | Depends on interference, may need output at end of fixed-offset slot |
| Shared data | No locking inside a frame | Needs resource protocols (PIP, PCP) |
| Robustness to WCET error | Overrun directly disturbs later slots | Lower-priority tasks suffer first, high-priority tasks protected |
| Utilization achievable | Can reach 100% with a feasible table, practical limits from slicing and frame constraints | Up to 100% with exact analysis, 69% worst case for RM utilization bound |
| Maintainability | Schedule is brittle, tooling needed | Easier incremental change |

A common design is **fixed-priority within a time-triggered envelope**: ARINC 653 partitions or AUTOSAR schedule tables define the coarse temporal structure, while priority-based scheduling operates inside each window.

---

### Case Study: Time-Triggered Control Architecture for a Mobile Manipulator

**Requirements.** A 6-axis arm on a mobile base. Joint servo at 1 kHz with output jitter below 20 µs. Safety monitoring at 1 kHz. State estimation at 200 Hz. Trajectory generation at 100 Hz. Telemetry at 10 Hz. Fieldbus (EtherCAT) cycle synchronized to the control loop.

**Design.**

1. **Harmonic periods:** 1, 5, 10, 100 ms. The major cycle is $H = 100$ ms and the minor cycle $f = 1$ ms, giving $F = 100$ frames. Harmonic periods keep the table small and the frame constraints trivially satisfied.
2. **Frame content (illustrative).**

| Rate | Tasks | Placement |
| --- | --- | --- |
| Every frame (1 kHz) | Fieldbus receive, safety monitor, joint servo, fieldbus transmit | Fixed offsets within the frame, servo output at a fixed instant |
| Every 5th frame | State estimator | Rotated phase (frame $k \bmod 5 = 1$) to avoid collisions with other rate groups |
| Every 10th frame | Trajectory step | Sliced into three sub-steps (0.3 ms each) spread over consecutive frames at phase 2 |
| Every 100th frame | Telemetry packaging | Sliced into 10 pieces over 10 frames at phase 3 to bound per-frame load |

3. **Load balancing by phase offsets:** tasks of the same period are assigned different phases so that frame loads are even. The tool checks that no frame exceeds $f - \sigma$.
4. **Budget margin:** the 1 ms frame carries the 1 kHz work (for example 0.45 ms WCET total including bus transactions), the reserved dispatcher and ISR overhead (0.05 ms), and rotating slices of slower tasks, keeping the worst frame under 80% load as an engineering margin [Inference: 80% is a common margin heuristic, not a derived bound].
5. **Output jitter control:** the servo command is written at a fixed offset (for example 0.6 ms into the frame) using a hardware timer compare, independent of when the computation finished within its slot, so computation-time variation does not appear as output jitter.
6. **Synchronization:** the EtherCAT master cycle is aligned to the executive's tick. Distributed clocks keep the drives synchronized to the master, and the executive monitors the offset between the application tick and the bus cycle, treating a growing offset as a fault.
7. **Sporadic events:** emergency stop and safety-scanner inputs are handled by a hardware path to the safe-torque-off circuit and by a 1 kHz polling task in the executive for logging and reaction. Non-safety events (operator commands) arrive through a rate-limited, buffered interface and are processed by a polling slot every 10 ms.
8. **Overrun policy:** a per-slot budget monitor flags violations. A servo-slot overrun causes an immediate transition to the safe-stop schedule. A telemetry overrun skips remaining telemetry slices for that major cycle and increments a counter.
9. **Mode tables:** *init*, *nominal*, *reduced-speed (degraded)*, and *safe-stop* tables, with switches allowed only at major-cycle boundaries, except the safe-stop request, which takes effect at the next frame boundary via a pre-designed fast path.
10. **Validation:** offline schedule generator output is checked by an independent script (all deadlines, precedences, frame loads), then on-target measurements of frame-start jitter, output-instant jitter (GPIO and logic analyzer), and overrun counters during stress tests (CPU, memory, network load on other cores).

All figures above are illustrative.

---

### Schedule Generation Tooling

A practical workflow generates the table and the dispatcher code from a declarative task description, so the table is never hand-edited.

```python
from math import gcd
from functools import reduce

def lcm(a, b): return a * b // gcd(a, b)

def candidate_frame_sizes(tasks):
    """tasks: list of dicts with T, C, D (integer microseconds)."""
    H = reduce(lcm, (t["T"] for t in tasks))
    max_c = max(t["C"] for t in tasks)
    out = []
    for f in range(max_c, H + 1):
        if H % f != 0:
            continue
        if all(2 * f - gcd(t["T"], f) <= t["D"] for t in tasks):
            out.append(f)
    return H, out

if __name__ == "__main__":
    tasks = [
        {"T": 4000,  "C": 1000, "D": 4000},
        {"T": 5000,  "C": 1800, "D": 5000},
        {"T": 20000, "C": 1000, "D": 20000},
        {"T": 20000, "C": 2000, "D": 20000},
    ]
    H, frames = candidate_frame_sizes(tasks)
    print("major cycle (us):", H)
    print("valid frame sizes (us):", frames)    # expected: [2000]
```

The packing step can then be solved with an ILP or constraint solver (for example OR-Tools CP-SAT), with objective terms such as minimizing the maximum frame load or output jitter. The generator emits the table, per-frame load report, and verification artifacts, and the build pipeline fails if any constraint is violated.

---

### Practical Guidelines

1. **Prefer harmonic periods.** Adjust rates (always toward faster, never slower than required) so periods are multiples of one another.
2. **Keep the minor cycle at the fastest control rate** when possible, so the hottest loop runs every frame at a fixed offset.
3. **Slice long tasks** by design (state machines, resumable computations) instead of relying on a large frame, and keep each slice's state explicit.
4. **Reserve overhead and margin:** dispatcher cost, ISR time, cache effects after a context-free call sequence, and WCET uncertainty all consume frame capacity.
5. **Fix output instants** with timer compares, and read inputs at fixed instants as well, to separate computation jitter from I/O jitter.
6. **Use phase offsets** for same-rate tasks to balance frame loads.
7. **Generate, don't hand-write,** the schedule and dispatcher tables, and verify them automatically.
8. **Bound every interrupt source** (minimum inter-arrival time and maximum handler duration) and include it in frame capacity.
9. **Detect overruns** at slot and frame granularity and define the policy before commissioning.
10. **Control mode changes:** switch tables at known boundaries and keep a safe-state schedule.
11. **Measure on target:** WCET inputs, frame-start jitter, output jitter, and overrun counters under worst-case load.

---

### Common Pitfalls

- Choosing a frame size that violates the deadline constraint $2f - \gcd(T_i, f) \le D_i$, so a job released just after a boundary cannot meet its deadline.
- Using **optimistic WCETs**: a measured average in the table makes the whole schedule unsound.
- Letting a **software timer re-arm** inside the loop, so the frame period drifts by the loop's own latency.
- Ignoring **interrupt time** and clock tick overhead in frame capacity.
- Treating polling latency as zero: the response to a sporadic event can be as long as the polling period plus the slot position.
- Filling frames to 100% with no slack, so a small WCET increase from a library or compiler update breaks the schedule.
- Allowing a procedure to **block** (on I/O, a lock, or a variable-time call), which destroys the run-to-completion assumption.
- Hand-editing a generated table without regenerating and re-verifying it.
- Switching modes **mid-cycle** with inconsistent state, or without a verified transition.
- Servicing the watchdog unconditionally from the main loop, which hides a stuck critical task.
- Assuming a time-triggered network provides determinism without **clock synchronization** bounds, guardians, and a consistent network-wide schedule.
- Assuming a user-space loop on a general-purpose kernel is hard real time without measuring latency under load.
- Forgetting that adding or changing any task can invalidate the global schedule and require full re-verification.

---

### Choosing an Architecture

```mermaid
flowchart TD
    A["System timing requirements"] --> B{"Mostly periodic work with<br/>stringent jitter and certification needs?"}
    B -->|Yes| C{"Periods harmonic or<br/>adjustable to harmonic?"}
    B -->|No| H["Event-triggered fixed-priority<br/>or EDF with response time analysis"]
    C -->|Yes| D["Cyclic executive<br/>f = fastest period"]
    C -->|No| E{"Can long tasks be sliced<br/>and schedule tooling used?"}
    E -->|Yes| F["Table-driven TT schedule<br/>generated offline by ILP or CP"]
    E -->|No| G["Hybrid: TT partitions or schedule tables<br/>with fixed-priority inside windows"]
    D --> I{"Distributed system?"}
    F --> I
    G --> I
    I -->|Yes| J["TT network: TTEthernet, TSN, FlexRay, EtherCAT DC<br/>plus clock synchronization"]
    I -->|No| K["Single-node executive<br/>with overrun and mode-change design"]
    J --> L["Verify, measure on target, monitor at run time"]
    K --> L
```

---

**Conclusion**

Time-triggered architectures replace run-time scheduling decisions with a static, verifiable schedule: every computation and every message has a known instant, so determinism, low jitter, composability, and strong fault containment follow from the design rather than from analysis of dynamic interactions. The cyclic executive is the simplest instance. Frame sizing, task slicing, and offline schedule synthesis turn a task set into a table, and the dispatcher becomes a few lines of code. The price is rigidity: harmonic periods, careful slicing, a brittle global schedule, and strict dependence on trustworthy WCET values, with overrun detection and mode-change design as essential safeguards. In robotics and automation, time-triggered cores are most valuable for servo, safety, and fieldbus-synchronized loops, usually combined with event-triggered services for sporadic and best-effort work, supported by generated schedules, fixed output instants, bounded interrupts, clock synchronization where distributed, and on-target measurement of the timing the table assumes.

**Related Topics**

- Response Time and Schedulability Analysis for fixed-priority and EDF systems
- Worst Case Execution Time Analysis and slot budget derivation
- Jitter and Latency Measurement on target hardware
- Mixed Criticality Systems and temporal isolation
- ARINC 653 time and space partitioning
- AUTOSAR schedule tables and timing protection
- Time-Sensitive Networking (802.1Qbv, 802.1AS) schedule synthesis
- TTEthernet, FlexRay, and TTP/C protocols
- Clock synchronization algorithms (PTP, fault-tolerant averaging)
- Offline schedule synthesis with ILP, SAT, and constraint programming
- Fault-tolerant architectures: TMR, replica determinism, and bus guardians