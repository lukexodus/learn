## PROFINET Network Design and Load Calculation


### Overview

PROFINET IO runs on standard switched Ethernet (IEEE 802.3) and combines several traffic types on the same wire: deterministic cyclic real-time data, acyclic and alarm traffic, and standard TCP/IP traffic. **Network design** is the process of choosing topology, cabling, switches, device counts, send clock and update times so that all of these fit within the available bandwidth and meet timing requirements. **Load calculation** is the quantitative part: estimating how much of each link's bandwidth the cyclic traffic consumes and confirming that the remaining capacity is sufficient for acyclic and non-real-time traffic.

**Key Points**

- PROFINET RT frames are Layer 2 frames with EtherType `0x8892`. They are prioritized using IEEE 802.1Q VLAN priority tagging (typically priority 6 for cyclic RT).
- The cyclic load on a link depends on the number of frames, their sizes, and their update rates. Every IO CR produces one frame per update interval in each direction.
- The PROFINET specification defines **Netload Classes** (I, II, III) that limit the fraction of bandwidth that cyclic RT traffic may use, so that a device can be guaranteed to survive a defined load.
- Full-duplex switched links do not collide, so load is calculated per direction, per link.
- Design margins, not theoretical maximums, should drive real projects.

---

### Traffic Classes on a PROFINET Network

| Traffic type | Transport | Typical priority (VLAN PCP) | Purpose |
| --- | --- | --- | --- |
| IRT (RT_CLASS_3) | Layer 2, time-scheduled | Reserved time slot | Isochronous, hard-deterministic I/O |
| RT cyclic (RT_CLASS_1/2) | Layer 2, EtherType `0x8892` | 6 | Cyclic IO data |
| RT alarm | Layer 2, EtherType `0x8892` | 5 | Alarms and diagnosis |
| Time synchronization (PTCP) | Layer 2 | Reserved / high | Clock and delay measurement |
| LLDP, DCP, MRP | Layer 2 | Various | Topology, naming, ring redundancy |
| Acyclic RPC (record data) | UDP/IP | Best effort | Parameter and diagnosis records, engineering |
| Standard IT traffic | TCP/UDP/IP | Best effort (0) | HMI, web, file transfer, SNMP |

RT_CLASS_2 is a legacy designation, and current practice differentiates mainly RT_CLASS_1 (software-based RT), RT_CLASS_3 (IRT), and the RT_CLASS_UDP variant for routed traffic.

---

### Topology Design

#### Common Topologies

| Topology | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Line | Devices with integrated 2-port switches, chained | Minimal cabling, native to field devices | Failure of a device or cable splits the network; latency accumulates per hop |
| Star | Central switch with one link per device | Fault isolation, easy diagnostics | More cable, single point of failure at the switch |
| Tree | Hierarchical combination of stars and lines | Scales well, matches plant structure | Requires careful uplink dimensioning |
| Ring (MRP) | Line closed into a ring managed by a Media Redundancy Manager | Single-fault tolerance with fast recovery | Limits on ring size, recovery time depends on the MRP profile |
| Mixed | Combination of the above | Flexible | Complexity in load and delay calculation |

```mermaid
flowchart TD
    PLC[IO Controller] --- SW1[Core Switch]
    SW1 --- SW2[Cell Switch A]
    SW1 --- SW3[Cell Switch B]
    SW2 --- D1[IO Device 1]
    D1 --- D2[IO Device 2]
    D2 --- D3[IO Device 3]
    SW3 --- D4[IO Device 4]
    SW3 --- D5[IO Device 5]
    D3 -. MRP ring closure .- SW2
```

#### Design Rules of Thumb

1. **Limit line depth.** Each store-and-forward hop adds latency. A common guideline is to keep lines to a few dozen devices at most, and much fewer for fast update times [Unverified, project-specific and dependent on device delay and cycle time].
2. **Place high-speed or IRT devices close to the controller** and on their own segment when possible.
3. **Use switches at aggregation points** to separate cells, so that the load of one cell does not propagate to others.
4. **Uplinks carry the sum** of all downstream cyclic traffic. Use 1 Gbit/s uplinks between switches when downstream segments carry many devices.
5. **Segment non-real-time traffic** (for example HMI video, historian, or engineering traffic) with VLANs or separate physical networks where possible.
6. **Plan MRP rings** with a manager on a dedicated device (often a managed switch or the controller), and keep all ring members MRP-capable.

---

### Cabling and Physical Layer Constraints

| Item | Typical value | Note |
| --- | --- | --- |
| Copper segment length | 100 m maximum between active devices | 100BASE-TX over Cat5e or better |
| Fast Ethernet speed | 100 Mbit/s full duplex | Standard for PROFINET field devices |
| Gigabit Ethernet | 1 Gbit/s | Used for backbones and some controllers |
| Fiber (multimode / singlemode) | Longer reach depending on MAU type | Declared in GSDML `MAUTypes` |
| Cable type | PROFINET Type A (fixed), Type B (flexible), Type C (moving/robotic) | Selected by mechanical stress |
| Connectors | RJ45 (IP20), M12 D-coded (IP65/67), push-pull variants | Selected by ingress protection |
| Autonegotiation | Frequently disabled, with fixed speed and duplex on device ports | Enables fast startup [Inference, vendor practice varies] |

Ports must run **full duplex**. Half duplex or a duplex mismatch causes collisions and late collisions, which break the determinism assumptions.

---

### Timing Fundamentals for Load Calculation

#### Send Clock and Update Time

The **send clock** is the base time grid of the IO Controller interface. It is a multiple of $31.25\,\mu s$:

$$T_{sendclock} = SendClockFactor \times 31.25\,\mu s$$

The **update time** for an IO Connection Relationship (IO CR) is:

$$T_{update} = T_{sendclock} \times ReductionRatio$$

Example: $SendClockFactor = 32$ gives a 1 ms send clock, and $ReductionRatio = 8$ gives an 8 ms update time.

The reduction ratio is restricted to values allowed by the device (from the GSDML file) and the RT class. For RT_CLASS_1 typical values are powers of two (1, 2, 4, 8, ..., 512).

#### Watchdog Time

$$T_{watchdog} = DataHoldFactor \times T_{update}$$

If the receiver gets no valid frame within this time, it declares cyclic data loss and the Application Relationship (AR) is aborted.

---

### Frame Size Calculation

Each IO CR is carried in one Ethernet frame per direction per update interval (for standard RT, an IO CR carries all submodule data of one device in that direction).

#### Ethernet Frame Structure for RT

| Field | Size (bytes) |
| --- | --- |
| Preamble | 7 |
| Start Frame Delimiter | 1 |
| Destination MAC | 6 |
| Source MAC | 6 |
| VLAN tag (802.1Q) | 4 |
| EtherType `0x8892` | 2 |
| FrameID | 2 |
| RT payload (C_SDU, data plus IOPS/IOCS) | 40 to 1440 |
| APDU status (CycleCounter, DataStatus, TransferStatus) | 4 |
| FCS | 4 |
| Inter-frame gap | 12 |

The RT payload has a minimum of 40 bytes, so the Ethernet minimum frame size is reached. If the useful data is smaller, padding is added.

#### Payload Composition

For one IO CR direction:

$$L_{C\_SDU} = \sum_{i}(D_i + 1_{IOPS,i}) + \sum_{j} 1_{IOCS,j}$$

where $D_i$ is the data length of submodule $i$ that this side provides, each provided submodule adds one IOPS byte, and each consumed submodule (in the opposite direction) adds one IOCS byte. The result is padded to at least 40 bytes and cannot exceed 1440 bytes.

#### Bits on the Wire

Adding all fixed overhead (preamble, SFD, MACs, VLAN tag, EtherType, FrameID, APDU status, FCS, inter-frame gap):

$$N_{overhead} = 7 + 1 + 6 + 6 + 4 + 2 + 2 + 4 + 4 + 12 = 48\ \text{bytes}$$



$$N_{wire} = 48 + \max(40, L_{C\_SDU})\ \text{bytes}$$



$$B_{frame} = 8 \times N_{wire}\ \text{bits}$$

Note that the 4 byte APDU status is counted here as overhead separate from $L_{C\_SDU}$. For the minimum case ($L_{C\_SDU} \le 40$), $N_{wire} = 88$ bytes and $B_{frame} = 704$ bits.

---

### Bandwidth Load Calculation

#### Single Link

The transmission time of one frame at link rate $R$ (bit/s):

$$t_{frame} = \frac{B_{frame}}{R}$$

For the minimum frame at 100 Mbit/s:

$$t_{frame} = \frac{704}{100 \times 10^6} = 7.04\ \mu s$$

The cyclic load on a link direction from all frames crossing it:

$$U = \sum_{k} \frac{B_{frame,k}}{T_{update,k}} \cdot \frac{1}{R}$$

where the sum runs over every IO CR frame that travels in that direction on that link.

#### Worked Example: One Controller, 40 Devices, Star Topology

Assumptions:

- 100 Mbit/s device links, 1 Gbit/s uplink to the controller
- 40 identical devices, each exchanging 32 bytes of input and 32 bytes of output data over 8 submodules per direction (assume 1 byte IOPS per provided submodule and 1 byte IOCS per consumed submodule)
- $T_{update} = 4\ ms$

**Step 1: payload per direction**

Controller to device (outputs): 8 provided submodules with data totaling 32 bytes, plus 8 IOPS bytes, plus 8 IOCS bytes for the device inputs it consumes.

$$L_{C\_SDU,out} = 32 + 8 + 8 = 48\ \text{bytes}$$

Device to controller (inputs) is symmetric in this simplified case:

$$L_{C\_SDU,in} = 32 + 8 + 8 = 48\ \text{bytes}$$

**Step 2: bits per frame**

$$N_{wire} = 48 + 48 = 96\ \text{bytes} \Rightarrow B_{frame} = 768\ \text{bits}$$

**Step 3: load on a device link (per direction)**

$$U_{device} = \frac{768 / 0.004}{100 \times 10^6} = \frac{192{,}000}{100 \times 10^6} = 0.00192 \approx 0.19\%$$

**Step 4: load on the controller uplink (per direction)**

All 40 devices share this link.

$$U_{uplink} = \frac{40 \times 768 / 0.004}{1 \times 10^9} = \frac{7{,}680{,}000}{10^9} = 0.00768 \approx 0.77\%$$

This is far below any Netload Class limit, leaving nearly all bandwidth for acyclic and IT traffic.

#### Worked Example: Line Topology at Fast Update Time

Assumptions:

- 20 devices in a line, 100 Mbit/s links, $T_{update} = 1\ ms$
- Each device: 64 bytes of data per direction plus status bytes, giving $L_{C\_SDU} \approx 80$ bytes, so $N_{wire} = 128$ bytes, $B_{frame} = 1024$ bits

In a line, the link between the controller and the first device carries frames for all 20 devices (both toward and from the controller, but in separate directions).

$$U_{first\ link} = \frac{20 \times 1024 / 0.001}{100 \times 10^6} = \frac{20{,}480{,}000}{100 \times 10^6} = 0.2048 \approx 20.5\%$$

The link nearest the controller is always the most heavily loaded. The last link carries only one device's traffic, so load falls along the line.

---

### Netload Classes

PI defines **Netload Classes** that state how much load a device must tolerate, expressed as the maximum rate of cyclic frames and other traffic a device's interface can process without failing. They are declared in the GSDML file (`CertificationInfo@NetloadClass`) and verified during certification.

| Netload Class | Typical intended use |
| --- | --- |
| I | Legacy and lower-performance devices, lowest tolerated load |
| II | Intermediate load tolerance |
| III | Higher load tolerance, expected for conformance class B and above devices |

The exact numeric limits (for example, the tolerated number of frames per second of certain types) are defined in the PI *PROFINET Security/Netload* guidelines and test specifications, and should be read from the current PI documents [Unverified numeric values, consult the current PI specification]. The design consequence is that engineers must not exceed the netload class of the least tolerant device on a segment, for both cyclic and acyclic or broadcast traffic.

**Design implication:** a configured cyclic load that is comfortable on the wire can still overload a low-end device's processor, because the device must process every frame addressed to it and every broadcast or multicast it receives.

---

### Latency and Hop-Delay Estimation

For store-and-forward switching, each hop adds at least the frame transmission time plus the switch's internal forwarding delay.

$$T_{path} \approx \sum_{h=1}^{H}\left(t_{frame} + t_{switch,h} + t_{cable,h}\right)$$

where $H$ is the number of hops, $t_{switch,h}$ is the switch's bridge delay, and $t_{cable}$ is propagation delay (about 5 ns per meter in copper).

Example: 10 hops, $t_{frame} = 10\ \mu s$, $t_{switch} = 3\ \mu s$, and cable delay negligible:

$$T_{path} \approx 10 \times (10 + 3) = 130\ \mu s$$

This is small relative to a 1 ms update time, but becomes relevant with sub-millisecond cycles. **Frame delivery does not have to complete within one cycle** for RT_CLASS_1, but the jitter and worst-case delay accumulate and affect application timing. Actual bridge delay values are vendor-specific and appear in the device data, and PROFINET topology tools use them for the calculation [Inference, tool-specific].

#### Worst-Case Queuing

A cyclic frame can be delayed if a large non-real-time frame (up to about 1522 bytes with VLAN tag, roughly $121.8\ \mu s$ on 100 Mbit/s) has already started transmission on the egress port.

$$t_{block} = \frac{(1522 + 20) \times 8}{100 \times 10^6} \approx 123.4\ \mu s$$

Standard RT (RT_CLASS_1) has no way to preempt this, so the delay accumulates per hop in the worst case. IRT avoids it with a reserved time slot, and Frame Preemption or TSN mechanisms in newer profiles serve a similar purpose [Unverified for specific product support].

---

### Design Procedure

```mermaid
flowchart TD
    A[Collect requirements: device count, data sizes, required update times] --> B[Choose topology and segment layout]
    B --> C[Select send clock and per-device reduction ratios within GSDML limits]
    C --> D[Calculate frame sizes per IO CR]
    D --> E[Sum load per link and per direction]
    E --> F{Load within design limit and Netload Class?}
    F -- No --> G[Relax update times, split segments, upgrade uplinks]
    G --> C
    F -- Yes --> H[Check latency, hop count, MRP recovery]
    H --> I[Plan IP, names, VLANs, security zones]
    I --> J[Verify in engineering tool and on live network]
```

1. **Gather requirements.** List every IO Device, its data length per direction, and the shortest update time the process needs.
2. **Set the send clock.** Choose one that all devices support. A 1 ms send clock is common. Use 250 µs or 125 µs only if devices and controller support it.
3. **Choose reduction ratios.** Give fast processes short update times and slow processes long ones, to save bandwidth and controller CPU.
4. **Calculate load per link.** Sum the bit rates of all IO CR frames per direction, starting at the leaf devices and moving toward the controller.
5. **Apply a design limit.** Keep cyclic RT load well below the netload limit. A conservative planning value is 25 to 50 percent of link capacity for cyclic traffic [Unverified, project-specific guideline].
6. **Check controller limits.** Controllers have a maximum number of devices, IO CRs, and total IO data, which differ by model and firmware. Read them from the controller data sheet.
7. **Validate timing.** Confirm that each device's `MinDeviceInterval` is not violated and that the watchdog time accommodates worst-case jitter.
8. **Plan redundancy.** Configure MRP, verify recovery time against the process tolerance, and confirm that the ring does not exceed the MRP profile's supported node count.
9. **Plan addressing and segmentation.** Choose IP subnets, VLANs, and firewall or router boundaries. Cyclic RT is Layer 2 and does not cross routers.
10. **Commission and measure.** Use a tool (Wireshark with a mirror port, or a PROFINET diagnostic tool) to confirm the real load and check for retransmissions, alarms, or watchdog events.

---

### Python Load Calculator

The following example computes per-link cyclic load for a tree of devices. It is a planning aid using the simplified frame-size model above, and it does not replace the calculation of the engineering tool or a vendor's network planning software.

```python
#!/usr/bin/env python3
"""
PROFINET RT_CLASS_1 cyclic load estimator (simplified).
Model: one input frame and one output frame per device per update interval.
Usage: python pn_load.py
"""
from dataclasses import dataclass, field
from typing import Dict, List

OVERHEAD_BYTES = 48        # preamble, SFD, MACs, VLAN, EtherType, FrameID, APDU status, FCS, IFG
MIN_CSDU = 40
MAX_CSDU = 1440


@dataclass
class Device:
    name: str
    in_data: int            # bytes device -> controller (application data)
    out_data: int           # bytes controller -> device
    in_submods: int         # submodules providing input data
    out_submods: int        # submodules consuming output data
    update_s: float         # update time in seconds
    parent: str = "PLC"     # upstream node name


def csdu(provided_data: int, provided_n: int, consumed_n: int) -> int:
    length = provided_data + provided_n + consumed_n   # data + IOPS + IOCS
    length = max(MIN_CSDU, length)
    if length > MAX_CSDU:
        raise ValueError(f"C_SDU {length} exceeds {MAX_CSDU} bytes")
    return length


def frame_bits(c_sdu: int) -> int:
    return 8 * (OVERHEAD_BYTES + c_sdu)


def link_loads(devices: List[Device], link_rate: Dict[str, float]):
    """
    Returns {device_name: {"up": bits/s, "down": bits/s}} where each entry is the
    load on the link between the device and its parent, including all traffic of
    devices further downstream.
    up   = toward controller (device inputs)
    down = toward devices (controller outputs)
    """
    by_name = {d.name: d for d in devices}
    own = {}
    for d in devices:
        up_bits = frame_bits(csdu(d.in_data, d.in_submods, d.out_submods)) / d.update_s
        down_bits = frame_bits(csdu(d.out_data, d.out_submods, d.in_submods)) / d.update_s
        own[d.name] = (up_bits, down_bits)

    totals = {d.name: [own[d.name][0], own[d.name][1]] for d in devices}
    # Propagate downstream loads upstream, deepest devices first
    def depth(n):
        k = 0
        while by_name[n].parent in by_name:
            n = by_name[n].parent
            k += 1
        return k
    for d in sorted(devices, key=lambda x: depth(x.name), reverse=True):
        p = d.parent
        if p in totals:
            totals[p][0] += totals[d.name][0]
            totals[p][1] += totals[d.name][1]

    result = {}
    for name, (up, down) in totals.items():
        rate = link_rate.get(name, 100e6)
        result[name] = {"up_bps": up, "down_bps": down,
                        "up_util": up / rate, "down_util": down / rate}
    return result


if __name__ == "__main__":
    line = []
    prev = "PLC"
    for i in range(1, 21):
        name = f"D{i}"
        line.append(Device(name, in_data=64, out_data=64,
                           in_submods=4, out_submods=4,
                           update_s=0.001, parent=prev))
        prev = name

    loads = link_loads(line, link_rate={})
    for name in ("D1", "D10", "D20"):
        r = loads[name]
        print(f"{name}: up {r['up_util']*100:5.2f}%  down {r['down_util']*100:5.2f}%")
```

The script treats a line as a chain and accumulates traffic toward the controller, so the link nearest the controller (`D1`) shows the highest load. Adjust `link_rate` per device to model gigabit uplinks. It does not model acyclic traffic, alarms, LLDP, or MRP test frames, so add a reserve for those.

---

### Non-Cyclic Traffic Budget

Cyclic RT load is only part of the picture. Reserve capacity for:

| Traffic | Nature | Design note |
| --- | --- | --- |
| Alarms | Event-driven, usually rare | Alarm bursts (for example after a cable break on a large line) can be significant |
| Acyclic record data (RPC) | Engineering, diagnosis, I&M reads | Large parameter downloads use UDP/IP and can be heavy at startup |
| LLDP | Periodic, per port, small frames | Typically about once per few seconds per port |
| DCP | Discovery bursts, multicast | Scanning tools can generate broadcast storms on large networks |
| MRP test frames | Periodic ring monitoring | Frequency depends on the MRP profile |
| SNMP | Polling by network management | Polling interval and count affect device CPU |
| Standard IT | HMI, web, historian, OPC UA | Segment or rate-limit |

**Startup storm.** After a power failure, many devices boot together. All ARs establish simultaneously and each involves several RPC exchanges plus parameter writes. Design the startup capacity of the controller and the network (and use Fast Start-Up features where available) so that a full-plant restart completes in an acceptable time.

---

### Redundancy Design

#### MRP (Media Redundancy Protocol)

- One **Media Redundancy Manager (MRM)** blocks one ring port during normal operation, so no loop exists. If a link breaks, the manager unblocks the port.
- Recovery time depends on the configured profile (for example 500 ms, 200 ms, 30 ms, 10 ms) and the ring size [Unverified exact values per profile, check IEC 62439-2 and vendor data].
- A recovery time longer than $T_{watchdog}$ causes AR aborts. Therefore choose a watchdog time (data hold factor) that spans the recovery time, or select a faster MRP profile.

$$T_{watchdog} = DataHoldFactor \times T_{update} > T_{MRP\ recovery}$$

- Ring load: after a break, all traffic flows the other way around the ring, so each link must be able to carry the full ring traffic.

#### Other Redundancy Concepts

| Concept | Purpose |
| --- | --- |
| System Redundancy S2 | One device has ARs with two controllers, one active |
| System Redundancy R1 | Device connected to redundant controllers through two network paths |
| System Redundancy R2 | Redundant devices with redundant network paths |
| Parallel Redundancy Protocol (PRP) / HSR | Zero-time recovery using two independent networks or ring |
| RSTP | Spanning-tree redundancy for IT backbones (slower recovery, usually not for cyclic RT) |

---

### VLANs, Security and Segmentation

- **VLAN priority**: cyclic RT frames use VLAN tagging with priority (PCP) values. Managed switches must trust and honor these priorities with strict priority or weighted queuing.
- **Network segmentation**: separate IO networks from IT networks with routers, firewalls, or VLANs. Cyclic RT is Layer 2 and remains inside its broadcast domain.
- **PROFINET Security**: PI defines security classes (Security Class 1, 2, 3) covering device hardening, authentication and integrity of engineering and acyclic communication, and network segmentation guidance [Unverified for the exact class content, consult the current PI security guideline].
- **Broadcast control**: DCP and other multicast/broadcast frames reach every node in the domain, so keep domains small enough that device netload class limits are respected.
- **Port security**: disable unused switch ports, and enable port security or 802.1X where the switch and policy support it.
- **IGMP snooping**: relevant when multicast is used by devices (for example some applications and PTCP). Behavior varies by switch.

---

### Managed vs. Unmanaged Switches

| Aspect | Unmanaged | Managed |
| --- | --- | --- |
| VLAN and priority handling | Limited or none | Full support |
| LLDP and SNMP | Often absent | Supported, needed for topology and diagnosis |
| MRP | Not supported | Supported as client or manager |
| PROFINET diagnostics | None | Integration with the controller (Network Component Diagnosis) |
| Suitability | Small, non-critical | Recommended for all production PROFINET networks |

Switches intended for PROFINET are usually PROFINET-conformant, exposing a GSDML file and reporting their state and port diagnostics to the controller.

---

### Verification and Measurement

1. **Engineering tool checks.** The controller's software calculates bandwidth utilization, send clock feasibility, and update time consistency.
2. **Wireshark.** Capture from a mirror port on the controller's uplink. Useful display filters: `pn_rt` for cyclic frames, `pn_dcp`, and `pn_io`. Check cycle counters for gaps and the data status for invalid data.
3. **Link utilization from switches.** SNMP counters (`ifInOctets`, `ifOutOctets`) or vendor tools give measured load per port.
4. **Diagnostic dashboards.** Watch for AR aborts, alarms, watchdog timeouts, and CRC error counters.
5. **Stress tests.** Generate background traffic and broadcast load and confirm that cyclic communication survives within the certified netload class.

#### Signs of an Overloaded or Poorly Designed Network

| Symptom | Possible cause |
| --- | --- |
| Intermittent AR aborts with watchdog error | Update time too short, congestion, MRP recovery longer than watchdog |
| Jitter on cyclic cycle counters | Large non-RT frames delaying RT on egress queues |
| Devices dropping out after scans | DCP or broadcast storm exceeding netload class |
| High CRC or alignment errors | Cabling, connector, or EMC issues |
| Slow startup | Too many simultaneous ARs, large parameter sets, slow devices |
| Controller CPU overload | Too many fast IO CRs for the controller's capacity |

---

### Design Checklist

- All devices' `MinDeviceInterval`, `SupportedRT_Classes`, and netload class are compatible with the chosen send clock and segment design.
- Per-link, per-direction cyclic load is below the chosen design limit, with the worst link (nearest the controller) checked explicitly.
- Uplinks between switches are sized for the sum of all downstream traffic.
- Line depths and hop counts are limited, and worst-case latency and jitter are acceptable.
- MRP ring recovery time is shorter than the watchdog time of every device in the ring.
- All ports are configured full duplex, and cable lengths and types conform to the physical layer limits.
- VLAN priorities are honored by every switch in the path.
- IO and IT traffic are segmented, and security measures are applied according to the site's policy.
- Controller limits (devices, IO CRs, total data, cycle times) are verified from current data sheets.
- The network has been measured after commissioning and documented.

---

### Conclusion

PROFINET network design balances topology, timing and bandwidth. The load calculation reduces to counting cyclic frames, converting each into bits on the wire using the fixed overhead and the payload length, dividing by the update time, and summing per link and per direction. The heaviest loaded link is normally the one nearest the controller. Beyond raw bandwidth, a robust design also respects device netload classes, keeps latency and jitter within application tolerance, matches MRP recovery to watchdog times, segments traffic, and is verified by measurement on the running network.

**Related Topics**

- PROFINET Real-Time Classes (RT_CLASS_1, RT_CLASS_3, UDP) and IRT Scheduling
- Media Redundancy Protocol (MRP) Configuration and Recovery Times
- PROFINET Conformance Classes and Netload Class Certification
- Time-Sensitive Networking (TSN) and PROFINET over TSN
- Network Component Diagnosis and SNMP for PROFINET
- PROFINET Security Classes and Zone/Conduit Segmentation
- Fast Start-Up and Prioritized Startup
- Wireshark and Diagnostic Tools for PROFINET Traffic Analysis
- Cabling, Connectors and Installation Guidelines for PROFINET
- System Redundancy (S2, R1, R2) and PRP/HSR