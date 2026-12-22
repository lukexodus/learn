## Time-Triggered and Event-Triggered Architectures


### Overview

Cyber-Physical Systems (CPS) must decide *when* computation, communication, and actuation occur. Two fundamental paradigms answer this question:

- **Time-Triggered (TT) architecture**: All system activities (task activations, message transmissions, sampling) are initiated by the progression of a globally agreed time base, according to a statically defined schedule.
- **Event-Triggered (ET) architecture**: Activities are initiated by the occurrence of significant events, such as an interrupt, a sensor threshold crossing, or the arrival of a message.

The distinction, formalized in the work of Hermann Kopetz, is about the *control signal* that starts an action: the progression of time (TT) versus a state change or occurrence (ET).

**Key Points**

- TT prioritizes **determinism, predictability, and composability**.
- ET prioritizes **responsiveness, flexibility, and resource efficiency under sporadic load**.
- Most real Industry 4.0 systems are **hybrid**: TT for the safety-critical control loop, ET for diagnostics, alarms, and configuration.

---

### Core Concepts

#### Trigger

A **trigger** is a control signal that initiates an action (task execution, message send, state transition).

| Trigger Type | Source | Example |
| --- | --- | --- |
| Time trigger | Global/local clock reaching a predefined instant | Start control task at $t = 10\,\text{ms}$ within a 10 ms cycle |
| Event trigger | Change of state in the environment or system | Interrupt from an emergency-stop button |

#### Event vs. State Information

- **Event information**: A *change* in state, conveyed once (e.g., "valve opened"). Loss of an event message corrupts the receiver's view of the state.
- **State information**: The *current value* of a variable at an observation instant (e.g., "valve position = 80%"). Periodic state messages are naturally idempotent: a lost message is superseded by the next.

TT systems typically exchange **state messages** at known instants; ET systems typically exchange **event messages** when something changes.

#### Global Time and Clock Synchronization

TT depends on a **sparse time base**, a global notion of time with bounded precision $\Pi$ across nodes. If the local clocks of any two nodes differ by at most $\Pi$, then events can be reliably ordered when separated by more than $2g$, where $g$ is the granularity of the global time base and $g > \Pi$.

$$|C_i(t) - C_j(t)| \le \Pi \quad \forall\, i,j$$

Clock drift is bounded by a drift rate $\rho$; resynchronization interval $R_{int}$ must satisfy:

$$\Pi \ge 2\rho R_{int} + \epsilon$$

where $\epsilon$ is the synchronization-algorithm-dependent reading error. (This is a simplified model; exact bounds depend on the synchronization algorithm.)

---

### Time-Triggered Architecture

#### Principles

1. **Static schedule**: The temporal behavior of all tasks and messages is defined offline and stored (for example, in a schedule table or message descriptor list, MEDL).
2. **A priori known communication instants**: Each node knows when it may send and when to expect messages.
3. **Fault containment through temporal partitioning**: A misbehaving node cannot transmit outside its slot (enforced by a bus guardian).
4. **Composability**: Subsystems validated in isolation retain their temporal properties upon integration.

#### Time-Triggered Execution Model

A cyclic executive repeats a schedule of length $T_{cycle}$ (the hyperperiod):

$$T_{cycle} = \operatorname{lcm}(T_1, T_2, \dots, T_n)$$

Schedulability under a non-preemptive static table requires that the sum of task execution times fit within each frame, and utilization satisfy:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le 1$$

#### Example: Cyclic Executive Skeleton (C)

```c
#include <stdint.h>

#define FRAME_MS 10          /* minor cycle */
#define FRAMES_PER_MAJOR 4   /* major cycle = 40 ms */

extern volatile uint32_t tick_ms;      /* incremented by hardware timer ISR */
extern void read_sensors(void);        /* 10 ms period */
extern void control_law(void);         /* 10 ms period */
extern void write_actuators(void);     /* 10 ms period */
extern void log_diagnostics(void);     /* 40 ms period */

typedef void (*task_fn)(void);

static const task_fn schedule[FRAMES_PER_MAJOR][4] = {
    { read_sensors, control_law, write_actuators, log_diagnostics },
    { read_sensors, control_law, write_actuators, 0 },
    { read_sensors, control_law, write_actuators, 0 },
    { read_sensors, control_law, write_actuators, 0 },
};

void cyclic_executive(void)
{
    uint32_t next_release = tick_ms;
    uint8_t  frame = 0;

    for (;;) {
        next_release += FRAME_MS;

        for (uint8_t i = 0; i < 4; i++) {
            if (schedule[frame][i]) {
                schedule[frame][i]();
            }
        }

        /* Frame overrun detection */
        if ((int32_t)(tick_ms - next_release) > 0) {
            /* Deadline miss: enter fault handler */
        }

        while ((int32_t)(tick_ms - next_release) < 0) { /* idle until next frame */ }

        frame = (frame + 1) % FRAMES_PER_MAJOR;
    }
}
```

**Output**

With a 10 ms frame, sensors are read and actuators written at fixed 10 ms instants. Jitter is bounded by timer-ISR latency and clock accuracy (hardware-dependent).

#### Time-Triggered Communication Protocols

| Protocol | Domain | Key Characteristics |
| --- | --- | --- |
| **TTP/C** (Time-Triggered Protocol) | Aerospace, safety-critical | TDMA, membership service, bus guardian, fault tolerance |
| **FlexRay** | Automotive | Static (TT) + dynamic (ET) segments per cycle, up to 10 Mbit/s per channel |
| **TTEthernet (SAE AS6802)** | Avionics, space | Coexistence of TT, rate-constrained (RC), and best-effort (BE) traffic on Ethernet |
| **IEEE 802.1Qbv (TSN Time-Aware Shaper)** | Industrial automation | Gate control lists open/close queue gates at scheduled times |
| **PROFINET IRT** | Factory automation | Isochronous real-time with reserved time slots |
| **EtherCAT** | Motion control | Distributed clocks, on-the-fly frame processing |
| **TT-CAN (ISO 11898-4)** | Automotive | Time-triggered layer on top of CAN |

#### Advantages

- **Deterministic latency and low jitter**
- **Easy fault detection**: An absent message at an expected instant is itself an error indication (omission detection)
- **Temporal composability** and simplified certification (relevant to DO-178C, ISO 26262, IEC 61508)
- **Replica determinism** for fault-tolerant redundancy (e.g., triple modular redundancy)

#### Disadvantages

- **Inflexibility**: Schedule changes typically require offline re-computation and redeployment
- **Resource inefficiency for sporadic events**: Slots reserved for worst-case may go unused
- **Latency for asynchronous events**: An event occurring just after a slot may wait up to one full period
- **Requires clock synchronization infrastructure**

---

### Event-Triggered Architecture

#### Principles

1. **Reactive behavior**: Computation is initiated by interrupts or message arrivals.
2. **Dynamic scheduling**: Priorities and run-time arbitration determine execution order.
3. **Resource sharing on demand**: Bandwidth and CPU are consumed only when events occur.

#### Event-Triggered Scheduling Analysis

For fixed-priority preemptive scheduling, the worst-case response time of task $i$ is found by iterating:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

where $hp(i)$ is the set of higher-priority tasks, $B_i$ is blocking time, and $T_j$ is the minimum inter-arrival time of sporadic task $j$. Iteration starts at $R_i^{(0)} = C_i$ and terminates when $R_i^{(k+1)} = R_i^{(k)}$ (schedulable if $R_i \le D_i$).

For Rate Monotonic scheduling, the Liu–Layland sufficient utilization bound is:

$$U \le n\left(2^{1/n} - 1\right)$$

which approaches $\ln 2 \approx 0.693$ as $n \to \infty$.

#### Example: Event-Driven Handler with Priority Queue (Python)

```python
import heapq
import time
from dataclasses import dataclass, field
from typing import Callable

@dataclass(order=True)
class Event:
    priority: int                      # lower number = higher priority
    timestamp: float = field(compare=False)
    name: str = field(compare=False)
    handler: Callable = field(compare=False)

class EventDispatcher:
    def __init__(self):
        self._queue: list[Event] = []

    def post(self, priority, name, handler):
        heapq.heappush(self._queue, Event(priority, time.monotonic(), name, handler))

    def run_once(self):
        if self._queue:
            evt = heapq.heappop(self._queue)
            latency_ms = (time.monotonic() - evt.timestamp) * 1000
            print(f"[{evt.name}] dispatched, queue latency = {latency_ms:.3f} ms")
            evt.handler()

def emergency_stop():  print("  -> Emergency stop: actuators disabled")
def temp_alarm():      print("  -> Over-temperature alarm raised")
def log_telemetry():   print("  -> Telemetry logged")

d = EventDispatcher()
d.post(3, "telemetry", log_telemetry)
d.post(1, "e-stop", emergency_stop)
d.post(2, "temp_alarm", temp_alarm)

while d._queue:
    d.run_once()
```

**Output**

```text
[e-stop] dispatched, queue latency = 0.0xx ms
  -> Emergency stop: actuators disabled
[temp_alarm] dispatched, queue latency = 0.0xx ms
  -> Over-temperature alarm raised
[telemetry] dispatched, queue latency = 0.0xx ms
  -> Telemetry logged
```

(Latency values are illustrative and depend on the host system.)

#### Event-Triggered Communication Protocols

| Protocol | Arbitration / Mechanism | Notes |
| --- | --- | --- |
| **CAN (ISO 11898)** | Priority-based bitwise arbitration (CSMA/CR) | Lower identifier wins; worst-case response time analyzable |
| **MQTT** | Publish/subscribe broker | Event notification for IIoT; QoS levels 0/1/2 |
| **OPC UA Pub/Sub, subscriptions** | Data-change and event notifications | Can also be combined with TSN for TT transport |
| **AMQP / DDS** | Publish/subscribe with QoS policies | DDS offers deadline, latency-budget, and reliability QoS |
| **Standard Ethernet + IP** | Best-effort | No inherent timing guarantee |
| **Modbus TCP** | Request/response | Polled, client-initiated |

#### Advantages

- **Efficient resource use** under sporadic or bursty loads
- **Low latency for rare events** (immediate reaction)
- **Flexibility and extensibility**: Adding nodes/messages does not require a global schedule rebuild
- **Natural fit for IoT/cloud integration**

#### Disadvantages

- **Non-deterministic behavior under overload**: Event bursts may cause queue overflow or deadline misses
- **Difficult worst-case analysis**: Requires assumptions on maximum event rates (minimum inter-arrival times)
- **Event showers** (cascading alarms) can saturate the system
- **Weaker composability**: Integrating subsystems may change timing of existing ones
- **Loss of events** corrupts state reconstruction at the receiver

---

### Comparison

| Criterion | Time-Triggered | Event-Triggered |
| --- | --- | --- |
| Activation source | Clock / schedule | Interrupt / message / state change |
| Temporal behavior | Deterministic, low jitter | Variable, load-dependent |
| Latency to sporadic event | Up to one period | Near-immediate |
| Bandwidth use | Fixed, reserved (may be wasted) | Demand-driven |
| Fault detection | Omission detectable via absent slot | Requires timeouts/heartbeats |
| Composability | High | Low to moderate |
| Flexibility | Low (offline reconfiguration) | High |
| Overload behavior | Predictable (load is fixed) | Risk of overload/event showers |
| Certification effort | Lower for temporal aspects | Higher (worst-case load analysis) |
| Typical use | Control loops, x-by-wire, flight control | Alarms, HMI, diagnostics, IoT telemetry |

---

### Architecture Diagrams

#### Time-Triggered Slot Schedule

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" font-family="Arial, sans-serif" font-size="12">
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold">TDMA Time-Triggered Round (svg_diagram)</text>
<line x1="40" y1="200" x2="690" y2="200" stroke="#333" stroke-width="2" />
<text x="690" y="218" text-anchor="end">time</text>
<rect x="40" y="60" width="130" height="50" fill="#cfe8ff" stroke="#1b5e9e" />
<text x="105" y="90" text-anchor="middle">Node A slot</text>
<rect x="170" y="60" width="130" height="50" fill="#d6f5d6" stroke="#2e7d32" />
<text x="235" y="90" text-anchor="middle">Node B slot</text>
<rect x="300" y="60" width="130" height="50" fill="#ffe7b3" stroke="#b26a00" />
<text x="365" y="90" text-anchor="middle">Node C slot</text>
<rect x="430" y="60" width="130" height="50" fill="#f7d1d1" stroke="#b71c1c" />
<text x="495" y="90" text-anchor="middle">Node D slot</text>
<rect x="560" y="60" width="130" height="50" fill="#cfe8ff" stroke="#1b5e9e" />
<text x="625" y="90" text-anchor="middle">Node A (next round)</text>
<line x1="40" y1="200" x2="40" y2="190" stroke="#333" />
<line x1="170" y1="200" x2="170" y2="190" stroke="#333" />
<line x1="300" y1="200" x2="300" y2="190" stroke="#333" />
<line x1="430" y1="200" x2="430" y2="190" stroke="#333" />
<line x1="560" y1="200" x2="560" y2="190" stroke="#333" />
<text x="40" y="180" text-anchor="middle">t0</text>
<text x="170" y="180" text-anchor="middle">t1</text>
<text x="300" y="180" text-anchor="middle">t2</text>
<text x="430" y="180" text-anchor="middle">t3</text>
<text x="560" y="180" text-anchor="middle">t0 + T</text>
<text x="360" y="140" text-anchor="middle" fill="#555">Slots fixed offline; unused slots remain reserved</text>
</svg>

#### Event-Triggered vs. Time-Triggered Flow

```mermaid
flowchart LR
    subgraph TT[Time-Triggered]
        C1[Global Clock] --> S1[Schedule Table]
        S1 --> T1[Sample Sensor]
        T1 --> T2[Compute Control]
        T2 --> T3[Actuate]
    end
    subgraph ET[Event-Triggered]
        E1[Sensor Threshold / Interrupt] --> Q1[Priority Queue]
        Q1 --> H1[Event Handler]
        H1 --> A1[Actuate / Notify]
    end
```

---

### Design Considerations

#### Sampling and Control Performance

In a TT control loop with period $h$, the discrete-time plant model is:

$$x_{k+1} = A_d x_k + B_d u_k, \qquad A_d = e^{Ah}, \quad B_d = \int_0^h e^{As}B\,ds$$

Constant, known $h$ (and negligible jitter) allows straightforward controller design. In ET control (event-triggered or self-triggered control), samples are taken only when a triggering condition is violated, for example:

$$\lVert x(t) - x(t_k) \rVert > \sigma \lVert x(t) \rVert$$

with $0 < \sigma < 1$. This can substantially reduce communication and computation while preserving stability under suitable conditions (design-dependent; requires Lyapunov-based analysis).

#### Latency Bound Comparison

- **TT worst-case event latency**: $L_{TT} \le T_{poll} + C$ (waits for next slot plus processing)
- **ET worst-case event latency**: $L_{ET} \le R_i$ (response time from the analysis above), valid only if the assumed maximum event rate is respected

#### Handling Sporadic Events in TT Systems

- **Polling servers / periodic servers**: Reserve a periodic slot to check for pending events
- **Reserved dynamic segments** (e.g., FlexRay dynamic segment, TTEthernet RC/BE classes)
- **Shorter polling periods** at the cost of bandwidth

#### Protecting ET Systems

- **Rate limiting / traffic shaping** (e.g., token bucket, minimum inter-arrival enforcement)
- **Sporadic servers and deferrable servers** to bound interference
- **Bounded queues with overflow policies** (drop-oldest, drop-newest, coalescing)
- **Event debouncing and filtering** at the source

---

### Hybrid Architectures

Most Industry 4.0 deployments combine both paradigms.

```mermaid
flowchart TB
    subgraph L1[Field Level - Time-Triggered]
        SNS[Sensors] --> PLC[PLC / Motion Controller]
        PLC --> ACT[Actuators / Drives]
    end
    subgraph L2[Network - TSN]
        TAS[802.1Qbv Scheduled Traffic]
        BE[Best-Effort Traffic]
    end
    subgraph L3[Supervisory - Event-Triggered]
        SCADA[SCADA / HMI Alarms]
        EDGE[Edge Gateway MQTT / OPC UA]
    end
    subgraph L4[Enterprise / Cloud]
        MES[MES / Analytics]
    end
    PLC --> TAS
    TAS --> ACT
    PLC --> BE
    BE --> EDGE
    EDGE --> SCADA
    EDGE --> MES
```

**Common hybrid patterns**

1. **Time-triggered core, event-triggered periphery**: Safety-critical closed loops run on a static schedule; alarms and configuration use ET channels.
2. **Mixed-criticality on TSN**: Scheduled traffic (gate-controlled) coexists with credit-based shaper or best-effort traffic on the same Ethernet link.
3. **Event-triggered inputs, time-triggered outputs**: Events are latched into state variables and consumed by TT tasks at fixed instants, giving deterministic downstream behavior (often called *sampled event handling*).
4. **Time-triggered communication with event-driven application semantics** (e.g., OPC UA over TSN).

#### Example: TSN Gate Control List (Conceptual)

```text
Cycle time: 1 ms
Entry  Duration   Open gates (traffic classes)
 0     200 us     TC7            (scheduled control traffic)
 1     100 us     TC6            (alarms, high-priority ET)
 2     700 us     TC0-TC5        (best effort / streams)
```

The Time-Aware Shaper opens queues per entry in a repeating cycle synchronized via IEEE 802.1AS (gPTP). Guard bands protect scheduled windows from frames still in transmission.

---

### Industry 4.0 Application Examples

| Application | Preferred Paradigm | Rationale |
| --- | --- | --- |
| Servo drive synchronization in packaging machines | TT (EtherCAT, PROFINET IRT, TSN) | Sub-millisecond jitter needed |
| Automotive brake-by-wire / steer-by-wire | TT (FlexRay static segment, TTP) | Determinism, fault tolerance |
| Avionics flight control | TT (AFDX-like/TTEthernet, ARINC 653 partitions) | Certification and composability |
| Machine health alarms | ET | Rare, urgent events |
| Predictive maintenance telemetry to cloud | ET (MQTT, OPC UA Pub/Sub) | Sporadic, bandwidth-efficient |
| Robotic cell with safety stop | Hybrid | TT motion control; ET safety interrupt (safety functions often hardwired or via safety protocol such as PROFIsafe/CIP Safety) |

---

### Design Trade-Off Guidelines

1. **Classify each function by criticality and timing requirement** (hard, firm, soft real-time).
2. **Assign hard real-time, periodic control to TT** where determinism is mandatory.
3. **Assign sporadic, asynchronous, or best-effort functions to ET**, with rate limiting.
4. **Define temporal firewalls** (interfaces where state data is exchanged without control-flow coupling) between subsystems.
5. **Budget the clock synchronization** (precision $\Pi$) and ensure schedule slots include guard times $\ge \Pi$.
6. **Validate with measurement**: Timing behavior on real hardware may vary from analysis due to caches, interrupts, and network effects.

**Temporal firewall concept**: A data interface where the producer writes state data with a validity time-stamp, and the consumer reads it at its own scheduled instants, so timing faults do not propagate via control flow.

---

### Common Pitfalls

- Choosing slot lengths based on average rather than worst-case execution time
- Ignoring clock drift and synchronization loss (degrades TT to unpredictable behavior)
- Unbounded event rates in ET designs (no minimum inter-arrival assumption)
- Priority inversion in ET systems (mitigate using priority inheritance or priority ceiling protocols)
- Mixing TT and ET traffic without guard bands or shaping, causing interference on scheduled traffic
- Treating event messages as if they were state messages (lost events lead to inconsistent state)

---

**Conclusion**

Time-triggered architectures deliver predictability, composability, and straightforward fault detection at the cost of flexibility and potential resource under-utilization. Event-triggered architectures deliver responsiveness and efficiency for sporadic activity but require careful load bounding and analysis to achieve dependable real-time behavior. Practical CPS and Industry 4.0 systems combine both: a time-triggered backbone for deterministic control and an event-triggered layer for alarms, diagnostics, and enterprise integration, often unified over Time-Sensitive Networking.

**Related Topics**

- Clock synchronization (IEEE 1588 PTP, IEEE 802.1AS gPTP, NTP)
- Time-Sensitive Networking (TSN) standards: 802.1Qbv, 802.1Qbu, 802.1Qci, 802.1CB
- Real-time scheduling theory (RM, EDF, response-time analysis)
- Mixed-criticality systems and temporal partitioning (ARINC 653, AUTOSAR)
- Event-triggered and self-triggered control theory
- FlexRay, TTEthernet, and TTP/C protocol internals
- OPC UA over TSN and Pub/Sub models
- Fault-tolerant clock synchronization and bus guardians
- Logical Execution Time (LET) paradigm
- Network calculus for latency bounds