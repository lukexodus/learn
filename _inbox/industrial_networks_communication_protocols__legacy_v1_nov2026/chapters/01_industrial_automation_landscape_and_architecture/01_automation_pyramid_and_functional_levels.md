## Automation Pyramid and Functional Levels


### Introduction

The **automation pyramid** (also called the automation hierarchy or ISA-95 functional hierarchy) is a layered reference model that organizes the functions, devices, and communication networks of an industrial enterprise into levels. Each level has a distinct purpose, time scale, data volume, and set of communication requirements. Lower levels execute fast, deterministic, small-payload control tasks. Upper levels execute slower, data-rich planning and management tasks.

The model is used to:

- Partition responsibilities among devices and software systems.
- Select suitable network technologies and protocols for each level.
- Define interfaces between operational technology (OT) and information technology (IT).
- Structure cybersecurity zones and conduits.

Two closely related models are often mentioned together:

| Model | Origin | Levels | Focus |
| --- | --- | --- | --- |
| Classic automation pyramid | Industry practice, vendor literature | 5 (field to ERP) | Functional division and protocol selection |
| ISA-95 / IEC 62264 | ISA and IEC standards | 5 levels (0 to 4) | Enterprise-control system integration, activity models, data exchange |
| Purdue Enterprise Reference Architecture (PERA) / Purdue model | Purdue University (1990s) | Levels 0 to 5, with a DMZ commonly drawn between 3 and 4 | Network segmentation and security architecture |

Numbering and naming vary across publications. Some sources number the pyramid from the top down, and some merge or split levels. The mapping below follows the common ISA-95 numbering with Level 0 at the bottom.

### The Five-Level Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 520" role="img" aria-label="Automation pyramid and functional levels">
<rect x="0" y="0" width="860" height="520" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Automation Pyramid and Functional Levels (svg_diagram)</text>
<polygon points="430,50 520,50 540,110 320,110 340,50 430,50" fill="#d9d2e9" stroke="#674ea7" stroke-width="1.5" />
<text x="430" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 4 - Enterprise</text>
<text x="430" y="95" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ERP, SCM, cloud analytics</text>
<polygon points="320,115 540,115 570,185 290,185" fill="#dbe8fb" stroke="#2b5797" stroke-width="1.5" />
<text x="430" y="142" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 3 - Operations / MES</text>
<text x="430" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Scheduling, batch, quality, historian</text>
<polygon points="290,190 570,190 600,260 260,260" fill="#e2f0d9" stroke="#548235" stroke-width="1.5" />
<text x="430" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 2 - Supervisory</text>
<text x="430" y="237" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SCADA, HMI, alarm management</text>
<polygon points="260,265 600,265 630,335 230,335" fill="#fff2cc" stroke="#bf9000" stroke-width="1.5" />
<text x="430" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 1 - Control</text>
<text x="430" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC, DCS controller, RTU, safety controller</text>
<polygon points="230,340 630,340 660,410 200,410" fill="#fce4d6" stroke="#c55a11" stroke-width="1.5" />
<text x="430" y="367" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Level 0 - Field</text>
<text x="430" y="387" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sensors, actuators, drives, remote I/O</text>
<line x1="720" y1="400" x2="720" y2="60" stroke="#444444" stroke-width="2" marker-end="url(#arrP)" />
<text x="745" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111" transform="rotate(90 745 230)">Time scale and data aggregation increase</text>
<line x1="140" y1="60" x2="140" y2="400" stroke="#444444" stroke-width="2" marker-end="url(#arrP)" />
<text x="115" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111" transform="rotate(-90 115 230)">Determinism and speed requirements increase</text>

<text x="430" y="445" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Vertical integration: data flows up (status, production data) and down (setpoints, recipes, orders)</text>

<text x="430" y="470" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Horizontal integration: peer exchange within a level (controller to controller, MES to MES)</text>

</svg>

### Level 0: Field Level (Process)

The field level is the physical interface to the process. It contains the devices that measure physical quantities and act on the process.

**Typical devices**

- Sensors: proximity switches, encoders, temperature, pressure, level, and flow transmitters.
- Actuators: valves, contactors, solenoids, motors, and variable-frequency drives.
- Remote I/O blocks and I/O-Link masters.
- Smart field instruments with embedded diagnostics.

**Signals and interfaces**

| Signal Type | Examples | Characteristics |
| --- | --- | --- |
| Binary (discrete) | 24 V DC on/off | Simple, fast, one signal per pair of conductors |
| Analog | 4-20 mA, 0-10 V | Continuous value, susceptible to noise and drift |
| Digital serial | HART (over 4-20 mA), IO-Link, AS-Interface | Adds parameters and diagnostics |
| Fieldbus | PROFIBUS DP/PA, Foundation Fieldbus, Modbus RTU, CANopen | Multi-drop, many devices per segment |
| Industrial Ethernet | PROFINET, EtherNet/IP, EtherCAT | High speed, device-level connectivity |

**Communication characteristics**: small payloads (bits to a few bytes), cycle times from microseconds to a few milliseconds, very high determinism, and low cost per node. Environmental robustness (temperature, vibration, electromagnetic compatibility, ingress protection) is a primary requirement.

### Level 1: Control Level

The control level executes the control logic that reads inputs from the field, computes outputs, and drives the process. It is a real-time layer.

**Typical devices**

- Programmable logic controllers (PLCs), commonly programmed with the IEC 61131-3 languages (Ladder Diagram, Function Block Diagram, Structured Text, Instruction List, Sequential Function Chart).
- Distributed control system (DCS) controllers for continuous processes.
- Remote terminal units (RTUs) for geographically distributed assets.
- Motion controllers, CNC controllers, and robot controllers.
- Safety controllers (safety PLCs) executing safety functions.

**Controller execution model**

A PLC typically runs a cyclic scan:

```plaintext
1. Read inputs  -> input image table
2. Execute user program (logic, PID, sequences)
3. Write output image table -> physical outputs
4. Communications and housekeeping
5. Repeat (scan time T_scan)
```

The scan time $T_{scan}$ affects the maximum reaction speed. For a discrete event arriving just after the input image is captured, the worst-case delay before the output responds is approximately:

$$T_{worst} \approx 2\,T_{scan} + T_{in} + T_{out}$$

where $T_{in}$ and $T_{out}$ are input and output module delays. Actual behavior varies by controller architecture and configuration.

**Communication characteristics**: cyclic, deterministic exchange with field devices (cycle times typically 0.25 ms to 100 ms), peer-to-peer exchange with other controllers, and acyclic services for parameterization. Common networks are PROFINET, EtherNet/IP, EtherCAT, POWERLINK, CC-Link IE, and Modbus TCP.

### Level 2: Supervisory Level

The supervisory level provides operators with visibility of and interaction with the process. It collects data from many controllers, presents it, and sends setpoints and commands.

**Typical systems**

- Human-machine interfaces (HMIs), local panels, and operator stations.
- SCADA (Supervisory Control and Data Acquisition) servers and clients.
- Alarm and event management systems.
- Engineering and maintenance workstations.
- Local historians and data concentrators.

**Main functions**

| Function | Description |
| --- | --- |
| Visualization | Process graphics, trends, dashboards |
| Alarm management | Prioritization, annunciation, acknowledgment, logging |
| Setpoint and command entry | Operator changes to recipes, setpoints, and modes |
| Data acquisition | Polling or subscribing to controller tags |
| Trending and short-term archiving | Time-series storage for analysis |

**Communication characteristics**: update times of roughly 100 ms to several seconds, larger payloads, tag-based access, and support for client/server or publish/subscribe models. Common protocols include OPC UA, OPC Classic (DCOM-based), Modbus TCP, DNP3 and IEC 60870-5-104 (in utilities and telecontrol), and vendor-specific Ethernet protocols. Reliability and data consistency matter more than microsecond determinism.

### Level 3: Operations Management (MES)

The operations level coordinates production activities across the plant. It converts business orders into executable production work and returns production results.

**Typical systems**

- Manufacturing Execution Systems (MES) and Manufacturing Operations Management (MOM).
- Batch management systems (for example, following ISA-88 batch control concepts).
- Production scheduling and dispatching.
- Quality management and laboratory information systems (LIMS).
- Plant historians and performance analysis tools.
- Maintenance management systems (CMMS).

**ISA-95 activity categories**: production operations management, maintenance operations management, quality operations management, and inventory operations management. These are the four operations categories defined in the ISA-95 model.

**Communication characteristics**: time scales of seconds to hours, database-oriented exchange, and message-based integration. Typical technologies include OPC UA, SQL/ODBC interfaces, web services (REST, SOAP), and message brokers (MQTT, AMQP). Standard IT networking and security practices apply, usually with a firewall boundary to Level 2.

### Level 4: Enterprise and Business Level

The enterprise level handles business planning and logistics, such as order management, supply chain, finance, and corporate analytics.

**Typical systems**

- Enterprise Resource Planning (ERP).
- Supply Chain Management (SCM) and Customer Relationship Management (CRM).
- Product Lifecycle Management (PLM).
- Corporate data warehouses and cloud analytics platforms.

**Communication characteristics**: standard IT protocols (TCP/IP, HTTPS, SQL, REST), no real-time requirements, large data volumes, and time scales of minutes to months. The model often adds a Level 5 (corporate or cloud) in the Purdue model for external connectivity.

### Summary Comparison of Levels

| Level | Name | Typical Devices | Time Scale | Typical Protocols | Dominant Requirement |
| --- | --- | --- | --- | --- | --- |
| 4 | Enterprise | ERP, SCM, cloud | Minutes to months | HTTPS, SQL, REST, AMQP | Integration, security |
| 3 | Operations | MES, batch, historian | Seconds to hours | OPC UA, SQL, MQTT, web services | Data integrity, scheduling |
| 2 | Supervisory | SCADA, HMI | 100 ms to seconds | OPC UA, Modbus TCP, DNP3 | Availability, usability |
| 1 | Control | PLC, DCS, RTU | 0.25 ms to 100 ms | PROFINET, EtherNet/IP, EtherCAT | Determinism |
| 0 | Field | Sensors, actuators, drives | µs to ms | IO-Link, AS-i, HART, PROFIBUS, 4-20 mA | Robustness, low cost |

### Data Flow Between Levels

**Vertical flows**

- Upward: measured values, alarms, equipment states, production counts, and energy data.
- Downward: production orders, recipes, setpoints, schedules, and control commands.

**Horizontal flows**

- Controller to controller (interlocks, handshakes, shared data).
- MES to MES or between plants.
- Historian replication.

```mermaid
flowchart TB
    L4["Level 4: Enterprise (ERP, SCM)"]
    L3["Level 3: Operations (MES, Batch, Historian)"]
    L2["Level 2: Supervisory (SCADA, HMI)"]
    L1["Level 1: Control (PLC, DCS, RTU)"]
    L0["Level 0: Field (Sensors, Actuators, Drives)"]

    L4 -->|"Production orders, schedules"| L3
    L3 -->|"Work instructions, recipes"| L2
    L2 -->|"Setpoints, commands"| L1
    L1 -->|"Outputs, parameters"| L0

    L0 -->|"Measurements, device status"| L1
    L1 -->|"Process values, alarms"| L2
    L2 -->|"Aggregated data, events"| L3
    L3 -->|"Production results, KPIs"| L4

    DMZ{{"Industrial DMZ / Firewall"}}
    L3 --- DMZ
    DMZ --- L4
```

### Network Segmentation and Security Mapping

The pyramid maps directly to network zones in the **Purdue model** and the **IEC 62443** zone-and-conduit approach. Zones group assets with similar security requirements, and conduits are controlled channels between zones.

| Purdue Level | Zone Description | Typical Controls |
| --- | --- | --- |
| 0 | Process / field devices | Physical access control, limited network exposure |
| 1 | Basic control | Controller hardening, access restriction, change management |
| 2 | Area supervisory control | Segmented VLANs, authenticated access, application allow-listing |
| 3 | Site operations | Firewalls, patch management, role-based access |
| 3.5 | Industrial DMZ | Brokered access, jump hosts, protocol break, data diodes in high-security cases |
| 4 and 5 | Enterprise and external | Standard IT security, cloud security controls |

A key design rule is that traffic between the enterprise network and the control network passes through a DMZ rather than directly, so that no direct session exists between Level 4 and Levels 0 to 2.

### Evolution: From Pyramid to Flatter Architectures

Modern trends challenge the strict hierarchy:

| Driver | Effect on the Pyramid |
| --- | --- |
| Industrial Ethernet and TSN | One physical network can carry control, supervisory, and IT traffic |
| OPC UA (client/server and PubSub) | Direct, secure, semantically described access from field to cloud |
| Edge computing | Analytics and control-adjacent functions executed near the machine |
| IIoT and cloud platforms | Devices and gateways stream data to cloud services, bypassing intermediate levels |
| Software-defined and virtual PLCs | Control functions run on general compute infrastructure |
| RAMI 4.0 (Reference Architecture Model Industrie 4.0) | Adds life-cycle and layer axes beyond the hierarchy axis |
| NAMUR Open Architecture (NOA) | Adds a monitoring and optimization channel parallel to the core control path in process industries |

The pyramid remains a useful conceptual model for responsibilities and security zoning, even where the physical implementation is more connected and flatter. Whether a given architecture should be considered a "pyramid" or a "network of services" is partly a matter of viewpoint [Inference].

### Worked Example: Bottling Line

**Example**

A bottling line is mapped to the functional levels.

| Level | Elements | Information Exchanged |
| --- | --- | --- |
| 0 | Photoelectric bottle sensors, capping torque sensor, filler valves, conveyor drives | Bottle present, torque value, valve open command |
| 1 | PLC running filler sequence, cap torque check, and conveyor speed control; safety PLC for guard doors | Cyclic I/O at 4 ms over PROFINET; interlock signals |
| 2 | Line HMI and SCADA station | Line state, reject counts, alarms, recipe selection |
| 3 | MES with production orders, OEE calculation, and batch genealogy | Order start, good and reject counts, downtime reasons |
| 4 | ERP with sales orders and inventory | Order quantity, completion confirmation |

*Event trace for a reject:*

1. A fill-level sensor (Level 0) reports an underfilled bottle.
2. The PLC (Level 1) sets a reject flag, activates the diverter within the scan cycle, and increments the reject counter.
3. The SCADA (Level 2) displays the reject count and raises an alarm if the reject rate exceeds a threshold.
4. The MES (Level 3) records the reject against the batch and recalculates quality and OEE.
5. The ERP (Level 4) updates stock and cost based on confirmed good output.

**OEE calculation at Level 3**

$$OEE = A \times P \times Q$$

where $A$ is availability, $P$ is performance, and $Q$ is quality. With $A = 0.90$, $P = 0.95$, and $Q = 0.98$:

$$OEE = 0.90 \times 0.95 \times 0.98 \approx 0.838$$

**Output**

| Metric | Value |
| --- | --- |
| Availability | 90% |
| Performance | 95% |
| Quality | 98% |
| OEE | about 83.8% |

The values are illustrative and depend on how the plant defines planned production time and ideal cycle time.

### Mapping Networks to Levels

```plaintext
Level 4/5   Corporate LAN / WAN / Cloud       (Ethernet, TCP/IP, HTTPS)
|
[Industrial DMZ - firewalls, historian mirror, jump host]
|
Level 3     Site operations network           (Ethernet, TCP/IP, OPC UA, SQL)
|
Level 2     Supervisory / plant network       (Ethernet, OPC UA, Modbus TCP, DNP3)
|
Level 1     Control network / controller bus  (PROFINET, EtherNet/IP, EtherCAT)
|
Level 0     Field network                     (IO-Link, AS-i, PROFIBUS, HART, 4-20 mA)
```

### Design Guidelines

1. **Assign each function to the lowest level that can fulfill it.** Time-critical logic belongs in the controller, not in SCADA or MES.
2. **Keep control loops local.** Closed-loop control should not depend on higher-level networks or enterprise systems.
3. **Define clear interfaces between levels.** Use standardized models (ISA-95 object models, OPC UA information models) to reduce custom integration.
4. **Segment by level and by function.** Use VLANs, firewalls, and a DMZ aligned with the Purdue/IEC 62443 zones.
5. **Match network technology to requirements.** Use deterministic protocols below Level 2 and standard IT protocols above.
6. **Plan data volume.** Aggregate and filter data as it moves upward to avoid overloading supervisory and enterprise systems.
7. **Provide redundancy where availability demands it.** Redundant controllers, rings, and servers at the levels critical to the process.
8. **Manage the lifecycle.** Field and control assets last 15 to 25 years, while IT systems refresh more often, so interfaces should tolerate version differences.

### Common Pitfalls

- Treating the pyramid as a rigid physical layout rather than a functional model.
- Allowing direct connections from the enterprise network to controllers, bypassing the DMZ.
- Placing time-critical logic in SCADA or scripts on higher-level servers.
- Mixing responsibilities across levels, which complicates maintenance and security.
- Using inconsistent level numbering between documents, which causes confusion during design reviews.
- Assuming IIoT data paths can ignore existing segmentation and security zoning.

**Key Points**

- The automation pyramid divides an industrial enterprise into five functional levels: field (0), control (1), supervisory (2), operations (3), and enterprise (4).
- Moving up the pyramid, time scales lengthen and data volumes and aggregation increase, while determinism requirements decrease.
- Level 1 controllers execute real-time control, while Level 2 provides operator visibility, Level 3 manages production operations, and Level 4 manages business planning.
- ISA-95 defines the functional hierarchy and data exchange, and the Purdue model and IEC 62443 map it onto network segmentation and security zones.
- Data flows vertically (orders and setpoints down, measurements and results up) and horizontally within a level.
- Edge computing, OPC UA, TSN, and IIoT are flattening the physical architecture, but the pyramid remains useful as a conceptual and security model.
- Numbering and naming differ among sources, so confirm the convention in any given document.

**Conclusion**

The automation pyramid provides a shared vocabulary for describing where each automation function lives, what time scale it runs on, and which networks and protocols serve it. Using the model, designers allocate control to the fastest and most robust layer, route information upward in aggregated form, separate zones with controlled conduits, and choose protocols that fit each level's requirements. Even as modern architectures become flatter and more connected, the functional level concept remains a foundation for architecture, integration, and cybersecurity design.

**Related Topics**

- ISA-95 / IEC 62264 object models and activity models in detail
- ISA-88 batch control model
- Purdue Enterprise Reference Architecture and the industrial DMZ
- IEC 62443 zones, conduits, and security levels
- RAMI 4.0 and the Industrie 4.0 reference model
- NAMUR Open Architecture (NOA)
- PLC and DCS architectures and IEC 61131-3 programming
- SCADA architectures and telemetry protocols (DNP3, IEC 60870-5-104)
- OPC UA information modeling and PubSub
- Edge computing and IIoT gateways in OT networks
- Time-Sensitive Networking for converged architectures
- Network redundancy and availability design per level