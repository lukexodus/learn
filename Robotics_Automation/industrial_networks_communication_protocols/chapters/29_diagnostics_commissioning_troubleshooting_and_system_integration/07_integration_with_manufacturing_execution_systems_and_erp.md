## Integration with Manufacturing Execution Systems and ERP


### Overview

Integration with Manufacturing Execution Systems (MES) and Enterprise Resource Planning (ERP) systems addresses the network architecture and data flow patterns connecting the shop floor to business-level planning and execution systems. This integration sits at the top of the traditional automation hierarchy—corresponding to Purdue Model Levels 3 and 4/5—and represents the point where operational technology data becomes business-relevant information for scheduling, quality management, inventory control, and enterprise reporting. Because this integration inherently bridges OT and IT domains, it is architecturally and functionally deeply connected to the Industrial DMZ practices covered elsewhere, while introducing its own specific data flow patterns and integration technologies.

### MES and ERP: Distinguishing Roles

**Key Points**

- **MES (Manufacturing Execution System)**: software that manages and monitors work-in-process on the factory floor in real time or near-real time, tracking production orders, work instructions, quality data, genealogy/traceability, and equipment status—functioning as the operational bridge between the plant floor control systems (Level 1–2) and business-level planning (ERP).
- **ERP (Enterprise Resource Planning)**: enterprise-wide business software managing broader organizational functions—finance, procurement, high-level production planning, supply chain, human resources—operating at a longer time horizon and higher level of abstraction than MES's shop-floor, shift-level operational focus.
- **ISA-95 as the reference model**: the ISA-95 (IEC 62264) standard defines the functional hierarchy and standardized data exchange models (B2MML, an XML-based schema) commonly referenced when architecting MES-to-ERP and control-system-to-MES integration, providing a vendor-neutral framework for what data should flow between these layers and in what form.

```mermaid
flowchart TD
    ERP[Level 4/5 - ERP<br/>Business Planning, Finance] <--> MES[Level 3 - MES<br/>Production Execution, Quality, Genealogy]
    MES <--> SCADA[Level 2/3 - SCADA/DCS<br/>Supervisory Control]
    SCADA <--> PLC[Level 0/1 - PLCs, Field Devices]
```

### Data Flow Patterns

**Key Points**

- **Downward flow (ERP to MES to Control)**: production orders, schedules, recipes/formulas, and work instructions typically flow downward from ERP through MES to the control layer, informing what should be produced, in what sequence, and according to what specification.
- **Upward flow (Control to MES to ERP)**: production counts, quality results, equipment status, downtime events, and material consumption typically flow upward from the control layer through MES to ERP, informing business-level visibility into actual production performance, inventory consumption, and order fulfillment status.
- **MES as an aggregation and translation layer**: rather than ERP directly polling individual PLCs (which would create an inappropriate direct connection spanning multiple Purdue levels and security zones), MES aggregates and contextualizes shop-floor data into business-relevant units (a completed batch, a quality disposition, a downtime reason code) before passing it to ERP, and similarly translates ERP-level orders into shop-floor-executable work instructions.

### Network Architecture Considerations

**Key Points**

- **MES positioning relative to the IDMZ**: MES systems are typically positioned at Purdue Level 3 (site operations), residing within the OT-side network rather than directly on the enterprise network, given MES's need for real-time or near-real-time interaction with the control layer; MES-to-ERP communication then crosses the IT/OT boundary via the IDMZ, consistent with the broader segmentation architecture.
- **Database replication and API-based integration**: rather than direct database connections spanning the IDMZ boundary, integration is commonly implemented via a replicated database, message queue, or API gateway positioned within the IDMZ, allowing ERP systems to consume MES data without a direct query path reaching into the OT network.
- **Batch vs. real-time integration patterns**: some MES-ERP integrations operate on a batch/scheduled basis (e.g., end-of-shift production summary transferred to ERP), while others require more near-real-time integration (inventory consumption updates needed for just-in-time material replenishment)—the required latency and update frequency significantly influences the appropriate integration technology and network bandwidth planning.
- **Network load considerations**: MES systems querying multiple PLCs and SCADA systems for real-time production data can generate meaningful network load on the control network layer, similar to historian polling considerations, and should be sized and architected with awareness of the underlying control network's capacity.

### Common Integration Technologies

**Key Points**

- **OPC UA**: increasingly used as a standardized data exchange layer between control systems and MES, offering the same vendor-neutral, secure communication benefits discussed in SCADA/DCS/Historian integration contexts.
- **B2MML (Business To Manufacturing Markup Language)**: an XML schema based on the ISA-95 standard, historically used for structured data exchange between MES and ERP systems, particularly for production scheduling and performance data exchange.
- **Message queuing/middleware platforms**: enterprise service bus or message queue technologies (e.g., MQTT for lightweight IIoT-style data, or more traditional enterprise messaging platforms) are commonly used as the integration backbone, decoupling MES and ERP systems so that each can operate independently even if the other is temporarily unavailable.
- **Direct database integration (legacy pattern)**: older or simpler integrations sometimes rely on direct database queries or scheduled data export/import between MES and ERP databases; this pattern is generally discouraged for connections crossing the IT/OT boundary given the tighter coupling and potential security exposure compared to a mediated API or messaging approach, though it may remain common for lower-risk MES-to-ERP connections entirely within the IT domain.

### Time Synchronization and Data Context Considerations

**Key Points**

- Accurate, consistent time synchronization (per NTP/PTP practices established elsewhere in the network) is important for MES-ERP integration specifically because production events, quality results, and downtime records must be correctly time-stamped and sequenced to support accurate genealogy, traceability, and shift-based reporting—a timestamp inconsistency between the control layer and MES can result in production records that don't accurately reflect the true sequence of events.
- **Master data alignment**: consistent identification of products, equipment, work centers, and materials across ERP, MES, and control system layers (avoiding a situation where the same physical asset or product is identified differently in each system) is a data governance consideration that, while not strictly a network topic, directly affects whether the network integration actually delivers usable, consistent information across layers.

### Common Pitfalls

- Allowing ERP systems to query control-layer devices (PLCs, SCADA) directly, bypassing MES's intended aggregation/translation role and creating an inappropriate direct connection across multiple Purdue levels and security zones.
- Implementing direct database connections spanning the IT/OT boundary rather than using an IDMZ-hosted replication, message queue, or API gateway, undermining the segmentation architecture for the sake of integration convenience.
- Underestimating the network and processing load that frequent MES polling of shop-floor devices can place on the control network, potentially degrading control system performance.
- Neglecting time synchronization consistency across the MES/ERP/control system stack, resulting in production and quality records with inconsistent or incorrect event sequencing.
- Treating MES-ERP integration as a purely software/application concern without considering its network architecture implications, resulting in an integration design that conflicts with the facility's established segmentation and security architecture.

**Related Topics**

- Integration with SCADA, DCS, and Historian Systems
- Network Segmentation and Demilitarized Zone Architecture
- ISA-95 Functional Hierarchy and Its Role in Network Segmentation
- OPC UA Security Architecture and Encryption
- Network Time Protocol and IEEE 1588 Precision Time Protocol Fundamentals
- Industrial DMZ (IDMZ) Architecture and Design Patterns