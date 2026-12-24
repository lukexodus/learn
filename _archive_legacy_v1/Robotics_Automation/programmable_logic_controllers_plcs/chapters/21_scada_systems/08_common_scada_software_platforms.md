## Common SCADA Software Platforms


### Overview

SCADA (Supervisory Control and Data Acquisition) software is the supervisory layer that sits above PLCs, RTUs, and other field controllers. It collects data from those devices through industrial communication protocols, presents it on operator screens (graphics, trends, alarms), stores it in a historian, and lets operators send setpoints and commands back down to the controllers. The PLC executes deterministic, real-time control logic; the SCADA platform provides visibility, supervision, data logging, and integration with enterprise systems.

Dozens of SCADA products exist. They differ in licensing, architecture, protocol support, scalability, scripting model, and vendor ecosystem. This reference covers the most widely deployed platforms, the criteria used to compare them, and how each typically connects to PLCs.

**Key Points**

- A SCADA platform is not a PLC replacement. Control-critical and safety-critical logic stays in the PLC (or a safety controller); SCADA supervises.
- Platform choice is usually driven by the installed PLC brand, licensing model, scalability needs, IT/OT integration requirements, and available in-house skills.
- Product names, editions, licensing terms, and feature sets change frequently (vendor rebranding and acquisitions are common). Confirm current details against vendor documentation before making design or purchasing decisions.

---

### Core Architecture of a SCADA Platform

Regardless of vendor, most platforms share the same logical building blocks.

```mermaid
flowchart TD
    A[Field devices: sensors, actuators, drives] --> B[PLCs / RTUs]
    B --> C[Communication drivers: OPC UA, Modbus, EtherNet/IP, S7, MQTT]
    C --> D[SCADA server: tag engine, alarm engine, scripting]
    D --> E[Historian / database]
    D --> F[HMI clients: thick client, web, mobile]
    D --> G[Enterprise integration: MES, ERP, cloud, REST/SQL]
```

| Component | Function |
| --- | --- |
| Communication drivers / connectors | Poll or subscribe to PLC data using protocols such as OPC UA, OPC DA (legacy), Modbus TCP/RTU, EtherNet/IP, PROFINET/S7 protocols, DNP3, IEC 60870-5-104, IEC 61850, MQTT, BACnet |
| Tag database | Central list of data points (name, data type, scaling, alarm limits, address mapping) |
| Alarm and event engine | Detects limit violations and state changes, manages acknowledgment, priorities, and logging |
| Historian | Stores time-series data (commonly in SQL databases or dedicated time-series stores) |
| Graphics / HMI runtime | Displays process screens, faceplates, trends, and alarm summaries |
| Scripting engine | Automates logic at the supervisory level (for example Python, VBScript, C#, JavaScript, depending on the platform) |
| Security and user management | Role-based access, authentication (often integration with Active Directory), audit trails |
| Redundancy and failover | Primary/standby servers or clustering for high availability |

---

### Selection Criteria

| Criterion | Questions to Ask |
| --- | --- |
| PLC/protocol compatibility | Does the platform have native drivers for the installed PLCs, or does it rely on OPC UA? |
| Scalability | How many tags, clients, and sites can it support? Does licensing scale by tag count, client count, or server? |
| Licensing model | Per-tag, per-client, per-server, unlimited tags, subscription, or perpetual? |
| Architecture | Server/client, web-based, thin-client, cloud-hosted, edge deployment? |
| Redundancy | Built-in server redundancy and store-and-forward for historian data? |
| Openness | Support for OPC UA, MQTT, REST APIs, SQL, and third-party integrations? |
| Development environment | Ease of building screens, reusable templates, scripting language, version control support |
| Cybersecurity | Encryption, certificate handling, role-based access, patching cadence, alignment with IEC 62443 practices |
| Ecosystem and support | Local integrators, training, documentation, community |
| Total cost of ownership | Licensing, hardware, upgrades, support contracts, engineering effort |

---

### Common Platforms

#### Inductive Automation Ignition

**Overview**: a modular, server-based SCADA/IIoT platform built on Java and commonly deployed on Windows or Linux. Clients are launched through web-deployed applications (Vision) or run in a browser (Perspective).

**Architecture and features**

- Central **gateway** server hosts device connections, tag engine, alarming, historian, scripting, and web services.
- Modules add capability: Vision (desktop client), Perspective (web/mobile), SQL Bridge, Reporting, Alarm Notification, and others. Module availability varies by edition.
- Uses **Python (Jython)** scripting in the gateway and clients (Ignition 8.x; scripting engine details can change across versions).
- Ships with OPC UA server functionality and drivers for multiple PLC families; supports MQTT through third-party modules.
- Stores configuration and historian data in external SQL databases (for example PostgreSQL, MySQL, Microsoft SQL Server).

**Licensing**: historically server-based with unlimited tags and clients, with modules licensed individually. Check current licensing and edition structure with the vendor.

**Typical use**: multi-vendor plants, manufacturing, water/wastewater, energy, and IIoT/edge deployments.

**Example: Ignition gateway script (Jython) reading a tag and writing a setpoint**

```python
# Gateway or client script (Ignition Jython environment)
# Read current tank level
level = system.tag.readBlocking(["[default]Plant/Tank1/Level"])[0].value

# If level is low, request pump start via PLC tag
if level is not None and level < 20.0:
    system.tag.writeBlocking(["[default]Plant/Tank1/PumpStartRequest"], [True])
```

Function names and tag-path syntax are version-dependent; confirm against the documentation for the deployed release.

---

#### Siemens WinCC (including WinCC Unified, WinCC Professional/Advanced, and WinCC OA)

**Overview**: Siemens offers several HMI/SCADA products, integrated with the TIA Portal engineering environment.

| Product | Position |
| --- | --- |
| WinCC Basic / Comfort / Advanced | Panel-based and PC-based HMI engineered in TIA Portal |
| WinCC Professional | PC-based runtime for larger HMI/SCADA applications within TIA Portal |
| WinCC Unified | Newer web-technology-based visualization platform (HTML5/SVG-based clients) engineered in TIA Portal |
| WinCC V7 | Classic PC-based SCADA system with its own configuration environment |
| WinCC Open Architecture (OA) | Highly scalable, open SCADA system (originally ETM's PVSS) for large distributed and utility applications |

**Strengths**

- Tight integration with Siemens S7 controllers (shared tags, symbolic access, diagnostics).
- Process Historian and Information Server options for long-term archiving and reporting.
- WinCC Unified uses scripting with JavaScript; WinCC V7 and Professional use C-based and VBScript scripting; WinCC OA uses its own control language (CTRL) [details vary by product and version].

**Considerations**: product family is broad, so selecting the correct product and edition matters. Licensing often depends on the number of process tags (power tags).

---

#### Rockwell Automation FactoryTalk View (SE and ME)

**Overview**: Rockwell's HMI/SCADA family for Allen-Bradley PLC environments.

- **FactoryTalk View Site Edition (SE)**: supervisory software for distributed applications, supports server/client architecture (network and local station types).
- **FactoryTalk View Machine Edition (ME)**: for PanelView Plus terminals and machine-level HMI.
- Connects to ControlLogix/CompactLogix via **FactoryTalk Linx** (formerly RSLinx Enterprise), which provides EtherNet/IP and CIP-based communications, with data server support for OPC.
- Uses **FactoryTalk Services Platform** for security, directory, and alarm/event services, and **FactoryTalk Historian** (OSIsoft PI-based lineage) for historian functionality.
- Alarm and event handling is available through FactoryTalk Alarms and Events, including PLC-based alarm instructions in Logix controllers.
- Scripting uses VBA in FactoryTalk View SE; ME uses its own macros and expressions.

**Typical use**: plants standardized on Allen-Bradley controllers, particularly in North America.

**Considerations**: vendor product lines and names evolve (for example, the newer FactoryTalk Optix platform); verify current product roadmap and support status for legacy editions.

---

#### AVEVA (Wonderware) System Platform, InTouch, and Plant SCADA

**Overview**: AVEVA offers multiple SCADA/HMI products, several with Wonderware heritage.

| Product | Description |
| --- | --- |
| AVEVA InTouch HMI | Widely used HMI/SCADA runtime for machine- and plant-level visualization |
| AVEVA System Platform | Object-oriented, centralized supervisory platform using a Galaxy repository and application objects (templates and instances) |
| AVEVA Plant SCADA (formerly Citect SCADA) | Server-based SCADA, historically strong in utilities, water, mining, and infrastructure |
| AVEVA Historian | Time-series historian with compression and store-and-forward capability |
| AVEVA Edge (formerly InduSoft Web Studio) | Lightweight HMI/SCADA for embedded and edge devices |

**Strengths**

- Object-oriented engineering in System Platform allows reusable templates for equipment types, so changes propagate to instances.
- Extensive driver ecosystem (I/O servers, OPC UA, and vendor-specific protocols).
- Strong historian and reporting offerings.

**Considerations**: the product family has been rebranded and consolidated over time, so naming can be confusing. Confirm current product names, versions, and licensing with AVEVA.

---

#### GE Vernova Proficy (iFIX, CIMPLICITY, Historian)

**Overview**: GE's automation software, now under GE Vernova, includes:

- **Proficy iFIX**: SCADA/HMI with a tag database, VBA scripting, and native drivers; widely used in manufacturing and utilities.
- **Proficy CIMPLICITY**: SCADA/HMI with a strong emphasis on scalability, event-driven design, and integration with the Proficy suite.
- **Proficy Historian**: high-speed time-series data archiving.
- **Proficy Operations Hub**: web-based HMI/analytics layer.

**Strengths**: mature historian, strong support for legacy installations, and broad driver options.

**Considerations**: ownership and branding have changed over the years [verify current product roadmap and support lifecycle].

---

#### Schneider Electric Products (EcoStruxure Operator Terminal Expert, Citect, and Geo SCADA Expert)

**Overview**: Schneider Electric's SCADA portfolio includes:

- **EcoStruxure Geo SCADA Expert** (formerly ClearSCADA): oriented toward telemetry and remote assets such as water, wastewater, oil and gas, and utilities, with strong support for RTUs, DNP3, and intermittent communications, including built-in store-and-forward.
- **EcoStruxure Operator Terminal Expert** (formerly Vijeo Designer) for machine-level HMIs.
- **EcoStruxure Process Expert / Foxboro** for process automation (DCS-oriented).

Product naming and portfolio structure have shifted, and some historical Citect products now sit under AVEVA. Verify current offerings with the vendor.

---

#### Mitsubishi Electric MC Works64 and ICONICS GENESIS64

**Overview**: ICONICS (a Mitsubishi Electric company) provides **GENESIS64**, a 64-bit HMI/SCADA suite built on OPC UA and Microsoft technologies, with 3D graphics, integrated analytics, and cloud connectivity. **MC Works64** is the Mitsubishi-branded variant integrated with Mitsubishi controllers.

**Strengths**: OPC UA-centric architecture, integration with Microsoft platforms, building automation and facility management strength, and support for BACnet.

---

#### Other Notable Platforms

| Platform | Vendor | Typical Positioning |
| --- | --- | --- |
| Ignition Edge | Inductive Automation | Lightweight edge deployment for gateways and small HMIs |
| Zenon | COPA-DATA | Vendor-neutral SCADA with strong driver library, popular in energy, food and beverage, and pharmaceuticals |
| VTScada | Trihedral | Water/wastewater and utilities focus; licensing historically tag-count-based with built-in redundancy |
| Movicon / Movicon.NExT | Emerson (Progea heritage) | Web-based and machine-level HMI/SCADA [verify current ownership and branding] |
| Emerson DeltaV / Ovation | Emerson | DCS platforms with integrated HMI (process control-oriented rather than general SCADA) |
| Honeywell Experion | Honeywell | Process control and SCADA for large industrial facilities |
| ABB Ability System 800xA / Freelance | ABB | DCS/SCADA with integrated engineering |
| Yokogawa CENTUM VP / FAST/TOOLS | Yokogawa | DCS and SCADA for process and pipeline applications |
| Open-source options | (Various, for example ScadaBR, Rapid SCADA, OpenSCADA, Node-RED dashboards, Grafana-based stacks) | Lower cost and high flexibility; typically require more engineering effort, and support/hardening varies by project |

---

### Comparison Table

| Platform | Architecture | Primary Scripting | Licensing Tendency | Strong Fit |
| --- | --- | --- | --- | --- |
| Ignition | Server/gateway, modular, web and desktop clients | Python (Jython) | Server-based, modular | Multi-vendor, IIoT, custom integrations |
| Siemens WinCC (family) | Panel, PC-based, web-based (Unified), or large-scale (OA) | JavaScript, VBScript, C, CTRL (varies by product) | Tag-count / product-edition based | Siemens-centric plants |
| FactoryTalk View SE/ME | Server/client and panel-based | VBA, macros | Edition and tag/display-based | Allen-Bradley-centric plants |
| AVEVA System Platform / InTouch | Object-oriented, distributed | QuickScript, .NET | Tag/edition based | Large plants with template-driven design |
| AVEVA Plant SCADA | Server-based | Cicode | Tag-count based | Utilities, infrastructure |
| GE Proficy iFIX / CIMPLICITY | Server/client | VBA, event-based scripting | Tag/edition based | Legacy and utilities/manufacturing |
| Geo SCADA Expert | Server-based, telemetry-oriented | Built-in logic and scripting | Point/server-based | Remote telemetry assets |
| GENESIS64 | OPC UA-centric, .NET-based | .NET and native tools | Point/edition based | Facilities and building automation, mixed industrial |
| Zenon | Server/client, driver-rich | VBA, .NET | Point/module-based | Energy, pharma, manufacturing |
| VTScada | Integrated, redundancy built in | Built-in scripting | Tag-count based | Municipal water/wastewater |

The scripting and licensing entries are general tendencies. Product versions, licensing models, and scripting options change, so verify with the vendor.

---

### Connecting SCADA to PLCs

#### Connection Options

| Method | Description | Notes |
| --- | --- | --- |
| Native driver | Vendor-supplied driver for a specific PLC family | Often the simplest and best-optimized (for example FactoryTalk Linx with Logix, S7 drivers with WinCC) |
| OPC UA | Platform-independent, secure, information-modeled protocol | Preferred for multi-vendor and modern deployments. Supports certificates, encryption, and subscriptions |
| OPC DA/HDA (legacy) | COM/DCOM-based | Legacy; DCOM configuration and security are difficult; avoid for new designs |
| Modbus TCP/RTU | Simple register-based protocol | Widely supported; no built-in security in the base protocol |
| EtherNet/IP (CIP) | Rockwell-associated open industrial protocol | Tag-based access to Logix controllers |
| PROFINET / S7 protocols | Siemens ecosystem | Access via native drivers or OPC UA on newer S7 controllers |
| DNP3 / IEC 60870-5-104 / IEC 61850 | Utility and telemetry protocols | Common in electric power, water, and pipeline SCADA |
| MQTT (with Sparkplug B) | Publish/subscribe messaging | Suited to IIoT, edge-to-cloud, and report-by-exception architectures |

#### Polling vs. Subscription

- **Polling**: the SCADA driver requests values at fixed intervals. Simple but can generate unnecessary traffic.
- **Subscription / report-by-exception**: the server notifies the client when values change beyond a deadband (OPC UA subscriptions, MQTT). More efficient at scale.

```mermaid
sequenceDiagram
    participant PLC
    participant OPC as OPC UA Server
    participant SCADA as SCADA Client
    SCADA->>OPC: CreateSubscription(publishing interval)
    SCADA->>OPC: CreateMonitoredItems(tags, deadband)
    PLC-->>OPC: Tag value updates
    OPC-->>SCADA: Publish(data change notifications)
    SCADA->>OPC: Write(setpoint)
    OPC->>PLC: Write to controller tag
```

#### Tag Design Recommendations

- Group SCADA-facing PLC data into **structured data types (UDTs / DBs)** with clear separation of *commands*, *status*, and *setpoints*.
- Use **consistent naming conventions** across PLC and SCADA (for example `Area_Equipment_Signal`).
- Avoid exposing raw I/O; expose meaningful process values and states.
- Use **handshaking** for commands (for example, SCADA sets a request bit, PLC acts and clears it, or the PLC acknowledges) so a lost or repeated write does not produce an unintended action.
- Use a **heartbeat** tag from the PLC (a counter or toggling bit) so SCADA can detect communication loss, and a heartbeat from SCADA so the PLC can detect loss of supervisory communication and enter a defined safe state.

**Example: PLC Structured Text for a SCADA command interface with heartbeat**

```iecst
// Motor interface exposed to SCADA
TYPE UDT_MotorSCADA :
STRUCT
    // Commands from SCADA
    cmdStart      : BOOL;
    cmdStop       : BOOL;
    cmdReset      : BOOL;
    spSpeed_pct   : REAL;   // Speed setpoint from operator
    // Status to SCADA
    stRunning     : BOOL;
    stFault       : BOOL;
    fbSpeed_pct   : REAL;
    // Handshake / diagnostics
    plcHeartbeat  : UINT;
    scadaHeartbeat: UINT;   // Written by SCADA, monitored by PLC
END_STRUCT
END_TYPE

VAR
    Motor1     : UDT_MotorSCADA;
    tonScadaWD : TON;        // SCADA watchdog timer
    uiLastHB   : UINT;
    bScadaLost : BOOL;
END_VAR

// PLC heartbeat increments once per second (simplified)
// (pulse generation omitted for brevity)

// SCADA watchdog: detect if SCADA heartbeat stops changing
tonScadaWD(IN := (Motor1.scadaHeartbeat = uiLastHB), PT := T#10s);
IF Motor1.scadaHeartbeat <> uiLastHB THEN
    uiLastHB := Motor1.scadaHeartbeat;
END_IF
bScadaLost := tonScadaWD.Q;

// Clamp operator setpoint to valid range
IF Motor1.spSpeed_pct > 100.0 THEN
    Motor1.spSpeed_pct := 100.0;
ELSIF Motor1.spSpeed_pct < 0.0 THEN
    Motor1.spSpeed_pct := 0.0;
END_IF
```

**Key Points**

- Range-check and validate operator setpoints in the PLC, not only in the SCADA layer.
- Define the PLC's behavior on loss of supervisory communication (continue running, hold last state, or move to a safe state) based on the process requirements.
- Syntax and data types (for example `UINT`, `TON`) follow IEC 61131-3 but vary by platform.

---

### Historian, Alarming, and Reporting Considerations

| Function | Design Considerations |
| --- | --- |
| Historian | Choose sampling method (cyclic vs. on-change with deadband), compression settings, retention period, and storage sizing. Store-and-forward avoids data gaps during network interruptions |
| Alarm management | Rationalize alarms (priority, consequence, required operator action) and follow recognized practices such as ISA-18.2 / IEC 62682. Avoid alarm floods, use shelving and suppression with audit logging |
| Time synchronization | Align PLC, SCADA server, and historian clocks (for example NTP or PTP) so event sequences and timestamps are consistent |
| Timestamping source | Decide whether timestamps come from the PLC (better event accuracy, sequence-of-events) or the SCADA server (simpler) |
| Reporting | Use built-in reporting modules or connect to external BI tools through SQL/REST interfaces |

---

### Architecture Patterns

| Pattern | Description | Typical Use |
| --- | --- | --- |
| Single server, thick clients | One SCADA server with locally installed clients | Small to medium single-site plants |
| Redundant server pair | Primary and standby servers with automatic failover | Applications needing high availability |
| Distributed / multi-server | Several servers by area, aggregated by a central node | Large plants or geographically dispersed sites |
| Web/thin client | Browser-based HMI clients served from a central server | Remote access, mobile, reduced client maintenance |
| Edge + central | Lightweight edge nodes at sites forward data to a central SCADA/historian, sometimes via MQTT | Multi-site, remote assets, IIoT |
| Cloud-hosted / hybrid | Some SCADA services run in the cloud, with on-premise gateways | Enterprise analytics, remote monitoring (with careful security design) |

---

### Cybersecurity Considerations

SCADA servers are attractive targets because they bridge control networks and corporate networks.

- **Network segmentation**: separate control, supervisory, and enterprise zones with firewalls and controlled conduits (a zones-and-conduits approach as described in IEC 62443).
- **Least privilege**: role-based access control, unique user accounts, and audit logging.
- **Secure protocols**: prefer OPC UA with signing and encryption, and TLS for web clients and MQTT; avoid exposing unauthenticated protocols such as base Modbus TCP beyond the control zone.
- **Patching and hardening**: maintain an approved patching process for the operating system and SCADA software, disable unused services, and use application allow-listing where practical.
- **Backup and recovery**: regularly back up SCADA configuration, project files, and databases, and test restoration.
- **Remote access**: use VPN and multi-factor authentication through a DMZ or jump host; avoid direct inbound exposure of SCADA servers to the internet.
- **Vendor guidance**: follow each platform's security hardening guide, and check vendor advisories for known vulnerabilities.

---

### Platform Selection Workflow

```mermaid
flowchart TD
    A[Define requirements: tag count, clients, sites, uptime, integrations] --> B{Single PLC brand across plant?}
    B -- Yes --> C[Evaluate vendor-native platform first]
    B -- No --> D[Prioritize open platforms with OPC UA and broad drivers]
    C --> E{Need multi-site, IIoT, or custom integration?}
    D --> E
    E -- Yes --> F[Shortlist open/modular platforms]
    E -- No --> G[Shortlist simplest fit for the installed base]
    F --> H[Compare licensing, security, redundancy, support]
    G --> H
    H --> I[Pilot with representative tags and screens]
    I --> J[Select platform and define standards: naming, templates, alarms]
```

**Example: Scoring Matrix**

Weights and scores are illustrative and should be replaced with project-specific values.

| Criterion | Weight | Platform A (score 1-5) | Platform B (score 1-5) |
| --- | --- | --- | --- |
| PLC/driver compatibility | 5 | 5 | 4 |
| Scalability | 4 | 4 | 5 |
| Licensing cost | 3 | 3 | 4 |
| Security features | 5 | 4 | 4 |
| Local support and skills | 4 | 5 | 3 |
| Integration/openness | 4 | 3 | 5 |

Weighted score for a platform:

$$S = \sum_{i} w_i \, s_i$$

Platform A: $5\cdot5 + 4\cdot4 + 3\cdot3 + 5\cdot4 + 4\cdot5 + 4\cdot3 = 25+16+9+20+20+12 = 102$

Platform B: $5\cdot4 + 4\cdot5 + 3\cdot4 + 5\cdot4 + 4\cdot3 + 4\cdot5 = 20+20+12+20+12+20 = 104$

**Output**

| Platform | Weighted Score |
| --- | --- |
| A | 102 |
| B | 104 |

**Conclusion**: the scores are close, so a pilot project and total-cost analysis should decide the outcome. A weighted matrix supports, but does not replace, hands-on evaluation.

---

### Common Pitfalls

- Selecting a platform based on licensing price alone, without accounting for engineering effort, upgrades, and support.
- Exposing PLC memory directly to SCADA with no structured interface, which makes changes and troubleshooting hard.
- Relying on legacy OPC DA/DCOM for new projects.
- Allowing SCADA writes to bypass PLC-side validation or interlocks.
- Skipping alarm rationalization, resulting in alarm floods.
- Ignoring time synchronization, which complicates event analysis.
- Deploying a single SCADA server for a critical process without a tested recovery plan.
- Assuming that vendor product names and features from older documentation still apply; verify current versions.

---

### Summary

- SCADA platforms supervise PLC-controlled processes by collecting data, presenting it to operators, storing history, managing alarms, and passing commands back to controllers.
- Common platforms include Ignition, Siemens WinCC, Rockwell FactoryTalk View, AVEVA (InTouch, System Platform, Plant SCADA), GE Proficy (iFIX and CIMPLICITY), Schneider Geo SCADA Expert, ICONICS GENESIS64, COPA-DATA Zenon, and VTScada, along with open-source alternatives.
- Selection depends on PLC compatibility, protocol support, scalability, licensing, redundancy, cybersecurity features, and available skills.
- OPC UA and MQTT are the main open interoperability options in current designs; native drivers remain valuable for vendor-specific integration.
- Good PLC-SCADA design uses structured tags, validated commands, heartbeat monitoring, defined fail-safe behavior, and a clear separation between control and supervision.

**Related Topics**

- OPC UA architecture, security modes, and information modeling
- MQTT and Sparkplug B for industrial data
- Tag database design and UDT/template-based engineering
- Alarm management practices (ISA-18.2 / IEC 62682)
- Historian configuration and time-series data management
- SCADA redundancy, failover, and disaster recovery
- Web-based HMI design and high-performance HMI principles
- IEC 62443 and SCADA cybersecurity architecture
- Edge computing and IIoT integration with SCADA
- SCADA project lifecycle: FAT, SAT, and commissioning