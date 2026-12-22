## Grandmaster and Clock Hierarchy Design


A **grandmaster (GM)** is the clock at the root of a time-distribution tree. Every other clock in its **PTP domain** (a set of clocks that synchronize to each other and ignore messages from other domains) derives its time from it. A **clock hierarchy** is the arrangement of reference sources, grandmasters, time-aware relays (bridges), and end-station clocks that carries time from the root to every consumer. Designing both determines the accuracy, availability, and fault behavior of every time-dependent function in a robotics or automation network, including coordinated motion, sensor fusion, and the gate schedules of Time-Sensitive Networking (TSN).

Refreshers for terms used throughout:

- **IEEE 1588 PTP:** a protocol that synchronizes clocks by exchanging hardware-timestamped messages. It selects the grandmaster with the **Best Master Clock Algorithm (BMCA)**, which compares the clock attributes advertised in `Announce` messages.
- **gPTP (IEEE 802.1AS):** the PTP profile for bridged TSN networks. It uses layer-2 transport, peer-to-peer link delay measurement, and **time-aware relays** (bridges that terminate and regenerate timing messages on every hop).
- **Time-Aware Shaper (TAS, IEEE 802.1Qbv):** the TSN gate schedule, which only works when all bridges agree on the time.
- **Holdover:** the interval during which a clock keeps time on its own oscillator after losing its reference.

### Design Objectives and Requirements Capture

Before choosing equipment, translate the application into measurable timing requirements.

| Dimension | Question to answer | Typical consequence |
| --- | --- | --- |
| **Relative accuracy** | How closely must two devices agree with each other? | Drives hop depth, hardware timestamping, asymmetry calibration |
| **Absolute accuracy** | How closely must the network agree with UTC or another site? | Drives GNSS quality, cable delay calibration, GM class |
| **Availability** | How long may time be degraded, and what happens then? | Drives holdover oscillator, redundancy architecture |
| **Failover time** | How fast must a failed GM be replaced? | Drives BMCA timers versus hot standby |
| **Scale** | How many devices, hops, and domains? | Drives topology, domain plan |
| **Timescale** | UTC-traceable, TAI, or isolated (arbitrary)? | Drives GM reference choice, UTC offset handling |
| **Security** | Which threats (GNSS spoofing, rogue GM, tampering) apply? | Drives port roles, monitoring, cross-checks |

**Key Points**

- Most control functions only need **relative** accuracy: all devices must agree with each other, not with UTC. A constant error shared by all clocks (for example an uncompensated antenna cable delay) shifts absolute time but cancels in relative comparisons.
- **Absolute** accuracy matters when the plant's timestamps are compared with external systems, other sites, or legal time.
- Write the requirement as a maximum time error over a stated observation condition, not as a single vague "microsecond".

### Reference Timescales and Sources

| Timescale | Relation | Notes |
| --- | --- | --- |
| TAI | Continuous atomic time, no leap seconds | Base of the PTP timescale (epoch 1 January 1970) |
| UTC | TAI minus 37 s (since the last leap second in 2016) | Contains leap seconds; verify the current offset with the IERS bulletins |
| GPS time | TAI minus 19 s | Continuous; GPS time minus UTC is currently 18 s |
| PTP timescale | TAI-based | Carries `currentUtcOffset` to derive UTC |
| ARB (arbitrary) timescale | Free-running, no external relation | For isolated systems |

Typical reference inputs for a grandmaster:

| Source | Strength | Weakness |
| --- | --- | --- |
| GNSS (GPS, Galileo, GLONASS, BeiDou) | Traceable to UTC, globally available | Needs sky view; vulnerable to jamming, spoofing, and constellation faults |
| Upstream PTP (from an external PRTC or carrier service) | Works indoors | Depends on the upstream path and its asymmetry |
| Atomic standards (rubidium, cesium) | Excellent stability and holdover | Cost, size, power, warm-up |
| PPS plus time-of-day from another system | Simple | Requires careful cable delay and cross-checking |
| Network Time Protocol (NTP) | Ubiquitous | Millisecond-level; unsuitable as a precision reference |

### Clock Hierarchy Model

(svg_diagram) A typical four-tier hierarchy for an automation network:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 345" width="700" height="345" font-family="sans-serif" font-size="12">
<title>Clock Hierarchy (svg_diagram)</title>
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Clock Hierarchy (svg_diagram)</text>
<text x="8" y="62" font-weight="bold" fill="currentColor">T0</text>
<text x="8" y="132" font-weight="bold" fill="currentColor">T1</text>
<text x="8" y="212" font-weight="bold" fill="currentColor">T2</text>
<text x="8" y="292" font-weight="bold" fill="currentColor">T3</text>
<rect x="290" y="40" width="180" height="34" fill="#9467bd" opacity="0.4" stroke="currentColor" />
<text x="380" y="61" text-anchor="middle" fill="currentColor">GNSS / UTC reference</text>
<rect x="160" y="110" width="150" height="34" fill="#e8742a" opacity="0.5" stroke="currentColor" />
<text x="235" y="131" text-anchor="middle" fill="currentColor">Primary GM</text>
<rect x="450" y="110" width="150" height="34" fill="#e8742a" opacity="0.5" stroke="currentColor" />
<text x="525" y="131" text-anchor="middle" fill="currentColor">Secondary GM</text>
<line x1="350" y1="74" x2="260" y2="110" stroke="currentColor" stroke-dasharray="5 3" />
<line x1="410" y1="74" x2="500" y2="110" stroke="currentColor" stroke-dasharray="5 3" />
<text x="293" y="86" font-size="10" text-anchor="middle" fill="currentColor">PPS+ToD</text>
<line x1="310" y1="127" x2="450" y2="127" stroke="currentColor" stroke-dasharray="2 3" />
<text x="380" y="121" font-size="10" text-anchor="middle" fill="currentColor">peer / standby</text>
<rect x="90" y="190" width="120" height="34" fill="#1f77b4" opacity="0.35" stroke="currentColor" />
<text x="150" y="211" text-anchor="middle" fill="currentColor">Time-aware bridge</text>
<rect x="290" y="190" width="120" height="34" fill="#1f77b4" opacity="0.35" stroke="currentColor" />
<text x="350" y="211" text-anchor="middle" fill="currentColor">Time-aware bridge</text>
<rect x="490" y="190" width="120" height="34" fill="#1f77b4" opacity="0.35" stroke="currentColor" />
<text x="550" y="211" text-anchor="middle" fill="currentColor">Time-aware bridge</text>
<line x1="215" y1="144" x2="150" y2="190" stroke="currentColor" stroke-width="1.5" />
<line x1="255" y1="144" x2="335" y2="190" stroke="currentColor" stroke-width="1.5" />
<line x1="505" y1="144" x2="365" y2="190" stroke="currentColor" stroke-width="1.5" />
<line x1="545" y1="144" x2="550" y2="190" stroke="currentColor" stroke-width="1.5" />
<rect x="60" y="270" width="90" height="34" fill="#2ca02c" opacity="0.35" stroke="currentColor" />
<text x="105" y="291" text-anchor="middle" fill="currentColor">Controller</text>
<rect x="170" y="270" width="90" height="34" fill="#2ca02c" opacity="0.35" stroke="currentColor" />
<text x="215" y="291" text-anchor="middle" fill="currentColor">Drive</text>
<rect x="300" y="270" width="90" height="34" fill="#2ca02c" opacity="0.35" stroke="currentColor" />
<text x="345" y="291" text-anchor="middle" fill="currentColor">Sensor</text>
<rect x="440" y="270" width="90" height="34" fill="#2ca02c" opacity="0.35" stroke="currentColor" />
<text x="485" y="291" text-anchor="middle" fill="currentColor">Camera</text>
<rect x="560" y="270" width="90" height="34" fill="#2ca02c" opacity="0.35" stroke="currentColor" />
<text x="605" y="291" text-anchor="middle" fill="currentColor">I/O node</text>
<line x1="130" y1="224" x2="105" y2="270" stroke="currentColor" stroke-width="1.5" />
<line x1="170" y1="224" x2="215" y2="270" stroke="currentColor" stroke-width="1.5" />
<line x1="350" y1="224" x2="345" y2="270" stroke="currentColor" stroke-width="1.5" />
<line x1="530" y1="224" x2="485" y2="270" stroke="currentColor" stroke-width="1.5" />
<line x1="570" y1="224" x2="605" y2="270" stroke="currentColor" stroke-width="1.5" />
<text x="350" y="334" text-anchor="middle" fill="currentColor">T0 reference, T1 grandmasters, T2 time-aware bridges, T3 end-station clocks</text>
</svg>

| Tier | Role | Design concern |
| --- | --- | --- |
| T0 | Reference (GNSS, atomic standard, upstream PRTC) | Quality, integrity, redundancy of the source |
| T1 | Grandmaster(s) | Oscillator, holdover, clock class advertised, priority scheme |
| T2 | Time-aware bridges (boundary clocks or gPTP relays) | Per-hop error, hop depth, timestamping, asymmetry |
| T3 | End-station clocks (controllers, drives, sensors, cameras) | Servo quality, how the application consumes time |

### Grandmaster Architecture

```mermaid
flowchart LR
    ANT[GNSS antenna<br/>multi-band, lightning protection] --> RX[GNSS timing receiver<br/>multi-constellation]
    RX -->|1 PPS + time of day| DISC[Discipline loop]
    OSC[Oscillator<br/>OCXO / rubidium / cesium] --> DISC
    DISC --> OSC
    DISC --> PHC[PTP hardware clock]
    PHC --> TS[Hardware timestamping MAC/PHY]
    TS --> PTP[PTP / gPTP stack<br/>BMCA, Announce, Sync]
    MON[Integrity monitor<br/>GNSS quality, PPS vs oscillator,<br/>holdover state] --> PTP
    RX --> MON
    PTP --> NET[Network port(s)]
    PHC -->|PPS / 10 MHz out| APP[Local instruments]
```

#### Components

- **GNSS antenna and receiver:** use a timing-grade, multi-constellation receiver, preferably multi-band, with a position-hold ("timing") mode after a self-survey. Siting needs a clear sky view and lightning protection. Any antenna cable and splitter delay must be compensated; at roughly 5 ns per meter, an uncompensated 30 m cable adds about 150 ns of constant error. This shifts absolute time but not relative time between clocks.
- **Disciplined oscillator:** the oscillator holds time when GNSS is lost. The receiver's PPS steers it, and the PHC follows it.
- **PTP hardware clock and timestamping:** timestamps are taken in hardware at the MAC/PHY boundary so the GM's transmit timestamps are accurate.
- **Integrity monitor:** compares PPS against the oscillator, tracks satellite count and signal quality, and sets the advertised clock quality.
- **Interfaces:** PPS and 10 MHz outputs for instruments, management interface, and one or more PTP ports.

#### Oscillator Selection and Holdover

When the reference is lost, the clock drifts. With a constant fractional frequency offset $y$, the accumulated time error is:

$$\Delta t = y \cdot t \qquad\Rightarrow\qquad t_{hold} = \frac{\Delta t_{budget}}{y}$$

A more realistic model includes initial phase error $x_0$, residual frequency offset $y_0$, and aging rate $D$:

$$x(t) = x_0 + y_0\,t + \tfrac{1}{2}\,D\,t^2$$

**Example**

```python
import math

BUDGET_S = 1e-6   # 1 microsecond time-error budget

def fmt(seconds):
    if seconds < 120:
        return f"{seconds:.0f} s"
    if seconds < 7200:
        return f"{seconds/60:.1f} min"
    if seconds < 172800:
        return f"{seconds/3600:.1f} h"
    return f"{seconds/86400:.1f} days"

print("Constant frequency offset only:")
for name, y in [("TCXO", 1e-7), ("OCXO", 1e-9), ("Rubidium", 1e-10), ("Cesium", 1e-12)]:
    t = BUDGET_S / y
    print(f"  {name:<9} y = {y:.0e}  ->  {fmt(t)}")

# Quadratic model: x(t) = x0 + y0*t + 0.5*D*t^2
x0, y0 = 50e-9, 2e-10
D = 1e-10 / 86400          # aging: 1e-10 per day, in 1/s^2
a, b, c = 0.5 * D, y0, x0 - BUDGET_S
t = (-b + math.sqrt(b * b - 4 * a * c)) / (2 * a)
print("\nOCXO with initial phase error, residual offset and aging:")
print(f"  x0 = {x0*1e9:.0f} ns, y0 = {y0:.0e}, aging = 1e-10/day")
print(f"  time to reach 1 us: {fmt(t)}")
```

**Output**

```plaintext
Constant frequency offset only:
  TCXO      y = 1e-07  ->  10 s
  OCXO      y = 1e-09  ->  16.7 min
  Rubidium  y = 1e-10  ->  2.8 h
  Cesium    y = 1e-12  ->  11.6 days

OCXO with initial phase error, residual offset and aging:
  x0 = 50 ns, y0 = 2e-10, aging = 1e-10/day
  time to reach 1 us: 78.1 min
```

The offsets used are illustrative values for the start of holdover. Real figures depend on the oscillator, temperature stability, how well it was disciplined, and aging.

| Oscillator | Holdover character | Typical use |
| --- | --- | --- |
| TCXO | Seconds to minutes within a microsecond | Low-cost end stations |
| OCXO | Tens of minutes to hours | Industrial GMs |
| Rubidium | Hours to a day | High-availability GMs |
| Cesium | Days | Reference-grade installations |

### Grandmaster Classes and Quality Indicators

The telecom world standardizes the quality of the primary time source. ITU-T G.8272 defines a PRTC (primary reference time clock) with class A at a maximum time error of 100 ns and class B at 40 ns, and G.8272.1 defines an enhanced PRTC (ePRTC) at 30 ns. The class B PRTC is intended for distributed applications where an ePRTC would not be practical. An ePRTC combines GNSS with an atomic clock and is specified for holdover of up to 14 days within 100 ns, while a class B PRTC relies on multi-band GNSS for improved performance. These values are useful benchmarks for industrial grandmasters even though factory networks seldom need them.

The GM advertises its quality to the PTP domain with `Announce` attributes:

| Attribute | Typical values | Meaning |
| --- | --- | --- |
| `clockClass` | 6 (locked to a primary reference such as GNSS), 7 (was 6, in holdover), 13/14 (application-specific locked/holdover), 248 (default), 255 (slave-only) | Primary quality indicator in BMCA |
| `clockAccuracy` | 0x20 (25 ns), 0x21 (100 ns), 0x23 (1 µs), 0x25 (10 µs), 0xFE (unknown) | Expected accuracy bound |
| `timeSource` | 0x10 atomic clock, 0x20 GNSS, 0x40 serial time code, 0x50 PTP, 0xA0 internal oscillator | Origin of time |
| `offsetScaledLogVariance` | Profile/implementation defined | Stability estimate |

A well-designed GM changes `clockClass` as its state changes, for example from 6 to 7 when GNSS is lost, so that the BMCA can prefer a better source elsewhere.

```mermaid
stateDiagram-v2
    [*] --> Locked: GNSS valid, discipline loop locked
    Locked --> Holdover: GNSS lost or rejected by integrity monitor
    Holdover --> Locked: GNSS restored and verified
    Holdover --> Degraded: holdover budget exhausted
    Degraded --> Locked: reference restored
    Locked: clockClass 6, timeSource GNSS
    Holdover: clockClass 7, timeSource GNSS or oscillator
    Degraded: clockClass 248 or profile-defined degraded class
```

### BMCA and Priority Design

The BMCA compares candidate grandmasters in a fixed order, and the first differing attribute decides:

1. `priority1`
2. `clockClass`
3. `clockAccuracy`
4. `offsetScaledLogVariance`
5. `priority2`
6. `clockIdentity` (final tie-break)

This order has a major design consequence: **`priority1` overrides clock quality**. If the primary GM has the lower `priority1`, it stays the grandmaster even after it loses GNSS and degrades to holdover, while a healthy backup is ignored. Use `priority2` to express the primary/standby preference and keep `priority1` equal, so that a degraded `clockClass` triggers failover.

**Example**

```python
from collections import namedtuple

Clock = namedtuple("Clock", "name priority1 clock_class accuracy variance priority2 identity")

def key(c):
    # Lower value wins at every step; clockIdentity is the final tie-break
    return (c.priority1, c.clock_class, c.accuracy, c.variance, c.priority2, c.identity)

def best(clocks):
    return min(clocks, key=key).name

def scenario(title, p1_a, p2_a, p1_b, p2_b):
    print(title)
    a = Clock("GM-A", p1_a, 6, 0x21, 0x4E5D, p2_a, "00:11:22:ff:fe:00:00:0a")
    b = Clock("GM-B", p1_b, 6, 0x21, 0x4E5D, p2_b, "00:11:22:ff:fe:00:00:0b")
    print(f"  both locked to GNSS (class 6): grandmaster = {best([a, b])}")
    a_hold = a._replace(clock_class=7)   # A loses GNSS, enters holdover (class 7)
    print(f"  GM-A in holdover (class 7):    grandmaster = {best([a_hold, b])}")

scenario("Design 1: preference through priority1 (A=100, B=110)", 100, 128, 110, 128)
scenario("Design 2: equal priority1, preference through priority2 (A=100, B=110)", 128, 100, 128, 110)
```

**Output**

```plaintext
Design 1: preference through priority1 (A=100, B=110)
  both locked to GNSS (class 6): grandmaster = GM-A
  GM-A in holdover (class 7):    grandmaster = GM-A
Design 2: equal priority1, preference through priority2 (A=100, B=110)
  both locked to GNSS (class 6): grandmaster = GM-A
  GM-A in holdover (class 7):    grandmaster = GM-B
```

A recommended scheme (values are examples; follow the applicable profile's defaults and ranges):

| Role | priority1 | priority2 | clockClass behavior |
| --- | --- | --- | --- |
| Primary GM | Same as secondary (for example 128) | Lower (for example 100) | 6 when locked, 7 in holdover |
| Secondary GM | Same as primary | Higher (for example 110) | 6 when locked, 7 in holdover |
| Other GM-capable devices (last resort) | 200 | 128 | 248 |
| End stations | 248 or 255 | 248 | Slave-only (255) or non-GM-capable |

Make end stations **unable to become grandmaster** (slave-only, or non-GM-capable in gPTP) so that a misconfigured or compromised device cannot take over the domain.

### Redundancy Architectures

| Architecture | How failover works | Failover time | Notes |
| --- | --- | --- | --- |
| **BMCA, active/standby** | Standby takes over when the primary's `Announce` messages time out or its class degrades | Announce timeout plus convergence plus servo re-lock | Simplest; time may step or slew when the source changes |
| **Static port roles (external port configuration)** | Management fixes the tree; GM changes are management-driven | Management-dependent | Deterministic tree; no BMCA surprises |
| **Dual-domain hot standby** | Two domains with independent GMs run simultaneously; clients follow both and switch when one is unhealthy | Near-immediate | Needs client support and domain-quality checks |
| **Dual-homed GM / redundant paths** | Redundant links via a ring protocol or Frame Replication and Elimination | Dependent on the topology protocol | Protects the path, not the source |

Failover time for the BMCA approach is approximately:

$$t_{failover} \approx N_{timeout}\cdot T_{announce} + t_{BMCA} + t_{servo}$$

With three missed intervals and a 1 s `Announce` period (a typical gPTP setting) the detection alone takes about 3 s, and about 6 s with the 2 s default of the IEEE 1588 default profile. Faster `Announce` rates shorten failover at the cost of more control traffic.

The IEEE 802.1ASdm hot standby amendment specifies hot standby without the BMCA for time-aware systems, including mechanisms that determine whether a gPTP domain has sufficient quality to be used for hot standby. Its managed objects are defined in the `ieee802-dot1as-hs` YANG module, published as part of that amendment. Hot standby was introduced together with clock drift error reduction in the same amendment. [Unverified] Support in specific bridge and end-station products varies; confirm it before designing around it.

**Key Points**

- Redundancy must cover the **source** (GNSS and oscillator), the **grandmaster device**, and the **path**. Covering only one leaves the others as single points of failure.
- Place the primary and secondary GMs on **different power feeds, antennas, and network attachment points** where possible.
- Decide in advance what clients do when time jumps: slew, step, or flag.

### Hierarchy Depth, Topology, and Error Budgeting

#### Relative versus Absolute Error

Errors on segments **shared** by two clocks' paths from the GM are common to both and cancel in their relative error. Only the non-shared segments contribute. Therefore:

- Absolute error of a clock = sum of errors on its whole path from the GM.
- Relative error between two clocks = sum of errors on the two non-shared path portions.

For $n$ error sources, a worst-case linear bound and a root-sum-square (RSS) estimate for independent random errors are:

$$\epsilon_{lin} = \sum_i \epsilon_i \qquad \epsilon_{rss} = \sqrt{\sum_i \epsilon_i^2}$$

**Example**

```python
import math

# Planning figures (ns): illustrative design assumptions, not measured values
BRIDGE_TE = 20      # max time error added per time-aware bridge hop
ENDPOINT_TE = 30    # max time error of an end-station clock vs. its upstream port
CABLE_NS_PER_M = 5.0
def asym_error(length_mismatch_m):
    return CABLE_NS_PER_M * length_mismatch_m / 2   # half the delay asymmetry

link_asym = asym_error(2)            # 2 m length mismatch on a link -> 5 ns

def path_error(bridge_hops, links):
    linear = bridge_hops * BRIDGE_TE + ENDPOINT_TE + links * link_asym
    rss_terms = [BRIDGE_TE] * bridge_hops + [ENDPOINT_TE] + [link_asym] * links
    rss = math.sqrt(sum(t * t for t in rss_terms))
    return linear, rss

# Two end stations hanging off different branches below a shared bridge.
shared_hops = 2
a_hops, b_hops = 3, 3                 # bridge hops below the shared point
a_links, b_links = a_hops + 1, b_hops + 1

la, ra = path_error(a_hops, a_links)
lb, rb = path_error(b_hops, b_links)
abs_linear = shared_hops * BRIDGE_TE + la
print(f"link asymmetry error per 2 m mismatch : {link_asym:.1f} ns")
print(f"error of one branch (non-shared part) : linear {la:.0f} ns, RSS {ra:.1f} ns")
print(f"relative error between A and B        : linear {la + lb:.0f} ns, RSS {math.sqrt(ra**2 + rb**2):.1f} ns")
print(f"absolute error of A vs. the GM        : linear {abs_linear:.0f} ns")
```

**Output**

```plaintext
link asymmetry error per 2 m mismatch : 5.0 ns
error of one branch (non-shared part) : linear 110 ns, RSS 46.9 ns
relative error between A and B        : linear 220 ns, RSS 66.3 ns
absolute error of A vs. the GM        : linear 150 ns
```

The linear figure is the conservative design bound. The RSS figure assumes independent zero-mean errors, which is optimistic because constant biases such as cable asymmetry add linearly. [Inference] Treat the RSS value as an expectation and the linear value as the guarantee.

#### Topology and Placement Guidelines

- **Place the GM near the topological center** so the maximum hop count to any end station is minimized. Shorter paths reduce accumulated error and failure exposure.
- **Group time-critical devices under a common upstream bridge** so their relative error excludes the shared upstream portion.
- **Make every device on the timing path time-aware.** Link-local peer delay frames are not forwarded by ordinary bridges, so an unaware bridge splits the tree.
- **Keep link lengths and media matched** on redundant paths; unequal paths cause an offset step when the active path changes.
- **Limit depth.** Telecom networks, for example, bound the number of boundary clocks in a chain; a class D telecom boundary clock is specified at a maximum low-pass-filtered time error of 5 ns, while end applications of the telecom time/phase architecture require ±1.5 µs overall. Compare any hop-count plan against the per-device error you can actually obtain.

### Multi-Domain Designs

A network may carry several PTP domains at once. Typical uses:

| Domain purpose | GM | Notes |
| --- | --- | --- |
| **Global time** | GNSS-disciplined GM | UTC/TAI-traceable time for logging and cross-system correlation |
| **Working clock** | A local GM (possibly free-running) | A cell-local timebase for tightly coupled machines that does not step when the global source changes |
| **Redundant copy** | Second GM | Hot standby partner of the primary domain |

Rules for a multi-domain plan:

1. Assign domain numbers according to the applicable profile; profiles reserve specific numbers and roles. The industrial automation profile IEC/IEEE 60802 builds on gPTP, and its 2026 edition was published in mid-2026. [Unverified] Consult it for the mandatory domains and which devices must support them.
2. Keep each domain's GM and port roles independent so a fault in one domain does not disturb another.
3. In gPTP, peer delay measurements can be shared across domains (a common link delay service), so adding domains does not multiply the link measurement traffic.
4. Decide which domain each application consumes and how it behaves if that domain is unavailable.

### GNSS Antenna, Distribution, and GNSS-Denied Environments

- **Siting:** roof or mast with a wide, unobstructed view; avoid reflective surfaces that cause multipath; add surge protection and a proper ground.
- **Cabling:** use low-loss cable, an in-line amplifier only when needed, and **calibrate total delay**. Prefer short runs; use fiber-optic GNSS signal extension for long distances.
- **Inside buildings and underground:** factories, tunnels, and underground facilities often lack sky view. Options are a roof antenna with signal extension, an external PRTC feeding PTP over the network, or a local atomic clock providing an isolated (ARB) timescale that is periodically compared with an external reference.
- **GNSS-denied operation:** design a defined behavior: continue on holdover, advertise degraded class, and alarm when the holdover budget is about to expire.

### Security and Integrity Design

Time is a critical dependency, so the time source needs protection.

- **GNSS vulnerabilities:** receivers can be jammed or spoofed, and constellation-level faults have happened. As an example from the timing community, a January 2016 GPS segment error produced a 13 µs error in the UTC offset broadcast. Defense in depth means multi-constellation and multi-band receivers, anti-spoofing features, comparison against a holdover clock or second reference, and rejecting sudden jumps.
- **Integrity cross-checks:** compare GNSS-derived time with the local oscillator's expectation and with an independent source; if they disagree beyond a threshold, enter holdover and alarm instead of propagating the suspect time.
- **Network:** restrict which ports may accept or send `Announce`, use static port roles toward untrusted equipment, protect links (for example MACsec, accounting for its latency), and keep the GM management plane isolated.
- **Physical:** secure the GM, antenna, and cabling; they are a single point of failure and an attack surface.
- **Monitoring:** alarm on unexpected GM identity, clock class, time-base change, or sudden offset.

### Configuration Examples with linuxptp

`ts2phc` disciplines a PTP hardware clock (PHC) from a GNSS receiver's PPS and NMEA time; `ptp4l` then serves that clock over gPTP.

```ini
# ts2phc.cfg : PPS from the receiver steers the NIC PHC
[global]
use_syslog          0
verbose             1
ts2phc.pulsewidth   100000000

[nmea]
ts2phc.master       1
ts2phc.nmea_serialport /dev/ttyGPS0

[eth0]
ts2phc.channel      0
ts2phc.extts_polarity rising
```

```ini
# gm.cfg : primary grandmaster, gPTP over layer 2
[global]
domainNumber        0
transportSpecific   0x1
network_transport   L2
delay_mechanism     P2P
time_stamping       hardware
priority1           128
priority2           100
clockClass          6
clockAccuracy       0x21
timeSource          0x20
utc_offset          37
logAnnounceInterval 0
logSyncInterval     -3
```

```bash
ts2phc -f ts2phc.cfg -m &
ptp4l  -i eth0 -f gm.cfg -m

# A supervisor (for example a script watching GNSS and oscillator state) can
# degrade the advertised class when GNSS is lost:
pmc -u -b 0 -t 1 'SET GRANDMASTER_SETTINGS_NP clockClass 7 clockAccuracy 0x21 \
    offsetScaledLogVariance 0xffff currentUtcOffset 37 leap61 0 leap59 0 \
    currentUtcOffsetValid 1 ptpTimescale 1 timeTraceable 1 frequencyTraceable 0 \
    timeSource 0x20'
pmc -u -b 0 -t 1 'GET GRANDMASTER_SETTINGS_NP'
```

**Output**

```plaintext
ts2phc[812.4]: nmea delay: 85000000 ns
ts2phc[813.0]: eth0 master offset          2 s2 freq      -3
ts2phc[814.0]: eth0 master offset         -1 s2 freq      -2
ptp4l[815.2]: selected local clock 001122.fffe.00000a as best master
```

These logs are illustrative. Option names, supported hardware, and defaults vary by `linuxptp` version and NIC, so verify against the installed version's documentation and the NIC's capabilities (`ethtool -T`).

### Monitoring and Validation

| Metric | Source | What it indicates |
| --- | --- | --- |
| GNSS status: satellites tracked, signal-to-noise, position/time quality | Receiver | Reference health |
| PPS versus oscillator error | GM | Lock quality, early spoofing indication |
| GM state and `clockClass` | GM, `Announce` | Locked, holdover, or degraded |
| `offsetFromMaster`, path delay, rate ratio | Each clock | Per-device synchronization health |
| GM identity and time-base indicator changes | Time-aware devices | Unplanned GM change or domain change |
| Port role and link delay changes | Bridges | Topology changes, asymmetry events |

Acceptance tests to run at commissioning and after any change:

1. **Steady state:** measure maximum and RMS time error between representative endpoints with an independent timing probe or PPS comparison.
2. **GM failover:** disable the primary and measure the step, the failover time, and application behavior.
3. **GNSS loss:** disconnect the antenna and verify holdover behavior, class change, alarms, and drift against the oscillator model.
4. **Topology change:** fail a link or bridge and verify reconvergence and error during the change.
5. **Asymmetry check:** verify link length and PHY latency compensation by comparing with a reference.
6. **Long-run test:** log over days to capture temperature and load effects.

### Worked Design Example

**Requirement:** a robot cell network with a 500 ns relative time-error bound between any two controllers or drives, UTC-traceable logging, and tolerance of a one-hour GNSS outage.

| Decision | Choice | Rationale |
| --- | --- | --- |
| Reference | Dual multi-band GNSS receivers on separate antennas | Source redundancy and cross-check |
| GM oscillator | Rubidium | Holdover of hours within the budget (see oscillator table) |
| GM redundancy | Primary and secondary GM, equal `priority1`, `priority2` 100 and 110 | Failover on class degradation |
| Failure semantics | Hot standby on a second domain for the drives | Near-immediate failover for time-critical devices |
| Topology | GM attached to the central bridge; drives and controllers under the same upstream bridges | Short paths; shared-segment errors cancel |
| Budget | Linear bound about 220 ns relative for a three-hop branch (from the budget example), leaving about 280 ns margin | Meets 500 ns with headroom for asymmetry and aging |
| Domains | Global time domain for logging, working-clock domain for drives | Drives unaffected by global time steps |
| Monitoring | Alarms on class change, GM identity change, offset above 150 ns | Early warning |

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause |
| --- | --- |
| Time stays on the degraded primary after GNSS loss | Preference set with `priority1` instead of `priority2` |
| Large constant offset between two machines | Unequal cable lengths or PHY latency (asymmetry), or an unaware device in the path |
| Time jumps by 37 s | Mix of PTP/TAI and UTC time bases in the application or system clock |
| Frequent GM changes | Two clocks with near-equal quality flapping, unstable GNSS, or inconsistent `clockClass` updates |
| Failover slower than required | Long `Announce` interval and timeout; consider shorter intervals or hot standby |
| Both GMs claim the same domain | Missing domain separation or priority plan; check `domainNumber` and role configuration |
| Absolute time is wrong by a fixed amount, relative time is fine | Uncompensated antenna cable or receiver delay |
| Holdover ends earlier than expected | Poorly disciplined oscillator at the moment of GNSS loss, temperature change, or aging |

**Conclusion**

Grandmaster and clock hierarchy design turns timing requirements into an architecture: a trustworthy reference, a grandmaster with an appropriate oscillator and honest quality reporting, a shallow tree of time-aware devices with budgeted error, and a redundancy scheme that covers the source, the grandmaster, and the path. The most consequential decisions are separating relative from absolute accuracy, using `priority2` rather than `priority1` to express GM preference so quality degradation triggers failover, sizing holdover to the outage the application must survive, and monitoring and testing the failure modes before commissioning.

**Related Topics**

- IEEE 1588 PTP mechanisms and BMCA internals
- gPTP (IEEE 802.1AS) time-aware relays, multiple domains, and hot standby
- GNSS timing receivers: survey-in, multipath, spoofing and jamming detection
- Oscillator technology for timing: OCXO, rubidium, and cesium stability and aging
- Time error metrics: cTE, dTE, MTIE, and TDEV
- Telecom timing standards: PRTC, ePRTC, T-BC, and T-GM classes
- Asymmetry calibration and link delay compensation
- TSN schedule dependence on synchronization (Time-Aware Shaper guard bands and margins)
- Resilient and secure time distribution architectures for industrial networks