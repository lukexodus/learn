## Redundancy, Watchdog and Supervisor Patterns


### Overview

**Redundancy**, **Watchdog**, and **Supervisor** patterns are complementary architectural mechanisms for building systems that continue to operate safely, or fail into a defined safe state, when components fault. They address three distinct questions:

- **Redundancy:** *What continues to work if a component fails?* Extra resources (hardware, software, information, or time) are added so a single fault does not cause system failure.
- **Watchdog:** *How do we detect that a component has stopped behaving?* A monitor expects periodic evidence of liveness or progress and triggers a reaction when that evidence is missing or late.
- **Supervisor:** *What do we do about it?* A dedicated component observes health, decides on recovery actions (restart, failover, degrade, safe stop), and coordinates lifecycle across other components.

In Robotics & Automation these patterns appear in safety PLCs and safety controllers, dual-channel emergency-stop circuits, redundant encoders and drives, triple-modular-redundant flight computers, ROS 2 lifecycle and launch supervision, Erlang/OTP-style supervision trees, hardware watchdog timers on microcontrollers, and fleet-level health management.

**Key Points**

- **Detection, decision, and reaction are separate concerns.** Watchdogs detect, supervisors decide and coordinate, redundancy provides the capacity to keep going.
- Redundancy only helps against **independent** faults; **common-cause failures** (shared power, shared software bug, shared clock) defeat naive replication.
- A monitor must be **independent** of what it monitors, otherwise a single fault can disable both the function and its protection.
- Every recovery path must end in a **defined safe state**, and that path must be tested as rigorously as normal operation.
- These patterns raise availability and safety but add complexity, cost, and new failure modes (false trips, split-brain, failover flapping).

---

### Foundational Concepts

#### Fault, Error, Failure

| Term | Definition | Robotics Example |
| --- | --- | --- |
| Fault | Underlying defect or abnormal condition | Cracked encoder wire, software bug, EMI spike |
| Error | Incorrect internal state caused by a fault | Joint angle reads 0 while arm is moving |
| Failure | Deviation from specified service visible externally | Arm drifts into a fixture |
| Fault tolerance | Continued correct service despite faults | Second encoder takes over |
| Fail-safe | On failure, transitions to a safe state | Brakes engage, torque removed |
| Fail-operational | On failure, continues (possibly degraded) operation | Redundant steering keeps vehicle controllable |
| Fail-silent | Component either produces correct output or none | Node stops publishing rather than emitting garbage |
| Fail-stop | Component halts and its halting is detectable | Process crash detected by supervisor |
| Byzantine fault | Component behaves arbitrarily or maliciously, possibly inconsistently across observers | Node sends different values to different peers |
| Common-cause failure | One cause disables multiple redundant elements | Shared 24 V supply brownout |
| Latent fault | Present but not yet revealed | Failed backup unit never exercised |

#### Reliability and Availability

For a component with constant failure rate $\lambda$, reliability over time $t$ is:

$$R(t) = e^{-\lambda t}$$

Steady-state availability with mean time to failure (MTTF) and mean time to repair (MTTR) is:

$$A = \frac{\text{MTTF}}{\text{MTTF} + \text{MTTR}}$$

For $n$ independent components in **series** (all must work) versus **parallel** (at least one must work):

$$R_{series} = \prod_{i=1}^{n} R_i \qquad R_{parallel} = 1 - \prod_{i=1}^{n} (1 - R_i)$$

For **k-out-of-n** redundancy with identical components of reliability $R$:

$$R_{k/n} = \sum_{i=k}^{n} \binom{n}{i} R^{i} (1-R)^{n-i}$$

Triple modular redundancy (2-out-of-3 voting) gives $R_{TMR} = 3R^2 - 2R^3$, ignoring voter failure. TMR improves reliability over a single unit only when $R > 0.5$ (and for short mission times), and the voter is itself a single point of failure unless replicated. These formulas assume independence; common-cause failures reduce real-world benefit, often modeled with a beta factor $\beta$ representing the fraction of failures common to all channels [Inference: appropriate $\beta$ values depend on design, diversity, and environment].

---

### Redundancy Patterns

#### Redundancy Dimensions

| Dimension | Description | Robotics Example |
| --- | --- | --- |
| Hardware (spatial) | Duplicate physical components | Dual encoders, dual safety relays, two CPUs |
| Software | Multiple software instances or versions | N-version programming, recovery blocks |
| Information | Extra data enabling detection or correction | CRC, ECC memory, parity, sequence counters |
| Temporal (time) | Repeat computation or transmission | Retry, re-read a sensor, repeat a frame |
| Analytical / functional | Different means producing the same quantity | Estimate speed from motor current and from encoder |

#### Redundancy Configurations

| Configuration | Description | Detects | Tolerates | Typical Use |
| --- | --- | --- | --- | --- |
| Cold standby | Spare unpowered or idle until failover | Via external monitor | 1 fault, with recovery delay | Non-critical spare controllers |
| Warm standby | Spare powered and partially synchronized | Via monitor | 1 fault, shorter recovery | Fleet manager replicas |
| Hot standby (active-passive) | Spare fully synchronized, takes over fast | Via heartbeat | 1 fault, brief switchover | Redundant PLCs, motion controllers |
| Active-active | All replicas serve load | Comparison or health check | Loss of one replica, capacity reduced | Load-balanced services |
| Dual-channel (1oo2) | Two channels; either can trigger the safe action | Cross-comparison | 1 dangerous failure of a channel | Emergency stop circuits |
| 2oo2 | Both channels must agree to act | Comparison | Fails safe-or-halt on disagreement | Availability-critical actuation |
| 2oo3 / TMR | Three channels, majority vote | Voter | 1 fault, continues | Flight control, critical sensing |
| Dual with diagnostics (1oo2D) | Two channels plus diagnostic coverage | Diagnostics | Improved safe failure fraction | Safety PLCs |
| N-version diverse | Independently developed implementations | Comparison or vote | Design faults (to a degree) | Highly critical software |
| Analytical redundancy | Model-based cross-check | Residual thresholds | Sensor faults | Speed or position plausibility |

The notation "MooN" means M channels must agree or act out of N.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Triple Modular Redundancy with Voter (svg_diagram)</title>
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold">Triple Modular Redundancy with Voter (svg_diagram)</text>
<rect x="30" y="160" width="110" height="60" fill="#dbeafe" stroke="#1e40af" rx="6" />
<text x="85" y="195" text-anchor="middle" font-weight="bold">Input / Sensor</text>
<rect x="240" y="70" width="140" height="60" fill="#dcfce7" stroke="#166534" rx="6" />
<text x="310" y="105" text-anchor="middle" font-weight="bold">Channel A</text>
<rect x="240" y="160" width="140" height="60" fill="#dcfce7" stroke="#166534" rx="6" />
<text x="310" y="195" text-anchor="middle" font-weight="bold">Channel B</text>
<rect x="240" y="250" width="140" height="60" fill="#dcfce7" stroke="#166534" rx="6" />
<text x="310" y="285" text-anchor="middle" font-weight="bold">Channel C</text>
<rect x="480" y="160" width="110" height="60" fill="#fef9c3" stroke="#854d0e" stroke-width="2" rx="6" />
<text x="535" y="185" text-anchor="middle" font-weight="bold">Voter</text>
<text x="535" y="203" text-anchor="middle" font-size="11">2-out-of-3</text>
<rect x="660" y="160" width="110" height="60" fill="#fee2e2" stroke="#991b1b" rx="6" />
<text x="715" y="195" text-anchor="middle" font-weight="bold">Actuator</text>
<line x1="140" y1="190" x2="240" y2="100" stroke="#333" stroke-width="2" />
<line x1="140" y1="190" x2="240" y2="190" stroke="#333" stroke-width="2" />
<line x1="140" y1="190" x2="240" y2="280" stroke="#333" stroke-width="2" />
<line x1="380" y1="100" x2="480" y2="180" stroke="#333" stroke-width="2" />
<line x1="380" y1="190" x2="480" y2="190" stroke="#333" stroke-width="2" />
<line x1="380" y1="280" x2="480" y2="200" stroke="#333" stroke-width="2" />
<line x1="590" y1="190" x2="660" y2="190" stroke="#333" stroke-width="2" />
<text x="400" y="360" text-anchor="middle" font-size="11">The voter and the shared input are single points of failure unless themselves replicated or diversified.</text>
</svg>

#### Voting and Comparison

| Method | Description | Notes |
| --- | --- | --- |
| Exact majority | Outputs must match bit for bit | Only for deterministic replicas with identical inputs |
| Median select | Choose the median of three analog or numeric values | Robust to one arbitrarily wrong value |
| Mid-value select | Middle value among redundant sensors | Common in avionics-style sensing |
| Averaging with outlier rejection | Average values within tolerance of the median | Smooth, tolerates small disagreement |
| Threshold comparison (dual) | Flag disagreement beyond tolerance | Detects but cannot tell which channel is wrong |
| Plausibility arbitration | Use model or history to pick the credible channel | Requires a good model |

```python
from statistics import median
from typing import Optional, Sequence

def vote_median(values: Sequence[Optional[float]], tol: float) -> tuple[Optional[float], list[int]]:
    """Return (voted value, indices of suspect channels). None entries are invalid channels."""
    valid = [(i, v) for i, v in enumerate(values) if v is not None]
    if len(valid) < 2:
        return None, [i for i, v in enumerate(values) if v is None]   # cannot vote: caller must degrade
    m = median(v for _, v in valid)
    suspects = [i for i, v in valid if abs(v - m) > tol]
    suspects += [i for i, v in enumerate(values) if v is None]
    good = [v for i, v in valid if abs(v - m) <= tol]
    if len(good) < 2:
        return None, suspects                                          # no agreeing pair: fault
    return sum(good) / len(good), suspects

val, bad = vote_median([10.02, 10.01, 14.9], tol=0.2)
print(val, bad)
```

**Output**

```plaintext
10.015 [2]
```

**Key Points**

- The voter reports **which channel is suspect**, enabling diagnostics and exclusion, not just a voted value.
- With fewer than two agreeing channels, the function returns "no value"; the caller must enter a degraded or safe mode rather than trusting a guess.
- Comparison tolerance reflects sensor noise and sampling skew; too tight causes false alarms, too loose masks faults.

#### Diversity

Identical replicas share design faults. **Diversity** reduces common-cause failures:

| Diversity Type | Example |
| --- | --- |
| Hardware diversity | Different processor architectures or vendors per channel |
| Software diversity | Independently developed algorithms or different compilers |
| Sensing principle diversity | Optical encoder plus resolver; lidar plus radar |
| Temporal diversity | Channels sampled at offset instants |
| Physical/path diversity | Separate cable routes and power feeds |

Diversity adds development cost and integration complexity, and independent teams can still make correlated mistakes from shared specifications [Inference: effectiveness depends on process rigor and specification independence].

---

### Watchdog Patterns

A **watchdog** is a monitor that expects a periodic signal ("kick", "pet", "heartbeat") and triggers a reaction if the signal is late, missing, or wrong.

#### Watchdog Types

| Type | Mechanism | Detects | Limitation |
| --- | --- | --- | --- |
| Simple timeout watchdog | Reset if not kicked within timeout $T_w$ | Hang, crash, deadlock | A stuck kick loop (kick from an ISR while main logic is dead) defeats it |
| Windowed watchdog | Kick must arrive inside an early-late window | Hang and runaway loops (too-fast kicks) | Needs well-chosen window bounds |
| Question-and-answer (challenge-response) | Monitor sends a question; monitored computes a specific answer | Program flow errors, CPU faults | More complex; requires independent monitor logic |
| Program-flow (logical) monitoring | Checkpoints must be reached in an expected sequence | Skipped or reordered code | Instrumentation effort |
| Deadline / timing monitoring | Task must finish within budget | Overruns | Requires WCET budgets |
| Heartbeat (distributed) | Peer sends periodic messages with sequence numbers | Node or link failure | Ambiguity between node and network failure |
| Progress / output-plausibility monitoring | Output must change or remain in range | Frozen or stuck-at outputs | Needs domain knowledge |
| External hardware watchdog | Independent chip or safety controller | CPU-level lockup | Extra hardware, wiring |
| Software watchdog (supervisory task) | Task inside the same system | Task-level faults | Shares fate with the host if the host fails |

```mermaid
stateDiagram-v2
    [*] --> Armed
    Armed --> Armed: kick inside window
    Armed --> Tripped: timeout (no kick) or kick too early
    Tripped --> SafeState: reaction (reset / de-energize)
    SafeState --> Armed: verified recovery
    SafeState --> [*]: permanent fault / manual reset
```

#### Timing Design

For a windowed watchdog with window $[T_{min}, T_{max}]$ measured from the previous kick, and a monitored loop with period $T_p$ and jitter bound $J$, choose:

$$T_{min} < T_p - J \qquad T_{max} > T_p + J$$

The worst-case fault detection time is at most $T_{max}$ after the last valid kick. The **fault reaction time** adds the reaction path (reset assertion, output de-energization). The sum of detection time, reaction time, and any remaining actuator stopping time must fit within the **process safety time** (the time a hazard takes to develop):

$$T_{detect} + T_{react} + T_{stop} \le T_{safety}$$

#### Practical Example: Windowed Watchdog with Program-Flow Checkpoints (Python)

```python
import time
from enum import Enum, auto

class WdState(Enum):
    ARMED = auto()
    TRIPPED = auto()

class WindowedWatchdog:
    """Software model of a windowed watchdog with checkpoint sequencing.
    For safety functions, prefer an independent hardware watchdog."""
    def __init__(self, t_min_s, t_max_s, expected_checkpoints, on_trip):
        self.t_min, self.t_max = t_min_s, t_max_s
        self.expected = list(expected_checkpoints)
        self.on_trip = on_trip
        self._seen = []
        self._last = time.monotonic()
        self.state = WdState.ARMED

    def checkpoint(self, name):
        self._seen.append(name)

    def kick(self):
        if self.state is WdState.TRIPPED:
            return
        now = time.monotonic()
        dt = now - self._last
        if dt < self.t_min:
            self._trip("kick too early")
        elif self._seen != self.expected:
            self._trip(f"flow mismatch: {self._seen}")
        else:
            self._last, self._seen = now, []

    def poll(self):
        """Called from an independent supervisory context."""
        if self.state is WdState.ARMED and time.monotonic() - self._last > self.t_max:
            self._trip("timeout")

    def _trip(self, reason):
        self.state = WdState.TRIPPED
        self.on_trip(reason)

wd = WindowedWatchdog(0.008, 0.015, ["sense", "compute", "actuate"],
                      on_trip=lambda r: print("SAFE STOP:", r))

# normal cycle
time.sleep(0.01)
for cp in ("sense", "compute", "actuate"):
    wd.checkpoint(cp)
wd.kick()
print("state after good cycle:", wd.state.name)

# faulty cycle: skipped "compute"
time.sleep(0.01)
wd.checkpoint("sense"); wd.checkpoint("actuate")
wd.kick()
```

**Output** (representative; timing-dependent)

```plaintext
state after good cycle: ARMED
SAFE STOP: flow mismatch: ['sense', 'actuate']
```

**Key Points**

- The **window** rejects both a hung loop (late kick) and a runaway loop (kick too early).
- **Checkpoint sequencing** ensures the kick reflects real progress, not just a timer interrupt that still fires while the main logic is dead.
- `poll()` must run in a context independent of the monitored loop; otherwise a stalled loop also stalls detection.
- This Python model illustrates logic. Safety-relevant watchdogs are implemented in independent hardware or a certified safety controller.

#### Anti-Pattern: Kicking the Watchdog from the Wrong Place

| Bad Practice | Why It Fails | Better Practice |
| --- | --- | --- |
| Kick in a timer ISR | ISR keeps running while application is dead | Kick only from the main control path after checks pass |
| Kick at the top of the loop unconditionally | Proves the loop started, not that it worked | Kick at the end, conditional on health checks and checkpoints |
| Multiple tasks each kick the same watchdog | One healthy task masks another's failure | Aggregate: kick only when all monitored tasks report alive |
| Disable watchdog during debugging in production images | Protection silently absent | Keep enabled; use debug-specific configuration with clear labeling |
| Very long timeout to avoid false trips | Detection latency exceeds safety time | Fix the underlying jitter; size timeout from measured timing |

---

### Heartbeat and Liveness in Distributed Systems

In distributed robotics, watchdogs become **heartbeat** protocols. A missing heartbeat is ambiguous: the peer may have failed, or the network may have. Detection quality depends on the failure detector.

| Detector | Description | Trade-off |
| --- | --- | --- |
| Fixed timeout | Declare failure after $k$ missed intervals | Simple; poor under variable network delay |
| Adaptive timeout (for example, phi-accrual) | Suspicion level from observed inter-arrival statistics | Adapts to jitter; more complex |
| Gossip-based detection | Peers share suspicion | Scales; slower consensus on failure |
| Lease-based | Holder must renew a time-limited lease | Prevents two active holders (with bounded clock drift); renewal latency |

For a heartbeat interval $T_h$ and tolerance of $k$ consecutive losses, the detection time bound is approximately:

$$T_{detect} \approx (k+1)\, T_h + \Delta_{net}$$

where $\Delta_{net}$ is the worst-case network delay variation. Smaller $T_h$ and $k$ detect faster but raise the false-positive rate on lossy wireless links.

```mermaid
sequenceDiagram
    participant P as Primary Controller
    participant B as Backup Controller
    participant A as Actuator Bus
    loop every 20 ms
        P->>B: heartbeat(seq n, state checkpoint)
        P->>A: command
    end
    Note over P: Primary fails
    B->>B: missed 3 heartbeats, suspect primary
    B->>P: fencing: revoke lease / power-gate output
    B->>A: take over commands (new epoch)
    A-->>B: ack (reject stale epoch commands)
```

The diagram highlights **fencing** and **epoch numbers**: the backup must ensure the old primary can no longer command actuators, otherwise both may drive the plant (split-brain).

---

### Supervisor Patterns

A **supervisor** observes the health of components and decides on recovery actions. It differs from a watchdog in scope: a watchdog answers "alive or not," while a supervisor manages **policy**, **ordering**, and **escalation**.

#### Supervisor Responsibilities

| Responsibility | Description |
| --- | --- |
| Lifecycle management | Start, stop, configure, activate components in dependency order |
| Health aggregation | Combine watchdog, heartbeat, diagnostic, and plausibility signals |
| Fault classification | Distinguish transient, intermittent, permanent, and critical faults |
| Recovery actions | Restart, reinitialize, failover, degrade, isolate, safe stop |
| Escalation | Increase severity if lower-level recovery fails |
| Mode management | Move system between operating modes (normal, degraded, limp-home, safe) |
| Restart policy | Limit restart rate and count to avoid flapping |
| Reporting | Log events, raise alarms, notify operators or fleet management |

#### Supervision Tree (Erlang/OTP Style)

Supervisors are arranged in a hierarchy; each supervises workers or sub-supervisors, and restart strategies contain faults locally.

| Strategy | Behavior | When to Use |
| --- | --- | --- |
| One-for-one | Restart only the failed child | Independent children |
| One-for-all | Restart all children when one fails | Children share tightly coupled state |
| Rest-for-one | Restart the failed child and those started after it | Ordered dependencies |
| Escalate | Supervisor fails itself if restart limits exceeded, propagating to its parent | Unrecoverable at this level |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Supervision Tree for a Mobile Robot (svg_diagram)</title>
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold">Supervision Tree for a Mobile Robot (svg_diagram)</text>
<rect x="300" y="50" width="200" height="50" fill="#fee2e2" stroke="#991b1b" stroke-width="2" rx="6" />
<text x="400" y="80" text-anchor="middle" font-weight="bold">Root Supervisor</text>
<rect x="80" y="160" width="190" height="50" fill="#fef9c3" stroke="#854d0e" rx="6" />
<text x="175" y="190" text-anchor="middle" font-weight="bold">Perception Supervisor</text>
<rect x="305" y="160" width="190" height="50" fill="#fef9c3" stroke="#854d0e" rx="6" />
<text x="400" y="190" text-anchor="middle" font-weight="bold">Navigation Supervisor</text>
<rect x="530" y="160" width="190" height="50" fill="#fef9c3" stroke="#854d0e" rx="6" />
<text x="625" y="190" text-anchor="middle" font-weight="bold">Drive Supervisor</text>
<rect x="30" y="290" width="110" height="46" fill="#dcfce7" stroke="#166534" rx="6" />
<text x="85" y="318" text-anchor="middle">LiDAR node</text>
<rect x="155" y="290" width="110" height="46" fill="#dcfce7" stroke="#166534" rx="6" />
<text x="210" y="318" text-anchor="middle">Camera node</text>
<rect x="290" y="290" width="110" height="46" fill="#dcfce7" stroke="#166534" rx="6" />
<text x="345" y="318" text-anchor="middle">Localizer</text>
<rect x="415" y="290" width="110" height="46" fill="#dcfce7" stroke="#166534" rx="6" />
<text x="470" y="318" text-anchor="middle">Planner</text>
<rect x="560" y="290" width="110" height="46" fill="#dcfce7" stroke="#166534" rx="6" />
<text x="615" y="318" text-anchor="middle">Motor driver</text>
<line x1="400" y1="100" x2="175" y2="160" stroke="#333" stroke-width="2" />
<line x1="400" y1="100" x2="400" y2="160" stroke="#333" stroke-width="2" />
<line x1="400" y1="100" x2="625" y2="160" stroke="#333" stroke-width="2" />
<line x1="175" y1="210" x2="85" y2="290" stroke="#333" stroke-width="2" />
<line x1="175" y1="210" x2="210" y2="290" stroke="#333" stroke-width="2" />
<line x1="400" y1="210" x2="345" y2="290" stroke="#333" stroke-width="2" />
<line x1="400" y1="210" x2="470" y2="290" stroke="#333" stroke-width="2" />
<line x1="625" y1="210" x2="615" y2="290" stroke="#333" stroke-width="2" />
<text x="400" y="385" text-anchor="middle" font-size="11">Faults are handled at the lowest level possible; repeated failure escalates to the parent supervisor.</text>
</svg>

#### Escalation Ladder

```mermaid
flowchart TD
    F[Fault detected] --> C{Classify}
    C -->|Transient| R1[Retry or re-read]
    C -->|Component crash| R2[Restart component]
    C -->|Repeated crash| R3[Failover to redundant unit]
    C -->|Loss of capability| R4[Degrade mode: reduced speed or function]
    R1 -->|persists| R2
    R2 -->|restart limit exceeded| R3
    R3 -->|no healthy replica| R4
    R4 -->|hazard cannot be excluded| R5[Safe stop: remove energy, apply brakes]
    C -->|Critical safety violation| R5
    R5 --> H[Latch fault, require verified manual reset]
```

#### Practical Example: Supervisor with Restart Budget and Escalation (Python)

```python
import time
from collections import deque
from dataclasses import dataclass, field
from enum import Enum, auto
from typing import Callable

class Health(Enum):
    OK = auto()
    FAILED = auto()

class Mode(Enum):
    NORMAL = auto()
    DEGRADED = auto()
    SAFE_STOP = auto()

@dataclass
class Child:
    name: str
    start: Callable[[], None]
    stop: Callable[[], None]
    health: Callable[[], Health]
    critical: bool = False               # failure of a critical child cannot be tolerated
    max_restarts: int = 3
    window_s: float = 30.0
    _restarts: deque = field(default_factory=deque)

class Supervisor:
    def __init__(self, children, on_safe_stop):
        self.children = children
        self.mode = Mode.NORMAL
        self.on_safe_stop = on_safe_stop

    def _restart_allowed(self, c: Child) -> bool:
        now = time.monotonic()
        while c._restarts and now - c._restarts[0] > c.window_s:
            c._restarts.popleft()                     # forget old restarts (sliding window)
        return len(c._restarts) < c.max_restarts

    def step(self):
        if self.mode is Mode.SAFE_STOP:
            return                                    # latched: only a verified reset leaves this state
        for c in self.children:
            if c.health() is Health.OK:
                continue
            if self._restart_allowed(c):
                c._restarts.append(time.monotonic())
                c.stop(); c.start()                   # in real systems: verify readiness before resuming
                print(f"restarted {c.name}")
            elif c.critical:
                self._enter_safe_stop(f"{c.name} exceeded restart budget")
                return
            else:
                self.mode = Mode.DEGRADED             # tolerate loss of a non-critical capability
                print(f"{c.name} disabled, mode -> DEGRADED")

    def _enter_safe_stop(self, reason):
        self.mode = Mode.SAFE_STOP
        self.on_safe_stop(reason)

# Demonstration with a permanently failing critical child
def always_failed(): return Health.FAILED
sup = Supervisor(
    [Child("motor_driver", lambda: None, lambda: None, always_failed, critical=True, max_restarts=2)],
    on_safe_stop=lambda r: print("SAFE STOP:", r))
for _ in range(4):
    sup.step()
```

**Output**

```plaintext
restarted motor_driver
restarted motor_driver
SAFE STOP: motor_driver exceeded restart budget
```

**Key Points**

- A **restart budget over a sliding window** prevents infinite restart loops (flapping), turning a persistent fault into an escalation.
- **Critical versus non-critical** classification determines whether the response is degradation or safe stop.
- `SAFE_STOP` is **latched**; leaving it requires an explicit, verified reset, not an automatic retry.
- The sketch omits readiness verification, restart back-off, dependency ordering, and persistence of fault records.

#### Mode Management

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> SelfTest: power-on
    SelfTest --> Normal: all checks pass
    SelfTest --> SafeStop: check fails
    Normal --> Degraded: non-critical capability lost
    Degraded --> Normal: capability restored and verified
    Normal --> SafeStop: critical fault
    Degraded --> SafeStop: critical fault or degradation limit
    SafeStop --> Init: verified reset by authorized operator
```

#### ROS 2 Lifecycle Supervision

ROS 2 managed (lifecycle) nodes expose states such as `unconfigured`, `inactive`, `active`, and `finalized`, with transitions like `configure`, `activate`, `deactivate`, and `cleanup`. A supervisor node can use these to bring components up in order (sensors before planners before actuators) and to deactivate actuator-facing nodes first on a fault.

```python
import rclpy
from rclpy.node import Node
from lifecycle_msgs.srv import ChangeState, GetState
from lifecycle_msgs.msg import Transition

class LifecycleSupervisor(Node):
    def __init__(self, managed):                      # e.g. ["lidar_driver", "planner", "motor_driver"]
        super().__init__("lifecycle_supervisor")
        self.managed = managed
        self.clients = {n: self.create_client(ChangeState, f"/{n}/change_state") for n in managed}

    def _transition(self, node, tid):
        req = ChangeState.Request()
        req.transition.id = tid
        fut = self.clients[node].call_async(req)
        rclpy.spin_until_future_complete(self, fut, timeout_sec=2.0)
        return fut.done() and fut.result() is not None and fut.result().success

    def bring_up(self):
        for n in self.managed:                        # dependency order: sensors -> logic -> actuators
            if not self._transition(n, Transition.TRANSITION_CONFIGURE): return False
        for n in self.managed:
            if not self._transition(n, Transition.TRANSITION_ACTIVATE): return False
        return True

    def safe_shutdown(self):
        for n in reversed(self.managed):              # actuators first
            self._transition(n, Transition.TRANSITION_DEACTIVATE)
```

Service names, message types, and default transition semantics depend on the ROS 2 distribution; verify against the installed version. The supervisor's own liveness must also be monitored (see the layered structure below), since it is otherwise a single point of failure.

---

### Combining the Patterns: Layered Safety Architecture

```mermaid
flowchart TB
    subgraph L3 [Layer 3: Fleet / Cloud Supervision]
        FM[Fleet health manager]
    end
    subgraph L2 [Layer 2: Application Supervisor - non-safety]
        SUP[Software supervisor: restart, degrade, mode manager]
        APP[Perception / Planning / Control nodes]
        SUP --> APP
    end
    subgraph L1 [Layer 1: Safety Controller - independent, certified]
        SWD[External windowed watchdog]
        SC[Dual-channel safety logic 1oo2D]
        STO[Safe torque off / brakes]
        SWD --> SC --> STO
    end
    subgraph L0 [Layer 0: Hardwired Protection]
        ES[E-stop chain, dual channel]
        LIM[Limit switches, current fuses]
    end
    APP -->|heartbeat and checkpoints| SWD
    SUP -->|health| FM
    ES --> SC
    LIM --> STO
    SC -->|permissive| APP
```

| Layer | Pattern Used | Independence Requirement |
| --- | --- | --- |
| L0 Hardwired | Dual-channel wiring, passive protection | No software dependency |
| L1 Safety controller | Redundancy (1oo2D), external watchdog, safe outputs | Separate hardware, separate power monitoring, independent of L2 |
| L2 Application supervisor | Software watchdogs, restart policy, mode management | May fail; must not be able to disable L1 |
| L3 Fleet supervision | Heartbeat to cloud, remote alarms | Advisory; never in the safety path |

**Design rule:** each higher layer may add availability and diagnostics, but only lower layers are trusted for safety; a lower layer never depends on a higher one to reach the safe state [Inference: exact allocation follows the applicable functional safety standard and risk assessment, for example ISO 13849, IEC 61508, ISO 10218, or ISO 26262 depending on domain].

---

### Redundancy in Communication and State

| Concern | Technique | Notes |
| --- | --- | --- |
| Redundant networks | Parallel Ethernet paths (PRP), ring topologies (MRP, HSR) | PRP duplicates frames on two independent networks; ring protocols reconverge after link loss with bounded recovery times that vary by protocol |
| Message integrity | CRC, sequence counters, timestamps, and message authentication for safety data | "Black channel" principle: safety layer assumes the transport can corrupt, delay, duplicate, reorder, or insert messages, and detects each |
| State replication | Checkpointing to standby, replicated logs, deterministic replication | Trade-off between failover speed and replication overhead |
| Consensus | Raft or Paxos for a small replica set requiring agreement on leader or state | Needs an odd number of replicas for majority quorum; not suited to hard real-time inner loops |
| Leader election with leases | One active controller at a time | Requires bounded clock drift and fencing to avoid split-brain |
| Redundant power | Dual supplies with diode-OR or ORing controllers, UPS | Monitor each feed to expose latent failures |

The **black channel** concept, used in safety fieldbus profiles, treats the communication stack as untrusted and adds safety measures at the endpoints:

| Threat | Countermeasure |
| --- | --- |
| Corruption | CRC over safety payload |
| Repetition | Sequence number |
| Loss | Sequence number and timeout |
| Insertion | Connection authenticity identifier |
| Wrong sequence | Sequence number check |
| Delay | Timestamp or watchdog timeout |
| Masquerade | Unique connection or source identification |

#### Failover Without Split-Brain

```python
from dataclasses import dataclass

@dataclass
class Command:
    epoch: int
    seq: int
    value: float

class ActuatorGate:
    """Accepts commands only from the highest epoch seen; stale primaries are rejected (fencing)."""
    def __init__(self):
        self.epoch, self.last_seq = 0, -1

    def accept(self, cmd: Command) -> bool:
        if cmd.epoch < self.epoch:
            return False                          # stale primary after failover
        if cmd.epoch > self.epoch:
            self.epoch, self.last_seq = cmd.epoch, -1   # new leader takes over
        if cmd.seq <= self.last_seq:
            return False                          # duplicate or reordered
        self.last_seq = cmd.seq
        return True

gate = ActuatorGate()
print(gate.accept(Command(1, 0, 0.5)))    # primary, epoch 1
print(gate.accept(Command(2, 0, 0.4)))    # backup promoted, epoch 2
print(gate.accept(Command(1, 1, 0.9)))    # old primary wakes up: rejected
```

**Output**

```plaintext
True
True
False
```

The **epoch (fencing token)** makes the actuator side the arbiter, so a delayed or zombie primary cannot override the new leader even if it believes it is still active.

---

### Plausibility and Analytical Redundancy

Not all redundancy needs duplicate hardware. Residual-based checks compare a measurement with a model or with a differently derived estimate.

$$r(t) = y(t) - \hat{y}(t) \qquad \text{fault flag if } |r(t)| > \theta \text{ for longer than } T_{conf}$$

where $\hat{y}$ is a model prediction (for example, wheel-speed estimate from motor current or commanded velocity), $\theta$ is a threshold set above noise and modeling error, and $T_{conf}$ is a confirmation time that suppresses transient false alarms. Threshold and confirmation time trade detection speed against false-alarm rate and should be tuned from data on the target system.

```python
class ResidualMonitor:
    def __init__(self, theta, confirm_s):
        self.theta, self.confirm_s = theta, confirm_s
        self._exceed_since = None

    def update(self, measured, predicted, now) -> bool:
        if abs(measured - predicted) > self.theta:
            if self._exceed_since is None:
                self._exceed_since = now
            return (now - self._exceed_since) >= self.confirm_s     # persistent deviation: fault
        self._exceed_since = None
        return False
```

Typical uses: encoder versus motor back-EMF speed, commanded versus measured current, odometry versus visual or inertial estimate, gripper command versus closure sensor.

---

### Robotics and Automation Applications

| Scenario | Redundancy | Watchdog | Supervisor |
| --- | --- | --- | --- |
| Industrial robot arm | Dual-channel safety inputs, dual encoders on critical axes | Safety controller monitors main controller, windowed | Controller manages modes, brake tests, safe stop categories |
| Collaborative robot | Redundant torque or position sensing with cross-check | Cyclic monitoring of speed and force limits | Power-and-force-limiting mode manager |
| AMR / AGV | Dual lidar safety scanners, redundant wheel odometry | Safety scanner OSSD monitoring, drive heartbeat | Navigation and drive supervisors, degraded (slow) mode |
| Drone / UAV | Redundant IMUs, GPS, TMR or dual flight computers | Hardware watchdog on flight controller, link-loss failsafe | Failsafe state machine (return-to-home, land) |
| Autonomous vehicle | Fail-operational steering, braking, and compute | Multi-level health monitoring | Minimal-risk-maneuver manager |
| PLC production line | Redundant PLC pair (hot standby), ring networks | Scan-cycle watchdog | SCADA and PLC mode and alarm supervision |
| Surgical or medical robot | Redundant position sensing, dual processors | Independent monitor processor | Safe-state manager with clinician alerts |
| Space and remote robots | Radiation-tolerant TMR, cold spares | Multiple watchdog levels, ground-command timeouts | Autonomous fault protection with safe mode |
| Fleet operations | Redundant brokers and replicas | Heartbeat and lease per robot | Fleet health manager, remote quarantine |

---

### Quality Attributes and Trade-offs

| Attribute | Benefit | Cost or Risk |
| --- | --- | --- |
| Availability | Failover and restart keep service running | Failover time; possible flapping |
| Safety | Defined safe state on fault | False trips reduce productivity; spurious stops may themselves be hazardous |
| Fault containment | Supervision trees isolate failures | Complex restart dependencies |
| Diagnosability | Voters, residuals, and logs pinpoint faults | Data volume; need for analysis tooling |
| Cost, mass, power | — | Duplicate hardware, wiring, and energy |
| Complexity | — | More states, more transitions, more test cases; redundancy management itself can be a source of faults |
| Maintainability | Hot-swappable spares | Latent faults if spares are not exercised |
| Timing | Bounded detection time | Overhead of monitoring and voting on the critical path |
| Certification | Evidence structures for safety cases | Effort for independence and diversity arguments |

**Safety versus availability tension:** 1oo2 architectures favor safety (either channel can trigger the safe action) but reduce availability through spurious trips; 2oo2 favors availability but can fail dangerous if one channel fails silent. 2oo3 and 1oo2D aim to improve both, at higher complexity and cost.

---

### Design Guidelines

1. **Define the safe state first** for every failure mode; design reactions to reach it within the process safety time.
2. **Separate detection, decision, and reaction** into distinct, testable mechanisms.
3. **Keep monitors independent** of monitored functions: separate clock, power, and (for safety) processor.
4. **Prefer windowed and flow-aware watchdogs** over simple timeout kicks; kick only after health checks pass.
5. **Protect against common-cause failures** using diversity, physical separation, separate power, and staggered maintenance.
6. **Detect latent faults** with periodic self-tests, proof tests, and exercised standbys; a hidden failed spare provides false confidence.
7. **Use fencing and epochs** to prevent split-brain during failover.
8. **Budget restarts** with sliding windows and back-off; escalate rather than loop forever.
9. **Classify components** as critical or non-critical to select degradation versus safe stop.
10. **Latch safety trips** and require verified, deliberate reset; avoid automatic restart after safety events.
11. **Monitor the monitors:** the supervisor and voter need their own supervision, and the safety layer must not depend on them.
12. **Timestamp and sequence-number safety-relevant messages,** assuming the transport is untrusted (black channel).
13. **Tune thresholds from measured data,** and log every trip with context to refine them.
14. **Test the failure paths** with fault injection at least as thoroughly as the nominal paths, on target hardware.

---

### Common Pitfalls and Anti-Patterns

1. **Watchdog kicked from an interrupt** or a dedicated timer task that survives a dead application.
2. **Single watchdog for multiple tasks** where one healthy task hides another's failure.
3. **Supervisor as a single point of failure,** unmonitored and with authority to disable protections.
4. **Common-cause blind spots:** replicas sharing power, clock, firmware, sensor supply, or compiler.
5. **Voter ignored in reliability analysis,** despite being in series with the redundant channels.
6. **Latent failure of standby units** never exercised until needed.
7. **Split-brain** from failover without fencing or lease expiry.
8. **Restart storms:** unlimited retry loops that consume resources and mask persistent faults.
9. **Tolerances too tight or too loose** causing nuisance trips or hidden faults.
10. **Automatic reset after safety trip,** re-energizing a hazard without verification.
11. **Watchdog timeout longer than safety time,** making the protection ineffective.
12. **Redundancy added without a management strategy:** more components, but no defined behavior on disagreement.
13. **Same-timestamp assumption** when comparing redundant sensors sampled at different instants, producing false disagreement.
14. **Software watchdog on the same failing core** protecting against CPU lockup (detection shares fate with the fault).
15. **Untested degraded modes** that were never exercised and fail when first used.
16. **Treating cloud or fleet heartbeats as safety mechanisms** despite unbounded network latency.
17. **Silent fault handling:** masking a fault via redundancy without reporting it, so the system runs with reduced margin unnoticed.

---

### Testing and Validation

| Activity | Purpose | Technique |
| --- | --- | --- |
| Fault injection | Verify detection and reaction | Kill processes, freeze tasks, corrupt or delay messages, stuck-at sensor values, brown-outs |
| Watchdog trip tests | Confirm timing and reaction | Stall the main loop and measure time from stall to safe output |
| Failover tests | Verify takeover time and absence of split-brain | Kill primary during load; check actuator gate rejects stale commands |
| Voter tests | Validate voting logic and tolerances | Inject single and double channel faults, drift, noise |
| Restart-budget tests | Confirm escalation | Force repeated failures; verify transition to degraded or safe state |
| Common-cause analysis | Reveal shared dependencies | FMEA, FTA, dependent failure analysis, beta-factor estimation |
| Latent fault checks | Confirm standbys are healthy | Scheduled switchovers, proof tests |
| Timing measurement | Bound $T_{detect} + T_{react} + T_{stop}$ | Hardware timestamps, logic analyzer, tracing |
| Mode transition coverage | Exercise every state and transition | State-machine model-based tests |
| Long-duration soak | Detect drift, rare trips, memory leaks | Multi-day runs with logging |
| Hardware-in-the-loop | End-to-end validation with real controllers | Simulated plant, injected hardware faults |
| Reset procedure tests | Confirm latching and authorization | Attempt unauthorized and premature resets |

Record **all** trips, restarts, and disagreements in persistent logs with timestamps and context; trends in near-miss events often reveal degrading components before failure.

---

### Conclusion

Redundancy, Watchdog, and Supervisor patterns together form the backbone of fault-tolerant and fail-safe robotic system design. Redundancy supplies the capacity to survive faults, through replicated hardware, diverse software, information codes, time repetition, and analytical cross-checks. Watchdogs supply detection, ranging from simple timeouts to windowed, flow-aware, and distributed heartbeat monitors, with detection time bounded by design. Supervisors supply decision and coordination, through lifecycle management, escalation ladders, restart budgets, and mode management that lead either to graceful degradation or to a latched safe state. The patterns are effective only when combined with discipline: independent monitors, protection against common-cause failures, fencing to avoid split-brain, detection of latent faults, black-channel treatment of communication, and layered architectures in which safety-critical protection never depends on higher-level software. Because these mechanisms add complexity and can introduce their own failure modes, they must be verified through systematic fault injection and timing measurement on target hardware, with the certification evidence structured according to the applicable functional safety standard.

**Related Topics**

- Functional Safety Standards (IEC 61508, ISO 13849, ISO 10218, ISO 26262)
- Safety PLCs and Safety-Rated Fieldbuses (Black Channel, PROFIsafe, FSoE)
- Fault Tree Analysis, FMEA, and Common-Cause Failure Analysis
- Consensus and Leader Election (Raft, Paxos) and Fencing Tokens
- Erlang/OTP Supervision Trees and the "Let It Crash" Philosophy
- ROS 2 Lifecycle Nodes and Launch-Based Supervision
- Mixed-Criticality Systems and Partitioning (ARINC 653, Hypervisors)
- Parallel Redundancy Protocol (PRP) and High-availability Seamless Redundancy (HSR)
- Model-Based Fault Detection and Isolation (Residual Generation)
- Graceful Degradation and Minimal Risk Maneuvers
- N-Version Programming and Recovery Blocks
- Prognostics and Health Management for Robot Fleets