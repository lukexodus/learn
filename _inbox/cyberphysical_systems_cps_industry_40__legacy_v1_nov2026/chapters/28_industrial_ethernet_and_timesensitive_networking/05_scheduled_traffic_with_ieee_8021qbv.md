## Scheduled Traffic with IEEE 802.1Qbv

### Overview

IEEE 802.1Qbv, "Enhancements for Scheduled Traffic," defines the **Time-Aware Shaper (TAS)** for Ethernet bridges and end stations. It adds a **transmission gate** to each egress queue. Each gate is opened or closed by a **Gate Control List (GCL)** that repeats in a fixed cycle and is driven by a synchronized clock. Because every device in the path shares the same notion of time, a critical frame can be given a reserved transmission window with no contention from other traffic.

The amendment was approved in 2015 and is now part of the consolidated IEEE 802.1Q-2018 standard. TAS is the main TSN mechanism for **deterministic, bounded-latency, low-jitter** delivery of cyclic control traffic. Typical uses are PLC-to-drive motion control, I/O exchange, and robotics in Industry 4.0 cyber-physical systems.

**Key Points**

- Qbv schedules *when* each traffic class may transmit. It does not schedule *how much* bandwidth a class gets (that is the role of credit-based or rate-based shapers).
- It requires a common time base, normally supplied by **IEEE 802.1AS (gPTP)**, a profile of IEEE 1588 that distributes nanosecond-level time across a bridged network.
- The schedule is periodic and is defined by a base time, a cycle time, and an ordered list of (gate-state, duration) entries.
- Guard bands (or frame preemption) are needed so that frames already in flight do not spill into a protected window.

---

### Motivation: Limits of Strict Priority

Standard IEEE 802.1Q bridges use strict-priority transmission selection. A high-priority frame always beats a lower-priority frame that is *waiting*, but it cannot interrupt a lower-priority frame that is *already being transmitted*.

The worst-case blocking per hop by one maximum-size frame is:

$$T_{block}=\frac{(L_{max}+L_{ovh})\cdot 8}{R}$$

where $L_{max}$ is the maximum frame size (1522 bytes with a VLAN tag), $L_{ovh}=20$ bytes (8 bytes preamble and SFD, plus 12 bytes inter-frame gap), and $R$ is the link rate.

| Link rate | $T_{block}$ for a 1522-byte frame |
| --- | --- |
| 100 Mbit/s | 123.36 µs |
| 1 Gbit/s | 12.336 µs |
| 10 Gbit/s | 1.2336 µs |

Over an $h$-hop path the blocking terms accumulate. On a 5-hop 1 Gbit/s line, a high-priority frame can see up to about 61.7 µs of extra worst-case delay and jitter from blocking alone, before counting bursts from other high-priority flows. Control loops with 31.25 µs to 1 ms cycles and microsecond-level jitter budgets cannot tolerate this.

Qbv removes the problem by **closing the gates of competing classes before a protected window opens**. The scheduled frame then finds an idle link.

---

### Architecture of the Egress Port

Each bridge egress port contains:

1. **Priority-to-traffic-class mapping.** The VLAN PCP (3 bits) is mapped to one of up to 8 traffic classes.
2. **One queue per traffic class.**
3. **A transmission gate per queue.** A gate is either *open* (frames may be selected) or *closed* (frames are held).
4. **Transmission selection.** Among queues that have an open gate and a waiting frame, the selection algorithm picks one. This is typically strict priority, but it can be another algorithm such as the Credit-Based Shaper.
5. **The gate control machinery.** It consists of the GCL, a cycle timer, and the synchronized clock.

```mermaid
flowchart LR
    P["Frame PCP / VLAN priority"] --> M["Priority to traffic class map"]
    M --> Q7["Queue TC7"]
    M --> Q6["Queue TC6"]
    M --> Q0["Queues TC0-TC5"]
    Q7 --> G7["Gate 7"]
    Q6 --> G6["Gate 6"]
    Q0 --> G0["Gates 0-5"]
    G7 --> TS["Transmission selection among open gates"]
    G6 --> TS
    G0 --> TS
    TS --> MAC["MAC and PHY"]
    CLK["gPTP synchronized clock"] --> GCL["Gate Control List and cycle timer"]
    GCL -. "gate states" .-> G7
    GCL -. "gate states" .-> G6
    GCL -. "gate states" .-> G0
```

---

### Gate Control List and Managed Objects

A GCL is an ordered list of entries. Each entry has an **operation**, a **gate-state bit vector** (one bit per traffic class, bit $i$ for TC$i$), and a **time interval** in nanoseconds.

| Operation | Meaning |
| --- | --- |
| `SetGateStates` | Apply the gate-state vector for the interval. |
| `SetAndHoldMAC` | Apply the gate states and hold the preemptable MAC (used with frame preemption, IEEE 802.1Qbu / 802.3br). |
| `SetAndReleaseMAC` | Apply the gate states and release the preemptable MAC. |

The schedule is configured through an **administrative** parameter set that the bridge installs as the **operational** set at a defined time. The main parameters follow the 802.1Q managed-object model and the `ieee802-dot1q-sched` YANG module:

| Parameter | Description |
| --- | --- |
| `GateEnabled` | Enables or disables scheduled operation on the port. |
| `AdminGateStates` / `OperGateStates` | Gate states used when the schedule is disabled or before the list starts. |
| `AdminBaseTime` / `OperBaseTime` | PTP time that anchors the cycle (seconds plus nanoseconds). |
| `AdminCycleTime` / `OperCycleTime` | Cycle length, expressed as a rational number (numerator/denominator, in seconds). |
| `AdminCycleTimeExtension` / `OperCycleTimeExtension` | Maximum time by which the last cycle of an old schedule may be extended during a schedule change, to avoid an abnormally short cycle. |
| `AdminControlList` / `OperControlList` | The ordered GCL entries. |
| `ConfigChange` | Set to true to request that the admin parameters be activated. |
| `ConfigChangeTime` / `ConfigPending` / `ConfigChangeError` | Report when and whether the new schedule takes effect. |
| `TickGranularity` | Time resolution of the hardware timer. |
| `SupportedListMax` | Maximum number of GCL entries the hardware supports. |

**Cycle timing.** Cycle starts occur at:

$$t_{start}(n)=t_{base}+n\cdot T_c,\quad n\in\mathbb{Z}$$

For a schedule being installed, the first cycle is the earliest one starting at or after the configuration-change time. A base time in the past is therefore valid, because the bridge computes the phase from it. The $k$-th entry becomes active at:

$$t_k(n)=t_{base}+n\cdot T_c+\sum_{i=0}^{k-1}\Delta_i$$

where $\Delta_i$ is the interval of entry $i$.

**List versus cycle length.** If the sum of the intervals is shorter than the cycle time, the final entry's gate states persist until the cycle ends. If the sum is longer, the cycle is truncated at the cycle time.

---

### Worked Schedule: One 1 ms Cycle

Consider a 1 Gbit/s port with a 1 ms cycle:

- **TC7** carries scheduled cyclic control traffic.
- **TC6** carries a second scheduled or alarm class.
- **TC0–TC5** carry best-effort and other traffic.

The final entry closes every gate for 13 µs. This explicit guard band exceeds the 12.336 µs needed to finish one maximum-size best-effort frame, so TC7 is guaranteed an idle link at the start of the next cycle.

| # | Gate states (TC7…TC0) | Hex | Interval | Purpose |
| --- | --- | --- | --- | --- |
| 0 | `1000 0000` | `0x80` | 100 µs | Scheduled control window |
| 1 | `0100 0000` | `0x40` | 300 µs | Second scheduled class |
| 2 | `0011 1111` | `0x3F` | 587 µs | Best effort |
| 3 | `0000 0000` | `0x00` | 13 µs | Guard band |

The total is 1000 µs, which equals $T_c$.

A 128-byte payload with VLAN tag occupies 14 + 4 + 128 + 4 = 150 bytes on the wire plus 20 bytes of preamble and inter-frame gap, which is 170 bytes or 1.36 µs. The 100 µs TC7 window can therefore carry up to $\lfloor 100/1.36\rfloor=73$ such frames. The window uses 10% of the cycle.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 260" width="880" height="260" font-family="sans-serif" font-size="12">
<rect width="880" height="260" fill="#ffffff" />
<text x="440" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Gate Control Cycle, Tc = 1000 µs (svg_diagram)</text>

<text x="10" y="69" fill="`#222222`">TC7 (scheduled)</text>

<text x="10" y="107" fill="`#222222`">TC6 (scheduled)</text>

<text x="10" y="145" fill="`#222222`">TC0-TC5 (best effort)</text>

<text x="10" y="183" fill="`#222222`">All gates closed</text>

<rect x="140" y="50" width="650" height="28" fill="#eeeeee" stroke="#cccccc" />
<rect x="140" y="88" width="650" height="28" fill="#eeeeee" stroke="#cccccc" />
<rect x="140" y="126" width="650" height="28" fill="#eeeeee" stroke="#cccccc" />
<rect x="140" y="164" width="650" height="28" fill="#eeeeee" stroke="#cccccc" />
<rect x="140" y="50" width="65" height="28" fill="#e07b39" />
<text x="172.5" y="69" text-anchor="middle" fill="#ffffff">0x80</text>
<rect x="205" y="88" width="195" height="28" fill="#4a7fd4" />
<text x="302.5" y="107" text-anchor="middle" fill="#ffffff">0x40 · 300 µs</text>
<rect x="400" y="126" width="381.55" height="28" fill="#4f9d73" />
<text x="590" y="145" text-anchor="middle" fill="#ffffff">0x3F · 587 µs</text>
<rect x="781.55" y="164" width="8.45" height="28" fill="#777777" />
<text x="796" y="182" font-size="11" fill="#222222">0x00 · 13 µs</text>
<line x1="205" y1="44" x2="205" y2="215" stroke="#999999" stroke-dasharray="4 3" />
<line x1="400" y1="44" x2="400" y2="215" stroke="#999999" stroke-dasharray="4 3" />
<line x1="781.55" y1="44" x2="781.55" y2="215" stroke="#999999" stroke-dasharray="4 3" />
<line x1="140" y1="215" x2="790" y2="215" stroke="#222222" />
<line x1="140" y1="211" x2="140" y2="219" stroke="#222222" />
<line x1="205" y1="211" x2="205" y2="219" stroke="#222222" />
<line x1="400" y1="211" x2="400" y2="219" stroke="#222222" />
<line x1="781.55" y1="211" x2="781.55" y2="219" stroke="#222222" />
<line x1="790" y1="211" x2="790" y2="219" stroke="#222222" />
<text x="140" y="236" text-anchor="middle" fill="#222222">0</text>
<text x="205" y="236" text-anchor="middle" fill="#222222">100</text>
<text x="400" y="236" text-anchor="middle" fill="#222222">400</text>
<text x="780" y="236" text-anchor="end" fill="#222222">987</text>
<text x="786" y="236" text-anchor="start" fill="#222222">1000 µs</text>
</svg>

---

### Guard Bands and Transmission Overrun

If a best-effort frame starts just before its gate closes, it would **overrun** into the next window and delay the scheduled frame. There are three ways to prevent this.

1. **Implicit (length-aware) guard band.** The hardware only starts a frame if its transmission completes before the gate closes. The 802.1Q model assumes this behavior, and a per-class overrun counter exists for violations. The cost is that the unused tail of the window (up to one maximum-size frame time) cannot be used by large frames.
2. **Explicit guard band.** The schedule contains an all-gates-closed or protected-class-only entry, as in the worked schedule above. This is simple to implement on hardware without length awareness, but it always wastes the full guard time.
3. **Frame preemption (IEEE 802.1Qbu with IEEE 802.3br).** A preemptable frame can be paused at a fragment boundary so an express frame can go out. The guard band then shrinks to roughly the size of a minimum fragment plus overhead, so the window can be much smaller [Inference: on the order of 1 µs at 1 Gbit/s, depending on implementation].

The guard-band time and the resulting loss of bandwidth are:

$$T_{gb}\ge\frac{(L_{max,lower}+L_{ovh})\cdot 8}{R}\qquad U_{gb}=\frac{N_w\cdot T_{gb}}{T_c}$$

where $N_w$ is the number of protected windows per cycle. A schedule with four protected windows per 1 ms cycle on a 1 Gbit/s link loses about $4\cdot12.336/1000\approx4.9\%$ of capacity to guard bands if all are fully wasted. Behavior varies by hardware, so verify how a specific device handles overrun.

---

### Dependence on Time Synchronization

Qbv is only as precise as the clocks that drive it. Gate events on adjacent bridges must align within the synchronization error $\epsilon$. gPTP (IEEE 802.1AS) keeps the PTP hardware clock of each port synchronized to a grandmaster, typically within hundreds of nanoseconds or better in well-designed networks.

Windows must absorb this error. For a window sized for $n$ frames of transmission time $t_f$ each:

$$W\ge n\cdot t_f+2\epsilon$$

Along a path, the opening time of the window on hop $j+1$ must follow the previous hop's window by at least the transmission, propagation, and bridge processing delay plus the clock error:

$$o^{(j+1)}\ge o^{(j)}+d^{(j)}+\delta_{prop}^{(j)}+\delta_{proc}^{max}+\epsilon$$

Cable propagation is about 5 ns per metre. Bridge processing delay is hardware dependent, typically a few microseconds, and usually bounded in the device's datasheet.

---

### Schedule Computation

Computing a network-wide schedule is a combinatorial problem that is NP-hard in general. It is commonly modeled with the following constraints for flows $f$ with period $T_f$, per-link frame duration $d_f^l$, and offset $o_f^l$ on link $l$ (all times in nanoseconds):

- **Hyperperiod:** the schedule repeats every $H=\mathrm{lcm}(T_1,\dots,T_n)$.
- **Frame window:** $0\le o_f^l\le T_f-d_f^l$.
- **Link exclusivity:** for any two frame instances on the same link, one finishes before the other starts:

$$o_i^l+a\,T_i+d_i^l\le o_j^l+b\,T_j\ \ \lor\ \ o_j^l+b\,T_j+d_j^l\le o_i^l+a\,T_i$$

for all $a\in[0,H/T_i)$ and $b\in[0,H/T_j)$.

- **Path order:** a frame cannot be forwarded before it has arrived, so $o_f^{l_{k+1}}\ge o_f^{l_k}+d_f^{l_k}+\delta_{prop}+\delta_{proc}+\epsilon$.
- **End-to-end deadline:** $o_f^{l_{last}}+d_f^{l_{last}}-o_f^{l_{first}}\le D_f$.

Practical approaches are SMT or ILP solvers (for example Z3 or OR-Tools), heuristics, and in a managed network the **Centralized Network Configuration (CNC)** entity of IEEE 802.1Qcc.

**Example** (a single-link schedule for three periodic flows using the Z3 SMT solver; install with `pip install z3-solver`):

```python
from math import lcm
from z3 import Int, Optimize, Or, Sum, sat

RATE_BPS = 1_000_000_000
OVERHEAD_B = 20  # preamble + SFD (8) + inter-frame gap (12)

def tx_ns(frame_bytes):
    return (frame_bytes + OVERHEAD_B) * 8 * 1_000_000_000 // RATE_BPS

# frame_bytes = header + VLAN tag + payload + FCS
flows = [
    {"name": "servo",  "period_ns": 250_000,   "bytes": 150},
    {"name": "io",     "period_ns": 500_000,   "bytes": 100},
    {"name": "safety", "period_ns": 1_000_000, "bytes": 200},
]
H = lcm(*(f["period_ns"] for f in flows))

opt = Optimize()
for f in flows:
    f["d"] = tx_ns(f["bytes"])
    f["o"] = Int(f"o_{f['name']}")
    opt.add(f["o"] >= 0, f["o"] + f["d"] <= f["period_ns"])

for i, a in enumerate(flows):
    for b in flows[i + 1:]:
        for ka in range(H // a["period_ns"]):
            for kb in range(H // b["period_ns"]):
                sa = a["o"] + ka * a["period_ns"]
                sb = b["o"] + kb * b["period_ns"]
                opt.add(Or(sa + a["d"] <= sb, sb + b["d"] <= sa))

opt.minimize(Sum([f["o"] for f in flows]))

if opt.check() == sat:
    m = opt.model()
    for f in flows:
        print(f"{f['name']:7s} offset = {m[f['o']].as_long()} ns, duration = {f['d']} ns")
```

**Output** (the solver may return a different but equally valid assignment if the objective is changed):



```
io      offset = 0 ns, duration = 960 ns
servo   offset = 960 ns, duration = 1360 ns
safety  offset = 2320 ns, duration = 1760 ns
```

The frames are packed back to back at the start of each period. Because all three flows share one gated queue (TC7), the order within the queue must match the transmit order, so the talker must enqueue them in that sequence.

The next function converts frame windows into a GCL. It merges contiguous windows, fills the remaining time with best-effort gates, and inserts a guard band before every protected window.

```python
def merge(windows):
    out = []
    for s, e in sorted(windows):
        if out and s <= out[-1][1]:
            out[-1] = (out[-1][0], max(out[-1][1], e))
        else:
            out.append((s, e))
    return out

def build_gcl(windows, cycle_ns, tt=0x80, be=0x7F, guard=12_336):
    windows = merge(windows)
    gcl, t = [], 0

    def gap_entries(gap, guard_after):
        if gap <= 0:
            return []
        if guard_after and gap > guard:
            return [(be, gap - guard), (0x00, guard)]
        return [(0x00 if guard_after else be, gap)]

    for s, e in windows:
        gcl += gap_entries(s - t, True)
        gcl.append((tt, e - s))
        t = e
    # The tail needs a guard only if a protected window starts at t = 0
    gcl += gap_entries(cycle_ns - t, windows[0][0] == 0)
    assert sum(d for _, d in gcl) == cycle_ns
    return gcl
```

Applied to the solution above across the 1 ms hyperperiod (servo frames at 960 ns + k·250 µs, io frames at 0 and 500 µs, safety at 2320 ns), this produces:

| # | Gate mask | Interval (ns) | Meaning |
| --- | --- | --- | --- |
| 0 | `0x80` | 4 080 | io, servo, safety frames back to back |
| 1 | `0x7F` | 234 544 | Best effort |
| 2 | `0x00` | 12 336 | Guard band |
| 3 | `0x80` | 1 360 | servo (2nd instance) |
| 4 | `0x7F` | 235 344 | Best effort |
| 5 | `0x00` | 12 336 | Guard band |
| 6 | `0x80` | 2 320 | io (2nd instance) + servo (3rd instance) |
| 7 | `0x7F` | 236 304 | Best effort |
| 8 | `0x00` | 12 336 | Guard band |
| 9 | `0x80` | 1 360 | servo (4th instance) |
| 10 | `0x7F` | 235 344 | Best effort |
| 11 | `0x00` | 12 336 | Guard band for the next cycle |

The intervals sum to 1 000 000 ns. This schedule has 12 entries, so a device must support at least that many GCL entries. Hardware GCL capacity differs widely between devices [Inference: commonly tens to a few hundred entries per port], and it is a practical limit on schedule complexity.

---

### Centralized Configuration Workflow

In a full TSN deployment, IEEE 802.1Qcc describes how stream requirements are turned into per-port schedules. The **Centralized User Configuration (CUC)** collects end-station requirements, and the **CNC** computes paths and gate schedules and configures bridges through NETCONF or RESTCONF using YANG models.

```mermaid
sequenceDiagram
    participant T as Talker
    participant L as Listener
    participant U as CUC
    participant C as CNC
    participant B as Bridges
    T->>U: Stream requirements (period, size, max latency)
    L->>U: Subscribe to stream
    U->>C: Join request over UNI
    C->>C: Compute paths and gate schedules
    C->>B: Configure gate parameters (NETCONF / YANG)
    B-->>C: Config applied at ConfigChangeTime
    C-->>U: Result and accumulated latency
    U->>T: Transmit offset and parameters
```

**Schedule change procedure**

1. The CNC writes the new `AdminControlList`, `AdminBaseTime`, and `AdminCycleTime`.
2. It sets `ConfigChange` to true.
3. The bridge activates the new schedule at the first cycle start of the new base time that is at or after the change time. `ConfigPending` is true until then.
4. `AdminCycleTimeExtension` allows the previous cycle to be lengthened slightly so that the transition does not produce a truncated cycle that could expose gates in an unplanned state.

---

### Configuration Examples

**Linux `taprio` qdisc (end station or software bridge).** Linux exposes TAS through the `taprio` queueing discipline. Hardware offload requires NIC and driver support (for example Intel i225/i226 with the `igc` driver, or several industrial SoCs). Syntax and features depend on the kernel and `iproute2` version.

Synchronize the NIC clock and system TAI time first:

```bash
# gPTP (802.1AS) with linuxptp; gPTP.cfg ships with linuxptp
ptp4l -i eth0 -f gPTP.cfg -m &
phc2sys -s eth0 -c CLOCK_REALTIME --transportSpecific=1 -w -m &
```

Then install a schedule that matches the 1 ms example, using three traffic classes mapped onto a 4-queue NIC. Gate masks are bit-per-traffic-class: TC2 is `0x4` (scheduled, SO_PRIORITY 7), TC1 is `0x2` (priority 6), and TC0 is `0x1` (everything else).

```bash
tc qdisc replace dev eth0 parent root handle 100 taprio \
    num_tc 3 \
    map 0 0 0 0 0 0 1 2 0 0 0 0 0 0 0 0 \
    queues 1@0 1@1 1@2 \
    base-time 1000000000000 \
    sched-entry S 04 100000 \
    sched-entry S 02 300000 \
    sched-entry S 01 587000 \
    sched-entry S 00 13000 \
    flags 0x2 \
    clockid CLOCK_TAI
```

`flags 0x2` requests full hardware offload, and `flags 0x1` selects a software-assisted mode with launch-time support. The `base-time` value should be a TAI timestamp in nanoseconds that is aligned to the cycle and sufficiently in the future or past, and it must be the same reference as the rest of the network's schedule. Verify with `tc -s qdisc show dev eth0`.

To tag outgoing frames with a PCP, a VLAN egress map is commonly used so the bridge classifies them correctly:

```bash
ip link add link eth0 name eth0.100 type vlan id 100 \
    egress-qos-map 6:6 7:7
```

**YANG-style bridge configuration (illustrative).** The structure follows the `ieee802-dot1q-sched` module, but exact node names and nesting vary by module revision and vendor implementation, so check the target device's YANG models:

```json
{
  "ietf-interfaces:interfaces": {
    "interface": [{
      "name": "swp1",
      "ieee802-dot1q-sched:gate-parameters": {
        "gate-enabled": true,
        "admin-gate-states": 255,
        "admin-base-time": { "seconds": "1700000000", "nanoseconds": 0 },
        "admin-cycle-time": { "numerator": 1000000, "denominator": 1000000000 },
        "admin-control-list": {
          "gate-control-entry": [
            { "index": 0, "operation-name": "set-gate-states",
              "time-interval-value": 100000, "gate-states-value": 128 },
            { "index": 1, "operation-name": "set-gate-states",
              "time-interval-value": 300000, "gate-states-value": 64 },
            { "index": 2, "operation-name": "set-gate-states",
              "time-interval-value": 587000, "gate-states-value": 63 },
            { "index": 3, "operation-name": "set-gate-states",
              "time-interval-value": 13000, "gate-states-value": 0 }
          ]
        },
        "config-change": true
      }
    }]
  }
}
```

---

### Latency and Jitter Analysis

For a stream that has dedicated, aligned windows on every hop (the "zero-queuing" scheduling style), the end-to-end latency over $n$ hops is the sum of per-hop transmission, propagation, and bridge processing times, plus the clock-error allowance:

$$L_f=\sum_{h=1}^{n}\left(t_{tx}^{(h)}+\delta_{prop}^{(h)}+\delta_{proc}^{(h)}\right)+(n-1)\,\epsilon$$

Jitter is bounded by the clock error and hardware timestamp granularity rather than by competing traffic.

If a frame misses its window, for instance because the talker is not synchronized to the schedule, it waits for the next window and the worst-case added delay is:

$$L_{miss}\le T_c-W+t_f$$

This is why the **end station's transmit time must be aligned with the schedule**, either through a time-triggered application or through launch-time features such as Linux `SO_TXTIME` together with the `etf` qdisc or NIC launch-time offload.

For comparison, a looser "windowed with queuing" design permits several flows to share a window. This uses fewer GCL entries and makes schedule synthesis easier, but the per-hop latency then includes queuing behind other scheduled frames of the same class.

---

### Interaction with Other TSN Standards

| Standard | Relationship to Qbv |
| --- | --- |
| IEEE 802.1AS (gPTP) | Supplies the time base all gates depend on. |
| IEEE 802.1Qbu / IEEE 802.3br | Frame preemption: shrinks guard bands by letting express frames interrupt preemptable ones. The `SetAndHoldMAC` / `SetAndReleaseMAC` GCL operations coordinate the two. |
| IEEE 802.1Qci (PSFP) | Per-stream filtering and policing; stream gates enforce that a talker only sends in its allotted time, protecting the schedule from faulty or malicious senders. |
| IEEE 802.1CB (FRER) | Frame replication and elimination for redundancy; scheduled streams can be replicated over disjoint paths. |
| IEEE 802.1Qav (CBS) | Credit-Based Shaper for bandwidth-shaped audio/video classes; can be the selection algorithm for classes whose gates are open. |
| IEEE 802.1Qch (CQF) | Cyclic Queuing and Forwarding: uses Qbv gates on two alternating queues to achieve bounded latency without per-stream scheduling. |
| IEEE 802.1Qcr (ATS) | Asynchronous Traffic Shaping, a non-time-based alternative for bounded latency without network-wide sync. |
| IEEE 802.1Qcc | Configuration models and the CUC/CNC architecture that compute and distribute Qbv schedules. |

In industrial automation, the joint IEC/IEEE 60802 TSN profile for industrial automation selects TSN features, including Qbv, for converged factory networks. It underpins efforts such as OPC UA FX over TSN and the TSN modes of industrial Ethernet protocols [Unverified: the standardization status of IEC/IEEE 60802 may have advanced since this was written; consult current IEEE/IEC publications].

---

### Verification and Troubleshooting

**Checklist**

1. **Time sync health.** Check the gPTP offset from master (`ptp4l` log) and confirm it stays within the budget used in the schedule design.
2. **Base time and TAI.** Confirm the system clock, PHC, and `CLOCK_TAI` offset (UTC to TAI) agree; a wrong offset shifts the whole schedule.
3. **Priority mapping.** Check that the PCP-to-traffic-class mapping on every hop sends the scheduled stream to the intended gated queue.
4. **Gate-list length and granularity.** Make sure the GCL fits `SupportedListMax` and that all intervals are multiples of `TickGranularity`.
5. **Hardware timestamps.** Capture at the talker and at each hop with hardware timestamping and compare arrival offsets within the cycle to the planned $o_f^l$.
6. **Counters.** Check overrun, dropped-frame, and queue-occupancy counters if the device exposes them.

**Common pitfalls**

- **Talker not aligned to the schedule.** Frames arrive at random phase and wait for the next window, so latency looks like a sawtooth over the cycle.
- **Guard band too small for the largest interfering frame.** Remember jumbo frames and the preamble and gap overhead.
- **Cycle time not a divisor of every flow's period.** The hyperperiod then becomes large or the schedule is infeasible.
- **Non-TSN devices in the path.** Such a device is unaware of the schedule and can introduce uncontrolled queuing.
- **Reconfiguration glitches.** A base time that is too close to the change time or mismatched between bridges can cause a transient cycle with wrong gate states.

---

### Limitations and Trade-offs

- **Synchronization dependence.** Clock faults or a grandmaster change can break the schedule unless redundancy is designed in.
- **Scheduling complexity.** Synthesis effort grows quickly with the number of streams, hops, and distinct periods, and dynamic changes require recomputation and coordinated updates.
- **Bandwidth cost.** Guard bands and fixed windows reduce effective capacity compared with work-conserving scheduling.
- **Hardware limits.** GCL size, timer granularity, and number of traffic queues restrict the schedules a device can realize. Real behavior varies between silicon vendors.
- **End-station requirements.** To get the full benefit, talkers must be time-aware, with an application or driver that sends frames at the scheduled instant.

**Conclusion**

IEEE 802.1Qbv gives Ethernet a time-division mechanism: synchronized, per-queue gates that open and close on a repeating schedule so scheduled traffic gets an uncontended path with bounded latency and very low jitter. Its guarantees depend on precise time synchronization, correct guard-band sizing, aligned end stations, and a feasible network-wide schedule, typically computed and distributed by a central controller. In practice it is combined with frame preemption, per-stream filtering and policing, and frame replication to build deterministic industrial networks.

**Related Topics**

- IEEE 802.1AS (gPTP) time synchronization and grandmaster redundancy
- Frame preemption: IEEE 802.1Qbu and IEEE 802.3br
- Per-Stream Filtering and Policing: IEEE 802.1Qci
- Cyclic Queuing and Forwarding: IEEE 802.1Qch
- Asynchronous Traffic Shaping: IEEE 802.1Qcr
- Centralized Network Configuration and YANG/NETCONF: IEEE 802.1Qcc
- Frame Replication and Elimination for Reliability: IEEE 802.1CB
- Schedule synthesis with SMT, ILP, and heuristic algorithms
- IEC/IEEE 60802 TSN profile for industrial automation
- Launch-time transmission with `SO_TXTIME`, `etf`, and `taprio` on Linux