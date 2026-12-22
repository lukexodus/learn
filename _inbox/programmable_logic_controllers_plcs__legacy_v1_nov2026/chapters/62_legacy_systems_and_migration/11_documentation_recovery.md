## Documentation Recovery


Documentation recovery is the structured process of reconstructing accurate, usable technical documentation for an existing PLC-based control system whose original documents are missing, outdated, incomplete, or untrustworthy. It combines program and configuration extraction from the controllers, field verification of wiring and devices, behavioral observation of the running process, interviews with operators and maintenance staff, and consolidation into controlled, version-managed records. The output is a verified documentation set that can support troubleshooting, migration design, safety assessment, and long-term maintenance.

**Key Points**

- The **running system is the only authoritative source of truth**. Drawings, backups, and manuals are claims about the system that must be verified against it.
- Recovery is usually triggered by migration planning, an obsolescence event, a failure with no usable backup, an acquisition, an audit, or a safety or cybersecurity assessment.
- Documentation recovery is **non-invasive first**: read-only uploads, passive observation, and inspection precede anything that could alter controller state or process behavior.
- Recovered information should be assigned a **confidence level** (verified, partially verified, unverified) so that downstream users know what can be trusted.
- Four documentation domains are normally recovered: **control software**, **hardware and I/O**, **electrical and network wiring**, and **process and operational behavior**.
- Recovery is only complete when the output is stored under **version control and change control**, so it does not decay again.
- Uploading from or connecting to a live controller carries risk. Controller behavior during upload can vary by platform, firmware, and CPU load, so confirm vendor guidance and obtain approval before connecting.

### Terminology and Refreshers

| Term | Meaning |
| --- | --- |
| As-built documentation | Documentation reflecting the system as actually installed and running, as opposed to the original design intent |
| As-found | The condition of the system when first inspected, before any recovery-related changes |
| Upload | Reading the program, configuration, and data from a controller into an engineering workstation |
| Online/offline compare | Comparing the program inside the controller (online) with a project file on disk (offline) to detect differences |
| Symbol table / tag database | The mapping of human-readable names to memory addresses or I/O points |
| Cross-reference | A listing of everywhere an address or tag is read or written in the program |
| I/O list | A structured table of every input and output point with address, tag, description, device, wiring location, and signal characteristics |
| Loop diagram | A drawing showing all components in a single instrument loop from field device to control system |
| Red-line markup | Hand-marked corrections on existing drawings that capture field differences before formal redrawing |
| Configuration management | The discipline of identifying, controlling, and recording versions of system artifacts |
| Reverse engineering | Deriving design intent and function from the implemented system |
| Block protection / know-how protection | Vendor features that password-protect or encrypt program blocks so that logic cannot be viewed or uploaded |

### Why Documentation Becomes Unreliable

| Cause | Effect |
| --- | --- |
| Undocumented field changes and "temporary" modifications | Drawings and programs no longer match the plant |
| Multiple engineers over decades, with different conventions | Inconsistent naming and structure |
| Lost or retired engineering software and licenses | Backups exist but cannot be opened |
| Program changes made online and never saved offline | Archived source differs from running code |
| Staff turnover and retirement | Tacit knowledge disappears |
| Vendor or integrator departure | Source files, passwords, and design documents are unavailable |
| Physical media decay or loss | Floppy disks, old laptops, and proprietary memory cards become unreadable |
| Documents stored in paper-only form | Pages are damaged, incomplete, or filed incorrectly |
| Mergers, relocations, and plant reorganization | Records scattered or discarded |

### Recovery Scope and Deliverables

| Domain | Typical recovered artifacts |
| --- | --- |
| Control software | Verified program backups, tag/symbol database, program structure description, comment-enriched logic, data and parameter lists, task and scan configuration |
| Hardware and I/O | Hardware configuration, module list with part numbers, firmware revisions, rack layout, I/O list, spare capacity, power distribution |
| Electrical | Schematics, panel layouts, terminal plans, cable schedules, grounding and shielding records |
| Network and communications | Network topology diagram, IP/addressing plan, protocol and register maps, switch and gateway configurations |
| Field devices and drives | Parameter sets, device lists, calibration data, instrument datasheets |
| Process and operational | Functional description, sequences of operation, interlock and permissive matrix, alarm list, operating modes, recipes |
| HMI/SCADA | Screen inventory, tag-to-PLC mapping, alarm configuration, user roles, scripts |
| Safety | Safety function list, safety logic documentation, proof test records |
| Management | Asset register, spare parts list, license inventory, access credentials register (stored securely), change log, risk register |

### Recovery Workflow

```mermaid
flowchart TD
    A["Define scope, risks, and objectives"] --> B["Collect and inventory existing records"]
    B --> C["Safety and access planning"]
    C --> D["Non-invasive survey: photos, nameplates, topology"]
    D --> E["Extract controller programs and configurations"]
    E --> F{"Upload successful and readable?"}
    F -- "No" --> G["Resolve: passwords, protected blocks, tooling, vendor support"]
    G --> E
    F -- "Yes" --> H["Compare online vs. archived offline project"]
    H --> I["Document software structure and tag database"]
    I --> J["Field verification: I/O, wiring, devices, networks"]
    J --> K["Behavioral verification: sequences, interlocks, loops, alarms"]
    K --> L["Interview operators, maintenance, and engineers"]
    L --> M["Consolidate, redraw, and assign confidence levels"]
    M --> N["Peer review and field walkdown of final documents"]
    N --> O{"Accepted?"}
    O -- "No" --> J
    O -- "Yes" --> P["Store under version control, publish, and establish change process"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="900" height="300" role="img">
<title>Documentation Recovery Sources and Cross-Verification (svg_diagram)</title>
<rect x="0" y="0" width="900" height="300" fill="#ffffff" />
<text x="450" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Documentation Recovery Sources and Cross-Verification (svg_diagram)</text>
<rect x="20" y="60" width="190" height="52" rx="6" fill="#eef3fb" stroke="#1f3a6e" stroke-width="2" />
<text x="115" y="91" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1f3a6e">Controller upload (program, config)</text>
<rect x="20" y="130" width="190" height="52" rx="6" fill="#eef3fb" stroke="#1f3a6e" stroke-width="2" />
<text x="115" y="161" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1f3a6e">Archived backups and old drawings</text>
<rect x="20" y="200" width="190" height="52" rx="6" fill="#f4f0e6" stroke="#6b4e16" stroke-width="2" />
<text x="115" y="231" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#6b4e16">Field inspection and wiring checks</text>
<rect x="20" y="268" width="190" height="26" rx="6" fill="#e9f5ec" stroke="#1b7f3b" stroke-width="2" />
<text x="115" y="286" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1b7f3b">Operator and maintenance interviews</text>
<rect x="350" y="105" width="200" height="90" rx="8" fill="#fff8e1" stroke="#a37400" stroke-width="2" />
<text x="450" y="140" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#a37400">Cross-Verification</text>
<text x="450" y="160" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#a37400">Reconcile conflicts,</text>
<text x="450" y="176" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#a37400">assign confidence levels</text>
<rect x="690" y="105" width="190" height="90" rx="8" fill="#eef3fb" stroke="#1f3a6e" stroke-width="2" />
<text x="785" y="140" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#1f3a6e">Verified As-Built Set</text>
<text x="785" y="160" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1f3a6e">Under version control</text>
<text x="785" y="176" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#1f3a6e">and change control</text>
<line x1="210" y1="86" x2="348" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="210" y1="156" x2="348" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="210" y1="226" x2="348" y2="165" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="210" y1="281" x2="348" y2="178" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="550" y1="150" x2="688" y2="150" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
</svg>

### Phase 1: Planning and Risk Assessment

Define why recovery is needed, because the purpose sets the required depth. Recovery for a like-for-like migration needs deep logic and I/O accuracy, while recovery for a maintenance reference may prioritize drawings and backups.

**Planning checklist**

- Objectives, scope boundaries (which lines, panels, and systems), and priority order by criticality.
- Stakeholders: operations, maintenance, engineering, safety, IT/OT security, quality or regulatory, and vendors.
- Risk assessment for connecting to live controllers, entering panels, and observing hazardous equipment.
- Permit, lockout/tagout, arc-flash, and hot-work requirements for physical inspection. Panel access should follow the site's electrical safety program, and many tasks should be done only when de-energized.
- Required tools, software versions, adapters, and licenses (see the tooling table).
- Backup plan: a verified backup before any online connection that may affect the process.
- Production windows for tasks that need downtime, such as certain cable traces or I/O forcing tests.
- A documentation standard (naming, templates, drawing software, file structure) so recovered material is consistent.
- Secure handling of credentials, passwords, and protected program content.

### Phase 2: Collecting and Inventorying Existing Records

Gather everything before touching the system.

| Source | What to look for |
| --- | --- |
| Engineering file servers, laptops, and shared drives | Project files, drawings, exports, old versions |
| Removable media and memory cards | Backups, firmware images, logged configuration |
| Paper files and panel pockets | Schematics, red-line sets, commissioning records |
| Vendor and integrator archives | Source code, design specifications, FAT/SAT records |
| Maintenance management system (CMMS) | Asset lists, work order history, part numbers |
| Purchasing records | Equipment models, quantities, installation dates |
| Operator logbooks and shift notes | Workarounds, recurring faults, manual procedures |
| HMI/SCADA servers and historians | Tag lists, alarm databases, screens, trends |
| Prior audits, HAZOP, and SIL reports | Safety function descriptions and assumptions |
| Photographs and videos | Past installations and modifications |

Create a **document register** listing each item, its source, date, revision, apparent completeness, and trust level. Treat anything undated as suspect.

### Phase 3: Non-Invasive Physical Survey

- **Photograph** every panel (doors open and closed), nameplates, terminal strips, module labels, wiring ducts, and field junction boxes, with a scale reference or numbering scheme to link images to locations.
- **Record equipment data**: manufacturer, model and catalog numbers, serial numbers, hardware version, firmware version (from the label or the device display), power rating, and installation location.
- **Map the rack and module arrangement**, including slot numbers, module types, switch and jumper settings, and battery or memory card status.
- **Identify communication hardware** such as switches, gateways, serial converters, and fiber media, and label the cables.
- **Note condition**: heat damage, corrosion, loose terminals, undersized conductors, unlabeled wires, and non-standard modifications.
- **Capture environmental data** where relevant, such as temperature, vibration, and contamination, because they influence migration choices.

Take photographs and notes **before** disturbing anything. Wires removed during inspection must be re-labeled, and no terminal should be disturbed on a live circuit.

### Phase 4: Controller Data Extraction

#### Pre-Connection Checklist

- Obtain approval from operations and engineering, and confirm that the process is in a state where a connection is acceptable.
- Identify the exact controller model, firmware, and engineering software version needed. Mismatched software and firmware can fail to connect, or may prompt changes.
- Verify the physical interface and settings (serial parameters, IP address ranges, adapters, drivers).
- Use a dedicated, malware-scanned engineering workstation, and keep a record of what is connected.
- Confirm that a known-good backup exists or that the upload itself will become the backup.
- Prefer **read-only** access modes, and do not download, change mode, or force values unless the plan requires it.
- Be aware that some platforms can stall, fault, or change output states during large uploads or if the connection is interrupted. This varies by vendor and firmware, so consult vendor documentation.

#### Items to Extract

| Item | Notes |
| --- | --- |
| Program/logic blocks | All tasks, routines, function blocks, and libraries |
| Hardware configuration | Module types, addresses, parameters, diagnostics settings |
| Tag/symbol database and comments | Often partly or entirely missing in older systems |
| Data values | Setpoints, recipe values, retentive data, preset values |
| Network configuration | IP address, device names, routing, protocol parameters |
| Security settings | Password levels, access control (record handling securely) |
| Diagnostic buffers and fault logs | History of faults and mode changes |
| Firmware versions | Controller, I/O, drives, communication modules |
| Memory usage and scan times | Baseline for migration sizing |
| Time and clock settings | Time source and synchronization |
| Date and revision stamps | Evidence of recent changes |

#### Handling Obstacles

| Obstacle | Typical approaches |
| --- | --- |
| Lost passwords | Search records, consult vendor or integrator, use official vendor recovery procedures where available. Methods that bypass protection may breach license terms, warranty, or law, so confirm legal and contractual authority first |
| Protected or encrypted blocks | Contact the original author or the vendor. If logic cannot be extracted, document behavior through black-box testing instead |
| Obsolete software or hardware interface | Maintain a virtual machine or legacy laptop with archived software. Use compatible adapters or vendor-supported converters |
| No offline project for an older controller | Upload may recover logic but lose comments and symbol names, because some platforms do not store them in the controller |
| Proprietary or discontinued platform | Consult third-party specialists, user communities, and surviving vendor documentation |
| Controller in a faulted state | Document the fault, and do not clear it until its meaning is understood |
| Backup battery or memory exhausted | Replace according to vendor instructions, and note that volatile data may already be lost |

#### Online/Offline Comparison

If an archived project exists, compare it with the running program:

- Use the engineering software's compare feature or a checksum comparison where available.
- Classify differences: identical, cosmetic (comments, names), functional (logic changes), data-only (setpoints), or configuration.
- Any functional difference means the archived project cannot be trusted as the source for the system, and the **uploaded program becomes the primary reference**.

Store a read-only copy of each upload with a recorded hash value so that later copies can be proven unchanged. For a file $F$ and cryptographic hash function $H$, integrity is confirmed when:

$$H(F_{stored}) = H(F_{original})$$

**Example**

```bash
sha256sum Line3_PLC_upload_2026-11-23.zip > Line3_PLC_upload_2026-11-23.zip.sha256
sha256sum -c Line3_PLC_upload_2026-11-23.zip.sha256
```

**Output**

```text
Line3_PLC_upload_2026-11-23.zip: OK
```

### Phase 5: Software Documentation (Reverse Engineering the Logic)

#### Structural Documentation

1. **Program inventory**: tasks, routines, blocks or subroutines, their call hierarchy, execution rates, and trigger conditions.
2. **Tag and address inventory**: every address with a type, description, scaling, units, and read/write usage.
3. **Cross-reference analysis**: identify outputs with multiple writers, tags that are never used (orphans), and tags written but never read.
4. **Memory map**: data areas, retentive ranges, and reserved regions.
5. **Functional grouping**: assign logic to equipment, process areas, or functions (for example, pump control, alarm handling, communication).

#### Function Reconstruction

For each block or routine, record:

- Purpose (inferred and then confirmed by observation)
- Inputs and outputs
- Conditions, interlocks, and permissives
- Timers, counters, and their presets
- Special instructions: math, indirect addressing, message instructions, PID, and sequencers
- Dependencies on mode, recipe, or time of day

Add comments directly to the recovered code where the platform permits, and also store a separate human-readable description.

#### Common Hazards in Legacy Code

| Hazard | Why it matters |
| --- | --- |
| Indirect or computed addressing | Makes it difficult to know which addresses are accessed |
| Self-modifying or data-driven logic | Behavior depends on stored values, not only on rungs |
| Reused or overlapping memory | One address serves several purposes |
| Hard-coded constants and "magic numbers" | Process knowledge embedded without explanation |
| Disabled or bypassed logic | Intentional workaround or leftover from testing |
| Forced I/O stored in the program | May hide real signal behavior |
| Scan-order dependence | Logic works only because of execution sequence |
| Undocumented communication writes | External systems alter data without any visible local logic |
| Duplicate coils or outputs | Last-written-wins behavior may mask defects |

#### Conversion to Neutral Documentation Forms

To make logic understandable independent of the legacy platform, capture it as:

- **Cause-and-effect matrix** for interlocks and trips
- **State diagrams** for sequences
- **Control narratives** (plain-language descriptions)
- **Functional flowcharts** for algorithms
- **Tables** for alarms, setpoints, and I/O

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Starting: StartCmd and Permissives OK
    Starting --> Running: Feedback confirmed within timeout
    Starting --> Faulted: Feedback timeout
    Running --> Stopping: StopCmd or Trip
    Stopping --> Idle: Stopped confirmed
    Faulted --> Idle: Reset and fault cleared
```

The diagram above is an example of a recovered motor sequence expressed as a state diagram. Its states and transitions must be confirmed against the actual logic and observed behavior.

### Phase 6: Hardware, I/O, and Electrical Documentation

#### I/O List Reconstruction

Combine the hardware configuration with field verification:

| Column | Description |
| --- | --- |
| Rack/slot/channel | Physical location |
| PLC address or tag | Logical identifier |
| Signal type | DI, DO, AI, AO, pulse, serial, and so on |
| Electrical characteristics | Voltage, sink/source, 4–20 mA, thermocouple type |
| Field device tag | Device identifier and description |
| Terminal and cable reference | Wiring path and cable tag |
| Range and units | Engineering span, scaling, and alarm limits |
| Normal state | N.O. or N.C., fail-safe action |
| Status | Verified, unverified, spare, or unused |
| Notes | Anomalies and workarounds |

#### Field Verification Methods

| Method | Use |
| --- | --- |
| Wire tracing (point-to-point) | Confirms the path from the device to the terminal to the module |
| Signal injection and observation | Confirms the address that responds to a given device |
| Forcing/toggling outputs | Confirms the device driven by an output. This is hazardous on live equipment and must follow strict permit and safety controls |
| Loop calibrator and multimeter checks | Confirms analog ranges, polarity, and scaling |
| Observing process during operation | Confirms which tags change with real events |
| Device nameplate and parameter read-out | Confirms drive and instrument identity and configuration |

Re-verifying wiring uses the same disciplined approach as wiring checks at installation: de-energize and lock out where possible, prove dead, and trace conductors against the drawings or against the physical path when no drawings exist.

#### Redrawing Electrical Documentation

- Start from red-lined copies of whatever drawings exist, and mark every verified connection.
- Where no drawings exist, draw schematics from the physical wiring, using consistent symbols (for example IEC 60617 or ANSI/NEMA conventions as adopted by the site).
- Produce panel layout drawings, terminal block plans, cable schedules, and power distribution diagrams.
- Mark unverified items clearly, for example with a revision cloud and a "to be verified" note.
- Assign drawing numbers and revision control, and file drawings in a controlled repository.

#### Network Documentation

- Create a topology diagram (physical and logical) listing devices, ports, media, and addresses.
- Build an IP and device-name plan including subnets, VLANs, gateways, and reserved ranges.
- Document protocol and register maps for Modbus, PROFINET, EtherNet/IP, serial links, and others.
- Capture switch, router, and firewall configurations, and record firmware versions.
- Passive network capture (for example, a mirrored port) can reveal undocumented devices and traffic patterns. Obtain IT/OT approval, and do not run active scans on fragile legacy devices without a risk assessment, since some older controllers can fail when scanned.

| Network item | Recorded data |
| --- | --- |
| Device | Name, role, model, firmware, MAC, IP, location |
| Link | Medium, speed, port-to-port connection |
| Service | Protocol, ports, direction, purpose |
| Data exchange | Source, destination, tags/registers, rate, data type |
| Security | Segmentation, access paths, remote connections |

### Phase 7: Behavioral and Process Verification

When code is protected, absent, or suspected to be inaccurate, behavior becomes the specification.

#### Black-Box Observation

- Record trends and event logs during normal operation, startup, shutdown, product changeover, and abnormal events.
- Observe operators performing procedures, and capture the sequence of inputs and the system response.
- Record outputs against inputs to derive truth tables, timing, and thresholds.
- Capture alarm and trip points by reviewing alarm histories and, when authorized, by controlled testing during shutdowns.

#### Controlled Testing

- Perform tests only with an approved procedure, safe process conditions, and defined rollback.
- Test interlocks individually, and record the condition, the response, and the time delay.
- For timers and delays, measure the actual time, since presets may be modified by logic.

For a time delay $t$ measured over $n$ trials, summarize the delay with the sample mean and the sample standard deviation:

$$\bar{t} = \frac{1}{n}\sum_{i=1}^{n} t_i \qquad s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}\left(t_i - \bar{t}\right)^2}$$

A standard deviation of the same order as the scan time suggests the variation is due to scan-time quantization, not to a changing delay.

**Example**

Five trials of a start-feedback timeout give 5.01, 5.04, 5.02, 5.05, and 5.03 seconds:

$$\bar{t} = \frac{5.01+5.04+5.02+5.05+5.03}{5} = 5.03\ \text{s}$$



$$s = \sqrt{\frac{(-0.02)^2+(0.01)^2+(-0.01)^2+(0.02)^2+(0.00)^2}{4}} = \sqrt{\frac{0.001}{4}} \approx 0.016\ \text{s}$$

The recorded delay is therefore documented as approximately 5.0 s with a measurement spread of about 0.02 s, consistent with a 5 s preset plus scan and filter effects. The statistical summary documents the observation only. Whether the preset is exactly 5.0 s should be confirmed from the program data.

#### Control Loop Characterization

For loops whose tuning is unknown:

- Record PID parameters, algorithm form, sample time, output limits, and setpoint and process variable ranges.
- Record a step response (rise time, overshoot, settling time, steady-state error) as the baseline for later comparison.
- Document control mode (auto/manual/cascade), tracking, and anti-windup behavior as observed.

### Phase 8: Capturing Tacit Knowledge

Interview operators, maintenance technicians, and retired engineers if possible.

| Question area | Examples |
| --- | --- |
| Normal operation | What does a normal startup look like? What do you do each shift? |
| Quirks and workarounds | What do you always have to do manually? Which alarms do you ignore? |
| History | What was changed after the original installation? Why? |
| Failure patterns | What breaks most often? How is it recovered? |
| Safety | Which interlocks are bypassed, when, and who authorizes it? |
| Seasonal or rare events | What happens during product changeover, cleaning, or cold weather? |
| Interfaces | Which other systems read from or write to this equipment? |

Record interviews in a structured template, attribute each statement to its source, and validate claims against observation. Operator memory is valuable but fallible, so unverified statements remain labelled as such.

### Confidence Classification

Assign every recovered item a confidence level so users know how far to trust it.

| Level | Definition | Evidence |
| --- | --- | --- |
| A: Verified | Confirmed by physical inspection and functional test | Test record, signed walkdown |
| B: Corroborated | Consistent across two independent sources | Upload plus drawing, or interview plus observation |
| C: Single-source | Found in one source, not yet checked | Single drawing, uploaded program only |
| D: Unverified or contradictory | Sources conflict or the item is a hypothesis | Open question listed in the issue log |

Report the proportion of items at each level as a measure of recovery maturity:

$$C_A = \frac{N_A}{N_{total}} \times 100\%$$

where $N_A$ is the number of items at level A and $N_{total}$ is the number of recovered items in scope. Define in advance the minimum level required for each use. For example, migration of safety interlocks would normally demand level A, while a spare parts list may accept level B.

### Tools and Techniques

| Category | Examples |
| --- | --- |
| Vendor engineering software | Manufacturer programming tools, with matching versions |
| Compare and diff tools | Built-in project comparison, text and structured diff tools on exported source |
| Export formats | Text, XML, or CSV exports of logic and tags for analysis and search |
| Documentation generators | Vendor-provided or third-party tools that produce cross-references and reports |
| CAD/ECAD software | Drawing and schematic production |
| Network analysis | Packet capture and protocol analyzers (used passively) |
| Measurement | Multimeter, loop calibrator, insulation tester, clamp meter, thermal camera |
| Data logging | Trend recorders, historian queries, protocol loggers |
| Database/spreadsheet tools | I/O lists, tag tables, traceability |
| Version control | Git or a document management system with access control |
| Virtualization | Virtual machines that preserve old engineering software and operating systems |
| Photography | Panel and field documentation |

### Practical Example: Automated Cross-Check of I/O List Against Exported Tag Database

The following Python script compares a recovered I/O list (CSV) with a tag export from the controller (CSV), then flags addresses that appear in one list and not the other, along with mismatched descriptions. It requires `pandas` and assumes columns `address` and `description` in both files. Adapt column names to the actual export format.

```python
import pandas as pd

def load(path, label):
    df = pd.read_csv(path, dtype=str).fillna("")
    df["address"] = df["address"].str.strip().str.upper()
    df["description"] = df["description"].str.strip()
    dupes = df[df.duplicated("address", keep=False)]
    if not dupes.empty:
        print(f"[WARN] Duplicate addresses in {label}:")
        print(dupes[["address", "description"]].to_string(index=False))
    return df.drop_duplicates("address").set_index("address")

def main(io_path, tag_path):
    io_list = load(io_path, "I/O list")
    tags = load(tag_path, "tag export")

    only_io = sorted(set(io_list.index) - set(tags.index))
    only_tags = sorted(set(tags.index) - set(io_list.index))
    both = sorted(set(io_list.index) & set(tags.index))

    print(f"In I/O list but not in program (possible spare or wrong address): {len(only_io)}")
    for a in only_io:
        print(f"  {a}: {io_list.loc[a, 'description']}")

    print(f"\nIn program but not in I/O list (possible undocumented signal): {len(only_tags)}")
    for a in only_tags:
        print(f"  {a}: {tags.loc[a, 'description']}")

    mismatched = [a for a in both
                  if io_list.loc[a, "description"].lower() != tags.loc[a, "description"].lower()]
    print(f"\nDescription mismatches: {len(mismatched)}")
    for a in mismatched:
        print(f"  {a}: I/O list='{io_list.loc[a, 'description']}' | program='{tags.loc[a, 'description']}'")

if __name__ == "__main__":
    main("recovered_io_list.csv", "controller_tag_export.csv")
```

**Output**

```text
In I/O list but not in program (possible spare or wrong address): 1
  I:1/14: Spare

In program but not in I/O list (possible undocumented signal): 1
  B3:5/2: Manual bypass latch (undocumented)

Description mismatches: 1
  O:2/3: I/O list='Conveyor 4 run' | program='Conv 3 run'
```

The output is illustrative. A mismatch does not by itself show which source is correct, so each flagged item must be resolved by field verification and recorded with the verified result.

### Documentation Structure and Standards

#### Recommended Repository Layout

```text
/PlantName/Area/System/
    00_Management/       (register, scope, issue log, confidence report)
    01_Software/         (read-only uploads with hashes, exported source, comments)
    02_Hardware_IO/      (I/O lists, rack layouts, module data, firmware list)
    03_Electrical/       (schematics, terminal plans, cable schedules)
    04_Network/          (topology, IP plan, protocol maps, device configs)
    05_Process/          (functional descriptions, cause-and-effect, state diagrams)
    06_HMI_SCADA/        (screens, tag maps, alarm lists)
    07_Safety/           (safety function records, proof test procedures)
    08_Field_Records/    (photos, test records, interview notes)
    09_Vendor/           (manuals, datasheets, firmware images)
```

#### Naming and Revision Control

- Use a consistent naming convention that encodes system, document type, and revision (for example, `L3-ELE-SCH-001_RevB`).
- Use dated, immutable backups, and a controlled working copy.
- Maintain a revision history that records who changed what, when, and why.
- Restrict write access, retain a read-only archive, and keep an offline copy stored separately.

### Quality Assurance and Acceptance

- **Peer review** by someone independent of the recovery team.
- **Field walkdown**: verify a defined sample (or all, for critical systems) of documented items physically against the site.
- **Trace test**: choose random signals, and follow them from the field device through the wiring to the PLC address, the logic, the HMI, and back, confirming the documents agree at every step.
- **Backup restore test**: restore the recovered program to a spare or test controller where possible, and confirm that it opens and runs equivalently in simulation or on bench hardware.
- **Completeness check** against the scope list.
- **Formal sign-off** by engineering, operations, and (where relevant) safety and quality.

**Sampling guidance**

For a sample of $n$ items checked with $d$ discrepancies found, the observed discrepancy rate is:

$$p = \frac{d}{n}$$

If $p$ exceeds the acceptance threshold set in the plan (for example, near-zero for safety documentation), expand the sample or verify the whole set. A small sample with zero defects does not prove the set is defect-free, so choose sample size by consequence of error, not by convenience.

### Common Findings During Recovery

| Finding | Typical implication |
| --- | --- |
| Running program differs from the archived project | Archived source cannot be used as-is |
| Undocumented I/O points in use | I/O list and migration scope increase |
| Spare I/O quietly used for a workaround | Hidden functionality |
| Bypassed or disabled interlocks | Safety and risk review needed |
| Obsolete firmware and unsupported modules | Spares and migration urgency |
| Unlabeled or mislabeled wiring | Extra tracing effort |
| Uncommented, single-letter, or reused addresses | Slow logic interpretation |
| Network devices unknown to IT | Security and configuration gaps |
| Hard-coded IP addresses in many systems | Migration impact on third-party interfaces |
| Power or grounding anomalies | Reliability risks to resolve separately |
| Default or shared passwords | Cybersecurity concerns |

### Safety, Security, and Legal Considerations

- Follow lockout/tagout and electrical safety procedures for panel work, and consider arc-flash boundaries before opening energized equipment.
- Do not force or write to I/O on a live process without a formal, approved procedure.
- Treat recovered logic, passwords, and network details as **sensitive information**, and store them with access control and encryption where possible.
- Follow the site's OT cybersecurity policy for connecting laptops and tools, and do not introduce unmanaged devices to the control network.
- Verify the legal right to access and decompile or recover protected program content, since license agreements, intellectual property rights, and contractual terms may restrict it.
- In regulated sectors, document recovery activities under change control, with records suitable for audit. Applicable standards and editions vary by industry and jurisdiction.

### Best Practices

- Recover the documentation **before** the migration design is finalized, not after.
- Take a verified, hashed backup of every controller, HMI, drive, and network device first.
- Start with the highest-risk and highest-criticality systems.
- Combine at least two independent sources (for example, program plus field inspection) for any safety-relevant or process-critical item.
- Record what is unknown and unverified explicitly, because hidden gaps are more dangerous than acknowledged ones.
- Keep the recovery team's notes and raw data, since they support later disputes and re-verification.
- Use structured templates and tools to avoid inconsistency across multiple engineers.
- Rehearse restoration so that backups are proven recoverable.
- Establish a change management process at handover so that documentation remains accurate.
- Train maintenance and operations staff to use and update the recovered documents.

### Common Pitfalls

- Trusting old drawings, comments, or tag descriptions without verification.
- Uploading without a backup or a risk assessment, and disrupting the running process.
- Losing the only copy of a protected program by overwriting it.
- Documenting only the code and ignoring wiring, networks, field devices, and operational knowledge.
- Failing to capture firmware and software version dependencies.
- Skipping operator interviews, and missing informal but essential workarounds.
- Recording unverified guesses as facts without confidence labels.
- Producing documents in non-editable or proprietary formats that cannot be maintained.
- Neglecting to update the documentation after recovery, so it ages again within months.
- Overlooking license, legal, or contractual restrictions on password recovery and decompilation.

**Conclusion**

Documentation recovery converts a system that exists only as running hardware and tacit knowledge into one that is explicitly described, verified, and maintainable. By collecting every available record, extracting and comparing controller content, validating wiring and devices in the field, reconstructing behavior through observation and interviews, and grading each result by confidence level, the recovered set becomes a dependable basis for migration, troubleshooting, safety review, and lifecycle management. Sustained value depends on version control, access control, and a living change process that keeps the documentation synchronized with the plant.

**Related Topics**

- Legacy program upload and backup procedures
- Password and protected-block handling policies
- I/O list and tag database reconstruction
- Network discovery and topology mapping for OT environments
- Reverse engineering of legacy ladder logic and sequences
- Cause-and-effect matrices and functional descriptions
- Point to point wiring checks and loop checks
- Configuration management and version control for PLC assets
- Obsolescence assessment and spare parts strategy
- Migration planning and risk assessment
- Testing and validation after migration
- Functional safety documentation and proof test records
- OT cybersecurity inventory and asset management
- HMI/SCADA documentation recovery