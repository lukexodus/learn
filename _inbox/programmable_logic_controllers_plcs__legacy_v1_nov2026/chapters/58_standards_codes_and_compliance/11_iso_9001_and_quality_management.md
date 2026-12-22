## ISO 9001 and Quality Management


### Purpose and Scope

ISO 9001 is the international standard that sets requirements for a **quality management system (QMS)**. It is generic, applies to any organization regardless of size or sector, and is the only standard in the ISO 9000 family that an organization can be certified against. It certifies the *organization's management system*. It does not certify a product, a PLC, or a piece of software.

PLC work touches a QMS in two ways:

1. **Suppliers of automation** (system integrators, panel builders, OEM machine builders, control software houses). Their QMS governs how they quote, design, program, build, test, deliver, and support control systems. Customers often require ISO 9001 certification in tender documents.
2. **Manufacturers that use PLCs** in production. The PLC executes quality-critical functions such as recipe enforcement, inline measurement, reject handling, error-proofing, traceability, and calibration interlocks. Its logic, data, and change history become QMS evidence.

Quality management is related to, but distinct from, other compliance disciplines:

| Discipline | Question It Answers | Typical Standards |
| --- | --- | --- |
| Quality management | Do we consistently meet customer and regulatory requirements and improve? | ISO 9001 |
| Functional safety | Is the machine safe for people when something fails? | IEC 61508, ISO 13849-1, IEC 62061 |
| Food and product safety | Is the product safe to consume or use? | HACCP, ISO 22000, FSSC 22000 |
| Cybersecurity | Is the control system protected from malicious or accidental compromise? | IEC 62443 |
| Information security | Is business information protected? | ISO/IEC 27001 |

A single PLC program may need to satisfy several of these at once, and each is audited separately.

### Edition Status and Transition

ISO 9001:2015 is the edition that organizations are certified to today. A revised sixth edition, ISO 9001:2026, was scheduled for publication on 16 September 2026. The scale of change is described as moderate, much smaller than the 2015 revision. A transition period of about three years from publication is generally expected. The publication date is not a compliance deadline. Existing certificates do not become invalid on publication. [Revision of ISO 9001 +6](https://www.sqs.ch/en/services/products/iso-90012026)

**Key Points**

- [Unverified] Confirm the final published text, clause numbering, and the transition deadlines set by your accreditation and certification bodies before updating a QMS or tender documents. The clause numbers used in this reference follow ISO 9001:2015 and may differ in the revised edition.
- Sector standards built on ISO 9001 (for example IATF 16949 for automotive, AS/EN 9100 for aerospace) are revised on their own schedules, typically after the base standard, and commonly have shorter transitions. [Inference] Check each scheme owner's transition rules.
- The core ideas covered here (process approach, risk-based thinking, evidence of control) are stable across both editions.

### The ISO 9000 Family

| Document | Role |
| --- | --- |
| ISO 9000:2015 | Fundamentals and vocabulary (defines terms such as nonconformity, verification, validation) |
| ISO 9001:2015 | Requirements, the certifiable standard |
| ISO 9004:2018 | Guidance for sustained organizational success (not for certification) |
| ISO 19011:2018 | Guidelines for auditing management systems |
| ISO/IEC/IEEE 90003:2018 | Guidance on applying ISO 9001 to software engineering |
| ISO 10012:2003 | Requirements for measurement management systems and processes |
| ISO/IEC 17025:2017 | Competence of testing and calibration laboratories (relevant to calibration providers) |

### Quality Management Principles

ISO 9000 defines seven principles that underlie the requirements:

| Principle | Meaning | PLC-Related Example |
| --- | --- | --- |
| Customer focus | Meet and strive to exceed customer requirements | Functional specification traced to customer URS; acceptance tests tied to customer criteria |
| Leadership | Leaders create unity of purpose and direction | Quality policy and objectives that include software defect and FAT first-pass targets |
| Engagement of people | Competent, empowered, engaged people | Programmer competence matrix; training on coding standards |
| Process approach | Manage activities as interrelated processes | Defined project process from quote to post-delivery support |
| Improvement | Ongoing improvement of performance | Lessons-learned reviews feeding library and template updates |
| Evidence-based decision making | Decisions rest on data analysis | SPC charts, alarm and downtime data, defect trends |
| Relationship management | Manage relationships with interested parties | Supplier evaluation of PLC vendors, subcontractors, and calibration labs |

### Structure of ISO 9001

ISO 9001 follows the ISO high-level structure used by other management-system standards (ISO 14001, ISO 45001), with ten clauses. Clauses 1 to 3 cover scope, normative references, and terms. Clauses 4 to 10 contain the auditable requirements and follow the Plan-Do-Check-Act (PDCA) cycle.

```mermaid
flowchart LR
    subgraph P["PLAN"]
        C4["4 Context of the organization"]
        C5["5 Leadership"]
        C6["6 Planning: risks, opportunities, objectives"]
        C7["7 Support: resources, competence, documented information"]
    end
    subgraph D["DO"]
        C8["8 Operation: requirements, design, suppliers, production, release, nonconformity"]
    end
    subgraph K["CHECK"]
        C9["9 Performance evaluation: monitoring, audit, management review"]
    end
    subgraph A["ACT"]
        C10["10 Improvement: corrective action, continual improvement"]
    end
    C4 --> C5 --> C6 --> C7 --> C8 --> C9 --> C10
    C10 -->|"Feeds next cycle"| C4
```

### Clause-by-Clause Relevance to PLC Work

Clause numbers below follow ISO 9001:2015.

| Clause | Requirement Theme | PLC and Automation Interpretation |
| --- | --- | --- |
| 4.1 / 4.2 | Context; needs of interested parties | Identify customers, regulators (food, pharma, automotive), standards bodies, and cybersecurity obligations that shape control system requirements |
| 4.3 | Scope of the QMS | State which sites, products, and services (for example "design, programming, and commissioning of industrial control systems") are covered; justify any non-applicable requirement |
| 4.4 | QMS and its processes | Define inputs, outputs, owners, risks, and performance measures for processes such as engineering, procurement, build, FAT, SAT, and service |
| 5.1 / 5.2 | Leadership and quality policy | Management demonstrates commitment; the policy is communicated and available |
| 5.3 | Roles and authorities | Defined roles such as lead programmer, reviewer, test engineer, and release authority |
| 6.1 | Actions to address risks and opportunities | FMEA or risk assessments for control functions; risks to schedule, competence, supplier, and software quality |
| 6.2 | Quality objectives | Measurable targets such as FAT first-pass rate, post-handover defects, on-time delivery |
| 6.3 | Planning of changes | Changes to the QMS itself (for example adopting a new PLC platform or code standard) are planned |
| 7.1.3 | Infrastructure | Engineering workstations, licensed software, test benches, simulators, version-control servers |
| 7.1.4 | Environment for operation of processes | Suitable test and commissioning conditions, including cleanliness, ESD control, and temperature where relevant |
| 7.1.5 | Monitoring and measuring resources | Calibrated instruments used for acceptance tests and in-process measurement; traceability of calibration |
| 7.1.6 | Organizational knowledge | Lessons learned, code libraries, templates, and application notes retained |
| 7.2 / 7.3 | Competence and awareness | Training and evidence for programming languages, platforms, safety, and quality procedures |
| 7.4 | Communication | Defined communication with customers, subcontractors, and internal teams |
| 7.5 | Documented information | Control of creation, update, retention, and access (see next section) |
| 8.1 | Operational planning and control | Project plans, quality plans, and criteria for processes |
| 8.2 | Requirements for products and services | Review of customer URS, tender conditions, and specifications before commitment; record of changes |
| 8.3 | Design and development | PLC application design, programming, review, verification, and validation (detailed below) |
| 8.4 | Control of externally provided processes, products, and services | Evaluation and control of PLC vendors, software libraries, subcontract programmers, panel shops, and calibration labs |
| 8.5.1 | Control of production and service provision | Controlled conditions, validated "special processes," and actions to prevent human error |
| 8.5.2 | Identification and traceability | Serial numbers, software versions, hardware revisions, and lot genealogy |
| 8.5.3 | Property belonging to customers or external providers | Customer-supplied code, data, and hardware protected and recorded |
| 8.5.4 | Preservation | Protection of delivered software, backups, and hardware in storage and shipment |
| 8.5.5 | Post-delivery activities | Warranty, support, spares, and updates |
| 8.5.6 | Control of changes | Controlled program and configuration changes with authorization records |
| 8.6 | Release of products and services | FAT and SAT acceptance records authorize release |
| 8.7 | Control of nonconforming outputs | Identification, segregation, disposition, and records of defects |
| 9.1 | Monitoring, measurement, analysis, evaluation | Customer satisfaction, process and quality KPIs, SPC |
| 9.2 | Internal audit | Planned audits, including samples of project files and code reviews |
| 9.3 | Management review | Periodic review of QMS performance with decisions and actions |
| 10.2 | Nonconformity and corrective action | Root-cause analysis and effectiveness checks |
| 10.3 | Continual improvement | Systematic improvement of processes and products |

### Documented Information

ISO 9001:2015 replaced the older terms "documents" and "records" with **documented information** and no longer requires a quality manual. The standard does require documented information to be retained or maintained in specific places. Typical items relevant to PLC projects:

| Clause | Documented Information | PLC-Related Example |
| --- | --- | --- |
| 4.3 | Scope of the QMS | Scope statement |
| 5.2 | Quality policy | Signed policy |
| 6.2 | Quality objectives | Objectives with owners and targets |
| 7.1.5 | Evidence of fitness of monitoring and measuring resources; calibration basis | Calibration certificates, reference standards used |
| 7.2 | Evidence of competence | Training records, certifications |
| 8.2.3 | Results of requirement reviews | Signed URS review, contract review |
| 8.3 | Design inputs, controls, outputs, and changes | FS, design specifications, review minutes, test reports, change logs |
| 8.4 | Evaluation of external providers | Supplier audit results, approved vendor list |
| 8.5.2 | Traceability (where required) | Serial and version registers |
| 8.5.6 | Results of change reviews | Approved change requests |
| 8.6 | Evidence of conformity and release authority | Signed FAT and SAT reports |
| 8.7 | Nonconformity details and actions | NCR forms |
| 9.1 | Monitoring and measurement results | KPI dashboards, SPC data |
| 9.2 | Audit program and results | Audit schedule, findings |
| 9.3 | Management review results | Minutes with actions |
| 10.2 | Nonconformities and corrective actions | CAPA records |

#### Controlled PLC Project Artifacts

| Artifact | Control Considerations |
| --- | --- |
| User requirements and functional specification | Unique ID, revision, approval, requirement traceability |
| Software design specification | Version tied to program version |
| I/O list, network diagram, electrical schematics | Revision control aligned with the as-built hardware |
| PLC source project and libraries | Version control (Git, vendor-specific tools), tagged releases, access control |
| Compiled or downloaded program and checksum | Stored with release record; matches the source tag |
| Test specifications and reports | Linked to requirements; pass and fail evidence retained |
| Backup images (PLC, HMI, drives, network devices) | Dated, labeled, stored in a secure location, restore tested |
| Change requests and approvals | Linked to affected artifacts |
| Training and competence records | Linked to roles |

### Design and Development Controls for PLC Software (Clause 8.3)

ISO 9001 does not prescribe a software method, but it does require a planned and controlled design and development process. The sub-clauses map directly onto a PLC engineering lifecycle.

| Sub-clause | Requirement | PLC Practice |
| --- | --- | --- |
| 8.3.2 | Planning (stages, reviews, responsibilities, resources, customer involvement) | Project plan with milestones, review gates, and test strategy |
| 8.3.3 | Inputs (functional and performance requirements, regulations, standards, failure consequences) | URS, regulatory requirements, safety requirements, I/O specification |
| 8.3.4 | Controls (reviews, verification, validation) | Peer code review, simulation, FAT, SAT, with defined acceptance criteria |
| 8.3.5 | Outputs (meet inputs, adequate for subsequent processes, include monitoring requirements and acceptance criteria) | Program, HMI, documentation, test procedures |
| 8.3.6 | Changes (identify, review, control to avoid adverse impact) | Impact analysis and regression tests on every program change |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" role="img">
<title>V-Model for PLC Software Design and Development under ISO 9001 Clause 8.3 (svg_diagram)</title>
<rect width="800" height="420" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">V-Model for PLC Software Design and Development (svg_diagram)</text>
<rect x="20" y="60" width="200" height="50" rx="6" fill="#d1ecf1" stroke="#31708f" stroke-width="2" />
<text x="120" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">User Requirements (URS)</text>
<rect x="70" y="130" width="200" height="50" rx="6" fill="#d1ecf1" stroke="#31708f" stroke-width="2" />
<text x="170" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Functional Specification</text>
<rect x="120" y="200" width="200" height="50" rx="6" fill="#d1ecf1" stroke="#31708f" stroke-width="2" />
<text x="220" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Software Design</text>
<rect x="170" y="270" width="200" height="50" rx="6" fill="#fff3cd" stroke="#8a6d3b" stroke-width="2" />
<text x="270" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Implementation (IEC 61131-3)</text>
<rect x="430" y="270" width="200" height="50" rx="6" fill="#d4edda" stroke="#3c763d" stroke-width="2" />
<text x="530" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Unit and Module Test</text>
<rect x="480" y="200" width="200" height="50" rx="6" fill="#d4edda" stroke="#3c763d" stroke-width="2" />
<text x="580" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Integration Test</text>
<rect x="530" y="130" width="200" height="50" rx="6" fill="#d4edda" stroke="#3c763d" stroke-width="2" />
<text x="630" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">FAT (verification)</text>
<rect x="580" y="60" width="200" height="50" rx="6" fill="#d4edda" stroke="#3c763d" stroke-width="2" />
<text x="680" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SAT and Acceptance (validation)</text>
<line x1="120" y1="110" x2="170" y2="130" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="170" y1="180" x2="220" y2="200" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="220" y1="250" x2="270" y2="270" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="370" y1="295" x2="430" y2="295" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="530" y1="270" x2="580" y2="250" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="580" y1="200" x2="630" y2="180" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="630" y1="130" x2="680" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="220" y1="85" x2="580" y2="85" stroke="#666666" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="400" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Validated against user needs</text>
<line x1="270" y1="155" x2="530" y2="155" stroke="#666666" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="400" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Verified against specification</text>
<line x1="320" y1="225" x2="480" y2="225" stroke="#666666" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="400" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Verified against design</text>

<text x="400" y="375" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Left side: controlled design outputs with review. Right side: verification and validation records.</text>

<text x="400" y="395" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Every change re-enters the V at the affected level and triggers regression testing.</text>

</svg>

**Key Points**

- *Verification* confirms that an output meets its specified input ("did we build it right?"). *Validation* confirms that the result meets the intended use ("did we build the right thing?"). ISO 9000 defines both, and ISO 9001 requires both where appropriate.
- Acceptance criteria must be defined *before* testing. Records must show who tested, what version, what result, and what was done about failures.
- Customers or industry rules (pharmaceutical GAMP 5, automotive, medical device) may impose additional software lifecycle requirements on top of ISO 9001.

### Control of Externally Provided Processes (Clause 8.4)

Automation projects depend on external providers, and ISO 9001 requires controls proportional to their impact on conformity.

| External Provider | Typical Controls |
| --- | --- |
| PLC, drive, and instrument vendors | Approved vendor list, certificate of conformity, firmware version control, lifecycle and obsolescence monitoring |
| Subcontract programmers | Contractual requirements for coding standards, source ownership, review, and documentation |
| Third-party function block libraries and open-source components | License review, version pinning, evaluation tests before use [Inference: depth of evaluation depends on criticality] |
| Panel builders | Build specification, inspection records, test reports |
| Calibration labs | Accreditation to ISO/IEC 17025 or equivalent, scope covering the instrument and range |
| Cloud and remote-access providers | Security and data-handling requirements |

The organization is responsible for the conformity of what external providers supply. Evaluation, selection, performance monitoring, and re-evaluation criteria must be defined and recorded.

### Control of Production, Error-Proofing, and Traceability (Clause 8.5)

The PLC is frequently the mechanism by which a manufacturer meets Clause 8.5.

#### Preventing Human Error (Poka-Yoke)

ISO 9001:2015 Clause 8.5.1 explicitly lists actions to prevent human error. PLC implementations include:

- Interlocks that prevent an operation unless the previous operation passed
- Recipe verification against barcode, RFID, or MES order data before starting
- Torque and screw-count verification before releasing a fixture
- Mandatory scanning of component lot numbers
- Role-based access to setpoints so operators cannot change critical parameters
- Rejection of out-of-sequence workpieces

#### Special Processes

Where an output cannot be fully verified by later inspection (for example welding, sealing, heat treatment, curing, or sterilization), the process must be **validated** and periodically **revalidated**. The PLC plays a central role by enforcing the validated parameters and recording them for each unit or batch.

#### Identification and Traceability

Traceability connects a finished item to its materials, process parameters, equipment, operators, and software version. A typical genealogy record includes:

| Field | Purpose |
| --- | --- |
| Unit serial or lot ID | Primary key |
| Timestamp per station | Sequence and time evidence |
| Recipe ID and version | Which process definition was used |
| Measured values (torque, temperature, weight) | Process evidence |
| Pass/fail status per station | Quality status |
| Component lot IDs | Upstream traceability |
| Equipment and PLC program version | Configuration traceability |
| Operator or login ID (where relevant) | Attribution |

#### Example: Station Gate with Error-Proofing (Structured Text)

The following function block releases a part into a station only when the prior operations passed, the recipe matches, and the station's gauge calibration is current. All thresholds, identifiers, and rules are illustrative.

```iecst
TYPE ST_UnitRecord :
STRUCT
    sSerial       : STRING[24];
    sLot          : STRING[16];
    sRecipeId     : STRING[16];
    xOp10Pass     : BOOL;
    xOp20Pass     : BOOL;
    xQuarantined  : BOOL;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_StationGate
VAR_INPUT
    xPartPresent    : BOOL;
    sRecipeActive   : STRING[16];
    dtNow           : DT;        // From a synchronized real-time clock
    dtGaugeCalDue   : DT;        // Calibration due date for the station gauge
    xProgramVerOK   : BOOL;      // Running program version matches the approved release
END_VAR
VAR_IN_OUT
    stUnit          : ST_UnitRecord;   // Record read via barcode or RFID
END_VAR
VAR_OUTPUT
    xRelease        : BOOL;
    xReject         : BOOL;
    iReason         : INT;        // 0 = OK, 1..5 = reason code
END_VAR

iReason := 0;

IF xPartPresent THEN
    IF stUnit.xQuarantined THEN
        iReason := 1;                                   // Previously flagged nonconforming
    ELSIF NOT (stUnit.xOp10Pass AND stUnit.xOp20Pass) THEN
        iReason := 2;                                   // Prior operation missing or failed
    ELSIF stUnit.sRecipeId <> sRecipeActive THEN
        iReason := 3;                                   // Wrong recipe
    ELSIF dtNow > dtGaugeCalDue THEN
        iReason := 4;                                   // Gauge calibration overdue
    ELSIF NOT xProgramVerOK THEN
        iReason := 5;                                   // Unapproved program version
    END_IF;
END_IF;

xReject  := xPartPresent AND (iReason <> 0);
xRelease := xPartPresent AND (iReason = 0);
END_FUNCTION_BLOCK
```

**Key Points**

- The reason code is logged with the serial number so every rejection is attributable and available for trending.
- Reliable time-of-day (an NTP-synchronized clock or a battery-backed RTC) is required for calibration due-date logic. [Inference] Behavior of date and time comparison and the available data types varies by PLC platform, so check the vendor's IEC 61131-3 implementation.
- A reject decision should be confirmed by a physical sensor on the reject path. The logic alone does not prove that the part was diverted.

### Monitoring and Measuring Resources (Clause 7.1.5)

When measurement is used to demonstrate conformity, the organization must ensure the measuring resources are suitable and maintained. For PLC-based measurement chains, the *whole loop* matters: sensor, transmitter, analog input module, scaling in the program, and any filtering.

ISO 9001:2015 Clause 7.1.5.2 requires that, where measurement traceability is required or considered essential, measuring equipment is:

- Calibrated or verified (or both) at specified intervals, or prior to use, against standards traceable to international or national measurement standards
- Identified so that its calibration status can be determined
- Safeguarded against adjustments, damage, or deterioration that would invalidate calibration and results

If equipment is found unfit for purpose, the organization must determine whether earlier measurement results are affected and take appropriate action.

#### Practical Measures

| Practice | Description |
| --- | --- |
| Calibration register | Unique ID, location, range, tolerance, interval, last and next due dates |
| As-found / as-left recording | Detects drift and supports impact assessment |
| Loop calibration | Includes the PLC input and scaling, not only the sensor |
| Out-of-tolerance review | Trace back to affected lots since the last good calibration |
| Software protection of scaling constants | Change control and access control for engineering-unit scaling |
| Measurement system analysis (MSA) | Gauge repeatability and reproducibility (Gauge R&R) studies for critical inspections |

[Unverified] Commonly cited guidance (from industry MSA practice, not the text of ISO 9001) treats a Gauge R&R below about 10 percent of tolerance as acceptable, 10 to 30 percent as conditionally acceptable, and above 30 percent as unacceptable. Customer or sector rules may differ.

A commonly used rule of thumb is a *test uncertainty ratio* (TUR) of about 4:1 between the tolerance of the item under test and the uncertainty of the reference standard. This is a guideline, not an ISO 9001 requirement.

### Statistical Process Control and Capability

Evidence-based decision making in a PLC environment often means statistical process control (SPC). The PLC computes, stores, or forwards the data that drive control charts and capability indices.

#### Control Chart Limits for $\bar{X}$ and $R$ Charts

For subgroups of size $n$, with grand mean $\bar{\bar{X}}$ and average range $\bar{R}$:

$$UCL_{\bar{X}} = \bar{\bar{X}} + A_2 \bar{R}, \qquad LCL_{\bar{X}} = \bar{\bar{X}} - A_2 \bar{R}$$



$$UCL_R = D_4 \bar{R}, \qquad LCL_R = D_3 \bar{R}$$

The within-subgroup standard deviation is estimated as:

$$\hat{\sigma} = \frac{\bar{R}}{d_2}$$

| $n$ | $A_2$ | $D_3$ | $D_4$ | $d_2$ |
| --- | --- | --- | --- | --- |
| 2 | 1.880 | 0 | 3.267 | 1.128 |
| 3 | 1.023 | 0 | 2.574 | 1.693 |
| 4 | 0.729 | 0 | 2.282 | 2.059 |
| 5 | 0.577 | 0 | 2.114 | 2.326 |

#### Process Capability

With lower and upper specification limits $LSL$ and $USL$ and process mean $\mu$:

$$C_p = \frac{USL - LSL}{6\hat{\sigma}}, \qquad C_{pk} = \min\left(\frac{USL - \mu}{3\hat{\sigma}},\ \frac{\mu - LSL}{3\hat{\sigma}}\right)$$

$C_p$ describes potential capability if the process were centered. $C_{pk}$ also penalizes off-center operation. When the overall (long-term) standard deviation is used instead of the within-subgroup estimate, the resulting index is usually called $P_{pk}$ rather than $C_{pk}$.

**Example**

A filling station has a specification of $500 \pm 10$ g ($LSL = 490$ g, $USL = 510$ g). Samples of $n = 5$ give $\bar{\bar{X}} = 500.4$ g and $\bar{R} = 5.8$ g.

- $UCL_{\bar{X}} = 500.4 + 0.577 \times 5.8 \approx 503.75$ g
- $LCL_{\bar{X}} = 500.4 - 0.577 \times 5.8 \approx 497.05$ g
- $UCL_R = 2.114 \times 5.8 \approx 12.26$ g
- $\hat{\sigma} = 5.8 / 2.326 \approx 2.49$ g
- $C_p = 20 / (6 \times 2.49) \approx 1.34$
- $C_{pk} = \min\left(\frac{9.6}{7.48}, \frac{10.4}{7.48}\right) = \min(1.28, 1.39) \approx 1.28$

Many customers require a minimum $C_{pk}$ of 1.33 for established processes. [Unverified] The required value is set by the customer or sector rules, not by ISO 9001, so confirm the applicable target. In this example the process is capable but slightly off target and below a 1.33 requirement. The PLC could use this information to trigger a mean-shift adjustment or an alert.

#### Running Statistics in the PLC

The block below uses Welford's online algorithm to compute mean and sample standard deviation without storing every sample. It yields an overall (long-term) standard deviation, so the capability index it produces is $P_{pk}$-type.

```iecst
FUNCTION_BLOCK FB_RunningStats
VAR_INPUT
    xReset    : BOOL;
    xSample   : BOOL;     // Rising edge captures one sample
    rValue    : REAL;
    rLSL      : REAL;
    rUSL      : REAL;
END_VAR
VAR_OUTPUT
    diCount   : DINT;
    rMean     : REAL;
    rStdDev   : REAL;
    rPpk      : REAL;
END_VAR
VAR
    rtSample  : R_TRIG;
    rM2       : REAL;
    rDelta    : REAL;
    rDelta2   : REAL;
END_VAR

rtSample(CLK := xSample);

IF xReset THEN
    diCount := 0;  rMean := 0.0;  rM2 := 0.0;
    rStdDev := 0.0;  rPpk := 0.0;
ELSIF rtSample.Q THEN
    diCount := diCount + 1;
    rDelta  := rValue - rMean;
    rMean   := rMean + rDelta / DINT_TO_REAL(diCount);
    rDelta2 := rValue - rMean;
    rM2     := rM2 + rDelta * rDelta2;

    IF diCount > 1 THEN
        rStdDev := SQRT(rM2 / DINT_TO_REAL(diCount - 1));
    END_IF;

    IF rStdDev > 0.0 THEN
        rPpk := MIN((rUSL - rMean) / (3.0 * rStdDev),
                    (rMean - rLSL) / (3.0 * rStdDev));
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

Statistical indices are only meaningful for a stable (in-control), reasonably normal process and an adequate sample size. [Unverified] A common recommendation is at least 25 subgroups before trusting control limits, but the figure varies by source.

#### Common Out-of-Control Signals

Rules vary between Western Electric, Nelson, and customer variants, but typical triggers include:

- One point beyond a control limit (three sigma)
- A run of several consecutive points on one side of the center line (eight is a frequent choice)
- Trends of consecutive increasing or decreasing points
- Several points near a control limit

### Nonconforming Outputs and Corrective Action

#### Control of Nonconforming Outputs (Clause 8.7)

When an output does not meet requirements, it must be identified and controlled to prevent unintended use or delivery. The organization then takes action appropriate to the nature of the nonconformity, which can include correction, segregation, containment, return, suspension of provision, or customer notification, and obtains authorization for acceptance under concession where applicable.

PLC contributions:

- Automatic quarantine flag on the unit record
- Diversion to a reject or hold lane with confirmation sensors
- Lockout of manual release without authenticated override
- Event logging with reason, time, and station

#### Nonconformity and Corrective Action (Clause 10.2)

Corrective action eliminates the *cause* so the problem does not recur. It is distinct from correction, which fixes the immediate occurrence.

| Step | Activity | PLC and Automation Input |
| --- | --- | --- |
| 1 | React, contain, and correct | Stop or divert, quarantine suspect lots |
| 2 | Evaluate the need for action to eliminate causes | Review alarm and process history |
| 3 | Root-cause analysis | 5 Whys, Ishikawa, fault-tree analysis, 8D, comparison of data before and after change |
| 4 | Implement corrective action | Program fix, hardware change, procedural change, training |
| 5 | Review effectiveness | Trend data after change; SPC confirmation |
| 6 | Update risks and opportunities, and the QMS if necessary | Update FMEA, work instructions |
| 7 | Retain documented information | NCR and CAPA records |

#### Example: Risk Assessment for a Filling Station

ISO 9001 requires risk-based thinking but does not mandate a method. A failure mode and effects analysis (FMEA) is a common choice. Classic FMEA scores severity ($S$), occurrence ($O$), and detection ($D$) on a 1 to 10 scale and computes a risk priority number:

$$RPN = S \times O \times D$$

Some sectors (for example automotive under the AIAG-VDA FMEA handbook) have moved from RPN to an Action Priority approach. Follow the method your customer or sector requires.

| Failure Mode | Effect | $S$ | Cause | $O$ | Current Control | $D$ | $RPN$ | Action |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Load cell drift | Underfilled product shipped | 8 | Sensor aging | 4 | Daily check weight | 3 | 96 | Add automatic checkweigher with reject confirmation |
| Wrong recipe loaded | Incorrect formulation | 9 | Manual selection error | 3 | Operator check | 6 | 162 | Barcode-verified recipe with interlock |
| Unauthorized setpoint change | Out-of-spec product | 7 | Shared login | 4 | None | 8 | 224 | Role-based access, change log, alarm on edit |
| Reject diverter jam | Bad product passes | 9 | Mechanical fault | 3 | None | 7 | 189 | Reject confirmation sensor, line stop on timeout |

The $D$ rating improves when the PLC adds a reliable detection mechanism, which is why RPN drives automation improvements.

### Change Control for PLC Programs and Configuration (Clauses 6.3, 8.3.6, 8.5.6)

Uncontrolled modifications are a frequent source of nonconformities and audit findings. A defined process ensures that each change is reviewed, authorized, tested, and recorded.

```mermaid
flowchart TD
    A["Change request raised"] --> B["Impact assessment: quality, safety, validation, customer"]
    B --> C{"Approved by authorized person?"}
    C -->|"No"| D["Rejected or revised; record kept"]
    C -->|"Yes"| E["Implement on development copy under version control"]
    E --> F["Peer review and regression testing"]
    F --> G{"Tests passed?"}
    G -->|"No"| E
    G -->|"Yes"| H["Release approval and backup of current running version"]
    H --> I["Download to PLC and verify version or checksum"]
    I --> J["Post-change verification on the machine"]
    J --> K["Update documentation, training, and records"]
    K --> L["Close change record"]
```

#### Recommended Controls

- All production program changes originate from the version-controlled source, never from unmanaged edits on the live controller.
- Online edits, forces, and simulation modes are access-controlled, time-limited, and logged. [Inference] The detail available depends on the PLC platform.
- Maintain a **released version registry** that lists the approved program version and checksum per machine. The controller or SCADA compares the running version with the registry at startup and periodically.
- Store a dated backup of the pre-change version so rollback is possible.
- Review the impact on validated processes. A change that touches a validated special process may require revalidation.

### Performance Evaluation and Metrics (Clause 9)

| Metric | Definition | Typical Use |
| --- | --- | --- |
| First pass yield (FPY) | Units passing a step without rework divided by units entering | Process quality at one station |
| Rolled throughput yield (RTY) | Product of the FPYs across all steps | Overall process quality |
| Scrap or defect rate (PPM) | Defective parts per million | Customer-facing quality |
| Quality factor of OEE | Good count divided by total count | Loss from rejects and rework |
| OEE | $A \times P \times Q$ | Overall equipment effectiveness |
| FAT first-pass rate | Test cases passed first time divided by total | Software and build quality |
| Post-handover defect count | Defects found after SAT within a defined period | Supplier quality |
| On-time delivery | Deliveries on or before the agreed date | Customer satisfaction |
| Calibration compliance | Instruments calibrated on time divided by total | Measurement control |
| Corrective action closure time | Average time from opening to effective close | Improvement process health |

**Example**

A line has four stations with FPY of 0.98, 0.97, 0.99, and 0.95:

$$RTY = 0.98 \times 0.97 \times 0.99 \times 0.95 \approx 0.894$$

About 10.6 percent of units are reworked or scrapped at some point, even though no single station looks poor. For OEE with availability 0.90, performance 0.95, and quality 0.98:

$$OEE = 0.90 \times 0.95 \times 0.98 \approx 0.838$$

#### Internal Audits (Clause 9.2)

Internal audits verify that the QMS conforms to the organization's own requirements and to ISO 9001, and is effectively implemented. For automation, audit samples can include:

- A recent project file traced from URS to FAT and SAT records
- A program change from request to release
- Calibration records for instruments used in acceptance tests
- Supplier evaluation records for a key PLC or library vendor
- Competence evidence for the personnel who performed a task
- Backup existence and a restore test

Auditors should be independent of the area being audited. ISO 19011 provides guidance on programme management and audit conduct.

#### Management Review (Clause 9.3)

Top management reviews the QMS at planned intervals. Required inputs include the status of previous actions, changes in context, performance information (customer satisfaction, objectives, process performance, nonconformities, monitoring results, audit results, external provider performance), adequacy of resources, effectiveness of risk actions, and opportunities for improvement. Outputs include decisions on improvement, QMS changes, and resource needs.

### Relationship to Other Standards and Schemes

| Standard or Scheme | Relationship to ISO 9001 | PLC Relevance |
| --- | --- | --- |
| IATF 16949 | Automotive QMS built on ISO 9001 with added requirements | Control plans, MSA, SPC, error-proofing, embedded-software requirements |
| AS/EN 9100 series | Aerospace, space, and defense QMS built on ISO 9001 | Configuration management, first article inspection, counterfeit-part prevention |
| ISO 13485 | Medical device QMS (not a superset of ISO 9001) | Software validation, design controls |
| ISO 22000 / FSSC 22000 | Food safety management; FSSC adds the ISO 22000 base and prerequisite standards | CCP monitoring, hygiene, traceability |
| ISO 14001 / ISO 45001 | Environmental and occupational health and safety systems sharing the high-level structure | Integrated management systems share document control, audits, and management review |
| ISO/IEC 27001 / IEC 62443 | Information security and industrial cybersecurity | Access control, change control, backup and recovery |
| IEC 61508 / ISO 13849-1 | Functional safety | Safety lifecycle, which complements but does not replace QMS software controls |
| IEC 61131-3 | PLC programming languages | Language structure supports consistent coding standards |
| ISO 10012 | Measurement management systems | Detailed approach to calibration and metrological confirmation |
| GAMP 5 | Good practice for computerized systems in regulated life sciences | Software categories, risk-based validation |

An integrated management system lets one document control process, one audit program, and one management review serve multiple standards.

### Certification Process

ISO does not certify organizations. Independent **certification bodies**, ideally accredited by a national accreditation body that is a member of the International Accreditation Forum (IAF), perform certification audits.

| Stage | Activity |
| --- | --- |
| Preparation | Gap analysis, QMS design, implementation, internal audit, management review |
| Stage 1 audit | Review of documentation, scope, readiness, and planning |
| Stage 2 audit | On-site evaluation of implementation and effectiveness across processes |
| Certification decision | Based on audit findings and closure of major nonconformities |
| Surveillance audits | Typically annual during the certificate cycle |
| Recertification audit | Typically after three years, covering the whole system |

Audit findings are usually graded as major nonconformities (a failure to meet a requirement or a significant risk to conformity), minor nonconformities, and observations or opportunities for improvement. Certification bodies set their own corrective-action deadlines.

### Implementation Roadmap for an Automation Organization

1. Define scope, interested parties, and the processes that run from enquiry to post-delivery support.
2. Write a concise quality policy and measurable objectives (FAT first-pass rate, post-handover defects, on-time delivery).
3. Map responsibilities, including who can approve requirements, review code, release software, and close nonconformities.
4. Establish document and record control, covering repositories, naming, revision rules, and retention.
5. Define the PLC engineering lifecycle, including requirements review, coding standard, peer review, test levels, and release criteria.
6. Set up supplier evaluation, including approved vendor lists and subcontractor requirements.
7. Implement calibration management for all instruments used in acceptance and in-process verification.
8. Implement change control, backup, and recovery practices for programs and configurations.
9. Create a nonconformity and corrective action process with root-cause methods and effectiveness checks.
10. Choose KPIs and set up a regular reporting and management review cycle.
11. Train staff, run internal audits, and complete a management review before the certification audit.
12. Maintain the QMS: monitor edition changes, update procedures, and use audit and customer data for improvement.

### Evidence Checklist for PLC Projects

- [ ] Signed contract review and requirement traceability
- [ ] Approved functional and software design specifications with revision history
- [ ] Coding standard and evidence of peer review
- [ ] Test plans with acceptance criteria, executed test reports, and defect lists
- [ ] FAT and SAT records signed by authorized persons
- [ ] Release record linking source tag, program version, and checksum
- [ ] Backup of the delivered configuration, with restore test evidence
- [ ] Calibration certificates for acceptance-test instruments
- [ ] Change requests and approvals for all post-baseline modifications
- [ ] Nonconformity and corrective-action records with effectiveness review
- [ ] Training and competence records for engineers involved
- [ ] Supplier evaluation records for key components and libraries

### Common Pitfalls and Frequent Audit Findings

- Treating ISO 9001 as a paperwork exercise instead of managing processes and risks.
- Production programs edited online with no change record or backup.
- No evidence that acceptance tests used calibrated instruments.
- Missing traceability between requirements and test cases.
- Reviews that are claimed but not recorded, or that have no independent reviewer.
- No defined release authority, so unapproved software reaches production.
- Corrective actions that fix the symptom and skip root-cause analysis or effectiveness checks.
- Operators sharing credentials, so records cannot be attributed to an individual.
- Supplier evaluation that is a one-time exercise with no performance monitoring.
- KPIs collected but never reviewed in management review.
- Assuming ISO 9001 certification means the delivered *product* is certified or functionally safe.
- Relying on clause numbers from an older edition without checking the current text.

**Conclusion**

ISO 9001 gives an organization a framework to plan, control, evaluate, and improve how it delivers conforming products and services. For PLC and automation work, it shapes the engineering lifecycle (requirements review, design controls, verification, validation, release), supplier and calibration control, error-proofing and traceability in production, and the change control and records that auditors examine. The PLC both *depends on* the QMS, because its software is a controlled output, and *supports* the QMS, because it enforces process parameters and generates evidence. A revised ISO 9001:2026 edition has been scheduled for publication with a transition period, so confirm the final text and your certification body's transition rules while maintaining the stable fundamentals: the process approach, risk-based thinking, objective evidence, and continual improvement.

**Related Topics**

- ISO 9000 vocabulary and the seven quality management principles
- ISO 9001:2026 transition planning and gap analysis
- IATF 16949, AS/EN 9100, and ISO 13485 sector requirements
- Software configuration management and version control for PLC projects
- GAMP 5 and computerized system validation
- FMEA and control plan development (AIAG-VDA)
- Measurement system analysis and Gauge R&R
- Statistical process control and process capability analysis
- Calibration management and ISO 10012
- Traceability and genealogy architecture with MES (ISA-95)
- Corrective action methods (8D, 5 Whys, fault-tree analysis)
- Internal audit techniques per ISO 19011
- Integrated management systems with ISO 14001, ISO 45001, and ISO/IEC 27001