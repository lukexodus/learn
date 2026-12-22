## WinCC Integration


**Scope and Version Note**

This reference covers how Siemens WinCC visualization products connect to and work with SIMATIC PLCs. It covers WinCC in TIA Portal (Basic, Comfort, Advanced, Professional), WinCC Unified, and WinCC Classic (the SCADA product, V7.x). It also touches OPC UA and the legacy WinCC flexible workflow. Feature names, license names, limits, default values and menu paths vary by product version, panel firmware, CPU firmware and license level. [Unverified] Wherever a specific name, limit or default is given, confirm it against the Siemens documentation for your exact versions. [Unverified] Siemens product lifecycles change, so check the lifecycle status of any HMI device or software package before specifying it for a new design. This material is educational and does not replace the manufacturer's manuals or a cybersecurity assessment of your installation.

---

### Prerequisites

Each prerequisite is defined briefly so later sections can build on it.

| Prerequisite | Short refresher |
| --- | --- |
| PLC tag and address | A named variable in the PLC (for example `Tank1_Level`) that maps to memory such as a data block (DB) location. |
| Data types | BOOL is 1 bit, INT is 16-bit signed, DINT is 32-bit signed, REAL is 32-bit floating point, WORD is 16 bits, STRING is text. HMI tags use compatible types. |
| Ethernet and IP addressing | Devices on a network need unique IP addresses in a common subnet (for example 192.168.0.x with mask 255.255.255.0) to communicate. |
| PROFINET | An Ethernet-based industrial protocol. In this context, the same physical network can carry controller-to-HMI traffic alongside IO traffic. |
| TIA Portal project | The Siemens engineering environment. One project can contain PLC and HMI devices, networks, and shared tags. |
| Scan cycle | A PLC repeatedly reads inputs, executes the program and writes outputs. HMI data updates are asynchronous to this cycle. |

If any row is unfamiliar, learn it first. HMI integration depends on all six.

---

### Concept: What an HMI Does and Why Integration Matters

**Concrete first.** A water tank has a level transmitter, an inlet valve and a pump. The PLC holds the logic. An operator at a 12-inch touch panel needs to see the level, start and stop the pump, and be told when the level is too high. The panel itself runs no control logic. It reads values from the PLC, shows them, and writes operator commands back.

**Principle.** An HMI (Human-Machine Interface) is a visualization and operator-input layer with four jobs:

1. **Display** process values (tags) as numbers, bars, trends and graphics.
2. **Command** by writing operator inputs (setpoints, start/stop requests) into PLC memory.
3. **Alarm** by presenting abnormal conditions and recording operator acknowledgments.
4. **Record** by archiving values and events for later analysis (trends, logs, recipes).

**Integration** is everything that makes the HMI and PLC agree on names, types, addresses, connection parameters and alarm definitions. Poor integration shows up as wrong values, stale data, lost commands, alarm storms and security holes. Good integration means one source of truth for each variable, a defined command handshake, and a clear separation between control logic (PLC) and presentation (HMI).

**Key Points**

- The PLC remains the authority for control. The HMI should never be the only barrier between an operator and a hazard.
- The HMI is a client of PLC data. Its reads and writes are asynchronous to the PLC scan cycle and limited by the acquisition cycle and network performance.
- SCADA (Supervisory Control and Data Acquisition) systems are HMI systems extended with server architecture, archiving, multi-station operation and enterprise connectivity.

---

### The WinCC Product Family

| Product | Typical role | Engineering tool | Notes |
| --- | --- | --- | --- |
| WinCC (TIA Portal) Basic | Basic Panels (small, low-cost) | TIA Portal | Reduced functionality |
| WinCC (TIA Portal) Comfort | Comfort Panels, Mobile Panels | TIA Portal | Full-featured panel runtime, scripting, recipes, archives |
| WinCC (TIA Portal) Advanced | PC-based single-station runtime (also panels) | TIA Portal | PC Runtime with tag-count licenses |
| WinCC (TIA Portal) Professional | PC-based, SCADA-like single-station systems | TIA Portal | Larger tag counts, more PC features |
| WinCC Unified | Unified Comfort Panels and Unified PC runtime | TIA Portal | Web-technology based (HTML5/SVG/JavaScript), multi-client, open architecture |
| WinCC Classic (V7.x) | Distributed SCADA systems | WinCC Explorer | Server/client, redundancy, large archives, scripting (C, VBS), process control integration |
| WinCC Open Architecture | Large-scale, multi-vendor SCADA | Own engineering tools | Used in high-end SCADA, utilities, infrastructure |
| WinCC flexible (legacy) | Older panels | WinCC flexible | Integrated with classic STEP 7 V5.x |

[Unverified] Product names, license tiers and feature boundaries change between releases. Siemens has also announced successor and phase-out relationships between some of these products, so check the current catalog and lifecycle notices.

**Key Points**

- Panels and PC runtimes in the TIA Portal family share one engineering environment and one project with the PLC. This is what "integrated" usually means.
- WinCC Classic is engineered separately in WinCC Explorer and connects to PLCs through communication channels (drivers).
- WinCC Unified runs in a browser-compatible, web-technology stack. [Unverified] Whether a specific Unified feature exists on a specific panel or PC license level depends on the version.

---

### System Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 360" width="100%" role="img" aria-label="WinCC integration architecture (svg_diagram)">
<title>WinCC Integration Architecture (svg_diagram)</title>
<text x="480" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold">WinCC Integration Architecture (svg_diagram)</text>
<rect x="20" y="140" width="130" height="80" rx="8" fill="#fff4d6" stroke="#333333" />
<text x="85" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">Field devices</text>
<text x="85" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">sensors, drives, I/O</text>
<rect x="210" y="120" width="150" height="120" rx="8" fill="#e6f7e6" stroke="#333333" />
<text x="285" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">PLC (S7-1500)</text>
<text x="285" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">logic, DBs, tags</text>
<text x="285" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">alarm sources</text>
<rect x="470" y="50" width="190" height="70" rx="8" fill="#e3f0ff" stroke="#333333" />
<text x="565" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">HMI panel runtime</text>
<text x="565" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Comfort or Unified Panel</text>
<rect x="470" y="145" width="190" height="70" rx="8" fill="#e3f0ff" stroke="#333333" />
<text x="565" y="177" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">PC runtime</text>
<text x="565" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">WinCC Advanced / Unified</text>
<rect x="470" y="240" width="190" height="70" rx="8" fill="#ffe0e0" stroke="#b00000" />
<text x="565" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">SCADA server</text>
<text x="565" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">WinCC Classic, archives</text>
<rect x="760" y="145" width="170" height="70" rx="8" fill="#f2f2f2" stroke="#666666" />
<text x="845" y="177" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">Web / remote clients</text>
<text x="845" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">browser or client station</text>
<rect x="760" y="240" width="170" height="70" rx="8" fill="#f2f2f2" stroke="#666666" />
<text x="845" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold">MES / OPC UA clients</text>
<text x="845" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">enterprise systems</text>
<line x1="150" y1="180" x2="210" y2="180" stroke="#333333" stroke-width="2" marker-start="url(#wa)" marker-end="url(#wa)" />
<line x1="360" y1="150" x2="470" y2="90" stroke="#333333" stroke-width="2" marker-start="url(#wa)" marker-end="url(#wa)" />
<line x1="360" y1="180" x2="470" y2="180" stroke="#333333" stroke-width="2" marker-start="url(#wa)" marker-end="url(#wa)" />
<line x1="360" y1="215" x2="470" y2="270" stroke="#333333" stroke-width="2" marker-start="url(#wa)" marker-end="url(#wa)" />
<line x1="660" y1="180" x2="760" y2="180" stroke="#333333" stroke-width="2" marker-start="url(#wa)" marker-end="url(#wa)" />
<line x1="660" y1="275" x2="760" y2="275" stroke="#333333" stroke-width="2" marker-start="url(#wa)" marker-end="url(#wa)" />
<text x="480" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="11">Industrial Ethernet / PROFINET: HMI and SCADA stations act as clients that read and write PLC data.</text>
</svg>

**Key Points**

- Every HMI or SCADA station opens a communication connection to the PLC. Each connection consumes resources on the CPU, and CPUs have a limited number of connection resources. [Unverified] The exact count depends on the CPU model and firmware.
- Several stations can connect to one PLC, but each additional station adds read load. Excessive polling can slow the PLC's communication and, on some CPUs, the cycle time.

---

### Engineering Workflow

```mermaid
flowchart TD
    A["Define tag list and alarm list with the process design"] --> B["Configure PLC hardware and network addresses"]
    B --> C["Program PLC: DBs, FBs, command and status interfaces"]
    C --> D["Add HMI device and create HMI connection"]
    D --> E["Create HMI tags bound to PLC tags"]
    E --> F["Build screens, faceplates, alarms, trends, user rights"]
    F --> G["Compile PLC and HMI, simulate"]
    G --> H["Download to PLC and HMI, commission online"]
    H --> I["Document, archive project, apply security settings"]
```

---

### HMI Connections

An **HMI connection** is the configured communication link between an HMI runtime and a controller.

#### Integrated versus non-integrated connections

| Aspect | Integrated connection | Non-integrated connection |
| --- | --- | --- |
| Where configured | PLC and HMI in the same TIA Portal project | HMI and PLC in different projects, or the PLC is third-party |
| Tag source | HMI tags can be bound directly to PLC tags by dragging them or picking them in a tag browser | HMI tags use absolute addresses or imported addresses |
| Updates | Renaming or retyping a PLC tag can propagate to the HMI | Changes must be maintained manually |
| Typical use | New TIA Portal projects | Mixed or legacy systems, OEM-supplied PLCs |

**Example: Create an integrated connection**

1. In TIA Portal, add the PLC (for example an S7-1500) and the HMI device (for example a Comfort Panel) to the same project.
2. Open the **Devices & networks** editor and the **Connections** view.
3. Select the **HMI connection** type, and drag a line from the HMI's Ethernet interface to the PLC's PROFINET interface (or use the connection table to create the entry).
4. Verify that both devices have IP addresses in the same subnet and that the subnet is shared.
5. Open the **Connections** table of the HMI and confirm the connection shows the correct partner.

[Unverified] Menu paths and editor layouts differ across TIA Portal versions.

#### Interfaces and drivers by controller type

| Controller | Typical connection to WinCC | Notes |
| --- | --- | --- |
| S7-1500, S7-1200 | PROFINET/Ethernet, integrated HMI connection | Symbolic access to tags in optimized DBs |
| S7-300, S7-400 | PROFINET/Ethernet through CP or integrated interface, PROFIBUS, MPI | Absolute addressing |
| Third-party PLCs | Panel/PC drivers (for example Modbus, EtherNet/IP, Mitsubishi, Allen-Bradley protocols) or OPC UA | [Unverified] The available drivers depend on the product and version |
| Any OPC UA server | OPC UA client in the HMI/SCADA runtime | Common for multi-vendor integration |

#### PLC-side settings that matter

- **Optimized block access.** On S7-1200/1500 data blocks, optimized access stores variables by symbolic name without fixed byte offsets. The integrated HMI connection can read them symbolically. This is the preferred approach for new projects.
- **Accessibility attributes.** Each PLC tag in an optimized DB has attributes that control whether it is reachable from HMI/OPC UA and whether it is writable. [Unverified] The exact labels are version dependent, and they are commonly named "Accessible from HMI/OPC UA/Web API", "Writable from HMI/OPC UA/Web API" and "Visible in HMI engineering". If a tag does not appear in the HMI tag browser, or a write fails, check these attributes first.
- **Non-integrated or legacy access with PUT/GET.** Connections that use absolute addresses to S7-1200/1500 (for example from a separate project or an older SCADA channel) typically require non-optimized DBs and the CPU setting that permits PUT/GET access. [Unverified] The setting is found under CPU protection and security properties. Enabling it widens the attack surface, so enable it only when no alternative exists.

**Key Points**

- A tag renamed on the PLC side after the HMI binding was made can break binding in non-integrated systems and needs a consistency check even in integrated ones.
- Decide up front which DBs and variables are exposed to the HMI, and expose only those.

---

### Tags: The Shared Vocabulary

#### Tag types

| Tag type | Where the value lives | Typical use |
| --- | --- | --- |
| External tag | In the PLC; the HMI reads and writes it through the connection | Process values, commands, setpoints |
| Internal tag | Only in the HMI runtime's memory | Screen navigation state, local variables, user input staging |

#### Important tag properties

| Property | Meaning |
| --- | --- |
| Connection | Which PLC or driver the tag belongs to |
| Address or PLC tag | The source variable |
| Data type | Must be compatible with the PLC type |
| Acquisition cycle | How often the runtime requests the value |
| Acquisition mode | Whether the tag is read cyclically in operation, cyclically continuous, or on demand (details vary by product) |
| Limits | Upper and lower limit values used for validation and for alarms |
| Linear scaling | Converts a raw range to an engineering range |
| Start value | Initial value used by the runtime (mostly for internal tags) |

[Unverified] Available properties and their names depend on the WinCC product and version.

**Example: Tag table for the tank**

| HMI tag | Connection | PLC tag | Type | Acquisition cycle | Direction |
| --- | --- | --- | --- | --- | --- |
| `Tank1_Level_m` | PLC_1 | `"DB_Tank1".Level_m` | REAL | 1 s | Read |
| `Tank1_Pump_Run` | PLC_1 | `"DB_Tank1".Pump.Sts.Running` | BOOL | 500 ms | Read |
| `Tank1_Pump_Start` | PLC_1 | `"DB_Tank1".Pump.Cmd.Start` | BOOL | on write | Write |
| `Tank1_Level_SP` | PLC_1 | `"DB_Tank1".Level_SP_m` | REAL | 1 s | Read/Write |
| `HMI_ActiveScreen` | internal | n/a | INT | n/a | Local |

#### Scaling: where it should live

Analog modules return a raw count (for many Siemens analog inputs the nominal range is 0 to 27648 counts). The engineering value follows a linear relationship:

$$y = \frac{y_{max} - y_{min}}{x_{max} - x_{min}}\,(x - x_{min}) + y_{min}$$

where $x$ is the raw value, $x_{min}$ and $x_{max}$ are the raw range limits, and $y_{min}$ and $y_{max}$ are the engineering range limits. For a 0 to 4.0 m tank with a 0 to 27648 count range:

$$Level_m = \frac{Raw}{27648}\cdot 4.0$$

**Best practice.** Perform scaling once, in the PLC, and expose the scaled engineering value to the HMI. The PLC's control logic, the HMI display, historical logs and any OPC UA client then all see the same number. HMI-side linear scaling is acceptable for display-only legacy cases, but it hides the conversion from the PLC program and makes the values inconsistent if two systems scale differently.

---

### Worked Example: Tank Station Integration

**Requirement.** A tank has a level transmitter (4 to 20 mA, 0 to 4.0 m), an inlet pump, and a high-level alarm. The operator must see the level, start or stop the pump, change the level setpoint, and be alerted when the level exceeds a limit.

#### Step 1: Define the PLC-HMI interface with a data type

A user-defined type (UDT) groups the command, status and configuration of the pump, so the HMI binds to one structure instead of many unrelated tags.

```text
UDT "typeMotor"
  Cmd (Struct)
     Start        : Bool    // written by HMI, consumed (cleared) by PLC
     Stop         : Bool    // written by HMI, consumed (cleared) by PLC
     ResetFault   : Bool    // written by HMI, consumed (cleared) by PLC
  Sts (Struct)
     Running      : Bool    // PLC output to HMI
     Fault        : Bool
     InterlockOK  : Bool
  Cfg (Struct)
     RunTimeWarn_h : Real   // operator-adjustable configuration
```

[Unverified] UDT behavior with faceplates and type-instance features depends on the product and version.

#### Step 2: Write the PLC logic (SCL)

```scl
FUNCTION_BLOCK "FB_Motor"
VAR_INPUT
  Interlock_OK : Bool;     // process permissive from PLC logic
  Feedback     : Bool;     // contactor auxiliary contact
END_VAR
VAR_OUTPUT
  Run_Out : Bool;         // drives the contactor output
END_VAR
VAR_IN_OUT
  HMI : "typeMotor";      // command/status interface shared with the HMI
END_VAR
VAR
  Run_Latch : Bool;
END_VAR
BEGIN
  // Stop request has priority over start
  IF #HMI.Cmd.Stop THEN
    #Run_Latch := FALSE;
  ELSIF #HMI.Cmd.Start AND #Interlock_OK THEN
    #Run_Latch := TRUE;
  END_IF;

  // Interlock removal always stops the motor
  IF NOT #Interlock_OK THEN
    #Run_Latch := FALSE;
  END_IF;

  // The PLC consumes the commands so the HMI does not need to clear them
  #HMI.Cmd.Start := FALSE;
  #HMI.Cmd.Stop  := FALSE;

  #Run_Out := #Run_Latch;

  // Status back to the HMI
  #HMI.Sts.Running     := #Feedback;
  #HMI.Sts.InterlockOK := #Interlock_OK;
  #HMI.Sts.Fault       := #Run_Latch AND NOT #Feedback;
END_FUNCTION_BLOCK
```

**Why the PLC clears the commands.** If the HMI sets `Cmd.Start` and the HMI or network fails before it clears the bit, a start command could stay latched in the PLC and act later. By having the PLC consume the command, a command is acted on once. The HMI button should set the bit (for example, with a "set bit" or "set tag" event) and never rely on releasing it.

```mermaid
sequenceDiagram
    participant Op as Operator
    participant HMI as HMI Runtime
    participant PLC as PLC Program
    Op->>HMI: Press Start button
    HMI->>PLC: Write Cmd.Start = 1
    PLC->>PLC: Check interlocks and latch Run
    PLC->>PLC: Clear Cmd.Start = 0
    PLC-->>HMI: Sts.Running = 1 on next acquisition cycle
    HMI-->>Op: Faceplate shows Running
```

#### Step 3: Scale the analog input in the PLC

```scl
// In the OB or FC that handles the tank process
// "Level_Raw" is an INT from the analog input, nominal 0..27648
"DB_Tank1".Level_m := (INT_TO_REAL("Level_Raw") / 27648.0) * 4.0;
```

[Unverified] Real analog modules also report underrange, overrange and wire-break values outside the nominal range. Add range and diagnostic handling for production code.

#### Step 4: Add alarm bits for discrete alarms

A common pattern is to group alarm conditions into a WORD and let the HMI evaluate individual bits.

```scl
"DB_Alarms".Tank1_Word.%X0 := "DB_Tank1".Level_m > "DB_Tank1".HighLimit_m;   // bit 0: high level
"DB_Alarms".Tank1_Word.%X1 := "DB_Tank1".Level_m < "DB_Tank1".LowLimit_m;    // bit 1: low level
"DB_Alarms".Tank1_Word.%X2 := "DB_Tank1".Pump.Sts.Fault;                     // bit 2: pump fault
```

In the HMI alarm editor, create one discrete alarm per bit. The trigger tag is `Tank1_Word`, the trigger bit is the bit number, and the alarm class decides how it is presented and acknowledged. [Unverified] The labels of alarm classes and the dialogs vary by product and version.

#### Step 5: Build the HMI screen

| Element | Binding | Notes |
| --- | --- | --- |
| Level bar | `Tank1_Level_m`, limits 0 to 4.0 | Set the limits to match the engineering range |
| Numeric field (output) | `Tank1_Level_m` | Format: 0.00 m |
| Setpoint field (input) | `Tank1_Level_SP` | Set input limits so the operator cannot enter values outside a safe range |
| Start button | Event "Press": set bit on `Tank1_Pump_Start` | PLC clears the bit |
| Stop button | Event "Press": set bit on `Tank1_Pump_Stop` | PLC clears the bit |
| Pump status indicator | `Tank1_Pump_Run` | Color or animation on bit state |
| Alarm view | Alarm control | Shows active and unacknowledged alarms |

**Output**

| Condition | PLC result | HMI display |
| --- | --- | --- |
| Level 1.5 m, pump stopped, interlock OK | `Run_Out = 0` | Level bar at 37.5 %, pump indicator off |
| Operator presses Start | `Cmd.Start` set, then consumed; `Run_Out = 1` | Pump indicator on after the next read |
| Level rises above the high limit | Alarm bit 0 set | High-level alarm appears, unacknowledged |
| Interlock lost | `Run_Out = 0` | Pump indicator off, interlock indication |

---

### Alarms and Messages

#### Alarm sources

| Source | Description | Typical use |
| --- | --- | --- |
| Discrete alarms (bit alarms) | Triggered by a bit in a PLC tag | Equipment faults, limit switches |
| Analog alarms (limit alarms) | Triggered when an analog value crosses a configured limit | High and low level, temperature |
| Controller alarms | Generated by alarm instructions in the PLC program and transmitted with timestamp and associated values | Time-accurate event sequencing, diagnostics |
| System alarms | Produced by the HMI runtime or the connected devices (connection loss, hardware faults) | Infrastructure monitoring |
| Operator messages | Events written by the runtime (login, parameter change) | Audit trail |

[Unverified] The names "controller alarm", "ProDiag" and "Program_Alarm" and what they provide depend on the CPU and the WinCC version.

#### Alarm design practices

- **Classify alarms by consequence** (for example error, warning, system) and apply consistent colors, sounds and acknowledgment rules.
- **Time stamping.** HMI-detected alarms are stamped when the HMI notices the change, which is after the acquisition cycle delay. Controller-generated alarms are stamped in the PLC and keep the correct order of events. Use controller alarms where event sequence matters.
- **Acknowledgment.** Decide whether an acknowledgment needs to be passed to the PLC. Acknowledgment can be done on the HMI only, or an acknowledgment bit can be written to the PLC when the program needs to know.
- **Avoid alarm floods.** Add deadbands, on-delays and suppression logic in the PLC so a chattering signal does not create thousands of alarm entries. Alarm management standards such as ISA-18.2 and EEMUA 191 address alarm rationalization. [Unverified] Confirm which standard your organization applies.

---

### Screens, Faceplates and Reuse

- **Screens** hold the graphic elements and the bindings.
- **Faceplates** (also called screen objects, user controls or types depending on the product) are reusable graphical units with their own interface. A motor faceplate bound to the `typeMotor` structure can be instantiated for every motor, and a change to the faceplate updates all instances.
- **Pop-up screens** and templates provide common navigation, header and alarm bars.
- **Libraries** (project and global) store faceplates, UDTs, PLC blocks and screens for reuse.

**Key Points**

- The PLC UDT, the HMI structure tag and the faceplate form a matched set. Keeping the three aligned gives consistent behavior across all equipment of the same type.
- Define the interface once, then generate instances. This lowers errors and engineering time.

#### Area pointers and PLC-driven HMI functions

Panel runtimes support **area pointers**, which are defined memory areas in the PLC that the HMI and PLC use to exchange control information. Typical examples are:

| Area pointer | Purpose |
| --- | --- |
| Screen number | The PLC tells the HMI which screen to show, or the HMI tells the PLC which screen is open |
| Coordination | A handshake area used to detect HMI start-up and operating state |
| Date/time | The PLC sets the HMI clock, or the HMI writes its time |
| Job mailbox | The PLC triggers HMI functions (for example, change screen, set operating mode) |
| Data record | Handshake for recipe transfers |
| Project ID | Compares the HMI project with the expected version |

[Unverified] Which area pointers exist, how they are configured and whether the same concept is used in WinCC Unified depends on the product and version.

---

### Data Logging, Trends and Recipes

| Function | Description | Design notes |
| --- | --- | --- |
| Trends | Graphical display of tag values over time | Online trends read live values. Archived trends read from logs |
| Data logs | Cyclic or event-driven storage of tag values into files or a database | Define the log cycle, size and storage medium. [Unverified] Panels commonly log to removable media or network shares, while PC and SCADA systems use a database |
| Alarm logs | Persistent alarm history | Needed for audits and analysis |
| Recipes | Sets of parameter values (for example, product settings) stored in the HMI and transferred to the PLC | Use a handshake so the PLC knows when a complete record has been transferred |

**Recipe transfer handshake (concept).**

1. The operator selects a recipe and presses Download.
2. The HMI writes all recipe values into a PLC data block.
3. The HMI sets a "transfer complete" bit.
4. The PLC validates the values (range checks), copies them to the working parameters and clears the bit, or sets an error code.

This avoids a PLC using a half-written recipe, because a multi-tag write is not a single atomic operation.

**Key Points**

- Logging a tag at a short interval for a long time creates large volumes of data. Size the storage and the retention policy before commissioning.
- Trend resolution is limited by the log cycle and by the acquisition cycle of the underlying tag, because the HMI can only log what it has read.

---

### Performance and Data Consistency

#### Communication load

The HMI's request load is roughly the sum of its tag update rates. For tags with acquisition cycles $T_{acq,i}$:

$$R \approx \sum_{i=1}^{N} \frac{1}{T_{acq,i}}$$

where $R$ is the approximate number of tag reads per second. [Inference] This is a simplified estimate. Actual communication cost depends on how the runtime groups requests into telegrams, the number of connected stations, the protocol, and CPU load, so use it only to compare design options.

**Recommendations.**

- Use the slowest acquisition cycle that meets the display need. Many process values are adequate at 1 s or slower.
- Tags are fetched only while they are used, depending on the acquisition mode. Prefer modes that read only the tags of the currently visible screen where the product supports it.
- Keep related tags contiguous in the PLC data block when using absolute addressing, because grouped requests are more efficient.
- Avoid very large structures or arrays bound to a screen that only needs a few elements.

#### Consistency

- A single multi-byte tag (such as a REAL or DINT) is read as a unit, but several separate tags are read at slightly different moments. A displayed pair such as "setpoint and actual value" can be momentarily inconsistent.
- A group write of several tags, such as a recipe, is not atomic. Use a handshake bit that the HMI sets last and the PLC checks before using the data.
- A value shown on the HMI is always at least one acquisition cycle old plus communication and rendering delays. Never use the HMI as the only place where a time-critical decision is made.

---

### Security and User Management

| Layer | Measure |
| --- | --- |
| PLC access protection | Set CPU protection levels so that HMI access is allowed without allowing program changes. [Unverified] S7-1500 protection levels are commonly described as full access, read access, HMI access and no access, but the names and semantics depend on the CPU and firmware. |
| Communication security | Disable or restrict legacy insecure access (for example PUT/GET) unless required. Use encrypted and certificate-based connections (such as OPC UA with security policies, TLS) where supported. |
| HMI user management | Define user groups and authorization levels. Bind sensitive functions (changing setpoints, acknowledging critical alarms, recipe download, shutting down the runtime) to specific rights. |
| Network | Segment control networks from office networks, use firewalls and controlled remote access, and allow only the required ports and hosts. |
| Audit | Log logins, parameter changes and critical operator actions. [Unverified] Regulated industries may require electronic-record features beyond the standard runtime, so check the applicable regulation and product capabilities. |
| Lifecycle | Apply security updates and keep project archives with controlled access. |

**Key Points**

- Operator rights in the HMI do not replace PLC-side validation. The PLC must check ranges and states of written values, because any client with write access can write any value that the tag attributes allow.
- Never hard-code or share administrator passwords across installations. Change factory defaults.

---

### OPC UA and Multi-Vendor Integration

**OPC UA** (Open Platform Communications Unified Architecture) is a platform-independent, service-oriented communication standard with a built-in information model and security. In the WinCC context it is used in both directions:

- **PLC as OPC UA server.** [Unverified] Many S7-1500 CPUs can act as an OPC UA server, which may require a license depending on the CPU and firmware. Selected PLC variables are published as nodes in an address space.
- **WinCC runtime as OPC UA client.** The HMI or SCADA reads and writes nodes on a PLC or other server, which allows connections to third-party equipment.
- **WinCC as OPC UA server.** Some products can publish their own tags to enterprise clients.

**Example workflow: Connect an HMI to a non-Siemens PLC through OPC UA**

1. Enable the OPC UA server on the third-party device and note the endpoint URL and security settings.
2. In the WinCC engineering tool, add an OPC UA connection and enter the endpoint.
3. Trust the server certificate and, if required, provide the client certificate to the server.
4. Browse the server's address space and import the required nodes as HMI tags.
5. Select acquisition cycles or subscription intervals, and test with the runtime simulation or on the target hardware.

**Key Points**

- OPC UA node identifiers and browse names depend on the server's information model. Document them as part of the interface specification.
- Mixing subscriptions and cyclic polling affects load and latency. [Unverified] Behavior varies by product.

---

### WinCC Classic SCADA Integration

WinCC Classic organizes a SCADA system around WinCC Explorer and these main components:

| Component | Role |
| --- | --- |
| Tag Management | Defines connections (channel drivers) and tags |
| Graphics Designer | Creates process screens |
| Alarm Logging | Alarm configuration, display and archiving |
| Tag Logging | Process value archiving and trends |
| Report Designer | Reporting |
| Global Script | Scripting (C and VBS) |
| User Administrator | User and rights management |
| Redundancy, Central Archive Server, WebNavigator/Web clients | Large-system options [Unverified] |

**Connecting to S7 PLCs.** The classic approach uses a communication driver, called the **S7 Protocol Suite** channel, with a unit such as TCP/IP or named connections. Tags are defined with absolute addresses (or imported from the STEP 7 project). [Unverified] Symbolic import options and channel units available depend on the version. A newer alternative is an OPC UA connection.

**Key Points**

- Server/client architecture lets several operator stations share one server's project and data.
- Large archives and long retention are core strengths of SCADA, so plan storage, backup and archive-maintenance concepts.
- Because engineering is separate from the PLC project, an interface specification (a tag list and a change procedure) is the key coordination tool between PLC and SCADA engineers.

---

### WinCC Unified Highlights

[Unverified] The following descriptions are based on commonly documented characteristics of WinCC Unified. Verify against the documentation for your version.

- **Web-technology runtime.** Graphics are SVG-based and the interface is HTML5-based, so screens scale to different display sizes and can be viewed in a browser.
- **JavaScript scripting.** Event handlers and scripts use JavaScript instead of VBScript.
- **Structured tags and types.** Structure-type tags and type/instance concepts support object-oriented engineering.
- **Multi-user access.** Several clients can view the same runtime.
- **Connections.** Unified supports connections to S7 controllers and to OPC UA servers, and offers an open interface for external applications. [Unverified] The exact set of supported protocols varies by version.

Migration from Comfort or Advanced projects to Unified is not automatic for every feature. [Unverified] Review scripts, screens and unsupported objects after conversion.

---

### Legacy Note: Classic STEP 7 with WinCC flexible

In older systems, an S7-300 or S7-400 in a STEP 7 V5.x project was linked to WinCC flexible through an integrated project. Connections were configured in NetPro, and the HMI could use the symbol table directly. Communication ran over MPI, PROFIBUS or Ethernet. Absolute addressing applied. When maintaining such systems, keep the engineering software versions and the PG/PC interface settings documented, since new engineering PCs often need compatible versions. [Unverified] Version compatibility with current operating systems varies, so test on a virtual machine or a dedicated engineering station.

---

### Simulation and Commissioning

#### Simulation options

| Tool | Purpose |
| --- | --- |
| PLCSIM | Simulates S7-1200/1500 (and classic CPUs with the corresponding simulator) in TIA Portal |
| PLCSIM Advanced | Extended simulation, including network-accessible virtual controllers. [Unverified] Capabilities and licensing vary by version |
| WinCC runtime simulation | Runs the HMI project on the engineering PC, either with simulated tags or connected to a simulated PLC |

**Example: Test the tank interface before the hardware exists**

1. Start the PLC simulation and download the PLC program.
2. Start the HMI runtime simulation with the connection pointing to the simulated PLC.
3. Open a watch table in the PLC and force or modify `Level_Raw` over its range. Check the displayed value and alarm behavior on the HMI.
4. Press Start on the HMI and observe `Cmd.Start` being set and cleared, and `Sts.Running` following.
5. Disconnect the simulated PLC to check the connection-loss message and the screen's behavior.

[Unverified] Simulated timing, such as acquisition delay, does not match real hardware, so repeat performance and timing checks on the real system.

#### Commissioning checklist

1. Network: unique IP addresses, correct subnet masks, device names (for PROFINET) and verified cabling.
2. PLC attributes: exposed variables have the correct access rights.
3. HMI connection: online and showing the correct state.
4. Each tag: value, units and range verified against the field.
5. Each command: tested for correct action, and for the correct behavior when interlocks are not satisfied.
6. Each alarm: triggered by a real or simulated condition, with the correct class, text and acknowledgment.
7. Connection loss and recovery: verify the screen indication, the alarm, and that the process remains safe if the HMI is lost.
8. Backup: archive the PLC and HMI projects and the runtime data.

---

### Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| "No connection" or connection error message | Wrong IP address or subnet, cable fault, PLC in STOP or not reachable, connection resources exhausted | Ping the PLC, compare configured and actual addresses, check CPU connection resource usage, verify the HMI connection partner |
| Tag shows an invalid or unknown value (for example a hash or error symbol) | Tag address does not exist, PLC variable not accessible, data type mismatch, DB not downloaded | Check the tag's address, accessibility attributes, and that the PLC program was downloaded after the last change |
| Value is stale | Acquisition cycle too slow, tag is not on the current screen in a mode that reads only visible tags, network congestion | Check acquisition cycle and mode, check communication load |
| HMI write has no effect | Variable not writable from HMI, PLC overwrites the value every scan, HMI user lacks the right, PLC protection level | Check write attribute, search the PLC program for other writers, check the user rights |
| Command bit stays at 1 | PLC never clears it, or the logic that consumes it is not executed | Check the FB call order and conditions |
| Binding is lost after PLC changes | Tag renamed or moved in a non-integrated connection, optimized DB layout changed | Run a consistency check, re-import tags, adopt a controlled change procedure |
| Alarms with wrong order or time | HMI-stamped alarms read at acquisition cycle intervals | Use controller-stamped alarms where event order matters |
| Alarm shows but cannot be acknowledged or reappears | Trigger bit is still active, or acknowledgment bit is mapped incorrectly | Check the trigger source, and the acknowledgment configuration |
| Runtime slow after adding screens | Too many tags polled, many faster cycles, heavy graphics or scripts | Reduce update rates, use modes that read only visible tags, simplify screens |
| OPC UA connection refused | Certificate not trusted, security policy mismatch, endpoint wrong, server user rights | Check certificate trust lists, matching policies, and the server log |

---

### Best Practices and Common Pitfalls

**Best practices**

- Write an interface specification (tag names, types, units, ranges, access rights, alarm list) before engineering begins, and treat it as a controlled document.
- Use UDTs and faceplates for repeated equipment so the PLC and HMI interfaces stay identical.
- Scale in the PLC. Expose engineering units to the HMI.
- Let the PLC consume commands, validate every written value, and never rely on HMI-side limits alone.
- Keep process-critical and safety logic entirely in the PLC (and a certified safety system where required), never in HMI scripts.
- Choose acquisition cycles deliberately and document them.
- Use controller alarms for sequence-critical events and add alarm management logic to prevent floods.
- Apply the principle of least privilege to PLC protection levels, HMI user rights and network access.
- Keep consistent names between PLC and HMI, and use a naming convention that encodes area, equipment and signal.
- Archive projects (PLC, HMI, SCADA) together with matching versions after every change.

**Common pitfalls**

- Letting the HMI hold the only copy of a setpoint or recipe without PLC-side validation.
- Using momentary HMI bits that depend on the HMI releasing them, so a stuck bit causes an unwanted action.
- Duplicating scaling in both the PLC and the HMI, which gives different numbers in different places.
- Setting every tag to the fastest acquisition cycle "to be safe", which overloads the communication path.
- Enabling legacy open access (such as PUT/GET) permanently, to avoid fixing a symbolic-access problem.
- Forgetting to download the PLC after renaming or adding tags, so the HMI references something that is not in the controller.
- Treating alarm configuration as an afterthought, which results in alarm floods that operators learn to ignore.
- Ignoring the connection-loss behavior: after a link failure, the screen may show the last values. Make the stale or failed state visible.

---

### Checkpoints

Answer these before moving on.

1. What is the difference between an external tag and an internal tag?
2. Why is it better to scale an analog value in the PLC than in the HMI?
3. Why should the PLC clear a command bit that the HMI sets?
4. What can prevent a PLC variable from appearing in the HMI tag browser or from being writable?
5. Why are controller-generated alarms preferred over HMI-detected alarms when event order matters?
6. Why is a recipe transfer not safe without a handshake?

**Checkpoint Answers**

1. An external tag's value lives in the PLC and is accessed through the connection. An internal tag lives only in the HMI runtime's memory and is never sent to the PLC.
2. Scaling in the PLC means that control logic, the HMI, logs and other clients all see the same engineering value. Scaling in several places can produce inconsistent numbers and hides the conversion from the PLC program.
3. If the HMI is responsible for clearing the bit and a failure occurs first, the command can stay set and act later. When the PLC consumes the command, it is acted on once.
4. The variable's accessibility or writability attributes may be disabled, the DB may not use optimized access when symbolic access is required, the PLC may not have been downloaded after the change, the CPU protection level may block HMI access, or the HMI user may lack the right to write.
5. The PLC stamps the alarm when the condition occurs, so the order is preserved. An HMI alarm is stamped when the HMI notices the change, which can be later and can reorder events that occurred between two acquisition cycles.
6. Multi-tag writes are not atomic. The PLC could use a partially written set of values unless a final "transfer complete" bit signals that the whole record is present and the PLC validates it.

---

**Conclusion**

WinCC integration joins a visualization layer to a control layer through a defined set of connections, tags, alarms, command handshakes and security settings. The reliable approach is the same for a small panel and a large SCADA system: define the interface first, keep control authority and scaling in the PLC, make commands one-shot and validated, choose update rates and alarm mechanisms deliberately, restrict access to what is needed, and test both normal operation and failure behavior, including loss of the connection.

**Related Topics**

- HMI screen design and operator interface standards (layout, color, navigation, high-performance HMI principles)
- Alarm management standards (ISA-18.2, EEMUA 191) and alarm rationalization
- WinCC Unified engineering: JavaScript scripting, types and instances, add-ons
- WinCC Classic (V7.x) archiving, redundancy, WebNavigator and central archive servers
- OPC UA information modeling, security policies and certificate management
- PLCSIM Advanced and virtual commissioning
- Recipe management and batch data handling
- Cybersecurity for industrial networks (IEC 62443, network segmentation, secure remote access)
- Audit trails and electronic records in regulated industries
- Migration from WinCC flexible and classic WinCC to TIA Portal and WinCC Unified