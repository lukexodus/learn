## Real Time Design Patterns


### Overview

A **real-time system** is one whose correctness depends not only on the logical result of a computation but also on the time at which the result is produced. **Real-time design patterns** are reusable solutions for structuring software so that timing requirements (deadlines, periods, jitter bounds, latency limits) can be specified, analyzed, and met predictably.

Real-time does not mean "fast." A system with a 500 ms deadline that always meets it is real-time; a system that is fast on average but occasionally takes 800 ms is not. The central quantity is **predictability**: bounded worst-case behavior, not best-case or average-case speed.

In robotics and automation, real-time patterns govern servo loops, motion interpolation, fieldbus cycles, sensor fusion pipelines, safety monitoring, and the boundary between deterministic control and non-real-time orchestration.

**Key Points**

- Classify each timing requirement as **hard** (a miss is a failure, potentially unsafe), **firm** (a late result is useless but not catastrophic), or **soft** (a late result has degraded value).
- Design around **worst-case execution time (WCET)**, not averages.
- Separate the system into **real-time** and **non-real-time** partitions, and communicate between them through bounded, non-blocking mechanisms.
- Avoid unbounded operations in the real-time path: dynamic allocation, blocking I/O, unbounded locks, page faults, garbage collection, and unbounded loops.
- Timing correctness must be **verified by analysis and measurement** on target hardware. Behavior varies by processor, operating system, kernel configuration, and load.
- Software real-time behavior supports, but does not replace, certified safety functions (safety PLCs, hardwired e-stop, safety-rated drives).
- Examples use Python 3.10+ for illustration of structure and logic. [Inference] Production hard real-time control is normally implemented in C, C++, Ada, Rust, or IEC 61131-3 languages on a real-time operating system; Python's interpreter and memory management do not provide hard real-time guarantees.

### Real-Time Fundamentals

#### Timing Terminology

| Term | Definition |
| --- | --- |
| Task / Job | A unit of schedulable work; a job is one instance of a task |
| Period ($T$) | Interval between releases of a periodic task |
| Deadline ($D$) | Time by which a job must complete, relative to its release |
| Execution time ($C$) | Processor time a job needs; WCET is its upper bound |
| Release time | Instant a job becomes ready to run |
| Response time ($R$) | Time from release to completion |
| Latency | Delay between an event and the start of its response |
| Jitter | Variation in latency or period between successive jobs |
| Slack (laxity) | Deadline minus remaining execution time minus current time |
| Utilization ($U$) | Fraction of processor time consumed: $U = \sum_i C_i / T_i$ |
| Preemption | Suspension of a running task in favor of a higher-priority one |
| Priority inversion | A high-priority task blocked by a lower-priority one |

#### Hard, Firm, and Soft Deadlines

| Class | Consequence of Miss | Robotics Example |
| --- | --- | --- |
| Hard | System failure; possible harm or damage | Servo current loop, brake release timing, safety monitoring |
| Firm | Result discarded; degraded quality | Camera frame processing for a pick; late frame is dropped |
| Soft | Reduced value; still usable | Dashboard updates, telemetry upload, path replanning |

#### Anatomy of Latency

```mermaid
flowchart LR
    EV[Physical event] --> SNS[Sensor sampling delay]
    SNS --> BUS[Bus / network transfer]
    BUS --> INT[Interrupt or wake-up latency]
    INT --> SCH[Scheduling delay]
    SCH --> CMP[Computation time]
    CMP --> OUT[Output transfer]
    OUT --> ACT[Actuator response]
```

End-to-end latency is the sum of every stage. Optimizing computation alone is ineffective if bus transfer or scheduling delay dominates. Each stage needs a bounded worst case.

### Architectural Partitioning

#### Real-Time and Non-Real-Time Split

```mermaid
flowchart TD
    subgraph NRT[Non-Real-Time Domain: general-purpose OS]
        UI[Operator UI]
        PLAN[Mission planning]
        LOG[Logging and analytics]
        NET[Cloud communication]
    end
    subgraph BRIDGE[Bounded Exchange]
        Q[Lock-free queues, shared-memory mailboxes]
    end
    subgraph RT[Real-Time Domain: RTOS or isolated cores]
        CTRL[Control loops]
        MOT[Motion interpolation]
        IO[Fieldbus cycle]
    end
    subgraph SAFE[Safety Domain: certified, independent]
        SPLC[Safety PLC, e-stop, safe torque off]
    end
    NRT <--> BRIDGE <--> RT
    SAFE -. independent authority .-> RT
```

**Guidelines**

- Give the real-time domain **exclusive resources** where possible: isolated CPU cores, reserved memory, dedicated network interfaces.
- The non-real-time side may be slow, blocked, or crashed without affecting real-time deadlines.
- Data crosses the boundary through **bounded, non-blocking** structures; the real-time side never waits on the non-real-time side.
- Commands from the non-real-time side are **requests with validation and timeouts**, not direct control of actuators.

### Scheduling Patterns

#### Cyclic Executive (Time-Triggered Loop)

A fixed schedule repeats every **major cycle**, divided into **minor cycles** (frames). Tasks are placed into frames at design time. It is simple, deterministic, and easy to analyze, but inflexible.

```mermaid
gantt
    title Major cycle of 40 ms (minor cycle 10 ms)
    dateFormat X
    axisFormat %L
    section Frame 1
    Read sensors :0, 2
    Control loop :2, 4
    Write outputs :6, 1
    section Frame 2
    Read sensors :10, 2
    Control loop :12, 4
    Write outputs :16, 1
    section Frame 3
    Read sensors :20, 2
    Control loop :22, 4
    Planner slice :26, 3
    Write outputs :30, 1
    section Frame 4
    Read sensors :30, 2
    Control loop :32, 4
    Diagnostics :36, 2
    Write outputs :39, 1
```

```python
import time

def cyclic_executive(frames: list[list], minor_s: float, cycles: int) -> None:
    """Educational structure. Real systems use hardware timers, not sleep-based pacing."""
    next_t = time.monotonic()
    for _ in range(cycles):
        for frame in frames:
            for task in frame:
                task()
            next_t += minor_s
            remaining = next_t - time.monotonic()
            if remaining < 0:
                raise RuntimeError(f"frame overrun by {-remaining * 1000:.2f} ms")
            time.sleep(remaining)
```

Note the use of **absolute time** (`next_t += minor_s`) instead of `sleep(period)`, which prevents cumulative drift.

#### Fixed-Priority Preemptive Scheduling

Each task has a static priority; the scheduler always runs the highest-priority ready task.

**Rate-Monotonic Scheduling (RMS):** assign higher priority to tasks with shorter periods. For $n$ independent periodic tasks with deadlines equal to periods, RMS is optimal among fixed-priority schemes, and a sufficient (not necessary) schedulability test is the Liu and Layland bound:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

As $n \to \infty$ the bound approaches $\ln 2 \approx 0.693$.

```python
import math

def rms_utilization_bound(n: int) -> float:
    return n * (2 ** (1 / n) - 1)

def rms_sufficient_test(tasks: list[tuple[float, float]]) -> tuple[float, float, bool]:
    """tasks = [(C, T), ...]. Returns (utilization, bound, passes_sufficient_test)."""
    u = sum(c / t for c, t in tasks)
    b = rms_utilization_bound(len(tasks))
    return u, b, u <= b

tasks = [(1.0, 5.0), (2.0, 10.0), (3.0, 20.0)]   # (WCET ms, period ms)
u, b, ok = rms_sufficient_test(tasks)
print(f"U={u:.3f} bound={b:.3f} sufficient_test_passed={ok}")
```

**Output**

```plaintext
U=0.550 bound=0.780 sufficient_test_passed=True
```

Failing the utilization bound does not prove unschedulability; use **response-time analysis** for an exact test.

#### Response-Time Analysis

For task $i$ with higher-priority set $hp(i)$, the worst-case response time is the smallest fixed point of:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

where $B_i$ is the maximum blocking time from lower-priority tasks. The task is schedulable if $R_i \le D_i$.

```python
import math

def response_time(c: float, blocking: float, higher: list[tuple[float, float]],
                  deadline: float, max_iter: int = 1000) -> float | None:
    """higher = [(C_j, T_j)]. Returns worst-case response time, or None if it exceeds the deadline."""
    r = c + blocking
    for _ in range(max_iter):
        nxt = c + blocking + sum(math.ceil(r / t) * cj for cj, t in higher)
        if nxt > deadline:
            return None
        if nxt == r:
            return r
        r = nxt
    return None

# Task set sorted by rate-monotonic priority: (C, T) with D = T
tasks = [(1.0, 5.0), (2.0, 10.0), (3.0, 20.0)]
for i, (c, t) in enumerate(tasks):
    print(f"task {i}: R = {response_time(c, 0.0, tasks[:i], t)} (deadline {t})")
```

**Output**

```plaintext
task 0: R = 1.0 (deadline 5.0)
task 1: R = 3.0 (deadline 10.0)
task 2: R = 7.0 (deadline 20.0)
```

#### Earliest Deadline First (EDF)

A dynamic-priority scheme: the ready job with the nearest absolute deadline runs first. For independent preemptive periodic tasks with deadlines equal to periods on one processor, EDF is schedulable if and only if $U \le 1$.

| Aspect | Fixed-Priority (RMS/DMS) | EDF |
| --- | --- | --- |
| Priority assignment | Static | Dynamic (by absolute deadline) |
| Utilization limit (single core, ideal) | Task-set dependent, up to 1 with harmonic periods | 1 |
| Overload behavior | Low-priority tasks fail first (predictable) | Failures can cascade unpredictably |
| Implementation | Widely supported by RTOSes | Less commonly available |
| Analysis | Mature tooling | Mature theory |

[Inference] Fixed-priority scheduling is dominant in industrial practice partly because its overload behavior is easier to reason about, so critical tasks can be given the highest priorities.

#### Time-Triggered vs. Event-Triggered Architectures

| Aspect | Time-Triggered | Event-Triggered |
| --- | --- | --- |
| Activation | Global clock schedule | Interrupts or messages |
| Determinism | High; behavior repeats each cycle | Depends on event arrival patterns |
| Latency to event | Up to one slot | Immediate |
| Flexibility | Low | High |
| Analysis | Static, straightforward | Requires worst-case arrival assumptions |
| Typical use | Fieldbus cycles (for example, EtherCAT-style cyclic exchange), safety-critical loops | Alarms, operator commands, asynchronous sensors |

Many systems combine them: a time-triggered core loop plus bounded event handling in reserved slots.

### Task Structuring Patterns

#### Periodic Task with Deadline Monitoring

```python
import time
from dataclasses import dataclass, field
from typing import Callable

@dataclass
class PeriodicTaskStats:
    runs: int = 0
    overruns: int = 0
    max_exec_s: float = 0.0
    max_jitter_s: float = 0.0

@dataclass
class PeriodicTask:
    name: str
    period_s: float
    deadline_s: float
    body: Callable[[], None]
    on_overrun: Callable[[str, float], None]
    stats: PeriodicTaskStats = field(default_factory=PeriodicTaskStats)

    def run_once(self, release_s: float, clock: Callable[[], float] = time.monotonic) -> None:
        start = clock()
        self.stats.max_jitter_s = max(self.stats.max_jitter_s, start - release_s)
        self.body()
        elapsed = clock() - start
        self.stats.runs += 1
        self.stats.max_exec_s = max(self.stats.max_exec_s, elapsed)
        if (clock() - release_s) > self.deadline_s:
            self.stats.overruns += 1
            self.on_overrun(self.name, clock() - release_s)
```

A deadline miss must trigger a **defined reaction**: log, degrade, skip the cycle, or drive to a safe state, depending on task criticality.

#### Rate Groups and Multi-Rate Systems

Different functions require different rates. Group them into **rate groups** whose periods are integer multiples of a base tick, which keeps the schedule harmonic.

| Rate | Typical Functions |
| --- | --- |
| 10 kHz | Current control loop |
| 1 kHz | Velocity and position loops, fieldbus exchange |
| 100 Hz | Trajectory interpolation, sensor fusion |
| 10 Hz | Planner, supervisory logic |
| 1 Hz | Diagnostics, telemetry |

```python
def run_rate_groups(base_hz: int, groups: dict[int, list], ticks: int) -> None:
    """groups maps divisor -> tasks. A divisor of 10 runs every 10th base tick."""
    for tick in range(ticks):
        for divisor, tasks in groups.items():
            if tick % divisor == 0:
                for t in tasks:
                    t()
```

Harmonic periods (each a multiple of the shorter ones) make cyclic schedules and utilization analysis simpler.

#### Interrupt Handler and Deferred Work (Top Half / Bottom Half)

Keep interrupt service routines (ISRs) minimal: capture data, acknowledge hardware, signal a task. Perform processing in a scheduled task.

```mermaid
sequenceDiagram
    participant HW as Hardware
    participant ISR as ISR (top half)
    participant Q as Bounded queue / semaphore
    participant T as Handler task (bottom half)
    HW->>ISR: interrupt
    ISR->>ISR: read register, timestamp
    ISR->>Q: enqueue sample, signal
    ISR-->>HW: return quickly
    Q->>T: wake handler task
    T->>T: filter, validate, publish
```

**ISR rules:** no blocking calls, no dynamic allocation, no long loops, bounded execution time, only ISR-safe primitives.

### Communication and Synchronization Patterns

#### Bounded Queue (Ring Buffer)

A fixed-capacity buffer avoids allocation and bounds memory. The design must decide what happens when full.

| Overflow Policy | Behavior | Use When |
| --- | --- | --- |
| Drop newest | Reject the incoming item | Older data still matters (command sequences) |
| Drop oldest (overwrite) | Replace stale item | Only the latest sample matters (sensor stream) |
| Block producer | Wait for space | Only in non-real-time producers |
| Signal error / fault | Raise overflow indicator | Loss is unacceptable and must be handled |

```python
class RingBuffer:
    """Fixed-capacity single-producer/single-consumer buffer. No allocation after construction."""
    def __init__(self, capacity: int) -> None:
        self._buf = [None] * capacity
        self._cap = capacity
        self._head = 0          # next write
        self._tail = 0          # next read
        self._count = 0
        self.dropped = 0

    def push_drop_oldest(self, item) -> None:
        if self._count == self._cap:
            self._tail = (self._tail + 1) % self._cap
            self._count -= 1
            self.dropped += 1
        self._buf[self._head] = item
        self._head = (self._head + 1) % self._cap
        self._count += 1

    def pop(self):
        if self._count == 0:
            return None
        item = self._buf[self._tail]
        self._tail = (self._tail + 1) % self._cap
        self._count -= 1
        return item

rb = RingBuffer(3)
for v in range(5):
    rb.push_drop_oldest(v)
print([rb.pop() for _ in range(3)], "dropped:", rb.dropped)
```

**Output**

```plaintext
[2, 3, 4] dropped: 2
```

[Unverified] This Python version is single-threaded illustration only; a true concurrent SPSC ring buffer relies on atomic index updates and memory ordering guarantees that depend on the language and hardware memory model.

#### Latest-Value Mailbox (Triple Buffer)

When a consumer only needs the most recent value, a **mailbox** or **triple buffer** lets a producer publish without blocking and lets the consumer read a consistent snapshot without locking.

```mermaid
flowchart LR
    P[Producer writes buffer A] --> SW[Atomic swap of pointers]
    SW --> M[Middle buffer B: latest complete value]
    M --> SW2[Atomic swap on read]
    SW2 --> C[Consumer reads buffer C]
```

Three buffers ensure the producer always has a free buffer to write while the consumer reads a stable one. This avoids both blocking and torn reads (reading a partially written value).

#### Priority Inversion and Its Remedies

**Priority inversion** occurs when a high-priority task $H$ waits for a lock held by a low-priority task $L$, while a medium-priority task $M$ preempts $L$, indirectly delaying $H$ for an unbounded time.

```mermaid
sequenceDiagram
    participant L as Low priority
    participant M as Medium priority
    participant H as High priority
    L->>L: acquire lock
    H->>H: released, needs lock
    H-->>L: blocked on lock
    M->>M: released, preempts L
    Note over H: H is delayed by M (unbounded inversion)
    M-->>L: finishes
    L->>L: release lock
    H->>H: acquires lock, runs
```

| Protocol | Mechanism | Property |
| --- | --- | --- |
| Priority Inheritance | Lock holder temporarily inherits the priority of the highest-priority waiter | Bounds inversion; can allow chained blocking |
| Priority Ceiling Protocol (PCP) | Each lock has a ceiling priority (highest priority of any task that uses it); the holder runs at the ceiling | Prevents deadlock on locks; blocking bounded to one critical section |
| Immediate Ceiling (Highest Locker) | Raise to the ceiling on acquisition | Simple to implement; commonly used in RTOSes |
| Avoid shared locks | Use message passing or lock-free structures | Eliminates the problem for those paths |

[Inference] The 1997 Mars Pathfinder resets are a frequently cited example of priority inversion in a deployed system; the fix involved enabling priority inheritance on the relevant mutex.

The blocking term $B_i$ in response-time analysis is bounded by the longest critical section among lower-priority tasks that share a resource with task $i$ (or higher-priority tasks), under the chosen protocol.

#### Lock-Free and Wait-Free Patterns

| Guarantee | Meaning |
| --- | --- |
| Blocking | Progress can be delayed by other threads holding locks |
| Lock-free | Some thread always makes progress; an individual thread may starve |
| Wait-free | Every thread completes in a bounded number of steps |

Wait-free structures give the strongest timing guarantees but are hard to design. SPSC ring buffers and sequence locks are common practical building blocks. [Inference] Correct implementations require attention to atomic operations and memory ordering; prefer well-tested libraries.

#### Sequence Lock (Seqlock) for Read-Mostly Data

A writer increments a sequence counter before and after writing (odd means write in progress). Readers retry if the counter changed or was odd, so the writer never blocks.

```python
class SeqLockValue:
    """Illustrative structure only; correctness in real code needs atomic operations and barriers."""
    def __init__(self, value) -> None:
        self._seq = 0
        self._value = value

    def write(self, value) -> None:
        self._seq += 1          # odd: write in progress
        self._value = value
        self._seq += 1          # even: stable

    def read(self, max_retries: int = 10):
        for _ in range(max_retries):
            s1 = self._seq
            if s1 % 2 == 1:
                continue
            v = self._value
            if self._seq == s1:
                return v
        raise RuntimeError("seqlock read did not stabilize; bound exceeded")
```

The bounded retry count keeps the reader's worst case finite; a reader that cannot stabilize must trigger a fallback rather than spin indefinitely.

### Determinism Patterns

#### Avoid Unbounded Operations in the Critical Path

| Hazard | Why It Breaks Timing | Mitigation |
| --- | --- | --- |
| Dynamic memory allocation | Allocator latency is variable; fragmentation | Preallocate; pools and arenas |
| Garbage collection | Pauses at unpredictable moments | Avoid GC runtimes in hard real-time paths, or use real-time collectors with bounded pauses |
| Page faults | Disk or lazy mapping stalls | Lock memory (for example, `mlockall` on POSIX systems) and pre-fault pages |
| Blocking I/O or syscalls | Unbounded wait | Use non-blocking, bounded, or dedicated I/O tasks |
| Unbounded loops or recursion | No WCET bound | Bounded iteration counts; iterative algorithms with fixed limits |
| Logging in the loop | I/O and formatting cost | Push to a ring buffer drained by a low-priority task |
| Locks with unbounded holders | Priority inversion | Ceiling protocols; lock-free exchange |
| Cache and branch variability | Execution time varies with state | Measure worst case under load; consider cache partitioning |
| Dynamic dispatch and exceptions | Variable cost in some runtimes | Prefer static dispatch and status returns in hot paths |

#### Static Allocation and Memory Pools

```python
class Pool:
    """Fixed-size object pool: O(1) acquire and release, no allocation at runtime."""
    def __init__(self, factory, size: int) -> None:
        self._items = [factory() for _ in range(size)]
        self._free = list(range(size))

    def acquire(self):
        if not self._free:
            raise MemoryError("pool exhausted")     # defined failure, not a stall
        idx = self._free.pop()
        return idx, self._items[idx]

    def release(self, idx: int) -> None:
        self._free.append(idx)

msg_pool = Pool(lambda: {"id": 0, "payload": None}, size=4)
idx, msg = msg_pool.acquire()
msg["id"] = 7
msg_pool.release(idx)
```

Pool exhaustion should be a **designed, tested failure mode** with a defined reaction.

#### Deterministic Time Handling

- Use a **monotonic clock** for intervals; wall-clock time can jump (NTP adjustments, manual changes).
- Schedule against **absolute release times** to avoid drift.
- Inject the clock as a dependency so timing logic is testable.
- For distributed timing, use a synchronized time base where required (for example, IEEE 1588 Precision Time Protocol, or fieldbus distributed clocks); accuracy depends on hardware support and network design.

```python
import time
from typing import Callable

def periodic_loop(period_s: float, body: Callable[[], None], iterations: int,
                  clock: Callable[[], float] = time.monotonic,
                  sleep: Callable[[float], None] = time.sleep) -> list[float]:
    """Absolute-time pacing. Returns per-iteration start offsets to measure jitter."""
    start = clock()
    offsets = []
    for k in range(iterations):
        release = start + k * period_s          # absolute release time
        delay = release - clock()
        if delay > 0:
            sleep(delay)
        offsets.append(clock() - release)       # lateness (jitter contribution)
        body()
    return offsets
```

### Control-Loop Patterns

#### Sense-Compute-Act Cycle

The canonical control loop reads inputs at a consistent instant, computes, and writes outputs at a consistent instant. Separating the phases keeps input-to-output latency small and constant.

```mermaid
flowchart LR
    S[Sample inputs: latch all together] --> C[Compute control law]
    C --> A[Write outputs: apply together]
    A --> W[Wait for next period]
    W --> S
```

**Input/Output latching:** read all inputs at the start of the cycle into an immutable snapshot and write all outputs at the end, so computation sees a consistent view. This mirrors the scan cycle of a PLC.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Inputs:
    position: float
    velocity: float
    stamp_s: float

@dataclass(frozen=True)
class Outputs:
    torque_cmd: float

def control_law(inp: Inputs, target: float, kp: float = 5.0, kd: float = 0.5,
                torque_limit: float = 10.0) -> Outputs:
    torque = kp * (target - inp.position) - kd * inp.velocity
    torque = max(-torque_limit, min(torque_limit, torque))   # saturate
    return Outputs(torque)

print(control_law(Inputs(position=0.8, velocity=0.1, stamp_s=0.0), target=1.0))
```

**Output**

```plaintext
Outputs(torque_cmd=0.95)
```

#### Discrete-Time Considerations

A continuous controller must be discretized with a known sample period $T_s$. Timing jitter perturbs the effective $T_s$ and degrades stability margins. For a discrete PID:

$$u_k = K_p e_k + K_i T_s \sum_{j=0}^{k} e_j + K_d \frac{e_k - e_{k-1}}{T_s}$$

Use the **measured** period in derivative and integral terms if jitter is non-negligible, and add **anti-windup** so the integral does not accumulate while the actuator is saturated.

```python
class PID:
    def __init__(self, kp: float, ki: float, kd: float, out_min: float, out_max: float) -> None:
        self.kp, self.ki, self.kd = kp, ki, kd
        self.out_min, self.out_max = out_min, out_max
        self._integral = 0.0
        self._prev_error: float | None = None

    def step(self, setpoint: float, measurement: float, dt: float) -> float:
        assert dt > 0.0, "pre: dt must be positive"
        error = setpoint - measurement
        derivative = 0.0 if self._prev_error is None else (error - self._prev_error) / dt
        candidate_integral = self._integral + error * dt
        raw = self.kp * error + self.ki * candidate_integral + self.kd * derivative
        out = max(self.out_min, min(self.out_max, raw))
        if out == raw:                       # anti-windup: integrate only when not saturated
            self._integral = candidate_integral
        self._prev_error = error
        return out

pid = PID(kp=2.0, ki=1.0, kd=0.1, out_min=-5.0, out_max=5.0)
print([round(pid.step(1.0, m, 0.01), 3) for m in (0.0, 0.2, 0.5)])
```

**Output**

```plaintext
[2.02, 1.68, 1.05]
```

#### Watchdog and Deadline Supervision

A watchdog confirms that the control task is alive and on time. On expiry it must drive outputs to a defined safe state.

```python
from typing import Callable

class DeadlineWatchdog:
    """Trips if the monitored task does not check in within timeout_s."""
    def __init__(self, timeout_s: float, on_trip: Callable[[], None],
                 clock: Callable[[], float]) -> None:
        self._timeout, self._on_trip, self._clock = timeout_s, on_trip, clock
        self._last = clock()
        self.tripped = False

    def check_in(self) -> None:
        if not self.tripped:
            self._last = self._clock()

    def supervise(self) -> None:
        if not self.tripped and self._clock() - self._last > self._timeout:
            self.tripped = True
            self._on_trip()      # latch: does not self-clear

t = {"now": 0.0}
actions: list[str] = []
wd = DeadlineWatchdog(0.010, lambda: actions.append("SAFE_TORQUE_OFF"), lambda: t["now"])
t["now"] = 0.004; wd.check_in(); wd.supervise()
t["now"] = 0.020; wd.supervise()
print(actions)
```

**Output**

```plaintext
['SAFE_TORQUE_OFF']
```

The supervising watchdog should run on **independent timing** (a hardware timer or separate core), because a supervisor that shares the failing task's scheduler can fail together with it.

### Reliability Patterns for Real-Time Systems

#### Fail-Safe Defaults and Output Holding

Define what each output does when its controller stops updating:

| Output Behavior | Description | Use |
| --- | --- | --- |
| Hold last value | Keep previous command | Rarely safe for motion; acceptable for slow processes |
| Go to safe value | Predefined value (zero torque, valve closed) | Common for actuators |
| Ramp down | Controlled deceleration | Motion axes where abrupt stops are hazardous |
| De-energize | Remove power (safe torque off) | Hardware safety response |

#### Graceful Degradation Under Overload

When the CPU is overloaded, shed **lowest-criticality** work first and keep the control path intact.

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> Degraded: load above threshold or repeated overruns
    Degraded --> Normal: load below threshold for hold time
    Degraded --> Emergency: control deadline missed
    Emergency --> [*]: safe state entered, operator reset required
```

```python
def shed_load(load_ratio: float, tasks_by_criticality: list[tuple[str, int]]) -> list[str]:
    """tasks_by_criticality = [(name, criticality)], higher number = more critical.
    Returns tasks to keep running. Thresholds are illustrative."""
    if load_ratio < 0.7:
        cutoff = 0
    elif load_ratio < 0.85:
        cutoff = 1        # drop criticality 0 (telemetry, visualization)
    else:
        cutoff = 2        # keep only control and safety monitoring
    return [n for n, c in tasks_by_criticality if c >= cutoff]

tasks = [("servo_loop", 3), ("safety_monitor", 3), ("planner", 2), ("telemetry", 0), ("ui_feed", 0)]
print(shed_load(0.9, tasks))
```

**Output**

```plaintext
['servo_loop', 'safety_monitor']
```

Mixed-criticality scheduling is an active research and engineering area; specific guarantees depend on the chosen framework and certification requirements.

#### Redundancy and Voting

| Pattern | Description | Trade-off |
| --- | --- | --- |
| Dual-channel with comparison | Two independent computations compared; mismatch triggers safe state | Detects faults; does not mask them |
| Triple Modular Redundancy (TMR) | Three channels, majority vote | Masks single faults; higher cost |
| Watchdog channel / monitor | Simple independent checker supervises a complex controller | Low cost; checker must be simpler and independent |
| Heartbeat exchange | Peers exchange periodic liveness messages | Detects stalls and link loss |

```python
def majority_vote(a: float, b: float, c: float, tolerance: float) -> float | None:
    """Return a value agreed by at least two channels within tolerance, else None (fault)."""
    pairs = [(a, b), (a, c), (b, c)]
    for x, y in pairs:
        if abs(x - y) <= tolerance:
            return (x + y) / 2.0
    return None

print(majority_vote(1.00, 1.01, 5.0, tolerance=0.05), majority_vote(1.0, 3.0, 5.0, tolerance=0.05))
```

**Output**

```plaintext
1.005 None
```

Note that redundant channels running identical software share systematic (design) faults; diversity in implementation or hardware may be required by applicable standards.

### Real-Time Communication Patterns

#### Cyclic Process Data Exchange

Industrial fieldbuses commonly exchange **process data** on a fixed cycle (input image in, output image out), with acyclic channels for configuration and diagnostics. The application cycle is synchronized to the bus cycle to minimize latency and jitter.

```mermaid
sequenceDiagram
    participant M as Master controller
    participant D1 as Drive
    participant D2 as I/O module
    loop every bus cycle
        M->>D1: outputs (setpoints)
        M->>D2: outputs
        D1-->>M: inputs (feedback)
        D2-->>M: inputs
        M->>M: compute next outputs
    end
```

#### Publish-Subscribe with Quality of Service

Data-centric middleware (for example, DDS, as used by ROS 2) exposes policies that shape timing behavior. Commonly relevant policies include:

| QoS Concept | Real-Time Relevance |
| --- | --- |
| Reliability (best-effort vs. reliable) | Best-effort avoids retransmission delay; reliable may add latency |
| History depth | Bounds queue memory |
| Deadline | Detects missed publication periods |
| Lifespan | Discards stale samples |
| Liveliness | Detects failed publishers |

[Unverified] Exact policy names, defaults, and behavior differ between middleware implementations and versions, and a general-purpose network stack does not by itself guarantee bounded latency. Consult the documentation of the middleware and network in use.

#### Time-Sensitive Networking (TSN)

TSN is a family of IEEE 802.1 standards extending Ethernet with time synchronization, scheduled traffic, and bounded latency for real-time traffic. [Inference] Its practical benefit depends on end-to-end support across switches and endpoints and on correct configuration.

### Operating System and Platform Considerations

| Concern | Practice |
| --- | --- |
| RTOS vs. general-purpose OS | RTOSes provide bounded scheduling latency and priority-based preemption; general-purpose kernels can approach soft real-time with real-time patches or configurations, with latency that must be measured |
| Core isolation | Dedicate cores to real-time tasks; keep interrupts and background services on other cores |
| Scheduling class | Use fixed-priority real-time classes (for example, `SCHED_FIFO` on POSIX systems) with care; a runaway high-priority task can starve the system |
| Memory | Lock and pre-fault memory; avoid swap |
| Power management | Disable or constrain frequency scaling and deep sleep states that add wake-up latency |
| Virtualization | Adds jitter unless configured for real-time; measure on the deployed stack |
| Hypervisor partitioning | Separate real-time and general-purpose guests with dedicated resources |

```python
# POSIX-only illustration; requires privileges and appropriate system configuration.
import os

def try_enable_realtime_priority(priority: int = 50) -> bool:
    try:
        os.sched_setscheduler(0, os.SCHED_FIFO, os.sched_param(priority))
        return True
    except (AttributeError, PermissionError, OSError):
        return False       # not available or not permitted: run at normal priority

print("realtime scheduling enabled:", try_enable_realtime_priority())
```

**Output**

```plaintext
realtime scheduling enabled: False
```

The result depends on operating system, permissions, and kernel configuration. Always provide a defined behavior when real-time scheduling is unavailable, and never assume it silently succeeded.

### Timing Analysis and Verification

#### Worst-Case Execution Time

| Approach | Description | Caveat |
| --- | --- | --- |
| Static analysis | Analyze code paths and hardware model to bound WCET | Requires accurate hardware models; can be pessimistic |
| Measurement-based | Run under stress and record maxima | Observed maximum is a lower bound on true WCET |
| Hybrid | Measure basic blocks and combine with path analysis | Balances effort and rigor |

[Inference] For certification-relevant work, measurement alone is generally insufficient; the required rigor is set by the applicable standard and safety integrity level.

#### Measuring Latency and Jitter

```python
import statistics

def summarize_jitter(offsets_s: list[float]) -> dict[str, float]:
    ms = sorted(o * 1000 for o in offsets_s)
    def pct(p: float) -> float:
        return ms[min(len(ms) - 1, int(p * len(ms)))]
    return {
        "min_ms": ms[0],
        "mean_ms": statistics.fmean(ms),
        "p99_ms": pct(0.99),
        "max_ms": ms[-1],
    }

print(summarize_jitter([0.0001, 0.0002, 0.00015, 0.0009, 0.0001]))
```

**Output**

```plaintext
{'min_ms': 0.1, 'mean_ms': 0.27, 'p99_ms': 0.9, 'max_ms': 0.9}
```

Report **maximum and high percentiles**, not just the mean, since real-time correctness is decided by the tail.

#### Verification Techniques

| Technique | Purpose |
| --- | --- |
| Schedulability analysis | Prove all deadlines met under stated assumptions |
| Stress and soak testing | Expose rare worst-case interleavings and thermal or memory effects |
| Cyclic latency tests (for example, long-duration timer-latency measurement tools) | Characterize scheduling latency on the target |
| Fault injection | Delay tasks, drop messages, and verify the reaction |
| Trace analysis | Inspect scheduling traces to find blocking and inversion |
| Hardware-in-the-loop | Validate against real timing of sensors and actuators |
| Model checking of timed automata | Verify timing properties of protocols and state machines |

### Testing Real-Time Logic Deterministically

Inject clocks and schedulers so timing logic can be tested without real waiting or nondeterminism.

```python
import unittest

class FakeClock:
    def __init__(self) -> None:
        self.t = 0.0
    def now(self) -> float:
        return self.t
    def advance(self, dt: float) -> None:
        self.t += dt

class TestRealTimePatterns(unittest.TestCase):
    def test_response_time_meets_deadlines(self):
        tasks = [(1.0, 5.0), (2.0, 10.0), (3.0, 20.0)]
        for i, (c, t) in enumerate(tasks):
            self.assertIsNotNone(response_time(c, 0.0, tasks[:i], t))

    def test_overloaded_set_is_rejected(self):
        tasks = [(3.0, 5.0), (4.0, 6.0)]        # U > 1
        self.assertIsNone(response_time(4.0, 0.0, tasks[:1], 6.0))

    def test_ring_buffer_drops_oldest(self):
        rb = RingBuffer(2)
        for v in (1, 2, 3):
            rb.push_drop_oldest(v)
        self.assertEqual((rb.pop(), rb.pop()), (2, 3))

    def test_watchdog_trips_and_latches(self):
        clock = FakeClock()
        hits: list[int] = []
        wd = DeadlineWatchdog(0.01, lambda: hits.append(1), clock.now)
        clock.advance(0.02); wd.supervise()
        clock.advance(0.02); wd.supervise()
        self.assertEqual(hits, [1])             # fires once and latches

    def test_pid_saturates_output(self):
        pid = PID(kp=100.0, ki=0.0, kd=0.0, out_min=-1.0, out_max=1.0)
        self.assertEqual(pid.step(10.0, 0.0, 0.01), 1.0)

if __name__ == "__main__":
    unittest.main()
```

### Pattern Selection Guide

| Problem | Pattern |
| --- | --- |
| Need simple, fully predictable timing | Cyclic executive, time-triggered schedule |
| Mixed periods with preemption | Fixed-priority scheduling (rate-monotonic), response-time analysis |
| Dynamic workloads with high utilization | EDF with admission control |
| Handling hardware events | Top half / bottom half (short ISR plus deferred task) |
| Passing data between rates or domains | Bounded ring buffer, latest-value mailbox, triple buffer |
| Shared resource among priorities | Priority ceiling or inheritance, or avoid sharing |
| Occasional slow task threatens control loop | Real-time / non-real-time partition, bounded queues |
| Unbounded latency from allocation or I/O | Static allocation, pools, deferred logging |
| Control task might hang or overrun | Independent watchdog with safe-state reaction |
| Overload risk | Load shedding by criticality, graceful degradation |
| Single-fault tolerance required | Redundancy, voting, monitor channel |
| Distributed timing coordination | Synchronized time base, cyclic bus exchange, TSN |

### Common Pitfalls

- **Optimizing average speed instead of worst-case behavior:** a fast system with rare long stalls is still failing its deadlines.
- **Sleeping for a period instead of scheduling against absolute time:** produces cumulative drift and jitter.
- **Blocking, allocating, or logging in the real-time path:** introduces unbounded latency.
- **Unbounded priority inversion:** shared mutexes among tasks of different priorities without inheritance or ceiling protocols.
- **Long ISRs:** delay other interrupts and tasks; keep them minimal and defer work.
- **Assuming measured maxima equal WCET:** rare paths, cache states, and interference may not appear in tests.
- **Ignoring multi-core interference:** shared caches, memory bandwidth, and buses make timing depend on other cores' behavior.
- **Running real-time work on a general-purpose stack without measurement:** kernel, driver, and power-management effects can dominate.
- **Using wall-clock time for control timing:** clock adjustments corrupt intervals; use monotonic clocks.
- **Unsynchronized multi-sensor data:** fusing samples with different timestamps without alignment degrades estimates; carry timestamps and align or interpolate.
- **No defined reaction to a deadline miss:** overruns must lead to logged, bounded, safe behavior.
- **Watchdog sharing fate with the monitored task:** an independent timing source is required.
- **Self-clearing fault handling on control paths:** a fault that clears itself may restart motion unexpectedly; latch and require deliberate reset.
- **Integrator windup and unbounded outputs:** saturate outputs and freeze integration when saturated.
- **Treating software real-time behavior as a safety function:** certified, independent safety mechanisms remain required wherever hazards exist.
- **Over-engineering:** applying hard real-time techniques to functions that are soft real-time increases cost and complexity without benefit.

### Design Checklist

| Area | Question |
| --- | --- |
| Requirements | Are deadlines, periods, jitter limits, and their hard, firm, or soft classes stated for every task? |
| Partitioning | Are real-time, non-real-time, and safety domains separated with bounded interfaces? |
| Scheduling | Is the policy chosen and backed by schedulability or response-time analysis? |
| WCET | Are WCET bounds obtained by an appropriate method for each real-time task? |
| Determinism | Are allocation, blocking I/O, page faults, and unbounded loops removed from the critical path? |
| Synchronization | Are shared resources protected by priority inheritance or ceiling protocols, or eliminated? |
| Data exchange | Are queues bounded with a defined overflow policy, and are stale data discarded? |
| Time | Are monotonic clocks and absolute release times used, with timestamps carried on data? |
| Overrun handling | Is there a defined reaction to deadline misses and overload? |
| Watchdogs | Are supervisors independent of the tasks they monitor and tied to safe states? |
| Fault behavior | Do outputs have defined fail-safe behavior, and do serious faults latch? |
| Platform | Are cores, memory, power states, and interrupts configured and measured on target hardware? |
| Verification | Are latency and jitter measured (max and percentiles) under stress and hardware-in-the-loop? |
| Safety boundary | Are certified safety functions independent of the real-time application software? |

**Conclusion**

Real-time design patterns make timing a first-class, analyzable property of software. The essential moves are consistent: state each deadline and its criticality, partition the system so deterministic work is isolated from unbounded work, choose a scheduling scheme that can be analyzed (cyclic executives, fixed-priority preemption with response-time analysis, or EDF), and communicate across rates and domains through bounded, non-blocking structures. Determinism is protected by removing allocation, blocking, and unbounded operations from the critical path, by controlling priority inversion, and by pacing against absolute monotonic time. In robotics and automation these patterns are completed by control-loop discipline (latched I/O, saturation, anti-windup), independent watchdogs with defined safe-state reactions, graceful degradation under overload, and redundancy where single-fault tolerance is required, all verified by worst-case analysis and on-target measurement, and all layered beneath independent, certified safety functions rather than substituting for them.

**Related Topics**

- Rate-Monotonic and Deadline-Monotonic Analysis, Response-Time Analysis
- Earliest Deadline First and Mixed-Criticality Scheduling
- RTOS Concepts (FreeRTOS, Zephyr, VxWorks, QNX) and PREEMPT_RT Linux
- Priority Inheritance and Priority Ceiling Protocols
- Lock-Free and Wait-Free Data Structures, Memory Ordering
- Worst-Case Execution Time Analysis and Cache Interference
- Fieldbus and Industrial Ethernet (EtherCAT, PROFINET, CAN, TSN)
- DDS, ROS 2 Executors, and Real-Time QoS Configuration
- PLC Scan Cycle and IEC 61131-3 Programming
- Discrete-Time Control, Digital PID, and Anti-Windup
- Watchdog Design and Fault Detection, Isolation, and Recovery (FDIR)
- Functional Safety Standards (IEC 61508, ISO 13849, ISO 10218)
- Timed Automata and Model Checking of Real-Time Systems