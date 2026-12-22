## Communication Failure Modes and Degradation Strategies


### Introduction

A **communication failure mode** is a specific way in which a link, protocol, node, or network service stops delivering data correctly, on time, or at all. A **degradation strategy** is a pre-designed response that lets the system continue operating in a reduced but safe and useful state, instead of failing abruptly or unpredictably.

In robotics and automation, communication faults are not exceptional events. Wireless links fade, cables are damaged by flexing, switches reboot, clocks drift, middleware discovery stalls, and cloud connections drop. Because robots act on the physical world, the consequences of stale or missing data are physical: a robot that keeps executing the last velocity command after the link drops continues to move.

> Behavior described here varies by middleware, vendor, version, network equipment, and safety certification regime. Timer values, defaults, and standard references should be validated against your platform documentation. Nothing in this material replaces a hazard analysis or a functional safety assessment.

**Key Points**

- Design for the assumption that every link will fail, and decide in advance what each consumer of data does when that happens.
- Detection comes before degradation: a failure that is not detected cannot be handled.
- Degradation must be monotonic and well-defined: fewer capabilities, never undefined behavior.
- Safety-relevant reactions (stop, safe state) must not depend on the same channel whose failure they respond to.

---

### Foundational Concepts

#### Fault, Error, Failure

| Term | Definition | Communication Example |
| --- | --- | --- |
| Fault | Underlying cause (physical or logical defect) | Loose connector, misconfigured QoS, interference source |
| Error | Incorrect internal state caused by a fault | Corrupted frame in a buffer, stale cache entry |
| Failure | Deviation of observable service from specification | Controller does not receive setpoints within deadline |

A fault may be **permanent** (broken cable), **transient** (single burst of interference), or **intermittent** (recurring, such as a marginal connector). Intermittent faults are the hardest to diagnose and frequently cause flapping behavior in supervision logic.

#### Failure Semantics

The assumed behavior of a failing component determines how much redundancy is needed.

| Failure Semantics | Behavior | Implication |
| --- | --- | --- |
| Fail-stop | Component halts and is detectably silent | Easiest to handle, timeouts suffice |
| Crash-recovery | Component halts, then restarts with possible state loss | Needs re-synchronization and re-discovery |
| Omission | Messages are lost (send or receive omission) | Needs retransmission or tolerance of gaps |
| Timing (performance) | Messages arrive late | Needs deadlines and age checks |
| Byzantine (arbitrary) | Component sends incorrect or inconsistent data | Needs authentication, voting, plausibility checks |

Most robotic communication designs address omission and timing failures explicitly, treat crash-recovery through supervision and restart, and handle Byzantine behavior only where safety or security requirements demand it.

#### Dependability Attributes

- **Availability**: fraction of time the service is usable, $A = \frac{MTBF}{MTBF + MTTR}$.
- **Reliability**: probability of continuous correct operation over an interval.
- **Safety**: absence of unacceptable risk under faults.
- **Integrity**: absence of undetected data corruption.
- **Timeliness**: data arrives within its validity window.

Availability improves by increasing MTBF or, often more cost-effectively, by decreasing MTTR through fast detection and automatic recovery.

---

### Taxonomy of Communication Failure Modes

#### By Layer

| Layer | Failure Modes | Typical Causes |
| --- | --- | --- |
| Physical | Open circuit, short, intermittent contact, EMI-induced bit errors, connector fatigue, power loss to transceivers | Cable flex in drag chains, vibration, welding or drive noise, grounding faults |
| Link (L2) | Frame corruption (CRC errors), collisions, buffer overflow, bus-off (CAN), ring break (EtherCAT, ring topologies), broadcast storms, loops | Noise, duplex mismatch, misconfigured spanning tree, babbling node |
| Network (L3) | Route loss, address conflict, DHCP failure, MTU or fragmentation problems, multicast not forwarded | Misconfiguration, switch failover, VPN changes |
| Transport (L4) | Connection reset, timeout, head-of-line blocking, congestion collapse, retransmission storms | Packet loss, buffer bloat, saturated links |
| Middleware | Discovery failure, QoS incompatibility, lease expiry, serialization mismatch, queue overflow, slow-consumer back-pressure | Version skew, wrong domain, firewall, overloaded subscriber |
| Application | Stale data, wrong semantics, deadlock, duplicate commands, out-of-order execution, unhandled exception in callback | Logic errors, missing validity checks |

#### By Observable Symptom

| Symptom | Description | Example |
| --- | --- | --- |
| Total loss | No data in either direction | Cable cut, switch down |
| Partial loss | Some messages lost | Wi-Fi interference, queue drops |
| Asymmetric loss | One direction fails (A hears B, B does not hear A) | Firewall rule, wireless asymmetry, half-failed transceiver |
| Delay / jitter | Data arrives, but late or irregular | Congestion, CPU starvation, bufferbloat |
| Reordering / duplication | Sequence violated | Multipath, retransmission |
| Corruption | Content altered | Bit errors beyond detection power, memory faults |
| Stale-but-alive | Link up, but source keeps repeating old values | Frozen publisher thread, cached last value |
| Partition | Network splits into groups that cannot reach each other | Failed uplink, VLAN misconfiguration |
| Flapping | Rapid alternation between up and down | Marginal link, aggressive timeouts |
| Babbling | Node floods the medium | Firmware bug, stuck transmit loop |
| Masquerading / spoofing | Wrong source claims identity | Security breach, duplicate address or ID |

**Key Points**

- *Stale-but-alive* is among the most dangerous modes because transport-level supervision (link up, heartbeat arriving) can look healthy while application data is frozen. Supervise the data itself (counters, timestamps), not only the connection.
- *Asymmetric* failures break assumptions of request/response symmetry. Each side should supervise what it receives independently.

#### Protocol-Specific Failure Behavior

| Technology | Notable Failure Modes | Built-in Detection / Handling |
| --- | --- | --- |
| CAN / CANopen | Bus-off after error counters exceed thresholds, error-passive state, babbling idiot, node ID conflicts | Error counters (TEC/REC), automatic error frames, NMT heartbeat or node guarding, emergency (EMCY) messages |
| EtherCAT | Working counter mismatch, slave lost, cable break in line topology, lost frames | Working counter check per datagram, link detection, optional cable redundancy (ring with a second port on the master) |
| PROFINET / EtherNet/IP | Watchdog expiry of cyclic IO connection, device replaced or renamed | Cyclic data with watchdog factor and provider status, alarm mechanisms, media redundancy (MRP, DLR) |
| Wi-Fi | Roaming gaps, interference, signal fading, multicast filtering | Link-level retries, roaming protocols (behavior vendor-specific) |
| DDS / ROS 2 | Lease expiry, QoS mismatch, discovery delay, queue overflow, lost best-effort samples | Liveliness QoS, deadline QoS, lifespan QoS, history depth, reliability QoS |
| MQTT | Broker loss, session expiry, unbounded offline queue | Keepalive, Last Will and Testament, QoS 1/2, session persistence |
| TCP | Half-open connections, long timeouts | Keepalives (OS defaults are often long, so tune them), application heartbeats |

---

### Failure Detection Mechanisms

Detection quality is measured by **detection latency** (time from fault to detection), **false positive rate** (healthy declared failed), and **false negative rate** (failure missed).

#### Core Mechanisms

| Mechanism | How It Works | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Heartbeat (push) | Sender emits periodic "alive" message | Simple, bounded latency | Does not prove data path correctness |
| Watchdog timer | Receiver resets a timer on each valid message, and fires on expiry | Simple, hardware-assisted variants exist | Timeout tuning trade-off |
| Polling (pull) / node guarding | Supervisor queries and expects response | Verifies round trip | Extra traffic, scaling cost |
| Sequence counters | Monotonic counter in each message | Detects loss, duplication, reordering | Requires reset handling on restart |
| Age / timestamp check | Compare message timestamp with local clock | Detects stale-but-alive and delay | Needs synchronized clocks or relative-age scheme |
| Integrity check | CRC, checksum, MAC | Detects corruption (and tampering with MAC) | CRC alone does not authenticate |
| Plausibility / range check | Validate value against physical limits and prior values | Catches Byzantine or corrupted values | Needs domain-specific thresholds |
| Accrual (phi) detector | Estimates suspicion level from inter-arrival statistics | Adaptive to network jitter | More complex, tuning of threshold |
| Quorum / voting | Compare redundant sources | Tolerates single faulty source | Requires redundancy |
| Link-layer status | Carrier detect, PHY status, link-state | Fast physical fault detection | Does not detect upper-layer faults |

#### Timeout Design

For a periodic stream with period $T$ and a tolerance for $k$ consecutive losses, a common supervision timeout is:

$$T_{timeout} = k \cdot T + J_{max}$$

where $J_{max}$ is the maximum expected jitter. The worst-case detection latency is approximately:

$$T_{detect} \le T_{timeout} + T_{check}$$

where $T_{check}$ is the polling interval of the supervision logic.

**Trade-off:**

- Small $k$ gives fast detection but higher false-positive risk on lossy links (flapping).
- Large $k$ gives robustness to transients but longer exposure to bad data.

For a link with independent per-message loss probability $p$, the probability that $k$ consecutive messages are lost is $p^k$. For instance, with $p = 0.05$ and $k = 3$, the probability is $0.05^3 = 1.25 \times 10^{-4}$ per observation window. [Inference: real wireless losses are bursty and correlated, so the independence assumption underestimates the true probability of consecutive loss.]

The total reaction time budget for a safety-relevant stop must include detection, decision, actuation, and mechanical stopping:

$$T_{react} = T_{detect} + T_{decide} + T_{actuate} + T_{stop}$$

The distance traveled during $T_{react}$ at speed $v$ is roughly $d \approx v \cdot T_{react}$ plus braking distance, which sets the maximum allowable detection latency for a given speed.

#### Hysteresis and Debouncing

To prevent flapping:

- **Declare failure fast, declare recovery slow.** For example, enter degraded mode after $k=3$ missed messages, but require $m=10$ consecutive good messages (or a stable interval) before restoring full operation.
- Use **hold-off timers** to prevent repeated mode switches.
- Log every transition with timestamps for post-hoc analysis.

#### Layered Supervision

```mermaid
flowchart TD
    A[Physical link status] --> B[Transport connection state]
    B --> C[Middleware liveliness and deadline]
    C --> D[Application sequence and age checks]
    D --> E[Plausibility checks on values]
    E --> F[System health supervisor]
    F --> G{Degradation decision}
    G --> H[Continue normally]
    G --> I[Degraded operation]
    G --> J[Safe state]
```

Each layer detects different faults. A system that supervises only the lowest layer misses stale data. A system that supervises only the highest layer reacts slowly to physical faults.

---

### Degradation Strategies

#### Degradation Ladder

A **degradation ladder** (graceful degradation hierarchy) defines ordered operating modes, each with defined entry conditions, permitted capabilities, and exit conditions.

| Level | Mode | Typical Capabilities | Example Entry Condition |
| --- | --- | --- | --- |
| 0 | Nominal | Full performance and autonomy | All links healthy |
| 1 | Degraded performance | Reduced speed, increased margins, lower update rate | Elevated latency or loss |
| 2 | Degraded capability | Loss of non-essential functions (for example, cloud analytics, remote video) | Non-critical link lost |
| 3 | Autonomous fallback | Local decision making, use of cached maps and plans | Fleet or supervisor link lost |
| 4 | Controlled stop | Decelerate and halt on a defined trajectory | Critical command link lost |
| 5 | Safe state | Brakes engaged, torque disabled (for example, safe torque off), outputs in defined safe values | Detected hazardous fault or failure of the controlled stop |

```mermaid
stateDiagram-v2
    [*] --> Nominal
    Nominal --> DegradedPerformance: latency or loss above threshold
    DegradedPerformance --> Nominal: stable for recovery period
    DegradedPerformance --> DegradedCapability: non-critical link lost
    DegradedCapability --> DegradedPerformance: link restored and verified
    DegradedCapability --> AutonomousFallback: supervisory link lost
    AutonomousFallback --> DegradedCapability: link restored and verified
    AutonomousFallback --> ControlledStop: fallback budget exhausted or critical link lost
    DegradedPerformance --> ControlledStop: critical link lost
    ControlledStop --> SafeState: stop complete or stop failed
    SafeState --> Nominal: operator reset after verification
```

**Key Points**

- Escalation (toward safety) may be automatic and fast. De-escalation (toward nominal) should be slower, verified, and sometimes require operator confirmation.
- The safe state must be reachable using mechanisms independent of the failed communication path.
- Each level should have a bounded duration or a bounded resource budget (battery, position uncertainty) after which the system escalates.

#### Strategy Catalog

##### 1. Fail-Safe Defaults and Safe State

On communication loss, actuators go to a predefined safe output rather than holding the last value.

- Mobile robot: command zero velocity and apply brakes.
- Manipulator: controlled stop then brake engage, or hold position with torque if falling is the hazard.
- Process automation: valve to fail-open or fail-closed depending on the process hazard analysis.
- Gripper: hold (fail-closed) or release depends on whether dropping or crushing is the larger hazard. This must be an explicit design decision, never a default.

> "Safe" is application-specific. A stopped vehicle can itself be hazardous (for example, blocking an intersection or stopping on a ramp).

##### 2. Command Timeout (Dead-Man Pattern)

Velocity or force commands carry an implicit validity window. If no fresh command arrives within the timeout, the actuator interface decays to a safe command.

##### 3. Hold Last Value (With Limits)

Hold-last-value is acceptable for slowly varying, non-hazardous signals for a bounded time, with an explicit staleness flag. It is dangerous for motion commands and safety inputs. Pair it with an expiry.

##### 4. Extrapolation and Prediction

Short gaps may be bridged by extrapolating from a model (dead reckoning for localization, Kalman prediction for tracking, trajectory continuation for teleoperation). Uncertainty grows with gap length, so bound the extrapolation horizon and carry the uncertainty to downstream consumers.

##### 5. Local Autonomy and Edge Fallback

Move time-critical loops on-board.

- Keep safety, collision avoidance, and low-level control local, with no dependency on network round trips.
- Cache maps, plans, and parameters locally.
- Allow the robot to complete or safely abort its current task without the supervisor.
- Use the cloud or fleet manager for optimization and monitoring rather than for real-time control.

##### 6. Redundancy

| Type | Description | Example |
| --- | --- | --- |
| Link redundancy | Multiple physical paths | Ring topologies with media redundancy protocols (MRP, DLR), EtherCAT cable redundancy, dual-homed NICs |
| Network redundancy | Seamless duplicate transmission | PRP (parallel redundancy, zero recovery time), HSR (ring-based, zero recovery time) |
| Technology diversity | Different media | Wi-Fi plus cellular, or wired plus wireless |
| Node redundancy | Hot or warm standby | Redundant controllers, duplicated sensors |
| Voting redundancy | Two-out-of-three comparison | Triple-redundant sensors with majority voting |
| Data redundancy | Multiple copies or coding | Forward error correction, duplicated messages |

Redundancy protocol recovery times differ substantially. Rapid Spanning Tree style protocols typically recover in the range of milliseconds to seconds, MRP-class ring protocols are designed for recovery in the range of tens to hundreds of milliseconds, and PRP/HSR provide zero-time recovery by sending frames on both paths. [Unverified: exact figures depend on topology, configuration, and implementation, so consult your vendor.]

**Common-cause failures:** redundant links sharing the same cable tray, power supply, switch, or software stack can fail together. Redundancy only helps if the failure modes are independent.

##### 7. Retransmission, Buffering, and Store-and-Forward

- **Retransmission** (reliable transports, ARQ) recovers lost data at the cost of latency. For control data, late data is often worse than lost data, so prefer best-effort with the latest value.
- **Store-and-forward** buffers telemetry and logs during outages and uploads on reconnection. Bound the buffer, define overflow policy (drop oldest, drop newest, downsample), and prioritize critical data.
- **Idempotent commands and deduplication** make retries safe, using unique command IDs.

##### 8. Rate Adaptation and Load Shedding

- Reduce publish rates, image resolution, or point-cloud density when bandwidth drops.
- Prioritize traffic classes: safety and control above state telemetry, above diagnostics, above bulk data.
- Apply back-pressure instead of unbounded queuing. Use bounded queues with explicit drop policies.
- Use QoS marking (DSCP) and traffic shaping to protect critical flows.

##### 9. Reduced Operating Envelope

Link quality degradation maps to a reduced speed or force envelope, for example:

$$v_{max}(q) = v_{nom} \cdot \min\left(1, \frac{q - q_{min}}{q_{ok} - q_{min}}\right)$$

where $q$ is a link quality metric, $q_{min}$ is the quality at which the robot must stop, and $q_{ok}$ is the quality above which full speed is permitted. This is an illustrative design pattern, not a standardized formula.

##### 10. Graceful Teleoperation Degradation

Remote operation is sensitive to latency and loss. Strategies include:

- Switch from direct teleoperation to supervisory control (the operator sets goals, the robot executes locally).
- Add predictive displays and shared autonomy (obstacle avoidance remains local).
- Reduce speed proportionally to measured round-trip time.
- Trigger a controlled stop when latency exceeds a bound, and require operator re-engagement.

##### 11. Fleet and Multi-Robot Degradation

- **Conservative conflict resolution** when coordination is lost: robots stop or yield at predefined waiting points, use reserved zones, or fall back to deterministic right-of-way rules.
- **Last-known-reservation semantics:** treat reserved resources (corridors, charging stations) as still held for a lease period, then release after expiry.
- **Partition tolerance:** decide whether each partition continues independently (availability) or halts (consistency). Shared resources such as a single-lane corridor usually require conservative behavior.

##### 12. Graceful Handling of Sensor and Perception Dependencies

When a networked sensor is lost, fall back to alternate sensors, reduce speed according to the remaining sensing coverage, or halt if minimum required coverage is not available. Track sensor data quality as an explicit signal propagated into planning.

---

### Architecture Patterns

#### Supervisor / Watchdog Architecture

A **health supervisor** (system monitor) aggregates liveness and quality signals, runs the degradation state machine, and issues mode commands. A **hardware watchdog** or independent safety controller provides a final backstop that does not depend on the main software stack.

```mermaid
flowchart LR
    subgraph Inputs
      L1[Link status monitors]
      L2[Middleware liveliness events]
      L3[Message age and sequence checks]
      L4[Plausibility checks]
    end
    L1 --> S[Health supervisor]
    L2 --> S
    L3 --> S
    L4 --> S
    S --> M[Mode manager state machine]
    M --> P[Planner and behaviors]
    M --> C[Command gate]
    P --> C
    C --> A[Actuator interface]
    W[Independent safety controller or hardware watchdog] --> A
    S -. heartbeat .-> W
```

**Command gate:** a single component sits between all command sources and the actuators, enforcing the current mode's allowed commands, limits, and timeouts. It prevents scattered, inconsistent handling across many nodes.

#### Safety Channel Separation (Black Channel Principle)

In functional safety communication, the **black channel** approach treats the underlying transport as untrusted and adds end-to-end safety measures at the endpoints. Typical elements include sequence numbers, timeouts, connection IDs (authenticity), and strong CRCs, so the safety layer detects corruption, loss, delay, repetition, reordering, insertion, and masquerade regardless of what the standard network does. Industrial safety protocols such as PROFIsafe, CIP Safety, and FSoE (Fail Safe over EtherCAT) follow this principle. [Unverified: specific residual-error and certification claims are protocol- and version-specific, so consult the relevant specification and your assessor.]

#### Dual-Path Control and Safety

Keep the safety function (for example, safety-rated emergency stop, speed and separation monitoring) on a dedicated, independently certified path. The general-purpose network and application stack can then fail without compromising safe stopping.

#### Message Design for Resilience

Include in every critical message:

| Field | Purpose |
| --- | --- |
| Sequence number | Detect loss, duplication, reordering |
| Timestamp or age | Detect staleness |
| Source ID and incarnation or epoch number | Detect restarted or impersonated sources |
| Validity / quality flag | Propagate sensor and data quality |
| Integrity code (CRC or MAC) | Detect corruption (and tampering with MAC) |
| Command ID | Idempotency and deduplication |

---

### Middleware-Level Mechanisms (DDS / ROS 2)

DDS defines QoS policies that map directly onto failure handling.

| QoS Policy | Role in Failure Handling |
| --- | --- |
| Reliability (`RELIABLE` / `BEST_EFFORT`) | Retransmit vs. latest-value-wins. Control streams commonly use best-effort with small history. |
| Durability (`VOLATILE` / `TRANSIENT_LOCAL`) | Late joiners and restarted nodes receive last state (useful for configuration and state topics). |
| History / Depth | Bounds queued samples, which controls memory growth and stale backlog. |
| Deadline | Notifies if expected update period is exceeded (publisher and subscriber sides). |
| Lifespan | Samples expire after a duration, preventing delivery of stale data. |
| Liveliness (`AUTOMATIC` / `MANUAL_BY_TOPIC`) with lease duration | Detects publisher failure. Manual variants require the application to assert liveliness, which catches frozen application threads. |
| Resource limits | Bounds memory under overload. |

QoS compatibility follows a **requested versus offered** rule: a subscriber requesting stronger guarantees than a publisher offers does not match (for example, a `RELIABLE` subscription does not match a `BEST_EFFORT` publisher). Mismatches generate events and can silently produce "no data" if unmonitored.

#### Example: ROS 2 Command Watchdog with Command Gate

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, ReliabilityPolicy, HistoryPolicy
from geometry_msgs.msg import Twist


class CommandGate(Node):
    """Forwards velocity commands only while they are fresh.

    On timeout, publishes zero velocity (safe command) at a fixed rate.
    Note: this is an application-level mitigation, not a certified safety function.
    """

    def __init__(self):
        super().__init__("command_gate")
        self.declare_parameter("timeout_s", 0.3)
        self.declare_parameter("out_rate_hz", 50.0)
        self.declare_parameter("max_linear", 1.0)

        qos = QoSProfile(
            reliability=ReliabilityPolicy.BEST_EFFORT,
            history=HistoryPolicy.KEEP_LAST,
            depth=1,
        )
        self.sub = self.create_subscription(Twist, "cmd_vel_in", self.on_cmd, qos)
        self.pub = self.create_publisher(Twist, "cmd_vel_out", qos)

        self.last_cmd = Twist()
        self.last_rx = None  # monotonic time of last command
        rate = self.get_parameter("out_rate_hz").value
        self.create_timer(1.0 / rate, self.tick)
        self.in_timeout = True

    def on_cmd(self, msg: Twist):
        self.last_cmd = msg
        self.last_rx = self.get_clock().now()

    def tick(self):
        timeout = self.get_parameter("timeout_s").value
        max_lin = self.get_parameter("max_linear").value
        out = Twist()  # zero velocity by default (safe command)

        if self.last_rx is not None:
            age = (self.get_clock().now() - self.last_rx).nanoseconds * 1e-9
            if age <= timeout:
                out = self.last_cmd
                out.linear.x = max(-max_lin, min(max_lin, out.linear.x))
                if self.in_timeout:
                    self.get_logger().info("command stream recovered")
                    self.in_timeout = False
            else:
                if not self.in_timeout:
                    self.get_logger().warn(f"command timeout ({age:.2f}s), commanding stop")
                    self.in_timeout = True
        self.pub.publish(out)


def main():
    rclpy.init()
    rclpy.spin(CommandGate())


if __name__ == "__main__":
    main()
```

**Output** (when the upstream stops publishing)



```
[WARN] [command_gate]: command timeout (0.31s), commanding stop
[INFO] [command_gate]: command stream recovered
```

The gate publishes at a fixed rate regardless of input, so downstream consumers always observe a continuous stream whose content decays to zero. A Python node in a general-purpose OS has no hard real-time guarantee, so safety-relevant versions belong on a real-time or dedicated safety controller.

#### Example: DDS Deadline and Liveliness Event Handling in rclpy

```python
import rclpy
from rclpy.node import Node
from rclpy.duration import Duration
from rclpy.qos import QoSProfile, ReliabilityPolicy, LivelinessPolicy
from rclpy.qos_event import SubscriptionEventCallbacks
from std_msgs.msg import String


class Monitor(Node):
    def __init__(self):
        super().__init__("link_monitor")
        qos = QoSProfile(
            depth=1,
            reliability=ReliabilityPolicy.BEST_EFFORT,
            deadline=Duration(seconds=0, nanoseconds=200_000_000),   # expect data every 200 ms
            liveliness=LivelinessPolicy.AUTOMATIC,
            liveliness_lease_duration=Duration(seconds=1),
        )
        callbacks = SubscriptionEventCallbacks(
            deadline=self.on_deadline_missed,
            liveliness=self.on_liveliness_changed,
        )
        self.create_subscription(String, "status", self.on_msg, qos, event_callbacks=callbacks)

    def on_msg(self, msg):
        pass

    def on_deadline_missed(self, event):
        self.get_logger().warn(f"deadline missed, total_count={event.total_count}")

    def on_liveliness_changed(self, event):
        self.get_logger().warn(
            f"liveliness changed: alive={event.alive_count} not_alive={event.not_alive_count}"
        )


def main():
    rclpy.init()
    rclpy.spin(Monitor())


if __name__ == "__main__":
    main()
```

Module paths and event-callback APIs differ across ROS 2 distributions (in newer releases `rclpy.qos_event` has been moved or renamed), so verify the import path for your release. Support for specific QoS events also depends on the RMW implementation.

---

### Practical Implementation Examples

#### Example: Hysteretic Link Quality State Machine

```python
import time
from enum import IntEnum


class Mode(IntEnum):
    NOMINAL = 0
    DEGRADED = 1
    AUTONOMOUS = 2
    STOPPED = 3


class LinkSupervisor:
    def __init__(self, period_s=0.1, fail_k=3, recover_m=20, stop_after_s=5.0):
        self.period = period_s
        self.fail_k = fail_k          # consecutive misses to degrade
        self.recover_m = recover_m    # consecutive hits to upgrade
        self.stop_after = stop_after_s
        self.misses = 0
        self.hits = 0
        self.mode = Mode.NOMINAL
        self.t_degraded = None
        self.last_seq = None

    def on_message(self, seq: int):
        # sequence check detects gaps (loss) but not staleness by itself
        if self.last_seq is not None and seq != self.last_seq + 1:
            gap = seq - self.last_seq - 1
            print(f"loss detected: {gap} message(s) missing")
        self.last_seq = seq
        self.misses = 0
        self.hits += 1

    def on_tick(self, got_message_this_period: bool):
        if not got_message_this_period:
            self.misses += 1
            self.hits = 0
        now = time.monotonic()

        if self.mode == Mode.NOMINAL and self.misses >= self.fail_k:
            self.mode, self.t_degraded = Mode.AUTONOMOUS, now
        elif self.mode == Mode.AUTONOMOUS:
            if self.hits >= self.recover_m:
                self.mode, self.t_degraded = Mode.NOMINAL, None
            elif now - self.t_degraded > self.stop_after:
                self.mode = Mode.STOPPED   # latched until operator reset
        # STOPPED exits only via an explicit reset
        return self.mode

    def operator_reset(self):
        if self.mode == Mode.STOPPED and self.hits >= self.recover_m:
            self.mode = Mode.NOMINAL
            self.t_degraded = None
            return True
        return False
```

This implements *fast failure, slow recovery*, a bounded autonomous window, and a latched stop that requires explicit reset.

#### Example: Store-and-Forward Telemetry Buffer with Overflow Policy

```python
from collections import deque
import time


class StoreAndForward:
    def __init__(self, max_items=1000):
        self.q = deque()
        self.max_items = max_items
        self.dropped = 0

    def enqueue(self, item, priority=1):
        # priority 0 = critical (kept), 1 = normal (droppable)
        if len(self.q) >= self.max_items:
            # drop the oldest normal-priority item first
            for i, (p, _, _) in enumerate(self.q):
                if p == 1:
                    del self.q[i]
                    self.dropped += 1
                    break
            else:
                self.q.popleft()   # all critical: drop oldest
                self.dropped += 1
        self.q.append((priority, time.time(), item))

    def flush(self, send):
        sent = 0
        while self.q:
            p, ts, item = self.q[0]
            if not send(item):     # send() returns False if link still down
                break
            self.q.popleft()
            sent += 1
        return sent
```

A production version adds persistence to disk (surviving reboots), batching, rate limiting on reconnect (to avoid saturating a recovering link), and deduplication on the receiving side.

#### Example: Idempotent Command Handling

```python
class CommandExecutor:
    def __init__(self, cache_size=256):
        self.seen = {}      # command_id -> result
        self.order = []
        self.cache_size = cache_size

    def execute(self, command_id: str, action):
        if command_id in self.seen:
            return self.seen[command_id]       # retransmitted command: return cached result
        result = action()
        self.seen[command_id] = result
        self.order.append(command_id)
        if len(self.order) > self.cache_size:
            self.seen.pop(self.order.pop(0), None)
        return result
```

Retries after a timeout can otherwise cause an action (for example "move to station 4" or "dispense") to execute twice.

---

### Failure Mode and Effects Analysis for Communication

A structured **FMEA** (Failure Mode and Effects Analysis) enumerates each communication path, its failure modes, effects, detection, and mitigation.

| Path | Failure Mode | Local Effect | System Effect | Detection | Mitigation | Resulting Mode |
| --- | --- | --- | --- | --- | --- | --- |
| Operator to robot command link | Total loss | No new commands | Robot continues last command | Command watchdog | Zero-velocity decay | Controlled stop |
| Operator to robot command link | Delay above bound | Stale commands | Delayed reaction to obstacles | Message age check, RTT estimate | Speed limiting, local obstacle avoidance | Degraded performance |
| LiDAR to perception | Dropped frames | Gaps in obstacle map | Reduced detection coverage | Frame rate monitor, deadline QoS | Reduce speed, use other sensors | Degraded capability |
| Fleet manager to robot | Partition | No new tasks or route updates | Possible conflicts at shared zones | Lease expiry, heartbeat | Hold at waiting points, finish local task | Autonomous fallback |
| Drive bus (fieldbus) | Cable break | Drive lost | Axis uncontrolled | Working counter, link loss, drive-side watchdog | Drive-side safe torque off or brake, redundancy | Safe state |
| Cloud uplink | Lost | No uploads | None for control | Connection state | Store-and-forward | Degraded capability |
| Time synchronization | Master lost | Clock drift | Timestamp errors, age checks unreliable | Sync status, offset monitor | Holdover with drift bound, fall back to relative age | Degraded performance |

[Inference: the modes and mitigations shown are typical illustrations. Actual severity, detection coverage, and acceptable mitigation depend on the application's hazard analysis.]

---

### Testing and Validation

Failure handling that is never exercised is likely to fail when needed.

#### Fault Injection Techniques

| Technique | Tool or Method | What It Exercises |
| --- | --- | --- |
| Packet loss, delay, jitter, reordering | Linux `tc netem` | Timeouts, retransmission, QoS behavior |
| Bandwidth limits | `tc tbf` or `htb` | Rate adaptation, load shedding |
| Link down | `ip link set <iface> down`, physical unplug, smart switch port control | Link-layer detection, redundancy failover |
| Partition | Firewall rules (`iptables` / `nftables`), VLAN changes | Autonomous fallback, partition behavior |
| Asymmetric failure | One-direction firewall drop | Asymmetry handling |
| Process faults | `kill -STOP` (freeze), `kill -9`, CPU starvation | Stale-but-alive detection, restart recovery |
| Clock faults | Stop or step the time source | Timestamp and age logic |
| Corruption | Bit flips in test harness, malformed messages (fuzzing) | Integrity checks, parser robustness |
| Wireless impairment | RF attenuators, shielded enclosures, interference sources | Roaming and fading behavior |

```bash
# Add 100 ms delay with 20 ms jitter and 5% loss on eth0 (requires root)
sudo tc qdisc add dev eth0 root netem delay 100ms 20ms loss 5%

# Burst-like loss using a correlation parameter
sudo tc qdisc change dev eth0 root netem loss 5% 25%

# Remove the impairment
sudo tc qdisc del dev eth0 root

# Drop traffic in one direction only (asymmetric failure) for a UDP port range
sudo iptables -A INPUT -p udp --dport 7400:7500 -j DROP
sudo iptables -D INPUT -p udp --dport 7400:7500 -j DROP   # undo
```

`tc netem` applies to egress traffic on the interface it is attached to. To impair ingress or both directions, apply it on both ends or use an intermediate bridge. Behavior varies with kernel version.

#### Test Strategy

1. **Unit tests** for supervisors and state machines using simulated clocks and scripted message sequences.
2. **Hardware-in-the-loop** tests with real buses and controllers and injected faults.
3. **System-level scenarios**: unplug mid-motion, power-cycle a switch, roam between access points while moving.
4. **Long-duration soak tests** to expose intermittent faults, memory growth from unbounded queues, and flapping.
5. **Recovery tests**: verify the system returns to nominal correctly (no duplicate commands, no stale state, no latch-up).
6. **Chaos engineering** for fleet and cloud backends: random pod or link failures in staging.

#### Metrics to Track

- Detection latency (measured, per failure class)
- False positive and false negative rates
- Time spent in each degradation level
- Mean time to recover (MTTR)
- Message loss rate, latency percentiles (p50, p99, max), and jitter
- Number of mode transitions per hour (flapping indicator)

For hard timing guarantees, worst-case values (maximum observed and analytically bounded) matter more than averages.

---

### Operational Considerations

- **Observability**: log link state, mode transitions, QoS events, queue drops, and counters with timestamps, and expose them on diagnostics topics or dashboards (for example, ROS 2 `diagnostic_msgs/DiagnosticArray`).
- **Operator communication**: tell operators what mode the system is in and why, using clear indicators (lights, HMI banners, audible alerts).
- **Recovery procedures**: define whether recovery is automatic or requires manual confirmation, and what checks occur before re-enabling motion.
- **State reconciliation after reconnect**: re-synchronize task state, clear stale commands, re-validate position and map consistency, and check that restarted peers have incremented their epoch or session identifiers.
- **Time handling**: use monotonic clocks for timeouts (wall-clock steps from NTP adjustments can falsely trigger or suppress timeouts), and treat synchronized timestamps as valid only while synchronization status is healthy.
- **Configuration management**: keep timeout, threshold, and QoS values in versioned parameters with documented rationale.

---

### Design Guidelines and Anti-Patterns

**Guidelines**

1. **Define the safe state per actuator and per hazard**, and document it.
2. **Supervise data, not just connections**: use sequence counters, ages, and plausibility checks.
3. **Make the actuator side autonomous in failure**: the device that moves should enforce its own timeout, independent of upstream logic.
4. **Use a degradation ladder with hysteresis**: escalate fast, recover slow, and bound every degraded mode in time or resources.
5. **Keep critical loops local**: avoid network round trips in safety and high-rate control loops.
6. **Prefer freshness over completeness for control data** (best-effort, small history, lifespan limits), and completeness over freshness for logs and configuration (reliable, durable).
7. **Bound every queue** and define an overflow policy.
8. **Separate safety channels from general communication**, and apply the black channel principle for safety communication.
9. **Avoid common-cause failures** in redundancy (separate power, routes, switches).
10. **Test faults deliberately**, and re-test after every middleware, firmware, or network change.

**Anti-Patterns**

- Holding the last velocity or torque command indefinitely after link loss.
- Relying on TCP connection state alone as a liveness indicator (half-open connections can persist for a long time under default OS settings).
- Unbounded retry loops or queues that grow until memory is exhausted and amplify congestion.
- Identical timeouts at every layer, which can cause simultaneous reactions and oscillation, so stagger and layer them deliberately.
- Automatic resumption of motion immediately after recovery without verification.
- Using wall-clock time for timeout measurement.
- Treating a fleet or cloud service as a real-time dependency for local safety.
- Redundant links that share a single point of failure.
- Silent QoS mismatches with no monitoring or alarm.
- Mode switching without hysteresis, causing rapid flapping.
- Untested failure paths and recovery code.

---

**Conclusion**

Communication failure is a normal operating condition for robots and automated systems, so architectures must treat detection and degradation as first-class design elements. A robust design combines layered detection (physical, transport, middleware, application, plausibility), a bounded degradation ladder with hysteresis, actuator-side fail-safe behavior, local autonomy for time-critical functions, and redundancy that is genuinely independent. Safety functions run on separate, end-to-end protected channels that do not depend on the failing network. Message design (sequence numbers, ages, epochs, quality flags) and QoS configuration make failures observable and bounded, while systematic fault injection, metrics, and operator-facing diagnostics keep the behavior verified over the system's lifetime.

**Related Topics**

- Functional safety standards and safety-rated communication (ISO 13849, IEC 61508, IEC 62061, ISO 10218, ISO 3691-4)
- Safety protocols: PROFIsafe, CIP Safety, FSoE
- DDS QoS tuning and ROS 2 lifecycle nodes for managed recovery
- Time synchronization (PTP, gPTP) and holdover behavior
- Time-Sensitive Networking (TSN) and deterministic Ethernet
- Redundancy protocols: MRP, DLR, PRP, HSR, RSTP
- Fault tolerance patterns: circuit breakers, bulkheads, leader election, consensus
- Behavior trees and state machines for mode management
- Wireless network engineering for mobile robots (roaming, site surveys, private 5G)
- Teleoperation architectures and latency compensation
- Reliability engineering: FMEA, FTA, MTBF/MTTR modeling
- Chaos engineering and automated fault-injection pipelines