## Discrete Manufacturing and Assembly Lines


Discrete manufacturing produces distinct, countable items such as vehicles, electronics, appliances, machinery and packaged goods. Its production lines are built from stations, conveyors, robots, tools and inspection systems that must be coordinated within a fixed takt time. This reference covers how those requirements shape network architecture, protocol selection, subsystem integration, safety, security and commissioning, and includes reference architectures and calculations.

### Domain Characteristics

#### Discrete vs. Process Environments

In discrete manufacturing, work is organized around units. Each unit moves through stations, and each station performs a bounded operation (fasten, weld, place, inspect, pack). Process industries instead handle continuous or batch flows of material, and their networks emphasize analog measurement, hazardous areas and long loop times. Discrete lines place more weight on:

- Fast digital I/O and synchronized motion.
- Robot and tool integration.
- Machine vision and identification.
- Per-unit traceability.
- Frequent changeovers between product variants.

#### Production Metrics That Drive Network Requirements

Takt time is the pace at which units must be completed to meet demand:

$$T_{takt} = \frac{T_{available}}{D}$$

where $T_{available}$ is the productive time in a period and $D$ is the demand in units. Every station's cycle time must satisfy $T_{cycle} \le T_{takt}$. For 7.5 hours of productive time and demand of 450 units per shift, $T_{takt} = 27000 / 450 = 60$ s.

Overall equipment effectiveness (OEE) combines availability, performance and quality:

$$OEE = A \times P \times Q$$

Networks mainly influence availability, because mean time to repair (MTTR) depends on diagnostics, device replacement procedures and ring recovery behavior:

$$A = \frac{MTBF}{MTBF + MTTR}$$

With an MTBF of 40 h, cutting MTTR from 30 min to 10 min raises availability from about 98.77% to 99.59%, which is why diagnostic quality is a design requirement rather than a convenience.

#### Timing Tiers

| Tier | Typical functions | Typical update time | Typical technologies |
| --- | --- | --- | --- |
| Motion synchronization | Multi-axis servo, electronic cams, camera triggering | 31.25 µs to 1 ms, jitter on the order of 1 µs | EtherCAT distributed clocks, PROFINET IRT, CIP Motion, TSN |
| Machine control | PLC I/O, drives, valves | 1 to 10 ms | PROFINET RT, EtherNet/IP I/O, EtherCAT |
| Cell and line coordination | Station handshakes, interlocks, controller-to-controller | 10 to 100 ms | Produced/consumed tags, OPC UA, controller-to-controller services |
| Supervision | HMI, SCADA, alarms | 100 ms to seconds | OPC UA, vendor protocols |
| Manufacturing operations | MES, traceability, recipes, quality | Seconds to minutes | OPC UA, MQTT, REST, database interfaces |

These ranges are typical and vary by vendor, topology and configuration.

### Plant Network Architecture

#### Reference Model

The ISA-95 / Purdue model organizes plant systems into levels: Level 0 (sensors and actuators), Level 1 (controllers and drives), Level 2 (area supervisory systems), Level 3 (site operations such as MES), a Level 3.5 industrial demilitarized zone (IDMZ), and Levels 4 and 5 (enterprise). In discrete plants, the cell is the natural unit of design. IEC 62443 describes security in terms of zones (groups of assets with common requirements) and conduits (controlled communication paths between zones). A cell with its own controller therefore typically becomes a zone.

```mermaid
flowchart TB
    subgraph L4["Level 4-5 Enterprise"]
        ERP["ERP and Planning"]
    end
    DMZ["Level 3.5 IDMZ: firewalls, jump hosts, historian mirror"]
    subgraph L3["Level 3 Site Operations"]
        MES["MES, quality, traceability"]
        HIST["Historian and analytics"]
    end
    subgraph L2["Level 2 Area Supervisory"]
        SCADA["SCADA and HMI servers"]
    end
    subgraph LINE["Line Backbone (redundant)"]
        CORE["Distribution switches"]
    end
    subgraph CELLA["Cell Zone A"]
        PLCA["Cell PLC"]
        IOA["I/O, drives, robot"]
    end
    subgraph CELLB["Cell Zone B"]
        PLCB["Cell PLC"]
        IOB["I/O, drives, vision"]
    end
    ERP --> DMZ
    DMZ --> MES
    MES --> SCADA
    SCADA --> CORE
    HIST --> SCADA
    CORE --> PLCA
    CORE --> PLCB
    PLCA --> IOA
    PLCB --> IOB
```

#### Assembly Cell Topology

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" role="img">
<title>Assembly Cell Network Topology (svg_diagram)</title>
<rect x="0" y="0" width="700" height="340" fill="#ffffff" stroke="#cbd5e0" />
<text x="350" y="24" font-family="sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a202c">Assembly Cell Network Topology (svg_diagram)</text>
<rect x="250" y="44" width="200" height="46" rx="6" fill="#ebf8ff" stroke="#2b6cb0" />
<text x="350" y="64" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a202c">Cell PLC / Line Controller</text>
<text x="350" y="80" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1a202c">Real-time master</text>
<rect x="510" y="44" width="170" height="46" rx="6" fill="#f0fff4" stroke="#2f855a" />
<text x="595" y="64" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a202c">MES / SCADA</text>
<text x="595" y="80" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1a202c">via IDMZ, OPC UA / MQTT</text>
<line x1="450" y1="67" x2="510" y2="67" stroke="#4a5568" stroke-width="2" />
<rect x="250" y="130" width="200" height="46" rx="6" fill="#fffaf0" stroke="#c05621" />
<text x="350" y="150" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a202c">Managed Cell Switch</text>
<text x="350" y="166" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1a202c">VLAN, QoS, IGMP snooping</text>
<line x1="350" y1="90" x2="350" y2="130" stroke="#4a5568" stroke-width="2" />
<line x1="350" y1="176" x2="95" y2="250" stroke="#4a5568" stroke-width="2" />
<line x1="350" y1="176" x2="265" y2="250" stroke="#4a5568" stroke-width="2" />
<line x1="350" y1="176" x2="435" y2="250" stroke="#4a5568" stroke-width="2" />
<line x1="350" y1="176" x2="605" y2="250" stroke="#4a5568" stroke-width="2" />
<rect x="20" y="250" width="150" height="56" rx="6" fill="#faf5ff" stroke="#6b46c1" />
<text x="95" y="274" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a202c">Remote I/O</text>
<text x="95" y="291" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1a202c">Safety I/O, IO-Link</text>
<rect x="190" y="250" width="150" height="56" rx="6" fill="#faf5ff" stroke="#6b46c1" />
<text x="265" y="274" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a202c">Servo Drives</text>
<text x="265" y="291" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1a202c">Motion, synchronized</text>
<rect x="360" y="250" width="150" height="56" rx="6" fill="#faf5ff" stroke="#6b46c1" />
<text x="435" y="274" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a202c">Robot Controller</text>
<text x="435" y="291" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1a202c">Tool changer, safety</text>
<rect x="530" y="250" width="150" height="56" rx="6" fill="#faf5ff" stroke="#6b46c1" />
<text x="605" y="274" font-family="sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a202c">Vision System</text>
<text x="605" y="291" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1a202c">GigE Vision, PTP</text>
<text x="350" y="328" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#4a5568">Solid lines are Ethernet links; the cell is one IEC 62443 security zone</text>
</svg>

#### Topologies and Redundancy

| Topology | Strengths | Weaknesses |
| --- | --- | --- |
| Star | Best diagnostics, isolates faults to one branch | More cabling, switch is a single point of failure |
| Line (daisy chain via device-integrated switches) | Low cabling cost, natural for conveyors and machines | A break isolates everything downstream, latency adds per hop |
| Ring | Single-fault tolerance with modest cabling | Recovery time must fit within controller tolerance |
| Parallel redundancy | No recovery gap | Doubles infrastructure |

| Mechanism | Standard | Typical recovery | Note |
| --- | --- | --- | --- |
| RSTP | IEEE 802.1D / 802.1Q | Seconds, tunable | Usually too slow for cyclic I/O on its own |
| MRP (Media Redundancy Protocol) | IEC 62439-2 | Profiles of roughly 500, 200, 30 or 10 ms | Common in PROFINET rings |
| DLR (Device Level Ring) | ODVA / CIP | Millisecond range [Unverified exact figures] | Common in EtherNet/IP rings |
| PRP (Parallel Redundancy Protocol) | IEC 62439-3 | Zero | Two independent networks |
| HSR (High-availability Seamless Redundancy) | IEC 62439-3 | Zero | Ring-based seamless redundancy |
| FRER (Frame Replication and Elimination for Reliability) | IEEE 802.1CB | Zero | A TSN mechanism |
| EtherCAT cable redundancy | EtherCAT Technology Group | Typically within one cycle | Master uses a second port |

Ring recovery must be shorter than the controller's tolerance for missing cyclic data. For PROFINET, the watchdog time is:

$$T_{wd} = F_{wd} \times T_{update}$$

where $F_{wd}$ is the watchdog factor and $T_{update}$ is the update time. A device or controller that misses data for longer than $T_{wd}$ declares a fault and typically drives outputs to a safe state, stopping the line. With a 2 ms update time and a watchdog factor of 3, $T_{wd} = 6$ ms. A 200 ms MRP recovery would therefore stop the line. Even the 10 ms MRP profile exceeds 6 ms, so the watchdog factor must be raised (a factor of 10 gives 20 ms) or zero-loss redundancy used.

#### Addressing and Cell Replication

Machine builders often ship identical machines for installation on multiple lines. A common approach is to keep each machine's internal addressing identical and place a NAT-capable gateway at the cell boundary, which maps machine addresses onto unique plant addresses. This avoids re-engineering controller programs for every installation.

### Protocol Landscape

#### Market Context

The 2026 HMS Networks market analysis estimates that Industrial Ethernet accounts for 79% of newly installed nodes worldwide, up from 76% in 2025 and 34% in 2015. Among Ethernet protocols, PROFINET leads at 30%, EtherNet/IP follows at 25% and EtherCAT reaches 20%. Regionally, North America is dominated by EtherNet/IP, particularly in automotive and discrete manufacturing, while Europe is led by PROFINET and EtherCAT, and PROFINET and EtherCAT both keep growing in China. The same release notes that Europe's automotive sector continued to face headwinds while broader manufacturing recovered modestly and capital spending resumed in most regions. An earlier HMS analysis also reported that CC-Link IE, described as the first industrial protocol with a TSN mechanism, maintains a strong regional foothold in Asia. Wireless accounts for about 7% of new installations. These are estimates by a gateway vendor, so use them as directional indicators rather than audited figures [Inference]. [16 Jun 2026 at 00:00 GMT+2 +6](https://www.hms-networks.com/news/news-details/15-06-2026-annual-hms-report-2026)

#### Protocol Comparison

| Protocol | Governing body | Real-time mechanism | Typical cycle capability | Discrete-manufacturing strengths |
| --- | --- | --- | --- | --- |
| PROFINET RT / IRT | PI | RT: priority-tagged Layer 2 frames; IRT: time-slotted communication | RT roughly 1 ms and up; IRT down to 31.25 µs | Automotive, PROFIsafe, PROFIenergy, fast start-up |
| EtherNet/IP | ODVA | CIP implicit I/O over UDP, producer/consumer; CIP Sync and CIP Motion | Millisecond-range request packet intervals | North American automotive, tag-based PLC integration, CIP Safety |
| EtherCAT | EtherCAT Technology Group | Processing on the fly, distributed clocks | Cycles of 100 µs and below are achievable | Motion, robotics, high I/O density, flexible topology |
| CC-Link IE TSN | CLPA | TSN scheduled traffic | Sub-millisecond to millisecond range [Unverified] | Asian OEM ecosystems, mixed I/O and motion |
| Modbus TCP | Modbus Organization | None (best-effort TCP) | Tens of milliseconds and up | Simple devices, gateways |
| IO-Link | IO-Link Community | Point-to-point master-device link | Millisecond-scale per device | Sensors, tool identification, parameter backup |

Cycle capabilities are typical figures; actual values depend on topology, device count and hardware.

#### PROFINET

PROFINET (IEC 61158 / IEC 61784-2) carries cyclic data in Layer 2 Ethernet frames (EtherType 0x8892) tagged with VLAN priority, commonly priority 6. Acyclic services use UDP, including RPC on UDP port 34964. Devices are described by GSDML files. Discovery and naming use DCP, and neighbor detection uses LLDP, which enables topology-based device replacement without a programming tool. Conformance classes add capability: Class A (basic real-time), Class B (adds network diagnostics and topology), Class C (adds IRT). Newer PI specification versions add TSN support.

Features that matter in discrete lines:

- **Fast Start-Up:** lets devices reconnect quickly, which matters for robot tool changers that connect and disconnect during production.
- **Shared Device and I-Device:** allow several controllers to share a device, or controller-to-controller exchange.
- **PROFIenergy:** commands equipment into low-power states during breaks or stoppages.
- **PROFIdrive:** profile for drives and motion.
- **PROFIsafe:** safety protocol (see Functional Safety section).

#### EtherNet/IP

EtherNet/IP carries the Common Industrial Protocol (CIP) over standard TCP/UDP/IP. Explicit messaging (configuration, diagnostics) uses TCP or UDP port 44818, and implicit messaging (cyclic I/O) uses UDP port 2222 in a producer/consumer model, often multicast. The Requested Packet Interval (RPI) sets each connection's update rate. Multicast I/O requires IGMP snooping with an IGMP querier, otherwise it floods the cell. Devices are described by EDS files. The protocol family includes CIP Sync (IEEE 1588 PTP-based time synchronization), CIP Motion, CIP Safety, CIP Security and Device Level Ring.

#### EtherCAT

EtherCAT uses a master that sends a frame (EtherType 0x88A4) through all devices. Each device's EtherCAT slave controller reads and writes its portion of the process data as the frame passes, forwarding it on the fly. This yields high bandwidth efficiency, short cycles and flexible topologies. Distributed clocks synchronize devices with sub-microsecond jitter. Common application protocols include CAN application protocol over EtherCAT (CoE, using the CiA 402 drive profile), Servo drive profile over EtherCAT (SoE), and Fail Safe over EtherCAT (FSoE). An EtherCAT segment is normally a dedicated network and is not routed.

#### Sensor and Device-Level Interfaces

- **IO-Link (IEC 61131-9):** point-to-point link between an IO-Link master and a sensor or actuator, over unshielded three-wire cable up to 20 m. Rates are 4.8 kbit/s (COM1), 38.4 kbit/s (COM2) and 230.4 kbit/s (COM3). IODD files describe devices. A master-side parameter server allows device replacement and format changeover without a laptop.
- **AS-Interface:** two-wire cable for binary sensors and actuators, widely used on conveyors and intralogistics.
- **Legacy fieldbuses** (PROFIBUS, DeviceNet, CANopen) persist in brownfield lines and are typically bridged with gateways. HMS describes the long-running shift away from them as continuing.

#### Vertical and Line-Level Protocols

- **OPC UA:** platform-independent client/server and publish/subscribe framework with built-in security, plus companion specifications for robotics, machine vision, machinery, and identification.
- **MQTT** (with Sparkplug): lightweight publish/subscribe transport commonly used to move line data to analytics platforms and the MES.
- **PackML (ISA-TR88.00.02):** standardized machine state model, used to make machines from different builders report status consistently.
- **VDA 5050:** MQTT-based interface between fleet managers and automated guided vehicles.
- **IPC-CFX and IPC-HERMES-9852:** electronics-assembly standards for machine data exchange and board hand-over.

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Resetting : Reset
    Resetting --> Idle
    Idle --> Starting : Start
    Starting --> Execute
    Execute --> Completing : Production done
    Completing --> Complete
    Complete --> Resetting : Reset
    Execute --> Holding : Hold
    Holding --> Held
    Held --> Unholding : Unhold
    Unholding --> Execute
    Execute --> Suspending : Downstream blocked
    Suspending --> Suspended
    Suspended --> Unsuspending : Cleared
    Unsuspending --> Execute
    Execute --> Stopping : Stop
    Stopping --> Stopped
    Execute --> Aborting : Fault
    Aborting --> Aborted
    Aborted --> Clearing : Clear
    Clearing --> Stopped
```

The diagram is a simplified subset of the PackML model, which defines 17 states.

### Subsystem Integration

#### Distributed I/O

Remote I/O modules (IP20 for cabinets, IP67 for machine mounting) connect through the cell's real-time protocol. IO-Link masters aggregate smart sensors, adding parameter backup and diagnostics at the sensor. Place I/O close to the process to reduce wiring, and size each segment's cycle budget for the number of devices (see the load calculation in the worked example).

#### Drives and Motion

Servo drives require deterministic cyclic communication and synchronized clocks. Typical implementations are CiA 402 over EtherCAT, PROFIdrive over PROFINET (RT or IRT), and CIP Motion over EtherNet/IP. Electronic cams, gearing and coordinated multi-axis moves depend on bounded jitter, so avoid sharing the motion network with bulk traffic such as video or file transfers unless the protocol or TSN scheduling guarantees isolation.

#### Robotics

Robot controllers typically act as devices on the cell's fieldbus and exchange status, mode, position-reached and tool signals with the PLC. Practical design points:

- Keep safety signals on a certified safety protocol rather than standard I/O.
- Use fast start-up features for tool changers.
- Use OPC UA or vendor interfaces for program selection and data, not for fast interlocks.

#### Machine Vision

Cameras commonly use GigE Vision (with GenICam) and trigger over hardware I/O or PTP-timestamped actions. Bandwidth is often the limit. A 5 Mpixel, 8-bit, 30 fps stream needs:

$$B = 5\times10^{6} \times 8 \times 30 = 1.2\ \text{Gbit/s}$$

That exceeds a 1 Gbit/s link, so use 10 Gbit/s links, compression or a lower frame rate. Put vision traffic on its own VLAN or physical network so it cannot disturb control traffic.

#### Identification and Traceability

Barcode readers and RFID heads connect via the fieldbus or IO-Link, with OPC UA identification interfaces used for line-level data. Associate each product serial or carrier ID with process results (torque curves, vision verdicts, test data) at the station, then forward to the MES. Accurate timestamps matter here. NTP typically achieves millisecond-level accuracy on a LAN, while PTP with hardware timestamping reaches sub-microsecond accuracy, so choose based on the ordering precision traceability needs.

#### Tooling and Process Equipment

Tightening controllers, welding controllers, presses and dispensing systems usually connect through the fieldbus for control and handshakes, while detailed results travel over an Ethernet protocol. A widely used de facto example for tightening systems is Open Protocol. Treat result data as the traceability record and implement store-and-forward at the station so network interruptions do not lose results.

#### Mobile Equipment

Automated guided vehicles and autonomous mobile robots rely on wireless networks. Wi-Fi roaming with fast transition (IEEE 802.11r), or private 5G, supports mobility. Keep safety-rated functions on the vehicle itself, and use MQTT or VDA 5050 for fleet coordination.

### Functional Safety Over the Network

Safety communication runs over standard Ethernet using a "black channel" approach: the safety protocol assumes the transport is untrusted and detects errors itself, using measures such as CRC, sequence counters, watchdog timeouts and source/destination authentication. The main protocols are:

- **PROFIsafe** (PROFINET and PROFIBUS)
- **CIP Safety** (EtherNet/IP and DeviceNet)
- **Fail Safe over EtherCAT (FSoE)**
- **OPC UA Safety**, which extends the OPC UA ecosystem to safety communication

A safety function's response time is the sum of its elements:

$$T_{SFRT} = T_{sensor} + T_{input} + T_{logic} + T_{output} + T_{actuator}$$

The network contributes through update times and watchdogs inside $T_{input}$ and $T_{output}$. Design for the worst case, including the safety protocol's watchdog and any ring recovery. Network behavior can change a function's calculated response time, so revisit the calculation whenever the topology or cycle times change.

### Time Synchronization and Determinism

Synchronization options:

- **EtherCAT distributed clocks** and **PROFINET IRT** for motion.
- **CIP Sync** (IEEE 1588-2008 PTP) for EtherNet/IP.
- **IEEE 802.1AS (gPTP)**: time synchronization profile used by Time-Sensitive Networking (TSN), the family of IEEE 802.1 standards that adds scheduled traffic, redundancy and time synchronization to Ethernet bridging.
- **NTP** for MES and logging clocks.

TSN is reaching discrete manufacturing mainly through PROFINET and CC-Link IE TSN, with a joint IEC/IEEE industrial TSN profile (IEC/IEEE 60802) aimed at multi-vendor interoperability. TSN feature support and tooling maturity vary by vendor and firmware, so validate in a pilot before standardizing.

### Cybersecurity

Controls for discrete lines, aligned with IEC 62443:

- **Segmentation:** treat each cell as a zone with a firewall or access-controlled uplink. Use VLANs and ACLs inside the plant.
- **IDMZ:** no direct paths between enterprise and control networks. Use jump hosts and mirrored historians.
- **Access control:** port security, IEEE 802.1X where supported, unused ports disabled.
- **Protocol security:** CIP Security, PROFINET security features and OPC UA security (X.509 certificates, signing and encryption) where devices support them.
- **Remote access:** machine builders connect through a managed remote-access gateway with logging and approval, not permanent VPNs into the cell.
- **Visibility:** passive OT monitoring for asset discovery and anomaly detection.
- **Lifecycle:** firmware inventory, backups of PLC and drive configurations, and patching within planned downtime windows.

| Protocol | Common ports |
| --- | --- |
| EtherNet/IP | TCP/UDP 44818 (explicit), UDP 2222 (implicit I/O) |
| PROFINET | Cyclic RT at Layer 2; acyclic RPC on UDP 34964 |
| Modbus TCP | TCP 502 |
| OPC UA | TCP 4840 (default) |

Permit only the ports and directions a design requires, and verify the list against product documentation.

### Case Studies

The cases below are representative reference architectures, not reports on specific plants.

#### Case 1: Automotive Final Assembly

**Scenario:** a final assembly line of roughly 60 stations at a 60-second takt, with torque tools, AGV-carried vehicles, vision inspection and robotic cells.

| Subsystem | Typical choice | Rationale |
| --- | --- | --- |
| Cell control | PROFINET (Europe) or EtherNet/IP (North America) | Matches regional controller ecosystems |
| Line backbone | Redundant fiber with routed or RSTP-based core | Isolates faults, limits broadcast domains |
| Cell access | MRP or DLR ring, or star for critical cells | Cost-effective redundancy |
| Safety | PROFIsafe or CIP Safety | Certified safe communication on the same cabling |
| Tools | Fieldbus handshake plus result transfer over Ethernet | Separates control from traceability data |
| Robot tool changers | Fast start-up | Reconnect within the cycle |
| Traceability | MES via OPC UA or MQTT | Serial-linked process data |
| Andon and status | PackML-style states over OPC UA | Consistent machine status |

**Failure modes and mitigations:**

- Ring recovery longer than watchdog: select a faster recovery profile or increase the watchdog factor.
- Duplicate PROFINET device names or IP addresses after device replacement: use topology-based naming and a replacement procedure.
- Multicast flooding: enable IGMP snooping and a querier.

#### Case 2: Electronics Assembly (SMT) Line

**Scenario:** a surface-mount line with a printer, solder paste inspection, pick-and-place machines, reflow oven and optical inspection.

- Machines often use proprietary internal networks, so the integration surface is the line-level standards [Inference]. IPC-HERMES-9852 handles board hand-over between machines, and IPC-CFX carries machine data to line-level systems.
- Motion inside placement heads is typically EtherCAT or vendor-specific.
- Precise timestamps (NTP or PTP) ensure traceability events align across machines.
- Verify the exact transport and profile details of IPC-CFX and IPC-HERMES-9852 against the current IPC specifications.

#### Case 3: Packaging Line

**Scenario:** a machine builder supplying filling, labeling and cartoning machines that integrate into customers' lines worldwide.

- **Machine-level control:** EtherCAT or CIP Motion for synchronized axes and electronic cams.
- **State model:** PackML for consistent status and mode handling across machines.
- **Format changeover:** IO-Link parameter servers store settings so changeover tooling can be swapped without reprogramming.
- **Regional variants:** because regional preferences differ (PROFINET and EtherCAT in Europe and China, EtherNet/IP in North America), builders either offer interchangeable communication modules or use gateways, which keeps one machine design saleable in several markets.

### Design and Commissioning Methodology

1. **Collect requirements:** I/O counts, timing tiers, safety functions, vision and data volumes, changeover frequency.
2. **Define zones:** one zone per cell, line backbone, IDMZ placement.
3. **Select the protocol per cell:** follow the controller ecosystem and regional practice, and avoid mixing real-time protocols within a cell without a reason.
4. **Choose topology and redundancy:** verify recovery against watchdogs and safety times.
5. **Plan addressing and naming:** consistent IP scheme, NAT for replicated machines, device-naming convention.
6. **Set QoS and multicast:** VLAN priorities for real-time traffic, IGMP snooping for EtherNet/IP.
7. **Budget bandwidth and cycle time:** use the calculations below.
8. **Install and certify cabling:** correct category, M12 D-coded or X-coded connectors where required, 100 m copper limit per segment, shielding and grounding per installation guidelines.
9. **Commission:** verify topology against design, check diagnostics, simulate faults (cable pull, switch power loss) and measure recovery.
10. **Hand over:** configuration backups, network documentation and monitoring dashboards.

#### Troubleshooting Guide

| Symptom | Likely causes | First checks |
| --- | --- | --- |
| Intermittent device dropouts | Cable or connector damage, EMC, duplicate device name or IP | Port error counters, device diagnostics, address conflicts |
| Line stops after a link failure | Ring recovery longer than watchdog | Recovery profile vs watchdog time |
| High cyclic jitter | Missing QoS, shared uplink with bulk traffic | VLAN priority settings, uplink utilization |
| Multicast flooding in EtherNet/IP cell | IGMP snooping or querier missing | Switch IGMP configuration |
| Camera frame loss | Link overload, switch buffer limits, jumbo frame mismatch | Bandwidth calculation, buffer and MTU settings |
| Slow tool changer reconnection | Fast start-up not enabled | Device and controller start-up configuration |
| Replaced device not recognized | Naming or configuration not restored | Topology-based naming, parameter backup |

### Worked Examples

**Example**

A script that reproduces the calculations used above:

```python
# 1. Takt time
available_s = 7.5 * 3600
demand = 450
takt = available_s / demand
print(f"Takt time: {takt:.1f} s")

# 2. Availability vs MTTR
mtbf_h = 40.0
for mttr_min in (30, 10):
    a = mtbf_h / (mtbf_h + mttr_min / 60)
    print(f"MTTR {mttr_min} min -> availability {a * 100:.2f}%")

# 3. PROFINET RT cyclic load (one frame per device per cycle in each direction)
def rt_load(n_devices, frame_bytes, cycle_s, rate_bps):
    return n_devices * (frame_bytes + 20) * 8 / (cycle_s * rate_bps)

print("PROFINET RT cyclic load (100 devices, 64 B frames):")
print(f"  1 ms @ 100 Mbit/s: {rt_load(100, 64, 1e-3, 100e6) * 100:.1f}%")
print(f"  1 ms @ 1 Gbit/s: {rt_load(100, 64, 1e-3, 1e9) * 100:.1f}%")
print(f"  0.25 ms @ 100 Mbit/s: {rt_load(100, 64, 0.25e-3, 100e6) * 100:.1f}%")

# 4. EtherCAT cycle estimate (illustrative assumptions)
pd_bytes = 400
overhead = 14 + 2 + 10 + 2 + 4  # Ethernet header, EtherCAT header, datagram header, WKC, FCS
frame = pd_bytes + overhead
wire_us = (frame + 20) * 8 / 100e6 * 1e6
fwd_us = 100 * 1.0            # assumed 1 us forwarding delay per device
prop_us = 2 * 200 * 0.005     # 200 m of cable, out and back, 5 ns/m
total_us = wire_us + fwd_us + prop_us
print(f"EtherCAT frame: {frame} B, wire {wire_us:.1f} us, "
      f"forwarding {fwd_us:.1f} us, propagation {prop_us:.1f} us, total {total_us:.1f} us")

# 5. Vision stream bandwidth
gbps = 5e6 * 8 * 30 / 1e9
print(f"Vision stream: {gbps:.2f} Gbit/s, "
      f"{gbps / 1.0 * 100:.1f}% of 1 GbE, {gbps / 10.0 * 100:.1f}% of 10 GbE")
```

**Output**

```text
Takt time: 60.0 s
MTTR 30 min -> availability 98.77%
MTTR 10 min -> availability 99.59%
PROFINET RT cyclic load (100 devices, 64 B frames):
  1 ms @ 100 Mbit/s: 67.2%
  1 ms @ 1 Gbit/s: 6.7%
  0.25 ms @ 100 Mbit/s: 268.8%
EtherCAT frame: 432 B, wire 36.2 us, forwarding 100.0 us, propagation 2.0 us, total 138.2 us
Vision stream: 1.20 Gbit/s, 120.0% of 1 GbE, 12.0% of 10 GbE
```

The results show that 100 devices at a 1 ms cycle consume about two thirds of a 100 Mbit/s link per direction, and that a 0.25 ms cycle would exceed the link entirely. The EtherCAT estimate rests on assumed per-device delay and cable length, so real values depend on the hardware used [Unverified for specific devices].

**Example**

Redundancy check for a PROFINET ring with a 2 ms update time:

| Watchdog factor | $T_{wd}$ | MRP 200 ms | MRP 30 ms | MRP 10 ms |
| --- | --- | --- | --- | --- |
| 3 | 6 ms | Line stops | Line stops | Line stops |
| 10 | 20 ms | Line stops | Line stops | Survives with 10 ms margin |
| 20 | 40 ms | Line stops | Survives with 10 ms margin | Survives |

Raising the watchdog factor also lengthens the time before a genuine fault is detected, which may conflict with safety or process requirements, so check both directions.

**Example**

An addressing plan for replicated machines behind a NAT gateway:

```yaml
cell_gateway:
  machine_side:
    subnet: 192.168.1.0/24      # identical on every machine
    plc: 192.168.1.10
    drive_1: 192.168.1.21
  plant_side:
    subnet: 10.20.<cell_id>.0/24
    nat_mode: one_to_one
    mappings:
      - machine: 192.168.1.10
        plant: 10.20.<cell_id>.10
      - machine: 192.168.1.21
        plant: 10.20.<cell_id>.21
  rules:
    allow_inbound: [opc_ua_4840, ethernet_ip_44818]
    deny_inbound: [all_other]
```

Real-time cyclic traffic stays inside the machine subnet, and only supervisory and data traffic crosses the gateway.

### Trends

- **Protocol consolidation:** the leading Ethernet protocols continue to gain share as fieldbus declines, so new designs rarely choose fieldbus except for brownfield compatibility.
- **TSN:** shared, deterministic infrastructure for multiple protocols, with adoption pacing tied to device availability.
- **Single-pair Ethernet:** sensor-level Ethernet, with strong European activity reported.
- **OPC UA expansion:** from supervisory data toward field-level and controller-to-controller communication.
- **Software-defined control:** virtualized controllers and containerized edge workloads, which raise requirements for deterministic networking.
- **Private 5G and mobile equipment:** AMRs and flexible stations, with use-case-specific adoption.
- **Edge analytics and AI vision:** drives higher bandwidth at the cell edge and more data pipelines to the MES.

**Conclusion**

Discrete manufacturing networks are built around the cell: a controller, its I/O, drives, robots and vision, protected as a security zone and connected through a redundant line backbone to the MES. Protocol choice follows regional and controller-ecosystem realities, with PROFINET, EtherNet/IP and EtherCAT carrying most new nodes. Engineering success depends less on picking a protocol and more on budgeting cycle time and bandwidth, matching redundancy recovery to watchdogs and safety times, separating vision and bulk traffic from control, and designing diagnostics that keep repair time short.

**Related Topics**

- PROFINET conformance classes, IRT configuration and Fast Start-Up
- EtherNet/IP CIP connection management, RPI tuning and CIP Motion
- EtherCAT distributed clocks and topology design
- Functional safety lifecycle and safety response-time verification
- IEC 62443 zone-and-conduit design for production cells
- OPC UA companion specifications for robotics, machine vision and machinery
- MES integration with ISA-95 and traceability data models
- TSN configuration models and interoperability testing
- Virtual commissioning and network simulation