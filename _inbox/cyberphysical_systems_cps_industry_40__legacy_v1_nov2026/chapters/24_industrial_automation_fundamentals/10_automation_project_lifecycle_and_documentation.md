## Automation Project Lifecycle and Documentation


### Overview

An **automation project lifecycle** is the ordered set of phases, decision gates, and deliverables that takes an automation system (PLC/DCS control, SCADA/HMI, instrumentation, drives, robots, networks, safety systems, and MES interfaces) from a business need to long-term operation and eventual retirement. **Documentation** is the information backbone of that lifecycle. It records what was required, what was designed, how it was built, how it was tested, how it must be operated and maintained, and how it has changed.

In **Cyber-Physical Systems (CPS)** and **Industry 4.0** plants, the cyber layer (software, networks, data models) and the physical layer (machines, processes, field devices) must be engineered together. Documentation is therefore no longer only paper: it is increasingly structured, machine-readable engineering data that feeds simulation, digital twins, asset registers, and analytics.

**Key Points**

- Automation projects fail more often from unclear requirements, uncontrolled change, and weak testing than from technology limits.
- Every lifecycle phase has defined **inputs, outputs, reviewers, and an approval gate**. Skipping a gate moves cost and risk into commissioning, where they are most expensive.
- Requirements, design, test cases, and as-built records must be **traceable** to each other.
- Safety, cybersecurity, and (in regulated industries) validation lifecycles run **in parallel** with the engineering lifecycle and are not add-ons at the end.
- The handover package (as-built documents, software backups, spares, training, and asset data) determines how well the system can be operated and maintained for decades.

---

### Foundational Terms

| Term | Concise Definition |
| --- | --- |
| **URS** | User Requirement Specification: what the owner needs, expressed in operational and business terms. |
| **FDS / FS** | Functional Design (or Functional) Specification: how the system will meet the URS functionally (control strategy, interlocks, modes, alarms). |
| **SDS** | Software (or System) Design Specification: structure of programs, data, interfaces, and hardware configuration. |
| **FEED** | Front-End Engineering Design (basic design): early engineering that fixes scope, architecture, and cost estimate before detailed design. |
| **P&ID** | Piping and Instrumentation Diagram: schematic of process equipment, piping, instruments, and control loops. |
| **I/O list** | Master list of every input and output signal (tag, type, range, location, and alarm or interlock role). |
| **C&E matrix** | Cause and Effect matrix: table mapping initiating conditions (causes) to system actions (effects). |
| **FAT / SAT / SIT** | Factory Acceptance Test (at vendor site), Site Acceptance Test (on site with the real plant), Site Integration Test (multi-system integration). |
| **IQ / OQ / PQ** | Installation, Operational, and Performance Qualification, used in regulated (GxP) industries. |
| **MOC** | Management of Change: controlled process for reviewing, approving, implementing, and documenting any change. |
| **HAZOP** | Hazard and Operability study: structured team review of process deviations. |
| **SIL / LOPA** | Safety Integrity Level (discrete level of risk reduction for a safety function) / Layer of Protection Analysis (semi-quantitative method for allocating risk reduction). |
| **SRS** | Safety Requirements Specification: required safety functions and their integrity levels. |
| **As-built** | Documentation updated to reflect the system exactly as installed and commissioned. |
| **Punch list** | List of outstanding defects or incomplete items found during inspection or testing, with owners and priorities. |
| **VDR / SDRL** | Vendor Document Requirements / Supplier Data Requirements List: contractual list of documents a supplier must deliver. |
| **Baseline** | A formally approved, version-controlled snapshot of documents and software against which later changes are measured. |

---

### Lifecycle Models and Governing Standards

No single model fits every project. Process plants often use a **stage-gate waterfall** with a V-model for verification, discrete machine builders often use **iterative or agile hybrids** for software within a gated mechanical and electrical schedule, and modernization (brownfield) projects add phased cutover planning.

| Model / Standard | Scope | Notes |
| --- | --- | --- |
| **Waterfall / stage-gate** | Sequential phases with approval gates | Predictable for stable requirements; late discovery of defects if testing is deferred |
| **V-model (VDI 2206 for mechatronic systems)** | Each design level paired with a verification level | Basis for traceability between requirements and tests [Unverified: confirm current edition of VDI 2206] |
| **Agile / iterative hybrid** | Short software iterations inside a gated project | Works when simulation is available so software can be tested before hardware exists |
| **ISO/IEC/IEEE 15288** | Generic systems life cycle processes | Framework for systems engineering |
| **ISO/IEC/IEEE 29148** | Requirements engineering | Qualities of good requirements and specification structure |
| **IEC 61511 / IEC 61508** | Safety lifecycle (process industry / generic) | Hazard analysis, SRS, design, validation, operation, modification, decommissioning |
| **IEC 62443** | Industrial cybersecurity | Risk assessment, zones and conduits, secure development, integration and maintenance |
| **ISA-95 / IEC 62264** | Enterprise-control integration | Defines levels and information exchange between control and MES/ERP |
| **ISA-88 / IEC 61512** | Batch control | Recipes, procedural control models |
| **IEC 62381** | FAT, SAT, and SIT in the process industry | Framework for acceptance testing |
| **IEC 62337** | Commissioning of electrical, instrumentation, and control systems | Phases and milestones for commissioning |
| **GAMP 5** | Computerized system validation in pharma and life sciences | Risk-based, category-based validation approach [Unverified: confirm edition (original or second edition)] |

Standards, editions, and regional enforcement change, so confirm current versions for the target industry and market [Unverified: edition-specific].

```mermaid
flowchart LR
    URS[User Requirements URS] --> FDS[Functional Design FDS]
    FDS --> SDS[Detailed and Software Design SDS]
    SDS --> IMP[Implementation: programming, panel build]
    IMP --> UT[Module and unit tests]
    UT --> IT[Integration tests]
    IT --> FAT[System test: FAT]
    FAT --> SAT[Site acceptance: SAT and commissioning]
    SAT --> OPS[Operation and maintenance]
    URS -. validated by .-> SAT
    FDS -. verified by .-> FAT
    SDS -. verified by .-> IT
    IMP -. verified by .-> UT
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1060 250" width="100%" font-family="Arial, Helvetica, sans-serif" font-size="12">
<text x="530" y="18" text-anchor="middle" font-size="16" font-weight="bold" fill="#111">Automation Project Lifecycle (svg_diagram)</text>
<rect x="20" y="28" width="1016" height="24" fill="#f3f3f3" stroke="#999" stroke-width="1" />
<text x="528" y="45" text-anchor="middle" fill="#111">Project management | Risk and safety lifecycle | Cybersecurity lifecycle | Quality and document control (continuous)</text>
<g stroke="#333" stroke-width="1.5">
<rect x="20" y="70" width="128" height="60" fill="#eef3fb" />
<rect x="168" y="70" width="128" height="60" fill="#eef3fb" />
<rect x="316" y="70" width="128" height="60" fill="#eef3fb" />
<rect x="464" y="70" width="128" height="60" fill="#fdf1e3" />
<rect x="612" y="70" width="128" height="60" fill="#e9f6ec" />
<rect x="760" y="70" width="128" height="60" fill="#e9f6ec" />
<rect x="908" y="70" width="128" height="60" fill="#f6eaf6" />
<line x1="148" y1="100" x2="166" y2="100" marker-end="url(#lc_arr)" />
<line x1="296" y1="100" x2="314" y2="100" marker-end="url(#lc_arr)" />
<line x1="444" y1="100" x2="462" y2="100" marker-end="url(#lc_arr)" />
<line x1="592" y1="100" x2="610" y2="100" marker-end="url(#lc_arr)" />
<line x1="740" y1="100" x2="758" y2="100" marker-end="url(#lc_arr)" />
<line x1="888" y1="100" x2="906" y2="100" marker-end="url(#lc_arr)" />
<polyline points="972,176 972,214 84,214 84,178" fill="none" stroke-dasharray="6,4" marker-end="url(#lc_arr)" />
</g>
<g fill="#111" text-anchor="middle" font-weight="bold">
<text x="84" y="96">Concept and</text><text x="84" y="112">Feasibility</text>
<text x="232" y="96">Basic Design</text><text x="232" y="112">(FEED)</text>
<text x="380" y="96">Detailed</text><text x="380" y="112">Design</text>
<text x="528" y="96">Build and</text><text x="528" y="112">Program</text>
<text x="676" y="96">Factory</text><text x="676" y="112">Acceptance</text>
<text x="824" y="96">Install, SAT</text><text x="824" y="112">Commission</text>
<text x="972" y="96">Operate and</text><text x="972" y="112">Maintain</text>
</g>
<g fill="#333" text-anchor="middle" font-size="11">
<text x="84" y="150">Business case</text><text x="84" y="164">URS, risk screen</text>
<text x="232" y="150">P&amp;IDs, C&amp;E, cost</text><text x="232" y="164">architecture</text>
<text x="380" y="150">Schematics, I/O list</text><text x="380" y="164">FDS, SDS</text>
<text x="528" y="150">Panels, PLC/HMI</text><text x="528" y="164">code, unit tests</text>
<text x="676" y="150">FAT protocol</text><text x="676" y="164">punch list</text>
<text x="824" y="150">Loop checks</text><text x="824" y="164">SAT report</text>
<text x="972" y="150">As-built, manuals</text><text x="972" y="164">MOC records</text>
</g>
<text x="528" y="236" text-anchor="middle" fill="#111">Lessons learned, change requests, and modernization feed back into the next concept phase</text>
</svg>

---

### Phase-by-Phase Overview

| Phase | Primary Goal | Key Inputs | Key Outputs | Typical Gate Decision |
| --- | --- | --- | --- | --- |
| **1. Concept / feasibility** | Justify and scope the project | Business needs, process knowledge, constraints | Business case, high-level URS, preliminary risk screening, budget range | Go / no-go to FEED |
| **2. Basic design (FEED)** | Fix architecture and scope | URS, process design, standards | Control philosophy, P&IDs, preliminary I/O count, architecture drawing, cost estimate, schedule | Approve scope and budget |
| **3. Detailed design** | Produce build-ready design | FEED package, vendor data | FDS, SDS, schematics, I/O list, instrument datasheets, cable schedule, panel layouts, alarm philosophy | Issue for construction/build |
| **4. Procurement and build** | Obtain and assemble hardware and software | Approved design, vendor documents | Panels built, software developed, unit tests, vendor documents | Ready for FAT |
| **5. Factory acceptance test** | Prove the system against specification before shipping | FAT protocol, simulation or test rig | FAT report, punch list, signed release for shipment | Release to site |
| **6. Installation, SAT, commissioning** | Install, verify, and start up on the real plant | Delivered system, site readiness | Loop checks, SAT report, performance test, updated punch list | Acceptance and start-up approval |
| **7. Handover and operations** | Transfer to operations and maintain | Accepted system | As-built package, software backups, spares, training records, support agreement | Final acceptance, warranty start |
| **8. Modernization / decommissioning** | Extend life, migrate, or retire | Operating data, obsolescence status | Migration plan or decommissioning records | Authorize change or retirement |

#### Phase 1: Concept and Feasibility

- Define **business objectives** (throughput, quality, cost, safety, compliance) and measurable **success criteria**.
- Capture **constraints**: existing standards, installed base (brownfield versus greenfield), shutdown windows, budget, regulatory regime, site cybersecurity policy.
- Perform an early **risk screen** covering process hazards, operational risk, cybersecurity exposure, and technical novelty.
- Produce a **high-level URS** and a **rough order of magnitude estimate**.

#### Phase 2: Basic Design (FEED)

- Choose the **control architecture**: PLC versus DCS, centralized versus distributed, remote I/O topology, safety system separation, network topology, and integration with MES/ERP per the ISA-95 level model.
- Develop the **control philosophy**: operating modes (automatic, semi-automatic, manual, maintenance), startup and shutdown sequences, alarm management approach, and degraded-mode behavior.
- Produce **P&IDs** (or machine layout diagrams for discrete systems), preliminary **I/O count**, and **instrument and equipment lists**.
- Run preliminary **HAZOP or equivalent hazard studies** and begin the safety lifecycle: identify safety functions that will need a defined SIL.
- Apply a **cybersecurity risk assessment** and define initial zones and conduits.
- Prepare a **cost estimate** with a defined accuracy class (see project controls) and a **schedule** with critical path.

#### Phase 3: Detailed Design

- Convert the control philosophy into a **Functional Design Specification (FDS)**: interlocks, sequences, control loops, modes, alarms, HMI screens, and data exchange.
- Create the **final I/O list**, **instrument datasheets**, **loop diagrams**, **electrical schematics**, **panel layouts**, **cable schedules**, **network drawings**, and **bill of materials**.
- Define the **software architecture**: modules and libraries, naming conventions, state machine templates, communication maps, and alarm and event structure.
- Hold **design reviews** with operations, maintenance, process, safety, and IT/OT security stakeholders before issuing drawings for construction.

#### Phase 4: Procurement and Build

- Issue **RFQs** with technical specifications and **VDRs** that define required documents, formats, and review points. Evaluate bids technically and commercially.
- Track **long-lead items** (large drives, analyzers, safety valves, specialty PLC modules) because they often drive the schedule.
- Build panels to schematics. Perform **panel inspection and testing** (wiring check, insulation and continuity tests, power-up, I/O simulation).
- Develop software using **version control**, **coding standards**, and **module-level tests** in simulation.

#### Phase 5: Factory Acceptance Test (FAT)

- Execute a **written FAT protocol** that traces back to the FDS and URS. Test with the real controller and HMI hardware where possible, with field signals simulated by a test rig or a process simulator.
- Record **results, deviations, and punch items** with owner and due date. Retest after corrections and obtain **signed approval** before shipment.

#### Phase 6: Installation, Site Acceptance Test (SAT), Commissioning

Commissioning is commonly staged as follows:

1. **Mechanical completion**: installation complete and inspected against drawings.
2. **Pre-commissioning (static checks)**: cabling continuity and insulation, power-up, instrument calibration, **loop checks** (signal path from field device to operator screen), valve stroke and direction tests, motor rotation and interlock checks.
3. **Commissioning (dynamic checks)**: run individual equipment with process medium or simulated medium, tune control loops, verify sequences, trip and safety functions.
4. **Start-up and performance test**: run the plant or machine at target rates and prove throughput, quality, and availability criteria.
5. **Acceptance**: sign-off against agreed criteria and handover.

#### Phase 7: Handover and Operations

- Deliver **as-built documentation**, **final software backups**, **configuration files**, **licenses**, **spare parts lists**, **maintenance procedures**, **operator manuals**, and **training records**.
- Establish **backup and restore procedures**, **alarm rationalization records**, and a **support and warranty** arrangement.
- Transition to **operations** with performance monitoring, periodic function tests of safety functions, and a **management-of-change** process.

#### Phase 8: Modernization and Decommissioning

- Monitor **obsolescence** (end-of-life notices for controllers, operating systems, and network components) and plan migrations in controlled stages.
- Reuse documentation and **historical operating data** to specify the replacement. Incomplete as-built records are the largest source of migration risk.
- For decommissioning, record **isolation, data retention, and secure data disposal** actions, and remove or update safety and security records accordingly.

---

### Requirements Engineering and Traceability

**Requirement quality.** A good requirement is **necessary, unambiguous, verifiable, feasible, consistent, and uniquely identified**. Use "shall" for mandatory statements and avoid vague wording ("fast", "user-friendly", "as needed") without a measurable value.

| Weak requirement | Improved requirement |
| --- | --- |
| "The tank level should be controlled well." | "REQ-001: The system shall maintain tank T-101 level between 40% and 60% of span during normal operation with inlet flow variations up to ±20%." |
| "The system shall be safe." | "REQ-002: On a high-high level signal, the system shall close inlet valve XV-101 within 2 s." |
| "Alarms shall be easy to handle." | "REQ-003: The HMI shall require operator acknowledgment for every alarm of priority High or above, and shall log time and user ID." |

**Requirement categories** to cover: functional, performance, interface, operational modes, safety, cybersecurity, environmental, maintainability, data and reporting, regulatory, documentation, and training.

**Traceability.** A **Requirements Traceability Matrix (RTM)** links each requirement to design elements, implementation items, and test cases. Gaps indicate unverified or orphaned requirements.

| Requirement | Design element | Test case | Status |
| --- | --- | --- | --- |
| REQ-001 | FDS 4.2, module `LevelCtrl` | FAT-01, FAT-03 | In test |
| REQ-002 | FDS 6.1, SRS item SF-01 | FAT-02, SAT-01 | In test |
| REQ-003 | FDS 8.3, HMI template | FAT-03 | In test |
| REQ-004 | FDS 4.5, module `PumpDuty` | (none) | Uncovered |

**Example**

The following Python script computes verification status per requirement and highlights uncovered requirements. A status of "VERIFIED" requires at least one test and all linked tests passed.

```python
requirements = {
    "REQ-001": "Tank level between 40 and 60 percent",
    "REQ-002": "Inlet valve closes within 2 s on high-high level",
    "REQ-003": "Operator acknowledges alarms at HMI",
    "REQ-004": "Pump auto-switches to standby on fault",
}

tests = {                      # test case -> requirements it covers
    "FAT-01": ["REQ-001"],
    "FAT-02": ["REQ-002"],
    "FAT-03": ["REQ-001", "REQ-003"],
    "SAT-01": ["REQ-002"],
}

results = {"FAT-01": "PASS", "FAT-02": "PASS",
           "FAT-03": "FAIL", "SAT-01": "NOT_RUN"}

def status_for(req_id):
    linked = [t for t, reqs in tests.items() if req_id in reqs]
    if not linked:
        return "UNCOVERED", "no linked tests"
    outcomes = [results[t] for t in linked]
    detail = ", ".join(f"{t}:{results[t]}" for t in linked)
    if "FAIL" in outcomes:
        return "FAILED", detail
    if all(o == "PASS" for o in outcomes):
        return "VERIFIED", detail
    return "IN PROGRESS", detail

verified = linked_count = 0
for rid in requirements:
    status, detail = status_for(rid)
    if status != "UNCOVERED":
        linked_count += 1
    if status == "VERIFIED":
        verified += 1
    print(f"{rid}: {status} [{detail}]")

total = len(requirements)
print(f"Verified: {verified}/{total}")
print(f"Test coverage: {linked_count}/{total} ({linked_count/total:.0%})")
```

**Output**

```text
REQ-001: FAILED [FAT-01:PASS, FAT-03:FAIL]
REQ-002: IN PROGRESS [FAT-02:PASS, SAT-01:NOT_RUN]
REQ-003: FAILED [FAT-03:FAIL]
REQ-004: UNCOVERED [no linked tests]
Verified: 0/4
Test coverage: 3/4 (75%)
```

A requirement with no test (REQ-004) is a project risk, since nothing proves it works. Real projects maintain the RTM in a requirements tool, spreadsheet, or model-based engineering tool, and export it as evidence for audits.

---

### The Documentation Set

#### Deliverables by Discipline

| Discipline | Typical Documents | Purpose |
| --- | --- | --- |
| **Process / mechanical** | PFD, P&ID, equipment datasheets, line list | Define process and equipment |
| **Instrumentation** | Instrument index, datasheets, loop diagrams, hook-up (installation) drawings, calibration records | Define and trace each field device |
| **Control** | Control philosophy, FDS, SDS, I/O list, C&E matrices, alarm list, interlock logic diagrams, state diagrams | Define behavior |
| **Electrical** | Single-line diagrams, schematics, panel layouts, terminal plans, cable schedule, load list, earthing and bonding drawings | Define power and signal wiring |
| **Network / IT-OT** | Network architecture, IP and VLAN plan, device inventory, firewall rules, zone and conduit diagram | Define communication and security boundaries |
| **Safety** | HAZOP/LOPA records, SRS, SIL verification calculations, proof-test procedures, safety validation plan | Define and prove safety functions |
| **Software** | Source code, libraries, version history, test scripts, software configuration baselines, backups | Preserve and reproduce the running system |
| **HMI / SCADA** | Screen specification, graphics hierarchy, tag database, alarm and event configuration | Define operator interface |
| **Testing** | Test plans, FAT/SAT protocols, test reports, punch lists | Evidence of verification |
| **Operations and maintenance** | Operating procedures, manuals, maintenance plans, spare parts list, training material | Support the operating phase |
| **Project / quality** | Project plan, risk register, RACI, document register, MOC records, meeting minutes | Control the project |

**Standards commonly used for documents** (confirm applicability and edition):

- **ISA-5.1** for instrumentation symbols and identification (tag naming).
- **ISO 10628** for P&ID construction and symbols.
- **IEC 60617** for graphical symbols and **IEC 61082** for document preparation in electrotechnology.
- **IEC 81346** (reference designation) and **IEC 61355** (classification and codes for documents).
- **IEC 82079-1** for instructions for use.
- **IEC 61131-3** for PLC programming languages (Ladder, Function Block Diagram, Structured Text, Sequential Function Chart, Instruction List).

#### I/O List Example

The I/O list is the single most reused document: it drives wiring, PLC addressing, HMI tags, alarm configuration, and loop checks.

| Tag | Description | Signal type | Range / state | Location | PLC address | Alarm / trip | Safety? |
| --- | --- | --- | --- | --- | --- | --- | --- |
| LT-101 | Tank T-101 level | AI 4-20 mA HART | 0–5 m | Field, T-101 | %IW100 | LAH 3.0 m, LAHH 4.0 m | No |
| LSHH-102 | Tank T-101 high-high switch | DI, NC contact | 0 = tripped | Field, T-101 | %IX20.0 | Trip | Yes (SIF) |
| XV-101 | Inlet shutoff valve | DO 24 VDC | 1 = open command | Field, line 101 | %QX30.0 | – | Yes |
| ZSO-101 | XV-101 open limit | DI | 1 = fully open | Field, line 101 | %IX20.1 | Fail-to-open alarm | No |
| P-101 | Feed pump | DO + DI feedback | Run / fault | MCC-1 | %QX30.1 / %IX20.2 | Pump fault | No |
| FT-103 | Outlet flow | AI 4-20 mA | 0–200 m³/h | Field, line 103 | %IW102 | FAL 20 m³/h | No |

Tag names follow a documented convention. A typical pattern is *function letters + loop number* (for example `FIC-103` for a flow indicating controller in loop 103), with area or unit prefixes added where required. The convention must be unique, machine-parsable, and used identically in P&IDs, I/O lists, PLC code, HMI, and the asset register.

#### Control Narrative and Functional Specification Example

A good FDS entry is written as testable behavior. Excerpt for the feed pump duty/standby function:

**Example**

> **4.5 Pump duty/standby (module `PumpDuty`)**
>
> 4.5.1 In Automatic mode, the system shall run one of P-101A/P-101B as duty pump when the outlet flow demand is above 5% of span.
>
> 4.5.2 If the running pump reports a fault (motor protection trip, run feedback lost for more than 3 s after a run command), the system shall raise a High priority alarm and start the standby pump within 5 s.
>
> 4.5.3 The operator shall be able to select duty pump (A, B, or Auto-alternate). In Auto-alternate, the duty role shall swap after each 24 h of accumulated run time.
>
> 4.5.4 In Manual mode, no automatic start shall occur, and the status shall be displayed at the HMI.
>
> 4.5.5 Parameters (3 s feedback delay, 5 s standby start, 24 h alternation) shall be adjustable by users with Engineer privilege only.

Every numbered item above can be tied to a test case in the RTM.

#### Cause and Effect Matrix Example

| Cause \ Effect | Close XV-101 | Stop P-101 | Open drain XV-105 | Alarm to operator |
| --- | --- | --- | --- | --- |
| LSHH-102 (tank high-high) | X | – | – | X |
| LAH-101 (tank high) | – | – | – | X |
| PSLL-110 (discharge pressure low-low) | – | X | – | X |
| ESD push-button | X | X | X | X |

C&E matrices are compact, reviewable by operations and safety teams, and map directly to logic implementation and test scripts.

#### Network and Architecture Documentation

- A **network architecture diagram** shows controllers, switches, firewalls, remote I/O, drives, HMIs, historians, and gateways with IP ranges, VLANs, protocols (for example PROFINET, EtherNet/IP, Modbus TCP, OPC UA), and security zones.
- A **device inventory** records hardware model, firmware version, serial number, license, and owner for every networked device. It supports patching, obsolescence management, and incident response.
- A **zone and conduit diagram** (IEC 62443 style) marks trust boundaries and the allowed flows across them.

#### In-Code Documentation

Source code is documentation, and consistent headers make it auditable.

```iecst
(*==============================================================
  FUNCTION_BLOCK  FB_PumpDuty
  Purpose   : Duty/standby control for two parallel pumps (FDS 4.5)
  Requirement: REQ-004
  Version   : 1.2.0        Date: 2026-09-18      Author: A. Engineer
  Changes   : 1.2.0 Added auto-alternate after 24 h (CR-0042)
              1.1.0 Standby start delay made parameterized (CR-0031)
  Interfaces: See SDS 5.3 (data types, alarms, HMI tags)
==============================================================*)
FUNCTION_BLOCK FB_PumpDuty
VAR_INPUT
    xAuto        : BOOL;     // Automatic mode active
    xDemand      : BOOL;     // Flow demand above threshold
    xFaultA      : BOOL;     // Pump A fault
    xFaultB      : BOOL;     // Pump B fault
    tStandbyDly  : TIME := T#5S;
END_VAR
VAR_OUTPUT
    xRunA        : BOOL;
    xRunB        : BOOL;
    xAlarmFault  : BOOL;
END_VAR
VAR
    xDutyIsA     : BOOL := TRUE;
    tonStandby   : TON;
END_VAR

xAlarmFault := (xDutyIsA AND xFaultA) OR (NOT xDutyIsA AND xFaultB);
tonStandby(IN := xAlarmFault AND xAuto, PT := tStandbyDly);
IF tonStandby.Q THEN xDutyIsA := NOT xDutyIsA; END_IF;
xRunA := xAuto AND xDemand AND     xDutyIsA AND NOT xFaultA;
xRunB := xAuto AND xDemand AND NOT xDutyIsA AND NOT xFaultB;
END_FUNCTION_BLOCK
```

This sketch illustrates traceable headers and parameterization. Production code adds mode handling, run-time accumulation for alternation, interlocks, simulation hooks, and diagnostics.

#### Document Control

- **Numbering scheme**: for example `PROJECT-DISCIPLINE-TYPE-SEQUENCE-REV` such as `P4021-E-SCH-0012-B`. Numbers are unique, never reused, and listed in a **document register**.
- **Revision states** commonly used: *Issued for Review (IFR)*, *Issued for Approval (IFA)*, *Issued for Construction/Use (IFC)*, *As-built (AB)*. Letters or numbers distinguish drafts from approved issues. The convention is project- or company-specific.
- **Review and approval**: every document has an author, reviewer, approver, date, and revision history. Approvals are recorded and attributable.
- **Single source of truth**: a controlled repository (document management system or version-controlled repository) holds approved documents. Local copies are uncontrolled.
- **Retention**: define retention periods per regulatory and contractual needs, including software versions and test evidence.

---

### Configuration and Change Management

**Configuration management** identifies configuration items (documents, drawings, source code, libraries, firmware, parameters), controls their versions, records status, and audits that the running system matches approved baselines.

**Management of Change (MOC)** ensures that every change, even a small program edit, is assessed for safety, operational, cybersecurity, regulatory, and documentation impact before it is made.

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> Submitted: Requester submits change request
    Submitted --> ImpactAssessment: Triage
    ImpactAssessment --> Rejected: Not justified or unsafe
    ImpactAssessment --> Approved: Safety, security, and quality sign-off
    Approved --> Implementation: Work package issued
    Implementation --> Verification: Test per approved plan
    Verification --> Implementation: Test failed
    Verification --> DocumentationUpdate: Test passed
    DocumentationUpdate --> Closed: Baseline updated, backups taken, users informed
    Rejected --> [*]
    Closed --> [*]
```

**Typical MOC record contents**: description and reason, affected items (tags, modules, drawings), safety and cybersecurity impact, test plan, back-out plan, approvers, implementation date, evidence of testing, and confirmation that documents and backups were updated.

**Software configuration practices**

| Practice | Description |
| --- | --- |
| **Version control** | Store source, libraries, configurations, and export formats (such as PLCopen XML where the platform supports it) in a repository with branches and tags |
| **Semantic versioning** | Library and module versions such as MAJOR.MINOR.PATCH to signal compatibility |
| **Baselines** | Tag a release at each gate (FAT-release, SAT-release, as-built) |
| **Offline/online comparison** | Compare the running controller with the approved baseline at defined intervals |
| **Golden backups** | Store verified backups of controllers, HMIs, drives, network devices, and firmware with restore instructions |
| **Access control** | Role-based access, individual accounts, and audit trails on engineering workstations |

**CI practices for control software** (tooling is vendor- and platform-dependent):

| Stage | Purpose |
| --- | --- |
| Static checks | Naming, coding-standard rules, unused variables, interlock presence |
| Build/compile | Compile for target to detect errors early |
| Simulation tests | Run module tests against a simulated plant |
| Consistency checks | I/O list versus program tags versus HMI tags |
| Documentation generation | Generate interface lists and change logs from source |
| Release | Tag baseline, produce signed package and release notes |

---

### Verification and Validation

#### Test Levels

| Level | Where | Scope | Typical Evidence |
| --- | --- | --- | --- |
| **Module / unit test** | Engineering workstation, simulation | Individual function blocks, alarms, modes | Test scripts and logs |
| **Integration test** | Test rig or simulator | Modules together, communications, HMI | Integration report |
| **FAT** | Vendor site | Full system against FDS and URS | Signed FAT protocol, punch list |
| **SAT** | Owner site | System with real field devices and process | Signed SAT protocol |
| **SIT** | Site | Interfaces between multiple systems (for example, DCS, safety system, packages) | Integration records |
| **Performance / availability test** | Site | Throughput, quality, uptime at target conditions | Performance report |
| **Regression test** | After any change | Verify existing functions still work | Test results linked to the MOC |

#### FAT Protocol Template

| ID | Requirement | Test description | Procedure | Expected result | Actual result | Pass/Fail | Witness |
| --- | --- | --- | --- | --- | --- | --- | --- |
| FAT-02 | REQ-002 | High-high level trip | Force LSHH-102 to tripped state | XV-101 de-energizes (closes) within 2 s; alarm at HMI |  |  |  |
| FAT-04 | REQ-004 | Pump fault changeover | Set P-101A running, inject fault | Alarm raised; P-101B starts within 5 s |  |  |  |

A protocol is **prepared before** testing, approved by the owner, executed with witnesses, and any deviation is recorded with a disposition (accept, correct and retest, or change the requirement through MOC).

#### Punch List Priorities

A common classification (project-specific) is:

- **Category A**: must be closed before start-up or shipment (safety-critical or blocks operation).
- **Category B**: must be closed before handover or final acceptance.
- **Category C**: minor or cosmetic items closed within an agreed period.

#### Loop Check Mathematics

A loop check confirms the full signal path. For a transmitter with calibrated range $LRV$ (lower range value) to $URV$ (upper range value) and a 4–20 mA signal $I$:

$$PV = LRV + \frac{I - 4}{16}\,(URV - LRV)$$

For a controller input expressed as raw counts $N$ between $N_{min}$ and $N_{max}$:

$$PV = LRV + \frac{N - N_{min}}{N_{max} - N_{min}}\,(URV - LRV)$$

**Example**

Flow transmitter FT-103 has range 0–200 m³/h. Injecting $I=12$ mA should read $PV = 0 + \tfrac{8}{16}\times 200 = 100$ m³/h. A 5-point check at 4, 8, 12, 16, and 20 mA should display 0, 50, 100, 150, and 200 m³/h within the specified tolerance (a typical project tolerance such as ±0.5% of span is a project-specific decision). Also check **alarm setpoints**, **fail-safe behavior** on wire break (signals below about 3.6 mA are commonly treated as a fault under NAMUR-style conventions [Unverified: threshold depends on device and standard]), and **units and scaling in the HMI**.

#### Availability Acceptance

Performance tests often include an availability requirement:

$$A = \frac{MTBF}{MTBF + MTTR}$$

For $MTBF = 2000$ h and $MTTR = 8$ h, $A = 2000/2008 \approx 0.996$ (99.6%). Contracts must define what counts as downtime, what is excluded (planned maintenance, external causes), and the duration of the test window.

---

### Safety Lifecycle

When automation performs **safety functions** (functions that reduce risk of harm to people, environment, or assets), a dedicated lifecycle applies, described in **IEC 61511** for the process industry and **IEC 61508** generically.

| Stage | Activity |
| --- | --- |
| Hazard and risk assessment | HAZOP, what-if, LOPA to identify scenarios and required risk reduction |
| Allocation of safety functions | Decide which protection layers deliver the reduction; define SIFs with target SIL |
| Safety Requirements Specification | Document each SIF: trigger, action, response time, safe state, SIL, proof-test interval |
| Design and engineering | Select sensors, logic solver, final elements and architecture to meet the SIL |
| Verification | Calculate achieved integrity ($PFD_{avg}$, architecture constraints, systematic capability) |
| Installation, commissioning, validation | Prove each SIF works end-to-end |
| Operation and maintenance | Proof tests, bypass control, demand and failure records |
| Modification | MOC with re-assessment |
| Decommissioning | Controlled removal |

Management of functional safety, verification, and functional safety assessment run across the stages. Competence of personnel is itself a requirement.

**SIL targets (low-demand mode)** correspond to average probability of failure on demand:

| SIL | $PFD_{avg}$ range |
| --- | --- |
| SIL 1 | $10^{-2}$ to $<10^{-1}$ |
| SIL 2 | $10^{-3}$ to $<10^{-2}$ |
| SIL 3 | $10^{-4}$ to $<10^{-3}$ |
| SIL 4 | $10^{-5}$ to $<10^{-4}$ |

**Simplified verification (1oo1 subsystem).** With dangerous undetected failure rate $\lambda_{DU}$ and proof-test interval $T_I$, ignoring diagnostics, repair time, and imperfect proof tests:

$$PFD_{avg} \approx \frac{\lambda_{DU}\,T_I}{2}$$

For a 1oo2 subsystem with a common-cause factor $\beta$:

$$PFD_{avg} \approx \frac{(\lambda_{DU}\,T_I)^2}{3} + \beta\,\frac{\lambda_{DU}\,T_I}{2}$$

**Example**

A high-level trip uses a level switch ($\lambda_{DU}=1\times10^{-6}$ /h), a safety logic solver ($5\times10^{-7}$ /h), and a shutoff valve ($4\times10^{-6}$ /h). The proof-test interval is one year ($T_I = 8760$ h).

- Sensor: $10^{-6}\times8760/2 = 4.38\times10^{-3}$
- Logic solver: $5\times10^{-7}\times8760/2 = 2.19\times10^{-3}$
- Valve (1oo1): $4\times10^{-6}\times8760/2 = 1.752\times10^{-2}$
- Total $\approx 2.4\times10^{-2}$, which falls in the **SIL 1** range.

To reach SIL 2, use two valves (1oo2) with $\beta = 5\%$. Then:

- Valve: $(0.03504)^2/3 + 0.05\times1.752\times10^{-2} \approx 4.1\times10^{-4} + 8.8\times10^{-4} \approx 1.29\times10^{-3}$
- Total $\approx 4.38\times10^{-3}+2.19\times10^{-3}+1.29\times10^{-3} \approx 7.9\times10^{-3}$, within the **SIL 2** range for $PFD_{avg}$.

This arithmetic omits architectural constraints (hardware fault tolerance), diagnostic coverage, systematic capability, and the real failure data of the specific devices, so formal verification uses certified data and the applicable standard. Treat the numbers as an illustration of how architecture and test interval trade off.

---

### Cybersecurity Lifecycle

IEC 62443 spreads security across roles and phases:

| Part (series) | Focus | Lifecycle use |
| --- | --- | --- |
| **62443-2-1** | Asset owner security management program | Policies and procedures for operations |
| **62443-2-4** | Requirements for service providers | Integrator and maintenance provider security practices |
| **62443-3-2** | Security risk assessment and system design | Zones, conduits, target security levels (SL-T) |
| **62443-3-3** | System security requirements | Technical requirements to reach a security level |
| **62443-4-1** | Secure product development lifecycle | Product supplier practices |
| **62443-4-2** | Component requirements | Device-level requirements |

Part numbers and edition status should be confirmed before citing them in contracts [Unverified: edition-specific].

**Project activities**

- **Concept/FEED**: initial risk assessment, partition the system into zones and conduits, set target security levels.
- **Detailed design**: specify firewalls, remote access, authentication, logging, patching approach, backup, and hardening baselines.
- **Build/FAT**: apply hardening, remove default accounts, verify configuration against the baseline, test security functions where possible.
- **SAT/handover**: document accounts and roles, secure remote access procedures, malware and patch management, incident response contacts.
- **Operations**: monitor, patch with testing, review access, rehearse recovery from backup.

Security documentation (asset inventory, network diagrams, firewall rule sets, user and role matrix, patch records) is part of the handover package, and changes to it follow MOC.

---

### Regulated Industries (Validation)

In pharmaceutical, medical device, and some food and cosmetics environments, automation is a **computerized system** subject to validation. Typical elements:

- A **Validation Plan** that defines the approach, deliverables, and responsibilities.
- A **risk-based approach** (GAMP 5 principles) that scales effort to patient and product risk, with categories for standard software, configured software, and custom software that change the amount of testing.
- **Specification and traceability**: URS, functional and design specifications, and a traceability matrix.
- **Qualification**: IQ (installed as specified), OQ (operates as specified across ranges), PQ (performs consistently under real conditions).
- **Data integrity**: attributable, legible, contemporaneous, original, accurate (ALCOA) and extended principles; audit trails, electronic records and signatures (for example 21 CFR Part 11 and EU Annex 11 [Unverified: confirm current regulatory text]).
- **Periodic review and change control** throughout the operating phase.

---

### Project Controls

#### Work Breakdown Structure and Responsibilities

A **WBS** decomposes the project into manageable work packages (design, procurement, panel build, software modules, FAT, installation, commissioning, training, documentation). A **RACI** matrix assigns who is Responsible, Accountable, Consulted, and Informed for each package and deliverable.

#### Schedule

The **critical path** is the longest sequence of dependent tasks. Common automation critical-path items include long-lead hardware, availability of the process plant for installation, final P&ID and I/O list freeze (which gates software and wiring), and commissioning windows. Freezing the I/O list late is a frequent cause of rework in panels and software.

#### Cost Estimation Classes

Estimates improve in accuracy as definition increases. A commonly cited AACE International classification for process industries:

| Class | Project definition | Typical accuracy range (low / high) |
| --- | --- | --- |
| Class 5 | Concept screening | −20% to −50% / +30% to +100% |
| Class 4 | Study or feasibility | −15% to −30% / +20% to +50% |
| Class 3 | Budget authorization (FEED) | −10% to −20% / +10% to +30% |
| Class 2 | Control or bid | −5% to −15% / +5% to +20% |
| Class 1 | Check estimate / bid | −3% to −10% / +3% to +15% |

[Unverified: ranges as commonly cited and vary by industry and recommended practice version.]

#### Earned Value Management

Earned value compares planned and actual progress and cost. With Budget at Completion ($BAC$), Planned Value ($PV$), Earned Value ($EV$), and Actual Cost ($AC$):

$$CPI = \frac{EV}{AC},\qquad SPI = \frac{EV}{PV}$$



$$EAC = \frac{BAC}{CPI},\qquad ETC = EAC - AC,\qquad VAC = BAC - EAC$$

where $CPI$ is the cost performance index, $SPI$ the schedule performance index, $EAC$ the estimate at completion, $ETC$ the estimate to complete, and $VAC$ the variance at completion. The $EAC = BAC/CPI$ form assumes that current cost performance continues, which is one of several standard forecasting methods.

**Example**

An automation project has $BAC = 500$ kUSD. At the status date, the plan called for 50% of the work ($PV = 250$ kUSD), 40% is complete ($EV = 200$ kUSD), and $AC = 230$ kUSD.

- $CPI = 200/230 \approx 0.87$ (over budget)
- $SPI = 200/250 = 0.80$ (behind schedule)
- $EAC = 500/0.8696 \approx 575$ kUSD
- $ETC = 575 - 230 = 345$ kUSD
- $VAC = 500 - 575 = -75$ kUSD

The forecast overrun of about 75 kUSD triggers corrective action: recovery plan, scope review, or reserve release, recorded through change control.

#### Risk Register

Each risk has a description, cause, consequence, owner, **likelihood** and **impact** rating, mitigation, and trigger. A simple score is:

$$Risk\ score = Likelihood \times Impact$$

Typical automation risks: late or changing requirements, immature vendor technology, supply-chain delays, unavailable plant for testing, key-person dependency, interface ambiguity between packages, cybersecurity incidents during commissioning, and incomplete legacy documentation in brownfield work.

**Cost of late defects.** Fixing defects found at commissioning generally costs more than fixing them in design or simulation, because rework affects hardware, wiring, software, and schedule together. The multiplier is often cited as large, but its size varies widely by project [Unverified: magnitude debated]. The practical lesson is to test early through simulation and FAT.

---

### Industry 4.0 and CPS Integration

**Digital thread.** Requirements, design data, software, test evidence, and operational data are linked so that a change can be traced from a requirement to a tag, a code module, a test, and an installed asset. A single engineering data model avoids retyping the same tag in five tools.

| Capability | Description | Typical Technologies |
| --- | --- | --- |
| **Engineering data exchange** | Vendor-neutral exchange of plant and automation structures between tools | AutomationML (IEC 62714), CAEX (IEC 62424), PLCopen XML |
| **Model-based systems engineering** | Models (for example SysML) as the source for requirements and architecture, with generated documents | SysML, requirements tools |
| **Virtual commissioning** | Control software tested against a simulation model of the plant before hardware exists, reducing site commissioning time | Software-in-the-loop, hardware-in-the-loop, process and machine simulators (VDI/VDE 3693 guidance [Unverified: confirm current edition]) |
| **Digital twin** | A synchronized virtual representation of an asset or process for design validation, operator training, what-if analysis, and monitoring | Simulation, data models, historian data |
| **Asset Administration Shell (AAS)** | Standardized digital description of an asset: identity, documents, technical data, submodels | IEC 63278 family, Industry 4.0 platform specifications [Unverified: confirm current specification status] |
| **Modular plants (MTP)** | Process modules delivered with a standardized, machine-readable description for orchestration | Module Type Package, VDI/VDE/NAMUR 2658 [Unverified: confirm current status] |
| **Information handover** | Structured capital project data handed to the operator for asset management | Data standards such as CFIHOS (Capital Facilities Information Handover Specification) |
| **OT DevOps** | Version control, automated tests, and controlled releases for control software and configuration | Git-based workflows, simulation test benches, release pipelines |
| **Operational feedback** | Alarm statistics, downtime, quality, and energy data inform redesign and modernization | OPC UA, MQTT, historians, analytics platforms |

**Structured handover.** Delivering equipment lists, tags, datasheets, and certificates as structured data (instead of PDFs alone) lets the operator load them directly into the maintenance and asset system. Define the **data requirements** (fields, formats, validation rules) in the contract at the start, not at the end.

**AI-assisted engineering.** Tools that generate code or documentation from specifications, or that review documents for inconsistencies, are emerging. Outputs need the same verification, traceability, and approval as human-produced work [Speculation: productivity benefits depend on tool maturity and governance].

---

### Common Pitfalls and Remedies

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Vague or untestable requirements | Disputes at acceptance, scope creep | Write measurable "shall" statements and link each to a test |
| Late I/O list or P&ID freeze | Rework of wiring, software, and HMI | Set a design freeze gate with controlled change afterwards |
| Documentation only at the end | Inaccurate as-builts, missing records | Treat documents as deliverables with owners and dates from the start |
| Skipping simulation before FAT | Defects found at site | Develop and test modules against a plant simulator early |
| Uncontrolled software changes during commissioning | Unknown running version, untested edits | Enforce version control and MOC even under schedule pressure |
| Poor tag naming discipline | Mismatches among drawings, code, HMI | One naming convention, automated consistency checks |
| Unclear responsibilities between vendors | Interface gaps | Interface register, interface control documents, integration test (SIT) |
| Safety functions treated as normal logic | Unverified integrity | Separate SRS, SIL verification, validation tests, proof-test plans |
| Security added after commissioning | Weak architecture, costly retrofit | Risk assessment and zones in FEED; hardening in FAT |
| No backups or incomplete handover | Long recovery after failure | Handover checklist with verified backups, licenses, passwords in a secure vault |
| Training treated as optional | Operator errors, reliance on vendor | Include training plan, materials, and records in scope |
| Ignoring operations in design | Unmaintainable or unusable system | Include operators and maintenance staff in design reviews |

---

### Handover Checklist

| Item | Evidence |
| --- | --- |
| As-built drawings and schematics | Marked-up and re-issued documents with revision control |
| Final I/O list, instrument index, loop diagrams | Reconciled with field and PLC |
| Software source, libraries, project files, licenses | Tagged baseline in repository |
| Controller, HMI, drive, and network backups | Restore tested on spare or test hardware |
| FAT, SAT, and loop check records | Signed protocols and reports |
| Safety validation records and proof-test procedures | SIF test records, SRS and verification calculations |
| Cybersecurity documentation | Asset inventory, network and zone diagrams, accounts and roles, patch baseline |
| Operating and maintenance manuals | Reviewed by operations and maintenance |
| Spare parts list and recommended stock | Approved by maintenance |
| Training records | Attendance and competence confirmation |
| Open punch list and warranty terms | Agreed closure dates and responsibilities |
| Structured asset data | Loaded into the asset management system |

---

### Best Practices

**Key Points**

- Define requirements in measurable terms, give each a unique ID, and trace it to design, code, and test.
- Use stage gates with explicit entry and exit criteria, and do not let schedule pressure bypass them.
- Freeze the I/O list and interfaces early, and place later changes under formal change control.
- Standardize naming, templates, libraries, and alarm philosophy so that design, code, and HMI stay consistent.
- Test as early as possible: unit tests in simulation, integration tests on a rig, and a thorough FAT before shipment.
- Keep safety, cybersecurity, and validation lifecycles integrated with the engineering plan from the first phase.
- Control all software and configuration with version control, baselines, and verified backups.
- Treat documentation as a deliverable with owners and review dates, not a closing task.
- Involve operations, maintenance, and IT/OT security in design reviews so that the system is operable, maintainable, and secure.
- Capture lessons learned at each gate and at project close, and feed them into libraries and templates.
- Deliver handover data in structured, reusable form to support asset management, digital twins, and analytics.
- Plan for obsolescence and modernization from day one by maintaining accurate as-built records and a device and firmware inventory.

---

**Conclusion**

The automation project lifecycle gives structure to a complex, multi-disciplinary effort: requirements are captured, design is reviewed, software and hardware are built and tested, the system is commissioned against agreed acceptance criteria, and knowledge is handed to the people who will run and maintain it. Documentation is the thread that holds this together, linking requirements to designs, tests, changes, and as-built reality. In Industry 4.0 and CPS environments, that thread becomes digital: engineering data flows between tools, simulations validate control logic before hardware exists, and structured handover data feeds digital twins and asset management. Projects that invest in clear requirements, disciplined change control, early testing, integrated safety and security lifecycles, and complete handover consistently deliver systems that are safer, faster to commission, and easier to operate over their full lifetime.

**Related Topics**

- Requirements engineering and model-based systems engineering (SysML)
- HAZOP, LOPA, and SIL verification methods
- Factory and site acceptance test design (IEC 62381)
- Commissioning management and loop checking (IEC 62337)
- PLC software engineering: coding standards, libraries, and unit testing
- Version control and CI/CD for control software
- Virtual commissioning and plant simulation
- AutomationML, CAEX, and engineering data exchange
- Asset Administration Shell and structured information handover (CFIHOS)
- Alarm management and rationalization (ISA-18.2 / IEC 62682)
- IEC 62443 secure development and integration practices
- Computerized system validation and GAMP 5 in regulated industries