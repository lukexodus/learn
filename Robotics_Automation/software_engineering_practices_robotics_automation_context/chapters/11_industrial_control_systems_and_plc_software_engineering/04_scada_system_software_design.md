## SCADA System Software Design


### Overview

Supervisory Control and Data Acquisition (SCADA) systems provide centralized monitoring, control, and data collection across geographically distributed or plant-wide industrial processes. SCADA software design spans architecture (client/server, historian, communication layers), tag and data modeling, alarm management, redundancy, cybersecurity, and human-machine interface (HMI) design. This topic treats SCADA as a software system distinct from, but tightly integrated with, the PLC control logic layer (covered separately under PLC programming languages and architecture topics).

### SCADA System Architecture

#### Core Components

```mermaid
flowchart TD
    subgraph Field["Field Layer (svg_diagram omitted - text label)"]
        RTU["RTUs / PLCs"]
        SENSORS["Sensors & Actuators"]
    end
    subgraph Comm["Communication Layer"]
        PROTO["Protocol Drivers (Modbus, OPC UA, DNP3)"]
    end
    subgraph Server["SCADA Server Layer"]
        IO["I/O Server / Tag Server"]
        HIST["Historian"]
        ALM["Alarm Manager"]
        RED["Redundancy Manager"]
    end
    subgraph Client["Client / Presentation Layer"]
        HMI["HMI Clients (thick/thin/web)"]
        REPORT["Reporting / Analytics"]
    end

    SENSORS --> RTU --> PROTO --> IO
    IO --> HIST
    IO --> ALM
    IO --> HMI
    HIST --> REPORT
    RED -.->|"failover"| IO
```

- **I/O Server / Tag Server**: polls or subscribes to field devices via protocol drivers, maintaining a live, in-memory database of current process values ("tags").
- **Historian**: logs tag values over time for trending, reporting, and compliance/audit purposes, typically using a time-series-optimized data store.
- **Alarm Manager**: evaluates tag values against configured alarm conditions and manages alarm state (active, acknowledged, cleared), often with a dedicated alarm/event historian separate from the process data historian.
- **HMI Clients**: present real-time and historical data to operators, ranging from thick desktop clients to thin/web-based clients.
- **Redundancy Manager**: coordinates primary/standby server failover to maintain availability.

#### Client/Server vs. Distributed Architectures

- **Key Points**
  - **Traditional client/server**: a central SCADA server (often redundant pair) aggregates all field data; clients connect to the server, not directly to field devices. Simplifies data consistency but creates a central point of architectural dependency, mitigated through server redundancy.
  - **Distributed/peer-to-peer SCADA**: multiple servers each own a subset of the plant, sharing data across servers as needed — common in large or geographically dispersed installations (e.g., pipeline or water distribution networks) where a single central server would face latency or bandwidth constraints.
  - **Web-based/thin-client architectures**: increasingly common for reducing client deployment overhead, with the SCADA server rendering data for browser-based access rather than requiring a full client installation. This shifts more processing and security surface to the server layer.

### Tag Database Design

The tag database is the central data model of a SCADA system — every point of data (a sensor reading, a calculated value, a setpoint, an alarm condition) is represented as a **tag**.

#### Tag Types

| Tag Type | Description | Example |
| --- | --- | --- |
| Analog Input (AI) | Continuous measured value | Tank level, temperature |
| Digital Input (DI) | Discrete measured state | Pump running, door open |
| Analog Output (AO) | Continuous control value | Valve position setpoint |
| Digital Output (DO) | Discrete control command | Pump start/stop |
| Calculated/Derived | Computed from other tags | Flow totalization, efficiency |
| Internal/Memory | Software-only, no field mapping | Operator mode selection |

#### Tag Naming Conventions

- **Key Points**
  - Structured, hierarchical naming (e.g., `Area1.Tank2.Level_PV`, `Area1.Tank2.Level_SP`) improves scalability, supports templating, and enables consistent alarm/report generation across similar equipment.
  - Consistent suffixes (`_PV` process value, `_SP` setpoint, `_CMD` command, `_STS` status, `_ALM` alarm) reduce ambiguity and support automated tooling that pattern-matches on tag names.
  - Naming conventions should be established early and enforced through templates/instance-based tag creation (common in modern SCADA platforms), since retrofitting naming conventions across thousands of existing tags is costly.

#### Templating and Instance-Based Configuration

Modern SCADA platforms generally support tag/graphic templates that can be instantiated repeatedly for similar equipment (e.g., a "Pump" template instantiated once per physical pump), reducing configuration duplication and centralizing maintenance — analogous to function block instancing in PLC programming.

### Communication Protocols and Drivers

SCADA servers communicate with field devices (RTUs, PLCs) through protocol-specific drivers. Commonly encountered protocols include Modbus (RTU/TCP), OPC UA (covered in depth separately), DNP3 (common in utility/SCADA-for-power and water applications), and vendor-proprietary protocols. Protocol selection affects polling model (request/response vs. publish/subscribe), data typing richness, and built-in security features — OPC UA, for instance, provides native support for authentication, encryption, and structured type modeling that older protocols such as Modbus generally lack natively.

### Alarm Management

#### Alarm States and Lifecycle

```mermaid
flowchart LR
    Normal["Normal"] -->|"condition true"| Unacked["Active, Unacknowledged"]
    Unacked -->|"operator ack"| Acked["Active, Acknowledged"]
    Unacked -->|"condition clears"| ClearedUnacked["Cleared, Unacknowledged"]
    Acked -->|"condition clears"| ClearedAcked["Cleared, Acknowledged"]
    ClearedUnacked -->|"operator ack"| ClearedAcked
    ClearedAcked --> Normal
```

- **Key Points**
  - Well-designed SCADA systems distinguish alarm **priority/severity** levels (e.g., critical, high, medium, low/advisory) to help operators triage during high-alarm-rate events.
  - **Alarm rationalization** — a documented, deliberate process of reviewing every configured alarm for necessity, correct priority, and correct setpoint — is standard industry practice (informed by guidance such as ISA-18.2) to prevent alarm flooding, a well-documented contributor to operator response failures during abnormal situations.
  - **Alarm shelving/suppression** mechanisms allow operators to temporarily silence known, non-actionable alarms (e.g., during maintenance) without permanently disabling the alarm configuration, with audit logging of who suppressed what and when.

### Historian and Data Logging

- **Key Points**
  - Historians typically use compression algorithms (e.g., swinging-door/exception-based compression) to reduce storage volume by recording only significant value changes within a configured deadband, rather than every raw sample — behavior and configurability vary by historian product.
  - Data retention policies balance storage cost against compliance/audit requirements; many industries (pharmaceutical, utilities, food/beverage) have regulatory-driven minimum retention periods that should be verified against the applicable regulatory framework rather than assumed.
  - Historians commonly expose query interfaces (SQL-like, REST APIs, or vendor-specific) for reporting and analytics tools to consume historical trends without querying the live SCADA server directly, isolating reporting load from real-time operational load.

### Redundancy and High Availability

```mermaid
flowchart LR
    subgraph Primary["Primary SCADA Server (svg_diagram omitted - text label)"]
        P1["I/O Server"]
        P2["Historian"]
    end
    subgraph Standby["Standby SCADA Server"]
        S1["I/O Server (hot standby)"]
        S2["Historian (synced)"]
    end
    Field["Field Devices"] --> Primary
    Field -.->|"redundant path"| Standby
    Primary -.->|"heartbeat / sync"| Standby
    Standby -->|"failover on primary loss"| HMI["HMI Clients"]
```

- **Hot standby**: standby server maintains synchronized state with the primary and can take over with minimal data loss/downtime upon primary failure.
- **Cold/warm standby**: standby server requires manual or semi-automated intervention to activate, generally used where brief downtime is acceptable.
- Redundancy design must extend beyond the SCADA server itself to communication paths and, where justified by risk assessment, field device redundancy — a single point of failure in the communication path undermines server-level redundancy investment.

### Cybersecurity Considerations

- **Key Points**
  - SCADA systems, historically designed for isolated OT (operational technology) networks, increasingly interface with IT networks and the broader internet for remote monitoring and enterprise reporting, which materially expands the attack surface. This convergence is a well-documented driver of modern industrial cybersecurity concern.
  - Defense-in-depth practices commonly recommended include network segmentation (e.g., using the Purdue Model reference architecture to separate OT and IT zones), firewalled DMZs between control and business networks, and strict access control on engineering workstations that can modify PLC/SCADA logic.
  - Frameworks such as IEC 62443 provide structured guidance for industrial automation and control system security. [Inference — specific applicability and required security levels depend on the facility's risk assessment and regulatory context, and should be verified against the standard and applicable regulations rather than assumed uniformly.]

### HMI Design Principles

- **Key Points**
  - High-performance HMI design (informed by practices associated with ASM Consortium and ISA-101 guidance) favors minimal, muted color palettes reserved for genuine abnormal conditions, rather than the "Christmas tree" style of heavily colored, animated legacy displays — the goal is that color draws attention specifically to what needs it.
  - Hierarchical navigation (overview → area → equipment detail) helps operators move from situational awareness to detailed diagnosis without excessive clicking during time-critical events.
  - Consistent iconography, units, and layout conventions across all displays reduce operator cognitive load and training time, particularly important in facilities with multiple similar process areas.

### Example: Simplified Tag Configuration Record

```json
{
  "tagName": "Area1.Tank2.Level_PV",
  "dataType": "REAL",
  "sourceProtocol": "OPC_UA",
  "sourceAddress": "ns=2;s=PLC1.Tank2.LevelScaled",
  "engineeringUnits": "m",
  "scaleMin": 0.0,
  "scaleMax": 10.0,
  "alarms": [
    { "type": "HIGH_HIGH", "setpoint": 9.5, "priority": "Critical" },
    { "type": "HIGH", "setpoint": 8.5, "priority": "High" },
    { "type": "LOW", "setpoint": 0.5, "priority": "Medium" }
  ],
  "historianLogging": {
    "enabled": true,
    "deadband": 0.01,
    "compressionMethod": "swinging_door"
  }
}
```

### Related Topics

- OPC UA Architecture and Information Modeling
- PLC Program Architecture and Modularization
- Industrial Network Segmentation and the Purdue Model
- Alarm Rationalization per ISA-18.2
- High-Performance HMI Design per ISA-101
- Historian Data Compression and Time-Series Storage
- IEC 62443 Industrial Cybersecurity Framework