## SCADA System Architecture


### Overview

Supervisory Control and Data Acquisition (SCADA) is a category of industrial control software and hardware architecture used to monitor and control geographically distributed processes and infrastructure — pipelines, power grids, water treatment networks, manufacturing lines — from centralized or hierarchical control centers. In Cyber-Physical Systems terms, SCADA is the supervisory layer that aggregates data from many distributed field devices (often including PLCs and Remote Terminal Units), presents it to human operators, and issues high-level control commands, sitting above the direct real-time control layer in the CPS/Industry 4.0 automation hierarchy.

### Layered Architecture

#### 1. Field Level (Sensors and Actuators)

The physical layer: sensors measuring process variables (pressure, flow, temperature, level) and actuators (valves, motors, pumps) performing physical actions. This layer interfaces directly with the physical process.

#### 2. Control Level (RTUs and PLCs)

**Remote Terminal Units (RTUs)** and **Programmable Logic Controllers (PLCs)** interface directly with field-level sensors/actuators, performing local data acquisition and, in many architectures, local closed-loop control. RTUs are historically associated with geographically dispersed assets (pipelines, remote wellheads) and often include ruggedized, low-power designs for remote/unmanned sites, while PLCs are more common in centralized plant environments — though the functional distinction has blurred significantly as PLC capabilities have expanded.

#### 3. Communication Level

The network infrastructure connecting field-level control devices to the central SCADA system. This may include:

- Wired fieldbuses (Modbus RTU/TCP, DNP3, PROFIBUS)
- Wireless (radio telemetry, cellular, satellite for remote sites)
- Ethernet-based industrial networks (PROFINET, EtherNet/IP)
- Wide-area networks (WAN) linking geographically dispersed sites to a central control room

#### 4. Supervisory/Control Center Level

The core SCADA software runs here, comprising:

- **SCADA Server / Master Terminal Unit (MTU)**: Polls or receives data from field devices, maintains the real-time process database (tag database), executes supervisory logic, and issues control commands.
- **Human-Machine Interface (HMI)**: Graphical operator workstations displaying process mimics (schematic diagrams of the plant/network), real-time values, alarms, and trend graphs, and providing operator control inputs.
- **Historian**: A time-series database storing historical process data for trending, reporting, regulatory compliance, and post-incident analysis.
- **Alarm Management System**: Detects abnormal conditions (out-of-range values, equipment faults) and notifies operators, often with prioritization and escalation logic.

#### 5. Enterprise/Business Level

Integration with Manufacturing Execution Systems (MES), Enterprise Resource Planning (ERP), and business intelligence/analytics platforms, typically via a demilitarized zone (DMZ) that isolates the operational technology (OT) network from the corporate information technology (IT) network for security purposes.

### SCADA Architecture Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 500" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold">SCADA System Architecture (svg_diagram)</text>

<rect x="220" y="45" width="260" height="55" fill="#d2b4de" stroke="black" stroke-width="1.5" />
<text x="350" y="68" text-anchor="middle" font-size="12" font-weight="bold">Enterprise Level</text>
<text x="350" y="85" text-anchor="middle" font-size="10">MES / ERP / Analytics</text>

<rect x="220" y="115" width="260" height="35" fill="#fadbd8" stroke="black" stroke-width="1.5" stroke-dasharray="4,2" />
<text x="350" y="137" text-anchor="middle" font-size="11" font-weight="bold">DMZ (IT/OT Security Boundary)</text>

<rect x="120" y="165" width="130" height="90" fill="#aed6f1" stroke="black" stroke-width="1.5" />
<text x="185" y="190" text-anchor="middle" font-size="11" font-weight="bold">SCADA Server</text>
<text x="185" y="205" text-anchor="middle" font-size="10">(MTU / Tag DB)</text>
<text x="185" y="222" text-anchor="middle" font-size="10">Alarm Mgmt</text>
<rect x="270" y="165" width="130" height="90" fill="#a9dfbf" stroke="black" stroke-width="1.5" />
<text x="335" y="195" text-anchor="middle" font-size="11" font-weight="bold">HMI</text>
<text x="335" y="212" text-anchor="middle" font-size="10">Operator</text>
<text x="335" y="227" text-anchor="middle" font-size="10">Workstation</text>
<rect x="420" y="165" width="130" height="90" fill="#f9e79f" stroke="black" stroke-width="1.5" />
<text x="485" y="195" text-anchor="middle" font-size="11" font-weight="bold">Historian</text>
<text x="485" y="212" text-anchor="middle" font-size="10">Time-series</text>
<text x="485" y="227" text-anchor="middle" font-size="10">Data Store</text>

<rect x="120" y="290" width="430" height="35" fill="#e8daef" stroke="black" stroke-width="1.5" />
<text x="335" y="312" text-anchor="middle" font-size="11" font-weight="bold">Communication Network (WAN/Fieldbus/Radio/Cellular)</text>

<rect x="140" y="345" width="130" height="70" fill="#f5b7b1" stroke="black" stroke-width="1.5" />
<text x="205" y="375" text-anchor="middle" font-size="11" font-weight="bold">RTU</text>
<text x="205" y="392" text-anchor="middle" font-size="10">Remote Site</text>
<rect x="400" y="345" width="130" height="70" fill="#f5b7b1" stroke="black" stroke-width="1.5" />
<text x="465" y="375" text-anchor="middle" font-size="11" font-weight="bold">PLC</text>
<text x="465" y="392" text-anchor="middle" font-size="10">Local Plant</text>

<rect x="140" y="440" width="130" height="45" fill="#d5f5e3" stroke="black" stroke-width="1.5" />
<text x="205" y="467" text-anchor="middle" font-size="10">Sensors / Actuators</text>
<rect x="400" y="440" width="130" height="45" fill="#d5f5e3" stroke="black" stroke-width="1.5" />
<text x="465" y="467" text-anchor="middle" font-size="10">Sensors / Actuators</text>

<line x1="350" y1="100" x2="350" y2="115" stroke="black" stroke-width="1.5" />
<line x1="350" y1="150" x2="350" y2="165" stroke="black" stroke-width="1.5" />
<line x1="335" y1="255" x2="335" y2="290" stroke="black" stroke-width="1.5" />
<line x1="205" y1="325" x2="205" y2="345" stroke="black" stroke-width="1.5" />
<line x1="465" y1="325" x2="465" y2="345" stroke="black" stroke-width="1.5" />
<line x1="205" y1="415" x2="205" y2="440" stroke="black" stroke-width="1.5" />
<line x1="465" y1="415" x2="465" y2="440" stroke="black" stroke-width="1.5" />
</svg>

### Data Acquisition Methods

- **Polling**: The SCADA master periodically requests data from each field device in sequence. Simple and predictable but scales poorly with a large number of devices, since total cycle time grows with device count.
- **Report by Exception (RBE)**: Field devices only transmit data when a value changes beyond a configured deadband, reducing bandwidth usage significantly — especially important over constrained WAN/radio links common in geographically distributed SCADA deployments.
- **Unsolicited reporting / event-driven**: Devices push data or alarms immediately upon a triggering event rather than waiting to be polled, common in protocols such as DNP3, which supports both polled and event-driven operation.

### Common SCADA Communication Protocols

| Protocol | Characteristics |
| --- | --- |
| **Modbus (RTU/TCP)** | Simple, widely supported, master-slave; limited built-in security |
| **DNP3** | Common in electric utilities/water; supports RBE, time-stamped events, robust for WAN links |
| **IEC 60870-5-101/104** | Common in European power utility SCADA |
| **OPC UA** | Platform-independent, secure-by-design, semantically rich; increasingly used for modern SCADA-to-enterprise integration |
| **MQTT / Sparkplug B** | Lightweight publish-subscribe, common in IIoT-oriented and newer SCADA architectures |

### Key Points

- SCADA is distinct from **Distributed Control Systems (DCS)**: SCADA traditionally emphasizes wide geographic distribution and supervisory monitoring/control with local autonomy at RTUs/PLCs, while DCS traditionally emphasizes tightly integrated, high-density control within a single plant. [Inference] This distinction has become less sharp in modern systems as SCADA and DCS platforms increasingly share architecture and vendors blend the two paradigms, so the terms are sometimes used loosely in practice.
- **Redundancy** is a standard architectural requirement for critical infrastructure SCADA: redundant SCADA servers (often in hot-standby or active-active configuration), redundant communication paths, and redundant historians protect against single points of failure.
- The **tag database** (or point database) is the central data model of the SCADA server, mapping each physical measurement or control point to a named "tag" with associated metadata (engineering units, alarm limits, scaling factors) — this abstraction is what allows the HMI, historian, and alarm system to operate on a consistent data representation regardless of underlying field protocol.
- **Alarm rationalization** (ensuring alarms are meaningful, prioritized, and not excessive) is a well-documented operational challenge in SCADA deployments; poorly rationalized alarm systems can overwhelm operators during abnormal situations, a factor implicated in several major industrial incidents. [Unverified] Specific incident attributions vary by source and are outside the scope of a general architectural overview; consult incident investigation reports for authoritative detail on particular cases.
- **IT/OT convergence** in modern Industry 4.0 architectures increasingly connects SCADA systems to cloud analytics and enterprise systems, which improves data accessibility but also expands the cybersecurity attack surface — driving adoption of DMZ architectures, unidirectional gateways (data diodes), and zero-trust network segmentation between OT and IT.

### SCADA Security Architecture Considerations

- **Purdue Enterprise Reference Architecture (PERA)** model: A widely referenced framework segmenting industrial networks into numbered levels (Level 0: physical process, Level 1: basic control/PLC, Level 2: supervisory/SCADA-HMI, Level 3: site operations/historian, Level 3.5: DMZ, Level 4/5: enterprise IT), used to structure network segmentation and firewall policy in CPS security design.
- **Unidirectional gateways / data diodes**: Hardware-enforced one-way data flow from OT to IT, physically preventing inbound traffic from reaching control systems, used in high-security critical infrastructure deployments.
- **Legacy protocol vulnerabilities**: Many SCADA protocols (classic Modbus, DNP3 without secure authentication extensions) were designed without built-in authentication or encryption, historically relying on network isolation for security — an assumption increasingly challenged as SCADA systems become more interconnected.

### Example: Report-by-Exception Data Flow

```mermaid
sequenceDiagram
    participant Field as Field Sensor
    participant RTU as RTU
    participant Comm as WAN/Radio Link
    participant SCADA as SCADA Server
    participant HMI as Operator HMI

    Field->>RTU: Continuous local sampling
    Note over RTU: Value change exceeds deadband
    RTU->>Comm: Transmit event report (RBE)
    Comm->>SCADA: Deliver timestamped value
    SCADA->>SCADA: Update tag database
    SCADA->>HMI: Push updated display/alarm
    SCADA->>SCADA: Log to Historian
```

### Conclusion

SCADA system architecture provides the supervisory layer of industrial CPS, layering field-level sensing/actuation, control-level RTUs/PLCs, communication networks, and centralized supervisory software (SCADA servers, HMIs, historians, alarm management) into a hierarchical structure suited to monitoring and controlling geographically distributed or complex processes. Modern SCADA architectures increasingly integrate with enterprise IT and cloud analytics under Industry 4.0 initiatives, which raises both the value of the data and the cybersecurity stakes, driving adoption of structured network segmentation models such as the Purdue Reference Architecture and increasingly secure-by-design protocols like OPC UA.

**Related Topics**

- Purdue Enterprise Reference Architecture and OT/IT network segmentation
- DNP3 and Modbus protocol deep dive
- Historian databases and time-series data management
- Alarm management and rationalization practices
- SCADA cybersecurity: unidirectional gateways, IEC 62443
- Human-Machine Interface (HMI) design principles
- Redundancy and high-availability SCADA server architectures
- IT/OT convergence and cloud-connected SCADA (IIoT integration)