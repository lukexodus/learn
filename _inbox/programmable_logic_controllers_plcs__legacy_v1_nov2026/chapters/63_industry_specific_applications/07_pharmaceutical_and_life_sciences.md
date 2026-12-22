## Pharmaceutical and Life Sciences


### Introduction and Industry Context

Pharmaceutical and life sciences manufacturing covers small-molecule drugs (active pharmaceutical ingredients and oral solid dosage), sterile injectables, biologics (monoclonal antibodies, vaccines, cell and gene therapies), medical devices, and diagnostics. Programmable Logic Controllers (PLCs) operate at the heart of these plants, controlling bioreactors, purification skids, clean utilities, filling lines, lyophilizers, isolators, cleanrooms, and packaging lines.

What distinguishes this sector from other industries is that **the control system is part of the quality system**. Regulators treat automation as a tool whose behavior must be specified, tested, documented, and protected from unauthorized or undocumented change. A PLC program that controls a critical process parameter (CPP) is a regulated asset, and every recipe edit, setpoint change, alarm acknowledgment, and software revision becomes part of the product's compliance record.

**Key Points**

- **Patient safety and product quality** are the primary control objectives, ahead of throughput.
- **Validation** is mandatory: the system must be shown, with documented evidence, to do what it is intended to do consistently.
- **Data integrity** is a core requirement. Records must be attributable, legible, contemporaneous, original, and accurate (ALCOA), and commonly extended to ALCOA+ (complete, consistent, enduring, available).
- **Batch records** (electronic or paper) document exactly how each lot was made, so batch execution, deviations, and signatures are central to the design.
- **Change control** governs every software, hardware, and recipe change after validation.
- **Contamination control** shapes the physical environment, material flow, cleaning, and automation of aseptic and closed processes.
- **Cleaning and sterilization** (Clean-in-Place, Steam-in-Place) are validated automated cycles.
- **Risk-based approaches** (such as GAMP 5 and ICH Q9) scale validation effort to the impact on patient safety, product quality, and data integrity.

### Regulatory and Standards Framework

PLC engineers are not expected to interpret regulations independently, but they must understand which behaviors and records the regulations require. Applicability depends on the product, the market, and the site, so the quality unit and regulatory affairs define requirements for each project. [Unverified] Some guidance documents are revised periodically, so confirm the current version before relying on any citation below.

| Framework | Scope | Automation Relevance |
| --- | --- | --- |
| 21 CFR Parts 210 and 211 (US) | Current Good Manufacturing Practice (cGMP) for finished pharmaceuticals | Automated equipment must be routinely calibrated, inspected, and checked; controls over computer systems and records |
| 21 CFR Part 11 (US) | Electronic records and electronic signatures | Audit trails, unique user accounts, access control, signature manifestation and record linking |
| 21 CFR Part 820 (US) | Quality system regulation for medical devices | Software validation, design controls, and production process controls |
| 21 CFR Parts 600 to 680 (US) | Biologics | Process control and record requirements for biological products |
| EU GMP Annex 11 | Computerised systems | Validation, data integrity, audit trails, change control, business continuity |
| EU GMP Annex 15 | Qualification and validation | Qualification stages, cleaning validation, process validation |
| EU GMP Annex 1 | Manufacture of sterile medicinal products | Contamination control strategy, cleanroom grades, isolators and RABS, environmental monitoring, sterilization |
| EU GMP Chapter 4 and Annex 11 data provisions | Documentation and data governance | Record integrity, retention, and review |
| ICH Q8, Q9, Q10, Q11 | Pharmaceutical development, risk management, quality systems, drug substance development | Quality by Design, critical quality attributes (CQA), critical process parameters (CPP), design space |
| GAMP 5 (ISPE) | Risk-based approach to computerized system compliance | Software categories, V-model lifecycle, supplier assessment |
| ISPE Baseline Guides and GAMP Good Practice Guides | Industry practice for facilities, utilities, and data integrity | Common design and documentation expectations |
| PIC/S PI 041, MHRA GxP data integrity guidance, FDA data integrity guidance | Data integrity expectations | ALCOA+, audit trail review, access control, shared accounts prohibition |
| ISA-88 (IEC 61512) | Batch control | Recipe and equipment model for batch processes |
| ISA-95 (IEC 62264) | Enterprise-control integration | Manufacturing execution system (MES) interfaces |
| ISA-18.2 | Alarm management | Alarm rationalization and performance monitoring |
| ISA-TR88.00.02 (PackML) | Packaging machine states | Machine state and tag standardization |
| IEC 62443 | Industrial cybersecurity | Zones, conduits, security levels |
| ISO 14644 series | Cleanrooms and controlled environments | Classification and monitoring of particle counts |
| ISO 13485 | Medical device quality management | Process validation and software validation |
| ISO 14971 | Medical device risk management | Risk analysis for device and production equipment |
| IEC 62304 | Medical device software lifecycle | Applies to software in the device, not typically to the production PLC |
| ASME BPE | Bioprocessing equipment | Hygienic design of vessels, piping, valves, and surface finish |
| EHEDG and 3-A | Hygienic design guidelines | Occasionally referenced in oral dose and nutraceutical areas |
| ISO 13849-1, IEC 62061, ISO 12100 | Machinery safety | Safety functions on machines |
| ATEX, NFPA 70 hazardous area standards, NFPA 652 | Explosive atmospheres and combustible dust | Solvent areas, powder handling, classification of equipment |
| Serialization and track-and-trace (US DSCSA, EU FMD and Delegated Regulation 2016/161, and other national schemes) | Unit-level identification and aggregation | Packaging line coding, verification, and aggregation data |

### Process Areas and Control Characteristics

| Area | Typical Processes | Dominant Control Concerns |
| --- | --- | --- |
| Active pharmaceutical ingredient (API) synthesis | Chemical reactors, crystallizers, centrifuges, dryers, solvent recovery | Batch phase control, temperature profiling, pressure and vacuum, hazardous area, solvent handling, ISA-88 |
| Oral solid dosage | Dispensing, granulation, drying, blending, compression, coating, capsule filling | Weighing accuracy, tablet weight and hardness control, dust containment, in-process control, process analytical technology |
| Sterile fill-finish | Vial and syringe washing, depyrogenation tunnels, filling, stoppering, capping, lyophilization | Aseptic conditions, isolator and RABS control, pressure cascades, sterile hold times, 100 percent inspection |
| Biologics upstream | Cell culture, bioreactors, fermenters, media preparation | Dissolved oxygen, pH, temperature, agitation, gas flow, feed strategies, aseptic operation |
| Biologics downstream | Harvest, chromatography, ultrafiltration and diafiltration, viral inactivation, bulk fill | Skid control, gradient and flow control, in-line sensors, buffer management |
| Cell and gene therapy | Closed-system processing, cell expansion, cryopreservation | Chain of identity, small-batch and patient-specific records, closed system control |
| Clean utilities | Purified water (PW), water for injection (WFI), clean steam, process gases | Loop temperature, conductivity, total organic carbon (TOC), sanitization cycles, trending |
| Cleanroom HVAC | Air handling, filtration, pressure cascades, temperature and humidity | Differential pressure between rooms, air changes, particle monitoring, alarm response |
| Packaging and serialization | Blistering, bottling, cartoning, labeling, aggregation, palletizing | Vision inspection, code verification, line clearance, reconciliation, rejects |
| Warehousing and cold chain | Controlled storage, 2 to 8 degrees Celsius, frozen, ultra-low temperature | Temperature mapping, monitoring, alarms, excursion records |
| Medical device manufacturing | Assembly, welding, molding, sterilization, test | Process validation, torque and force data, traceability, test records |

### Control System Architecture

Most plants follow the ISA-95 hierarchy with strong separation between layers and formal interface specifications.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" role="img">
<title>Pharmaceutical Control Architecture (svg_diagram)</title>
<rect x="0" y="0" width="780" height="380" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Pharmaceutical Control Architecture (svg_diagram)</text>
<rect x="30" y="40" width="470" height="50" rx="6" fill="#dbe9f6" stroke="#2f5d8a" />
<text x="265" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Level 4: ERP, QMS, LIMS, Document Management</text>
<rect x="30" y="100" width="470" height="50" rx="6" fill="#e3f1df" stroke="#3f7a3a" />
<text x="265" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Level 3: MES, Electronic Batch Record, Historian, Audit Trail Server</text>
<rect x="30" y="160" width="470" height="50" rx="6" fill="#fdf0d5" stroke="#b07a10" />
<text x="265" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Level 2: SCADA, DCS Operator Stations, Batch Engine, Alarm Server</text>
<rect x="30" y="220" width="470" height="50" rx="6" fill="#f9dede" stroke="#a33a3a" />
<text x="265" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Level 1: PLCs, Skid Controllers, Safety PLCs, Equipment Controllers</text>
<rect x="30" y="280" width="470" height="50" rx="6" fill="#ece3f5" stroke="#6a4a8c" />
<text x="265" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Level 0: Sensors, Valves, Pumps, Load Cells, Analyzers, Isolators</text>
<text x="515" y="70" font-family="Arial, sans-serif" font-size="12" fill="#333333">Business network</text>
<text x="515" y="130" font-family="Arial, sans-serif" font-size="12" fill="#333333">Site network, OPC UA, SQL</text>
<text x="515" y="190" font-family="Arial, sans-serif" font-size="12" fill="#333333">Control network, redundant</text>
<text x="515" y="250" font-family="Arial, sans-serif" font-size="12" fill="#333333">PROFINET, EtherNet/IP</text>
<text x="515" y="310" font-family="Arial, sans-serif" font-size="12" fill="#333333">IO-Link, HART, discrete I/O</text>
<text x="390" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Validated boundary: audit trail, access control, and change control apply at every level that creates GxP records</text>
</svg>

#### Typical Controller Roles

- **Skid or equipment PLC**: self-contained controller for a vendor-supplied skid (bioreactor, chromatography system, filter integrity tester, autoclave, washer, water loop). It runs standalone, and exposes a defined interface to the plant system.
- **Plant PLC or DCS controller**: coordinates units across a process area, executes ISA-88 phases, and interfaces with batch management.
- **Safety PLC**: handles guarding, emergency stops, and hazardous-energy protection.
- **Building management and environmental monitoring systems**: HVAC, differential pressure, and particle counters. They are often separate from the process control system, with their own validation.

#### PLC Versus DCS

Large biopharma and API plants often choose a **Distributed Control System (DCS)** with an integrated batch engine, while many packaging, OSD, and skid-based applications use PLCs. Hybrid architectures are common, and a PLC-based skid typically connects to a DCS or SCADA through OPC UA or a fieldbus gateway. The choice follows project scale, the existing site standard, and the supplier ecosystem.

#### Industrial Networks

| Network or Protocol | Typical Use | Notes |
| --- | --- | --- |
| PROFINET, EtherNet/IP | I/O, drives, HMIs, safety (PROFIsafe, CIP Safety) | Common backbone, often with redundant rings |
| PROFIBUS PA, Foundation Fieldbus, HART | Process instruments and analyzers | Widely installed in process areas |
| IO-Link | Smart sensors and valve terminals | Parameter backup and diagnostics |
| Modbus TCP/RTU | Vendor equipment such as balances, analyzers, and chillers | Simple and widely supported, no built-in security |
| OPC UA | Skid-to-plant, PLC-to-MES, PLC-to-historian | Secure, structured, supports Pharma and Weighing companion specifications [Unverified: availability depends on vendor] |
| OPC DA (legacy) | Older SCADA and historian links | Being replaced because it depends on legacy DCOM |
| Serial (RS-232 or RS-485) | Balances, printers, scanners | Common for laboratory and weighing instruments |

### Validation and the Computerized System Lifecycle

#### GAMP 5 Software Categories

| Category | Description | Typical Examples | Validation Effort |
| --- | --- | --- | --- |
| 1 | Infrastructure software | Operating system, firmware, database engines | Qualify infrastructure, document versions |
| 3 | Non-configured products | Off-the-shelf instruments that run as supplied | Verify against intended use |
| 4 | Configured products | PLC platform with configured function blocks, SCADA, MES, batch engine | Configuration specification and testing |
| 5 | Custom applications | Custom PLC code, custom scripts | Full lifecycle with code review |

[Note] GAMP 5 (second edition) retired Category 2 (firmware). The practical result is that most PLC projects are a mix of Category 4 (the platform and libraries) and Category 5 (any custom logic).

#### The V-Model

```mermaid
flowchart LR
    URS["User Requirements Specification"] --> FS["Functional Specification"]
    FS --> DS["Design Specification: hardware and software"]
    DS --> BUILD["Build and Code Review"]
    BUILD --> IQ["Installation Qualification"]
    IQ --> OQ["Operational Qualification"]
    OQ --> PQ["Performance Qualification"]
    URS -. "verified by" .-> PQ
    FS -. "verified by" .-> OQ
    DS -. "verified by" .-> IQ
    RTM["Requirements Traceability Matrix"] -.-> URS
    RTM -.-> PQ
```

| Stage | Purpose | Typical PLC Evidence |
| --- | --- | --- |
| User Requirements Specification (URS) | Describes what the process needs | Process description, regulatory needs, CPPs, alarms, data and record requirements |
| Risk assessment | Identifies GxP-impacting functions | FMEA or functional risk assessment, with controls |
| Functional Specification (FS) | Describes how the system fulfills the URS | Sequences, interlocks, modes, alarm lists, user roles |
| Design Specification (DS) | Hardware and software design | I/O list, network design, software module design, data structures |
| Code review | Inspection of custom code | Review records against programming standard |
| Factory Acceptance Test (FAT) | Pre-delivery test at supplier | Executed protocols with deviations resolved |
| Installation Qualification (IQ) | Verifies correct installation | Hardware and software versions, calibration, drawings, loop checks |
| Operational Qualification (OQ) | Verifies function across operating ranges | Alarm and interlock tests, power loss, failure mode, security, audit trail |
| Performance Qualification (PQ) | Verifies consistent performance under real conditions | Runs with product or placebo, or the process performance qualification |
| Traceability matrix | Links requirements to tests | Every requirement has at least one test, and every test traces to a requirement |
| Validation summary report | Concludes validated state | Deviations closed, release approved |

**Risk-based validation.** Testing depth is scaled to risk: a function that directly controls a CPP or creates a GxP record receives rigorous scripted testing, while low-risk convenience functions can rely on vendor documentation and unscripted testing. The Computer Software Assurance (CSA) approach promoted by the FDA for production and quality system software encourages critical thinking and risk-based assurance over excessive documentation [Unverified: the formal scope and applicability of CSA differ between device and drug regulation, so confirm with the site quality unit].

#### Software and Configuration Management

- **Programming standard**: naming conventions, module structure, comment rules, forbidden constructs, and library usage defined in a document and checked in code review.
- **Version identification**: the application version and a checksum or program signature are visible on the HMI and in the batch record, so the running logic can be matched to the validated release.
- **Controlled libraries**: reusable function blocks (valve, motor, PID, phase) are validated once and reused unchanged, a strategy that dramatically reduces test effort.
- **Source control and release management**: all code, configuration, and documentation are under version control, with release notes and approvals.
- **Backup and restore**: tested procedures for restoring PLC, HMI, and server projects, with verification that the restored version matches the validated baseline.
- **Periodic review**: scheduled review of the system's validated state, incidents, changes, and access.

**Example**

A program signature check can run at startup and daily. The PLC compares a stored, approved signature value to the signature reported by the controller. A mismatch raises a GxP alarm and records the event. [Inference] Signature mechanisms and function names are platform-specific, so this logic is expressed as a pattern.

```pascal
FUNCTION_BLOCK FB_ProgramIntegrityCheck
VAR_INPUT
    iActualSignature   : UDINT;   // Read from controller diagnostics (platform specific)
    iApprovedSignature : UDINT;   // Stored in protected configuration data
    iApprovedValid     : BOOL;    // TRUE once the approved value is loaded from the controlled source
    iAckReset          : BOOL;    // Authorized acknowledgment
END_VAR
VAR_OUTPUT
    oMatch      : BOOL;
    oAlarm      : BOOL;
    oLogEvent   : BOOL;           // One-scan pulse for the event logger
END_VAR
VAR
    rtMismatch : R_TRIG;
END_VAR

oMatch := iApprovedValid AND (iActualSignature = iApprovedSignature);

rtMismatch(CLK := iApprovedValid AND (NOT oMatch));
oLogEvent := rtMismatch.Q;

IF rtMismatch.Q THEN
    oAlarm := TRUE;
ELSIF oMatch AND iAckReset THEN
    oAlarm := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

### Data Integrity and Electronic Records

#### ALCOA+ Principles

| Attribute | Meaning | Control-System Implementation |
| --- | --- | --- |
| Attributable | Who did what and when | Unique user IDs, no shared accounts, recorded in the audit trail |
| Legible | Readable and permanent | Records not overwritten, readable for the full retention period |
| Contemporaneous | Recorded at the time of the action | Automatic time stamps from a synchronized clock |
| Original | First capture or a certified copy | Raw data and metadata preserved, not only processed results |
| Accurate | Error-free and truthful | Calibrated instruments, sensor plausibility checks, verified calculations |
| Complete | All data including repeats and reprocessing | No deleted or hidden records, failed runs retained |
| Consistent | Chronological and uniform | Synchronized time source, consistent formats |
| Enduring | Preserved for the retention period | Validated backup, archive, and migration |
| Available | Accessible for review and inspection | Searchable and retrievable by authorized reviewers |

#### Part 11 and Annex 11 Technical Controls

- **Unique user accounts** with role-based permission levels (operator, supervisor, maintenance, quality reviewer, administrator). Shared or generic logins are not acceptable for GxP actions.
- **Password and session policies**: complexity, expiry, lockout, and automatic logoff. Integration with directory services (for example, Active Directory) is common.
- **Audit trail**: secure, computer-generated, time-stamped record of creation, modification, and deletion of GxP data, capturing who, when, old value, new value, and reason where required. It must not be editable by users, and it is reviewed as part of batch record review.
- **Electronic signatures**: tied to unique individuals, composed of at least two distinct identification components when not continuously logged in, and linked to the record they sign with the printed name, date and time, and meaning (for example, authored, reviewed, approved).
- **Time synchronization**: all controllers, servers, and recorders use a reliable network time source, with defined handling for time zone and daylight saving transitions. Storing times in UTC is a common practice.
- **Access to the operating system and PLC programming ports**: key switches, locked cabinets, disabled unused ports, and engineering workstation controls, so that program changes happen only through change control.
- **Data retention and archiving**: records are kept for the period required by the regulation and company policy, and archived data must remain readable after software upgrades. [Unverified] Retention periods differ by product and jurisdiction, so confirm them with the quality unit.

#### Audit Trail Event Record

**Example**

```pascal
TYPE T_AuditEvent :
STRUCT
    EventID      : ULINT;            // Monotonic counter
    TimestampUTC : LDT;              // Synchronized time (platform dependent type)
    UserID       : STRING[24];
    UserRole     : USINT;
    Category     : USINT;            // 1 setpoint, 2 recipe, 3 alarm limit, 4 mode, 5 manual operation, 6 security
    TagName      : STRING[48];
    OldValue     : REAL;
    NewValue     : REAL;
    Reason       : STRING[64];       // Required for critical changes
    SignedBy     : STRING[24];       // Second person where required
END_STRUCT
END_TYPE
```

```pascal
FUNCTION_BLOCK FB_ParameterChangeGuard
VAR_INPUT
    iRequest      : BOOL;       // Pulse: operator requests change
    iNewValue     : REAL;
    iCurrentValue : REAL;
    iLowLimit     : REAL;       // Engineering limit
    iHighLimit    : REAL;
    iUserRole     : USINT;      // 0 none, 1 operator, 2 supervisor, 3 engineer
    iMinRole      : USINT;      // Role needed for this parameter
    iReasonGiven  : BOOL;       // Reason text entered
    iReasonNeeded : BOOL;       // Parameter requires a reason
END_VAR
VAR_OUTPUT
    oAccepted     : BOOL;       // One-scan pulse
    oRejected     : BOOL;       // One-scan pulse
    oRejectCode   : INT;        // 1 role, 2 range, 3 reason missing
    oNewValue     : REAL;       // Written only when accepted
    oAuditPulse   : BOOL;       // Triggers logging of old and new value
END_VAR
VAR
    rtReq : R_TRIG;
END_VAR

rtReq(CLK := iRequest);
oAccepted := FALSE;
oRejected := FALSE;
oAuditPulse := FALSE;

IF rtReq.Q THEN
    IF iUserRole < iMinRole THEN
        oRejected := TRUE; oRejectCode := 1;
    ELSIF (iNewValue < iLowLimit) OR (iNewValue > iHighLimit) THEN
        oRejected := TRUE; oRejectCode := 2;
    ELSIF iReasonNeeded AND (NOT iReasonGiven) THEN
        oRejected := TRUE; oRejectCode := 3;
    ELSE
        oAccepted := TRUE;
        oNewValue := iNewValue;
        oAuditPulse := TRUE;     // Logger captures iCurrentValue, iNewValue, user, reason
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

The PLC enforces range and role checks, but user authentication and the durable audit trail are normally provided by the SCADA, DCS, or MES layer. Behavior and available mechanisms vary by platform and version.

### ISA-88 Batch Control and Recipe Management

Batch control in pharmaceutical processes uses the ISA-88 physical and procedural models.

| Physical Model Level | Pharma Example |
| --- | --- |
| Enterprise / Site / Area | Company / Biologics site / Upstream suite |
| Process Cell | Bioreactor train, buffer preparation suite |
| Unit | 2000 L single-use bioreactor, chromatography skid, reactor R-101 |
| Equipment Module | Gas mixing module, temperature control loop, charge module |
| Control Module | Single valve, pump, probe, load cell |

| Procedural Model Level | Description | Example |
| --- | --- | --- |
| Procedure | Complete batch | Produce one lot of buffer |
| Unit Procedure | Work done in one unit | Prepare buffer in the mix tank |
| Operation | Major step | Charge, mix, adjust pH, transfer |
| Phase | Smallest controllable action | Add WFI to target mass, agitate for time |

#### Recipe Types

| Recipe Type | Content | Pharma Note |
| --- | --- | --- |
| General recipe | Product-level process definition | Often comes from process development and tech transfer |
| Site recipe | Adapted to site constraints | Reflects local materials and equipment |
| Master recipe | Equipment-specific, validated | Controlled document under change control |
| Control recipe | Instance for one batch with actual lot IDs | Becomes the executed batch record |

#### Phase State Model

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: Start
    Running --> Complete: Phase done
    Running --> Holding: Hold
    Holding --> Held: Hold done
    Held --> Restarting: Restart
    Restarting --> Running: Restart done
    Running --> Stopping: Stop
    Holding --> Stopping: Stop
    Held --> Stopping: Stop
    Stopping --> Stopped: Stop done
    Running --> Aborting: Abort or critical fault
    Held --> Aborting: Abort
    Stopped --> Aborting: Abort
    Aborting --> Aborted: Abort done
    Complete --> Idle: Reset
    Stopped --> Idle: Reset
    Aborted --> Idle: Reset
```

The ISA-88 state model also allows aborting from other active states. This subset is simplified.

#### Key Batch Concepts

- **Phases are reusable and parameterized**: the same *Charge Material* phase serves many recipes. Recipe parameters (target, tolerance, rate) are passed in at runtime and recorded.
- **Procedures are data, not code**: the recipe sequence lives in the batch engine or MES, so changes to a master recipe follow recipe change control and do not require PLC code changes.
- **Equipment arbitration**: the batch engine allocates units and shared resources (for example, a transfer line or a CIP skid), so two batches cannot claim the same equipment.
- **Material genealogy**: each material addition is verified against an approved material, lot, and expiry, and the lot is recorded in the batch record.
- **Exception handling**: deviations (out of tolerance addition, hold time exceeded) are flagged, require an operator comment or quality approval, and become part of batch review.
- **Review by exception**: electronic batch records let reviewers examine only deviations and alarms rather than the full data set, provided the system is validated.

#### Weigh-and-Dispense Control

Dispensing is a typical GMP-critical task. The scale is calibrated, the material and lot are verified by barcode scan, and the weight is checked against the tolerance from the recipe.

**Example**

For a target mass $m_t$ and a tolerance of $\pm p$ percent, the acceptance window is:

$$m_t\left(1 - \frac{p}{100}\right) \le m_{actual} \le m_t\left(1 + \frac{p}{100}\right)$$

```pascal
FUNCTION_BLOCK FB_DispenseCheck
VAR_INPUT
    iTarget_kg       : REAL;
    iTolerance_pct   : REAL;
    iNetWeight_kg    : REAL;    // Stable net weight after tare
    iWeightStable    : BOOL;
    iScaleCalValid   : BOOL;    // Calibration not expired
    iMaterialScanned : BOOL;    // Scanned material matches recipe
    iLotScanned      : BOOL;    // Lot present and not expired
    iConfirm         : BOOL;    // Operator confirmation pulse
END_VAR
VAR_OUTPUT
    oPermitDispense : BOOL;
    oWeightInTol    : BOOL;
    oAccept         : BOOL;     // One-scan pulse: weight recorded
    oBlockReason    : INT;      // 1 calibration, 2 material, 3 lot, 4 unstable, 5 out of tolerance
END_VAR
VAR
    rLow  : REAL;
    rHigh : REAL;
    rtConfirm : R_TRIG;
END_VAR

rLow  := iTarget_kg * (1.0 - iTolerance_pct / 100.0);
rHigh := iTarget_kg * (1.0 + iTolerance_pct / 100.0);

oPermitDispense := iScaleCalValid AND iMaterialScanned AND iLotScanned;
oWeightInTol    := iWeightStable AND (iNetWeight_kg >= rLow) AND (iNetWeight_kg <= rHigh);

IF NOT iScaleCalValid THEN oBlockReason := 1;
ELSIF NOT iMaterialScanned THEN oBlockReason := 2;
ELSIF NOT iLotScanned THEN oBlockReason := 3;
ELSIF NOT iWeightStable THEN oBlockReason := 4;
ELSIF NOT oWeightInTol THEN oBlockReason := 5;
ELSE oBlockReason := 0;
END_IF;

rtConfirm(CLK := iConfirm);
oAccept := rtConfirm.Q AND oPermitDispense AND oWeightInTol;
END_FUNCTION_BLOCK
```

**Output**

For a target of 25.000 kg with a tolerance of 0.5 percent, the acceptance window is 24.875 kg to 25.125 kg. A stable reading of 25.060 kg is accepted, while 25.200 kg is blocked with reason code 5, and the deviation is recorded. The recorded weight, user, scale ID, and lot become part of the batch record.

### Bioprocess Control

#### Bioreactor Control Loops

Upstream bioprocessing keeps living cells in a narrow environment. Typical loops include:

| Variable | Typical Actuation | Control Strategy | Notes |
| --- | --- | --- | --- |
| Temperature | Jacket or heat blanket, heating and cooling | PID, often split-range | Setpoints often near 36 to 37 degrees Celsius for mammalian cells, depending on process |
| pH | CO2 sparge (acid) and base addition (for example, sodium bicarbonate or sodium hydroxide) | PID with deadband or split-range | Probe drift is a major issue, so offline calibration checks are common |
| Dissolved oxygen (DO) | Cascade to agitation, gas flow, and oxygen enrichment | Cascade or sequential override | Process-dependent, with constraint limits on shear and foaming |
| Agitation | Motor speed | Setpoint or cascade slave | Impeller tip speed limits protect cells |
| Gas flow | Mass flow controllers for air, O2, CO2, N2 | Flow control with total flow limits | Overlay and sparge may be controlled separately |
| Pressure | Exhaust back-pressure valve | PID | Filter integrity and single-use bag pressure limits |
| Feeding | Pump with mass or flow feedback | Time-based, profile, or feedback from offline or in-line measurements | Feed strategy is part of the validated process |
| Foam | Antifoam dosing | Conductivity or level probe with pulsed dosing | Over-dosing can foul filters |

#### Split-Range pH Control

Split-range logic maps one controller output to two actuators. With controller output $u$ from 0 to 100 percent, base addition might use 0 to 50 percent and acid (CO2) might use 50 to 100 percent, with a deadband around the setpoint to avoid overshoot.

**Example**

```pascal
FUNCTION_BLOCK FB_SplitRangeAcidBase
VAR_INPUT
    iPidOut_pct   : REAL;    // 0 to 100, 50 = no action
    iDeadband_pct : REAL;    // Total width around 50
    iEnable       : BOOL;
END_VAR
VAR_OUTPUT
    oBase_pct : REAL;        // Base pump demand 0 to 100
    oAcid_pct : REAL;        // CO2 demand 0 to 100
END_VAR
VAR
    rHalf : REAL;
    rSpan : REAL;
END_VAR

rHalf := iDeadband_pct / 2.0;
rSpan := 50.0 - rHalf;
oBase_pct := 0.0;
oAcid_pct := 0.0;

IF iEnable AND (rSpan > 0.0) THEN
    IF iPidOut_pct < (50.0 - rHalf) THEN
        // Below the deadband: demand base
        oBase_pct := LIMIT(0.0, ((50.0 - rHalf) - iPidOut_pct) / rSpan * 100.0, 100.0);
    ELSIF iPidOut_pct > (50.0 + rHalf) THEN
        // Above the deadband: demand acid
        oAcid_pct := LIMIT(0.0, (iPidOut_pct - (50.0 + rHalf)) / rSpan * 100.0, 100.0);
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

In this convention, the pH controller output rises when the pH is too high (needs acid) and falls when the pH is too low (needs base). The direction (direct or reverse acting) is a configuration decision that must be verified in testing.

#### Dissolved Oxygen Cascade

A common pattern is a sequence of actions as oxygen demand rises: first increase agitation up to a limit, then increase air flow, then add oxygen enrichment. The sequence is expressed with ordered limits, and each stage hands over to the next when the previous stage reaches its maximum.

#### Oxygen Transfer

The oxygen transfer rate (OTR) relates to the volumetric mass-transfer coefficient:

$$OTR = k_L a \left(C^{*} - C_L\right)$$

where $k_La$ is the volumetric mass-transfer coefficient, $C^{*}$ is the saturation concentration of oxygen at the gas-phase conditions, and $C_L$ is the dissolved oxygen concentration in the liquid. Raising agitation or gas flow raises $k_La$, and enriching with oxygen raises $C^{*}$. The oxygen uptake rate (OUR) of the culture must be matched by OTR at steady state.

#### Cell Growth Metrics

The specific growth rate during exponential growth is:

$$\mu = \frac{\ln(X_2) - \ln(X_1)}{t_2 - t_1}$$

**Example**

A culture grows from $1.0 \times 10^{6}$ to $4.0 \times 10^{6}$ cells/mL in 36 hours:

$$\mu = \frac{\ln(4.0) - \ln(1.0)}{36} = \frac{1.386}{36} \approx 0.0385 \text{ h}^{-1}$$

The doubling time is $\ln 2 / \mu \approx 18$ hours. These metrics usually come from offline analyzers or MES calculations, rather than from PLC logic, and they inform feed and harvest decisions.

#### Process Analytical Technology (PAT)

PAT uses in-line or at-line measurements (Raman and NIR spectroscopy, capacitance probes for viable cell density, in-line conductivity and UV) to monitor critical quality attributes in real time. Controllers can consume these values for feedback or advisory control. When a PAT value drives a control action, the sensor, model, and fallback behavior fall within validation scope. [Inference] Multivariate model maintenance (calibration transfer and drift monitoring) often becomes the biggest operational burden.

#### Single-Use Systems

Single-use bags and tubing sets reduce cleaning needs and changeover risk, but the control system must handle:

- Bag integrity and leak testing, and pressure limits on bag films.
- Load cell tracking of bag weight for volume and transfer control.
- Sensor integration through pre-calibrated single-use probes or sensor ports, with verification of sensor ID and calibration data (for example, RFID).
- Automated tubing pinch valves and peristaltic pumps whose flow depends on tube dimensions and wear, which requires pump calibration or mass-based feedback.

### Purification and Downstream Skid Control

Downstream skids execute precise flow, gradient, and pressure sequences.

- **Chromatography**: buffer proportioning from multiple inlets (inline conditioning or blending), column packing and flow, UV, conductivity, and pH monitoring, peak-based fraction collection, and pressure alarms to protect the column.
- **Tangential flow filtration (ultrafiltration and diafiltration)**: control of feed flow, transmembrane pressure (TMP), permeate flux, and diavolumes.
- **Viral filtration and sterile filtration**: pressure-limited operation with filter integrity testing (bubble point, pressure hold) before and after use. The integrity result is a gating condition for batch release.
- **Viral inactivation**: low-pH hold with a validated minimum time and pH window, a critical step with tight control of pH and time.

#### Transmembrane Pressure

$$TMP = \frac{P_{feed} + P_{retentate}}{2} - P_{permeate}$$

**Example**

Feed pressure 1.8 bar, retentate pressure 1.0 bar, permeate pressure 0.4 bar:

$$TMP = \frac{1.8 + 1.0}{2} - 0.4 = 1.0 \text{ bar}$$

The controller adjusts retentate valve position or pump speed to hold TMP near its setpoint, with a high limit that protects the membrane.

#### Diafiltration Volumes

For constant-volume diafiltration with a freely permeating solute, the remaining fraction after $N$ diavolumes is:

$$\frac{C}{C_0} = e^{-N}$$

**Output**

Five diavolumes leave $e^{-5} \approx 0.0067$ of the original small-solute concentration, or about 99.3 percent exchanged. Real processes depend on the sieving coefficient, so the target is set by the validated process.

### Sterilization, Cleaning, and Clean Utilities

#### Clean-in-Place (CIP) and Steam-in-Place (SIP)

Closed process equipment is cleaned and sterilized automatically, and the cycles are validated. Key characteristics are:

- **CIP** sequences (pre-rinse, caustic wash, rinse, acid wash, final rinse with WFI) are controlled by conductivity, temperature, flow, and time. Cycle parameters must stay inside validated limits, and the system records actual values.
- **SIP** sequences hold steam temperature at the **coldest point** (usually at a low-point steam trap or drain) for a defined time. Condensate removal, air purge, and pressure all affect the result.
- **Clean hold time and dirty hold time** are validated limits: equipment must be cleaned within a defined time after use, and cleaned equipment must be used within a defined time. The controller tracks both and blocks use when exceeded.

```mermaid
flowchart TD
    A["Equipment in used and dirty state"] --> B{"Dirty hold time within limit?"}
    B -- No --> B1["Flag for quality review before cleaning"]
    B -- Yes --> C["CIP cycle with parameters verified"]
    B1 --> C
    C --> D{"All critical parameters in range?"}
    D -- No --> D1["Cycle failed: equipment stays not clean"]
    D -- Yes --> E["Equipment status: clean, clean hold timer starts"]
    E --> F["SIP cycle for aseptic equipment"]
    F --> G{"Sterilization parameters met?"}
    G -- No --> G1["Cycle failed: equipment stays not sterile"]
    G -- Yes --> H["Equipment status: sterile and ready for use"]
    H --> I{"Clean or sterile hold time within limit?"}
    I -- Yes --> J["Release to batch use"]
    I -- No --> K["Re-clean or re-sterilize required"]
```

#### Equipment Status Tracking

**Example**

```pascal
FUNCTION_BLOCK FB_EquipmentStatus
VAR_INPUT
    iBatchEnd         : BOOL;    // Pulse: batch finished, equipment now dirty
    iCIPPass          : BOOL;    // Pulse: validated CIP completed with all parameters in range
    iCIPFail          : BOOL;
    iSIPPass          : BOOL;    // Pulse
    iDirtyHoldLimit   : TIME;
    iCleanHoldLimit   : TIME;
    iNowAbsolute      : LTIME;   // Absolute time from a synchronized clock (platform dependent)
END_VAR
VAR_OUTPUT
    oStatus       : INT;         // 0 unknown, 1 dirty, 2 clean, 3 sterile, 4 dirty hold exceeded, 5 clean hold exceeded
    oAllowBatch   : BOOL;
END_VAR
VAR
    rtEnd   : R_TRIG;
    rtCIP   : R_TRIG;
    rtCIPF  : R_TRIG;
    rtSIP   : R_TRIG;
    tStamp  : LTIME;            // Retained: time of last status change
    bBaseStatus : INT;          // Retained: 1 dirty, 2 clean, 3 sterile
END_VAR
VAR RETAIN
    // Retained across power cycles; depends on platform declaration syntax
END_VAR

rtEnd(CLK := iBatchEnd);
rtCIP(CLK := iCIPPass);
rtCIPF(CLK := iCIPFail);
rtSIP(CLK := iSIPPass);

IF rtEnd.Q THEN
    bBaseStatus := 1; tStamp := iNowAbsolute;
ELSIF rtCIP.Q THEN
    bBaseStatus := 2; tStamp := iNowAbsolute;
ELSIF rtCIPF.Q THEN
    bBaseStatus := 1;           // Remains dirty; failure is logged elsewhere
ELSIF rtSIP.Q AND (bBaseStatus = 2) THEN
    bBaseStatus := 3; tStamp := iNowAbsolute;
END_IF;

oStatus := bBaseStatus;

// Hold-time supervision (uses elapsed time since the status was set)
IF (bBaseStatus = 1) AND ((iNowAbsolute - tStamp) > TIME_TO_LTIME(iDirtyHoldLimit)) THEN
    oStatus := 4;
ELSIF ((bBaseStatus = 2) OR (bBaseStatus = 3))
      AND ((iNowAbsolute - tStamp) > TIME_TO_LTIME(iCleanHoldLimit)) THEN
    oStatus := 5;
END_IF;

oAllowBatch := (oStatus = 2) OR (oStatus = 3);
END_FUNCTION_BLOCK
```

The state and timestamp must be stored in retentive memory (and replicated to the MES), because hold times must survive power loss. Retention syntax and time data types depend on the platform. Whether a clean state alone is enough, or sterility is also required, depends on the process.

#### Sterilization Lethality (F0)

Moist-heat sterilization effectiveness is expressed with $F_0$, the equivalent exposure time at 121.1 degrees Celsius for a $z$-value of 10 degrees Celsius:

$$F_0 = \int_{0}^{t} 10^{\frac{T(\tau) - 121.1}{10}}\, d\tau \;\approx\; \sum_{k} 10^{\frac{T_k - 121.1}{10}}\,\Delta t$$

**Example**

A load held at 121.1 degrees Celsius accumulates $F_0$ at 1 minute per minute. At 118 degrees Celsius, the rate is $10^{(118 - 121.1)/10} \approx 0.49$, so 12 minutes gives about 5.9 minutes of $F_0$. Typical cycles target a validated minimum (for example, $F_0 \ge 15$ minutes for some terminal sterilization cycles), but the actual requirement comes from the validated cycle and the product's heat sensitivity.

**Output**

For a validated minimum of 15 minutes, accumulation at 121.1 degrees Celsius takes 15 minutes, while at 118 degrees Celsius it takes about $15/0.49 \approx 30.6$ minutes. The PLC integrates the lethality from a sensor at the validated cold spot and ends the hold only when the target is met and all other cycle conditions are satisfied.

```pascal
FUNCTION_BLOCK FB_F0Integrator
VAR_INPUT
    iEnable    : BOOL;
    iReset     : BOOL;
    iTemp_C    : REAL;     // Validated cold-spot or coldest-drain sensor
    iTempValid : BOOL;
    iDt_s      : REAL;     // Fixed task interval
    iTarget_min: REAL;
    iMinTemp_C : REAL;     // Below this, no lethality credit
END_VAR
VAR_OUTPUT
    oF0_min    : REAL;
    oTargetMet : BOOL;
    oFault     : BOOL;
END_VAR

oFault := (NOT iTempValid) OR (iDt_s <= 0.0);

IF iReset THEN
    oF0_min := 0.0;
    oTargetMet := FALSE;
END_IF;

IF iEnable AND (NOT oFault) AND (iTemp_C >= iMinTemp_C) THEN
    oF0_min := oF0_min + EXPT(10.0, (iTemp_C - 121.1) / 10.0) * iDt_s / 60.0;
END_IF;

oTargetMet := (oF0_min >= iTarget_min);
END_FUNCTION_BLOCK
```

For regulated cycles, the accumulated value is typically shown beside, and confirmed by, an independent validated recorder.

#### Autoclave and Pressure Vessel Safety

Steam sterilizers are pressure vessels. Door interlocks (double-door pass-through units must not open both doors simultaneously), pressure and temperature safety limits, and relief devices are safety functions, and they are implemented in certified hardware and safety-rated logic. Pressure equipment regulations (for example, the Pressure Equipment Directive in the EU and ASME Boiler and Pressure Vessel Code in the US) apply.

#### Purified Water and WFI Loops

| Parameter | Typical Control and Monitoring | Notes |
| --- | --- | --- |
| Loop temperature | WFI commonly held hot (around 80 degrees Celsius or higher) or cold-circulated with sanitization, depending on the design | Hot circulation limits microbial growth |
| Flow velocity | Pump speed control, flow transmitter | Turbulent flow and minimum velocity targets reduce biofilm risk |
| Conductivity | In-line temperature-compensated sensors | Alert and action limits follow pharmacopeial criteria |
| TOC | In-line analyzer | Trended and alarmed |
| Ozone or heat sanitization | Sequence-controlled cycles | Defined durations and temperatures, recorded |
| Return pressure and tank level | Pressure control valves, level control | Prevents pressure drops and dead legs |
| Sampling | Sample valves and schedules | Microbial and chemical sampling results go to LIMS or QMS |

[Unverified] The specific limits and compendial requirements differ by pharmacopeia (USP, Ph. Eur., JP), so confirm the requirements for the target markets.

### Cleanroom and Environmental Control

Cleanrooms are classified by airborne particle limits (ISO 14644-1) and, for sterile manufacturing, by GMP grades A to D (EU GMP Annex 1).

| Concept | Control Implementation |
| --- | --- |
| Pressure cascade | Differential pressure between adjacent rooms of different grades (higher pressure in cleaner areas). Pressure transmitters, damper control, and alarms |
| Air change rates and filtration | Fan speed control and HEPA or ULPA filter monitoring through differential pressure |
| Temperature and humidity | PID loops through heating, cooling, and dehumidification |
| Airlocks and interlocked doors | Door interlock logic so that both doors of an airlock cannot open at once; override for emergency egress |
| Particle monitoring | Continuous non-viable particle counters in Grade A zones, with alarm and action limits, integrated into the monitoring system |
| Viable monitoring | Settle plates, active air samples, and contact plates recorded in LIMS |
| Environmental alarms | Delayed alarms to prevent nuisance trips at door openings, with action thresholds for sustained excursions |

**Example**

Differential pressure alarm with a delay to filter out door-opening transients:

```pascal
FUNCTION_BLOCK FB_DiffPressureMonitor
VAR_INPUT
    iDP_Pa        : REAL;     // Measured differential pressure, protected room minus reference
    iSensorValid  : BOOL;
    iAlertLow_Pa  : REAL;     // Alert limit
    iActionLow_Pa : REAL;     // Action limit (lower than alert)
    iAlertDelay   : TIME;
    iActionDelay  : TIME;
    iDoorOpen     : BOOL;
    iDoorGrace    : TIME;     // Extra time allowed after a door opening
END_VAR
VAR_OUTPUT
    oAlert        : BOOL;
    oAction       : BOOL;
    oSensorFault  : BOOL;
END_VAR
VAR
    tAlert  : TON;
    tAction : TON;
    tDoor   : TOF;
END_VAR

tDoor(IN := iDoorOpen, PT := iDoorGrace);
oSensorFault := NOT iSensorValid;

// Delays are extended while the door is open or in the grace window
tAlert(IN  := iSensorValid AND (iDP_Pa < iAlertLow_Pa)  AND (NOT tDoor.Q), PT := iAlertDelay);
tAction(IN := iSensorValid AND (iDP_Pa < iActionLow_Pa) AND (NOT tDoor.Q), PT := iActionDelay);

oAlert  := tAlert.Q OR oSensorFault;
oAction := tAction.Q;
END_FUNCTION_BLOCK
```

Typical pressure differentials between adjacent grades are on the order of 10 to 15 Pa in common guidance, though site design and regulation determine the real values. Alarm delays and door-opening suppression must be justified in the validation documentation, since suppressing an alarm can hide a real excursion.

### Aseptic Filling and Isolator Control

Sterile filling lines control fill accuracy, stopper placement, container closure integrity, and the aseptic environment.

- **Fill volume control**: peristaltic, rotary piston, or time-pressure systems. In-process checks sample fill weights, and a feedback loop adjusts the pump setpoint within validated limits.
- **100 percent in-process control (IPC) weighing** on high-value products with automatic rejection of out-of-limit units.
- **Stoppering and capping**: vacuum or mechanical stoppering, crimp force monitoring, and rejection of missing stoppers.
- **Isolators and RABS**: glove integrity, decontamination cycles (vaporized hydrogen peroxide, VHP) with concentration and exposure time, and pressure control. Door interlocks, transfer port logic, and decontamination hold times are validated.
- **Interventions**: logged by the system with time, operator, and reason, since aseptic process simulation (media fill) validates the intervention set.
- **Lyophilization**: shelf temperature, chamber pressure, condenser temperature, and the transition from primary to secondary drying follow a validated recipe. Product temperature probes and pressure measurements (Pirani and capacitance manometer comparison) indicate end of primary drying. Vacuum leak-rate tests are part of the cycle.
- **Depyrogenation tunnels**: temperature and belt speed are controlled and recorded, since depyrogenation requires a validated time-at-temperature exposure.
- **Sterility assurance**: the cumulative record of environmental monitoring, process parameters, and filter integrity supports batch disposition.

**Fill weight statistical control**

Fill weight is tracked using the process capability index:

$$C_{pk} = \min\left(\frac{USL - \mu}{3\sigma}, \frac{\mu - LSL}{3\sigma}\right)$$

**Example**

For a target fill of 10.00 g with limits $LSL = 9.70$ g and $USL = 10.30$ g, measured $\mu = 10.02$ g, and $\sigma = 0.05$ g:

$$C_{pk} = \min\left(\frac{10.30 - 10.02}{0.15}, \frac{10.02 - 9.70}{0.15}\right) = \min(1.87,\ 2.13) = 1.87$$

Sites set their own capability acceptance criteria, typically at or above 1.33.

### Oral Solid Dosage and Tablet Compression

Tablet manufacturing converts powder into dosage units at high speed.

- **Dispensing and containment**: potent compounds are handled in containment (isolators, split butterfly valves), with pressure and airflow interlocks.
- **Granulation and drying**: high-shear and fluid-bed granulators run temperature, airflow, spray rate, and endpoint control (often by moisture or loss-on-drying measurements and PAT).
- **Blending**: blend time and speed are validated, and in-line spectroscopy can confirm uniformity.
- **Tablet compression**: rotary presses control turret speed, feeder speed, fill depth, and compression force. A tablet weight control loop uses the measured compression force as a proxy for weight (or direct weight data) to adjust fill depth, and out-of-limit tablets are rejected.
- **Coating**: pan speed, inlet air temperature, spray rate, and exhaust temperature are controlled, with weight-gain endpoint.
- **Inspection and reject tracking**: tablet vision, metal detection, and reject confirmation with position tracking.

**Weight control by force feedback (illustrative)**

A common approach modifies fill depth based on the average compression force $\bar{F}$ compared to a setpoint:

$$\Delta d = K_c\,\bigl(F_{set} - \bar{F}\bigr)$$

where $\Delta d$ is the fill depth adjustment and $K_c$ is a gain with a rate limit and deadband. The relationship between force and weight must be established during development, and it can drift with powder properties, so periodic offline weight checks remain necessary.

### Packaging, Labeling, and Serialization

Pharmaceutical packaging adds strict controls against mix-ups and counterfeiting.

- **Line clearance**: before a new batch starts, the line is cleared of previous materials, verified by the operator and recorded. The PLC or MES blocks start-up until clearance is confirmed.
- **Label and insert control**: printed materials are reconciled (issued, used, returned, destroyed), and vision systems verify that the correct label, lot, and expiry are printed.
- **Serialization**: each saleable unit receives a unique identifier (often a 2D data matrix with a serial number), and aggregation links units to cases and pallets. Requirements depend on the market (for example, US DSCSA and EU Delegated Regulation 2016/161), and some markets differ in data content.
- **Vision and code verification**: print quality grading and read verification of every code, with automatic rejection of failures and tracking of rejects.
- **Track-and-trace data flow**: line PLCs interact with line controllers and site-level serialization servers, which communicate with enterprise repositories and regulators.
- **Reconciliation**: yield reconciliation compares input quantity with good, rejected, and sampled units. Deviations beyond defined limits trigger investigation.

**Example**

```pascal
FUNCTION_BLOCK FB_YieldReconciliation
VAR_INPUT
    iUnitsIssued    : DINT;   // Components or product units issued to the line
    iUnitsGood      : DINT;
    iUnitsRejected  : DINT;
    iUnitsSample    : DINT;   // QA and retention samples
    iUnitsReturned  : DINT;   // Returned unused
    iMinYield_pct   : REAL;
    iMaxYield_pct   : REAL;
END_VAR
VAR_OUTPUT
    oAccounted      : DINT;
    oUnaccounted    : DINT;
    oYield_pct      : REAL;
    oInLimits       : BOOL;
    oInvestigate    : BOOL;
END_VAR

oAccounted   := iUnitsGood + iUnitsRejected + iUnitsSample + iUnitsReturned;
oUnaccounted := iUnitsIssued - oAccounted;

IF iUnitsIssued > 0 THEN
    oYield_pct := DINT_TO_REAL(iUnitsGood) / DINT_TO_REAL(iUnitsIssued) * 100.0;
ELSE
    oYield_pct := 0.0;
END_IF;

oInLimits    := (oYield_pct >= iMinYield_pct) AND (oYield_pct <= iMaxYield_pct);
oInvestigate := (oUnaccounted <> 0) OR (NOT oInLimits);
END_FUNCTION_BLOCK
```

**Output**

If 100,000 units are issued, 98,700 are good, 1,150 are rejected, 100 are samples, and 50 are returned, the accounted total is 100,000 with 0 unaccounted units and a yield of 98.7 percent. If the acceptance window is 98.0 to 100.0 percent, the batch passes reconciliation. Any unaccounted unit triggers an investigation under the site's procedure.

### Alarm Management and Event Handling

Pharma alarms serve two purposes: **protect the process** and **document excursions**. ISA-18.2 and EEMUA 191 guide the process.

- **Alarm philosophy**: defined priorities (for example, critical, major, minor, advisory), required responses, and escalation rules.
- **Alarm rationalization**: each alarm has a documented cause, consequence, response, and setpoint. Alarms without a defined operator action are candidates for removal.
- **GxP versus non-GxP alarms**: alarms affecting product quality or safety are flagged, and their acknowledgment, comments, and limit changes are recorded in the audit trail.
- **Shelving and suppression**: allowed only under procedure, time-limited, and logged.
- **Excursion handling**: an alarm for a CPP or storage temperature creates an event that quality must assess, since the deviation can affect batch or lot disposition.
- **Performance monitoring**: average alarm rate per operator, peak rates, stale alarms, and chattering alarms are tracked.

**Example**

```pascal
FUNCTION_BLOCK FB_LimitAlarm
VAR_INPUT
    iValue       : REAL;
    iValid       : BOOL;
    iHighHigh    : REAL;
    iHigh        : REAL;
    iLow         : REAL;
    iLowLow      : REAL;
    iDeadband    : REAL;     // Hysteresis to avoid chatter
    iOnDelay     : TIME;
    iAck         : BOOL;     // Authorized acknowledgment pulse
    iGxP         : BOOL;     // Alarm affects product quality
END_VAR
VAR_OUTPUT
    oHH, oH, oL, oLL : BOOL;
    oBadPV           : BOOL;
    oUnacked         : BOOL;
    oLogEvent        : BOOL;   // Pulse to event and audit log
END_VAR
VAR
    tHH : TON; tH : TON; tL : TON; tLL : TON;
    bHH, bH, bL, bLL : BOOL;
    rtAck : R_TRIG;
    bAnyPrev : BOOL;
    bAny : BOOL;
END_VAR

oBadPV := NOT iValid;

// Set with delay, clear with hysteresis
tHH(IN := iValid AND (iValue >= iHighHigh), PT := iOnDelay);
tH (IN := iValid AND (iValue >= iHigh),     PT := iOnDelay);
tL (IN := iValid AND (iValue <= iLow),      PT := iOnDelay);
tLL(IN := iValid AND (iValue <= iLowLow),   PT := iOnDelay);

IF tHH.Q THEN bHH := TRUE; ELSIF iValue < (iHighHigh - iDeadband) THEN bHH := FALSE; END_IF;
IF tH.Q  THEN bH  := TRUE; ELSIF iValue < (iHigh - iDeadband)     THEN bH  := FALSE; END_IF;
IF tL.Q  THEN bL  := TRUE; ELSIF iValue > (iLow + iDeadband)      THEN bL  := FALSE; END_IF;
IF tLL.Q THEN bLL := TRUE; ELSIF iValue > (iLowLow + iDeadband)   THEN bLL := FALSE; END_IF;

oHH := bHH; oH := bH; oL := bL; oLL := bLL;
bAny := bHH OR bH OR bL OR bLL OR oBadPV;

rtAck(CLK := iAck);
IF bAny AND (NOT bAnyPrev) THEN
    oUnacked := TRUE;
END_IF;
IF rtAck.Q THEN
    oUnacked := FALSE;
END_IF;

oLogEvent := iGxP AND (bAny <> bAnyPrev);
bAnyPrev := bAny;
END_FUNCTION_BLOCK
```

### Interlocks, Equipment Modules, and Standard Blocks

Pharmaceutical projects rely on **standard, pre-validated function blocks** for equipment modules (valve, motor, pump, PID loop, analog input, totalizer, batch phase). Each block provides consistent modes, interlocks, alarms, and data structures.

#### Equipment Modes

| Mode | Purpose | GxP Consideration |
| --- | --- | --- |
| Automatic | Under batch or sequence control | Normal production, full interlocks |
| Semi-automatic | Operator confirms each step | Used for manual material addition and verification points |
| Manual | Maintenance and setup | Operator actions logged; manual operation during production may require a deviation |
| Out of service | Equipment isolated | Prevents accidental use, and links to equipment status |
| Simulation | Test mode | Must be disabled or locked in production, and clearly indicated |

#### Interlock Principles

- **Process interlocks** protect product and equipment (for example, prevent agitator start in an empty vessel, stop heating on low level).
- **Quality interlocks** block steps whose prerequisites are not satisfied (for example, no filling while the equipment status is not sterile, no use when calibration is expired).
- **Safety interlocks** protect people and are implemented in safety-rated hardware, separate from standard logic.
- Interlock conditions must be visible to the operator, so the cause of a blocked action is clear.

**Example**

```pascal
FUNCTION_BLOCK FB_Pump
VAR_INPUT
    iCmdAuto      : BOOL;     // From sequence
    iCmdManual    : BOOL;     // From HMI in manual mode
    iAutoMode     : BOOL;
    iPermit       : BOOL;     // Process permissives (level, valve route proven)
    iQualityOK    : BOOL;     // Calibration valid, status clean/sterile as needed
    iSafetyOK     : BOOL;     // Status from the safety system (not a safety function)
    iFbRunning    : BOOL;     // Auxiliary contact or drive status
    iFbFault      : BOOL;     // Drive or overload fault
    iStartTimeout : TIME;
    iReset        : BOOL;
END_VAR
VAR_OUTPUT
    oRun          : BOOL;
    oFault        : BOOL;
    oFaultCode    : INT;      // 1 feedback timeout, 2 drive fault, 3 unexpected run
    oBlocked      : BOOL;     // Interlocks prevent start
    oBlockMask    : WORD;     // Bit 0 permit, bit 1 quality, bit 2 safety status
END_VAR
VAR
    tStart : TON;
    bCmd   : BOOL;
END_VAR

bCmd := (iAutoMode AND iCmdAuto) OR ((NOT iAutoMode) AND iCmdManual);

oBlockMask := 0;
IF NOT iPermit    THEN oBlockMask := oBlockMask OR 16#0001; END_IF;
IF NOT iQualityOK THEN oBlockMask := oBlockMask OR 16#0002; END_IF;
IF NOT iSafetyOK  THEN oBlockMask := oBlockMask OR 16#0004; END_IF;
oBlocked := (oBlockMask <> 0);

oRun := bCmd AND (NOT oBlocked) AND (NOT oFault);

tStart(IN := oRun AND (NOT iFbRunning), PT := iStartTimeout);

IF NOT oFault THEN
    IF iFbFault THEN
        oFault := TRUE; oFaultCode := 2;
    ELSIF tStart.Q THEN
        oFault := TRUE; oFaultCode := 1;
    ELSIF iFbRunning AND (NOT oRun) THEN
        oFault := TRUE; oFaultCode := 3;
    END_IF;
ELSIF iReset AND (NOT iFbFault) THEN
    oFault := FALSE;
    oFaultCode := 0;
END_IF;
END_FUNCTION_BLOCK
```

### Cold Chain and Storage Monitoring

Warehouses, freezers, and refrigerators monitor temperature continuously to demonstrate that product stayed within labelled storage conditions.

- **Temperature mapping**: studies identify hot and cold spots, and sensors are placed accordingly.
- **Redundant monitoring**: independent sensors and loggers, often separate from the control loop, to avoid a single failure hiding an excursion.
- **Alarm routing**: local, SCADA, and remote notification (for example, SMS or call-out) with escalation if unacknowledged.
- **Excursion calculation**: duration and magnitude of excursion are stored for quality assessment (for example, a mean kinetic temperature analysis).

The Mean Kinetic Temperature (MKT) is:

$$T_K = \frac{\Delta H / R}{-\ln\!\left(\dfrac{\sum_{i=1}^{n} e^{-\Delta H/(R\,T_i)}}{n}\right)}$$

where $T_i$ are absolute temperatures in kelvin at equal time intervals, $\Delta H$ is the activation energy (commonly taken as about 83.144 kJ/mol), and $R$ is the gas constant $8.3144$ J/(mol·K).

**Example**

If storage temperatures during a day are mostly 5 degrees Celsius with a 2-hour excursion to 12 degrees Celsius, the MKT is only slightly above the arithmetic mean because the exponential weighting emphasizes warmer periods. Quality uses the MKT and stability data to decide whether the product remains acceptable. The PLC or monitoring system only supplies the data.

### Calibration and Instrument Management

- **Calibration status**: each critical instrument has a due date, and the system can block batch use of equipment whose calibration has expired.
- **Instrument classification**: critical instruments (those affecting CPPs or CQAs) receive tighter calibration frequency and tolerance than non-critical indicators.
- **Loop checks and sensor verification**: signal range, engineering units, and alarms are verified during IQ and after replacement.
- **Redundancy and plausibility**: critical measurements may use two sensors with a deviation alarm, and the control selects a safe value (for example, the more conservative reading) when sensors disagree.

**Example**

```pascal
FUNCTION_BLOCK FB_DualSensorMonitor
VAR_INPUT
    iPV1         : REAL;
    iPV2         : REAL;
    iValid1      : BOOL;
    iValid2      : BOOL;
    iMaxDiff     : REAL;       // Allowed difference between sensors
    iDiffDelay   : TIME;
    iLowIsSafe   : BOOL;       // TRUE: the lower reading is the conservative one (e.g. sterilization temperature)
END_VAR
VAR_OUTPUT
    oPV          : REAL;       // Value used by control and records
    oValid       : BOOL;
    oDiffAlarm   : BOOL;
END_VAR
VAR
    tDiff : TON;
END_VAR

tDiff(IN := iValid1 AND iValid2 AND (ABS(iPV1 - iPV2) > iMaxDiff), PT := iDiffDelay);
oDiffAlarm := tDiff.Q;

IF iValid1 AND iValid2 THEN
    IF iLowIsSafe THEN oPV := MIN(iPV1, iPV2); ELSE oPV := MAX(iPV1, iPV2); END_IF;
    oValid := NOT oDiffAlarm;     // Disagreement invalidates credit for critical steps
ELSIF iValid1 THEN
    oPV := iPV1; oValid := FALSE; // Single-sensor operation is not valid for the critical step
ELSIF iValid2 THEN
    oPV := iPV2; oValid := FALSE;
ELSE
    oPV := 0.0; oValid := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

### Machine Safety and Process Hazards

Machine safety follows the general machinery framework (ISO 12100, ISO 13849-1, IEC 62061). Pharmaceutical-specific hazards include:

| Hazard | Typical Controls |
| --- | --- |
| Moving machinery (fillers, cappers, tablet presses, conveyors) | Interlocked guards, safe torque off, safe speed monitoring, emergency stops. Guards must not compromise cleanability or aseptic airflow |
| Potent and cytotoxic compounds | Containment isolators, negative pressure, glove integrity checks, safe change filters, decontamination |
| Steam, hot water, pressure vessels | Relief devices, door interlocks, pressure and temperature safety limits |
| Solvents and flammable atmospheres | Hazardous area classification (ATEX or NEC/NFPA 70 classification), intrinsically safe or purged equipment, ventilation interlocks, nitrogen inerting |
| Combustible powders | Dust explosion protection per NFPA 652 or ATEX, grounding, explosion venting and isolation |
| Cryogenic liquids and gases (liquid nitrogen, CO2) | Oxygen depletion monitors, ventilation, pressure relief |
| Hydrogen peroxide vapor, ethylene oxide, other sterilant gases | Gas detection, ventilation interlocks, aeration cycles, door interlocks |
| Biological hazards | Biosafety cabinet and containment level interlocks, effluent decontamination systems |
| Radiation (radiopharmaceuticals) | Shielding, interlocks, and regulated monitoring |

Standard PLC logic must not substitute for the certified safety system. Safety functions require risk assessment, validated safety hardware, and sign-off by qualified personnel, and requirements vary by jurisdiction.

### Data Integration, Industry 4.0, and Cybersecurity

- **MES and electronic batch record (EBR)**: master recipes, material verification, weight data, deviations, and electronic signatures live in the MES. The PLC provides the equipment-level data and executes phase commands.
- **Historian**: long-term storage of process data with compression settings that preserve CPP data fidelity. Compression and interpolation settings are validated for GxP data.
- **LIMS and QMS**: quality test results and deviation or CAPA records link to batches.
- **OPC UA and interface design**: interfaces specify data types, units, quality codes, and handshake behavior, and use acknowledgment and retry so records are not lost.
- **Store-and-forward buffering**: if the link to the historian or MES drops, the PLC or an edge gateway buffers data and forwards it later with the original timestamps.
- **Digital twins and virtual commissioning**: simulation tests logic before installation, which reduces commissioning time. Simulation models are separate from validated production code.
- **Continuous manufacturing and real-time release testing**: integration of PAT, model-based control, and automated disposition logic is emerging. [Speculation] Regulatory acceptance and the scope of automated release decisions will continue to evolve.
- **Cybersecurity**: follow IEC 62443 zoning and conduits, industrial firewalls and DMZ, role-based access with centralized identity, secure remote access with session logging, disabled unused ports and services, application allow-listing on HMI and engineering stations, patching under change control, and tested offline backups. Cybersecurity changes affect validated systems, so security patches follow impact assessment and change control.

### Commissioning, Maintenance, and Periodic Review

- **Commissioning and Qualification (C&Q)**: risk-based approaches let engineering commissioning evidence be leveraged in qualification, where the testing was well documented and executed under quality oversight.
- **Staged testing**: I/O and loop checks, device tests, phase tests, sequence tests with water or placebo, and then process qualification.
- **Negative testing**: loss of power, air, network, sensor, and communication tests prove safe and recoverable behavior. Recovery after power loss is explicit: retentive data preserves batch state, hold timers, and equipment status, and the batch engine determines whether a batch can resume or must be assessed by quality.
- **Preventive maintenance and calibration** follow a schedule, and records are kept in the maintenance system.
- **Periodic review** confirms that the validated state is maintained, covering incidents, change history, access, audit trail review, and the relevance of the original risk assessment.
- **Decommissioning and data migration**: retired systems retain readable records for the retention period, and migrated data is verified as complete and accurate.

### Typical Troubleshooting Scenarios

| Symptom | Possible Causes | Diagnostic Approach |
| --- | --- | --- |
| Batch phase will not start | Unsatisfied permissive (equipment status, calibration expired, wrong material scanned, unproven route) | Open the interlock or block-mask display, and check equipment status and recipe parameters |
| pH loop oscillates | Probe drift or slow response, wrong controller action direction, excessive gain, dead time from mixing | Compare to an offline sample, check sensor response, trend controller output, retune with realistic dead time |
| Dissolved oxygen cannot reach setpoint | Gas flow limit, clogged sparger or filter, high oxygen demand, probe fouling | Review cascade stage limits, check flow and filter differential pressure, verify the probe |
| SIP cycle fails to reach hold | Low steam pressure, trapped condensate, bad steam trap, air in the system, sensor placement | Trend the coldest-point temperature and steam pressure, inspect traps and drains |
| CIP aborts on conductivity | Probe fouling, wrong chemical concentration, short rinse, incorrect valve route | Check probe calibration, dosing pump, and route feedback |
| Pressure cascade alarm | Door left open, damper fault, filter loading, fan speed limit, sensor drift | Check door status, damper positions, filter differential pressure, and sensor zero |
| Audit trail gaps or time mismatches | Clock drift, time synchronization lost, buffered data delivered with wrong time | Check time source, controller clocks, and store-and-forward timestamp handling |
| Fill weight drifts | Pump wear, tube fatigue, temperature-dependent viscosity, load cell drift | Review IPC trend, inspect pump tubing, check load cell tare and calibration |
| Serialization rejects increase | Print quality, camera focus, label surface change, line speed variation | Review vision images and grades, check print head and lighting |
| Data missing from the batch record | Network failure, interface handshake stuck, buffer overflow, mismatched tag mapping | Check interface status and buffers, and reconcile against the controller event log |
| Unexpected parameter value after restart | Retained memory not configured, recipe re-download missing, program restored from old backup | Compare program signature and recipe version with the validated baseline |

[Inference] The causes above are common patterns, and the actual root cause depends on the specific equipment, installation, and process.

### Design Best Practices

- Start from a **risk assessment** and identify GxP-critical functions early, so that design effort and testing target them.
- Use **standard, validated function block libraries** and reuse them unchanged.
- Separate **recipe data** from code, and keep recipe and parameter changes under change control with audit trail.
- Implement **fail-safe defaults** and define the safe state for each piece of equipment on power, air, and network loss.
- Make critical limits and quality interlocks **simple, visible, and independent** of convenience logic, and use redundant sensors where the risk assessment requires them.
- Apply **timeouts, plausibility checks, and sensor validity flags** to every critical measurement and movement.
- Keep **sequence logic, device logic, and fault handling** in separate, readable modules.
- Record the **why** of events, including who changed what, which version of logic or recipe was active, and which lots were affected.
- Prevent **undocumented changes**: protect programming ports, show the program version on the HMI, and verify program integrity on a schedule.
- Never use a **shared account** or a bypass that cannot be audited, and make any simulation or override mode obvious and time-limited.
- Test **abnormal and recovery scenarios**, not only the normal path.
- Document in language that **operators, quality reviewers, and auditors** can follow.
- Follow the **site validation master plan** and customer standards, and record deviations in writing.

**Key Points**

- Pharmaceutical automation is defined by **validation, data integrity, and contamination control** as much as by process control performance.
- GAMP 5 and the V-model scale validation effort to risk, and standard function block libraries reduce testing burden.
- ALCOA+ data integrity, audit trails, electronic signatures, and change control are technical requirements that shape architecture, accounts, time synchronization, and logging.
- ISA-88 organizes batch recipes and equipment, with reusable phases, controlled master recipes, and electronic batch records.
- Bioprocess loops (temperature, pH, dissolved oxygen, feeding) and downstream skids (chromatography, filtration) rely on well-tuned control and reliable sensors, with PAT adding real-time quality insight.
- CIP, SIP, clean and dirty hold times, F0 lethality, and clean utility loops are validated automated processes whose records support batch release.
- Cleanroom pressure cascades, isolator control, and environmental monitoring protect sterile product, and alarm design must balance responsiveness with documented excursion handling.
- Packaging requires line clearance, reconciliation, and serialization, with strict control of mix-ups.
- Many specifics (limits, retention periods, guidance versions, serialization rules) vary by product, market, and site, and must be confirmed with the quality unit and regulatory affairs.

**Conclusion**

PLCs in pharmaceutical and life sciences plants operate inside a quality framework where every function is justified by risk, every change is controlled, and every record must be trustworthy. Engineers who combine solid control fundamentals (batch sequencing, PID, interlocks, and alarm design) with an understanding of validation, data integrity, and sterile processing can build systems that are reliable, auditable, and inspection-ready. Good designs make the compliant action the easiest action: critical limits are enforced, parameters are protected, deviations are captured, and the evidence of control is generated as a natural by-product of operation.

**Related Topics**

- GAMP 5 lifecycle and risk-based validation, including Computer Software Assurance
- 21 CFR Part 11 and EU Annex 11 technical compliance
- Data integrity audit trail review and ALCOA+ implementation
- ISA-88 batch engine configuration and recipe lifecycle management
- Electronic batch record and MES integration
- Bioreactor control strategies and PAT integration
- Chromatography and tangential flow filtration skid control
- CIP and SIP validation and sterilization cycle development
- Clean utilities (WFI, purified water, clean steam) automation
- Cleanroom HVAC, pressure cascade, and environmental monitoring
- Isolator, RABS, and aseptic filling control
- Lyophilization control
- Serialization, aggregation, and track-and-trace
- Alarm management under ISA-18.2 for GxP systems
- Cold chain monitoring and temperature mapping
- Cell and gene therapy automation and chain of identity
- IEC 62443 cybersecurity within validated environments
- Virtual commissioning and simulation for pharmaceutical lines