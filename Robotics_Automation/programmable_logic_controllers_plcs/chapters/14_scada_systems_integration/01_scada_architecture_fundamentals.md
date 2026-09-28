## SCADA Architecture Fundamentals


### Overview

Supervisory Control and Data Acquisition (SCADA) systems provide centralized monitoring and control across geographically distributed or facility-wide industrial processes, extending beyond the scope of a single PLC/HMI pairing to coordinate data collection, alarming, and supervisory control across multiple sites, remote assets, or large-scale facility infrastructure. This item covers the foundational architectural components and design patterns common to SCADA system implementations.

### SCADA vs. Standalone HMI: A Scope Distinction

While the terms are sometimes used loosely interchangeably, SCADA and standalone HMI systems differ primarily in scope and architecture:

| Aspect | Standalone HMI | SCADA System |
| --- | --- | --- |
| Typical scope | Single machine, cell, or small process area | Facility-wide, multi-site, or geographically distributed |
| Data sources | Typically one or a few PLCs | Often numerous PLCs, RTUs, and other data sources, potentially across multiple sites |
| Central server architecture | Often none — HMI communicates directly with PLC | Typically includes dedicated SCADA server(s) aggregating data from distributed sources |
| Communication distance | Local (same building/area) | Can span wide geographic areas via WAN, radio, cellular, or satellite links |
| Redundancy expectations | Varies, often single-unit | Frequently includes server and communication redundancy given broader operational criticality |

[Inference] Because industry usage of the terms "SCADA" and "HMI" is not perfectly standardized, and some smaller SCADA-labeled products blur into HMI-scope functionality while some large HMI/SCADA platforms support both scopes from a common product line, the distinction described here reflects a common conceptual framing rather than a precise, universally agreed technical boundary between the two terms.

### Core SCADA Architecture Components

```mermaid
flowchart TD
    A[Field Devices: PLCs, RTUs, Sensors] -->|Communication Network| B[SCADA Server/Master Station]
    B --> C[Historian Database]
    B --> D[Client Workstations/HMI Displays]
    B --> E[Alarm Management System]
    B --> F[Reporting/Analytics Tools]
    D --> G[Operators/Engineers]
```

### Field Devices and RTUs

**Programmable Logic Controllers (PLCs):** As covered extensively elsewhere in this material, PLCs provide localized control logic execution and serve as a primary data source for SCADA systems in many modern architectures.

**Remote Terminal Units (RTUs):** Historically distinct from PLCs, RTUs are purpose-built devices designed for remote data acquisition and control, often deployed in geographically dispersed locations (pipeline monitoring stations, remote wellheads, water/wastewater lift stations) with communication capability suited to wide-area, potentially bandwidth-constrained or intermittent links (radio, cellular, satellite). [Inference] The functional distinction between an RTU and a PLC has narrowed considerably over time as modern PLCs increasingly incorporate ruggedized, low-power, and wide-area communication capabilities historically associated with RTUs, so the specific terminology used in a given installation often reflects historical/vendor convention as much as a strict technical distinction.

### SCADA Server / Master Station

The central SCADA server (or redundant server pair in higher-availability architectures) aggregates data from all connected field devices, maintains the real-time process data model, executes supervisory-level alarm evaluation, and serves data to client workstations and other consuming applications:

- **Data acquisition/polling engine:** Manages communication with all connected field devices/RTUs/PLCs across potentially many different protocols and communication media, presenting a unified real-time data model to the rest of the SCADA system regardless of the underlying field communication method.
- **Central alarm processing:** May perform alarm evaluation logic centrally at the server level (as opposed to, or in addition to, alarm logic executed locally within individual PLCs), particularly for alarms that depend on correlating data from multiple distributed sources.
- **Historian integration:** Typically interfaces directly with a historian database (as covered under trending/historical data topics) for long-term data storage and later retrieval.

### Client Workstations and Distributed HMI

Unlike a single-station standalone HMI, SCADA architectures typically support multiple simultaneous client workstations — potentially in a central control room, at remote field offices, or via mobile/remote access — all viewing and interacting with the same underlying real-time data maintained by the SCADA server, rather than each client independently polling field devices.

```mermaid
flowchart LR
    A[SCADA Server] --> B[Control Room Client 1]
    A --> C[Control Room Client 2]
    A --> D[Remote Office Client]
    A --> E[Mobile/Remote Access Client]
```

This client-server pattern (as opposed to each client independently polling field devices directly) reduces redundant field communication load and ensures all clients present a consistent view of current system state.

### Communication Media for Distributed SCADA

Given SCADA's frequent geographic distribution, field communication media beyond the local Ethernet/fieldbus networks covered under standard industrial networking topics are commonly employed:

| Media | Typical Application | Considerations |
| --- | --- | --- |
| Licensed/unlicensed radio | Remote sites without wired infrastructure access (pipelines, remote pump stations) | Line-of-sight or repeater-dependent range, weather sensitivity, licensing requirements for certain frequency bands |
| Cellular (3G/4G/5G) | Remote sites within cellular coverage | Ongoing carrier service cost, coverage dependent on carrier network, potential latency/reliability variation |
| Satellite | Extremely remote sites without cellular or radio infrastructure feasibility | Higher latency, typically highest per-site cost, weather-related signal degradation |
| Leased telecom lines | Legacy long-distance connections, still present in some older installations | Increasingly less common as other options have become more cost-effective |
| Fiber optic (owned or leased) | High-bandwidth, high-reliability connections between major sites within reasonable distance | Higher installation cost but best performance/reliability where distance and cost justify it |

```mermaid
flowchart TD
    A[Central SCADA Server] --> B[Radio Link to Remote Site 1]
    A --> C[Cellular Link to Remote Site 2]
    A --> D[Fiber Link to Nearby Major Site 3]
    A --> E[Satellite Link to Extremely Remote Site 4]
```

### Polling and Data Update Strategies for Distributed Sites

**Report-by-exception:** Rather than continuously polling every remote data point at a fixed interval (which may be impractical or costly over bandwidth-constrained or metered communication links such as cellular or satellite), many distributed SCADA architectures configure remote devices to transmit data only when a value changes beyond a configured threshold, or at a periodic "heartbeat" interval confirming continued operation, substantially reducing communication bandwidth and cost compared to constant full polling.

**Store-and-forward:** For communication links subject to intermittent outages, remote devices may buffer/store collected data locally during a communication interruption and transmit the buffered data once connectivity is restored, avoiding permanent data loss from a temporary communication gap — a capability of particular importance for remote, unattended sites where continuous connectivity cannot be guaranteed.

```mermaid
flowchart TD
    A[Remote RTU] --> B{Communication Link Available?}
    B -->|Yes| C[Transmit Current and Buffered Data to SCADA Server]
    B -->|No - Link Down| D[Buffer Data Locally]
    D --> B
```

### SCADA System Redundancy

Given the often broader operational criticality of SCADA systems (managing utility infrastructure, pipelines, water/wastewater systems, or facility-wide production), redundancy is frequently implemented at multiple architectural levels:

- **Redundant SCADA servers:** A primary and standby (or active-active) server pair, with automatic failover if the primary server becomes unavailable, minimizing the risk of a single server failure causing a complete loss of supervisory visibility and control.
- **Redundant communication paths:** Where feasible, dual communication links (e.g., primary fiber with cellular backup) to critical remote sites, reducing the risk that a single communication path failure isolates a site from the SCADA system entirely.
- **Historian redundancy:** Redundant historian database configurations to avoid loss of historical data continuity in the event of a single historian server failure.

### SCADA and Regulatory/Critical Infrastructure Context

SCADA systems are frequently associated with critical infrastructure sectors — electric utility transmission/distribution, water/wastewater treatment and distribution, oil and gas pipelines, and similar large-scale distributed infrastructure — which in many jurisdictions brings additional regulatory cybersecurity and reliability requirements (such as NERC CIP standards in North American electric utility contexts) beyond what might apply to a purely internal, single-facility manufacturing HMI/SCADA system. [Inference] The specific regulatory framework and compliance obligations applicable to a given SCADA system depend heavily on the specific industry sector, jurisdiction, and the criticality classification of the particular infrastructure involved, so applicable regulatory guidance for the specific sector and region should be consulted rather than assuming a uniform regulatory landscape across all SCADA applications.

### SCADA Integration with Broader Enterprise Systems

```mermaid
flowchart TD
    A[Field Devices / PLCs / RTUs] --> B[SCADA Server]
    B --> C[Historian]
    C --> D[MES - Manufacturing Execution System]
    C --> E[ERP - Enterprise Resource Planning]
    C --> F[Business Intelligence / Analytics Platforms]
```

SCADA-collected data increasingly feeds into higher-level enterprise systems — Manufacturing Execution Systems (MES) for production tracking and scheduling, Enterprise Resource Planning (ERP) systems for broader business/inventory integration, and business intelligence platforms for cross-facility or cross-enterprise analytics — reflecting the layered "automation pyramid" concept in which SCADA occupies a supervisory tier between field-level control (PLCs/RTUs) and enterprise-level business systems.

### Common SCADA Architecture Design Considerations

- **Scalability planning:** Designing the SCADA server and communication architecture with reasonable headroom for anticipated future site or tag count growth, since retrofitting a significantly undersized initial architecture can be considerably more disruptive than appropriately sizing the initial design.
- **Communication cost/bandwidth trade-offs:** Particularly for distributed sites on metered communication links (cellular, satellite), balancing desired data update frequency and resolution against ongoing communication cost.
- **Cybersecurity architecture for wide-area communication:** Distributed SCADA communication paths, particularly those traversing public networks (cellular, internet-based links), require appropriate security measures (VPN tunneling, encryption, authentication) given their exposure beyond a purely local, physically-secured facility network.
- **Failover and redundancy testing:** Ensuring configured redundancy mechanisms (server failover, communication path switching) are periodically tested under realistic conditions rather than assumed to function correctly based solely on initial configuration, since untested failover mechanisms are a documented source of unexpected downtime when an actual failure occurs and the redundancy does not perform as designed.

**Related Topics:**

- HMI to PLC Communication Setup
- Trending and Historical Data Display
- Industrial Cybersecurity: OT/IT Network Segmentation
- OPC DA and OPC UA
- Redundant PLC Architectures and High-Availability Control Systems
- Manufacturing Execution Systems (MES) Integration