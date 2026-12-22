## Schedulability Analysis


### Overview

**Schedulability analysis** is the body of techniques used to determine, *before* a system runs, whether a set of real-time tasks scheduled by a given algorithm on a given platform will meet all of its deadlines. It converts a timing requirement ("the current loop must finish within 500 µs, always") into a verifiable claim built from task parameters (periods, deadlines, worst-case execution times), scheduler behavior (fixed priority, EDF, non-preemptive), and platform effects (interrupts, blocking, jitter, overheads).

Testing alone cannot establish a hard real-time guarantee, since a test shows only that deadlines were met in the observed runs, not that a worse arrival pattern cannot occur. Analysis considers the **worst case** systematically, typically through the *critical instant* (all tasks released together) or through demand and supply arguments, and measurement is then used to validate the inputs and the model.

In robotics and automation, schedulability analysis answers questions such as: Can a 20 kHz current loop, a 1 kHz velocity loop, a 100 Hz estimator, and a 20 Hz planner interface share one core? Does adding a new camera driver break the safety monitor's deadline? How much CPU headroom remains before a change becomes unsafe?

**Key Points**

- A **schedulability test** is **sufficient** (passing proves schedulability, failing is inconclusive), **necessary** (failing proves unschedulability), or **exact** (both).
- Analysis needs trustworthy inputs: **WCET**, periods or minimum inter-arrival times, deadlines, blocking terms, jitter, and overheads. The result is only as valid as these inputs.
- Main families: **utilization-based tests** (cheap, often pessimistic), **response-time analysis** (exact for fixed priority), **processor-demand analysis** (exact for EDF), **simulation and model checking**, and **timing-automata / formal methods**.
- Real analyses extend the classical model with **blocking**, **release jitter**, **interrupts**, **context-switch cost**, **non-preemptive regions**, and **multicore interference**.
- Analysis is an ongoing activity: it is redone whenever WCETs, periods, priorities, or the hardware change, and it is validated by tracing on the target.

### The System Model

Every analysis rests on an explicit model. A mismatch between model and reality is the most common cause of a "verified" system missing deadlines.

| Symbol | Meaning |
| --- | --- |
| $\tau_i$ | Task $i$ |
| $C_i$ | Worst-case execution time (WCET) |
| $T_i$ | Period, or minimum inter-arrival time for sporadic tasks |
| $D_i$ | Relative deadline |
| $P_i$ | Priority (fixed-priority scheduling) |
| $\phi_i$ | Offset (phase) of the first release |
| $J_i$ | Release jitter: maximum delay between the nominal release and the moment the job becomes ready |
| $B_i$ | Worst-case blocking by lower-priority tasks |
| $R_i$ | Worst-case response time |
| $U_i = C_i/T_i$ | Utilization of task $i$ |
| $U = \sum U_i$ | Total utilization |
| $H = \text{lcm}(T_1,\dots,T_n)$ | Hyperperiod |
| $hp(i)$ | Set of tasks with priority higher than $\tau_i$ |

**Deadline classes**

- **Implicit**: $D_i = T_i$
- **Constrained**: $D_i \le T_i$
- **Arbitrary**: $D_i$ may exceed $T_i$ (several jobs of a task can be active at once, which complicates fixed-priority analysis)

**Task arrival classes**

- **Periodic**: released every $T_i$, possibly with an offset.
- **Sporadic**: minimum inter-arrival time $T_i$. The periodic pattern is the worst case, so periodic tests apply.
- **Aperiodic**: no bound on arrival. Must be handled through a server (a budgeted mechanism) or excluded from hard guarantees.

**Baseline assumptions of the classical model**: independent tasks, known WCETs, a single processor, preemption is free, and no release jitter. Sections below relax each assumption.

### The Analysis Workflow

```mermaid
flowchart TD
    A[Define task set: functions, rates, deadlines] --> B[Obtain C: WCET analysis or measured high-water mark plus margin]
    B --> C[Choose scheduling policy and priorities]
    C --> D[Model overheads: ISRs, context switches, tick, blocking, jitter]
    D --> E{Which test?}
    E -->|Quick screen| F[Utilization bound]
    E -->|Fixed priority exact| G[Response-time analysis]
    E -->|EDF exact| H[Processor-demand analysis]
    F -->|inconclusive| G
    G --> I{All R_i <= D_i?}
    H --> I
    F -->|pass| I
    I -->|No| J[Change design: rates, priorities, code, hardware, partitioning]
    J --> B
    I -->|Yes| K[Compute margins and sensitivity]
    K --> L[Validate on target: tracing, stress, long soak]
    L --> M[Record evidence; re-run on every change]
```

### Obtaining Inputs: WCET and Task Parameters

Analysis is only meaningful with defensible $C_i$ values.

| Source of $C_i$ | Notes |
| --- | --- |
| **Static WCET analysis** | Tools model the pipeline and memory to give safe upper bounds. Best assurance; requires a supported processor model. |
| **Measurement-based** | Run with stress inputs and record the maximum. Yields an observed lower bound of the true WCET, not a proof. |
| **Hybrid** | Measure basic blocks, combine analytically. |
| **Probabilistic (pWCET)** | Extreme-value statistics on measurements give an exceedance probability. Statistical assumptions must be validated. |

Practical rules: bound all loops, avoid recursion and dynamic allocation in hard tasks, apply a **safety margin** to measured maxima (for example 20 to 50 percent, chosen by risk [Inference]), and record the platform configuration (clock, cache state, compiler flags) alongside each value, since WCET is platform specific.

### Utilization-Based Tests

#### Necessary Condition

For a single processor, no algorithm can schedule the set if

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} > 1$$

This is the first sanity check.

#### Rate Monotonic Bound (Liu and Layland)

For implicit deadlines under fixed-priority preemptive scheduling with rate-monotonic priorities, the set is schedulable if

$$U \le n\left(2^{1/n} - 1\right)$$

The bound falls from 1.0 at $n=1$ to $\ln 2 \approx 0.693$ as $n \to \infty$. It is **sufficient, not necessary**.

#### Hyperbolic Bound

A tighter sufficient test:

$$\prod_{i=1}^{n} (U_i + 1) \le 2$$

#### Harmonic Task Sets

If every period is an integer multiple of every shorter period, RM can be schedulable up to $U = 1$.

#### EDF Utilization Test

For implicit deadlines and independent tasks on one processor, EDF is schedulable **if and only if** $U \le 1$.

#### Density Test (Constrained Deadlines)

With density $\delta_i = C_i / \min(D_i, T_i)$, a sufficient EDF test is

$$\sum_{i=1}^{n} \delta_i \le 1$$

**Example: Screening a Robot Controller Task Set**

| Task | $C$ (ms) | $T=D$ (ms) | $U_i$ |
| --- | --- | --- | --- |
| Current loop | 0.04 | 0.5 | 0.080 |
| Velocity loop | 0.25 | 2 | 0.125 |
| Safety monitor | 0.30 | 5 | 0.060 |
| State estimator | 2.0 | 10 | 0.200 |
| Planner interface | 12 | 50 | 0.240 |

$U = 0.705$. The five-task RM bound is $5(2^{1/5}-1) \approx 0.743$, so $0.705 \le 0.743$ and the set passes the sufficient test. Hyperbolic check: $1.08 \cdot 1.125 \cdot 1.06 \cdot 1.20 \cdot 1.24 \approx 1.916 \le 2$, which also passes.

A pass here still leaves blocking, jitter, and ISR load unaccounted for, so the utilization result is a screening step, not the final verdict.

### Response-Time Analysis (Fixed Priority)

**Response-time analysis (RTA)** computes the worst-case response time of each task and compares it with the deadline. It is exact for the independent-task model under fixed-priority preemptive scheduling with $D_i \le T_i$.

#### Core Equation

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i + J_j}{T_j} \right\rceil C_j$$

Solve by fixed-point iteration:

$$R_i^{(0)} = C_i + B_i, \qquad R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)} + J_j}{T_j} \right\rceil C_j$$

- **Converged** ($R^{(k+1)} = R^{(k)}$): the response time is that value. The task is schedulable if $R_i + J_i \le D_i$ (when the deadline is measured from the nominal release, jitter is added).
- **Diverged** ($R^{(k)} > D_i$): unschedulable.

The iteration is monotonically non-decreasing and terminates when the total utilization of $hp(i)$ plus $\tau_i$ is below 1.

#### Why It Works

By the **critical instant theorem**, the worst-case response time of $\tau_i$ occurs when it is released simultaneously with all higher-priority tasks. The sum counts how many jobs of each higher-priority task can arrive within a window of length $R_i$ and charges each one's WCET as interference.

**Worked Example (with blocking and jitter)**

| Task | Priority | $C$ (ms) | $T=D$ (ms) | $J$ (ms) | $B$ (ms) |
| --- | --- | --- | --- | --- | --- |
| Current loop | 1 | 0.04 | 0.5 | 0.01 | 0.05 |
| Velocity loop | 2 | 0.25 | 2 | 0.02 | 0.05 |
| Safety monitor | 3 | 0.30 | 5 | 0.05 | 0.05 |
| State estimator | 4 | 2.0 | 10 | 0.10 | 0.05 |
| Planner interface | 5 | 12 | 50 | 0.50 | 0 |

Take the **safety monitor** (priority 3, $C = 0.30$, $B = 0.05$). Higher-priority tasks: current loop and velocity loop.

$$R^{(0)} = 0.30 + 0.05 = 0.35$$



$$R^{(1)} = 0.35 + \left\lceil \tfrac{0.35+0.01}{0.5} \right\rceil (0.04) + \left\lceil \tfrac{0.35+0.02}{2} \right\rceil (0.25) = 0.35 + 1(0.04) + 1(0.25) = 0.64$$



$$R^{(2)} = 0.35 + \left\lceil \tfrac{0.64+0.01}{0.5} \right\rceil (0.04) + \left\lceil \tfrac{0.64+0.02}{2} \right\rceil (0.25) = 0.35 + 2(0.04) + 1(0.25) = 0.68$$



$$R^{(3)} = 0.35 + \left\lceil \tfrac{0.68+0.01}{0.5} \right\rceil (0.04) + \left\lceil \tfrac{0.68+0.02}{2} \right\rceil (0.25) = 0.35 + 2(0.04) + 1(0.25) = 0.68$$

Converged at $R = 0.68\ \text{ms}$. The deadline is 5 ms, so the safety monitor has substantial slack, provided the input values hold.

**Implementation in Python**

```python
import math
from dataclasses import dataclass

@dataclass
class Task:
    name: str
    C: float
    T: float
    D: float = None
    J: float = 0.0
    B: float = 0.0

    def __post_init__(self):
        if self.D is None:
            self.D = self.T

def response_time(tasks, i, max_iter=100000):
    """tasks sorted by descending priority (index 0 = highest). Requires D <= T."""
    t = tasks[i]
    R = t.C + t.B
    for _ in range(max_iter):
        interference = sum(math.ceil((R + h.J) / h.T) * h.C for h in tasks[:i])
        R_next = t.C + t.B + interference
        if abs(R_next - R) < 1e-12:
            return R_next
        if R_next + t.J > t.D:
            return R_next          # exceeds deadline: report and stop
        R = R_next
    return float("inf")

def analyze(tasks):
    results = []
    for i, t in enumerate(tasks):
        R = response_time(tasks, i)
        ok = (R + t.J) <= t.D
        results.append((t.name, R, t.D, t.D - (R + t.J), ok))
    return results

tasks = [
    Task("current",  0.04, 0.5,  J=0.01, B=0.05),
    Task("velocity", 0.25, 2.0,  J=0.02, B=0.05),
    Task("safety",   0.30, 5.0,  J=0.05, B=0.05),
    Task("estimator",2.0, 10.0,  J=0.10, B=0.05),
    Task("planner", 12.0, 50.0,  J=0.50, B=0.0),
]

print(f"{'task':10s} {'R (ms)':>8s} {'D (ms)':>8s} {'slack':>8s}  verdict")
for name, R, D, slack, ok in analyze(tasks):
    print(f"{name:10s} {R:8.3f} {D:8.1f} {slack:8.3f}  {'OK' if ok else 'MISS'}")
```

When the iteration stops early on a deadline exceedance, the printed $R$ is the first iterate above the deadline, not the true response time. It signals unschedulability only.

#### Arbitrary Deadlines ($D_i > T_i$)

When $D_i > T_i$, several jobs of the same task may be pending in the same busy period, so the worst case is not necessarily the first job. The analysis examines each job $q = 0, 1, 2, \dots$ in the **level-$i$ busy period**:

$$w_i(q) = (q+1)\,C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{w_i(q) + J_j}{T_j} \right\rceil C_j$$



$$R_i = \max_{q}\left( w_i(q) - qT_i \right)$$

The search over $q$ continues until the busy period ends, meaning $w_i(q) \le (q+1)T_i$.

### Blocking and Resource Sharing

Independent tasks are rare. Shared buffers, buses, drivers, and peripheral registers introduce **blocking**: a high-priority task waits for a lower-priority one holding a resource.

#### Priority Inversion

**Unbounded priority inversion** occurs when a medium-priority task preempts the low-priority lock holder, indirectly delaying the high-priority waiter for an arbitrary time. Protocols bound it.

| Protocol | Blocking bound for $\tau_i$ | Deadlock | Notes |
| --- | --- | --- | --- |
| None | Unbounded | Possible | Unacceptable for hard tasks |
| **Priority Inheritance (PIP)** | At most one critical section per lower-priority task per shared resource (chained blocking possible) | Possible | Widely supported (`PTHREAD_PRIO_INHERIT`) |
| **Priority Ceiling Protocol (PCP)** | At most **one** critical section | Prevented | Requires ceilings computed offline |
| **Immediate Ceiling / Highest Locker** | At most one critical section | Prevented | Simple; holder runs at ceiling on lock |
| **Stack Resource Policy (SRP)** | At most one critical section | Prevented | Works for EDF and fixed priority; single shared stack |

#### Computing $B_i$ under Immediate/Original Ceiling

$$B_i = \max_{k \in lp(i)} \ \max_{r:\ \text{ceil}(r) \ge P_i} \text{cs}(k, r)$$

where $lp(i)$ is the set of lower-priority tasks and $\text{cs}(k,r)$ is the longest critical section of task $k$ on resource $r$. Only resources whose ceiling is at least the priority of $\tau_i$ can block it.

**Example**: a shared IPC buffer is used by the estimator (priority 4, critical section 0.02 ms), the planner interface (priority 5, critical section 0.05 ms), and the safety monitor (priority 3). The ceiling is priority 3. The safety monitor can be blocked by at most $\max(0.02, 0.05) = 0.05\ \text{ms}$, which is the value used for $B$ in the worked example above.

**Design guidance**: shorten and bound critical sections, never hold a lock across a blocking call, avoid locks between hard and soft tasks, and prefer single-producer single-consumer lock-free ring buffers or double buffering for such links.

### Release Jitter, Interrupts, and Overheads

#### Release Jitter

Release jitter $J_j$ (timer tick quantization, network arrival variation, upstream task response-time variation) increases interference, because a job of $\tau_j$ can be delayed and then run back-to-back with the next one. It enters the ceiling term as $\lceil (R_i + J_j)/T_j \rceil$. For a task activated by another task's output, $J$ is often set to the producer's response-time variation, $R^{\max}_{\text{prod}} - R^{\min}_{\text{prod}}$.

#### Interrupts

Model each interrupt service routine (ISR) as the highest-priority sporadic task with WCET $C_{\text{ISR}}$ and minimum inter-arrival time $T_{\text{ISR}}$. Include it in $hp(i)$ for every task. Interrupt masking (critical sections that disable interrupts) contributes to **interrupt latency** and to blocking of all tasks.

#### Context Switches and Scheduler Cost

A common conservative treatment is to inflate each WCET:

$$C_i' = C_i + 2\,\delta_{cs}$$

where $\delta_{cs}$ is the worst-case context-switch time (one switch in, one out). Also add the scheduler and tick-handler cost as a periodic high-priority task with period equal to the tick. With a periodic tick of period $T_{tick}$, task releases are quantized, contributing up to $T_{tick}$ to $J_i$ [Inference: depends on tick or tickless configuration].

#### Cache and Preemption Effects

**Cache-related preemption delay (CRPD)** is the extra time a preempted task needs to reload evicted cache lines. It can be bounded through useful-cache-block analysis and added to the interference term, so that each preemption by $\tau_j$ costs $C_j + \gamma_j$. On cacheless MCUs it is negligible; on application processors it can be significant [Inference].

### Processor-Demand Analysis (EDF)

For EDF, exact analysis with constrained or arbitrary deadlines uses the **demand bound function**, the maximum execution demand of jobs with both release and deadline inside any interval of length $L$:

$$\text{dbf}_i(L) = \max\left(0,\ \left\lfloor \frac{L - D_i}{T_i} \right\rfloor + 1\right) C_i$$

A synchronous, independent, preemptive task set is EDF-schedulable **if and only if** $U \le 1$ and

$$\sum_{i=1}^{n} \text{dbf}_i(L) \le L \quad \text{for all } L > 0$$

It suffices to check $L$ at absolute deadlines up to a bound, such as the hyperperiod $H$ or the tighter analytical bound

$$L^* = \max\left(D_{\max},\ \frac{\sum_i (T_i - D_i)\,U_i}{1 - U}\right) \quad (U < 1)$$

With blocking under SRP, the condition becomes $B(L) + \sum_i \text{dbf}_i(L) \le L$, where $B(L)$ is the longest critical section of any job with relative deadline greater than $L$.

**Example (constrained deadlines)**

| Task | $C$ | $T$ | $D$ |
| --- | --- | --- | --- |
| $\tau_1$ | 1 | 4 | 3 |
| $\tau_2$ | 2 | 6 | 5 |
| $\tau_3$ | 1 | 8 | 4 |

$U = 0.25 + 0.333 + 0.125 = 0.708 \le 1$. Check absolute deadlines:

| $L$ | $\text{dbf}_1$ | $\text{dbf}_2$ | $\text{dbf}_3$ | Total | $\le L$? |
| --- | --- | --- | --- | --- | --- |
| 3 | 1 | 0 | 0 | 1 | yes |
| 4 | 1 | 0 | 1 | 2 | yes |
| 5 | 1 | 2 | 1 | 4 | yes |
| 7 | 2 | 2 | 1 | 5 | yes |
| 11 | 3 | 4 | 2 | 9 | yes |

Values for $L = 7$: $\text{dbf}_1 = (\lfloor (7-3)/4 \rfloor + 1)\cdot 1 = 2$; $\text{dbf}_2 = (\lfloor (7-5)/6 \rfloor + 1)\cdot 2 = 2$; $\text{dbf}_3 = (\lfloor (7-4)/8 \rfloor + 1)\cdot 1 = 1$. All tested points satisfy the criterion, so the set is EDF-schedulable (the full test continues through the bound, and all later points are also satisfied for this set).

**Implementation in Python**

```python
import math

def dbf(tasks, L):
    return sum(max(0, math.floor((L - D) / T) + 1) * C for (C, T, D) in tasks)

def edf_schedulable(tasks, blocking=lambda L: 0):
    """tasks: list of (C, T, D) with integer T, D. Exact for synchronous release."""
    U = sum(C / T for (C, T, D) in tasks)
    if U > 1.0:
        return False, "U > 1"
    H = math.lcm(*[int(T) for (_, T, _) in tasks])
    if U < 1.0:
        num = sum((T - D) * (C / T) for (C, T, D) in tasks)
        L_star = max(max(D for (_, _, D) in tasks), num / (1.0 - U))
        horizon = min(H, math.ceil(L_star))
    else:
        horizon = H
    points = sorted({k * T + D
                     for (C, T, D) in tasks
                     for k in range(int(horizon // T) + 1)
                     if k * T + D <= horizon})
    for L in points:
        if blocking(L) + dbf(tasks, L) > L:
            return False, f"demand exceeds supply at L={L}"
    return True, f"checked {len(points)} points up to {horizon}"

print(edf_schedulable([(1, 4, 3), (2, 6, 5), (1, 8, 4)]))
```

### Non-Preemptive and Limited-Preemption Regions

Some activities cannot be interrupted: a DMA burst, a flash write, a bus transaction, or an ISR with interrupts masked. A non-preemptive section of length $\beta$ in a lower-priority task blocks *every* higher-priority task, adding

$$B_i \ge \max_{k \in lp(i)} \beta_k$$

For **fully non-preemptive** fixed-priority scheduling, the analysis differs: a job that starts cannot be preempted, so the response time of $\tau_i$ uses the start time of the last job in the busy period plus its own execution, with blocking equal to the longest lower-priority job. Non-preemptive scheduling reduces context-switch overhead and simplifies shared-resource handling, but hurts the responsiveness of short-deadline tasks.

### Multiprocessor and Multicore Analysis

Uniprocessor results do **not** transfer directly to multiple cores.

| Approach | Description | Analysis |
| --- | --- | --- |
| **Partitioned** | Each task is pinned to one core | Bin-packing assignment (first-fit, best-fit by utilization), then uniprocessor analysis per core |
| **Global** | Any ready job can run on any core | Different, weaker tests; subject to **Dhall's effect**, where a set with low total utilization can be unschedulable under global RM/EDF |
| **Semi-partitioned** | Most tasks pinned, a few split or migrate | Higher utilization than pure partitioning |

For partitioned scheduling, utilization bounds and bin-packing heuristics decide the allocation, and finding a feasible partition is NP-hard in general.

**Shared-resource interference** is the main weakness of multicore analysis: shared last-level caches, memory buses, and DRAM controllers make one core's execution time depend on the others' activity. Common mitigations for hard real-time use:

- Core isolation and dedicated real-time cores.
- Cache partitioning or locking, and memory-bandwidth regulation.
- Inflating WCETs with measured or analyzed interference under worst-case co-runners.
- Placing hard tasks on a separate MCU, real-time core, or FPGA logic.

[Inference] Safety-critical certified designs often remain single-core or strictly partitioned to keep the analysis tractable. Verify behavior on the exact hardware.

### Distributed and End-to-End Analysis

A robotic function usually spans several tasks and buses: sensor, driver task, filter, controller, bus message, actuator driver. The **end-to-end latency** is not the sum of per-task deadlines, because of sampling delays between stages.

**Holistic (or compositional) analysis** propagates response times through the chain: the release jitter of a downstream task equals the response-time variation of its upstream producer plus network jitter.

$$J_{\text{down}} = R^{\max}_{\text{up}} - R^{\min}_{\text{up}} \ (+\ J_{\text{net}})$$

For **asynchronous, sampled** chains (each stage polls the previous stage's latest output), worst-case data age accumulates roughly one period per stage:

$$L^{\max}_{\text{e2e}} \le \sum_{k=1}^{m} \left( T_k + R^{\max}_k \right)$$

[Inference] This upper bound is safe but pessimistic for chains with harmonic periods and aligned releases, where tighter data-age analyses apply. For **CAN**, **EtherCAT**, or **Time-Sensitive Networking**, the message transmission itself has a response-time analysis analogous to non-preemptive fixed-priority scheduling, with blocking equal to the longest lower-priority frame.

**Example: End-to-End Budget for an Obstacle-Stop Chain**

| Stage | Period $T$ (ms) | $R^{\max}$ (ms) | Contribution $T + R$ (ms) |
| --- | --- | --- | --- |
| Range sensor sampling | 5 | 0.6 | 5.6 |
| Safety monitor task | 5 | 0.7 | 5.7 |
| CAN command frame | 5 | 0.4 | 5.4 |
| Drive PWM update | 0.5 | 0.1 | 0.6 |
| **Worst-case total** |  |  | **17.3** |

The 17.3 ms bound is compared against the required reaction time (for example 20 ms), leaving 2.7 ms of margin. It can be reduced by triggering stages from events or aligning sampling phases.

### Sensitivity and Margin Analysis

Schedulability is a yes or no result, but engineering needs **how close** the system is to failing.

- **Slack per task**: $D_i - (R_i + J_i)$.
- **Breakdown utilization**: scale every $C_i$ by a factor $\alpha$ and find the largest $\alpha^*$ such that the set stays schedulable. A value of $\alpha^*=1.3$ means WCETs can grow 30 percent before a miss.
- **Per-task WCET headroom**: the largest $C_i'$ (with the others fixed) that keeps every task schedulable, found by binary search on the analysis.
- **Minimum period sensitivity**: the smallest period a task can be given.

**Implementation: Breakdown Factor by Bisection**

```python
def breakdown_factor(tasks, analyze_fn, lo=1.0, hi=10.0, tol=1e-3):
    """analyze_fn(tasks) -> bool (True = schedulable). Scales all C by alpha."""
    from copy import deepcopy

    def schedulable(alpha):
        scaled = deepcopy(tasks)
        for t in scaled:
            t.C *= alpha
        return analyze_fn(scaled)

    if not schedulable(lo):
        return None                      # already unschedulable at nominal WCETs
    while hi - lo > tol:
        mid = (lo + hi) / 2
        if schedulable(mid):
            lo = mid
        else:
            hi = mid
    return lo

# Example use with the earlier RTA helper
def rta_ok(ts):
    return all(response_time(ts, i) + ts[i].J <= ts[i].D for i in range(len(ts)))

alpha = breakdown_factor(tasks, rta_ok)
print(f"Breakdown factor alpha* = {alpha:.3f}" if alpha else "Unschedulable at nominal WCETs")
```

### Priority Assignment

| Algorithm | Applicable case | Optimal? |
| --- | --- | --- |
| **Rate Monotonic (RM)** | $D_i = T_i$ | Yes, among fixed priority, for independent tasks |
| **Deadline Monotonic (DM)** | $D_i \le T_i$ | Yes, among fixed priority, for independent tasks |
| **Audsley's Optimal Priority Assignment (OPA)** | Arbitrary deadlines, jitter, offsets where the test is *OPA-compatible* | Yes, finds a feasible order if one exists |

**Audsley's algorithm**: starting from the *lowest* priority level, find any unassigned task that is schedulable at that level assuming all other unassigned tasks have higher priority. Assign it, and repeat upward. If no task fits at some level, no feasible assignment exists (for OPA-compatible tests).

```python
def audsley(tasks, schedulable_at_lowest):
    """
    tasks: list of Task objects.
    schedulable_at_lowest(candidate, higher_set) -> bool
      True if 'candidate' meets its deadline when every task in 'higher_set'
      has higher priority than it (the test must not depend on the relative
      order inside higher_set).
    Returns tasks ordered from highest to lowest priority, or None.
    """
    unassigned = list(tasks)
    order_low_to_high = []
    while unassigned:
        for cand in unassigned:
            higher = [t for t in unassigned if t is not cand]
            if schedulable_at_lowest(cand, higher):
                order_low_to_high.append(cand)
                unassigned.remove(cand)
                break
        else:
            return None
    return list(reversed(order_low_to_high))
```

RTA is OPA-compatible because the response time of a task depends on the *set* of higher-priority tasks, not their internal order.

### Mixed-Criticality Considerations

When tasks of different criticality share a processor, analysis must show that high-criticality tasks keep their deadlines even if low-criticality tasks overrun their assumed WCETs. Two common approaches:

- **Budget enforcement**: an execution-time monitor throttles any task that exceeds its budget, so the analysis of high-criticality tasks holds regardless.
- **Vestal-style mixed-criticality model**: each task has several WCET estimates (one per criticality level). The system switches to a higher-criticality mode when a job overruns its low-level estimate, and low-criticality tasks are then dropped or degraded. Analysis techniques include AMC (Adaptive Mixed Criticality) response-time tests for fixed priority.

### Formal and Simulation-Based Methods

| Method | Description | Strength | Limitation |
| --- | --- | --- | --- |
| **Analytical tests** (utilization, RTA, dbf) | Closed-form or iterative equations | Fast, scalable, interpretable | Restricted to the model's assumptions |
| **Simulation over the hyperperiod** | Execute the schedule with worst-case parameters | Handles arbitrary policies and overhead models | Cost grows with the hyperperiod; only covers the scenarios simulated |
| **Timed automata / model checking** (UPPAAL) | Exhaustive state-space exploration of a timed model | Handles complex behavior such as mode changes and dependencies | State explosion for large systems |
| **Schedulability tools** (MAST, Cheddar, SymTA/S, pyCPA) | Model-driven analysis with standard scheduler libraries | Reusable models, reports | Tool-specific modeling effort |
| **Trace-based validation** | Measure actual response times and preemptions | Catches model errors | Cannot prove absence of worse cases |

**Simulation Example (Python, fixed priority, unit time, hyperperiod)**

```python
import math

def simulate_fp(tasks, horizon=None):
    """
    tasks: list of dicts {name, C, T, D}, sorted by descending priority (integer values).
    Returns max observed response time per task, assuming synchronous release,
    and reports any deadline misses.
    """
    if horizon is None:
        horizon = math.lcm(*[t["T"] for t in tasks])
    jobs = []                                   # active jobs: [prio, name, remaining, release, deadline]
    max_resp = {t["name"]: 0 for t in tasks}
    misses = []
    for now in range(horizon + 1):
        for prio, t in enumerate(tasks):
            if now % t["T"] == 0 and now < horizon:
                jobs.append([prio, t["name"], t["C"], now, now + t["D"]])
        for j in list(jobs):
            if j[4] <= now and j[2] > 0:        # deadline reached, work remains
                misses.append((j[1], j[4]))
                jobs.remove(j)
        if not jobs:
            continue
        jobs.sort(key=lambda j: j[0])           # lowest index = highest priority
        j = jobs[0]
        j[2] -= 1
        if j[2] == 0:
            max_resp[j[1]] = max(max_resp[j[1]], now + 1 - j[3])
            jobs.remove(j)
    return max_resp, sorted(set(misses))

ts = [dict(name="t1", C=1, T=4, D=4),
      dict(name="t2", C=2, T=6, D=6),
      dict(name="t3", C=3, T=12, D=12)]
print(simulate_fp(ts))
```

This simulator uses integer time steps, zero overhead, and drops a job at its deadline (a skip-style treatment). It supports exploration of small task sets and cross-checking of RTA results, but is not certification-grade evidence.

### Validating the Analysis on the Target

Analysis predicts; measurement confirms. Compare predicted response times against observations:

- **GPIO toggling** at task entry and exit, measured with a logic analyzer or oscilloscope (minimal overhead, trustworthy).
- **Cycle counters** such as the Arm DWT `CYCCNT`, for fine-grained execution time.
- **Trace tools**: Percepio Tracealyzer, SEGGER SystemView, Linux `ftrace`, `trace-cmd`, LTTng, and `perf sched`.
- **Stress conditions**: worst-case input data, all interrupts firing at maximum rate, adversarial load on other cores, thermal and voltage extremes.
- **Long-duration soak tests**: rare events (SMIs, cache conflicts, bus contention) only appear over hours or days.

If the observed maximum response time exceeds the analytical bound for any task, the **model is wrong** (an unmodeled interrupt, an underestimated WCET, unaccounted blocking, or a hardware effect). Fix the model, not the measurement.

**Example: Runtime Overrun Monitor (FreeRTOS, C)**

```c
#include "FreeRTOS.h"
#include "task.h"

typedef struct {
    const char *name;
    uint32_t deadline_us;
    uint32_t max_observed_us;
    uint32_t misses;
} task_stats_t;

extern uint32_t timer_now_us(void);       /* free-running hardware timer */
extern void     enter_safe_state(void);

static task_stats_t ctrl_stats = { "ctrl", 800, 0, 0 };

void ctrl_task(void *arg)
{
    (void) arg;
    TickType_t last = xTaskGetTickCount();
    for (;;) {
        vTaskDelayUntil(&last, pdMS_TO_TICKS(1));

        uint32_t t0 = timer_now_us();
        control_step();
        uint32_t dt = timer_now_us() - t0;

        if (dt > ctrl_stats.max_observed_us) ctrl_stats.max_observed_us = dt;
        if (dt > ctrl_stats.deadline_us) {
            ctrl_stats.misses++;
            enter_safe_state();               /* hard task: abort and fail safe */
        }
    }
}
```

Compare `max_observed_us` (which measures execution time, not response time) against $C_i$ in the analysis, and separately measure release-to-completion time to compare with $R_i$.

### Analysis Techniques by Scheduler and Situation

| Situation | Recommended technique |
| --- | --- |
| Quick feasibility screen | $U \le 1$, RM bound, hyperbolic bound |
| Fixed priority, constrained deadlines, shared resources | RTA with $B_i$ from PCP/immediate ceiling, jitter, ISR load |
| Fixed priority, arbitrary deadlines | Busy-period RTA over multiple jobs |
| Unknown priority order, difficult constraints | Audsley's OPA with an OPA-compatible test |
| EDF, implicit deadlines | $U \le 1$ |
| EDF, constrained or arbitrary deadlines, blocking | Processor-demand analysis with SRP blocking |
| Linux `SCHED_DEADLINE` | Kernel admission control (EDF plus CBS reservation); check total bandwidth |
| Partitioned multicore | Task allocation heuristic, then per-core analysis with interference-inflated WCETs |
| Networks (CAN, TSN) | Non-preemptive message response-time analysis with blocking |
| Mode changes, complex dependencies | Timed automata or simulation |
| Mixed criticality | Budget enforcement plus AMC-style analysis |

### Assumptions Checklist

Before trusting a passing result, confirm that each assumption holds for the real system:

- WCETs are upper bounds for the **final binary on the target hardware** at the **operating frequency and cache configuration** used.
- Minimum inter-arrival times are **enforced** (for sporadic events, through hardware debouncing or software rate limiting), not merely expected.
- All interrupts and their maximum rates are modeled.
- Every shared resource is covered by a bounded-blocking protocol, and critical sections are measured.
- Priorities in the implementation match the analyzed assignment (including the RTOS's own service tasks and timers).
- Timer tick and release mechanisms are accounted for in jitter.
- Context-switch, scheduler, and tick overheads are included.
- Preemption is actually possible where assumed (no long interrupts-disabled regions unaccounted for).
- Multicore interference and DMA bus contention are included in the WCETs.
- Task overruns are detected and handled, so a violated assumption cannot silently break the guarantees of other tasks.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Passing the utilization test and stopping | Blocking, jitter, and ISRs unmodeled | Run RTA with all terms |
| Rejecting a set solely because $U$ exceeds the RM bound | Discarding feasible designs | Use exact RTA |
| Using average execution times as $C_i$ | Unsafe verdict | WCET bounds or measured high-water marks with margin |
| Ignoring blocking from shared resources | Unbounded priority inversion | Ceiling protocols, short critical sections, lock-free channels |
| Forgetting interrupts | Interference from ISRs missing | Model ISRs as highest-priority sporadic tasks |
| Ignoring tick quantization | Optimistic release times | Add tick period to jitter, or use hardware timers |
| Applying uniprocessor tests to multicore | Invalid guarantee | Partition and inflate WCETs, or use multiprocessor analysis |
| Assuming end-to-end deadline equals sum of task deadlines | Wrong latency bound | Use holistic analysis with sampling delays |
| Unenforced minimum inter-arrival time | A burst breaks the model | Rate-limit event sources |
| Analyzing a design that differs from the code | False confidence | Automate extraction of parameters from the build and traces |
| Treating a single measurement run as proof | Missed rare worst cases | Stress, long soak, and analytical bounds |
| Not rerunning analysis after changes | Regression in timing | Integrate analysis into CI with parameter checks |
| Dropping overload behavior from scope | Cascading failure when assumptions break | Budgets, overrun monitors, defined safe states |

Behavior of timing, scheduling, and hardware interference varies by RTOS or kernel version, hardware, and configuration, so all conclusions should be validated on the target system.

**Conclusion**

Schedulability analysis turns timing requirements into evidence. Utilization tests give a fast screen, response-time analysis gives an exact verdict for fixed-priority systems, and the processor-demand criterion does the same for EDF. Realistic analysis extends these with blocking under ceiling protocols, release jitter, interrupt load, scheduler overheads, non-preemptive regions, multicore interference, and end-to-end chains across buses and processors. The outputs that matter in practice are not only pass or fail but also slack, breakdown factors, and sensitivity to WCET growth. Because every result depends on its inputs, the analysis must be tied to defensible WCET values, an accurate model of the implemented system, validation by tracing on the target, and re-execution whenever the design changes.

**Related Topics**

- Worst-case execution time analysis (static, measurement-based, probabilistic)
- Response-time analysis with offsets, arbitrary deadlines, and release jitter
- Priority ceiling protocol and Stack Resource Policy blocking analysis
- Audsley's optimal priority assignment and OPA-compatible tests
- Processor-demand analysis and Quick Processor-demand Analysis (QPA)
- Multiprocessor schedulability: partitioning heuristics, global tests, Dhall's effect
- Cache-related preemption delay and multicore interference analysis
- Holistic and compositional end-to-end timing analysis (SymTA/S, pyCPA)
- CAN, EtherCAT, and Time-Sensitive Networking response-time analysis
- Mixed-criticality scheduling and AMC analysis
- Timed automata and model checking with UPPAAL
- Tools: MAST, Cheddar, Tracealyzer, ftrace, cyclictest