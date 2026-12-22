## I/O List Development

An **I/O list** (input/output list, or I/O schedule) is the master register of every signal that enters or leaves a PLC-based control system. Each row identifies one signal: its unique tag, description, signal type, electrical characteristics, engineering range, physical location (panel, rack, slot, channel), associated field device, and related alarms, scaling, and fail-safe behavior. It is one of the most heavily reused documents in a project, because the electrical designer, PLC programmer, HMI/SCADA developer, instrument technician, panel builder, and commissioning engineer all work from it.

### Purpose and Role in the Project Lifecycle

The I/O list sits between the process definition (P&IDs, instrument index, equipment list) and the detailed engineering outputs (wiring diagrams, PLC tag database, HMI tag database, FAT/SAT checklists).

```mermaid
flowchart LR
    PID["P&IDs and Instrument Index"] --> IOL["I/O List"]
    EQL["Equipment List and Motor Schedule"] --> IOL
    FDS["Functional Design Specification"] --> IOL
    IOL --> HW["Hardware Selection: module counts, spares, panel sizing"]
    IOL --> ELEC["Electrical Design: wiring diagrams, terminal plans, loop sheets"]
    IOL --> PLC["PLC Tag Database and Program"]
    IOL --> HMI["HMI/SCADA Tags and Alarm Lists"]
    IOL --> TEST["FAT/SAT: I/O checkout, loop checks"]
    TEST --> ASB["As-Built I/O List"]
```

**Key Points**

- The I/O list is a **single source of truth** for signal identity. When the same signal appears with different tags or addresses in different documents, errors follow.
- It is a **living document** that evolves from a preliminary estimate (used for budgeting and hardware sizing) to a detailed, address-complete list (used for programming and wiring) to an as-built record (used for maintenance).
- It drives **cost and schedule**: module count, cabinet size, cable count, and checkout effort all scale with I/O count.
- It is the basis for **I/O checkout (point-to-point testing)**, where every signal is verified from field device to HMI.

### Signal Types

| Type | Abbreviation | Direction | Typical electrical form | Typical examples |
| --- | --- | --- | --- | --- |
| Discrete (Digital) Input | DI | Field to PLC | 24 VDC, 120 VAC, 230 VAC, dry contact | Limit switches, pushbuttons, motor run feedback, float switches, overload contacts |
| Discrete (Digital) Output | DO | PLC to field | Relay, transistor (sourcing/sinking), triac | Motor start commands (via interposing relay), solenoids, pilot lights, horns |
| Analog Input | AI | Field to PLC | 4-20 mA, 0-10 V, 1-5 V | Level, pressure, flow, temperature transmitters |
| Analog Output | AO | PLC to field | 4-20 mA, 0-10 V | Control valve positioners, VFD speed references |
| Temperature Input | RTD / TC | Field to PLC | Pt100/Pt1000 (RTD), thermocouple types J/K/T/etc. | Direct sensor inputs |
| High-Speed / Pulse Input | HSC / PI | Field to PLC | Pulse train, quadrature encoder | Flow meters, encoders |
| Pulse / Motion Output | PTO / PWM | PLC to field | Pulse train, PWM | Stepper drivers, proportional control |
| Serial / Network (Soft) I/O | Comm | Bidirectional | Ethernet-based protocols, serial protocols | Drive data, smart instrument data, remote I/O |

**Hardwired I/O versus networked (soft) I/O.** Signals exchanged with VFDs, smart motor starters, intelligent instruments, or third-party packages over fieldbus or Ethernet protocols are often listed in a separate "communications I/O" or "data exchange" list. They should still be tracked with tag, data type, direction, and update rate, because they are signals the program depends on even though they use no physical terminal.

### Information Sources and Inputs

| Input document | Contribution to the I/O list |
| --- | --- |
| **P&IDs** | Instruments, valves, and equipment with tag numbers and loop numbers |
| **Instrument index** | Instrument tags, service, range, signal type, and location |
| **Equipment list / motor schedule** | Motors, drives, starters, and their control requirements |
| **Functional Design Specification / control narratives** | Which signals are required for interlocks, sequences, alarms, and HMI |
| **Cause-and-effect matrices** | Signals used as causes or effects in trips and shutdowns |
| **Vendor package documentation** | I/O from skids, packaged equipment, and third-party controllers |
| **Electrical single-line and load lists** | Motor control center (MCC) interface signals |
| **Client standards** | Naming conventions, spare policy, signal philosophy, preferred hardware |
| **Safety requirements (risk assessment, SRS)** | Safety-related signals and their integrity requirements |
| **Existing plant documentation (brownfield)** | Existing tags and addresses to preserve or migrate |

### Standard Fields in an I/O List

A complete I/O list contains the following columns. The exact set is project-specific, and not every column is needed on every project.

#### Identification Fields

| Field | Description | Example |
| --- | --- | --- |
| **Tag / Signal name** | Unique identifier, following the project naming convention | `LIT-101` |
| **Description** | Plain-language service description | `Wet Well Level` |
| **Area / Unit** | Plant area or process unit | `Lift Station 1` |
| **Equipment tag** | Parent equipment | `P-101` |
| **P&ID / drawing reference** | Source drawing | `LS1-PID-001` |
| **Loop number** | Instrument loop identification | `101` |

#### Signal Characteristics

| Field | Description | Example |
| --- | --- | --- |
| **Signal type** | DI, DO, AI, AO, RTD, TC, pulse, comm | `AI` |
| **Electrical signal** | Voltage, current, contact type | `4-20 mA, 2-wire loop powered` |
| **Power source** | PLC-supplied, field-supplied, external | `24 VDC from PLC loop supply` |
| **Active state / normal state** | NO/NC, energized/de-energized, 1 = condition true | `NC, opens on high` |
| **Fail-safe state** | Value or action when signal is lost or the wire is broken | `Treat as tripped` |
| **Isolation / barrier** | Galvanic isolators, intrinsically safe barriers, surge protection | `IS barrier BR-12` |
| **Hazardous area classification** | Zone/Division of the field device | `Zone 1, Ex ia` |

#### Scaling and Range

| Field | Description | Example |
| --- | --- | --- |
| **Engineering unit** | Unit of measure | `m` |
| **Range low / high** | Instrument calibrated span | `0.0 to 5.0` |
| **Raw range** | Raw signal range | `4 to 20 mA` |
| **Alarm / trip limits** | Low-low, low, high, high-high setpoints (or reference to alarm list) | `H = 3.8 m, HH = 4.5 m` |
| **Deadband / filtering** | Noise filter and alarm deadband | `Filter 2 s, deadband 0.1 m` |

#### Physical Location and Addressing

| Field | Description | Example |
| --- | --- | --- |
| **Field device location** | Physical location of the sensor or actuator | `Wet well, elevation -3.0 m` |
| **Junction box / marshalling cabinet** | Intermediate termination point | `JB-101` |
| **Cable number** | Cable tag | `C-101-A` |
| **Terminal / pair** | Termination in field and panel | `TB1-5/6` |
| **Panel / PLC** | Controller or remote I/O panel | `PLC-01` |
| **Rack / slot / channel** | Hardware position | `Rack 0, Slot 3, Ch 2` |
| **PLC address / tag path** | Controller memory or tag address | `Local:3:I.Ch2Data` or `%IW12` |
| **Module type** | Catalog or type of I/O module | `8-ch AI, 4-20 mA` |

The PLC address format is platform-specific. Both symbolic tag paths and absolute addresses exist, depending on the vendor and software.

#### Software and Integration Fields

| Field | Description | Example |
| --- | --- | --- |
| **PLC tag name** | Symbol used in the program | `LIT_101_PV` |
| **HMI/SCADA tag** | Name used in the visualization system | `LS1.LIT101.PV` |
| **Data type** | BOOL, INT, REAL, etc. | `REAL` |
| **Alarm required / priority** | Whether an alarm is generated and its priority | `Yes, Medium` |
| **Historian / trend** | Whether logged, with sample rate | `Yes, 10 s` |
| **Safety-related** | Flag with integrity requirement if applicable | `No` |

#### Project Management Fields

| Field | Description | Example |
| --- | --- | --- |
| **Status** | Spare, planned, designed, wired, tested | `Wired` |
| **Revision / date** | Change tracking | `Rev C, 2026-03-10` |
| **Checkout status** | Loop check or point-to-point test state | `FAT complete` |
| **Notes** | Comments | `Vendor to confirm range` |

### Sample I/O List Excerpt

| Tag | Description | Type | Signal | Range / State | Fail-safe | PLC / Rack-Slot-Ch | Panel / Terminal | Alarm |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| LIT-101 | Wet well level | AI | 4-20 mA, 2-wire | 0.0-5.0 m | Bad quality, last good value, alarm | PLC-01 / R0-S3-C0 | CP-1 / TB1-1/2 | H, HH, Fail |
| LSHH-101 | Wet well high-high float | DI | 24 VDC dry contact | NC, opens on high-high | Treated as tripped | PLC-01 / R0-S1-C4 | CP-1 / TB2-7/8 | HH |
| P101-RUN | Pump 1 run feedback | DI | 24 VDC from starter aux contact | 1 = running | Not running | PLC-01 / R0-S1-C0 | MCC-1 / TB3-1 | Fail-to-start |
| P101-OL | Pump 1 overload tripped | DI | 24 VDC, NC contact | NC, opens on overload | Treated as tripped | PLC-01 / R0-S1-C1 | MCC-1 / TB3-2 | Overload |
| P101-CMD | Pump 1 start command | DO | Relay, 24 VDC coil | 1 = run | Off | PLC-01 / R0-S2-C0 | CP-1 / TB4-1 | N/A |
| FCV-201 | Flow control valve position | AO | 4-20 mA | 0-100 % | Hold last or fail-closed per valve action | PLC-01 / R0-S4-C0 | CP-1 / TB5-3/4 | N/A |

### Tag Naming Conventions

Consistent tag names allow signals to be understood, searched, and sorted without referring to a lookup table.

**Common structure (ISA-5.1 based):**

$$\text{Tag} = \text{[Function letters]} \text{-} \text{[Loop / sequence number]} \text{[Suffix]}$$

| Tag | Meaning |
| --- | --- |
| `LIT-101` | Level Indicating Transmitter, loop 101 |
| `FIC-201` | Flow Indicating Controller, loop 201 |
| `PSH-305` | Pressure Switch High, loop 305 |
| `XV-205` | On/off valve (general "X" function), loop 205 |
| `TT-410A` | Temperature Transmitter, loop 410, instance A |

ISA-5.1 defines first-letter measured variables (e.g., L = level, F = flow, P = pressure, T = temperature) and succeeding letters for function (e.g., T = transmitter, I = indicator, C = controller, S = switch, V = valve, H/L = high/low modifiers). Many organizations extend the standard with area or unit prefixes and equipment-specific suffixes.

**Recommended practices for naming:**

1. **Unique** across the project. No two signals share a name.
2. **Structured and sortable**, with area, equipment, and function parts in a fixed order.
3. **Free of ambiguous characters**, avoiding easily confused characters (O versus 0, I versus 1) and spaces or special characters that PLC or HMI platforms reject.
4. **Consistent between I/O list, drawings, PLC, and HMI**, so a technician can search any one of them with the same name.
5. **Length-aware**, because PLC and HMI platforms impose maximum tag lengths and allowed characters. [Inference] Limits differ by vendor and software version, so check the target platform before finalizing a convention.
6. **Suffixes for signal role**, for example `_RUN` (run feedback), `_CMD` (command), `_FLT` (fault), `_ZSO` and `_ZSC` (open/closed limit switches).

**Example suffix convention for a motor:**

| Signal | Tag | Type |
| --- | --- | --- |
| Start command | `P-101_CMD` | DO |
| Run feedback | `P-101_RUN` | DI |
| Overload/fault | `P-101_FLT` | DI |
| Local/Remote selector | `P-101_REM` | DI |
| Speed reference | `P-101_SPD_REF` | AO |
| Motor current | `P-101_AMPS` | AI |

### I/O List Development Process

```mermaid
flowchart TD
    A["1. Collect inputs: P&IDs, instrument index, equipment list, FDS, vendor data"] --> B["2. Define naming convention and list template"]
    B --> C["3. Build preliminary list: signal counts per equipment type"]
    C --> D["4. Estimate hardware: modules, spare allowance, panel sizing"]
    D --> E["5. Develop detailed list: signal characteristics, ranges, fail-safe states"]
    E --> F["6. Review with process, electrical, instrumentation, programming, operations"]
    F --> G{"Issues found?"}
    G -- "Yes" --> E
    G -- "No" --> H["7. Allocate to hardware: panel, rack, slot, channel, address"]
    H --> I["8. Issue for design, programming, and procurement"]
    I --> J["9. Change control during build"]
    J --> K["10. I/O checkout at FAT and SAT"]
    K --> L["11. Update to as-built and handover"]
```

#### Step 1: Collect Inputs

Gather the source documents listed earlier. Early in the project, P&IDs may be at "issued for design" status and not yet frozen. Record the revision of each source document used so that later revisions can be compared against the list.

#### Step 2: Establish Convention and Template

Agree on the following before populating rows:

- Tag naming convention and suffix rules.
- Column set (see the field tables above).
- Normal-state and fail-safe conventions (e.g., "all trips are wired normally closed").
- Spare policy (installed spare per module, spare channels, spare slots).
- Signal philosophy (e.g., 24 VDC for all discrete I/O, 4-20 mA for all analog, loop-powered versus externally powered).
- Whether vendor-package and fieldbus signals are listed in the same document.

#### Step 3: Build a Preliminary List and Estimate

At bid or concept stage, only counts may be possible. A typical approach uses **standard I/O per equipment type**.

| Equipment type | DI | DO | AI | AO | Notes |
| --- | --- | --- | --- | --- | --- |
| Fixed-speed motor (hardwired) | 3 (run, fault, remote) | 1 (start) | 0 | 0 | May add a stop command or auto/manual selector |
| VFD motor (hardwired) | 3 | 1 | 1 (current/speed feedback) | 1 (speed reference) | If networked, many signals become comm I/O |
| Two-position valve | 2 (open, closed) | 1 or 2 | 0 | 0 | Single or double solenoid |
| Modulating valve | 0 to 1 | 0 | 1 (position feedback) | 1 | Depends on positioner |
| Analog transmitter | 0 | 0 | 1 | 0 |  |
| Level switch | 1 | 0 | 0 | 0 |  |

These figures are illustrative defaults and will vary by project standard. The estimate is the sum over equipment counts:

$$N_{\text{type}} = \sum_{i} n_i \cdot s_{i,\text{type}}$$

where $n_i$ is the number of items of equipment class $i$ and $s_{i,\text{type}}$ is the number of signals of that type each item requires.

#### Step 4: Size Hardware Including Spares

Include **spare capacity** so that future additions and late changes do not force a new rack or panel. Owners often specify a percentage of installed spare channels, commonly 10 to 25 %. [Inference] The specific percentage depends on owner standards and the likelihood of change, so confirm it in the project specification.

$$N_{\text{channels}} = \left\lceil N_{\text{signals}} \cdot (1 + f_{\text{spare}}) \right\rceil$$



$$N_{\text{modules}} = \left\lceil \frac{N_{\text{channels}}}{c_{\text{module}}} \right\rceil$$

where $f_{\text{spare}}$ is the spare fraction and $c_{\text{module}}$ is the number of channels per module.

**Example:** A project has 142 DI signals. With a 20 % spare allowance and 16-channel DI modules:

$$N_{\text{channels}} = \lceil 142 \cdot 1.20 \rceil = \lceil 170.4 \rceil = 171$$



$$N_{\text{modules}} = \left\lceil \frac{171}{16} \right\rceil = \lceil 10.69 \rceil = 11$$

Eleven 16-channel DI modules provide 176 channels, leaving 34 channels spare (about 24 % of the 142 installed signals).

Additional sizing factors:

- **Backplane/rack capacity** and power supply loading (module current draw).
- **Field power supply capacity** for 24 VDC loads and loop power.
- **Terminal and wiring space** in the panel.
- **Remote I/O panels** near field clusters to shorten cable runs, reducing cable cost versus network and panel cost.
- **Heat dissipation** in the enclosure.
- **Module grouping by isolation and voltage**, since DC, AC, and intrinsically safe signals are generally not mixed in the same module or terminal group.

#### Step 5: Develop the Detailed List

For each signal, add electrical characteristics, ranges, normal and fail-safe state, alarms, and descriptions. Write descriptions in operator-friendly language, and keep them within the length limits of the HMI and alarm system.

#### Step 6: Review

Review the list with each discipline.

| Reviewer | Focus |
| --- | --- |
| **Process / mechanical** | Completeness against P&IDs; correct ranges and units |
| **Instrumentation** | Signal types, power, ranges, hazardous area suitability |
| **Electrical** | Voltage levels, MCC interface, panel space, cable counts |
| **PLC / HMI programmer** | Naming, data types, alarm priority, scaling, tag consistency |
| **Operations / maintenance** | Descriptions meaningful and consistent with plant language |
| **Safety** | Identification of safety-related signals and separation requirements |

#### Step 7: Allocate to Hardware

Assign each signal to a **panel, rack, slot, and channel** and generate the PLC address. Good allocation practices:

1. **Group by equipment or functional area** so one module failure affects limited functionality.
2. **Distribute redundant or duty/standby devices across different modules** (for example, Pump 1 and Pump 2 signals on separate modules) so that a single module failure does not disable both.
3. **Do not mix signal types** on a module, and respect the module's voltage and isolation group.
4. **Leave contiguous spare channels** and spare slots for growth.
5. **Keep safety-related I/O on safety-rated modules** or a separate safety controller, per the safety design.
6. **Reserve channels for commissioning needs** if the owner requires them.
7. **Align the module layout with panel terminal strips**, so wiring remains orderly and fault-finding is simple.

```mermaid
flowchart LR
    subgraph Rack0["PLC-01 Rack 0"]
        direction TB
        S0["Slot 0: CPU and Power"]
        S1["Slot 1: DI 16ch - Pump 1 and Pump 2 feedbacks"]
        S2["Slot 2: DO 16ch - Pump commands and indicators"]
        S3["Slot 3: AI 8ch - Level and pressure transmitters"]
        S4["Slot 4: AO 4ch - Valve and VFD references"]
        S5["Slot 5: Spare slot"]
    end
    Rack0 --> NET["Industrial Ethernet"]
    NET --> RIO["Remote I/O Panel RIO-1: field cluster signals"]
    NET --> HMI["HMI / SCADA"]
```

#### Step 8: Issue for Design and Procurement

Freeze a controlled revision for use in electrical drawing production, programming, and procurement. Record the revision, date, and approver.

#### Step 9: Change Control

Changes will occur. Manage them as follows:

- Maintain a **revision history** noting what changed and why.
- Highlight changed rows (for example, with a revision flag column) so that downstream teams find the changes quickly.
- Assess the impact on **wiring drawings, PLC code, HMI screens, alarm lists, spare capacity, and test procedures** before accepting a change.
- Avoid reassigning channels and addresses after programming has begun unless necessary. Appending new signals to spare channels is preferable to renumbering.

#### Step 10: I/O Checkout

I/O checkout (also called point-to-point testing, loop checking, or I/O verification) verifies each signal from the field device through wiring and the PLC to the HMI. The I/O list is the checkout record.

| Signal type | Typical checks |
| --- | --- |
| **DI** | Change field state; confirm the PLC input and HMI indication change correctly, including normal-state polarity |
| **DO** | Force or command the output; confirm the field device or indicator responds correctly and the fail-safe state occurs on removal of the command |
| **AI** | Inject or simulate values at several points (for example 0 %, 25 %, 50 %, 75 %, 100 % of span); verify scaling and engineering units at the HMI; verify open-wire and out-of-range detection |
| **AO** | Drive output to several values; measure the signal and verify the field device response and direction of action |
| **Alarms** | Verify limit values, delays, priorities, and message text |
| **Interlocks / trips** | Verify the signal drives the intended interlock action |

Example scaling verification for a 4-20 mA transmitter spanning 0.0 to 5.0 m:

$$\text{Level} = L_{\min} + \frac{I - 4}{16}\left(L_{\max} - L_{\min}\right)$$

| Injected current (mA) | Expected level (m) |
| --- | --- |
| 4.0 | 0.00 |
| 8.0 | 1.25 |
| 12.0 | 2.50 |
| 16.0 | 3.75 |
| 20.0 | 5.00 |

Document the as-found value, as-left value, tester, date, and pass/fail for each point. Checkout status columns in the I/O list make progress easy to track and report.

#### Step 11: Update to As-Built

Update the list to reflect final tag names, addresses, ranges, alarm setpoints, and any field changes from commissioning, so maintenance has accurate information.

### Analog Signal Scaling and Fault Detection

Analog inputs need documented scaling and diagnostic behavior in the I/O list.

**Linear scaling from raw counts.** Many PLC analog modules convert a current or voltage to an integer count. The engineering value is:

$$EU = EU_{\min} + \frac{(Raw - Raw_{\min})}{(Raw_{\max} - Raw_{\min})}\left(EU_{\max} - EU_{\min}\right)$$

The raw range and count format depend on the module (for example, a 4-20 mA input might map to a particular integer range). Verify the range in the module documentation.

**Fault detection.** A 4-20 mA signal has a "live zero," so a reading well below 4 mA indicates a broken wire or failed transmitter, rather than a valid zero measurement. Many analog modules provide underrange and overrange status bits. The I/O list or FDS should state the response to these conditions, for example:

| Condition | Typical threshold | Response (example) |
| --- | --- | --- |
| Under-range / open wire | Below approximately 3.6 mA (NAMUR NE43 suggests 3.8 to 20.5 mA as the valid measurement range; verify the instrument's configured failure signal levels) | Mark quality bad, raise alarm, apply loop-specific failure action |
| Over-range | Above approximately 20.5 mA | Mark quality bad, raise alarm |
| Rate-of-change violation | Application specific | Flag suspect value |
| Frozen value | Application specific | Flag suspect value |

[Inference] Exact thresholds depend on the instrument manufacturer's configuration and the PLC module's diagnostics, so verify them for each instrument.

### Discrete Signal Conventions and Fail-Safe Wiring

Discrete signals follow conventions that should be recorded in the list.

| Design principle | Explanation |
| --- | --- |
| **Wire protective and trip signals normally closed (NC)** | A broken wire or lost power is interpreted as a trip condition, so failures lead to a safe state ("fail-safe" or "failsafe" wiring). |
| **Document logic polarity** | The list should state whether a logic 1 means "condition true" or "healthy" so programmers and testers interpret it correctly. |
| **Sinking versus sourcing** | PLC discrete module type (sink/source) must match the field device type. |
| **Dry versus wet contacts** | Specify the source of voltage for contacts. |
| **Commanded versus confirmed** | For motors and valves, list both the command output and the feedback input so the program can detect discrepancies. |
| **Interposing relays** | When PLC outputs drive high-current or high-voltage loads, list the interposing relay and its position, since it affects fail-safe behavior. |

**Example:** A high-high level float switch wired NC opens when the level is high. If the cable is cut, the circuit also opens, so the PLC sees the same state as an actual high-high condition. The system fails toward the protected state, and any spurious trip is resolved by investigation rather than leading to an unprotected overflow.

### Handling Special Categories

#### Motors and Drives

Record the control method: hardwired to a starter, hardwired to a VFD, or networked. For networked drives, list the command word, status word, speed reference, feedback, and fault codes as data items with data types, directions, and update rates.

#### Valves

Capture the actuator type (single solenoid, double solenoid, modulating), fail position (fail-open, fail-closed, fail-last), and limit switch availability. Fail position strongly influences safe-state definitions in the FDS.

#### Safety I/O

Safety-related signals (emergency stops, safety light curtains, safety gate interlocks, safety instrumented functions) should be **flagged and segregated** in the list. Record the safety function ID, the required integrity level (SIL or PL), the wiring architecture, and whether they connect to a safety controller. Integrity levels come from the risk assessment or Safety Requirements Specification, not from the I/O list author.

#### Hazardous Area Signals

For devices in classified areas, note the area classification, protection method (such as intrinsic safety), barrier or isolator, and associated certification entity parameters if used. Intrinsic safety loop calculations and certifications are separate engineering deliverables that the I/O list references.

#### Spare and Reserved Channels

List spare channels explicitly with a status of `Spare`, so they are counted and reserved rather than appearing as "empty." Distinguish:

- **Installed spare**: wired to terminals, ready for use.
- **Reserved**: assigned to a planned future function.
- **Unused**: module channels with no terminals provided.

#### Vendor Packages and Third-Party Equipment

Define the **interface boundary** clearly: which signals are hardwired, which are communicated over a network, who owns the tags, and which party supplies the signal list. Request the vendor's I/O or data table early and include it in the project list with a source reference.

#### Communications (Soft) I/O

For each network signal, document:

| Field | Example |
| --- | --- |
| Counterpart device | `VFD-101` |
| Protocol | Ethernet-based fieldbus (project specific) |
| Direction | PLC to drive |
| Item | Speed reference |
| Data type | `INT` or `REAL` |
| Scaling | `0-16384 = 0-100 % speed` (vendor specific) |
| Update rate | `50 ms` |
| Loss-of-comms behavior | `Drive ramps to stop; PLC raises COMM FAULT alarm` |

[Inference] The actual scaling, data formats, and update behavior depend on the specific device profile and network configuration. Confirm them from device documentation.

### Alarm and HMI Integration

The I/O list should connect to the alarm list and HMI tag database in a controlled way.

- Include a flag or reference to the **alarm requirement** for each signal, with limits, priorities, and delays following the project alarm philosophy (ISA-18.2 / IEC 62682 principles).
- Provide **descriptions** suitable for operator displays. Common limits apply to description length.
- Define **historian/trend** requirements (logging rate, deadband, retention).
- Identify **HMI access level** for writable signals such as setpoints.

[Inference] Generating PLC and HMI tag databases from the I/O list via import scripts or tools can reduce transcription errors and keep names aligned. The extent of automation depends on the software platform and project workflow.

### Tools and Formats

| Tool | Typical use |
| --- | --- |
| **Spreadsheet (e.g., Excel, Google Sheets)** | Most common for small to mid-sized projects; flexible, with filters, formulas, and data validation |
| **Database-driven engineering tools** | Large projects; a central database feeds I/O lists, loop sheets, wiring drawings, and instrument datasheets |
| **Electrical CAD / ECAD (e.g., EPLAN, AutoCAD Electrical, SEE Electrical)** | Generate I/O lists from drawings and keep cross-references to wiring |
| **Instrumentation design software (e.g., Smart Plant Instrumentation or similar)** | Instrument index, loop folders, and I/O synchronization |
| **PLC engineering software** | Import and export tag lists, hardware configuration, and I/O addresses (CSV, XML, or proprietary) |
| **Version control and document management systems** | Controlled revisions, approvals, and audit trails |

**Spreadsheet best practices:**

1. Use **data validation** drop-downs for signal type, status, and alarm priority.
2. Use **unique-key checks** (conditional formatting or a formula) to flag duplicate tags and duplicate addresses.
3. Use **calculated columns** for derived values (e.g., addresses built from rack, slot, and channel) to reduce typing errors.
4. Use **summary sheets** that count signals by type, panel, and status, driven by formulas or pivot tables.
5. **Lock** the header row and protect formulas.
6. Keep **one row per signal** and avoid merged cells, which interfere with sorting, filtering, and import tools.
7. Maintain a **revision sheet** noting changes.

**Example validation checks (formula concepts):**

```text
Duplicate tag check      : COUNTIF(TagColumn, [@Tag]) > 1  -> flag
Duplicate address check  : COUNTIFS(PanelCol, [@Panel], AddrCol, [@Address]) > 1 -> flag
Missing range on AI      : AND(Type = "AI", OR(RangeLow = "", RangeHigh = "")) -> flag
Missing fail-safe state  : AND(OR(Type = "DI", Type = "DO"), FailSafe = "") -> flag
Module/type mismatch     : Type <> ModuleSignalType -> flag
```

### Importing the I/O List into PLC Software

Many PLC platforms support importing tag definitions from CSV, XML, or similar formats. A typical automated flow is:

```mermaid
flowchart LR
    A["Master I/O List (spreadsheet or database)"] --> B["Export / transform script"]
    B --> C["PLC tag import file"]
    B --> D["HMI/SCADA tag import file"]
    B --> E["Alarm list import file"]
    C --> F["PLC project: I/O tags, UDT instances"]
    D --> G["HMI project: tags and alarm configuration"]
    E --> G
    F --> H["Download and I/O test"]
    G --> H
```

The following Python script illustrates a vendor-neutral transformation from a CSV I/O list to a generic tag import file. Import formats are platform-specific, so treat the output format as a template to adapt.

```python
import csv

# Mapping from I/O list signal type to PLC data type
TYPE_MAP = {"DI": "BOOL", "DO": "BOOL", "AI": "REAL", "AO": "REAL"}

def build_plc_tags(io_list_path, output_path):
    with open(io_list_path, newline="", encoding="utf-8") as src, \
         open(output_path, "w", newline="", encoding="utf-8") as dst:
        reader = csv.DictReader(src)
        writer = csv.writer(dst)
        writer.writerow(["TagName", "DataType", "Address", "Description"])

        seen_tags = set()
        for row in reader:
            tag = row["PLC_Tag"].strip()
            if tag in seen_tags:
                raise ValueError(f"Duplicate tag: {tag}")
            seen_tags.add(tag)

            sig_type = row["Type"].strip()
            if sig_type not in TYPE_MAP:
                # Skip types handled elsewhere (e.g., comms I/O, spares)
                continue

            writer.writerow([
                tag,
                TYPE_MAP[sig_type],
                row["Address"].strip(),
                row["Description"].strip(),
            ])

build_plc_tags("io_list.csv", "plc_tags_import.csv")
```

**Output (representative)**

```text
TagName,DataType,Address,Description
LIT_101_PV,REAL,%IW12,Wet well level
LSHH_101,BOOL,%IX0.4,Wet well high-high float
P101_RUN,BOOL,%IX0.0,Pump 1 run feedback
P101_CMD,BOOL,%QX0.0,Pump 1 start command
```

Address formats such as `%IW12` follow IEC 61131-3 style notation. Real platforms may use symbolic or vendor-specific addressing, and the mapping must be adapted accordingly.

**Generating Typed Structures.** Where a project uses User-Defined Types (UDTs) or structured data types, the I/O list can specify a **template** per equipment class (for example, a motor with Command, Run, Fault, Remote, and Hours members) and the tool can generate one instance per equipment tag. This reduces the number of rows and aligns the PLC program, HMI faceplates, and I/O list.

### Quality Control and Verification

#### Completeness Checks

- Every field device on the P&IDs and instrument index appears in the list, or is explicitly excluded with a note.
- Every signal required by the FDS (interlocks, sequences, alarms, HMI) exists in the list.
- Every signal in the list maps to a documented purpose.

#### Consistency Checks

- Tag names and descriptions match between I/O list, P&IDs, wiring drawings, PLC, HMI, and alarm list.
- Ranges and units match the instrument datasheets and calibration records.
- Terminal and cable numbers match the wiring diagrams.
- Hardware addresses are unique and fit the module's channel count and type.

#### Bidirectional Traceability

| Direction | Question |
| --- | --- |
| Requirement to signal | Does every functional requirement that relies on a field signal have a listed signal? |
| Signal to requirement | Does every listed signal serve a requirement or have a defined spare status? |
| Signal to test | Does every signal have a documented checkout record? |

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Starting detailed addressing before P&IDs stabilize | Rework, renumbering | Use a preliminary list with counts first; allocate addresses after design freeze |
| Missing feedback signals (only commands listed) | Cannot detect fail-to-start or valve failure | Review each device against the FDS for required feedback |
| No fail-safe or normal state defined | Wrong polarity, unsafe failure behavior | Mandatory columns, enforced by validation |
| Duplicate or inconsistent tag names across documents | Mis-wired or mis-programmed signals | Single master list; generate other documents from it |
| Duty/standby devices on the same module | Single module failure disables both | Distribute across modules |
| Inadequate spare capacity | Cabinet and network redesign at late changes | Define spare policy and verify against hardware |
| Mixed voltage or signal types in a module group | Incorrect field voltage or isolation violation | Group by type and voltage |
| Ignoring communications I/O | Undocumented data dependencies | Track network signals as first-class entries |
| Analog range mismatch between transmitter and PLC | Wrong readings at HMI | Include datasheet range and verify during loop check |
| Safety signals mixed with standard I/O | Safety integrity issues | Flag and segregate safety I/O |
| Uncontrolled edits to the list | Divergence between documents and field | Revision control and change log |
| I/O list not updated as-built | Maintenance relies on wrong data | Make as-built update a handover deliverable |
| Overly long descriptions | Truncated HMI/alarm text | Set a character limit in the template |

### I/O List Quality Checklist

- [ ] Every row has a unique tag and a unique hardware address.
- [ ] Every signal has a type, electrical characteristics, and power source defined.
- [ ] Every DI and DO has a normal state and fail-safe state recorded.
- [ ] Every AI and AO has a range, engineering unit, and scaling defined.
- [ ] Alarm requirements, limits, and priorities are recorded or cross-referenced.
- [ ] Hazardous area and safety-related signals are flagged.
- [ ] Redundant and duty/standby devices are distributed across modules.
- [ ] Spare capacity meets the project spare policy for channels, slots, and power.
- [ ] Communications I/O and vendor-package signals are documented.
- [ ] Naming follows the project convention, with no illegal characters for PLC or HMI platforms.
- [ ] Tags and addresses are consistent with P&IDs, wiring drawings, PLC, and HMI.
- [ ] The list has been reviewed by process, instrumentation, electrical, programming, operations, and safety personnel.
- [ ] Revision history and approval are recorded.
- [ ] Checkout columns exist and are updated during FAT and SAT.
- [ ] The as-built revision is issued at handover.

**Conclusion**

The I/O list is the connective tissue of an automation project. It begins as a signal count that sizes hardware and cost, grows into a detailed register that drives wiring, PLC programming, HMI configuration, and alarm design, and ends as the as-built record used for commissioning and maintenance. Effective I/O list development depends on a clear naming convention, complete electrical and process characteristics (including normal and fail-safe states), disciplined hardware allocation with spare capacity, cross-discipline review, controlled change management, and thorough checkout. Treating the list as a single, controlled source of truth that other documents and tag databases are generated from reduces transcription errors, shortens commissioning, and gives maintenance teams a reliable reference throughout the plant's life.

**Related Topics**

- Instrument index and instrument datasheets
- ISA-5.1 tag naming and P&ID symbology
- Electrical wiring diagrams, loop sheets, and terminal plans
- PLC hardware configuration and I/O module selection
- Analog signal scaling, filtering, and diagnostics
- Fail-safe design and normally-closed wiring principles
- Remote I/O architectures and industrial network design
- UDTs, equipment modules, and tag database structure
- Alarm philosophy and alarm list development (ISA-18.2)
- Functional safety I/O and Safety Requirements Specification
- Loop checking and I/O checkout procedures (FAT/SAT)
- Cause-and-effect matrices and interlock matrices
- Change management and as-built documentation