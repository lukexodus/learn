## Health Monitoring and Heartbeats


### Purpose and Scope

Health monitoring is the continuous assessment of whether the components of a robotic or automation system are alive, producing correct output, and operating within performance bounds. A **heartbeat** is a periodic signal that lets a peer, supervisor, or remote operator conclude that a component is still running. Together they form the detection half of fault management. The reaction half is a safe stop, degradation, restart, or alert.

Robots are cyber-physical systems, so an undetected failure is not just a lost request. A frozen perception node can let a mobile base drive blind. A hung motor-control loop can leave a joint driven at its last commanded torque. A silent fleet gateway can hide a stranded robot for hours.

**Key Points**

- Health monitoring answers three different questions: *Is it running?* (liveness), *Is it producing correct output?* (correctness), and *Is it performing well enough?* (performance).
- A heartbeat proves only what its sender is wired to prove. A heartbeat emitted by a background thread proves that the thread is alive, not that the control loop is making progress.
- Detection is only useful when paired with a defined, tested reaction (safe state, degradation, restart, escalation).
- Software heartbeats are not a substitute for certified safety functions (for example Safe Torque Off or safety PLCs rated under ISO 13849-1 or IEC 61508).

---

### Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| **Liveness** | The component is running and not crashed or deadlocked. |
| **Readiness** | The component is initialized and able to accept work (distinct from merely being alive). |
| **Health** | Aggregate judgement of liveness, data validity, and performance. |
| **Heartbeat** | Periodic message or signal asserting liveness (and often state). |
| **Liveliness** | The DDS term for a QoS policy by which a publisher asserts it is alive within a lease duration. |
| **Watchdog** | A timer that triggers a corrective action (reset, safe state) unless it is periodically serviced ("kicked" or "petted"). |
| **Diagnostics** | Structured status reports (level, message, key-value details) from components. |
| **Fault / Error / Failure** | Fault: abnormal condition or defect. Error: a deviation of the system state caused by a fault. Failure: loss of the ability to deliver the required service. |
| **MTTD / MTTR** | Mean time to detect / mean time to repair. Repair time includes detection time. |
| **Fail-safe / Fail-operational** | Fail-safe: transition to a safe state on fault. Fail-operational: continue operating (possibly degraded) despite the fault. |
| **Graceful degradation** | Reducing capability (speed, features) rather than stopping completely. |

---

### Failure Modes to Detect

Different failure modes need different detection mechanisms. A plain "is the process up?" check misses most of them.

| Failure mode | Description | Detected by |
| --- | --- | --- |
| Crash (fail-stop) | Process or MCU terminates | Heartbeat timeout, process supervisor |
| Hang / deadlock | Process alive, no progress | Progress counters, watchdog kicked from the control loop |
| Livelock / busy loop | CPU burning, no useful work | Progress counters, deadline monitoring |
| Deadline miss / jitter | Loop runs late | Cycle-time measurement, deadline QoS |
| Stale data | Publisher alive, data frozen | Timestamp age, stuck-value checks, alive counters |
| Implausible data | NaN, out of range, impossible rate of change | Plausibility checks |
| Partial failure | One subsystem fails, others fine | Per-component health, aggregation |
| Network partition / loss | Link degraded or severed | Heartbeat timeout, RTT measurement |
| "Babbling idiot" | A node floods a bus and starves others | Bus-load monitoring, bus guardians, rate limits |
| Resource exhaustion | Memory leak, disk full, thermal throttling | Resource metrics with thresholds |
| Clock fault | Time jumps or drifts | Monotonic clocks, time-sync monitoring |
| Zombie heartbeat | Heartbeat thread alive while worker threads are dead | Heartbeat tied to real progress |

---

### Monitoring Layers

Health is monitored at several layers, each catching faults the others cannot.

| Layer | Examples |
| --- | --- |
| **Hardware** | Voltage supervisors, thermal sensors, motor-driver fault pins, encoder error flags |
| **Firmware (MCU)** | Independent/windowed watchdog, CAN heartbeats, stack-overflow and CRC checks |
| **Operating system** | systemd watchdog, kernel/hardware watchdog, cgroup limits, disk SMART status |
| **Middleware** | DDS liveliness and deadline QoS, ROS 2 lifecycle states, topic-rate checks |
| **Application** | Task-level progress checks, plausibility validation, behavior-level health |
| **Fleet / cloud** | MQTT last-will, Prometheus alerts, dashboards, on-call escalation |

---

### Heartbeat Patterns

#### Pattern Catalogue

| Pattern | Mechanism | Strength | Weakness |
| --- | --- | --- | --- |
| **Push (periodic)** | Sender emits a message every $T_{hb}$ | Simple, low overhead | Verifies only the sender-to-monitor path |
| **Pull (ping/pong)** | Monitor requests, peer responds | Verifies the round trip, measures RTT | More traffic, monitor must schedule polling |
| **Piggyback** | Normal data traffic doubles as heartbeat | No extra traffic | Silent when the data rate is legitimately zero |
| **Alive counter** | Heartbeat carries a monotonically increasing sequence number | Detects a frozen sender that repeats the same message | Needs wrap-around handling |
| **Challenge-response** | Supervisor sends a challenge, the supervised task computes a response | Proves real computation, not only "message sent" | More complex, needs a defined response function |

#### Recommended Heartbeat Payload

A useful heartbeat carries more than "I am here":

- **Sender identity** (component name or ID)
- **Sequence / alive counter** (to detect frozen senders and message loss)
- **Boot or incarnation ID** (to distinguish "continuous operation" from "crashed and restarted")
- **Operating mode / state** (INIT, STANDBY, ACTIVE, DEGRADED, FAULT)
- **Health summary** (OK / WARN / ERROR)
- **Optional timing data** (last cycle time, sender monotonic timestamp)
- **CRC** for safety-relevant links

Example ROS 2 message definition:



```
# Heartbeat.msg
builtin_interfaces/Time stamp
string node_name
uint64 boot_id        # changes on every process start
uint64 seq            # increments on every heartbeat
uint8 mode            # 0=INIT 1=STANDBY 2=ACTIVE 3=DEGRADED 4=FAULT
uint8 health          # 0=OK 1=WARN 2=ERROR 3=STALE
float32 cycle_time_ms
```

#### Heartbeat Sequence with Timeout and Recovery

```mermaid
sequenceDiagram
    participant P as Producer (Driver)
    participant M as Monitor
    participant S as Safety Controller
    P->>M: HB seq=41
    P->>M: HB seq=42
    Note over P: Driver hangs
    Note over M: Silence exceeds warn threshold, state WARN
    Note over M: Silence exceeds error threshold, state ERROR
    M->>S: FAULT(driver, ERROR)
    S->>S: Enter safe state (controlled stop)
    P->>M: HB seq=43 (driver recovered)
    Note over M: Requires N consecutive good beats before OK
```

---

### Timing Theory and Parameter Selection

#### Timeout Selection

Let $T_{hb}$ be the heartbeat period, $k$ the timeout multiplier, and $J_{max}$ the worst-case delivery jitter beyond nominal latency. The receiver declares failure when the silence since the last received heartbeat exceeds

$$T_{timeout} = k \cdot T_{hb} + J_{max}$$

With this rule the monitor tolerates $k-1$ consecutive lost heartbeats. A false alarm requires $k$ consecutive losses.

**Example**: $T_{hb} = 100\,\text{ms}$, $k = 3$, $J_{max} = 40\,\text{ms}$ gives $T_{timeout} = 340\,\text{ms}$.

#### Detection Latency

A true failure occurs at a random point between two heartbeats. The detection delay measured from the failure instant is therefore roughly between $T_{timeout} - T_{hb}$ and $T_{timeout}$, plus processing time. Worst-case detection latency is approximately $T_{timeout}$.

#### False-Positive Probability

If heartbeats are lost independently with probability $p$, the probability of a false timeout per heartbeat window is approximately

$$P_{fp} \approx p^{k}$$

For $p = 0.05$ and $k = 3$: $P_{fp} \approx 1.25 \times 10^{-4}$. Wireless losses are usually bursty rather than independent, so this figure is optimistic. Measure real loss patterns before trusting it.

#### Detection Budget for Motion Safety

For a mobile robot moving at speed $v$ with deceleration $a$, the distance travelled after a fault is

$$d_{stop} = v\,(T_{detect} + T_{react}) + \frac{v^2}{2a}$$

**Example**: $v = 1.5\,\text{m/s}$, $T_{detect} = 0.30\,\text{s}$, $T_{react} = 0.05\,\text{s}$, $a = 1.0\,\text{m/s}^2$ gives $d_{stop} = 1.5 \times 0.35 + 1.125 = 1.65\,\text{m}$. This distance must fit inside the protective separation distance. Shortening $T_{detect}$ directly shortens the stopping distance.

#### Availability Impact

$$A = \frac{MTBF}{MTBF + MTTR}, \qquad MTTR = MTTD + T_{diagnose} + T_{recover}$$

Faster detection reduces $MTTR$ and therefore raises availability, but aggressive timeouts raise $P_{fp}$. This trade-off is the central tuning problem.

#### Adaptive Detection (Phi Accrual)

Fixed timeouts are brittle when network jitter varies. The phi accrual failure detector estimates the distribution $F$ of heartbeat inter-arrival times from a sliding window (often approximated as normal with estimated mean and variance) and outputs a continuous suspicion level:

$$\phi(t) = -\log_{10}\big(1 - F(t - t_{last})\big)$$

A threshold of $\phi = 1$ corresponds to roughly a 10% chance of a mistaken suspicion, $\phi = 2$ to roughly 1%, and $\phi = 3$ to roughly 0.1%. This approach is common in distributed databases and is useful for fleet links with variable latency. On a deterministic local bus with fixed timing, a fixed timeout is usually simpler and more predictable.

#### Theoretical Limit

In a fully asynchronous system, a slow process cannot be perfectly distinguished from a crashed one. Practical failure detectors are characterized by *completeness* (crashed components are eventually suspected) and *accuracy* (healthy components are not suspected). Real systems trade these off through timeouts and by assuming bounded delays.

#### Clock Handling

- Use a **monotonic clock** for timeouts. Wall-clock time can jump during NTP corrections.
- Use **receive time** (local monotonic) for liveness decisions. Sender timestamps are only comparable if clocks are synchronized (for example PTP).
- Under simulation time, a timeout driven by the simulation clock stops advancing when the simulation is paused. Decide deliberately which clock each timeout uses.

---

### Health Models and State Machines

#### Health Levels

A common convention, used by the ROS diagnostics message definitions, is four levels: **OK (0)**, **WARN (1)**, **ERROR (2)**, **STALE (3)**, where STALE means "no recent information".

#### State Machine with Hysteresis

A monitor that flips state on every missed or received message produces flapping alarms. Hysteresis fixes this: degrade quickly, recover slowly.

```mermaid
stateDiagram-v2
    [*] --> STALE : startup (grace period)
    STALE --> OK : first valid heartbeat
    STALE --> ERROR : grace period expired
    OK --> WARN : silence exceeds warn threshold
    WARN --> ERROR : silence exceeds error threshold
    WARN --> OK : N consecutive good beats
    ERROR --> OK : N consecutive good beats
    ERROR --> LATCHED : critical fault policy
    LATCHED --> OK : operator reset and checks pass
```

#### Aggregation

- **Worst-of**: the system level is the maximum severity among critical components.
- **Criticality weighting**: non-critical components (a decorative camera) are capped at WARN, while critical ones (motion controller, e-stop chain) can drive the system to ERROR.
- **Mode awareness**: expected health depends on operating mode. A drive motor heartbeat is mandatory in ACTIVE mode but not in a powered-down STANDBY mode. Use an "expected components per mode" table.
- **Startup grace**: components get a configurable grace period before a missing heartbeat is an error.

---

### Watchdog Timers

#### Types

| Type | Description |
| --- | --- |
| **Hardware watchdog** | Independent timer on the MCU/SoC or an external supervisor IC. Resets the system or asserts a safe output if not kicked. |
| **Software watchdog** | Supervisor thread or process that monitors others. Shares fate with the host OS, so it cannot catch a full system hang. |
| **Windowed watchdog** | Must be kicked inside a time window $[t_{min}, t_{max}]$. Kicking too early or too late triggers a reset, which also catches runaway loops. |
| **Challenge-response (Q&A) watchdog** | The external watchdog issues a question, and the software must answer correctly in time, so a stuck-in-loop kick routine cannot satisfy it. |

#### Supervising Real Progress

The most common watchdog mistake is kicking it from a place that proves nothing, such as a timer interrupt or an independent thread. The kick must be conditional on evidence of progress. The checkpoint (alive supervision) pattern below mirrors the alive, deadline, and logical supervision concepts used in automotive watchdog managers.

```c
/* Kick only if every critical stage ran during this supervision cycle. */
#define CP_SENSORS    (1u << 0)
#define CP_ESTIMATOR  (1u << 1)
#define CP_CONTROL    (1u << 2)
#define CP_ALL        (CP_SENSORS | CP_ESTIMATOR | CP_CONTROL)

static volatile uint32_t checkpoints;

/* Called by each stage when it completes a cycle.
   On a real MCU use an atomic OR or a critical section: |= is a
   read-modify-write and is not atomic. */
void checkpoint(uint32_t cp) { checkpoints |= cp; }

/* Runs every 10 ms from the supervisor task. */
void supervisor_task_10ms(void)
{
    if (checkpoints == CP_ALL) {
        checkpoints = 0;
        wdg_kick();          /* must land inside the window for a windowed watchdog */
    }
    /* otherwise: do NOT kick; the hardware resets the system after its timeout */
}
```

#### Linux Hardware Watchdog

On Linux, opening `/dev/watchdog` arms the watchdog, and the process must write to it periodically. Writing the magic character `V` before closing disarms it on drivers that permit it (behavior depends on the driver and the `nowayout` setting). systemd can feed the hardware watchdog itself via `RuntimeWatchdogSec=` in `/etc/systemd/system.conf`, so a hung init system leads to a hardware reset.

---

### Linux Service Supervision with systemd

systemd supports per-service software watchdogs. The service announces readiness and then must send `WATCHDOG=1` within `WatchdogSec`. The systemd documentation recommends notifying at roughly half the configured interval.

**Example**: unit file

```ini
# /etc/systemd/system/robot-driver.service
[Unit]
Description=Robot motor driver
StartLimitIntervalSec=60
StartLimitBurst=5

[Service]
Type=notify
NotifyAccess=main
ExecStart=/opt/robot/driver.py
WatchdogSec=2s
Restart=on-failure
RestartSec=1s

[Install]
WantedBy=multi-user.target
```

**Example**: service that kicks only on proven progress

```python
#!/usr/bin/env python3
import os
import socket
import time


def sd_notify(message: str) -> bool:
    """Minimal sd_notify implementation (no dependencies)."""
    addr = os.environ.get("NOTIFY_SOCKET")
    if not addr:
        return False
    if addr.startswith("@"):            # abstract namespace socket
        addr = "\0" + addr[1:]
    with socket.socket(socket.AF_UNIX, socket.SOCK_DGRAM) as sock:
        sock.connect(addr)
        sock.sendall(message.encode())
    return True


def watchdog_interval_s():
    usec = os.environ.get("WATCHDOG_USEC")
    return (int(usec) / 1e6) / 2.0 if usec else None   # notify at half the timeout


def run_one_control_cycle() -> bool:
    """Run one cycle; return True only if it finished on time and sanity checks passed."""
    ...
    return True


def main():
    interval = watchdog_interval_s()
    last_kick = 0.0
    sd_notify("READY=1")
    while True:
        progressed = run_one_control_cycle()
        now = time.monotonic()
        if interval and progressed and (now - last_kick) >= interval:
            sd_notify("WATCHDOG=1")
            last_kick = now
        time.sleep(0.01)


if __name__ == "__main__":
    main()
```

If the loop hangs or `run_one_control_cycle` keeps returning `False`, no `WATCHDOG=1` is sent. systemd then terminates the service (by default with `SIGABRT`) and, with `Restart=on-failure`, restarts it. `StartLimitBurst` prevents an infinite restart loop. Behavior details (signal, restart accounting) may vary by systemd version.

---

### Heartbeats in Robotics and Industrial Protocols

| Protocol / Stack | Heartbeat or supervision mechanism |
| --- | --- |
| **CANopen** | Heartbeat producer sends a 1-byte message on COB-ID `0x700 + node-ID` carrying the NMT state (`0x00` boot-up, `0x04` stopped, `0x05` operational, `0x7F` pre-operational). The producer interval is configured in object `0x1017`, and consumers configure expected producers and timeouts in object `0x1016`. Heartbeat is preferred over the older node-guarding (RTR-based) mechanism. |
| **MAVLink** | The `HEARTBEAT` message (ID 0) is broadcast by each system, conventionally at 1 Hz, carrying vehicle type, autopilot type, mode flags, and system status. Autopilots implement ground-station or data-link-loss failsafes triggered when heartbeats stop (parameter names and actions are firmware- and version-dependent). |
| **ROS 2 / DDS** | QoS policies *Liveliness* (AUTOMATIC or MANUAL_BY_TOPIC, with a lease duration) and *Deadline*, lifecycle node states, and the `/diagnostics` topic. |
| **EtherCAT** | The master checks the *working counter* of each frame to confirm that all expected slaves processed it. Slaves implement a process-data watchdog that drives outputs to a safe state if cyclic data stops. |
| **OPC UA** | Subscriptions send keep-alive notifications. Servers expose status information, and clients detect connection loss when keep-alives stop. |
| **Modbus** | No native heartbeat. By convention a PLC and a controller exchange an incrementing counter in a holding register and each side checks that it changes. |
| **MQTT** | Client keep-alive interval plus the *Last Will and Testament* message published by the broker when a client disconnects ungracefully. The broker treats a client as gone after roughly 1.5 times the keep-alive period of silence. |

---

### Framework-Agnostic Implementation

The monitor below is independent of any middleware. It injects the clock (for deterministic tests), treats a repeated counter as *no progress*, applies recovery hysteresis, and supports criticality and startup grace.

```python
# heartbeat_monitor.py
from __future__ import annotations

import time
from dataclasses import dataclass
from enum import IntEnum
from typing import Callable, Dict, Optional


class Health(IntEnum):
    OK = 0
    WARN = 1
    ERROR = 2
    STALE = 3        # only used before the first evaluation outcome / during startup


@dataclass
class Peer:
    name: str
    period_s: float
    warn_after: float        # silence, in heartbeat periods, that raises WARN
    error_after: float       # silence, in heartbeat periods, that raises ERROR
    critical: bool
    grace_s: float
    recover_beats: int
    registered_at: float
    last_progress: Optional[float] = None
    last_counter: Optional[int] = None
    good_streak: int = 0
    state: Health = Health.STALE


class HeartbeatMonitor:
    def __init__(
        self,
        clock: Callable[[], float] = time.monotonic,
        on_change: Optional[Callable[[str, Health, Health], None]] = None,
    ):
        self._clock = clock
        self._on_change = on_change or (lambda name, old, new: None)
        self._peers: Dict[str, Peer] = {}

    def register(self, name: str, period_s: float, *, warn_after: float = 2.5,
                 error_after: float = 5.5, critical: bool = True,
                 grace_s: float = 5.0, recover_beats: int = 3) -> None:
        self._peers[name] = Peer(name, period_s, warn_after, error_after,
                                 critical, grace_s, recover_beats, self._clock())

    def beat(self, name: str, counter: Optional[int] = None) -> None:
        peer = self._peers[name]
        if counter is not None:
            if counter == peer.last_counter:
                return                      # frozen sender: repeated counter is not progress
            peer.last_counter = counter
        peer.last_progress = self._clock()
        peer.good_streak += 1

    def _raw_state(self, p: Peer, now: float) -> Health:
        if p.last_progress is None:
            return Health.STALE if (now - p.registered_at) <= p.grace_s else Health.ERROR
        silence_periods = (now - p.last_progress) / p.period_s
        if silence_periods >= p.error_after:
            return Health.ERROR
        if silence_periods >= p.warn_after:
            return Health.WARN
        return Health.OK

    def evaluate(self) -> Dict[str, Health]:
        now = self._clock()
        result: Dict[str, Health] = {}
        for p in self._peers.values():
            raw = self._raw_state(p, now)
            new = p.state
            if p.state == Health.STALE:
                new = raw                                   # leave startup state immediately
            elif raw > p.state:
                new = raw                                   # degrade immediately
                p.good_streak = 0
            elif raw < p.state and p.good_streak >= p.recover_beats:
                new = raw                                   # recover only after N good beats
            if raw != Health.OK:
                p.good_streak = 0
            if new != p.state:
                self._on_change(p.name, p.state, new)
                p.state = new
            result[p.name] = p.state
        return result

    def overall(self) -> Health:
        worst = Health.OK
        for p in self._peers.values():
            s = Health.WARN if p.state == Health.STALE else p.state
            if not p.critical:
                s = min(s, Health.WARN)                     # non-critical peers never exceed WARN
            worst = max(worst, s)
        return worst
```

**Example**: simulated outage with a fake clock

```python
import itertools
from heartbeat_monitor import HeartbeatMonitor

t = [0.0]
seq = itertools.count(1)
mon = HeartbeatMonitor(
    clock=lambda: t[0],
    on_change=lambda n, old, new: print(f"t={t[0]:.1f}s {n}: {old.name} -> {new.name}"),
)
mon.register("lidar_driver", period_s=0.1, warn_after=2.5, error_after=5.5, recover_beats=3)


def step(dt, beat=True):
    t[0] = round(t[0] + dt, 3)
    if beat:
        mon.beat("lidar_driver", counter=next(seq))
    mon.evaluate()


for _ in range(5):
    step(0.1)                 # healthy: t = 0.1 .. 0.5
for _ in range(6):
    step(0.1, beat=False)     # outage:  t = 0.6 .. 1.1
for _ in range(3):
    step(0.1)                 # resumed: t = 1.2 .. 1.4
```

**Output**



```
t=0.1s lidar_driver: STALE -> OK
t=0.8s lidar_driver: OK -> WARN
t=1.1s lidar_driver: WARN -> ERROR
t=1.4s lidar_driver: ERROR -> OK
```

The transition to OK happens only at $t = 1.4\,\text{s}$ because three consecutive good beats are required.

**Example**: unit tests with an injected clock

```python
from heartbeat_monitor import HeartbeatMonitor, Health


def test_warn_error_recover():
    now = [0.0]
    events = []
    mon = HeartbeatMonitor(clock=lambda: now[0],
                           on_change=lambda name, old, new: events.append(new))
    mon.register("drv", period_s=0.1, warn_after=2.5, error_after=5.5, recover_beats=3)

    mon.beat("drv", counter=1); mon.evaluate()          # first beat
    now[0] = 0.3; mon.evaluate()                        # 3 periods of silence
    now[0] = 0.6; mon.evaluate()                        # 6 periods of silence
    for i, t in enumerate((0.7, 0.8, 0.9), start=2):    # heartbeats resume
        now[0] = t
        mon.beat("drv", counter=i)
        mon.evaluate()

    assert events == [Health.OK, Health.WARN, Health.ERROR, Health.OK]


def test_frozen_counter_is_not_progress():
    now = [0.0]
    mon = HeartbeatMonitor(clock=lambda: now[0])
    mon.register("drv", period_s=0.1, warn_after=2.5, error_after=5.5)
    mon.beat("drv", counter=7)
    now[0] = 0.6
    mon.beat("drv", counter=7)                          # repeated counter: ignored
    assert mon.evaluate()["drv"] == Health.ERROR
```

---

### ROS 2 Implementation

#### Liveliness and Deadline QoS

ROS 2 middleware (DDS) offers two QoS policies relevant to health:

- **Liveliness**: `AUTOMATIC` means the middleware asserts liveliness on behalf of the participant. `MANUAL_BY_TOPIC` means the application must publish (or explicitly assert) within the *lease duration*, otherwise subscribers are told the publisher is no longer alive.
- **Deadline**: the maximum allowed interval between consecutive messages on a topic. Missing it raises a deadline event.

Important caveats:

- `AUTOMATIC` liveliness proves that the participant (process-level middleware) is alive. A hung application thread inside a live process may not be detected. Use `MANUAL_BY_TOPIC` and publish only when the application is healthy to detect application-level stalls.
- QoS compatibility rules apply. The offered liveliness kind must be at least as strong as the requested kind, and the offered lease duration must not exceed the requested one.
- Support and event-delivery timing differ between RMW implementations and ROS 2 distributions. Behavior may vary, so validate with your RMW.

**Example**: shared QoS definition (`heartbeat_common.py`)

```python
from rclpy.duration import Duration
from rclpy.qos import (QoSHistoryPolicy, QoSLivelinessPolicy, QoSProfile,
                       QoSReliabilityPolicy)

HEARTBEAT_QOS = QoSProfile(
    history=QoSHistoryPolicy.KEEP_LAST,
    depth=1,
    reliability=QoSReliabilityPolicy.RELIABLE,
    liveliness=QoSLivelinessPolicy.MANUAL_BY_TOPIC,
    liveliness_lease_duration=Duration(seconds=0.5),   # 5 periods at 10 Hz
)
```

**Example**: publisher that withholds its heartbeat when unhealthy

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import UInt32

from heartbeat_common import HEARTBEAT_QOS


class ArmDriver(Node):
    def __init__(self):
        super().__init__("arm_driver")
        self._pub = self.create_publisher(UInt32, "heartbeat/arm_driver", HEARTBEAT_QOS)
        self._seq = 0
        self.create_timer(0.1, self._tick)                 # 10 Hz

    def _healthy(self) -> bool:
        # e.g. last control cycle finished on time, encoder fresh, no driver fault bits
        return True

    def _tick(self):
        if not self._healthy():
            return                                         # lease expires, consumers are notified
        self._seq += 1
        self._pub.publish(UInt32(data=self._seq))


def main():
    rclpy.init()
    rclpy.spin(ArmDriver())


if __name__ == "__main__":
    main()
```

**Example**: subscriber that reacts to liveliness changes

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import UInt32

try:                                    # newer ROS 2 distributions
    from rclpy.event_handler import SubscriptionEventCallbacks
except ImportError:                     # older distributions
    from rclpy.qos_event import SubscriptionEventCallbacks

from heartbeat_common import HEARTBEAT_QOS


class ArmWatcher(Node):
    def __init__(self):
        super().__init__("arm_watcher")
        callbacks = SubscriptionEventCallbacks(liveliness=self._on_liveliness)
        self.create_subscription(UInt32, "heartbeat/arm_driver", self._on_beat,
                                 HEARTBEAT_QOS, event_callbacks=callbacks)

    def _on_liveliness(self, event):
        if event.alive_count == 0:
            self.get_logger().error("arm_driver heartbeat LOST")
        else:
            self.get_logger().info(f"arm_driver alive (publishers alive: {event.alive_count})")

    def _on_beat(self, msg: UInt32):
        pass   # application-level checks (sequence continuity) go here
```

The module path for event callbacks changed between ROS 2 distributions, hence the guarded import.

#### Supervisor Node Publishing Diagnostics

This node feeds received heartbeats into the `HeartbeatMonitor`, publishes the resulting levels as standard diagnostics, and requests a stop on ERROR. It uses a steady clock for timeouts so that simulation time and clock jumps do not distort them.

```python
import rclpy
from diagnostic_msgs.msg import DiagnosticArray, DiagnosticStatus
from rclpy.clock import Clock, ClockType
from rclpy.node import Node
from std_msgs.msg import Bool, UInt32

from heartbeat_common import HEARTBEAT_QOS
from heartbeat_monitor import Health, HeartbeatMonitor

LEVEL = {
    Health.OK: DiagnosticStatus.OK,
    Health.WARN: DiagnosticStatus.WARN,
    Health.ERROR: DiagnosticStatus.ERROR,
    Health.STALE: DiagnosticStatus.STALE,
}


class HealthSupervisor(Node):
    def __init__(self):
        super().__init__("health_supervisor")
        steady = Clock(clock_type=ClockType.STEADY_TIME)
        self._mon = HeartbeatMonitor(
            clock=lambda: steady.now().nanoseconds * 1e-9,
            on_change=self._on_change,
        )
        for name, period in {"arm_driver": 0.1, "lidar_driver": 0.1}.items():
            self._mon.register(name, period)
            self.create_subscription(
                UInt32, f"heartbeat/{name}",
                lambda msg, n=name: self._mon.beat(n, msg.data),
                HEARTBEAT_QOS)
        self._diag_pub = self.create_publisher(DiagnosticArray, "/diagnostics", 10)
        self._stop_pub = self.create_publisher(Bool, "safety/request_stop", 1)
        self.create_timer(0.05, self._tick)                 # evaluate at 20 Hz

    def _on_change(self, name, old, new):
        self.get_logger().warn(f"{name}: {old.name} -> {new.name}")

    def _tick(self):
        states = self._mon.evaluate()
        msg = DiagnosticArray()
        msg.header.stamp = self.get_clock().now().to_msg()
        for name, state in states.items():
            st = DiagnosticStatus()
            st.name = f"heartbeat/{name}"
            st.hardware_id = "health_supervisor"
            st.level = LEVEL[state]
            st.message = state.name
            msg.status.append(st)
        self._diag_pub.publish(msg)
        if self._mon.overall() >= Health.ERROR:
            self._stop_pub.publish(Bool(data=True))         # consumed by the motion/safety layer


def main():
    rclpy.init()
    rclpy.spin(HealthSupervisor())


if __name__ == "__main__":
    main()
```

#### Standard Diagnostics: `diagnostic_updater` and `diagnostic_aggregator`

ROS provides the `diagnostic_msgs/DiagnosticStatus` message (level, name, message, hardware ID, key-value pairs). The `diagnostic_updater` package lets a node register check functions that are published periodically on `/diagnostics`, and `diagnostic_aggregator` groups and summarizes them on `/diagnostics_agg`.

```python
import rclpy
from diagnostic_msgs.msg import DiagnosticStatus
from rclpy.node import Node
import diagnostic_updater


class MotorDriverNode(Node):
    def __init__(self):
        super().__init__("motor_driver")
        self._temp_c = 35.0
        self._updater = diagnostic_updater.Updater(self)   # publishes /diagnostics periodically
        self._updater.setHardwareID("motor_driver_can0")
        self._updater.add("Motor temperature", self._check_temp)

    def _check_temp(self, stat):
        t = self._temp_c
        if t >= 85.0:                                       # illustrative thresholds
            stat.summary(DiagnosticStatus.ERROR, "Over-temperature")
        elif t >= 70.0:
            stat.summary(DiagnosticStatus.WARN, "Running hot")
        else:
            stat.summary(DiagnosticStatus.OK, "Nominal")
        stat.add("temperature_c", f"{t:.1f}")
        return stat
```

The package also ships helper tasks such as `FrequencyStatus`, `TimeStampStatus`, and `TopicDiagnostic` for monitoring publish rates and timestamp freshness.

**Example**: aggregator configuration

```yaml
# aggregator.yaml (verify key names against your installed distribution)
analyzers:
  ros__parameters:
    path: Robot
    motors:
      type: diagnostic_aggregator/GenericAnalyzer
      path: Motors
      contains: ["motor"]
      timeout: 5.0
    sensors:
      type: diagnostic_aggregator/GenericAnalyzer
      path: Sensors
      contains: ["lidar", "imu", "camera"]
      timeout: 5.0
```

```bash
ros2 run diagnostic_aggregator aggregator_node --ros-args --params-file aggregator.yaml
ros2 topic echo /diagnostics_agg
```

#### Lifecycle Nodes and Bonds

ROS 2 *managed (lifecycle) nodes* expose explicit states (Unconfigured, Inactive, Active, Finalized, plus error processing). A supervisor can drive and query them, which makes readiness explicit:

```bash
ros2 lifecycle get /lidar_driver
ros2 lifecycle set /lidar_driver activate
```

The Nav2 lifecycle manager additionally uses a *bond* (a bidirectional heartbeat link) with each managed node. If a bond breaks, the manager can bring the stack down or attempt to reconnect. Parameter names such as `bond_timeout` and `attempt_respawn_reconnection` are documented by Nav2 and may differ across releases.

#### Useful ROS 2 CLI Checks

```bash
ros2 topic hz /scan                          # measured publish rate
ros2 topic info /heartbeat/arm_driver --verbose   # shows endpoint QoS (liveliness, lease)
ros2 node list
ros2 doctor --report
```

---

### What to Monitor

Choose indicators per subsystem. Thresholds below are illustrative and must be tuned per platform.

| Category | Indicator | Method |
| --- | --- | --- |
| **Compute** | CPU load, per-core saturation, memory, swap, disk free space, SoC temperature, thermal throttling | OS metrics with WARN/ERROR thresholds |
| **Timing** | Control-loop period and jitter, deadline misses | Per-cycle timing, histograms |
| **Communication** | Topic rate, message age, packet loss, RTT, RSSI, bus load | Rate and age checks, ping/pong |
| **Sensors** | Update rate, NaN/Inf, range, rate of change, stuck values, covariance growth | Plausibility validator |
| **Actuators** | Motor current, temperature, following error, encoder faults, driver fault flags | Compare command vs. feedback |
| **Power** | Battery voltage, state of charge, cell temperature, rail voltages | Threshold plus trend |
| **Localization / Perception** | Pose covariance, scan-match score, feature count | Quality metrics with thresholds |
| **Safety chain** | E-stop state, safety-controller status, brake feedback | Direct signal monitoring |
| **Software** | Restart counts, queue depths, error-log rate | Counters and rate alerts |

**Example**: plausibility validation of a sensor signal

```python
import math
from collections import deque


class SignalValidator:
    def __init__(self, lo, hi, max_rate, stuck_window=50, stuck_eps=1e-6):
        self.lo, self.hi, self.max_rate = lo, hi, max_rate
        self._hist = deque(maxlen=stuck_window)
        self._last = None                      # (timestamp, value)
        self._stuck_eps = stuck_eps

    def check(self, t, value):
        if value is None or math.isnan(value) or math.isinf(value):
            return "INVALID"
        if not (self.lo <= value <= self.hi):
            return "OUT_OF_RANGE"
        if self._last is not None:
            dt = t - self._last[0]
            if dt > 0 and abs(value - self._last[1]) / dt > self.max_rate:
                self._last = (t, value)
                return "RATE_EXCEEDED"
        self._last = (t, value)
        self._hist.append(value)
        if (len(self._hist) == self._hist.maxlen
                and max(self._hist) - min(self._hist) < self._stuck_eps):
            return "STUCK"
        return "OK"
```

Stuck-value detection must be mode-aware. A wheel encoder legitimately reports a constant value at standstill, whereas a noisy IMU should never report a perfectly constant one.

---

### Reaction and Escalation Policies

Detection must map to defined reactions, escalating when a reaction fails.

```mermaid
flowchart TD
    A[Health evaluation tick] --> B{Worst critical state}
    B -- OK --> C[Normal operation]
    B -- WARN --> D[Degrade: limit speed, notify operator]
    B -- ERROR --> E[Controlled stop]
    E --> F{Stop confirmed within deadline?}
    F -- Yes --> G[Hold safe state, raise alert]
    F -- No --> H[Escalate: brake or Safe Torque Off via safety circuit]
```

| Condition | Typical reaction | Notes |
| --- | --- | --- |
| Non-critical sensor stale | WARN, disable dependent feature | Keep the core mission running |
| Primary localization stale | Slow or stop, hold position | Do not navigate on stale pose |
| Motion-controller heartbeat lost | Remove commands, apply brakes via safety path | Command-timeout in the drive layer acts independently |
| Command stream stops (for example velocity commands) | Drive output to zero after a command timeout | Many base controllers expose a `cmd_vel_timeout`-style parameter |
| Operator or ground-station link lost | Hold, stop, or return-to-home per policy | Policy is application-specific |
| Battery critical | Controlled shutdown or return to dock | Use trend and hysteresis |
| Watchdog expiry | Hard reset, boot into a safe state | Outputs must default to safe |
| Repeated restarts | Stop restarting, latch the fault, alert | Prevents restart storms |

**Recovery guidelines**

- Use exponential backoff and a restart budget (such as `StartLimitBurst`), then latch the fault and alert a human.
- Require explicit operator acknowledgement for safety-relevant latched faults.
- Re-run self-checks after restart before re-enabling motion.
- The *dead-man* principle: the safe state should be the default when no positive "all is well" signal exists.

---

### Fleet-Level Monitoring

#### MQTT Presence with Last Will

The broker publishes the will message if a robot disconnects ungracefully, so the fleet back end learns about outages without polling.

```python
import json
import time

import paho.mqtt.client as mqtt        # paho-mqtt 2.x API

ROBOT_ID = "amr-017"
STATUS_TOPIC = f"fleet/{ROBOT_ID}/status"
HB_TOPIC = f"fleet/{ROBOT_ID}/heartbeat"

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2, client_id=ROBOT_ID)
client.will_set(STATUS_TOPIC, json.dumps({"state": "offline"}), qos=1, retain=True)


def on_connect(c, userdata, flags, reason_code, properties):
    c.publish(STATUS_TOPIC, json.dumps({"state": "online"}), qos=1, retain=True)


client.on_connect = on_connect
client.connect("broker.fleet.local", 1883, keepalive=10)
client.loop_start()

seq = 0
while True:
    seq += 1
    client.publish(HB_TOPIC, json.dumps({
        "seq": seq, "ts": time.time(), "health": "OK", "battery": 0.82,
    }), qos=0)
    time.sleep(2)
```

On a *graceful* shutdown, publish the `offline` status explicitly, because the will message is sent only for ungraceful disconnects.

#### Heartbeat Alerting with Prometheus

Export the timestamp of the last heartbeat as a gauge and alert on its age:

```yaml
groups:
  - name: robot-health
    rules:
      - alert: RobotHeartbeatMissing
        expr: time() - robot_last_heartbeat_timestamp_seconds > 15
        for: 30s
        labels:
          severity: critical
        annotations:
          summary: "Robot {{ $labels.robot_id }} heartbeat missing"
```

Also protect the alerting pipeline itself with a *dead-man's switch*: an alert that always fires and is routed to an external service that pages when it stops arriving. Without it, a broken monitoring stack looks the same as a healthy fleet.

#### Container Probes on Edge Nodes

When robot software runs in containers orchestrated by Kubernetes-style runtimes, distinguish probe types:

```yaml
startupProbe:
  httpGet: { path: /healthz, port: 8080 }
  periodSeconds: 2
  failureThreshold: 30
livenessProbe:
  httpGet: { path: /healthz, port: 8080 }
  periodSeconds: 5
  failureThreshold: 3
readinessProbe:
  httpGet: { path: /ready, port: 8080 }
  periodSeconds: 5
```

- **Liveness** failing triggers a restart. Keep it cheap and independent of external dependencies, otherwise one outage restarts everything.
- **Readiness** failing removes the instance from service without restarting it.
- **Startup** protects slow-starting components from premature liveness failures.

#### Health Report Schema

```json
{
  "robot_id": "amr-017",
  "boot_id": 128,
  "uptime_s": 18342.7,
  "overall": "WARN",
  "components": [
    {"name": "lidar_front", "level": "OK",   "message": "10.1 Hz"},
    {"name": "battery",     "level": "WARN", "message": "SoC 18%"}
  ]
}
```

---

### Testing and Fault Injection

Monitoring that has never been exercised cannot be trusted. Test at three levels:

1. **Unit tests** with an injected fake clock (as shown above) for deterministic timing logic.
2. **Integration tests** that inject faults into running processes and networks.
3. **Hardware-in-the-loop tests** that pull cables, cut sensor power, and trip drive faults.

**Example**: fault injection commands (Linux)

```bash
# Hung process: alive but not progressing
kill -STOP <pid>; sleep 5; kill -CONT <pid>

# Crash
kill -9 <pid>

# Network impairment: 80 ms delay with 30 ms jitter and 10% loss
sudo tc qdisc add dev eth0 root netem delay 80ms 30ms loss 10%
sudo tc qdisc del dev eth0 root            # remove

# Drop all traffic from one peer
sudo iptables -A INPUT -s <peer-ip> -j DROP
sudo iptables -D INPUT -s <peer-ip> -j DROP   # remove

# CPU starvation
stress-ng --cpu 0 --timeout 30s
```

Verify, for each injected fault:

- The fault is detected within the designed $T_{detect}$.
- The correct reaction occurs (state, alert, safe stop).
- Recovery works and does not flap.
- No false alarms occur under *normal* jitter and load, which means testing with realistic load, not an idle machine.

`SIGSTOP` is especially valuable because it reproduces a hung-but-present process, the failure mode that process-existence checks cannot see.

---

### Best Practices and Pitfalls

**Best practices**

- Tie the heartbeat to real progress (control cycle completed, fresh sensor data processed), not to a free-running timer.
- Include an alive counter and a boot ID in every heartbeat.
- Use monotonic clocks and receive-time for liveness decisions.
- Use hysteresis (fast degrade, slow recover), startup grace periods, and mode-aware expectations.
- Define the safe state and reaction for every critical component, and test the reaction.
- Layer the defences: hardware watchdog, OS supervision, middleware liveliness, application checks, fleet alerts.
- Supervise the supervisor, for example with a hardware or OS watchdog on the monitor itself.
- Keep health checks lightweight, non-blocking, and free of locks shared with the control path.
- Make health observable: log state transitions in structured form, export metrics (heartbeat age, missed count, jitter histogram), and expose a health endpoint.

**Common pitfalls**

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Heartbeat from a separate thread or timer interrupt | Masks a hung main loop (zombie heartbeat) | Emit from, or condition on, the control loop |
| Wall-clock timeouts | False alarms on time jumps | Monotonic clock |
| Timeout too tight | Flapping, nuisance stops | Measure jitter and loss, set $k$ and $J_{max}$ accordingly |
| Timeout too loose | Long stopping distance | Derive from the stopping-distance budget |
| No hysteresis | Alert storms | Recovery after N good beats |
| Monitor shares fate with monitored | Both fail together | Independent hardware or OS watchdog |
| Unbounded restart loops | Thrashing, hidden faults | Restart budget, backoff, latching |
| Liveness probe depends on external services | Cascading restarts | Liveness checks local state only |
| Alarms during startup or shutdown | Noise, alert fatigue | Grace periods, mode-aware expectations |
| Treating heartbeat as proof of correctness | Wrong data accepted | Add plausibility and quality checks |
| Treating software heartbeats as safety functions | Insufficient integrity level | Use certified safety hardware for safety functions |

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="100%" role="img" aria-label="Layered health monitoring architecture (svg_diagram)" font-family="Helvetica, Arial, sans-serif" font-size="12">
<title>Layered Health Monitoring Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#0f172a">Layered Health Monitoring Architecture (svg_diagram)</text>
<rect x="20" y="40" width="520" height="365" rx="10" fill="#f8fafc" stroke="#64748b" />
<text x="34" y="60" font-weight="bold" fill="#0f172a">Robot (Edge Compute + MCU)</text>
<rect x="40" y="75" width="150" height="50" rx="6" fill="#e0f2fe" stroke="#475569" />
<text x="115" y="97" text-anchor="middle" fill="#0f172a">Sensor / Actuator</text>
<text x="115" y="113" text-anchor="middle" fill="#0f172a">Drivers</text>
<rect x="205" y="75" width="150" height="50" rx="6" fill="#e0f2fe" stroke="#475569" />
<text x="280" y="97" text-anchor="middle" fill="#0f172a">Perception /</text>
<text x="280" y="113" text-anchor="middle" fill="#0f172a">Planning</text>
<rect x="370" y="75" width="150" height="50" rx="6" fill="#e0f2fe" stroke="#475569" />
<text x="445" y="97" text-anchor="middle" fill="#0f172a">Motion</text>
<text x="445" y="113" text-anchor="middle" fill="#0f172a">Controllers</text>
<line x1="115" y1="125" x2="115" y2="160" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="280" y1="125" x2="280" y2="160" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="445" y1="125" x2="445" y2="160" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="40" y="160" width="480" height="40" rx="6" fill="#fef3c7" stroke="#475569" />
<text x="280" y="185" text-anchor="middle" fill="#0f172a">Heartbeats | Liveliness | /diagnostics</text>
<line x1="280" y1="200" x2="280" y2="235" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="40" y="235" width="140" height="60" rx="6" fill="#fee2e2" stroke="#475569" />
<text x="110" y="262" text-anchor="middle" fill="#0f172a">Safety Controller</text>
<text x="110" y="278" text-anchor="middle" fill="#0f172a">(safe state)</text>
<rect x="210" y="235" width="140" height="60" rx="6" fill="#dcfce7" stroke="#475569" />
<text x="280" y="262" text-anchor="middle" fill="#0f172a">Health Supervisor</text>
<text x="280" y="278" text-anchor="middle" fill="#0f172a">(aggregate)</text>
<rect x="380" y="235" width="140" height="60" rx="6" fill="#ede9fe" stroke="#475569" />
<text x="450" y="262" text-anchor="middle" fill="#0f172a">Telemetry Agent</text>
<text x="450" y="278" text-anchor="middle" fill="#0f172a">(status, metrics)</text>
<line x1="210" y1="265" x2="180" y2="265" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="350" y1="265" x2="380" y2="265" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="280" y1="295" x2="280" y2="330" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<text x="290" y="316" fill="#0f172a" font-size="11">kick</text>
<rect x="210" y="330" width="140" height="50" rx="6" fill="#fce7f3" stroke="#475569" />
<text x="280" y="352" text-anchor="middle" fill="#0f172a">OS / HW Watchdog</text>
<text x="280" y="368" text-anchor="middle" fill="#0f172a">(reset on expiry)</text>
<rect x="580" y="40" width="160" height="365" rx="10" fill="#f8fafc" stroke="#64748b" />
<text x="594" y="60" font-weight="bold" fill="#0f172a">Fleet / Cloud</text>
<rect x="595" y="80" width="130" height="50" rx="6" fill="#fee2e2" stroke="#475569" />
<text x="660" y="102" text-anchor="middle" fill="#0f172a">Alertmanager</text>
<text x="660" y="118" text-anchor="middle" fill="#0f172a">/ Pager</text>
<rect x="595" y="160" width="130" height="50" rx="6" fill="#e0f2fe" stroke="#475569" />
<text x="660" y="190" text-anchor="middle" fill="#0f172a">Prometheus</text>
<rect x="595" y="240" width="130" height="50" rx="6" fill="#ede9fe" stroke="#475569" />
<text x="660" y="262" text-anchor="middle" fill="#0f172a">MQTT Broker</text>
<text x="660" y="278" text-anchor="middle" fill="#0f172a">(Last Will)</text>
<rect x="595" y="320" width="130" height="50" rx="6" fill="#dcfce7" stroke="#475569" />
<text x="660" y="350" text-anchor="middle" fill="#0f172a">Dashboards</text>
<line x1="520" y1="265" x2="595" y2="265" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<text x="557" y="257" text-anchor="middle" fill="#0f172a" font-size="11">MQTT</text>
<line x1="660" y1="240" x2="660" y2="210" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="660" y1="160" x2="660" y2="130" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="660" y1="290" x2="660" y2="320" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
</svg>

**Reading the architecture**

- Components emit heartbeats and diagnostics onto a shared channel.
- The health supervisor aggregates them, requests reactions from the safety controller, and kicks an independent watchdog only while it is itself healthy.
- A telemetry agent forwards status to the fleet back end, where presence tracking, metric-based alerting, and dashboards close the loop with human operators.

---

**Conclusion**

Effective health monitoring combines three ingredients: heartbeats that prove real progress, timeouts derived from measured jitter and the stopping-distance budget, and tested reactions that drive the system into a safe state. Layering hardware watchdogs, OS supervision, middleware liveliness, application plausibility checks, and fleet-level alerting means no single mechanism has to catch every failure mode.

**Related Topics**

- Structured logging and log correlation for fault analysis
- Metrics collection and time-series monitoring (Prometheus, Grafana)
- Alerting design, SLOs, and on-call escalation
- Functional safety standards (ISO 13849-1, IEC 61508, IEC 61800-5-2 Safe Torque Off)
- Redundancy and fault tolerance (dual-channel architectures, voting, hot standby)
- Real-time scheduling and deadline monitoring (PREEMPT_RT, cycle-time budgets)
- Time synchronization (NTP, PTP) and its effect on monitoring
- Flight-recorder style data capture (rosbag2 ring buffers) for post-incident analysis
- Behavior Trees and fallback strategies for graceful degradation
- `ros2_control` hardware interface error handling
- Predictive maintenance and anomaly detection on health telemetry
- Chaos engineering and fault-injection test campaigns for robot fleets