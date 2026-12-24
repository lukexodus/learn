## Hard, Firm and Soft Real Time

### Overview

A **real-time system** is one whose correctness depends on both the logical result of a computation and the time at which that result is produced. A correct value delivered too late can be a wrong answer. The **real-time classes** (hard, firm, and soft) describe what a missed deadline means for the system: how much value a late result retains and what consequences follow.

The classification is about consequences, not speed. A robot arm's 1 kHz joint loop with a 1 ms deadline and a chemical plant's 10-minute valve sequence can both be hard real time. A web-style dashboard answering in 5 ms is still soft real time at best.

**Key Points**

- **Hard**: a deadline miss is a system failure with potentially catastrophic consequences. It must be provably impossible, or covered by an independent safety mechanism.
- **Firm**: a late result is worthless and is discarded, but occasional misses do not cause harm. The miss rate must be bounded.
- **Soft**: a late result still has decreasing value. Performance degrades gracefully, and the design is judged on averages or percentiles.
- Classification is applied **per function (task)**, not per system. A robot contains all three classes at once.
- "Real time" does not mean "fast". It means predictable and bounded.
- The class determines the engineering approach: worst-case execution time (WCET) and schedulability proofs for hard, deadline-miss ratios and (m,k) constraints for firm, and latency percentiles for soft.
- Terminology varies slightly among authors, so the formal definitions below use the value-function view, which is the most common one.

---

### Timing Foundations

Every classification rests on a small vocabulary describing one execution (a **job**) of a recurring **task**.

| Term | Symbol | Meaning |
| --- | --- | --- |
| Release time | $r$ | Instant the job becomes ready to run |
| Start time | $s$ | Instant the job first obtains the processor |
| Finish time | $f$ | Instant the job completes |
| Execution time | $C$ | Processor time the job needs (the worst case is the WCET) |
| Period / minimum inter-arrival | $T$ | Interval between releases (periodic) or the smallest gap (sporadic) |
| Relative deadline | $D$ | Allowed time after release |
| Absolute deadline | $d = r + D$ | Instant by which the job must finish |
| Response time | $R = f - r$ | Release-to-completion delay |
| Lateness | $L = f - d$ | Negative if early, positive if late |
| Tardiness | $\max(0, f-d)$ | Amount by which a job is late |
| Laxity (slack) | $d - t - C_{rem}(t)$ | Remaining time minus remaining work at time $t$ |
| Jitter |  | Variation in release, start, or completion times across jobs |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260" width="700" height="260" role="img" aria-labelledby="job-title">
<title id="job-title">Anatomy of a Job (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Anatomy of a Job (svg_diagram)</text>
<line x1="100" y1="52" x2="520" y2="52" stroke="#555" stroke-width="1.5" />
<line x1="100" y1="46" x2="100" y2="58" stroke="#555" stroke-width="1.5" />
<line x1="520" y1="46" x2="520" y2="58" stroke="#555" stroke-width="1.5" />
<text x="310" y="44" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">relative deadline D</text>
<line x1="100" y1="86" x2="400" y2="86" stroke="#555" stroke-width="1.5" />
<line x1="100" y1="80" x2="100" y2="92" stroke="#555" stroke-width="1.5" />
<line x1="400" y1="80" x2="400" y2="92" stroke="#555" stroke-width="1.5" />
<text x="250" y="78" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">response time R = f - r</text>
<rect x="100" y="122" width="80" height="36" fill="#fff3bf" stroke="#555" stroke-width="1.5" />
<text x="140" y="145" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">ready</text>
<rect x="180" y="122" width="80" height="36" fill="#d3f9d8" stroke="#555" stroke-width="1.5" />
<text x="220" y="145" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">runs</text>
<rect x="260" y="122" width="60" height="36" fill="#dee2e6" stroke="#555" stroke-width="1.5" />
<text x="290" y="145" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">preempted</text>
<rect x="320" y="122" width="80" height="36" fill="#d3f9d8" stroke="#555" stroke-width="1.5" />
<text x="360" y="145" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">runs</text>
<rect x="400" y="122" width="120" height="36" fill="#ffffff" stroke="#555" stroke-width="1.5" stroke-dasharray="5,4" />
<text x="460" y="145" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">slack</text>
<line x1="520" y1="140" x2="660" y2="140" stroke="#555" stroke-width="1.5" />
<line x1="100" y1="110" x2="100" y2="172" stroke="#1971c2" stroke-width="2" />
<line x1="180" y1="110" x2="180" y2="172" stroke="#1971c2" stroke-width="2" />
<line x1="400" y1="110" x2="400" y2="172" stroke="#1971c2" stroke-width="2" />
<line x1="520" y1="110" x2="520" y2="172" stroke="#c92a2a" stroke-width="2" />
<line x1="600" y1="110" x2="600" y2="172" stroke="#1971c2" stroke-width="2" />
<text x="100" y="188" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222">r</text>
<text x="180" y="188" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222">s</text>
<text x="400" y="188" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222">f</text>
<text x="520" y="188" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222">d</text>
<text x="600" y="188" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222">r + T</text>
<text x="100" y="204" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">release</text>
<text x="180" y="204" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">start</text>
<text x="400" y="204" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">finish</text>
<text x="520" y="204" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">deadline</text>
<text x="600" y="204" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444">next release</text>
<text x="350" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444">Execution time C = sum of green segments. Here f &lt; d, so lateness is negative (the job is early).</text>
</svg>

---

### The Three Classes

#### Value-Function View

Each job $j$ delivers a **value** $v_j(f_j)$ that depends on when it finishes. For a job with absolute deadline $d_j$, the three classes are:

$$v_{\text{hard}}(f) = \begin{cases} 1 & f \le d \\ -M & f > d \end{cases} \qquad v_{\text{firm}}(f) = \begin{cases} 1 & f \le d \\ 0 & f > d \end{cases} \qquad v_{\text{soft}}(f) = \begin{cases} 1 & f \le d \\ g(f-d) & f > d \end{cases}$$

where $M$ is a penalty far larger than the benefit of any on-time result (catastrophic or unbounded), and $g$ is a non-increasing function with $0 \le g \le 1$, for example linear decay $g(x) = \max(0, 1 - x/W)$ over a tolerance window $W$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" width="720" height="300" role="img" aria-labelledby="val-title">
<title id="val-title">Timeliness Value Functions (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Timeliness Value Functions (svg_diagram)</text>
<text x="120" y="50" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222">Hard</text>
<line x1="40" y1="60" x2="40" y2="230" stroke="#555" stroke-width="1.5" />
<line x1="40" y1="170" x2="210" y2="170" stroke="#555" stroke-width="1.5" />
<line x1="130" y1="70" x2="130" y2="230" stroke="#868e96" stroke-width="1.5" stroke-dasharray="5,4" />
<polyline points="40,100 130,100 130,215 210,215" fill="none" stroke="#c92a2a" stroke-width="3" />
<text x="34" y="104" text-anchor="end" font-family="sans-serif" font-size="11" fill="#444">1</text>
<text x="34" y="174" text-anchor="end" font-family="sans-serif" font-size="11" fill="#444">0</text>
<text x="34" y="219" text-anchor="end" font-family="sans-serif" font-size="11" fill="#444">-M</text>
<text x="130" y="244" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">d</text>
<text x="125" y="260" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#444">completion time</text>
<text x="120" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Late = catastrophic</text>
<text x="360" y="50" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222">Firm</text>
<line x1="280" y1="60" x2="280" y2="230" stroke="#555" stroke-width="1.5" />
<line x1="280" y1="170" x2="450" y2="170" stroke="#555" stroke-width="1.5" />
<line x1="370" y1="70" x2="370" y2="230" stroke="#868e96" stroke-width="1.5" stroke-dasharray="5,4" />
<polyline points="280,100 370,100 370,170 450,170" fill="none" stroke="#e8590c" stroke-width="3" />
<text x="274" y="104" text-anchor="end" font-family="sans-serif" font-size="11" fill="#444">1</text>
<text x="274" y="174" text-anchor="end" font-family="sans-serif" font-size="11" fill="#444">0</text>
<text x="370" y="244" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">d</text>
<text x="365" y="260" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#444">completion time</text>
<text x="360" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Late = worthless</text>
<text x="600" y="50" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222">Soft</text>
<line x1="520" y1="60" x2="520" y2="230" stroke="#555" stroke-width="1.5" />
<line x1="520" y1="170" x2="690" y2="170" stroke="#555" stroke-width="1.5" />
<line x1="610" y1="70" x2="610" y2="230" stroke="#868e96" stroke-width="1.5" stroke-dasharray="5,4" />
<polyline points="520,100 610,100 670,170 690,170" fill="none" stroke="#2b8a3e" stroke-width="3" />
<text x="514" y="104" text-anchor="end" font-family="sans-serif" font-size="11" fill="#444">1</text>
<text x="514" y="174" text-anchor="end" font-family="sans-serif" font-size="11" fill="#444">0</text>
<text x="610" y="244" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">d</text>
<text x="605" y="260" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#444">completion time</text>
<text x="600" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222">Late = degraded</text>
</svg>

#### Hard Real Time

Every job of the task must meet its deadline, in every operating condition covered by the design assumptions:

$$\forall i, \forall j: \quad f_{i,j} \le r_{i,j} + D_i$$

- **Consequence of a miss**: loss of life, equipment damage, or violation of a safety requirement. The cost is unbounded or far larger than the benefit of correct operation.
- **Design basis**: worst-case execution time, worst-case blocking, and worst-case interference. Average-case behavior is irrelevant.
- **Evidence**: a schedulability proof or analysis, WCET analysis (static, measurement-based with margin, or hybrid), and verification of the platform's timing behavior.
- **Typical robotics examples**: motor current (torque) control loops, commutation, safe-torque-off reaction, collision-stop reaction, and fieldbus cycles in synchronized multi-axis motion (for example EtherCAT distributed clocks).
- **Safe-state requirement**: because proofs rest on assumptions that can fail (a hardware fault, a clock error), hard real-time functions are usually backed by an independent hardware mechanism that forces a safe state when software misses its timing.

#### Firm Real Time

A late result has no value and is discarded, but the miss itself causes no catastrophic harm. Missing too many deadlines in a row, however, can degrade the system's service below its requirement.

- **Consequence of a miss**: the job's output is dropped. Only the *rate* and *pattern* of misses matter.
- **Design basis**: usually a bounded deadline-miss ratio, or a constraint such as "at most 1 miss in any 10 consecutive jobs".
- **Typical robotics examples**: camera frame processing for visual servoing (a stale frame misleads the controller), point-cloud segmentation, sensor-fusion update steps with timestamps, and video encoding for teleoperation.
- **Behavior on a miss**: abort or skip the late job, and use the previous valid output, a prediction, or the next fresh sample.

#### Soft Real Time

A late result retains some value, and value falls as lateness grows. Deadlines express performance goals.

- **Consequence of a miss**: lower quality of service (slower response, choppier motion, longer planning time), not failure.
- **Design basis**: mean or percentile response time, throughput, and bounded tardiness. [Inference] Whether tail latency (99th or 99.9th percentile) is the right target depends on the application's tolerance.
- **Typical robotics examples**: global path planning, task and mission planning, map updates, user interfaces, telemetry, and logging.
- **Behavior on a miss**: finish late and accept the delay, lower the quality (coarser plan, smaller resolution), or shed load.

#### Comparison

| Attribute | Hard | Firm | Soft |
| --- | --- | --- | --- |
| Value after deadline | Negative or catastrophic | Zero | Positive but decreasing |
| Late result handling | Must never occur | Discard | Use, possibly degraded |
| Acceptable miss rate | Zero (by proof) | Small, bounded, patterned | Statistical |
| Timing model | WCET, worst-case interference | WCET or a high percentile | Average or percentile execution time |
| Primary metric | Schedulability, worst-case response time $\le D$ | Deadline-miss ratio, (m,k) satisfaction | Mean/percentile response, mean tardiness |
| Overload response | Must be excluded by design or admission control | Drop jobs (skip) | Queue, degrade, shed load |
| Verification effort | Highest (analysis, proof, certification evidence) | Moderate | Lower (measurement, statistics) |
| Resource cost | Highest (pessimistic provisioning) | Moderate | Lowest (efficient average use) |
| Typical platforms | Bare-metal MCU, RTOS, hardware logic | RTOS or real-time Linux | General-purpose OS, tuned Linux |

---

### Classifying a Task

Ask what a miss does to the system, not how short the deadline is.

```mermaid
flowchart TD
    A["A job completes after its deadline"] --> B{"Can the miss cause harm, damage, or loss of safety?"}
    B -->|"Yes"| H["HARD real time: design so it never happens (WCET + schedulability proof)"]
    B -->|"No"| C{"Is a late result still useful?"}
    C -->|"No: discard it"| F["FIRM real time: drop the late job and bound the miss rate"]
    C -->|"Yes, at lower value"| S["SOFT real time: degrade gracefully and bound mean or percentile lateness"]
    H --> H2["Monitor: timing watchdog, independent safe-state path"]
    F --> F2["Monitor: deadline-miss ratio, (m,k) window"]
    S --> S2["Monitor: latency percentiles, queue depth"]
```

#### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| Real time means fast | Real time means bounded and predictable. A fast average with an unbounded tail fails a hard requirement. |
| Hard means a short deadline | Hardness comes from consequences. A deadline of minutes can be hard, and a deadline of microseconds can be soft. |
| A system is either hard or soft | Classification applies per task. Real systems mix classes. |
| Hard real time implies safety-critical | They are separate axes. Timing class describes deadline semantics. Safety integrity level describes the severity of harm and the rigor of evidence required. The two usually correlate, but are not identical. |
| Using an RTOS makes a system hard real time | An RTOS provides priority scheduling and bounded kernel latencies. Hard real-time behavior still needs analysis of the application's tasks, drivers, and hardware. |
| Average CPU load below 100% is enough | Hard guarantees depend on worst-case interference, not average utilization. |
| Missing a firm deadline is harmless | A burst of misses can drop the delivered service below its requirement, which is why a miss pattern is constrained. |

---

### Beyond Three Classes

#### Weakly Hard and (m,k)-Firm Constraints

Many control loops tolerate occasional misses if they are not clustered. The **(m,k)-firm** model requires that among any $k$ consecutive jobs of a task, at least $m$ meet their deadlines:

$$\forall i: \quad \sum_{j=i}^{i+k-1} \text{met}_j \ge m, \qquad \text{met}_j \in \{0,1\}$$

Related constraint styles include "no more than $x$ consecutive misses" and "at most $y$ misses in any window of $k$". Control-theoretic analysis can show that a loop remains stable under a bounded miss pattern. This is the usual way to justify treating a control task as firm instead of hard.

#### Skip-Over Model

In the **skip-over** model, each task has a skip parameter $s$: out of every $s$ consecutive jobs, at most one may be skipped (deliberately dropped), and a skipped job is never partially executed. Skipping gives the scheduler a controlled way to shed load during overload.

#### Mixed-Criticality Systems

A **mixed-criticality system** hosts functions of different assurance levels on shared hardware. Typical rules are:

- Higher-criticality tasks receive guarantees under stricter assumptions (a more pessimistic WCET estimate).
- If a task overruns its budget, the system may switch to a mode that suspends or degrades lower-criticality tasks.
- Spatial isolation (memory protection) and temporal isolation (budget enforcement) stop a fault in a low-criticality task from breaking a high-criticality deadline.

---

### Task Models and Deadline Types

| Release pattern | Definition | Example |
| --- | --- | --- |
| Periodic | Released every $T$ time units | 1 kHz current loop |
| Sporadic | Released irregularly, with minimum inter-arrival time $T$ | Interrupt-driven bumper-contact handler |
| Aperiodic | Released with no bound on arrivals | Operator command, diagnostics request |

| Deadline relation | Condition | Notes |
| --- | --- | --- |
| Implicit | $D = T$ | Simplest analysis |
| Constrained | $D \le T$ | Common for sensor-to-actuator paths |
| Arbitrary | $D$ unrelated to $T$ | Allows $D > T$, so several jobs of a task can be pending |

Hard guarantees for aperiodic arrivals are only possible if they are bounded (turning them into sporadic tasks) or if their processing is confined within a reserved server budget.

---

### Scheduling and Analysis per Class

#### Hard: Provable Schedulability

Under **fixed-priority preemptive scheduling** with rate-monotonic priorities (shorter period, higher priority), a set of $n$ independent periodic tasks with implicit deadlines is schedulable if the Liu and Layland bound holds:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

The bound is sufficient but not necessary, and it tends to $\ln 2 \approx 0.693$ as $n$ grows. An exact test for each task is **response-time analysis**, which iterates the recurrence

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

starting from $R_i^{(0)} = C_i$, where $hp(i)$ is the set of higher-priority tasks and $B_i$ is the maximum blocking from lower-priority tasks (for example from a mutex held under a priority-inheritance or ceiling protocol). Task $i$ meets its deadline if the iteration converges to a value $R_i \le D_i$.

Under **earliest-deadline-first (EDF)** scheduling on one processor, implicit-deadline periodic tasks are schedulable if and only if:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le 1$$

For constrained deadlines, EDF uses the processor-demand criterion: for every interval length $t$,

$$\sum_{i=1}^{n} \max\!\left(0,\ \left\lfloor \frac{t - D_i}{T_i} \right\rfloor + 1\right) C_i \le t$$

EDF can use the processor more fully, but under transient overload it can cause a cascade of misses (the "domino effect"), whereas a fixed-priority scheme confines misses to lower-priority tasks. Multicore platforms add partitioning and global-scheduling issues, plus shared cache and memory-bus interference, that this single-core analysis does not cover.

**Example**

Three periodic tasks (times in milliseconds) with implicit deadlines: $\tau_1$ ($C=1, T=4$), $\tau_2$ ($C=2, T=6$), $\tau_3$ ($C=3, T=12$). Utilization is $U = 0.25 + 0.333 + 0.25 = 0.833$, which exceeds the three-task Liu and Layland bound of $0.780$, so the sufficient test is inconclusive and exact analysis is needed.

```python
import math

# name, C, T, D (all in ms)
tasks = [("t1", 1, 4, 4), ("t2", 2, 6, 6), ("t3", 3, 12, 12)]
tasks.sort(key=lambda t: t[2])  # rate-monotonic: shorter period = higher priority


def response_time(i):
    _, c, _, d = tasks[i]
    r = c
    while True:
        nxt = c + sum(math.ceil(r / tj) * cj for _, cj, tj, _ in tasks[:i])
        if nxt == r:
            return r          # fixed point reached
        if nxt > d:
            return nxt        # already past the deadline: stop iterating
        r = nxt


print(f"{'Task':<5}{'C':>4}{'T':>5}{'D':>5}{'R':>5}   Meets deadline")
for i, (name, c, t, d) in enumerate(tasks):
    r = response_time(i)
    print(f"{name:<5}{c:>4}{t:>5}{d:>5}{r:>5}   {'yes' if r <= d else 'NO'}")

u = sum(c / t for _, c, t, _ in tasks)
n = len(tasks)
print(f"Utilization = {u:.3f}, Liu-Layland bound = {n * (2 ** (1 / n) - 1):.3f}")
```

**Output**



```
Task    C    T    D    R   Meets deadline
t1      1    4    4    1   yes
t2      2    6    6    3   yes
t3      3   12   12   10   yes
Utilization = 0.833, Liu-Layland bound = 0.780
```

For $\tau_3$ the iteration runs $3 \to 6 \to 7 \to 9 \to 10 \to 10$, so $R_3 = 10 \le 12$. The set is schedulable even though it fails the utilization bound. The proof is only as valid as the WCET values $C_i$, which must come from analysis or measurement with margin.

**Why WCET matters**

| Timing figure | Used for |
| --- | --- |
| Worst-case execution time (WCET) | Hard guarantees; every inequality above assumes $C_i$ is an upper bound |
| High-percentile execution time | Firm tasks, where rare overruns are tolerated |
| Mean execution time | Soft tasks and throughput estimates |

Measurement-based timing yields *observed* maxima, not proven bounds. Hardware effects such as caches, pipelines, branch prediction, bus contention, DMA, and frequency scaling can make the true worst case differ from observed values, and behavior varies by processor.

#### Firm: Dropping Late Work and Bounding Misses

A firm task checks its deadline, discards late output, and records the miss pattern. A sliding-window monitor implements an (m,k) constraint with a bit history.

**Example**

An (m,k) = (6,8) monitor for a camera-processing task, with a late result discarded and the controller falling back to the previous valid output:

```c
#include <stdint.h>
#include <stdbool.h>

#define K_WINDOW 8u   /* examine the last k = 8 jobs  */
#define M_MIN    6u   /* at least m = 6 must be on time */

typedef struct {
    uint8_t history;  /* bit 0 = newest job; 1 = met its deadline */
} mk_monitor_t;

void mk_init(mk_monitor_t *mk)
{
    mk->history = 0xFFu;   /* assume a healthy start */
}

/* Returns false when the (m,k) constraint is violated. */
bool mk_record(mk_monitor_t *mk, bool met_deadline)
{
    uint8_t ones = 0u;

    mk->history = (uint8_t)((mk->history << 1) | (met_deadline ? 1u : 0u));
    for (uint8_t h = mk->history; h != 0u; h >>= 1) {
        ones = (uint8_t)(ones + (h & 1u));
    }
    return ones >= M_MIN;
}

/* Wrap-safe comparison: true when now is after deadline. */
static inline bool is_late(uint32_t now_us, uint32_t deadline_us)
{
    return (int32_t)(now_us - deadline_us) > 0;
}

extern uint32_t now_us(void);
extern void     detect_obstacles(void);            /* firm workload */
extern void     publish_obstacles(void);
extern void     use_previous_obstacles(void);
extern void     request_reduced_speed(void);       /* degraded mode */

static mk_monitor_t g_mk;

void vision_job(uint32_t release_us, uint32_t relative_deadline_us)
{
    const uint32_t deadline_us = release_us + relative_deadline_us;

    detect_obstacles();

    bool met = !is_late(now_us(), deadline_us);
    if (met) {
        publish_obstacles();          /* fresh result is valid */
    } else {
        use_previous_obstacles();     /* late result is worthless: discard it */
    }

    if (!mk_record(&g_mk, met)) {
        request_reduced_speed();      /* too many misses: degrade service */
    }
}
```

Note that the code above only detects a miss after the job finishes. A stricter firm design aborts the job at its deadline (cooperative cancellation points or a deadline timer), so a late job does not also steal processor time from the next one.

#### Soft: Statistics and Isolation

Soft tasks are judged statistically. Common metrics are:

$$\text{DMR} = \frac{N_{\text{miss}}}{N_{\text{released}}} \qquad \bar{T} = \frac{1}{N}\sum_{j=1}^{N} \max(0, f_j - d_j) \qquad P_{99} = \text{99th percentile of } R$$

and the accrued value is $V = \sum_j v_j(f_j)$. Techniques include:

- **Reservation-based scheduling**: a **constant bandwidth server (CBS)** gives a task a budget $Q$ every period $P$ (bandwidth $Q/P$) and is scheduled under EDF. A misbehaving soft task exhausts only its own budget, which protects hard tasks. Linux's `SCHED_DEADLINE` policy is an EDF scheduler with CBS-style budget enforcement.
- **Admission control**: reject new work if the total reserved bandwidth would exceed capacity.
- **Quality scaling**: reduce resolution, planning horizon, or update rate when load rises.
- **Backpressure and bounded queues**: drop the oldest or newest item instead of growing latency without bound.

#### Overload Behavior by Class

| Class | Policy | Mechanism |
| --- | --- | --- |
| Hard | Prevent overload by construction | Admission at design time, WCET budgets with enforcement, mode change to a safe state |
| Firm | Shed jobs | Skip-over, abort at deadline, bounded (m,k) pattern |
| Soft | Degrade | Queueing delay, lower quality, load shedding by priority |

---

### Quantifying the Classes

Applying the three value functions to the same completion times shows how the classes differ. A relative deadline of $D = 10$ ms, a penalty $M = 100$, and a linear soft decay over a 10 ms window are used.

```python
D = 10.0          # relative deadline, ms
PENALTY = -100.0  # hard-miss penalty (-M)


def v_hard(c):
    return 1.0 if c <= D else PENALTY


def v_firm(c):
    return 1.0 if c <= D else 0.0


def v_soft(c):
    return 1.0 if c <= D else max(0.0, 1.0 - (c - D) / D)


print(f"{'completion':<12}{'hard':>8}{'firm':>8}{'soft':>8}")
for c in (8.0, 10.0, 12.0, 20.0):
    print(f"{c:<12.1f}{v_hard(c):>8.1f}{v_firm(c):>8.1f}{v_soft(c):>8.1f}")
```

**Output**



```
completion      hard    firm    soft
8.0              1.0     1.0     1.0
10.0             1.0     1.0     1.0
12.0          -100.0     0.0     0.8
20.0          -100.0     0.0     0.0
```

A 2 ms overrun is a failure for the hard task, a lost sample for the firm task, and a 20% quality loss for the soft task.

---

### Implementation Platforms

| Platform | Timing character | Typical class supported |
| --- | --- | --- |
| Hardware logic (FPGA, motor-control ASIC, hardware overcurrent comparators) | Deterministic to the clock cycle | Hard, including the highest-integrity safety paths |
| Bare-metal microcontroller firmware with interrupt priorities | Small, analyzable latencies; no OS jitter | Hard |
| Real-time operating system (FreeRTOS, Zephyr, VxWorks, QNX, RTEMS) | Bounded kernel services, priority scheduling | Hard (with analysis) and firm |
| Linux with the `PREEMPT_RT` patch set (mainline since kernel 6.12) | Preemptible kernel, threaded interrupts | Firm and soft, and hard only after careful system-level validation on specific hardware |
| Stock Linux with `SCHED_FIFO`/`SCHED_DEADLINE` tuning | Reduced but not bounded latency | Soft, and firm with margins |
| Stock Linux, default scheduling | No timing guarantees | Soft or non-real-time |

On application-class processors, caches, shared memory buses, power management, System Management Interrupts, and page faults enlarge the worst case. Pinning the control thread to an isolated core, locking memory, disabling frequency scaling, and pre-allocating memory all reduce jitter, but the resulting bound has to be established by measurement under worst-case load, and it holds only for the tested hardware and configuration.

**Example**

A periodic Linux control thread with a 1 ms period and an implicit deadline. It uses absolute-time sleeping to avoid cumulative drift, locks memory, and counts deadline misses:

```c
#define _GNU_SOURCE
#include <sched.h>
#include <stdio.h>
#include <sys/mman.h>
#include <time.h>

#define NSEC_PER_SEC 1000000000L
#define PERIOD_NS    1000000L      /* T = D = 1 ms */
#define ITERATIONS   60000UL       /* about 60 s */

extern void control_step(void);    /* no blocking calls, no dynamic allocation */

static void ts_add_ns(struct timespec *t, long ns)
{
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) {
        t->tv_nsec -= NSEC_PER_SEC;
        t->tv_sec++;
    }
}

static long ts_diff_ns(const struct timespec *a, const struct timespec *b)  /* a - b */
{
    return (long)(a->tv_sec - b->tv_sec) * NSEC_PER_SEC + (a->tv_nsec - b->tv_nsec);
}

int main(void)
{
    struct sched_param sp = { .sched_priority = 80 };
    struct timespec release, now;
    unsigned long misses = 0;
    long worst_wakeup_ns = 0, worst_response_ns = 0;

    if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0) { perror("sched_setscheduler"); return 1; }
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0)     { perror("mlockall");          return 1; }

    clock_gettime(CLOCK_MONOTONIC, &release);

    for (unsigned long i = 0; i < ITERATIONS; i++) {
        ts_add_ns(&release, PERIOD_NS);                                    /* nominal release r */
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &release, NULL);

        clock_gettime(CLOCK_MONOTONIC, &now);
        long wakeup = ts_diff_ns(&now, &release);                          /* release latency */

        control_step();

        clock_gettime(CLOCK_MONOTONIC, &now);
        long response = ts_diff_ns(&now, &release);                        /* R = f - r */

        if (wakeup   > worst_wakeup_ns)   { worst_wakeup_ns   = wakeup; }
        if (response > worst_response_ns) { worst_response_ns = response; }
        if (response > PERIOD_NS)         { misses++; }                    /* f > d */
    }

    printf("worst wake-up latency: %ld us, worst response: %ld us, deadline misses: %lu\n",
           worst_wakeup_ns / 1000, worst_response_ns / 1000, misses);
    return 0;
}
```

**Output** (illustrative; results depend on hardware, kernel, and load)



```
worst wake-up latency: 38 us, worst response: 212 us, deadline misses: 0
```

If a cycle overruns, `clock_nanosleep` with a past absolute time returns immediately, so the loop runs "catch-up" cycles back to back. Whether to run, skip, or abort those cycles is the hard/firm/soft policy decision. For a firm task, skip them. For a hard task, an overrun should trigger the safe state.

The `SCHED_DEADLINE` alternative expresses the task model to the kernel directly. The syntax of the utility varies by `util-linux` version, and the command needs sufficient privileges:

```bash
chrt --deadline --sched-runtime 200000 --sched-deadline 1000000 --sched-period 1000000 0 ./controller
```

This requests 0.2 ms of runtime every 1 ms with a 1 ms deadline, and the kernel performs admission control on the requested bandwidth.

---

### Robotics Case Study: Mixed-Class Architecture

A mobile manipulator combines all three classes. Isolating them by processor, priority, and budget keeps a soft task's overrun from disturbing a hard deadline.

```mermaid
flowchart LR
    subgraph HW["Hardware safety layer (hard, no software dependence)"]
        ES["E-stop and safe-torque-off circuit"]
        OC["Overcurrent and gate-driver fault trip"]
    end
    subgraph MCU["Real-time controller MCU (hard)"]
        CUR["Current loop, 20 kHz"]
        VEL["Velocity and position loop, 1 kHz"]
        WD["Independent watchdog"]
    end
    subgraph RTL["Real-time Linux computer (firm)"]
        VIS["Vision and obstacle detection, 30 Hz"]
        LOC["Local planner, 20 Hz"]
    end
    subgraph GP["General-purpose services (soft)"]
        GLB["Global planner and mission logic"]
        UI["Telemetry, UI, logging"]
    end
    GLB -->|"waypoints"| LOC
    VIS -->|"obstacle set, timestamped"| LOC
    LOC -->|"velocity commands, bounded rate"| VEL
    VEL --> CUR
    CUR --> MOTOR["Motor bridge"]
    ES --> MOTOR
    OC --> MOTOR
    WD -->|"reset or safe state on missed check-in"| MOTOR
    UI -.->|"telemetry"| GLB
```

| Function | Deadline (illustrative) | Class | Consequence of a miss | Mitigation |
| --- | --- | --- | --- | --- |
| Safe-torque-off on e-stop | Set by the safety specification | Hard | Unsafe motion continues | Hardware path independent of software |
| Motor current loop | 50 $\mu$s (20 kHz) | Hard | Torque error, overcurrent, instability | Timer-triggered ADC and interrupt, hardware overcurrent trip |
| Joint velocity/position loop | 1 ms | Hard (safety axes), firm if the loop's stability under bounded misses has been analyzed | Poor tracking or instability | Output saturation, watchdog, miss counter that trips a fault |
| Encoder/IMU timestamp capture | Fixed sample time | Hard | Stale or misaligned state | Hardware timer capture, not software polling |
| Obstacle detection from camera | 33 ms | Firm | Stale frame is useless | Drop the late frame, reuse the previous obstacle set, (m,k) monitor |
| Local trajectory planner | 50 ms | Firm | Command based on an outdated world model | Bounded command age, reduce speed on missed cycles |
| Global path planning | Seconds | Soft | Slower route choice | Anytime planner, return best-so-far solution |
| Telemetry, UI, logging | Best effort | Soft / non-real-time | Delayed display | Bounded queues, lowest priority, separate core |

**Design rules illustrated**

- Hard functions use the simplest, most analyzable platform, with timer-driven interrupts and no dependence on higher layers.
- A **command age limit** between layers converts firm-layer misses into safe behavior: if the planner's latest command is older than a threshold, the hard layer decelerates by itself.
- Higher layers cannot starve lower ones. Soft tasks run at low priority or under a CBS budget, and with memory limits.
- Every layer exports timing metrics (jitter, miss counters, queue depth) so that degradation is visible before it becomes a failure.

---

### Verification and Measurement

| Activity | Purpose | Notes |
| --- | --- | --- |
| Static WCET analysis | Safe upper bound on $C_i$ | Needs a hardware timing model; tool and processor support varies |
| Measurement-based timing with margin | Practical estimate under load | Gives observed maxima only. Exercise worst-case inputs, interrupts, and cache states |
| Schedulability analysis | Prove hard deadlines | Include blocking, interrupt handlers, kernel overhead, and jitter in $C_i$ and $B_i$ |
| Latency benchmarking (for example `cyclictest` on Linux) | Characterize OS and hardware jitter | Run for long durations under stress load, and record histograms, not only averages |
| Tracing (`ftrace`, hardware trace such as ETM/ITM, logic analyzer on a GPIO) | Find the cause of a miss | A GPIO toggled at job start and end gives an external, low-overhead measurement |
| Timing fault injection | Confirm the reaction to misses | Delay a task, block a bus, and stall an interrupt, then verify firm drops and hard safe-state entry |
| Soak testing | Expose rare events | Days of runtime under realistic load; rare interference may appear only after long periods |

For hard tasks, test evidence supports but does not replace analysis, since a test suite cannot cover every combination of interrupts and hardware states. For firm and soft tasks, statistical evidence (histograms, tail percentiles, miss ratios under stress) is usually the primary evidence.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using average execution time for a hard task | Occasional overruns break deadlines | Use WCET with margin; enforce budgets |
| Ignoring interrupts, DMA, and kernel overhead in the analysis | The "proven" schedule is optimistic | Count handler time as higher-priority interference, and add blocking terms |
| Priority inversion on a shared lock | A high-priority task is blocked indefinitely by a medium-priority one | Priority inheritance or priority-ceiling protocols, short critical sections |
| Dynamic allocation or page faults in a real-time loop | Unbounded latency | Pre-allocate, lock memory, avoid non-deterministic library calls |
| Treating a firm task as hard (or the reverse) | Over-provisioned cost, or under-protected safety | Classify from the consequence of a miss, and document the rationale |
| Letting soft tasks share a priority or core with hard ones | A soft overrun starves a hard task | Priorities, CPU isolation, budget enforcement |
| Software-only e-stop | A hung processor cannot stop the robot | Independent hardware path to a safe state |
| Using a late result as if it were current | Control on stale data | Timestamp data and enforce maximum age |
| Unbounded queues between stages | Latency grows silently under load | Bounded queues with drop policy, and a measured queue depth |
| Assuming a platform behaves the same across versions | Latency regressions after kernel, driver, or firmware updates | Re-measure after any change, and keep timing tests in regression |

Timing behavior of specific kernels, processors, drivers, and middleware varies by version and configuration, so validate each figure and procedure above on the target system.

---

### Conclusion

Hard, firm, and soft real time are three answers to the question "what does a late result cost?" Hard tasks treat a miss as a failure and are justified by worst-case analysis and independent safety mechanisms. Firm tasks treat a late result as worthless and are justified by bounded miss rates and patterns. Soft tasks treat lateness as reduced quality and are justified by statistical measures. A robotic system assigns each function to the weakest class its consequences allow, because stronger guarantees cost more in pessimistic provisioning, verification effort, and platform constraints. It then isolates the classes so that failures in the cheaper tiers cannot break the guarantees of the stricter ones.

**Related Topics**

- Worst-case execution time analysis and its hardware pitfalls
- Rate-monotonic and earliest-deadline-first scheduling
- Priority inversion, priority inheritance, and priority-ceiling protocols
- Resource reservation and constant bandwidth servers
- Weakly hard real-time systems and control stability under deadline misses
- Mixed-criticality scheduling and temporal isolation
- Real-time Linux (`PREEMPT_RT`, `SCHED_DEADLINE`) and latency tuning
- Real-time communication: CAN, EtherCAT, and time-sensitive networking
- Timing watchdogs and safe-state design
- Real-time behavior in ROS 2 executors and `ros2_control`