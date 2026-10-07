## Availability Metrics and Failure Modes


### Introduction

Industrial networks carry control traffic (PLC-to-I/O, drive synchronization, safety telegrams, SCADA polling) where an interruption of a few hundred milliseconds can stop a production line, trip a safety function, or ruin a batch. Designing for high availability starts with two questions:

1. **How do we quantify availability?** This needs metrics, models, and a precise definition of what counts as "down".
2. **How do networks actually fail?** This needs a taxonomy of failure modes, their causes, and how they propagate.

This topic covers the mathematics of availability, the structural models used to predict it, the recovery-time behavior of common redundancy mechanisms, and the failure modes that defeat redundancy in practice.

### Foundational Concepts

#### Fault, Error, Failure

The dependability taxonomy (Avizienis, Laprie, Randell, Landwehr) separates three linked concepts:

| Term | Definition | Industrial network example |
| --- | --- | --- |
| **Fault** | The underlying cause: a defect or adverse condition | Cracked solder joint in a switch PSU; wrong VLAN in a config |
| **Error** | The part of system state that deviates from correct | Corrupted frames, wrong forwarding table entry |
| **Failure** | Delivered service deviates from specification | PLC loses connection to remote I/O; drive faults out |

A fault may stay **dormant** until activated. A fault may be **masked** by redundancy so no failure occurs. This distinction is the basis of fault tolerance: redundancy converts would-be failures into masked errors.

#### The RAMS Attributes

| Attribute | Question answered | Typical metric |
| --- | --- | --- |
| **Reliability** | Will it keep working for a duration? | $R(t)$, MTTF, failure rate $\lambda$ |
| **Availability** | Is it working when needed? | $A$, downtime per year |
| **Maintainability** | How fast can it be restored? | MTTR, repair rate $\mu$ |
| **Safety** | Does it fail without causing harm? | PFD, SFF, SIL |

Availability is a function of both reliability (how often it fails) and maintainability (how long restoration takes). A system can reach high availability by failing rarely, by repairing quickly, or by masking failures through redundancy.

**Key Points**

- Availability measures the fraction of time a service is delivered, not whether components are intact.
- Redundancy masks faults but does not remove the need for repair, because a masked fault leaves the system in a degraded state.
- Network availability differs from application availability. An outage shorter than the application's tolerance may not register as downtime at all.

### Core Availability Metrics

#### Time-Based Metrics

| Metric | Meaning | Notes |
| --- | --- | --- |
| **MTTF** | Mean Time To Failure | Non-repairable items; expected life to first failure |
| **MTBF** | Mean Time Between Failures | Repairable items; $MTBF = MTTF + MTTR$ |
| **MTTR** | Mean Time To Repair/Recover/Restore/Respond | Definition varies by source, so always define it |
| **MTTD** | Mean Time To Detect | Failure onset to detection |
| **MTTA** | Mean Time To Acknowledge | Detection to human/automation engagement |
| **MDT** | Mean Down Time | All-inclusive downtime per event, including logistics |
| **MTBM** | Mean Time Between Maintenance | Includes preventive and corrective actions |
| **$\lambda$** | Failure rate (failures per hour) | $\lambda = 1/MTTF$ under a constant-rate assumption |
| **$\mu$** | Repair rate (repairs per hour) | $\mu = 1/MTTR$ |
| **FIT** | Failures In Time | Failures per $10^9$ device-hours; $\lambda = FIT \times 10^{-9}\ \text{h}^{-1}$ |

MTTR is often decomposed into its components so each can be attacked separately:

$$MTTR = MTTD + T_{\text{response}} + T_{\text{logistics}} + T_{\text{repair}} + T_{\text{verify}}$$

In many plants, $T_{\text{response}}$ (travel, access permits, lockout/tagout) and $T_{\text{logistics}}$ (spare availability) dominate, not the physical swap.

#### The Reliability Function

Under the constant failure rate assumption (valid in a component's useful-life period), time-to-failure is exponentially distributed:

$$R(t) = e^{-\lambda t} = e^{-t/MTBF}$$

**Example**

A managed industrial switch with $MTBF = 200{,}000$ h:

- Probability of surviving one year (8760 h): $R = e^{-8760/200000} = e^{-0.0438} \approx 0.957$, so about 4.3% of units fail per year.
- In a fleet of 1000 such switches, the expected number of failures per year is $1000 \times 8760 / 200000 = 43.8$.
- Probability that a unit survives until $t = MTBF$: $e^{-1} \approx 36.8\%$.

An MTBF of 200,000 h (about 22.8 years) does not mean a unit lasts 22.8 years. It is a statistical rate that matters mainly for fleet-level failure planning.

#### Steady-State Availability

For a repairable component with an exponential time to failure and an exponential time to repair, a two-state Markov model (Up ⇄ Down) gives at steady state $\pi_{Up}\,\lambda = \pi_{Down}\,\mu$ with $\pi_{Up} + \pi_{Down} = 1$:

$$A = \frac{\mu}{\lambda + \mu} = \frac{MTBF}{MTBF + MTTR}$$



$$U = 1 - A \approx \frac{MTTR}{MTBF} \quad (MTTR \ll MTBF)$$

```mermaid
stateDiagram-v2
    [*] --> Up
    Up --> Down: failure, rate lambda
    Down --> Up: repair, rate mu
```

**Example**

Switch with $MTBF = 200{,}000$ h and $MTTR = 4$ h:

$$A = \frac{200000}{200004} = 0.99998,\qquad U = 2\times 10^{-5}$$



$$\text{Downtime per year} = 8760 \times 2\times10^{-5} = 0.1752\ \text{h} \approx 10.5\ \text{min}$$

#### Variants of Availability

| Variant | Formula | Includes |
| --- | --- | --- |
| **Inherent** $A_i$ | $\dfrac{MTBF}{MTBF+MTTR}$ | Corrective repair only; ideal support assumed |
| **Achieved** $A_a$ | $\dfrac{MTBM}{MTBM+\bar{M}}$ | Corrective and preventive maintenance times |
| **Operational** $A_o$ | $\dfrac{MTBM}{MTBM+MDT}$ | Everything, including logistics and administrative delay |

Vendors typically quote inherent availability. Plant operations experience operational availability. The gap between them is largely spare-part and response logistics.

#### The "Nines" and Allowed Downtime

| Availability | Unavailability | Downtime per year (365 d) | Downtime per 30-day month |
| --- | --- | --- | --- |
| 99% | $10^{-2}$ | 87.6 h (3.65 d) | 7.2 h |
| 99.9% | $10^{-3}$ | 8.76 h | 43.2 min |
| 99.95% | $5\times10^{-4}$ | 4.38 h | 21.6 min |
| 99.99% | $10^{-4}$ | 52.56 min | 4.32 min |
| 99.999% | $10^{-5}$ | 5.26 min | 25.9 s |
| 99.9999% | $10^{-6}$ | 31.5 s | 2.6 s |

Which of these is required depends on the process. Continuous-process plants (chemicals, power) tend to demand the upper rows. Discrete manufacturing may tolerate brief interruptions if buffers exist. [Inference: exact targets are site- and contract-specific.]

**Key Points**

- Higher availability is bounded by detection, decision, and repair time, not just component quality.
- Downtime budgets shrink by 10× for each additional nine, so the design approach changes qualitatively above roughly four nines: automated recovery becomes mandatory because human response is too slow.
- Always state the measurement window, the treatment of planned maintenance, and the outage-duration threshold when quoting availability.

### Availability Modeling of Network Structures

#### Reliability Block Diagrams

A Reliability Block Diagram (RBD) represents which components must work for the service to work. A path from source to sink through working blocks means the service is up.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img">
<title>Reliability Block Diagrams: Series vs Parallel (svg_diagram)</title>
<rect x="0" y="0" width="720" height="340" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Reliability Block Diagrams (svg_diagram)</text>
<text x="20" y="56" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Series: all blocks must work</text>
<line x1="20" y1="95" x2="60" y2="95" stroke="#333333" stroke-width="2" />
<rect x="60" y="75" width="110" height="40" fill="#e8f0fe" stroke="#333333" stroke-width="1.5" />
<text x="115" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Access Switch</text>
<line x1="170" y1="95" x2="220" y2="95" stroke="#333333" stroke-width="2" />
<rect x="220" y="75" width="110" height="40" fill="#e8f0fe" stroke="#333333" stroke-width="1.5" />
<text x="275" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Uplink Cable</text>
<line x1="330" y1="95" x2="380" y2="95" stroke="#333333" stroke-width="2" />
<rect x="380" y="75" width="110" height="40" fill="#e8f0fe" stroke="#333333" stroke-width="1.5" />
<text x="435" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Core Switch</text>
<line x1="490" y1="95" x2="540" y2="95" stroke="#333333" stroke-width="2" />
<text x="560" y="99" font-family="Arial, sans-serif" font-size="13" fill="#111111">A = A1 × A2 × A3</text>
<text x="20" y="150" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Parallel: at least one path must work</text>
<line x1="20" y1="225" x2="60" y2="225" stroke="#333333" stroke-width="2" />
<line x1="60" y1="190" x2="60" y2="260" stroke="#333333" stroke-width="2" />
<line x1="60" y1="190" x2="90" y2="190" stroke="#333333" stroke-width="2" />
<rect x="90" y="170" width="160" height="40" fill="#e6f4ea" stroke="#333333" stroke-width="1.5" />
<text x="170" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Path A (Switch + Cable)</text>
<line x1="250" y1="190" x2="290" y2="190" stroke="#333333" stroke-width="2" />
<line x1="60" y1="260" x2="90" y2="260" stroke="#333333" stroke-width="2" />
<rect x="90" y="240" width="160" height="40" fill="#e6f4ea" stroke="#333333" stroke-width="1.5" />
<text x="170" y="264" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Path B (Switch + Cable)</text>
<line x1="250" y1="260" x2="290" y2="260" stroke="#333333" stroke-width="2" />
<line x1="290" y1="190" x2="290" y2="260" stroke="#333333" stroke-width="2" />
<line x1="290" y1="225" x2="330" y2="225" stroke="#333333" stroke-width="2" />
<text x="350" y="229" font-family="Arial, sans-serif" font-size="13" fill="#111111">A = 1 − (1 − A1)(1 − A2)</text>
<text x="20" y="315" font-family="Arial, sans-serif" font-size="12" fill="#555555">Assumes independent failures; common-cause failures reduce the parallel benefit.</text>
</svg>

**Series** (no redundancy):

$$A_{\text{series}} = \prod_{i=1}^{n} A_i \approx 1 - \sum_{i=1}^{n} U_i$$

**Parallel** (independent, ideal switchover):

$$A_{\text{parallel}} = 1 - \prod_{i=1}^{n}(1 - A_i)$$

**k-out-of-n** (at least $k$ of $n$ identical units of availability $A$ must work):

$$A_{k/n} = \sum_{i=k}^{n} \binom{n}{i} A^{i} (1-A)^{n-i}$$

**Example: series chain and redundant pair**

A path with five devices in series, each $A = 0.99998$ ($U = 2\times10^{-5}$):

$$A_{\text{path}} \approx 1 - 5 \times 2\times10^{-5} = 0.9999 \quad(\approx 52.6\ \text{min/year})$$

Duplicating that path in parallel with ideal, independent failure behavior:

$$U = (10^{-4})^2 = 10^{-8} \Rightarrow A = 0.99999999$$

That ideal figure is rarely achievable. See the common-cause model below.

#### Ring Topology Example

For a ring of $n$ links, each with availability $A_l$, two nodes separated by $k$ links on one arc and $n-k$ on the other communicate as long as at least one arc is intact:

$$A_{\text{pair}} = 1 - \left(1 - A_l^{\,k}\right)\left(1 - A_l^{\,n-k}\right)$$

**Example**

- Ring with $n = 10$ links, $A_l = 0.99999$ ($U_l = 10^{-5}$), nodes separated by $k = 3$ and $7$ links.
- Line topology (only the 3-link path exists): $U \approx 3\times10^{-5}$, about 15.8 min/year.
- Ring: $U \approx (3\times10^{-5})(7\times10^{-5}) = 2.1\times10^{-9}$, about 0.066 s/year of structural double-fault downtime.

This structural model omits recovery-time outages. Each failure on the active path causes a reconvergence gap:

$$U_{\text{recovery}} \approx \sum_i \lambda_i\, T_{\text{rec},i}$$

With $MTTR = 8$ h per link, $\lambda_l = U_l/MTTR = 1.25\times10^{-6}\ \text{h}^{-1}$. For 10 links, $\lambda_{\text{total}} = 1.25\times10^{-5}\ \text{h}^{-1} \approx 0.11$ events/year. With a 200 ms ring recovery, that adds about 22 ms/year, comparable in magnitude to the double-fault term.

#### Common-Cause Failures (Beta-Factor Model)

Redundant paths are rarely independent. Shared power feeds, shared cable trays or conduits, identical firmware, and identical configuration templates create common-cause failures (CCF). The beta-factor model assumes a fraction $\beta$ of each unit's failure rate is common to both:

$$U_{\text{redundant pair}} \approx \beta\, U_{\text{single}} + \left[(1-\beta)\,U_{\text{single}}\right]^2$$

**Example**

Two paths each with $U_{\text{single}} = 10^{-4}$ and $\beta = 5\%$:

- Common-cause term: $0.05 \times 10^{-4} = 5\times10^{-6}$
- Independent term: $(0.95\times 10^{-4})^2 \approx 9\times10^{-9}$
- $U \approx 5.0\times10^{-6}$, so $A \approx 0.999995$, about 2.6 min/year.

The ideal $10^{-8}$ collapses by more than two orders of magnitude, and the common-cause term dominates. Reducing $\beta$ (diverse routing, separate power sources, firmware diversity) buys more availability than adding a third path. [Inference: $\beta$ values must be estimated per site; 1–10% is a commonly cited range for engineering studies.]

#### Imperfect Failover: the Coverage Factor

Redundancy only masks a fault if failure detection and switchover succeed. Let $c$ be the coverage, the probability that a failure is detected and recovered automatically. Uncovered failures cause an outage lasting until manual recovery ($T_u$).

```mermaid
stateDiagram-v2
    [*] --> Both_Up
    Both_Up --> One_Up: covered failure, rate 2*lambda*c
    Both_Up --> Outage_Uncovered: uncovered failure, rate 2*lambda*(1-c)
    One_Up --> Both_Up: repair, rate mu
    One_Up --> Outage_Double: second failure, rate lambda
    Outage_Double --> One_Up: repair, rate mu
    Outage_Uncovered --> Both_Up: manual recovery, rate 1/Tu
```

For $\lambda T_u \ll 1$, the dominant approximation is:

$$U_{\text{sys}} \approx \underbrace{2\lambda(1-c)\,T_u}_{\text{uncovered failures}} + \underbrace{U^2}_{\text{double failure}}$$

**Example**

- $\lambda = 5\times10^{-6}\ \text{h}^{-1}$ (MTBF 200,000 h), $MTTR = 4$ h so $U = 2\times10^{-5}$
- Coverage $c = 0.95$, manual recovery $T_u = 4$ h
- Uncovered term: $2 \times 5\times10^{-6} \times 0.05 \times 4 = 2\times10^{-6}$, about 63 s/year
- Double-failure term: $U^2 = 4\times10^{-10}$, about 0.013 s/year

The coverage term is about 5000 times larger. In real designs, failover success (detection accuracy, no split-brain, no stuck standby) matters far more than component quality.

**Key Points**

- Series structures multiply availabilities, so every additional non-redundant element erodes the result.
- Parallel structures multiply unavailabilities, but only under independence.
- Common-cause failures and imperfect coverage typically dominate the achievable availability of redundant industrial networks.

### Recovery Time and Application Tolerance

#### Redundancy Mechanism Recovery Times

Recovery time is the interval during which traffic is lost or disrupted after a failure. Values below are typical; behavior varies by vendor, firmware, topology size, and configuration.

| Mechanism | Standard | Typical recovery | Notes |
| --- | --- | --- | --- |
| STP | IEEE 802.1D-1998 | ~30–50 s | Max age (20 s) plus two forward-delay periods (15 s each) |
| RSTP | IEEE 802.1D-2004 | Sub-second to a few seconds | Depends on topology and edge/point-to-point port settings |
| MSTP | IEEE 802.1Q | Similar to RSTP per instance | Multiple spanning-tree instances mapped to VLANs |
| MRP | IEC 62439-2 | Profiles of 500, 200, 30, or 10 ms | Ring with a Media Redundancy Manager; common in PROFINET |
| ERPS | ITU-T G.8032 | Targets ≤ 50 ms | Ethernet ring protection switching |
| DLR | ODVA (EtherNet/IP) | Low milliseconds [Unverified: ring-size dependent] | Ring supervisor with beacon frames |
| LACP link aggregation | IEEE 802.1AX | Near-instant on link-down; up to 3 s (fast) or 90 s (slow timers) on LACPDU timeout | Silent failures rely on timeout |
| VRRP/HSRP | IETF/vendor | ~3 s at default timers; sub-second with tuning or BFD | Gateway redundancy |
| PRP | IEC 62439-3 | 0 ms | Two independent LANs; receiver discards duplicates |
| HSR | IEC 62439-3 | 0 ms | Ring; each frame sent in both directions |
| FRER | IEEE 802.1CB (TSN) | 0 ms | Frame replication and elimination on disjoint paths |

Zero-recovery-time schemes (PRP, HSR, FRER) mask a single failure completely. However, the network is then running without redundancy until repair. If nobody notices, the next failure becomes an outage (see latent failures below).

#### Matching Recovery Time to Application Tolerance

Control applications tolerate missed updates only for a limited time. Typical mechanisms include:

- **Watchdog/timeout:** the receiver declares connection loss after several consecutive missed cycles. For CIP (EtherNet/IP) this is the requested packet interval (RPI) multiplied by a timeout multiplier. PROFINET IO uses the update cycle multiplied by a watchdog (data-hold) factor.
- **Survival time:** the maximum time an application can continue without a valid message before entering an error or safe state.

$$T_{\text{recovery}} + T_{\text{detection}} < T_{\text{app tolerance}}$$

If the inequality holds, the failure is invisible to the application and does not count as downtime. If not, the application sees a connection loss, and restart and resynchronization time (often seconds to minutes) is added to the outage. An ordinary ring recovery of 200 ms may therefore cause a much longer effective outage if a 3-cycle watchdog at a 1 ms update rate expires.

**Example**

| Item | Value |
| --- | --- |
| Update cycle | 4 ms |
| Watchdog factor | 3 |
| Application tolerance | 12 ms |
| MRP recovery (200 ms profile) | 200 ms → **connection lost** |
| MRP recovery (10 ms profile) | 10 ms → **survives** |
| PRP | 0 ms → **survives** |

**Key Points**

- Availability is defined against the service, so "downtime" must be defined with a threshold (for example, interruption longer than survival time).
- Detection time is part of recovery time. A failure that produces no link-down event (a silent fault) is detected only by keepalive or timeout mechanisms.
- Choose the redundancy mechanism from the application tolerance, not the other way around.

### Failure Modes

#### Taxonomy

```mermaid
flowchart TD
    F["Network Failure Modes"] --> C["By Cause"]
    F --> B["By Behavior"]
    F --> P["By Persistence"]
    F --> S["By Scope"]
    C --> C1["Hardware"]
    C --> C2["Software and Firmware"]
    C --> C3["Configuration and Human"]
    C --> C4["Environmental"]
    C --> C5["Power"]
    C --> C6["Physical Layer"]
    C --> C7["Traffic and Capacity"]
    C --> C8["Security"]
    B --> B1["Fail-stop"]
    B --> B2["Fail-silent and Omission"]
    B --> B3["Timing"]
    B --> B4["Value and Byzantine"]
    B --> B5["Babbling Idiot"]
    B --> B6["Gray or Fail-slow"]
    P --> P1["Transient"]
    P --> P2["Intermittent"]
    P --> P3["Permanent"]
    S --> S1["Single Point of Failure"]
    S --> S2["Common Cause"]
    S --> S3["Cascading"]
    S --> S4["Latent"]
```

#### By Cause

| Category | Examples | Typical mitigations |
| --- | --- | --- |
| **Hardware** | Capacitor aging, fan failure, PSU failure, flash wear, SFP degradation | Industrial-grade components, derating, fanless designs, dual PSU, spares |
| **Software/firmware** | Memory leaks, watchdog resets, protocol-stack bugs, redundancy-manager bugs | Staged upgrades, release testing, firmware diversity, watchdogs |
| **Configuration/human** | Wrong VLAN or port mode, disabled loop protection, duplicate IP, mismatched ring-port roles | Configuration templates, change control, config backup and diff, commissioning tests |
| **Environmental** | Heat, condensation, vibration, dust, EMI, lightning surges | Enclosure ratings, temperature-rated devices, shielded and grounded cabling, surge protection |
| **Power** | Loss of feed, brownout, ground loops, UPS battery exhaustion | Dual independent feeds, DC redundancy, UPS with battery monitoring |
| **Physical layer** | Cable break, connector fatigue, water ingress, dirty fiber connectors, bend-radius damage | Strain relief, industrial connectors (M12), routing separation, periodic inspection |
| **Traffic/capacity** | Broadcast/multicast storms, queue overflow, misbehaving talker, MAC table exhaustion | Storm control, VLAN segmentation, QoS or TSN shaping, IGMP snooping |
| **Security** | Denial of service, malware, ransomware, unauthorized topology changes | Segmentation, port security, access control, patch management |

#### By Behavior

| Mode | Description | Industrial example | Detection difficulty |
| --- | --- | --- | --- |
| **Fail-stop (crash)** | Component halts and stays silent | Switch loses power; link goes down | Low: link-down or missed keepalives |
| **Omission** | Some messages are dropped | Congested queue drops cyclic frames | Medium: needs counters or sequence checks |
| **Timing** | Correct data arrives too late or jittery | Excess latency breaks isochronous cycles | Medium: needs timestamps or cycle monitoring |
| **Value/Byzantine** | Wrong or inconsistent data, or different data to different receivers | Corrupted frames past a bad CRC path; a faulty node sending conflicting data | High: needs end-to-end integrity checks |
| **Babbling idiot** | Node transmits continuously, consuming shared capacity | Faulty fieldbus node saturating the bus; broadcast storm from a loop | Low to medium once observed |
| **Unidirectional link** | Traffic flows in one direction only (one fiber strand fails) | Link shows up on one side; protocol hellos lost | High: link status can mislead |
| **Gray/fail-slow** | Degraded performance without a clean failure | Intermittent CRC errors, dirty optics, thermal throttling | High: passes simple up/down monitoring |

Gray failures are the most operationally damaging. They defeat protocols that detect only link loss, and they can look healthy to a monitoring system that polls only interface status.

#### By Persistence

- **Transient:** a one-time disturbance that self-clears (EMI burst, single-event upset). Recovered by retransmission or reset.
- **Intermittent:** recurs irregularly, often from marginal connections or thermal effects. Hard to reproduce and often the root cause of "ghost" nuisance trips.
- **Permanent:** persists until repair.

The **bathtub curve** describes how the failure rate of a population of hardware items varies with time:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 320" width="720" height="320" role="img">
<title>Bathtub Curve of Failure Rate (svg_diagram)</title>
<rect x="0" y="0" width="720" height="320" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Bathtub Curve of Failure Rate (svg_diagram)</text>
<line x1="60" y1="270" x2="680" y2="270" stroke="#333333" stroke-width="2" />
<line x1="60" y1="270" x2="60" y2="45" stroke="#333333" stroke-width="2" />
<text x="370" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Operating time</text>
<text x="20" y="160" font-family="Arial, sans-serif" font-size="12" fill="#111111" transform="rotate(-90 20 160)">Failure rate λ(t)</text>
<path d="M60 70 C 110 200, 150 225, 230 228 L 500 228 C 570 228, 630 190, 670 60" fill="none" stroke="#c0392b" stroke-width="3" />
<line x1="230" y1="50" x2="230" y2="270" stroke="#999999" stroke-width="1" stroke-dasharray="5,4" />
<line x1="500" y1="50" x2="500" y2="270" stroke="#999999" stroke-width="1" stroke-dasharray="5,4" />
<text x="145" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Infant mortality</text>
<text x="365" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Useful life (constant λ)</text>
<text x="590" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Wear-out</text>
<text x="145" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Decreasing λ</text>
<text x="590" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Increasing λ</text>
</svg>

- **Infant mortality:** early failures from manufacturing defects. Addressed by burn-in and commissioning tests.
- **Useful life:** approximately constant $\lambda$. The exponential model and $A = MTBF/(MTBF+MTTR)$ apply here.
- **Wear-out:** rising failure rate from aging (electrolytic capacitors, connectors, fans). Addressed by preventive replacement.

MTBF figures do not describe wear-out behavior, so lifecycle planning must use separate service-life data.

#### By Scope

**Single Point of Failure (SPOF).** Any element whose failure alone interrupts service. Common industrial SPOFs include single-homed controllers or I/O devices, a single ring manager, one shared power supply for both switches of a "redundant" pair, and a single time source.

**Common-cause failure.** One event defeats several redundant elements simultaneously. Typical sources are a shared conduit (a single cable cut severs both paths), a shared power feed, an identical firmware defect, and an environmental event such as a cabinet overheating.

**Cascading failure.** One failure triggers others. A representative chain is:

1. A loop forms (a mistaken patch cable, or a spanning-tree failure).
2. A broadcast storm saturates links and CPUs.
3. Switch control planes stall, so protocol hellos are lost.
4. Redundancy protocols misinterpret the situation and reconverge repeatedly, flushing MAC tables, which increases flooding.
5. The plant network becomes unusable, not just one segment.

**Latent (hidden) failure.** A fault in a standby or protective element that remains undetected until it is needed. Examples include a dead standby unit, a failed redundant PSU with no alarm, or a ring with a disabled port that nobody monitors. Latent failures are why diagnostics and periodic failover testing are part of the availability design.

#### Relation to Functional Safety

Safety-related communication (for example PROFIsafe, CIP Safety) uses the **black channel** principle: the network is treated as untrusted, and safety endpoints detect corruption, loss, delay, or misordering using sequence numbers, timeouts, and CRCs. Consequently, network failures never create unsafe states but they do drive the system to a safe state, which lowers availability. Safety and availability are therefore coupled design goals.

Relevant quantities from the IEC 61508 framework include:

$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}},\qquad PFD_{avg} \approx \frac{\lambda_{DU}\, T_I}{2}\ \ (\text{1oo1})$$

where $\lambda_{DD}$ is the detected dangerous failure rate, $\lambda_{DU}$ the undetected dangerous failure rate, and $T_I$ the proof-test interval. Higher diagnostic coverage reduces the undetected dangerous rate and shortens the time a latent fault can persist.

**Key Points**

- Fail-stop failures are the easy case. Gray, unidirectional, intermittent, and babbling failures cause most real-world incidents.
- Redundancy defeats independent hardware faults far better than it defeats configuration errors, firmware bugs, and shared-environment events.
- A latent fault turns a redundant system into a non-redundant one without any visible symptom.

### Failure Analysis Techniques

#### FMEA and FMECA

Failure Mode and Effects Analysis (FMEA) enumerates components, their failure modes, and effects. FMECA adds criticality ranking. A common ranking is the Risk Priority Number:

$$RPN = S \times O \times D$$

with Severity, Occurrence, and Detection each rated on a 1–10 scale (10 = worst; for Detection, 10 = hardest to detect).

**Example** (illustrative ratings)

| Component | Failure mode | Effect | Detection | S | O | D | RPN |
| --- | --- | --- | --- | --- | --- | --- | --- |
| RJ45 connector under vibration | Intermittent contact | CRC errors, dropped cyclic frames | Interface error counters | 6 | 6 | 6 | 216 |
| Replacement device | Duplicate IP address | Intermittent controller connection loss | Often none until symptoms | 6 | 4 | 7 | 168 |
| Fiber uplink | One strand breaks (unidirectional) | Ring not reconverged, silent loss | Protocol hellos only | 8 | 3 | 6 | 144 |
| Redundancy manager firmware | Stops sending test frames | Ring protection ineffective | Manager status alarm | 9 | 2 | 5 | 90 |
| Miswired patch cable | Loop, broadcast storm | Segment saturation | Storm-control alarms | 9 | 3 | 3 | 81 |
| Single-feed switch PSU | Power loss | Downstream nodes offline | Link-down and SNMP trap | 7 | 4 | 2 | 56 |

Sorting by RPN directs mitigation effort. Here, the connector and duplicate-IP cases outrank the PSU because they are hard to detect.

#### Fault Tree Analysis

A fault tree works top-down from an undesired top event using AND/OR gates. For independent basic events:

$$P_{OR} = 1 - \prod_i (1 - P_i),\qquad P_{AND} = \prod_i P_i$$

**Example**

```plaintext
Top event: Loss of PLC-to-drive communication
OR
├─ Drive-side switch failure (single-homed)
├─ AND (redundant paths)
│    ├─ Path A failure
│    └─ Path B failure
├─ Common-cause: shared power feed loss
└─ Uncovered ring-recovery failure
```

The tree shows immediately that the top event can be caused by the single-homed switch or the common power feed alone, without any redundant path failing.

#### Other Methods

- **RBD** (above): structural, good for quick availability estimates.
- **Markov and stochastic Petri net models:** handle repair dependencies, coverage, and standby behavior. They require state-space enumeration.
- **Monte Carlo simulation:** samples random failure and repair events over simulated years, and handles non-exponential distributions and complex dependencies.
- **Failure injection and commissioning tests:** deliberately pulling cables, powering off switches, and disabling ports to measure actual recovery time.

### Measuring and Monitoring Availability

#### What to Measure

| Layer | Indicator | Source |
| --- | --- | --- |
| Physical/link | Link state, CRC/FCS errors, optical power | SNMP (`ifOperStatus` 1.3.6.1.2.1.2.2.1.8, `ifInErrors` 1.3.6.1.2.1.2.2.1.14), DOM data |
| Device | Uptime, resets, CPU, temperature | SNMP (`sysUpTime` 1.3.6.1.2.1.1.3.0), syslog |
| Redundancy | Ring state, manager role, redundancy-lost alarms | Protocol-specific MIBs, traps |
| Path | Reachability, latency, jitter, loss | ICMP/UDP probes, PTP or TSN diagnostics |
| Application | Connection state, watchdog faults, diagnostic buffers | PLC/controller diagnostics, SCADA quality flags |

`sysUpTime` resets on reboot, so a falling value flags an unplanned restart even when polling missed the outage.

#### Defining Downtime

An availability figure is only meaningful with explicit rules:

- **Window:** for example a rolling 30 days or a calendar year.
- **Scope:** which services and paths count.
- **Threshold:** the minimum interruption that counts (for example longer than the application survival time).
- **Planned versus unplanned:** whether scheduled maintenance windows are excluded.
- **Measurement point:** application-level measurement reflects what production experiences; device-level uptime does not.

$$A = \frac{T_{\text{total}} - T_{\text{down}}}{T_{\text{total}}}$$

**Example**

```python
window_minutes = 30 * 24 * 60          # 43200 min rolling window
outages = [12, 3, 45]                  # unplanned outage durations in minutes

downtime = sum(outages)
n = len(outages)

availability = 100 * (1 - downtime / window_minutes)
mttr = downtime / n
mtbf_hours = (window_minutes - downtime) / n / 60

print(f"Availability: {availability:.4f} %")
print(f"Failures: {n}")
print(f"MTTR: {mttr:.1f} min")
print(f"MTBF: {mtbf_hours:.2f} h")
```

**Output**



```
Availability: 99.8611 %
Failures: 3
MTTR: 20.0 min
MTBF: 239.67 h
```

Field-measured MTBF from short observation periods is statistically noisy with so few events, so treat it as descriptive rather than predictive.

### Design Levers for Improving Availability

| Goal | Levers |
| --- | --- |
| **Increase MTBF** | Industrial-rated hardware, derating, conformal coating, redundant PSUs, quality cabling and connectors, firmware maturity |
| **Reduce MTTR** | On-site spares, hot-swappable modules, stored device configurations and auto-provisioning, clear alarming, documented recovery procedures, remote diagnostics |
| **Reduce detection time** | Fast link-loss detection, BFD or protocol keepalives, unidirectional-link detection, active probes |
| **Raise coverage** | Regularly tested failover, simple deterministic redundancy schemes, avoiding split-brain conditions |
| **Reduce common cause ($\beta$)** | Diverse cable routes, independent power sources, staged and diverse firmware, environmental separation |
| **Limit blast radius** | VLAN and zone segmentation, storm control, port security, loop protection |
| **Expose latent faults** | Alarms on lost redundancy, periodic failover tests, monitored standby health |

### Common Pitfalls

- **Ambiguous MTTR:** repair, respond, recover, and restore are different intervals. Model with the one that matches the question.
- **Treating MTBF as service life:** MTBF describes the useful-life failure rate, not wear-out.
- **Assuming independence:** redundant paths that share power, conduit, firmware, or configuration are far less independent than diagrams suggest.
- **Ignoring recovery time:** a 200 ms failover is a real outage for a 12 ms application tolerance.
- **Trusting link state:** unidirectional and gray failures keep link LEDs green.
- **Unmonitored redundancy:** zero-recovery-time schemes hide the first failure completely, so the second failure becomes the outage.
- **Changing configuration without testing failover:** a human-induced misconfiguration is one of the most frequent causes of redundancy failing to work when needed.

**Conclusion**

Availability in industrial networks is a product of failure frequency, detection speed, recovery speed, and repair time, measured against the tolerance of the application. Simple formulas ($A = MTBF/(MTBF+MTTR)$, series and parallel composition) give first-order estimates. Real availability is usually set by second-order effects: common-cause failures, imperfect failover coverage, latent faults, and gray failures. A sound design pairs quantitative modeling (RBD, Markov) with qualitative analysis (FMEA, fault trees) and validates both with failure-injection testing and continuous monitoring. Results depend on component data, topology, firmware behavior, and operating conditions, so treat modeled figures as estimates.

**Related Topics**

- Reliability Block Diagram and Markov modeling of repairable systems
- Ring redundancy protocols (MRP, DLR, ERPS) and their convergence behavior
- Seamless redundancy (PRP, HSR, IEEE 802.1CB FRER)
- Spanning Tree Protocol family and convergence tuning
- Gateway and controller redundancy (VRRP, HSRP, PLC hot-standby)
- Time synchronization redundancy (PTP grandmaster failover)
- Functional safety and black-channel communication
- Network monitoring, alarming, and root cause analysis
- Preventive maintenance and spare-parts strategy
- Failure injection and redundancy commissioning tests