## HMI Software Platforms


### Overview

An **HMI software platform** is the engineering and runtime software environment used to design, deploy, and operate operator interfaces for machines and processes. It supplies the graphical editor, the object and symbol libraries, the tag database, the communication drivers, the alarm and recipe engines, the user management, the data logging services, and the runtime that executes the application on a terminal, panel PC, server, or browser.

For PLC engineers, the platform choice determines how screens are built, how tags are bound to controller data, how the project is versioned and deployed, which hardware it can run on, what it costs to license and maintain, and how securely it can be operated over a multi-decade machine life.

**Refresher: PLC.** A Programmable Logic Controller (PLC) is a ruggedized industrial computer that executes control logic cyclically (read inputs, execute program, write outputs). The HMI platform reads and writes controller data through communication drivers, so tag addressing, data types, and update rates are shared concerns between the PLC project and the HMI project.

**Refresher: OPC UA.** OPC UA (IEC 62541) is a platform-independent communication standard that exposes a typed address space of Objects, Variables, and Methods over secure sessions. Most modern HMI platforms can act as an OPC UA client, and some can also act as an OPC UA server.

**Key Points**

- An HMI platform has two halves: an **engineering environment** (design time) and a **runtime** (execution time). Licensing, hardware support, and update procedures usually differ between them.
- Platforms range from vendor-integrated machine-level tools to open, scalable SCADA suites and web-native frameworks.
- The best platform is the one that fits the controller ecosystem, scale, lifecycle, security requirements, and team skills, not the one with the longest feature list.
- Product names, editions, licensing models, and feature sets change frequently, so confirm all specifics against current vendor documentation. [Unverified] for any specific edition or version mentioned below.

### Categories of HMI Software Platforms

| Category | Description | Typical scale | Examples (representative, not exhaustive) |
| --- | --- | --- | --- |
| **Vendor-integrated machine HMI** | Engineering tool tightly coupled to a vendor's controllers and panels | Single machine or small cell | Siemens WinCC (Basic/Comfort/Advanced) in TIA Portal, Rockwell FactoryTalk View ME, Mitsubishi GT Works, Omron NB/NA Designer, Delta DOPSoft, Schneider Vijeo Designer / EcoStruxure Machine Expert HMI |
| **Vendor-integrated supervisory HMI/SCADA** | PC-based runtime for line or plant supervision from a controller vendor | Line to plant | Siemens WinCC Professional / WinCC Unified, Rockwell FactoryTalk View SE, Schneider Citect / AVEVA, Mitsubishi MC Works64 |
| **Vendor-independent SCADA/HMI suites** | Hardware-agnostic platforms with broad driver libraries | Plant to enterprise | Ignition (Inductive Automation), AVEVA System Platform / InTouch, GE Digital iFIX / CIMPLICITY, Wonderware lineage products, Iconics GENESIS64, Copa-Data zenon, Beijer iX / BCS (hybrid), Cogent DataHub |
| **IEC 61131-3 environment visualizations** | HMI/visualization integrated in the PLC programming tool | Machine level | CODESYS Visualization (WebVisu, TargetVisu), TwinCAT HMI, B&R mapp View, PLCnext/other vendor visualizations |
| **Web-native / open-source frameworks** | Browser-based HMI built with web technologies | Machine to cloud | Node-RED Dashboard / FlowFuse Dashboard, Grafana (visualization focus), custom HTML5/JavaScript with MQTT or OPC UA gateways, ScadaBR / Rapid SCADA / similar open-source SCADA |
| **Low-code and mobile HMI platforms** | Drag-and-drop dashboards and apps, often cloud-hosted | Multi-site monitoring | Various vendor and third-party offerings |

The vendor names above illustrate each category and are not recommendations. Product lines are renamed, merged, or retired over time, and some platforms span more than one category.

### Platform Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="100%" role="img" aria-label="HMI Software Platform Architecture (svg_diagram)">
<title>HMI Software Platform Architecture (svg_diagram)</title>
<rect width="900" height="470" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">HMI Software Platform Architecture (svg_diagram)</text>
<rect x="20" y="55" width="270" height="380" rx="10" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="155" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#0d47a1">Engineering Environment</text>
<rect x="40" y="95" width="230" height="50" rx="5" fill="#ffffff" stroke="#1565c0" />
<text x="155" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Screen / graphics editor</text>
<rect x="40" y="155" width="230" height="50" rx="5" fill="#ffffff" stroke="#1565c0" />
<text x="155" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Tag and connection configuration</text>
<rect x="40" y="215" width="230" height="50" rx="5" fill="#ffffff" stroke="#1565c0" />
<text x="155" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Alarms, recipes, users, scripts</text>
<rect x="40" y="275" width="230" height="50" rx="5" fill="#ffffff" stroke="#1565c0" />
<text x="155" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Libraries, templates, styles</text>
<rect x="40" y="335" width="230" height="50" rx="5" fill="#ffffff" stroke="#1565c0" />
<text x="155" y="365" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Simulation, compile, download</text>
<line x1="290" y1="245" x2="338" y2="245" stroke="#37474f" stroke-width="2" marker-end="url(#h1)" />
<text x="314" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#37474f">deploy</text>
<rect x="340" y="55" width="300" height="380" rx="10" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="490" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1b5e20">Runtime</text>
<rect x="360" y="95" width="260" height="45" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="490" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Rendering engine (screens, trends)</text>
<rect x="360" y="150" width="260" height="45" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="490" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Tag engine + communication drivers</text>
<rect x="360" y="205" width="260" height="45" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="490" y="233" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Alarm and event engine</text>
<rect x="360" y="260" width="260" height="45" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="490" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Data logging, recipes, scheduler</text>
<rect x="360" y="315" width="260" height="45" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="490" y="343" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">User management, audit trail</text>
<rect x="360" y="370" width="260" height="45" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="490" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Scripting, web server, APIs</text>
<line x1="640" y1="245" x2="688" y2="245" stroke="#37474f" stroke-width="2" marker-end="url(#h1)" />
<text x="664" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#37474f">protocols</text>
<rect x="690" y="55" width="190" height="380" rx="10" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="785" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#bf360c">External Systems</text>
<text x="785" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">PLCs / controllers</text>
<text x="785" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Drives, I/O, devices</text>
<text x="785" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">OPC UA servers</text>
<text x="785" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">MQTT brokers</text>
<text x="785" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">SQL databases / historian</text>
<text x="785" y="330" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">MES / ERP (REST)</text>
<text x="785" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Remote clients / browsers</text>
</svg>

### Core Components of an HMI Platform

| Component | Function | Design considerations |
| --- | --- | --- |
| **Graphics editor** | Draw screens, place objects, define animations and navigation | Vector graphics scale across resolutions. Support for layers, grouping, and reusable faceplates |
| **Object / symbol library** | Pre-built buttons, gauges, pumps, valves, trend controls | Use standardized, consistent symbol sets and avoid unnecessary animation |
| **Tag database** | Defines internal and external tags with data types, scaling, limits, and addressing | Naming conventions and structured tags (UDTs) reduce errors |
| **Connections / drivers** | Protocol drivers to PLCs and devices | Check driver availability, supported data types, block-read behavior, and security options |
| **Alarm and event system** | Detection, classification, acknowledgement, history, notification | Align with alarm management practice (ISA-18.2 / IEC 62682) |
| **Trending and logging** | Real-time and historical charts, logging to files or databases | Consider sampling rate, storage, compression, and retention |
| **Recipe management** | Store and transfer parameter sets | Versioning, validation, and permissions |
| **User management** | Authentication, roles, permissions, audit trail | Integration with directory services where supported |
| **Scripting** | Event-driven logic inside the HMI (VBScript, JavaScript, C#, Python, proprietary) | Keep control logic in the PLC and use scripts for presentation and integration only |
| **Reporting** | Generate reports and exports | Scheduling, formats, templates |
| **Multi-language support** | Text lists and language switching at runtime | Plan fonts, text expansion, and right-to-left languages |
| **Redundancy and distribution** | Server redundancy, client/server architectures | Applies to SCADA-class platforms |
| **Web and mobile clients** | Browser or app access | Security, responsiveness, and session handling |

### Runtime Deployment Models

```mermaid
flowchart LR
    subgraph M1["Model 1: Standalone Panel Runtime"]
        P1["PLC"] --- H1["HMI panel runtime"]
    end
    subgraph M2["Model 2: PC Runtime / Panel PC"]
        P2["PLC"] --- H2["Panel PC + HMI software"]
    end
    subgraph M3["Model 3: Client / Server SCADA"]
        P3["PLCs"] --- S3["SCADA server"]
        S3 --- C3A["Thick client"]
        S3 --- C3B["Thin / web client"]
        S3 --- DB3["Historian / SQL"]
    end
    subgraph M4["Model 4: Web-native / Edge + Cloud"]
        P4["PLC"] --- E4["Edge gateway (OPC UA / MQTT)"]
        E4 --- W4["Web HMI server"]
        W4 --- B4["Browser / tablet"]
        E4 --- CL4["Cloud services"]
    end
```

| Model | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Standalone panel runtime** | Project downloaded to a dedicated terminal | Simple, robust, low maintenance | Limited scalability and customization |
| **PC runtime / panel PC** | Full runtime on Windows or Linux PC | Flexible, rich features | OS patching, hardening, lifecycle management |
| **Client / server SCADA** | Central server with multiple clients | Scalable, centralized logging and alarms | More infrastructure, licensing complexity |
| **Web-native / thin client** | Server renders or serves HMI to browsers | Easy rollout, device-independent access | Depends on network and server availability, session security |
| **Edge plus cloud** | Local runtime with cloud aggregation | Multi-site visibility, analytics | Connectivity, latency, data governance |
| **Containerized deployment** | Runtime packaged in containers on edge or servers | Reproducible deployment, versioned rollouts | Requires container operations skills. Support depends on the vendor [Unverified] for any specific platform |

### Comparison Criteria

| Criterion | What to evaluate |
| --- | --- |
| **Controller compatibility** | Native drivers for the target PLCs, symbolic tag import, online change handling |
| **Scale** | Tag count, screen count, concurrent clients, alarm throughput |
| **Hardware support** | Supported panels and PCs, operating systems, browser support |
| **Engineering productivity** | Templates, object-oriented faceplates, scripting, bulk editing, import/export |
| **Standards and interfaces** | OPC UA client/server, MQTT, REST, SQL, BACnet, Modbus, DNP3, IEC 60870-5-104 as needed |
| **Security features** | Role-based access, audit trail, encrypted communication, certificate handling, hardened defaults |
| **Alarm capabilities** | Classification, shelving, suppression, rationalization data, alarm analysis |
| **Historian and data handling** | Built-in or external, compression, SQL connectivity, store-and-forward |
| **Redundancy and availability** | Failover behavior, data synchronization |
| **Web and mobile access** | HTML5 clients, responsive design, secure remote access |
| **Validation and compliance** | Support for 21 CFR Part 11 or similar electronic record requirements where applicable [Unverified] for each product |
| **Licensing model** | Per tag, per client, per runtime, per server, subscription versus perpetual |
| **Lifecycle and support** | Product roadmap, long-term support releases, regional support |
| **Ecosystem** | Community, integrators, training, third-party libraries |
| **Total cost of ownership** | Licenses, engineering effort, maintenance, upgrades, downtime risk |

### Vendor-Integrated vs Vendor-Independent Platforms

| Aspect | Vendor-integrated | Vendor-independent |
| --- | --- | --- |
| **Controller integration** | Deep, often shared tag database and symbol import | Driver-based, may need mapping |
| **Engineering effort** | Lower for a homogeneous fleet | Higher initially, reusable across vendors |
| **Hardware flexibility** | Tied to the vendor's panels and PCs | Wide hardware choice |
| **Lock-in risk** | Higher | Lower, but platform lock-in still exists |
| **Support** | Single vendor for controller and HMI | Separate vendors, requires coordination |
| **Multi-vendor plants** | Awkward | Natural fit |
| **Feature breadth** | Optimized for the vendor's ecosystem | Often broader integration and analytics |

### Tag Handling and Data Binding

Tags are the link between graphics and controller data.

| Tag type | Description | Notes |
| --- | --- | --- |
| **External tag** | Bound to a controller address or OPC UA node | Subject to polling or subscription |
| **Internal tag** | Exists only in the HMI runtime | Used for UI state, local calculations |
| **Structured tag (UDT / data type)** | Group of members mirroring a PLC structure | Enables faceplate reuse |
| **Array tag** | Indexed collection | Check driver block-read limits |
| **Derived / expression tag** | Computed from other tags | Keep expressions simple to avoid load |
| **System tag** | Runtime status (clock, connection status, user) | Use for diagnostics |

**Symbolic vs absolute addressing**

- **Symbolic** (tag name from the PLC project) is resilient to memory layout changes and is preferred when the platform imports the PLC symbol table.
- **Absolute** (register or memory addresses) is fragile when the PLC program is recompiled and should be avoided or tightly documented.

**Consistency checks** between the PLC and HMI projects (data types, array sizes, structure layouts) prevent silent faults after PLC program changes.

### Object-Oriented Design: Faceplates and Templates

A **faceplate** (or **object template**, **symbol class**) is a reusable HMI object bound to a PLC structure, such as a motor or valve control block. Changing the template updates all instances.

```mermaid
flowchart TD
    UDT["PLC data type: Motor (Cmd, Fb, Alarm, Setpoint)"] --> TAG["HMI structured tag: Motor1, Motor2, Motor3"]
    TAG --> FP["Faceplate template: MotorFaceplate"]
    TAG --> ICON["Process symbol template: MotorIcon"]
    FP --> SCR1["Detail popup"]
    ICON --> SCR2["Process overview screen"]
```

Benefits:

- Faster engineering through **reuse** and bulk instantiation.
- **Consistency** of look and behavior across screens.
- Safer **maintenance**, because a change is made once.
- Better alignment with PLC **library-based** programming.

### Communication Drivers and Protocols

| Protocol / interface | Typical role |
| --- | --- |
| **Vendor-native PLC protocols** | Direct access to a vendor's controllers, often with symbolic access |
| **OPC UA client** | Vendor-neutral access with security, browsing, and subscriptions |
| **OPC UA server** | Exposes HMI/SCADA tags to other systems |
| **Modbus TCP / RTU** | Widespread device interface with simple register model |
| **EtherNet/IP, PROFINET** | Industrial Ethernet interfaces, often via controller-specific drivers |
| **MQTT / Sparkplug B** | Publish/subscribe telemetry to brokers and cloud platforms |
| **REST / HTTP, WebSocket** | Integration with web services and browser clients |
| **SQL / ODBC / JDBC** | Database logging and recipe or production data exchange |
| **BACnet, DNP3, IEC 60870-5-104, IEC 61850** | Building automation and utility sectors |

**Polling versus subscription**

- **Polling** reads values at a fixed period. The load is predictable but wasteful for slow-changing data.
- **Subscription** (for example OPC UA monitored items) sends only changes, which reduces traffic but requires tuning of sampling and publishing intervals.

An approximate polling load with $N$ tags at period $T$ seconds is:

$$R = \frac{N}{T}$$

For example, 2000 tags at $T = 0.5\,\text{s}$ yields $R = 4000$ tag reads per second, before block-read optimization. Real throughput depends on the driver, protocol overhead, and the controller's communication capacity, so measure on the actual system.

### Scripting in HMI Platforms

| Platform style | Typical scripting | Notes |
| --- | --- | --- |
| Panel-level tools | VBScript, proprietary script languages | Limited APIs, event-driven |
| Windows SCADA suites | VBA, VBScript, C#, .NET | Rich access to system resources |
| Cross-platform suites | Python (Jython), JavaScript | Gateway and client scoping matter |
| Web-native | JavaScript / TypeScript | Full web ecosystem |

**Scripting guidelines**

- Keep **safety and control logic in the PLC**. Scripts handle presentation, navigation, reporting, and integration.
- Avoid **blocking operations** in screen-load or tag-change events.
- Handle **communication loss** and invalid quality explicitly.
- **Validate input** before writing to the PLC.
- Log **errors** and avoid silent exception handling.

**Example**

The following is a conceptual script in JavaScript-style pseudocode showing a validated setpoint write. The API names (`tags.read`, `tags.write`, `ui.notify`) are placeholders and vary per platform.

```javascript
// Illustrative pseudocode. API names differ by platform.
function onSetpointEntered(newValue) {
  const limits = tags.read("Line1.Pump1.SpeedLimits");   // structured tag with Min/Max
  const quality = tags.quality("Line1.Pump1.SpeedLimits");

  if (quality !== "Good") {
    ui.notify("Cannot write: limits unavailable.");
    return;
  }
  if (isNaN(newValue) || newValue < limits.Min || newValue > limits.Max) {
    ui.notify("Value out of range (" + limits.Min + " to " + limits.Max + ").");
    return;
  }
  tags.write("Line1.Pump1.SpeedSetpoint", newValue);
  audit.log("SpeedSetpoint", newValue);                  // audit trail where available
}
```

The PLC must still enforce its own limits, since the HMI is not a trusted source of values.

### Alarm System Configuration

| Element | Purpose |
| --- | --- |
| **Alarm classes** | Group alarms by priority or type, with defined colors, sounds, and acknowledgement rules |
| **Trigger types** | Discrete (bit), analog limit (high/low), deviation, rate of change |
| **Alarm text and help** | Clear message and corrective action guidance |
| **Acknowledgement** | Operator confirmation and logging |
| **Shelving / suppression** | Controlled, audited temporary suppression |
| **Alarm history** | Persistent log with timestamps and user actions |
| **Source of timestamp** | Controller-side (sequence-of-events accuracy) versus HMI-side (arrival time) |

**Controller-side vs HMI-side alarms**

- **Controller-side (or event-driven) alarms** timestamp events in the PLC, preserving the true order of events during communication delays. They typically require platform and controller support.
- **HMI-side (analog or discrete polling) alarms** are simple to configure but timestamp at detection by the HMI, so the order of rapid events may be ambiguous.

Alarm design principles are detailed in ISA-18.2 and IEC 62682. A platform should support rationalization data (priority, consequence, response time) so that alarm counts stay manageable.

### Data Logging and Historian Integration

| Approach | Description | Considerations |
| --- | --- | --- |
| **Local file logging (CSV, binary)** | Log to internal storage or SD | Simple, limited retention and query capability |
| **Embedded database** | Built-in SQL or time series store | Good for single-node use, monitor storage size |
| **External SQL database** | Log to a server via ODBC/JDBC | Requires network reliability and store-and-forward handling |
| **Process historian** | Dedicated time series system with compression | Efficient for large tag counts and long retention |
| **Cloud time series service** | Stream via MQTT or REST | Governance, bandwidth, and cost |

Logging design considerations:

- Choose **log on change with deadband** versus **periodic** sampling based on the data.
- Define **retention** and **archival** policies so storage does not fill.
- Provide **store-and-forward** buffering for network outages.
- Ensure **time synchronization** across PLCs, HMI, and databases.

A simple storage estimate for periodic logging of $N$ tags at period $T$ seconds with $b$ bytes per sample (including timestamp and quality) over $D$ days:

$$S = \frac{N \cdot b \cdot 86400 \cdot D}{T}$$

For example, 1000 tags, 16 bytes per sample, $T = 1\,\text{s}$, and $D = 30$ gives $S = 1000 \cdot 16 \cdot 86400 \cdot 30 \approx 4.15 \times 10^{10}$ bytes, or about 41.5 GB before compression and database overhead.

### User Management and Security

| Topic | Guidance |
| --- | --- |
| **Authentication** | Individual accounts, strong credentials, optional integration with directory services (LDAP, Active Directory) |
| **Authorization** | Role-based permissions by function, area, and action (view, acknowledge, write, configure) |
| **Audit trail** | Log logins, setpoint changes, recipe downloads, alarm acknowledgements, and configuration changes with user identity and timestamp |
| **Electronic signatures** | Required in some regulated industries, verify platform support for the applicable regulation |
| **Session handling** | Automatic logout, lock on inactivity, concurrent session limits for web clients |
| **Encrypted communication** | TLS for web clients, OPC UA security policies with certificate trust management |
| **Hardening** | Disable unused services, change default credentials, apply updates, restrict engineering access |
| **Project protection** | Password-protect engineering projects, protect source with access control and version control |
| **Remote access** | VPN or secure gateway with multi-factor authentication and logging |

Industrial security programs commonly align with **IEC 62443**. [Inference] Evaluate the HMI platform's secure-development and patching practices as part of platform selection, since a long-lived plant will depend on vendor security updates for years.

### Web-Based and Cross-Platform HMI

Modern platforms increasingly deliver HMI through standard web technologies.

| Feature | Benefit | Caution |
| --- | --- | --- |
| **HTML5 rendering** | Runs in standard browsers, no client install | Browser version differences and performance on low-end devices |
| **Responsive layouts** | One project for multiple screen sizes | Design and test each target resolution |
| **WebSocket updates** | Efficient push of live values | Proxy and firewall configuration |
| **Role-based web access** | Operators, managers, and remote staff share a project | Strict authentication and TLS |
| **Progressive Web App behavior** | App-like installation on tablets | Offline limitations |

Web HMI is typically used for **supervision and moderate-interaction tasks**. [Inference] For time-critical or safety-relevant interaction, a local, hardwired, or deterministic interface is still preferred, since browser and network delays are not bounded.

### Open-Source and Low-Code Options

| Option | Typical use | Strengths | Limitations |
| --- | --- | --- | --- |
| **Node-RED + dashboard** | Gateways, simple dashboards, protocol bridging | Rapid prototyping, large node ecosystem | Limited HMI-grade features (alarm management, audit) without custom work |
| **Grafana** | Time series visualization | Strong charting and data source support | Not designed for control interaction |
| **Rapid SCADA / ScadaBR / similar** | Small SCADA projects | No license cost | Smaller support ecosystem [Unverified] for current maintenance status of each project |
| **Custom web app (React, Vue, etc.)** | Tailored interfaces | Full flexibility | Engineering, testing, and cybersecurity burden fall on the developer |

Open-source components lower licensing cost, but the integrator becomes responsible for validation, security patching, documentation, and long-term support.

### Example: Node-RED Flow Bridging OPC UA to a Web Dashboard

**Example**

The JSON below is a simplified Node-RED flow. Node types and property names depend on the installed node packages (for example an OPC UA contribution package and a dashboard package), so verify against the versions installed.

```json
[
  {
    "id": "inject1",
    "type": "inject",
    "name": "Poll every 1 s",
    "repeat": "1",
    "wires": [["opcread1"]]
  },
  {
    "id": "opcread1",
    "type": "OpcUa-Client",
    "name": "Read tank level",
    "action": "read",
    "endpoint": "opc.tcp://plc.example.com:4840",
    "securityMode": "SignAndEncrypt",
    "securityPolicy": "Basic256Sha256",
    "wires": [["fn1"]]
  },
  {
    "id": "fn1",
    "type": "function",
    "name": "Format",
    "func": "msg.payload = Number(msg.payload).toFixed(1);\nreturn msg;",
    "wires": [["gauge1"]]
  },
  {
    "id": "gauge1",
    "type": "ui_gauge",
    "name": "Tank Level %",
    "min": 0,
    "max": 100,
    "wires": []
  }
]
```

**Output**

A gauge widget on the dashboard page shows the tank level, for example `72.4`, updated once per second. Security settings, certificate trust, and authentication on the dashboard itself must be configured separately for production use.

### Example: Platform-Neutral Project Structure

A well-organized HMI project in any platform benefits from a clear structure.

```text
HMI_Project/
├── 01_Connections/            # Controller, OPC UA, MQTT, SQL connections
├── 02_Tags/
│   ├── Structures/            # Motor, Valve, PID, Analog templates
│   └── Instances/             # Area1.Motor01 ...
├── 03_Libraries/
│   ├── Symbols/               # Pump, valve, tank, conveyor
│   ├── Faceplates/            # Detail popups
│   └── Styles/                # Colors, fonts, themes
├── 04_Screens/
│   ├── Templates/             # Header, navigation, alarm banner
│   ├── Overview/
│   ├── Area1/
│   └── Popups/
├── 05_Alarms/                 # Classes, texts, priorities
├── 06_Trends_Logging/
├── 07_Recipes/
├── 08_Users_Security/
├── 09_Scripts/
└── 10_Documentation/          # Naming standard, change log, test records
```

### Naming Conventions

| Element | Convention example | Rationale |
| --- | --- | --- |
| **Tags** | `Area.Unit.Equipment.Signal` (for example `Line1.Mixer1.Motor.Speed`) | Hierarchical, searchable, mirrors plant structure |
| **Screens** | `Area_Function_Number` | Predictable navigation |
| **Symbols / faceplates** | `Sym_Motor`, `FP_Motor` | Clear purpose |
| **Alarm texts** | `Equipment: Condition` | Consistent wording |
| **Scripts** | Verb-first function names (`SetRecipe`, `ValidateInput`) | Readable code |

Document the convention and enforce it with import checks or review.

### Engineering Workflow

```mermaid
flowchart TD
    A["1. Collect requirements (functions, scale, environment, standards)"] --> B["2. Select platform and hardware"]
    B --> C["3. Define architecture (standalone, server/client, web, edge)"]
    C --> D["4. Establish standards (naming, styles, navigation, alarm philosophy)"]
    D --> E["5. Build tag structures and import from PLC"]
    E --> F["6. Build libraries, templates, faceplates"]
    F --> G["7. Build screens, alarms, trends, recipes, users"]
    G --> H["8. Simulate and unit test"]
    H --> I["9. Integrate with PLC (FAT)"]
    I --> J["10. Commission on site (SAT) and train operators"]
    J --> K["11. Back up, document, version, and maintain"]
    K --> L{"Changes needed?"}
    L -->|"Yes"| E
    L -->|"No"| M["Operate"]
```

### Testing and Validation

| Test type | Purpose |
| --- | --- |
| **Simulation** | Run screens against simulated tags before PLC integration |
| **PLC-in-the-loop / emulation** | Test against a PLC simulator or a hardware-in-the-loop setup |
| **Factory acceptance test (FAT)** | Verify functions against the specification |
| **Site acceptance test (SAT)** | Verify behavior on the final hardware and network |
| **Load test** | Verify performance with full tag count, screen changes, and alarm bursts |
| **Failure test** | Remove communication, restart the PLC and HMI, power-cycle, fill storage |
| **Security test** | Verify roles, session timeouts, disabled services, and certificate behavior |
| **Usability test** | Observe real operators doing real tasks |
| **Regression test** | Re-test after platform upgrades or PLC changes |

### Version Control and Deployment

- Store the HMI project in a **version control** system where the platform allows it. Where the project is a binary or proprietary format, use the platform's built-in versioning, or archive exports with a change log.
- Keep **engineering software version** and **runtime version** aligned, since mismatches can block downloads or cause behavior differences.
- Use **staging environments** (development, test, production) for SCADA-class platforms.
- Define **rollback procedures** and keep the last known good project and runtime image.
- Record **who deployed what and when** (change management), especially in regulated environments.
- Maintain **backups** of runtime data (alarm history, recipes, logs) separate from the project.

### Migration and Lifecycle Management

Platform lifecycles can be shorter than machine lifecycles, so migration planning matters.

| Topic | Practice |
| --- | --- |
| **Version upgrades** | Test on a copy, review release notes for deprecated features, upgrade engineering and runtime together |
| **Product retirement** | Track vendor lifecycle notices, plan migration before end-of-support |
| **Cross-platform migration** | Export tags, alarms, and graphics where supported. Expect manual rework of scripts, animations, and layout |
| **Resolution changes** | Re-layout screens when moving to a different display size |
| **Windows and OS changes** | Verify platform compatibility before OS upgrades |
| **Documentation** | Keep a specification of the HMI behavior independent of the tool, so it can be rebuilt on another platform |

[Inference] Automatic conversion tools rarely produce a finished result. Budget engineering and test time for any migration.

### Licensing Models

| Model | Description | Considerations |
| --- | --- | --- |
| **Per-runtime / per-device** | One license per terminal or PC | Simple for machine builders |
| **Tag-count tiers** | License sized by number of tags | Plan for growth |
| **Per-client / concurrent client** | Licenses for client sessions | Matters for web and multi-operator systems |
| **Server-based (unlimited clients)** | One server license, any number of clients | Predictable for large deployments |
| **Subscription / maintenance plan** | Recurring fee including updates | Includes upgrades and support, ongoing cost |
| **Free / open-source** | No license fee | Support and validation by the user |
| **Engineering license** | Separate from runtime | Needed on engineer PCs |

Licensing terms differ per vendor and change over time. Confirm them in current vendor documentation before committing to a design.

### Selection Guidance

| Situation | Typical platform class |
| --- | --- |
| Single machine, single PLC brand, compact panel | Vendor-integrated machine HMI |
| Machine builder serving many PLC brands | Vendor-independent or IEC 61131-3 integrated visualization |
| Line or plant supervision with many clients and historian | SCADA suite (vendor-integrated or independent) |
| Mixed-vendor plant with IT integration | Vendor-independent SCADA with OPC UA and SQL/MQTT integration |
| Remote monitoring of many small sites | Web-based or edge plus cloud platform |
| Prototype or non-critical dashboard | Open-source or low-code tools |
| Regulated environment (pharma, food) | Platform with audit trail, electronic signatures, and validation support |
| Long-lived installation with strong lifecycle requirements | Platform with documented long-term support and stable migration paths |

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Tags show bad quality or question marks | Communication loss, wrong address, driver or firewall issue | Check connection status, addressing, network path, and driver diagnostics |
| Values update slowly | Too many tags per screen, long polling interval, heavy scripts | Optimize tag groups, use block reads or subscriptions, simplify scripts |
| Symbol import fails after PLC change | Mismatch between PLC symbol table and HMI project | Re-import symbols, verify data types and structure layout |
| Screen opens slowly | Large images, too many animations, complex scripts on load | Use vector graphics, reduce objects, defer non-critical logic |
| Alarm order seems wrong | HMI-side timestamps, unsynchronized clocks | Use controller-side timestamps where available, synchronize time |
| Trend gaps | Logging stopped, storage full, communication loss | Check logging configuration, storage capacity, and store-and-forward |
| Download to panel fails | Version mismatch, insufficient memory, resolution mismatch | Align engineering and runtime versions, check memory, verify device selection |
| User cannot write a value | Insufficient role permissions or tag write access disabled | Review roles and tag access settings |
| Web client disconnects | Session timeout, proxy/WebSocket issue, network instability | Review timeout settings and proxy configuration |
| Scripts behave differently after upgrade | API changes or deprecated functions | Review release notes, re-test scripts |
| Certificate errors on OPC UA connection | Untrusted or expired certificate | Update the trust list, renew certificates, verify hostnames |
| Database logging fails | Connection loss, credentials, full disk | Verify connection string, credentials, storage, and buffering |

### Best Practices

- Select the platform based on **controller ecosystem, scale, security, lifecycle, and team skills**, not on a feature checklist alone.
- Define **standards first**: naming, styles, navigation, alarm philosophy, and library structure.
- Use **structured tags and faceplates** mirrored from PLC data types to maximize reuse and minimize errors.
- Prefer **symbolic addressing** with automated import, and run consistency checks after PLC changes.
- Keep **control and safety logic in the PLC**. The HMI presents, requests, and records.
- Validate **inputs** in both the HMI and the PLC.
- Use **OPC UA with security** or other encrypted channels where supported, and manage certificates deliberately.
- Design **alarms** in line with ISA-18.2 / IEC 62682 and provide controller-side timestamps where event order matters.
- Plan **logging, retention, and store-and-forward** deliberately.
- Harden the platform: **roles, audit trail, disabled services, patching, and secure remote access**.
- Put the project under **version control or controlled archiving**, with documented deployment and rollback.
- **Simulate and test** under realistic load and failure conditions before commissioning.
- Plan **lifecycle and migration** from the start, and keep a tool-independent specification.
- Verify **licensing** against the final tag, client, and device counts.

**Key Points**

- HMI software platforms consist of an engineering environment and a runtime, and they range from vendor-integrated panel tools through SCADA suites to web-native and open-source frameworks.
- Platform choice depends on controller compatibility, scale, deployment model, security, historian needs, lifecycle, licensing, and engineering productivity.
- Object-oriented design (structured tags, faceplates, templates) with symbolic PLC integration reduces engineering effort and errors.
- OPC UA, MQTT, REST, and SQL interfaces let HMI platforms integrate with controllers, MES, and cloud services, and security configuration is part of the platform setup.
- Alarm, logging, user management, and audit features must be configured to the applicable standards and regulations, with controller-side timestamping where event order matters.
- Control and safety logic remain in the PLC, and scripts handle presentation and integration.
- Specifics such as product names, editions, features, and licensing change often, so verify them against current vendor documentation.

**Conclusion**

An HMI software platform is a long-term engineering and operational commitment, not just a drawing tool. The right choice balances controller integration, scalability, deployment model, security, alarm and data handling, lifecycle support, and cost. Sound practice combines structured tags and reusable faceplates, symbolic integration with the PLC project, secured communication, standards-based alarm design, controlled version management, realistic testing, and a migration plan. By standardizing naming and design rules early and keeping control logic in the PLC, engineers produce HMI applications that remain consistent, maintainable, and secure across the life of the machine or plant.

**Related Topics**

- HMI screen design principles and ISA-101 guidelines
- High-performance HMI design and situational awareness
- Alarm management (ISA-18.2 / IEC 62682) and alarm rationalization
- HMI hardware and operator terminals
- SCADA architecture, redundancy, and client/server design
- OPC UA client configuration and security policies on HMI platforms
- MQTT and Sparkplug B integration with HMI/SCADA
- Historian systems and time series data management
- Recipe management and batch integration
- User management, audit trails, and 21 CFR Part 11 considerations
- Web-based HMI, HTML5 clients, and responsive design
- Containerized and edge deployment of HMI/SCADA
- HMI project version control and change management
- Industrial cybersecurity (IEC 62443) for HMI and SCADA software
- Platform migration and obsolescence management