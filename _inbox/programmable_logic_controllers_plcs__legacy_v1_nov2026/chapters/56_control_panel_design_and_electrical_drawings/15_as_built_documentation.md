## As Built Documentation

### Overview and Definition

As-built documentation is the set of drawings, schedules, software archives, configuration records, and test records revised to show the control system exactly as it was installed, wired, programmed, commissioned, and accepted. It captures every deviation from the original design, including field wiring changes, substituted components, relocated devices, re-addressed I/O, and modified PLC logic.

For a PLC-based control panel, "as built" applies to both physical and logical artifacts:

- **Physical:** schematics, panel layouts, terminal plans, wire and cable schedules, bills of material (BOM), nameplates, and field wiring.
- **Logical:** PLC program, tag database, hardware configuration, HMI project, network settings, drive parameters, and safety validation records.

**Terminology**

| Term | Meaning |
| --- | --- |
| As-designed | The engineering intent before construction begins. |
| Issued for Construction (IFC) | The released design baseline used for fabrication and installation. |
| Red-line / mark-up | Hand or electronic annotations recording differences between IFC and what was actually built. |
| As-built / record drawings | The IFC drawings revised to incorporate all verified red-line changes. Contract usage of these two terms varies. |
| As-found | The condition of an existing installation before any modification. |
| Living documentation | As-built documents maintained under change control for the life of the asset. |

*Contracts and customer specifications often define these terms differently, so confirm the definitions in the governing project specification.*

### Why As-Built Documentation Matters

- **Troubleshooting speed:** Technicians trace faults from the document to the field. Any mismatch turns a minutes-long fix into hours of re-discovery.
- **Safety:** Lockout/tagout, energy isolation, and safety circuit verification depend on drawings that match reality.
- **Compliance:** Machinery and panel standards require technical documentation that corresponds to the delivered equipment.
- **Management of Change (MOC):** MOC is the formal process of evaluating, approving, and recording modifications to a system. It needs an accurate baseline to start from.
- **Modification and expansion:** Engineers designing upgrades rely on the as-built state, not the original design.
- **Spare parts and obsolescence:** Accurate BOMs and firmware records support lifecycle planning.
- **Commercial closure:** Contracts frequently tie final payment or retention release to delivery of accepted as-built documents.
- **Disaster recovery:** An archived, verified PLC project allows controller replacement and restoration.

### Standards and Regulatory Context

| Standard / Source | Relevance to As-Built Documentation |
| --- | --- |
| IEC 60204-1 (Safety of machinery, electrical equipment of machines) | Technical documentation clause requires documentation (diagrams, parts lists, operating and maintenance information) supplied with the machine. |
| NFPA 79 (Electrical Standard for Industrial Machinery) | Includes a technical documentation chapter covering drawings, diagrams, and instructions. Chapter numbering varies by edition. |
| NEC Article 409 and UL 508A | Industrial control panel construction and marking requirements. Panel shops are generally expected to build to documented drawings and BOMs; verify against the current edition and the listing agency's rules. |
| IEC 61082 | Preparation of documents used in electrotechnology. |
| IEC 61355 | Classification and designation of documents for plants, systems, and equipment. |
| IEC 81346 | Reference designation (device tagging) systems. |
| ISA-5.1 | Instrumentation symbols and identification. |
| ISO 9001 | Documented information control (versioning, availability, protection). |
| OSHA 29 CFR 1910.119 (where applicable) | Process safety information and MOC for covered processes. |
| IEC 61511 / ISA-84 | Safety instrumented system lifecycle documentation, where applicable. |
| IEC 62443 | Industrial cybersecurity, relevant to storage and distribution of software and credentials. |
| IEC 61131-3 | PLC programming languages and structure. |

Requirements vary by jurisdiction, industry, edition, and contract. Verify the applicable versions for each project.

### Components of an As-Built Package

#### Electrical Drawings

- Cover sheet, drawing index, and revision history
- Symbol legend and abbreviation list
- Power distribution and one-line diagrams (supply, disconnect, branch protection, transformers, power supplies)
- Control schematics (power circuits, control circuits, safety circuits, PLC I/O sheets)
- Panel layout drawings (backplate, door, enclosure, internal clearances)
- Terminal strip plans, including jumper and spare terminal records
- Wire list and cable schedule (from/to, wire number, gauge, color, cable type and length)
- Field interconnection and device wiring diagrams
- Grounding and bonding diagrams
- Network topology and cabling diagrams

#### Panel Records

- Final BOM with manufacturer, part number, quantity, reference designation, and ratings
- Nameplate and label schedule
- Short-circuit current rating (SCCR) and available fault current data where required
- Thermal calculations, if they were part of the design
- Inspection and listing records

#### PLC and Control Software

- Final PLC project archive (source plus compiled/downloaded versions)
- Hardware configuration (CPU, modules, firmware, rack/slot or device assignments)
- Complete tag and symbol list with descriptions and I/O addresses
- Program documentation (routine/block descriptions, interlock matrix, sequence descriptions)
- Cross-reference and I/O assignment reports
- Retentive data, setpoints, PID tuning values, recipes, and alarm limits
- Safety program signature or checksum records (mechanism is vendor-specific)

#### HMI and SCADA

- HMI project archive and runtime version
- Screen list, alarm list, user/role configuration (excluding plaintext credentials)
- Data connection and driver configuration

#### Networks and Field Devices

- IP address plan, subnet masks, gateways, and VLAN data
- Device names, MAC addresses, and protocol settings (e.g., EtherNet/IP, PROFINET, Modbus TCP)
- Variable frequency drive, soft starter, servo, and instrument parameter sets
- Remote I/O and network switch configuration backups

#### Safety System Records

- Safety function specification and risk assessment references
- Validation and verification records for each safety function
- Emergency stop, light curtain, and interlock test results
- Safety controller or safety relay configuration records

#### Test and Commissioning Records

- Factory Acceptance Test (FAT) and Site Acceptance Test (SAT) records
- I/O checkout sheets (point-to-point)
- Insulation resistance, continuity, and grounding test results
- Punch list closure records

#### Manuals and Administrative Records

- Component datasheets and manuals
- Recommended spare parts list
- Operation and maintenance (O&M) instructions
- MOC and change request log
- Sign-off and acceptance certificate
- Software licenses and entitlement records

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" aria-label="As-Built Package Structure (svg_diagram)">
<title>As-Built Package Structure (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">As-Built Package Structure (svg_diagram)</text>
<g stroke="#555555" stroke-width="1.5">
<line x1="280" y1="205" x2="230" y2="95" />
<line x1="280" y1="205" x2="230" y2="205" />
<line x1="280" y1="205" x2="230" y2="315" />
<line x1="480" y1="205" x2="530" y2="95" />
<line x1="480" y1="205" x2="530" y2="205" />
<line x1="480" y1="205" x2="530" y2="315" />
</g>
<rect x="280" y="170" width="200" height="70" rx="8" fill="#1f4e79" stroke="#0b2540" stroke-width="2" />
<text x="380" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">As-Built Package</text>
<text x="380" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">Released revision, signed off</text>
<g fill="#e8f1fa" stroke="#1f4e79" stroke-width="1.5">
<rect x="30" y="60" width="200" height="70" rx="8" />
<rect x="30" y="170" width="200" height="70" rx="8" />
<rect x="30" y="280" width="200" height="70" rx="8" />
<rect x="530" y="60" width="200" height="70" rx="8" />
<rect x="530" y="170" width="200" height="70" rx="8" />
<rect x="530" y="280" width="200" height="70" rx="8" />
</g>
<g font-family="Arial, sans-serif" text-anchor="middle" fill="#111111">
<text x="130" y="90" font-size="13" font-weight="bold">Electrical Drawings</text>
<text x="130" y="110" font-size="11">schematics, layouts, terminals</text>
<text x="130" y="200" font-size="13" font-weight="bold">Panel Records</text>
<text x="130" y="220" font-size="11">BOM, nameplates, wire list</text>
<text x="130" y="310" font-size="13" font-weight="bold">Network and Devices</text>
<text x="130" y="330" font-size="11">IP plan, drive/instrument configs</text>
<text x="630" y="90" font-size="13" font-weight="bold">PLC and HMI Software</text>
<text x="630" y="110" font-size="11">archive, tag list, checksums</text>
<text x="630" y="200" font-size="13" font-weight="bold">Safety and Test Records</text>
<text x="630" y="220" font-size="11">FAT, SAT, I/O checkout records</text>
<text x="630" y="310" font-size="13" font-weight="bold">Manuals and Admin</text>
<text x="630" y="330" font-size="11">O&amp;M, spares, MOC log, sign-off</text>
</g>
</svg>

### As-Built Workflow

The as-built process runs alongside construction and commissioning. It does not start after them. Waiting until project end is the most common cause of inaccurate documentation.

```mermaid
flowchart TD
    A["IFC drawings and baseline software"] --> B["Fabrication and installation"]
    B --> C["Capture red-line changes in the field"]
    C --> D["Commissioning and testing (FAT/SAT)"]
    D --> E["Update CAD drawings and PLC/HMI archives"]
    E --> F["Walk-down and verification"]
    F --> G{"Discrepancies found?"}
    G -- "Yes" --> E
    G -- "No" --> H["Internal review and approval"]
    H --> I["Release As-Built revision"]
    I --> J["Customer review and sign-off"]
    J --> K["Archive and distribute"]
    K --> L["Ongoing updates under change control"]
```

**Key stages**

1. **Baseline freeze:** Record the exact IFC drawing revisions and PLC project version used for construction.
2. **Red-line capture:** Record each change when it happens, with date, initials, and a reference to the change request or RFI.
3. **Commissioning feedback:** Test results often reveal additional corrections (swapped channels, reversed polarity, wrong setpoints).
4. **Document update:** Drafters update native CAD files, and engineers update the software archive.
5. **Verification:** Compare documents against the physical installation and the running controller.
6. **Release and sign-off:** Issue the as-built revision and obtain formal acceptance.
7. **Archive and distribute:** Store the package in a controlled repository, with a copy at the site.

### Capturing Field Changes

#### What to Record

- Added, removed, or substituted components (including different part numbers or ratings)
- Re-routed or re-numbered wires and changed terminal assignments
- Changed cable types, lengths, or routes
- Re-addressed I/O channels or changed module positions
- Modified PLC logic, interlocks, setpoints, timers, and alarm limits
- Changed network addresses and device names
- Changed device parameters (drive acceleration times, sensor ranges, scaling)
- Added jumpers, bypasses, or temporary modifications that became permanent

#### Mark-up Conventions

Color conventions vary by organization. Follow the project specification when one exists.

| Color | Common Use |
| --- | --- |
| Red | Additions and revisions |
| Green | Deletions |
| Blue or yellow | Items verified with no change |

**Mark-up rules**

- Mark up a single controlled master set, not multiple copies.
- Initial and date each change, and cite the change request, RFI, or work order number.
- Describe the change unambiguously. Avoid notes like "see field."
- Photograph complex wiring changes before closing the enclosure.
- Review and consolidate mark-ups on a regular schedule, such as weekly or at each commissioning milestone.

### Revision Control and Naming

#### Revision Scheme Example

| Revision | Status |
| --- | --- |
| A, B, C | Issued for review or approval |
| 0 | Issued for construction (IFC) |
| 1, 2 | IFC revisions after release |
| AB (or "As-Built") | Revised to reflect verified field conditions |
| AB-1, AB-2 | Post-handover as-built updates under change control |

The scheme above is one example. Many organizations use their own numbering.

#### Title Block and Revision Block

Each drawing should carry:

- Project name and number, drawing title, and sheet number (e.g., "Sheet 12 of 48")
- Current revision, date, drafter, checker, and approver
- A revision history listing the date, description, and initials for every change
- A visible "AS BUILT" status stamp or field on the released revision

**Revision History Example**

| Rev | Date | Description | By | Chk |
| --- | --- | --- | --- | --- |
| 0 | 2026-01-12 | Issued for construction | JD | MK |
| 1 | 2026-02-03 | Added second light curtain per CR-009 | JD | MK |
| AB | 2026-03-14 | As-built per field red-lines and SAT results | JD | MK |

#### File Naming Pattern

```text
<ProjectNo>_<DocType>_<Description>_<Rev>.<ext>

Examples:
P2487_SCH_PanelCP01_Control_RevAB.dwg
P2487_SCH_PanelCP01_Control_RevAB.pdf
P2487_BOM_PanelCP01_RevAB.xlsx
P2487_PLC_CPU01_Project_RevAB.zip
```

### Maintaining Cross-Reference Integrity

An as-built package is only reliable if the identifiers in each document agree with each other. A single signal should be traceable through the whole chain:

**Field device → terminal → wire number → I/O module channel → PLC address → tag name → HMI object**

**Traceability Example**

| Item | Value |
| --- | --- |
| Device (reference designation) | -B3 (Conveyor 3 jam sensor) |
| Field junction box terminal | JB3:7 |
| Panel terminal | X2:19 |
| Wire number | 214 |
| I/O module and channel | Slot 2, channel 8 |
| PLC address | `%IX2.8` (illustrative; format depends on platform) |
| Tag name | `Conv3_JamSensor` |
| HMI object | Conveyor 3 Overview, jam indicator |

**Consistency rules**

- Use one device tag per physical device across schematics, BOM, nameplates, wire list, and PLC comments.
- Reference designations commonly follow a structured scheme such as IEC 81346, but project-specific schemes are acceptable if applied consistently.
- Regenerate reports (wire lists, terminal plans, BOMs) from the CAD database after changes instead of editing them by hand. This applies if the CAD tool supports it, such as EPLAN, AutoCAD Electrical, or WSCAD.
- Update every document affected by a single change in the same revision cycle.

### PLC Program As-Built Archive

#### Contents of a Complete Software Archive

- Native project file(s) in the vendor's format, plus any exported text formats the platform supports
- Hardware configuration, including firmware versions for each module and device
- Tag database export (symbol, data type, address, description)
- Network and device configuration
- HMI and SCADA project files, including runtime and driver versions
- Drive and instrument parameter files
- Safety configuration with signature or checksum records
- A restore procedure describing tool versions and download steps
- A checksum manifest to prove integrity

#### Program Header Documentation

Embed key identification information in the program itself so that a field copy remains self-describing. The following uses IEC 61131-3 comment syntax:

```iecst
(*
  Project        : Packaging Line 2 - Conveyor Control
  Panel          : CP-01
  Program Rev    : AB-02
  As-Built Date  : 2026-03-14
  Author         : J. Doe
  Related Docs   : P2487_SCH_PanelCP01_Control_RevAB

  Revision History
  AB-01  2026-03-10  Re-addressed jam sensor input after channel fault (CR-017)
  AB-02  2026-03-14  Tuned conveyor ramp parameters after SAT; removed test code
*)

// Conv3_JamSensor relocated during commissioning (CR-017)
// Previous : Slot 2, Channel 4 / Terminal X2:15
// Current  : Slot 2, Channel 8 / Terminal X2:19
```

#### Checksum Manifest Generation

A manifest lets future users confirm that the archive has not been altered or corrupted.

```python
import hashlib
import json
import pathlib
import datetime

ROOT = pathlib.Path("AsBuilt_Package_RevAB")
manifest = {
    "generated_utc": datetime.datetime.now(datetime.timezone.utc).isoformat(),
    "files": {},
}

for path in sorted(ROOT.rglob("*")):
    if path.is_file() and path.name != "MANIFEST.json":
        digest = hashlib.sha256()
        with path.open("rb") as f:
            for chunk in iter(lambda: f.read(65536), b""):
                digest.update(chunk)
        manifest["files"][path.relative_to(ROOT).as_posix()] = digest.hexdigest()

(ROOT / "MANIFEST.json").write_text(json.dumps(manifest, indent=2))
print(f"Hashed {len(manifest['files'])} files")
```

#### Version Control for Software Archives

```bash
git init
git add .
git commit -m "As-built baseline: CPU01 project Rev AB-02"
git tag -a asbuilt-RevAB-02 -m "As-built release, signed off 2026-03-14"
```

Binary project files do not produce readable diffs. Some platforms provide text-based exports (for example, XML-based project exports or PLCopen XML) that work better with version control. Availability and fidelity of these exports vary by vendor and software version.

#### Additional Software Practices

- **Online/offline comparison:** Compare the running controller against the archived project. Most vendor tools provide a compare function, but behavior and scope vary by product.
- **Remove temporary artifacts:** Delete test code, forced values, bypassed interlocks, and debug flags before the final archive. If any bypass remains by design, document it.
- **Document tuned values:** Record PID gains, scaling constants, timer presets, and alarm limits changed during commissioning.
- **Record firmware versions:** Hardware replacement later may require matching firmware.
- **Capture retained data:** If recipes or retained setpoints are not stored in the program, export them separately.

### Verification of As-Built Accuracy

#### Verification Methods

| Method | Purpose |
| --- | --- |
| Panel walk-down | Compare physical layout, device tags, and labels to drawings. |
| Point-to-point wiring check | Confirm terminals and wire numbers against the wire list. |
| I/O checkout | Force or actuate each device and confirm the correct PLC address responds. |
| Software compare | Confirm the controller contents match the archive. |
| Parameter audit | Compare drive and instrument settings against the parameter files. |
| Document cross-check | Compare BOM, nameplates, and schematics for consistent tags and part numbers. |

#### Quantifying Documentation Quality

A simple completeness and accuracy measure supports acceptance decisions:

$$C = \frac{N_{verified}}{N_{total}} \times 100\%$$

where $N_{verified}$ is the number of I/O points (or drawing sheets) verified to match the field, and $N_{total}$ is the total number in scope.

A discrepancy rate can also be tracked:

$$D = \frac{N_{discrepant}}{N_{total}} \times 100\%$$

**Example:** A panel has 480 I/O points. Six points show address or terminal mismatches during verification.

$$D = \frac{6}{480} \times 100\% = 1.25\%$$



$$C = 100\% - 1.25\% = 98.75\%$$

Acceptance thresholds are a contractual matter. Many specifications require every discrepancy to be corrected before sign-off.

#### Automated I/O Reconciliation

Compare the as-built I/O list against the PLC tag export to catch mismatches before sign-off.

```python
import csv

def load(path, key, value):
    with open(path, newline="", encoding="utf-8") as f:
        return {row[key].strip(): row[value].strip() for row in csv.DictReader(f)}

io_list = load("io_list.csv", "tag", "address")
plc_tags = load("plc_tag_export.csv", "tag", "address")

only_in_io_list = sorted(set(io_list) - set(plc_tags))
only_in_plc = sorted(set(plc_tags) - set(io_list))
mismatched = sorted(
    t for t in set(io_list) & set(plc_tags) if io_list[t] != plc_tags[t]
)

print("In I/O list only:", only_in_io_list)
print("In PLC only:", only_in_plc)
for tag in mismatched:
    print(f"Address mismatch {tag}: list={io_list[tag]} plc={plc_tags[tag]}")
```

**Output**

```text
In I/O list only: []
In PLC only: ['Spare_DI_02']
Address mismatch Conv3_JamSensor: list=%IX2.4 plc=%IX2.8
```

In this output the I/O list was not updated after the sensor moved from channel 4 to channel 8. Correcting the I/O list (and the schematic, wire list, and terminal plan) resolves the discrepancy.

### Example: A Field Change Carried Through the Package

**Scenario:** During commissioning, input channel 4 on a digital input module fails its checkout. The technician moves the Conveyor 3 jam sensor to channel 8 and re-terminates it. The change is approved as CR-017.

**Documents affected**

| Document | Required Update |
| --- | --- |
| I/O schematic sheet | Change channel label and terminal reference. |
| Terminal plan | Update terminal X2:15 to spare, X2:19 to wire 214. |
| Wire list | Revise from/to entry for wire 214. |
| PLC program and tag database | Re-map `Conv3_JamSensor` to the new address. |
| I/O list | Update address column. |
| HMI | Verify the data link still reads the correct tag (no change if tag-based). |
| I/O checkout sheet | Record retest result for the new channel. |
| Change log | Record CR-017 with date, author, and approver. |
| Spare channel register | Mark channel 4 as faulty or out of service. |

This single physical change touches at least eight documents, which is why changes must be tracked as a set and not as isolated drawing edits.

#### Drawing Status Lifecycle

```mermaid
stateDiagram-v2
    [*] --> IFC
    IFC --> RedlineInProgress : field changes recorded
    RedlineInProgress --> AsBuiltDraft : CAD and software updated
    AsBuiltDraft --> RedlineInProgress : discrepancy found
    AsBuiltDraft --> Verified : walk-down passed
    Verified --> AsBuiltReleased : approval and sign-off
    AsBuiltReleased --> Superseded : later change under MOC
    Superseded --> [*]
```

### Delivery Formats, Packaging, and Handover

#### Recommended Folder Structure

```text
P2487_AsBuilt_RevAB/
├── 01_Drawings/
│   ├── PDF/
│   └── Native_CAD/
├── 02_BOM_and_Schedules/
├── 03_PLC_Software/
│   ├── Project_Archive/
│   ├── Tag_Exports/
│   └── Firmware_Register.xlsx
├── 04_HMI_SCADA/
├── 05_Network_and_Device_Configs/
│   ├── Drives/
│   ├── Instruments/
│   └── Network_Switches/
├── 06_Safety_Records/
├── 07_Test_Records/
│   ├── FAT/
│   ├── SAT/
│   └── IO_Checkout/
├── 08_Manuals_and_Datasheets/
├── 09_MOC_and_Change_Log/
├── 10_Sign_Off/
└── MANIFEST.json
```

#### Format Guidance

- **Drawings:** Provide a searchable PDF set (with bookmarks and hyperlinked index if possible) plus native CAD files so future modifications are possible.
- **Software:** Deliver native project archives, plus text or XML exports where the platform supports them.
- **Spreadsheets and lists:** Provide editable formats (XLSX or CSV) for I/O lists, wire lists, and BOMs.
- **Panel copy:** Leave a laminated or protected print set (or a QR-coded link to the controlled repository) in the enclosure's document pocket.
- **Media:** Deliver on managed storage or a controlled repository, with a second copy retained by the integrator for the contractual retention period.

#### Acceptance Sign-Off Statement (Template)

```text
AS-BUILT CERTIFICATION

Project: ______________  Panel/System: ______________
Documentation Revision: AB   Date: ______________

The undersigned certify that the attached documentation has been
verified against the installed equipment and the running control
software as of the date above, and reflects the system as built.

Verification performed (check):
[ ] Panel walk-down      [ ] Point-to-point wiring check
[ ] I/O checkout         [ ] Software compare (online vs archive)
[ ] Parameter audit      [ ] Safety function validation

Prepared by: ____________  Reviewed by: ____________
Customer acceptance: ____________  Date: ____________
```

### Retention, Security, and Access Control

- **Credential handling:** Do not store passwords, license keys, or cryptographic secrets in plaintext within the documentation. Deliver them through a separate, controlled channel agreed with the customer.
- **Access control:** Restrict write access to the document repository and keep read access limited to authorized personnel. Industrial cybersecurity frameworks such as IEC 62443 address secure handling of control system information.
- **Integrity:** Keep the checksum manifest, and re-verify it whenever the archive is restored.
- **Backups:** Maintain at least one off-site or off-line copy of the archive.
- **Retention period:** Set by contract, regulation, or company policy. Many organizations retain documentation for the lifetime of the asset [Inference].
- **Redistribution:** Treat drawings and software as proprietary or confidential unless the contract states otherwise.

### Common Pitfalls

- Starting as-built updates only after commissioning ends, when memory and red-lines are unreliable
- Updating drawings but not the PLC program, I/O list, HMI, or wire list (or the reverse)
- Multiple uncontrolled red-line copies in circulation
- Editing generated reports (wire lists, BOMs) by hand so they diverge from the CAD database
- Leaving test code, forced values, or bypasses in the final program
- Failing to record firmware versions and module revisions
- Missing parameter backups for drives and instruments
- Delivering PDF-only drawings with no native CAD files
- Unlabeled or inconsistent device tags between drawings and the physical panel
- No sign-off record to establish which revision is authoritative
- Not updating as-builts after post-handover modifications, causing documentation drift

### Best Practices Checklist

- [ ] IFC baseline (drawing revisions and software version) recorded before construction
- [ ] A single controlled red-line set maintained during installation and commissioning
- [ ] Every change tied to a change request, RFI, or work order
- [ ] Native CAD files updated and reports regenerated from the database
- [ ] I/O list, wire list, terminal plan, BOM, and PLC tag database reconciled
- [ ] Software archive created from the controller's verified running state
- [ ] Firmware, hardware configuration, and parameter files archived
- [ ] Test code and temporary bypasses removed or documented
- [ ] Walk-down, I/O checkout, and online/offline compare completed
- [ ] Checksum manifest generated and stored with the package
- [ ] Revision, "AS BUILT" status, and date visible on every drawing
- [ ] Sign-off certificate completed by all required parties
- [ ] Copy placed at the panel and in the controlled repository
- [ ] Post-handover changes routed through MOC with as-built revision updates

**Key Points**

- As-built documentation records the system as actually installed and programmed. It is not a copy of the original design.
- It covers both physical artifacts (drawings, BOMs, wire lists) and logical artifacts (PLC, HMI, network, and device configurations).
- Capture changes continuously during construction and commissioning, not afterward.
- Consistent identifiers (device tags, wire numbers, terminals, I/O addresses, tag names) make the package traceable end to end.
- Verification through walk-downs, I/O checkout, and software comparison is what makes the documents trustworthy.
- Revision control, checksums, and formal sign-off establish which version is authoritative.
- After handover, as-builts must be maintained under change control to remain useful.
- Behavior of software tools, export formats, and contractual requirements varies by vendor, platform version, and project. Confirm specifics for each project.

**Conclusion**

Accurate as-built documentation turns a delivered control panel from a black box into a maintainable asset. It supports safe troubleshooting, controller recovery, compliance, expansion, and contractual closure. The discipline is simple but must be applied consistently: freeze a baseline, record every change as it happens, update all affected documents together, verify against the field and the running controller, and release a signed, revision-controlled package. Maintaining that package through change control keeps it accurate throughout the life of the installation.

**Related Topics**

- Red-line markup and drawing mark-up workflows
- Management of Change (MOC) procedures for control systems
- Electrical CAD tools and database-driven drawing generation (EPLAN, AutoCAD Electrical, WSCAD)
- Reference designation systems (IEC 81346) and device tagging standards
- I/O list development and I/O checkout procedures
- Factory Acceptance Testing (FAT) and Site Acceptance Testing (SAT)
- PLC project backup, version control, and disaster recovery
- Wire list, cable schedule, and terminal plan generation
- Panel labeling, nameplates, and arc-flash/SCCR marking
- Safety function validation documentation
- Industrial cybersecurity for engineering documentation (IEC 62443)
- Document control systems and retention policies