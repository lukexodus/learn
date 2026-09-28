## Production and process twins


### Definition and Purpose

A **production and process twin** is the digital twin phase governing the transition from validated design to physical manufacture — modeling not the *product* itself but the **manufacturing system that produces it**: the production line, process equipment, material flows, and control logic that transform raw materials or components into finished goods. This distinguishes it sharply from the design-stage twin (which validates a product's own geometry and physics before it exists) and from the operational twin of the product itself (which tracks the finished, in-service asset after manufacture) — a production twin's subject is the **factory or process**, not the item coming off the line.

This positions the production/process twin as the second phase in this chapter's lifecycle arc: it receives the as-designed configuration and requirements traceability handed off from the design-stage twin, and its outputs (as-built configuration, process parameters, quality data) become the foundation the operational twin phase builds upon.

### Core Technical Scope

**1. Virtual Commissioning at Production Scale**

While virtual commissioning was introduced under the design-stage twin as a technique for validating individual production-system control logic against a virtual mechanical model before physical deployment, the production/process twin extends this to the **full production system scale** — an entire line or cell, with multiple interacting stations, material-handling systems, and plant-wide control/SCADA logic — rather than a single machine or subsystem. At this scale, virtual commissioning validates not just individual station logic but the *choreography* between stations: timing dependencies, buffer/queue behavior, and failure-mode propagation across the line.

**2. ISO 23247 as the Governing Framework**

The production/process twin phase is the primary application context for **ISO 23247** (the Digital Twin Framework for Manufacturing, covered under the IEC/ISO/consortium standards landscape entry in this chapter). Recall that ISO 23247 partitions a manufacturing digital twinning system into layers via its four parts (Overview, Reference Architecture, Digital Representation of Manufacturing Elements, Information Exchange), and is explicitly standards-agnostic at the representation layer, pointing to standards such as ISO 10303 (STEP), IEC 62264 (ISA-95), AutomationML, AAS, OPC UA, MTConnect, and others for representing the **Observable Manufacturing Elements (OME)** that constitute the twinned production system. A production/process twin is, in practice, frequently the concrete implementation target that an ISO 23247-compliant architecture is built to serve — the standard's manufacturing-specific functional entities exist precisely to model equipment, personnel, material, process, and facility elements at production scale.

**3. Process Parameter Modeling and Optimization**

Beyond validating that a line's control logic functions correctly, production/process twins model the **process parameters** governing throughput, quality, and resource consumption — cycle times, machine utilization, material consumption rates, energy usage, and defect/scrap rates. This enables simulation-based process optimization (adjusting line balancing, buffer sizing, or scheduling logic in simulation before physically reconfiguring the line) using the same design-space-exploration principle introduced under design-stage twins, but applied here to production-system configuration rather than product geometry.

**4. Real-Time Production Monitoring and Zero Defect Manufacturing**

Once a production twin's virtual model is validated and the physical line is operating, the twin's role shifts toward **live synchronization** with the running production system — consuming real-time sensor and machine-controller data (via the same OPC UA, MQTT, and IIoT-application-enablement-platform connectivity patterns covered elsewhere in this chapter) to detect deviations from expected process behavior. A well-documented application pattern is **Zero Defect Manufacturing (ZDM)**: using a production digital twin, often compliant with ISO 23247 and aligned with RAMI 4.0, to enable real-time and early identification of defects along an assembly process — for example, in dimensional-measurement inspection stations placed within an automotive assembly line's body shop — allowing defects to be prevented at a single stage rather than propagating downstream to later, more costly-to-correct stages of the process.

**5. Bridging Design Intent and As-Built Reality**

A production/process twin sits at the critical juncture where **as-designed** data (from the design-stage twin) must be reconciled with **as-built** reality: manufacturing tolerances, material substitutions, process deviations, and configuration changes made during actual production. Maintaining this reconciliation is what allows the digital thread (introduced under comprehensive PLM-integrated twin suites) to remain accurate as it hands off from production into the operational phase — an operational twin built on stale as-designed data, without production-phase reconciliation, will diverge from the physical asset's true configuration over time.

### Relationship to Enterprise System Layers (ISA-95 / IEC 62264)

Production and process twins typically operate within the **ISA-95 (IEC 62264)** enterprise-control hierarchy — the classic manufacturing operations management layering (Level 0: physical process, Level 1: sensing/actuation, Level 2: supervisory control/SCADA, Level 3: Manufacturing Execution Systems/MES, Level 4: ERP/business planning). A production digital twin typically draws data from and interacts most directly with Levels 0–3, providing a simulation and monitoring capability that spans the physical-process-to-MES boundary, while remaining connected upward to Level 4 (ERP/PLM) for scheduling, work-order, and business-context data — this is the layer at which a production twin's connectivity commonly interfaces with the IIoT application-enablement platforms and PLM-integrated twin suites covered elsewhere in this chapter.

### Architecture Diagram: Production/Process Twin within the Lifecycle and Enterprise Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 560">
<text x="450" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a2e">Production and Process Twin Architecture (svg_diagram)</text>

<rect x="30" y="55" width="220" height="60" rx="6" fill="#fdf6e3" stroke="#b58900" stroke-width="1.5" />
<text x="140" y="78" text-anchor="middle" font-size="10" font-weight="bold" fill="#7a5c00">From Design-Stage Twin</text>
<text x="140" y="95" text-anchor="middle" font-size="9" fill="#7a5c00">As-designed config, requirements, ROMs</text>
<line x1="250" y1="85" x2="290" y2="85" stroke="#333" stroke-width="2" marker-end="url(#pt1)" />

<rect x="290" y="55" width="580" height="130" rx="8" fill="#e0e8f7" stroke="#2a4d8a" stroke-width="2" />
<text x="580" y="80" text-anchor="middle" font-size="13" font-weight="bold" fill="#12264d">ISO 23247 Manufacturing Digital Twin Framework</text>
<rect x="310" y="95" width="130" height="75" rx="5" fill="#dbe6fa" stroke="#2a4d8a" />
<text x="375" y="115" text-anchor="middle" font-size="8" font-weight="bold" fill="#12264d">Part 1</text>
<text x="375" y="130" text-anchor="middle" font-size="8" fill="#12264d">Overview &amp;</text>
<text x="375" y="143" text-anchor="middle" font-size="8" fill="#12264d">principles</text>
<rect x="450" y="95" width="130" height="75" rx="5" fill="#dbe6fa" stroke="#2a4d8a" />
<text x="515" y="115" text-anchor="middle" font-size="8" font-weight="bold" fill="#12264d">Part 2</text>
<text x="515" y="130" text-anchor="middle" font-size="8" fill="#12264d">Reference</text>
<text x="515" y="143" text-anchor="middle" font-size="8" fill="#12264d">architecture</text>
<rect x="590" y="95" width="130" height="75" rx="5" fill="#dbe6fa" stroke="#2a4d8a" />
<text x="655" y="115" text-anchor="middle" font-size="8" font-weight="bold" fill="#12264d">Part 3</text>
<text x="655" y="130" text-anchor="middle" font-size="8" fill="#12264d">OME digital</text>
<text x="655" y="143" text-anchor="middle" font-size="8" fill="#12264d">representation</text>
<rect x="720" y="95" width="130" height="75" rx="5" fill="#dbe6fa" stroke="#2a4d8a" />
<text x="785" y="115" text-anchor="middle" font-size="8" font-weight="bold" fill="#12264d">Part 4</text>
<text x="785" y="130" text-anchor="middle" font-size="8" fill="#12264d">Information</text>
<text x="785" y="143" text-anchor="middle" font-size="8" fill="#12264d">exchange</text>

<rect x="30" y="200" width="840" height="250" rx="8" fill="#f7e0e8" stroke="#7a2a4d" stroke-width="2" />
<text x="450" y="222" text-anchor="middle" font-size="12" font-weight="bold" fill="#4d1226">ISA-95 / IEC 62264 Enterprise-Control Hierarchy</text>
<rect x="60" y="235" width="780" height="35" rx="4" fill="#fce4ec" stroke="#7a2a4d" />
<text x="80" y="257" font-size="9" fill="#4d1226">Level 4 — ERP / Business Planning (scheduling, work orders) — PLM-integrated twin suite interface</text>
<rect x="60" y="275" width="780" height="35" rx="4" fill="#fce4ec" stroke="#7a2a4d" />
<text x="80" y="297" font-size="9" fill="#4d1226">Level 3 — Manufacturing Execution System (MES) — Opcenter / production twin core</text>
<rect x="60" y="315" width="780" height="35" rx="4" fill="#fce4ec" stroke="#7a2a4d" />
<text x="80" y="337" font-size="9" fill="#4d1226">Level 2 — Supervisory Control / SCADA — virtual commissioning validation target</text>
<rect x="60" y="355" width="780" height="35" rx="4" fill="#fce4ec" stroke="#7a2a4d" />
<text x="80" y="377" font-size="9" fill="#4d1226">Level 1 — Sensing / Actuation — OPC UA, IIoT AEP connectivity</text>
<rect x="60" y="395" width="780" height="35" rx="4" fill="#fce4ec" stroke="#7a2a4d" />
<text x="80" y="417" font-size="9" fill="#4d1226">Level 0 — Physical Process (assembly line, process equipment)</text>

<line x1="450" y1="450" x2="450" y2="480" stroke="#333" stroke-width="2" marker-end="url(#pt1)" />
<rect x="230" y="485" width="440" height="55" rx="6" fill="#d1ead9" stroke="#1a4d33" stroke-width="1.5" />
<text x="450" y="507" text-anchor="middle" font-size="10" font-weight="bold" fill="#0d2618">To Operational Product Twin</text>
<text x="450" y="524" text-anchor="middle" font-size="9" fill="#0d2618">Reconciled as-built configuration, quality/process history</text>
</svg>

### Zero Defect Manufacturing Detection Flow

```mermaid
sequenceDiagram
    participant Line as Physical Assembly Line
    participant Insp as Inspection Station (dimensional measurement)
    participant Twin as Production Digital Twin
    participant Ctrl as Line Control System

    Line->>Insp: Part passes through inspection point
    Insp->>Twin: Measured dimensional data
    Twin->>Twin: Compare against expected tolerance
    (as-designed model + process parameters)
    alt Deviation detected
        Twin->>Ctrl: Flag anomaly, halt/divert affected part
        Twin->>Twin: Root-cause analysis against
        upstream process parameters
        Ctrl-->>Line: Prevent propagation to downstream stations
    else Within tolerance
        Twin->>Line: Continue normal flow
    end
    Twin->>Twin: Log process data for
    as-built reconciliation
```

### Practical Implementation Considerations

- **Scale distinguishes production twins from design-stage virtual commissioning**: While the underlying virtual-commissioning technique is shared with design-stage twins, production/process twins must handle full-line-scale simulation complexity — multiple interacting stations, realistic material-flow timing, and plant-wide control logic — which is computationally and organizationally more demanding than validating a single machine or subsystem in isolation.
- **ISO 23247's standards-agnostic representation layer requires an explicit selection decision**: Because ISO 23247 does not mandate a specific representation technology, implementing a production twin requires deliberately selecting which of the permitted standards (AAS, OPC UA, AutomationML, MTConnect, STEP, or others) will represent the Observable Manufacturing Elements — this decision should align with the broader standards-selection considerations covered under the IEC/ISO/consortium standards landscape entry, particularly regarding existing tooling and long-term interoperability priorities.
- **As-built reconciliation is easy to neglect and costly to skip**: Because production/process twins sit at the transition between as-designed and as-built states, organizations under schedule pressure may be tempted to treat the design-stage model as sufficiently accurate without formal as-built reconciliation — this creates a latent data-quality problem for the subsequent operational twin phase, which depends on accurate as-built configuration to remain trustworthy over the asset's service life.
- **Early defect detection value is concentrated at single-stage prevention**: The Zero Defect Manufacturing pattern's core value proposition is preventing defect propagation from a single stage to downstream stages — this means inspection-station placement and detection-latency (how quickly a deviation is flagged relative to line cycle time) are first-order design decisions for a production twin's effectiveness, not secondary implementation details.

**Key Points**

- Production and process twins model the manufacturing system itself (the line, process equipment, and control logic) rather than the product being manufactured — distinguishing this phase from both design-stage twins (pre-existence validation) and operational product twins (in-service tracking).
- ISO 23247 is the primary governing framework for this lifecycle phase, providing a standards-agnostic manufacturing digital twin architecture that points to AAS, OPC UA, AutomationML, STEP, and other standards for representing Observable Manufacturing Elements.
- Virtual commissioning extends from design-stage single-machine validation to full production-line-scale choreography validation at this phase, catching integration and timing errors before physical deployment.
- Zero Defect Manufacturing applications use real-time production twin monitoring to detect and prevent defect propagation at the earliest possible stage, exemplified in automotive assembly-line dimensional-inspection use cases.
- Production twins operate primarily across ISA-95/IEC 62264 Levels 0–3 (physical process through MES) while remaining connected to Level 4 (ERP/PLM) for scheduling and business context, and are responsible for reconciling as-designed data against as-built reality before handoff to the operational twin phase.

**Related Topics**

- Design-stage and engineering twins — the preceding lifecycle phase whose validated configuration and requirements this phase receives
- IEC, ISO, and industry consortium standards landscape — detailed ISO 23247 structure and standards-selection guidance
- Industrial IoT application-enablement platforms — the live connectivity layer feeding real-time production twin monitoring
- Comprehensive PLM-integrated twin suites — digital thread continuity across the design-to-production handoff
- Operational and in-service product twins (next lifecycle phase in this chapter)
- ISA-95/IEC 62264 enterprise-control hierarchy in depth
- Zero Defect Manufacturing methodologies and quantified cost-avoidance case studies