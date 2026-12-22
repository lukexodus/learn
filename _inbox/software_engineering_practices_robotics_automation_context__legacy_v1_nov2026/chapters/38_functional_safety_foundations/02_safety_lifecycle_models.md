## Safety Lifecycle Models


### Overview

A **safety lifecycle** is a structured sequence of engineering, management, and assurance activities that spans a safety-related system from the first concept through operation, modification, and decommissioning. Its purpose is to make safety a planned, traceable, and verified property rather than something checked at the end of development.

Safety lifecycle models answer four questions:

- **What must be done?** Hazard analysis, requirement derivation, design, verification, validation, operation, and change control.
- **In what order and with what dependencies?** Which outputs of one phase become inputs of the next.
- **Who verifies it, and with what independence?** Where reviews, assessments, and audits occur.
- **What evidence results?** Work products that make up the safety case.

In robotics and automation, lifecycle models apply to industrial manipulators, collaborative cells, AMRs and AGVs, drones, exoskeletons, and automated production lines. These systems combine mechanical, electrical, electronic, and software elements, so the lifecycle must coordinate several engineering disciplines and often several suppliers.

**Terminology note:** Phase names, numbering, and required work products differ between IEC 61508, ISO 26262, ISO 13849-1, IEC 62061, IEC 61511, EN 50128, and DO-178C. The descriptions below capture the common structure. Consult the edition applicable to your certification path for normative wording.

### Core Terminology

| Term | Definition |
| --- | --- |
| Safety lifecycle | The sequence of phases for achieving and maintaining safety, from concept to decommissioning |
| Phase | A defined stage with entry criteria, activities, and exit criteria |
| Work product (artifact) | A documented output of an activity, for example a hazard log or test report |
| Verification | Confirmation, through objective evidence, that outputs of a phase satisfy that phase's inputs and specified requirements ("built right") |
| Validation | Confirmation that the system fulfills its intended use and reduces the real risk ("right thing built") |
| Functional safety management (FSM) | Planning, roles, competence, and procedures that govern the lifecycle |
| Safety plan | Document defining activities, responsibilities, schedule, and tailoring for a project |
| Safety case | Structured argument, supported by evidence, that the system is acceptably safe in its context |
| Confirmation measure | Review, audit, or assessment that checks the process and the work products |
| Functional safety assessment | Independent judgment of whether safety has been achieved |
| Baseline | A formally approved version of a work product set, controlled against change |
| Tailoring | Adapting the lifecycle to the project scope, with documented justification |
| Item / E/E/PE system | The system under development (ISO 26262 uses "item"; IEC 61508 uses "E/E/PE safety-related system") |
| Traceability | Bidirectional links between hazards, requirements, design, code, and tests |
| Change impact analysis | Assessment of how a change affects safety and which activities must be repeated |

### Why Lifecycles Exist

Many incidents involving safety-related systems trace to **specification and process failures**, not only to random component failure. Typical causes include incomplete hazard analysis, requirements that did not capture the operating environment, uncontrolled modifications after release, and unverified assumptions about integration. A lifecycle addresses these systematically:

- **Early hazard analysis** drives requirements, so safety is designed in.
- **Phase gates** prevent progression with incomplete or unreviewed work.
- **Verification at each level** finds defects when correction is cheapest.
- **Traceability** reveals missing, orphaned, or unverified requirements.
- **Change control** prevents safety erosion during maintenance.
- **Independence** reduces blind spots of the people who built the system.

### The Generic Safety Lifecycle

The following model captures the common shape of the IEC 61508 overall safety lifecycle, which is the basis for most sector-specific lifecycles.

```mermaid
flowchart TD
    P1["1. Concept"] --> P2["2. Overall scope definition"]
    P2 --> P3["3. Hazard and risk analysis"]
    P3 --> P4["4. Overall safety requirements"]
    P4 --> P5["5. Safety requirements allocation"]
    P5 --> P9["9. Realization of safety-related systems"]
    P9 --> P12["12. Overall installation and commissioning"]
    P12 --> P13["13. Overall safety validation"]
    P13 --> P14["14. Overall operation, maintenance and repair"]
    P14 --> P15["15. Overall modification and retrofit"]
    P15 --> P16["16. Decommissioning or disposal"]
    P15 -. "re-enter at affected phase" .-> P3
    P9 -. "realization includes hardware and software sub-lifecycles" .-> P9
```

#### Phase Summary

| Phase | Primary Purpose | Typical Work Products |
| --- | --- | --- |
| Concept | Understand the system, its environment, and its intended use | Concept description, operating context, assumptions |
| Scope definition | Determine boundaries and which hazards and sources of risk fall within the analysis | System boundary, interfaces, hazard source list |
| Hazard and risk analysis | Identify hazardous events and estimate risk | Hazard log, risk assessment, target integrity levels |
| Overall safety requirements | Specify safety functions and integrity requirements | Safety requirements specification (SRS) |
| Allocation | Distribute safety functions to technologies and subsystems | Allocation records, architecture concepts |
| Realization | Design and build hardware and software | Hardware and software designs, code, unit and integration test results |
| Installation and commissioning | Install in the target environment and bring into service | Installation records, commissioning reports |
| Validation | Demonstrate that the system meets its safety requirements in the real context | Validation plan and report |
| Operation, maintenance, repair | Keep the safety functions effective in service | Proof test records, maintenance logs, incident reports |
| Modification and retrofit | Control changes | Change requests, impact analyses, regression evidence |
| Decommissioning | Retire safely without introducing new hazards | Decommissioning plan |

**Supporting activities** run across all phases: functional safety management, verification, functional safety assessment, configuration management, change management, documentation control, and competence management.

### Common Process Models

#### The V-Model

The **V-model** pairs each development phase on the left side with a verification or validation phase on the right side. It is the dominant structure in ISO 26262, IEC 61508 Part 3 (software), EN 50128, and many machinery projects.

```mermaid
flowchart TB
    subgraph LEFT["Decomposition (specification and design)"]
        A1["Safety goals / system safety requirements"] --> A2["System architecture and technical safety requirements"]
        A2 --> A3["Hardware and software requirements"]
        A3 --> A4["Detailed design"]
        A4 --> A5["Implementation"]
    end
    subgraph RIGHT["Integration (verification and validation)"]
        B5["Unit verification"] --> B4["Integration test: components"]
        B4 --> B3["Integration test: system"]
        B3 --> B2["Safety validation at vehicle / machine level"]
    end
    A5 --> B5
    A4 -. "verified by" .-> B5
    A3 -. "verified by" .-> B4
    A2 -. "verified by" .-> B3
    A1 -. "validated by" .-> B2
```

**Strengths:**

- Clear mapping from each requirement level to a test level.
- Strong fit with traceability and audit expectations.
- Well understood by assessors and certification bodies.

**Limitations:**

- Suggests a sequential flow, which can conflict with iterative practice.
- Late discovery of problems in the right-hand side can be expensive if early assumptions were wrong.
- Not a good match by itself for learning-enabled or rapidly evolving components.

#### Waterfall

A strictly sequential model in which each phase completes before the next begins. It is simple and easy to audit. It handles requirement uncertainty poorly, so it is mostly encountered as a conceptual baseline.

#### Iterative and Incremental Models

Development proceeds in increments, each delivering part of the functionality. Safety considerations:

- Each increment must include its own hazard analysis update, verification, and impact analysis.
- Safety requirements and the architecture must be stable enough for safety-related elements to be verified.
- Safety evidence from earlier increments must be re-validated when later increments affect shared elements.

#### Spiral Model

A risk-driven, iterative model in which each loop covers objective setting, risk analysis, development, and planning. It resembles safety thinking, but it must be supplemented with the formal documentation, independence, and verification rigor demanded by safety standards.

#### Agile and Safety

Agile practices can coexist with safety lifecycles when the safety-critical aspects are explicitly controlled. Standards generally do not prohibit Agile. They require evidence, traceability, verification, and independence regardless of the practices used. Guidance exists in documents such as AAMI TIR45 (medical device software), and the SafeScrum research approach (Stålhane et al.). Considerations:

| Concern | Practice |
| --- | --- |
| Evolving requirements | Keep a stable, baselined safety requirements set. Treat changes as controlled changes with impact analysis |
| Short iterations | Include safety tasks (hazard review, verification, static analysis) in the definition of done |
| Documentation | Generate evidence continuously (traceability tools, automated reports) rather than at the end |
| Independence | Schedule independent reviews and assessments at defined milestones, not only at the end |
| Architecture | Establish and protect the safety architecture early, with sprints refining within its boundaries |
| Continuous integration | Use CI to run static analysis, unit tests, and regression tests for safety-related code at every commit |

#### Hybrid Approach

Many robotics organizations use a **V-model for the safety-related core** (safety controller, safe drive configuration, safety monitor) and **Agile for non-safety functionality** (user interface, fleet analytics, logging). The architecture enforces the boundary by isolating safety functions, so the rigorous lifecycle is applied where it matters.

### IEC 61508 Lifecycle in Detail

IEC 61508 is the generic functional safety standard for electrical, electronic, and programmable electronic (E/E/PE) systems. Its structure:

| Part | Subject |
| --- | --- |
| Part 1 | General requirements, overall safety lifecycle, functional safety management |
| Part 2 | Requirements for E/E/PE systems (hardware) |
| Part 3 | Software requirements |
| Part 4 | Definitions and abbreviations |
| Part 5 | Examples of methods for determining safety integrity levels |
| Part 6 | Guidelines on application of Parts 2 and 3 |
| Part 7 | Overview of techniques and measures |

#### Overall, Hardware, and Software Lifecycles

IEC 61508 defines three nested lifecycles:

- **Overall safety lifecycle** (Part 1): phases from concept to decommissioning.
- **E/E/PE system safety lifecycle** (Part 2): specification, design, integration, validation of the hardware system.
- **Software safety lifecycle** (Part 3): software requirements, architecture, design, module design, coding, module test, integration test, and validation.

```mermaid
flowchart TD
    S1["Software safety requirements specification"] --> S2["Software architecture design"]
    S2 --> S3["Software system design"]
    S3 --> S4["Module design"]
    S4 --> S5["Coding"]
    S5 --> T1["Module testing"]
    T1 --> T2["Software integration testing"]
    T2 --> T3["Hardware / software integration"]
    T3 --> T4["Software safety validation"]
```

#### Safety Integrity Level Influence

Required techniques and rigor depend on the **target SIL**. For example, higher SILs recommend or require more rigorous measures such as formal methods or semi-formal notations, stricter structural coverage, more independence of verification, and more diagnostic coverage. Techniques are typically presented as tables with classifications such as "not recommended", "recommended", "highly recommended" (HR), and "mandatory".

### ISO 26262 Lifecycle (Road Vehicles)

ISO 26262 adapts IEC 61508 to road vehicles with **ASIL A to D** levels. It is a reference model for many mobile robotics and autonomous vehicle programs, even outside automotive.

| Part | Subject |
| --- | --- |
| Part 2 | Management of functional safety |
| Part 3 | Concept phase (item definition, HARA, functional safety concept) |
| Part 4 | Product development at system level |
| Part 5 | Product development at hardware level |
| Part 6 | Product development at software level |
| Part 7 | Production, operation, service, decommissioning |
| Part 8 | Supporting processes (configuration, change, verification, documentation, tool qualification) |
| Part 9 | ASIL-oriented and safety-oriented analyses |
| Part 10 | Guidelines |
| Part 11 | Guidelines for semiconductors |
| Part 12 | Adaptation for motorcycles |

```mermaid
flowchart TD
    C1["Item definition"] --> C2["Hazard analysis and risk assessment (HARA)"]
    C2 --> C3["Safety goals with ASIL"]
    C3 --> C4["Functional safety concept"]
    C4 --> D1["Technical safety concept (system level)"]
    D1 --> D2["Hardware development"]
    D1 --> D3["Software development"]
    D2 --> I1["Item integration and testing"]
    D3 --> I1
    I1 --> V1["Safety validation"]
    V1 --> R1["Release for production"]
    R1 --> O1["Production, operation, service, decommissioning"]
```

#### ASIL Determination

ASIL is derived from three parameters:

- **Severity (S0 to S3):** from no injuries to life-threatening or fatal.
- **Exposure (E0 to E4):** probability of being in the operational situation.
- **Controllability (C0 to C3):** ability of the driver or other persons to avoid harm.

Combinations map to QM (quality management only) or ASIL A through D, with ASIL D being the most stringent. A concept known as **ASIL decomposition** allows a high-ASIL requirement to be implemented by sufficiently independent redundant elements with lower ASILs, subject to rules about independence.

#### Software Lifecycle in ISO 26262 Part 6

| Activity | Purpose |
| --- | --- |
| Initiation of product development at software level | Plan the process, methods, tools, and guidelines |
| Specification of software safety requirements | Derive requirements from the technical safety concept |
| Software architectural design | Define structure, interfaces, freedom from interference, and resource limits |
| Software unit design and implementation | Design and code according to the coding standard |
| Software unit verification | Reviews, static analysis, unit tests, structural coverage |
| Software integration and verification | Integrate and test interfaces and behavior |
| Testing of the embedded software | Verify against the technical safety requirements on target hardware |

### Machinery and Robotics Standards

#### ISO 13849-1 and IEC 62061

For machinery, two standards address safety-related control systems, with overlapping scope.

| Aspect | ISO 13849-1 | IEC 62061 |
| --- | --- | --- |
| Level scheme | Performance Level (PL a to e) with Categories B, 1, 2, 3, 4 | SIL claim limit (SIL 1 to 3) |
| Typical use | Machinery safety functions, widely used for robot cells | Machinery safety functions, often for complex programmable architectures |
| Lifecycle structure | Design process: hazard identification, safety function specification, PLr determination, design, verification (PL calculation), validation | Defined safety-related control system lifecycle aligned with IEC 61508 |
| Software | Requirements for safety-related application software, embedded software | Requirements aligned with IEC 61508 Part 3 concepts |

The ISO 13849-1 design process is an iterative loop:

```mermaid
flowchart TD
    A["Risk assessment: identify hazards and risk reduction by safety function"] --> B["Specify safety function and required PL (PLr)"]
    B --> C["Design and technically implement the safety function"]
    C --> D["Evaluate achieved PL: category, MTTFd, DC, CCF"]
    D --> E{"Achieved PL >= PLr?"}
    E -- "No" --> C
    E -- "Yes" --> F["Verify and validate"]
    F --> G{"All safety functions and hazards covered?"}
    G -- "No" --> A
    G -- "Yes" --> H["Documentation and release"]
```

#### Robot-Specific Standards

| Standard | Scope | Lifecycle Relevance |
| --- | --- | --- |
| ISO 10218-1 and -2 | Industrial robots and robot systems/integration | Requires risk assessment, safety functions with PL d Category 3 (or equivalent) as a typical baseline, and validation of the integrated cell |
| ISO/TS 15066 | Collaborative robot operation | Defines collaborative modes and biomechanical limits used in risk assessment |
| ISO 3691-4 | Driverless industrial trucks | Safety requirements and verification for AGVs and AMRs |
| ANSI/RIA R15.08 | Industrial mobile robots (North America) | Safety requirements for mobile robots |
| ISO 13482 | Personal care robots | Safety requirements for service robots |
| ISO 12100 | General principles of risk assessment and risk reduction | Foundation for machinery risk assessment lifecycle |

Revision status and content of these documents changes. Verify the currently valid edition and scope for your product before relying on specifics.

### Process Industry and Other Domains

| Standard | Domain | Notes |
| --- | --- | --- |
| IEC 61511 | Process industry (safety instrumented systems) | Lifecycle from analysis through operation and modification, typical in automated process plants |
| EN 50126 / 50128 / 50129 | Railway | RAMS lifecycle, software, and safety-related electronic systems |
| DO-178C / DO-254 | Airborne software and hardware | Strong emphasis on verification objectives and structural coverage |
| IEC 62304 | Medical device software | Software lifecycle with safety classes (A, B, C), relevant to surgical and rehabilitation robots |
| ISO 25119 | Agricultural and forestry machinery | Agricultural performance levels |
| UL 4600 | Autonomous products | Safety case-based approach rather than prescriptive lifecycle |
| ISO 21448 (SOTIF) | Intended functionality of road vehicle systems | Addresses hazards without component failure; complements ISO 26262 |

### Phase-by-Phase Detail

#### 1. Planning and Functional Safety Management

Before technical work, the project defines how safety will be managed.

- **Safety plan:** scope, lifecycle tailoring, activities, deliverables, responsibilities, and schedule.
- **Roles and responsibilities:** safety manager, safety engineer, independent assessor, verification lead, project manager.
- **Competence:** documented qualifications for people performing safety activities.
- **Independence:** level of separation between developers and reviewers, matched to integrity level.
- **Tool strategy:** compilers, static analyzers, test tools, and code generators with qualification or confidence arguments.
- **Configuration and change management:** baselines, branching, access control, review gates.
- **Verification and validation plan:** methods, environments, pass criteria.

#### 2. Concept and Scope

- Define the **item or system**: purpose, boundaries, interfaces, operating modes, operating environment.
- Capture **assumptions** about users, environment, and integration.
- List **foreseeable misuse**.
- Identify applicable **laws, directives, and standards** (for example, the EU Machinery Directive or its successor Machinery Regulation, and local regulations).

#### 3. Hazard and Risk Analysis

- Identify hazards through checklists, HAZOP, FMEA, FTA, STPA, and task-based analysis across all lifecycle modes.
- Estimate risk using severity, exposure, and avoidance parameters.
- Derive **safety goals** or **safety functions** with integrity targets.
- Record in a **hazard log**, a living document updated throughout the lifecycle.

#### 4. Safety Requirements

Requirements are decomposed from system level to subsystem, hardware, and software levels:

| Level | Example Requirement |
| --- | --- |
| Safety goal | "The robot shall not cause crush injury to a person in the collaborative workspace" |
| Functional safety requirement | "When a person is detected within 0.5 m, the robot shall reach a protective stop" |
| Technical safety requirement | "The safety controller shall command STO via both channels within 50 ms of a scanner field violation" |
| Software safety requirement | "The safety monitor shall treat measurements older than 20 ms as invalid and command the safe state" |

Good safety requirements are **unambiguous, testable, atomic, traceable, and consistent**. Each should state the condition, the response, the safe state, and the timing.

#### 5. Architecture and Design

- Allocate functions to subsystems, separating safety-related from non-safety-related elements.
- Select architectural patterns such as dual-channel (1oo2), diverse redundancy, watchdog supervision, or monitor-actuator structures.
- Ensure **freedom from interference** between elements of different integrity levels (memory, timing, communication).
- Define diagnostics, fault reactions, and the safe state.
- Perform safety analyses (FMEA, FTA, common cause failure analysis, dependent failure analysis).

#### 6. Implementation

- Follow a coding standard (for example MISRA C or MISRA C++, CERT, language subsets) with enforced static analysis.
- Prohibit or restrict constructs that harm analyzability: unrestricted dynamic memory, unbounded recursion, uncontrolled concurrency, undefined behavior.
- Use code review with checklists and independence appropriate to the integrity level.
- Configure safety-rated components using verified parameter sets, treated as software items.

#### 7. Verification

| Technique | Purpose |
| --- | --- |
| Reviews and inspections | Find requirement, design, and code defects |
| Static analysis | Detect rule violations, defects, and runtime error risks |
| Unit testing | Verify module behavior against design |
| Structural coverage analysis | Measure testing thoroughness (statement, branch, MC/DC depending on level) |
| Integration testing | Verify interfaces and component interaction |
| Fault injection | Verify detection and reaction to faults |
| Timing and WCET analysis | Verify that response times are met |
| Back-to-back and model-in-the-loop testing | Compare model and implementation behavior |
| Formal verification | Prove properties for selected critical components |
| Regression testing | Re-establish confidence after changes |

#### 8. Validation

Validation checks that the safety functions work **in the real system and environment** and actually reduce the identified risks.

- Functional tests of each safety function at the machine or robot level.
- Measurement of stopping times and distances at worst-case payload, speed, and wear conditions.
- Intrusion and approach tests for detection devices.
- Fault injection at system level (disconnect a channel, simulate a sensor failure).
- Misuse tests (attempted bypass, mode confusion, restart without reset).
- Environmental tests (temperature, electromagnetic interference, vibration, lighting conditions for vision).
- Review of residual risk against tolerable risk.

#### 9. Operation and Maintenance

The lifecycle continues after release.

- **Proof tests:** periodic tests that reveal dangerous undetected failures (for example brake tests, safety input tests).
- **Maintenance procedures:** with lockout/tagout and safe-access methods.
- **Incident and near-miss reporting:** feeds back into the hazard log.
- **Field monitoring:** failure rates, diagnostic trip statistics, and anomalies.
- **Training and competence** of operators and maintenance staff.
- **Security updates and patches:** controlled through change management.

#### 10. Modification and Decommissioning

- Every modification triggers a **change impact analysis** to determine affected hazards, requirements, and evidence.
- Revalidate affected safety functions, including those indirectly affected through shared resources.
- Decommissioning plans address stored energy, hazardous materials, and safe disposal.

### Traceability Across the Lifecycle

Bidirectional traceability is a central work product of a safety lifecycle.

```mermaid
flowchart LR
    H["Hazard"] --> SG["Safety goal"]
    SG --> FSR["Functional safety requirement"]
    FSR --> TSR["Technical safety requirement"]
    TSR --> SWR["Software requirement"]
    SWR --> DES["Design element"]
    DES --> CODE["Code unit"]
    CODE --> UT["Unit test"]
    SWR --> IT["Integration test"]
    TSR --> ST["System test"]
    SG --> VT["Validation test"]
```

A traceability check answers these questions automatically:

- Does every hazard lead to at least one safety goal or documented rationale?
- Does every requirement have at least one verifying test?
- Does every code unit trace to a requirement (no orphan code)?
- Which tests and evidence must be repeated when a requirement changes?

**Example:** a lightweight traceability gap checker over a requirements export. Each record lists its parent and its verifying tests.

```python
import json
from collections import defaultdict

requirements = [
    {"id": "SG-1",   "type": "safety_goal", "parents": ["H-1"], "tests": ["VT-1"]},
    {"id": "FSR-1",  "type": "fsr",         "parents": ["SG-1"], "tests": ["ST-1"]},
    {"id": "TSR-1",  "type": "tsr",         "parents": ["FSR-1"], "tests": ["ST-2", "IT-1"]},
    {"id": "SWR-1",  "type": "swr",         "parents": ["TSR-1"], "tests": ["UT-1"]},
    {"id": "SWR-2",  "type": "swr",         "parents": ["TSR-1"], "tests": []},       # gap: no test
    {"id": "SWR-3",  "type": "swr",         "parents": [],        "tests": ["UT-3"]},  # gap: orphan
]
hazards = {"H-1", "H-2"}   # H-2 has no safety goal

known_ids = {r["id"] for r in requirements} | hazards
children = defaultdict(list)
for r in requirements:
    for p in r["parents"]:
        children[p].append(r["id"])

findings = []
for r in requirements:
    if not r["parents"]:
        findings.append(f"{r['id']}: orphan requirement (no parent)")
    for p in r["parents"]:
        if p not in known_ids:
            findings.append(f"{r['id']}: unknown parent {p}")
    if not r["tests"]:
        findings.append(f"{r['id']}: no verifying test")
for h in sorted(hazards):
    if not children[h]:
        findings.append(f"{h}: hazard without derived safety goal")

print(json.dumps(findings, indent=2))
```

**Output**

```text
[
  "SWR-2: no verifying test",
  "SWR-3: orphan requirement (no parent)",
  "H-2: hazard without derived safety goal"
]
```

In practice, this logic is implemented inside requirement-management tools (for example DOORS, Polarion, Jama, codeBeamer) or via scripts over exports. The evidence must be generated and archived at each baseline.

### Verification Independence

Standards define levels of independence between the author and the reviewer, scaled to the integrity level. The names vary by standard, but the pattern is:

| Level | Meaning |
| --- | --- |
| I0 | Review by the author or no independence |
| I1 | Review by a different person in the same team |
| I2 | Review by a person from a different team or department |
| I3 | Review by a person from a different organization |

Higher integrity targets typically demand higher independence for key activities such as functional safety assessment and software verification. Exact assignments depend on the standard and edition.

### Tool Qualification

Tools can introduce or fail to detect errors. Safety standards require assessing tool impact and confidence:

| Tool Type | Risk | Example Measures |
| --- | --- | --- |
| Tools that can inject errors into the product | Compiler, code generator, linker | Validation suite, use of qualified or certified toolchain, diverse checks on output |
| Tools that can fail to detect errors | Static analyzer, test framework, coverage tool | Validation of tool behavior, cross-checking with another tool |
| Tools with no impact on safety | Text editor | No measures needed |

ISO 26262 Part 8 uses **Tool Impact (TI)** and **Tool error Detection (TD)** classes to determine a **Tool Confidence Level (TCL)**. IEC 61508 Part 3 classifies tools as T1, T2, and T3. Vendors of qualified compilers and analyzers often supply certification kits.

### Configuration and Change Management

Safety evidence is valid only for the exact configuration under which it was produced.

- **Baselines:** controlled snapshots of requirements, designs, code, tool versions, test configurations, and results.
- **Identification:** every safety-related item has a unique version identifier. Release builds are reproducible.
- **Change control:** changes proceed through request, impact analysis, approval, implementation, verification, and recording.
- **Variant management:** configurations for different product variants, payloads, or options have separate evidence or documented equivalence arguments.
- **Parameters and calibration data:** treated as safety-relevant when they affect safety functions (for example scanner field geometry, speed limits, brake test thresholds).

#### Change Impact Analysis Workflow

```mermaid
flowchart TD
    A["Change request"] --> B["Identify affected items via traceability"]
    B --> C["Assess effect on hazards, safety functions, interfaces, and timing"]
    C --> D{"Safety-relevant?"}
    D -- "No" --> E["Document rationale and apply standard change process"]
    D -- "Yes" --> F["Update hazard analysis and requirements as needed"]
    F --> G["Implement change"]
    G --> H["Repeat affected verification and validation"]
    H --> I["Independent review / assessment as required"]
    I --> J["New baseline and updated safety case"]
```

**Example:** a heuristic change-impact selector that maps a set of changed source files to the safety requirements and tests that must be re-run, using a trace map.

```python
trace_map = {
    "src/safety/monitor.cpp":  {"reqs": ["SWR-1", "SWR-2"], "tests": ["UT-1", "UT-2", "IT-1"]},
    "src/safety/watchdog.cpp": {"reqs": ["SWR-4"],          "tests": ["UT-5", "IT-2", "ST-3"]},
    "src/ui/dashboard.cpp":    {"reqs": [],                 "tests": []},  # non-safety
}

changed_files = ["src/safety/monitor.cpp", "src/ui/dashboard.cpp", "src/new_module.cpp"]

reqs, tests, unknown = set(), set(), []
for f in changed_files:
    entry = trace_map.get(f)
    if entry is None:
        unknown.append(f)          # not classified: must be reviewed manually
        continue
    reqs.update(entry["reqs"])
    tests.update(entry["tests"])

print("Requirements affected:", sorted(reqs))
print("Tests to re-run:", sorted(tests))
print("Unclassified files requiring review:", unknown)
```

**Output**

```text
Requirements affected: ['SWR-1', 'SWR-2']
Tests to re-run: ['IT-1', 'UT-1', 'UT-2']
Unclassified files requiring review: ['src/new_module.cpp']
```

Unclassified files must be classified conservatively. A file with no trace entry is not assumed to be safe.

### Gates, Reviews, and Assessment

#### Phase Gates

A phase gate is a formal checkpoint with entry and exit criteria.

| Gate | Typical Exit Criteria |
| --- | --- |
| Concept review | Item definition complete, safety plan approved |
| Hazard analysis review | Hazards, risk estimation, and safety goals reviewed and baselined |
| Requirements review | Requirements complete, consistent, testable, and traceable |
| Architecture review | Allocation, independence, diagnostics, and failure analyses accepted |
| Verification review | Verification results complete, deviations dispositioned, coverage met |
| Validation review | Validation report complete, residual risk accepted |
| Release review | Safety case complete, assessment recommendation obtained, open issues justified |

#### Confirmation Measures

| Measure | Question Answered |
| --- | --- |
| Confirmation review | Do work products comply with the standard and the safety plan? |
| Functional safety audit | Are processes being executed as planned? |
| Functional safety assessment | Is the safety actually achieved? Is the system acceptably safe for release? |

#### Safety Case and Release Argument

At release, the evidence is assembled in a **safety case** with a structure such as Goal Structuring Notation (GSN):

```mermaid
flowchart TD
    G0["Goal: System is acceptably safe for its defined operational context"]
    C0["Context: intended use, environment, assumptions, standards"]
    S0["Strategy: argue over hazards and over process compliance"]
    G1["Goal: All identified hazards are mitigated to tolerable risk"]
    G2["Goal: Development followed a process appropriate to the target integrity level"]
    G3["Goal: Safety functions work in the real context"]
    E1["Evidence: hazard log, risk assessment, residual risk acceptance"]
    E2["Evidence: safety plan, audits, assessment report, verification records"]
    E3["Evidence: validation report, fault injection results, timing measurements"]
    G0 --> C0
    G0 --> S0
    S0 --> G1
    S0 --> G2
    S0 --> G3
    G1 --> E1
    G2 --> E2
    G3 --> E3
```

### Lifecycle for Autonomous and Learning-Enabled Robots

Classical lifecycles assume a specification that is complete enough to verify against. Autonomous robots strain that assumption.

| Challenge | Lifecycle Adaptation |
| --- | --- |
| Incomplete operational design domain (ODD) | Define the ODD explicitly. Monitor for ODD exit and trigger a minimal-risk condition |
| Hazards without component failures (insufficient perception or planning) | Add SOTIF-style analysis of triggering conditions, performance limits, and unknown unsafe scenarios |
| Learned components with statistical behavior | Use data lifecycle activities (data specification, collection, labeling, curation, split management), performance targets with confidence bounds, and runtime monitors |
| Continuous learning or frequent updates | Treat each model release as a change with impact analysis, regression evidence, and shadow-mode or staged rollout. Avoid uncontrolled online learning in safety-related functions |
| Simulation-based testing | Qualify the simulator and scenario coverage. Link simulation evidence to the validity of its models |
| Large scenario space | Use scenario-based testing, coverage metrics over the ODD, and field-data feedback loops |

A common architectural response is the **safety monitor pattern**: a small, high-integrity supervisor with a verifiable specification constrains the outputs of a complex, lower-integrity planner. The safety lifecycle rigor concentrates on the monitor, the interfaces, and the freedom-from-interference argument.

Emerging guidance for these systems includes ISO/IEC TR 5469 (functional safety and AI systems), ISO/PAS 8800 (road vehicles, safety and AI), UL 4600, and ISO 21448. These are recent and evolving, so verify the current status before use [Inference: exact scope and maturity vary by document and edition].

### Safety and Security Co-Lifecycle

Security weaknesses can defeat safety functions, for example through an unauthorized parameter change or a spoofed command. Lifecycles should coordinate:

- **Threat analysis and risk assessment (TARA)** alongside HARA.
- **Security requirements** that protect safety functions (authentication of configuration changes, integrity of firmware, protection of safety communication).
- **Shared change control**: patches and updates assessed for both security and safety effects.
- **Standards:** IEC 62443 (industrial automation security) and ISO/SAE 21434 (road vehicle cybersecurity). IEC TR 63069 addresses the interplay between safety and security in industrial automation.

### Tailoring the Lifecycle

Not every project needs every activity at the same depth. Tailoring adapts the lifecycle based on:

- Integrity level (higher level means more measures).
- Novelty (new design versus reuse).
- Complexity (number of safety functions, programmable elements).
- Supplier involvement (supplier-provided components with their own evidence).

Tailoring must be **documented and justified** in the safety plan and agreed with the assessor. Deviations without justification are findings.

#### Reuse and Proven-in-Use Arguments

| Approach | Description | Cautions |
| --- | --- | --- |
| Certified or qualified component | Use of components with safety manuals and certificates | Integration, configuration, and assumptions of use remain the integrator's responsibility |
| Safety Element out of Context (SEooC) | Element developed without a specific product context, with documented assumptions | Assumptions must be validated against the actual use |
| Proven in use | Statistical evidence from operating history | Requires adequate operating hours, unchanged configuration, and relevant use conditions |
| Open source software | Use with additional analysis and verification | Documentation and process evidence are often incomplete, which must be compensated [Inference: effort varies widely by component] |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating the lifecycle as end-of-project paperwork | Findings late in development, costly rework | Produce evidence continuously and integrate safety tasks into daily workflow |
| Incomplete hazard analysis | Missing safety requirements | Use multiple techniques, cover all modes and misuse, review with diverse experts |
| Ambiguous or untestable requirements | Cannot verify, disputes at assessment | Use templates, review criteria, and test-first thinking for requirements |
| Broken traceability | Orphan code, untested requirements | Automate gap checks in CI |
| Safety and non-safety software mixed without isolation | Entire code base inherits the highest rigor, or interference goes unnoticed | Partition by processor, memory protection, or time partitioning, with analysis |
| Unqualified tools | Hidden tool-induced defects | Apply tool classification and qualification |
| Changes without impact analysis | Safety erosion over time | Enforce change control and trace-based regression selection |
| Validation only in the lab | Failures in the real environment | Validate in real conditions, including worst-case payloads, wear, and misuse |
| Lack of independence | Blind spots persist | Schedule independent reviews and assessment with agreed independence level |
| Ignoring operation and maintenance phases | Proof tests skipped, field issues not fed back | Define maintenance procedures, proof test intervals, and incident feedback |
| Treating supplier components as black boxes | Unknown assumptions violated | Obtain safety manuals, verify assumptions of use, and manage via interface agreements |
| Over-reliance on certification | Integrator gaps remain | Perform system-level analysis and validation regardless of component certificates |
| Retrofitting Agile without baselines | Evidence invalid for the released configuration | Baseline safety work products at each release |

### Practical Checklist

1. Write a safety plan that defines the lifecycle, tailoring, roles, independence, tools, and schedule.
2. Select the applicable standards and confirm the current editions and scope.
3. Define the item or system boundary, operating context, and foreseeable misuse.
4. Run hazard analysis and risk assessment. Record results in a living hazard log.
5. Derive safety goals and functions with integrity targets, safe states, and timing.
6. Decompose requirements to hardware and software with unique IDs and acceptance criteria.
7. Design a safety architecture with separation, diagnostics, and fault reactions. Analyze it with FMEA, FTA, and dependent failure analysis.
8. Implement under a coding standard with static analysis and review.
9. Verify at each level with reviews, tests, coverage, fault injection, and timing analysis.
10. Validate in the real environment, including worst-case and misuse scenarios.
11. Maintain bidirectional traceability and run automated gap checks.
12. Control configuration and changes with baselines and impact analysis.
13. Hold phase gates and obtain independent confirmation measures.
14. Assemble the safety case and justify residual risk.
15. Plan operation, proof tests, incident feedback, and decommissioning, and keep the safety case current.

**Key Points**

- A safety lifecycle is a planned structure of phases, work products, verification, and assessment that makes safety a traceable engineering property from concept through decommissioning.
- IEC 61508 provides the generic overall, hardware, and software lifecycles. ISO 26262, IEC 61511, EN 50128, ISO 13849-1, IEC 62061, and others adapt these ideas to specific domains.
- The V-model is the dominant structure because it pairs each specification level with a verification or validation level. Iterative and Agile practices can be used if baselines, impact analysis, traceability, and independence are maintained.
- Verification asks whether the system was built right, and validation asks whether the right system was built and the real risk reduced.
- Traceability from hazard to safety goal to requirement to design to code to test is the backbone of lifecycle evidence, and gaps can be detected automatically.
- Rigor scales with integrity level (SIL, PL, ASIL), covering techniques, coverage, independence, and tool confidence.
- Configuration and change management keep evidence valid. Every change needs impact analysis and re-verification of affected items.
- The lifecycle does not end at release. Proof tests, maintenance, incident feedback, security updates, and modifications continue it.
- Autonomous and learning-enabled robots require lifecycle extensions: ODD definition, SOTIF-style analysis, data lifecycle control, runtime monitors, and controlled model updates.
- Standard clauses, numeric tables, and level names vary by domain and edition, so treat the content here as a structural reference and confirm against the normative documents.

**Conclusion**

Safety lifecycle models give functional safety work its structure. They sequence hazard analysis, requirement derivation, architecture, implementation, verification, validation, operation, and change control, and they tie these together with traceability, independence, and a safety case. For robotics and automation, the practical task is to select the applicable standards, tailor a lifecycle to the integrity level and product, isolate the safety-related core, automate evidence generation, and maintain discipline through the full operational life of the system.

**Related Topics**

- Hazard Analysis and Risk Assessment (HARA) methods
- Safety Integrity Levels, Performance Levels, and ASIL allocation
- Functional safety management and competence
- Safety requirements engineering and traceability tooling
- Safety architectures, redundancy, and freedom from interference
- Verification techniques: static analysis, coverage, fault injection, and WCET
- Tool qualification and confidence levels
- Safety cases and Goal Structuring Notation
- Agile and DevOps for safety-related software
- Safety of the Intended Functionality (SOTIF) and machine learning safety
- Safety and security co-engineering (IEC 62443, ISO/SAE 21434)
- Change management and field monitoring for deployed safety-related systems