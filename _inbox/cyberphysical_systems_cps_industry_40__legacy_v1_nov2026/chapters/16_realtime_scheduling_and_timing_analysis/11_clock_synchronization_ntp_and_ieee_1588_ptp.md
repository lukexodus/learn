## Clock Synchronization: NTP and IEEE 1588 PTP


### Overview

In Cyber-Physical Systems (CPS) and Industry 4.0 deployments (motion control, robotics cells, power-grid automation, TSN-based factory networks, distributed data acquisition, 5G fronthaul), many nodes must agree on a common notion of time. Timestamped sensor data, time-triggered schedules, distributed Logical Execution Time (LET), event ordering, and sequence-of-events logging all assume that clocks on different nodes are consistent within a known bound.

Every node has its own oscillator (crystal, TCXO, OCXO), and no two oscillators run at exactly the same rate. **Clock synchronization** is the set of protocols and mechanisms that estimate and correct the **offset** and **rate difference (skew)** between a local clock and a reference clock.

Two protocol families dominate:

- **NTP (Network Time Protocol, RFC 5905 for NTPv4):** software-oriented, wide-area, typically millisecond to sub-millisecond accuracy on a LAN.
- **IEEE 1588 PTP (Precision Time Protocol):** hardware-timestamp-oriented, typically sub-microsecond to nanosecond-level accuracy when the network supports it (IEEE 1588-2008 is PTPv2; IEEE 1588-2019 is PTPv2.1).

**Key Points**

- Synchronization accuracy is limited by **timestamping location** (application, kernel, or hardware), **network delay asymmetry**, **delay variation (jitter)**, and **oscillator stability**.
- NTP and PTP both rely on exchanging timestamped messages and assume the path delay is **symmetric**; asymmetry translates directly into offset error.
- Achieved accuracy depends strongly on the hardware, network devices, and configuration, so figures quoted here are typical orders of magnitude and should be validated on the target system.

---

### 1. Fundamentals of Clocks and Synchronization

#### 1.1 Clock Model

A local clock reading $C(t)$ at true time $t$ is commonly modeled as:

$$C(t) = C(t_0) + \int_{t_0}^{t} \big(1 + \rho(\tau)\big)\, d\tau$$

where $\rho(\tau)$ is the instantaneous **frequency error** (skew), commonly expressed in parts per million (ppm). A simplified linear model over a short interval is:

$$C(t) = \theta + (1 + \rho)\, t$$

where $\theta$ is the **offset** and $\rho$ the skew.

**Example (drift magnitude):** A crystal with $\rho = 20$ ppm drifts by

$$20 \times 10^{-6} \times 1\,\text{s} = 20\,\mu\text{s per second}$$

which is $1.728$ s per day if left uncorrected.

#### 1.2 Key Metrics

| Term | Meaning |
| --- | --- |
| **Offset** | Difference between a slave clock and the reference at an instant |
| **Skew / drift** | Rate difference (ppm) between clocks |
| **Jitter** | Short-term variation of the timestamp or offset |
| **Wander** | Long-term (below about 10 Hz) variation of the clock |
| **Accuracy** | Closeness to the reference (UTC or the grandmaster) |
| **Precision** | Repeatability or spread of the offset estimates |
| **Stability** | Oscillator frequency behavior over time (e.g., Allan deviation) |
| **Holdover** | Ability to keep time within bounds after losing the reference |
| **Time error (TE)** | Instantaneous clock error; MTIE and TDEV summarize its statistics |

#### 1.3 Time Scales

- **TAI (International Atomic Time):** continuous, no leap seconds.
- **UTC:** TAI offset by an integer number of leap seconds; used by NTP.
- **PTP epoch:** PTP uses a TAI-based timescale (epoch 1 January 1970 00:00:00 TAI) and distributes the current UTC offset so that UTC can be derived.
- **GPS time:** continuous, offset from TAI by a constant (behavior of leap-second handling differs per protocol and device).

**Key Points**

- Mixing UTC-based (NTP) and TAI-based (PTP) time without handling the UTC offset and leap seconds is a classic integration error.

---

### 2. The Delay Measurement Principle

Both protocols estimate offset by exchanging messages with timestamps. Let a master timestamp be $t_1$ (sent), the slave receive time $t_2$, the slave send time $t_3$, and the master receive time $t_4$.

```mermaid
sequenceDiagram
    participant M as Master / Server
    participant S as Slave / Client
    Note over M: t1 (send)
    M->>S: Request or Sync
    Note over S: t2 (receive)
    Note over S: t3 (send)
    S->>M: Response or Delay_Req
    Note over M: t4 (receive)
```

Assuming a symmetric path with one-way delay $d$ and slave offset $\theta$ (slave minus master):

$$t_2 = t_1 + d + \theta, \qquad t_4 = t_3 + d - \theta$$

Solving gives:

$$\theta = \frac{(t_2 - t_1) - (t_4 - t_3)}{2}, \qquad d = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$

**Example:** $t_1 = 100.000$ ms, $t_2 = 100.700$ ms, $t_3 = 100.800$ ms, $t_4 = 100.600$ ms.

$$\theta = \frac{(0.700) - (-0.200)}{2} = 0.450 \text{ ms}, \qquad d = \frac{0.700 + (-0.200)}{2} = 0.250 \text{ ms}$$

Here the slave clock is estimated to be $0.45$ ms ahead of the master, and the one-way delay is $0.25$ ms.

#### 2.1 Effect of Path Asymmetry

If the forward delay is $d_f$ and the reverse delay is $d_r$, the computed offset has an error of:

$$\epsilon_{asym} = \frac{d_f - d_r}{2}$$

An asymmetry of $100$ ns yields a $50$ ns offset error, and this error **cannot be detected** by the protocol itself; it must be calibrated (cable length compensation, asymmetry correction fields).

---

### 3. Network Time Protocol (NTP)

#### 3.1 Architecture

NTP uses a hierarchical system of **strata**:

| Stratum | Description |
| --- | --- |
| 0 | Reference clocks (GPS receiver, atomic clock, radio clock); not network nodes |
| 1 | Servers directly attached to a stratum 0 device |
| 2 to 15 | Servers synchronized from a lower stratum; each hop increases the number |
| 16 | Unsynchronized |

```mermaid
flowchart TD
    G[Stratum 0: GPS / atomic reference] --> S1[Stratum 1 server]
    S1 --> S2a[Stratum 2 server A]
    S1 --> S2b[Stratum 2 server B]
    S2a --> C1[Stratum 3: PLC / gateway]
    S2b --> C2[Stratum 3: HMI / historian]
    S2a <-.peer.-> S2b
```

Association modes include **client/server**, **symmetric active/passive (peer)**, **broadcast/multicast**, and (in NTPv4 extensions) **interleaved modes** to improve timestamp accuracy.

#### 3.2 Packet Exchange and Timestamps

NTP is carried over UDP port 123. A request and reply carry four timestamps, using the notation:

| Symbol | Meaning |
| --- | --- |
| $T_1$ | Client transmit time (origin) |
| $T_2$ | Server receive time |
| $T_3$ | Server transmit time |
| $T_4$ | Client receive time |

The offset and round-trip delay are:

$$\theta = \frac{(T_2 - T_1) + (T_3 - T_4)}{2}, \qquad \delta = (T_4 - T_1) - (T_3 - T_2)$$

(Note that here $\theta$ is defined as the correction to be *added* to the client clock, which is the opposite sign convention of Section 2.)

**Example:** $T_1 = 10.000$ s, $T_2 = 10.060$ s, $T_3 = 10.061$ s, $T_4 = 10.021$ s.

$$\theta = \frac{0.060 + (-0.040)}{2} = 0.010 \text{ s}, \qquad \delta = 0.021 - 0.001 = 0.020 \text{ s}$$

The client should advance its clock by about $10$ ms, with a round-trip delay of $20$ ms.

#### 3.3 NTP Filtering, Selection, and Discipline

NTP is more than a single exchange. A daemon (e.g., `ntpd`, `chrony`, `ntpsec`) applies a pipeline:

```mermaid
flowchart LR
    A[Poll servers] --> B[Clock filter: choose min-delay sample]
    B --> C[Selection: discard falsetickers - Marzullo / intersection]
    C --> D[Clustering: prune outliers]
    D --> E[Combining: weighted average]
    E --> F[Clock discipline: PLL / FLL]
    F --> G[Adjust local clock frequency or phase]
```

- **Clock filter:** retains the last several samples and prefers the one with minimum delay (lowest delay is assumed to have lowest asymmetry impact).
- **Selection (intersection algorithm):** identifies **truechimers** and rejects **falsetickers** using confidence intervals of offset and delay.
- **Clustering and combining:** reduce the candidate set and compute a weighted offset.
- **Discipline:** a hybrid phase-locked/frequency-locked loop steers the clock. Small offsets are **slewed** (rate adjustment), while large offsets may be **stepped**.

**Root distance** gives the synchronization distance bound to the root reference:

$$\lambda = \frac{\delta_{root}}{2} + \epsilon_{root}$$

where $\delta_{root}$ is root delay and $\epsilon_{root}$ is root dispersion (accumulated error bound). Servers with large $\lambda$ are deprioritized.

#### 3.4 Accuracy and Limitations

| Factor | Typical effect |
| --- | --- |
| Software timestamping | Tens to hundreds of microseconds of jitter (user-space or kernel) |
| Network queuing delay | Milliseconds on congested WANs |
| Path asymmetry | Direct offset error (half the asymmetry) |
| Polling interval | Larger intervals reduce traffic but allow more drift |

Typical NTP accuracy: low milliseconds over the Internet, sub-millisecond on a quiet LAN, and tens of microseconds with hardware timestamping on some implementations (**Inference**: figures depend on the implementation and platform).

#### 3.5 Security

- **Symmetric key authentication (MD5/SHA-1 MACs)** is legacy; modern guidance prefers stronger mechanisms.
- **Network Time Security (NTS, RFC 8915)** provides TLS-based key establishment and authenticated NTP packets.
- Attack surfaces: spoofing, delay attacks, amplification via `monlist` (older implementations), and server compromise.

**Example (chrony configuration, illustrative):**

```plaintext
# /etc/chrony/chrony.conf
server ntp1.plant.example iburst nts
server ntp2.plant.example iburst nts
makestep 1.0 3          # step the clock only in the first 3 updates if offset > 1 s
rtcsync                 # keep the RTC in sync
hwtimestamp eth0        # use NIC hardware timestamping where supported
```

---

### 4. IEEE 1588 Precision Time Protocol (PTP)

#### 4.1 Goals and Design Differences from NTP

PTP targets local, controlled networks (industrial Ethernet, substations, test and measurement, telecom, AV) where **hardware timestamping** and **network-assisted timing correction** are feasible.

| Aspect | NTP | PTP (IEEE 1588) |
| --- | --- | --- |
| Typical accuracy | ms to sub-ms | sub-µs to ns (with hardware support) |
| Timestamping | Mostly software | Hardware (at PHY/MAC) preferred |
| Network support | None required | Transparent/boundary clocks improve accuracy |
| Topology | Hierarchical strata | Master-slave tree selected by BMCA |
| Transport | UDP/IP | UDP/IPv4, UDP/IPv6, or Layer 2 (Ethernet) |
| Scope | WAN and LAN | Mostly LAN / campus / defined profiles |
| Message rate | Seconds to minutes | Often many per second |

#### 4.2 PTP Clock Types

| Clock type | Role |
| --- | --- |
| **Ordinary Clock (OC)** | One PTP port; either grandmaster (source) or slave |
| **Boundary Clock (BC)** | Multiple ports; terminates PTP on one side and regenerates it on others, resetting accumulated queuing noise |
| **End-to-End Transparent Clock (E2E TC)** | Switch measures the residence time of PTP event messages and adds it to the `correctionField` |
| **Peer-to-Peer Transparent Clock (P2P TC)** | Also measures the link delay to each neighbor via peer delay mechanism |
| **Grandmaster (GM)** | The clock chosen as the root source of time in a domain |

```mermaid
flowchart TD
    GPS[GNSS receiver] --> GM[Grandmaster Clock]
    GM --> BC1[Boundary Clock Switch]
    BC1 --> TC[Transparent Clock Switch]
    BC1 --> S1[Slave: robot controller]
    TC --> S2[Slave: servo drive]
    TC --> S3[Slave: I/O module]
```

#### 4.3 Best Master Clock Algorithm (BMCA)

Each clock periodically advertises its properties in **Announce** messages. The BMCA compares datasets and selects the grandmaster. A simplified ordering of the comparison:

1. `priority1` (administratively configured)
2. `clockClass` (e.g., synchronized to a primary reference vs. holdover)
3. `clockAccuracy`
4. `offsetScaledLogVariance` (stability estimate)
5. `priority2`
6. `clockIdentity` (tie-breaker)

Each port is assigned a state (MASTER, SLAVE, PASSIVE, LISTENING, etc.). The result is a loop-free spanning tree, and the BMCA automatically fails over when the grandmaster is lost.

#### 4.4 End-to-End Delay Request-Response Mechanism

```mermaid
sequenceDiagram
    participant M as Master
    participant S as Slave
    M->>S: Sync (t1 in Follow_Up if two-step)
    M->>S: Follow_Up (carries precise t1)
    Note over S: t2 = Sync arrival
    S->>M: Delay_Req (t3)
    M->>S: Delay_Resp (carries t4)
```

- **Sync** and **Follow_Up** (two-step clocks): the master timestamps Sync departure in hardware, then sends that value in Follow_Up. **One-step clocks** insert the timestamp on the fly into the Sync message.
- **Delay_Req / Delay_Resp:** slave measures $t_3$; master returns $t_4$.

With the correction field $c$ accumulated by transparent clocks:

$$\text{offset} = \frac{(t_2 - t_1 - c_{sync}) - (t_4 - t_3 - c_{delay})}{2}$$



$$\text{meanPathDelay} = \frac{(t_2 - t_1 - c_{sync}) + (t_4 - t_3 - c_{delay})}{2}$$

(The sign and exact handling of correction fields follow the standard; the above is the conventional form.)

#### 4.5 Peer-to-Peer Delay Mechanism

Each node measures the delay to each neighbor using **Pdelay_Req**, **Pdelay_Resp**, and **Pdelay_Resp_Follow_Up**, with timestamps $t_1$ to $t_4$ on the requester and responder:

$$\text{linkDelay} = \frac{(t_4 - t_1) - (t_3 - t_2)}{2}$$

(Rate-ratio compensation between neighbor clocks refines this value in practice.)

P2P transparent clocks add the **residence time plus the upstream link delay** to the correction field, so topology changes do not require re-measuring end-to-end paths. This is advantageous for fast recovery after reconfiguration (e.g., ring topologies).

#### 4.6 Message Types

| Category | Messages |
| --- | --- |
| **Event** (timestamped) | Sync, Delay_Req, Pdelay_Req, Pdelay_Resp |
| **General** (not timestamped) | Announce, Follow_Up, Delay_Resp, Pdelay_Resp_Follow_Up, Management, Signaling |

#### 4.7 Hardware Timestamping

The accuracy advantage of PTP stems from timestamping at the physical-layer boundary, avoiding variable software latency.

```mermaid
flowchart LR
    A[Application: ptp daemon] --> B[OS network stack]
    B --> C[MAC]
    C --> D[PHY]
    D --> E[Wire]
    T1[Software timestamp: large jitter] -.-> A
    T2[Kernel timestamp: moderate jitter] -.-> B
    T3[Hardware timestamp near PHY: smallest jitter] -.-> D
```

On Linux, PTP hardware clocks (PHC) are exposed as `/dev/ptpX`, and tools such as `linuxptp` (`ptp4l`, `phc2sys`) manage them.

**Example (linuxptp, illustrative):**

```plaintext
# ptp4l configuration for a slave-only ordinary clock
[global]
slaveOnly           1
domainNumber        24
network_transport   L2
time_stamping       hardware
delay_mechanism     E2E

# Start PTP and then discipline the system clock from the NIC's PHC
ptp4l  -i eth0 -f slave.cfg -m
phc2sys -s eth0 -c CLOCK_REALTIME -w -m
```

Output (illustrative log lines, values vary by hardware):

```plaintext
ptp4l: master offset  -23 s2 freq  +1520 path delay  610
ptp4l: master offset   11 s2 freq  +1534 path delay  608
```

Here `master offset` is in nanoseconds, and `s2` indicates the servo is locked.

#### 4.7.1 The Servo

A PTP slave runs a **servo** (typically a PI controller) that converts offset measurements into frequency and phase adjustments:

$$f_{adj}[k] = K_p \, \theta[k] + K_i \sum_{j \le k} \theta[j]$$

Servo gains trade off convergence speed against noise filtering. After an initial step, the slave transitions to frequency-locked operation.

#### 4.8 PTP Profiles

A **profile** is a defined subset of options and parameters for a particular industry.

| Profile | Domain | Notes |
| --- | --- | --- |
| **IEEE 1588 Default Profile** | General | Delay request-response, UDP/IP |
| **IEEE 802.1AS (gPTP)** | TSN, automotive, pro-AV | Layer 2, peer delay, uses a restricted PTP subset; basis for TSN time sync |
| **IEC/IEEE 61850-9-3** | Power utilities | Power profile for substation automation |
| **IEEE C37.238** | Power systems | Earlier power profile (superseded by the joint standard above) |
| **ITU-T G.8275.1 / G.8275.2** | Telecom | Full or partial on-path support; frequency/phase/time |
| **SMPTE ST 2059-2** | Broadcast media | Video/audio synchronization |
| **PROFINET / IEC 61158 / IEC 61784 related** | Industrial automation | Time sync for isochronous real-time (details vary by version; verify with the specification) |

#### 4.9 IEEE 802.1AS (gPTP) in TSN

gPTP is the synchronization foundation for **Time-Sensitive Networking**. Distinguishing features:

- All nodes in a gPTP domain are time-aware systems (no non-aware bridges allowed in the path).
- Operates at Layer 2 with peer delay measurement on every link.
- Uses a **rate ratio** (`cumulativeScaledRateOffset`) in Follow_Up so slaves can compute neighbor and grandmaster frequency ratios.
- 802.1AS-2020 supports multiple domains and redundancy to improve resilience.

This shared time base enables gate scheduling (IEEE 802.1Qbv), cyclic communication, and distributed LET.

---

### 5. Error Sources and Accuracy Budget

For PTP, a synthetic budget for time error between a grandmaster and a slave after $N$ hops can be thought of as a sum of independent contributions:

$$\text{TE}_{total} \approx \text{TE}_{GM} + \sum_{h=1}^{N} \text{TE}_{hop,h} + \text{TE}_{asym} + \text{TE}_{servo} + \text{TE}_{holdover}$$

(**Inference**: whether contributions add linearly or in root-sum-square depends on whether the errors are systematic or random and on the hop type; boundary clocks regenerate time and limit noise accumulation, whereas cascaded transparent clocks accumulate residence-time measurement errors.)

| Source | Mitigation |
| --- | --- |
| Timestamp resolution/jitter | Hardware timestamping; high-resolution timestamp units |
| Queuing and residence time | Transparent clocks, boundary clocks, QoS prioritization of PTP |
| Link asymmetry | Calibrated cable and PHY delays, asymmetry correction, symmetric media |
| Oscillator noise | TCXO/OCXO, short sync interval, better servo |
| Temperature changes | Thermally stable oscillators, holdover design |
| Packet delay variation | Dedicated PTP VLAN/priority, TSN scheduling |
| Grandmaster error | GNSS with disciplined oscillator, redundancy |

**Example (asymmetry budget):** A fiber link has $10$ m difference between transmit and receive path lengths. At approximately $5$ ns/m propagation:

$$\Delta d = 10 \times 5 = 50 \text{ ns}, \qquad \epsilon_{asym} = \frac{50}{2} = 25 \text{ ns}$$

This is a **systematic offset** that remains constant unless it is calibrated out.

---

### 6. NTP versus PTP: Choosing in CPS Systems

| Requirement | Typical choice |
| --- | --- |
| Enterprise IT, logging, MES, historian, general servers | NTP (with NTS where possible) |
| Millisecond-level SCADA event ordering | NTP (well-configured) or PTP |
| Sub-microsecond distributed control, motion, TSN | PTP (gPTP or Default/industrial profile) |
| Power-grid protection, sampled values | PTP power profile (IEC/IEEE 61850-9-3) |
| Wide-area, Internet-connected remote sites | NTP or NTS; PTP via telecom profiles on managed networks |
| Sensor fusion with timestamp alignment | PTP, often with hardware-triggered sampling |

Often both coexist: a PTP-synchronized core network and an NTP service bridging to enterprise IT, with the system clock on gateways disciplined from the PTP hardware clock.

---

### 7. Relationship to Real-Time Scheduling and Timing Analysis

Clock synchronization error becomes a term in timing analysis.

#### 7.1 Effect on End-to-End Latency

When timestamps from different nodes are compared (one-way latency measurement, data-age computation, time-triggered communication windows), the synchronization error $\epsilon$ is added to the bound:

$$L_{measured} = L_{true} \pm \epsilon_{sync}$$

#### 7.2 Effect on Time-Triggered Schedules

For a time-triggered network or distributed LET, a node's logical release time may deviate by up to $\epsilon$ from the ideal instant. To guarantee non-overlapping transmission or I/O windows, a **guard band** at least $2\epsilon_{max}$ is commonly provisioned:

$$t_{guard} \ge 2\, \epsilon_{max}$$

(**Inference**: the factor of two reflects that two nodes may deviate in opposite directions; precise guard sizing depends on the protocol and schedule design.)

**Example:** With $\epsilon_{max} = 1\,\mu\text{s}$ across nodes, a guard band of at least $2\,\mu\text{s}$ is needed around each scheduled window. For a $100\,\mu\text{s}$ cycle with $20$ windows, the guard bands consume $20 \times 2 = 40\,\mu\text{s}$, a $40\%$ capacity loss, which illustrates why tighter synchronization improves schedulability.

#### 7.3 Effect on Task Scheduling Across Nodes

- Offsets and phases assigned to periodic tasks on different nodes rely on a common time base; synchronization error shifts effective phases and may cause cause-effect chains to violate assumed alignments.
- Timestamps used for sensor fusion (time disparity) inherit the sync error.

#### 7.4 Local Clock Discipline Considerations

- **Stepping** the system clock can break monotonicity assumptions in applications (timers firing early or late, negative durations). Real-time code should use a **monotonic clock** (e.g., `CLOCK_MONOTONIC`, or `CLOCK_TAI` / PHC time where appropriate) for scheduling, and wall-clock time only for timestamps.
- **Slewing** limits the rate change (commonly up to a few hundred ppm in OS implementations), preserving monotonicity.

---

### 8. Redundancy, Resilience, and Security

#### 8.1 Redundancy

- **Multiple grandmasters** with BMCA failover (hot standby), possibly across different GNSS receivers.
- **Redundant paths:** PRP/HSR with PTP in power systems, and 802.1AS-2020 multiple-domain redundancy.
- **Holdover:** a high-quality oscillator (OCXO, rubidium) keeps the clock within a bound for a defined time after reference loss:

$$\text{TE}_{holdover}(t) \approx \theta_0 + y_0 t + \tfrac{1}{2} D\, t^2$$

where $\theta_0$ is the initial offset, $y_0$ is the initial fractional frequency error, and $D$ is the frequency drift rate (a standard quadratic approximation).

#### 8.2 Security Threats

| Threat | Description |
| --- | --- |
| Spoofing a grandmaster | Rogue clock wins BMCA by advertising better priority |
| Message manipulation | Altered timestamps or correction fields |
| Delay attacks | Intentionally induced asymmetry (cannot be detected by the protocol alone) |
| GNSS jamming/spoofing | Attacks on the time source itself |
| Denial of service | Flooding event/general messages |

#### 8.3 Mitigations

- **NTS** for NTP; **IEEE 1588-2019 Annex P** (experimental security TLV and integrity protection mechanism; check implementation support).
- Network segmentation, port-level BMCA restrictions (e.g., `masterOnly` / `slaveOnly` ports), authentication of management access.
- Monitoring: offset thresholds, path-delay change alarms, multiple independent time sources with cross-checking, GNSS anti-spoofing receivers.
- Delay attacks require physical-path protection or independent verification (e.g., multi-path, cross-domain comparison).

---

### 9. Practical Example: Estimating Offset and Delay in Python

The following sketch computes the offset and mean path delay from the four timestamps of a PTP-style exchange, with a simple correction-field adjustment and a basic low-pass servo step.

```python
from dataclasses import dataclass

@dataclass
class Exchange:
    t1: float  # master Sync send time (s)
    t2: float  # slave Sync receive time (s)
    t3: float  # slave Delay_Req send time (s)
    t4: float  # master Delay_Req receive time (s)
    c_sync: float = 0.0   # accumulated correction field for Sync (s)
    c_delay: float = 0.0  # accumulated correction field for Delay_Req (s)

def offset_and_delay(x: Exchange):
    ms = (x.t2 - x.t1) - x.c_sync   # master-to-slave apparent delay
    sm = (x.t4 - x.t3) - x.c_delay  # slave-to-master apparent delay
    offset = (ms - sm) / 2.0        # slave clock minus master clock
    delay = (ms + sm) / 2.0         # mean path delay
    return offset, delay

class PIServo:
    def __init__(self, kp=0.7, ki=0.3):
        self.kp, self.ki, self.integral = kp, ki, 0.0
    def update(self, offset_s):
        self.integral += offset_s
        # returns a fractional frequency adjustment (dimensionless)
        return -(self.kp * offset_s + self.ki * self.integral)

# Illustrative exchange (nanosecond-scale values expressed in seconds)
x = Exchange(t1=1.000000000,
             t2=1.000000650,   # 650 ns apparent delay + offset
             t3=1.000001000,
             t4=1.000001550)   # 550 ns apparent delay - offset
off, dly = offset_and_delay(x)
servo = PIServo()
adj = servo.update(off)
print(f"offset = {off*1e9:.1f} ns, mean path delay = {dly*1e9:.1f} ns, "
      f"freq adj = {adj*1e9:.1f} ppb")
```

**Output (for the values above):**

```plaintext
offset = 50.0 ns, mean path delay = 600.0 ns, freq adj = -50.0 ppb
```

**Key Points**

- The offset is positive when the slave is ahead of the master, so the servo applies a negative frequency adjustment to slow the slave.
- The servo gains here are arbitrary for demonstration; real servos (e.g., in `linuxptp`) tune gains based on the sync interval and apply filtering and state logic.
- Floating-point doubles have limited precision at epoch-scale timestamps (about 0.2 µs resolution near present-day Unix time), so production code uses integer nanosecond or 64-bit plus fractional representations.

---

### 10. Monitoring and Validation

| Measure | How |
| --- | --- |
| **Offset from master** | Slave daemon logs (e.g., `ptp4l`, `chronyc tracking`, `ntpq -p`) |
| **Path delay and its variation** | Daemon statistics; sudden changes suggest topology or asymmetry changes |
| **PPS comparison** | Compare pulse-per-second outputs of two devices on an oscilloscope or time interval counter for an independent ground truth |
| **MTIE / TDEV** | Statistical analysis against standard masks (e.g., ITU-T masks) |
| **Grandmaster status** | Clock class, GNSS lock state, holdover flags |
| **Network health** | Switch PTP counters, queue drops, VLAN/priority configuration |

**Validation practice:** measure with an external reference (e.g., PPS to a time interval counter) rather than relying only on the daemon's self-reported offset, because systematic errors such as asymmetry are invisible to the protocol itself.

---

### 11. Design Guidelines for CPS and Industry 4.0

1. **Match the protocol to the accuracy requirement.** Use NTP where milliseconds suffice and PTP where microseconds or better are required.
2. **Use hardware timestamping** end to end (NICs and switches) and verify it is actually enabled.
3. **Choose network devices with PTP support** (boundary or transparent clocks), and limit cascaded hops in the path.
4. **Select the correct profile** for the industry (e.g., gPTP for TSN, power profile for substations).
5. **Calibrate asymmetry** (cable and PHY delays) and re-verify after hardware changes.
6. **Prioritize PTP traffic** and isolate it (VLAN, priority code point, TSN scheduling).
7. **Design redundancy** for grandmasters and paths, with defined holdover behavior.
8. **Secure the time source and the network** (NTS, restricted ports, GNSS protection).
9. **Use monotonic clocks** for scheduling and handle leap seconds and UTC/TAI offsets explicitly.
10. **Account for sync error** in guard bands, latency bounds, and distributed LET windows.
11. **Monitor continuously** and alarm on offset, path delay, and clock-class changes.

---

### 12. Summary

| Aspect | NTP | IEEE 1588 PTP |
| --- | --- | --- |
| Typical accuracy | ms (WAN), sub-ms (LAN) | sub-µs to ns with hardware support |
| Key mechanism | Statistical filtering, selection, PLL/FLL discipline | Hardware timestamps, BMCA, transparent/boundary clocks |
| Topology | Stratum hierarchy | BMCA-selected master-slave tree |
| Network support | Not needed | Highly beneficial |
| Security | NTS (RFC 8915) | Annex P and operational safeguards (support varies) |
| CPS role | IT-level timestamps, logging, loose coordination | Motion control, TSN, grid protection, sensor fusion |

**Conclusion**

Clock synchronization provides the common time base on which distributed real-time behavior depends. NTP delivers robust, widely deployed millisecond-class synchronization, while IEEE 1588 PTP (and its profiles such as IEEE 802.1AS for TSN) achieves sub-microsecond accuracy through hardware timestamping and network-assisted correction. Both protocols depend on symmetric path assumptions, so asymmetry, jitter, oscillator quality, and security must be engineered and validated. In timing analysis, the residual synchronization error must be included in latency bounds, guard bands, and schedule design for distributed CPS.

**Related Topics**

- IEEE 802.1AS (gPTP) details: rate ratio, multiple domains, and redundancy
- Time-Sensitive Networking (IEEE 802.1Qbv, 802.1Qbu, 802.1Qci) and scheduled traffic
- White Rabbit and sub-nanosecond synchronization extensions
- PTP profiles: IEC/IEEE 61850-9-3, ITU-T G.8275.x, SMPTE ST 2059-2
- Oscillator technology and stability metrics (Allan deviation, MTIE, TDEV)
- GNSS timing, holdover, and anti-spoofing techniques
- Network Time Security (NTS) and PTP security mechanisms
- Linux PTP hardware clocks, `linuxptp`, `chrony`, and `phc2sys` tuning
- Distributed LET and time-triggered scheduling over synchronized clocks
- Clock synchronization in wireless and 5G industrial networks