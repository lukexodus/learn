## Asset Inventory and Discovery Methodologies


### Overview

Asset inventory is the foundational activity underlying nearly every subsequent OT security function — risk assessment, zone/conduit design, vulnerability management, and incident response all depend on knowing what assets exist, where they are, how they communicate, and what they run. Unlike IT asset management, where automated discovery tools and agent-based inventory are mature and low-risk, OT asset discovery must contend with fragile legacy devices, safety-critical availability requirements, and protocol diversity that make naive application of IT discovery techniques potentially dangerous.

### Why OT Asset Inventory Is Structurally Difficult

**Key Points**

- Many industrial devices (older PLCs, RTUs, protection relays) have limited network stack robustness — aggressive active scanning (e.g., full port scans or vulnerability scanners designed for IT) has documented history of causing device crashes, unexpected outputs, or watchdog resets in production environments
- Asset lifespans of 15–25+ years mean inventories often contain a wide mix of device generations, vendors, firmware versions, and protocol implementations, many undocumented since original commissioning
- Organizational silos between OT/engineering and IT/security teams frequently mean no single group has complete visibility — engineering knows the process but not necessarily the network topology; IT knows the network but not necessarily what each device does functionally
- Air-gapped or serial-based legacy segments may have no IP-based discoverability at all, requiring manual or out-of-band inventory methods

### Discovery Methodology Categories

```mermaid
flowchart TD
    PASSIVE["Passive Discovery (svg_diagram)<br/>Traffic monitoring, zero device impact"]
    ACTIVE["Active Discovery<br/>Queries sent to devices, some impact risk"]
    MANUAL["Manual / Physical Inventory<br/>Site walks, documentation review"]
    HYBRID["Hybrid Approaches<br/>Combining methods by zone criticality"]

    PASSIVE --> HYBRID
    ACTIVE --> HYBRID
    MANUAL --> HYBRID
```

### Passive Discovery

**Key Points**

- Operates by monitoring network traffic via a **SPAN port (mirror port)**, network **TAP**, or similar out-of-band traffic-copying mechanism — the discovery tool never sends packets to devices, only observes existing traffic
- Builds an asset inventory by parsing observed communications: source/destination addresses, protocols in use (Modbus, DNP3, EtherNet/IP, IEC 61850/60870-5-104, PROFINET, OPC UA), and often device-identifying metadata embedded in protocol handshakes or vendor-specific fields
- **Zero risk of device disruption** since no traffic is sent to the monitored devices — this makes passive discovery the strongly preferred default method for safety-critical and fragile legacy OT environments
- Limitation: passive discovery can only identify assets that are actively communicating during the monitoring period — a device that is powered but idle, or on a network segment not covered by the SPAN/TAP point, will not appear in the inventory

```mermaid
flowchart LR
    SWITCH["Network Switch (svg_diagram)"]
    SPAN["SPAN/Mirror Port"]
    SENSOR["Passive Discovery Sensor"]
    INVENTORY["Asset Inventory Database"]

    SWITCH -->|mirrored traffic copy| SPAN
    SPAN --> SENSOR
    SENSOR -->|parses protocols &<br/>builds asset profiles| INVENTORY
```

#### Deep Packet Inspection (DPI) for Protocol Identification

- Passive sensors commonly use DPI tuned to industrial protocols to extract not just IP-layer metadata but application-layer detail: PLC model/firmware version (from Modbus device identification responses), station addresses (DNP3), GOOSE/MMS message types (IEC 61850), and OPC UA node/server information
- This protocol-aware parsing distinguishes OT-specific passive discovery tools from generic IT network monitoring tools, which typically lack decoders for these industrial protocols and would only see undifferentiated traffic

### Active Discovery

**Key Points**

- Involves sending queries or probes directly to devices — ranging from lightweight, protocol-aware queries (e.g., a Modbus "read device identification" request) to more intrusive general-purpose network scans (ICMP ping sweeps, port scans, SNMP walks)
- Provides more complete and immediate coverage than passive discovery, since it can identify idle or infrequently-communicating devices without waiting for organic traffic to reveal them
- Carries **materially higher risk** in OT contexts — legacy device network stacks were often not designed or tested against unexpected or malformed queries, and there is a well-documented history of scanning activity causing PLC crashes, safety system trips, or unexpected physical outputs
- Where used, active discovery in OT should employ **protocol-aware, vendor-validated query methods** (lightweight, standards-compliant requests specifically designed for industrial device identification) rather than generic IT vulnerability scanners, and should generally be scheduled during planned maintenance windows with engineering sign-off rather than run ad hoc against live production systems

**Example**

A staged active-discovery approach some organizations use to manage risk:

1. Begin with passive discovery to build a baseline inventory with zero risk
2. For devices not observed passively (idle assets), use only lightweight, protocol-specific identification queries validated against the specific device models present in the environment
3. Never run generic IT vulnerability scanners against OT device IP ranges without prior vendor confirmation that the specific device model has been tested against that scanning tool
4. Schedule any active probing during planned outage windows, with the ability to immediately halt if unexpected device behavior is observed

### Manual and Physical Inventory Methods

- **Site walks:** physically inspecting control cabinets, junction boxes, and equipment rooms to document devices that may not have any network presence at all (serial-only devices, air-gapped legacy equipment, or devices on isolated segments)
- **Documentation review:** cross-referencing existing engineering drawings, P&IDs (Piping and Instrumentation Diagrams), network architecture diagrams, and vendor commissioning records — often the only source of information for devices that predate current staff or documentation practices
- **Engineering workstation and project file review:** reviewing PLC programming software project files, which often contain device configuration data, IP addresses, and network topology information not otherwise centrally documented
- Manual methods are labor-intensive but remain essential for achieving inventory completeness in environments with significant serial, air-gapped, or otherwise non-IP-discoverable infrastructure

### Hybrid and Risk-Tiered Approaches

**Key Points**

Most mature OT asset inventory programs combine methods, applying different discovery intensity based on zone criticality (informed by the IEC 62443-3-2 zone/conduit risk assessment):

| Zone Criticality | Preferred Discovery Approach |
| --- | --- |
| Safety Instrumented Systems | Passive only, supplemented by manual documentation review; active discovery avoided entirely absent strong justification |
| Basic Process Control | Passive as primary method; limited, protocol-validated active queries during planned windows for idle-asset gaps |
| DMZ / Plant Historian tier | Passive plus more permissive active discovery, given typically more standard IT-like hardware |
| Enterprise IT-adjacent | Standard IT asset discovery tools acceptable |

### What a Complete Asset Inventory Should Capture

**Output**

Beyond simple device presence, a mature OT asset inventory typically records:

| Field | Purpose |
| --- | --- |
| Device identity (make/model/serial) | Vulnerability correlation, lifecycle/EOL tracking |
| Firmware/software version | Patch management, vulnerability applicability assessment |
| Network location (IP, VLAN, physical port) | Zone/conduit mapping, incident response scoping |
| Communicating protocols | Understanding data flows for conduit definition |
| Functional role | Criticality assessment (e.g., "safety interlock controller" vs. "non-critical data logger") |
| Physical location | Physical security correlation, on-site response |
| Owning/responsible party | Change management accountability |
| Last-seen/discovery timestamp | Detecting inventory drift and stale/decommissioned entries |

### Asset Inventory as a Continuous Process, Not a One-Time Project

- Because OT environments change through planned engineering work, unplanned field replacements, and vendor maintenance activity, a one-time inventory snapshot degrades in accuracy over time — mature programs treat asset inventory as a **continuously maintained** capability, typically via persistent passive monitoring sensors rather than periodic manual audits alone
- Passive discovery sensors deployed for continuous monitoring naturally double as a continuously updating asset inventory source, since they observe genuine network changes (new devices communicating, firmware version changes reflected in protocol banners) as they occur — linking asset inventory directly to the continuous monitoring capability required for IEC 62443-3-3 FR6 (Timely Response to Events) and similar regulatory monitoring mandates

### Relationship to Broader Security Program Requirements

- **IEC 62443-2-1:** explicitly lists asset inventory development and maintenance as a required CSMS element, treating it as a prerequisite for effective risk analysis and countermeasure selection
- **NERC CIP-002:** BES Cyber System categorization is impossible without a reasonably accurate underlying asset inventory — inventory gaps directly translate into categorization and compliance gaps
- **TSA Pipeline/Rail Security Directives:** "Identify Critical Cyber Systems" (Section III.A of the pipeline SD series) is fundamentally an asset inventory and criticality-classification exercise
- **NIST CSF:** ID.AM (Asset Management) category under the Identify function directly corresponds to this activity, explicitly calling for physical devices and systems to be inventoried

### Common Pitfalls

- Relying exclusively on active scanning tools built for IT, without protocol-aware OT tuning, risking device disruption in safety-critical zones
- Treating a single inventory exercise as complete and static, allowing "shadow IT/OT" — undocumented devices added during unplanned maintenance — to silently erode inventory accuracy over time
- Failing to correlate discovered network assets with physical/manual inventory findings, leaving air-gapped or serial-only devices entirely absent from the consolidated inventory
- Underestimating the organizational effort required to reconcile IT-held network data with OT/engineering-held functional and process knowledge — asset inventory is as much a cross-functional coordination challenge as a technical one

### Conclusion

Asset inventory and discovery form the indispensable first layer of any OT cybersecurity program, directly enabling risk assessment, zone/conduit design, regulatory categorization, and ongoing security monitoring. The central methodological tension — comprehensive visibility versus the operational risk of disrupting fragile legacy devices — is best resolved by defaulting to passive, protocol-aware discovery as the primary method, reserving carefully validated active discovery for well-justified gaps, and supplementing both with manual/physical inventory for non-IP-discoverable assets, all maintained as a continuous rather than one-time process.

**Related Topics**

- Deep Packet Inspection for Industrial Protocol Identification
- IEC 62443-3-2 Zone/Conduit Risk Assessment (Inventory as Prerequisite Input)
- Continuous OT Network Monitoring Architecture
- NERC CIP-002 BES Cyber System Categorization Dependencies
- Managing Shadow OT and Undocumented Legacy Assets
- Vulnerability Management Workflows Dependent on Accurate Asset Data
- SPAN Port vs. Network TAP Deployment Considerations