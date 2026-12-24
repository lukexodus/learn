## IEEE 1588 Precision Time Protocol


### Overview

IEEE 1588, the Precision Time Protocol (PTP), distributes time and frequency across a packet network with accuracy from microseconds down to nanoseconds, depending on hardware support. Version 1 (IEEE 1588-2002) was designed for test and measurement and industrial automation. Version 2 (IEEE 1588-2008, "PTPv2") added boundary and transparent clocks, profiles, unicast negotiation, and management improvements. IEEE 1588-2019 (PTP v2.1) added optional security mechanisms, monitoring, and clarifications, and it remains backward compatible with PTPv2 at the message level. PTP is used wherever NTP accuracy (typically milliseconds) is insufficient: motion control, power substations, telecommunications, financial trading, broadcast media, and test systems.

PTP is a framework. The base standard defines message formats, clock types, and state machines, while **profiles** select the options for a given industry (default profile, power profile, telecom profiles, IEEE 802.1AS gPTP, and others).

**Key Points**

- PTP uses a hierarchical master-slave model. The Best Master Clock Algorithm (BMCA) selects a grandmaster automatically, and each port takes a role (master, slave, passive).
- Accuracy depends more on hardware timestamping and network support (boundary or transparent clocks) than on the protocol arithmetic.
- The offset computation assumes the network path delay is symmetric. Any asymmetry appears directly as offset error of half the asymmetry.
- Transports include UDP over IPv4 (ports 319 and 320), UDP over IPv6, and IEEE 802.3 Layer 2 (EtherType `0x88F7`).
- PTP timescale is TAI-based (International Atomic Time), and UTC is derived using a carried UTC offset (currently 37 s at the time of writing, verify against IERS announcements).
- Profiles determine interoperability. Two devices that both "support PTP" but implement different profiles may not synchronize.

---

### PTP Timescale and Clock Concepts

| Concept | Description |
| --- | --- |
| PTP epoch | 1 January 1970 00:00:00 TAI, same numeric origin as the Unix epoch but counted in TAI |
| Timestamp format | 48-bit seconds plus 32-bit nanoseconds (10 bytes) in messages |
| UTC offset | TAI minus UTC in seconds, carried in Announce messages (`currentUtcOffset`) |
| Leap second flags | `leap59` and `leap61` indicate an upcoming leap second insertion or deletion at the end of the UTC day |
| Correction field | 64-bit signed value in units of 2^-16 ns, allowing sub-nanosecond corrections |
| Time source | Indicates the origin (GNSS, atomic clock, NTP, internal oscillator, and others) |
| PTP domain | An independent PTP system identified by `domainNumber` (0 to 127), with its own grandmaster and message flow |

Relationship between timescales:

$$T_{UTC} = T_{TAI} - \text{currentUtcOffset}$$

**Example:** With a `currentUtcOffset` of 37 s, a PTP time of 1,800,000,037 s corresponds to a UTC time of 1,800,000,000 s since the Unix epoch. Devices that use PTP time for system time must apply the offset and handle leap second events (`phc2sys` and similar tools do this).

---

### Clock Types

| Clock Type | Ports | Function |
| --- | --- | --- |
| Ordinary clock (OC) | 1 | Either a grandmaster (source of time) or a slave (consumer of time) |
| Boundary clock (BC) | 2 or more | Terminates PTP on each port, synchronizes its own clock to the upstream master, and acts as a master on downstream ports. Isolates segments and prevents queueing noise from accumulating |
| End-to-end transparent clock (E2E TC) | 2 or more | Forwards PTP event messages and adds their residence time in the device to the correction field. Also does not participate in BMCA |
| Peer-to-peer transparent clock (P2P TC) | 2 or more | Adds residence time plus the measured upstream link delay (from peer delay measurement on each link) to the correction field |
| Management node |  | Sends and receives management messages for configuration and monitoring |

```mermaid
flowchart TD
    GM[Grandmaster Ordinary Clock] --> BC1[Boundary Clock]
    BC1 --> TC1[Transparent Clock Switch]
    TC1 --> S1[Slave Ordinary Clock A]
    TC1 --> S2[Slave Ordinary Clock B]
    BC1 --> BC2[Boundary Clock]
    BC2 --> S3[Slave Ordinary Clock C]
    BC2 --> S4[Slave Ordinary Clock D]
```

**Boundary versus transparent.** A boundary clock regenerates timing at every hop, which requires each BC to run its own servo and can accumulate servo noise over long chains. A transparent clock measures residence time and corrects the message in flight, so it does not add its own clock noise, but the end-to-end path still passes through several devices. Both approaches reach sub-microsecond accuracy when hardware timestamps are used. Long BC chains and TC chains have different error accumulation behaviors, so the choice is guided by the profile and by the hardware available.

---

### Message Types

PTP messages are divided into **event** messages, which are timestamped at the reference plane, and **general** messages, which carry data and are not timestamped.

| Message | Class | Type Code | Purpose |
| --- | --- | --- | --- |
| Sync | Event | 0x0 | Carries (one-step) or announces (two-step) the origin timestamp from the master |
| Delay_Req | Event | 0x1 | Slave requests delay measurement (end-to-end mechanism) |
| Pdelay_Req | Event | 0x2 | Starts a peer delay measurement on a link |
| Pdelay_Resp | Event | 0x3 | Responds to a Pdelay_Req |
| Follow_Up | General | 0x8 | Carries the precise Sync transmit timestamp in two-step mode |
| Delay_Resp | General | 0x9 | Returns the Delay_Req receive time to the slave |
| Pdelay_Resp_Follow_Up | General | 0xA | Carries the Pdelay_Resp transmit timestamp in two-step mode |
| Announce | General | 0xB | Advertises clock quality attributes for the BMCA |
| Signaling | General | 0xC | Unicast negotiation, message rate requests, and other TLV exchanges |
| Management | General | 0xD | Reading and writing data sets and configuration |

#### Common Header

Every PTP message begins with a 34-byte header.

| Field | Size | Description |
| --- | --- | --- |
| transportSpecific / messageType | 1 byte | Upper nibble identifies the profile or transport (0x1 for 802.1AS), lower nibble is the message type |
| versionPTP | 1 byte | 2 for PTPv2 and PTPv2.1 |
| messageLength | 2 bytes | Total length |
| domainNumber | 1 byte | Domain identifier |
| flagField | 2 bytes | Two-step, unicast, leap second flags, and others |
| correctionField | 8 bytes | Accumulated residence and link delay corrections, in 2^-16 ns |
| sourcePortIdentity | 10 bytes | Clock identity (8 bytes) plus port number (2 bytes) |
| sequenceId | 2 bytes | Message sequence number |
| controlField | 1 byte | Legacy field |
| logMessageInterval | 1 byte | Base-2 logarithm of the message interval in seconds |

#### Transport Mappings

| Transport | Addresses | Notes |
| --- | --- | --- |
| UDP/IPv4 | Event messages: port 319. General messages: port 320. Multicast `224.0.1.129` (primary), `224.0.0.107` (peer delay) | Default profile |
| UDP/IPv6 | `FF0x::181` and `FF02::6B` | Scope depends on the profile |
| IEEE 802.3 Layer 2 | EtherType `0x88F7`, multicast `01:1B:19:00:00:00` (primary) and `01:80:C2:00:00:0E` (peer delay, link-local) | Used by power, telecom, and 802.1AS profiles |
| Unicast | Configured or negotiated peer addresses | Common for WAN and telecom |

---

### Delay Measurement Mechanisms

#### Two-Step Sync Exchange

In two-step operation, the master sends a Sync message and records its transmit time, then sends a Follow_Up carrying that precise timestamp. One-step operation inserts the timestamp into the Sync message on the fly in hardware, which removes the Follow_Up but needs hardware support to update the checksum and the frame.

#### End-to-End (E2E) Delay Request-Response

```mermaid
sequenceDiagram
    participant M as Master
    participant S as Slave
    M->>S: Sync (t1 recorded at master)
    Note over S: t2 = Sync receive time at slave
    M->>S: Follow_Up (carries t1)
    S->>M: Delay_Req (t3 recorded at slave)
    Note over M: t4 = Delay_Req receive time at master
    M->>S: Delay_Resp (carries t4)
```

With timestamps $t_1$ (Sync sent by master), $t_2$ (Sync received by slave), $t_3$ (Delay_Req sent by slave), and $t_4$ (Delay_Req received by master), assuming symmetric path delay:

$$\text{meanPathDelay} = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$



$$\text{offset}_{slave} = \frac{(t_2 - t_1) - (t_4 - t_3)}{2}$$

The slave clock is then corrected by subtracting the offset. In a network with transparent clocks, the correction field values are subtracted from the measured intervals.

**Example:** With $t_1 = 1000\ \text{ns}$, $t_2 = 1650\ \text{ns}$, $t_3 = 1800\ \text{ns}$, and $t_4 = 2250\ \text{ns}$ (in each device's local time):

$$\text{meanPathDelay} = \frac{(1650 - 1000) + (2250 - 1800)}{2} = \frac{650 + 450}{2} = 550\ \text{ns}$$



$$\text{offset} = \frac{650 - 450}{2} = 100\ \text{ns}$$

The slave clock is 100 ns ahead of the master and should be stepped or slewed back by 100 ns. The path delay of 550 ns is the estimated one-way delay.

#### Peer-to-Peer (P2P) Delay Mechanism

Each link partner measures the delay to its neighbor with Pdelay_Req, Pdelay_Resp, and Pdelay_Resp_Follow_Up messages, using timestamps $t_1$ to $t_4$ as in the 802.1AS peer delay. The mean link delay is:

$$D_{link} = \frac{(t_4 - t_1) - (t_3 - t_2)}{2}$$

P2P measures each link independently and continuously, so path changes (for example, after a ring reconfiguration) do not require the slave to remeasure the whole path. The mechanism is required by gPTP and by several industrial profiles. E2E and P2P must not be mixed in the same domain, since the two mechanisms are incompatible.

#### Effect of Asymmetry

If the forward delay $D_f$ and the reverse delay $D_r$ differ, the offset error is:

$$\epsilon = \frac{D_f - D_r}{2}$$

**Example:** Fibre strands of different lengths (a 20 m difference gives roughly 100 ns of delay difference at about 5 ns per meter) produce a 50 ns error. Asymmetry from queueing in non-PTP-aware switches is variable and can be tens of microseconds, which is the main reason PTP-aware hardware is used. Fixed asymmetry can be compensated with the `delayAsymmetry` parameter.

---

### Best Master Clock Algorithm (BMCA)

Each port receives Announce messages from candidate masters and compares the data sets. The comparison proceeds in a fixed order.

| Order | Attribute | Rule |
| --- | --- | --- |
| 1 | priority1 | Lower value wins (0 to 255) |
| 2 | clockClass | Lower value wins (for example, 6 for a primary reference clock locked to GNSS, 7 for holdover, 248 for a default free-running clock, 255 for a slave-only clock) |
| 3 | clockAccuracy | Lower code wins (for example, 0x20 is within 25 ns, 0x21 is within 100 ns) |
| 4 | offsetScaledLogVariance | Lower wins (a measure of stability) |
| 5 | priority2 | Lower value wins |
| 6 | clockIdentity | Lower wins, final tie-breaker (derived from the MAC address) |

Port states resulting from the algorithm:

| State | Behavior |
| --- | --- |
| INITIALIZING / LISTENING | Starting, waiting for Announce messages |
| MASTER | Sends Announce, Sync, and responds to delay requests |
| SLAVE | Synchronizes to the selected master |
| PASSIVE | Neither master nor slave, used to break loops and on redundant paths |
| UNCALIBRATED | Transitional state before the slave is locked |
| FAULTY / DISABLED | Not operating |

If Announce messages stop arriving for `announceReceiptTimeout` intervals (default 3, and the default `logAnnounceInterval` is 1 s), the BMCA runs again and a new master is selected. A grandmaster failover in the default profile therefore takes a few seconds unless intervals are shortened. **Slave-only clocks** (clockClass 255, or `slaveOnly` set) never become masters, which is a simple way to keep end devices from taking over.

---

### Profiles

| Profile | Standard | Transport | Delay Mechanism | Typical Use |
| --- | --- | --- | --- | --- |
| Default profile (E2E) | IEEE 1588-2008 Annex J.3 | UDP/IPv4 | E2E | General purpose, test and measurement |
| Default profile (P2P) | IEEE 1588-2008 Annex J.4 | UDP/IPv4 | P2P | General purpose with peer delay |
| Power profile (C37.238-2011 / 2017, IEC/IEEE 61850-9-3) | IEEE / IEC | Layer 2 | P2P | Substation automation, sampled values, sub-microsecond total time error over defined hops |
| Telecom profile G.8265.1 | ITU-T | UDP/IPv4, unicast | E2E | Frequency synchronization over networks without on-path support |
| Telecom profile G.8275.1 | ITU-T | Layer 2 multicast | E2E | Phase and time synchronization with full on-path support (boundary clocks at every node) |
| Telecom profile G.8275.2 | ITU-T | UDP/IPv4 or IPv6, unicast | E2E | Phase and time synchronization with partial on-path support |
| IEEE 802.1AS (gPTP) | IEEE | Layer 2 | P2P only | TSN, AVB, automotive |
| SMPTE ST 2059-2 | SMPTE | UDP/IPv4 | E2E | Professional broadcast media |
| AES67 media profile | AES | UDP/IPv4 | E2E or P2P | Professional audio over IP |
| Enterprise profile | IETF draft (informational) | UDP/IPv4 | E2E | Corporate networks |
| Industry Automation (IEC/IEEE 60802) | IEC/IEEE | Layer 2 | P2P | Industrial TSN, uses 802.1AS in multiple domains |
| PROFINET (IEC 61158 with IEEE 1588) | IEC | Layer 2 | P2P | PROFINET IRT and related, uses its own PTCP clock synchronization in earlier versions [Unverified: check the specific PROFINET version for the timing mechanism] |

Profile parameter names, defaults, and ranges vary by document version [Unverified: confirm against the current profile text].

---

### Accuracy Factors and Hardware

| Timestamping Method | Typical Accuracy | Notes |
| --- | --- | --- |
| Software (application layer) | 10 µs to over 1 ms | Depends on OS scheduling and interrupts |
| Software (kernel, driver level) | Roughly 1 to 10 µs [Inference] | Reduced OS variability but still subject to interrupt latency |
| Hardware at the MAC | Tens of ns | Excludes PHY latency variation |
| Hardware at the PHY | Single-digit to tens of ns | Best for sub-100 ns, and the reference plane is closest to the medium |

Contributors to time error:

| Source | Effect | Mitigation |
| --- | --- | --- |
| Timestamp resolution | A 125 MHz counter gives 8 ns quantization | Higher-frequency counters, or sub-cycle interpolation |
| Oscillator noise and wander | Increases servo error between messages | TCXO, OCXO, or rubidium, and shorter Sync intervals |
| Packet delay variation (PDV) | Queueing in non-aware switches adds random delay | Boundary or transparent clocks, and QoS priority |
| Path asymmetry | Direct offset error of half the asymmetry | Calibration, symmetric cabling, `delayAsymmetry` |
| Residence time measurement error | Accumulates in transparent clock chains | Hardware timestamps at ingress and egress |
| Servo design | Trade-off between noise rejection and tracking | Tuned PI or Kalman-based servo |
| Temperature | Alters oscillator frequency and PHY latency | Temperature-compensated components |

The clock servo commonly uses a proportional-integral controller on the measured offset $\theta_k$:

$$f_{adj,k} = K_p \cdot \theta_k + K_i \sum_{j \le k} \theta_j$$

The frequency adjustment $f_{adj}$ is applied as a slew (in parts per billion), and large offsets are corrected with a step. The linuxptp servo defaults are `pi_proportional_const` and `pi_integral_const` values that depend on the Sync interval [Unverified: defaults vary by version].

**Sync interval trade-off.** A shorter Sync interval reduces the time between corrections, so a free-running oscillator drifts less between updates. With a frequency error $\epsilon$ of 10 ppb and a Sync interval $T$ of 1 s, drift between messages is $\epsilon T = 10\ \text{ns}$. At 125 ms it is 1.25 ns. Higher message rates cost bandwidth and processing, but the load remains small.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" role="img" aria-label="PTP end-to-end timestamp exchange">
<title>PTP End-to-End Timestamp Exchange (svg_diagram)</title>
<rect x="0" y="0" width="700" height="340" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" fill="#111">PTP End-to-End Timestamp Exchange (svg_diagram)</text>

<text x="150" y="55" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Master clock</text>

<text x="550" y="55" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Slave clock</text>

<line x1="150" y1="65" x2="150" y2="300" stroke="#333" stroke-width="2" />

<line x1="550" y1="65" x2="550" y2="300" stroke="#333" stroke-width="2" />

<line x1="150" y1="90" x2="550" y2="130" stroke="#1f618d" stroke-width="2" />
<polygon points="544,122 552,130 542,134" fill="#1f618d" />
<text x="350" y="100" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f618d">Sync</text>
<text x="120" y="94" text-anchor="end" font-family="sans-serif" font-size="12" fill="#111">t1</text>
<text x="580" y="134" text-anchor="start" font-family="sans-serif" font-size="12" fill="#111">t2</text>
<line x1="150" y1="150" x2="550" y2="190" stroke="#1e8449" stroke-width="2" stroke-dasharray="6,3" />
<polygon points="544,182 552,190 542,194" fill="#1e8449" />
<text x="350" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1e8449">Follow_Up (carries t1)</text>
<line x1="550" y1="220" x2="150" y2="260" stroke="#c0392b" stroke-width="2" />
<polygon points="156,252 148,260 158,264" fill="#c0392b" />
<text x="350" y="230" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#c0392b">Delay_Req</text>
<text x="580" y="224" text-anchor="start" font-family="sans-serif" font-size="12" fill="#111">t3</text>
<text x="120" y="264" text-anchor="end" font-family="sans-serif" font-size="12" fill="#111">t4</text>

<text x="350" y="300" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">offset = ((t2 - t1) - (t4 - t3)) / 2</text>

<text x="350" y="322" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">meanPathDelay = ((t2 - t1) + (t4 - t3)) / 2</text>

</svg>

---

### Message Rates and Bandwidth

| Message | Default Log Interval (Default Profile) | Typical Period | Power Profile | Telecom G.8275.1 |
| --- | --- | --- | --- | --- |
| Announce | 1 | 2 s (default range 0 to 4) | 0 (1 s) | -3 (8 per second) |
| Sync | 0 | 1 s | 0 (1 s) | -4 (16 per second) |
| Delay_Req | 0 to 5 (slave chooses) | 1 s and up | Not applicable (P2P) | -4 |
| Pdelay_Req | 0 | 1 s | 0 | Not applicable |

The log interval is $\log_2$ of the period in seconds, so $-4$ means 16 messages per second. Message rates and defaults vary by profile [Unverified: verify per profile]. A two-step Sync plus Follow_Up pair of about 100 to 150 bytes total at 16 pairs per second is roughly 15 to 20 kbit/s, small compared with any Ethernet link.

$$BW \approx \frac{(L_{Sync} + L_{FollowUp}) \times 8}{T_{sync}}$$



---

### Multicast, Unicast, and Network Design

| Aspect | Guidance |
| --- | --- |
| Multicast forwarding | PTP UDP multicast on `224.0.1.129` should reach all nodes in the domain. Configure IGMP snooping with a querier so that the group is delivered only where needed, and confirm that the switch does not drop it |
| Link-local peer delay | The peer delay group `224.0.0.107` (UDP) or `01:80:C2:00:00:0E` (Layer 2) is not forwarded by bridges, which matches the per-link function |
| Unicast negotiation | Announce, Sync, and Delay_Resp grants are requested with Signaling messages, and the master keeps a table of slave leases. Common in telecom |
| QoS | Mark PTP with a high priority (for example, DSCP EF or CS6, and PCP 6 or 7) so it is not queued behind bulk traffic, since queueing is the main source of PDV in non-aware switches |
| Redundancy | Ring and mesh topologies (RSTP, MRP, PRP, HSR) change the path, and asymmetric path changes can cause step errors. Profiles such as the power profile define behavior for these cases |
| Non-PTP switches | Allowed by the default profile but degrade accuracy through queue-dependent delay. Not allowed in gPTP |
| Wireless and cellular | Higher asymmetry and jitter, and accuracy is typically far worse than wired Ethernet |
| Hops | Error accumulates with hop count. Telecom G.8271 budgets total time error in the hundreds of nanoseconds over a reference chain [Unverified: check the current recommendation values] |

---

### Grandmaster Options and Holdover

| Source | Typical Accuracy to UTC | Notes |
| --- | --- | --- |
| GNSS-disciplined grandmaster | Tens of ns | Requires antenna with sky view. Vulnerable to jamming and spoofing |
| Cesium or rubidium primary standard | Better than 10 ns depending on class | Holdover for extended outages |
| NTP-referenced PTP master | Milliseconds down to microseconds | Suitable for a plant-wide domain that does not require absolute accuracy |
| Free-running oscillator | Arbitrary offset | Adequate when only relative synchronization inside the domain matters |

**Holdover.** When the reference is lost, the grandmaster keeps time on its local oscillator. A rough time error growth for a constant fractional frequency offset $\epsilon$ over duration $t$ is:

$$\Delta t = \epsilon \cdot t$$

**Example:** An OCXO with 1 ppb residual frequency error accumulates 3.6 µs per hour. A TCXO at 100 ppb accumulates 360 µs per hour. The `clockClass` should change to a holdover class (for example 7) so that downstream devices can select a better source. Practical holdover also includes aging and temperature effects, and the values are typical estimates.

---

### Security

PTP was originally designed for trusted networks. Threats include grandmaster spoofing (a rogue Announce with better attributes), delay attacks (a man-in-the-middle that increases delay in one direction), message replay, modification of the correction field, and denial of service through malformed messages or floods. Time errors can disturb scheduling, logging, and control loops.

| Measure | Description |
| --- | --- |
| Network isolation | Dedicated VLAN or physical segment for PTP, and access control on ports |
| Port filtering | Drop PTP messages on access ports where no PTP device is expected. Allow only trusted master ports |
| Static configuration | Use fixed master and slave port roles (external port configuration) or `slaveOnly` on end devices |
| Redundant time sources | Multiple grandmasters and monitoring of offsets between them to detect anomalies |
| IEEE 1588-2019 Annex P (experimental security) | Defines an authentication TLV with integrity check (ICV), and key management options. Optional, and adoption is limited so far [Inference: support varies across vendors] |
| MACsec (IEEE 802.1AE) | Protects link-level confidentiality and integrity, and requires that PTP hardware timestamps are taken with MACsec in mind |
| GNSS protection | Multi-constellation receivers, anti-jam antennas, and monitoring for spoofing |
| Monitoring | Alarm on grandmaster identity change, offset excursions, and unexpected domain numbers |

Delay attacks cannot be detected by the offset computation itself, since asymmetric delay looks like an offset. Independent references (for example a second time source or a local PPS comparison) are the practical detection method.

---

### Implementation with linuxptp

`linuxptp` provides `ptp4l` (the PTP daemon), `phc2sys` (PHC to system clock synchronization), `pmc` (a management client), and `ts2phc` (synchronizes a PHC to an external pulse or GNSS timestamp).

```bash
# Check hardware timestamping support and PHC index
ethtool -T eth0

# Ordinary clock slave using the default profile (UDP/IPv4, E2E), hardware timestamps
sudo ptp4l -i eth0 -m -H -s
# Options: -i interface, -m print to stdout, -H hardware timestamping, -s slave only

# Grandmaster-capable configuration file (example)
cat > default_gm.cfg << 'EOF'
[global]
domainNumber            0
priority1               128
priority2               128
clockClass              248
clockAccuracy           0xFE
logAnnounceInterval     1
logSyncInterval         0
announceReceiptTimeout  3
delay_mechanism         E2E
network_transport       UDPv4
time_stamping           hardware
tx_timestamp_timeout    10
EOF
sudo ptp4l -i eth0 -f default_gm.cfg -m

# Layer 2, peer-to-peer (power / gPTP style) configuration
sudo ptp4l -i eth0 -2 -P -m -H
# -2 selects Layer 2 transport, -P selects the P2P delay mechanism

# Boundary clock with two ports
sudo ptp4l -i eth0 -i eth1 -f default_gm.cfg -m -H

# Discipline the system clock from the PHC (slave side), converting TAI to UTC
sudo phc2sys -s eth0 -c CLOCK_REALTIME -w -m

# Query the running daemon
sudo pmc -u -b 0 -t 1 "GET CURRENT_DATA_SET"
sudo pmc -u -b 0 -t 1 "GET PARENT_DATA_SET"
sudo pmc -u -b 0 -t 1 "GET TIME_STATUS_NP"
```

**Output:** The `ptp4l` log on a locked slave shows lines such as `master offset 8 s2 freq -1210 path delay 640`, where the offset is in nanoseconds, `s2` is the locked servo state (`s0` unlocked, `s1` stepping), `freq` is the frequency adjustment in ppb, and `path delay` is the measured mean path delay in nanoseconds. `GET CURRENT_DATA_SET` returns `stepsRemoved` (the number of hops to the grandmaster), `offsetFromMaster`, and `meanPathDelay`. The format varies by linuxptp version.

#### Programmatic Monitoring (Python)

```python
import re
import subprocess

def read_ptp_offset(iface: str = "eth0", samples: int = 10) -> list[int]:
    """Run ptp4l briefly in the foreground and collect master offsets (ns)."""
    pattern = re.compile(r"master offset\s+(-?\d+)\s+s(\d)")
    offsets = []
    proc = subprocess.Popen(
        ["ptp4l", "-i", iface, "-m", "-H", "-s"],
        stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True,
    )
    try:
        for line in proc.stdout:
            m = pattern.search(line)
            if m and m.group(2) == "2":          # only count locked servo samples
                offsets.append(int(m.group(1)))
                if len(offsets) >= samples:
                    break
    finally:
        proc.terminate()
    return offsets

def summarize(offsets: list[int]) -> dict:
    n = len(offsets)
    mean = sum(offsets) / n
    rms = (sum(o * o for o in offsets) / n) ** 0.5
    return {"n": n, "mean_ns": mean, "rms_ns": rms,
            "max_abs_ns": max(abs(o) for o in offsets)}

# Example: print(summarize(read_ptp_offset()))
```

**Output:** A dictionary with sample count, mean offset, RMS offset, and maximum absolute offset, for example `{'n': 10, 'mean_ns': -3.2, 'rms_ns': 14.6, 'max_abs_ns': 27}`. Values are illustrative. Running a second `ptp4l` alongside an existing daemon on the same interface is not appropriate, so in production, read from the existing daemon with `pmc` or its UDS interface instead.

**Wireshark display filters:**

| Filter | Purpose |
| --- | --- |
| `ptp` | All PTP messages |
| `ptp.v2.messagetype == 0x0` | Sync |
| `ptp.v2.messagetype == 0x1` | Delay_Req |
| `ptp.v2.messagetype == 0xb` | Announce |
| `ptp.v2.domainnumber == 0` | One domain |
| `udp.port == 319 or udp.port == 320` | UDP-transported PTP |
| `eth.type == 0x88f7` | Layer 2 PTP |
| `ptp.v2.correction.ns != 0` | Frames with a non-zero correction field (transparent clock activity) |

---

### Comparison with NTP and IEEE 802.1AS

| Property | NTP | PTP (IEEE 1588 default) | gPTP (IEEE 802.1AS) |
| --- | --- | --- | --- |
| Typical accuracy | 1 to 100 ms (WAN), sub-ms on a LAN | Sub-µs with hardware support | Sub-µs, tens of ns with good hardware |
| Timestamping | Software | Hardware preferred | Hardware required |
| Network support | None needed | Optional TC or BC for best accuracy | Every bridge must be time-aware |
| Delay mechanism | Client-server round trip | E2E or P2P | P2P only |
| Transport | UDP/IP (port 123) | UDP/IP or Layer 2 | Layer 2 |
| Topology | Hierarchical strata | Master-slave with BMCA | Master-slave with BMCA, simplified profile |
| Timescale | UTC | TAI with UTC offset | TAI-based (PTP) |
| Typical use | IT and general systems | Automation, power, telecom, finance | TSN, AVB, automotive |

NTP and PTP can coexist. A common architecture uses PTP inside the plant for tight synchronization and NTP or GNSS as the reference for the grandmaster, with chrony or ntpd on servers that need UTC only.

---

### Applications

| Application | Requirement | PTP Usage |
| --- | --- | --- |
| Industrial motion control | Sub-µs synchronization of drives and controllers | Layer 2 P2P, working clock domain, IEC/IEEE 60802 |
| Power substations | About 1 µs total time error for sampled values and synchrophasors | Power profile (IEC/IEEE 61850-9-3) with P2P transparent clocks |
| 4G and 5G mobile networks | ±1.5 µs phase alignment for TDD, tighter for advanced features | ITU-T G.8275.1 and G.8275.2 |
| Financial trading | Regulatory timestamp accuracy (for example, 100 µs or 1 ms under MiFID II RTS 25 depending on activity, and much tighter in practice) | Enterprise or custom profiles with GNSS grandmasters |
| Broadcast media | Frame and audio sample alignment | SMPTE ST 2059-2 and AES67 |
| Test and measurement | Distributed data acquisition | Default profile with hardware timestamps |
| Data centers and HPC | Distributed transaction ordering and logging | Default profile or vendor-specific profiles |

---

### Design and Commissioning Guidelines

1. **Choose the profile first.** Select the profile required by the industry and the equipment, and do not mix delay mechanisms or transports within one domain.
2. **Use PTP-aware hardware end to end** for sub-microsecond targets, with hardware timestamps in the NICs and boundary or transparent clocks in the switches.
3. **Design the grandmaster hierarchy.** Set `priority1` and `priority2` deliberately, mark end devices `slaveOnly`, provide a backup grandmaster with a lower priority, and test failover time.
4. **Keep hop counts low** and verify the total time error against the accumulated budget for the worst path.
5. **Treat asymmetry seriously.** Use matched fibre lengths or compensate with measured `delayAsymmetry`, and avoid media converters with unknown latency.
6. **Prioritize PTP traffic** with QoS, and filter it from untrusted ports.
7. **Plan the reference.** Provide a GNSS-disciplined or otherwise traceable source where absolute time is needed, and specify holdover.
8. **Secure the time base.** Use network segmentation, port controls, redundant references, and monitoring, and adopt authentication where available.
9. **Monitor.** Collect offset from master, path delay, servo state, grandmaster identity, and `stepsRemoved`, and alarm on excursions.
10. **Verify independently.** Compare device outputs using a PPS signal and an oscilloscope or a time interval counter, and test start-up, link failure, and grandmaster loss.

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Slave never locks, stays in LISTENING or UNCALIBRATED | Multicast not delivered, wrong domain or profile, or the transport differs (UDP vs Layer 2) | Capture on the slave, IGMP snooping and querier, domain number, `delay_mechanism` |
| Two grandmasters in one domain | Partitioned network, or the BMCA sees inconsistent Announce messages | `GET PARENT_DATA_SET` on multiple nodes, topology, VLAN configuration |
| Offset noisy or spiking | Software timestamping, PDV from non-aware switches, or interrupt load | `ethtool -T`, use hardware timestamps, add BC or TC, QoS priority |
| Constant offset of tens to hundreds of ns | Uncompensated path asymmetry or PHY timestamp bias | Cable length check, `delayAsymmetry`, PPS measurement |
| Time steps after a network event | Path change (RSTP or ring reconfiguration), or a grandmaster change | Logs of the BMCA, `stepsRemoved`, ring protocol settings |
| Delay measurement fails | E2E and P2P mixed, peer does not answer Pdelay, or the switch drops the peer delay group | Capture `Pdelay_Req` and `Pdelay_Resp`, delay mechanism on both ends |
| System time off by 37 s (or another integer of seconds) | The UTC/TAI offset not applied | `phc2sys -w` (wait for ptp4l and apply the offset), `currentUtcOffset` |
| Sync degrades under load | PTP frames queued behind bulk traffic | Verify DSCP or PCP marking and queue mapping on each hop |
| Slaves flap between masters | Similar priority values with unstable clock quality, or intermittent Announce loss | Set explicit priorities, check the announce timeout and packet loss |
| Grandmaster loses GNSS and quality drops silently | The `clockClass` does not reflect holdover | Check grandmaster alarms and time-source monitoring |

---

### Limitations and Trade-offs

| Aspect | Consideration |
| --- | --- |
| Symmetry assumption | Unknown asymmetry cannot be detected by the protocol, and it directly adds error |
| Hardware dependency | Sub-microsecond accuracy requires PTP-aware NICs and switches, which raises cost |
| Profile fragmentation | Many profiles with differing options make multi-vendor interoperability depend on exact profile conformance |
| Failover time | BMCA reconvergence takes seconds in default settings, so tight availability needs shorter intervals, static roles, or multi-domain redundancy |
| Security | Native authentication is optional and rarely deployed, so trust rests on network design |
| Scale | Accuracy degrades over long chains and large networks, and each hop adds error |
| GNSS dependence | Reliance on GNSS creates a common-mode vulnerability, so a terrestrial backup is advisable |
| Leap seconds and timescale | Errors in the TAI to UTC offset produce whole-second errors, so leap second handling must be tested |

---

### Best Practices Summary

1. Select one profile per domain and configure every device to it, including transport, delay mechanism, domain number, and message rates.
2. Use hardware timestamping and PTP-aware network elements wherever accuracy targets are below a few microseconds.
3. Define the clock hierarchy explicitly, with `slaveOnly` end devices, and a tested backup grandmaster.
4. Prioritize and protect PTP traffic, and restrict which ports may originate Announce and Sync.
5. Measure asymmetry and compensate it, then validate the final result with an independent PPS comparison.
6. Monitor offset, path delay, and grandmaster identity continuously, and record them for later analysis.
7. Test failure modes (link loss, grandmaster loss, ring reconfiguration, GNSS loss, leap second) before commissioning.
8. Retest synchronization after firmware or hardware changes.

**Conclusion**

IEEE 1588 provides a flexible, profile-based framework for distributing precise time and frequency over Ethernet and IP networks. Its offset and delay calculations are simple, and the achievable accuracy is determined by timestamp location, oscillator quality, network support through boundary and transparent clocks, and the symmetry of the path. Profiles for power, telecom, media, and industrial automation select and constrain the options, while IEEE 802.1AS applies the protocol to TSN with peer-to-peer delay measurement and time-aware bridges. Sound deployments combine PTP-aware hardware, deliberate grandmaster and holdover design, QoS and security controls, and independent verification. Standard editions, profile parameters, default values, UTC offsets, and product capabilities change over time and should be verified against the current IEEE, ITU-T, and vendor documents.

**Related Topics**

- IEEE 802.1AS Time Synchronization and gPTP Domains
- PTP Power Profile (IEC/IEEE 61850-9-3) for Substations
- ITU-T G.8275.1 and G.8275.2 Telecom Time Profiles
- Boundary Clocks versus Transparent Clocks Design
- Hardware Timestamping and PHC Servo Tuning in linuxptp
- GNSS Grandmasters, Holdover Oscillators, and Timing Resilience
- PTP Security (IEEE 1588 Annex P, MACsec, and Attack Mitigation)
- Time Synchronization Measurement with PPS and Time Interval Counters
- NTP, Chrony, and Integration with PTP Domains
- Time-Aware Shaper and Time-Triggered Traffic in TSN