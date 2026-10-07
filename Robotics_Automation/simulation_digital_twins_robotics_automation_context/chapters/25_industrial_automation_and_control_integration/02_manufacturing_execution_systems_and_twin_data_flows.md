## Manufacturing Execution Systems and Twin Data Flows


### Overview

A **Manufacturing Execution System (MES)** is the software layer that manages and monitors work-in-process on a factory floor, sitting architecturally between the real-time control layer (PLCs and SCADA) and the enterprise planning layer (ERP). Where a PLC executes millisecond-scale control logic and a SCADA system supervises and historizes that control activity, an MES answers a different class of question: what should be produced, in what sequence, according to what specification, and what actually happened during production — tracking work orders, genealogy, quality results, and resource utilization at the granularity of individual production events rather than continuous process variables.

For digital twin integration, the MES is frequently the layer that supplies **contextual and business-process meaning** to otherwise low-level sensor and control data. A temperature reading from a PLC tells a digital twin what value a sensor reported; the MES tells the twin which work order, which batch, which operator, and which product specification that reading is associated with. A mature digital twin architecture typically needs data flowing from *both* layers — the SCADA/PLC layer for continuous process telemetry and the MES layer for discrete production context — to construct a complete and actionable model of what is actually happening in a facility.

### Key Points

- **MES occupies the middle tier of the automation/IT hierarchy**, conventionally described using the ISA-95 standard's functional model, which defines Level 0 (physical process), Level 1 (sensing/actuation), Level 2 (supervisory control/SCADA), Level 3 (manufacturing operations management/MES), and Level 4 (business planning/ERP).
- **Core MES functions** typically include: work order/dispatch management, resource allocation and status tracking, product genealogy and traceability, quality management (in-process and final inspection results), performance analysis (e.g., Overall Equipment Effectiveness/OEE calculation), and document/work-instruction management.
- **MES data is predominantly transactional and event-based**, in contrast to the continuous, high-frequency telemetry characteristic of PLC/SCADA data — an MES typically records discrete events (order started, batch completed, quality check passed/failed) rather than a continuously sampled signal.
- **ISA-95 defines standardized information exchange models** (B2MML — Business To Manufacturing Markup Language, an XML implementation of ISA-95) intended to standardize the data exchanged between MES and both the ERP layer above and the control layer below, addressing the same fundamental interoperability problem that OPC UA, AutomationML, and the AAS address at other points in the automation stack.
- **Traceability and genealogy data from MES is often essential for a digital twin's "as-built" record**: while AutomationML and CAD-derived twin data typically represent an "as-designed" state, the MES is frequently the authoritative source for what was *actually* produced — specific material lots, specific operator actions, specific quality deviations — which a digital twin needs to reconcile design intent against production reality.
- **MES bridges design-time and run-time contextualization differently than OPC UA or AAS**: rather than describing an asset's structure or exposing live process values, MES data answers "what production activity is this data associated with," making it a critical contextual anchor for interpreting raw telemetry meaningfully within a digital twin.

### Architecture

#### Position in the Automation Hierarchy (ISA-95 Model)

```mermaid
graph TD
    A[Level 4 - ERP - Business Planning and Logistics] --> B[Level 3 - MES - Manufacturing Operations Management]
    B --> C[Level 2 - SCADA/HMI - Supervisory Control]
    C --> D[Level 1 - PLC/RTU - Basic Control]
    D --> E[Level 0 - Physical Process - Sensors and Actuators]
    B -.->|Work Orders, Schedules| A
    A -.->|Production Plans, BOMs| B
    C -.->|Process Values, Alarms| B
    B -.->|Setpoints, Recipe Parameters| C
```

- **ERP → MES flow**: production plans, bills of materials (BOMs), and demand schedules flow down from ERP, giving MES the business context for what needs to be produced.
- **MES → ERP flow**: completed production quantities, resource consumption, and cost/performance data flow back up to ERP for business reporting and planning adjustment.
- **SCADA → MES flow**: process values, equipment status, and alarm conditions flow up from the supervisory control layer, giving MES visibility into real-time production conditions.
- **MES → SCADA flow**: recipe parameters, setpoints, and work-order-specific configuration flow down to the control layer, translating a business-level order into control-level instructions.

#### Core MES Functional Modules

| Module | Function | Typical Data Generated |
| --- | --- | --- |
| **Work Order / Dispatch Management** | Sequences and releases production orders to the shop floor | Order ID, scheduled start/end, assigned line/resource |
| **Resource Management** | Tracks equipment, personnel, and material availability/status | Resource status (running/idle/down), operator assignment |
| **Product Genealogy / Traceability** | Records material lot consumption and product serialization | Lot numbers, serial numbers, parent-child material relationships |
| **Quality Management** | Captures in-process and final inspection results | Pass/fail results, measured values, non-conformance records |
| **Performance Analysis (OEE)** | Calculates availability, performance, and quality metrics | Downtime reasons, cycle times, scrap/rework counts |
| **Document/Work Instruction Management** | Delivers current work instructions and specifications to operators | Revision-controlled work instructions, specifications |

#### B2MML and ISA-95 Data Exchange

B2MML (Business To Manufacturing Markup Language) is an XML schema implementation of the ISA-95 standard's information models, intended to standardize how the MES layer exchanges structured business and production data with the ERP layer above and, in some implementations, with the control layer below — playing an analogous standardization role to what AutomationML plays for engineering data exchange, but focused specifically on the operational planning/execution boundary rather than the engineering-to-simulation boundary.

```mermaid
graph LR
    A[ERP - SAP, Oracle, etc.] -->|B2MML - Production Schedule| B[MES]
    B -->|B2MML - Production Performance| A
    B --> C[Digital Twin Data Ingestion Layer]
    D[SCADA / PLC Layer] --> C
    C --> E[Contextualized Digital Twin: Process Data + Production Context]
```

### Example: Contextualizing Sensor Data with MES Information

```json
{
  "sensorReading": {
    "tag": "Line3.Oven2.Temperature",
    "value": 187.4,
    "unit": "degC",
    "timestamp": "2026-09-28T14:32:10Z"
  },
  "mesContext": {
    "workOrderId": "WO-2026-004821",
    "productCode": "PC-XR200",
    "batchId": "B-20260928-03",
    "operatorId": "OP-1142",
    "processStep": "Curing - Stage 2",
    "specifiedTempRange": {
      "min": 180.0,
      "max": 195.0
    }
  }
}
```

**Output**

Without the `mesContext` block, the raw sensor reading is a bare number with a timestamp — useful for a general process trend, but insufficient to answer questions like "was this batch produced within specification" or "which work order does this deviation belong to." With MES context joined in, a digital twin can immediately determine that this reading falls within the specified temperature range for batch `B-20260928-03`, enabling downstream quality analytics, genealogy tracing, and root-cause investigation to be performed automatically rather than requiring manual cross-referencing between separate systems.

### Relevance to Digital Twins

1. **Bridges continuous process data and discrete production events**: A digital twin that only ingests SCADA/PLC telemetry can describe *what a machine was doing*, but not *what product or order that activity was producing*; MES integration is typically what allows a twin to answer production-context questions (yield by batch, quality correlation with process conditions, genealogy-based root-cause analysis) rather than purely equipment-condition questions.
2. **Supplies the "as-built"/"as-run" record against "as-designed" twin data**: Where engineering-phase data (from AutomationML, CAD, or an AAS submodel structure) represents design intent, MES data represents what was actually executed — the specific material lots consumed, specific operator actions taken, and specific quality outcomes observed — allowing a digital twin to reconcile design intent against production reality, which is often central to root-cause investigations and continuous improvement initiatives.
3. **OEE and performance metrics give a digital twin a standardized productivity lens**: because OEE (Overall Equipment Effectiveness) calculation is a widely adopted MES function, a digital twin that ingests MES performance data can present equipment and line performance using an industry-standard metric framework rather than requiring bespoke productivity calculations to be built from raw telemetry alone.
4. **Genealogy and traceability data support regulatory and quality digital twin use cases**: in regulated industries (pharmaceuticals, food and beverage, aerospace), MES-sourced genealogy data is frequently the authoritative record required for regulatory compliance and recall investigations, directly connecting a digital twin's contextualization role to the broader lifecycle documentation concerns raised by digital product passports and AAS-based handover documentation.
5. **Standardized exchange formats (B2MML/ISA-95) reduce custom integration burden**: an MES implementing standard ISA-95/B2MML interfaces provides a more predictable, better-documented integration target for a digital twin's data ingestion layer than a fully custom or proprietary MES data export mechanism.

### Comparison: SCADA Data vs. MES Data for Digital Twin Purposes

| Aspect | SCADA/PLC Data | MES Data |
| --- | --- | --- |
| Data nature | Continuous process telemetry, alarms | Discrete production events, transactions |
| Typical granularity | Milliseconds to seconds | Per-order, per-batch, per-event |
| Primary question answered | "What is the process doing right now?" | "What is being produced, and what happened during production?" |
| Standardization reference | OPC UA, various field protocols | ISA-95, B2MML |
| Digital twin role | Real-time process state and condition monitoring | Production context, genealogy, quality, performance metrics |

### Common Pitfalls in Digital Twin Integration

- **Ingesting SCADA telemetry without MES context and assuming completeness**: a digital twin built purely on continuous process data can misattribute anomalies to the wrong production context (wrong batch, wrong product) if MES-sourced work order and batch boundaries are not correctly joined against the timestamped telemetry.
- **Treating MES integration as equivalent in complexity to SCADA integration**: because MES systems are frequently more customized to a specific organization's business processes than SCADA systems (which tend to follow more standardized process-control patterns), MES integration often requires more organization-specific data mapping effort than initially anticipated.
- **Ignoring time synchronization between MES events and SCADA telemetry**: because MES events (order start, batch completion) and SCADA telemetry (continuous sensor readings) originate from different systems with potentially different clock sources, a digital twin's data ingestion layer needs deliberate time-alignment logic to correctly associate the two data streams; unaddressed clock drift or timestamp inconsistency can silently corrupt the resulting contextualized data.
- [Inference] **Underestimating MES data model heterogeneity across a multi-site organization**: because different facilities within the same organization may have implemented MES systems from different vendors, at different times, and with different degrees of ISA-95/B2MML standardization, a digital twin program spanning multiple sites is likely to encounter meaningfully different MES data models at each site, making a fully generic MES integration layer harder to achieve than a single-site pilot might suggest.

### Related Topics

- ISA-95 (IEC 62264) functional hierarchy and standardized information models
- B2MML as an XML implementation of ISA-95 for ERP-MES data exchange
- Overall Equipment Effectiveness (OEE) calculation methodologies
- Product genealogy and traceability systems in regulated manufacturing industries
- Manufacturing Operations Management (MOM) as a broader category encompassing MES functions
- Time synchronization strategies for joining event-based and continuous telemetry data streams