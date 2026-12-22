## SCADA Software Platforms


### Overview

A **SCADA software platform** (Supervisory Control and Data Acquisition) is the software layer that connects to PLCs (Programmable Logic Controllers), RTUs (Remote Terminal Units), and other field devices. It collects their data, stores it, presents it to operators, raises alarms, and sends supervisory commands back. The PLC executes the real-time control logic. The SCADA platform provides visibility, supervision, history, and integration with the enterprise.

A modern platform is a collection of services rather than a single program:

- **Connectivity**: drivers and protocol clients (OPC UA, MQTT, Modbus, DNP3, EtherNet/IP, S7, IEC 60870-5-104, and others).
- **Real-time data engine**: a tag database holding the current value, quality, and timestamp of every data point.
- **Alarm and event engine**: detection, prioritization, annunciation, acknowledgment, and logging.
- **Historian**: time-series storage for trends, reports, and analytics.
- **Visualization**: graphical screens delivered to desktop, web, or mobile clients.
- **Scripting and logic**: supervisory automation, calculations, and integration glue.
- **Security and administration**: users, roles, audit, certificates, deployment, and backup.
- **Integration**: APIs, SQL databases, MES (Manufacturing Execution System), ERP, and cloud services.

**Key Points**

- Platform choice is a long-lived decision. SCADA systems commonly operate for 10 to 20 years, so lifecycle, vendor roadmap, and migration cost matter as much as features.
- Platforms differ in architecture (monolithic, client-server, web-first, edge or cloud), licensing (per tag, per client, per server, or subscription), and ecosystem alignment (PLC-vendor-integrated or vendor-neutral).
- Telemetry-oriented platforms (wide-area, intermittent links, DNP3 and IEC 104) and process or discrete-manufacturing platforms (fast local networks, rich graphics, batch and recipe) optimize for different problems.
- Product names, version numbers, and licensing rules change often. Treat the vendor details in this reference as a snapshot and confirm them against current vendor documentation before any purchasing or design decision.

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 515" width="860" height="515" role="img" aria-label="Layered reference architecture of a SCADA software platform">
<rect x="0" y="0" width="860" height="515" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">SCADA Platform Reference Architecture (svg_diagram)</text>
<rect x="40" y="50" width="780" height="60" rx="8" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="430" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Enterprise and Cloud Layer</text>
<text x="430" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">MES, ERP, analytics, cloud historian, maintenance systems, data lake</text>
<rect x="40" y="140" width="250" height="60" rx="8" fill="#fce7f3" stroke="#9d174d" stroke-width="2" />
<text x="165" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Desktop (thick) clients</text>
<rect x="305" y="140" width="250" height="60" rx="8" fill="#fce7f3" stroke="#9d174d" stroke-width="2" />
<text x="430" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Web (HTML5) clients</text>
<rect x="570" y="140" width="250" height="60" rx="8" fill="#fce7f3" stroke="#9d174d" stroke-width="2" />
<text x="695" y="175" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Mobile and tablet clients</text>
<rect x="40" y="230" width="780" height="100" rx="8" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="430" y="251" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">SCADA Server Tier (primary and standby)</text>
<rect x="55" y="265" width="140" height="50" rx="6" fill="#ffffff" stroke="#166534" stroke-width="1.5" />
<text x="125" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tag engine</text>
<rect x="207" y="265" width="140" height="50" rx="6" fill="#ffffff" stroke="#166534" stroke-width="1.5" />
<text x="277" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Alarm engine</text>
<rect x="359" y="265" width="140" height="50" rx="6" fill="#ffffff" stroke="#166534" stroke-width="1.5" />
<text x="429" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Historian</text>
<rect x="511" y="265" width="140" height="50" rx="6" fill="#ffffff" stroke="#166534" stroke-width="1.5" />
<text x="581" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Scripting and logic</text>
<rect x="663" y="265" width="140" height="50" rx="6" fill="#ffffff" stroke="#166534" stroke-width="1.5" />
<text x="733" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Security and audit</text>
<rect x="40" y="360" width="780" height="50" rx="8" fill="#dbeafe" stroke="#1e3a8a" stroke-width="2" />
<text x="430" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Connectivity Layer</text>
<text x="430" y="400" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Native drivers, OPC UA, MQTT, DNP3, Modbus, IEC 60870-5-104</text>
<rect x="40" y="440" width="780" height="50" rx="8" fill="#ede9fe" stroke="#5b21b6" stroke-width="2" />
<text x="430" y="462" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Field Layer</text>
<text x="430" y="480" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLCs, RTUs, protection relays, edge gateways, instruments</text>
<line x1="430" y1="112" x2="430" y2="138" stroke="#333333" stroke-width="2" marker-start="url(#ahd)" marker-end="url(#ahd)" />
<line x1="430" y1="202" x2="430" y2="228" stroke="#333333" stroke-width="2" marker-start="url(#ahd)" marker-end="url(#ahd)" />
<line x1="430" y1="332" x2="430" y2="358" stroke="#333333" stroke-width="2" marker-start="url(#ahd)" marker-end="url(#ahd)" />
<line x1="430" y1="412" x2="430" y2="438" stroke="#333333" stroke-width="2" marker-start="url(#ahd)" marker-end="url(#ahd)" />
<text x="430" y="507" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Data flows upward as values and events. Commands and setpoints flow downward.</text>
</svg>

---

### Core Functional Components

| Component | Purpose | Key design questions |
| --- | --- | --- |
| Communication drivers / connectors | Read and write data in field devices | Which protocols, which vendors, polling or subscription, redundancy of paths |
| Tag database (real-time) | Holds current value, quality, timestamp, scaling, and metadata | Tag count, structured tags (UDTs), naming, memory footprint |
| Alarm and event engine | Detects abnormal conditions and records events | Where alarms are evaluated (PLC or SCADA), priorities, shelving, ISA-18.2 alignment |
| Historian | Stores time-series data | Logging mode (cyclic, on change), compression, retention, query performance, store and forward |
| Graphics and HMI runtime | Operator displays | Reusability (faceplates, templates), responsiveness, accessibility, client types |
| Scripting and logic | Automation of supervisory tasks, calculations, integrations | Language, execution context (client or server), performance impact, version control |
| Reporting | Shift, batch, compliance, and KPI reports | Scheduling, formats, data sources |
| Security and audit | Authentication, authorization, logging, certificates | Directory integration, role model, audit trail, regulatory needs |
| Redundancy / high availability | Continuity during server or network failures | Hot, warm, or cold standby, failover time, data synchronization |
| Integration APIs | Exchange data with other systems | REST, SQL, OPC UA, MQTT, message queues |
| Engineering environment | Configuration, versioning, deployment | Git support, multi-engineer workflows, templates, import and export |
| Administration and monitoring | Health of servers, drivers, and licenses | Diagnostics, alerting, upgrade procedures |

---

### Architectural Models

| Model | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Standalone / single node | Runtime, drivers, and display on one computer | Simple, low cost | No scalability or redundancy; single point of failure |
| Client-server (distributed) | Servers handle data, alarms, and history; clients connect for display | Scalable, centralized management | Server infrastructure and network dependence |
| Web-based / thin client | Clients are browsers or lightweight apps served from a gateway | Easy deployment, multi-device access | Browser capability and network latency affect responsiveness |
| Multi-site hierarchical | Local SCADA at each site, aggregated by a central system | Local autonomy, scalable across sites | Synchronization and consistency complexity |
| Edge plus cloud | Edge gateways collect and buffer; cloud stores and analyzes | Elastic analytics, remote access | Connectivity and cybersecurity dependence; data governance |
| Unified Namespace (UNS) / MQTT-centric | Devices and applications publish structured data to a central broker; consumers subscribe | Decouples producers and consumers, report-by-exception | Needs governance of topic structure and data models |

Platform vendors increasingly support several of these models at once, so selection often turns on which model fits the site and organization rather than on which platform supports it.

```mermaid
flowchart LR
    subgraph Site["Plant or Remote Site"]
        PLC["PLCs and RTUs"] --> EDGE["Edge Gateway or Local SCADA"]
    end
    EDGE -->|"OPC UA or MQTT"| SRV["Central SCADA Servers (primary and standby)"]
    SRV --> HIST["Historian"]
    SRV --> WEB["Web Clients"]
    SRV --> DESK["Desktop Clients"]
    HIST --> ENT["Enterprise Systems: MES, ERP, Analytics"]
    EDGE -. "Store and forward during outage" .-> SRV
    SRV --> CLOUD["Cloud Services (optional)"]
```

---

### Current Platform Landscape (Snapshot as of November 2026)

Platforms fall into four broad groups:

| Group | Description | Examples |
| --- | --- | --- |
| PLC-vendor-integrated | Engineered in the same environment as the vendor's controllers | Siemens WinCC family, Rockwell FactoryTalk View and Optix, Mitsubishi and Schneider offerings |
| Independent software platforms | Vendor-neutral, multi-protocol, often broad driver support | Ignition (Inductive Automation), AVEVA System Platform and InTouch, ICONICS GENESIS64, Proficy iFIX and CIMPLICITY |
| Telemetry / wide-area SCADA | Optimized for geographically distributed assets and utilities | EcoStruxure Geo SCADA Expert, AVEVA Plant SCADA in some deployments, utility-focused suites |
| Open-source and low-cost | Community-supported, flexible, higher self-support burden | Rapid SCADA, FUXA, Node-RED with Grafana, ScadaBR |

Vendor and product ownership change over time, so confirm the current vendor and support status of any product before relying on it.

#### Vendor Highlights

**Ignition (Inductive Automation)**

- Ignition 8.3.0 reached general availability on September 16, 2025, as a long-term support release with five years of ongoing updates. The version number jumped from 8.1 straight to 8.3, since no 8.2 was released. [automationworld](https://www.automationworld.com/pai-asset/6adfdf6f0f4bee6475806966)[gotosage](https://gotosage.com/insights/blog/what-ignition-8.3s-release-means-for-you-a-nukon-perspective)
- Version 8.3 introduced a historian suite (Historian Core and SQL Historian modules, plus a Historian API), improved store and forward, a built-in REST API, Git-based version control, and simpler containerization. The internal historian in the Historian Core module is built on QuestDB. [arcweb](https://www.arcweb.com/node/161547)[automationworld](https://www.automationworld.com/control/news/55308307/inductive-automation-ignition-83-unveiled-advanced-visualization-historian-modules-and-secure-data-integration)
- Inductive Automation announced a move to annual, calendar-based major release versioning with predictable long-term support windows. [inductiveautomation](https://inductiveautomation.com/blog/node/4368)
- Release 8.3.5 added a Global Discovery Server that can push OPC UA certificates, and a file-based secret provider that stores encrypted secrets on disk. Patch releases continue to ship (for example 8.3.10 in October 2026). [pulse](https://www.pulse.bot/manufacturing/news/details-of-inductive-automation-update-to-ignition-83-8e1c3e0a-6121-4d29-a5eb-c581c773e346/)

**Siemens SIMATIC WinCC**

- Siemens presented TIA Portal V21 at the SPS trade show. The release adds support for redundant server architectures in WinCC Unified-based SCADA systems and a new export format that integrates with standard version control systems such as Git. [plantautomation-technology](https://www.plantautomation-technology.com/pressreleases/tia-portal-v21-combines-engineering-efficiency-with-higher-plant-availability)[eenewseurope](https://www.eenewseurope.com/en/siemens-boosts-automation-workflow-with-new-tia-portal-v21)
- V21 also brings a next-generation WinCC Unified screen editor and a WinCC Unified Redundancy Server concept with automatic failover. [tiinside](https://tiinside.com.br/en/26/01/2026/siemens-lanca-o-tia-portal-v21-para-automacao-industrial/)
- Siemens also offers WinCC Professional and WinCC OA, which target larger or more specialized SCADA deployments. Confirm current scope and licensing with Siemens.

**Rockwell Automation FactoryTalk**

- FactoryTalk View SE supports MQTT, OPC UA and DA, ODBC and SQL, and SMTP for alarms, includes an edge historian based on InfluxDB, and provides built-in redundancy and failover tools. [nhp](https://www.nhp.com.au/Media-and-Events/News/Why-FactoryTalk-View-SE-is-the-Future-of-SCADA)
- FactoryTalk Optix is positioned as a platform spanning machine HMI, edge, and SCADA. Its SCADA tier was planned for initial availability in 2026, while View ME and View SE continue to be offered in the short term. [hesconet](https://blog.hesconet.com/what-is-factorytalk-optix-a-breakdown-for-plant-floor-teams)
- In November 2026 Rockwell announced that Optix added high availability and a generative AI design-time assistant. [targetednews](https://targetednews.com/pr_disp.php?pr_id=9835127)

**AVEVA (System Platform, InTouch HMI, Plant SCADA, Edge)**

- InTouch HMI 2026 is version 26.0.000. The 2026 release adds Python and C# server-side scripting through UDT methods in InTouch HMI and in System Platform OMI ViewApps, and advances a common web architecture aligned with OMI. [aveva](https://docs.aveva.com/bundle/intouch-hmi-2026/page/InTouchHMI_ReleaseNotes.html)[aveva](https://www.aveva.com/en/perspectives/blog/aveva-operations-control-2026-a-modern-foundation-for-open-connected-and-ai-ready-hmi-scada/)
- The 2026 release also adds MQTT 5 support and a publishing format for structured System Platform models into a Unified Namespace. [aveva](https://www.aveva.com/content/dam/aveva/documents/perspectives/onesheet/OneSheet_OperationsControl2026.pdf.coredownload.inline.pdf)
- InTouch HMI has deprecated manually entered usernames and passwords in favor of named credentials, with removal planned for the next major System Platform version. [aveva](https://docs.aveva.com/bundle/intouch-hmi-2026-zh/page/InTouchHMI_ReleaseNotes.html)

**Other platforms**

- *EcoStruxure Geo SCADA Expert* (Schneider Electric, formerly ClearSCADA) is strong in telemetry for water, oil and gas, and utilities.
- *ICONICS GENESIS64* (Mitsubishi Electric) covers industrial and building automation with OPC UA, BACnet, and web or 3D visualization.
- *Proficy iFIX and CIMPLICITY* are long-established platforms. Confirm current vendor and roadmap.
- Controller-integrated visualization (Beckhoff TwinCAT HMI, B&R mapp View, CODESYS visualization) suits machine-level supervision.

#### Qualitative Comparison

Typical characteristics only. Specific products, versions, and editions vary, so verify against vendor documentation.

| Platform family | Typical architecture | Typical licensing style | Typical strengths | Typical fit |
| --- | --- | --- | --- | --- |
| Ignition | Java-based gateway server with modular add-ons; desktop and web clients | Server-based, with modules licensed separately; not tag-count driven | Vendor-neutral, SQL integration, scripting, MQTT ecosystem | Multi-vendor plants, integrators, IIoT, enterprise-wide rollouts |
| Siemens WinCC (Unified, Professional, OA) | TIA Portal-integrated engineering; PC-based or panel runtimes | Tag-based (PowerTags) with edition tiers | Tight integration with SIMATIC, strong in Siemens-centric plants | Siemens-based automation, machine builders, process plants |
| Rockwell FactoryTalk View SE / Optix | Network-distributed (View SE, Windows-based); cross-platform with web access (Optix) | Display or client and server-based tiers | Integration with Logix controllers and Rockwell software suite | Rockwell-centric plants |
| AVEVA System Platform / InTouch / Plant SCADA | Object-based application model; client-server; web clients | I/O or tag-count tiers, plus client and option licensing | Large integrated applications, templates, historian | Large process and discrete plants, utilities |
| Geo SCADA Expert | Telemetry-focused server and clients | Server and point-based tiers | Wide-area protocols (DNP3, IEC 104), outstation handling | Water, oil and gas, electric utilities |
| ICONICS GENESIS64 | Windows-based server and clients, with web and 3D | Tag-based tiers | OPC UA, BACnet, analytics, visualization | Industrial plus facilities, large campuses |
| Open-source stack | Assembled from components | Free software; paid support is optional | Low license cost, full control | Small projects, research, education, cost-sensitive systems |

---

### Platform Selection Criteria

| Criterion | What to evaluate |
| --- | --- |
| Connectivity | Native support for installed PLCs, RTUs, and protocols; OPC UA and MQTT support; driver quality and maintenance |
| Scalability | Tag count, number of concurrent clients, number of sites, alarm throughput, historian ingest rate |
| Availability | Redundancy models, failover time, data synchronization, geographic redundancy |
| Architecture | On-premises, virtualized, containerized, edge, cloud; client types |
| Engineering productivity | Templates, UDTs, bulk configuration, import and export, Git integration, reuse |
| Alarm management | Alignment with ISA-18.2, shelving, suppression, analytics |
| Historian | Built-in or external, compression, query speed, store and forward, retention |
| Security | Role-based access, directory integration, encryption, certificate management, audit, patch cadence, IEC 62443 alignment |
| Integration | REST, SQL, MQTT, OPC UA, MES and ERP connectors |
| Lifecycle | Release cadence, long-term support policy, upgrade path, end-of-life announcements |
| Total cost of ownership | Software, maintenance or subscription, hardware, engineering effort, training, third-party modules |
| Ecosystem and skills | Local integrators, training, documentation, user community |
| Compliance | 21 CFR Part 11, audit trails, electronic signatures, sector-specific rules |
| Vendor risk | Financial stability, ownership changes, roadmap transparency |

#### Weighted Decision Matrix

Assign each criterion a weight $w_i$ (weights sum to 1) and score each candidate $r_{ij}$ on a common scale, such as 1 to 5. The weighted score for candidate $j$ is:

$$S_j = \sum_{i=1}^{n} w_i\, r_{ij}$$

**Example**

Three hypothetical platforms (A, B, C) are scored against six criteria.

| Criterion | Weight | A | B | C |
| --- | --- | --- | --- | --- |
| Protocol and driver fit | 0.25 | 4 | 5 | 3 |
| Total cost of ownership | 0.20 | 3 | 4 | 5 |
| Scalability and availability | 0.15 | 5 | 3 | 3 |
| Security and lifecycle | 0.15 | 4 | 3 | 4 |
| Engineering productivity | 0.15 | 4 | 3 | 5 |
| Local support and skills | 0.10 | 3 | 5 | 2 |

For platform B:

$$S_B = 0.25(5) + 0.20(4) + 0.15(3) + 0.15(3) + 0.15(3) + 0.10(5) = 3.90$$

**Output**

```text
Platform A : 3.85
Platform B : 3.90
Platform C : 3.75
```

The scores are within 0.15 points of each other, so the ranking is sensitive to the weights. Re-run the calculation with alternative weights (a sensitivity analysis) and treat a close result as a signal to run a proof of concept rather than a decision.

```mermaid
flowchart TD
    A["Define requirements: sites, tags, protocols, availability, regulations"] --> B["Inventory installed PLCs, RTUs, networks, and existing SCADA"]
    B --> C["Create long list of candidate platforms"]
    C --> D["Screen against mandatory criteria: protocols, security, lifecycle"]
    D --> E{"Two or three candidates remain?"}
    E -- No --> C
    E -- Yes --> F["Weighted scoring and cost modeling"]
    F --> G["Proof of concept with real devices and representative screens"]
    G --> H{"Meets performance, availability, and usability targets?"}
    H -- No --> I["Revise scoring or eliminate candidate"]
    I --> F
    H -- Yes --> J["Negotiate licensing, support, and lifecycle terms"]
    J --> K["Pilot deployment, then phased rollout"]
```

---

### Licensing Models

| Model | How it is counted | Considerations |
| --- | --- | --- |
| Per tag (I/O or point count) | Number of external tags or points in use | Cost grows with data volume; define whether internal and derived tags count |
| Per client / display | Concurrent or named clients | Cost grows with operator count; web clients may be licensed differently |
| Per server / gateway | Servers or gateways, often with unlimited tags or clients | Predictable scaling; modules and options may carry separate fees |
| Per site or enterprise | Flat agreement across sites | Suits large organizations; negotiate terms carefully |
| Subscription | Recurring fee including updates and support | Lower upfront cost; ongoing commitment; verify what happens if the subscription lapses |
| Perpetual plus maintenance | One-time purchase plus annual support | Capital-heavy; upgrades require active maintenance |
| Open source | No license fee | Support, testing, and security patching are the owner's responsibility |

**Example (illustrative figures)**

A per-tag model costs $4 per tag. A server-based model costs a flat $60,000 for the same scope. The break-even tag count is:

$$N^{*} = \frac{F}{p} = \frac{60{,}000}{4} = 15{,}000\ \text{tags}$$

**Output**

```text
Below 15,000 tags : per-tag model is cheaper
Above 15,000 tags : flat server model is cheaper
At 25,000 tags    : per-tag = $100,000 vs flat = $60,000
```

Real pricing includes options, clients, redundancy, historians, and maintenance. Model the full set of costs over the system lifetime (for example 10 years) rather than only the initial purchase.

---

### Data Model and Tag Architecture

A scalable SCADA application organizes data into reusable structures. Each platform uses its own names for these concepts, such as UDTs (User-Defined Types), templates, objects, or classes.

| Concept | Description | Benefit |
| --- | --- | --- |
| Tag | Named data point with value, quality, timestamp | Basic unit of data |
| Structured tag (UDT / template) | A group of related tags with shared logic and display (for example a pump with command, status, speed, and alarms) | Consistency and fast replication |
| Instance | A specific pump or valve created from a template | Change the template once, update all instances |
| Folder / asset hierarchy | Area, unit, equipment organization | Navigation, security, and reporting by area |
| Expression / derived tag | Calculated from other tags | Unit conversions, status roll-ups |
| Memory (internal) tag | Value held in SCADA only | Operator selections, set points, UI state |
| Parameterized graphics | Screens or faceplates bound to an instance by parameter | One screen design reused for many assets |

Recommended naming hierarchy:

```text
Site/Area/Unit/Equipment/Attribute
Example: Plant1/Mixing/Tank1/LT101/PV
```

Keep the PLC-side structure and the SCADA-side template aligned. A PLC data structure with the same members as the SCADA template makes bulk tag creation, import, and validation much easier.

---

### Connectivity

| Method | Description | Notes |
| --- | --- | --- |
| Native driver | Vendor-specific protocol implementation | Often the best performance for that vendor's devices |
| OPC UA client | Connects to OPC UA servers in PLCs, gateways, or other systems | Vendor-neutral, secure, self-describing, supports subscriptions |
| OPC DA (legacy) | COM and DCOM based | Fragile to configure; legacy only |
| MQTT / Sparkplug B | Publish and subscribe messaging | Report by exception, suited to edge and cloud, requires a broker |
| Modbus, DNP3, IEC 60870-5-101/104 | Classic SCADA and telemetry protocols | Check support for event buffering, time stamps, and unsolicited reporting |
| SQL / ODBC | Database connectivity | Recipes, work orders, reporting |
| REST / WebSocket / gRPC | API integration | Enterprise and cloud integrations |

**Key Points**

- Prefer subscription-based, vendor-neutral connectivity (OPC UA, MQTT) for new work, and use native drivers where they offer proven advantages.
- Isolate field communication (device drivers) from supervisory logic so a driver failure does not take down alarms or history.
- Provide separate redundant communication paths where availability demands it.
- Acquisition strategies such as polling, report by exception, and store and forward apply on top of whichever connectivity method is chosen.

#### Verifying an OPC UA Endpoint During Commissioning

A short script confirms that an OPC UA server is reachable and that a node returns good data before configuring the SCADA platform. This example uses the open-source `asyncua` Python library. Endpoint URL, security policy, and node identifiers are placeholders.

```python
import asyncio
from asyncua import Client

ENDPOINT = "opc.tcp://192.168.10.20:4840"
NODE_ID = "ns=3;s=Tank1.Level"   # placeholder: use the identifier from the server's address space

async def main():
    async with Client(url=ENDPOINT, timeout=5) as client:
        node = client.get_node(NODE_ID)
        value = await node.read_value()
        print(f"{NODE_ID} = {value}")

asyncio.run(main())
```

**Output**

```text
ns=3;s=Tank1.Level = 2.47
```

If the call fails, check the endpoint address, firewall rules, security mode, and certificate trust before changing SCADA configuration. Production connections should use signed and encrypted sessions with trusted certificates.

---

### Alarm Management

| Practice | Description |
| --- | --- |
| Rationalization | Every alarm has a defined cause, consequence, operator action, and priority |
| Prioritization | Limited priority levels (commonly three or four) |
| Deadband and delay | Prevent chatter from noisy signals |
| Shelving and suppression | Controlled, audited ways to hide nuisance or dependent alarms |
| State-based alarming | Alarms enabled or suppressed by operating mode |
| Alarm history and analytics | Alarm rate, standing alarms, top offenders, floods |
| Management of change | Formal approval for alarm configuration changes |

Common benchmarks from alarm management standards and guidance (such as ISA-18.2 and EEMUA 191) put a manageable average alarm rate on the order of one alarm per ten minutes per operator in steady state. [Inference] Treat these as starting targets and verify against the current standard and the site's own operating context.

Decide whether alarms are generated in the PLC or in the SCADA platform. PLC-generated alarms are detected at scan speed and persist independently of SCADA uptime, whereas SCADA-generated limit alarms are quick to configure but depend on the platform's polling and availability.

---

### Historian and Data Storage

| Aspect | Considerations |
| --- | --- |
| Logging mode | Cyclic (fixed interval), on change (with deadband), or on trigger |
| Compression | Deadband or swinging-door compression reduces storage but discards detail |
| Retention | Raw data vs aggregated data, with tiered retention periods |
| Query performance | Time-range queries, aggregation, and number of concurrent users |
| Store and forward | Local buffering at the collector when the historian is unreachable |
| Late data handling | Accepting backfilled data with original timestamps |
| Data quality | Preserving quality codes, handling bad or uncertain values |
| Backup and archiving | Scheduled backups, restore testing, archive formats |

#### Storage Sizing

$$S = N_{log}\; r\; b\; T$$

where $N_{log}$ is the number of logged tags, $r$ is the average sample rate per tag (samples per second), $b$ is the stored bytes per sample, and $T$ is the retention time in seconds.

**Example**

10,000 tags log on change at an average of 0.1 samples per second per tag, with 24 bytes per stored sample.

$$\text{Daily} = 10{,}000 \times 0.1 \times 24 \times 86{,}400 \approx 2.07\ \text{GB}$$



$$\text{Yearly} = 2.07 \times 365 \approx 757\ \text{GB}$$

With an assumed 5:1 compression ratio from the historian's storage engine (an assumption, since actual ratios depend on the data and the product):

$$\text{Yearly (compressed)} \approx \frac{757}{5} \approx 151\ \text{GB}$$

**Output**

```text
Raw daily storage      : ~2.07 GB
Raw yearly storage     : ~757 GB
Compressed (5:1) yearly: ~151 GB
```

Add headroom for indexes, metadata, replication, and growth, and plan for the longest retention requirement from regulation or process analysis.

---

### Scalability and Performance Sizing

| Metric | Description |
| --- | --- |
| Tag count | Number of external and internal tags |
| Active tag updates per second | Rate at which values change and propagate to the tag engine |
| Concurrent clients | Number of simultaneously connected operator or web sessions |
| Subscribed tags per client | Tags needed by each open screen |
| Alarm rate | Normal rate and peak (flood) rate |
| Historian ingest rate | Sustained and burst samples per second |
| Script load | Number and frequency of gateway and client scripts |
| Database load | Query and write rates to external SQL systems |

The tag engine's update load is approximately:

$$U = N_{tags}\; f_{active}\; f_{rate}$$

where $f_{active}$ is the fraction of tags whose values change in a given period and $f_{rate}$ is the average update frequency of those tags.

**Example**

A system has 100,000 tags. About 15 percent change in any given second, with an effective rate of 1 update per second each.

$$U = 100{,}000 \times 0.15 \times 1 = 15{,}000\ \text{updates/s}$$

Across 20 clients where each client views a screen of 400 tags with an average of 10 percent changing per second:

$$U_{clients} = 20 \times 400 \times 0.10 = 800\ \text{updates/s}$$

**Output**

```text
Server tag engine load : ~15,000 updates/s
Client-side delivery   : ~800 updates/s
```

Client load is dominated by what is displayed, not by the total tag count. This is why subscribing only to tags on open screens is a core scalability practice. Final sizing should come from vendor guidance and a performance test with representative data, since behavior varies by product and configuration.

---

### Redundancy and High Availability

| Model | Description | Considerations |
| --- | --- | --- |
| Cold standby | A spare server is started manually after failure | Low cost; long recovery time |
| Warm standby | A secondary server is running, with periodic synchronization | Moderate recovery time; possible loss of recent data |
| Hot standby | The secondary stays in step with the primary and takes over automatically | Short failover; higher cost and complexity |
| Active-active | Both servers share load | Complex state management; platform-dependent |
| Geographic redundancy | Separate sites with independent infrastructure | Disaster recovery; network latency and synchronization |

Redundancy applies to several layers: servers, networks, storage, drivers or communication paths, historians, and power. Avoid shared failure modes, such as two servers on one virtual host or one switch.

For a redundant pair where each server has availability $A_s$ and automatic failover succeeds with probability $c$ (the failover coverage), a simplified unavailability model is:

$$U_{sys} \approx (1-c)\,U_s + c\,U_s^{2}, \qquad U_s = 1 - A_s$$

**Example**

Each server has $A_s = 99.5\%$, so $U_s = 0.005$, and failover coverage is $c = 0.98$.

$$U_{sys} \approx 0.02(0.005) + 0.98(0.005)^2 = 0.0001 + 0.0000245 = 0.0001245$$



$$A_{sys} \approx 99.9876\%, \qquad \text{Downtime} \approx 0.0001245 \times 8760 \approx 1.09\ \text{h/year}$$

With perfect failover ($c = 1$):

$$U_{sys} = 0.000025, \qquad \text{Downtime} \approx 0.22\ \text{h/year} \approx 13\ \text{min/year}$$

**Output**

```text
Imperfect failover (c = 0.98): ~1.09 h/year downtime
Perfect failover (c = 1.0)   : ~13 min/year downtime
```

This simplified model assumes independent failures and ignores failover time itself. It shows that the reliability of the failover mechanism dominates the result, so failover must be tested, not assumed.

```mermaid
sequenceDiagram
    participant P as Primary Server
    participant S as Standby Server
    participant C as Clients
    participant D as Field Devices
    P->>D: Poll or subscribe (active)
    P->>S: Synchronize state and history
    P->>C: Serve data and alarms
    Note over P: Primary fails
    S->>S: Detect missed heartbeat
    S->>D: Take over communication
    S->>C: Clients reconnect to standby
    Note over S: Standby is now active
    P-->>S: Recovered primary rejoins as standby
    S->>P: Resynchronize state and history
```

---

### Deployment Options

| Option | Description | Considerations |
| --- | --- | --- |
| Physical servers | Dedicated hardware | Predictable performance; slower recovery and replacement |
| Virtualization | VMs on a hypervisor cluster | Snapshots, live migration, shared infrastructure risks; check vendor support statements |
| Containers | Gateways or services in containers | Repeatable deployment, version pinning; persistent storage, licensing, and networking need design |
| Edge appliances | Industrial PCs at the site | Local autonomy, limited resources |
| Cloud-hosted | SCADA servers or services in a cloud provider | Remote access and elasticity; latency, connectivity dependence, and security design |
| Hybrid | Local servers plus cloud analytics | Common pattern; requires clear data boundaries |

For virtualized or containerized deployments, separate redundant servers across hosts, size storage for historian I/O, reserve CPU and memory for real-time components, and test failover and restore procedures.

---

### Security

| Control | Purpose |
| --- | --- |
| Network segmentation | Isolate control networks from business IT using zones and conduits |
| Role-based access control | Limit who can view, acknowledge, write, and configure |
| Directory integration | Central identity management (for example Active Directory or an identity provider) |
| Multi-factor authentication | Protect remote and privileged access |
| Encryption in transit | TLS for web clients, OPC UA SignAndEncrypt, VPNs |
| Certificate management | Trust lists and renewal for OPC UA and web services |
| Secrets management | Store credentials outside project files where the platform allows |
| Audit logging | Track operator actions, configuration changes, and logins |
| Patch management | Scheduled testing and deployment of OS, runtime, and platform updates |
| Hardening | Disable unused services, remove default accounts, restrict ports, use application allow-listing |
| Backup and restore | Protected, tested backups of configuration and history |
| Remote access | Brokered through a DMZ, jump host, or secure remote access gateway |
| Monitoring | Network and host monitoring for anomalies |

Relevant frameworks include IEC 62443 (industrial automation and control system security), NIST SP 800-82 (ICS security guidance), and sector-specific rules such as NERC CIP for the North American bulk electric system. Supervisory write capability deserves particular scrutiny. Limit write permissions to the minimum roles and validate all setpoints in the PLC.

---

### Engineering Workflow and Configuration Management

| Practice | Description |
| --- | --- |
| Template-driven design | Build equipment templates and graphics once, instantiate many times |
| Version control | Store configuration in Git or the platform's change-tracking system. TIA Portal V21 introduced an export format designed for integration with version control systems. Ignition 8.3 added Git-based version control and collaboration. |
| Environments | Separate development, test, and production systems with controlled promotion |
| Bulk configuration | Import tags and alarms from spreadsheets or PLC tag exports |
| Naming standards | A written tag and screen naming convention |
| Style guide | Standard colors, symbols, layouts, and navigation |
| Change management | Review, approval, and rollback plan for production changes |
| Documentation | Tag list, network diagram, alarm philosophy, user roles, backup procedures [eenewseurope](https://www.eenewseurope.com/en/siemens-boosts-automation-workflow-with-new-tia-portal-v21)[arcweb](https://www.arcweb.com/node/161547) |

#### Example Supervisory Script

Platforms provide scripting for tasks that do not belong in the PLC. The example below follows the style of Jython scripting used in some platforms, with a tag read and a log entry. Function names and syntax differ by product and version, so check the platform's current scripting reference.

```python
# Example: periodic check of tank level quality and value (platform-specific API; verify before use)
paths = ["[default]Plant1/Mixing/Tank1/LT101/PV",
         "[default]Plant1/Mixing/Tank1/LT101/HiHiAlarm"]

values = system.tag.readBlocking(paths)
log = system.util.getLogger("TankMonitor")

for path, qv in zip(paths, values):
    if qv.quality.isGood():
        log.info("%s = %s" % (path, qv.value))
    else:
        log.warn("%s has bad quality: %s" % (path, qv.quality))
```

Keep safety logic and time-critical interlocks in the PLC. Supervisory scripts should be treated as non-real-time, and the PLC must remain safe if the script stops or the SCADA connection is lost.

---

### Trends in SCADA Platforms

| Trend | Description |
| --- | --- |
| Web-first visualization | HTML5 clients replacing or complementing installed desktop clients. AVEVA's 2026 release, for example, advances a common web architecture across its HMI and SCADA products. |
| MQTT and Unified Namespace | Report-by-exception, publish-and-subscribe data flow and structured data models. AVEVA's 2026 release includes MQTT 5 support and Unified Namespace publishing of structured models. |
| Open scripting languages | Server-side Python and C# options in addition to proprietary scripting |
| Git and DevOps workflows | Text-based configuration formats, version control, and automated deployment |
| Containerization | Packaged gateways and services for repeatable deployment |
| Built-in high availability | Redundancy features moving from add-on to core. Rockwell's FactoryTalk Optix gained high availability in late 2026. |
| AI-assisted engineering | Generative assistants for building screens and configurations. Optix added a generative AI design-time assistant. [Inference] Treat generated configuration as a draft to be reviewed and tested like any engineer's work. |
| Modern historians | Time-series engines integrated into the platform |
| Stronger security defaults | Secret providers, certificate management, retirement of weak credential methods [AVEVA Operations Control 2026: A modern foundation for open, connected, and AI-ready HMI/SCADA +3](https://www.aveva.com/en/perspectives/blog/aveva-operations-control-2026-a-modern-foundation-for-open-connected-and-ai-ready-hmi-scada/) |

---

### Migration and Lifecycle Management

Migrating a legacy SCADA system is often harder than building a new one, because the old system holds years of tuned alarms, graphics, and tribal knowledge.

| Phase | Activities |
| --- | --- |
| Assessment | Inventory tags, graphics, scripts, alarms, reports, interfaces, and users; classify by complexity and criticality |
| Strategy | Choose big-bang, phased by area, or parallel-run migration; define rollback criteria |
| Design | Re-use data models; decide what to rebuild rather than convert; harmonize naming |
| Conversion | Use vendor migration tools where available, but plan for manual rework of scripts and complex graphics |
| Testing | Functional tests, performance tests, failover tests, operator trials |
| Training | Operators and maintenance staff; update procedures |
| Cutover | Staged, with fallback to the old system during the agreed window |
| Decommissioning | Archive history and configuration; retire the old system |

Lifecycle tactics for a new system:

- Track the vendor's support policy, including how long each version receives patches. Vendors may offer long-term support releases with restricted changes and extended patch windows.
- Budget for periodic upgrades rather than leaving the system untouched for a decade.
- Keep the operating system and platform within vendor-supported combinations.
- Maintain an off-platform export of tags, alarms, and graphics definitions where the platform allows it.

---

### Testing and Commissioning

| Test | Objective |
| --- | --- |
| Factory Acceptance Test (FAT) | Verify configuration against specification with simulated or real devices before shipment |
| Site Acceptance Test (SAT) | Verify performance on the real network with real field devices |
| Point-to-point verification | Confirm every tag reads and writes correctly from the field to the screen |
| Alarm verification | Confirm limits, priorities, messages, and acknowledgments |
| Failover and redundancy test | Force failures of servers, networks, and drivers |
| Performance and load test | Verify response times with full tag counts and expected client load |
| Security test | Verify permissions, network boundaries, and patch levels |
| Backup and restore test | Restore from backup onto a clean system |
| Operator trial | Operators exercise normal and abnormal scenarios |

---

### Troubleshooting Guide

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| All tags from one device show bad quality | Connection lost, wrong address, firewall, device in a mode that blocks access | Test the path (ping, port check); verify driver status; check device diagnostics |
| Slow screens or delayed updates | Too many subscribed tags per screen, overloaded server, slow scripts, network latency | Review tag counts per screen; profile server CPU and memory; examine script execution time |
| Historian gaps | Collector or database down, store-and-forward not enabled or full, clock problems | Check historian status and buffers; verify time synchronization |
| Duplicate or out-of-order history after reconnect | Backfill without duplicate handling | Check late-data and duplicate settings |
| Alarm floods | Chattering signals, missing deadband, cascading alarms | Identify top offenders; add deadband, delay, and suppression logic |
| Failover does not occur or is slow | Heartbeat network misconfigured, synchronization problems, shared failure mode | Test heartbeat path; review failover logs; verify independent hosts and switches |
| OPC UA connection rejected | Certificate not trusted, security policy mismatch, expired certificate | Inspect trust lists and policy settings; check certificate dates |
| Operators cannot write values | Role permissions, tag access mode, object disabled by interlock logic | Check user roles, tag write permissions, and enable bindings |
| Web client works internally but not remotely | Proxy, firewall, TLS certificate, or authentication configuration | Check DMZ routing, certificate chain, and identity provider settings |
| Upgrade breaks scripts or graphics | Deprecated functions, changed behavior across versions | Read release notes; test in a non-production environment first |
| Data appears frozen without alarms | Missing quality handling, stale-data detection absent | Add quality overlays, heartbeat tags, and comm-loss alarms |

---

### Best Practices

- Start from requirements, including availability, tag counts, protocols, regulatory needs, and expected life, before looking at products.
- Test candidates with a proof of concept that uses real devices, representative screens, and realistic load.
- Model total cost of ownership over the system's lifetime, including upgrades, support, and engineering effort.
- Use templates and structured tags from the start, and keep PLC and SCADA data structures aligned.
- Keep control and safety logic in PLCs or safety systems, and treat the SCADA platform as supervisory.
- Provide visible communication and data-quality indications, and design explicit behavior for loss of communication.
- Design redundancy around independent failure domains and test failover regularly.
- Segment networks, apply role-based access, protect secrets, and keep systems patched within vendor-supported combinations.
- Put configuration under version control and maintain separate development, test, and production environments.
- Document the alarm philosophy, naming standards, network design, and recovery procedures.
- Plan upgrades and migrations as routine activities, and track vendor lifecycle announcements.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Selecting on demo appearance alone | Surprises in scalability, drivers, or maintainability |
| Ignoring lifecycle and vendor roadmap | Forced migration with little notice |
| Counting only license cost | Underestimating engineering, support, and hardware costs |
| One-off screens for every device | High maintenance cost and inconsistent operator experience |
| No separation between development and production | Untested changes reach operators |
| Single points of failure hidden in shared infrastructure | Redundant servers fail together |
| Treating redundancy as untestable | Failover fails when needed |
| Leaving default credentials and open remote access | Security incidents |
| Over-reliance on SCADA scripting for time-critical logic | Unpredictable behavior and failure when the SCADA connection drops |
| Unreviewed generated or imported configuration | Latent errors in production |
| Skipping backup restore tests | Backups that cannot be restored |

---

### Platform Evaluation Checklist

| Item | Verified |
| --- | --- |
| Requirements document approved (tags, sites, protocols, availability, compliance) | ☐ |
| Candidate platforms support all installed device protocols | ☐ |
| Current vendor version, support policy, and roadmap reviewed | ☐ |
| Licensing model costed over the full lifecycle | ☐ |
| Proof of concept completed with real devices | ☐ |
| Performance test passed at projected tag and client counts | ☐ |
| Failover and redundancy tests passed | ☐ |
| Security review completed (segmentation, roles, certificates, patching) | ☐ |
| Historian sizing and retention plan defined | ☐ |
| Alarm management approach defined | ☐ |
| Version control and environment strategy defined | ☐ |
| Training and local support availability confirmed | ☐ |
| Backup, restore, and disaster recovery plan tested | ☐ |

**Conclusion**

SCADA software platforms provide the connectivity, data engine, alarming, history, visualization, scripting, and security services that turn PLC data into supervisory control and plant-wide visibility. Platforms differ in architecture, licensing, vendor alignment, and strengths, with PLC-vendor-integrated suites, independent software platforms, telemetry-focused systems, and open-source stacks each suited to different circumstances. Strong selections come from clear requirements, quantitative sizing, weighted evaluation, hands-on proof of concept, and attention to security, redundancy, and lifecycle. Current industry direction favors web-first clients, MQTT and Unified Namespace architectures, open scripting, Git-based workflows, built-in high availability, and containerized deployment. Vendor offerings change quickly, so verify product details against current documentation.

**Related Topics**

- OPC UA architecture, security modes, and certificate management
- MQTT, Sparkplug B, and Unified Namespace design
- ISA-18.2 alarm management lifecycle
- SCADA historian design, compression, and store and forward
- Redundant SCADA server design and failover testing
- IEC 62443 zones and conduits for SCADA networks
- SCADA protocols for telemetry: DNP3 and IEC 60870-5-104
- Virtualization and containerization of SCADA systems
- Version control and DevOps for industrial automation
- Legacy SCADA migration planning
- SCADA reporting, KPIs, and MES integration
- Edge computing and cloud integration for industrial data