## Automation Project Phases


### Purpose and Scope

An automation project delivers a control system, typically built around one or more Programmable Logic Controllers (PLCs), plus the instrumentation, drives, networks, HMI/SCADA, and documentation that make a machine or process run reliably. Delivery is organized into **phases**, each with defined inputs, activities, outputs, and a formal review (a **stage gate**) before the next phase starts.

Phases exist to:

- Fix scope and requirements before expensive work begins
- Order work so dependencies are respected (for example, wiring cannot be built before the I/O list is approved)
- Detect defects early, when they are cheapest to correct
- Give customer, integrator, and regulators clear decision points
- Produce the engineering documentation needed for operation, maintenance, and audit

This reference describes a generic lifecycle applicable to machine builders, process plants, and system integrators. Names, numbering, and gate definitions vary between companies, industries, and contracts. [Inference] Always map this model onto the phase definitions in the actual contract or project execution plan.

### Lifecycle Models

| Model | Idea | Fit for PLC Projects |
| --- | --- | --- |
| Waterfall / stage-gate | Sequential phases with approvals between them | Common for hardware-heavy, contract-driven projects where requirements are stable |
| V-model | Each design level has a matching test level (requirements ↔ acceptance, design ↔ integration) | Common in regulated, safety-related, and validated environments |
| Iterative / agile | Short cycles delivering working increments | Useful for software and HMI development when requirements evolve; hardware and procurement usually remain plan-driven |
| Hybrid | Plan-driven structure with iterative software cycles inside the build phase | Frequently practical: fixed gates for scope, procurement, and acceptance, iteration within programming |
| Phased rollout | Plant or line implemented in stages or by area | Large brownfield projects with limited shutdown windows |

#### Relevant Standards and Frameworks

| Standard or Framework | Relevance |
| --- | --- |
| IEC 61131-3 | PLC programming languages (Ladder, Function Block Diagram, Structured Text, Instruction List, Sequential Function Chart) |
| ISA-88 (IEC 61512) | Batch control models: physical model, procedural model, recipes |
| ISA-95 (IEC 62264) | Integration of enterprise and control systems, MES interface models |
| IEC 61511 / IEC 61508 | Safety lifecycle for process-sector and general functional safety |
| ISO 13849-1 / IEC 62061 | Safety-related control systems for machinery |
| IEC 60204-1 / NFPA 79 | Electrical equipment of machines |
| IEC 62443 | Industrial automation and control system cybersecurity |
| ISA-5.1 | Instrumentation symbols and identification |
| ISA-18.2 | Alarm management lifecycle |
| ISA-101 | HMI design |
| ISO 9001 | Quality management system framework |
| GAMP 5 | Risk-based validation of computerized systems in regulated life sciences |
| ISO/IEC/IEEE 12207 | Software lifecycle processes |
| PMBOK Guide / PRINCE2 | General project management methods |

Editions and applicability change over time. [Unverified] Confirm the current editions required by the contract, industry, and local regulations.

### Phase Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 370" width="800" height="370" role="img">
<title>Automation Project Phases and Stage Gates (svg_diagram)</title>
<rect width="800" height="370" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Automation Project Phases and Stage Gates (svg_diagram)</text>
<rect x="40" y="60" width="200" height="60" rx="6" fill="#d1ecf1" stroke="#31708f" stroke-width="2" />
<text x="140" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">P1</text>
<text x="140" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Concept and Feasibility</text>
<rect x="300" y="60" width="200" height="60" rx="6" fill="#d1ecf1" stroke="#31708f" stroke-width="2" />
<text x="400" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">P2</text>
<text x="400" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Requirements and FEED</text>
<rect x="560" y="60" width="200" height="60" rx="6" fill="#d1ecf1" stroke="#31708f" stroke-width="2" />
<text x="660" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">P3</text>
<text x="660" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Detailed Design</text>
<rect x="560" y="160" width="200" height="60" rx="6" fill="#fff3cd" stroke="#8a6d3b" stroke-width="2" />
<text x="660" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">P4</text>
<text x="660" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Procurement and Build</text>
<rect x="300" y="160" width="200" height="60" rx="6" fill="#fff3cd" stroke="#8a6d3b" stroke-width="2" />
<text x="400" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">P5</text>
<text x="400" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Software Development</text>
<rect x="40" y="160" width="200" height="60" rx="6" fill="#d4edda" stroke="#3c763d" stroke-width="2" />
<text x="140" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">P6</text>
<text x="140" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Factory Acceptance Test</text>
<rect x="40" y="260" width="200" height="60" rx="6" fill="#d4edda" stroke="#3c763d" stroke-width="2" />
<text x="140" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">P7</text>
<text x="140" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Install and Pre-Commission</text>
<rect x="300" y="260" width="200" height="60" rx="6" fill="#d4edda" stroke="#3c763d" stroke-width="2" />
<text x="400" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">P8</text>
<text x="400" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Commissioning and SAT</text>
<rect x="560" y="260" width="200" height="60" rx="6" fill="#e2e3f3" stroke="#4a4a8a" stroke-width="2" />
<text x="660" y="285" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">P9</text>
<text x="660" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Handover and Support</text>
<line x1="240" y1="90" x2="300" y2="90" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="500" y1="90" x2="560" y2="90" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="660" y1="120" x2="660" y2="160" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="560" y1="190" x2="500" y2="190" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="300" y1="190" x2="240" y2="190" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="140" y1="220" x2="140" y2="260" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="240" y1="290" x2="300" y2="290" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="500" y1="290" x2="560" y2="290" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />

<text x="270" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">G1</text>

<text x="530" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">G2</text>

<text x="670" y="145" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">G3</text>

<text x="530" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">G4</text>

<text x="270" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">G5</text>

<text x="150" y="245" text-anchor="start" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">G6</text>

<text x="270" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">G7</text>

<text x="530" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">G8</text>

<text x="400" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Blue: planning and design. Yellow: build. Green: test and start-up. Purple: handover. G1 to G8: stage-gate reviews.</text>

</svg>

| Phase | Primary Question Answered | Main Outputs | Gate Decision |
| --- | --- | --- | --- |
| P1 Concept and Feasibility | Is the project worth doing and technically feasible? | Business case, high-level scope, budget range | Proceed to define requirements |
| P2 Requirements and FEED | What exactly must the system do? | URS, functional specification, architecture, estimate | Approve scope, budget, and design basis |
| P3 Detailed Design | How will it be built? | Drawings, I/O list, software design, specifications | Release for procurement and programming |
| P4 Procurement and Build | Are the materials ordered and the hardware built? | Purchased equipment, assembled panels, hardware test records | Hardware ready for integration |
| P5 Software Development | Is the control logic written and tested? | PLC, HMI, and SCADA programs, unit test records | Software ready for formal testing |
| P6 Factory Acceptance Test | Does the system work as specified before shipping? | FAT report, punch list | Release for shipment |
| P7 Install and Pre-Commission | Is the installation correct and safe to energize? | Installed equipment, loop and wiring checks | Ready for commissioning |
| P8 Commissioning and SAT | Does it work with the real process? | Tuned and tested system, SAT report | Acceptance and start-up approval |
| P9 Handover and Support | Is the customer able to operate and maintain it? | As-built documents, training, backups, warranty plan | Project closeout |

### Stage-Gate Discipline

A **stage gate** is a documented review at which stakeholders decide to proceed, proceed with conditions, rework, hold, or stop.

```mermaid
flowchart TD
    A["Phase work performed"] --> B["Deliverables submitted for gate review"]
    B --> C{"Gate criteria met?"}
    C -->|"Yes"| D["Approve and release next phase"]
    C -->|"Yes, with conditions"| E["Approve with tracked actions and due dates"]
    C -->|"No"| F["Rework and resubmit"]
    C -->|"Fundamental problem"| G["Hold or stop: re-scope, re-budget, or cancel"]
    E --> D
    F --> B
    D --> H["Update baseline: scope, schedule, cost, risk register"]
```

**Key Points**

- Gate criteria should be written *before* the phase starts, so the review is objective and not negotiated afterward.
- A gate with "conditions" must record each condition, owner, and deadline; unrecorded conditions tend to be forgotten.
- Skipping or compressing gates under schedule pressure usually moves defects into later, more expensive phases.

### P1: Concept and Feasibility

#### Activities

- Identify the business driver: capacity increase, quality improvement, safety or regulatory compliance, labor reduction, obsolescence replacement, or new product.
- Describe the current state (existing equipment, control platform, pain points) and the desired state.
- Screen technical options (new PLC platform versus retrofit, standalone machine versus integrated line, distributed versus centralized control).
- Estimate costs and benefits at an order-of-magnitude level.
- Identify constraints: shutdown windows, space, utilities, standards, site IT and cybersecurity policy, existing vendor agreements.
- Identify stakeholders and the project sponsor.

#### Outputs

- Project charter or business case
- High-level scope statement and assumptions
- Preliminary risk list
- Rough order-of-magnitude (ROM) estimate and schedule
- Go/no-go recommendation

#### Economic Screening

Simple payback period:

$$T_{payback} = \frac{I_0}{B_{annual}}$$

Net present value for annual net benefit $B$ over $N$ years at discount rate $r$ with initial investment $I_0$:

$$NPV = -I_0 + \sum_{t=1}^{N} \frac{B_t}{(1+r)^t}$$

**Example**

A line upgrade costs USD 250,000 and saves USD 90,000 per year for 5 years at $r = 10\%$.

- $T_{payback} = 250{,}000 / 90{,}000 \approx 2.78$ years
- Annuity factor: $\frac{1 - (1.10)^{-5}}{0.10} \approx 3.791$
- Present value of benefits: $90{,}000 \times 3.791 \approx 341{,}170$ USD
- $NPV \approx 341{,}170 - 250{,}000 \approx 91{,}170$ USD

A positive NPV supports proceeding. The inputs (savings, discount rate, project life) are assumptions that should be stated and challenged.

### P2: Requirements and Front-End Engineering Design (FEED)

This phase converts needs into a controlled, testable definition of the system. Front-end engineering design (also called basic design or conceptual engineering) establishes the technical basis for detailed design and for a firm price.

#### Activities

- Gather requirements from operations, maintenance, quality, EHS, IT, and regulators.
- Write the **User Requirement Specification (URS)**, stating *what* is needed.
- Write the **Functional Specification (FS)**, stating *how the system will behave*: operating modes, sequences, interlocks, alarms, recipes, reports, and interfaces.
- Define the control architecture: PLC platform, I/O topology, networks, HMI/SCADA, historian, MES interface, remote access.
- Produce a preliminary I/O count and equipment list.
- Define the safety concept and perform the initial hazard and risk assessment.
- Define cybersecurity requirements and network zoning.
- Select standards, naming conventions, and vendor platforms.
- Refine cost and schedule estimates and prepare a project execution plan.

#### Requirement Quality Attributes

| Attribute | Test |
| --- | --- |
| Unique | Has an ID and appears once |
| Unambiguous | Only one reasonable interpretation |
| Testable | A pass/fail test can be written |
| Feasible | Achievable within technology, budget, and schedule |
| Necessary | Traces to a real need or constraint |
| Consistent | Does not conflict with other requirements |
| Prioritized | Marked mandatory, important, or optional |

**Example**

| Weak Requirement | Improved Requirement |
| --- | --- |
| "The tank should fill quickly." | "REQ-041: The system shall fill Tank T-101 from 10 % to 90 % level in no more than 12 minutes at nominal supply pressure." |
| "The system should be safe." | "REQ-077: Opening the guard door shall bring the machine to a safe stop within the response time defined in the safety requirements specification." |
| "Operators can change settings." | "REQ-093: Only users in the Engineer role shall edit critical setpoints; every change shall be logged with user, time, old and new value." |

#### I/O Estimation

Early I/O counts drive hardware, software effort, and cost. Typical ratios are project-specific. [Inference] A contingency (commonly 10 to 20 percent early in a project) is added to the preliminary count and refined as design matures.

| Signal Type | Examples |
| --- | --- |
| DI | Pushbuttons, limit switches, proximity sensors, motor status |
| DO | Contactors, solenoid valves, indicator lights |
| AI | Pressure, level, temperature, flow transmitters |
| AO | Control valve positioners, drive speed references |
| Fieldbus or networked devices | Drives, remote I/O, smart instruments, IO-Link masters |

#### Architecture Decisions

| Decision | Considerations |
| --- | --- |
| Centralized versus distributed I/O | Cable cost, panel space, commissioning flexibility, fault isolation |
| Single versus redundant controllers | Availability needs, cost, complexity |
| Standard versus safety PLC | Required safety integrity level or performance level |
| Network topology | Ring, star, line; determinism; segmentation; fieldbus versus industrial Ethernet |
| Platform selection | Existing site standard, spares, local support, lifecycle status, skills |
| HMI/SCADA scope | Operator needs, alarm philosophy, historian, reports, remote access |

**Output (typical deliverable list)**

- URS and FS (approved)
- Control system architecture diagram
- Preliminary I/O list and equipment list
- Safety requirements and risk assessment (initial)
- Cybersecurity concept
- Estimate, schedule, and project execution plan
- Risk register

### P3: Detailed Design

Detailed design produces the complete set of documents from which hardware is procured and built and software is written.

#### Electrical and Hardware Design

- Electrical schematics (power distribution, control circuits, safety circuits, I/O wiring)
- Panel layout, enclosure thermal calculation, and bill of materials
- Cable schedule, termination lists, and field wiring diagrams
- Network diagram with IP addressing plan and device list
- Instrument datasheets, index, and loop diagrams
- Grounding, shielding, and surge protection design
- Hazardous-area documentation, where applicable
- Compliance review against applicable electrical standards (for example IEC 60204-1, NFPA 79, NEC)

#### Software Design

- **Software design specification** describing program structure, modules, interfaces, and data flow
- **Control narratives**, cause-and-effect matrices, and interlock lists
- **State models** for sequences and equipment (for example ISA-88 phases and states)
- **Alarm philosophy** (classification, priorities, rationalization per ISA-18.2)
- **HMI style guide** and screen hierarchy (per ISA-101 principles)
- **Tag naming convention** and data structure definitions
- **Communication map** (PLC-to-PLC, PLC-to-SCADA, PLC-to-drives, PLC-to-MES)
- **Test strategy** and test case outlines linked to requirements
- **Library and reuse plan** (standard function blocks, user-defined data types)

#### I/O List Content

The I/O list is a central design document. It links instruments, wiring, PLC addresses, and software tags.

| Column | Purpose |
| --- | --- |
| Tag | Unique identifier (instrument or device tag) |
| Description | Service description |
| Signal type | DI, DO, AI, AO, or bus |
| Range and units | For analog signals |
| Rack, module, channel | Hardware location |
| PLC address or symbol | Software reference |
| Cable and terminal | Wiring reference |
| Alarm limits and priority | Link to alarm philosophy |
| Fail-safe state | Position or value on loss of signal or power |
| Remarks | Hazardous area, SIL or PL relevance, special notes |

#### Example: I/O List Validation Script (Python)

Automated checks catch design errors before procurement and programming. The script below checks tag format, duplicate tags, missing descriptions, and channel conflicts in a CSV export. The tag pattern is illustrative and must be adapted to the project's naming convention.

```python
import csv
import re
import sys
from collections import Counter, defaultdict

TAG_RE = re.compile(r"^[A-Z]{2,4}-\d{3,4}[A-Z]?$")   # Example: PT-101, ZSO-201
VALID_TYPES = {"DI", "DO", "AI", "AO"}


def validate(path):
    with open(path, newline="", encoding="utf-8") as f:
        rows = list(csv.DictReader(f))

    errors = []
    tag_counts = Counter(r["tag"] for r in rows)
    for tag, n in tag_counts.items():
        if n > 1:
            errors.append(f"Duplicate tag: {tag} (x{n})")

    slots = defaultdict(list)
    for r in rows:
        if not TAG_RE.match(r["tag"]):
            errors.append(f"Invalid tag format: {r['tag']}")
        if r["type"] not in VALID_TYPES:
            errors.append(f"Invalid type for {r['tag']}: {r['type']}")
        if not r["description"].strip():
            errors.append(f"Missing description: {r['tag']}")
        slots[(r["module"], r["channel"])].append(r["tag"])

    for (module, channel), names in slots.items():
        if len(names) > 1:
            errors.append(
                f"Channel conflict {module}/ch{channel}: {', '.join(names)}"
            )

    type_counts = Counter(r["type"] for r in rows)
    return len(rows), type_counts, errors


if __name__ == "__main__":
    total, type_counts, errors = validate(sys.argv[1])
    print(f"Rows read: {total}")
    print("Counts: " + ", ".join(f"{k}={v}" for k, v in sorted(type_counts.items())))
    print(f"Errors found: {len(errors)}")
    for e in errors:
        print(f"- {e}")
    sys.exit(1 if errors else 0)
```

Sample input `io_list.csv`:



```
tag,type,module,channel,description
PT-101,AI,AI1,0,Feed pressure
TT-102,AI,AI1,1,Feed temperature
XV-201,DO,DO1,0,Inlet valve
ZSO-201,DI,DI1,0,Inlet valve open limit
ZSC-201,DI,DI1,0,Inlet valve closed limit
PT-101,AI,AI1,2,Duplicate tag example
P-1,DO,DO1,1,
```

**Output**



```
Rows read: 7
Counts: AI=3, DI=2, DO=2
Errors found: 4
- Duplicate tag: PT-101 (x2)
- Invalid tag format: P-1
- Missing description: P-1
- Channel conflict DI1/ch0: ZSO-201, ZSC-201
```

The non-zero exit code allows the check to run in an automated pipeline and block a release when errors exist.

**Key Points**

- Detailed design should be *frozen* and baselined at the end of the phase. Later changes go through formal change control.
- Cross-document consistency (schematics, I/O list, program tags, P&IDs) is a frequent source of errors, so designate one master source for each data element.
- Design reviews (peer reviews and customer reviews) are most valuable here, before purchasing commits cost.

### P4: Procurement and Build

#### Procurement

- Release purchase orders based on the approved bill of materials.
- Identify **long-lead items** (large drives, special instruments, safety devices, custom enclosures, redundant controllers) and order early.
- Verify vendor documentation (datasheets, certificates, firmware versions, manuals, CE/UL markings).
- Track delivery against schedule, and expedite where needed.
- Confirm lifecycle status of selected hardware (active, limited availability, or end of life). Terms vary by manufacturer.
- Manage substitutions through change control, because an equivalent part can change dimensions, firmware, or certification.

#### Panel Fabrication

- Build per approved drawings and applicable standards (for example UL 508A, IEC 61439, IEC 60204-1).
- Inspect incoming components, labeling, torque of terminals, wire marking, and routing.
- Perform electrical tests such as continuity, insulation resistance, and dielectric (hipot) testing according to the applicable standard and project procedure.
- Power on and check supplies, grounding, and protective devices.
- Load the PLC with a basic test configuration to verify I/O channels and communication.

#### Hardware Acceptance Records

| Record | Content |
| --- | --- |
| Incoming inspection | Part numbers, quantity, condition, certificates |
| Wiring check | Point-to-point check against schematics |
| Electrical safety test | Test values, instruments used, tester, date |
| Power-up log | Voltages, protection settings, firmware revisions |
| Nameplate and labeling check | Ratings, markings, warning labels |
| Photographic record | Internal and external views before shipment |

### P5: Software Development

#### Activities

- Set up version control with a defined branching and tagging policy.
- Configure the hardware in the engineering software to match the hardware design.
- Implement the program following the coding standard, using modular, reusable function blocks and standard data types.
- Develop HMI/SCADA screens, alarms, trends, reports, and user roles.
- Implement communication with drives, other PLCs, SCADA, historian, and MES.
- Implement safety program (by qualified personnel, following the safety lifecycle and the safety requirements specification).
- Test during development: unit tests of modules, simulation, and integration tests.
- Perform peer code review before formal testing.

#### Design Principles for PLC Code

| Principle | Practice |
| --- | --- |
| Modularity | One function block per equipment or control module; no hidden coupling |
| Standardization | Common interfaces for modes, commands, status, and faults |
| Readability | Consistent naming, comments for intent, not for restating code |
| Deterministic behavior | Fixed-interval tasks for time-critical logic; avoid unbounded loops |
| Fail-safe defaults | Safe outputs on fault, power loss, or communication loss |
| Separation of concerns | Keep equipment logic, sequencing, and HMI interface separate |
| Testability | Inputs and outputs exposed so modules can be simulated |
| Traceability | Each module linked to requirements and test cases |

#### Example: Standard Equipment Module (Structured Text)

A standard module with a predictable state machine, feedback supervision, and fault latching makes behavior consistent across the project, which simplifies testing and operator training. The structure below is an illustrative template. Enumerated-type syntax and data types vary slightly between PLC platforms.

```iecst
TYPE E_EqState : (Idle := 0, Starting := 1, Running := 2, Stopping := 3, Faulted := 4);
END_TYPE

FUNCTION_BLOCK FB_MotorModule
VAR_INPUT
    xAutoMode     : BOOL;    // TRUE = automatic, FALSE = manual
    xAutoCmd      : BOOL;    // Command from sequence
    xManCmd       : BOOL;    // Command from HMI
    xPermissive   : BOOL;    // Process permissives (interlocks)
    xEStopOK      : BOOL;    // Safety circuit healthy
    xOverload     : BOOL;    // Motor protection tripped
    xRunFb        : BOOL;    // Run feedback from contactor or drive
    xFaultReset   : BOOL;
END_VAR
VAR_OUTPUT
    xRunOut       : BOOL;
    eState        : E_EqState;
    iFaultCode    : INT;     // 0 none, 1 fail to start, 2 unexpected stop,
                             // 3 fail to stop, 4 protection or safety trip
END_VAR
VAR CONSTANT
    tStartTimeout : TIME := T#5S;
    tStopTimeout  : TIME := T#5S;
END_VAR
VAR
    xCmd          : BOOL;
    tonStart      : TON;
    tonStop       : TON;
END_VAR

xCmd := (xAutoMode AND xAutoCmd) OR ((NOT xAutoMode) AND xManCmd);

tonStart(IN := (eState = E_EqState.Starting), PT := tStartTimeout);
tonStop(IN := (eState = E_EqState.Stopping), PT := tStopTimeout);

// Protection and safety trips override every state
IF (xOverload OR (NOT xEStopOK)) AND (eState <> E_EqState.Faulted) THEN
    eState := E_EqState.Faulted;
    iFaultCode := 4;
END_IF;

CASE eState OF
    E_EqState.Idle:
        xRunOut := FALSE;
        IF xCmd AND xPermissive THEN
            eState := E_EqState.Starting;
        END_IF;

    E_EqState.Starting:
        xRunOut := TRUE;
        IF xRunFb THEN
            eState := E_EqState.Running;
        ELSIF tonStart.Q THEN
            iFaultCode := 1;
            eState := E_EqState.Faulted;
        ELSIF (NOT xCmd) OR (NOT xPermissive) THEN
            eState := E_EqState.Stopping;
        END_IF;

    E_EqState.Running:
        xRunOut := TRUE;
        IF NOT xRunFb THEN
            iFaultCode := 2;
            eState := E_EqState.Faulted;
        ELSIF (NOT xCmd) OR (NOT xPermissive) THEN
            eState := E_EqState.Stopping;
        END_IF;

    E_EqState.Stopping:
        xRunOut := FALSE;
        IF NOT xRunFb THEN
            eState := E_EqState.Idle;
        ELSIF tonStop.Q THEN
            iFaultCode := 3;
            eState := E_EqState.Faulted;
        END_IF;

    E_EqState.Faulted:
        xRunOut := FALSE;
        // Reset only when the cause is gone and no command is pending (prevents automatic restart)
        IF xFaultReset AND xEStopOK AND (NOT xOverload) AND (NOT xCmd) THEN
            iFaultCode := 0;
            eState := E_EqState.Idle;
        END_IF;
END_CASE;
END_FUNCTION_BLOCK
```

**Key Points**

- The module does not restart automatically after a fault. The command must be removed and the fault reset deliberately.
- Feedback supervision detects both failure to start and unexpected stop, and the `iFaultCode` feeds the alarm system.
- Safety functions that protect people must be implemented in a certified safety controller or safety-rated function, not only in standard logic. This module's E-stop input is a status signal, not a safety function. [Inference] The suitability of a standard PLC for any particular safety function depends on the applicable standards and risk assessment.

#### Software Quality Activities

| Activity | Output |
| --- | --- |
| Peer code review | Review record with findings and closure |
| Static checks or coding-standard checks | Tool report or checklist |
| Unit testing of modules | Test results per function block |
| Simulation of I/O and process | Simulation test report |
| Integration testing | Results for combined modules and communication |
| Release preparation | Tagged version, checksum, release notes, backup |

#### Virtual Commissioning

Simulating the plant or machine in software (a process model or "digital twin") allows the PLC program to be tested before hardware is available. [Inference] Benefits typically include earlier detection of logic and sequence errors and shorter on-site commissioning, but the value depends on model fidelity and the effort required to build it.

### P6: Factory Acceptance Test (FAT)

The FAT demonstrates, at the integrator's or builder's facility, that the system meets the approved specification before it ships.

#### Preparation

- Approved FAT protocol with test cases traced to requirements
- Defined acceptance criteria for each test
- Frozen software version and documented configuration
- Calibrated test equipment and simulation tools
- Agreed attendance, roles, and witness plan
- Deviation and punch-list procedure

#### Typical FAT Test Categories

| Category | Examples |
| --- | --- |
| Documentation and hardware inspection | Drawings match build, labeling, component verification, enclosure rating |
| I/O verification | Every input and output simulated or forced and confirmed in the PLC and HMI |
| Functional tests | Operating modes, sequences, recipes, interlocks |
| Alarm and event tests | Alarm triggers, priorities, acknowledgment, logging |
| Failure-mode tests | Loss of power, loss of communication, sensor failure, invalid signals |
| Safety function tests | Each safety function tested as specified, with response time measured |
| Communication tests | PLC-to-SCADA, drives, MES, redundancy failover |
| Security configuration | Accounts, roles, disabled services, backup and restore |
| Performance | Scan time, response times, data logging rates |
| Backup and restore | Verify the program can be restored from the archive |

#### Example FAT Test Case

| Field | Content |
| --- | --- |
| ID | FAT-IL-014 |
| Requirement | REQ-052: Pump P-201 shall stop when suction pressure is below the low-low limit |
| Setup | Pump running in automatic; PT-201 simulated at 2.0 bar |
| Action | Reduce PT-201 simulation below the low-low limit of 0.5 bar |
| Expected | Pump stops within 1 s, alarm PAL-201 raised with priority High, event logged |
| Actual | Pump stopped in 0.4 s; alarm and event logged |
| Result | Pass |
| Tester / Witness / Date | Entered at execution |

#### Punch List Management

Findings are categorized by severity. A common convention is:

| Category | Meaning | Typical Closure Requirement |
| --- | --- | --- |
| A | Prevents use or is a safety or compliance problem | Must be closed before shipment or start-up |
| B | Functional deficiency with workaround | Must be closed before final acceptance or handover |
| C | Minor, cosmetic, or documentation improvement | Closed by an agreed later date |

Category definitions vary by contract. [Unverified] Use the definitions in the project agreement.

```mermaid
flowchart TD
    A["Test case executed"] --> B{"Result matches acceptance criteria?"}
    B -->|"Yes"| C["Record pass: tester, witness, date, version"]
    B -->|"No"| D["Log deviation with evidence"]
    D --> E["Classify A, B, or C"]
    E --> F["Assign owner and due date"]
    F --> G["Correct hardware, software, or document"]
    G --> H["Assess impact and regression scope"]
    H --> I["Retest affected cases"]
    I --> B
    C --> J["All required cases passed and A items closed?"]
    J -->|"No"| A
    J -->|"Yes"| K["Sign FAT report and release for shipment"]
```

**Key Points**

- Failed tests and retests are both kept in the record; deleting failures removes evidence of how problems were fixed.
- Any software change after a test requires an assessment of which earlier tests must be repeated (regression).
- FAT does not replace SAT, because the real process, field devices, and installation conditions are only present on site.

### P7: Installation and Pre-Commissioning

#### Installation

- Mount panels, field devices, and instruments per drawings.
- Install cable trays, conduits, and cables with segregation of power and signal circuits.
- Terminate and label cables, and make grounding and shielding connections.
- Install network infrastructure (switches, fiber, wireless access points, firewalls).
- Install pneumatic and hydraulic connections where applicable.

#### Pre-Commissioning (Static Checks, No Process)

| Check | Purpose |
| --- | --- |
| Visual and mechanical inspection | Confirm installation matches drawings and is undamaged |
| Cable continuity and insulation resistance | Confirm cable integrity and absence of faults |
| Grounding and bonding verification | Safety and noise immunity |
| Supply voltage checks and polarity | Prevent equipment damage at power-up |
| Point-to-point (I/O) check | Verify each field device lands on the correct PLC channel |
| Motor rotation and drive checks | Confirm direction and parameters before coupling to the load |
| Instrument calibration and range verification | Confirm instruments read correctly across the range |
| Valve stroke and fail-position checks | Confirm travel, limit feedback, and fail-safe action |
| Network verification | Addressing, link quality, redundancy, time synchronization |

#### 4–20 mA Loop Check

A two-wire transmitter with measuring range from $LRV$ (at 4 mA) to $URV$ (at 20 mA) produces a current linearly related to the measured value. The process value computed from the current $I$ is:

$$PV = LRV + \frac{I - 4}{16}\,(URV - LRV)$$

**Example**

A pressure transmitter ranged 0 to 10 bar is checked at five points:

| Applied Current (mA) | Expected Reading (bar) | Expected Percent of Span |
| --- | --- | --- |
| 4 | 0.0 | 0 % |
| 8 | 2.5 | 25 % |
| 12 | 5.0 | 50 % |
| 16 | 7.5 | 75 % |
| 20 | 10.0 | 100 % |

The loop check confirms the reading at the PLC and HMI matches the expected value within the specified tolerance. It also confirms that currents well below 4 mA (commonly below about 3.6 mA, depending on the device and NAMUR practice) are detected as a broken wire or fault and not as a valid low reading.

### P8: Commissioning and Site Acceptance Test (SAT)

#### Commissioning Stages

| Stage | Description |
| --- | --- |
| Pre-commissioning | Static checks without process energy or material |
| Cold commissioning | Dynamic tests without product: dry runs, water runs, no-load runs |
| Hot commissioning | Operation with actual product or process conditions |
| Performance testing | Demonstration of throughput, quality, availability, and other contractual metrics |
| Acceptance | Formal approval based on SAT results |

#### Activities

- Verify safety functions on the installed system, including response times, before enabling normal production.
- Test each interlock, sequence, and alarm with real field devices.
- Tune control loops (for example PID) using step tests, process models, or established tuning methods.
- Verify communications, historian logging, reports, and MES interfaces on the real network.
- Train operators and maintenance staff during commissioning.
- Run the system under production conditions and record issues.
- Update software and documents to reflect all changes made on site. All site modifications go through change control, and the final program is backed up and archived.

#### Performance Acceptance

Contracts often define measurable acceptance targets. Common examples:

- Throughput (units per hour) over a defined run
- Overall equipment effectiveness (OEE), where

$$OEE = A \times P \times Q$$

with availability $A$, performance $P$, and quality $Q$

- Reliability measures such as mean time between failures (MTBF)
- Product quality or rejection rates
- Energy or utility consumption limits

**Example**

A line must achieve $OEE \ge 80\%$ in a 72-hour acceptance run. Measured values are $A = 0.92$, $P = 0.93$, and $Q = 0.99$:

$$OEE = 0.92 \times 0.93 \times 0.99 \approx 0.847$$

The result of 84.7 % meets the target. Definitions of downtime, ideal cycle time, and scheduled time must be agreed in the contract before the run, because they strongly influence the result.

**Key Points**

- SAT should have acceptance criteria and a protocol, just as FAT does, and the customer should witness and sign it.
- Site changes are common, so keep the master program, drawings, and test records synchronized with what is actually installed.
- Do not enable safety-critical functions for production until their validation is complete and recorded.

### P9: Handover, Closeout, and Support

#### Handover Package

| Item | Content |
| --- | --- |
| As-built drawings | Schematics, loop diagrams, panel layouts, network diagrams reflecting the final installation |
| Final I/O list and tag database | Matches installed devices and program |
| Software package | Source projects (PLC, HMI, SCADA, drives), documented versions, checksums, licenses |
| Backups | Offline archives and restore instructions |
| Operations and maintenance manuals | Operating procedures, maintenance schedules, troubleshooting guides |
| Test records | FAT and SAT reports, loop checks, calibration certificates, safety validation records |
| Equipment documentation | Vendor manuals, datasheets, certificates of conformity |
| Spare parts list | Recommended spares with part numbers and quantities |
| Training records | Attendance, materials, and competence confirmation |
| Cybersecurity documentation | Asset inventory, accounts and roles, patch baseline, network zones |
| Warranty terms and support contacts | Response times, escalation paths |
| Compliance documents | Declaration of conformity, technical file contributions, regulatory records |

#### Closeout Activities

- Close remaining punch-list items or transfer them to a tracked warranty list.
- Obtain final acceptance sign-off.
- Hold a lessons-learned review and update templates, libraries, and estimating data.
- Release project resources and close financial records.
- Archive the project file for the defined retention period.

#### Operation and Lifecycle Support

After handover, the control system enters operation. Activities continue for years:

- **Preventive maintenance** and calibration schedules
- **Change management** for modifications, with impact assessment, testing, and updated documentation
- **Backup management** and periodic restore tests
- **Patch and firmware management** balanced against stability and validation
- **Cybersecurity monitoring** and access reviews
- **Spare parts management** and obsolescence planning (tracking manufacturer lifecycle notices)
- **Performance monitoring** and continuous improvement
- **Decommissioning**: planned retirement, data archiving, safe disposal

### Deliverables by Phase

| Phase | Key Deliverables |
| --- | --- |
| P1 | Business case, charter, ROM estimate, preliminary risks |
| P2 | URS, FS, architecture, preliminary I/O list, safety concept, project execution plan, estimate |
| P3 | Schematics, panel drawings, final I/O list, software design, alarm philosophy, HMI style guide, test strategy |
| P4 | Purchase orders, panels, hardware inspection and test records |
| P5 | PLC, HMI, SCADA programs, unit and integration test records, review records, release candidate |
| P6 | FAT protocol and report, punch list, release for shipment |
| P7 | Installation records, loop checks, insulation and continuity tests |
| P8 | Commissioning records, tuning data, SAT report, safety validation, performance test results |
| P9 | As-builts, final software and backups, manuals, training records, warranty plan, lessons learned |

### Roles and Responsibilities

| Role | Typical Responsibilities |
| --- | --- |
| Project manager | Scope, schedule, budget, risk, communication, gate preparation |
| Lead control engineer | Architecture, design authority, technical decisions |
| Electrical designer | Schematics, panel and cable design |
| PLC/HMI programmer | Software development and unit testing |
| Safety engineer | Hazard analysis, safety requirements, validation |
| Cybersecurity engineer | Network design, hardening, security documentation |
| Procurement lead | Purchasing, expediting, vendor management |
| Panel shop supervisor | Fabrication, hardware inspection |
| Test engineer / quality | FAT and SAT protocols, records, deviation control |
| Commissioning engineer | Site start-up, tuning, troubleshooting |
| Customer representative | Requirements, approvals, witness testing |
| Operations and maintenance | Acceptance of operability and maintainability, training attendance |

#### RACI Example for Selected Activities

R = Responsible, A = Accountable, C = Consulted, I = Informed

| Activity | PM | Lead Eng. | Programmer | Safety Eng. | Customer |
| --- | --- | --- | --- | --- | --- |
| Approve URS | C | C | I | C | A/R |
| Approve detailed design | A | R | C | C | C |
| Write PLC program | I | A | R | C | I |
| Safety function validation | I | C | C | A/R | C |
| Execute FAT | A | C | R | C | C |
| Approve SAT | I | C | C | C | A |

### Planning, Estimating, and Scheduling

#### Effort Estimation

Early estimates commonly rely on I/O counts and software module counts, scaled by complexity and calibrated against historical project data.

$$H_{eng} = N_{IO} \times h_{IO} \times f_{c}$$

where $N_{IO}$ is the I/O count, $h_{IO}$ is the historical hours per I/O point for the activity, and $f_c$ is a complexity factor.

**Example**

A project with 480 I/O points, an illustrative historical rate of 1.5 hours per point for design, programming, and testing, and a complexity factor of 1.2 gives:

$$H_{eng} = 480 \times 1.5 \times 1.2 = 864\ \text{hours}$$

The rate and factor are illustrative. [Inference] They vary substantially with equipment type, standards, safety and validation scope, and reuse. Calibrate them using your own project history.

#### Indicative Effort Distribution

The split below is a rough planning aid only and varies widely between project types. [Inference]

| Activity Group | Indicative Share of Engineering Effort |
| --- | --- |
| Requirements and design | 20 to 30 % |
| Software development | 25 to 35 % |
| Hardware and panel engineering | 10 to 20 % |
| Testing (FAT, SAT, commissioning) | 20 to 30 % |
| Project management and documentation | 10 to 15 % |

#### Task Duration Uncertainty (PERT)

Three-point estimating uses optimistic ($O$), most likely ($M$), and pessimistic ($P$) durations:

$$E = \frac{O + 4M + P}{6}, \qquad \sigma = \frac{P - O}{6}$$

**Example**

A custom interface to an existing system is estimated at $O = 4$, $M = 6$, $P = 14$ weeks:

$$E = \frac{4 + 24 + 14}{6} = 7.0\ \text{weeks}, \qquad \sigma = \frac{14 - 4}{6} \approx 1.67\ \text{weeks}$$

#### Critical Path and Float

The critical path is the longest chain of dependent tasks; any delay on it delays the project. For each task:

$$Float = LS - ES = LF - EF$$

where $ES$ and $EF$ are earliest start and finish, and $LS$ and $LF$ are latest start and finish. Tasks with zero float are critical. In automation projects, common critical-path items include long-lead equipment, customer approvals, software integration, FAT scheduling, and shutdown windows on site.

#### Progress and Cost Control: Earned Value

| Metric | Formula | Meaning |
| --- | --- | --- |
| Planned value, $PV$ | Budgeted cost of work scheduled | Where progress should be |
| Earned value, $EV$ | Budgeted cost of work performed | Value of work actually done |
| Actual cost, $AC$ | Actual cost of work performed | What has been spent |
| Cost performance index | $CPI = EV / AC$ | Efficiency of spending |
| Schedule performance index | $SPI = EV / PV$ | Efficiency of schedule |
| Estimate at completion | $EAC = BAC / CPI$ | Forecast total cost (one common method) |
| Variance at completion | $VAC = BAC - EAC$ | Forecast over or under budget |

**Example**

A project has a budget at completion of $BAC = 2000$ hours. At week 10: $PV = 900$, $EV = 800$, $AC = 950$ hours.

- $CPI = 800 / 950 \approx 0.842$
- $SPI = 800 / 900 \approx 0.889$
- $EAC = 2000 / 0.842 \approx 2375$ hours
- $VAC = 2000 - 2375 = -375$ hours

The project is over cost and behind schedule. If current efficiency continues, it will overrun by about 375 hours, so corrective action or a re-baseline discussion is needed. The EAC formula assumes past performance predicts the future, which is not always true.

### Risk Management

A risk register records each risk, its probability, impact, response, and owner. A simple score is:

$$Risk\ Score = P \times I$$

with probability $P$ and impact $I$ rated on agreed scales (for example 1 to 5).

| Risk | Phase | $P$ | $I$ | Score | Typical Response |
| --- | --- | --- | --- | --- | --- |
| Requirements incomplete or changing | P2 | 4 | 4 | 16 | Formal URS sign-off, change control, prototypes |
| Long-lead equipment delay | P4 | 3 | 4 | 12 | Early order, alternates, expedite |
| Key programmer unavailable | P5 | 2 | 4 | 8 | Cross-training, documentation, standards |
| Hardware or firmware incompatibility | P4/P5 | 3 | 3 | 9 | Verify compatibility matrix early |
| Insufficient test coverage | P6 | 3 | 4 | 12 | Requirement-based test matrix, reviews |
| Site access or shutdown window shortened | P7/P8 | 3 | 5 | 15 | Pre-commissioning, virtual commissioning, detailed plan |
| Cybersecurity requirements discovered late | P8 | 3 | 4 | 12 | Include IT and security in requirements |
| Safety validation fails late | P8 | 2 | 5 | 10 | Early verification, independent review |
| Documentation not updated to as-built | P9 | 4 | 3 | 12 | As-built tasks in plan, handover checklist |

### Cost of Change and Early Defect Detection

The cost to correct a defect generally rises the later it is found, because more work depends on the faulty item and more people and records are affected.

```mermaid
flowchart LR
    A["P2: Requirement defect<br/>cheapest: edit a document"] --> B["P3: Design defect<br/>revise drawings and specs"]
    B --> C["P5: Software defect<br/>fix code, retest modules"]
    C --> D["P6: Found at FAT<br/>fix, regression, retest"]
    D --> E["P8: Found on site<br/>rework, downtime, travel"]
    E --> F["P9+: Found in operation<br/>production loss, recall, safety exposure"]
```

[Unverified] Commonly cited industry curves show multipliers of an order of magnitude or more between requirements-phase and operation-phase correction. Actual ratios vary by project and are not universal.

**Key Points**

- Invest in requirements review, design review, simulation, and automated checks early.
- Formal change control (request, impact assessment, approval, implementation, verification, documentation) applies from the moment the baseline is approved.

### Delivery and Contract Models

| Model | Description | Considerations for Automation Scope |
| --- | --- | --- |
| Design-bid-build | Owner or engineer designs; contractors bid to build | Clear specification needed; integrator may have limited design influence |
| Design-build / turnkey | One party designs, builds, and delivers | Single point of responsibility; requirements must still be clear |
| EPC / EPCM | Engineering, procurement, construction (or construction management) for large plants | Automation is often a subcontract package with interfaces to many disciplines |
| Fixed price | Price fixed for defined scope | Scope definition and change control are critical |
| Time and materials | Billed on actual effort | Needs budget caps and reporting |
| Cost-plus | Cost reimbursed plus fee | Used where scope is uncertain |
| OEM machine supply | Machine builder delivers machine with embedded controls | Interface definition to the plant control system and site standards |
| Framework or service agreement | Long-term support or recurring projects | Standardization and reuse across projects |

### Compliance and Quality Hooks by Phase

| Phase | Typical Compliance Activities |
| --- | --- |
| P1 / P2 | Identify applicable standards and regulations; initial hazard and risk assessment; define validation and safety strategy; cybersecurity requirements |
| P3 | Design review against standards; safety requirements specification; alarm rationalization; verification calculations |
| P4 | Component certification checks; supplier evaluation; panel build to standard; inspection records |
| P5 | Coding standard conformance; safety software lifecycle; peer review; version control |
| P6 / P8 | Formal testing with traceability; safety function validation; deviation management |
| P7 | Installation inspection; electrical safety testing; hazardous-area checks |
| P9 | Technical file or validation package completion; declaration of conformity; training records; archive and retention |

Regulated industries (food, pharmaceutical, medical device, automotive, aerospace) add requirements for validation, data integrity, and records. [Unverified] Confirm the requirements applicable to the sector and jurisdiction.

### Common Pitfalls

- Starting detailed design or programming before requirements are agreed and approved.
- Treating the URS as a wish list, with untestable statements that cannot be verified at FAT or SAT.
- Under-estimating testing, commissioning, and documentation effort.
- Ordering hardware before the I/O list and architecture are stable, then absorbing change costs.
- Ignoring long-lead items and customer approval times in the schedule.
- Allowing uncontrolled changes after baseline approval ("scope creep").
- Skipping simulation and FAT to save time, then losing more time on site.
- Programming safety functions in standard logic without following the safety lifecycle.
- Inconsistent documents, such as schematics, I/O list, and program tags drifting apart.
- Treating FAT as a demonstration rather than a verification against written criteria.
- Leaving cybersecurity, IT integration, or network design until commissioning.
- Not updating drawings and programs to as-built status, and not archiving the final software version and backups.
- Insufficient training and handover, leaving operations dependent on the integrator.
- Failing to capture lessons learned for the next project.

### Phase Readiness Checklist

- [ ] Gate criteria for each phase are written, agreed, and attached to the project plan
- [ ] URS and FS are approved and each requirement has a unique ID and a test method
- [ ] Scope, assumptions, exclusions, and interfaces are documented
- [ ] Standards, naming conventions, and platform choices are fixed and recorded
- [ ] Detailed design is baselined, and later changes are under change control
- [ ] I/O list, schematics, network plan, and software design are consistent and reviewed
- [ ] Long-lead items are ordered and tracked
- [ ] Version control, backup, and release procedures are in place before programming starts
- [ ] FAT and SAT protocols are approved before testing begins, with traceability to requirements
- [ ] Safety validation, cybersecurity configuration, and alarm testing are planned and resourced
- [ ] Punch list process, deviation classification, and retest rules are defined
- [ ] Site readiness (power, network, access, permits, shutdown window) is confirmed before shipment
- [ ] Handover package contents, training plan, and warranty terms are agreed
- [ ] Lessons learned are captured and fed into standards and estimating data

**Conclusion**

Automation projects succeed when work is divided into clear phases with explicit deliverables and decision gates, from concept and requirements through detailed design, build, software development, acceptance testing, installation, commissioning, and handover. The early phases fix scope and requirements, when changes are cheapest. The middle phases build and verify the system against written, traceable criteria. The final phases prove performance on site and transfer a documented, maintainable system to operations. Phase names, gate definitions, and documentation depth differ between organizations, industries, and contracts, so adapt this model to the project execution plan, applicable standards, and the risk profile of the specific system.

**Related Topics**

- Requirements engineering and the User Requirement Specification
- Functional specification and control narrative writing
- Control system architecture selection
- I/O list development and tag naming conventions
- Electrical panel design and fabrication standards
- PLC software standards, libraries, and code review practices
- Version control and release management for control systems
- Virtual commissioning and simulation
- Factory and site acceptance test protocol design
- Loop checking, instrument calibration, and PID loop tuning
- Change management and configuration management
- Functional safety lifecycle (IEC 61511, IEC 61508, ISO 13849-1)
- Industrial cybersecurity lifecycle (IEC 62443)
- Project scheduling, earned value management, and risk management
- Handover documentation, training, and lifecycle support planning