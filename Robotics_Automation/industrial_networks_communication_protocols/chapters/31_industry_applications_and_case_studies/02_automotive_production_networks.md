## Automotive Production Networks


An automotive production network connects the machines, robots, tools, test systems, vehicles and software that build cars at high volume. It has to run reliably at a pace of roughly one vehicle per minute, support thousands of product variants, and record what happened to every vehicle. This reference covers plant architecture, protocol choices by production area, station-level integration, vehicle diagnostics and software flashing at end of line, time synchronization, data integration, security, and operations, with worked calculations and reference case studies.

### Scope and Terminology

**Production network vs. in-vehicle network.** Two distinct network families appear in automotive manufacturing:

- **Production (plant) networks** are industrial Ethernet and fieldbus systems that control the equipment. Examples are PROFINET, EtherNet/IP and EtherCAT.
- **In-vehicle networks** connect the electronic control units (ECUs) inside the car, using CAN, CAN FD, LIN, FlexRay and automotive Ethernet (for example 100BASE-T1, 1000BASE-T1, 10BASE-T1S).

The two meet at the vehicle interface during assembly and end-of-line (EOL) testing, where plant systems must talk to the vehicle's networks to flash software, configure ECUs and run diagnostics.

**Common terms:**

| Term | Meaning |
| --- | --- |
| BIW | Body-in-white: the welded body shell before paint |
| JPH | Jobs per hour: vehicles per hour at a line |
| Takt time | Interval at which a vehicle must leave each station |
| VIN | Vehicle identification number, the key for traceability |
| Skillet | Floor-mounted carrier that moves a vehicle through assembly stations |
| EOL | End-of-line: final testing, calibration and software programming |
| MES | Manufacturing execution system |
| IDMZ | Industrial demilitarized zone between enterprise and control networks |

### Requirement Drivers

#### Throughput and Takt

Line rate and takt time are linked by:

$$JPH = \frac{3600}{T_{takt}}$$

A takt of 60 s corresponds to 60 JPH. High-volume lines typically run takt times from tens of seconds to about two minutes, depending on the plant and process. Every station-level communication step (tool handshake, robot interlock, identification read) must fit inside that budget, so network latency is a minor term but unplanned stops are not.

#### Variant Complexity

Vehicles are built in a mixed-model sequence, where consecutive vehicles can differ in powertrain, options and country specification. The network must deliver the right build data to the right station before the vehicle arrives. This makes MES-to-PLC data exchange (the build order and the vehicle's attributes) as important as real-time I/O.

#### Traceability

Each vehicle carries a digital record: torque curves for safety-relevant joints, weld parameters, vision results, software versions and test outcomes, all indexed by VIN. The network and station software must buffer results locally and forward them reliably, because a network interruption must not lose a safety-relevant record.

#### Safety

Robot cells, press lines and conveyors rely on safety communication over the same cabling as standard I/O. Examples are PROFIsafe, CIP Safety, Fail Safe over EtherCAT (FSoE) and OPC UA Safety. These protocols use a "black channel" approach in which the safety layer detects transport errors itself using CRC checks, sequence numbers and watchdog timers.

#### Availability

Production lines are serial, so station availabilities multiply. For $n$ stations with availability $A_i$:

$$A_{line} = \prod_{i=1}^{n} A_i$$

If 100 stations each achieve 99.5%, the unbuffered line achieves only $0.995^{100} \approx 60.6\%$. Buffers decouple sections and limit this effect, and network design contributes by keeping each station's availability high (fast fault isolation and fast repair).

### Production Areas and Their Network Profiles

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 770 270" width="770" height="270" role="img">
<title>Vehicle Production Flow and Network Focus (svg_diagram)</title>
<rect x="0" y="0" width="770" height="270" fill="#ffffff" stroke="#cbd5e0" />
<text x="385" y="26" font-family="sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a202c">Vehicle Production Flow and Network Focus (svg_diagram)</text>
<g font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1a202c">
<rect x="20" y="56" width="110" height="100" rx="6" fill="#ebf8ff" stroke="#2b6cb0" />
<text x="75" y="78" font-weight="bold" font-size="12">Press Shop</text><text x="75" y="102">Servo sync</text><text x="75" y="120">Die handling</text><text x="75" y="138">Safety-critical</text>
<rect x="144" y="56" width="110" height="100" rx="6" fill="#ebf8ff" stroke="#2b6cb0" />
<text x="199" y="78" font-weight="bold" font-size="12">Body Shop</text><text x="199" y="102">Robots, welding</text><text x="199" y="120">Fast start-up</text><text x="199" y="138">Line-wide safety</text>
<rect x="268" y="56" width="110" height="100" rx="6" fill="#ebf8ff" stroke="#2b6cb0" />
<text x="323" y="78" font-weight="bold" font-size="12">Paint Shop</text><text x="323" y="102">Ovens, sealing</text><text x="323" y="120">Conveyor control</text><text x="323" y="138">Process data</text>
<rect x="392" y="56" width="110" height="100" rx="6" fill="#ebf8ff" stroke="#2b6cb0" />
<text x="447" y="78" font-weight="bold" font-size="12">Final Assembly</text><text x="447" y="102">Tools, skillets</text><text x="447" y="120">AGVs, vision</text><text x="447" y="138">VIN traceability</text>
<rect x="516" y="56" width="110" height="100" rx="6" fill="#fffaf0" stroke="#c05621" />
<text x="571" y="78" font-weight="bold" font-size="12">End-of-Line</text><text x="571" y="102">ECU flashing</text><text x="571" y="120">DoIP diagnostics</text><text x="571" y="138">Test, calibration</text>
<rect x="640" y="56" width="110" height="100" rx="6" fill="#f0fff4" stroke="#2f855a" />
<text x="695" y="78" font-weight="bold" font-size="12">Logistics</text><text x="695" y="102">Sequencing</text><text x="695" y="120">VDA 5050 AGVs</text><text x="695" y="138">Yard flashing</text>
</g>
<line x1="130" y1="106" x2="144" y2="106" stroke="#4a5568" stroke-width="2" marker-end="url(#arr)" />
<line x1="254" y1="106" x2="268" y2="106" stroke="#4a5568" stroke-width="2" marker-end="url(#arr)" />
<line x1="378" y1="106" x2="392" y2="106" stroke="#4a5568" stroke-width="2" marker-end="url(#arr)" />
<line x1="502" y1="106" x2="516" y2="106" stroke="#4a5568" stroke-width="2" marker-end="url(#arr)" />
<line x1="626" y1="106" x2="640" y2="106" stroke="#4a5568" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="180" width="730" height="30" rx="6" fill="#edf2f7" stroke="#718096" />
<text x="385" y="200" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#1a202c">Plant backbone: redundant, segmented into IEC 62443 zones</text>
<rect x="20" y="222" width="730" height="30" rx="6" fill="#edf2f7" stroke="#718096" />
<text x="385" y="242" font-family="sans-serif" font-size="12" text-anchor="middle" fill="#1a202c">MES and data platform: OPC UA, MQTT, quality and traceability systems</text>
</svg>

| Area | Typical equipment | Network emphasis |
| --- | --- | --- |
| Press shop | Servo presses, transfer systems, die handling | Tight axis synchronization, safety (light curtains, guard locking), robust fault handling |
| Body shop (BIW) | Hundreds of robots, welding controllers, framing stations, adhesive and laser systems | Very high node counts, robot tool changers, line-wide safety zones, weld data capture |
| Paint shop | Conveyors, ovens, application robots, sealing systems | Process-like data, hazardous-area considerations for application robots, long-running continuous operation |
| Powertrain | Machining centers, assembly stations, test benches | CNC and PLC integration, high-precision measurement, test data handling |
| Final assembly | Tightening tools, skillets, AGVs, vision, handheld terminals | Mixed-model data delivery, VIN traceability, mobile equipment |
| End-of-line | Flash stations, diagnostic testers, calibration and test stands | Vehicle diagnostics over Ethernet and CAN, software distribution, record keeping |
| Logistics | Sequencing, automated storage, AGVs and autonomous robots | Fleet coordination, wireless coverage, MES integration |

Plants often contain tens of thousands of network nodes [Unverified], which makes naming conventions, templates and monitoring essential.

### Network Architecture

#### Hierarchy

```mermaid
flowchart TB
    ERP["ERP and Production Planning"] --> MES["Plant MES and Quality Systems"]
    MES --> DMZ["IDMZ: firewalls, brokers, jump hosts"]
    DMZ --> CORE["Plant Core Network: redundant, routed"]
    CORE --> PRESS["Press Shop Distribution"]
    CORE --> BODY["Body Shop Distribution"]
    CORE --> PAINT["Paint Shop Distribution"]
    CORE --> PT["Powertrain and Battery Distribution"]
    CORE --> FA["Final Assembly Distribution"]
    FA --> LINE1["Line Ring: MRP or DLR"]
    LINE1 --> CELL1["Station Cell Zone: PLC, I/O, robot, tools"]
    LINE1 --> CELL2["Station Cell Zone: PLC, vision, safety"]
    FA --> EOL["End-of-Line Zone: flashing, diagnostics, test"]
```

Typical design principles:

- **Core and distribution:** a redundant high-speed core (often 10 Gbit/s or more on fiber), with distribution switches per shop. Routing at the distribution layer limits broadcast domains.
- **Line and cell access:** rings or stars to stations. Media Redundancy Protocol (MRP, IEC 62439-2) and Device Level Ring (DLR, ODVA) are the common ring mechanisms for PROFINET and EtherNet/IP respectively.
- **Cell zones:** each station or cell is a security and failure domain, with its own PLC and controlled uplink.
- **OEM standards:** large OEMs define their own plant network specifications covering hardware, addressing, naming, VLANs and protocols. Suppliers of equipment must comply, so the specification for a given plant takes precedence over generic design choices.

#### Redundancy and Recovery

| Mechanism | Typical recovery | Use |
| --- | --- | --- |
| RSTP (IEEE 802.1D / 802.1Q) | Seconds | Backbone paths, not cyclic I/O rings |
| MRP (IEC 62439-2) | Profiles of roughly 500, 200, 30 or 10 ms | PROFINET line rings |
| DLR | Millisecond range [Unverified exact figures] | EtherNet/IP line rings |
| PRP / HSR (IEC 62439-3) | Zero | Critical cells needing seamless redundancy |
| FRER (IEEE 802.1CB) | Zero | TSN-based seamless redundancy |

Recovery must be shorter than the controller's tolerance for missing cyclic data. In PROFINET, the watchdog time is $T_{wd} = F_{wd} \times T_{update}$, where $F_{wd}$ is the watchdog factor and $T_{update}$ is the update time. If a ring takes longer to recover than $T_{wd}$, devices fall to their fail-safe state and the station stops.

#### Line Topology Latency

Many stations use device-integrated two-port switches in a daisy chain. Each hop adds store-and-forward delay:

$$t_{path} = n \left( \frac{8 L}{R} + t_{sw} \right)$$

where $L$ is frame length in bytes, $R$ is link rate, and $t_{sw}$ is switching delay. For 30 hops of 64-byte frames at 100 Mbit/s with an assumed 3 µs switching delay, $t_{path} \approx 243.6$ µs. This is acceptable for ms-level control but matters for fast motion, which is why synchronized axes use hardware timing mechanisms.

#### Addressing, Naming and Templates

OEMs standardize station templates: a defined IP scheme, VLAN plan, device naming convention, and PLC network configuration reused across stations. Templates reduce engineering errors and speed device replacement, because a technician can predict the configuration of any station from its position in the line.

### Protocol Selection

#### Market and Regional Context

The 2026 HMS Networks analysis estimates that Industrial Ethernet accounts for 79% of newly installed nodes worldwide, up from 76% in 2025. It reports EtherNet/IP as the dominant protocol in North America, particularly in automotive and discrete manufacturing, and PROFINET and EtherCAT leading in Europe. The same release notes that Europe's automotive sector continued to face headwinds while broader manufacturing recovered modestly. Earlier HMS commentary characterizes PROFINET as a requirement in Western European automotive supply chains, and notes that CC-Link IE (the first industrial protocol with a TSN mechanism) keeps a strong foothold in Asia. HMS is a gateway vendor and these are estimates, so treat them as directional [Inference].

In practice, plant-level protocol choice follows the controller platform the OEM or plant standardizes on, so equipment builders ship variants for different regions.

#### Protocol Roles

| Protocol | Typical automotive role | Features used |
| --- | --- | --- |
| PROFINET | European and many global plants, robots and I/O | RT/IRT, PROFIsafe, Fast Start-Up, PROFIenergy, MRP |
| EtherNet/IP | North American plants | CIP implicit I/O, CIP Safety, CIP Motion, DLR |
| EtherCAT | Motion-intensive equipment, high I/O density | Distributed clocks, FSoE, flexible topology |
| CC-Link IE TSN | Japanese OEM ecosystems | TSN scheduling |
| IO-Link | Sensor and tool-level connectivity | Parameter backup, device replacement |
| AS-Interface | Conveyors and skillet systems | Binary sensors and actuators |
| OPC UA, MQTT | Vertical integration to MES and analytics | Information models, publish/subscribe |

Key protocol features for automotive use:

- **PROFINET Fast Start-Up** lets devices reconnect quickly. It is used for robot tool changers, where a connection may need to be restored in roughly 500 ms or less (vendor dependent).
- **PROFIenergy** commands equipment into low-power states during breaks or stoppages.
- **CIP Safety and PROFIsafe** carry safety signals on the same network as standard I/O, so a cell needs one cable infrastructure.
- **IO-Link** parameter servers allow a replacement sensor or tool to be configured automatically, which shortens repair time.

### Station-Level Integration

#### Robots

Robot controllers integrate into the cell as devices via fieldbus adapters, exchanging mode, status, program selection and interlock signals with the cell PLC. In a body shop, a single line can contain hundreds of robots. Design points:

- Keep safety signals on a certified safety protocol, not standard I/O.
- Use fast start-up for tool changers so a tool swap does not cause a station fault.
- Use OPC UA or vendor interfaces for data and diagnostics, not for fast interlocks.

#### Joining and Welding

Welding and joining controllers connect through the fieldbus for control and handshakes, with weld parameters and quality data forwarded to the MES. Handshake signals must complete within the station's cycle, and result data should be stored locally until acknowledged by the MES.

#### Tightening

Tightening controllers handle safety-relevant joints. The PLC handshake starts the tightening and confirms completion. Detailed results (torque, angle, curve) are commonly sent over an Ethernet protocol such as Open Protocol, a widely used de facto interface for tightening systems. The default TCP port and message set vary by vendor, so check the controller documentation [Unverified]. Because these results are the legal and quality record for safety-relevant joints, implement store-and-forward at the station.

#### Vision and Measurement

Cameras (for gap and flush checks, paint inspection, presence checks) typically use GigE Vision with GenICam. Bandwidth is often the limiting factor, so isolate vision traffic on its own VLAN or physical network.

#### Identification

RFID tags and 2D data-matrix codes identify carriers and components. Read points hand the VIN or carrier ID to the PLC, which requests the build data from the MES. Reliable identification is the foundation of traceability, so it is commonly implemented with redundant checks at critical stations.

#### Mobile Equipment and Logistics

AGVs and autonomous mobile robots carry parts and sometimes the vehicle itself. VDA 5050 (an interface specification published by the German automotive industry association with VDMA) defines an MQTT-based interface between fleet management systems and vehicles. These systems depend on wireless coverage. Wi-Fi with fast roaming and private 5G networks are both used, with the choice depending on coverage, latency and operations requirements [Inference].

### Vehicle Interface and End-of-Line

#### In-Vehicle Networks at the Production Boundary

| Network | Typical role | Notes |
| --- | --- | --- |
| CAN / CAN FD | Body, powertrain, chassis control | Low bandwidth for flashing large software images |
| LIN | Simple sensors and actuators | Low-cost subnetworks |
| FlexRay | Legacy safety-critical control | Less common in new platforms |
| Automotive Ethernet (100BASE-T1, 1000BASE-T1, 10BASE-T1S) | High-bandwidth domains, central compute | Used for diagnostics over IP and software loading |

Diagnostics standards used at EOL include UDS (Unified Diagnostic Services, ISO 14229), ISO-TP (ISO 15765, transport over CAN), and Diagnostics over IP (DoIP, ISO 13400), which carries UDS over Ethernet. DoIP uses port 13400 for vehicle discovery (UDP) and diagnostic data (TCP), with a TLS option on a separate port [Unverified]. An activation line signals the vehicle to bring up its Ethernet interface.

#### Flashing and the Software-Defined Vehicle

Conventional end-of-line flashing, where all ECUs are programmed at the end of the line, is increasingly unsuitable for the growing amounts of data, complex dependencies, mixed physics and protocols, and traceability requirements. A 2026 SAE World Congress paper describes the exponential growth of software payloads and the necessary migration to offline and parallel workflows, tied closely to automated and robot-assisted production with cybersecurity and verifiability requirements. It also describes end-to-end flashing ecosystems in which updates happen on the line, in warehouses, yards, at suppliers and in service. A supplier of flashing systems reports that up to 90 percent of new vehicle functions are already implemented in software (a vendor claim), and describes offline, parallel and just-in-time flashing supported by a central vehicle lifecycle database. Another vendor notes that conventional laptop and USB-based manual flashing at separate stations introduces inconsistencies, cost and safety risks, and describes use cases including pre-production ECU personalization, production-line flashing through a gateway or diagnostic connector with policy-driven station authorization, and yard conformance sweeps that produce digitally signed per-VIN conformity records. Treat vendor descriptions as examples of approaches, not endorsements.

Flash time follows from payload size $S$ (bytes) and effective throughput $R_{eff}$ (bit/s):

$$t_{flash} = \frac{8S}{R_{eff}}$$

If flashing at a station must keep pace with the line, the number of parallel stations required is:

$$N_{stations} = \left\lceil \frac{t_{flash}}{T_{takt}} \right\rceil$$

Effective throughput is usually well below link speed because of protocol overhead, ECU memory write speed and verification time, so measure it for each ECU type.

```mermaid
sequenceDiagram
    participant FS as Flash Station
    participant GW as Vehicle Gateway ECU
    participant ECU as Target ECU
    participant MES as MES and Software Server
    FS->>MES: Request approved software package for VIN
    MES-->>FS: Signed package and manifest
    FS->>GW: DoIP vehicle identification request
    GW-->>FS: Vehicle announcement with VIN
    FS->>GW: Routing activation request
    GW-->>FS: Routing activation response
    FS->>ECU: UDS session control (programming)
    FS->>ECU: UDS security access (seed and key)
    FS->>ECU: UDS request download
    loop Data blocks
        FS->>ECU: UDS transfer data
        ECU-->>FS: Positive response
    end
    FS->>ECU: UDS request transfer exit
    FS->>ECU: UDS routine control (verify signature or checksum)
    FS->>ECU: UDS ECU reset
    FS->>MES: Report result and per-VIN record
```

The common UDS services involved are DiagnosticSessionControl (0x10), SecurityAccess (0x27), RequestDownload (0x34), TransferData (0x36), RequestTransferExit (0x37), RoutineControl (0x31) and ECUReset (0x11).

**Key Points**

- Software volume, not line speed, is the main driver for moving flashing off the critical path of the line.
- Strategies include pre-flashing ECUs before installation, flashing in parallel at several stations, and delivering only variant-specific data late in the process.
- Flash stations need authenticated software packages, controlled access to keys and complete audit records, because they write security-relevant software into each vehicle.

### Time Synchronization and Determinism

- **Motion synchronization:** press lines, transfer systems and coordinated robot or axis moves use hardware-timed mechanisms such as EtherCAT distributed clocks, PROFINET IRT and CIP Sync/Motion (IEEE 1588 PTP based).
- **Event timestamps:** traceability and diagnostics benefit from consistent clocks. NTP typically achieves millisecond-level accuracy on a LAN, while PTP with hardware timestamping achieves sub-microsecond accuracy.
- **Time-Sensitive Networking (TSN):** the IEEE 802.1 family that adds time synchronization (802.1AS), scheduled traffic (802.1Qbv) and seamless redundancy (802.1CB) to Ethernet bridging. As early as 2018, an automation vendor's article argued that OPC UA over TSN could unify automotive production networks, citing its publish/subscribe model and automatic network configuration, and described multi-vendor testbeds and prototypes at that time. TSN availability and interoperability vary by vendor and firmware, so validate in a pilot.

### Data Layer and Traceability

- **MES integration:** the MES supplies the build order and per-vehicle attributes, and receives results. OPC UA, MQTT, REST and database interfaces are all used, with the OEM's MES vendor often dictating the interface.
- **Quality data formats:** automotive quality systems commonly use the Q-DAS AQDEF format for measurement results.
- **Test data:** ASAM standards (for example MDF for measurement data and ODS for test data management) are common in powertrain and test environments.
- **Data spaces:** initiatives such as Catena-X define data exchange between automotive partners. For production network designers, these act as northbound consumers of plant data, which makes data governance and access control part of the architecture [Inference].
- **Design rule:** separate control traffic from data traffic. Results should flow through brokers or gateways in the IDMZ, not by routing control networks to enterprise systems.

### Software-Defined Factory

A software-defined factory moves control logic from fixed hardware controllers to centrally managed, virtualized compute, with the network configured by policy. Audi has described building such a software-defined factory with partners. The stated core challenge was virtualizing critical real-time applications such as PLCs while preserving precision, safety and microsecond-level latency without disturbing robot motion. The description says centralized control logic enables faster deployment and updates, that network policies roll out across the network, and that Audi plans to extend the solution across its brand group and integrate AI. This is a single company's account, so read it as an example of the direction rather than a general result.

Network requirements for virtualized control, based on standard engineering practice [Inference]:

- Deterministic latency and bounded jitter between virtual controllers and field devices, typically requiring TSN features or dedicated paths.
- Accurate time synchronization (PTP) across compute and field devices.
- Redundant, policy-managed fabric with fast failover.
- Strict segmentation and monitoring, because compromise of a central controller affects many cells.

### Battery and EV Production

Electric vehicle production adds battery cell, module and pack manufacturing. Characteristics:

- **Cell manufacturing** combines continuous web-based processes (coating, calendering) with discrete steps (stacking or winding, formation, aging), which requires both motion-grade synchronization and process-style data handling.
- **Module and pack assembly** involves laser welding, adhesive dispensing, leak testing and high-voltage EOL tests, with per-cell and per-module traceability.
- **Data volume** is high, because each cell may carry a test and process record that follows it into the pack.
- **Safety** requirements include dry-room environments, thermal events and high-voltage work, which affect equipment protection and safety-system design.

The same plant network principles apply, with extra emphasis on high-speed motion networks, deterministic vision, and large-scale traceability storage.

### Cybersecurity and Compliance

| Topic | Relevance to production |
| --- | --- |
| IEC 62443 | Zone-and-conduit design, component and system security requirements |
| TISAX | Information security assessment framework used between automotive partners |
| ISO/SAE 21434 | Cybersecurity engineering for road vehicles, which touches production processes such as key provisioning |
| UNECE R155 and R156 | Vehicle type-approval rules on cybersecurity management and software updates, which create expectations for secure programming and records in production [verify scope against current text] |

Practical controls:

- Segment cells and shops, with an IDMZ between production and enterprise networks.
- Restrict flash stations and their software servers, sign packages and log every programming event.
- Control remote access from equipment suppliers through managed gateways with approval and logging.
- Monitor passively for asset discovery and anomalies, and keep configuration backups for fast restoration.
- Plan for incident recovery, since a cyber incident at an automotive plant can stop production for extended periods. Restoration depends on tested backups and a clear sequence for bringing zones back online.

### Availability Engineering and Operations

#### Practices That Shorten Repair Time

- Topology-based device naming so a replacement device takes over its predecessor's identity without engineering tools.
- Automatic configuration backup and restore for switches, PLCs, drives and IO-Link devices.
- Pre-configured spare switches and a documented swap procedure.
- Network monitoring with SNMP, LLDP-based topology and protocol diagnostics, displayed so maintenance staff can find a fault by line position.
- Standard station templates so fault patterns repeat and are recognized.

#### Troubleshooting Guide

| Symptom | Likely causes | First checks |
| --- | --- | --- |
| Station faults after ring reconfiguration | Recovery time longer than watchdog | Ring profile vs $T_{wd}$ |
| Robot cell faults at tool change | Fast start-up not configured, device naming conflict | Start-up settings, device names |
| Torque results missing in MES | Result buffer full or link outage without store-and-forward | Station buffer settings, uplink status |
| Intermittent device dropouts | Connector damage, EMC, duplicate addresses | Port error counters, address conflicts |
| Flash stations fall behind takt | Low effective throughput, verification time, serialization | Measured throughput, parallelization |
| Vision frame loss | Link overload or buffer limits | Bandwidth calculation, VLAN isolation |
| Wireless AGV dropouts | Roaming gaps, coverage holes | Signal survey, roaming parameters |

### Case Studies

The cases below are representative reference architectures, not reports on specific plants.

#### Case 1: Body Shop

**Scenario:** a BIW line with hundreds of robots, framing stations and joining systems, typically sharing a common safety concept.

| Concern | Typical approach |
| --- | --- |
| Node count | Standard station templates, strict naming and IP plan |
| Robot tool changers | Fast start-up on PROFINET or equivalent quick-connect features on EtherNet/IP |
| Safety | Zone-based safety with PROFIsafe or CIP Safety on the same infrastructure |
| Weld and joining data | Local buffering at the station, forwarding to MES |
| Fault isolation | Cell-level zones with redundant line rings |

Risk: a single ring failure that exceeds watchdog tolerance halts many stations. Mitigation: size the ring recovery against watchdog times and segment long lines into several rings.

#### Case 2: Final Assembly and End-of-Line

**Scenario:** a 60 JPH final assembly line ending in diagnostic, flashing and calibration stations.

- Station networks handle tools, skillets and identification, with MES-supplied build data at each station.
- EOL stations connect to the vehicle via diagnostic connectors, using DoIP for Ethernet-capable vehicles and CAN-based diagnostics for legacy ECUs.
- Software distribution relies on a controlled server with signed packages. Flashing is partly moved offline or parallel to protect takt (see worked example).
- Records for each ECU programming event are stored per VIN.

#### Case 3: Battery Pack Line

**Scenario:** a pack assembly line receiving cells and modules and producing tested packs.

- High-speed motion and laser welding use deterministic fieldbus or motion networks.
- Leak, insulation and high-voltage tests produce per-pack records linked to cell and module data.
- Traceability data volume requires scalable storage and reliable forwarding.
- Safety includes high-voltage work zones and thermal monitoring, integrated with the plant safety architecture.

#### Case 4: Software-Defined Production Cells

**Scenario:** a plant moves part of its control logic to virtualized PLCs on centralized compute, as described in public accounts from manufacturers and network vendors.

- The network becomes part of the control system, so redundancy, time synchronization and latency budgets are verified like control loops.
- Policy-based network automation replaces manual switch configuration.
- Segmentation and monitoring protect a larger blast radius.
- A phased migration (non-critical cells first) allows validation before moving safety-critical or high-speed functions [Inference].

### Worked Examples

**Example**

A script for line stop cost, series availability, flash-station sizing and daisy-chain latency:

```python
import math

# 1. Takt and stop cost (assumed margin is illustrative)
jph = 60
takt_s = 3600 / jph
margin_per_vehicle = 2500  # assumption, USD of contribution margin per vehicle
print(f"Takt time at {jph} JPH: {takt_s:.1f} s")
for stop_min in (1, 10, 30):
    lost = jph / 60 * stop_min * margin_per_vehicle
    print(f"Stop of {stop_min} min -> {lost:,.0f} USD margin at risk")

# 2. Series availability of unbuffered stations
for n in (10, 50, 100):
    a_line = 0.995 ** n
    print(f"Series availability, {n} stations at 99.5% each: {a_line * 100:.1f}%")

# 3. Flash time and parallel stations for a 2 GB payload (assumed effective rates)
payload_gb = 2.0
links = {
    "CAN FD (1 Mbit/s effective)": 1e6,
    "DoIP 100BASE-T1 (50 Mbit/s effective)": 50e6,
    "DoIP 1000BASE-T1 (400 Mbit/s effective)": 400e6,
}
for name, bps in links.items():
    t = payload_gb * 8e9 / bps
    stations = math.ceil(t / takt_s)
    print(f"{name}: {t:,.0f} s, parallel stations needed: {stations}")

# 4. Daisy-chain latency
n_hops = 30
t_ser_us = 64 * 8 / 100e6 * 1e6
t_sw_us = 3.0  # assumed switching delay per device
path_us = n_hops * (t_ser_us + t_sw_us)
print(f"Daisy chain of {n_hops} devices: {path_us:.1f} us end to end")
```

**Output**

```text
Takt time at 60 JPH: 60.0 s
Stop of 1 min -> 2,500 USD margin at risk
Stop of 10 min -> 25,000 USD margin at risk
Stop of 30 min -> 75,000 USD margin at risk
Series availability, 10 stations at 99.5% each: 95.1%
Series availability, 50 stations at 99.5% each: 77.8%
Series availability, 100 stations at 99.5% each: 60.6%
CAN FD (1 Mbit/s effective): 16,000 s, parallel stations needed: 267
DoIP 100BASE-T1 (50 Mbit/s effective): 320 s, parallel stations needed: 6
DoIP 1000BASE-T1 (400 Mbit/s effective): 40 s, parallel stations needed: 1
Daisy chain of 30 devices: 243.6 us end to end
```

The effective throughput values and the margin per vehicle are assumptions chosen for illustration, so substitute measured values. The result shows why large payloads cannot be flashed over CAN at line pace, and why moderate Ethernet speeds still require parallel stations or offline pre-flashing at a 60-second takt.

**Example**

A station template fragment for a standard line cell:

```yaml
station_template:
  name_pattern: "<shop>-<line>-<station>"       # e.g. BODY-L2-S045
  zone: cell
  addressing:
    subnet: "10.<shop_id>.<line_id>.0/24"
    plc: ".10"
    robot: ".21"
    io_blocks: ".30-.49"
    reserved_spares: ".200-.220"
  vlans:
    control: 10
    safety: 11
    vision: 20
    diagnostics: 30
  redundancy:
    line_ring: MRP_10ms_profile
    watchdog_factor_min: 10        # verify against update time and ring profile
  safety:
    protocol: PROFIsafe             # or CIP Safety per plant standard
  data:
    results_buffer: store_and_forward
    mes_interface: OPC_UA
  security:
    uplink_policy: allowlist_only
    unused_ports: disabled
```

Platform choices (protocol, ring profile, VLAN numbers) differ between plants and follow the OEM's specification.

### Trends

- **Software payload growth** pushes flashing off the critical path through offline, parallel and just-in-time strategies and lifecycle-wide software management.
- **Centralized vehicle compute** changes what must be programmed at the plant and how often software changes between vehicle releases.
- **Virtualized control** and TSN-capable infrastructure move toward software-defined factories, with pilots reported by individual manufacturers.
- **Single-pair Ethernet** extends Ethernet to sensor level in new equipment.
- **AI-based quality inspection** increases vision bandwidth and edge compute at stations.
- **Regional diversification of production** keeps multi-protocol support valuable, since equipment is deployed under different regional standards.
- **Regulation** (vehicle cybersecurity and software update rules) increases traceability and key-handling requirements in production.

**Conclusion**

Automotive production networks combine real-time machine control, safety communication, mixed-model data delivery and vehicle-level diagnostics in one tightly paced environment. Protocol choice largely follows regional and OEM controller standards, with PROFINET, EtherNet/IP and EtherCAT carrying most new nodes. The main design challenges are keeping serial-line availability high through fast fault isolation and repair, matching redundancy recovery to controller tolerances, keeping software flashing off the critical path as payloads grow, and protecting an increasingly software-defined plant. Standard station templates, store-and-forward data handling, and measured rather than assumed throughput figures turn these principles into reliable lines.

**Related Topics**

- DoIP, UDS and secure flashing architectures
- PROFINET Fast Start-Up and robot tool changer integration
- Functional safety communication (PROFIsafe, CIP Safety, FSoE, OPC UA Safety)
- VDA 5050 and AGV fleet integration
- Private 5G and Wi-Fi roaming for plant mobility
- OPC UA over TSN and virtualized PLC architectures
- IEC 62443 zone-and-conduit design for automotive plants
- Battery cell and pack manufacturing data architectures
- Traceability data models and quality data exchange (AQDEF, ASAM)