## The Automation Project Lifecycle from Specification to Commissioning


### Overview

An **automation project lifecycle** is the ordered set of phases through which a PLC-based control system passes, from the first statement of what the plant or machine must do until the system runs reliably in production and is handed to the owner. A **Programmable Logic Controller (PLC)** is an industrial computer that reads inputs, executes a control program cyclically, and writes outputs. The program is only one artifact in a larger delivery chain that also includes requirements, electrical and network design, panels, field devices, testing, installation, and documentation.

Most defects that surface during commissioning were introduced much earlier, in ambiguous requirements, missing I/O, unclear operating modes, or untested assumptions. A disciplined lifecycle moves defect discovery to the cheapest possible stage.

The main phases are:

1. **Concept and feasibility:** justify the project, set scope, budget, and rough architecture.
2. **Requirements specification:** state what the system must do, in verifiable terms.
3. **Functional design:** describe how the control system will behave (modes, sequences, interlocks, alarms).
4. **Detailed design:** produce hardware drawings, I/O lists, network plans, and software architecture.
5. **Procurement and build:** buy components, build panels, write and simulate the software.
6. **Verification:** module tests, integration tests, and the Factory Acceptance Test (FAT).
7. **Installation and pre-commissioning:** mount, wire, and statically check the system on site.
8. **Commissioning:** energize, check I/O, run without process material, then with it, and tune.
9. **Site Acceptance Test (SAT), handover, and closeout:** prove performance against requirements and transfer ownership.

**Key Points**

- Each phase has defined inputs, outputs (deliverables), and an approval gate.
- Requirements drive tests. Every requirement should be traceable to at least one design element and one test.
- Effort spent on specification and simulation reduces the far more expensive site rework. Actual savings vary by project.
- Safety, cybersecurity, and configuration management run through all phases rather than sitting in one phase.

### Lifecycle Models

**Waterfall (sequential)**

Each phase finishes before the next begins. It suits projects with stable, well-understood requirements and heavy hardware content, since panels and field devices are difficult to change late.

**V-model**

The V-model pairs each definition or design level on the left side with a verification level on the right side. It is the most common framing for industrial automation because it makes the link between requirement and test explicit.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" font-family="Arial, sans-serif" font-size="13">
<title>Automation Project V-Model (svg_diagram)</title>
<rect x="0" y="0" width="900" height="400" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Automation Project V-Model (svg_diagram)</text>
<rect x="30" y="60" width="220" height="46" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="140" y="88" text-anchor="middle" fill="#111111">User Requirements (URS)</text>
<rect x="90" y="140" width="220" height="46" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="200" y="168" text-anchor="middle" fill="#111111">Functional Design (FDS)</text>
<rect x="150" y="220" width="220" height="46" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="260" y="248" text-anchor="middle" fill="#111111">Detailed HW / SW Design</text>
<rect x="340" y="300" width="220" height="46" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="450" y="328" text-anchor="middle" fill="#111111">Build: Panels and Code</text>
<rect x="530" y="220" width="220" height="46" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="640" y="248" text-anchor="middle" fill="#111111">Module / Unit Test</text>
<rect x="590" y="140" width="220" height="46" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="700" y="168" text-anchor="middle" fill="#111111">FAT / Integration Test</text>
<rect x="650" y="60" width="220" height="46" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="760" y="88" text-anchor="middle" fill="#111111">SAT and Commissioning</text>
<line x1="140" y1="106" x2="200" y2="140" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="200" y1="186" x2="260" y2="220" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="260" y1="266" x2="400" y2="300" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="500" y1="300" x2="620" y2="266" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="640" y1="220" x2="700" y2="186" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="700" y1="140" x2="760" y2="106" stroke="#334155" stroke-width="2" marker-end="url(#arr)" />
<line x1="250" y1="83" x2="650" y2="83" stroke="#64748b" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="450" y="77" text-anchor="middle" font-size="11" fill="#111111">verified by</text>
<line x1="310" y1="163" x2="590" y2="163" stroke="#64748b" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="450" y="157" text-anchor="middle" font-size="11" fill="#111111">verified by</text>
<line x1="370" y1="243" x2="530" y2="243" stroke="#64748b" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="450" y="237" text-anchor="middle" font-size="11" fill="#111111">verified by</text>

<text x="450" y="382" text-anchor="middle" font-size="11" fill="`#111111`">Left side: definition and design. Right side: verification and validation. Dashed lines pair each level with its test.</text>

</svg>

**Iterative / hybrid**

Software modules can be developed and simulated in short iterations, while hardware design and procurement follow gated milestones. This hybrid is common in practice. It works best when the interfaces between modules (I/O map, data structures, state definitions) are frozen early, since late interface changes ripple through both software and panels.

| Model | Strength | Weakness | Fit |
| --- | --- | --- | --- |
| Waterfall | Clear gates, predictable documentation | Late discovery of misunderstandings | Fixed-scope machines, regulated plants |
| V-model | Requirement-to-test traceability | Can become paperwork-heavy | Most industrial projects |
| Iterative / hybrid | Early feedback on software behavior | Needs disciplined change control and frozen interfaces | Evolving processes, product-line machines |

### Phase Gates and Flow

A **gate** is a formal review at which a phase's deliverables are checked and approved before the next phase is funded and started.

```mermaid
flowchart TD
    A["Concept and Feasibility"] --> G1{"Gate 1: Scope approved"}
    G1 --> B["Requirements Specification (URS)"]
    B --> G2{"Gate 2: URS signed off"}
    G2 --> C["Functional Design (FDS)"]
    C --> G3{"Gate 3: FDS approved"}
    G3 --> D["Detailed Design and Procurement"]
    D --> G4{"Gate 4: Design frozen"}
    G4 --> E["Panel Build and Software Development"]
    E --> F["Module Tests and FAT"]
    F --> G5{"Gate 5: FAT passed, ship release"}
    G5 --> H["Installation and Pre-commissioning"]
    H --> I["Commissioning: Cold then Hot"]
    I --> J["SAT and Performance Run"]
    J --> G6{"Gate 6: Acceptance and handover"}
    G6 --> K["Closeout and Warranty Support"]
    F -. "defects and changes" .-> C
    I -. "defects and changes" .-> E
```

### Standards and Guidance

Applicable standards depend on the industry, region, and contract. The table lists commonly referenced ones; confirm the current editions that apply to your project.

| Standard / Guidance | Relevance to the lifecycle |
| --- | --- |
| IEC 61131-3 | PLC programming languages (LD, FBD, ST, SFC, IL) and program organization. |
| IEC 60204-1, NFPA 79 | Electrical equipment of machines (documentation, wiring, protective measures). |
| ISO 12100 | Risk assessment and risk reduction for machinery. |
| ISO 13849-1 / -2, IEC 62061 | Safety-related control functions (design and validation). |
| IEC 61508 / IEC 61511 | Functional safety of electrical control systems and of the process industry sector. |
| IEC 62443 | Industrial automation and control system cybersecurity. |
| ISA-88 (IEC 61512) | Batch control models and terminology (recipes, phases, equipment modules). |
| ISA-95 (IEC 62264) | Enterprise-control system integration and levels model. |
| ISA-5.1 | Instrumentation symbols and identification (P&IDs, tag naming). |
| GAMP 5 | Risk-based validation of computerized systems in regulated life-science industries. |
| PLCopen coding guidelines | Recommended structure and naming for IEC 61131-3 programs. |
| ISO 9001, project-management frameworks (for example PMBOK) | Quality management and project governance. |

### Roles and Responsibilities

| Role | Typical responsibility |
| --- | --- |
| Owner / end user | Defines needs, approves URS, accepts the system, operates and maintains it. |
| Project manager | Scope, schedule, budget, risk, communication, change control. |
| Control / PLC engineer | FDS, software design and programming, test scripts, commissioning support. |
| Electrical designer | Schematics, panel layout, cable schedules, power and heat calculations. |
| Instrumentation engineer | Instrument selection, datasheets, calibration, loop checks. |
| Panel builder | Manufactures the control panel to drawings, performs workshop checks. |
| Safety engineer | Risk assessment, safety requirements, safety function validation. |
| IT/OT network engineer | Network architecture, addressing, segmentation, cybersecurity controls. |
| Commissioning engineer | Executes checkout, cold and hot commissioning, tuning, punch-list closure. |
| Operations and maintenance | Reviews HMI/alarms, participates in training, accepts spares and manuals. |

A simple **RACI** matrix (Responsible, Accountable, Consulted, Informed) per deliverable prevents gaps where "everyone assumed someone else did it".

### Phase 1: Concept and Feasibility

**Purpose:** decide whether to proceed, and define the boundaries of the work.

Typical activities:

- Describe the process or machine, its production goals, and the problems being solved (throughput, quality, safety, downtime).
- Identify constraints: existing PLC platform standards, space, utilities, shutdown windows, regulatory requirements.
- Produce a rough I/O count, control architecture options, and a budget and schedule estimate.
- Assess risks: technology maturity, integration with legacy equipment, skill availability, and supply chain lead times.
- Select the platform (PLC family, network, HMI/SCADA) based on owner standards, spare-parts strategy, and lifecycle support.

**Deliverables:** feasibility report, scope statement, preliminary architecture, budget and schedule baseline, initial risk register.

**Example: Preliminary I/O estimate**

For a bottling machine with 12 motors, 34 sensors, 18 valves, and 6 analog measurements, a rough count is:

- Digital inputs: 34 sensors + 12 motor run feedbacks + 8 operator buttons = 54
- Digital outputs: 12 motor contactors + 18 valve solenoids + 6 indicators = 36
- Analog inputs: 6

**Output:** approximately 54 DI, 36 DO, and 6 AI before spares. The estimate is refined during design.

### Phase 2: Requirements Specification

A **User Requirements Specification (URS)** states what the system must achieve from the owner's viewpoint, without prescribing the implementation. A **Functional Design Specification (FDS)**, covered in the next phase, states how the control system will meet those requirements.

**Qualities of a good requirement**

- **Unambiguous:** one interpretation only.
- **Verifiable:** a test can prove it is met.
- **Atomic:** one requirement per statement.
- **Traceable:** has a unique identifier.
- **Feasible and necessary:** achievable within constraints and tied to a need.

Weak: "The system shall respond quickly to a jam."

Strong: "REQ-031: On detecting a jam at Conveyor C2, the system shall stop C2 and upstream conveyors within 1.0 s and raise a high-priority alarm."

**Typical URS content**

- Process description and operating modes (automatic, manual, maintenance, and startup or shutdown behavior).
- Capacity, throughput, product or recipe variants.
- Performance requirements (cycle time, response time, accuracy, availability).
- Safety and environmental requirements.
- Operator interface, alarm, and reporting needs.
- Interfaces to other systems (MES, SCADA, historians, ERP, other machines).
- Data logging, traceability, and audit requirements.
- Cybersecurity requirements: user roles, remote access, patching approach.
- Environmental and installation conditions: temperature, dust, washdown, hazardous area classification.
- Standards, documentation, and language requirements.
- Training, spare-parts, and warranty expectations.

**Requirements Traceability Matrix (RTM)**

The RTM links each requirement forward to design and test, and backward to its source.

| Req ID | Requirement (summary) | FDS ref | Design element | Test ID | Status |
| --- | --- | --- | --- | --- | --- |
| REQ-012 | P-101 starts only if tank level > 20% | FDS 4.2.1 | `FB_Pump` permissive input `LT101_OK` | FAT-014, SAT-006 | Verified in FAT |
| REQ-031 | Jam at C2 stops line within 1.0 s | FDS 5.3.4 | `PRG_Conveyors` jam logic, sensor `PE_204` | FAT-027 | Open |
| REQ-058 | Operator changes recipes with role-based access | FDS 7.1 | HMI user groups, `RecipeMgr` | FAT-041 | Verified |

**Requirement coverage** can be tracked as a simple metric:

$$Coverage = \frac{N_{verified}}{N_{total}} \times 100\%$$

**Example: Coverage**

If 184 of 200 requirements have passed their tests, then $Coverage = 184/200 \times 100\% = 92\%$.

**Output:** 92% requirement coverage, with 16 requirements still open, untested, or failed. The gate criteria usually set the threshold (often 100% of critical requirements).

**Key Points**

- A signed URS is the baseline against which change requests are assessed.
- Requirements with numerical limits (time, accuracy, capacity) need the measurement method stated, or the test will be disputed.
- Include what is out of scope. Unstated assumptions are a major source of disputes.

### Phase 3: Functional Design

The **Functional Design Specification (FDS)** translates requirements into a description of control behavior that programmers, electrical designers, and testers can all use. Its quality determines how much interpretation is left to individuals during programming.

**Typical FDS content**

| Section | Content |
| --- | --- |
| System overview | Architecture, boundaries, equipment list, control hierarchy. |
| Operating modes | Automatic, manual, semi-automatic, maintenance, and mode-transition rules. |
| Equipment modules | Behavior of each motor, valve, drive, PID loop, and other equipment, including permissives and interlocks. |
| Sequences | Step-by-step logic, often as state diagrams or SFC-style tables. |
| Interlocks and permissives | Conditions that prevent or force actions. |
| Alarms and events | Alarm list, priority, setpoints, delays, and operator response. |
| Startup, shutdown, and fault recovery | Normal and abnormal transitions, restart behavior after power loss. |
| Safety functions | Required safety functions and their performance targets (defined by the risk assessment). |
| HMI | Screen list, navigation, control authority, trends, and reports. |
| Communications | Interfaces to drives, robots, remote I/O, other PLCs, and higher-level systems. |
| Data and recipes | Parameters, ranges, defaults, units, and storage. |

**Cause-and-effect matrix**

A cause-and-effect (C&E) matrix is a compact way to specify interlocks. Rows are causes (inputs or conditions), columns are effects (actions), and marks show which causes trigger which effects.

| Cause \ Effect | Stop P-101 | Close XV-101 | Alarm | Trip Heater H-1 |
| --- | --- | --- | --- | --- |
| LSLL-101 (tank low-low level) | X | X | X | X |
| PSHH-102 (discharge pressure high-high) | X |  | X |  |
| E-Stop pressed | X | X | X | X |
| Motor overload (P-101) | X |  | X |  |

**Sequence description example**

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Filling: Start and tank below high level
    Filling --> Mixing: Level reached
    Mixing --> Draining: Mix time elapsed
    Draining --> Idle: Level below low limit
    Filling --> Held: Hold command
    Mixing --> Held: Hold command
    Held --> Filling: Resume in fill
    Held --> Mixing: Resume in mix
    Filling --> Aborted: Fault or stop
    Mixing --> Aborted: Fault or stop
    Draining --> Aborted: Fault or stop
    Aborted --> Idle: Reset and conditions clear
```

**Key Points**

- Write behavior at the level where two engineers would program equivalent logic. Vague statements such as "the pump runs as needed" are not testable.
- Define what happens on power loss, communication loss, sensor failure, and operator intervention, since these abnormal conditions are usually omitted from first drafts.
- Do not put safety functions only in the FDS narrative. Safety requirements come from a risk assessment and are designed and validated as separate safety functions with their own required performance level or integrity level.

### Phase 4: Detailed Design

Detailed design produces the documents from which the system is built, both hardware and software.

#### Hardware and Electrical Design

Deliverables:

- **Electrical schematics** with tag-based cross-references
- **Panel layout drawings** (mounting plate, door, heat considerations, wiring ducts)
- **I/O list** with tags, descriptions, signal types, addresses, ranges, and terminal numbers
- **Bill of materials (BOM)**
- **Cable schedule and termination lists**
- **Power distribution and grounding design**
- **Network architecture and IP/addressing plan**
- **Instrument datasheets and loop diagrams**

**Example: I/O list rows**

| Tag | Description | Type | Range / State | PLC address | Rack/Slot/Ch | Terminal |
| --- | --- | --- | --- | --- | --- | --- |
| LT-101 | Tank 1 level transmitter | AI | 4–20 mA, 0–3 m | `%IW100` | R0/S4/Ch0 | X4:1–2 |
| PE-204 | Jam photo-eye, Conveyor C2 | DI | 24 V DC, PNP | `%IX2.4` | R0/S2/Ch4 | X2:12 |
| XV-101 | Tank 1 inlet valve solenoid | DO | 24 V DC, 0.5 A | `%QX3.1` | R0/S3/Ch1 | X3:7 |

Addressing syntax and notation vary by PLC platform.

**Sizing I/O with spare capacity**

Owners commonly require spare capacity for future changes and for field-wiring mistakes found during commissioning. A commonly used range is 10–25% spare per signal type, but the actual value is set by owner or company standards.

$$N_{installed} \ge N_{required} \times (1 + s)$$

**Example: Module count with 20% spare**

Required points: 96 DI, 64 DO, 48 AI, 32 AO. Module sizes: 16 DI, 16 DO, 8 AI, 8 AO.

| Type | Required | With 20% spare | Module size | Modules | Installed |
| --- | --- | --- | --- | --- | --- |
| DI | 96 | 115.2 → 116 | 16 | 8 | 128 |
| DO | 64 | 76.8 → 77 | 16 | 5 | 80 |
| AI | 48 | 57.6 → 58 | 8 | 8 | 64 |
| AO | 32 | 38.4 → 39 | 8 | 5 | 40 |

**Output:** 26 modules and 312 installed points against 240 required. Because modules come in fixed sizes, the effective spare (30%) exceeds the target.

**Power supply sizing**

Add the maximum current draw of all 24 V DC loads (controller, I/O modules, sensors, HMI, network devices, and outputs), then apply a margin for growth and temperature derating.

$$I_{supply} \ge k_m \times \sum I_{loads}$$

**Example:** total load 14.2 A, margin factor $k_m = 1.25$ (a commonly used practice, not a universal rule), so $I_{supply} \ge 17.75$ A. A 20 A supply would be selected.

**Enclosure heat**

Power lost as heat inside the enclosure raises the internal temperature. A common first approximation for an enclosure that dissipates heat through its surface is:

$$\Delta T = \frac{P_v}{k \cdot A}$$

where $P_v$ is the internal power loss (W), $A$ is the effective heat-radiating surface area (m²), and $k$ is a heat-transfer coefficient (for painted sheet steel, values near 5.5 W/(m²·K) are often quoted). Use manufacturer sizing tools and data for final decisions.

**Example:** $P_v = 180$ W, $A = 2.0$ m², $k = 5.5$ gives $\Delta T = 180/(5.5 \times 2.0) \approx 16.4$ K. If the ambient is 35 °C, the internal air approaches 51 °C, which may exceed the equipment rating and may require ventilation or cooling.

**Timing verification for time-critical requirements**

For a requirement such as "output shall respond to an input within X ms", estimate a worst-case bound:

$$T_{worst} \approx T_{filter} + T_{net,in} + 2\,T_{scan} + T_{net,out} + T_{out}$$

**Example:** input filter 5 ms, network update 2 ms each way, scan time 10 ms, output delay 1 ms:

$T_{worst} \approx 5 + 2 + 20 + 2 + 1 = 30$ ms

**Output:** an estimated 30 ms worst-case response. Actual behavior depends on the PLC's task configuration, I/O update method, and network, so confirm by measurement. Requirements in the range of a few milliseconds, or those tied to personal safety, are typically met with dedicated hardware or safety-rated functions rather than the standard program scan.

#### Software Design

Deliverables:

- **Software architecture:** task structure, program organization units (POUs), libraries, data structures, and communication interfaces
- **Naming and coding standards:** tag naming (aligned with the I/O list), prefixes, comment style, permitted languages, and complexity limits
- **State machine definitions** for sequences
- **Alarm philosophy and list**
- **HMI design:** screens, colors, navigation, user levels
- **Test plan** and test specifications

**Architecture guidance**

- Build **reusable, parameterized function blocks** for repeated equipment (motors, valves, PID loops) and instantiate them per device. This shortens development and lets one tested block serve many devices.
- Separate concerns: input scaling and validation, equipment control, sequencing, alarm handling, and communications in distinct layers.
- Use structured data types (user-defined types or structures) for equipment interfaces, so HMI, PLC logic, and documentation share one definition.
- Keep safety logic in a separate, safety-rated program or controller, distinct from standard logic.
- Define behavior on start-up and after power loss, including retained versus non-retained data.

**Example: Motor control block** (IEC 61131-3 Structured Text; adapt to the target platform)

```iecst
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    xAutoMode   : BOOL;   // TRUE = automatic, FALSE = manual
    xAutoCmd    : BOOL;   // command from sequence
    xManCmd     : BOOL;   // command from HMI / local
    xPermissive : BOOL;   // process permissives satisfied
    xInterlock  : BOOL;   // TRUE = no active interlock (healthy)
    xRunFb      : BOOL;   // motor running feedback
    xReset      : BOOL;   // fault reset request
END_VAR
VAR_OUTPUT
    xRunCmd     : BOOL;   // contactor command
    xRunning    : BOOL;
    xFault      : BOOL;
END_VAR
VAR
    xCmd        : BOOL;
    xLatched    : BOOL;
    tonNoFb     : TON;    // commanded, but no feedback
    tonStopFail : TON;    // not commanded, but feedback present
    rtReset     : R_TRIG;
END_VAR

rtReset(CLK := xReset);

xCmd := (xAutoMode AND xAutoCmd) OR ((NOT xAutoMode) AND xManCmd);
xRunCmd := xCmd AND xPermissive AND xInterlock AND (NOT xLatched);

tonNoFb(IN := xRunCmd AND (NOT xRunFb), PT := T#3S);
tonStopFail(IN := (NOT xRunCmd) AND xRunFb, PT := T#3S);

IF tonNoFb.Q OR tonStopFail.Q THEN
    xLatched := TRUE;
END_IF;

// Reset only when commanded state and feedback agree
IF rtReset.Q AND (xRunFb = xRunCmd) THEN
    xLatched := FALSE;
END_IF;

xFault   := xLatched;
xRunning := xRunFb;
END_FUNCTION_BLOCK
```

This block is a standard-control function. It reports a fault but does not provide a safety function. Stopping a motor to protect people is done with safety-rated devices and logic. Timer behavior, edge detection, and scan-order effects vary by platform.

**Unit test cases for this block**

| Test ID | Condition | Stimulus | Expected result |
| --- | --- | --- | --- |
| UT-M-01 | Auto mode, permissive and interlock OK | `xAutoCmd` = TRUE | `xRunCmd` = TRUE |
| UT-M-02 | Same as UT-M-01, interlock lost | `xInterlock` = FALSE | `xRunCmd` = FALSE |
| UT-M-03 | Commanded, no feedback | Hold `xRunFb` FALSE for over 3 s | `xFault` = TRUE, `xRunCmd` = FALSE |
| UT-M-04 | Fault latched, feedback FALSE | Pulse `xReset` | `xFault` = FALSE |
| UT-M-05 | Not commanded, feedback present | `xRunFb` TRUE for over 3 s | `xFault` = TRUE, reset ignored until feedback drops |
| UT-M-06 | Mode switch during run | Switch manual to auto | No unintended start or glitch in `xRunCmd` |

**Key Points**

- Freeze the interface (I/O list, data structures, state names) at the design gate. Later interface changes require impact analysis on programs, HMI, and documentation.
- Standardization reduces both build effort and commissioning risk, because tested blocks behave the same everywhere.
- Store the software in version control from the first commit. Support for text-based diffs depends on the PLC vendor's tooling; some platforms export to PLCopen XML or text formats, while others rely on project archives.

### Phase 5: Procurement, Panel Build, and Software Development

**Procurement**

- Order long-lead items early (PLC hardware, drives, enclosures, specialized instruments).
- Check compatibility: firmware versions, licensing, communication profiles, and device description files.
- Record serial numbers and firmware versions for the as-built dossier.

**Panel build**

- Build to the released drawings and the applicable electrical standard.
- Perform workshop checks: visual inspection, wire-to-drawing verification, torque checks, continuity, insulation resistance, protective-bonding verification, and functional power-up tests. The exact tests and limits are set by the applicable standard and the project specification.
- Label everything consistently with the drawings and I/O list (wires, terminals, devices).

**Software development**

- Develop against the frozen design, following the coding standard.
- Use **peer review** of code and configuration before formal testing.
- Keep a defect log and link changes to requirement or change-request IDs.
- Build **simulation** capability: simulated I/O, an emulated process model, or a vendor simulator, so logic and sequences can be tested before hardware or process is available.

**Key Points**

- A software review checklist should cover naming, unused code, hard-coded values, retentive data, alarm handling, comments, and adherence to the FDS.
- Do not rely on site commissioning to find logic errors that could have been found in simulation.

### Phase 6: Verification and Factory Acceptance Test (FAT)

**Test levels**

| Level | Scope | Typical environment |
| --- | --- | --- |
| Unit / module test | One function block, one equipment module | Simulator or PLC with forced/simulated inputs |
| Integration test | Modules together, communications, HMI, sequences | Full PLC and HMI with simulated field devices |
| System test / FAT | Complete system against URS/FDS | Panel and controller at the factory or integrator's facility, with simulation or partial real equipment |

A **Factory Acceptance Test (FAT)** is a formal, documented test performed before shipment, attended by the owner or a representative, to show that the system meets the agreed specification.

**FAT preparation**

- Approved **test procedures** with unique test IDs, each linked to requirement IDs.
- Defined **entry criteria** (software frozen and backed up, documents released, calibrated test equipment).
- A controlled software version, recorded by name, version, and checksum or identifier.
- Agreement on **how deviations are classified and closed**.

**Example: FAT test script**

| Field | Content |
| --- | --- |
| Test ID | FAT-027 |
| Requirement | REQ-031: Jam at C2 stops line within 1.0 s and raises high-priority alarm |
| Preconditions | System in automatic, C1–C3 running, jam sensor `PE_204` simulated healthy |
| Steps | 1. Set `PE_204` to jam state. 2. Measure time until C1–C3 command outputs go FALSE. 3. Observe HMI alarm. |
| Expected result | All three conveyors stopped within 1.0 s; alarm "C2 Jam" priority High displayed and logged |
| Actual result | (recorded during test) |
| Pass / Fail | (recorded) |
| Witness / date | (signatures) |

**Deviation (punch list) classification**

| Class | Definition | Typical action |
| --- | --- | --- |
| Critical | Prevents safe or intended operation, fails a critical requirement | Must be fixed and retested before shipment or acceptance |
| Major | Significant function affected, workaround possible | Fix and retest, or documented owner-approved concession with deadline |
| Minor | Cosmetic or low-impact | Fix before or by agreed date, often after handover |

**Key Points**

- Test abnormal conditions on purpose: sensor failure, communication loss, power cycle, out-of-range values, wrong operator sequence, and simultaneous events.
- Test alarms and HMI navigation and permissions. They are frequently under-tested.
- After every fix, run regression tests on affected areas. Changes can break previously passing behavior.
- Back up the tested project and record its version identifier. Any change after FAT is a controlled change.

### Phase 7: Installation and Pre-commissioning

**Installation**

- Mount panels, field devices, and instruments per the installation drawings.
- Install cable trays, glands, and cables, segregating power from signal cables as required by the design.
- Terminate cables, verify shield and earthing arrangements, and label both ends.
- Install network infrastructure and configure devices per the IP plan.

**Pre-commissioning (static checks, before the process is energized)**

Pre-commissioning checks are performed with the equipment de-energized or under controlled conditions, and follow site safety procedures including lockout/tagout (LOTO) and permit-to-work systems.

1. **Mechanical completion check:** equipment installed and supported per drawings.
2. **Visual and workmanship inspection:** terminations, labeling, cable routing.
3. **Continuity and wiring checks** to the drawings.
4. **Insulation resistance and earth-continuity tests**, with values per the applicable standard and project specification.
5. **Power supply verification:** voltage levels, phase sequence, protective devices ratings and settings.
6. **Instrument calibration and configuration checks** (ranges, units, scaling).
7. **Network verification:** cabling tests, link status, addressing, device naming.
8. **Safety circuit inspection:** wiring and device installation checked before any function test.

**Key Points**

- Never energize equipment until installation checks are signed off and the area is declared safe.
- Discrepancies between drawings and installed wiring are recorded on **redline (as-built) drawings** as they are found.

### Phase 8: Commissioning

**Commissioning** is the progressive, documented bringing of the installed system into operation. It is commonly divided into stages.

```mermaid
flowchart LR
    A["Pre-commissioning: static checks"] --> B["Power-up and controller checkout"]
    B --> C["I/O and loop checkout"]
    C --> D["Cold commissioning: no process material"]
    D --> E["Hot commissioning: with process material"]
    E --> F["Tuning and optimization"]
    F --> G["Performance and reliability run"]
    G --> H["Site Acceptance Test"]
    D -. "wiring or logic fault" .-> C
    E -. "sequence or tuning issue" .-> D
```

#### Power-Up and Controller Checkout

- Energize the control panel with outputs disabled or field loads isolated where practical.
- Check PLC status, module diagnostics, firmware versions, time synchronization, and network health.
- Download the released program version, then compare to the archive to confirm the correct version is running.
- Verify that the safety controller configuration and its checksum or signature match the approved design.

#### I/O and Loop Checkout

An **I/O checkout** (also called point-to-point or loop check) confirms that each signal works from the field device through wiring and PLC address to the HMI or SCADA display and back.

| Signal type | Typical check |
| --- | --- |
| Digital input | Actuate the field device (or simulate at the device) and confirm the correct PLC bit and HMI state. |
| Digital output | Force or command the output and confirm the correct actuator responds (with safe conditions established). |
| Analog input | Apply or simulate values at several points (for example 0%, 25%, 50%, 75%, 100% of range) and compare the PLC engineering value and HMI reading. |
| Analog output | Command values and confirm actuator position or drive speed against the command. |
| Network devices | Confirm communications status, data mapping, and fault behavior on device disconnection. |

**Example: Analog scaling check**

For a level transmitter with 4–20 mA representing 0–3 m:

$$L = 3 \times \frac{I - 4}{16}$$

At $I = 12$ mA, $L = 3 \times 8/16 = 1.5$ m.

**Output:** the PLC and HMI should show about 1.5 m at 12 mA, within the loop's accuracy tolerance. Any mismatch indicates a scaling, range, or wiring problem.

**Key Points**

- Record every point's result on a checklist or loop sheet, with the date, tester, and instrument used.
- Correct wiring or tag errors on the drawings and I/O list at the same time, so documentation matches the installed system.

#### Cold Commissioning

**Cold commissioning** operates the equipment without process material or product, to prove mechanical and control functionality safely.

- Motor **rotation direction** check (bump test) with the load uncoupled where required.
- Valve stroke tests: full open/close, feedback confirmation, and travel times.
- Drive parameter verification, ramps, limits, and local/remote control.
- Interlock and permissive testing against the C&E matrix.
- Alarm and trip testing: confirm setpoints, delays, priorities, and HMI text.
- Manual-mode operation of each equipment module, then sequence dry-runs in automatic.
- Emergency stop and safeguarding function tests by trained personnel.
- Communication-loss and power-cycle behavior.

#### Hot Commissioning

**Hot commissioning** introduces actual process material or product, and often involves live utilities and real loads.

- Run sequences with real material, initially at reduced rate.
- **Tune PID loops** based on real process dynamics. Confirm stability, overshoot, and disturbance response. Tuning methods (step-response, relay auto-tune, or vendor tools) are chosen by loop type and process risk.
- Verify recipe handling, batch or product changeovers, and quality checks.
- Adjust timers, ramp rates, and setpoints against measured process behavior.
- Verify alarm rationalization with operators, removing nuisance alarms and adding missing ones.
- Confirm data logging, reports, and integration with higher-level systems.

#### Performance and Reliability Run

A **performance run** demonstrates that the system meets its throughput, quality, and availability requirements under production conditions. Duration and pass criteria come from the contract. Runs of tens of hours to several days are common, but this is project-specific.

$$Availability = \frac{T_{operating}}{T_{operating} + T_{downtime}}$$

**Example:** during a 72 h run the system operates 69.5 h with 2.5 h of downtime from system faults:

$Availability = 69.5/(69.5 + 2.5) \approx 96.5\%$

**Output:** 96.5% measured availability. The contractual criterion (for example a target percentage, and whether operator- or process-caused stops are excluded) must be defined before the run, not afterwards.

#### Safety Function Validation During Commissioning

- Each safety function is tested against its specification: trip points, stop times, reset behavior, and fault reactions.
- Measured stopping times and distances are recorded, since the safeguard placement calculations depend on them.
- Validation records show the tested software or configuration version and the tester.
- Any change to a safety function, safety parameter, or safeguarded process invalidates prior results until re-validated.
- Safety validation is done by competent persons following the applicable standard and legal requirements for the region and machine type.

### Phase 9: SAT, Handover, and Closeout

**Site Acceptance Test (SAT)**

The SAT is a formal test on site, similar in structure to the FAT but with the installed system and real process. It demonstrates that the system meets the URS and FDS in its real environment, and it usually triggers the owner's acceptance and contractual milestones. Tests that were already proven at FAT may be sampled or repeated in reduced form, depending on the agreement.

**Handover package**

| Deliverable | Content |
| --- | --- |
| As-built drawings | Schematics, panel layouts, loop diagrams, network diagrams updated with redlines |
| Final I/O list | Verified tags, addresses, ranges, and terminals |
| Software archive | Final PLC, HMI, drive, and network configurations with version identifiers |
| Source and library documentation | Function block descriptions, data structure definitions, interface documents |
| Test records | FAT and SAT results, loop check sheets, calibration certificates, safety validation reports |
| Operation and maintenance manuals | Startup, shutdown, fault recovery, backup and restore procedures |
| Spare-parts list | Recommended spares with part numbers and quantities |
| Licenses and credentials | Software licenses and access credentials transferred per the owner's security policy |
| Training materials and records | Operator and maintenance training content and attendance |
| Open-items list | Remaining punch-list items with owners and due dates |

**Training**

- **Operators:** normal operation, alarm response, mode changes, recovery from common faults.
- **Maintenance staff:** diagnostics, module replacement, backup and restore, network troubleshooting, calibration routines.
- **Engineers:** program structure, standards, version control, and change procedure.

**Closeout**

- Close or formally transfer all punch-list items.
- Hold a lessons-learned review, capturing issues, estimating errors, and reusable improvements.
- Begin the warranty period per the contract, with a defined process for reporting and correcting defects.
- Hand over a documented, tested **backup** of every controller and device configuration.

### Cross-Cutting Practices

#### Configuration and Change Management

- Maintain a **single controlled source** for each software and configuration artifact, with version numbers, change descriptions, author, and date.
- Any change after a baseline (URS, FDS, design freeze, FAT, SAT) goes through a **change request**: description, reason, impact on scope, schedule, cost, safety, and tests, then approval before implementation.
- Log online changes (edits made while the PLC runs) and reconcile them into the master project afterward. Unrecorded online edits are a frequent cause of archive mismatch.
- Compare the running program with the archive at handover and after any maintenance.

**Example: Change impact checklist**

- Which requirements, FDS sections, drawings, I/O list entries, HMI screens, and test scripts change?
- Is any safety function or alarm affected?
- Which tests must be repeated (regression scope)?
- Does the change alter cybersecurity exposure, such as new remote access or new network device?

#### Cybersecurity

- Identify assets, network zones, and conduits early, and reflect them in the network design (segmentation between control and enterprise networks, controlled remote access).
- Configure role-based access on PLCs, HMIs, engineering workstations, and network equipment. Replace default credentials before handover.
- Define patching, backup, malware-protection, and removable-media procedures suitable for the control environment.
- Include security testing and documentation in acceptance where the contract or IEC 62443-based requirements call for it.

#### Quality and Documentation Control

- Use document numbering, revision control, and approval workflows for every deliverable.
- Use **redline discipline**: every field change is marked on the drawings, and finally incorporated into as-built documents.
- Hold periodic design reviews and checklists at gates. Independent review of safety-related design is common practice.

#### Regulated Industries (Validation Context)

In regulated environments such as pharmaceuticals, the automation lifecycle is aligned with a formal validation approach (for example GAMP 5). Typical qualification stages map to the lifecycle as follows:

| Validation stage | Lifecycle counterpart |
| --- | --- |
| Installation Qualification (IQ) | Verifies correct installation, components, versions, and documentation. |
| Operational Qualification (OQ) | Verifies functions operate across their specified ranges, similar in content to FAT and functional SAT. |
| Performance Qualification (PQ) | Verifies consistent performance under actual production conditions. |

Additional requirements for electronic records, audit trails, and data integrity apply depending on the regulator and product. Confirm the specific expectations with the owner's quality organization.

### Project Management Essentials

**Work Breakdown Structure (WBS)**

Break the project into deliverables: engineering documents, hardware, software modules, test packages, installation scopes, commissioning areas, and training. Estimate each element and assign an owner.

**Schedule**

Indicative share of total project effort by phase (illustrative only; **[Inference]** actual proportions vary widely by project type, size, and standardization):

| Phase group | Illustrative share of effort |
| --- | --- |
| Specification and functional design | 10–20% |
| Detailed design and procurement | 20–30% |
| Build, programming, and FAT | 25–35% |
| Installation and commissioning | 20–30% |
| Documentation, training, and closeout | 5–10% |

Commissioning often has the least schedule flexibility because it depends on plant availability, utilities, and other trades. Protect it by finishing FAT thoroughly and by preparing checklists in advance.

**Risk management**

| Risk | Typical mitigation |
| --- | --- |
| Ambiguous or changing requirements | Formal URS sign-off, change control, frozen interfaces |
| Late equipment delivery | Early ordering of long-lead items, tracked delivery dates, alternates |
| Integration with third-party equipment | Early interface specifications, communication tests at FAT, vendor support during commissioning |
| Insufficient site access or shutdown window | Detailed commissioning plan agreed with operations, off-site preparation |
| Skills and staffing | Standardized code, training, documented handover |
| Safety and compliance gaps | Early risk assessment, independent review, documented validation |

**Earned Value Management (EVM)** quantifies schedule and cost performance.

$$SPI = \frac{EV}{PV}, \qquad CPI = \frac{EV}{AC}$$

Where $EV$ is the value of work actually completed, $PV$ is the value of work planned to date, and $AC$ is the actual cost to date.

**Example:** measured in person-hours, $PV = 1200$, $EV = 1000$, $AC = 1100$.

- $SPI = 1000/1200 \approx 0.83$ (behind schedule)
- $CPI = 1000/1100 \approx 0.91$ (over budget)

**Output:** the project is running at about 83% of planned progress while spending about 10% more than the value earned. Values below 1.0 signal the need for corrective action.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Constant scope disputes late in the project | Vague or unsigned requirements | Formal URS, RTM, change control; refuse untracked changes |
| Many logic defects found on site | FAT skipped or shallow, no simulation | Simulate the process, test abnormal cases at FAT |
| I/O checkout takes far longer than planned | I/O list errors, drawing mismatches, unlabeled wiring | Verify wiring to drawings in the workshop, maintain redlines, use structured checklists |
| Software on site differs from the tested version | Uncontrolled online edits or wrong download | Version identifiers, compare/checksum before and after commissioning, change log |
| Nuisance alarms during hot commissioning | Alarm limits copied without process input, no alarm philosophy | Rationalize alarms with operators, apply delays and priorities |
| Loops oscillate or respond slowly | Poor tuning, sensor noise, valve stiction | Retune, check instrument and actuator health, review filtering |
| Communication faults with third-party devices | Wrong device descriptions, addressing, byte order, or duplicate IPs | Test with real devices early, document interface details, use network diagnostics |
| Safety function fails validation | Untested assumptions, incorrect device wiring, missing configuration | Retest against the specification, correct, re-validate the entire function |
| Handover disputes | Missing documentation, undefined acceptance criteria | Handover checklist defined in contract, staged document reviews |

### Lifecycle Checklist

- Scope, budget, and platform selection approved at Gate 1
- URS signed off, with unique requirement IDs and measurable criteria
- FDS covers modes, sequences, interlocks, alarms, abnormal conditions, and interfaces
- Risk assessment done and safety requirements defined before design freeze
- I/O list, drawings, network plan, and software architecture reviewed and frozen
- Spare capacity, power, and heat calculations documented
- Coding standard applied, peer reviews performed, software under version control
- Unit and integration tests executed, with test scripts traced to requirements
- FAT completed, deviations classified and closed, released software version recorded
- Installation inspected, pre-commissioning checks signed off under safe-work procedures
- I/O and loop checkout completed and documented
- Cold and hot commissioning completed, loops tuned, alarms rationalized
- Safety functions validated on the installed system
- Performance run and SAT passed against agreed criteria
- As-built documents, software archives, manuals, and training records delivered
- Cybersecurity settings and credentials handed over per the owner's policy
- Change management, backup, and support process established for operation

**Conclusion**

The automation project lifecycle turns a business need into a running, documented, maintainable control system by moving through requirements, design, build, verification, installation, and commissioning. Each phase reduces uncertainty for the next: a testable URS enables a precise FDS, a precise FDS enables consistent design and programming, and thorough simulation and FAT reduce the risk and cost of site commissioning. Safety validation, cybersecurity, and disciplined configuration and change management run through every phase, and acceptance is complete only when the system, its documentation, and its people are ready for production. Specific deliverables, test durations, standards, and acceptance criteria vary by industry, region, contract, and owner standards, so they should be confirmed for each project.

**Related Topics**

- Writing testable requirements and building a traceability matrix
- Cause-and-effect matrices and interlock design
- Alarm management and rationalization
- Virtual commissioning and process simulation
- PLC coding standards and reusable function block libraries
- Version control and configuration management for PLC projects
- Functional safety lifecycle (risk assessment, safety requirements, validation)
- Cybersecurity lifecycle and IEC 62443 zones and conduits
- PID loop tuning during hot commissioning
- Validation in regulated industries (IQ, OQ, PQ)
- Project scheduling, risk registers, and earned value management
- Technical documentation, as-built control, and handover packages