## Punch Lists and Handover Documentation


### Overview and Scope

A **punch list** (also called a snag list, deficiency list, or defect list) is a controlled register of open items found during inspection, testing, and commissioning that must be corrected, completed, or formally accepted before a PLC-controlled system is considered finished. **Handover documentation** is the complete, verified, version-controlled package of records, software, configuration, drawings, and procedures delivered to the owner or operator so the system can be operated, maintained, modified, and recovered without depending on the people who built it.

Together they form the closing gate of the installation and commissioning phase. The punch list answers "what is still wrong or incomplete?" and the handover package answers "does the owner have everything required to run and support the system?"

| Element | Purpose | Typical owner |
| --- | --- | --- |
| Punch list | Track, assign, close, and verify remaining deficiencies | Commissioning lead, with the owner's representative |
| Completion certificates | Record that defined stages (mechanical, electrical, software) are finished | Contractor, verified by owner |
| As-built documentation | Reflect the system exactly as installed and configured | Engineering and installation teams |
| Software and configuration archive | Allow restoration and controlled modification | Controls engineer |
| Test and acceptance records | Prove performance and safety requirements are met | Commissioning and quality teams |
| Training and operating/maintenance material | Enable the owner to operate and support the system | Integrator and vendors |
| Warranty and support terms | Define post-handover responsibilities | Project manager and owner |

**Key Points**

- A system is **not handed over** because the machine runs. It is handed over when open items are closed or formally accepted, and the owner holds everything needed to support it.
- The **as-built** state (what is actually installed and downloaded) is the only authoritative state. Documents that show the design intent but not the installed reality are a liability.
- Every punch item needs an owner, a priority, a due date, and a **verification step**. An item is closed only after someone other than the person who fixed it confirms the fix, wherever the risk justifies it.
- Handover content, formats, and acceptance conditions are defined by the contract, owner specifications, and applicable standards. Confirm the project's own requirements, because they differ by industry, jurisdiction, and customer.

### Position in the Project Lifecycle

```mermaid
flowchart TD
    A[Installation complete] --> B[Pre-commissioning checks]
    B --> C[Commissioning and tuning]
    C --> D[Safety function validation]
    D --> E[Performance and acceptance testing]
    E --> F[Punch list walkdown and registration]
    F --> G[Correct, retest, verify, close items]
    G --> H{All Category A items closed?}
    H -- No --> G
    H -- Yes --> I[Compile and verify handover package]
    I --> J[Training and knowledge transfer]
    J --> K[Handover meeting and sign-off]
    K --> L[Warranty and support period]
```

Punch list activity does not wait until the end. Items are logged from the first inspection onward, and the list is reviewed formally at defined milestones (mechanical completion, commissioning complete, site acceptance, and final handover).

### Punch List Fundamentals

#### Definition of a Punch Item

A punch item is a specific, observable, verifiable deficiency or incomplete task. Good items are precise and testable.

| Poor item | Good item |
| --- | --- |
| "Check conveyor" | "Conveyor C-104 photo-eye PE-104B misaligned; intermittently fails to detect low-profile cartons. Realign and verify detection at 3 positions" |
| "Fix labeling" | "Terminal strip TB-12 in cabinet CP-3 lacks wire labels on terminals 14 to 22 per drawing sheet 47" |
| "Documentation incomplete" | "As-built loop sheet for TT-201 shows old range 0 to 100 °C; installed transmitter is ranged 0 to 150 °C" |
| "HMI issues" | "HMI screen 'Mixer Overview' tag MX1_Speed displays raw counts, not rpm. Apply scaling per tag list rev C" |

#### Item Categories by Source

| Discipline | Typical items |
| --- | --- |
| Electrical | Missing labels, loose terminations, incorrect wire gauges, missing ferrules, cable support, shield terminations, enclosure sealing, grounding deficiencies |
| Instrumentation | Wrong range, uncalibrated devices, missing tag plates, impulse line issues, loop check discrepancies |
| Mechanical interface | Guard gaps, alignment, sensor mounting stability, missing covers, lubrication |
| PLC software | Unhandled fault conditions, missing diagnostics, hard-coded values, commented-out test code, inconsistent naming |
| HMI/SCADA | Alarm priorities, missing screens, scaling errors, untested navigation, unacknowledged alarm floods |
| Network | Missing documentation of IP addresses, unlabeled switches and ports, no spare capacity, unmanaged ports enabled |
| Drives and motion | Unrecorded parameters, missing backup, unverified brake behavior |
| Safety | Open validation items, missing signatures, missing proof test procedures, temporary bypasses still installed |
| Documentation | Missing or outdated drawings, manuals, certificates, test reports |
| Housekeeping | Debris, spare parts not stored, temporary labels, protective covers left on, access obstructions |

### Priority and Severity Classification

A consistent classification prevents disputes and ensures that important items are fixed first. Define the scheme in the project plan. A common three-tier model:

| Category | Definition | Handover rule |
| --- | --- | --- |
| **A: Critical** | Affects safety, legal compliance, regulatory approval, or the ability to operate or start production | Must be closed before handover or startup |
| **B: Major** | Affects performance, reliability, maintainability, or contractual requirements but does not block safe operation | Must be closed by an agreed date, often before final acceptance, with the owner's approval of any time-limited exceptions |
| **C: Minor** | Cosmetic or low-impact; no effect on function or safety | May be closed after handover within the warranty period, by agreement |

Some projects add a fourth class for **observations or recommendations** that are not contractual deficiencies. Others use numeric severity scores. Whatever scheme is used, define the closure deadline for each class and who may reclassify an item.

**Reclassification control.** A contractor should not downgrade an item unilaterally. The reviewer (owner or independent party) approves category changes, and each change is logged with a reason.

### Punch List Workflow

```mermaid
stateDiagram-v2
    [*] --> Identified
    Identified --> Registered: Logged with details and evidence
    Registered --> Assigned: Owner, priority, due date set
    Assigned --> InProgress: Work started
    InProgress --> ReadyForVerification: Fix complete, retest performed
    ReadyForVerification --> Closed: Independent verification passed
    ReadyForVerification --> Reopened: Verification failed
    Reopened --> InProgress
    Registered --> Disputed: Responsibility or validity contested
    Disputed --> Assigned: Resolved
    Disputed --> Rejected: Not a valid item
    Registered --> Deferred: Accepted for later by owner
    Deferred --> Assigned: Scheduled
    Closed --> [*]
    Rejected --> [*]
```

#### Stages

1. **Walkdown and identification.** Inspect against the drawings, specifications, and checklists. Include representatives of electrical, controls, mechanical, operations, maintenance, and safety. Operations and maintenance staff often identify usability and serviceability issues that engineers miss.
2. **Registration.** Enter each item immediately with a unique ID, location, description, discipline, category, evidence (photographs, screenshots, log extracts), reporter, and date.
3. **Assignment.** Assign a responsible party and a target date. Resolve ownership disputes quickly (contract scope, design change, or owner-supplied equipment).
4. **Correction.** The responsible party fixes the item under change control. Software and parameter changes follow the change procedure and are backed up.
5. **Retest.** The fixer proves the item is solved, and for items affecting related functions, runs the affected regression tests.
6. **Independent verification.** A reviewer confirms closure, ideally someone other than the fixer, and records the evidence.
7. **Closure and reporting.** Update the register, the metrics, and the as-built records.

#### Punch List Record Fields

| Field | Description |
| --- | --- |
| ID | Unique, never reused |
| Date raised and raised by | Traceability |
| Location or equipment tag | Panel, device, area, program block, screen |
| Discipline | Electrical, controls, software, safety, mechanical, documentation |
| Description | Precise, testable statement of the deficiency |
| Reference | Drawing, specification clause, requirement ID, or test case |
| Category (A, B, C) | Priority class |
| Responsible party | Named person or company |
| Target date | Due date for closure |
| Status | See the workflow above |
| Action taken | What was done |
| Verification method and result | How closure was proven |
| Verified by and date | Independent confirmation |
| Evidence attachments | Photographs, traces, reports |
| Impact notes | Related items or functions to retest |
| Cost or contract impact | Variation, warranty, or owner-responsible |

**Example**

Illustrative register extract (all content is an example):

| ID | Location | Description | Cat | Responsible | Due | Status |
| --- | --- | --- | --- | --- | --- | --- |
| PL-0012 | CP-3, TB-12 | Wire labels missing on terminals 14 to 22 | C | Electrical contractor | 2026-12-04 | In progress |
| PL-0027 | PLC program, FC120 | Test forcing of output Q4.3 left active in alarm logic | A | Controls engineer | 2026-11-24 | Ready for verification |
| PL-0031 | Line 2 VFD-07 | Drive parameter set not exported to archive | B | Controls engineer | 2026-12-01 | Registered |
| PL-0034 | Guard door GD-02 | Interlock actuator misaligned; intermittent fault at door sag | A | Mechanical contractor | 2026-11-23 | Assigned |
| PL-0040 | HMI Screen 7 | Alarm priority for low-oil-level set to critical, should be medium | B | HMI developer | 2026-12-01 | Registered |
| PL-0045 | Handover | O&M manual missing for flow meter FT-310 | B | Instrumentation vendor | 2026-12-08 | Assigned |

### Running Effective Walkdowns

**Preparation**

- Use the latest drawings, I/O lists, cause-and-effect matrices, and equipment lists.
- Prepare discipline-specific **checklists** so that the inspection is systematic rather than ad hoc.
- Bring tools: camera or tablet, label printer, torque screwdriver, multimeter, tag list, punch list templates.
- Define the sequence by area or system, so that each is fully inspected before moving on.
- Confirm access and safety: LOTO, permits, PPE, escort requirements.

**Execution**

- Inspect against **requirements**, not personal preference. Preference items are recorded as observations or change requests.
- Photograph each deficiency with the equipment tag visible.
- Record on the spot. Items written down later are lost or distorted.
- Check **both** the installed condition and the documentation for each item. A correct installation with wrong drawings is still a deficiency.
- Include a test element where practical (operate the control, trigger the alarm, check the label against the actual device).

**Common walkdown checklist elements for a control panel**

| Check | Criterion |
| --- | --- |
| Enclosure | Clean, undamaged, correct rating, doors close and seal, gland plates intact, unused openings closed |
| Layout vs. drawing | Components match drawing positions and tags |
| Labeling | Device tags, terminal numbers, wire numbers, and warning labels present, legible, and matching drawings |
| Terminations | Tight (torque marked where required), ferrules fitted, no exposed conductor, strain relief |
| Cable management | Segregated power and signal, bend radius respected, secure, ducts not overfilled |
| Grounding and shielding | Protective earth connections complete, shield terminations per design |
| Power supplies | Fused as designed, capacity margin, test points accessible |
| Spare capacity | Spare I/O, terminals, and space per specification |
| Documentation pocket | Current as-built schematic present in the panel |
| Hazard marking | Voltage warnings, arc-flash labels (where applicable), isolation points identified |
| Cleanliness | No tools, debris, or loose hardware |

**Common walkdown checklist elements for the PLC program and HMI**

| Check | Criterion |
| --- | --- |
| Naming and structure | Consistent naming convention, logical organization, no leftover temporary blocks |
| Comments and descriptions | Meaningful, current, in the agreed language |
| Test code | No forced values, debug flags, or disabled safety logic |
| Fault handling | Every fault condition has a defined message, reaction, and reset method |
| Modes | Auto, manual, and maintenance modes tested and interlocked |
| Alarms | Priorities, texts, and acknowledgement behavior match the alarm philosophy |
| Scaling and units | Engineering units and ranges correct across PLC, HMI, and historian |
| Access control | Users, roles, and passwords set per the security plan, defaults removed |
| Diagnostics | Device, network, and drive diagnostics visible to maintenance staff |
| Startup behavior | Verified behavior after power-up, STOP to RUN, and network loss |
| Online and offline match | The program running in the controller equals the archived version |

### Closing Items Properly

An item is closed on **evidence**, not assertion.

| Item type | Acceptable closure evidence |
| --- | --- |
| Physical correction | Photograph, inspection sign-off, drawing mark-up updated |
| Software change | Change record, version identifier, test result, updated archive |
| Parameter change | Before and after values, retest results, updated parameter file |
| Documentation | Revised document issued under revision control, with reviewer sign-off |
| Safety-related | Re-validation of affected functions per the validation plan |
| Performance | Measurement showing the criterion is met |
| Accepted as is (concession) | Written owner approval, risk assessment where relevant, recorded rationale |

**Regression awareness.** A fix in one place can break something elsewhere. For software and parameter changes, record which other functions share logic or I/O and retest them. For anything affecting a safety function, repeat the relevant validation tests.

### Punch List Metrics

Track progress objectively and display it at project meetings.

| Metric | Formula or meaning |
| --- | --- |
| Open item count by category | Number of items not closed, per A, B, C |
| Closure rate | Items closed per week |
| Closure percentage | Closed divided by total raised |
| Ageing | Time open, per category |
| Re-open rate | Fraction of items reopened after verification (a high value signals poor fix quality or weak retest) |
| Items by discipline and responsible party | Highlights bottlenecks |

$$\text{Closure percentage} = \frac{N_{closed}}{N_{total}} \times 100\%$$



$$\text{Re-open rate} = \frac{N_{reopened}}{N_{closed\,at\,least\,once}} \times 100\%$$

**Example**

A register holds 180 items: 12 in category A, 64 in B, and 104 in C. After four weeks, 150 are closed (12 A, 58 B, 80 C).

- Closure percentage: $\frac{150}{180} = 83.3\%$
- Open items: 6 B and 24 C, with no category A items
- Estimated finish at a closure rate of 10 items per week: $\frac{30}{10} = 3$ weeks

A completion rule might require 100 % of A, 100 % of B (or an approved plan), and a defined percentage or plan for C.

Metrics can be misleading if items are split into many tiny entries to inflate counts, or merged to hide problems. Review the content, not only the totals.

### Handover Documentation Package

The package should let a competent third party operate, maintain, troubleshoot, restore, and modify the system. Contents and formats are defined by the contract and owner standards. The following is a comprehensive reference structure.

```mermaid
flowchart TD
    A[Handover package] --> B[Project and system overview]
    A --> C[Design and as-built drawings]
    A --> D[Software and configuration archive]
    A --> E[Test and acceptance records]
    A --> F[Safety documentation]
    A --> G[Operations and maintenance material]
    A --> H[Equipment and vendor documentation]
    A --> I[Network and cybersecurity records]
    A --> J[Spares and tools]
    A --> K[Training records]
    A --> L[Warranty and support information]
    A --> M[Open items and concessions]
```

#### 1. Project and System Overview

- System description and boundary, functional description, and operating modes
- Process or machine description, including a block diagram of the control architecture
- Contact list of vendors, integrators, and support
- Document register with revision status of every item
- Applicable standards, specifications, and design basis
- List of deviations from the original design or specification

#### 2. Design and As-Built Drawings

| Document | Key requirements |
| --- | --- |
| Electrical schematics | Marked to reflect the installed wiring, with revision history |
| Panel layouts and bills of materials | Match the installed components, part numbers, and ratings |
| Cable schedules and routing | Cable numbers, types, lengths, from/to, shielding |
| I/O list | Address, tag, description, signal type, range, engineering units, module and channel |
| Instrument index and loop sheets | Range, calibration data, wiring, setpoints |
| P&IDs or machine layouts | As-built, where applicable |
| Network diagram | Devices, switches, ports, addresses, VLANs, cabling |
| Power distribution and grounding drawings | Supplies, protection settings, earthing scheme |
| Field junction box and terminal layouts | Terminal assignments |
| Mechanical interface drawings | Sensor and actuator mounting positions |
| Hazardous area documentation, where applicable | Certificates and installation drawings |

**As-built control.** Mark up redline drawings during installation, then incorporate them into the formal revision. Compare a sample of the drawings against the installed equipment (a spot-check audit) before sign-off. A usual quality target is that the drawings match the field without exceptions for the audited sample.

#### 3. Software and Configuration Archive

This is the most critical and most commonly incomplete part of the package.

| Item | Detail |
| --- | --- |
| PLC project | Complete, compilable project at the exact version that is running, including libraries, hardware configuration, and safety program |
| Version identification | Version number, date, build identifier, and checksum or signature of the project and of the safety program |
| Source and compiled forms | Source project plus any export formats the platform supports (for example XML, PLCopen XML, or vendor-specific archives) |
| HMI and SCADA projects | Runtime and development versions, screens, alarm configurations, user settings, scripts |
| Drive and servo parameter sets | Exported files for each drive, with firmware versions |
| Network device configuration | Switch, router, firewall, gateway, and remote I/O configuration exports |
| Safety controller configuration | Program, parameters, signature, acceptance test report |
| Third-party device configs | Barcode readers, vision systems, scales, robots, and other devices |
| Historian, database, and reporting configurations | Tag lists, queries, templates |
| Software tool versions | Engineering software names, versions, and licenses required to open the projects |
| Licenses and keys | License files, activation details, dongles, ownership information |
| Passwords and credentials | Delivered through the owner's approved secure process, never in plain text in documents |
| Firmware inventory | Firmware version of every programmable device |
| Libraries and custom function blocks | Source, documentation, and version |

**Verification of the archive.** Do not assume that the archived project equals the running one. Perform and record an **online-to-offline comparison** (the engineering tool's compare function) or compare checksums, then document the result. For distributed devices, compare each device's configuration to its archive.

**Restore test.** Where feasible, test that the archive can restore a controller (or a spare or simulator) to a working state, as the real proof that the backup is usable. At minimum, confirm that the archive opens, compiles, and contains all required components.

**Example**

Archive manifest (illustrative):

| File or folder | Description | Version | Checksum (first 8 characters) |
| --- | --- | --- | --- |
| `PLC_Line2_v3.2.1.zip` | PLC project incl. hardware and safety | 3.2.1 | `9f3a21c7` |
| `HMI_Line2_v3.2.0.zip` | HMI runtime project | 3.2.0 | `41be90d2` |
| `Drives/VFD07_params_v1.0.xml` | VFD-07 parameter export | 1.0 | `c07d5e11` |
| `Network/SW01_config_v1.1.txt` | Core switch configuration | 1.1 | `7a1e04b9` |
| `Safety/SafetyProgram_sig.txt` | Safety program signature and report | 3.2.1 | `d82f6a30` |
| `Tools/ToolVersions.txt` | Engineering tool versions and licenses | n/a | n/a |

A manifest like this can be generated by a script so that checksums are computed by machine and not typed by hand:

```bash
#!/usr/bin/env bash
# Generate a SHA-256 manifest for a handover archive folder.
ARCHIVE_DIR="${1:-.}"
OUT="${ARCHIVE_DIR}/MANIFEST_SHA256.txt"

cd "$ARCHIVE_DIR" || exit 1
: > "$OUT"
find . -type f ! -name "MANIFEST_SHA256.txt" -print0 \
| sort -z \
| xargs -0 sha256sum >> "$OUT"

echo "Manifest written to $OUT"
echo "Verify later with: sha256sum -c MANIFEST_SHA256.txt"
```

**Output**

The script writes one line per file, in the form `<64-character hash> ./path/file`. Running `sha256sum -c MANIFEST_SHA256.txt` later reports `OK` for each unchanged file and `FAILED` for any file that was altered, which gives the owner a quick integrity check of the delivered archive.

#### 4. Test and Acceptance Records

| Record | Content |
| --- | --- |
| Inspection and test plans | Planned checks and acceptance criteria |
| Pre-commissioning records | Insulation tests, continuity, grounding, loop checks, I/O checks, calibration certificates |
| FAT report | Factory acceptance test results, with deviations and their closure |
| SAT report | Site acceptance test results, with deviations and closure |
| Functional test records | Sequence, interlock, mode, alarm, and fault handling tests |
| Performance test results | Throughput, cycle time, accuracy, response time, loop performance |
| Drive and motion commissioning records | Motor data, tuning values, traces |
| Network test records | Cable tests, topology, latency and error counters |
| Calibration records | Instruments with traceable certificates and due dates |
| Signed completion certificates | Mechanical completion, electrical completion, software completion, commissioning completion |

**Example**

Loop check record excerpt (illustrative):

| Loop | Device | Range | Test points (0 %, 50 %, 100 %) | PLC value | HMI value | Result |
| --- | --- | --- | --- | --- | --- | --- |
| TT-201 | RTD transmitter | 0 to 150 °C | 4.00, 12.00, 20.00 mA | 0.0, 75.1, 149.9 | 0.0, 75.1, 149.9 | Pass |
| PT-305 | Pressure transmitter | 0 to 10 bar | 4.00, 12.00, 20.00 mA | 0.00, 5.00, 10.00 | 0.00, 5.00, 10.00 | Pass |

Conversion check for a 4 to 20 mA input at 12 mA across 0 to 150 °C:

$$PV = \frac{I - 4}{16} \times (PV_{max} - PV_{min}) + PV_{min} = \frac{12 - 4}{16} \times 150 = 75\ \text{°C}$$

#### 5. Safety Documentation

- Risk assessment and Safety Requirements Specification (or references to them)
- Safety function list with required and achieved Performance Level or SIL
- Safety validation report, test records, and sign-offs
- Safety program and parameter signatures
- Certificates and declarations for safety components
- Safety distance calculations and stopping time and distance measurements
- Proof test procedures and intervals
- Bypass and override procedures, and a record confirming that all temporary bypasses were removed
- Lockout/tagout points and isolation instructions
- Declaration of conformity and technical file contributions, where the regulatory framework requires them

#### 6. Operations and Maintenance Material

| Document | Content |
| --- | --- |
| Operating manual | Start-up, shutdown, normal operation, modes, product changeover, HMI navigation |
| Fault and alarm guide | Each alarm and fault: cause, effect, corrective action, and reset |
| Troubleshooting guide | Symptom-based diagnosis, with diagnostic tool instructions |
| Preventive maintenance schedule | Tasks, intervals, procedures, and tools for each device type |
| Calibration schedule | Instruments, intervals, reference standards |
| Recovery procedures | Controller replacement, drive replacement, backup restoration, power failure recovery |
| Emergency procedures | Emergency stop, restart after emergency stop, fire, loss of utilities |
| Spare parts list | Part numbers, quantities, supplier details, criticality ranking |
| Change management procedure | How to modify software, parameters, and hardware |
| Backup and restore procedure | Schedule, storage location, and verification |

**Example**

Fault guide entry (illustrative):

| Alarm ID | Text | Probable cause | Operator action | Maintenance action |
| --- | --- | --- | --- | --- |
| A-114 | Conveyor C-104 jam | Product blocked at PE-104B, or motor overload | Clear the blockage, acknowledge | Check the photo-eye alignment and motor current. Review the drive fault history |
| A-207 | Drive VFD-07 comms lost | Network cable, switch port, or drive power | Notify maintenance | Check cable and port LEDs, confirm the drive IP and device name, review switch counters |

#### 7. Equipment and Vendor Documentation

- Manuals, datasheets, and certificates for every manufactured component
- Installation instructions and torque values
- Vendor contact and support information
- Calibration certificates and test certificates
- Hazardous area and ingress protection certificates
- Warranty terms by component
- Obsolescence information and expected lifecycle, where available

#### 8. Network and Cybersecurity Records

| Record | Content |
| --- | --- |
| Network architecture | Zones, conduits, segments, and boundary devices |
| IP and addressing plan | Devices, addresses, subnets, VLANs, device names, safety addresses |
| Switch and firewall configurations | Exported, versioned |
| Account and access register | Roles and permissions, ownership, account lifecycle procedure (credentials delivered by a secure channel) |
| Hardening record | Disabled unused services and ports, changed default passwords, patch status |
| Remote access arrangements | Method, approval process, logging, vendor access rules |
| Patch and firmware status | Versions, known vulnerabilities reviewed, update policy |
| Backup and recovery for network devices | Procedure and location |
| Security-related alarms and monitoring | What is monitored, and by whom |

A control-system security framework such as IEC 62443 describes the zone and conduit approach and the roles of asset owner, integrator, and product supplier. Apply the framework the owner has adopted.

#### 9. Spares and Tools

- Spare parts delivered, with quantities, locations, and a stock list
- Special tools, test equipment, and cables (for example programming cables, adapters, and calibration tools)
- Consumables
- Recommended spares list for commissioning and for two years of operation, where specified
- Spare firmware and memory media prepared with the latest archive, where used

#### 10. Training Records

- Training plan, with the target audience for each course (operators, maintenance technicians, engineers)
- Materials: slide decks, exercises, quick-reference cards
- Attendance and competence records
- Recordings, where used
- Open training actions

#### 11. Warranty and Support Information

- Warranty start date, duration, and conditions
- Defect notification and response process
- Support contacts and service-level expectations
- Remote support terms and procedures
- Software maintenance and update arrangements
- Exclusions and owner responsibilities

#### 12. Open Items and Concessions

- Final punch list with closure status
- Approved concessions and their rationales
- Deferred items with owners and dates
- Known limitations and conditions of use
- Outstanding documentation commitments

### Documentation Quality Standards

| Attribute | Expectation |
| --- | --- |
| Accuracy | Matches the installed system, verified by audit |
| Completeness | Covers all items listed in the contract or handover specification |
| Consistency | Tag names, numbers, terminology, and units consistent across all documents |
| Revision control | Every document has an identifier, a revision, a date, an author, and an approver |
| Legibility | Readable, correctly scaled, with no scanned-redline ambiguity in formal issues |
| Accessibility | Stored in a location and format the owner can open without proprietary tools wherever possible (for example PDF alongside native formats) |
| Traceability | Requirements trace to tests, and tests to records |
| Language | In the agreed language, with consistent terminology |
| Searchability | Index, document register, and meaningful file naming |
| Security | Sensitive information (credentials, network details) is protected and delivered securely |

**Document naming convention (example)**

`<Project>_<Area>_<DocType>_<Identifier>_<Rev>.<ext>` for instance `PRJ123_L2_SCH_CP3-Power_R04.pdf`. Whatever convention is chosen, apply it consistently and record it in the document register.

**Document register example**

| Doc ID | Title | Type | Rev | Date | Status | Location |
| --- | --- | --- | --- | --- | --- | --- |
| SCH-CP3-001 | CP-3 power distribution schematic | Drawing | 04 | 2026-11-12 | As-built, approved | /Drawings/Electrical |
| IOL-L2-001 | Line 2 I/O list | List | 06 | 2026-11-16 | As-built, approved | /Lists |
| SAT-L2-001 | Line 2 SAT report | Report | 01 | 2026-11-18 | Signed | /Tests |
| OM-L2-001 | Operating manual | Manual | 02 | 2026-11-17 | Issued | /Manuals |

### Configuration and Version Control at Handover

The configuration at handover becomes the **baseline** against which future changes are managed.

1. **Freeze.** Declare a configuration freeze at a defined point. Changes after the freeze go through formal change control.
2. **Capture.** Download or upload the running configuration of each programmable device, archive it, and compute checksums.
3. **Compare.** Confirm the online configuration equals the archived one, and record the evidence.
4. **Tag.** Label the baseline with a version identifier in the version control or archive system.
5. **Store.** Keep at least two copies in separate locations (for example an owner-controlled repository and an offline copy). Use the owner's backup policy.
6. **Transfer.** Hand over the repository or archive in a verified form, including history where agreed.
7. **Record.** Store the baseline identifier in the handover certificate and in the document register.

**Version numbering example.** A scheme such as `MAJOR.MINOR.PATCH` identifies the scale of a change: major for a structural or functional change, minor for added functionality, and patch for a correction. Record what each increment means in the change procedure.

**Change after handover.** Record who changed what, why, when, with what approval, what testing was done, and what the new baseline is.

### Training and Knowledge Transfer

Documentation alone rarely transfers the knowledge needed to support a system. Plan structured knowledge transfer.

| Audience | Content | Format |
| --- | --- | --- |
| Operators | Normal operation, HMI, alarms, product changeover, start-up and shutdown, safe response to faults | Classroom and hands-on at the machine |
| Maintenance technicians | Panel layout, diagnostics, device replacement, drive and network troubleshooting, mechanical adjustments, preventive tasks | Hands-on walkthroughs, with spare parts |
| Controls engineers | Program architecture, naming, state machines, fault handling, libraries, change procedure, backup and restore | Code walkthrough, live session in the engineering tool |
| IT/OT staff | Network topology, security configuration, remote access, patching | Technical briefing |
| Safety personnel | Safety functions, validation results, proof tests, bypass rules | Workshop |
| Management | Performance results, open items, support arrangements | Summary presentation |

**Effective practices**

- Train on the **actual system** where possible, and include fault simulation (for example by pulling a sensor connector in a controlled way) so staff see what faults look like.
- Use **checklists and quick-reference cards** for frequent tasks such as clearing a typical jam or recovering a drive.
- Record **competence**, not only attendance (a short practical assessment or sign-off).
- Schedule training **before** the final acceptance, so that issues found can still be corrected.
- Capture the **tacit knowledge** of the commissioning team (known quirks, previously solved issues, sensitivity of specific settings) in a "lessons learned" and "known issues" note.

### Handover Meeting and Sign-Off

#### Handover Readiness Checklist

| Item | Ready when |
| --- | --- |
| Category A punch items | All closed and verified |
| Category B items | Closed, or covered by an owner-approved plan and date |
| Category C items | Closed, or documented and scheduled |
| Safety validation | Complete, signed, and with no open safety items |
| Performance and acceptance tests | Completed and passed, with results recorded |
| As-built documentation | Issued, audited, and matched to the installation |
| Software and configuration archive | Verified against the running system, checksums recorded |
| Restore capability | Tested, or a plan is agreed |
| Training | Delivered, with records |
| Spares and tools | Delivered, inventoried, and stored |
| Network and security records | Delivered, defaults removed, access list issued |
| Temporary items | All jumpers, forces, temporary labels, and test equipment removed |
| Warranty and support | Contacts, process, and terms handed over |
| Site condition | Clean, with debris and protective covers removed |

#### Handover Certificate

A formal certificate typically records:

- System identification and scope
- Date of handover and the effective warranty start
- Baseline versions (software, parameter sets, documents)
- List of attached open items and concessions
- Statement that documentation, training, and spares have been delivered
- Responsibility transfer: from the contractor to the owner (including operating responsibility, safety responsibility, and change control)
- Signatures of the contractor, the owner's representative, and, where required, an independent party

**Example**

Illustrative handover certificate fields:

| Field | Entry |
| --- | --- |
| System | Line 2 packaging controls |
| Baseline | PLC v3.2.1, HMI v3.2.0, Documentation set R04 |
| Open items at handover | 0 A, 0 B, 9 C (listed in Appendix 1) |
| Concessions | 1 (CN-003: cabinet label material, approved) |
| Warranty start | Date of signature |
| Signed by | Integrator project manager, owner operations manager, owner engineering representative |

**Conditional acceptance.** When handover occurs with open items, record a **conditional acceptance** that names each item, its owner, its due date, the consequence of missing the date (for example retention of a payment or extension of the warranty), and the agreed interim controls.

### Warranty and Post-Handover Support

| Topic | Practice |
| --- | --- |
| Warranty period start | Defined in the contract, and normally linked to the handover or acceptance date |
| Defect reporting | Single reporting channel, with severity levels and response targets |
| Warranty walkdown | A review shortly before warranty expiry to find latent defects |
| Early-life support | Intensified support during the first weeks of production, often with engineers on site or on call |
| Performance monitoring | Review of alarms, downtime, and trend data after startup to detect issues that tests did not show |
| Software updates | Controlled, tested, and recorded. Do not apply updates silently |
| Spare parts consumption | Track usage to refine the spares list |
| Lessons-learned review | Capture what worked and what did not for future projects |

### Common Pitfalls

**Key Points**

- Treating the punch list as a to-do list without priorities, owners, due dates, or verification
- Closing items on the fixer's word alone, without independent verification or evidence
- Items so vague ("check wiring") that nobody can tell when they are done
- Allowing category A items to be reclassified downward to meet a schedule
- Handing over design-stage drawings that do not match the as-built installation
- Delivering a software archive that does not match the program running in the controller
- No version identifiers, checksums, or signatures on the baseline
- Leaving forced values, debug code, test bypasses, or temporary jumpers in the system
- Missing firmware versions, parameter exports, switch configurations, or safety signatures in the archive
- Backups never tested by an actual restore
- Passwords handled insecurely: left in documents, shared by e-mail, or left at defaults
- Documentation in proprietary formats the owner cannot open, or without the matching tool versions and licenses
- Training delivered once, early, without records, or without hands-on practice
- No agreed handling of items deferred beyond handover, resulting in forgotten defects
- No spare parts list or spares delivered, with no identification of critical items
- Relying on the commissioning team's memory instead of capturing known quirks in writing
- Discovering that handover documentation is missing only on the day of the planned sign-off

### Handover Package Quality Audit

Before the formal handover, perform a structured audit of the package.

| Audit test | Method | Pass criterion |
| --- | --- | --- |
| Drawing-to-field check | Sample 10 % to 20 % of terminations, devices, and labels against drawings [Inference: sample size is a project decision] | No discrepancies, or discrepancies corrected and the sample extended |
| I/O list check | Force or simulate selected signals and confirm tag, address, and description | Matches in PLC, HMI, and I/O list |
| Online-offline comparison | Compare running configurations to the archive | Identical, or differences explained and resolved |
| Restore test | Rebuild a controller or simulator from the archive | Starts and runs as expected |
| Document register completeness | Check the register against the contractual document list | No missing items |
| Hyperlink and index check | Open the files from the delivered media | All open correctly |
| Access and credential check | Verify the accounts and access list against the actual systems | Matches, defaults removed |
| Alarm and fault guide check | Trigger selected alarms and compare behavior to the guide | Matches the description |
| Spares check | Inventory against the list | Quantities correct |
| Training evidence check | Review the records | Complete for all required groups |

### Conclusion

Punch lists and handover documentation convert a working installation into an owned, supportable system. The punch list provides disciplined control of what remains to be done, with clear priorities, ownership, verification, and metrics. The handover package provides everything the owner needs afterward: as-built drawings, a verified software and configuration baseline, test and safety records, operating and maintenance material, network and security records, spares, training, and agreed warranty terms. Quality comes from verification: audited drawings, compared and restore-tested archives, independently verified item closures, and documented concessions. Specific content, formats, and acceptance conditions depend on the contract, the owner's standards, the industry, and the applicable regulations, so always confirm them for the project at hand.

**Related Topics**

- Site acceptance testing (SAT) procedures and records
- Factory acceptance testing (FAT) and deviation management
- Change management and configuration management for control systems
- Version control and archiving of PLC projects
- Backup, restore, and disaster recovery for control systems
- Operations and maintenance manual preparation
- Preventive maintenance planning from the handover documentation
- Control system cybersecurity documentation (IEC 62443 practices)
- Training program design for operators and maintenance staff
- Warranty management and early-life support
- Lessons learned and project close-out reviews
- Document control and naming conventions for engineering projects