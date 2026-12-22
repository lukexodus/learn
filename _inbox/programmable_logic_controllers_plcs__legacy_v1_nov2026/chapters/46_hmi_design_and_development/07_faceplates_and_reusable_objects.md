## Faceplates and Reusable Objects


### Overview

A **faceplate** is a detail display bound to exactly one device or control-loop instance (a motor, valve, PID loop, VFD, analyzer). It gives the operator the full command, status, alarm, trend, and configuration view for that device. It is usually opened as a popup from a compact symbol on a process graphic.

A **reusable object** is any HMI element authored once and instantiated many times with different tag bindings. Common forms are symbols, templates, global objects, add-on graphics, embedded views, and faceplate types.

Both rely on the **type/instance** principle:

- A *type* (master) defines layout, animations, scripts, and an interface of parameters.
- An *instance* supplies the parameter values (usually a tag path or device name) that bind the type to real data.

**Key Points**

- A faceplate or reusable object is a *parameterized template* whose only per-device input is a small set of bindings.
- The HMI type should mirror a PLC-side type: a User-Defined Type (UDT, a structured data type grouping related tags), an Add-On Instruction (AOI, a Rockwell reusable logic block), or a function block (FB) instance.
- One well-tested library object replaces dozens or hundreds of hand-built screens, which reduces engineering time, inconsistency, and commissioning defects.
- Behavior and feature names vary by vendor and software version. Verify syntax in the documentation for the specific platform.

### Why Use Them

| Benefit | Explanation |
| --- | --- |
| Consistency | Every motor looks and behaves the same, which reduces operator error. |
| Maintainability | A change to the master propagates to all instances (where the platform supports linked instances). |
| Engineering speed | Adding the 200th motor means instantiating a symbol and setting one parameter. |
| Testability | The master can be validated once against a full state matrix. |
| Standards compliance | Supports consistent display conventions such as ANSI/ISA-101.01-2015, the human-machine-interface standard for process automation systems. |
| Reduced tag/screen sprawl | Fewer unique graphics means smaller project size and faster loading. |

### Architecture of a Reusable HMI Library

A typical library is layered. Each layer depends only on the layers beneath it.

1. **Primitives**: shapes, text fields, indicators, buttons, bar graphs.
2. **Symbols**: compact device representations with state-driven animation (for example, a pump icon whose fill color reflects Running, Stopped, or Faulted).
3. **Faceplates**: detail displays opened from symbols.
4. **Composite objects/templates**: groups such as "tank with level, inlet valve, and outlet pump".
5. **Pages**: process graphics that place instances of symbols and composites.

```mermaid
flowchart TD
    A["PLC Type: UDT / AOI / FB"] --> B["HMI Type: Symbol + Faceplate"]
    B --> C["Versioned Library Release"]
    C --> D1["Instance: P-101"]
    C --> D2["Instance: P-102"]
    C --> D3["Instance: M-201"]
    D1 --> E1["PLC Tag Instance P101"]
    D2 --> E2["PLC Tag Instance P102"]
    D3 --> E3["PLC Tag Instance M201"]
```

### Anatomy of a Faceplate

A faceplate groups information by operator task. A common layout is a fixed header and status strip with tabbed content below.

| Region | Typical Content |
| --- | --- |
| Header | Device tag, description, close button, selected-object highlight |
| Status strip | Running/Stopped, Fault, Auto/Manual, Interlock, Communication quality |
| Operate tab | Mode selector, Start/Stop, setpoint entry, feedback values |
| Alarms tab | Active alarms for this device, shelving/suppression state, alarm limits |
| Trend tab | Embedded mini-trend of key variables |
| Interlocks tab | Permissive and trip conditions with individual true/false states |
| Config tab | Scaling, limits, timeouts, enable flags (restricted by security level) |
| Diagnostics tab | Run hours, start counts, drive fault codes, last-command info |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 460" width="640" height="460" role="img" aria-labelledby="fpTitle">
<title id="fpTitle">Motor Faceplate Layout Wireframe (svg_diagram)</title>
<rect x="20" y="20" width="600" height="420" fill="#ffffff" stroke="#37474f" stroke-width="2" />
<rect x="20" y="20" width="600" height="40" fill="#37474f" />
<text x="36" y="46" font-family="Arial, sans-serif" font-size="16" fill="#ffffff">P-101 Feed Pump - Motor Faceplate (svg_diagram)</text>
<rect x="580" y="28" width="32" height="24" fill="#b71c1c" stroke="#ffffff" />
<text x="591" y="45" font-family="Arial, sans-serif" font-size="14" fill="#ffffff">X</text>
<rect x="36" y="72" width="130" height="30" fill="#c8e6c9" stroke="#2e7d32" />
<text x="52" y="92" font-family="Arial, sans-serif" font-size="13" fill="#1b5e20">Running</text>
<rect x="176" y="72" width="130" height="30" fill="#eeeeee" stroke="#9e9e9e" />
<text x="206" y="92" font-family="Arial, sans-serif" font-size="13" fill="#424242">Fault</text>
<rect x="316" y="72" width="130" height="30" fill="#bbdefb" stroke="#1565c0" />
<text x="353" y="92" font-family="Arial, sans-serif" font-size="13" fill="#0d47a1">Auto</text>
<rect x="456" y="72" width="148" height="30" fill="#eeeeee" stroke="#9e9e9e" />
<text x="478" y="92" font-family="Arial, sans-serif" font-size="13" fill="#424242">Interlock OK</text>
<rect x="20" y="114" width="120" height="30" fill="#ffffff" stroke="#37474f" />
<text x="52" y="134" font-family="Arial, sans-serif" font-size="13" fill="#000000">Operate</text>
<rect x="140" y="114" width="120" height="30" fill="#e0e0e0" stroke="#37474f" />
<text x="175" y="134" font-family="Arial, sans-serif" font-size="13" fill="#000000">Alarms</text>
<rect x="260" y="114" width="120" height="30" fill="#e0e0e0" stroke="#37474f" />
<text x="297" y="134" font-family="Arial, sans-serif" font-size="13" fill="#000000">Trend</text>
<rect x="380" y="114" width="120" height="30" fill="#e0e0e0" stroke="#37474f" />
<text x="415" y="134" font-family="Arial, sans-serif" font-size="13" fill="#000000">Config</text>
<rect x="500" y="114" width="120" height="30" fill="#e0e0e0" stroke="#37474f" />
<text x="530" y="134" font-family="Arial, sans-serif" font-size="13" fill="#000000">Diagnostics</text>
<rect x="20" y="144" width="600" height="252" fill="#f5f5f5" stroke="#37474f" />
<rect x="36" y="158" width="270" height="224" fill="#ffffff" stroke="#9e9e9e" />
<text x="46" y="178" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Mode and Command</text>
<rect x="46" y="190" width="120" height="32" fill="#e3f2fd" stroke="#1565c0" />
<text x="84" y="211" font-family="Arial, sans-serif" font-size="13" fill="#000000">Auto</text>
<rect x="176" y="190" width="120" height="32" fill="#ffffff" stroke="#1565c0" />
<text x="206" y="211" font-family="Arial, sans-serif" font-size="13" fill="#000000">Manual</text>
<rect x="46" y="236" width="120" height="40" fill="#ffffff" stroke="#2e7d32" stroke-width="2" />
<text x="87" y="261" font-family="Arial, sans-serif" font-size="14" fill="#000000">Start</text>
<rect x="176" y="236" width="120" height="40" fill="#ffffff" stroke="#b71c1c" stroke-width="2" />
<text x="219" y="261" font-family="Arial, sans-serif" font-size="14" fill="#000000">Stop</text>
<rect x="46" y="290" width="250" height="32" fill="#ffffff" stroke="#9e9e9e" />
<text x="116" y="311" font-family="Arial, sans-serif" font-size="13" fill="#000000">Reset Fault</text>
<rect x="326" y="158" width="278" height="110" fill="#ffffff" stroke="#9e9e9e" />
<text x="336" y="178" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Process Values</text>
<text x="336" y="202" font-family="Arial, sans-serif" font-size="13" fill="#000000">Speed SP: 45.0 Hz</text>
<text x="336" y="224" font-family="Arial, sans-serif" font-size="13" fill="#000000">Speed FB: 44.8 Hz</text>
<text x="336" y="246" font-family="Arial, sans-serif" font-size="13" fill="#000000">Current: 12.3 A</text>
<rect x="326" y="278" width="278" height="104" fill="#ffffff" stroke="#9e9e9e" />
<text x="336" y="298" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Interlocks and Permissives</text>
<text x="336" y="320" font-family="Arial, sans-serif" font-size="13" fill="#000000">[OK] Suction valve open</text>
<text x="336" y="340" font-family="Arial, sans-serif" font-size="13" fill="#000000">[OK] Tank level above low-low</text>
<text x="336" y="360" font-family="Arial, sans-serif" font-size="13" fill="#000000">[--] E-stop healthy</text>
<rect x="20" y="406" width="600" height="34" fill="#cfd8dc" stroke="#37474f" />
<text x="36" y="428" font-family="Arial, sans-serif" font-size="12" fill="#000000">Data quality: Good | Last command: Start by operator | Security level: Operator</text>
</svg>

### Type-Based Design: Aligning PLC and HMI Types

The most robust reusable objects are bound to a *single structured tag* per device rather than to many independent tags. The PLC defines one UDT (or AOI/FB data structure). The HMI type references members of that structure by name, so only one parameter (the instance path) is needed.

A recommended member grouping:

| Group | Direction | Purpose |
| --- | --- | --- |
| `Cmd` | HMI to PLC | Operator requests (start, stop, mode change, reset) |
| `Sts` | PLC to HMI | Status bits (running, faulted, auto mode, permissives) |
| `Cfg` | Bidirectional (restricted) | Engineering parameters (timeouts, limits, scaling) |
| `Val` | PLC to HMI (or SP from HMI) | Analog values and setpoints |

**Example: PLC-side Types (IEC 61131-3 Structured Text)**

```iecst
TYPE UDT_MotorCmd :
STRUCT
    ReqStart : BOOL;
    ReqStop  : BOOL;
    ReqAuto  : BOOL;
    ReqMan   : BOOL;
    ReqReset : BOOL;
END_STRUCT
END_TYPE

TYPE UDT_MotorSts :
STRUCT
    Running  : BOOL;
    RunCmd   : BOOL;
    AutoMode : BOOL;
    Faulted  : BOOL;
    FbFail   : BOOL;
    PermOk   : BOOL;
    Tripped  : BOOL;
END_STRUCT
END_TYPE

TYPE UDT_MotorCfg :
STRUCT
    FbTimeout : TIME := T#5s;
END_STRUCT
END_TYPE

TYPE UDT_Motor :
STRUCT
    Cmd : UDT_MotorCmd;
    Sts : UDT_MotorSts;
    Cfg : UDT_MotorCfg;
END_STRUCT
END_TYPE
```

**Example: Function Block Consuming the Type**

```iecst
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    iRunFb      : BOOL;  // contactor or drive running feedback
    iFault      : BOOL;  // overload or drive fault
    iPermissive : BOOL;  // process permissives satisfied
    iInterlock  : BOOL;  // TRUE = trip condition active
    iAutoCmd    : BOOL;  // start request from sequence logic
END_VAR
VAR_IN_OUT
    Hmi : UDT_Motor;
END_VAR
VAR_OUTPUT
    qRun : BOOL;
END_VAR
VAR
    xRunCmd   : BOOL;
    tMismatch : TON;
END_VAR

// Feedback mismatch supervision
tMismatch(IN := (xRunCmd <> iRunFb), PT := Hmi.Cfg.FbTimeout);
Hmi.Sts.FbFail := tMismatch.Q;

// Fault latch and reset
IF iFault OR tMismatch.Q THEN
    Hmi.Sts.Faulted := TRUE;
END_IF;
IF Hmi.Cmd.ReqReset AND NOT iFault AND NOT tMismatch.Q THEN
    Hmi.Sts.Faulted := FALSE;
END_IF;

// Mode selection
IF Hmi.Cmd.ReqAuto THEN Hmi.Sts.AutoMode := TRUE;  END_IF;
IF Hmi.Cmd.ReqMan  THEN Hmi.Sts.AutoMode := FALSE; END_IF;

// Permissive and interlock summary for the faceplate
Hmi.Sts.PermOk  := iPermissive;
Hmi.Sts.Tripped := iInterlock;

// Run command logic
IF Hmi.Sts.Faulted OR iInterlock OR Hmi.Cmd.ReqStop THEN
    xRunCmd := FALSE;
ELSIF Hmi.Sts.AutoMode THEN
    xRunCmd := iAutoCmd AND iPermissive;
ELSIF Hmi.Cmd.ReqStart AND iPermissive THEN
    xRunCmd := TRUE;
END_IF;

Hmi.Sts.RunCmd  := xRunCmd;
Hmi.Sts.Running := iRunFb;
qRun            := xRunCmd;

// Consume (clear) all HMI request bits at end of scan
Hmi.Cmd.ReqStart := FALSE;
Hmi.Cmd.ReqStop  := FALSE;
Hmi.Cmd.ReqAuto  := FALSE;
Hmi.Cmd.ReqMan   := FALSE;
Hmi.Cmd.ReqReset := FALSE;
```

**Output**

An instance `P101 : UDT_Motor` exposes tags such as `P101.Cmd.ReqStart` and `P101.Sts.Running`. A single HMI parameter (`P101`) is enough to bind the whole faceplate.

### Command Handshake Pattern

Direct writes of persistent bits from the HMI (for example, writing `Run := TRUE` and leaving it) create ambiguity about who owns the signal. A widely used alternative is the **request-bit handshake**:

- The HMI sets a momentary request bit.
- The PLC evaluates permissives, interlocks, and mode, then acts.
- The PLC clears the request bit.
- The HMI displays *status* bits (never its own request) to show the result.

```mermaid
sequenceDiagram
    participant Op as Operator
    participant FP as Faceplate
    participant PLC as PLC Logic
    Op->>FP: Press Start
    FP->>PLC: Write Cmd.ReqStart to 1
    PLC->>PLC: Evaluate mode, permissives, interlocks
    PLC-->>FP: Sts.RunCmd then Sts.Running update
    PLC->>PLC: Clear Cmd.ReqStart
    FP-->>Op: Indicator shows Running
```

**Key Points**

- Show *feedback* status, not the operator's request, as the truth about the device.
- If the HMI polls at a slower rate than the PLC scan, a request cleared within one scan may be written successfully but is never visible to the HMI. This is expected, so design the faceplate around status bits.
- Some platforms and drivers handle write timing and write-confirmation differently. Behavior may vary by driver and version, so test the handshake on the target system.

### Parameterization Techniques

| Technique | Description | Typical Use |
| --- | --- | --- |
| Tag prefix substitution | A placeholder is replaced with a tag base path (for example, `P101`), and member suffixes are fixed in the master. | Most common, one parameter per device |
| Multiple parameters | Separate parameters for device tag, description, units, or engineering limits. | Analog loops with variable units |
| Indirect tag reference | The tag name is built at runtime from a string property. | Ignition indirect bindings, InTouch indirection |
| Interface properties | The faceplate type declares typed properties (tag, boolean, integer, text) that must be supplied on instantiation. | Siemens faceplate types, CODESYS frame interfaces |
| Property-driven options | Boolean or enumerated parameters that show or hide features (for example, `HasSpeedControl`). | One motor symbol covering fixed-speed and VFD variants |

Guidelines:

- Prefer **one structural parameter** (the instance path) plus a few cosmetic ones (description, units).
- Keep fixed member names (`.Sts.Running`) inside the master so renaming a member is a single edit.
- Avoid passing dozens of individual tag names as parameters. This is error-prone and defeats type-based design.

### Platform Implementations

| Platform | Reusable Symbol | Faceplate Mechanism | Parameter Mechanism | PLC Type Link |
| --- | --- | --- | --- | --- |
| Rockwell FactoryTalk View SE/ME | Global Objects; Add-On Graphics (AOG) in newer versions | Display opened as a popup with parameters | `#n` placeholders, parameter files | AOI/UDT structured tags |
| Siemens WinCC (TIA Portal) | Library types and master copies; faceplate types | Faceplate type placed in a faceplate container | Interface properties | PLC data types and FBs |
| Ignition Vision | Templates, Template Repeater | Popup Window with window parameters | Template and window parameters | UDT instances |
| Ignition Perspective | Views, Embedded View | Popup View with view parameters | `view.params`, indirect bindings | UDT instances |
| AVEVA System Platform / InTouch | ArchestrA Symbols | Embedded symbols and show-symbol popups | Custom properties and references | Application object templates |
| CODESYS Visualization | Frames | Frame referenced by a visualization | Frame interface variables | FB instances by reference |

Availability and exact names depend on product edition and software version.

#### Ignition Perspective Example

A faceplate view declares a parameter for the instance path:

```json
{
  "params": {
    "tagPath": "[default]Plant/Area1/P101"
  }
}
```

A status indicator on the faceplate uses a tag binding whose path is built from the parameter, for example `{view.params.tagPath}/Sts/Running`. The exact syntax of indirect tag paths can differ across versions, so verify in the platform documentation. Opening the popup from a symbol's click event script:

```python
system.perspective.openPopup(
    "motorFP",
    "Faceplates/Motor",
    params={"tagPath": self.custom.tagPath},
    title="P-101",
    modal=False
)
```

#### Ignition Vision Example

```python
system.nav.openWindow("Faceplates/Motor", {"tagPath": "[default]Plant/Area1/P101"})
```

The window's `tagPath` parameter is then used by indirect bindings on its components.

#### FactoryTalk View Example (Conceptual)

A Global Object is built against placeholders such as `#1`. When a symbol is instantiated, `#1` is set to the tag base (for example, `P101`), so an animation expression written as `#1.Sts.Running` resolves to `P101.Sts.Running`. The faceplate display is opened with a display command that passes the same parameter, either inline or through a parameter file. The exact command syntax differs by FactoryTalk View edition and version, so confirm it in the product documentation.

#### Siemens WinCC Example (Conceptual)

A faceplate type defines an *interface* of typed properties (for example, a structured tag property for the motor, plus a text property for the description). Screens contain *faceplate containers* that reference the type and assign the interface. Updating the type to a new version updates containers according to the library's versioning rules, which depend on the TIA Portal version.

### Symbol State Design

Symbols should communicate state at a glance. ISA-101-style design philosophy generally reserves saturated color for abnormal or alarm conditions and uses muted tones for normal operation.

| State | Typical Presentation (Example Convention) |
| --- | --- |
| Stopped / Off | Neutral gray fill |
| Running | Darker neutral or restrained green, depending on site standard |
| Fault / Tripped | Alarm color plus shape or text indicator |
| Manual mode | Mode badge (letter "M") |
| Bad quality / comm loss | Hatched or crossed overlay, value text replaced with a quality marker |
| Selected | Outline highlight |

Rules of thumb:

- Never rely on color alone. Combine color with shape, text, or a badge, because color-vision deficiencies are common.
- Ensure *bad data quality* is visually distinct from "off". A stale "Stopped" indicator is hazardous.
- Define the state-to-appearance mapping once in the master, not on each instance.

### Interaction Design

#### Opening Behavior

| Pattern | Description | Trade-offs |
| --- | --- | --- |
| Multiple popups | Each click opens a new faceplate window. | Flexible, but screen clutter and many live subscriptions |
| Single shared popup | One faceplate window is re-bound to the clicked device. | Less clutter, lower load, but only one device is visible at a time |
| Docked panel | A fixed region of the screen shows the selected device. | Predictable position, consumes screen area |
| In-place expansion | The symbol expands into a faceplate. | Contextual, but hard on dense graphics |

#### Safe Operation Practices

- Require confirmation for high-consequence commands (for example, bypassing an interlock).
- Restrict `Cfg` writes using the platform's security groups.
- Log operator actions where required by site or regulatory policy.
- Do not implement safety functions in the HMI. Hardwired circuits or safety-rated PLC logic must provide protection regardless of HMI state.
- Provide explicit feedback for rejected commands (for example, "Start blocked: permissive not met") by mapping PLC status bits to text.

### Worked Example: Motor Faceplate End to End

**Requirement:** a single faceplate for any pump with a VFD, reused across 120 pumps.

1. **PLC:** define `UDT_Motor` and `FB_Motor` as shown earlier. Instantiate `P101` through `P220`.
2. **HMI master (symbol):** animate fill using `Sts.Running`, `Sts.Faulted`, and `Sts.AutoMode`. Add a quality overlay.
3. **HMI master (faceplate):** build the header, status strip, and tabs described in the layout table.
4. **Parameters:** one path parameter (`tagPath`) plus a text parameter (`description`).
5. **Instancing:** place the symbol on process graphics. Set the parameters per pump, ideally by script, CSV import, or a platform bulk-edit tool rather than by hand.
6. **Validation:** run the state matrix on a test page (see Testing).

**Example: Animation Table for the Symbol**

| Element | Property | Expression/Binding |
| --- | --- | --- |
| Pump body | Fill color | `Faulted` → alarm color; `Running` → run color; otherwise stopped color |
| Mode badge | Visibility | `Not AutoMode` |
| Quality overlay | Visibility | Tag quality ≠ good |
| Click action | Event | Open faceplate with the instance path |

### Library Management and Governance

**Folder and naming conventions**

- Group by function (`Symbols/Motors`, `Faceplates/Valves`).
- Use prefixes that match the PLC type names (`FP_Motor` for `UDT_Motor`).
- Keep one master per variant concept and use property options for minor variants.

**Versioning**

- Assign a version to each library release (for example, `1.2.0`).
- Treat changes to the PLC type's member names as *breaking changes* that require a coordinated PLC and HMI release.
- Maintain a change log with the reason, affected types, and test results.

**Change impact**

Updating a master can affect every instance. Whether instances update automatically, on demand, or not at all depends on the platform [Inference: confirm the update policy per platform before relying on it].

### Performance Considerations

An upper bound on update load from symbols is:

$$R_{max} = \frac{N_{sym} \times n_{tags}}{T_{upd}}$$

where $N_{sym}$ is the number of visible symbols, $n_{tags}$ is the number of tags animating each symbol, and $T_{upd}$ is the update period in seconds.

For example, 400 visible motor symbols with 4 tags each at a 0.5 s update period give:

$$R_{max} = \frac{400 \times 4}{0.5} = 3200 \text{ updates/s}$$

This is a theoretical upper bound. Most systems report only changed values, so real load is typically lower [Inference: depends on driver and server architecture].

Practical measures:

- Bind symbols to the minimum members needed (for example, `Sts.Running`, `Sts.Faulted`, `Sts.AutoMode`).
- Subscribe to detail tags only while the faceplate is open. Do not keep hidden tabs actively polling.
- Avoid per-symbol scripts that run on a timer. Use event- or expression-based animation.
- Share one popup window across devices where practical.
- Cache frequently opened displays if the platform supports it, and test memory use on the target client hardware.

### Testing and Validation

Build a **test page** containing instances bound to simulated or test-PLC tags that can force each state.

| Test Case | Expected Result |
| --- | --- |
| Normal start in manual | Start request accepted, `Running` true, indicator updates |
| Start with permissive false | Command rejected, blocked message shown |
| Fault injection | Fault indicator and alarm appear, run command drops |
| Reset with fault still active | Reset ignored |
| Comm loss | Quality overlay appears and values are flagged |
| Low security user | Config tab fields read-only |
| Multiple instances | Faceplate for P-102 shows P-102 data only |
| Resolution and scaling | Layout remains usable on supported screens |

Also verify:

- Every referenced member exists in the PLC type (a missing member often displays as a bad-quality value rather than an error).
- Alarm text and engineering units are correct on all instances.
- Layout holds for the longest descriptions and largest numeric values.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Hard-coded tag names in a master | The instance shows the wrong device's data | Use only parameterized references |
| Too many parameters | Instantiation errors | Bind to a structured tag with one parameter |
| Detached copies of masters | Divergent behavior and loss of central updates | Keep instances linked, forbid copy-and-edit |
| Changing PLC member names without HMI update | Broken bindings | Coordinated releases and automated checks |
| No quality indication | Operators trust stale data | Include a quality overlay in every symbol |
| Heavy scripting in each instance | Slow screens | Prefer declarative bindings |
| Faceplate used as the only place to see critical alarms | Missed events | Provide alarm summary/banner independent of faceplates |
| Hidden tabs still subscribed | Unnecessary load | Subscribe on visibility |

### Relationship to Alarm and Standards Practices

Alarm management guidance such as ANSI/ISA-18.2 (alarm systems for process industries) expects alarms to be actionable and consistently presented. A faceplate's alarm tab should show only that device's alarms, with limits, priorities, and shelving state. It should link to the plant-wide alarm summary instead of duplicating it. Display hierarchy under ISA-101 commonly places device faceplates at the detail level, beneath overview and area displays.

### Documentation Checklist for Each Library Object

- Purpose and intended device types
- Required PLC type and member list (the interface contract)
- Parameter table (name, type, example, required or optional)
- State-to-appearance mapping
- Security requirements per control
- Known limitations and platform versions tested
- Version and change history

**Conclusion**

Faceplates and reusable objects turn HMI development into a type-driven process. A PLC data structure defines the device, a single HMI master defines how it is displayed and controlled, and each instance only supplies a path. Quality depends on disciplined interface design (one structured tag per device), a safe command handshake, visible data quality, versioned library management, and systematic testing against a state matrix.

**Related Topics**

- ANSI/ISA-101.01 display hierarchy and navigation design
- Alarm management and alarm summary design (ANSI/ISA-18.2)
- UDT and AOI design for HMI integration
- HMI security, user groups, and audit trails
- Embedded trends and historian integration
- Bulk instantiation and automated HMI generation from device lists
- Template and library version control (source control for HMI projects)
- Responsive layout and multi-resolution HMI design
- Simulation and virtual commissioning of HMI/PLC logic
- OPC UA information modeling of device types