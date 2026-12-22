## Time Triggered versus Event Triggered Architecture


### Overview

**Time-Triggered Architecture (TTA)** and **Event-Triggered Architecture (ETA)** are two fundamental paradigms for deciding *when* a computation or communication action occurs in a real-time system.

- **Time-triggered:** actions are initiated at predetermined instants of a (globally or locally) synchronized time base. The schedule is defined offline; the system consults the clock, not the environment, to decide what to do next.
- **Event-triggered:** actions are initiated in response to the occurrence of an event, such as an interrupt, a message arrival, a sensor threshold crossing, or a state change. The schedule emerges at run time from the arrival pattern of events and the scheduler's priority rules.

Kopetz's distinction is the classic framing: a **trigger** is an event that causes the start of an action; in TTA the only triggers are the progression of time, whereas in ETA triggers may be any significant state change. In Robotics & Automation the choice affects control loops (fixed-period PID and servo cycles), fieldbuses (EtherCAT, TTEthernet, FlexRay, CAN, PROFINET IRT), PLC scan cycles, robotic middleware (ROS 2 timers versus subscription callbacks), safety controllers, and automotive and aerospace integration (AUTOSAR, ARINC 653, TTEthernet).

**Key Points**

- TTA optimizes for **determinism, predictability, composability, and easy verification**; ETA optimizes for **responsiveness to sporadic events, resource efficiency, and flexibility**.
- TTA pays with **rigidity and idle capacity** (slots reserved whether or not used); ETA pays with **harder worst-case analysis and potential overload** during event bursts.
- Real systems are almost always **hybrid**: time-triggered backbones for control and safety-critical traffic, event-triggered channels for alarms, diagnostics, and aperiodic requests.
- The distinction applies at multiple levels: **task activation**, **message transmission**, **network access**, and **system-level state updates** (state versus event information).

---

### Foundational Concepts

#### Terminology

| Term | Definition | Robotics Example |
| --- | --- | --- |
| Trigger | Condition that initiates an action | Timer tick, interrupt, message arrival |
| Time trigger | Trigger derived from the global or local clock | Start joint controller every 1 ms |
| Event trigger | Trigger derived from a state change or occurrence | Limit switch closes, obstacle detected |
| Event | Instant at which a significant state change occurs | `EStopPressed` |
| State | Value of a variable over an interval | Current joint angle |
| Sparse time base | Time lattice where events are permitted only at discrete instants | Slotted communication cycle |
| Dispatch table | Offline-computed schedule of activations | Cyclic executive frame table |
| Major / minor cycle | Full schedule period / basic scheduling slot | 10 ms hyperperiod / 1 ms tick |
| Hyperperiod | Least common multiple of task periods | For periods 2, 5, 10 ms: 10 ms |
| Jitter | Variation in activation or completion time | Control output timing variance |
| Latency | Delay from trigger to result | Sensor sample to actuator command |
| Sporadic task | Event-driven task with minimum inter-arrival time | Emergency stop handler |
| Aperiodic task | Event-driven task with no arrival bound | Operator command |
| Clock synchronization | Agreement of clocks across nodes to bounded precision | PTP, TT-Ethernet sync, EtherCAT distributed clocks |
| Composability | Property that verified subsystem behavior is preserved on integration | Independently developed nodes sharing a TT bus |

#### State Information versus Event Information

| Aspect | State Information | Event Information |
| --- | --- | --- |
| Semantics | Current value, valid over an interval | Occurrence of a change at an instant |
| Delivery | Periodic sampling; older values overwritten | Exactly-once, ordered delivery needed |
| Loss tolerance | Loss of one sample is tolerable (next arrives soon) | Loss corrupts receiver's state estimate |
| Buffering | Update-in-place, latest value | Queue |
| Natural fit | Time-triggered | Event-triggered |
| Example | Wheel speed every 2 ms | "Gripper closed" |

Time-triggered systems typically convey events by converting them to state (a flag sampled each cycle), which requires the sampling period to be shorter than the minimum event separation.

---

### Architectural Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="820" height="440" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Time-Triggered versus Event-Triggered Execution (svg_diagram)</title>
<text x="410" y="22" text-anchor="middle" font-size="15" font-weight="bold">Time-Triggered versus Event-Triggered Execution (svg_diagram)</text>
<text x="30" y="60" font-weight="bold">Time-triggered (static schedule, period 10 ms)</text>
<line x1="30" y1="150" x2="790" y2="150" stroke="#333" stroke-width="2" />
<rect x="30" y="90" width="120" height="50" fill="#dbeafe" stroke="#1e40af" />
<text x="90" y="120" text-anchor="middle">Read sensors</text>
<rect x="150" y="90" width="150" height="50" fill="#dcfce7" stroke="#166534" />
<text x="225" y="120" text-anchor="middle">Control law</text>
<rect x="300" y="90" width="120" height="50" fill="#fef9c3" stroke="#854d0e" />
<text x="360" y="120" text-anchor="middle">Write actuators</text>
<rect x="420" y="90" width="110" height="50" fill="#f3f4f6" stroke="#6b7280" />
<text x="475" y="120" text-anchor="middle">Slack / idle</text>
<rect x="530" y="90" width="120" height="50" fill="#dbeafe" stroke="#1e40af" />
<text x="590" y="120" text-anchor="middle">Read sensors</text>
<rect x="650" y="90" width="140" height="50" fill="#dcfce7" stroke="#166534" />
<text x="720" y="120" text-anchor="middle">Control law</text>
<text x="30" y="170" font-size="11">Activations occur at fixed instants regardless of environment events.</text>
<text x="30" y="230" font-weight="bold">Event-triggered (activation on arrival, priority-based)</text>
<line x1="30" y1="330" x2="790" y2="330" stroke="#333" stroke-width="2" />
<line x1="120" y1="270" x2="120" y2="330" stroke="#991b1b" stroke-width="2" />
<text x="120" y="262" text-anchor="middle" font-size="11">event A</text>
<rect x="120" y="290" width="90" height="40" fill="#dcfce7" stroke="#166534" />
<text x="165" y="315" text-anchor="middle">handle A</text>
<line x1="400" y1="270" x2="400" y2="330" stroke="#991b1b" stroke-width="2" />
<text x="400" y="262" text-anchor="middle" font-size="11">event B</text>
<line x1="430" y1="270" x2="430" y2="330" stroke="#991b1b" stroke-width="2" />
<text x="440" y="262" text-anchor="middle" font-size="11">event C</text>
<rect x="400" y="290" width="80" height="40" fill="#dcfce7" stroke="#166534" />
<text x="440" y="315" text-anchor="middle">handle B</text>
<rect x="480" y="290" width="80" height="40" fill="#fef9c3" stroke="#854d0e" />
<text x="520" y="315" text-anchor="middle">handle C</text>
<text x="30" y="350" font-size="11">Execution follows arrival times; simultaneous events queue and delay later handlers.</text>
<text x="410" y="420" text-anchor="middle" font-size="11">Top: predictable, sometimes idle. Bottom: responsive, timing depends on event pattern.</text>
</svg>

#### Comparison of Control Flow

```mermaid
flowchart LR
    subgraph TT [Time-Triggered]
        C1[Global clock] --> S1[Dispatch table]
        S1 --> T1[Task activation at instant t_k]
        T1 --> M1[Message in reserved slot]
    end
    subgraph ET [Event-Triggered]
        E1[Environment or software event] --> I1[Interrupt or message arrival]
        I1 --> SC[Priority scheduler]
        SC --> T2[Task activation on demand]
        T2 --> M2[Message arbitrates for bus]
    end
```

---

### Detailed Comparison

| Dimension | Time-Triggered | Event-Triggered |
| --- | --- | --- |
| Activation source | Clock progression | State changes, interrupts, message arrival |
| Schedule determination | Offline, static | Online, dynamic (priority-based) |
| Temporal behavior | Deterministic, low jitter | Depends on event arrival pattern |
| Response to sporadic events | Delayed up to one polling period | Immediate (subject to preemption and priority) |
| Resource utilization | Reserved capacity may idle; average utilization can be lower | Efficient for sparse events; peak load can exceed capacity |
| Worst-case analysis | Direct: read the schedule | Requires response-time or queueing analysis and arrival assumptions |
| Overload behavior | Cannot occur by construction if schedule validated (violations detected as timing faults) | Possible; needs admission control, shedding, or priority discipline |
| Composability | High: temporal interfaces fixed in advance | Lower: integration can shift timing of existing subsystems |
| Fault containment | Strong: babbling node cannot steal slots (with bus guardian) | Weaker: a faulty node can flood the bus or CPU |
| Flexibility to change | Low: schedule regeneration and re-verification | High: add handlers without global reschedule |
| Communication protocols | TTEthernet (TT class), TTP/C, FlexRay static segment, EtherCAT cyclic frames, PROFINET IRT, TSN scheduled traffic (IEEE 802.1Qbv) | CAN, Ethernet (best effort), MQTT, ROS 2 topics with callbacks, FlexRay dynamic segment |
| Clock requirement | Synchronized clocks (bounded precision) essential | Not required, though timestamps may need synchronization |
| Certification friendliness | High: predictability eases evidence | Achievable but requires rigorous analysis |
| Testing | Highly reproducible; fewer input-timing combinations | Large space of event interleavings |
| Energy | Polling wakes even with no work | Can sleep until event (interrupt-driven low power) |
| Typical domains | Flight control, drive-by-wire, servo loops, safety PLCs | HMI, alarms, diagnostics, discrete-event supervision, sporadic commands |

---

### Timing Analysis

#### Time-Triggered Schedulability

For a cyclic executive with tasks of period $T_i$ and worst-case execution time $C_i$, the hyperperiod is:

$$H = \operatorname{lcm}(T_1, \dots, T_n)$$

A necessary utilization condition on a single processor is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le 1$$

Feasibility additionally requires that a concrete placement of task instances into minor-cycle frames exists satisfying frame-size constraints. A common frame size $f$ satisfies:

$$f \ge \max_i C_i, \qquad f \mid H, \qquad 2f - \gcd(f, T_i) \le T_i \ \ \forall i$$

The last condition ensures at least one full frame lies between each release and deadline (per the standard cyclic-executive frame-size constraints).

#### Event-Triggered Schedulability (Fixed-Priority Preemptive)

For rate-monotonic priority assignment with independent periodic or sporadic tasks and deadlines equal to periods, the Liu and Layland sufficient bound is:

$$U \le n\left(2^{1/n} - 1\right)$$

which approaches $\ln 2 \approx 0.693$ as $n \to \infty$. It is sufficient but not necessary. Exact analysis uses **response-time analysis (RTA)**, iterating:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

where $B_i$ is blocking time due to lower-priority tasks holding shared resources, and $hp(i)$ is the set of higher-priority tasks. The task meets its deadline if the fixed point satisfies $R_i \le D_i$. For sporadic events, $T_j$ is the **minimum inter-arrival time**; the analysis is only as valid as this assumption.

#### Latency Comparison

| Path | Time-Triggered | Event-Triggered |
| --- | --- | --- |
| Sensing to action | Up to (sampling period + processing + actuation slot alignment) | Event detection latency + queueing + processing |
| Worst-case delay for a sporadic event | $\le T_{poll} + C_{handler}$ (plus slot wait if communicated) | Depends on preemption, blocking, and bus arbitration |
| Jitter source | Clock precision and slot alignment (small, bounded) | Interference from higher-priority activity, bus contention |

For a periodic sampling of an asynchronous event with polling period $T$, the detection delay is uniformly distributed on $[0, T]$ with worst case $T$ and mean $T/2$ (assuming events arrive uniformly with respect to the sampling phase). Reducing $T$ improves responsiveness at the cost of utilization.

Sampling must also satisfy the Nyquist condition for any signal being reconstructed: $f_s > 2 f_{max}$; control practice typically uses substantially higher rates (often 10 to 30 times the closed-loop bandwidth) [Inference: guidance varies by control design and plant dynamics].

---

### Practical Example: Cyclic Executive (Time-Triggered) in Python

A simple time-triggered executive that dispatches tasks from a static table using absolute deadlines to avoid drift.

```python
import time

# Static dispatch table: (offset_ms within major cycle, task name)
MINOR_MS = 5
MAJOR_MS = 20                       # hyperperiod
TABLE = [
    (0,  "read_sensors"),
    (0,  "control_law"),            # ordering within a slot is fixed
    (5,  "write_actuators"),
    (10, "read_sensors"),
    (10, "control_law"),
    (15, "write_actuators"),
    (15, "telemetry"),              # low-rate task placed in a spare slot
]

def read_sensors():   pass          # bounded-time bodies (WCET budgeted per slot)
def control_law():    pass
def write_actuators():pass
def telemetry():      pass
TASKS = {f.__name__: f for f in (read_sensors, control_law, write_actuators, telemetry)}

def run(cycles: int):
    period = MINOR_MS / 1000.0
    start = time.monotonic()
    tick = 0
    overruns = 0
    for _ in range(cycles * (MAJOR_MS // MINOR_MS)):
        slot_start = start + tick * period                     # absolute time, no cumulative drift
        offset = (tick * MINOR_MS) % MAJOR_MS
        for off, name in TABLE:
            if off == offset:
                TASKS[name]()
        slot_end = start + (tick + 1) * period
        remaining = slot_end - time.monotonic()
        if remaining < 0:
            overruns += 1                                       # timing fault: detect, do not hide
        else:
            time.sleep(remaining)
        tick += 1
    return overruns

print("overruns:", run(cycles=50))
```

**Output** (representative; on a general-purpose OS results vary)

```plaintext
overruns: 0
```

**Key Points**

- The schedule is data (`TABLE`), verified offline; run-time logic only reads the clock.
- Absolute-time sleeping (`slot_start = start + tick * period`) prevents cumulative drift that relative `sleep(period)` would produce.
- A slot overrun is **detected and counted** as a timing fault rather than silently absorbed.
- Python on a general-purpose OS provides no hard real-time guarantee; production time-triggered executives use an RTOS, PREEMPT_RT Linux with isolated cores, or bare-metal timers [Inference: achievable jitter depends on kernel configuration, hardware, and load].

---

### Practical Example: Event-Triggered Handler with Priority Queue (Python)

```python
import heapq
import itertools
import time

class EventDispatcher:
    """Event-triggered dispatch: work is created by arrivals, ordered by priority."""
    def __init__(self):
        self._q = []
        self._seq = itertools.count()          # FIFO tie-break within a priority
        self._handlers = {}

    def on(self, kind, handler, priority):
        self._handlers[kind] = (handler, priority)

    def post(self, kind, payload):
        handler, prio = self._handlers[kind]
        heapq.heappush(self._q, (prio, next(self._seq), time.monotonic(), kind, payload))

    def run_pending(self, max_events=100):
        n = 0
        while self._q and n < max_events:      # bound work per call: avoid starving the caller
            prio, _, t_post, kind, payload = heapq.heappop(self._q)
            latency = time.monotonic() - t_post
            handler, _ = self._handlers[kind]
            handler(payload, latency)
            n += 1
        return n

d = EventDispatcher()
d.on("estop",    lambda p, lat: print(f"E-STOP handled, waited {lat*1e3:.2f} ms"), priority=0)
d.on("telemetry",lambda p, lat: print(f"telemetry handled, waited {lat*1e3:.2f} ms"), priority=5)

d.post("telemetry", {"v": 1})
d.post("telemetry", {"v": 2})
d.post("estop", {})
d.run_pending()
```

**Output** (representative; latencies vary)

```plaintext
E-STOP handled, waited 0.02 ms
telemetry handled, waited 0.03 ms
telemetry handled, waited 0.03 ms
```

**Key Points**

- Priority ordering means the emergency event is served first despite arriving last.
- Latency of low-priority events is **unbounded under sustained high-priority load** unless arrival rates are constrained.
- The `max_events` bound demonstrates one overload-control tactic; full systems add rate limiting, queue capacity bounds, and shedding policies.

---

### Practical Example: Converting Between the Paradigms

#### Event to State (Time-Triggered Sampling of an Event)

```python
# Time-triggered periodic task reads a latched flag set by an ISR or callback
class LatchedFlag:
    def __init__(self): self._set = False
    def raise_(self):   self._set = True          # event-triggered producer (interrupt/callback)
    def sample_and_clear(self):                   # time-triggered consumer, once per cycle
        v, self._set = self._set, False
        return v
```

If two events occur within one period, a single boolean collapses them into one. Use a **counter** or sequence number when event multiplicity matters.

```python
class EventCounter:
    def __init__(self): self._n = 0
    def raise_(self): self._n += 1
    def sample(self): return self._n              # consumer computes delta against previous sample
```

#### State to Event (Event-Triggered Change Detection)

```python
class ChangeDetector:
    """Publish only when a sampled value changes beyond a deadband."""
    def __init__(self, deadband, publish):
        self.last, self.db, self.publish = None, deadband, publish
    def update(self, value):
        if self.last is None or abs(value - self.last) > self.db:
            self.last = value
            self.publish(value)                   # event emitted on significant change
```

Deadband and hysteresis reduce event rates but mean receivers do not see intermediate states; a **heartbeat** publication is commonly added so silent failure is distinguishable from "no change."

---

### Hybrid Architectures

| Pattern | Description | Robotics Use |
| --- | --- | --- |
| TT backbone with ET slots | Static schedule reserves some slots for event traffic | FlexRay static and dynamic segments; TSN scheduled plus best-effort classes |
| TT control, ET supervision | Fixed-period control loops; event-driven mode logic and alarms | Servo loop at fixed rate, state machine reacting to faults |
| ET with TT release control | Events admitted only at defined instants (sporadic server, polling server) | Bounding aperiodic load in a fixed-priority system |
| Rate-limited ET (traffic shaping) | Event streams constrained to minimum inter-arrival time | Token-bucket on CAN or Ethernet flows |
| Timer-driven pub/sub | Periodic publication of state on topics | ROS 2 timers publishing joint states |
| Time-aware event ordering | Events carry synchronized timestamps and are processed in time order | Distributed sensor fusion |
| Logical Execution Time (LET) | Inputs read and outputs written at fixed instants regardless of actual execution time | Multi-core automotive determinism |

```mermaid
flowchart TB
    subgraph TTdomain [Time-Triggered Domain]
        CL[Control loop 1 kHz] --> ACT[Actuator command slot]
        SEN[Sensor sampling slot] --> CL
    end
    subgraph ETdomain [Event-Triggered Domain]
        ALM[Alarm and fault events]
        CMD[Operator commands]
        DIAG[Diagnostics]
    end
    ALM -->|latched flag or counter sampled each cycle| CL
    CMD -->|admission control, minimum inter-arrival| CL
    CL -->|state broadcast, periodic| DIAG
    NETW[TSN switch: scheduled window + best-effort window] --- TTdomain
    NETW --- ETdomain
```

#### Polling Server / Sporadic Server

To serve aperiodic events within a time-triggered or fixed-priority framework, a **server task** with budget $C_s$ and period $T_s$ is scheduled like a periodic task and consumes aperiodic requests only within its budget. This bounds the interference to $C_s / T_s$ utilization, restoring analyzability for the periodic tasks. Aperiodic response time depends on the server's parameters.

#### Logical Execution Time (LET)

Under LET, a task's inputs are latched at its release and its outputs are published at its deadline (or end of logical period), independent of when the code actually runs within that window:

$$t_{out} = t_{release} + LET$$

This yields deterministic, composable data-flow timing even on multi-core hardware with variable execution times, at the price of added latency of up to one LET per stage in a chain.

---

### Communication Layer

| Technology | Trigger Model | Notes |
| --- | --- | --- |
| EtherCAT | Time-cyclic master-driven frames with distributed clocks | Deterministic cyclic process data; mailbox for acyclic |
| PROFINET IRT | Time-scheduled isochronous real-time channel plus RT and non-RT | Reserved bandwidth for cyclic exchange |
| TTEthernet (SAE AS6802) | TT, rate-constrained (RC), and best-effort traffic classes | Aerospace and automotive integration [Inference: adoption varies by industry] |
| TSN (IEEE 802.1Qbv, 802.1AS) | Time-aware shaper with gate control lists over synchronized time | Configuration complexity; schedule synthesis needed |
| FlexRay | Static (TDMA) segment plus dynamic (minislot) segment | Hybrid by design |
| CAN / CAN FD | Event-triggered, priority arbitration by identifier | Periodic sending is common; TT-CAN adds time triggers |
| Modbus RTU/TCP | Master polling (time-driven from master) | Simple cyclic polling |
| DDS / ROS 2 | Publication on event or timer; QoS deadline and liveliness policies | Not inherently time-triggered; deadlines are monitored, not enforced by schedule |
| MQTT | Event-driven publish and subscribe | Broker-mediated, best effort to reliable |
| OPC UA PubSub with TSN | Publishing intervals aligned to time-aware network schedule | Emerging convergence of IT and OT [Inference: maturity varies] |

#### Bus Utilization Considerations

For an event-triggered CAN bus with messages of period $T_i$, frame time $C_i$, and blocking $B$, worst-case response analysis uses the same fixed-priority RTA form shown earlier, with $B$ equal to the longest lower-priority frame (frames are non-preemptive). Time-triggered slots avoid this arbitration analysis but require a synchronized schedule across all nodes.

---

### Clock Synchronization

Time-triggered systems depend on a shared notion of time.

| Mechanism | Precision (order of magnitude, hardware dependent) | Notes |
| --- | --- | --- |
| NTP | milliseconds | Insufficient for tight control coordination |
| IEEE 1588 PTP | sub-microsecond with hardware timestamping | Common in industrial Ethernet |
| IEEE 802.1AS (gPTP) | Sub-microsecond typical | TSN profile of PTP |
| EtherCAT distributed clocks | Sub-microsecond typical | Slaves aligned to a reference clock |
| Bus-integrated sync (FlexRay, TTP) | Microsecond scale | Built into the protocol |

Precision $\Pi$ is the maximum offset between any two correct clocks. The **sparse time base** requires that the granule $g$ be larger than $\Pi$ (commonly $g > \Pi$ with margin) so that all nodes agree on the ordering of events assigned to distinct granules. Loss of synchronization is a fault class that a time-triggered design must detect (for example, by monitoring clock offset) and handle by degrading to a safe state.

---

### Fault Tolerance and Safety

| Aspect | Time-Triggered | Event-Triggered |
| --- | --- | --- |
| Error detection | Missing message in a known slot is an immediate, unambiguous fault indicator | Absence of an event is ambiguous (no event versus lost event); needs heartbeats |
| Babbling idiot | Bus guardian or gated switch blocks out-of-slot transmission | Needs rate policing or bandwidth limiting |
| Replica determinism | Easy: replicas execute the same schedule on the same inputs at the same instants | Harder: event ordering may differ between replicas |
| Redundancy management | Voting at fixed instants | Voting requires agreement on event ordering and timing |
| Membership service | Derived from slot occupancy | Requires explicit protocol |
| Graceful degradation | Predefined alternate schedules (mode changes) | Dynamic load shedding |
| Timing faults | Detected as slot violations | Detected as deadline misses via monitoring |

**Mode changes** in a time-triggered system are typically implemented by switching among pre-computed schedules at defined instants (the end of a major cycle), so the system never executes an unverified schedule.

**Watchdogs** apply to both styles: a supervisor expects a periodic heartbeat (a time-triggered concept even in event-driven systems) and forces a safe state on absence.

```python
import time

class DeadlineWatchdog:
    """Time-based supervision usable in both paradigms."""
    def __init__(self, timeout_s, on_violation):
        self.timeout_s, self.on_violation = timeout_s, on_violation
        self._last = time.monotonic()
        self._tripped = False
    def kick(self):
        self._last, self._tripped = time.monotonic(), False
    def poll(self):                                   # call from a periodic supervisor
        if not self._tripped and time.monotonic() - self._last > self.timeout_s:
            self._tripped = True
            self.on_violation()                       # e.g., command safe stop
```

Safety-relevant supervision and stop functions should be independent of the application's scheduling paradigm [Inference: exact requirements depend on the applicable functional safety standard, integrity level, and risk assessment].

---

### Robotics and Automation Mapping

| Layer or Function | Typical Paradigm | Rationale |
| --- | --- | --- |
| Motor current and torque loops | Time-triggered (hardware timer, tens of kHz) | Fixed sampling required for control stability |
| Joint position and velocity servo | Time-triggered (roughly 1 kHz range) | Deterministic cyclic exchange over EtherCAT or similar |
| Trajectory interpolation | Time-triggered | Setpoints at fixed cycle |
| PLC logic | Time-triggered scan cycle (read inputs, execute, write outputs) | Deterministic evaluation; event-like inputs sampled per scan |
| Safety monitoring (speed and separation, safe torque off) | Time-triggered supervision plus hardwired event paths | Predictable detection latency; independent channels |
| Sensor fusion and estimation | Hybrid: sensor arrivals trigger updates, timestamps order them | Asynchronous sensors, time-aligned processing |
| Perception | Event-triggered by frame arrival, with rate limits | Variable compute, best-effort latency |
| Mission and behavior logic | Event-triggered (state machines, behavior trees ticked periodically) | Reacts to discrete changes; behavior trees are usually ticked at a fixed rate |
| HMI, alarms, diagnostics | Event-triggered | Sporadic, aperiodic |
| Fleet coordination and cloud | Event-triggered messaging | Loose timing, network variability |
| Distributed multi-axis synchronization | Time-triggered with synchronized clocks | Coordinated motion needs common time |

#### ROS 2 Illustration

```python
import rclpy
from rclpy.node import Node
from sensor_msgs.msg import JointState
from std_msgs.msg import Bool

class Hybrid(Node):
    def __init__(self):
        super().__init__("hybrid")
        self._estop = False
        # Event-triggered: callback runs when a message arrives
        self.create_subscription(Bool, "estop", self._on_estop, 10)
        # Time-triggered: timer fires at a fixed period (wall/steady clock)
        self.create_timer(0.001, self._control_tick)          # nominal 1 kHz
        self._pub = self.create_publisher(JointState, "joint_cmd", 10)

    def _on_estop(self, msg: Bool):
        self._estop = msg.data                                 # convert event to state

    def _control_tick(self):
        if self._estop:
            return                                             # hold safe output
        # compute and publish command using latest state
```

ROS 2 timers are scheduled by an executor on a general-purpose OS; achieved period and jitter depend on executor type, callback groups, OS scheduling policy, CPU isolation, and load. Hard time-triggered guarantees generally require a real-time-configured system or a dedicated real-time controller beneath the ROS layer [Inference: behavior varies by distribution, configuration, and hardware].

---

### Design Guidelines

1. **Classify each function by its timing semantics first:** periodic state (favors time-triggered), sporadic event (favors event-triggered with bounded arrival), or safety supervision (favors time-triggered detection plus independent hardwired paths).
2. **Use time-triggered execution for closed-loop control** where sampling period and jitter are part of the control design.
3. **Bound event streams:** define minimum inter-arrival times and buffer sizes; enforce them by policing or shaping at the source or ingress.
4. **Convert events to state at time-triggered boundaries** using counters or sequence numbers when multiplicity or ordering matters.
5. **Timestamp at the source** (acquisition time, from a synchronized clock) and propagate timestamps, rather than relying on receive time.
6. **Budget worst-case execution time** per activation and monitor overruns as faults.
7. **Prefer absolute-time scheduling** to avoid drift; use monotonic clocks for timeouts and intervals.
8. **Reserve capacity for event traffic** in hybrid schedules and quantify the worst-case delay it experiences.
9. **Design mode changes** as switches between verified schedules at safe instants.
10. **Monitor synchronization health** (offset, drift, missed slots) and define degraded behavior on loss.
11. **Separate temporal domains** with clear interfaces; avoid letting event-triggered load interfere with time-triggered execution (partitioning, CPU isolation, bandwidth guarantees).
12. **Validate empirically:** measure latency distributions (including tails), not only averages, on the target hardware under load.

---

### Selection Guide

```mermaid
flowchart TD
    A[Function to schedule] --> B{Periodic with tight jitter and latency needs?}
    B -->|Yes| C[Time-Triggered]
    B -->|No| D{Sporadic with bounded arrival rate?}
    D -->|Yes| E{Fast response critical?}
    E -->|Yes| F[Event-Triggered with priority and policing]
    E -->|No| G[Polling or timer-driven sampling of state]
    D -->|No| H{Aperiodic and unbounded?}
    H -->|Yes| I[Event-Triggered with admission control and load shedding]
    C --> J{Safety-critical or replicated?}
    J -->|Yes| K[Static schedule, synchronized clocks, guardian, independent watchdog]
    J -->|No| L[Cyclic executive or periodic RTOS tasks]
```

| Situation | Recommended Emphasis |
| --- | --- |
| Hard real-time control, replicated safety channels | Time-triggered |
| Sparse, rare, urgent events (alarms, stops) | Event-triggered path, with independent hardwired and time-monitored backup |
| Mixed criticality integration on shared hardware or network | Time-triggered partitions for critical, event-triggered for non-critical |
| Rapidly evolving software with many dynamic interactions | Event-triggered with disciplined rate control |
| Energy-constrained battery devices | Event-triggered wake-up, with periodic sync only as required |
| Multi-vendor distributed motion control | Time-triggered fieldbus with distributed clocks |

---

### Quality Attributes

| Attribute | Time-Triggered | Event-Triggered |
| --- | --- | --- |
| Predictability | High | Moderate; depends on analysis and load assumptions |
| Determinism and replay | High | Lower (interleavings vary) |
| Responsiveness | Bounded by period | High for sporadic events |
| Resource efficiency | Lower for sparse activity | Higher for sparse activity |
| Flexibility and evolvability | Lower (reschedule and reverify) | Higher |
| Composability | High | Lower |
| Fault detection | Strong (temporal firewalls, slot monitoring) | Requires explicit heartbeats and deadlines |
| Analyzability | Direct inspection | Requires RTA or queueing models |
| Complexity of development | Schedule synthesis and clock sync | Concurrency, priority inversion, overload |
| Scalability | Constrained by global schedule | Scales with dynamic load, subject to contention |
| Certification effort | Lower for timing evidence | Higher for timing evidence |

---

### Common Pitfalls and Anti-Patterns

1. **Polling period longer than the event separation,** so events are lost (aliasing of events into state).
2. **Boolean flags for countable events,** collapsing multiple occurrences.
3. **Cumulative drift** from relative sleeps in timer loops.
4. **Unbounded event queues** that grow under bursts and add unbounded latency.
5. **Priority inversion** in event-triggered systems without protocols such as priority inheritance or ceiling.
6. **Assuming sporadic events obey their nominal minimum inter-arrival time** without enforcement.
7. **Interrupt storms** from noisy inputs lacking debounce or rate limiting.
8. **Schedule with no slack,** so a single WCET underestimate produces cascading overruns.
9. **Using wall-clock time (adjustable, can jump)** for timeouts and periods; use monotonic clocks.
10. **Ignoring clock synchronization faults** in a time-triggered network.
11. **Placing event-triggered load on the same core or bus as time-triggered control** without isolation.
12. **Receive-time timestamps** used for fusion, embedding network delay and jitter into estimates.
13. **Believing a timer callback guarantees periodic execution on a general-purpose OS.**
14. **Rewriting the entire schedule for small changes** because no spare slots or modular schedule structure were planned.
15. **Treating "event-triggered" as inherently unsafe or "time-triggered" as inherently safe:** each is safe only with appropriate analysis, monitoring, and independent protection layers.
16. **Silent overrun handling,** hiding timing faults instead of detecting and reacting to them.

---

### Testing and Validation

| Activity | Purpose | Technique |
| --- | --- | --- |
| WCET analysis and measurement | Bound execution time per task | Static analysis tools, measurement-based timing with margins |
| Schedulability analysis | Confirm deadlines are met | Cyclic-executive construction, RTA, utilization tests |
| Schedule verification | Validate TT schedule constraints | Automated checkers for slot overlap, frame-size constraints |
| Jitter and latency profiling | Characterize real behavior | Hardware timestamps, GPIO toggling with logic analyzer, tracing (for example, ftrace, LTTng) |
| Stress and burst testing | Reveal event-triggered overload | Inject worst-case event bursts and observe queue depth and latency tails |
| Clock fault injection | Test TT resilience | Offset, drift, and loss of sync scenarios |
| Fault injection | Verify detection and safe reaction | Drop, delay, and duplicate messages; babbling-node simulation |
| Mode-change tests | Verify safe schedule switching | Trigger transitions under load |
| Record and replay | Reproduce field timing issues | Timestamped logs with deterministic replay |
| Hardware-in-the-loop | End-to-end timing on target | Real controller with simulated plant |
| Long-duration soak | Detect drift and rare overruns | Multi-day runs with percentile monitoring |

Report **percentiles and maxima** (for example, p99, p99.9, and observed worst case) rather than means, since real-time correctness depends on tails. An observed maximum is not a proven bound [Inference: measurement-based worst cases are lower bounds on true worst-case behavior].

---

### Conclusion

Time-Triggered and Event-Triggered architectures answer the same question, *what causes an action to start*, with opposite philosophies. Time-triggered designs derive all activations from a synchronized clock and an offline schedule, delivering determinism, composability, strong fault detection, and straightforward timing evidence at the cost of rigidity and reserved idle capacity. Event-triggered designs react to occurrences as they happen, delivering responsiveness, flexibility, and efficiency for sparse activity at the cost of harder worst-case analysis and vulnerability to overload and interference. Robotics and automation systems rarely choose exclusively: fixed-period servo loops, PLC scan cycles, and scheduled fieldbus traffic form a time-triggered backbone, while alarms, operator commands, perception frames, and cloud interactions arrive as events that are bounded, prioritized, and converted to state at well-defined boundaries. Sound designs classify functions by their timing semantics, bound and police event streams, timestamp at the source, isolate temporal domains, monitor synchronization and deadlines, validate on target hardware with tail-latency measurements, and keep safety-critical protection independent of the scheduling paradigm.

**Related Topics**

- Real-Time Scheduling (Rate-Monotonic, Earliest-Deadline-First, Response-Time Analysis)
- Cyclic Executives and Frame-Based Scheduling
- Time-Sensitive Networking (IEEE 802.1Qbv, 802.1AS)
- EtherCAT, PROFINET IRT, and Deterministic Fieldbuses
- Clock Synchronization (PTP, gPTP, Distributed Clocks)
- Logical Execution Time and Multi-Core Determinism
- Mixed-Criticality Systems and Partitioning (ARINC 653, Hypervisors)
- Sporadic and Polling Servers for Aperiodic Tasks
- Priority Inversion Protocols (Priority Inheritance and Ceiling)
- PLC Scan Cycle and IEC 61131-3 Execution Model
- Watchdogs and Safety Supervision Architectures
- Event-Driven and Publish/Subscribe Architectures