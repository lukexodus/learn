## Bandwidth and Traffic Load Estimation


### Purpose and Scope

Bandwidth and traffic load estimation is the engineering practice of predicting how much data each link, switch, uplink, firewall, and WAN circuit in an industrial network must carry, and then verifying that the resulting utilization leaves enough headroom for peak events, failures, and future growth. In operational technology (OT) networks, the goal is not only adequate throughput but also bounded latency and jitter for deterministic control traffic.

Industrial traffic differs from office traffic in several ways that shape estimation:

- Control traffic is **cyclic and periodic**. Each connection transmits at a fixed rate regardless of whether data changed, so load is predictable and can be computed from configuration.
- Packets are **small** (often 60 to 300 bytes), so per-frame overhead (preamble, interframe gap, headers) is a large fraction of wire usage.
- Traffic is often **multicast or broadcast**, which is replicated or flooded unless the network is configured to constrain it.
- Some traffic is **bursty and non-deterministic**: HMI screen updates, historian bulk reads, alarm floods, file transfers, firmware downloads, backups, and engineering tool sessions.
- Many devices use 100 Mbit/s links, even where uplinks are 1 Gbit/s or 10 Gbit/s.
- Failures (ring breaks, link loss, controller switchover) cause **redistribution of traffic** onto surviving paths, so the worst-case load is not the normal-case load.

**Key Points**

- Estimate load bottom-up from device and connection configuration, aggregate it per link, then compare it with link capacity using a utilization target.
- Count **wire-level** frame size, including preamble, start frame delimiter, and interframe gap, not only payload bytes.
- Separate **real-time (cyclic) traffic**, **supervisory traffic**, and **bulk/background traffic**, and size each with appropriate headroom.
- Average utilization hides microbursts. Latency-sensitive links need peak and burst analysis, not only averages.
- Size for the **failure case** (redundant path carrying the load of a failed path), not only normal operation.
- Validate estimates with measurement (SNMP counters, flow telemetry, packet capture) after commissioning, and re-measure after changes.

---

### Fundamental Quantities and Units

| Quantity | Definition | Typical unit |
| --- | --- | --- |
| Bandwidth (link capacity) | Maximum bit rate a link can carry | Mbit/s, Gbit/s |
| Throughput | Actual achieved data rate | Mbit/s |
| Goodput | Application payload rate, excluding protocol overhead | Mbit/s |
| Utilization | Fraction of capacity in use | percent |
| Packet rate | Frames per second | pps |
| Latency | One-way or round-trip delay | µs, ms |
| Jitter | Variation in latency | µs |
| Burst | Short-term traffic exceeding the average rate | bytes, frames |
| Oversubscription ratio | Sum of downstream access capacity divided by uplink capacity | ratio (e.g., 12:1) |

Note that link rates are expressed in decimal units: 1 Mbit/s equals $10^6$ bit/s, and 1 Gbit/s equals $10^9$ bit/s.

---

### Ethernet Frame Overhead

Every Ethernet frame consumes more wire time than its payload suggests. The per-frame fixed overhead on the wire is:

| Component | Size (bytes) |
| --- | --- |
| Preamble | 7 |
| Start Frame Delimiter (SFD) | 1 |
| Destination MAC | 6 |
| Source MAC | 6 |
| 802.1Q VLAN tag (if present) | 4 |
| EtherType / Length | 2 |
| Payload | 46 to 1500 (minimum padded to 46 untagged) |
| Frame Check Sequence (FCS) | 4 |
| Interframe Gap (IFG) | 12 |

For an untagged frame, the fixed overhead (excluding payload) is $7 + 1 + 6 + 6 + 2 + 4 + 12 = 38$ bytes. With a VLAN tag it is 42 bytes. The minimum wire occupancy of an untagged frame is therefore $38 + 46 = 84$ bytes, which equals 672 bits.

The wire size of a frame carrying an IP/UDP payload of $P$ application bytes (untagged) is:

$$W = \max(46,\; P + 28) + 38 \;\text{bytes}$$

where 28 bytes is the IPv4 header (20) plus the UDP header (8). For TCP the transport header is typically 20 bytes, so the constant becomes 40 (IPv4 plus TCP without options).

#### Maximum Frame Rate

The theoretical maximum packet rate on a link of capacity $C$ bit/s for frames of wire size $W$ bytes is:

$$R_{max} = \frac{C}{8W}$$

**Example**

On a 100 Mbit/s link with minimum-size frames ($W = 84$ bytes):

$$R_{max} = \frac{100 \times 10^{6}}{8 \times 84} = 148{,}810 \;\text{pps}$$

On 1 Gbit/s the same calculation gives about 1,488,095 pps. This line-rate figure is what switches must forward without loss for the smallest frames.

---

### Estimating Cyclic Real-Time Traffic

#### EtherNet/IP and CIP Implicit I/O

Each CIP I/O connection transmits at its **Requested Packet Interval (RPI)**. Each direction (originator-to-target and target-to-originator) is a separate packet stream. Transmission rate per stream is:

$$f = \frac{1}{\text{RPI}}$$

Wire bandwidth for one stream carrying $P$ bytes of CIP I/O data is:

$$B_{stream} = \frac{W \cdot 8}{\text{RPI}}$$

where $W$ is the wire frame size for that payload. For implicit I/O, the application payload $P$ includes the CIP connected data, a sequence count, and encapsulation items (typically on the order of 20 to 30 bytes of overhead above the I/O data) [approximate; verify with a packet capture for the specific device and CIP connection type].

**Example**

An I/O adapter exchanges 32 bytes of input data and 16 bytes of output data with a controller, RPI = 10 ms, estimated 24 bytes of CIP overhead per packet.

- Input stream (adapter to controller): $P = 32 + 24 = 56$ bytes of UDP payload. $W = \max(46, 56 + 28) + 38 = 84 + 38 = 122$ bytes. Rate: 100 packets per second. Bandwidth: $122 \times 8 \times 100 = 97{,}600$ bit/s, about 0.098 Mbit/s.
- Output stream (controller to adapter): $P = 16 + 24 = 40$ bytes. $W = \max(46, 40 + 28) + 38 = 68 + 38 = 106$ bytes. Bandwidth: $106 \times 8 \times 100 = 84{,}800$ bit/s, about 0.085 Mbit/s.

The total for this single connection is about 0.18 Mbit/s. With 200 identical adapters at the same controller, the aggregate is about 36 Mbit/s, which is significant on a 100 Mbit/s link and needs attention at a 1 Gbit/s uplink.

#### PROFINET RT

PROFINET RT cyclic frames are Layer 2 (EtherType `0x8892`) with no IP/UDP headers. Each IO device sends and receives one RT frame per **send clock** multiplied by the reduction ratio (the update time). The cyclic frame carries IO data plus a small fixed overhead (frame ID, cycle counter, data status, transfer status).

A simplified per-device load model per direction:

$$B_{dev} = \frac{W_{dev} \cdot 8}{T_{update}}$$

where $W_{dev}$ is $\max(46, P_{io} + 4) + 38 + 4$ (the extra 4 bytes accounting for the 802.1Q tag with priority; PROFINET RT typically uses VLAN priority 6) and $T_{update}$ is the update time (for example, 1 ms, 2 ms, 4 ms, 8 ms, 16 ms, 32 ms). The 4-byte constant is a simplification of the PROFINET cyclic header and trailer and should be confirmed against the specification or a capture [Inference].

**Example**

An IO device with 20 bytes of IO data in each direction and a 4 ms update time:

- $W = \max(46, 20 + 4) + 38 + 4 = 46 + 42 = 88$ bytes.
- Frame rate: 250 frames per second per direction.
- Bandwidth per direction: $88 \times 8 \times 250 = 176{,}000$ bit/s = 0.176 Mbit/s.
- Both directions: about 0.35 Mbit/s.

PROFINET RT design guidance generally limits total cyclic load on a link, with a portion reserved for non-real-time traffic. PROFINET IRT reserves a time-scheduled portion of each cycle for real-time frames, and non-real-time traffic uses the remaining open window. The actual split is configured in the engineering tool.

#### Modbus TCP and Polled Protocols

Polled protocols generate load from request and response transactions. For each poll:

$$B_{poll} = \frac{(W_{req} + W_{resp}) \cdot 8}{T_{poll}}$$

Modbus TCP reading $n$ holding registers uses a 12-byte request payload (7-byte MBAP header plus 5-byte PDU) and a response payload of $9 + 2n$ bytes (7-byte MBAP, 2 bytes of function code and byte count, and $2n$ register bytes). TCP also adds acknowledgments and connection management frames, which can be modeled as one additional minimum-size ACK frame per transaction in the worst case (the actual count depends on delayed-ACK behavior).

**Example**

A SCADA server polls 50 RTUs each once per second, reading 100 registers ($n = 100$):

- Request: $P = 12$ bytes, $W = \max(46, 12 + 40) + 38 = 52 + 38 = 90$ bytes.
- Response: $P = 9 + 200 = 209$ bytes, $W = (209 + 40) + 38 = 287$ bytes.
- ACK (worst case): $W = 84$ bytes.
- Per poll: $90 + 287 + 84 = 461$ bytes = 3,688 bits.
- Per RTU at 1 poll per second: 3,688 bit/s.
- All 50 RTUs: about 184 kbit/s.

This is a small load for a LAN, but on a low-speed WAN link (for example, 64 kbit/s serial radio or a satellite circuit) the same load would exceed capacity. WAN-connected SCADA requires careful per-link calculation.

#### OPC UA Subscriptions

OPC UA load depends on the number of monitored items, the publishing interval, the sampling interval, deadband and filter settings, and message encoding (UA Binary is compact, while JSON-encoded PubSub is larger). Because OPC UA uses report-by-exception with a deadband, load varies with process dynamics. A conservative estimate uses the worst-case change rate, with a payload per monitored item of roughly 10 to 30 bytes in UA Binary plus per-message overhead [approximate; depends on data type, timestamps, and status codes included].

---

### Estimating Supervisory and Bulk Traffic

Non-cyclic traffic is estimated from expected volume and time window:

$$B = \frac{V \cdot 8}{T}$$

where $V$ is the data volume in bytes and $T$ is the allowed transfer duration in seconds.

| Traffic source | Typical characteristics | Estimation approach |
| --- | --- | --- |
| HMI screen updates | Many tags polled or subscribed per screen, per operator station | Tags per screen × bytes per tag × update rate × number of stations |
| Historian collection | Continuous trickle plus catch-up bursts after outages | Tag count × sample rate × record size; add a catch-up factor |
| Alarm and event traffic | Low average, large bursts during upsets | Estimate the alarm flood peak (for example, hundreds of events per minute) |
| Engineering downloads | Large project files over TCP, bursty | Project size ÷ acceptable download time |
| Firmware updates | Large files, infrequent, scheduled | Treat as scheduled bulk traffic with QoS |
| Backup and file transfer | Large, long-running | Schedule off-peak; rate-limit |
| Video (CCTV) | Continuous, high bandwidth per stream | Streams × bitrate (for example, 2 to 8 Mbit/s each at typical H.264 settings) |
| Remote access sessions | Interactive, moderate | Per-session allowance times concurrent sessions |
| Time synchronization (PTP/NTP) | Small, periodic | Usually negligible in bandwidth but latency-critical |
| Network management (SNMP, syslog, NetFlow) | Small to moderate | Devices × poll rate × message size |

**Example**

A historian collects 20,000 tags at a 1 second scan rate, storing roughly 30 bytes per sample on the wire (value, timestamp, quality, and protocol overhead):

$$B = 20{,}000 \times 30 \times 8 = 4{,}800{,}000 \;\text{bit/s} = 4.8 \;\text{Mbit/s}$$

After a 30 minute network outage with local buffering at the collectors, backfilling the 1,800 seconds of lost data while live collection continues, the catch-up transfer over a 5 minute window adds:

$$B_{catchup} = \frac{20{,}000 \times 1{,}800 \times 30 \times 8}{300} = 28{,}800{,}000 \;\text{bit/s} = 28.8 \;\text{Mbit/s}$$

The total peak is about 33.6 Mbit/s, roughly seven times the steady-state load. Link sizing and QoS must account for such recovery bursts.

---

### Multicast and Broadcast Load

Multicast is efficient at the source but costly if flooded. Without IGMP snooping, a multicast frame is forwarded out every port in the VLAN. The load on each access link then equals the sum of **all** multicast streams in that VLAN, not only those the device subscribed to.

For a VLAN with $M$ multicast streams each producing $B_m$ bit/s, the flooded load on every port in the VLAN is:

$$B_{flood} = \sum_{m=1}^{M} B_m$$

**Example**

A VLAN contains 40 EtherNet/IP I/O adapters, each multicasting 0.1 Mbit/s of input data. Without IGMP snooping, every port receives $40 \times 0.1 = 4$ Mbit/s of multicast. This is manageable on a 100 Mbit/s access link, but a device that processes every received frame in software (low-end I/O or a drive) may be overloaded by the frame rate rather than the bit rate. If the VLAN grows to 400 adapters, the flooded load reaches 40 Mbit/s on every port.

Design controls:

- Enable **IGMP snooping** with an **IGMP querier** on each VLAN carrying multicast.
- Limit VLAN size so that worst-case flooded load stays acceptable even if snooping fails.
- Prefer **unicast** for implicit I/O when the consumer count is one and the device supports it.
- Apply **storm control** to broadcast, multicast, and unknown unicast, with thresholds above the legitimate multicast load.

---

### Aggregation and Oversubscription

Traffic is estimated at the edge and summed at each aggregation point (access switch uplink, distribution switch, firewall, WAN circuit).

#### Aggregation Model

For a link $L$ carrying traffic from a set $S_L$ of streams:

$$B_L = \sum_{i \in S_L} B_i$$

Not all traffic aggregates linearly on every link:

- **Cyclic real-time traffic** adds linearly because it is continuous and scheduled by configuration.
- **Non-real-time traffic** peaks rarely coincide, so a statistical multiplexing factor may be applied to the sum of peaks. Where unknown, use the sum of peaks as a conservative bound.
- **Client-server traffic** concentrates at the server's link. The server access port can become the bottleneck even when uplinks are lightly loaded.

#### Oversubscription

The oversubscription ratio of an access switch is:

$$O = \frac{\sum_{k} C_{access,k}}{C_{uplink}}$$

**Example**

A 24-port access switch with 24 ports at 100 Mbit/s and two 1 Gbit/s uplinks (one active, one standby via spanning tree or a ring):

$$O = \frac{24 \times 100}{1000} = 2.4:1$$

If the redundancy design uses a single active uplink (the typical case with RSTP), the effective capacity is one uplink. Oversubscription is acceptable when the measured or calculated aggregate load, not the line-rate capacity, fits within the uplink with headroom. In control networks, devices rarely transmit at line rate, so ratios of several to one are common, but the calculation must be done per design.

---

### Utilization Targets and Headroom

Peak and average utilization must be separated. A commonly cited planning heuristic is shown below. These figures are guidelines drawn from industry practice and vendor design guides, and specific values vary by vendor and application [Unverified for any particular platform].

| Traffic class | Suggested planning ceiling (of link capacity) |
| --- | --- |
| Links carrying only cyclic real-time control traffic | 30 to 50 percent average |
| Mixed control and supervisory links | 50 to 60 percent average |
| IT-style and bulk links | 60 to 70 percent average, with QoS |
| Any link, peak (short term) | Below 80 percent |
| Failover case (after a redundancy event) | Below 80 to 90 percent for the surviving link |

The reasoning for conservative ceilings:

- Queueing delay grows rapidly as utilization approaches saturation. For a simple M/M/1 queue model, the mean time in system is:

$$T = \frac{1}{\mu - \lambda} = \frac{S}{1 - \rho}$$

where $S$ is the service time of a frame, $\rho = \lambda / \mu$ is utilization, $\lambda$ is arrival rate, and $\mu$ is service rate. At $\rho = 0.5$ the delay is $2S$, at $\rho = 0.8$ it is $5S$, and at $\rho = 0.9$ it is $10S$. Real traffic is not Poisson (industrial traffic is more periodic and therefore often better behaved, though with synchronized bursts), so this is an illustrative model, not a prediction.

- Microbursts can fill switch buffers for microseconds to milliseconds even when 1-second average utilization looks low.

#### Required Capacity with Growth and Redundancy

$$C_{required} = \frac{B_{peak} \cdot (1 + g)}{\rho_{target}}$$

where $B_{peak}$ is the calculated peak load, $g$ is the growth factor (commonly 0.25 to 1.0 over the planned lifecycle), and $\rho_{target}$ is the utilization ceiling.

**Example**

A distribution uplink must carry a calculated 35 Mbit/s peak today, with 100 percent planned growth ($g = 1.0$) and a 50 percent utilization target:

$$C_{required} = \frac{35 \times 2}{0.5} = 140 \;\text{Mbit/s}$$

A 100 Mbit/s uplink is insufficient, and a 1 Gbit/s uplink is appropriate with ample margin.

---

### Latency, Jitter, and Time Budgets

Bandwidth sufficiency alone does not guarantee that control loops meet timing. Per-hop latency has several components:

| Component | Description | Typical order of magnitude |
| --- | --- | --- |
| Serialization delay | Time to clock the frame onto the wire | $8W / C$ |
| Switch forwarding (store-and-forward) | Time to receive the full frame and look up the destination | One serialization time plus a few µs |
| Queueing delay | Waiting behind other frames | 0 to several frame times |
| Propagation delay | Signal travel time | About 5 µs per km of fiber, negligible for copper runs inside a cell |

Serialization delay per hop:

$$t_{ser} = \frac{8W}{C}$$

**Example**

A maximum-size frame (1518 bytes of frame plus 20 bytes of preamble and IFG, so $W = 1538$) on a 100 Mbit/s link:

$$t_{ser} = \frac{1538 \times 8}{100 \times 10^{6}} = 123 \;\mu\text{s}$$

A real-time frame that arrives while this frame is being transmitted may wait up to 123 µs per hop at 100 Mbit/s (a single such blocking event per hop in the worst case, absent frame preemption). Over a line of 20 daisy-chained switches, worst-case accumulated blocking can approach 20 × 123 µs ≈ 2.5 ms. This is why long daisy chains at 100 Mbit/s carrying large bulk frames can disturb a 1 ms or 2 ms update cycle, and why QoS prioritization and, where available, IEEE 802.3br/802.1Qbu frame preemption or IEEE 802.1Qbv time-aware scheduling (Time-Sensitive Networking) matter.

An end-to-end worst-case latency budget for a real-time frame crossing $n$ switches is approximated by:

$$t_{e2e} \leq n \cdot (t_{ser} + t_{fwd} + t_{block}) + t_{prop}$$

where $t_{block}$ is the worst-case wait behind one lower-priority frame in transmission. The result must be less than the application's update time with margin, and must also fit the controller's connection timeout (for example, an EtherNet/IP connection timeout multiplier applied to the RPI, or the PROFINET watchdog factor).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 260" width="860" height="260" role="img">
<title>(svg_diagram) Per-Hop Latency Components</title>
<rect x="0" y="0" width="860" height="260" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold">(svg_diagram) Per-Hop Latency Components</text>
<rect x="20" y="70" width="110" height="60" fill="#a8d0f0" stroke="#333" />
<text x="75" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Controller</text>
<rect x="210" y="70" width="130" height="60" fill="#f4c27a" stroke="#333" />
<text x="275" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Switch 1</text>
<text x="275" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">queue + forward</text>
<rect x="420" y="70" width="130" height="60" fill="#f4c27a" stroke="#333" />
<text x="485" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Switch 2</text>
<text x="485" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">queue + forward</text>
<rect x="630" y="70" width="110" height="60" fill="#b5e0b0" stroke="#333" />
<text x="685" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">I/O Device</text>
<line x1="130" y1="100" x2="210" y2="100" stroke="#333" />
<line x1="340" y1="100" x2="420" y2="100" stroke="#333" />
<line x1="550" y1="100" x2="630" y2="100" stroke="#333" />
<text x="170" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">t_ser + t_prop</text>
<text x="380" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">t_ser + t_prop</text>
<text x="590" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">t_ser + t_prop</text>
<line x1="20" y1="170" x2="740" y2="170" stroke="#333" />
<text x="380" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">t_e2e = sum over hops of (t_ser + t_fwd + t_block) + t_prop</text>
<text x="380" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="13">Must remain below the update time and connection timeout</text>
</svg>

---

### Estimation Methodology

```mermaid
flowchart TD
    A[Inventory devices, connections, and protocols] --> B[Compute per-connection wire bandwidth]
    B --> C[Estimate supervisory and bulk traffic]
    C --> D[Aggregate per link and per VLAN]
    D --> E[Add multicast and broadcast load]
    E --> F[Model failure cases and redundancy paths]
    F --> G[Apply growth factor and utilization targets]
    G --> H{Capacity and latency budget met?}
    H -- No --> I[Upgrade links, resegment, or apply QoS]
    I --> D
    H -- Yes --> J[Document assumptions and design margins]
    J --> K[Commission and measure actual load]
    K --> L[Compare with estimate and recalibrate]
```

Step-by-step procedure:

1. **Inventory.** List each device, its link speed, its protocols, connection counts, update rates (RPI, update time, poll interval), and payload sizes. Use engineering project files for exact figures: connection configuration in the controller project, PROFINET GSDML data length and update times, OPC UA monitored-item lists.
2. **Compute per-stream wire bandwidth** using the frame-size formulas above, including overhead.
3. **Estimate non-real-time flows** with explicit volume and window assumptions.
4. **Aggregate by link and by VLAN.** Build a table of every uplink, trunk, firewall interface, and WAN circuit with its summed load.
5. **Add multicast and broadcast** contributions, assuming snooping failure as a sensitivity check.
6. **Model failure scenarios.** Break each ring link or redundant uplink in the model and recompute the load on the surviving paths.
7. **Apply growth and headroom.** Determine required capacity and choose standard link speeds.
8. **Check latency and jitter budgets** for real-time paths, especially long chains and ring topologies.
9. **Document assumptions,** including payload overhead estimates, growth factors, and the reasoning behind headroom choices.
10. **Validate by measurement** during factory acceptance testing, site acceptance testing, and at regular intervals.

---

### Worked Example: Packaging Line Cell

A packaging line cell contains the following devices on one VLAN, served by an access switch with a 1 Gbit/s uplink to a distribution switch.

| Device group | Qty | Protocol | I/O data per direction | Update time | Link speed |
| --- | --- | --- | --- | --- | --- |
| Controller | 1 | EtherNet/IP | n/a | n/a | 1 Gbit/s |
| Distributed I/O adapters | 30 | EtherNet/IP implicit | 24 bytes in, 12 bytes out | 10 ms RPI | 100 Mbit/s |
| Servo drives | 8 | EtherNet/IP implicit | 40 bytes in, 40 bytes out | 4 ms RPI | 100 Mbit/s |
| HMI panels | 2 | EtherNet/IP explicit | n/a | about 0.5 Mbit/s each | 100 Mbit/s |

Assume 24 bytes of CIP overhead per implicit packet.

**I/O adapters (each):**

- Input: $P = 24 + 24 = 48$, $W = \max(46, 48 + 28) + 38 = 76 + 38 = 114$ bytes, 100 pps: $114 \times 8 \times 100 = 91{,}200$ bit/s.
- Output: $P = 12 + 24 = 36$, $W = \max(46, 36 + 28) + 38 = 64 + 38 = 102$ bytes, 100 pps: $102 \times 8 \times 100 = 81{,}600$ bit/s.
- Sum per adapter: 172,800 bit/s. For 30 adapters: 5.18 Mbit/s.

**Servo drives (each):**

- Input and output: $P = 40 + 24 = 64$, $W = (64 + 28) + 38 = 130$ bytes, 250 pps per direction.
- Per direction: $130 \times 8 \times 250 = 260{,}000$ bit/s. Both directions: 520,000 bit/s.
- For 8 drives: 4.16 Mbit/s.

**HMIs:** $2 \times 0.5 = 1.0$ Mbit/s (estimated allowance).

**Cell total on the uplink (worst case, all traffic leaving the cell):** In practice most I/O traffic terminates at the cell's controller. If the controller shares the same access switch, the uplink carries only supervisory traffic. The estimate below treats the case where the controller sits upstream, so all traffic crosses the uplink:

$$5.18 + 4.16 + 1.0 = 10.34 \;\text{Mbit/s}$$

**Controller port load:** The controller access port at 1 Gbit/s receives and sends about 9.3 Mbit/s of cyclic traffic, which is under 1 percent utilization.

**Packet rate check:** I/O adapters generate $30 \times 200 = 6{,}000$ pps (both directions), and servo drives $8 \times 500 = 4{,}000$ pps, for a total of 10,000 pps in the cell. This is trivial for modern switches, but the controller's CPU load depends on the **connection count and packet rate**, and controller vendors publish maximum packets per second and connection limits per module that must be checked [vendor specification; verify for the exact model].

**Multicast sensitivity:** If all 38 implicit streams in each direction were multicast and IGMP snooping failed, each 100 Mbit/s access port would receive roughly the total of all multicast streams, about 9.3 Mbit/s, or 9.3 percent of a 100 Mbit/s link and a flood of about 10,000 pps, which an end device with limited processing could not tolerate. This illustrates why snooping verification matters even when bit-rate utilization looks small.

**Conclusion of the example:** The design has large bandwidth headroom (about 1 percent on the uplink). The real design risks are packet rate at end devices, multicast containment, and latency across the switch hops, not raw bandwidth.

---

### Ring and Redundant Topology Considerations

In ring topologies (MRP, DLR, RSTP rings), one segment is logically blocked or traffic flows in both directions around the ring. After a break, traffic that formerly took the short path takes the long path, and the link nearest the controller can carry the sum of all devices in the ring.

For a ring of $N$ nodes, each generating traffic $b$ to a controller attached to one node:

- Normal state (balanced both ways): worst link load is approximately $\frac{N \cdot b}{2}$.
- Broken ring at the link adjacent to the controller: worst link load approaches $N \cdot b$.

Therefore, size ring links for the **broken-ring** case. For ring sizes of 50 or more nodes with 100 Mbit/s links, the aggregate cyclic traffic from the farthest nodes can become a limiting factor, and larger rings also increase recovery time and worst-case latency. Ring size recommendations are vendor- and protocol-specific (MRP, DLR, and each vendor's ring product have documented maximum node counts and recovery times) [verify against the vendor design guide].

For PRP (IEC 62439-3), each frame is transmitted on both LANs, so each LAN carries the full traffic load. Capacity planning must size **each** LAN for the entire load, and total network capacity consumed is double. HSR rings similarly forward each frame in both directions around the ring, so the ring carries the load twice in normal operation.

---

### WAN and Remote Site Estimation

WAN links connecting remote sites, substations, pipelines, or wellheads are often low bandwidth and expensive. Estimation must include protocol overhead and link-layer overhead of the carrier technology.

| Link type | Typical characteristics | Planning notes |
| --- | --- | --- |
| Serial radio and leased lines (kbit/s range) | Very low bandwidth, polled protocols | Compute per-poll byte counts exactly. Consider report-by-exception (DNP3 unsolicited responses, IEC 60870-5-104 spontaneous transmission). |
| Cellular (LTE, 5G) | Variable bandwidth, variable latency | Size for worst-case coverage conditions. Account for metered data volume. |
| MPLS/Carrier Ethernet | Committed information rate (CIR) with burst | Size to CIR plus a margin. Check QoS class support. |
| Satellite | High latency (hundreds of ms), limited bandwidth | Reduce chatty protocols. Account for TCP performance over high-latency links. |
| Site-to-site VPN | Adds tunnel overhead (IPsec, GRE) | Reduce effective MTU. Add 50 to 80 bytes of overhead per packet depending on mode and algorithms [varies by configuration]. |

For a WAN link, effective payload capacity is:

$$C_{eff} = C_{link} \times \eta$$

where $\eta$ is the efficiency factor, accounting for encapsulation and protocol overhead (often 0.6 to 0.9 for small-packet industrial traffic). Include the TCP bandwidth-delay product for high-latency links:

$$\text{BDP} = C \cdot RTT$$

TCP throughput for a single connection is limited by $\text{window size} / RTT$. On a 2 Mbit/s satellite link with 600 ms RTT, the BDP is $2 \times 10^{6} \times 0.6 / 8 = 150{,}000$ bytes, which exceeds a classic 64 KB TCP window, so a single connection can achieve only a fraction of the link capacity unless window scaling is active.

---

### Measurement and Validation

Estimation is validated and refined with measured data.

| Method | What it provides | Notes |
| --- | --- | --- |
| SNMP interface counters (ifHCInOctets, ifHCOutOctets) | Average utilization per interface over polling interval | Use 64-bit counters on fast links. Poll intervals of 1 to 5 minutes hide bursts. |
| Streaming telemetry and short-interval polling | Finer-grained utilization | Higher load on devices. |
| NetFlow, sFlow, IPFIX | Per-flow volumes and top talkers | Good for supervisory traffic. Layer 2 protocols (PROFINET RT) do not appear in IP flow records. |
| Packet capture via SPAN/mirror port or TAP | Exact frame sizes, rates, and timing | A TAP is preferred for accuracy. Mirror ports can drop frames under load and add load to the switch. |
| Passive OT monitoring platforms | Protocol-aware inventory and traffic baselines | Pull from SPAN or TAP. |
| Switch queue and drop counters | Congestion indicators | Non-zero drops on real-time queues signal a problem. |
| Controller diagnostics | Connection timeouts, packet loss, and late packet counters | Direct indicators of control impact. |

Measurement practices:

- Capture long enough to include **peak events** (shift changes, batch start, recipe download, backup windows, alarm upsets).
- Record **microburst** behavior with fine-granularity capture on critical links.
- Compare measured per-stream rates with calculated rates. A discrepancy usually reveals a misconfigured RPI, undocumented connection, or unexpected traffic.
- Re-measure after major changes: new machines, firmware updates, added VLANs, or modified redundancy.
- Keep baselines, since deviations from the baseline are a useful early indicator of faults and security events.

**Example**

Computing utilization from two SNMP counter samples of `ifHCOutOctets` taken $\Delta t$ seconds apart on a link of capacity $C$ bit/s:

$$\rho = \frac{(\text{Octets}_{t_2} - \text{Octets}_{t_1}) \times 8}{\Delta t \times C}$$

If the counter rises by 450,000,000 octets over 300 seconds on a 1 Gbit/s link:

$$\rho = \frac{450{,}000{,}000 \times 8}{300 \times 10^{9}} = 0.012 = 1.2\%$$

Counter wrap must be handled (64-bit counters wrap rarely, 32-bit counters can wrap in seconds on fast links).

---

### Mitigation Strategies When Capacity Is Short

| Strategy | Effect |
| --- | --- |
| Increase link speed or add aggregated links (LACP) | Raises capacity directly. |
| Resegment into smaller VLANs or cells | Reduces broadcast and multicast scope. |
| Enable and verify IGMP snooping and queriers | Confines multicast traffic. |
| Increase RPI or update time where the process allows | Reduces cyclic load proportionally. |
| Use unicast instead of multicast for single-consumer connections | Avoids replication and flooding. |
| Apply QoS (PCP/DSCP classification, strict priority for real-time) | Protects control traffic from bulk traffic. |
| Rate-limit or schedule bulk transfers | Removes bursts from critical periods. |
| Reduce chatty polling; adopt report-by-exception | Lowers supervisory load. |
| Use local data concentrators or edge historians | Moves processing closer to the source and reduces upstream traffic. |
| Adopt TSN features (802.1Qbv, 802.1Qbu/802.3br) where devices and switches support them | Bounds latency for time-critical traffic on shared links. |
| Shorten long daisy chains or rings | Reduces accumulated latency and failure-case load. |

---

### Common Pitfalls

- Using payload sizes only and ignoring preamble, IFG, and header overhead, which underestimates small-packet load by 40 to 60 percent.
- Computing only average load and ignoring peaks, bursts, and failure cases.
- Forgetting that each CIP connection has traffic in **both** directions.
- Ignoring multicast flooding when IGMP snooping or the querier is absent or misconfigured.
- Sizing by line-rate capacity without considering packet rate limits of controllers and end devices.
- Assuming a ring will carry the same load after a break as before it.
- Treating 1 Gbit/s uplinks as unlimited and ignoring serialization and queueing delay on 100 Mbit/s access links.
- Neglecting bulk traffic windows (backups, firmware updates, historian backfill) that coincide with production.
- Estimating WAN load without link-layer, VPN, and TCP window effects.
- Measuring with coarse polling intervals and concluding that bursts do not exist.
- Using SPAN ports that drop frames and then drawing conclusions from incomplete captures.
- Failing to record assumptions, so that later growth or change cannot be evaluated against the original design.

---

### Estimation Checklist

1. Collect device lists, link speeds, protocols, RPIs and update times, and payload sizes from engineering data.
2. Calculate wire-level bandwidth and packet rate for every cyclic stream, both directions.
3. Estimate polling, subscription, historian, alarm, video, and bulk flows with explicit volume and time windows.
4. Aggregate loads per access port, uplink, server port, firewall interface, and WAN circuit.
5. Add multicast and broadcast load and check the no-snooping worst case.
6. Model each credible failure: link loss, ring break, controller switchover, uplink failure.
7. Apply growth factor and utilization ceilings to determine required capacity.
8. Check packet-rate and connection-count limits of controllers, switches, and firewalls against vendor specifications.
9. Calculate worst-case per-path latency and jitter against update times and connection timeouts.
10. Define QoS classes and verify trust boundaries and queue behavior.
11. Validate with captures and counters at acceptance testing and after every significant change.
12. Document assumptions, results, and baselines under change control.

---

**Conclusion**

Reliable industrial network sizing starts with exact, configuration-derived calculations for cyclic traffic, adds estimated volumes for supervisory and bulk flows, and then evaluates the aggregate against link capacity with deliberate headroom for peaks, growth, and failure scenarios. Because small frames dominate industrial Ethernet, the limiting factors are often packet rate, multicast containment, and accumulated latency rather than raw bit rate. Measuring the network after commissioning and keeping a baseline closes the loop between estimate and reality and supports safe expansion over the plant's lifetime.

**Related Topics**

- Quality of Service for Industrial Ethernet
- IGMP Snooping and Multicast Management for EtherNet/IP
- VLAN and Segmentation Strategies
- IP Addressing Plans for Industrial Sites
- EtherNet/IP RPI and Connection Configuration
- PROFINET Update Time and Send Clock Design
- Ring Redundancy: MRP, DLR, RSTP, PRP, and HSR
- Time-Sensitive Networking (IEEE 802.1Qbv, 802.1Qbu, 802.1AS)
- Network Latency and Jitter Analysis
- OPC UA Subscription and PubSub Sizing
- SCADA WAN Design and Protocol Efficiency (DNP3, IEC 60870-5-104)
- Passive OT Network Monitoring and Baselining
- Packet Capture Techniques with TAPs and SPAN
- Switch Selection and Buffer Architecture