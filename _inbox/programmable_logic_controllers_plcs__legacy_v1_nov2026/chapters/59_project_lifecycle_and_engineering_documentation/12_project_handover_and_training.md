## Project Handover and Training


### Overview

**Project handover** is the formal transfer of a completed PLC-based system, together with its documentation, software, spares, responsibility, and knowledge, from the project delivery team to the owner's operations and maintenance organization. **Training** is the structured process that gives operators, maintenance technicians, engineers, and supervisors the competence to run, troubleshoot, and modify the system safely after the project team has left.

Handover is a deliberate event with defined criteria, not just the end of commissioning. A system that passes its Site Acceptance Test (SAT) can still be a poor handover if the backups are missing, the drawings do not match the installation, or nobody on site can diagnose a failed I/O module.

**Key Points**

- Handover transfers four things: **custody** (who is responsible for the system), **assets** (hardware, spares, licenses), **information** (documents, source code, configuration), and **competence** (trained people).
- Handover is controlled by objective, agreed completion criteria and recorded in a signed acceptance document.
- The software handover package must allow the owner to rebuild, restore, and verify the system without the original engineer. A verified restore from backup is stronger evidence than a statement that backups exist.
- Training should be planned from a needs analysis for each audience, delivered on realistic equipment, and verified by assessment, with records kept.
- Safety and cybersecurity information (validation records, bypass rules, proof test procedures, accounts, network rules) is a mandatory part of handover, not an optional extra.
- A post-handover support period (often called **hypercare**) reduces operational risk during the first weeks of live operation.
- Contract terms define the legal effect of acceptance, warranty, and payment milestones. This content is general technical and project management guidance, not legal advice, and contract language should be confirmed with qualified counsel.

### Objectives of Handover

| Objective | Description |
| --- | --- |
| Operational readiness | The owner can start, run, stop, and recover the system in all intended modes |
| Maintainability | Technicians can diagnose and repair faults with the supplied documents, tools, and spares |
| Information completeness | Every document and software artifact required to operate and modify the system is delivered and verified |
| Safety assurance | Safety functions are validated, documented, and understood by those who operate and maintain them |
| Knowledge transfer | Competence is moved from project engineers to the operating organization |
| Contractual closure | Acceptance, punch list, warranty start, and final payment conditions are clearly recorded |
| Continuity | A support structure exists for the warranty and operational period |

### Standards and Reference Frameworks

| Framework | Relevance to Handover and Training |
| --- | --- |
| ISO 21502 | Project management guidance, including closure |
| IEC 82079-1 | Preparation of instructions for use (manuals and user information) |
| IEC 61355-1 | Classification and designation of documents for plants, systems, and equipment |
| IEC 61508 / IEC 61511 | Functional safety lifecycles, including documentation, operation and maintenance, and competence of persons |
| ISO 13849-1 / IEC 62061 | Machinery functional safety, including information for use and validation records |
| IEC 62443 | Industrial control system security, including asset inventory, backup, patch, and account management |
| Applicable machinery or plant legislation | May require technical files, declarations, and instructions for use |

Standards are revised periodically, and legal requirements differ by region and industry. Verify the current edition and the obligations that apply to the specific installation.

### Handover in the Project Lifecycle

Terms vary by contract and industry, so the following definitions are typical rather than universal:

| Term | Meaning |
| --- | --- |
| Mechanical completion | Installation of equipment is finished and inspected |
| Pre-commissioning | Non-energized and basic energized checks (continuity, insulation, loop checks) |
| Commissioning | Functional start-up and tuning of the system with the process |
| Site Acceptance Test (SAT) | Verification at the installation site against agreed acceptance criteria |
| Punch list | List of outstanding defects or incomplete items |
| Provisional acceptance / taking-over | Owner accepts the system for operation, usually with a defined punch list and starting the warranty |
| Hypercare | Intensified support during early live operation |
| Defects liability period (DLP) / warranty | Period in which the supplier must correct defects |
| Final acceptance | Closure of the contract after the warranty period and punch list completion |
| As-built | Documentation updated to reflect the system exactly as installed and programmed |

```mermaid
flowchart TD
    A["Commissioning complete"] --> B["Site Acceptance Test"]
    B --> C{"SAT passed and Category A punch items closed?"}
    C -->|"No"| D["Corrective work and retest"]
    D --> B
    C -->|"Yes"| E["Handover readiness review against checklist"]
    E --> F{"All gate items met?"}
    F -->|"No"| G["Close gaps: documents, backups, training, safety records"]
    G --> E
    F -->|"Yes"| H["Software restore and as-running verification"]
    H --> I["Signed provisional acceptance or taking-over certificate"]
    I --> J["Hypercare support period"]
    J --> K["Warranty / defects liability period"]
    K --> L["Final acceptance and project closure"]
```

The following diagram shows how responsibility typically shifts from the project team to operations over time. The curves are illustrative, not measured data [Inference].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 390" width="620" height="390" role="img" font-family="sans-serif">
<title>Transfer of Responsibility During Handover (svg_diagram)</title>
<text x="310" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Transfer of Responsibility During Handover (svg_diagram)</text>
<rect x="320" y="60" width="105" height="240" fill="#ffe082" opacity="0.35" />
<line x1="80" y1="60" x2="80" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="300" x2="580" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="320" y1="60" x2="320" y2="300" stroke="#888" stroke-width="1" stroke-dasharray="5,4" />
<text x="316" y="75" text-anchor="end" font-size="11" fill="currentColor">Custody transfer</text>
<text x="372" y="100" text-anchor="middle" font-size="11" fill="currentColor">Hypercare support</text>
<polyline points="110,90 215,110 320,190 425,250 530,280" fill="none" stroke="#d9534f" stroke-width="3" />
<polyline points="110,280 215,250 320,190 425,110 530,80" fill="none" stroke="#2b7bb9" stroke-width="3" />
<circle cx="110" cy="90" r="5" fill="#d9534f" />
<circle cx="215" cy="110" r="5" fill="#d9534f" />
<circle cx="320" cy="190" r="5" fill="#d9534f" />
<circle cx="425" cy="250" r="5" fill="#d9534f" />
<circle cx="530" cy="280" r="5" fill="#d9534f" />
<circle cx="110" cy="280" r="5" fill="#2b7bb9" />
<circle cx="215" cy="250" r="5" fill="#2b7bb9" />
<circle cx="425" cy="110" r="5" fill="#2b7bb9" />
<circle cx="530" cy="80" r="5" fill="#2b7bb9" />
<text x="110" y="325" text-anchor="middle" font-size="11" fill="currentColor">Commissioning</text>
<text x="215" y="325" text-anchor="middle" font-size="11" fill="currentColor">SAT</text>
<text x="320" y="325" text-anchor="middle" font-size="11" fill="currentColor">Handover</text>
<text x="425" y="325" text-anchor="middle" font-size="11" fill="currentColor">End of hypercare</text>
<text x="530" y="325" text-anchor="middle" font-size="11" fill="currentColor">Final acceptance</text>
<text x="74" y="304" text-anchor="end" font-size="11" fill="currentColor">Low</text>
<text x="74" y="74" text-anchor="end" font-size="11" fill="currentColor">High</text>
<text transform="translate(28,180) rotate(-90)" text-anchor="middle" font-size="12" fill="currentColor">Share of responsibility</text>
<line x1="150" y1="355" x2="180" y2="355" stroke="#d9534f" stroke-width="3" />
<text x="186" y="359" font-size="12" fill="currentColor">Project team</text>
<line x1="320" y1="355" x2="350" y2="355" stroke="#2b7bb9" stroke-width="3" />
<text x="356" y="359" font-size="12" fill="currentColor">Operations and maintenance</text>
</svg>

### Handover Package Contents

The handover package is the complete set of deliverables transferred to the owner. Its contents should be defined in the contract or a Handover Plan well before commissioning ends.

| Category | Typical Deliverables |
| --- | --- |
| Design documents | Functional Design Specification (FDS), control narratives, system architecture, design basis |
| As-built drawings | Electrical schematics, panel layouts, cable schedules, terminal and wiring diagrams, network diagrams, loop diagrams |
| I/O and tag data | Final I/O list, tag database, alarm list, interlock matrix, cause-and-effect charts |
| PLC software | Source project files, compiled project, libraries and library versions, program documentation, cross-reference reports |
| HMI/SCADA | Application files, screen documentation, tag mapping, alarm configuration, user and security configuration |
| Device configuration | Drive parameter files, remote I/O and device configuration files, instrument settings, device firmware versions |
| Network and IT/OT | IP address plan, switch and firewall configuration backups, VLAN and port maps, protocol documentation |
| Test records | Factory Acceptance Test (FAT) and SAT records, loop check sheets, signed punch lists, calibration certificates |
| Safety documentation | Safety Requirements Specification, safety validation reports, safety program signatures or checksums, proof test procedures, bypass and override rules |
| Cybersecurity documentation | Asset inventory, account and role list, patch and firmware status, firewall rule set, remote access arrangements, backup procedure |
| Operation and maintenance (O&M) manuals | Operating instructions, start-up and shutdown procedures, fault-finding guides, maintenance schedules |
| Vendor documentation | Manufacturer manuals, datasheets, certificates, license documents and keys |
| Spares and tools | Spare parts list, delivered spares, special tools, programming cables, engineering software licenses |
| Training records | Attendance lists, assessment results, training materials |
| Contractual and project records | Warranty certificates, closed change order log, risk register closure, lessons learned |

#### Example Handover Media Structure

```text
HANDOVER_PACKAGE_PROJECT_X/
├── 00_Index_and_Transmittal/
│   ├── Handover_Index_RevA.pdf
│   └── Manifest_SHA256.txt
├── 01_Design/
│   ├── FDS_RevC.pdf
│   ├── Architecture_RevB.pdf
│   └── IO_List_RevE.xlsx
├── 02_AsBuilt_Drawings/
│   ├── Schematics/
│   ├── Panel_Layouts/
│   └── Network/
├── 03_Software/
│   ├── PLC/
│   │   ├── Project_Archive_v2.1.0.zip
│   │   └── Libraries/
│   ├── HMI_SCADA/
│   ├── Drives_Devices/
│   └── Network_Config/
├── 04_Test_Records/
│   ├── FAT/
│   ├── SAT/
│   └── Punch_List_Final.pdf
├── 05_Safety/
├── 06_Cybersecurity/
├── 07_OM_Manuals/
├── 08_Vendor_Manuals/
├── 09_Spares_and_Tools/
└── 10_Training/
```

Document numbering and classification should follow the owner's document management standard, with consistent revision control so that every document in the package is the latest approved revision.

### Software and Configuration Handover

Software is the item most easily lost or mismatched. The goal is that the owner holds an exact, verified copy of what is running in the controllers.

#### Required Software Artifacts

- Complete PLC project archives, including all libraries, user-defined data types, and configuration (hardware, network, and safety settings)
- HMI/SCADA project files and runtime configuration
- Drive, remote I/O, and device parameter files
- Network device configurations (managed switches, routers, firewalls)
- The exact version of engineering software and firmware required to open and download each project
- License files, dongles, or license activation details
- A list of device firmware versions and a statement of known compatibility
- Release notes and a revision history linked to approved changes

#### Verification Steps

1. **Online/offline comparison.** Compare the program in each controller with the archived offline project. Differences must be explained or eliminated, so that "as-running" equals "as-delivered."
2. **Checksum or hash recording.** Record cryptographic hashes of archives and, where the platform provides them, program signatures or checksums of the controller program, particularly for safety programs.
3. **Backup and restore drill.** Perform a restore of the backup onto a spare controller or test rack, then confirm it starts and communicates correctly. This confirms that the backup is complete and usable.
4. **Independent copies.** Store at least two copies in separate locations in line with the owner's backup policy.
5. **Access control.** Change default and project-specific passwords to owner-controlled values, document custody through a secure method, and never email credentials in plain text or embed them in handover documents.

A manifest with file hashes can be generated from a command line, and the output stored with the package:

```text
sha256sum -b PLC/Project_Archive_v2.1.0.zip HMI_SCADA/HMI_Archive_v2.1.0.zip > Manifest_SHA256.txt
sha256sum -c Manifest_SHA256.txt
```

#### Embedding Version Information in the Controller

Embedding project and version information in the PLC and displaying it on an HMI diagnostics page makes "as-running" verification quick for technicians. Syntax for constants and strings differs by platform, so adapt the following to the target environment:

```pascal
// GVL_ProjectInfo : constants shown on the HMI diagnostics screen
VAR_GLOBAL CONSTANT
    PROJECT_NAME     : STRING[40] := 'Packaging Line 3 Control';
    SOFTWARE_VERSION : STRING[16] := '2.1.0';
    BUILD_DATE       : STRING[12] := '2026-09-30';
    BASELINE_REF     : STRING[24] := 'SAT_RELEASE_01';
    LAST_CO_NUMBER   : STRING[12] := 'CO-004';
END_VAR
```

The version shown in the controller should match the version on the archive label and in the handover index. Any later modification must update both.

#### Intellectual Property and Source Access

Whether the owner receives unlocked source code, protected (know-how-locked) blocks, or only compiled code is a contractual matter. Confirm this early, because locked blocks can prevent maintenance. If protected blocks exist, document how the owner can obtain unlocked code, such as through an escrow or support agreement.

### Handover Readiness Criteria

Gate items must be complete before handover proceeds. Typical categories:

| Area | Typical Criteria |
| --- | --- |
| Testing | SAT completed and signed; all test deviations resolved or formally accepted |
| Punch list | All Category A items closed; Category B and C items listed with owner and due date |
| Documentation | As-built documents issued, reviewed, and approved; index complete |
| Software | Archives delivered; online/offline comparison clean; restore drill passed |
| Safety | Safety validation closed; safety function documentation delivered; bypass rules agreed |
| Cybersecurity | Asset inventory delivered; accounts transferred; remote access and firewall rules documented |
| Training | Required sessions delivered; attendance and assessment records signed |
| Spares and tools | Agreed spares delivered, labeled, and stored; tools and licenses handed over |
| Support | Hypercare schedule, escalation list, and warranty terms confirmed |
| Commercial | Change orders closed or recorded as open items; outstanding claims identified |

#### Punch List Categories

Naming differs between organizations, but a common convention is:

| Category | Meaning | Handover Rule |
| --- | --- | --- |
| A | Affects safety, legal compliance, or ability to operate the system | Must be closed before handover |
| B | Functional or documentation items that do not prevent safe operation | Close within an agreed period after handover |
| C | Cosmetic or minor items | Close before final acceptance |

The closure rate can be tracked as:

$$\text{Closure rate} = \frac{N_{closed}}{N_{total}} \times 100\%$$

#### Weighted Readiness Score

A scoring model gives management a consistent view of readiness. Each category $i$ receives a weight $w_i$ and a completion score $s_i$ from 0 to 100:

$$S = \sum_{i} w_i \, s_i, \qquad \sum_{i} w_i = 1$$

The weighted shortfall of each category shows where effort should be concentrated:

$$L_i = w_i \, (100 - s_i)$$

Gate items, such as safety validation records and verified backups, should be treated as pass or fail, not averaged. A high overall score must never hide a failed gate.

**Example**

**Python readiness calculation**

```python
# name, weight, score (0-100), gate (must be 100 to proceed)
categories = [
    ("Documentation complete and approved",            0.20,  90, False),
    ("Software and configuration backups verified",    0.20, 100, True),
    ("SAT passed and punch list closure",              0.20,  95, False),
    ("Safety validation records closed",               0.15, 100, True),
    ("Training delivered and signed off",              0.15,  80, False),
    ("Spares and tools delivered",                     0.05,  70, False),
    ("Cybersecurity handover items complete",          0.05,  60, False),
]
THRESHOLD = 90.0
category_a_open = 0   # open Category A punch items

assert abs(sum(w for _, w, _, _ in categories) - 1.0) < 1e-9

score = sum(w * s for _, w, s, _ in categories)
gate_failures = [n for n, w, s, g in categories if g and s < 100]
if category_a_open > 0:
    gate_failures.append(f"{category_a_open} Category A punch item(s) open")

print(f"Readiness score S  : {score:.1f} / 100")
print("Weighted shortfalls (largest first):")
losses = sorted(
    ((n, w * (100 - s)) for n, w, s, _ in categories if s < 100),
    key=lambda x: -x[1],
)
for n, l in losses:
    print(f"  {l:5.2f}  {n}")

if gate_failures:
    decision = "NOT READY: " + "; ".join(gate_failures)
elif score >= THRESHOLD:
    decision = "READY WITH CONDITIONS" if losses else "READY"
else:
    decision = "NOT READY: score below threshold"
print(f"Decision           : {decision}")
```

**Output**

```text
Readiness score S  : 90.5 / 100
Weighted shortfalls (largest first):
   3.00  Training delivered and signed off
   2.00  Documentation complete and approved
   2.00  Cybersecurity handover items complete
   1.50  Spares and tools delivered
   1.00  SAT passed and punch list closure
Decision           : READY WITH CONDITIONS
```

The 90.0 threshold and the weights are illustrative. Each organization should set values that suit its risk profile. In this example, the largest improvement opportunity is training, followed by documentation and cybersecurity items, and the conditions of handover would list those open actions with owners and dates.

### Handover Walkthroughs and Knowledge Transfer Sessions

Documents alone do not transfer understanding. Structured sessions with the people who will own the system close the gap.

| Session | Content | Primary Audience |
| --- | --- | --- |
| System overview | Architecture, process, control philosophy, modes of operation | All |
| Operations walkthrough | Start-up, shutdown, normal operation, abnormal situations, alarm response | Operators, supervisors |
| Maintenance walkthrough | Panel layout, I/O and field device locations, test points, replacement procedures | Maintenance technicians |
| Code walkthrough | Program structure, naming, function blocks, key sequences, diagnostics | Control engineers |
| HMI/SCADA walkthrough | Screen hierarchy, navigation, alarm system, user levels, reports | Operators, engineers |
| Network and security walkthrough | Network topology, accounts, firewall rules, remote access, patching | IT/OT staff |
| Safety walkthrough | Safety functions, safe states, reset philosophy, bypass rules, proof testing | Operators, maintenance, safety personnel |
| Backup and restore drill | Hands-on backup, restore, and controller replacement | Maintenance, engineers |
| Fault-finding drills | Simulated typical faults and diagnostic steps | Maintenance technicians |

Recording sessions (with the owner's permission and respecting confidentiality) provides a useful refresher resource.

### Training Programme

#### Training Process

```mermaid
flowchart TD
    A["Training Needs Analysis by audience"] --> B["Define learning outcomes and competence criteria"]
    B --> C["Design curriculum, schedule, and training environment"]
    C --> D["Develop materials, exercises, and assessments"]
    D --> E["Deliver sessions: classroom, hands-on, on-the-job"]
    E --> F["Assess competence and record results"]
    F --> G{"Competence criteria met?"}
    G -->|"No"| H["Coaching and reassessment"]
    H --> F
    G -->|"Yes"| I["Sign off and issue training records"]
    I --> J["Evaluate effectiveness and plan refreshers"]
```

#### Training Needs Analysis

A **Training Needs Analysis (TNA)** compares the competence the roles require with the competence the people already have. For each audience, define what the person must be able to *do* after training, not just what they must know.

| Audience | Typical Required Capability |
| --- | --- |
| Operators | Run the process through the HMI, interpret and respond to alarms, perform start-up and shutdown, recognize abnormal situations, use manual and fault modes safely |
| Maintenance technicians (electrical and instrumentation) | Read drawings, use PLC and network diagnostics, replace modules and field devices, restore from backup, perform proof tests and routine maintenance |
| Control and automation engineers | Understand program structure, modify and test code under change control, manage versions, configure HMI and network devices |
| Supervisors and production staff | Understand system limitations, alarm management, escalation, and shift handover procedures |
| IT/OT and cybersecurity staff | Manage accounts, patching, backups, firewall rules, remote access, and logging |
| Safety personnel | Understand safety functions, validation evidence, proof test schedules, and management of change |
| Management | Understand system capability, support arrangements, and risks |

#### Example Curriculum

| Module | Audience | Duration (h) | Method |
| --- | --- | --- | --- |
| Process and control overview | Operators | 2 | Classroom |
| HMI operation and alarm handling | Operators | 4 | Hands-on on training system |
| Abnormal situations and recovery | Operators | 2 | Simulation or drills |
| Panel layout, drawings, and diagnostics | Maintenance | 8 | Classroom and panel walkthrough |
| Module and device replacement | Maintenance | 8 | Hands-on |
| Backup, restore, and controller replacement | Maintenance, engineers | 8 | Hands-on drill |
| Fault-finding drills | Maintenance | 8 | Hands-on |
| Program architecture and code walkthrough | Engineers | 16 | Workshop |
| Modification, testing, and version control | Engineers | 8 | Practical |
| HMI/SCADA and network administration | Engineers, IT/OT | 16 | Practical |
| Safety functions and proof testing | Operators, maintenance, safety | 4 | Classroom and practical |

Total person-hours for a plan are:

$$H_{total} = \sum_{k} N_k \, h_k$$

where $N_k$ is the number of trainees in group $k$ and $h_k$ is the hours per trainee.

**Example**

**Python training load calculation**

```python
training = [
    ("Operators",               12,  8),
    ("Maintenance technicians",  6, 24),
    ("Control engineers",        3, 40),
    ("Supervisors",              4,  4),
]
total = 0
for grp, n, h in training:
    ph = n * h
    total += ph
    print(f"{grp:<24} {n:>2} x {h:>2} h = {ph:>3} person-hours")
print(f"{'Total':<24} {total:>20} person-hours")
```

**Output**

```text
Operators                12 x  8 h =  96 person-hours
Maintenance technicians   6 x 24 h = 144 person-hours
Control engineers         3 x 40 h = 120 person-hours
Supervisors               4 x  4 h =  16 person-hours
Total                                     376 person-hours
```

Person-hours indicate the labor cost to the owner (time away from production) as well as trainer effort. Shift patterns often require multiple sessions of the same module.

#### Training Environments

| Environment | Benefits | Considerations |
| --- | --- | --- |
| Live system during commissioning | Realistic; builds familiarity with real equipment | Limited by commissioning schedule and safety; mistakes affect real equipment |
| FAT system before shipment | Complete hardware and software available; safe to experiment | Requires trainees to travel or remote access |
| Training rig or spare PLC rack | Repeated hands-on practice, including fault insertion | Needs spare hardware and a maintained copy of the program |
| Simulator or emulator | Safe scenarios; flexible fault injection | Fidelity depends on the model; may not reproduce all timing behavior |
| Offline HMI/SCADA copy | Allows screen navigation and alarm practice | May lack live process data |
| Virtual or digital twin | Rich scenario practice | Development effort; model accuracy must be understood |

#### Training Materials

- Operator manuals and quick reference cards (alarm responses, start-up and shutdown steps)
- Maintenance guides with diagnostic flow charts and screenshots of the diagnostic displays
- Presentation slides, exercise sheets, and answer keys
- Annotated drawings and photographs of actual panels
- Lesson plans and trainer notes
- Assessment questions and practical checklists
- Recordings and job aids that remain available after the sessions

Training material must be generated from the as-built system, because screen captures or drawings from earlier design stages may no longer match what was delivered.

#### Timing

| Audience | Typical Timing |
| --- | --- |
| Operators | Before SAT or start-up, with refreshers during hypercare |
| Maintenance technicians | During pre-commissioning and commissioning for hands-on exposure, plus formal sessions before handover |
| Engineers | Late commissioning and before handover, including code walkthrough and restore drill |
| Refresher | After a defined interval, for example a few months after go-live, to address real operational questions [Inference: intervals are commonly planned but vary by site and risk] |

#### Competence Assessment and Records

Training attendance alone does not prove competence. Typical verification methods:

- Written or on-screen knowledge test
- Practical demonstration (for example, replace a module and restore a program)
- Observed operation in a simulated or real scenario
- Supervisor sign-off

Pass criteria should be defined in advance (for example, a minimum score on the knowledge test and successful completion of all critical practical tasks). Records usually include trainee name, role, module, date, trainer, assessment result, and sign-off.

Functional safety standards require that people who operate and maintain safety-related systems are competent for their tasks, so records for safety-related training deserve particular care.

#### Safety and Cybersecurity Content in Training

| Topic | Minimum Content |
| --- | --- |
| Safety functions | What each safety function does, the safe state, indicators, reset procedure, and what must never be bypassed |
| Bypass and override rules | Who may authorize, how long a bypass may last, how it is logged, and how it is removed |
| Proof testing | Procedures and intervals for periodic testing of safety functions |
| Lockout/tagout and isolation | Safe isolation before maintenance on powered equipment |
| Cybersecurity hygiene | Account use, removable media rules, remote access procedures, patching responsibility, suspicious behavior reporting |
| Backup discipline | When and how backups are taken, and where they are stored |
| Change procedure | How program or configuration changes are requested, approved, tested, and documented after handover |

#### Evaluating Training Effectiveness

The Kirkpatrick model is a common framework with four levels:

| Level | Question | Example Evidence |
| --- | --- | --- |
| 1. Reaction | Did trainees find it useful? | Feedback forms |
| 2. Learning | Did they acquire the knowledge and skills? | Assessment results |
| 3. Behavior | Do they apply it at work? | Observation, audit of procedure use |
| 4. Results | Did operational outcomes improve? | Reduced mean time to repair, fewer avoidable trips, fewer support calls |

### Spares, Tools, and Consumables

| Item Category | Examples | Notes |
| --- | --- | --- |
| Critical controller spares | CPU, power supply, communication modules | Match firmware and hardware revision; keep memory cards or backups ready |
| I/O spares | One of each module type, or the owner's chosen ratio | Consider lead time and obsolescence |
| Network spares | Managed switch, media converters, patch cables | Include saved switch configuration |
| HMI spares | Operator panel or industrial PC | Include stored application image |
| Field device spares | Sensors, actuators, drives, fuses, relays | Prioritize by criticality and lead time |
| Consumables | Batteries, fuses, terminal blocks, labels | Mark expiry or replacement dates |
| Tools | Programming cables, adapters, calibration tools, special tools | Include license for engineering software |

A spare parts list should include manufacturer part numbers, quantities, supplier, lead time, storage conditions, and criticality ranking. **Commissioning spares** (used during start-up) are distinct from **operational spares** (the owner's stock for the first operating years), and the contract should say which are included.

### Support Transition: Hypercare, Warranty, and Maintenance

| Element | Description |
| --- | --- |
| Hypercare | A defined period (for example, several weeks) of enhanced availability of project engineers on site or by remote access |
| Escalation matrix | Named contacts, response times, and escalation steps by severity |
| Warranty / defects liability | Period and scope of supplier obligations, exclusions, and reporting method |
| Support agreement | Optional ongoing support with service levels (response and resolution targets) |
| Remote access | Approved, secured method with owner-controlled authorization, logging, and time-limited access |
| Issue tracking | A shared log for post-handover defects and requests |
| Preventive maintenance plan | Battery replacement, UPS tests, backup schedule, firmware and patch review, panel inspection, safety function proof tests |
| Change management | Owner procedure for modifications after handover, including approval, testing, and documentation |

Warranty claims are easier to resolve when handover documents record the exact baseline (software versions, hardware revisions, configuration) at the time of acceptance.

### Acceptance Document

A handover or taking-over certificate records what was accepted and under what conditions. A typical template:

```text
PROVISIONAL ACCEPTANCE / HANDOVER CERTIFICATE

Project:               Packaging Line 3 Control Upgrade
Contract No.:          ________            Date: ________
System / Scope:        PLC, HMI/SCADA, network, and associated field I/O

1. Basis of acceptance
   SAT completed on ________ per test procedure SAT-01 Rev B; results signed.

2. Software baseline accepted
   PLC Project Archive v2.1.0, HMI Archive v2.1.0, Manifest_SHA256.txt Rev A.
   Online/offline comparison and restore drill completed on ________.

3. Open items
   Category A: none
   Category B: items B-01 to B-06, due ________ (owner: Supplier)
   Category C: items C-01 to C-09, due before final acceptance

4. Documents delivered
   Handover Index Rev A (attached).

5. Training completed
   Per Training Record TR-001 (attached).

6. Warranty
   Start date: ________    Duration: ________    Hypercare: ________ to ________

7. Authorization
   Owner:    ____________  Name/Title: ________  Date: ________
   Supplier: ____________  Name/Title: ________  Date: ________
```

The legal effect of such a certificate (for example, when risk, warranty, and retention conditions change) depends on the contract.

### Roles and Responsibilities

| Role | Responsibility |
| --- | --- |
| Project manager | Owns the Handover Plan, schedule, and acceptance process |
| Lead controls engineer | Software baseline, technical documentation, code walkthrough |
| Commissioning engineer | SAT records, punch list closure, site knowledge transfer |
| Document controller | Document index, revision control, package assembly |
| Safety engineer | Safety validation records, safety training content |
| OT security lead | Cybersecurity handover items, account transfer |
| Training coordinator | TNA, schedule, materials, records |
| Owner operations manager | Defines operational readiness needs; accepts the system |
| Owner maintenance lead | Confirms spares, procedures, and maintenance readiness |
| Owner IT/OT representative | Accepts network, security, and backup arrangements |
| Vendors and subcontractors | Provide manuals, certificates, and support commitments |

### Project Closure Activities

Handover is followed by formal project closure:

- Finalize and close the change order log and record any outstanding claims
- Close or transfer remaining risks and issues
- Complete financial closure (final accounts, retention conditions per contract)
- Archive the full project record, including drafts, correspondence, and test data
- Release project resources and temporary access rights (revoke project accounts and remote access)
- Hold a lessons-learned session and document improvements for future projects
- Update standard libraries, templates, and checklists based on findings

### Metrics

| Metric | Insight |
| --- | --- |
| Handover readiness score $S$ | Overall preparedness |
| Punch list closure rate | Completion progress by category |
| Documentation completeness and acceptance percentage | Information readiness |
| Training attendance and pass rate | Competence progress |
| Support calls or callouts in first 30 and 90 days | Operational stability and training effectiveness |
| Mean time to repair (MTTR) after handover | Maintainability |
| Warranty defect count by cause | Quality of delivery |
| Time from SAT to handover | Process efficiency |

### Common Pitfalls

- Treating handover as a single meeting instead of a planned process with criteria
- Delivering documents that do not match the installed system (outdated drawings or I/O lists)
- Delivering software backups that were never test-restored
- Mismatch between the controller program and the archived project
- Training delivered too early (forgotten) or too late (after go-live), or only to engineers and not to operators and technicians
- Training on generic examples rather than the actual delivered system
- No competence assessment, so completion cannot be demonstrated
- Passwords or licenses held only by the project engineer
- Safety bypass rules and proof test procedures not handed over
- Missing spares or spares with incompatible firmware
- No defined support path after handover, leading to informal and untracked calls
- Ignoring cybersecurity details such as accounts, remote access, and network rules
- Unresolved Category A punch items accepted under time pressure
- Closing the project before lessons learned are captured

### Best Practice Checklist

1. Define handover deliverables, criteria, and training obligations in the contract or a Handover Plan at project start.
2. Maintain documents and software baselines continuously during the project, so as-built updates are not left for the end.
3. Run a Training Needs Analysis and build a schedule that fits shift patterns and the commissioning timeline.
4. Use the FAT system, training rig, or simulator for hands-on practice.
5. Complete SAT and close Category A punch items before handover.
6. Verify software: online/offline comparison, hashes, and a restore drill on spare hardware.
7. Transfer credentials and licenses securely and change default passwords.
8. Deliver safety validation records, bypass rules, and proof test procedures with training.
9. Assess competence and keep signed training records.
10. Use a readiness checklist with gate items and conditional acceptance rules.
11. Agree hypercare, warranty, escalation contacts, and remote access conditions in writing.
12. Hold a closure review and lessons-learned session, and update templates.

**Conclusion**

Project handover and training convert a working installation into a sustainable operating asset. Handover depends on objective completion criteria, a verified set of as-built documents, and a software package that has been checked against the running controllers and proven by a restore drill. Training turns documentation into capability by teaching each audience what it needs to do, on realistic equipment, and then proving competence through assessment and records. Safety, cybersecurity, spares, and a clear support structure complete the transfer so that the owner can operate, maintain, and safely modify the system. Handover quality strongly influences warranty cost, downtime, and the long-term reliability of a PLC-based system.

**Related Topics**

- Factory Acceptance Test (FAT) and Site Acceptance Test (SAT) planning and execution
- As-built documentation and redline control
- Configuration management and version control for PLC programs
- Backup, restore, and disaster recovery for control systems
- Spare parts strategy and obsolescence management
- Competence management and training records for safety-related systems
- Operator training simulators and digital twins
- Cybersecurity asset inventory and account management (IEC 62443)
- Warranty management and support agreements
- Preventive maintenance and proof test planning
- Lessons-learned processes and continuous improvement