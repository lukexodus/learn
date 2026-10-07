## IEEE 802.1AS Time Synchronization


### Overview

IEEE 802.1AS, known as generalized Precision Time Protocol (gPTP), is the time synchronization standard of the Time-Sensitive Networking (TSN) family. It distributes a common time base across a bridged Layer 2 Ethernet network so that every participating node can agree on the current time to within sub-microsecond accuracy. It is a profile of IEEE 1588 (Precision Time Protocol) with restrictions and additions chosen for fast start-up, plug-and-play operation, and predictable accuracy. The base standard was published in 2011 (802.1AS-2011) for Audio Video Bridging, and IEEE 802.1AS-2020 added multiple time domains, hot-standby grandmaster support, and additional media support. The content of 802.1AS was designed to run over IEEE 802.3 Ethernet, IEEE 802.11 (Wi-Fi), EPON, and MoCA, with the Ethernet mechanism being the most relevant in industrial networks.

Synchronized time is the foundation for time-triggered TSN features. The Time-Aware Shaper (IEEE 802.1Qbv) uses it to open and close queue gates, Cyclic Queuing and Forwarding (IEEE 802.1Qch) uses it to swap queues in step, Per-Stream Filtering and Policing (IEEE 802.1Qci) uses it for stream gates, and applications use it for coordinated motion, sampled-value alignment, and timestamping of events.

**Key Points**

- gPTP is a Layer 2 protocol (EtherType `0x88F7`) and does not use IP or UDP. It is restricted to a domain of "time-aware systems," and non-gPTP bridges are not allowed to forward gPTP messages transparently.
- Every link measures its own propagation delay using the peer-to-peer delay mechanism. Every bridge computes and adds its residence time, so accumulated error stays small even across many hops.
- Accuracy depends on hardware timestamping at the PHY or MAC boundary. Software timestamping in the host stack typically yields errors of tens of microseconds or more.
- Clock rates are related through the neighbor rate ratio and the grandmaster rate ratio, so time is propagated accurately in spite of crystal oscillator differences of tens of ppm.
- The best master clock algorithm (BMCA) selects a grandmaster automatically, and it can be replaced by a fixed configuration in the 802.1AS-2020 external port configuration mode.
- Performance targets in the standard are expressed as a time error bound (commonly cited as 1 µs over seven hops for the AVB use case), while industrial profiles often demand far tighter values.

---

### Architecture and Terminology

| Term | Meaning |
| --- | --- |
| Time-aware system | An end station or bridge that implements 802.1AS |
| Grandmaster (GM) | The root time source of a gPTP domain, selected by the BMCA or configured statically |
| PTP Instance | A logical clock entity in a device that runs the gPTP state machines |
| PTP Port | A port of a PTP Instance, with a role of Master, Slave, Passive, or Disabled |
| Domain | A set of time-aware systems sharing one time base, identified by a domain number (0 to 127) |
| Working clock / global time | Two time domains commonly used in industrial profiles: the working clock for machine-local synchronization and the global time for plant-wide alignment |
| LocalClock | The free-running oscillator-driven clock inside each device |
| ClockSlave / ClockMaster | Entities that discipline the local clock or supply time to the port |
| PHC | PTP hardware clock, the hardware counter that receives hardware timestamps |
| Timestamp reference plane | The point in the PHY where message timestamps are taken, ideally the first bit of the start-of-frame delimiter at the medium-dependent interface |

Time-aware systems build a spanning tree of PTP ports by exchanging Announce messages. Each PTP instance runs the BMCA independently and assigns a port state.

```mermaid
flowchart TD
    GM[Grandmaster Clock] -->|Sync + Follow_Up| B1[Bridge 1: time-aware]
    B1 -->|Sync + Follow_Up| B2[Bridge 2: time-aware]
    B1 -->|Sync + Follow_Up| E1[End Station A]
    B2 -->|Sync + Follow_Up| E2[End Station B]
    B2 -->|Sync + Follow_Up| E3[End Station C]
    GM <-->|Pdelay_Req / Pdelay_Resp| B1
    B1 <-->|Pdelay_Req / Pdelay_Resp| B2
    B1 <-->|Pdelay_Req / Pdelay_Resp| E1
    B2 <-->|Pdelay_Req / Pdelay_Resp| E2
```

Time flows downstream from the grandmaster through each bridge to every end station, while each link independently measures its own delay in both directions.

---

### Comparison with IEEE 1588 Default Profile

| Property | IEEE 1588 Default Profile | IEEE 802.1AS (gPTP) |
| --- | --- | --- |
| Transport | UDP over IPv4 or IPv6 | Layer 2 Ethernet frames, EtherType `0x88F7` |
| Destination address | `224.0.1.129` (IPv4 multicast) and others | `01:80:C2:00:00:0E` (link-local, not forwarded by ordinary bridges) |
| Delay mechanism | End-to-end (E2E) or peer-to-peer (P2P) | Peer-to-peer only |
| Clock types | Ordinary, boundary, end-to-end transparent, peer-to-peer transparent | Time-aware end stations and time-aware bridges (each acts like a boundary clock in that it terminates and regenerates messages) |
| Non-PTP-aware devices | Tolerated with degraded accuracy | Not permitted inside the gPTP domain |
| Sync messages | Optional one-step or two-step | Two-step required in 802.1AS-2011 (one-step optional in 2020) |
| Management | PTP management messages | Managed objects with YANG models (802.1ASdn), and no PTP management messages by default |
| Rate ratio | Not central | Explicit neighbor and grandmaster rate ratio in the protocol |
| Multiple domains | Supported | Supported, with domain-specific behavior in the 2020 edition |
| Start-up | Slower BMCA convergence, configurable | Optimized for fast start |

The link-local multicast address `01:80:C2:00:00:0E` is in the range that standard bridges do not forward. This is why gPTP messages are terminated and regenerated hop by hop by time-aware bridges, and why a non-gPTP bridge in the path silently breaks synchronization instead of degrading it.

---

### Message Types

| Message | Class | Purpose |
| --- | --- | --- |
| Announce | General | Carries clock quality and priority attributes for the BMCA, and the path trace |
| Sync | Event (timestamped) | Marks the time at which the origin timestamp is generated in the two-step exchange |
| Follow_Up | General | Carries the precise origin timestamp, the correction field, and the Follow_Up information TLV with the rate ratio |
| Pdelay_Req | Event (timestamped) | Starts the peer delay measurement |
| Pdelay_Resp | Event (timestamped) | Reports the receive time of the request |
| Pdelay_Resp_Follow_Up | General | Reports the transmit time of the response |
| Signaling | General | Requests interval changes (message interval request TLV) and carries other negotiated data such as gPTP capable TLV |

**Event messages** are the messages for which hardware timestamps are captured at the reference plane on transmit and receive. General messages are sent and received without a timestamp requirement.

#### Frame Structure

A gPTP frame is an Ethernet frame with the PTP common header (34 bytes), followed by a message-specific body and TLVs:

| Field | Size | Note |
| --- | --- | --- |
| Ethernet destination | 6 bytes | `01:80:C2:00:00:0E` |
| Ethernet source | 6 bytes | Port MAC address |
| EtherType | 2 bytes | `0x88F7` |
| PTP common header | 34 bytes | Includes transportSpecific (`0x1` for 802.1AS), messageType, versionPTP (2), domainNumber, correctionField, sourcePortIdentity, sequenceId, logMessageInterval |
| Body and TLVs | Variable | Timestamp, path trace TLV, and Follow_Up information TLV as applicable |

The `transportSpecific` field identifies the frame as belonging to 802.1AS. The `correctionField` is a 64-bit signed value in units of 2^-16 ns, so sub-nanosecond corrections can be carried.

---

### Peer Delay Measurement

Each link measures the mean propagation delay to its neighbor using a four-timestamp exchange. The delay measurement runs continuously on every port, whether or not the port carries Sync messages, so the delay is known before the port needs to forward time.

```mermaid
sequenceDiagram
    participant A as Port A (initiator)
    participant B as Port B (responder)
    A->>B: Pdelay_Req (t1 = transmit timestamp at A)
    Note over B: t2 = receive timestamp at B
    B->>A: Pdelay_Resp (carries t2, transmitted at t3)
    Note over A: t4 = receive timestamp at A
    B->>A: Pdelay_Resp_Follow_Up (carries t3)
```

With $t_1$ the request transmit time at A, $t_2$ the request receive time at B, $t_3$ the response transmit time at B, and $t_4$ the response receive time at A, the mean link delay is:

$$D_{link} = \frac{(t_4 - t_1) - (t_3 - t_2)}{2}$$

The numerator is the total round trip minus the responder's turnaround time, and the division by two assumes the delay in both directions is equal.

**Example:** With $t_1 = 1000\ \text{ns}$, $t_2 = 1520\ \text{ns}$, $t_3 = 1900\ \text{ns}$, and $t_4 = 2420\ \text{ns}$ (all in each local clock's own time base):

$$D_{link} = \frac{(2420 - 1000) - (1900 - 1520)}{2} = \frac{1420 - 380}{2} = 520\ \text{ns}$$

A 100 m Cat 5e cable adds roughly 500 ns (about 5 ns per meter), so 520 ns is plausible for a 100 m link plus PHY latency.

#### Neighbor Rate Ratio

Because the two ends of a link run on different oscillators, the delay computation must account for the frequency offset during the turnaround interval. The neighbor rate ratio (NRR) is estimated from successive Pdelay exchanges:

$$NRR = \frac{t_{3,n} - t_{3,n-1}}{t_{4,n} - t_{4,n-1}}$$

where the numerator is measured in the responder's clock and the denominator in the initiator's clock. The delay equation with the rate correction becomes:

$$D_{link} = \frac{NRR \cdot (t_4 - t_1) - (t_3 - t_2)}{2}$$

The definition and the direction of the ratio follow the standard's conventions, so an implementation must use the exact formulas of IEEE 802.1AS clause 11 [Unverified: sign and reference clock conventions differ across textbook presentations].

**Why it matters:** If the two clocks differ by 50 ppm and the responder turnaround time is 10 µs, the uncorrected error is $10\ \mu s \times 50 \times 10^{-6} = 0.5\ \text{ns}$. This is small for a single measurement, but the same effect applies to residence time in bridges with turnaround times of tens or hundreds of microseconds, where the correction becomes tens of nanoseconds and matters.

#### Asymmetry

The formula assumes equal transmit and receive path delay. If the true forward and reverse delays differ by $\Delta = D_{forward} - D_{reverse}$, the slave's computed time error is:

$$\epsilon_{asym} = \frac{\Delta}{2}$$

Sources of asymmetry include different cable lengths in a fiber pair (a 10 m difference gives about 50 ns of $\Delta$ and 25 ns of error), different PHY transmit and receive latencies, and media converters. The standard provides a managed `delayAsymmetry` parameter so a known asymmetry can be compensated. The value must come from measurement or from component data.

---

### Time Propagation Through Bridges

The grandmaster's time is carried by Sync and Follow_Up messages. In a two-step exchange:

1. The grandmaster's PTP instance sends a Sync message (no precise timestamp inside) and captures its transmit timestamp $t_{s,tx}$.
2. It then sends a Follow_Up carrying the precise origin timestamp $T_{origin}$ and the accumulated correction (initially zero).
3. Each time-aware bridge receives the Sync, timestamps its arrival $t_{s,rx}$, and later timestamps the transmission of its own regenerated Sync on each downstream port $t_{s,tx}'$.
4. The bridge computes the residence time and updates the Follow_Up correction field with the upstream link delay and its own residence time, scaled by the rate ratio.

The bridge's residence time is:

$$D_{res} = t_{s,tx}' - t_{s,rx}$$

The updated correction that accompanies the Follow_Up leaving the bridge is:

$$C_{out} = C_{in} + r_{n} \cdot D_{link,upstream} + r_{gm} \cdot D_{res}$$

where $r_n$ is the neighbor rate ratio for the upstream link, and $r_{gm}$ is the rate ratio between the grandmaster and the bridge's local clock. The residence time is measured in the local clock but must be expressed in grandmaster time, so it is scaled by the grandmaster rate ratio.

At the end station, the estimated grandmaster time at the moment of reception is:

$$T_{GM} = T_{origin} + C_{final} + r_{n} \cdot D_{link,last}$$

with the local clock offset computed as the difference between $T_{GM}$ and the local receive timestamp $t_{rx}$:

$$\theta = t_{rx} - T_{GM}$$

The end station's clock servo uses $\theta$ and the rate ratio to steer its clock.

**Example:** A 3-hop path from the grandmaster to an end station. Each link delay is 520 ns. Each bridge has a residence time of 6 µs, and clock rate ratios are close to 1. The accumulated correction is approximately:

$$C_{final} \approx 3 \times 520\ \text{ns} + 2 \times 6000\ \text{ns} = 13{,}560\ \text{ns}$$

At the end station, the time is $T_{GM} = T_{origin} + 13.56\ \mu s$ (with the last link included). This shows why accurate residence time and link delay measurements are what keep the error from growing across hops.

#### Rate Ratio Accumulation

Each Follow_Up carries a cumulative scaled rate offset, so that every node knows the frequency ratio between its own oscillator and the grandmaster:

$$r_{gm,\ downstream} = r_{gm,\ upstream} \cdot r_{n}$$



$$\text{cumulativeScaledRateOffset} = (r_{gm} - 1) \times 2^{41}$$

This gives each node the frequency information it needs to syntonize and to compute residence times in the grandmaster time domain without waiting for multiple Sync messages [Unverified: check the field scaling constant against the current standard text].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" role="img" aria-label="Time propagation with correction field accumulation">
<title>gPTP Time Propagation and Correction Accumulation (svg_diagram)</title>
<rect x="0" y="0" width="700" height="340" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" fill="#111">gPTP Time Propagation and Correction Accumulation (svg_diagram)</text>
<rect x="20" y="60" width="120" height="60" fill="#d5f5e3" stroke="#1e8449" />
<text x="80" y="86" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Grandmaster</text>
<text x="80" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">T_origin, C = 0</text>
<rect x="200" y="60" width="120" height="60" fill="#d6eaf8" stroke="#1f618d" />
<text x="260" y="86" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Bridge 1</text>
<text x="260" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">adds link + residence</text>
<rect x="380" y="60" width="120" height="60" fill="#d6eaf8" stroke="#1f618d" />
<text x="440" y="86" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Bridge 2</text>
<text x="440" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">adds link + residence</text>
<rect x="560" y="60" width="120" height="60" fill="#fdebd0" stroke="#b9770e" />
<text x="620" y="86" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">End Station</text>
<text x="620" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">computes offset</text>
<line x1="140" y1="90" x2="200" y2="90" stroke="#333" stroke-width="2" />
<line x1="320" y1="90" x2="380" y2="90" stroke="#333" stroke-width="2" />
<line x1="500" y1="90" x2="560" y2="90" stroke="#333" stroke-width="2" />
<text x="170" y="82" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111">D1</text>
<text x="350" y="82" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111">D2</text>
<text x="530" y="82" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111">D3</text>
<line x1="80" y1="170" x2="620" y2="170" stroke="#333" stroke-width="2" />
<text x="350" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Follow_Up correctionField grows at each hop</text>
<text x="80" y="195" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">C = 0</text>
<text x="260" y="195" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">C = D1 + Res1</text>
<text x="440" y="195" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">C = D1 + Res1 + D2 + Res2</text>
<text x="620" y="195" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">+ D3</text>

<text x="350" y="250" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">T_GM = T_origin + C_final</text>

<text x="350" y="275" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#c0392b`">Error sources: timestamp granularity, asymmetry, rate-ratio error, servo noise</text>

<text x="350" y="305" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#1e8449`">Peer delay is measured independently on every link</text>

</svg>

---

### Best Master Clock Algorithm and Port Roles

Each PTP instance compares the clock attributes advertised in Announce messages and decides which port faces the best clock. The decision uses a fixed order of attributes.

| Priority | Attribute | Note |
| --- | --- | --- |
| 1 | priority1 | Administratively assigned, lower is better |
| 2 | clockClass | Traceability of the clock (for example, class 6 for a GNSS-locked source) |
| 3 | clockAccuracy | Estimated accuracy of the clock |
| 4 | offsetScaledLogVariance | Stability of the clock |
| 5 | priority2 | Secondary administrative tie-breaker |
| 6 | clockIdentity | Unique ID derived from the MAC address, used as the final tie-breaker |

Where 802.1AS-2011 fixes some fields (for example, `priority1` is 246 for grandmaster-capable systems by default, and `priority1 = 255` means not grandmaster-capable), the exact values and rules are defined in the standard and in the applicable profile.

**Port states:**

| State | Meaning |
| --- | --- |
| MasterPort | Sends Sync and Follow_Up downstream toward slaves |
| SlavePort | Receives time from the upstream master (one per instance, for the best path to the grandmaster) |
| PassivePort | Neither sends nor receives time, used on redundant paths and on links where a better path exists |
| DisabledPort | The port is not participating (for example, the link is down, or it is not gPTP-capable) |

**Timeouts and grandmaster loss.** Each instance monitors received Announce messages. The `announceReceiptTimeout` (commonly 3 announce intervals) expires when the grandmaster path is lost, and the BMCA is executed again. In a network with a redundant grandmaster, the takeover time depends on the announce interval and the number of hops, and it is typically seconds in the default configuration. Faster takeover requires shorter Announce intervals or the hot-standby mechanisms of 802.1AS-2020.

#### External Port Configuration

802.1AS-2020 allows the BMCA to be disabled and the port roles to be set through management (`externalPortConfigurationEnabled`). This yields a deterministic, predictable synchronization tree, which is useful for industrial profiles that need known behavior and faster reconfiguration. The configuration must be complete and loop-free, since no automatic protection remains.

---

### Multiple Time Domains and Redundancy (802.1AS-2020)

The second edition adds features required by industrial and automotive systems.

| Feature | Description |
| --- | --- |
| Multiple domains | Up to 128 domains identified by a domain number, each with its own grandmaster, message flow, and clock. Domain 0 is the primary domain for backward compatibility with the 2011 edition |
| Common Mean Link Delay Service (CMLDS) | The peer delay measurement runs once per link and is shared by all domains, so overhead does not multiply by the number of domains |
| Hot standby | A backup grandmaster runs in parallel in a second domain, and clients can switch or compare the two clocks without waiting for the BMCA to reconverge |
| One-step mode | Sync messages carry the precise timestamp directly, so no Follow_Up is needed, and hardware inserts the transmit timestamp on the fly |
| Additional media | Support for more physical media types, including IEEE 802.3 EPON and IEEE 802.11 with fine timing measurement |
| Management | YANG data models and SNMP MIBs for configuration and monitoring |

**Typical industrial use.** IEC/IEEE 60802 (the TSN profile for industrial automation) uses two time domains, a **working clock** domain aligned to a machine or cell grandmaster for time-triggered control and a **global time** domain aligned to a universal time reference for timestamping and logging. Devices may participate in one or both. Different domains can use different grandmasters, and a device's sync quality can be observed separately per domain [Unverified: exact domain assignments and numbers depend on the profile version].

```mermaid
flowchart LR
    GM1[GM Domain 0: Working Clock] --> SW{{TSN Bridge}}
    GM2[GM Domain 1: Global Time] --> SW
    GMB[Backup GM Domain 2: Hot Standby] --> SW
    SW --> D1[Drive: uses Domain 0]
    SW --> D2[Controller: uses Domain 0 and 1]
    SW --> D3[Gateway: uses Domain 1]
```

---

### Timestamping and Hardware Requirements

Accuracy is set principally by timestamp quality rather than by protocol arithmetic.

| Timestamping Method | Typical Error | Note |
| --- | --- | --- |
| Software (application or kernel) | 10 µs to over 1 ms | Affected by interrupts and scheduling |
| Hardware at the MAC | Tens of ns | Excludes PHY latency variation |
| Hardware at the PHY (reference plane at the medium) | Single-digit to tens of ns | Preferred for sub-100 ns targets |

**Factors that limit accuracy:**

- **Timestamp granularity.** A hardware counter clocked at 125 MHz has an 8 ns resolution, giving quantization error of up to 8 ns per timestamp. Higher resolution (for example, sub-nanosecond fractional counters or 1 GHz clocks) improves this.
- **PHY latency variation.** The delay through the PHY can vary with link speed, temperature, and reset. Some PHYs have deterministic timestamping support with specified latency figures.
- **Oscillator quality.** Crystal short-term stability (phase noise and wander) affects the servo. TCXO and OCXO oscillators improve holdover and reduce steering noise.
- **Servo design.** A PI controller (or a Kalman-style filter) trades off noise filtering against tracking speed.
- **Message interval.** Shorter Sync intervals give the servo more data, reduce the effect of oscillator wander, and cost bandwidth.
- **Temperature and cable changes.** They alter propagation delay and PHY behavior slightly, which is one reason for periodic delay remeasurement.

#### Servo Example

A simple PI servo adjusts the local clock frequency as a function of the measured offset $\theta_k$:

$$f_{adj,k} = K_p \cdot \theta_k + K_i \sum_{j \le k} \theta_j$$

**Example:** With $K_p = 0.7$ and $K_i = 0.3$ (in units chosen for the specific implementation) the servo corrects an initial 200 ns offset over several Sync intervals. Values in real systems come from the implementation (for example, linuxptp ships with default gains), and they depend on the Sync interval and oscillator characteristics.

---

### Message Intervals and Overhead

| Message | Typical Log Interval | Typical Period | Note |
| --- | --- | --- | --- |
| Sync | -3 | 125 ms | The 802.1AS-2011 default. Faster values (for example 31.25 ms or 7.8125 ms) tighten sync at the expense of bandwidth |
| Pdelay_Req | 0 | 1 s | Peer delay measurement |
| Announce | 0 | 1 s | Faster values (for example 0.5 s or 0.125 s) speed up grandmaster failover |

The intervals can be changed dynamically through the Signaling message (message interval request TLV). Industrial profiles usually select their own values.

**Bandwidth estimate.** A Sync (about 60 bytes) plus a Follow_Up (about 90 to 100 bytes) every 125 ms per port is roughly 1.2 kbit/s, and the peer delay exchange adds roughly 1 to 2 kbit/s. The load is negligible on Ethernet links, and it scales with the number of domains for the Sync flow.

$$BW_{sync} \approx \frac{(L_{Sync} + L_{FollowUp}) \times 8}{T_{sync}} = \frac{(60 + 100) \times 8}{0.125} \approx 10.2\ \text{kbit/s}$$

The 10.2 kbit/s figure is for the two-step Sync and Follow_Up pair at a 125 ms interval using frame sizes with headers included [Unverified: exact frame sizes depend on TLVs and padding].

---

### Configuration and Operation on Linux

The `linuxptp` project provides `ptp4l` (the PTP daemon) and `phc2sys` (which synchronizes the system clock to the PHC), and it ships a gPTP configuration file for 802.1AS.

```bash
# Check that the NIC supports hardware timestamping and has a PHC
ethtool -T eth0

# Example gPTP configuration file (gPTP.cfg) - values follow the linuxptp gPTP profile
cat > gPTP.cfg << 'EOF'
[global]
gmCapable               1
priority1               248
priority2               248
domainNumber            0
logAnnounceInterval     0
logSyncInterval         -3
syncReceiptTimeout      3
neighborPropDelayThresh 800
min_neighbor_prop_delay -20000000
assume_two_step         1
path_trace_enabled      1
follow_up_info          1
transportSpecific       0x1
ptp_dst_mac             01:80:C2:00:00:0E
network_transport       L2
delay_mechanism         P2P
EOF

# Run ptp4l with hardware timestamping on the interface
sudo ptp4l -i eth0 -f gPTP.cfg -m -H

# Synchronize the system clock (CLOCK_REALTIME) from the PHC (run on a slave)
sudo phc2sys -s eth0 -c CLOCK_REALTIME -w -m

# Synchronize the PHC from the system clock (run on a grandmaster fed by NTP or GNSS)
sudo phc2sys -s CLOCK_REALTIME -c eth0 -w -m
```

**Output:** In the `ptp4l` log, a slave reports lines such as `master offset -12 s2 freq +1523 path delay 518`, where the first number is the offset from the master in nanoseconds, `s2` indicates the servo is locked, `freq` is the applied frequency adjustment in ppb, and `path delay` is the measured link delay in nanoseconds. Servo states are `s0` (unlocked), `s1` (clock step), and `s2` (locked). The values shown are representative, and the exact log format varies by linuxptp version.

#### Bridge Behavior with Linux

A Linux machine with several ports can act as a time-aware bridge by running `ptp4l` with multiple interfaces (`-i eth0 -i eth1`) in boundary-clock mode with the gPTP profile. Its forwarding accuracy then depends on the NIC's hardware timestamping on every port and on the driver support.

#### Verifying Synchronization

```bash
# Monitor offset with pmc (management via UNIX socket) on the local ptp4l
sudo pmc -u -b 0 -t 1 "GET CURRENT_DATA_SET"
sudo pmc -u -b 0 -t 1 "GET PORT_DATA_SET"

# Compare two PHCs directly if both hosts are reachable (phc_ctl / phc2sys -m)
sudo phc_ctl eth0 get

# Check that non-gPTP-aware bridges are not in the path
sudo tcpdump -i eth0 -e -n ether proto 0x88f7
```

**Wireshark filters:**

| Filter | Purpose |
| --- | --- |
| `ptp` | All PTP messages, including gPTP |
| `eth.type == 0x88f7` | gPTP frames at Layer 2 |
| `ptp.v2.messagetype == 0x0` | Sync |
| `ptp.v2.messagetype == 0x2` | Pdelay_Req |
| `ptp.v2.messagetype == 0xB` | Announce |
| `ptp.v2.domainnumber == 1` | A specific time domain |

---

### Management and Monitoring

| Item | Detail |
| --- | --- |
| Data sets | `defaultDS`, `currentDS`, `parentDS`, `portDS`, and `timePropertiesDS` from IEEE 1588, with 802.1AS-specific attributes such as `neighborRateRatio`, `meanLinkDelay`, and `isMeasuringDelay` |
| YANG | IEEE 802.1ASdn defines YANG modules, accessed over NETCONF or RESTCONF |
| SNMP | IEEE 802.1AS MIB definitions where supported |
| Key metrics | Offset from grandmaster, path delay per link, neighbor rate ratio, `lastGmPhaseChange`, `asCapable` status per port, servo state |
| `asCapable` | A port is 802.1AS-capable only if the peer delay measurement succeeds and the measured delay is within `neighborPropDelayThresh`, which prevents non-gPTP neighbors from joining the domain |
| Alarms | Loss of grandmaster, offset exceeding a threshold, peer delay failure, and domain changes |

The `neighborPropDelayThresh` check is a protection mechanism. If a link contains a non-gPTP bridge or a long unrepeated segment, the measured delay may exceed the threshold, and the port is then not `asCapable`, so time is not propagated across it.

---

### Applications

| Application | Requirement | How 802.1AS Is Used |
| --- | --- | --- |
| TSN scheduling (802.1Qbv) | Sub-microsecond alignment of gate control lists | All bridges and talkers share a time base for gate open and close times |
| Industrial motion control | Sub-microsecond synchronization of drives | Working clock domain distributes the cycle start |
| Automotive in-vehicle networks | Microsecond-level synchronization of sensors and ECUs | 802.1AS with domain redundancy, profile IEEE 802.1DG |
| Audio and video (AVB) | Sample-accurate media clock recovery | 802.1AS provides the reference for media clocks (IEEE 802.1BA profile) |
| Substation automation | Sampled value alignment | Typically uses the IEC/IEEE 61850-9-3 power profile of IEEE 1588 rather than 802.1AS [Inference: some deployments evaluate gPTP variants] |
| Event timestamping and logging | Correlate events across machines | Global time domain aligned to a universal time source |
| 5G and TSN integration | Bridge time domains between 5G and wired TSN | The 5G system acts as a time-aware bridge with its own synchronization |

---

### Design Guidelines

1. **Use only time-aware devices in the synchronization path.** Every bridge must implement 802.1AS with hardware timestamping. A non-gPTP switch blocks or corrupts time distribution.
2. **Choose the grandmaster deliberately.** For machine-local synchronization, the machine controller is often the grandmaster. For global time, use a GNSS-disciplined or NTP/PTP-referenced source with a quality oscillator (OCXO or rubidium for long holdover).
3. **Plan redundancy.** Use a backup grandmaster with a lower priority, or the hot-standby domains of 802.1AS-2020, and test the takeover time against the application's tolerance.
4. **Limit hops.** Accuracy degrades with hop count because each hop adds timestamp and rate-ratio errors. Validate the bound for the deepest path.
5. **Compensate known asymmetry.** Measure fiber and cable length differences and PHY latencies, and set `delayAsymmetry` where needed.
6. **Set message intervals to the accuracy requirement.** Shorter Sync intervals help oscillators with high wander, and they raise the load slightly.
7. **Secure the time base.** Restrict the ports where gPTP is accepted (drop gPTP on access ports where no time-aware device is expected), use 802.1X and port security, and consider authentication mechanisms for time distribution. Time attacks (spoofed grandmaster, delay attacks) can corrupt scheduling. Follow IEC 62443 guidance.
8. **Monitor continuously.** Log offset from grandmaster, path delays, and servo states, and alarm on excursions.
9. **Test failure modes.** Verify link failure, grandmaster loss, ring reconfiguration, and start-up (cold boot) behavior, measuring the time to reach the required accuracy.
10. **Validate with a reference.** Compare device clocks against a reference using a pulse-per-second (PPS) output and an oscilloscope or a time interval counter to measure true end-to-end error.

**PPS validation example:**

Two nodes each output a 1 PPS signal from their PHC. An oscilloscope with sub-nanosecond resolution measures the skew between the rising edges. If the two edges are 45 ns apart on average with 20 ns peak-to-peak variation, the synchronization error is about 45 ns, with jitter of 20 ns. The mean is a systematic error (asymmetry or timestamp bias), and the variation reflects noise, so each has a different remedy.

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| No synchronization, offset never converges | A non-gPTP bridge in the path, wrong domain number, or the port is not `asCapable` | Capture `eth.type == 0x88f7` on each hop, verify the domain and transport profile |
| Large constant offset between two nodes | Uncompensated asymmetry, or a timestamp bias in a PHY | Measure with PPS, check `delayAsymmetry` and PHY latency settings |
| Offset noisy or jumping | Software timestamping, low-quality oscillator, interrupt load, or too long a Sync interval | `ethtool -T`, use hardware timestamping, shorten the interval |
| Periodic step changes in time | Grandmaster changes due to unstable BMCA inputs (`priority1` flapping or duplicate identities) | Announce messages, `parentDS`, `grandmasterIdentity` |
| Port never reaches `asCapable` | Peer delay above `neighborPropDelayThresh`, peer not responding, or the peer runs a different profile | Pdelay exchange in a capture, threshold setting |
| Sync degrades under load | Timestamps not in hardware, or PTP frames queued behind bulk traffic | Give gPTP frames high priority (PCP 7 or an appropriate class), and confirm hardware timestamp on the NIC and switch |
| Sync fails after link speed change | PHY latency changes with speed, or the PHY reset | Renegotiate, remeasure delay, check the vendor's PHY timestamp compensation |
| Grandmaster failover takes too long | Long announce interval and receipt timeout | Reduce `logAnnounceInterval` and `announceReceiptTimeout`, or use hot standby |
| Time drifts after the grandmaster loses its reference | Holdover of a low-quality oscillator | Use OCXO or rubidium, and set a clock class that reflects the holdover state |
| Multiple grandmasters in one domain | Loops or unintentionally bridged domains | Path trace TLV, domain numbers, topology |

---

### Limitations and Trade-offs

| Aspect | Consideration |
| --- | --- |
| Domain-wide support | Every node in the path must be time-aware, and legacy switches must be replaced or bypassed |
| Accuracy versus cost | Sub-100 ns accuracy needs quality PHYs, fine timestamp resolution, and good oscillators |
| Scale | Accuracy degrades with hop count, and long chains need careful analysis |
| Recovery time | BMCA-based recovery can take seconds, which needs hot standby or static configuration for tight availability |
| Security | The standard provides limited built-in authentication. Protection relies on network design and security profiles [Inference: current 802.1AS editions do not mandate cryptographic authentication of time messages] |
| Asymmetry sensitivity | Any unmodeled asymmetry appears directly as time error |
| Wireless media | Accuracy over 802.11 is lower than over wired Ethernet, since it depends on fine timing measurement and radio behavior |
| Interoperability | The 2020 edition features (multi-domain, hot standby) may be implemented differently across vendors, so confirm the supported clauses |

---

### Best Practices Summary

1. Deploy gPTP with hardware timestamping in every end station and bridge on the synchronization path.
2. Treat the time base as critical infrastructure: define the grandmaster hierarchy, backup, holdover behavior, and monitoring from the start.
3. Prefer static (external port configuration) roles or hot-standby domains where the application cannot tolerate BMCA reconvergence delays.
4. Prioritize gPTP frames in the switch queues and protect the management of time settings.
5. Compensate and document known link asymmetries.
6. Validate accuracy end to end with an independent reference such as PPS, and test under load, topology change, and start-up.
7. Follow the applicable profile (IEC/IEEE 60802, IEEE 802.1DG, IEEE 802.1BA) for parameter values and domain assignments.
8. Retest synchronization after firmware updates or hardware changes.

**Conclusion**

IEEE 802.1AS supplies the shared time base that time-triggered TSN mechanisms depend on. By restricting IEEE 1588 to Layer 2 with peer-to-peer delay measurement, requiring time-aware bridges that add their own residence time and rate ratio corrections, and allowing multiple domains with hot standby in the 2020 edition, it delivers sub-microsecond synchronization across multi-hop bridged networks with fast start-up. The achievable accuracy is governed mostly by hardware timestamp quality, oscillator stability, delay asymmetry, and servo design, not by the protocol arithmetic alone, so implementation and validation on the target equipment are essential. Standard editions, profile requirements, default values, and product capabilities change over time and should be verified against the current IEEE documents and vendor documentation.

**Related Topics**

- IEEE 1588 Precision Time Protocol Profiles (Default, Power, Telecom)
- Time-Aware Shaper and Gate Control List Design (IEEE 802.1Qbv)
- Hardware Timestamping, PHCs, and Servo Tuning in linuxptp
- Grandmaster Clocks, GNSS Disciplining, and Holdover Oscillators
- Hot Standby and Multi-Domain Time Distribution (IEEE 802.1AS-2020)
- IEC/IEEE 60802 Industrial Automation Profile and Working Clock Domains
- Time Synchronization Security and Attack Mitigation
- Measuring Synchronization Accuracy with PPS and Time Interval Counters
- 5G and TSN Time Domain Integration
- IEEE 802.1ASdn YANG Management of gPTP