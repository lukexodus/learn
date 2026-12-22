## Handover, Latency and Connection Loss Handling


Mobile robots, drones, AMR/AGV fleets, and teleoperated machines run on wireless links whose quality changes with position, interference, and load. This reference covers three coupled concerns in the design of such systems:

- **Handover:** moving a live connection from one access point or cell to another as the robot moves.
- **Latency:** the delay and delay variation between sensing, communication, and actuation.
- **Connection loss handling:** detecting, containing, and recovering from degraded or absent links without unsafe behavior.

The governing principle is that **the wireless link is an unreliable component, not a guaranteed bus**. Deadline-critical loops and safety functions stay on the robot, and the network carries goals, supervision, and non-critical data.

---

### Scope and Terminology

| Term | Meaning |
| --- | --- |
| **AP / BSS / ESS** | Wi-Fi access point, its coverage cell (Basic Service Set), and a group of APs sharing an SSID (Extended Service Set) |
| **gNB / eNB** | 5G NR / LTE base station |
| **RSSI / RSRP** | Received signal strength (Wi-Fi) / Reference Signal Received Power (cellular) |
| **SNR / SINR** | Signal-to-noise (or interference-plus-noise) ratio |
| **Handover (handoff)** | Transfer of an active connection between cells; **roaming** is the Wi-Fi term for the client-driven version |
| **Break-before-make** | The old link is dropped before the new one is established (hard handover) |
| **Make-before-break** | The new link is established while the old one remains active (soft handover) |
| **Horizontal / vertical handover** | Between cells of the same technology / between different technologies (e.g., Wi-Fi to LTE) |
| **RTT / one-way latency** | Round-trip time / one-direction delay (one-way measurement requires synchronized clocks) |
| **Jitter** | Variation in latency between packets |
| **Age of Information (AoI)** | Time since generation of the newest data received: $\Delta(t)=t-u(t)$, where $u(t)$ is the generation timestamp of the latest received update |
| **Heartbeat / watchdog** | Periodic liveness message / a timer that triggers an action when the heartbeat stops |
| **Fail-safe state** | A pre-defined behavior (stop, hold, return) entered on loss of a required resource |

---

### Failure Modes and Their Signatures

| Failure mode | Typical cause | Observable signature | Primary mitigation |
| --- | --- | --- | --- |
| Handover gap | Scan, authentication, reassociation, cell switch | Short total blackout (tens of ms to seconds) | Fast roaming, make-before-break, pre-authentication |
| Ping-pong roaming | Poor hysteresis near cell boundary | Repeated reassociations, throughput collapse | Hysteresis, time-to-trigger, dwell timers |
| Sticky client | Client holds weak AP | Low rate, high retries, high latency | Roam thresholds, band steering, 802.11k/v |
| Latency spike | Contention, retries, bufferbloat, power save | Tail latency (p99) far above median | QoS, queue management, disable power save |
| Burst packet loss | Interference, fading, obstruction | Consecutive losses | Redundancy, FEC, loss-tolerant protocols |
| Link blackout | Dead zone, DFS channel move, AP failure | Total silence | Detection, fail-safe action, store-and-forward |
| Half-open connection | Peer vanished without FIN/RST | Socket looks alive but never delivers | Application heartbeats, TCP user timeout |
| Partition | Backhaul or controller failure | Robot reaches AP but not the backend | End-to-end (not just radio-level) liveness |
| Asymmetric loss | Uplink and downlink differ | Commands arrive but telemetry does not (or vice versa) | Bidirectional liveness checks |

---

### Handover

#### Wi-Fi Roaming (802.11)

In Wi-Fi, **the client decides when to roam**. The infrastructure can only advise.

**Phases of a roam**

1. **Detect:** the client decides the current AP is inadequate (RSSI, SNR, retry rate, missed beacons).
2. **Scan:** the client discovers candidate APs by probing channels (active) or listening (passive). Scanning takes the radio off the serving channel, which causes packet loss on that link.
3. **Authenticate and reassociate:** exchange 802.11 authentication and (re)association frames. With WPA2/WPA3-Enterprise (802.1X), a full authentication can add hundreds of milliseconds or more.
4. **Recover upper layers:** ARP/neighbor refresh, DHCP (if the subnet changes), TCP/TLS/VPN/middleware recovery.

$$T_{roam}=T_{detect}+T_{scan}+T_{auth}+T_{reassoc}+T_{upper}$$

Unoptimized roams are commonly reported in the range of hundreds of milliseconds to several seconds. Optimized roams with fast transition are commonly reported at tens of milliseconds. Actual values vary by vendor, driver, security mode, and channel plan, so measure on the target hardware.

**Roaming accelerators**

| Mechanism | Standard | Effect |
| --- | --- | --- |
| Fast BSS Transition (FT) | 802.11r | Key hierarchy pre-derived so the roam needs only a 2-message reassociation exchange; avoids a full 802.1X exchange |
| Neighbor reports | 802.11k | AP tells the client which APs and channels are nearby, shrinking the scan list |
| BSS Transition Management | 802.11v | AP can suggest or request that the client move to a better AP |
| PMK caching / OKC | WPA2 (vendor-supported) | Reuse of prior key material to skip full 802.1X |
| Multi-Link Operation (MLO) | 802.11be (Wi-Fi 7) | Multiple simultaneous links on different bands, enabling link switching or duplication [availability and behavior vary by product] |

**Client tuning levers**: scan frequency list (limit to the channels actually deployed), background scan interval and signal thresholds, minimum acceptable RSSI, roam hysteresis (the new AP must be better by a margin, e.g., 8–10 dB), and a dwell timer after each roam.

#### Cellular (LTE and 5G NR)

In cellular systems, **the network decides**, based on UE measurement reports.

**Measurement event A3** (neighbor becomes offset-better than serving) is the classic trigger:

$$M_n+O_n-Hys>M_s+O_s+Off$$

where $M_n$ and $M_s$ are the neighbor and serving cell measurements (RSRP or RSRQ), $O$ terms are cell-specific offsets, $Hys$ is hysteresis, and $Off$ is the event offset. The condition must hold continuously for the **time-to-trigger (TTT)** before a report is sent.

**Worked example.** Serving RSRP = −95 dBm, neighbor = −90 dBm, $Off$ = 3 dB, $Hys$ = 1 dB, offsets zero:

$$-90-1=-91>-95+3=-92$$

The condition is true by 1 dB. If it holds for the configured TTT (e.g., 160 ms), the UE reports and the network may command a handover.

**Handover flow (simplified)**: measurement report → target admission → handover command → UE detaches from source and synchronizes with target → path switch → source release.

**Handover failure categories** (used in mobility robustness optimization): too late (radio link failure before the command), too early (target link fails shortly after), and wrong cell.

**Radio Link Failure (RLF)**: after consecutive out-of-sync indications, a timer (T310) starts. If it expires without recovery, RLF is declared and the UE attempts RRC re-establishment. Failure leads to idle mode and full reconnection, a much longer outage than a normal handover.

**5G NR enhancements (3GPP Release 16 onward)**

- **Conditional Handover (CHO):** the network pre-configures one or more candidate targets with execution conditions, and the UE executes autonomously when a condition is met. This reduces failures caused by late or lost handover commands.
- **Dual Active Protocol Stack (DAPS) handover:** the UE keeps the source link active while attaching to the target, targeting near-zero user-plane interruption (make-before-break).
- **Dual connectivity and packet duplication:** the same PDCP packets are sent over two cells or carriers for reliability.

Typical LTE handover interruption is on the order of tens of milliseconds, and DAPS targets ~0 ms. Field results depend on deployment and device support.

#### Vertical Handover and Multipath

Robots with both Wi-Fi and cellular radios can survive a dead zone on one technology.

| Technique | Layer | Behavior |
| --- | --- | --- |
| **Multipath TCP (MPTCP)** | Transport | One logical connection over multiple paths; subflows added or removed as links change |
| **QUIC connection migration** | Transport | Connection survives IP/port change via connection IDs |
| **VPN with roaming endpoints** (e.g., WireGuard, MOBIKE for IPsec) | Network | Tunnel endpoint updates when the underlying address changes; the inner IP stays stable |
| **Application-level multi-link** (bonding, duplication) | Application | Critical messages sent on both links, deduplicated by sequence number |
| **Mobile IP / mobility anchor** | Network | Home agent or anchor tunnels traffic to the current attachment point |

For duplicated traffic, receivers deduplicate on `(sender_id, sequence_number)`. Duplicating only small, critical messages (heartbeats, stop commands) is cheap and avoids doubling video bandwidth.

#### IP and Session Continuity

- **Same subnet/VLAN roam (Layer 2):** the IP address is retained. Active sessions survive if the outage is short, although TCP may need time to recover from backed-off retransmission timers.
- **Different subnet (Layer 3 roam):** the IP changes unless a tunnel or mobility anchor hides the move. Without one, all TCP sessions break and discovery must restart.
- **Design guidance:** for a robot work area, use a single Layer 2 roaming domain (or controller-based tunneling) so that handover does not change the robot's address. Verify that multicast and IGMP snooping behave correctly after a roam.
- **After every roam**, run a path verification (gateway ping plus an application heartbeat) rather than trusting the link-layer "connected" event.

#### Handover Cost Model

The robot is effectively blind to remote supervision during the gap. Distance traveled during an outage of length $t_h$ at speed $v$:

$$d=v\cdot t_h$$

| Speed | Handover gap | Distance traveled |
| --- | --- | --- |
| 1.5 m/s | 50 ms | 0.075 m |
| 1.5 m/s | 300 ms | 0.45 m |
| 1.5 m/s | 4 s (RLF/reconnect) | 6.0 m |

If a design requires remote intervention within a given distance, the handover and recovery time must be a bounded, measured quantity. Otherwise the robot must be autonomous across the gap.

#### Predictive and Map-Aware Handover

Because a robot knows its own pose and path, handover can be planned instead of purely reactive:

- Build a **radio map** (RSSI/SNR/latency per map cell) from a site survey and ongoing robot telemetry.
- Trigger a **proactive roam** at known cell boundaries (e.g., via `wpa_cli roam <bssid>`) before signal degrades.
- **Pre-warm** the target: pre-authenticate (FT or PMK cache) and warm neighbor caches.
- **Slow down** or pause time-critical remote operations in known weak zones.
- Feed coverage quality into the **costmap** so path planners prefer connected corridors for tasks that need the link.

#### Mesh and MANET Alternatives

In mesh networks (802.11s, or proprietary mobile ad hoc networks), the robot attaches to a mesh node while path selection among nodes is re-computed by a routing protocol (e.g., HWMP in 802.11s). Handover becomes route re-convergence, so convergence time and per-hop latency growth are the key metrics.

---

### Latency

#### Latency Budget Decomposition

$$L_{e2e}=L_{sense}+L_{proc}+L_{ser}+L_{queue}+L_{access}+L_{retx}+L_{prop}+L_{backhaul}+L_{app}+L_{act}$$

| Term | Meaning |
| --- | --- |
| $L_{sense}$ | Sensor capture and driver latency (e.g., camera exposure plus encoding) |
| $L_{proc}$ | Compute (perception, planning, encoding) |
| $L_{ser}$ | Serialization: packet bits divided by link rate |
| $L_{queue}$ | Waiting in buffers (device, driver, AP, router) |
| $L_{access}$ | Medium access (Wi-Fi contention/backoff, cellular scheduling request and grant) |
| $L_{retx}$ | Link-layer and transport retransmissions |
| $L_{prop}$ | Propagation (small locally, significant over WAN) |
| $L_{backhaul}$ | Wired network, VPN, edge/cloud hops |
| $L_{app}$ | Middleware and application serialization, callbacks |
| $L_{act}$ | Actuator command latency |

**Two quantities matter beyond the mean:**

- **Tail latency (p95, p99, p99.9):** control and safety are limited by the worst case, not the average.
- **Age of Information:** for state estimation and teleoperation, freshness of the newest message matters more than throughput.

**Serialization example (cell-edge effect).** A 100 kB video frame is 800 kbit. At 6.5 Mbit/s: $800{,}000/6.5\times10^{6}\approx123$ ms. At 130 Mbit/s: ~6 ms. Rate adaptation at the cell edge therefore turns an acceptable link into a high-latency one.

**Bufferbloat example.** A 1 MB buffer draining at 20 Mbit/s adds $8\text{ Mbit}/20\text{ Mbit/s}=0.4$ s of queueing delay when full.

#### Sources and Mitigations

**Wi-Fi**

| Source | Mitigation |
| --- | --- |
| Client power-save mode (radio sleeps between beacons) | Disable power save on robot clients |
| Contention from many clients | Channel planning, fewer SSIDs, band steering, dedicated robot SSID/channel |
| Low-rate multicast/broadcast frames | Avoid multicast-heavy discovery; use unicast discovery |
| Retries from interference | Site survey, DFS-aware channel plan, higher RSSI/SNR at cell edge |
| Coarse queues in AP/driver | Enable queue management (e.g., fq_codel/airtime fairness where supported) |
| Unprioritized traffic | WMM access categories with DSCP marking (control in AC_VO/AC_VI, bulk in AC_BE/AC_BK) |
| Wi-Fi 6/6E/7 features | OFDMA and Target Wake Time for scheduling; MLO for redundancy [benefits depend on client and AP support] |

**Cellular (private 5G or public)**

| Source | Mitigation |
| --- | --- |
| Scheduling request and grant delay on uplink | Configured grant (grant-free) transmission for periodic traffic |
| TDD frame pattern | Choose a pattern favoring uplink for sensor-heavy robots |
| HARQ retransmissions | Robust MCS selection, URLLC profiles |
| Distance to the core network | Multi-access edge computing (MEC), local user plane function |
| Mixed traffic on one bearer | Dedicated QoS flows (5QI) and network slicing |

The 3GPP URLLC design target is on the order of 1 ms user-plane latency with very high reliability. Real deployments often see 10–30 ms end to end or more, depending on configuration and core placement [Unverified for any specific deployment; measure on site].

**Transport and middleware**

| Source | Mitigation |
| --- | --- |
| TCP head-of-line blocking | Use UDP, QUIC, or per-stream isolation for time-critical data |
| TCP retransmission backoff after an outage | Bound with `TCP_USER_TIMEOUT`; prefer connectionless control traffic |
| Nagle's algorithm | Set `TCP_NODELAY` on small control messages |
| Reliable delivery of stale data | Use best-effort, keep-last-1 for streams where only the newest sample matters |
| DDS/ROS 2 discovery over Wi-Fi (multicast) | Unicast discovery (e.g., Fast DDS Discovery Server), or a bridge designed for lossy links such as Zenoh |
| Large messages (images, point clouds) | Compress, downsample, or send via a video/stream protocol |

**ROS 2 QoS policies relevant to latency** (DDS-based):

- **Reliability:** `RELIABLE` retransmits (adds latency under loss); `BEST_EFFORT` does not.
- **History / depth:** `KEEP_LAST` with depth 1 gives latest-wins semantics.
- **Deadline:** maximum expected interval between samples; a missed-deadline event can be raised.
- **Lifespan:** samples older than this are discarded.
- **Liveliness (with lease duration):** detects that a publisher stopped asserting liveness.

#### Latency Budgets by Function

The following are common engineering rules of thumb [Inference]. Real requirements depend on speed, safety case, and operator factors.

| Function | Typical tolerable latency | Where it should run |
| --- | --- | --- |
| Servo and torque loops | ≤ 1 ms, deterministic | On the robot (wired, local) |
| Obstacle avoidance and local control | 10–50 ms | On the robot |
| Velocity commands from an edge planner | 20–100 ms | Edge, with local fallback |
| Teleoperation video (glass-to-glass) | ~100–250 ms comfortable; degrades beyond ~300–400 ms | Operator station plus local assist |
| Fleet task orders | Hundreds of ms to seconds | Fleet manager |
| Telemetry, logs, maps | Seconds to minutes (buffered) | Cloud/edge |
| Safety stop signal | Defined by the safety case | Dedicated safety channel or local sensing |

#### Latency-Compensating Techniques

- **Timestamp everything** with a synchronized clock (PTP or chrony) so one-way latency and age can be computed.
- **Command expiry (deadman):** every motion command carries a valid-until time or is valid only until the next expected message. If the next one does not arrive in time, the robot stops or decelerates.
- **Latest-wins queues:** drop stale samples instead of draining a backlog.
- **Rate limiting and priority queues:** control messages preempt bulk telemetry.
- **Local autonomy:** send goals ("go to waypoint") instead of velocities when the link is slow.
- **Predictive display and state estimation:** dead reckoning or a Smith predictor to hide delay from the operator.
- **Latency-dependent speed governor:** reduce speed as measured RTT grows (derived below).
- **Wave variables or passivity-based control** for bilateral (haptic) teleoperation under time delay.
- **Adaptive media bitrate:** reduce resolution or frame rate before the link saturates.

#### Worked Example: Latency-Dependent Speed Governor

A robot must be able to stop within the clear distance $d$ it can verify. If commands or supervision experience total delay $T$ (round-trip plus processing margin) and the robot decelerates at $a$, the distance traveled before and during braking is:

$$vT+\frac{v^2}{2a}\le d$$

Solving the quadratic for the maximum safe speed:

$$v_{max}=a\left(-T+\sqrt{T^2+\frac{2d}{a}}\right)$$

```python
import math

def v_limit(a: float, T: float, d: float) -> float:
    """Max speed [m/s] so that v*T + v^2/(2a) <= d.
    a: deceleration [m/s^2], T: delay [s], d: clear distance [m]."""
    return a * (-T + math.sqrt(T * T + 2.0 * d / a))

for T in (0.1, 0.25, 0.5, 1.0, 2.0):
    print(f"T={T:4.2f}s  v_max={v_limit(0.8, T, 3.0):.2f} m/s")
```

**Output** (a = 0.8 m/s², d = 3.0 m):



```
T=0.10s  v_max=2.11 m/s
T=0.25s  v_max=2.00 m/s
T=0.50s  v_max=1.83 m/s
T=1.00s  v_max=1.53 m/s
T=2.00s  v_max=1.11 m/s
```

Check for T = 0.25 s: $2.0\times0.25+\frac{2.0^2}{1.6}=0.5+2.5=3.0$ m. ✓

---

### Connection Loss Handling

#### Detection

Link-layer "associated" status does not prove that the application path works. Use layered detection:

| Layer | Signal | Notes |
| --- | --- | --- |
| Radio | RSSI, SNR, retry rate, MCS/bitrate, missed beacons | Early warning, noisy, not sufficient |
| Network | Gateway ping, ARP, route reachability | Detects backhaul or DHCP problems |
| Transport | TCP keepalive, `TCP_USER_TIMEOUT`, QUIC idle timeout | Detects half-open sockets |
| Application | Bidirectional heartbeats with sequence numbers | The authoritative check |
| Middleware | DDS liveliness lease, MQTT keepalive, gRPC keepalive | Built-in but verify configured values |

**Heartbeat sizing.** With heartbeat interval $T_h$ and a declared-loss threshold of $N$ consecutive misses:

$$T_{detect}\approx N\cdot T_h,\qquad P_{fp}\approx p^{N}$$

where $p$ is the per-message loss probability (assuming independent losses). For $p=0.1$ and $N=3$: $P_{fp}\approx10^{-3}$ with $T_h=100$ ms giving a 300 ms detection time. For $N=5$: $P_{fp}\approx10^{-5}$ at 500 ms. Real losses are bursty, so independence is optimistic and the true false-positive rate is higher. Validate with field traces.

**Avoid flapping:** use asymmetric thresholds (declare loss quickly, declare recovery only after a stable period), and apply hysteresis to quality-based states.

**Run the watchdog independently of what it monitors**, ideally in a separate process or on a separate microcontroller, so a hung application cannot disable its own watchdog.

#### Link State Machine

```mermaid
stateDiagram-v2
    [*] --> LOST
    LOST --> RECOVERING: heartbeat received
    RECOVERING --> CONNECTED: stable for hold time
    RECOVERING --> LOST: heartbeat gap exceeds timeout
    CONNECTED --> DEGRADED: RTT or loss above threshold
    DEGRADED --> CONNECTED: metrics below recovery threshold
    CONNECTED --> LOST: heartbeat timeout
    DEGRADED --> LOST: heartbeat timeout
    LOST --> FAILSAFE: loss duration exceeds failsafe time
    FAILSAFE --> RECOVERING: heartbeat received and operator acknowledges
```

#### Handover Decision Flow

```mermaid
flowchart TD
    A["Monitor RSSI, SNR, retries, RTT"] --> B{"Below roam threshold?"}
    B -- No --> A
    B -- Yes --> C["Use neighbor report or scan limited channels"]
    C --> D{"Candidate better by margin and hysteresis?"}
    D -- No --> A
    D -- Yes --> E["Pre-authenticate with FT or PMK cache"]
    E --> F["Reassociate to target AP"]
    F --> G{"Association succeeded?"}
    G -- Yes --> H["Verify path: gateway ping and app heartbeat"]
    G -- No --> I["Back off and try next candidate"]
    I --> C
    H --> J["Start dwell timer"]
    J --> A
```

#### Degradation Ladder and Fail-Safe Actions

Respond proportionally rather than jumping between "fine" and "emergency stop":

| Level | Condition | Typical response |
| --- | --- | --- |
| 0 Normal | Metrics healthy | Full speed and features |
| 1 Degraded | High RTT/jitter or moderate loss | Reduce speed (governor), lower video bitrate, prefer goal-level commands |
| 2 Lost, short | Heartbeat timeout | Stop remote-commanded motion (controlled stop or hold); continue autonomous tasks if they are safe |
| 3 Lost, extended | Loss exceeds failsafe time | Execute failsafe: stay stopped, move to a safe waypoint, retrace breadcrumb path to last good coverage, or return to home/dock |
| 4 Recovering | Link back, not yet trusted | Hold; require a stable period and, for teleoperation, operator acknowledgement before resuming |

Typical failsafe options by platform:

- **Ground AMR/AGV:** controlled stop, hold, or continue the already-released route to a safe node, then stop.
- **Drone:** loiter, return-to-launch, or land. In PX4, for example, data-link-loss behavior is configured by parameters (names such as `NAV_DLL_ACT` and `COM_DL_LOSS_T` appear in older versions; parameter names and semantics vary by firmware version, so check the version in use).
- **Manipulator:** finish or abort the current motion according to a pre-validated safe-retreat policy, then hold with brakes engaged.

**Never replay queued motion commands after reconnect.** Commands issued before the outage are stale relative to the robot's current state.

#### Safety Considerations

- Do not make a general-purpose Wi-Fi/5G link part of a safety function unless it is implemented with a **safety communication protocol**. The **black channel** principle (e.g., PROFIsafe, CIP Safety, FSoE; IEC 61784-3) treats the transport as untrusted and detects corruption, delay, loss, repetition, and misordering end to end with sequence numbers, timeouts, and CRCs.
- Wireless emergency stops use dedicated safety-rated radios with cyclic heartbeats, and loss of heartbeat triggers the safe state.
- Application-level watchdogs (such as the ROS 2 example below) improve availability and behavior but are not substitutes for a safety-rated controller and a documented safety case (e.g., per ISO 13849 / IEC 61508, and applicable vehicle or robot standards such as ISO 3691-4 or ANSI/RIA R15.08).
- Every failsafe action must itself be safe at the robot's current speed, load, and environment (e.g., "stop immediately" may be unsafe for a heavy payload on a slope, so use a controlled deceleration).

#### Recovery and Resynchronization

**Reconnect with exponential backoff and jitter** to avoid synchronized reconnect storms when a whole fleet loses an AP at once:

$$delay_n=\text{rand}\left(0,\min\left(cap,\ base\cdot2^{n}\right)\right)$$

```python
import random

def backoff_delays(base=0.5, cap=30.0):
    n = 0
    while True:
        yield random.uniform(0, min(cap, base * 2 ** n))   # "full jitter"
        n += 1
```

**State resynchronization after reconnect**

1. Exchange current state (pose, task, mission ID, last acknowledged sequence number).
2. Re-establish ownership (see leases below).
3. Replay only **idempotent, still-valid** items. Mission-level orders may be resent, and raw velocity commands may not.
4. Upload buffered telemetry in priority order (events and faults first, bulk logs later), rate-limited so recovery does not saturate the link.

**Store-and-forward telemetry:** use a bounded buffer (ring buffer, ideally disk-backed), assign priorities, and define a drop policy (drop oldest low-priority first). Record sequence numbers so gaps are visible downstream.

**Command semantics for resilience**

- Use **sequence numbers** and **idempotent** commands ("go to node 17, order 4021" rather than "move forward 1 m").
- Acknowledge at the level that matters (command received vs. executed vs. completed).
- Prefer **absolute targets** over relative increments.

**MQTT features useful for robots** (MQTT is a common publish/subscribe transport for fleets):

- **Keepalive:** the broker disconnects a client that sends nothing for 1.5× the keepalive interval.
- **Last Will and Testament (LWT):** the broker publishes a "connection broken" message if the client vanishes ungracefully.
- **Persistent session** (`clean_session=False` in MQTT 3.1.1, or clean start false with a session expiry in MQTT 5): queued QoS 1/2 messages are delivered after reconnect.
- **QoS 0/1/2:** at most once / at least once / exactly once. Use QoS 0 for high-rate disposable data and QoS 1 for events.
- **Retained messages:** hold the latest state for late joiners.

#### Fleet-Level Handling

- **Offline detection:** the fleet manager marks a robot offline after missing heartbeats and publishes this state to schedulers and operators.
- **Leases for task ownership:** a task is owned by a robot only for a renewable lease period. If the lease expires, the task may be reassigned. The robot must stop acting on an expired lease, which prevents two robots working the same task.
- **Standards-based behavior:** the VDA 5050 AGV interface (MQTT-based) defines a connection topic with states such as `ONLINE`, `OFFLINE`, and `CONNECTIONBROKEN`, and a robot continues the already-released portion of its order while the master control handles the offline state. Consult the specification version in use for exact semantics.
- **Traffic management under loss:** a robot that cannot report its position still occupies space. Reservation systems should treat its last known zone as blocked until it reports again.

#### Redundancy Options

| Approach | Benefit | Cost or caveat |
| --- | --- | --- |
| Overlapping coverage (commonly guided at roughly 15–20% cell overlap) | Smooth roams | More APs; verify with a survey |
| Dual radios (Wi-Fi + cellular) | Survives one-technology outages | Bonding/failover logic, cost |
| Packet duplication across links | Near-zero loss for critical messages | Doubles traffic for those messages |
| 5G dual connectivity / PDCP duplication | Reliability within one network | Needs operator/network support |
| Redundant core or controller | Avoids single backend failure | Complexity |
| Relay or mesh robots | Extends coverage to dead zones | Planning and power overhead |
| Delay-tolerant networking (e.g., Bundle Protocol) | Works across long outages or high-latency links | Different programming model; mostly niche or space use |

Typical coverage design guidance from vendors for real-time clients is on the order of −67 dBm RSSI and 25 dB or better SNR at every point on the robot's path [Inference: rule of thumb; use your vendor's guidance and a site survey].

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Resilient Wireless Robot Architecture (svg_diagram)</title>
<rect width="900" height="470" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Resilient Wireless Robot Architecture (svg_diagram)</text>
<rect x="20" y="45" width="270" height="395" rx="8" fill="#eef3fb" stroke="#2b4c7e" stroke-width="1.5" />
<text x="155" y="66" text-anchor="middle" font-weight="bold" fill="#111111">Mobile Robot</text>
<rect x="40" y="80" width="230" height="56" rx="6" fill="#ffffff" stroke="#2b4c7e" />
<text x="155" y="104" text-anchor="middle" fill="#111111">Safety controller</text>
<text x="155" y="122" text-anchor="middle" font-size="12" fill="#444444">local, hard-wired stop</text>
<rect x="40" y="150" width="230" height="56" rx="6" fill="#ffffff" stroke="#2b4c7e" />
<text x="155" y="174" text-anchor="middle" fill="#111111">Local autonomy</text>
<text x="155" y="192" text-anchor="middle" font-size="12" fill="#444444">navigation, obstacle avoidance</text>
<rect x="40" y="220" width="230" height="56" rx="6" fill="#ffffff" stroke="#2b4c7e" />
<text x="155" y="244" text-anchor="middle" fill="#111111">Link manager</text>
<text x="155" y="262" text-anchor="middle" font-size="12" fill="#444444">RSSI, RTT, loss, state machine</text>
<rect x="40" y="290" width="230" height="56" rx="6" fill="#ffffff" stroke="#2b4c7e" />
<text x="155" y="314" text-anchor="middle" fill="#111111">Store-and-forward buffer</text>
<text x="155" y="332" text-anchor="middle" font-size="12" fill="#444444">bounded, prioritized</text>
<rect x="40" y="360" width="230" height="56" rx="6" fill="#ffffff" stroke="#2b4c7e" />
<text x="155" y="384" text-anchor="middle" fill="#111111">Radios</text>
<text x="155" y="402" text-anchor="middle" font-size="12" fill="#444444">Wi-Fi + 5G (dual link)</text>
<rect x="340" y="50" width="230" height="340" rx="8" fill="#f7f7f7" stroke="#777777" stroke-dasharray="6 4" />
<text x="455" y="70" text-anchor="middle" font-size="11" fill="#444444">Shared L2 domain / mobility anchor</text>
<rect x="360" y="90" width="190" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="455" y="114" text-anchor="middle" fill="#111111">Wi-Fi AP A</text>
<text x="455" y="132" text-anchor="middle" font-size="12" fill="#444444">serving cell</text>
<rect x="360" y="190" width="190" height="56" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="455" y="214" text-anchor="middle" fill="#111111">Wi-Fi AP B</text>
<text x="455" y="232" text-anchor="middle" font-size="12" fill="#444444">target cell</text>
<rect x="360" y="290" width="190" height="56" rx="6" fill="#fff8e1" stroke="#f9a825" />
<text x="455" y="314" text-anchor="middle" fill="#111111">5G gNB</text>
<text x="455" y="332" text-anchor="middle" font-size="12" fill="#444444">backup link</text>
<line x1="455" y1="146" x2="455" y2="190" stroke="#333333" stroke-width="1.5" stroke-dasharray="5 3" marker-end="url(#arrow)" />
<text x="465" y="172" font-size="11" fill="#333333">handover</text>
<line x1="290" y1="118" x2="360" y2="118" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<text x="325" y="110" text-anchor="middle" font-size="11" fill="#333333">active</text>
<line x1="290" y1="218" x2="360" y2="218" stroke="#333333" stroke-width="1.5" stroke-dasharray="5 3" marker-end="url(#arrow)" />
<text x="325" y="210" text-anchor="middle" font-size="11" fill="#333333">pre-auth</text>
<line x1="290" y1="318" x2="360" y2="318" stroke="#333333" stroke-width="1.5" stroke-dasharray="5 3" marker-end="url(#arrow)" />
<text x="325" y="310" text-anchor="middle" font-size="11" fill="#333333">standby</text>
<rect x="650" y="90" width="230" height="56" rx="6" fill="#ffffff" stroke="#6a1b9a" />
<text x="765" y="114" text-anchor="middle" fill="#111111">Fleet manager</text>
<text x="765" y="132" text-anchor="middle" font-size="12" fill="#444444">orders, leases, reassignment</text>
<rect x="650" y="190" width="230" height="56" rx="6" fill="#ffffff" stroke="#6a1b9a" />
<text x="765" y="214" text-anchor="middle" fill="#111111">Teleop station</text>
<text x="765" y="232" text-anchor="middle" font-size="12" fill="#444444">video + commands with expiry</text>
<rect x="650" y="290" width="230" height="56" rx="6" fill="#ffffff" stroke="#6a1b9a" />
<text x="765" y="314" text-anchor="middle" fill="#111111">Edge / cloud services</text>
<text x="765" y="332" text-anchor="middle" font-size="12" fill="#444444">telemetry, maps, updates</text>
<line x1="570" y1="118" x2="650" y2="118" stroke="#333333" stroke-width="1.5" marker-start="url(#arrow)" marker-end="url(#arrow)" />
<line x1="570" y1="218" x2="650" y2="218" stroke="#333333" stroke-width="1.5" marker-start="url(#arrow)" marker-end="url(#arrow)" />
<line x1="570" y1="318" x2="650" y2="318" stroke="#333333" stroke-width="1.5" marker-start="url(#arrow)" marker-end="url(#arrow)" />

<text x="450" y="458" text-anchor="middle" font-size="12" fill="`#333333`">Closed loops and hard stop stay on the robot; the network carries goals, supervision and telemetry.</text>

</svg>

**Key Points**

- The robot owns deadline-critical loops and the safe-state decision, so loss of the link never removes the ability to stop safely.
- The link manager fuses radio, network, and application signals into a single link state that drives speed limits and failsafe actions.
- Handover is made cheap by design (shared L2 domain, FT/pre-authentication, overlapping coverage, optional second radio), not left to defaults.

---

### Implementation Examples

#### Example 1: Linux Wi-Fi Client Tuned for Roaming

```ini
# /etc/wpa_supplicant/wpa_supplicant-wlan0.conf  (illustrative)
ctrl_interface=/run/wpa_supplicant
update_config=0

network={
    ssid="FACTORY-AMR"
    proto=RSN
    key_mgmt=FT-PSK WPA-PSK          # use FT-EAP for 802.1X deployments
    psk="CHANGE_ME"
    # Limit scans to the deployed channels to shorten scan time
    scan_freq=5180 5220 5260 5500
    # simple:<short_interval_s>:<signal_threshold_dBm>:<long_interval_s>
    # scan often when below threshold, rarely when above
    bgscan="simple:5:-70:60"
}
```

```bash
# Inspect link quality
iw dev wlan0 link
iw dev wlan0 station dump | grep -E "signal|tx retries|tx failed|tx bitrate"

# Power save adds latency: disable it
sudo iw dev wlan0 set power_save off
iw dev wlan0 get power_save

# Proactive roam to a known target AP (e.g., at a map-defined cell boundary)
sudo wpa_cli -i wlan0 roam aa:bb:cc:dd:ee:02
```

Whether FT is used depends on both the AP configuration and the client driver, so confirm with a packet capture (look for Reassociation frames and FT elements) that the roam took the fast path. Behavior varies by driver and firmware.

#### Example 2: ROS 2 Link Watchdog with Speed Governor

This node gates operator velocity commands according to link state. It is an application-level availability layer and is not a safety-rated function.

```python
#!/usr/bin/env python3
import math
import time
from enum import Enum

import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, ReliabilityPolicy, HistoryPolicy
from geometry_msgs.msg import Twist
from std_msgs.msg import Float32, String, UInt32


class LinkState(Enum):
    CONNECTED = 0
    DEGRADED = 1
    LOST = 2
    RECOVERING = 3


def v_limit(a: float, T: float, d: float) -> float:
    return a * (-T + math.sqrt(T * T + 2.0 * d / a))


class LinkWatchdog(Node):
    def __init__(self):
        super().__init__('link_watchdog')
        self.declare_parameter('heartbeat_timeout_s', 0.5)
        self.declare_parameter('cmd_max_age_s', 0.3)
        self.declare_parameter('degraded_rtt_s', 0.15)
        self.declare_parameter('recover_hold_s', 2.0)
        self.declare_parameter('proc_margin_s', 0.05)
        self.declare_parameter('max_decel', 0.8)
        self.declare_parameter('clear_distance_m', 3.0)

        p = self.get_parameter
        self.hb_timeout = p('heartbeat_timeout_s').value
        self.cmd_max_age = p('cmd_max_age_s').value
        self.degraded_rtt = p('degraded_rtt_s').value
        self.recover_hold = p('recover_hold_s').value
        self.proc_margin = p('proc_margin_s').value
        self.decel = p('max_decel').value
        self.clear_d = p('clear_distance_m').value

        # Latest-wins, no retransmission: stale heartbeats/commands are useless
        qos = QoSProfile(history=HistoryPolicy.KEEP_LAST, depth=1,
                         reliability=ReliabilityPolicy.BEST_EFFORT)

        self.state = LinkState.LOST
        self.last_hb_t = float('-inf')
        self.recover_start = None
        self.rtt = 0.0
        self.last_cmd = None
        self.last_cmd_t = float('-inf')

        self.create_subscription(UInt32, '/link/heartbeat', self.on_hb, qos)
        self.create_subscription(Float32, '/link/rtt_s', self.on_rtt, qos)
        self.create_subscription(Twist, '/teleop/cmd_vel_in', self.on_cmd, qos)
        self.pub_cmd = self.create_publisher(Twist, '/cmd_vel', 10)
        self.pub_state = self.create_publisher(String, '/link/state', 10)
        self.create_timer(0.02, self.tick)  # 50 Hz

    def on_hb(self, _msg):
        self.last_hb_t = time.monotonic()   # local clock: no cross-host sync needed

    def on_rtt(self, msg):
        self.rtt = float(msg.data)

    def on_cmd(self, msg):
        self.last_cmd = msg
        self.last_cmd_t = time.monotonic()

    def _set_state(self, new):
        if new != self.state:
            self.get_logger().warn(f'link {self.state.name} -> {new.name}')
            self.state = new

    def update_state(self, t):
        hb_age = t - self.last_hb_t
        if hb_age > self.hb_timeout:
            self.recover_start = None
            self._set_state(LinkState.LOST)
            return
        if self.state == LinkState.LOST:
            self.recover_start = t
            self._set_state(LinkState.RECOVERING)
        elif self.state == LinkState.RECOVERING:
            if t - self.recover_start >= self.recover_hold:
                self._set_state(LinkState.CONNECTED)
        elif self.state == LinkState.CONNECTED:
            if self.rtt > self.degraded_rtt:
                self._set_state(LinkState.DEGRADED)
        elif self.state == LinkState.DEGRADED:
            if self.rtt < 0.7 * self.degraded_rtt:   # hysteresis
                self._set_state(LinkState.CONNECTED)

    def tick(self):
        t = time.monotonic()
        self.update_state(t)

        out = Twist()   # zero by default = stop
        fresh = (t - self.last_cmd_t) <= self.cmd_max_age
        if (self.state in (LinkState.CONNECTED, LinkState.DEGRADED)
                and fresh and self.last_cmd is not None):
            T = self.rtt + self.proc_margin
            vmax = v_limit(self.decel, T, self.clear_d)
            out.linear.x = max(-vmax, min(vmax, self.last_cmd.linear.x))
            out.angular.z = self.last_cmd.angular.z
        self.pub_cmd.publish(out)
        self.pub_state.publish(String(data=self.state.name))


def main():
    rclpy.init()
    node = LinkWatchdog()
    try:
        rclpy.spin(node)
    finally:
        node.destroy_node()
        rclpy.shutdown()


if __name__ == '__main__':
    main()
```

**Behavior summary:** the node starts in `LOST` and publishes zero velocity. After heartbeats resume, it holds in `RECOVERING` for `recover_hold_s` before accepting commands. In `CONNECTED`/`DEGRADED`, commands are clamped by $v_{max}$ computed from the measured RTT. A command older than `cmd_max_age_s` produces zero velocity (deadman). Because velocity is published at 50 Hz on the robot, a stop does not depend on the network.

**QoS liveliness and deadline** can supplement the application heartbeat in DDS-based middleware:

```python
from rclpy.qos import (QoSProfile, ReliabilityPolicy, HistoryPolicy,
                       LivelinessPolicy)
from rclpy.duration import Duration

qos = QoSProfile(
    history=HistoryPolicy.KEEP_LAST, depth=1,
    reliability=ReliabilityPolicy.BEST_EFFORT,
    deadline=Duration(seconds=0.2),
    liveliness=LivelinessPolicy.AUTOMATIC,
    liveliness_lease_duration=Duration(seconds=0.5),
)
```

Publisher and subscriber QoS must be compatible (e.g., the offered deadline must not exceed the requested one). Event-callback class names and module paths for deadline and liveliness events differ between ROS 2 distributions.

#### Example 3: MQTT Client with Last Will, Persistent Session, and Backoff

```python
import json
import paho.mqtt.client as mqtt   # paho-mqtt 2.x API

ROBOT_ID = "amr-07"

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2,
                     client_id=ROBOT_ID, clean_session=False)

# Broker publishes this if the robot disappears without a clean disconnect
client.will_set(f"fleet/{ROBOT_ID}/connection",
                json.dumps({"state": "CONNECTIONBROKEN"}), qos=1, retain=True)

# Built-in exponential reconnect delay (add jitter yourself if you write a custom loop)
client.reconnect_delay_set(min_delay=1, max_delay=30)

def on_connect(c, userdata, flags, reason_code, properties):
    c.publish(f"fleet/{ROBOT_ID}/connection",
              json.dumps({"state": "ONLINE"}), qos=1, retain=True)
    c.subscribe(f"fleet/{ROBOT_ID}/orders", qos=1)

def on_message(c, userdata, msg):
    order = json.loads(msg.payload)
    # Idempotent handling: ignore orders with an already-seen (orderId, orderUpdateId)
    ...

client.on_connect = on_connect
client.on_message = on_message
client.connect_async("broker.local", 1883, keepalive=10)
client.loop_start()
```

With `keepalive=10`, the broker treats the client as dead after about 15 seconds of silence (1.5× keepalive) and then publishes the will. Whether messages published while disconnected are queued depends on the client library and its queue limits; for large or long outages, use your own prioritized, disk-backed buffer.

#### Example 4: Fault Injection with `tc netem`

```bash
# Add delay, jitter, and correlated loss on the egress of wlan0
sudo tc qdisc add dev wlan0 root netem delay 80ms 20ms distribution normal loss 2% 25%

# Simulate a total blackout
sudo tc qdisc change dev wlan0 root netem loss 100%

# Restore moderate impairment, then remove completely
sudo tc qdisc change dev wlan0 root netem delay 80ms 20ms loss 2%
sudo tc qdisc del dev wlan0 root
```

`netem` as shown affects egress only. For ingress shaping, redirect traffic through an `ifb` device. Emulation does not reproduce radio-specific behavior (rate adaptation, roam gaps), so combine it with real walk tests.

#### Example 5: Socket Options to Detect Dead TCP Connections (Linux)

```python
import socket

def configure_robot_socket(sock: socket.socket) -> None:
    sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)      # no Nagle delay
    sock.setsockopt(socket.SOL_SOCKET, socket.SO_KEEPALIVE, 1)
    sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPIDLE, 5)     # s idle before probes
    sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPINTVL, 2)    # s between probes
    sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_KEEPCNT, 3)      # failed probes allowed
    sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_USER_TIMEOUT, 5000)  # ms of unacked data
```

`TCP_USER_TIMEOUT` bounds how long transmitted data may remain unacknowledged before the connection is aborted. Without it, TCP's exponentially backed-off retransmissions can leave a socket apparently alive for minutes after an outage. Even so, an application-level heartbeat remains the authoritative liveness check.

---

### Design Patterns Summary

| Pattern | Problem solved | Mechanism |
| --- | --- | --- |
| Local autonomy | Link dependence | Robot completes or safely aborts without the backend |
| Deadman / command expiry | Stale commands after delay or loss | Commands valid for a short time, then motion decays to zero |
| Latest-wins QoS | Queue buildup and stale data | Keep-last-1, best-effort, drop old |
| Hysteresis and dwell | Flapping state, ping-pong roams | Asymmetric thresholds, minimum time in a state |
| Latency-aware speed governor | Reduced reaction margin | $v_{max}$ from measured delay |
| Store-and-forward | Data loss during outages | Bounded prioritized buffer with replay |
| Idempotent commands with sequence numbers | Duplicates and reordering after reconnect | Dedupe on `(id, seq)`, absolute targets |
| Lease-based ownership | Split-brain task assignment | Renewable time-limited ownership |
| Multi-link redundancy | Single-technology outage | Failover or duplication across links |
| Connectivity-aware planning | Routes through dead zones | Radio map in costmap, proactive roams |
| Graceful degradation ladder | Binary failure behavior | Reduce speed, bitrate, and autonomy step by step |

---

### Testing and Validation

**Metrics to define acceptance criteria**

| Metric | Why it matters |
| --- | --- |
| Roam time (p50/p95/p99) and packets lost per roam | Quantifies the handover gap |
| Ping-pong roams per hour or per km | Hysteresis tuning |
| Latency distribution (median, p95, p99, max), jitter, AoI | Control and teleoperation margins |
| Time-to-detect loss | Heartbeat tuning |
| Time-to-safe-state (from loss event to stopped or holding) | Safety case input |
| Time-to-recover (link return to normal operation) | Availability |
| False-positive stop rate | Productivity impact of aggressive detection |
| Coverage heatmap (RSSI, SNR, retry rate, throughput) | Site validation |

**Methods**

- **Site survey** (predictive and on-site) and re-survey after layout changes, since racking, pallets, and metal move the RF environment.
- **Walk and drive tests:** robots run real routes while logging pose, RSSI, BSSID, RTT, and loss. Plot per-BSSID transitions on the map.
- **Controlled fault injection:** power off an AP, blacklist a BSSID, use RF attenuators or shielded enclosures, run `tc netem` blackouts, kill the backhaul, and stop the fleet manager.
- **Packet capture** in monitor mode to confirm FT usage and measure the exact roam sequence timing.
- **Soak tests** over many hours, including channel changes from DFS radar events, firmware auto-updates, and peak facility traffic.
- **Hardware-in-the-loop** tests that confirm the failsafe actuates physically (brakes, power cut), not just in software.

---

### Common Pitfalls

- **Trusting "associated" as "working":** the path may be broken even when the radio is connected.
- **Sticky clients:** a robot clinging to a distant AP shows poor throughput, with latency in the hundreds of milliseconds.
- **Client power save left on:** adds periodic latency spikes.
- **DHCP or subnet change on roam:** sessions break. Use a shared L2 domain or tunnel.
- **Multicast discovery failures** across APs, or flooding of low-rate multicast frames.
- **TCP stall after a short outage** because of exponential retransmission backoff.
- **Reliable QoS on high-rate sensor topics:** retransmission and queue growth turn minor loss into large latency.
- **Replaying queued motion commands** after reconnect.
- **Watchdog co-located with the failing component:** a hung process stops its own watchdog.
- **Declaring loss on RSSI alone** (false positives) or on heartbeat alone without hysteresis (flapping).
- **DFS events:** radar detection forces an AP off its channel, and the channel availability check before returning can take on the order of a minute or more. Avoid DFS channels on critical paths where possible.
- **Clock jumps** (NTP steps) corrupting timestamp-based expiry. Use monotonic clocks for local timeouts.
- **All robots reconnecting simultaneously** after an AP restart, overloading the broker or controller. Use jittered backoff.
- **Unbounded buffers** that exhaust memory or disk during long outages.
- **Failsafe actions that are themselves unsafe** (abrupt stop under load, stopping in a crossing or doorway).

---

**Conclusion**

Reliable wireless robotics comes from assuming that handover gaps, latency spikes, and total link loss will happen, and designing so that each is bounded, detected, and survivable. The robot keeps its own safety and control loops. The link manager turns radio, network, and application evidence into a link state. The system degrades in steps (reduced speed, reduced bitrate, goal-level control, controlled stop, failsafe) and recovers through resynchronization that never replays stale motion commands. Quantify the system with measured roam times, tail latency, time-to-detect, and time-to-safe-state, and validate with fault injection and real-route testing.

**Related Topics**

- 802.11r/k/v configuration and controller-based roaming design
- Private 5G for industrial robotics (URLLC, network slicing, MEC)
- 5G TSN integration and deterministic wireless networking
- Time synchronization (PTP, chrony) for one-way latency measurement
- DDS/ROS 2 QoS tuning, discovery servers, and Zenoh bridging
- VDA 5050 and Open-RMF fleet communication semantics
- Functional safety for wireless (black channel, safety protocols, safety-rated wireless E-stop)
- Teleoperation architectures (video streaming, WebRTC, latency compensation, shared autonomy)
- Communication-aware and connectivity-aware path planning
- Radio mapping, site surveys, and RF coverage design
- Delay-tolerant networking and constrained links (LoRa, satellite)
- Store-and-forward data pipelines and edge buffering strategies