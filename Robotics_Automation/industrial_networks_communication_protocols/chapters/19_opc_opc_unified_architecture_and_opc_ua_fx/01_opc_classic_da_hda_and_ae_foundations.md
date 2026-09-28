## OPC Classic: DA, HDA, and A&E Foundations


### Overview

OPC (originally "OLE for Process Control," now retroactively referred to as **OPC Classic** to distinguish it from its successor OPC Unified Architecture) is a family of Microsoft Windows-specific interoperability standards developed by the OPC Foundation beginning in the mid-1990s to provide a standardized way for industrial software applications (HMI/SCADA, historians, control systems) to access process data, historical data, and alarm/event information from diverse underlying automation hardware, without requiring custom, device-specific driver development for every combination of software and hardware. OPC Classic comprises three principal specifications relevant to this foundational overview: **OPC DA (Data Access)**, **OPC HDA (Historical Data Access)**, and **OPC A&E (Alarms and Events)**, each addressing a distinct category of industrial data exchange need.

### Key Points

- **Built on Microsoft COM/DCOM**: OPC Classic specifications are built on Microsoft's Component Object Model (COM) and Distributed COM (DCOM) technologies, making OPC Classic inherently Windows-platform-dependent — a foundational architectural characteristic that shaped both its adoption patterns and its eventual limitations.
- **Client-Server model**: An OPC Server exposes data from an underlying automation device or system (a PLC, DCS, or other data source); an OPC Client (an HMI, SCADA system, historian, or custom application) connects to one or more OPC Servers to consume that data, decoupling the client application from needing device-specific native drivers.
- **Three core specifications, three data categories**: OPC DA addresses real-time current process data; OPC HDA addresses time-series historical data; OPC A&E addresses alarm and event notifications — together covering the primary categories of data an industrial monitoring/control application typically needs.
- **Driver consolidation value proposition**: Prior to OPC, software vendors and system integrators needed to write and maintain custom drivers for every combination of automation hardware and software platform; OPC's standardized interface allowed a single OPC Server per hardware platform to serve any OPC-compliant client, and a single OPC-compliant client to consume data from any OPC-compliant server.

### Architectural Foundation: COM/DCOM

```mermaid
flowchart TD
    A["Automation Hardware (svg_diagram)"] --> B["OPC Server (COM Component)"]
    B -->|"Local: COM"| C["OPC Client (Same Machine)"]
    B -->|"Remote: DCOM"| D["OPC Client (Different Machine)"]
```

OPC Classic's reliance on COM (for same-machine client-server communication) and DCOM (for networked, cross-machine communication) was a pragmatic choice reflecting the dominant Windows-based automation software ecosystem of the mid-1990s. This foundation provided OPC Classic with mature, well-understood component interoperability semantics at the time, but became an increasingly significant limitation as industrial computing diversified: DCOM's configuration (involving Windows security settings, firewall traversal, and networked COM object activation) was notoriously complex to set up correctly across machine and network boundaries, and the tight coupling to Windows meant OPC Classic servers and clients could not natively run on non-Windows platforms (Linux-based embedded controllers, for instance) without additional bridging software.

[Inference] The specific degree of difficulty engineers commonly experienced configuring DCOM for OPC communication is well-documented anecdotally across industrial automation practitioner communities and vendor support literature from the era, though this reflects general practitioner experience rather than a formally quantified metric.

### OPC DA (Data Access)

OPC DA is the foundational and most widely adopted OPC Classic specification, providing standardized access to **real-time current process data** — the live values of process variables (temperatures, pressures, flow rates, device statuses) as currently held by the underlying automation system.

**Core Concepts**:

- **Items**: The fundamental addressable data points in OPC DA, each representing a single process variable (e.g., a specific PLC register or DCS point), identified by a unique item ID string.
- **Groups**: Client-defined logical collections of items, allowing a client to organize related items together and configure shared properties (such as update rate) for the group as a whole rather than per-item.
- **Quality**: Every data value returned by OPC DA is accompanied by a quality indicator (e.g., Good, Bad, Uncertain), allowing client applications to distinguish reliable current data from stale, communication-failed, or otherwise suspect readings — a critical feature for industrial applications where acting on bad data can have safety or production consequences.
- **Timestamp**: Each value includes a timestamp indicating when that value was last updated at the source, allowing clients to assess data freshness independent of when the client itself polled or received the value.

```mermaid
flowchart LR
    A["OPC DA Server"] --> B["Group 1"]
    A --> C["Group 2"]
    B --> D["Item: Tank1_Level"]
    B --> E["Item: Tank1_Temp"]
    C --> F["Item: Pump1_Status"]
```

**Communication Modes**: OPC DA supports both synchronous (client explicitly requests current values) and asynchronous (server notifies client of value changes, reducing unnecessary polling traffic) access patterns, along with subscription-based mechanisms allowing a client to receive updates only when a value changes by more than a configured deadband, reducing network and processing overhead compared to constant full-value polling.

### OPC HDA (Historical Data Access)

OPC HDA extends the OPC Classic model to **historical, time-series process data**, addressing the need for client applications (trending displays, reporting tools, historians consuming data from other historians) to retrieve process variable values over past time ranges, rather than only the current live value that OPC DA provides.

**Core Concepts**:

- **Raw Data Retrieval**: Returns the actual stored historical values and timestamps for a given item over a specified time range, as originally recorded by the underlying historian.
- **Processed/Aggregated Data Retrieval**: Returns computed aggregates over specified time intervals — averages, minimums, maximums, totals, standard deviations, and similar statistical summaries — allowing a client to retrieve, for example, hourly average values over a month without needing to retrieve and locally process every raw sample itself.
- **Interpolated Data Retrieval**: Returns values at specific, client-requested time points, interpolated from the underlying stored data where an exact sample does not exist at that precise timestamp.
- **Annotations**: Supports textual annotations attached to historical data points, allowing operators or engineers to record contextual notes (e.g., explaining an anomalous reading) associated with specific historical values.

```mermaid
flowchart TD
    A["OPC HDA Client Request"] --> B{"Request Type"}
    B -->|"Raw Data"| C["Return stored values/timestamps as recorded"]
    B -->|"Processed/Aggregated"| D["Return computed statistics over intervals (avg, min, max, etc.)"]
    B -->|"Interpolated"| E["Return values at specific requested time points"]
```

OPC HDA's value proposition was particularly significant for plants using historian software from one vendor while needing to access that historical data from client applications (reporting tools, third-party analytics) from a different vendor — prior to OPC HDA, this typically required historian-vendor-specific APIs or export/import processes rather than a standardized query interface.

### OPC A&E (Alarms and Events)

OPC A&E addresses standardized access to **alarm conditions and discrete events** occurring within the underlying automation system — distinct from OPC DA's continuous process values, alarms and events are typically discrete occurrences (a high-temperature alarm activating, an operator acknowledging an alarm, a system startup event) that client applications (alarm management systems, event loggers, HMI alarm banners) need to receive and process.

**Core Concepts**:

- **Conditions**: Represent a state that can be active or inactive and can transition between severity levels (e.g., a "High Temperature" condition on a given process point that becomes active when a threshold is exceeded).
- **Simple Events**: Represent discrete, momentary occurrences without an ongoing active/inactive state (e.g., an operator login event, a batch completion event).
- **Tracking Events**: Represent events associated with a specific, identifiable item, tracking a change relevant to that item over time.
- **Alarm Attributes**: Alarms carry attributes such as severity, associated process value, acknowledgment state, and active/inactive status, allowing client alarm management applications to present and prioritize alarms appropriately.
- **Subscription-Based Notification**: Clients subscribe to alarm and event notifications matching specified filter criteria (by area, severity, condition type, etc.), receiving asynchronous notifications as matching alarms/events occur, rather than needing to continuously poll for alarm state.

```mermaid
flowchart LR
    A["Process Condition Change"] --> B["OPC A&E Server"]
    B -->|"Filtered Subscription"| C["Alarm Management Client"]
    B -->|"Filtered Subscription"| D["Event Logging Client"]
```

### Relationship Between the Three Specifications

| Specification | Data Category | Typical Consuming Application | Access Pattern |
| --- | --- | --- | --- |
| OPC DA | Real-time current process values | HMI/SCADA displays, control logic interfaces | Polling, subscription-based value change notification |
| OPC HDA | Historical/time-series process values | Trending, reporting, cross-vendor historian access | Query-based (raw, aggregated, interpolated retrieval) |
| OPC A&E | Alarms and discrete events | Alarm management, event logging, HMI alarm banners | Subscription-based asynchronous notification |

These three specifications were typically implemented as separate, independently addressable server interfaces even when offered by the same underlying vendor's product suite (a single automation platform might expose an OPC DA server, an OPC HDA server, and an OPC A&E server, each with its own connection and configuration), reflecting OPC Classic's specification-by-specification evolution rather than a single, unified underlying data model — a characteristic that OPC Unified Architecture later addressed directly by consolidating these categories (along with additional capabilities) into a single, unified information model and communication framework.

### Limitations That Motivated OPC UA's Development

- **Windows/DCOM dependency**: Inability to natively support non-Windows platforms without bridging software, and DCOM's configuration complexity across networks and firewalls.
- **Fragmented specifications**: DA, HDA, and A&E (along with other, less universally adopted OPC Classic specifications) existed as separate interfaces rather than a unified data and information model, requiring separate client-side implementation effort to consume each category.
- **Security limitations**: DCOM's security model, while functional, was not purpose-designed for the security requirements increasingly demanded of industrial control system communications as cybersecurity concerns grew.
- **No built-in semantic/type modeling**: OPC Classic's item-based model provided limited standardized means to describe the meaning, structure, and relationships of the data being exchanged beyond basic item identification and quality/timestamp metadata.

### Conclusion

OPC Classic's three foundational specifications — OPC DA for real-time data access, OPC HDA for historical time-series data, and OPC A&E for alarms and events — established the standardized client-server interoperability model that transformed industrial software integration in the late 1990s and 2000s, freeing client applications from needing device-specific drivers for every automation hardware platform. Built on Microsoft's COM/DCOM component technology, this foundation provided substantial interoperability value but carried architectural limitations — Windows dependency, DCOM configuration complexity, and specification fragmentation across DA/HDA/A&E — that directly motivated the OPC Foundation's subsequent development of OPC Unified Architecture as a platform-independent, unified successor.

**Related Topics**

- OPC Unified Architecture (OPC UA) as the platform-independent successor to OPC Classic
- Microsoft COM/DCOM component technology fundamentals
- OPC UA's unified information modeling versus OPC Classic's fragmented specifications
- Historian software architecture and cross-vendor historical data access
- Alarm management system design and OPC A&E integration patterns
- Migration strategies from OPC Classic to OPC UA