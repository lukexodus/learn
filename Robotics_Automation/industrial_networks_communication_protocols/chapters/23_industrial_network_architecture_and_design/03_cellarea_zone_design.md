## Cell/Area Zone Design


### Overview

The **Cell/Area Zone** is the network domain that carries real-time control traffic between supervisory systems, controllers, and field devices in an industrial plant. It maps to Purdue Model Levels 0 to 2:

- **Level 0 (Process):** sensors, actuators, drives, valves, and remote I/O.
- **Level 1 (Basic Control):** PLCs, DCS controllers, RTUs, and safety logic solvers.
- **Level 2 (Area Supervisory Control):** HMIs, SCADA clients, and alarm servers.

The term comes from vendor reference architectures such as the Cisco/Rockwell Converged Plantwide Ethernet (CPwE) design guides. In those guides the Manufacturing Zone contains the Site Operations level (Level 3) and one or more Cell/Area Zones. The Industrial DMZ (Level 3.5) is the mediated boundary between enterprise IT and the manufacturing zone. A Cell/Area Zone is typically one machine, production line, process unit, or functional area.

**Terminology note:** A CPwE "Cell/Area Zone" is a network design construct. An ISA/IEC 62443 "zone" is a group of assets with common security requirements. A Cell/Area Zone often maps to one IEC 62443 zone, but it may contain several (for example, a separate zone for a safety system) or share one with other cells.

**Key Points**

- Design for determinism first: cyclic I/O traffic (EtherNet/IP implicit messaging, PROFINET RT, Modbus polling) has tight timing and availability requirements.
- Keep the Layer 2 domain small and well bounded. Route or filter at the cell boundary.
- Choose the topology and redundancy protocol from the application's tolerance for interruption, not from preference. Recovery time must be shorter than the I/O connection timeout.
- Multicast control (IGMP snooping plus a querier) is mandatory for multicast-based I/O.
- Apply QoS consistently end to end, and keep non-control traffic (video, bulk transfers, IT services) off the control VLAN.
- Secure the cell: hardened access ports, unused ports disabled, a controlled boundary to Level 3, and a defined conduit for every external path.
- Design the physical layer for the plant environment: temperature, vibration, EMI, ingress protection, and DIN-rail or panel mounting.
- Validate by fault injection (pull a ring link, power-cycle a switch), not only by inspecting configuration.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img" aria-labelledby="cell-title">
<title id="cell-title">Cell/Area Zone Reference Topology (svg_diagram)</title>
<rect width="760" height="420" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Cell/Area Zone Reference Topology (svg_diagram)</text>
<rect x="40" y="42" width="680" height="40" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="380" y="67" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Level 3: Site Operations and Control (historian, engineering servers)</text>
<line x1="295" y1="82" x2="295" y2="100" stroke="#111111" stroke-width="2" />
<line x1="465" y1="82" x2="465" y2="100" stroke="#111111" stroke-width="2" />
<rect x="230" y="100" width="130" height="34" rx="4" fill="#dbeafe" stroke="#1e40af" />
<text x="295" y="121" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Distribution Switch A</text>
<rect x="400" y="100" width="130" height="34" rx="4" fill="#dbeafe" stroke="#1e40af" />
<text x="465" y="121" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Distribution Switch B</text>
<line x1="360" y1="117" x2="400" y2="117" stroke="#111111" stroke-width="2" />
<rect x="40" y="156" width="680" height="250" rx="8" fill="#f0fdf4" stroke="#166534" stroke-dasharray="6,4" />
<text x="56" y="176" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Cell/Area Zone (Levels 0-2)</text>
<rect x="60" y="190" width="330" height="200" rx="6" fill="#ffffff" stroke="#166534" />
<text x="72" y="210" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Cell A: Ring (DLR)</text>
<ellipse cx="225" cy="295" rx="105" ry="55" fill="none" stroke="#92400e" stroke-width="2" />
<rect x="180" y="226" width="90" height="28" rx="4" fill="#fde68a" stroke="#92400e" />
<text x="225" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ring Switch</text>
<rect x="80" y="281" width="80" height="28" rx="4" fill="#dbeafe" stroke="#1e40af" />
<text x="120" y="299" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC</text>
<rect x="290" y="281" width="80" height="28" rx="4" fill="#dbeafe" stroke="#1e40af" />
<text x="330" y="299" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Drive</text>
<rect x="180" y="336" width="90" height="28" rx="4" fill="#dbeafe" stroke="#1e40af" />
<text x="225" y="354" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Remote I/O</text>
<line x1="225" y1="226" x2="295" y2="134" stroke="#111111" stroke-width="2" />
<rect x="410" y="190" width="290" height="200" rx="6" fill="#ffffff" stroke="#166534" />
<text x="426" y="210" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Cell B: Star</text>
<rect x="510" y="231" width="90" height="28" rx="4" fill="#fde68a" stroke="#92400e" />
<text x="555" y="249" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Access Switch</text>
<rect x="430" y="320" width="75" height="28" rx="4" fill="#dbeafe" stroke="#1e40af" />
<text x="467" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC</text>
<rect x="517" y="320" width="75" height="28" rx="4" fill="#dbeafe" stroke="#1e40af" />
<text x="555" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">HMI</text>
<rect x="605" y="320" width="75" height="28" rx="4" fill="#dbeafe" stroke="#1e40af" />
<text x="642" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Vision</text>
<line x1="555" y1="259" x2="467" y2="320" stroke="#111111" stroke-width="2" />
<line x1="555" y1="259" x2="555" y2="320" stroke="#111111" stroke-width="2" />
<line x1="555" y1="259" x2="642" y2="320" stroke="#111111" stroke-width="2" />
<line x1="555" y1="231" x2="465" y2="134" stroke="#111111" stroke-width="2" />
</svg>

#### Functional Layers Within a Cell/Area Zone

| Layer | Typical Devices | Role |
| --- | --- | --- |
| Distribution / aggregation (Level 3 boundary) | Layer 3 switches, redundant pair | Inter-VLAN routing, uplink aggregation, policy enforcement, ring or star head-end |
| Access / cell switching (Levels 1-2) | DIN-rail industrial Ethernet switches, embedded-switch devices | Connects controllers, HMIs, I/O, drives, and cameras |
| Device level (Level 0-1) | PLCs, remote I/O, drives, IO-Link masters, safety devices | Real-time I/O exchange and control |
| Boundary protection (optional per cell) | Industrial firewall, or router with ACLs and NAT | Zone and conduit enforcement, OEM skid isolation |

Level 0 sensors and actuators frequently use non-Ethernet interfaces (discrete wiring, 4-20 mA, HART, IO-Link). Ethernet reaches Level 0 through remote I/O blocks, IO-Link masters, and Ethernet-enabled devices.

### Zone Sizing and Segmentation

#### Defining the Cell/Area Boundary

Typical grounds for making a boundary:

- **Process or machine boundary:** one machine, skid, or line that can run independently.
- **Failure-domain isolation:** a fault or broadcast storm in one cell should not stop others.
- **Ownership:** different OEM suppliers, integrators, or maintenance groups.
- **Security level:** safety systems and critical loops may need a stricter target than the surrounding cells.
- **Traffic profile:** isolating high-bandwidth devices (vision, video) from deterministic I/O.
- **Physical location:** a panel, a building, or a remote skid.

**Layer 2 domain sizing:** Keep each control VLAN to a manageable size. A common practice is a /24 or smaller subnet (about 250 hosts or fewer), with fewer devices where I/O update rates are aggressive. [Inference] Practical per-VLAN limits depend on controller connection counts, multicast group counts, and switch hardware tables, so confirm them with vendor sizing guides.

#### VLAN Segmentation

| VLAN | Name | Example Subnet | Purpose |
| --- | --- | --- | --- |
| 101 | CELL1-CTRL | 10.30.101.0/24 | PLCs, I/O, drives, HMIs (cyclic and explicit traffic) |
| 102 | CELL1-VISION | 10.30.102.0/24 | Cameras and high-bandwidth devices |
| 110 | CELL1-MGMT | 10.30.110.0/26 | Switch management, out-of-band tools |
| 999 | PARKING | none | Unused ports and unused native VLAN, with no routing |

Segment by traffic class and consequence of failure, not by device type alone. Use VLANs as the implementation. The zone itself is defined by the security requirements.

### Topology Options

| Topology | Description | Advantages | Limitations | Typical Use |
| --- | --- | --- | --- | --- |
| Star | Each device connects to a central switch | Simple, easy fault isolation, flexible | Switch is a single point of failure, more cabling | Panels, small cells |
| Linear / daisy chain | Devices with embedded switches in series | Minimal cabling | A break isolates downstream devices, hop-count latency | Conveyors, long machines |
| Ring | Devices or switches in a closed loop, one path blocked or supervised | Single-fault tolerance with little cabling | Recovery time is protocol-dependent, node limits apply | Production lines, packaging, material handling |
| Redundant star | Dual uplinks to two distribution switches | Fast failover, no single uplink failure | More switches and ports | Critical cells |
| Trunk and drop | Backbone with short spurs | Fits long or linear plants | Spurs are unprotected | Plant-wide aggregation |
| Parallel (PRP) | Two independent LANs, frames duplicated | Zero recovery time | Cost, devices must be dual-attached | Highest-availability applications |

```mermaid
flowchart TD
    A["Define cell availability and timing requirements"] --> B{"Must a single failure leave I/O uninterrupted?"}
    B -- "No" --> C["Star or linear topology"]
    B -- "Yes" --> D{"Is zero recovery time required?"}
    D -- "Yes" --> E["PRP or HSR"]
    D -- "No" --> F{"Do devices support an embedded ring protocol?"}
    F -- "Yes, DLR or MRP" --> G["Device-level ring"]
    F -- "No" --> H["Switch ring using REP, RSTP/MSTP, or Flex Links"]
    C --> I["Validate recovery time against I/O timeout"]
    E --> I
    G --> I
    H --> I
```

### Redundancy Protocols

| Protocol | Standard / Origin | Topology | Recovery Behavior |
| --- | --- | --- | --- |
| DLR (Device Level Ring) | ODVA, for EtherNet/IP | Ring of embedded-switch devices with a ring supervisor | Typically low milliseconds; a commonly cited limit is 50 nodes per ring (confirm with the device vendor) |
| MRP (Media Redundancy Protocol) | IEC 62439-2, common with PROFINET | Ring with a media redundancy manager | Configurable recovery profiles (for example 500, 200, 30, 10 ms); supported node count depends on the profile |
| PRP (Parallel Redundancy Protocol) | IEC 62439-3 | Two independent LANs | Zero recovery time |
| HSR (High-availability Seamless Redundancy) | IEC 62439-3 | Ring with frame duplication in both directions | Zero recovery time |
| REP (Resilient Ethernet Protocol) | Cisco, proprietary | Switch rings and segments | Typically tens of milliseconds, platform-dependent |
| Flex Links | Cisco, proprietary | Active/standby uplink pair | Typically tens of milliseconds, platform-dependent |
| RSTP / MSTP | IEEE 802.1D / 802.1Q | Any meshed topology | Hundreds of milliseconds to seconds, topology-dependent |

Behavior varies by vendor, firmware, and topology. Always test recovery on the actual hardware.

#### Recovery vs. I/O Timeout

An EtherNet/IP I/O connection faults when it receives no packet within the connection timeout. With a Requested Packet Interval (RPI) and a timeout multiplier $k$ (commonly 4 by default, configurable in powers of two):

$$t_{timeout} = k \cdot \text{RPI}$$

For uninterrupted I/O the network recovery time, including margin, must satisfy:

$$t_{rec} + t_{margin} < k \cdot \text{RPI}$$

For an RPI of 2 ms and $k = 4$, $t_{timeout} = 8$ ms. A DLR ring with low-millisecond recovery can meet this budget, but an RSTP network recovering in seconds cannot. [Inference] Whether a specific recovery event stays within the budget depends on where the fault occurs, the ring size, and device behavior, so verify with fault testing.

### Layer 2 and Layer 3 Design

- **Layer 2 within the cell:** Cyclic I/O between a controller and its devices stays in one Layer 2 domain and one VLAN where possible. PROFINET RT and DCP are Layer 2 protocols (Ethertype 0x8892) and cannot be routed.
- **Layer 3 at the boundary:** Route between the cell and Level 3 at the distribution layer (or an industrial firewall). This limits broadcast and multicast propagation and gives a place to apply ACLs.
- **Multicast TTL:** Some EtherNet/IP devices default to a multicast TTL of 1, so multicast I/O does not cross a router. If I/O must cross Layer 3 (for example a controller in one cell consuming from another), the TTL must be raised and multicast routing configured. Confirm each device's default.
- **OEM and skid integration:** Machine builders often deliver skids with a fixed internal IP scheme. A 1:1 NAT (or an isolating router) at the skid boundary maps internal addresses to unique plant addresses without modifying the machine's program.
- **Addressing methods:** Use DHCP reservations, BOOTP, or static addressing for controllers and I/O. PROFINET devices are named and addressed through DCP, and replacement-device procedures should be defined before commissioning.

### Multicast Control

EtherNet/IP implicit (I/O) messaging commonly uses UDP port 2222 and typically multicast for produced data, while explicit messaging uses TCP or UDP port 44818. Without multicast control, switches flood multicast frames to every port in the VLAN.

- Enable **IGMP snooping** so multicast frames reach only subscribed ports.
- Configure an **IGMP querier** on the VLAN (typically at the distribution switch, or on one access switch if the cell has no Layer 3 device). Without a querier, snooping entries time out and I/O may drop intermittently.
- For high-redundancy designs use more than one querier-capable device, with deterministic election.
- Do not apply aggressive multicast storm control on VLANs carrying multicast I/O, because legitimate I/O traffic can be dropped.

### Quality of Service

CIP traffic can be marked by the devices themselves through the CIP QoS object. Typical default DSCP values are:

| Traffic Class | Default DSCP |
| --- | --- |
| PTP event messages (CIP Sync) | 59 |
| PTP general messages | 47 |
| Urgent I/O | 55 |
| Scheduled I/O | 47 |
| High-priority I/O | 43 |
| Low-priority I/O | 31 |
| Explicit messaging | 27 |

Defaults can be changed per device, so verify values against the device documentation. The common design is to trust DSCP markings from known control devices at the access port, map DSCP to egress queues with a priority queue for time-critical traffic, and remark or ignore markings from untrusted ports. Queue-mapping details are platform-specific.

### Time Synchronization

Motion control, sequence-of-events recording, and coordinated drives require a shared time reference. IEEE 1588 PTPv2 is the common mechanism (used by CIP Sync, and by PROFINET IRT through its own synchronization).

- Use **boundary clocks** or **transparent clocks** on switches in the cell so switching delay does not corrupt time accuracy.
- Place the grandmaster clock deliberately, with a redundant backup clock.
- Mark PTP traffic with the highest-priority QoS class.
- Achievable accuracy depends on hardware timestamping support in every hop.

### Bandwidth and Latency Analysis

#### Stream Bandwidth

For a cyclic stream with payload $P$ bytes, protocol header overhead $H$ bytes (Ethernet, IP, UDP, and CIP I/O encapsulation including FCS), and update interval RPI (seconds), the on-wire rate is

$$B = \frac{8 \cdot \left(\max(64,\ H + P) + 20\right)}{\text{RPI}} \ \text{bits/s}$$

where 64 is the minimum Ethernet frame size and 20 bytes accounts for the preamble (8) and inter-frame gap (12). For this analysis $H = 14 + 20 + 8 + 18 + 4 = 64$ bytes, where the CIP I/O portion (18 bytes) is an approximation that varies with connection type.

#### Oversubscription

$$\text{OSR} = \frac{\sum_{i} R_{edge,i}}{R_{uplink}}$$

For 24 access ports at 100 Mbps feeding a 1 Gbps uplink, $\text{OSR} = 2.4{:}1$. Control networks have low average utilization, so a high ratio is often acceptable, but multicast flooding or a video device can change that quickly.

#### Per-Hop Latency

$$t_{hop} = \frac{8S}{R} + t_{fwd} + t_{q}$$

where $S$ is the frame size in bytes, $R$ the link rate, $t_{fwd}$ the switch forwarding delay, and $t_q$ the queuing delay. In the worst case without frame preemption, $t_q$ is one maximum-size lower-priority frame already in transmission: $8 \cdot 1500 / 10^8 = 120\ \mu s$ at 100 Mbps.

**Example**

A 128-byte frame traverses 10 store-and-forward hops at 100 Mbps, assuming an illustrative $t_{fwd}$ of 5 µs per hop and worst-case queuing behind one 1,500-byte frame:

- Serialization: $8 \cdot 128 / 10^8 = 10.24\ \mu s$
- Per-hop total: $10.24 + 5 + 120 = 135.24\ \mu s$
- Ten hops: $10 \times 135.24 = 1{,}352.4\ \mu s \approx 1.35$ ms

For a 2 ms RPI this consumes a large share of the cycle, which is why time-critical loops are kept to few hops and why strict-priority queuing and, where supported, IEEE 802.1Qbu frame preemption matter. The 5 µs forwarding delay is an assumption; actual values are device-specific.

#### Availability of Redundant Paths

For two parallel paths each with availability $a$:

$$A_{par} = 1 - (1 - a)^2$$

For $a = 0.999$, $A_{par} = 0.999999$. [Inference] This assumes independent failures. Shared power, a common firmware defect, or a single misconfiguration reduces the real benefit.

#### Load Calculation Script

```python
OVERHEAD_BYTES = 14 + 20 + 8 + 18 + 4   # Ethernet + IP + UDP + CIP I/O (approx.) + FCS
WIRE_EXTRA = 20                          # preamble 8 + inter-frame gap 12
MIN_FRAME = 64

def wire_bits(payload):
    frame = max(MIN_FRAME, OVERHEAD_BYTES + payload)
    return (frame + WIRE_EXTRA) * 8

# name, device count, input bytes (device->controller), output bytes (controller->device), RPI in ms
groups = [
    ("Remote I/O blocks", 24, 32, 16, 10),
    ("Drives",             6, 20, 20,  5),
    ("Servo axes",         4, 48, 48,  2),
]

total_in = total_out = 0.0
for name, count, in_bytes, out_bytes, rpi_ms in groups:
    pps = 1000.0 / rpi_ms
    in_bps = count * pps * wire_bits(in_bytes)
    out_bps = count * pps * wire_bits(out_bytes)
    total_in += in_bps
    total_out += out_bps
    print(f"{name}: in={in_bps/1e6:.3f} Mbps, out={out_bps/1e6:.3f} Mbps")

total = total_in + total_out
print(f"Total: {total/1e6:.3f} Mbps ({total_in/1e6:.3f} in, {total_out/1e6:.3f} out)")
print(f"100 Mbps edge/uplink utilization: {total/100e6*100:.1f}%")
print(f"1 Gbps uplink utilization: {total/1e9*100:.1f}%")
print(f"Multicast flooding per edge port without IGMP snooping: "
      f"{total_in/1e6:.3f} Mbps ({total_in/100e6*100:.1f}% of 100 Mbps)")
```

**Output**

```text
Remote I/O blocks: in=2.227 Mbps, out=1.920 Mbps
Drives: in=0.998 Mbps, out=0.998 Mbps
Servo axes: in=2.112 Mbps, out=2.112 Mbps
Total: 10.368 Mbps (5.338 in, 5.030 out)
100 Mbps edge/uplink utilization: 10.4%
1 Gbps uplink utilization: 1.0%
Multicast flooding per edge port without IGMP snooping: 5.338 Mbps (5.3% of 100 Mbps)
```

The cell's aggregate I/O load is modest on a gigabit uplink. The last line shows the practical cost of missing IGMP snooping. Every edge port, including those serving low-speed devices, receives the full multicast input load.

### Access Switch Configuration Example

The following is a Cisco IOS-style illustration. Command names, defaults, and supported options vary by platform and software release, so adapt it to the actual switch family.

```text
vlan 101
 name CELL1-CTRL
vlan 110
 name CELL1-MGMT
vlan 999
 name PARKING
!
ip igmp snooping
ip igmp snooping vlan 101
!
spanning-tree mode rapid-pvst
!
interface GigabitEthernet1/1
 description UPLINK-TO-DIST-A
 switchport mode trunk
 switchport trunk native vlan 999
 switchport trunk allowed vlan 101,110
!
interface FastEthernet1/5
 description CELL1-PLC
 switchport mode access
 switchport access vlan 101
 spanning-tree portfast
 spanning-tree bpduguard enable
 storm-control broadcast level 5.00
 switchport port-security
 switchport port-security maximum 1
 switchport port-security violation restrict
!
interface range FastEthernet1/10 - 24
 description UNUSED
 switchport access vlan 999
 shutdown
```

- Edge ports use PortFast and BPDU guard so a connected device cannot disturb spanning tree.
- Port security with a single MAC can make device replacement slower, because the new device's MAC must be allowed. Decide the replacement procedure in advance.
- Unused ports are placed in a parking VLAN and shut down.

### Security Within the Cell

| Control | Purpose | Notes |
| --- | --- | --- |
| Boundary firewall or ACL at the distribution layer | Enforce the conduit between Level 3 and the cell | Allow-list by source, destination, and service |
| Unused port shutdown and parking VLAN | Reduce unauthorized access | Document exceptions |
| Port security or 802.1X/MAB | Limit device attachment | Weigh against replacement workflow and legacy devices that lack 802.1X |
| DHCP snooping and Dynamic ARP Inspection | Reduce spoofing | Only where DHCP is used and devices behave predictably |
| BPDU guard and root guard | Protect spanning tree | Apply at edge and uplink ports |
| Management plane hardening | Secure switch administration | Dedicated management VLAN, authenticated and encrypted protocols, role-based access |
| Protocol security | Authenticate and protect control traffic | CIP Security, OPC UA security modes; capability depends on the devices |
| Removable media and serial paths | Close non-Ethernet routes | USB, serial programming ports, and wireless are conduits too |

Typical cell boundary conduits:

| Flow | Protocol / Port (illustrative) | Direction |
| --- | --- | --- |
| Supervisory data to Level 3 | OPC UA (TCP 4840) | Cell to Level 3, initiated from the cell where possible |
| Engineering access | Vendor engineering protocol, or RDP via a jump host | Brokered through the Industrial DMZ |
| Controller-to-controller exchange | EtherNet/IP (UDP 2222, TCP/UDP 44818) | Between cells through a routed, filtered path |
| Legacy device polling | Modbus TCP (TCP 502), S7comm (TCP 102) | Restrict to specific controllers and function codes where DPI supports it |

**Safety systems:** Safety traffic (CIP Safety, PROFIsafe) typically uses a black-channel design over standard Ethernet, so the network does not need to be safety-rated. Security still matters. A safety instrumented system is commonly placed in a dedicated IEC 62443 zone with a stricter target and a tightly restricted conduit to the basic control zone.

### Reference Design: Packaging Line

```mermaid
flowchart TB
    subgraph L3["Level 3: Distribution"]
        DSA["Distribution Switch A"]
        DSB["Distribution Switch B"]
    end
    subgraph LINE["Cell/Area Zone: Packaging Line"]
        AS1["Access Switch 1 (ring member)"]
        AS2["Access Switch 2 (ring member)"]
        AS3["Access Switch 3 (ring member)"]
        PLC["Line PLC"]
        HMI["Line HMI"]
        IO1["Remote I/O Rack"]
        DRV["Drive Group"]
    end
    DSA --- AS1
    DSB --- AS3
    AS1 --- AS2
    AS2 --- AS3
    AS1 --- PLC
    AS1 --- HMI
    AS2 --- IO1
    AS3 --- DRV
```

**Example**

| Parameter | Design Choice |
| --- | --- |
| Topology | Switch ring with redundant uplinks to a distribution pair |
| Redundancy protocol | Ring protocol supported by the switches (for example REP), tested against the I/O timeout |
| VLANs | CTRL (101), VISION (102), MGMT (110), PARKING (999) |
| Multicast | IGMP snooping on all switches, querier on the distribution layer |
| QoS | Trust DSCP from control devices, strict-priority queue for time-critical traffic |
| Time sync | PTP with transparent clocks on ring switches, redundant grandmaster |
| Boundary | Routed with ACLs at distribution, operations data brokered through the Industrial DMZ |
| Physical | DIN-rail industrial switches in a ventilated panel, fiber for inter-panel links, copper runs within 100 m |

### Physical Layer Design

- **Copper limits:** A 100BASE-TX or 1000BASE-T channel is limited to 100 m. Use industrial-rated Cat5e/Cat6 cable with appropriate shielding and strain relief.
- **Fiber:** Use for inter-building links, long runs, electrically noisy areas, and ground-potential differences between panels.
- **Connectors:** M12 (D-coded for 100 Mbps, X-coded for gigabit) in washdown or vibration-prone areas, RJ45 inside panels.
- **Environmental:** Select switches for the temperature range, vibration, humidity, and ingress-protection (IP) rating of the installation.
- **EMI and grounding:** Separate network cable from power and drive cables, follow shielding and bonding practices, and avoid ground loops.
- **Power:** Redundant DC power inputs and, where used, PoE budgeting for cameras and access points.
- **Documentation:** Label cables and ports, keep as-built drawings, and record the ring order.

### Wireless and Mobile Devices

Wireless links serve AGVs, mobile HMIs, and tools. Treat each wireless network as its own zone with its own VLAN, and treat the radio link as an untrusted conduit unless it is protected end to end. Deterministic cyclic I/O over Wi-Fi is generally avoided, and roaming behavior should be validated before deployment.

### Commissioning and Validation

1. **Baseline:** Capture the device inventory and communication matrix, and confirm every flow is intended.
2. **Configuration audit:** Verify VLANs, trunks, IGMP querier election, QoS trust boundaries, and port states.
3. **Ring fault test:** Disconnect each ring link and power-cycle each ring switch while recording I/O connection status and recovery time.
4. **Multicast test:** Confirm multicast group membership appears only on intended ports.
5. **Load test:** Measure utilization and queue drops under peak conditions, including bursts from non-control traffic.
6. **Security test:** Attempt unauthorized connections and verify the allow-list blocks them and logs the attempt.
7. **Documentation:** Record as-built configurations, test results, and the recovery and replacement procedures.

### Troubleshooting Guide

| Symptom | Likely Cause | What to Check |
| --- | --- | --- |
| I/O connections fault after a link or switch failure | Recovery time exceeds the connection timeout | Ring protocol timers, RPI and timeout multiplier, failover test results |
| Intermittent I/O loss after a period of stable operation | IGMP snooping entries aging out (no querier) | Querier presence and election, snooping table |
| High controller CPU or sluggish ports | Multicast flooding or a broadcast storm | IGMP snooping state, storm indicators, loops |
| Device unreachable after replacement | Port security, DHCP lease, or DCP name mismatch | Port-security table, address assignment, device name |
| Ring does not converge | Wrong supervisor configuration, mixed protocols | Ring state on every node, supervisor count |
| Multicast I/O fails across the router | Multicast TTL of 1, no multicast routing | Device TTL setting, multicast routing |
| Periodic latency spikes | Large bulk transfers competing with control traffic | QoS marking and queue statistics, VLAN placement |

Useful tools: switch counters (errors, drops, discards), SPAN or TAP captures analyzed in Wireshark with the relevant industrial dissectors, and passive OT-aware network monitoring.

### Common Pitfalls

- Choosing RSTP for a cell whose I/O timeout is shorter than the convergence time.
- Mixing high-bandwidth video with deterministic I/O in the same VLAN.
- Omitting the IGMP querier, or having conflicting queriers.
- Making the Layer 2 domain very large and spanning several machines.
- Treating a VLAN as a security zone without defining security requirements or a controlled conduit.
- Adding unmanaged switches that bypass monitoring, QoS, and ring protocols.
- Oversizing a ring beyond the protocol's supported node count.
- Leaving programming ports, USB, and wireless interfaces outside the security design.
- Configuring ring protocols from different vendors on the same ring without an interoperability test.
- Skipping fault-injection testing and relying on configuration review alone.

### Modern Adaptations

- **Time-Sensitive Networking (TSN):** IEEE 802.1 TSN standards (for example 802.1AS time sync, 802.1Qbv scheduled traffic, and 802.1Qbu/802.3br preemption) aim to carry deterministic and standard traffic on one network. Adoption in field devices is still developing, and support varies by vendor.
- **Single-pair Ethernet and Ethernet-APL:** These push Ethernet toward the field level and change Level 0 connectivity design.
- **Edge computing and virtualization:** Virtualized controllers and edge platforms place Level 1 to 3 functions on shared hardware, so zone boundaries may fall inside a host and require hypervisor-level segmentation.
- **Cloud and IIoT connectivity:** Outbound-only brokered paths through the Industrial DMZ are preferred over direct device-to-cloud links from the cell.
- **Software-defined and zero trust approaches:** Micro-segmentation and continuous verification can be layered onto cell zones, although determinism and device capability limit what can be applied inline.

### Standards and References

- ISA/IEC 62443-3-2 (security risk assessment and zone/conduit partitioning) and 62443-3-3 (system security requirements)
- ISA-95 / IEC 62264 (enterprise-control system integration)
- ODVA EtherNet/IP and CIP specifications (including DLR, CIP QoS, CIP Sync, CIP Security)
- IEC 61158 / IEC 61784 (fieldbus and real-time Ethernet profiles, including PROFINET)
- IEC 62439-2 (MRP) and IEC 62439-3 (PRP and HSR)
- IEEE 1588 (PTP) and IEEE 802.1 TSN standards
- NIST SP 800-82 Rev. 3, *Guide to Operational Technology (OT) Security*
- Cisco/Rockwell Converged Plantwide Ethernet (CPwE) design and implementation guides

**Conclusion**

Cell/Area Zone design is the discipline of building a small, predictable, and well-bounded network for real-time control. The central decisions are the boundary of the cell, the topology and redundancy protocol that meet the availability requirement within the I/O timeout, multicast and QoS behavior that keep control traffic deterministic, and a security design with an explicit conduit for every path in or out. Quantitative checks such as bandwidth, hop latency, and recovery against timeout turn these decisions from preferences into verifiable engineering. Fault-injection testing during commissioning confirms the design behaves as intended.

**Related Topics**

- Industrial DMZ and Level 3 site operations network design
- Device Level Ring, MRP, PRP, and HSR in depth
- EtherNet/IP and CIP multicast, QoS, and connection management
- PROFINET network design (RT, IRT, MRP, topology and addressing)
- Industrial firewalls and protocol-aware deep packet inspection
- IEC 62443 zones, conduits, and Security Levels for control networks
- IEEE 1588 PTP and time synchronization design
- TSN and converged deterministic networks
- Industrial wireless design for mobile equipment
- OT network monitoring and anomaly detection
- Commissioning, testing, and documentation of industrial networks