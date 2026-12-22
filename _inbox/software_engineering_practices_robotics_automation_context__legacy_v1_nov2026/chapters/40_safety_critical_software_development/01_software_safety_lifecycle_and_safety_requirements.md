## Software Safety Lifecycle and Safety Requirements


### Purpose and Scope

Software in robotic and automated systems (industrial robot controllers, safety PLC programs, autonomous mobile robot (AMR) safety monitors, surgical robot control software) can contribute directly to hazardous events when it fails or behaves unexpectedly. A **software safety lifecycle** is the planned, documented sequence of activities through which safety-related software is specified, designed, implemented, verified, validated, released, operated and modified, so that the residual risk it contributes is acceptable and the evidence can be assessed by an independent party.

A **safety requirement** is a verifiable statement of what the software must do (or must never do) to reduce a hazard-related risk to an acceptable level. Safety requirements are the backbone of the lifecycle: every later activity either implements them, verifies them or demonstrates they remain valid.

This reference covers:

- The lifecycle models in the main standards and how they relate.
- How hazards become system safety requirements, and then software safety requirements.
- How to write, structure, allocate, trace and verify safety requirements.
- Software architecture, implementation, verification and change management activities that follow from the requirements.
- Practical automation of requirements quality checks and traceability.

> Standard editions, clause numbering, integrity-level tables and regulatory deadlines change over time, and behavior and obligations vary by jurisdiction, product and assessor. The content below is a technical orientation. Always confirm normative details against the current editions of the applicable standards and with the chosen certification body.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Hazard** | A potential source of harm (for example, uncontrolled robot arm motion while a person is in the cell). |
| **Hazardous event** | A situation in which a hazard leads to harm if not mitigated. |
| **Risk** | Combination of the probability (or frequency) of harm and its severity. |
| **Safety function** | A function whose failure can increase risk, or which reduces risk (for example "safe torque off when the light curtain is interrupted"). |
| **Safe state** | A system state in which the hazard is not present or is controlled (for example drives de-energized and brakes applied). |
| **Safety goal / top-level safety requirement** | A system-level requirement derived from hazard analysis that must be satisfied to avoid unacceptable risk. |
| **Software safety requirement (SSR)** | A requirement allocated to software that implements or supports a safety function. |
| **Integrity level** | A classification of the rigor required: SIL 1 to 4 (IEC 61508, IEC 62061), PL a to e (ISO 13849-1), ASIL A to D (ISO 26262), software safety classes A to C (IEC 62304), DAL A to E (DO-178C). |
| **Systematic failure** | A failure caused deterministically by a fault in specification, design, implementation or operation (all software faults are systematic). |
| **Random hardware failure** | A failure occurring at a random time due to degradation mechanisms (applies to hardware, not software). |
| **Safe failure / fault reaction time** | The time allowed between fault occurrence and reaching the safe state. |
| **Fault tolerance time interval (FTTI)** | The time span in which a fault can be present before a hazardous event occurs (ISO 26262 term, used conceptually elsewhere). |
| **Freedom from interference** | Absence of cascading failures from non-safety (or lower-integrity) software into higher-integrity software. |
| **Traceability** | Documented, bidirectional links between artifacts, such as hazard to requirement to design to code to test. |
| **Verification** | Confirmation that an artifact meets the specification given as input to its development phase ("built right"). |
| **Validation** | Confirmation that the product meets the intended use and the safety goals in its operating context ("right thing built"). |
| **Safety case** | A structured argument, supported by evidence, that the system is acceptably safe for its context. |
| **Safety manual** | Document describing assumptions, constraints and integration rules for a reusable safety element. |

---

### Why a Lifecycle? The Systematic Failure Problem

Hardware reliability can be modeled with failure rates. Software does not wear out, so its failures are **systematic**: they arise from mistakes made during development. Probabilistic quantification of software failure is generally not considered credible at high integrity levels, so standards instead demand **process rigor** scaled to the integrity level. The lifecycle is the mechanism by which that rigor is planned, performed and evidenced.

The principle can be summarized as:

$$\text{Residual systematic risk} \propto \text{(faults introduced)} \times \text{(faults not removed)}$$

Lifecycle techniques therefore fall into two groups: **fault avoidance** (good requirements, restrictive languages, modular design, reviews) and **fault removal / control** (verification, testing, diagnostics, safe-state reaction at runtime).

---

### Lifecycle Models in the Main Standards

| Domain | Standard | Lifecycle framing | Integrity scale |
| --- | --- | --- | --- |
| Generic | IEC 61508-3 | Overall safety lifecycle (system level) and software safety lifecycle (V-model) | SIL 1 to 4 |
| Machinery | ISO 13849-1 (software in clause 4.6), IEC 62061 | Simplified V-model for safety-related application software | PL a to e, SIL 1 to 3 |
| Robots | ISO 10218-1/-2 | Refer to ISO 13849-1 and IEC 62061 for safety-related control systems | PL d typical for many safety functions (see standard text) |
| Automotive | ISO 26262-6 | Software development at the product level on a V-model | ASIL A to D |
| Medical | IEC 62304 | Software development process plus risk management (ISO 14971) | Class A to C |
| Aviation | DO-178C | Software planning, development, verification, configuration management, quality assurance | DAL A to E |
| Process industry | IEC 61511 | Safety instrumented system lifecycle | SIL 1 to 3 |
| Rail | EN 50128 / EN 50716 | Software lifecycle with independent verification and validation | SIL 0 to 4 |

For robotics and automation work, IEC 61508-3 is the common root. ISO 13849-1 and IEC 62061 specialize it for machinery. Medical robots add IEC 62304, and autonomous mobile products may additionally reference ISO 26262 concepts or UL 4600 for safety cases.

---

### The Software Safety Lifecycle (V-Model)

```mermaid
flowchart TD
    A["Safety planning: safety plan, roles, competence, tool strategy"] --> B["Hazard analysis and risk assessment"]
    B --> C["System safety requirements and safety goals"]
    C --> D["Allocation to hardware, software, procedures"]
    D --> E["Software safety requirements specification"]
    E --> F["Software architecture and design"]
    F --> G["Module design and implementation"]
    G --> H["Unit verification"]
    H --> I["Software integration and integration testing"]
    I --> J["Software safety validation against requirements"]
    J --> K["System integration and validation against safety goals"]
    K --> L["Release, installation, commissioning"]
    L --> M["Operation, maintenance, modification, decommissioning"]
    M -->|"change request"| N["Impact analysis"]
    N --> E
    E -.->|"verified by"| J
    F -.->|"verified by"| I
    G -.->|"verified by"| H
    C -.->|"validated by"| K
```

#### Lifecycle Phases and Typical Outputs

| Phase | Activities | Typical outputs |
| --- | --- | --- |
| **1. Safety planning** | Define lifecycle tailoring, roles, independence, competence, tools, coding standard, documentation plan | Safety plan, verification and validation plan, configuration management plan, tool plan |
| **2. Hazard analysis and risk assessment** | Identify hazards, estimate risk, determine required integrity | Hazard log, risk assessment report, required SIL / PL |
| **3. System safety requirements** | Define safety functions, safe states, response times, diagnostic needs | System safety requirements specification |
| **4. Allocation** | Decide which requirements are met by software, hardware, procedures | Allocation matrix, system architecture |
| **5. Software safety requirements specification** | Refine allocated requirements into verifiable software requirements | Software safety requirements specification (SSRS) |
| **6. Architecture and design** | Partitioning, interfaces, diagnostics, safe state handling, freedom from interference | Software architecture description, interface specification, FMEA at software level |
| **7. Implementation** | Coding against a restricted language subset | Source code, coding standard compliance records |
| **8. Verification** | Reviews, static analysis, unit and integration tests, coverage | Review records, static analysis reports, test reports |
| **9. Validation** | Demonstrate software meets safety requirements in target environment; system validation against safety goals | Validation plan and report, fault injection results |
| **10. Release** | Baseline, release notes, safety manual, known anomalies | Release record, configuration item list |
| **11. Operation and modification** | Field monitoring, change control, impact analysis, regression | Change records, delta verification evidence |

#### Lifecycle Tailoring

The lifecycle is tailored to the project (agile, iterative or model-based development is possible) as long as the required activities, evidence and independence are retained. Typical tailoring decisions include:

- **Incremental development:** each increment performs the relevant V-model activities for its scope, and a release baseline collects the evidence.
- **Agile practices:** short iterations are compatible with safety lifecycles when requirements, traceability, verification and change control stay rigorous. Safety-critical parts commonly use stricter gates than non-safety parts.
- **Model-based development:** if code is generated from models, the models, the generator and the generated code are all in scope for verification or tool confidence arguments.
- **Mixed-criticality systems:** a single product can contain safety-rated and non-safety partitions with separate lifecycle rigor, provided freedom from interference is demonstrated.

---

### From Hazards to Software Safety Requirements

The traceability chain from hazard to software requirement is the most important structure in the lifecycle.

```mermaid
flowchart LR
    H["Hazard H-01: unexpected arm motion with person in cell"] --> HE["Hazardous event: person struck at speed above safe limit"]
    HE --> R["Risk estimate: severity S, exposure F, avoidance P"]
    R --> SG["Safety goal SG-01: prevent motion above limit when person detected"]
    SG --> SF["Safety function SF-01: safely limited speed and protective stop"]
    SF --> SSR1["SSR-001: stop command within 100 ms of zone violation"]
    SF --> SSR2["SSR-002: reject speed setpoints above safety limit"]
    SF --> SSR3["SSR-003: enter safe state on loss of scanner heartbeat"]
    SSR1 --> D["Design elements"]
    SSR2 --> D
    SSR3 --> D
    D --> C["Code"]
    C --> T["Tests and analyses"]
```

#### Step 1: Hazard Identification

Techniques commonly used for software-intensive robotic systems:

| Technique | Use |
| --- | --- |
| **HAZOP** (Hazard and Operability study) | Apply guide words (no, more, less, late, early, wrong) to functions and data flows. |
| **FMEA / SW-FMEA** | Examine failure modes of components or software functions and their effects. |
| **FTA** (Fault Tree Analysis) | Top-down analysis of combinations of causes leading to a hazardous event. |
| **STPA** (System-Theoretic Process Analysis) | Control-structure based analysis that handles unsafe control actions and software-intensive interactions. |
| **HARA** (Hazard Analysis and Risk Assessment) | Automotive-style assessment assigning ASIL from severity, exposure and controllability. |
| **Task-based hazard identification (ISO 12100)** | Examine each lifecycle phase and task (setup, teaching, production, cleaning, maintenance). |

Robotics-specific hazard sources worth considering explicitly: unexpected restart, loss of localization, sensor occlusion, communication delay or loss, stale data, wrong coordinate frames or units, payload mismatch, tool changes, mode switching (manual, teach, automatic), collaborative contact, software update interruptions and time synchronization faults.

#### Step 2: Risk Assessment and Integrity Level Determination

For machinery, ISO 12100 defines the iterative risk assessment and reduction process. The required integrity of a safety function is derived with a method appropriate for the standard in use:

- **ISO 13849-1:** risk graph (severity S, frequency F, possibility of avoidance P) yields required PL ($PL_r$).
- **IEC 62061:** severity, frequency, probability, avoidance combined to yield required SIL.
- **IEC 61508:** several permitted methods (risk graph, LOPA, calibrated matrices) yield required SIL.
- **ISO 26262:** HARA yields ASIL via severity, exposure and controllability classes.
- **IEC 62304:** software safety class derived from the possible severity of harm and risk control measures.

The integrity level determines the techniques and measures the software lifecycle must apply.

#### Step 3: System Safety Requirements

A system safety requirement states a safety function with its performance attributes. At minimum:

- the **triggering condition** (what is detected or commanded),
- the **required reaction** (what the system must do),
- the **safe state** to reach,
- the **time budget** (detection plus processing plus actuation),
- the **integrity target** (SIL / PL / ASIL),
- the **operating modes** in which it applies.

#### Step 4: Allocation and Derivation

Each system safety requirement is allocated to hardware, software, operating procedures, or combinations. The software share is then **derived** into software safety requirements. Derivation can produce additional requirements that were not visible at system level (for example diagnostic requirements, plausibility checks and timing constraints). Derived requirements are fed back to the system level for review, because they can change the hardware design or hazard analysis.

---

### Categories of Software Safety Requirements

| Category | Description | Example |
| --- | --- | --- |
| **Functional safety** | Implements the safety function itself | "When the zone-violation input is asserted, the software shall command Safe Torque Off." |
| **Safe state and fault reaction** | Defines safe states and reactions to detected faults | "On detection of a CRC error in the safety bus, the software shall transition to the safe state within 20 ms." |
| **Diagnostic** | Detects hardware or software faults | "The software shall verify the integrity of safety parameters in flash using a CRC at startup and every 10 minutes." |
| **Timing** | Bounds latency, jitter, watchdog periods | "The safety task shall complete within 5 ms in every 10 ms cycle." |
| **Data integrity and range** | Validates data and enforces limits | "Joint speed setpoints exceeding the configured limit shall be rejected and the previous valid setpoint held or the safe state entered." |
| **Interface and communication** | Specifies safety protocols and handshake behavior | "Safety messages shall carry a sequence counter and CRC and be rejected after a timeout of 3 consecutive missed cycles." |
| **Initialization and mode management** | Governs startup, mode transitions, restart | "After power-up, outputs shall remain in the safe state until all self-tests pass and an explicit operator acknowledgement is received." |
| **Configuration and parameter** | Protects safety parameters | "Safety parameters shall be protected by a password and a checksum, and changes shall require a validation step." |
| **Non-interference / partitioning** | Prevents faults crossing criticality boundaries | "Non-safety tasks shall not be able to write to safety memory regions or preempt the safety task." |
| **Security-related safety requirements** | Protects safety functions against tampering | "Firmware updates to the safety partition shall be cryptographically signed and verified before activation." |
| **Operational constraints** | Assumptions the user or integrator must meet | "The safety function assumes the scanner is mounted per the installation manual." |

---

### Characteristics of Good Safety Requirements

Each safety requirement should be:

| Property | Meaning |
| --- | --- |
| **Unambiguous** | Has a single interpretation. |
| **Atomic** | States one verifiable need (one "shall"). |
| **Testable / verifiable** | Can be verified by test, analysis, inspection or demonstration with clear acceptance criteria. |
| **Complete** | Covers conditions, modes, ranges, timing and fault behavior. |
| **Consistent** | Does not conflict with other requirements. |
| **Feasible** | Can be implemented within the platform's constraints. |
| **Traceable** | Has a unique ID, a parent (hazard or system requirement) and children (design, code, tests). |
| **Implementation-independent** | States what, not how (unless a design constraint is intentionally imposed). |
| **Quantified** | Uses numeric limits with units and tolerances instead of "fast" or "safe". |
| **Marked with integrity level** | Carries the SIL / PL / ASIL / class that drives process rigor. |

#### Phrasing Conventions

- Use **shall** for mandatory requirements, **should** for recommendations, **may** for permissions, and **will** for statements of fact or intent. Define these terms in the specification.
- Use a controlled sentence pattern such as EARS (Easy Approach to Requirements Syntax):

| EARS pattern | Template |
| --- | --- |
| Ubiquitous | The `<system>` shall `<response>`. |
| Event-driven | When `<trigger>`, the `<system>` shall `<response>`. |
| State-driven | While `<state>`, the `<system>` shall `<response>`. |
| Unwanted behavior | If `<condition>`, then the `<system>` shall `<response>`. |
| Optional feature | Where `<feature>` is included, the `<system>` shall `<response>`. |
| Complex | Combinations of the above. |

#### Weak vs Strong Examples

| Weak (do not use) | Problem | Strong |
| --- | --- | --- |
| "The robot shall stop quickly when a human is detected." | "Quickly" and "detected" undefined, no safe state | "When the protective-field input is asserted for at least 2 consecutive 5 ms cycles, the controller shall command Stop Category 1 and assert Safe Torque Off within 100 ms of the first assertion." |
| "The software shall handle sensor failures." | Not testable, unspecified reaction | "If the safety scanner heartbeat is not received for 30 ms, the software shall enter the safe state and latch a fault that requires operator reset." |
| "Speed shall be limited to a safe value." | "Safe value" undefined | "In collaborative mode, the software shall limit TCP speed to the configured limit, which shall not exceed 250 mm/s unless the risk assessment for the application justifies a different value." |
| "The software shall be reliable." | Not a verifiable requirement | Replace by specific diagnostic, timing and fault-reaction requirements. |

#### Negative (Safety Invariant) Requirements

Many safety properties are expressed as things that must **never** happen:

- "The software shall never energize the drive output while the safety door input is open."
- "The software shall never use a speed setpoint older than 20 ms."

Negative requirements need verification by analysis, formal methods or exhaustive scenario testing, because tests alone cannot prove absence.

---

### Requirement Attributes and Metadata

Each safety requirement in a requirements management tool or repository should carry structured attributes.

| Attribute | Purpose |
| --- | --- |
| ID | Unique, stable identifier (for example `SSR-0012`). |
| Title and text | Short label and the normative statement. |
| Rationale | Why the requirement exists (hazard reference). |
| Parent(s) | Hazard, safety goal or system requirement it derives from. |
| Integrity level | SIL / PL / ASIL / class. |
| Safety function ID | Which safety function it belongs to. |
| Operating modes | Modes in which it applies. |
| Verification method | Test, analysis, inspection, demonstration, formal proof. |
| Verification level | Unit, integration, system. |
| Status | Draft, reviewed, approved, implemented, verified, obsolete. |
| Owner and reviewers | Accountability and independence record. |
| Version and change history | Auditable evolution. |
| Assumptions / external dependencies | Conditions for validity. |

---

### Software Architecture Considerations Driven by Safety Requirements

Requirements shape the architecture. Common safety-driven design patterns for robotic software:

| Pattern | Idea | Typical use |
| --- | --- | --- |
| **Safety kernel / monitor** | A small, simple, verified component supervises and can override a complex one. | Safety monitor bounding speed commands from a motion planner. |
| **Partitioning (spatial and temporal)** | Memory protection and fixed scheduling prevent interference. | Safety task isolated from perception and UI tasks. |
| **Dual-channel redundancy with comparison** | Two independent channels compute the function, and a mismatch triggers the safe state. | Safety PLC dual processors. |
| **Diverse redundancy** | Channels use different hardware or software implementations to reduce common cause faults. | Two independently developed implementations of the speed check. |
| **Watchdog and program flow monitoring** | External or internal timers verify liveness and correct execution order. | Safety controller supervising the main control loop. |
| **Black channel communication** | Safety protocol layer detects errors in any underlying transport. | PROFIsafe, CIP Safety, FSoE over standard fieldbuses. |
| **Safe state by de-energization** | Default to a state achieved by removing energy. | STO, brake application on power loss. |
| **Fail-operational degradation** | Reduced but safe capability instead of immediate stop (requires stronger evidence). | Limp-home navigation of an AMR at reduced speed. |
| **Defensive programming** | Input validation, bounds checks, assertion handling with defined reaction. | All safety code paths. |
| **Static memory allocation** | No dynamic allocation after initialization to avoid fragmentation and timing variability. | Safety partitions on an RTOS. |
| **Monitored ML pattern** | A simple verified runtime monitor checks bounds on outputs of an ML component. | Learned perception or planning inside a restricted envelope. |

```mermaid
flowchart LR
    subgraph NS["Non-safety partition"]
        P["Perception and planning stack"]
        UI["User interface and cloud connectivity"]
    end
    subgraph S["Safety partition (certified boundary)"]
        M["Safety monitor: speed, zone, limits"]
        D["Diagnostics and watchdog"]
        STO["Safe torque off logic"]
    end
    SENS["Safety scanner and E-stop inputs"] --> M
    P -->|"motion request via validated interface"| M
    UI -.->|"no direct access"| M
    M --> STO
    D --> STO
    STO --> DRV["Drives and brakes"]
```

The interface from the non-safety side into the safety partition should be narrow, validated (range, rate, freshness, authentication where applicable) and treated as untrusted input.

---

### Implementation Constraints Linked to Requirements

| Area | Typical practice |
| --- | --- |
| **Language subset** | MISRA C / MISRA C++, CERT C, or a project-defined subset; Ada SPARK; restricted Rust subsets with justified `unsafe` use. [Inference] Rust is increasingly considered for safety-related work, but toolchain qualification and standard-specific acceptance vary and should be agreed with the assessor. |
| **No undefined behavior** | Avoid reliance on unspecified, implementation-defined or undefined behavior. |
| **Memory** | Static allocation, bounded stacks, stack usage analysis, memory protection unit (MPU) configuration. |
| **Concurrency** | Fixed-priority scheduling with analyzable worst case execution time (WCET), restricted use of shared state. |
| **Numerical safety** | Defined units, explicit range checks, fixed-point or carefully bounded floating-point, handling of NaN and infinity. |
| **Error handling** | Every error path leads to a defined reaction (retry, degrade or safe state). |
| **Compiler and toolchain** | Fixed versions, documented options, qualification or confidence argument. |
| **Defensive checks** | Preconditions and invariants verified at runtime where cost allows. |

---

### Verification Activities Mapped to Requirements

Every safety requirement needs a stated verification method and evidence.

| Method | Description | Typical evidence |
| --- | --- | --- |
| **Review / inspection** | Structured examination of requirements, design and code by qualified, ideally independent, reviewers | Review checklists and minutes |
| **Static analysis** | Automated detection of rule violations, run-time errors, data flow issues | Tool reports and dispositions |
| **Unit testing** | Requirements-based tests of modules, including boundary values and error paths | Test cases, results, coverage |
| **Integration testing** | Verifies interfaces and interactions between components | Test results |
| **Structural coverage analysis** | Measures how much code the requirements-based tests exercised | Coverage reports; gaps analyzed and justified or covered by added tests |
| **Fault injection** | Deliberate faults to demonstrate detection and safe state reaction | Injection logs, reaction times |
| **Back-to-back testing** | Compare model and generated code behavior | Comparison reports |
| **Timing analysis** | WCET analysis, schedulability analysis, end-to-end latency measurement | Analysis reports |
| **Formal verification** | Mathematical proof of properties (model checking, deductive proof, abstract interpretation) | Proof artifacts and assumptions |
| **Hardware-in-the-loop (HIL) / simulation** | Test against simulated plant and sensors | Scenario results, simulator validity argument |
| **Validation testing** | End-to-end tests in representative environments, including test pieces and dummies | Validation report |

#### Structural Coverage Guidance

Standards link coverage criteria to integrity levels. The following is a **general orientation only**. The normative tables of the applicable standard decide.

| Integrity | Commonly expected structural coverage (general orientation) |
| --- | --- |
| Lower (for example SIL 1/2, ASIL A/B, PL b/c) | Statement or branch coverage |
| Higher (for example SIL 3/4, ASIL C/D, DAL A) | Branch coverage and often MC/DC (Modified Condition/Decision Coverage) |

Coverage shortfalls are investigated: they reveal missing requirements, missing tests, dead code or unintended functionality, and each is resolved or justified.

#### Verification Independence

Higher integrity levels demand independence of reviewers and testers from the developers (independent person, independent team, or independent organization). The plan specifies independence requirements per activity.

---

### Worked Example 1: Deriving Software Safety Requirements for a Cobot Speed Limit

**Example**

A collaborative robot arm works next to humans. The risk assessment identifies the hazard of contact at excessive speed.

| Item | Content |
| --- | --- |
| Hazard H-03 | Arm tool center point (TCP) moves faster than the validated limit near a person, causing impact injury. |
| Safety goal SG-03 | The TCP speed shall not exceed the limit determined by the risk assessment while collaborative mode is active. |
| Required integrity | PL d (from risk graph, example for this scenario) |
| Safety function SF-03 | Safely limited speed (SLS). |
| System requirement SYS-031 | In collaborative mode, SLS shall limit TCP speed to $v_{max}$ and trigger a protective stop on violation within the specified response time. |

Allocation: speed measurement from redundant encoders (hardware), speed limit evaluation (software on the safety controller), brake and STO activation (hardware).

Derived software safety requirements:

| ID | Requirement | Verification |
| --- | --- | --- |
| SSR-0301 | While the mode input equals COLLABORATIVE, the software shall compute TCP speed from both encoder channels every 4 ms. | Unit test, timing analysis |
| SSR-0302 | If the TCP speed computed from either channel exceeds $v_{max}$ for 2 consecutive cycles, the software shall command Stop Category 1. | Unit test, fault injection |
| SSR-0303 | If the two encoder channel speeds differ by more than a configured tolerance for 3 consecutive cycles, the software shall command Stop Category 1 and latch an encoder-mismatch fault. | Fault injection |
| SSR-0304 | The software shall reject any $v_{max}$ configuration value outside the range 0 to 250 mm/s and keep the previous validated value, or enter the safe state if none exists. | Boundary-value test |
| SSR-0305 | The end-to-end time from speed violation to STO assertion shall not exceed 100 ms. | Timing measurement, WCET analysis |
| SSR-0306 | The software shall verify the CRC of safety parameters at startup and every 10 minutes, and enter the safe state on mismatch. | Fault injection |
| SSR-0307 | The software shall not release the latched fault until an authorized operator reset is received and both channels indicate speed below $v_{max}$. | Test, review |

The time budget can be checked arithmetically. With a 4 ms sampling cycle, 2-cycle confirmation, safety task WCET of 3 ms, and 20 ms combined STO and brake actuation latency from the manufacturer's data:

$$t_{reaction} = t_{detect} + t_{confirm} + t_{compute} + t_{actuate} = 4 + 8 + 3 + 20 = 35\ \text{ms}$$

Here $t_{detect}$ is one sampling period (4 ms), $t_{confirm}$ is the extra cycle for the 2-cycle rule (4 ms, plus the first violating cycle counted in detection, giving 8 ms in a conservative reading), $t_{compute}$ is the WCET and $t_{actuate}$ is the actuation latency. The result of 35 ms is below the 100 ms requirement, leaving a documented margin. The exact accounting of detection and confirmation cycles should follow the project's timing model.

**Output**

Deliverables of this lifecycle slice: hazard log entry H-03, safety goal SG-03, system requirement SYS-031, software requirements SSR-0301 to SSR-0307 with integrity PL d, traceability links to design elements, test cases, timing analysis and fault injection results.

---

### Worked Example 2: Automated Requirements Quality and Traceability Checker

Many findings in assessments originate from weak requirement text and broken traceability. The script below demonstrates lightweight, automated checks suitable for a continuous integration job.

**Example**

`requirements.csv`:

```csv
id,text,integrity,parent,verification
SSR-0301,"While the mode input equals COLLABORATIVE, the software shall compute TCP speed from both encoder channels every 4 ms.",PLd,SYS-031,test
SSR-0302,"The software shall stop quickly when speed is too high.",PLd,SYS-031,
SSR-0303,"If the encoder channels differ by more than 5 mm/s for 3 consecutive cycles, the software shall command Stop Category 1 and shall latch a fault.",PLd,,test
SSR-0304,"The software should be robust.",PLd,SYS-031,review
```

`req_lint.py`:

```python
#!/usr/bin/env python3
"""Lightweight lint for safety requirement quality attributes."""
import csv
import re
import sys

VAGUE_TERMS = [
    "quickly", "fast", "slow", "safe", "safely", "robust", "reliable",
    "appropriate", "adequate", "user-friendly", "as soon as possible",
    "etc", "and/or", "sufficient", "normal", "reasonable",
]
SAFETY_LEVELS = {"SIL1", "SIL2", "SIL3", "SIL4", "PLc", "PLd", "PLe",
                 "ASILA", "ASILB", "ASILC", "ASILD"}
NUMBER_WITH_UNIT = re.compile(r"\b\d+(\.\d+)?\s*(ms|s|mm/s|m/s|mm|m|%|cycles?|minutes?)\b")


def lint(row):
    issues = []
    text = row["text"]
    lowered = text.lower()

    if not re.search(r"\bshall\b", lowered):
        issues.append("missing normative 'shall'")
    if len(re.findall(r"\bshall\b", lowered)) > 1 and " and shall " in lowered:
        issues.append("possibly non-atomic: multiple 'shall' clauses")
    for term in VAGUE_TERMS:
        if re.search(rf"\b{re.escape(term)}\b", lowered):
            issues.append(f"vague term '{term}'")
    if row["integrity"] in SAFETY_LEVELS:
        if not row["parent"].strip():
            issues.append("safety requirement has no parent hazard/system requirement")
        if not row["verification"].strip():
            issues.append("no verification method assigned")
        if not NUMBER_WITH_UNIT.search(text) and "mode" not in lowered:
            issues.append("no quantified limit or timing found")
    return issues


def main(path):
    total_issues = 0
    with open(path, newline="", encoding="utf-8") as f:
        for row in csv.DictReader(f):
            issues = lint(row)
            if issues:
                print(f"{row['id']}:")
                for i in issues:
                    print(f"  - {i}")
                total_issues += len(issues)
            else:
                print(f"{row['id']}: OK")
    print(f"Total issues: {total_issues}")
    return 1 if total_issues else 0


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("usage: req_lint.py requirements.csv")
        sys.exit(2)
    sys.exit(main(sys.argv[1]))
```

**Output**

```text
SSR-0301: OK
SSR-0302:
  - vague term 'quickly'
  - no verification method assigned
  - no quantified limit or timing found
SSR-0303:
  - possibly non-atomic: multiple 'shall' clauses
  - safety requirement has no parent hazard/system requirement
SSR-0304:
  - missing normative 'shall'
  - vague term 'robust'
  - no quantified limit or timing found
Total issues: 9
```

The linter detects only surface defects. It cannot judge correctness, completeness or consistency, which require human review by competent, independent reviewers. Treat it as a gate that reduces noise before formal review. Because such a tool may contribute to evidence, its role and limits should be described in the project tool plan.

---

### Worked Example 3: Requirement-Based Test with Fault Injection

**Example**

A C safety function checks encoder channel agreement and issues a stop request. The function is kept small, free of dynamic allocation and free of hidden state besides an explicit counter.

`speed_monitor.h`:

```c
#ifndef SPEED_MONITOR_H
#define SPEED_MONITOR_H

#include <stdint.h>
#include <stdbool.h>

typedef enum { MON_OK = 0, MON_STOP_REQUEST = 1 } MonitorResult;

typedef struct {
    uint8_t mismatch_cycles;
    uint8_t overspeed_cycles;
    bool    fault_latched;
} MonitorState;

void monitor_init(MonitorState *s);

/* Speeds in mm/s. Returns MON_STOP_REQUEST when SSR-0302 or SSR-0303 trips. */
MonitorResult monitor_step(MonitorState *s,
                           int32_t speed_ch_a,
                           int32_t speed_ch_b,
                           int32_t v_max,
                           int32_t mismatch_tol);

#endif
```

`speed_monitor.c`:

```c
#include "speed_monitor.h"

#define OVERSPEED_CYCLES_LIMIT 2U   /* SSR-0302 */
#define MISMATCH_CYCLES_LIMIT  3U   /* SSR-0303 */

static int32_t abs32(int32_t x) { return (x < 0) ? -x : x; }

void monitor_init(MonitorState *s)
{
    s->mismatch_cycles  = 0U;
    s->overspeed_cycles = 0U;
    s->fault_latched    = false;
}

MonitorResult monitor_step(MonitorState *s,
                           int32_t speed_ch_a,
                           int32_t speed_ch_b,
                           int32_t v_max,
                           int32_t mismatch_tol)
{
    /* Fault stays latched until explicit reset logic (SSR-0307) re-inits state. */
    if (s->fault_latched) {
        return MON_STOP_REQUEST;
    }

    /* SSR-0302: overspeed on either channel for consecutive cycles */
    if ((abs32(speed_ch_a) > v_max) || (abs32(speed_ch_b) > v_max)) {
        if (s->overspeed_cycles < 255U) { s->overspeed_cycles++; }
    } else {
        s->overspeed_cycles = 0U;
    }

    /* SSR-0303: channel disagreement for consecutive cycles */
    if (abs32(speed_ch_a - speed_ch_b) > mismatch_tol) {
        if (s->mismatch_cycles < 255U) { s->mismatch_cycles++; }
    } else {
        s->mismatch_cycles = 0U;
    }

    if ((s->overspeed_cycles >= OVERSPEED_CYCLES_LIMIT) ||
        (s->mismatch_cycles  >= MISMATCH_CYCLES_LIMIT)) {
        s->fault_latched = true;
        return MON_STOP_REQUEST;
    }
    return MON_OK;
}
```

Note: the subtraction `speed_ch_a - speed_ch_b` can overflow `int32_t` only for extreme inputs. In a real project, an input range check (SSR on data validity) would reject values outside the physical range before this function, and static analysis would confirm the bounds argument.

`test_speed_monitor.c`:

```c
#include <stdio.h>
#include <stdlib.h>
#include "speed_monitor.h"

#define CHECK(cond, name) do { \
    if (cond) { printf("PASS %s\n", name); } \
    else { printf("FAIL %s\n", name); failures++; } } while (0)

int main(void)
{
    int failures = 0;
    MonitorState s;

    /* SSR-0302: single overspeed cycle must NOT trip, two consecutive must trip */
    monitor_init(&s);
    CHECK(monitor_step(&s, 300, 300, 250, 5) == MON_OK,           "TC-0302a one overspeed cycle tolerated");
    CHECK(monitor_step(&s, 300, 300, 250, 5) == MON_STOP_REQUEST, "TC-0302b two overspeed cycles trip");

    /* SSR-0302: overspeed counter resets on a good cycle */
    monitor_init(&s);
    (void)monitor_step(&s, 300, 300, 250, 5);
    (void)monitor_step(&s, 100, 100, 250, 5);
    CHECK(monitor_step(&s, 300, 300, 250, 5) == MON_OK,           "TC-0302c counter resets after good cycle");

    /* SSR-0303: fault injection of channel mismatch */
    monitor_init(&s);
    CHECK(monitor_step(&s, 100, 120, 250, 5) == MON_OK,           "TC-0303a mismatch cycle 1");
    CHECK(monitor_step(&s, 100, 120, 250, 5) == MON_OK,           "TC-0303b mismatch cycle 2");
    CHECK(monitor_step(&s, 100, 120, 250, 5) == MON_STOP_REQUEST, "TC-0303c mismatch cycle 3 trips");

    /* Boundary: exactly at the limit is not an overspeed (strict greater-than) */
    monitor_init(&s);
    (void)monitor_step(&s, 250, 250, 250, 5);
    CHECK(monitor_step(&s, 250, 250, 250, 5) == MON_OK,           "TC-0302d boundary value at limit");

    /* Latched fault persists even if inputs return to normal (SSR-0307 precondition) */
    monitor_init(&s);
    (void)monitor_step(&s, 300, 300, 250, 5);
    (void)monitor_step(&s, 300, 300, 250, 5);
    CHECK(monitor_step(&s, 0, 0, 250, 5) == MON_STOP_REQUEST,     "TC-0307a fault remains latched");

    printf("%s (%d failure(s))\n", failures ? "TESTS FAILED" : "ALL TESTS PASSED", failures);
    return failures ? EXIT_FAILURE : EXIT_SUCCESS;
}
```

Build and run:

```bash
gcc -std=c11 -Wall -Wextra -Werror -o test_speed_monitor test_speed_monitor.c speed_monitor.c
./test_speed_monitor
```

**Output**

```text
PASS TC-0302a one overspeed cycle tolerated
PASS TC-0302b two overspeed cycles trip
PASS TC-0302c counter resets after good cycle
PASS TC-0303a mismatch cycle 1
PASS TC-0303b mismatch cycle 2
PASS TC-0303c mismatch cycle 3 trips
PASS TC-0302d boundary value at limit
PASS TC-0307a fault remains latched
ALL TESTS PASSED (0 failure(s))
```

In a certification context, each test case ID maps to a requirement ID, the test report is archived with the exact commit and toolchain, and structural coverage (branch, and MC/DC where the integrity level requires) is measured with a qualified or validated coverage tool. This host-based test is only part of the evidence: target-based tests and timing measurements on the real hardware are also needed, and observed behavior can differ between host and target.

---

### Worked Example 4: Traceability Matrix Fragment

**Example**

| Hazard | Safety goal | System req | Software req | Design element | Code unit | Test case | Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| H-03 | SG-03 | SYS-031 | SSR-0302 | DES-SpeedMon | `monitor_step()` | TC-0302a/b/c/d | Pass |
| H-03 | SG-03 | SYS-031 | SSR-0303 | DES-SpeedMon | `monitor_step()` | TC-0303a/b/c | Pass |
| H-03 | SG-03 | SYS-031 | SSR-0305 | DES-Scheduler | `safety_task()` | TM-0305 (timing) | Pass, margin documented |
| H-03 | SG-03 | SYS-031 | SSR-0306 | DES-ParamCRC | `param_crc_check()` | FI-0306 (fault injection) | Pass |
| H-04 | SG-04 | SYS-041 | SSR-0401 | DES-Heartbeat | `scanner_watchdog()` | FI-0401 | Open |

Completeness checks derived from the matrix: no hazard without a safety goal, no safety goal without system requirements, no requirement without design, code and verification evidence (forward traceability), and no code unit, design element or test without a parent requirement (backward traceability, which exposes unintended functionality).

---

### Safety Requirements Under Change

Software is modified throughout its life (bug fixes, features, platform updates, security patches). Each modification is controlled.

```mermaid
flowchart TD
    A["Change request"] --> B["Impact analysis on hazards, requirements, design, code, tests"]
    B --> C{"Safety-relevant?"}
    C -- "No, documented justification" --> D["Standard change process and regression tests"]
    C -- "Yes" --> E["Update hazard log and safety requirements"]
    E --> F["Update design and code"]
    F --> G["Re-verify affected items plus regression"]
    G --> H["Independent review of change evidence"]
    H --> I{"Certificate or approval impact?"}
    I -- "Yes" --> J["Notify certification body, delta assessment"]
    I -- "No" --> K["Release new baseline"]
    J --> K
    D --> K
```

Key practices:

- Maintain a **baseline** for every release and keep the full evidence set retrievable.
- Classify each change by safety impact, and record the justification for "no safety impact" decisions.
- Re-run regression tests for the safety partition after any change to the toolchain, compiler flags, libraries, operating system or configuration.
- For field updates, sign and version-lock the safety partition, and check compatibility between partitions at boot.
- Keep **safety requirements stable** and expand them through controlled revisions, because frequent churn undermines traceability and invites errors.

---

### Safety Requirements for Machine Learning Components

Learned components (perception, prediction, planning) complicate the lifecycle because their behavior is derived from data, not from explicit logic. Approaches commonly used in practice:

| Approach | Description |
| --- | --- |
| **Confinement** | Keep ML outside the safety function, constrained by a verified monitor or limiter. |
| **Requirements on data** | Specify dataset coverage, quality, labeling accuracy, and operational design domain (ODD) as requirements. |
| **Performance requirements with confidence** | Specify minimum detection rate, false negative bound and latency per scenario class, with statistically justified evidence. |
| **Runtime monitoring** | Out-of-distribution detection, uncertainty estimates and plausibility checks feed the safety monitor. |
| **Safety case** | A structured argument (for example per UL 4600) that combines process, data, test and monitoring evidence. |

[Inference] Consensus methods for certifying ML in higher integrity roles are still evolving, so teams commonly confine ML to non-safety roles or bound it by a verified monitor, and engage the certification body early.

---

### Documentation Set (Typical)

| Document | Content |
| --- | --- |
| Software safety plan | Lifecycle tailoring, roles, independence, tools, standards |
| Hazard log and risk assessment | Hazards, risk estimates, mitigations, status |
| Software safety requirements specification | All SSRs with attributes |
| Software architecture and design description | Partitioning, interfaces, patterns, rationale |
| Coding standard and compliance report | Rules, deviations, justifications |
| Verification and validation plan and reports | Methods, environments, results, coverage |
| Traceability matrix | Hazard to test links |
| Configuration management plan and baseline list | Items, versions, build reproducibility |
| Tool confidence documentation | Classification and qualification evidence |
| Safety manual | Assumptions, limits, integration rules for reusable elements |
| Release notes and known anomalies | Residual issues and workarounds |
| Safety case | Structured argument and evidence index |

---

### Common Pitfalls

- **Requirements written as design.** Prescribing implementation too early hides the actual safety need and limits design choices.
- **Untestable wording.** Terms such as "safe", "quickly" and "robust" cannot be verified.
- **Missing fault-reaction requirements.** Specifying only the nominal function and neglecting what happens on detected faults, loss of communication or invalid data.
- **Ignoring modes.** Not specifying behavior in teach, manual, maintenance, startup, shutdown and degraded modes.
- **Timing left implicit.** Safety functions without explicit response time and WCET budgets.
- **Weak traceability.** Orphan code (no parent requirement) and orphan requirements (no verification).
- **Late requirements changes.** Changing requirements after architecture and tests are frozen without full impact analysis.
- **Mixing criticality without isolation.** Whole code base inherits the highest integrity level when freedom from interference is not shown.
- **Treating tools as infallible.** Unqualified code generators, compilers or analyzers silently inject or mask faults.
- **Over-reliance on testing.** Testing cannot prove absence of faults, so complement it with analysis, review and (where justified) formal methods.
- **Ignoring security.** Tampering with safety software or parameters is a path to hazardous events.
- **Lifecycle as paperwork.** Documents produced after the fact to satisfy an assessor, instead of driving the engineering.

---

### Practical Checklist

**Key Points**

- Plan the lifecycle and independence before development begins, and record tailoring decisions.
- Derive every software safety requirement from a hazard or system requirement, and record the rationale.
- State each requirement atomically with quantified limits, modes, safe state and timing.
- Specify fault detection and reaction requirements, not only nominal behavior.
- Partition safety and non-safety software, and document freedom from interference.
- Assign verification methods when writing the requirement, not afterward.
- Maintain bidirectional traceability and automate its consistency checks.
- Pin and document the toolchain, and establish tool confidence.
- Run impact analysis for every change, and keep release baselines reproducible.
- Engage the certification body early, and agree the certification basis in writing.

---

### Conclusion

The software safety lifecycle converts hazard knowledge into verifiable software behavior and demonstrates, through disciplined evidence, that the behavior is achieved and preserved over the product's life. Because software failures are systematic, the quality of safety requirements and the rigor of the process determine safety more than any statistical estimate. Well-formed safety requirements are traceable to hazards, quantified, testable and complete with respect to faults and modes. Architectures that isolate a small, verified safety partition, supported by automated traceability and reproducible builds, make the lifecycle more predictable and assessable. Standards, editions and regulatory expectations evolve, so confirm obligations with current official sources and with the assessor for the target market.

**Related Topics**

- Hazard Analysis and Risk Assessment (HAZOP, FMEA, FTA, STPA)
- Integrity Levels (SIL, PL, ASIL, Software Safety Classes)
- Coding Standards for Safety-Critical Software (MISRA, CERT, SPARK)
- Static Analysis and Formal Verification
- Structural Coverage and MC/DC
- Freedom from Interference and Mixed-Criticality Architectures
- Tool Qualification and Tool Confidence Levels
- Safety Case Construction and Goal Structuring Notation
- Fault Injection and Robustness Testing
- Change Impact Analysis and Delta Certification
- Safety Requirements for AI and Machine Learning Components
- Cybersecurity and Safety Co-Engineering (IEC 62443, ISO/SAE 21434)