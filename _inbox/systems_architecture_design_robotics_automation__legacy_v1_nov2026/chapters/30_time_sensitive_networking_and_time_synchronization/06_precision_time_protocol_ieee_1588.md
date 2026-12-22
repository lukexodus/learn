## Precision Time Protocol IEEE 1588


The **Precision Time Protocol (PTP)**, standardized as IEEE 1588 ("Precision Clock Synchronization Protocol for Networked Measurement and Control Systems"), synchronizes the real-time clocks of devices on a packet network. Where the Network Time Protocol (NTP) typically achieves millisecond-level accuracy, PTP with hardware timestamping reaches sub-microsecond and, with suitable hardware and profiles, nanosecond-level accuracy. This accuracy is why it underpins coordinated motion control, multi-sensor data fusion, scheduled Ethernet traffic, and distributed measurement in robotics and automation.

Terms used throughout:

- **Time-Sensitive Networking (TSN):** the IEEE 802.1 family of Ethernet standards for bounded latency. Its scheduled-traffic mechanism, the Time-Aware Shaper (IEEE 802.1Qbv), opens and closes egress queue gates at specific instants, so every bridge must share a common time base.
- **gPTP (IEEE 802.1AS):** a layer-2 PTP profile used by TSN and Audio Video Bridging. It is derived from IEEE 1588.
- **PTP Hardware Clock (PHC):** a free-running counter in a NIC or switch that can be timestamped and adjusted by PTP software.

### Standard Evolution and Versions

IEEE 1588-2019 specifies PTP version 2.1, whose minor version number signals backward compatibility with version 2.0, while the 2002 and 2008 editions specified versions 1 and 2. The 2019 edition allows multicast, unicast, or both, defines mappings to UDP over IPv4 and IPv6 and to layer-2 IEEE 802.3 Ethernet, and defines message extension mechanisms, conformance requirements, and the requirements that profiles must meet. [ieee](https://sagroups.ieee.org/1588/2020/08/27/what-is-the-current-version-of-ptp/)[nimonik](https://standards.nimonik.com/products/ieee/ieee-1588/)

| Edition or amendment | Subject |
| --- | --- |
| IEEE 1588-2002 | PTP v1 (superseded) |
| IEEE 1588-2008 | PTP v2 (superseded) |
| IEEE 1588-2019 | PTP v2.1 (current base standard) |
| IEEE 1588a-2023 | Enhancements for Best Master Clock Algorithm (BMCA) mechanisms |
| IEEE 1588b-2022 | Mapping for transport over the Optical Transport Network (OTN) |
| IEEE 1588c-2024 | Terminology clarification |
| IEEE 1588d-2023 | Key management using the Group Domain of Interpretation (GDOI) |
| IEEE 1588e-2024 | MIB and YANG modules |
| IEEE 1588g-2022 | Optional alternative terminology for master/slave |

Source for the amendment list: the IEEE 1588 working group's public document list, which records these amendments as active. As of mid-2026 the working group reported a roll-up revision in comment resolution, an asymmetry-calibration amendment in ballot preparation, ongoing work on security, and a separate client-server protocol project (P1588.1). [ieee](https://sagroups.ieee.org/1588/public-documents/)[ietf](https://datatracker.ietf.org/meeting/126/materials/slides-126-ntp-ieee-1588-update-00)

Alternative terminology maps "master" to **time transmitter** and "slave" to **time receiver**. This reference uses the standard's original message and state names (such as `Delay_Req` and `SLAVE`) and notes the alternative where helpful.

### Core Concepts

#### Clock Roles and Devices

| Device | Description |
| --- | --- |
| **Grandmaster (GM) clock** | The clock that serves as the root time source of a domain, usually disciplined by GNSS or another primary reference |
| **Ordinary clock (OC)** | One PTP port. It is either a master-capable clock or slave-only |
| **Boundary clock (BC)** | Multiple PTP ports. One port synchronizes to an upstream master, and its other ports act as masters toward downstream devices. It terminates and regenerates PTP messages |
| **End-to-end transparent clock (E2E TC)** | A switch that does not terminate PTP. It measures the residence time of PTP event messages and adds it to their `correctionField` |
| **Peer-to-peer transparent clock (P2P TC)** | Like an E2E TC, but it also measures the delay of each link with the peer delay mechanism and adds it to the correction |
| **Management node** | Reads and writes PTP datasets via Management messages |

The 2019 edition generalizes devices as **PTP Instances** and **PTP Relay Instances**, which formalize the layering of BCs and TCs.

#### Domains, Identities, and Timescales

- A **domain** (`domainNumber`, 0 to 127) is an independent set of clocks that synchronize to each other. Devices ignore messages from other domains, so multiple domains can coexist on one network.
- A **clockIdentity** is an 8-byte EUI-64. A **PortIdentity** is the clockIdentity plus a 2-byte port number.
- The **PTP timescale** is based on International Atomic Time (TAI) with an epoch of 1 January 1970 00:00:00 TAI. UTC is derived by subtracting `currentUtcOffset`, which has been 37 s since the last leap second in 2016 (verify with the IERS bulletins). An **ARB** (arbitrary) timescale is also allowed for isolated systems.
- A timestamp is 48 bits of seconds plus 32 bits of nanoseconds. The 64-bit `correctionField` is in scaled nanoseconds, so the value in nanoseconds is:

$$correction_{ns} = \frac{correctionField}{2^{16}}$$

#### One-Step and Two-Step Clocks

- A **two-step** clock sends `Sync` and then a `Follow_Up` message that carries the precise transmit timestamp captured by hardware after the `Sync` left.
- A **one-step** clock inserts the timestamp into the `Sync` message on the fly as it leaves the port (hardware must also recompute checksums), which removes the `Follow_Up`.

### Message Types and Formats

All PTP messages begin with a common 34-byte header.

| Field | Size (bytes) |
| --- | --- |
| transportSpecific / messageType | 1 |
| versionPTP (minor version in the 2019 edition) | 1 |
| messageLength | 2 |
| domainNumber | 1 |
| minorSdoId | 1 |
| flagField | 2 |
| correctionField | 8 |
| messageTypeSpecific | 4 |
| sourcePortIdentity | 10 |
| sequenceId | 2 |
| controlField | 1 |
| logMessageInterval | 1 |

Message types:

| Class | Message | messageType | Purpose |
| --- | --- | --- | --- |
| Event (timestamped) | `Sync` | 0x0 | Carries (or is followed by) the master's transmit time |
| Event | `Delay_Req` | 0x1 | Slave requests path delay measurement (E2E mechanism) |
| Event | `Pdelay_Req` | 0x2 | Link delay request (P2P mechanism) |
| Event | `Pdelay_Resp` | 0x3 | Link delay response |
| General | `Follow_Up` | 0x8 | Precise `Sync` transmit time (two-step) |
| General | `Delay_Resp` | 0x9 | Master reports when it received `Delay_Req` |
| General | `Pdelay_Resp_Follow_Up` | 0xA | Precise `Pdelay_Resp` transmit time |
| General | `Announce` | 0xB | Advertises clock quality for BMCA |
| General | `Signaling` | 0xC | Unicast negotiation, interval requests, and other TLV-based signaling |
| General | `Management` | 0xD | Access to datasets |

The `Announce` body carries `originTimestamp` (10), `currentUtcOffset` (2), a reserved byte, `grandmasterPriority1` (1), `grandmasterClockQuality` (4), `grandmasterPriority2` (1), `grandmasterIdentity` (8), `stepsRemoved` (2), and `timeSource` (1), for 64 bytes in total with the header.

Transport mappings:

| Mapping | Addressing |
| --- | --- |
| UDP/IPv4 | Event messages on port 319, general messages on port 320. Default multicast 224.0.1.129, peer-delay multicast 224.0.0.107 |
| UDP/IPv6 | Multicast FF0x::181 (primary), FF02::6B (peer delay) |
| IEEE 802.3 (layer 2) | EtherType 0x88F7. Multicast 01-1B-19-00-00-00 (primary), 01-80-C2-00-00-0E (peer delay) |

### Synchronization Mechanisms

#### Delay Request-Response (End-to-End)

(svg_diagram) The four timestamps of the delay request-response exchange:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 340" width="680" height="340" font-family="sans-serif" font-size="12">
<title>PTP Delay Request-Response Exchange (svg_diagram)</title>
<text x="340" y="18" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">PTP Delay Request-Response Exchange (svg_diagram)</text>
<text x="140" y="46" text-anchor="middle" font-weight="bold" fill="currentColor">Master (time transmitter)</text>
<text x="540" y="46" text-anchor="middle" font-weight="bold" fill="currentColor">Slave (time receiver)</text>
<line x1="140" y1="56" x2="140" y2="312" stroke="currentColor" stroke-width="2" />
<line x1="540" y1="56" x2="540" y2="312" stroke="currentColor" stroke-width="2" />
<line x1="140" y1="80" x2="540" y2="120" stroke="#1f77b4" stroke-width="2" marker-end="url(#arr)" />
<text x="340" y="92" text-anchor="middle" fill="currentColor">Sync</text>
<line x1="140" y1="112" x2="540" y2="152" stroke="#1f77b4" stroke-width="2" stroke-dasharray="6 3" marker-end="url(#arr)" />
<text x="340" y="150" text-anchor="middle" fill="currentColor">Follow_Up (carries t1)</text>
<line x1="540" y1="190" x2="140" y2="230" stroke="#e8742a" stroke-width="2" marker-end="url(#arr)" />
<text x="340" y="200" text-anchor="middle" fill="currentColor">Delay_Req</text>
<line x1="140" y1="258" x2="540" y2="298" stroke="#e8742a" stroke-width="2" stroke-dasharray="6 3" marker-end="url(#arr)" />
<text x="340" y="268" text-anchor="middle" fill="currentColor">Delay_Resp (carries t4)</text>
<text x="128" y="84" text-anchor="end" fill="currentColor">t1</text>
<text x="552" y="124" fill="currentColor">t2</text>
<text x="552" y="194" fill="currentColor">t3</text>
<text x="128" y="234" text-anchor="end" fill="currentColor">t4</text>
<text x="340" y="334" text-anchor="middle" fill="currentColor">offset = ((t2 − t1) − (t4 − t3)) / 2 ; meanPathDelay = ((t2 − t1) + (t4 − t3)) / 2</text>
</svg>

- $t_1$ is the master's `Sync` transmit time. $t_2$ is the slave's `Sync` receive time.
- $t_3$ is the slave's `Delay_Req` transmit time. $t_4$ is the master's `Delay_Req` receive time, returned in `Delay_Resp`.

Assuming the path delay $d$ is symmetric and the slave's clock is ahead of the master by `offset`:

$$t_2 - t_1 = d + offset \qquad t_4 - t_3 = d - offset$$



$$offset = \frac{(t_2 - t_1) - (t_4 - t_3)}{2} \qquad d = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$

With transparent clocks on the path, the accumulated corrections are subtracted. Let $c_s$ be the `correctionField` accumulated on the `Sync`/`Follow_Up` and $c_d$ the correction accumulated on the `Delay_Req` (returned in `Delay_Resp`):

$$offset = \frac{(t_2 - t_1 - c_s) - (t_4 - t_3 - c_d)}{2}$$

**Example**

```python
def ptp_e2e(t1, t2, t3, t4, c_sync=0, c_dreq=0):
    ms = t2 - t1 - c_sync        # master-to-slave delay + offset
    sm = t4 - t3 - c_dreq        # slave-to-master delay - offset
    offset = (ms - sm) / 2
    delay = (ms + sm) / 2
    return offset, delay

t1, t2, t3, t4 = 0, 10_450, 20_000, 29_550   # nanoseconds
offset, delay = ptp_e2e(t1, t2, t3, t4)
print(f"offset = {offset:.0f} ns, meanPathDelay = {delay:.0f} ns")

# Sensitivity to path asymmetry: forward delay exceeds reverse delay by 200 ns
asym = 200
print(f"offset error from asymmetry = {asym/2:.0f} ns")
```

**Output**

```plaintext
offset = 450 ns, meanPathDelay = 10000 ns
offset error from asymmetry = 100 ns
```

The slave steers its clock to remove the 450 ns offset. Any difference between the forward and reverse delays appears in the result as an error of half the asymmetry, which PTP cannot detect by itself.

#### Peer Delay (Peer-to-Peer)

Each node measures the delay of the link to each neighbor with its own exchange: `Pdelay_Req` (requester timestamp $t_1$), `Pdelay_Resp` (responder receive time $t_2$, requester receive time $t_4$), and `Pdelay_Resp_Follow_Up` (responder transmit time $t_3$):

$$d_{link} = \frac{(t_4 - t_1) - (t_3 - t_2)}{2}$$

When the two clocks run at slightly different rates, the interval measured by the requester is scaled by the neighbor rate ratio $r$ (the ratio of the responder's frequency to the requester's) before subtraction:

$$d_{link} = \frac{r\,(t_4 - t_1) - (t_3 - t_2)}{2}$$

P2P TCs add the measured upstream link delay plus their residence time to the `Sync` `correctionField`, so the slave needs no end-to-end `Delay_Req`. Link delays are measured continuously, so after a topology change (for example a redundant ring failover) the new path's delays are already known and recovery is fast.

#### Comparison of the Two Mechanisms

| Aspect | Delay request-response (E2E) | Peer delay (P2P) |
| --- | --- | --- |
| Delay measured | Whole path, slave to master | Each link, node to neighbor |
| Transparent clock support | E2E TC adds residence time | P2P TC adds residence time plus link delay |
| Reconfiguration time | Slower: path delay must be re-measured end to end | Faster: neighbors already measured |
| Load on the master | Grows with the number of slaves (each sends `Delay_Req`) | Independent of the slave count |
| Interoperability | A port using E2E cannot synchronize to a peer using P2P (profiles must agree) | Same |

#### Clock Servo

The slave feeds each offset sample into a servo that adjusts the clock frequency (and occasionally steps the time). A common choice is a proportional-integral (PI) controller:

$$f_{adj}[k] = K_p\, e[k] + K_i \sum_{j \le k} e[j]\,\Delta t$$

where $e[k]$ is the measured offset. Practical servos step the clock for large initial offsets (for example, Linux `linuxptp` steps if the first offset exceeds 20 µs by default) and slew afterwards, so that applications do not see time jump backward.

### Best Master Clock Algorithm (BMCA)

Each port periodically sends `Announce` messages advertising its clock's properties. Each node runs the BMCA locally, comparing the datasets of every received `Announce` against its own, and independently reaches the same conclusion about which clock is the grandmaster.

The comparison order, from highest precedence to lowest:

1. `priority1` (user-assigned, default 128)
2. `clockClass`
3. `clockAccuracy`
4. `offsetScaledLogVariance`
5. `priority2` (user-assigned, default 128)
6. `clockIdentity` (final tie-break)

```mermaid
flowchart TD
    A[Receive Announce from foreign master] --> B{Same grandmaster as already known?}
    B -- yes --> C[Compare stepsRemoved and port identities<br/>to choose best path]
    B -- no --> D{priority1 lower?}
    D -- tie --> E{clockClass better?}
    E -- tie --> F{clockAccuracy better?}
    F -- tie --> G{offsetScaledLogVariance lower?}
    G -- tie --> H{priority2 lower?}
    H -- tie --> I[clockIdentity lower wins]
    D -- decided --> J[Winner becomes best master]
    E -- decided --> J
    F -- decided --> J
    G -- decided --> J
    H -- decided --> J
    I --> J
    J --> K{Is local clock better than the best foreign master?}
    K -- yes --> L[Port state: MASTER]
    K -- no --> M[Port state: SLAVE on the best-path port,<br/>PASSIVE on redundant paths]
```

Key `clockClass` values:

| clockClass | Meaning |
| --- | --- |
| 6 | Primary reference clock locked to a primary reference such as GNSS |
| 7 | Formerly class 6, now in holdover within its specification |
| 13 | Application-specific time source, locked |
| 14 | Formerly class 13, in holdover |
| 248 | Default for clocks with no better class |
| 255 | Slave-only clock (never becomes master) |

Additional degraded-holdover classes exist for devices that fall out of specification. [Unverified] Exact values for the degraded classes should be confirmed in the standard's table.

`clockAccuracy` is an enumerated value, for example 0x20 for within 25 ns, 0x21 within 100 ns, 0x23 within 1 µs, 0x25 within 10 µs, and 0xFE unknown.

Timing parameters for the default profile: `logAnnounceInterval` defaults to 1 (an `Announce` every 2 s), `announceReceiptTimeout` defaults to 3 intervals before a master is declared lost, and `logSyncInterval` defaults to 0 (one `Sync` per second). A faster `Announce` rate shortens failover time at the cost of more messages.

Port states include `INITIALIZING`, `FAULTY`, `DISABLED`, `LISTENING`, `MASTER`, `PASSIVE`, `UNCALIBRATED`, and `SLAVE` (with `PRE_MASTER` in the default state machine). The alternative terminology renames these to `TIME_TRANSMITTER` and `TIME_RECEIVER` equivalents.

The 2023 BMCA amendment adds an annex that explains how the default algorithm operates and extends the Enhanced Synchronization Accuracy Metrics TLV, with an illustrative alternate BMCA that selects the path to the grandmaster with the smallest reported time inaccuracy. The 2019 edition introduced this Enhanced Accuracy Metrics TLV. [ieee](https://sagroups.ieee.org/1588/?p=670)[itu](https://itu.int/en/ITU-T/Workshops-and-Seminars/2024/0713/Documents/Rodney%20Cummings.pdf)

### Boundary Clocks versus Transparent Clocks

```mermaid
flowchart LR
    GNSS[GNSS receiver / primary reference] --> GM[Grandmaster clock]
    GM --> BC1[Boundary clock switch]
    BC1 --> TC1[Transparent clock switch]
    BC1 --> OC1[Ordinary clock: robot controller]
    TC1 --> OC2[Ordinary clock: vision node]
    TC1 --> OC3[Ordinary clock: I/O node]
```

| Aspect | Boundary clock | Transparent clock |
| --- | --- | --- |
| Terminates PTP | Yes: its own servo and clock | No: forwards messages and edits `correctionField` |
| Isolates network noise | Yes (each segment is a separate sync domain) | No: end clock sees the full path |
| Error accumulation | Servo noise and "peaking" can accumulate along a long chain of BCs | Residence-time measurement error accumulates linearly, no servo cascade |
| Scalability | BC acts as a master for downstream, offloading the GM | All slaves still synchronize to the GM |
| Typical use | Telecom, large networks | Industrial networks, short chains |

For planning a chain of $N$ identical devices, a conservative linear worst-case bound is:

$$|TE_{max}| \approx N \cdot |TE_{hop}|$$

For example, at 20 ns per hop, ten hops give up to about 200 ns. [Inference] Real accumulation is often smaller because independent errors partly average out, but a linear bound is a safe planning figure.

### Timestamping and Accuracy

Accuracy is dominated by where and how timestamps are taken.

| Timestamping method | Typical accuracy order | Notes |
| --- | --- | --- |
| Software (in the application or OS) | Tens to hundreds of µs | Suffers scheduling and interrupt jitter |
| Hardware at the MAC | Sub-µs | Captured as the frame passes the MAC/PHY boundary |
| Hardware near the PHY/medium | Nanoseconds | Reduces uncertainty from PHY and internal delays |

[Inference] These ranges are typical orders of magnitude and depend on the hardware, clock resolution, and implementation.

Main error sources:

- **Timestamp granularity:** a PHC counting at 125 MHz has an 8 ns resolution.
- **Packet delay variation (PDV):** queueing in non-PTP-aware switches adds variable delay that corrupts $t_2$ and $t_4$.
- **Path asymmetry:** unequal forward and reverse delays, for example from different cable lengths. Copper propagation is roughly 5 ns per meter, so a 1 m length difference gives about 5 ns of delay asymmetry and about 2.5 ns of time error. PHY and transceiver latencies can differ by direction as well. The working group is developing an asymmetry-calibration amendment.
- **Oscillator wander:** temperature and aging change the local frequency between corrections.
- **Servo noise:** an aggressive servo amplifies timestamp noise; a slow one tracks wander poorly.
- **Residence time measurement:** transparent clocks add timing error with each hop.

Standard time-error metrics:

| Metric | Meaning |
| --- | --- |
| Time error (TE) | Difference between the clock under test and a reference |
| Constant TE (cTE) | Average (static) component, mostly asymmetry |
| Dynamic TE (dTE) | Variation around the average, mostly noise and wander |
| MTIE | Maximum time interval error over an observation window |
| TDEV | Time deviation, a measure of timing noise at different averaging times |

#### Holdover

When the grandmaster loses its reference, or a slave loses its master, the clock free-runs. A constant fractional frequency offset $y$ produces time error:

$$\Delta t = y \cdot t$$

For example, a 1 ppb (10⁻⁹) offset accumulates 1 ns per second, or 3.6 µs per hour. This is why grandmasters for critical systems use a high-stability oscillator (OCXO or rubidium) and why `clockClass` signals holdover state to downstream devices.

### Profiles

IEEE 1588 is deliberately generic; a **profile** selects options and ranges for a specific application. Profiles reduce configuration risk and ensure interoperability.

| Profile | Domain/application | Key choices |
| --- | --- | --- |
| Default (delay request-response) | General purpose | UDP/IPv4 or L2, multicast, E2E, domain 0 |
| Default (peer-to-peer) | General purpose | P2P mechanism |
| IEEE 802.1AS (gPTP) | TSN, AVB, automotive | Layer 2 only, P2P only, mandatory rate ratio measurement, every hop acts as a time-aware relay |
| IEEE C37.238 / IEC/IEEE 61850-9-3 | Electric power utilities | Layer 2, P2P, microsecond-level accuracy targets |
| ITU-T G.8265.1 | Telecom frequency sync | Unicast, no on-path support required |
| ITU-T G.8275.1 | Telecom phase sync | Layer 2 multicast, full on-path support with BCs |
| ITU-T G.8275.2 | Telecom phase sync | UDP unicast, partial on-path support |
| SMPTE ST 2059-2 | Broadcast video | Media-specific parameters |
| Industrial automation (IEC/IEEE 60802) | Factory automation | Built on gPTP |
| High accuracy default profile | Sub-nanosecond applications | Derived from White Rabbit techniques |

The industrial lineage runs from IEEE 1588 through IEEE 802.1AS to the IEC/IEEE 60802 profile for industrial automation. [itu](https://itu.int/en/ITU-T/Workshops-and-Seminars/2024/0713/Documents/Rodney%20Cummings.pdf)

Typical message-interval choices differ by profile:

| Profile | `logSyncInterval` | `logAnnounceInterval` |
| --- | --- | --- |
| IEEE 1588 default | 0 (1 s) | 1 (2 s) |
| IEEE 802.1AS | −3 (125 ms) | 0 (1 s) |
| ITU-T G.8275.1 | −4 (16 per second) | −3 (8 per second) |

### Management, Datasets, and Data Models

PTP keeps its state in standard **datasets**: `defaultDS` (the clock's own properties), `currentDS` (offset from master, steps removed), `parentDS` (the current grandmaster's properties), `timePropertiesDS` (timescale and UTC offset), and `portDS` (per-port state and intervals). `Management` messages read and write them, and `Signaling` messages carry TLVs for unicast negotiation and interval requests. The 2024 amendment adds MIB and YANG modules so these datasets can be managed with SNMP or NETCONF. [ieee](https://sagroups.ieee.org/1588/public-documents/)

### Security

PTP faces specific threats because every device trusts the time it receives:

- A **rogue grandmaster** that advertises a better clock in `Announce` messages can take over the domain.
- **Delay attacks** (an on-path attacker adds asymmetric delay) shift the computed offset without breaking message integrity.
- **Message tampering and replay** alter timestamps or correction fields.
- **GNSS spoofing** corrupts the root of the time hierarchy.

The 2019 edition defines an Authentication TLV that can be used for protocol-specific security, and the working group has ongoing work on key management, including a GDOI-based amendment. Current work includes adding Network Time Security (NTS) as a key management scheme and new datasets for PTP security. [itu](https://itu.int/en/ITU-T/Workshops-and-Seminars/2024/0713/Documents/Rodney%20Cummings.pdf)[ietf](https://datatracker.ietf.org/meeting/126/materials/slides-126-ntp-ieee-1588-update-00)

Practical defenses:

- Use link-level protection (for example MACsec, IEEE 802.1AE) with an implementation that accounts for the added, direction-dependent latency.
- Restrict which ports may act as masters (`masterOnly`/`serverOnly` options), and enable port access control.
- Run redundant grandmasters and monitor `offsetFromMaster`, `stepsRemoved`, and BMCA changes for anomalies.
- Cross-check GNSS against a second reference or holdover clock, and detect jamming and spoofing.
- Segment the PTP network and separate domains by trust level.

### Client-Server Extension (CSPTP)

P1588.1, the Client Server Precision Clock Synchronization Protocol, reuses PTP messages from IEEE 1588 to benefit from timing support in switches and routers, but it is logically isolated from PTP so that it can coexist with existing PTP networks. It targets large-scale unicast deployments such as data centers. [ieee](https://sagroups.ieee.org/1588/active-projects)

### Implementation on Linux

`linuxptp` provides `ptp4l` (the PTP daemon), `phc2sys` (disciplines the system clock from a PHC or vice versa), and `pmc` (management client).

Check NIC capability:

```bash
ethtool -T eth0
```

A minimal configuration for an IEEE 1588 default-profile slave with hardware timestamping:

```ini
[global]
domainNumber            0
priority1               128
priority2               128
clockClass              248
network_transport       UDPv4        # or L2
delay_mechanism         E2E          # or P2P
time_stamping           hardware
twoStepFlag             1
logAnnounceInterval     1
logSyncInterval         0
logMinDelayReqInterval  0
announceReceiptTimeout  3
first_step_threshold    0.00002
```

Run and monitor:

```bash
ptp4l -i eth0 -f /etc/linuxptp/ptp4l.conf -m
phc2sys -s eth0 -c CLOCK_REALTIME -w -m
pmc -u -b 0 'GET CURRENT_DATA_SET'
pmc -u -b 0 'GET PARENT_DATA_SET'
```

**Output**

```plaintext
ptp4l[1234.567]: master offset        -12 s2 freq   +1234 path delay      9987
ptp4l[1235.567]: master offset          8 s2 freq   +1241 path delay      9990
```

In this log format, `s0` is unlocked, `s1` is a step correction, and `s2` is the locked state. Offsets in nanoseconds that stay within tens of nanoseconds indicate healthy hardware-timestamped operation. Option names and defaults may vary by `linuxptp` version (newer releases use `serverOnly` and `clientOnly` in place of `slaveOnly`), so verify against the installed version's documentation.

### Application in Robotics and Automation

#### Why Time Accuracy Matters

- **Sensor fusion:** a point observed by a lidar, camera, and IMU is only consistent if their timestamps agree. A manipulator tip moving at 2 m/s with a 100 µs clock skew is mislocated by 0.2 mm; at 1 µs it is mislocated by 2 µm.
- **Coordinated motion:** distributed servo drives must apply setpoints and latch feedback on the same instant to avoid following errors in multi-axis interpolation.
- **Scheduled networking:** the gate windows of the Time-Aware Shaper are only as precise as the clocks that drive them. With a 14 µs window, a ±1 µs synchronization error can consume about 2 µs of margin at each window boundary.
- **Forensics and logging:** timestamps across controllers, drives, and vision systems allow event reconstruction.

#### Architecture Guidelines

1. Establish a grandmaster with a GNSS reference and a high-stability oscillator for holdover, and add a second grandmaster for redundancy so the BMCA can fail over.
2. Choose a profile that matches the network: gPTP or the industrial profile for TSN networks; the default or application profile for other equipment.
3. Provide full on-path support: every switch between grandmaster and slaves should be a boundary or transparent clock, or PDV from unaware switches will degrade accuracy.
4. Use separate domains for separate purposes (for example, one for the TSN fabric and one for general time distribution) to avoid cross-talk.
5. Give PTP traffic the highest forwarding priority and, on TSN fabrics, an express or strictly prioritized class so queueing does not add delay variation.
6. Calibrate and document known asymmetries (cable lengths, PHY latency) when targeting tens of nanoseconds.
7. Decide how applications consume time: `CLOCK_TAI` avoids leap-second discontinuities, and a stepped system clock can break real-time applications.

### Troubleshooting

- **Offset oscillates or never locks:** check servo gains, timestamp mode (software versus hardware), and whether the NIC reports hardware timestamping.
- **Large constant offset with good stability:** suspect path asymmetry (cables, PHYs, or an unaware switch) rather than a servo problem.
- **Frequent BMCA changes:** check for competing grandmasters with similar quality, a flapping GNSS lock, or misconfigured `priority1`.
- **Slave never leaves LISTENING:** check domain numbers, transport (UDP versus layer 2), VLAN configuration, and that multicast or the peer-delay address is not filtered.
- **E2E and P2P mismatch:** devices using different delay mechanisms do not synchronize.
- **Time jumps by 37 s or similar:** check the `currentUtcOffset` and timescale (PTP/TAI versus UTC) handling.
- **Degraded accuracy across a switch:** verify it is operating as a BC or TC and not simply forwarding the PTP messages as ordinary traffic.

**Conclusion**

IEEE 1588 provides the common time base on which coordinated robotic and automation systems depend. It estimates clock offset from four timestamps under the assumption of symmetric delay, selects a grandmaster with the Best Master Clock Algorithm, and achieves its accuracy through hardware timestamping and on-path support from boundary and transparent clocks. Profiles such as gPTP and the industrial profile constrain the options for interoperability, and ongoing work addresses asymmetry calibration, security, and a client-server variant. Careful attention to asymmetry, oscillator holdover, and message prioritization separates a network that merely synchronizes from one that meets nanosecond-to-microsecond requirements.

**Related Topics**

- IEEE 802.1AS (gPTP) in depth: time-aware systems, rate ratio, and multiple domains
- Hardware timestamping architecture: PHC design, PHY timestamping, and SO_TIMESTAMPING
- Clock servo design and holdover oscillator selection (OCXO, rubidium)
- GNSS time sources, leap seconds, and spoofing resilience
- Asymmetry calibration and time error budgeting (cTE, dTE, MTIE, TDEV)
- PTP security: Authentication TLV, GDOI, and NTS
- Time-Aware Shaper (IEEE 802.1Qbv) schedule dependence on time synchronization
- White Rabbit and high-accuracy PTP options
- PTP YANG/MIB management and monitoring