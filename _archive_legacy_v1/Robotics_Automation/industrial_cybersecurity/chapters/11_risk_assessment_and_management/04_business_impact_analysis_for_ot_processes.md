## Business Impact Analysis for OT Processes

### Overview

Business Impact Analysis (BIA) is the structured process of identifying and evaluating the effects that disruption to a business function or process would have on an organization, quantifying the criticality of that function and establishing recovery objectives. Applied to OT, BIA extends beyond the traditional IT-focused BIA scope of "how much revenue is lost per hour of system downtime" to encompass physical process consequence — safety, environmental, regulatory, and production impacts that OT-specific disruptions uniquely carry, and which drive both cybersecurity risk prioritization and business continuity/disaster recovery planning.

### Purpose and Relationship to Risk Assessment

**Key Points**

- BIA answers a distinct but related question to general risk assessment: rather than "what is the likelihood and consequence of a specific threat," BIA asks **"if this process or asset were unavailable/disrupted, what would the operational and business consequence be, regardless of cause"** — BIA is cause-agnostic, considering disruption from cyber attack, equipment failure, natural disaster, or human error equally
- BIA outputs — particularly **Recovery Time Objective (RTO)** and **Recovery Point Objective (RPO)** — directly inform business continuity planning, disaster recovery design, and the consequence dimension of cybersecurity risk assessments performed under frameworks like IEC 62443-3-2
- Where IEC 62443-2-1's risk analysis element considers cyber-specific threat scenarios, BIA provides the underlying **criticality baseline** that risk assessment then applies threat-specific likelihood against — BIA generally precedes and informs, rather than duplicates, threat-driven risk assessment

```mermaid
flowchart LR
    BIA["Business Impact Analysis (svg_diagram)<br/>Cause-agnostic criticality & impact baseline"]
    RISK["Cyber Risk Assessment<br/>(IEC 62443-3-2, threat-specific)"]
    BCP["Business Continuity /<br/>Disaster Recovery Planning"]

    BIA --> RISK
    BIA --> BCP
```

### Core BIA Concepts

#### Recovery Time Objective (RTO)

The maximum tolerable duration a process or system can be unavailable before consequences become unacceptable to the organization.

#### Recovery Point Objective (RPO)

The maximum tolerable amount of data or state loss, measured in time, that the organization can accept — relevant to control system configuration, historian data, and process state recovery in OT contexts, not merely IT data backups.

#### Maximum Tolerable Downtime (MTD) / Maximum Tolerable Period of Disruption (MTPD)

The absolute outer limit beyond which disruption causes consequences the organization considers unrecoverable or catastrophic — RTO is typically set with margin below MTD to allow buffer for actual recovery execution.

```mermaid
flowchart LR
    DISRUPT["Disruption Occurs (svg_diagram)"]
    RTO_POINT["RTO<br/>(target recovery time)"]
    MTD_POINT["MTD<br/>(absolute outer limit)"]

    DISRUPT -->|time elapses| RTO_POINT
    RTO_POINT -->|buffer margin| MTD_POINT
```

### OT-Specific BIA Dimensions

**Key Points**

A BIA conducted for an OT process must evaluate impact across dimensions that a traditional IT-centric BIA (focused primarily on financial/operational impact) typically does not weight as heavily:

| Impact Dimension | OT-Specific Consideration |
| --- | --- |
| Safety | Risk of injury or fatality to personnel or the public from process disruption or unsafe shutdown/restart |
| Environmental | Risk of release, spill, or emissions resulting from uncontrolled or improperly sequenced process interruption |
| Production/Operational | Direct output loss, product quality impact, equipment damage from improper shutdown sequencing |
| Regulatory/Compliance | Reporting obligations triggered by disruption (e.g., environmental permit violations, NERC CIP reportable events) |
| Financial | Direct revenue loss, contractual penalties, equipment replacement/repair costs |
| Reputational | Public/customer/community trust impact, particularly pronounced for utilities and public-facing infrastructure |

- Unlike a typical IT application where "impact" scales relatively smoothly with downtime duration, OT process impact can be **highly non-linear** — a controlled, planned shutdown of a chemical process may carry minimal consequence, while an uncontrolled, unplanned interruption of the same process at the wrong point in its cycle could trigger a safety event, meaning BIA for OT must consider not just *duration* of disruption but *manner* of disruption (controlled vs. uncontrolled)

### The BIA Process for OT

```mermaid
flowchart TD
    S1["1. Identify Critical (svg_diagram)<br/>Processes and Functions"]
    S2["2. Identify Supporting<br/>OT Systems per Process"]
    S3["3. Assess Impact of<br/>Disruption Across Dimensions"]
    S4["4. Determine RTO/RPO<br/>per Process/System"]
    S5["5. Identify Interdependencies<br/>and Cascading Effects"]
    S6["6. Prioritize and Document<br/>Findings for BCP/DR and Risk Programs"]

    S1 --> S2 --> S3 --> S4 --> S5 --> S6
```

#### 1. Identify Critical Processes and Functions

Working with process engineering and operations leadership (not cybersecurity staff alone) to enumerate the physical processes the facility performs — production lines, safety systems, utility systems (power, water, HVAC supporting the process).

#### 2. Identify Supporting OT Systems

Map each critical process to the specific OT systems (PLCs, SIS, HMIs, historians, network infrastructure) that enable it — this mapping is a direct consumer of the asset inventory established as a prerequisite activity.

#### 3. Assess Impact of Disruption

For each process/system, evaluate impact across the safety/environmental/operational/financial/reputational dimensions at increasing disruption durations (e.g., 1 hour, 8 hours, 24 hours, 1 week) — often visualized as an impact-over-time curve showing how consequence severity escalates.

**Example**

Illustrative impact escalation for a refinery process unit:

| Disruption Duration | Impact |
| --- | --- |
| < 1 hour | Minimal — buffer capacity absorbs interruption |
| 1–4 hours | Moderate — production loss, no safety impact if shutdown sequence completed |
| 4–24 hours | Major — extended production loss, potential product quality/off-spec output |
| > 24 hours | Severe — extended outage may require full unit re-commissioning, safety review before restart |

#### 4. Determine RTO/RPO

Based on the impact assessment, establish target recovery times per process/system — often differentiated by criticality tier, with safety-related systems requiring far more conservative (shorter) RTOs than, for example, a non-critical historian.

#### 5. Identify Interdependencies and Cascading Effects

**Key Points**

OT processes frequently depend on shared utilities (electrical power, cooling water, compressed air, network infrastructure) whose disruption cascades across multiple otherwise-independent processes — BIA must trace these dependencies explicitly, since analyzing each process in isolation would miss the compounding effect of a shared-dependency failure affecting several critical processes simultaneously.

#### 6. Prioritize and Document

Consolidate findings into a BIA report that feeds directly into business continuity/disaster recovery plan development and into the consequence inputs used by cyber risk assessment methodologies (informing, for example, the SL-Target assignment for a zone under IEC 62443-3-2).

### Practical Example: BIA Summary Table

**Output**

A condensed BIA summary for a mid-sized manufacturing facility:

| Process/System | Safety Impact | Environmental Impact | RTO | RPO | Priority Tier |
| --- | --- | --- | --- | --- | --- |
| Safety Instrumented System | Severe if unavailable during process upset | N/A (SIS itself, not process) | Immediate (no tolerable downtime) | N/A | Tier 1 — Critical |
| Basic Process Control (main line) | Moderate (controlled shutdown feasible) | Low | 4 hours | 15 minutes (config data) | Tier 1 — Critical |
| Plant Historian | None direct | None | 24 hours | 1 hour | Tier 2 — Important |
| Engineering Workstation (backup) | None direct | None | 48 hours | 24 hours | Tier 3 — Standard |

### Relationship to Standards and Regulatory Frameworks

- **IEC 62443-2-1:** BIA-derived criticality classification directly supports the business rationale and risk analysis elements of the CSMS, and RTO/RPO findings inform the backup/recovery requirements addressed under system-level FR7 (Resource Availability) in IEC 62443-3-3
- **NERC CIP-009 (Recovery Plans):** requires documented recovery plans for BES Cyber Systems — BIA-derived RTO/RPO figures provide the objective basis against which recovery plan testing and adequacy are evaluated
- **ISO 22301 (Business Continuity Management):** the general-purpose international standard for business continuity management systems; BIA as practiced there provides the generic methodological template that OT-specific BIA extends with the safety/environmental dimensions unique to physical process industries
- **NIST SP 800-34:** U.S. government contingency planning guidance that includes BIA methodology, commonly referenced alongside NIST SP 800-82 for federal or federally-regulated OT environments

### Common Pitfalls

- Conducting BIA using only IT/financial impact criteria, omitting safety and environmental dimensions that are often the actual primary driver of criticality in industrial processes
- Treating impact as linearly scaling with downtime duration, missing the non-linear risk introduced by uncontrolled versus controlled shutdown scenarios
- Failing to trace shared-dependency cascading effects (power, cooling, network), resulting in an underestimate of aggregate impact when a single shared resource fails
- Performing BIA as a one-time exercise disconnected from subsequent risk assessment and business continuity planning, rather than treating it as a living input that both processes continuously draw upon
- Conducting BIA without direct process engineering and operations involvement, resulting in impact assessments that are technically documented but do not reflect actual operational reality

### Conclusion

Business Impact Analysis provides the essential, cause-agnostic criticality and consequence baseline that both OT-specific business continuity planning and cyber risk assessment methodologies depend upon, requiring explicit attention to safety, environmental, and non-linear disruption-manner considerations that distinguish it meaningfully from traditional IT-focused BIA practice. By establishing clear RTO/RPO targets per process and system, tracing cross-process dependencies, and directly involving process and operations engineering expertise, a well-executed OT BIA ensures that subsequent risk prioritization, recovery planning, and cybersecurity investment decisions are grounded in an accurate understanding of what disruption to each process would actually mean for safety, environment, and business continuity.

**Related Topics**

- NERC CIP-009 Recovery Plan Requirements and Testing
- ISO 22301 Business Continuity Management System Standard
- RTO/RPO-Driven Backup and Recovery Architecture for Control Systems
- Cascading Dependency Analysis for Shared OT Utility Systems
- IEC 62443-3-3 FR7 Resource Availability Requirements
- Controlled vs. Uncontrolled Process Shutdown Risk Differentiation
- Asset Inventory as a Prerequisite Input to Business Impact Analysis