## IEEE 802.1Qbv Time-Aware Shaper


### Overview

The **Time-Aware Shaper (TAS)**, specified by IEEE 802.1Qbv and now incorporated into IEEE 802.1Q (Clause 8.6.8.4, "Enhancements for scheduled traffic"), is a transmission-selection mechanism for bridge and end-station egress ports. It opens and closes per-queue **transmission gates** according to a repeating, time-synchronized schedule. Because gates are controlled by a shared notion of time, the network can guarantee that time-critical frames find an idle, uncongested egress port at the moment they arrive, which yields bounded and very low latency and jitter.

TAS is one of several TSN traffic shapers. It is the shaper of choice when applications are cyclic and the network can be engineered end to end with a common time base (motion control, PLC-to-I/O cycles, automotive control, and fronthaul).

**Key Points**

- TAS depends on synchronized time, typically provided by IEEE 802.1AS (gPTP), a PTP profile for TSN. The gate schedule is only meaningful if all bridges on the path share a time base with error small relative to the guard bands.
- TAS operates at the **egress port** and after queue classification. It does not change frame formats.
- TAS is a scheduling mechanism, not a routing or reservation protocol. Schedule computation and distribution are handled by configuration models (IEEE 802.1Qcc, YANG/NETCONF, or vendor tooling).
- Behavior details (gate-control-list capacity, timing granularity, guard-band handling) vary by silicon and vendor. Always verify against the device datasheet and conformance statement.

### Position in the TSN Egress Pipeline

Each egress port has up to eight traffic-class queues, mapped from the 3-bit VLAN Priority Code Point (PCP). Each queue has a **transmission gate** (open or closed) in front of the **transmission selection** function. A frame may be selected for transmission only if its queue's gate is open and (when applicable) it fits within the remaining open time. Among queues with open gates and eligible frames, transmission selection normally chooses the highest-priority one (strict priority), though other selection algorithms such as the Credit-Based Shaper (IEEE 802.1Qav) can be applied per queue.

```mermaid
flowchart LR
    A["Ingress frame (VLAN PCP)"] --> B["Priority to traffic class mapping"]
    B --> C0["Queue TC7"]
    B --> C1["Queue TC6"]
    B --> C2["..."]
    B --> C3["Queue TC0"]
    C0 --> G0["Gate 7"]
    C1 --> G1["Gate 6"]
    C2 --> G2["..."]
    C3 --> G3["Gate 0"]
    G0 --> S["Transmission selection (strict priority / CBS)"]
    G1 --> S
    G2 --> S
    G3 --> S
    S --> M["MAC and PHY egress"]
    T["Gate Control List (GCL) and PTP-synchronized clock"] -.controls.-> G0
    T -.controls.-> G1
    T -.controls.-> G2
    T -.controls.-> G3
```

### Core Concepts and Parameters

#### Gate Control List (GCL)

The GCL is an ordered list of entries. Each entry specifies:

- **GateStates:** a bit vector with one bit per traffic class (1 = open, 0 = closed).
- **TimeInterval:** the duration, in nanoseconds, that the entry remains active.
- **Operation:** typically `SetGateStates` (the set-and-hold and set-and-release operations exist for the frame preemption interaction described in IEEE 802.1Qbu/802.3br).

The GCL executes cyclically. The schedule repeats every **cycle time** $T_c$, and the sum of all entry intervals must be consistent with it:

$$T_c \ge \sum_{i=1}^{N} T_i$$

If the sum is shorter than the cycle time, the last gate states are held until the cycle ends [Inference: exact behavior on remainder time follows the standard's "extension" rules; verify per device].

#### Key Administrative and Operational Parameters

| Parameter | Meaning |
| --- | --- |
| `AdminBaseTime` / `OperBaseTime` | The PTP time at which the schedule is anchored (cycle 0). Must be in the future when configured so the change takes effect cleanly. |
| `AdminCycleTime` / `OperCycleTime` | The period $T_c$, expressed as a rational number (numerator/denominator) of seconds. |
| `AdminCycleTimeExtension` | Extra time allowed when a new schedule takes over, to avoid truncating a cycle abruptly. |
| `AdminControlList` / `OperControlList` | The GCL that is staged (admin) and the one in use (oper). |
| `ConfigChange` | Set to true to request that the admin configuration become operational at the next valid base time. |
| `GateEnabled` | Enables or disables scheduled traffic on the port. |
| `TickGranularity` | Timer granularity of the hardware; entry intervals are rounded to it. |

The **admin/oper** dual structure lets a new schedule be prepared while the current one runs. At the configured change time (`ConfigChangeTime`), the port switches atomically to the new schedule.

The gate state at time $t$ can be computed from the base time $t_0$:

$$\tau = (t - t_0) \bmod T_c$$

Then find the entry $k$ such that $\sum_{i<k} T_i \le \tau < \sum_{i\le k} T_i$. The gate vector of entry $k$ is applied.

### Guard Bands and the Non-Preemption Problem

A frame that begins transmission just before its queue's gate closes would overrun into the next window. Without frame preemption, a transmission cannot be aborted, so the standard requires that transmission be allowed only if the frame will **finish before the gate closes** (the "gate-close protection", commonly implemented as a guard band).

The worst-case guard band before a protected window must cover the largest interfering frame:

$$T_{gb} \ge \frac{L_{max}+L_{ovh}}{R}$$

where $L_{max}$ is the maximum interfering frame size in bits, $L_{ovh}$ is per-frame overhead (preamble, start-of-frame delimiter, interframe gap, and FCS if not in $L_{max}$), and $R$ is the link rate.

**Example**

For a 1500-byte payload frame at 1 Gbit/s: the on-wire size is 1500 payload + 18 (Ethernet header + FCS) + 20 (preamble/SFD + interframe gap) = 1538 bytes, or 12,304 bits.

$$T_{gb} = \frac{12304}{10^9}\ \text{s} \approx 12.3\ \mu\text{s}$$

At 100 Mbit/s the same frame needs about 123 µs. With a 4-byte VLAN tag, add 32 bits of time.

A guard band wastes bandwidth, because nothing can start in it (except frames small enough to fit before the gate closes). Two common mitigations:

- **Frame preemption (IEEE 802.1Qbu with IEEE 802.3br):** express frames interrupt preemptable frames, so the guard band shrinks to about the largest non-preemptable fragment (roughly 123 to 143 bytes of wire time, depending on the minimum fragment size).
- **Shaping the interfering traffic:** limiting best-effort frame size or using per-flow size checks so smaller guard bands suffice.

### Schedule Design

#### Typical Cycle Structure

A common design divides the cycle into windows:

```plaintext
Cycle time Tc = 1000 us

|<--- Window A: scheduled (TC7) --->|<--- Guard band --->|<--- Window B: best effort (TC0-TC5) --->|
0                                 200                  212                                       1000

Gate vector (TC7..TC0):
 Window A         : 1000 0000   (only TC7 open)
 Guard band       : 0000 0000   (all closed)
 Window B         : 0111 1111   (TC0-TC6 open, TC7 closed)
```

#### Example GCL

**Example**



```
AdminBaseTime      = T0 + 10 s     (PTP time, future)
AdminCycleTime     = 1000 us       (1000000 ns)

Entry  GateStates (TC7..TC0)  TimeInterval (ns)  Purpose
  0    1000 0000               200000            scheduled control traffic
  1    0000 0000                12000            guard band
  2    0111 1111               788000            best effort and other classes
                              -------
Total                         1000000
```

#### Schedule Synthesis Concerns

- **Per-hop offsets:** each bridge along the path opens its scheduled window later than the previous one by at least the sum of link propagation delay, forwarding (processing) delay, and synchronization error. Windows can be *aligned* (overlapping so frames cut through without waiting) or *pipelined* (staggered).
- **Isolation vs. efficiency:** exclusive windows (only scheduled traffic gets the wire) yield the tightest guarantees, at the cost of bandwidth. Shared windows allow other classes to use idle time.
- **Cycle time selection:** shorter cycles reduce worst-case wait time but increase guard-band overhead per second. Related flows are often given cycle times that divide a common hyperperiod.
- **Hyperperiod:** if several flows have different periods, the schedule repeat time is the least common multiple of those periods, and the GCL length grows accordingly. Many devices limit GCL entries (commonly tens to a few hundred), which bounds schedule complexity [Unverified: varies by silicon].
- **Scheduling is NP-hard in general.** Practical tools use ILP/SMT solvers, constraint programming, or heuristics.

### Latency and Jitter Analysis

For a scheduled flow with **aligned, isolated windows** and no queueing behind other traffic in the same class, per-hop latency is deterministic:

$$D_{hop} = d_{proc} + d_{queue} + d_{tx} + d_{prop}$$

where $d_{tx}=L/R$ is transmission time, $d_{prop}$ is propagation delay (about 5 ns per meter of fiber or copper), $d_{proc}$ is bridge processing delay, and $d_{queue}$ is the wait for the gate to open. In a well-designed schedule, the frame arrives shortly before its gate opens, so $d_{queue}$ is bounded by the arrival-to-window offset.

For an $n$-hop path:

$$D_{e2e} = \sum_{h=1}^{n} D_{hop,h}$$

Jitter is then bounded by the variation in $d_{queue}$ and $d_{proc}$, which for a properly scheduled flow is on the order of the synchronization error plus timing granularity (typically nanoseconds to low microseconds).

When the frame arrives slightly *late* relative to the window, it misses it and waits a full cycle, so latency increases by $T_c$. This is why the **synchronization error and end-station transmit timing** must be accounted for in the window margins.

**Key Points**

- Time synchronization error between hops directly consumes schedule margin. If gPTP error is $\epsilon_{sync}$, windows typically must be widened by at least $2\epsilon_{sync}$ to tolerate opposing offsets between two neighbors.
- Bridges that deliver frames earlier than the schedule assumes are usually harmless when the downstream gate is still closed (the frame just waits). Frames that arrive later than the window cause a full-cycle penalty.

### Interaction with Other TSN Mechanisms

| Mechanism | Standard | Interaction with TAS |
| --- | --- | --- |
| Time synchronization | IEEE 802.1AS | Provides the common time base. Without it, gate schedules drift apart. |
| Frame preemption | IEEE 802.1Qbu / 802.3br | Reduces guard bands. The express/preemptable MAC split is combined with gate operations (Hold/Release). |
| Per-stream filtering and policing | IEEE 802.1Qci | Ingress gating and meters protect scheduled windows from misbehaving talkers, including time-based stream gates. |
| Frame replication and elimination | IEEE 802.1CB | Redundant paths for scheduled streams. Each path needs its own schedule. |
| Credit-Based Shaper | IEEE 802.1Qav | Can serve the audio/video-class queues within TAS open windows. |
| Cyclic queuing and forwarding | IEEE 802.1Qch | A simplified schedule using two alternating queues, easing schedule computation. |
| Asynchronous traffic shaping | IEEE 802.1Qcr | Alternative to TAS that does not require network-wide synchronization. |
| Configuration | IEEE 802.1Qcc | Centralized user/network configuration (CUC/CNC) that computes and distributes schedules. |
| YANG models | IEEE 802.1Qcp, 802.1Qcw | Standard data models for gate parameters. |

### Configuration Examples

#### Linux `tc` with `taprio`

The Linux `taprio` qdisc implements a software or hardware-offloaded time-aware shaper. It requires a system clock synchronized to PTP (for example through `phc2sys`), and hardware offload depends on NIC and driver support.

**Example**

```bash
# Set 4 traffic classes on a 4-queue NIC, mapped from skb priority
tc qdisc replace dev eth0 parent root handle 100 taprio \
    num_tc 4 \
    map 3 3 2 1 0 0 0 0 0 0 0 0 0 0 0 0 \
    queues 1@0 1@1 1@2 1@3 \
    base-time 1700000000000000000 \
    sched-entry S 08 200000 \
    sched-entry S 07 800000 \
    clockid CLOCK_TAI \
    flags 0x2
```

**Output** (verification, illustrative)



```
$ tc qdisc show dev eth0
qdisc taprio 100: root refcnt 9 tc 4 map 3 3 2 1 0 0 0 0 0 0 0 0 0 0 0 0
queues offset 0 count 1 offset 1 count 1 offset 2 count 1 offset 3 count 1
clockid TAI flags 0x2 base-time 1700000000000000000 cycle-time 1000000 cycle-time-extension 0
        index 0 cmd S gatemask 0x8 interval 200000
        index 1 cmd S gatemask 0x7 interval 800000
```

Notes on the example:

- `sched-entry S 08 200000` sets gate mask `0x08` (only traffic class 3 open) for 200,000 ns. Mask `0x07` opens classes 0 to 2 for the remaining 800,000 ns.
- `flags 0x2` requests full hardware offload, and `flags 0x1` requests txtime-assist mode, where the kernel computes launch times. Flag semantics and driver support depend on kernel version [Unverified: check your kernel and NIC driver].
- `base-time` must be a PTP/TAI time comfortably in the future, and the gPTP daemon must be synchronizing the PHC before the schedule starts.

#### Bridge Configuration via NETCONF/YANG

Standard YANG (`ieee802-dot1q-sched`) exposes the same parameters. A simplified illustrative payload:

**Example**

```xml
<interfaces xmlns="urn:ietf:params:xml:ns:yang:ietf-interfaces">
  <interface>
    <name>swp1</name>
    <bridge-port xmlns="urn:ieee:std:802.1Q:yang:ieee802-dot1q-bridge">
      <gate-parameter-table xmlns="urn:ieee:std:802.1Q:yang:ieee802-dot1q-sched">
        <gate-enabled>true</gate-enabled>
        <admin-gate-states>255</admin-gate-states>
        <admin-base-time>
          <seconds>1700000000</seconds>
          <nanoseconds>0</nanoseconds>
        </admin-base-time>
        <admin-cycle-time>
          <numerator>1</numerator>
          <denominator>1000</denominator>
        </admin-cycle-time>
        <admin-control-list>
          <gate-control-entry>
            <index>0</index>
            <operation-name>set-gate-states</operation-name>
            <time-interval-value>200000</time-interval-value>
            <gate-states-value>128</gate-states-value>
          </gate-control-entry>
          <gate-control-entry>
            <index>1</index>
            <operation-name>set-gate-states</operation-name>
            <time-interval-value>800000</time-interval-value>
            <gate-states-value>127</gate-states-value>
          </gate-control-entry>
        </admin-control-list>
        <config-change>true</config-change>
      </gate-parameter-table>
    </bridge-port>
  </interface>
</interfaces>
```

Module names, namespaces and leaf names vary by revision and vendor implementation; check the YANG modules your device actually advertises.

### End-to-End Worked Example

A PLC sends a 64-byte control frame every 1 ms to a drive across three bridges over 1 Gbit/s links.

1. **Cycle:** $T_c = 1\ \text{ms}$, scheduled window reserved for TC7.
2. **Frame time:** on-wire size is 64 + 20 = 84 bytes = 672 bits, so $d_{tx}=0.672\ \mu s$.
3. **Guard band before the window:** covers a worst-case 1538-byte best-effort frame, $12.3\ \mu s$ (without preemption).
4. **Per-hop window offset:** each bridge processing delay is about 3 µs [Inference: device-dependent], propagation about 0.5 µs for 100 m, and synchronization margin about 1 µs, giving roughly 4.5 to 5 µs between successive hop windows.
5. **Window width:** 672 ns transmission plus $2\epsilon_{sync}$ margin, rounded up to 5 µs for headroom.
6. **Result:** the frame traverses three hops in about $3\times(3+0.67+0.5)\approx 12.5\ \mu s$ plus the time to align with the first window, with jitter bounded by the synchronization margin rather than by other traffic.

### Verification, Monitoring and Failure Modes

**Verification**

- **Hardware timestamping** at ingress and egress of each hop verifies that frames leave inside their windows.
- **Time error monitoring:** track gPTP offset from the grandmaster. Sustained error near the guard margin indicates risk.
- **Counters:** per-queue transmit counts, gate-closed drops, late-frame counters, and Qci stream-filter violations are the primary observability data.
- **Schedule audits:** confirm `OperBaseTime`, `OperCycleTime` and `OperControlList` match the intended design after a `ConfigChange`.

**Common failure modes**

| Symptom | Likely cause |
| --- | --- |
| Latency steps of exactly one cycle time | Frame arrives after its window opens or closes (synchronization or talker timing error) |
| Scheduled traffic never transmitted | Gate mask mismatched to PCP-to-TC mapping, or `GateEnabled` false |
| Large jitter after a link event | Grandmaster change or `asCapable` loss caused temporary time error |
| Schedule appears shifted | `BaseTime` in the past, or configuration applied at different times on different bridges |
| Underused bandwidth | Guard bands too conservative, or windows sized for worst case |
| Frames dropped at gate-close | Frame longer than the remaining open time under gate-close protection |

### Design Guidance

- Use one time-aware **clock domain** for the scheduled path and validate its accuracy under load before finalizing window margins.
- Keep the scheduled class strictly separated. Combine TAS with **802.1Qci** so a faulty talker cannot occupy or corrupt the protected windows.
- Prefer **frame preemption** where supported if the guard band consumes a large share of a short cycle.
- Configure all bridges from a single authoritative schedule source (a CNC or a versioned tool) and apply changes with future-dated base times.
- Plan schedule **updates** as atomic operations: stage the admin list, set a base time comfortably ahead, and verify oper state on every hop.
- Document per-device limits (GCL length, minimum interval, timer granularity), because they constrain the achievable schedule.

### Comparison with Alternative Shapers

| Shaper | Requires network-wide sync | Latency bound | Complexity | Best for |
| --- | --- | --- | --- | --- |
| TAS (802.1Qbv) | Yes | Very low, deterministic | High (schedule synthesis) | Cyclic hard real-time control |
| CBS (802.1Qav) | No | Moderate (class-based) | Low | Audio/video streams |
| CQF (802.1Qch) | Yes (cycle alignment) | Bounded by cycle count | Medium | Simple periodic flows |
| ATS (802.1Qcr) | No | Bounded, per-flow | Medium | Mixed periodic and sporadic traffic |
| Strict priority only | No | Unbounded under load | Very low | Best-effort prioritization |

**Conclusion**

The Time-Aware Shaper provides the strongest determinism among TSN shapers by giving scheduled traffic exclusive, synchronized transmission windows at each egress port. Its effectiveness rests on three engineering foundations: accurate network-wide time (gPTP), carefully synthesized gate schedules that account for guard bands and per-hop offsets, and protective measures (Qci, preemption) that keep the windows clean. The price is configuration complexity, so centralized schedule computation and distribution are practically essential in networks beyond a handful of bridges.

**Related Topics**

- IEEE 802.1Qbu and IEEE 802.3br frame preemption
- IEEE 802.1Qci per-stream filtering and policing
- IEEE 802.1Qch cyclic queuing and forwarding
- IEEE 802.1Qcr asynchronous traffic shaping
- IEEE 802.1Qcc stream reservation and centralized configuration (CUC/CNC)
- IEEE 802.1CB frame replication and elimination for reliability
- Schedule synthesis algorithms (ILP, SMT, heuristic) and hyperperiod analysis
- Linux TSN stack: `taprio`, `etf`, `mqprio`, and PHC synchronization
- Worst-case latency analysis and network calculus for TSN
- IEC/IEEE 60802 TSN profile for industrial automation