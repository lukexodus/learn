## User Defined Types and Add On Instructions


### Overview

In Rockwell Automation's Logix 5000 platform (ControlLogix, CompactLogix, GuardLogix, Compact GuardLogix, and SoftLogix, programmed with Studio 5000 Logix Designer), two features support scalable, reusable code:

- **User-Defined Data Types (UDTs)** are custom structures that group related data (commands, status, configuration, recipes) into one named type.
- **Add-On Instructions (AOIs)** are custom instructions that bundle logic, parameters, and private state into a reusable, encapsulated block that behaves like a built-in instruction.

A UDT is a **data** abstraction and an AOI is a **behavior** abstraction. They are most powerful together: a device UDT holds the equipment data, and an AOI implements the control behavior for that device.

This reference covers:

- UDT anatomy, memory layout, design patterns, and change management
- AOI anatomy, parameters, routines, execution model, and instance behavior
- Complete worked examples (a scaling AOI and a UDT-based motor AOI)
- Documentation, revision control, signatures, and source protection
- Import/export, libraries, online monitoring, and troubleshooting
- Best practices, naming standards, and architecture guidance

> Behavior described here may vary by controller family, firmware revision, and Studio 5000 Logix Designer version. Version-sensitive items are flagged. The release notes and manuals for your exact revision remain the authority.

### Foundational Concepts

**Tag.** A named item in the controller's tag database. Logix controllers use symbolic, tag-based addressing, so the programmer names data and the controller allocates memory.

**Data type.** Defines the size and structure of a tag. Elementary types include BOOL, SINT, INT, DINT, and REAL. Structured types include predefined types (TIMER, COUNTER, STRING), User-Defined types, Add-On-Defined types, and Module-Defined types.

**Scope.** Tags are either controller-scope (visible to all programs and external clients) or program-scope (visible only inside one program). Add-On Instruction parameters and local tags live inside the AOI instance.

**Instance.** A tag created from a structured data type. A UDT instance holds the member values. An AOI instance (the backing tag) holds that AOI's parameters and local tags.

### Part A: User-Defined Data Types

#### Concept and Benefits

A UDT is a programmer-defined structure made of members. Each member has a name, a data type, a display style, and an optional description. Members may be elementary types, strings, arrays, predefined structures, or other UDTs.

Benefits:

- One tag represents a whole equipment item (`Pump01.Cmd.Start`, `Pump01.Sts.Running`).
- Changing the type definition updates every instance consistently.
- Arrays of UDTs let loops and indirect addressing process many identical devices.
- Structured data maps naturally onto HMI faceplates, AOI parameters, and produced/consumed tags.
- Related data is documented in one place.

```mermaid
flowchart TD
    M["UDT_Motor"] --> C["Cmd : UDT_Motor_Cmd"]
    M --> S["Sts : UDT_Motor_Sts"]
    M --> G["Cfg : UDT_Motor_Cfg"]
    C --> C1["Start BOOL"]
    C --> C2["Stop BOOL"]
    C --> C3["Reset BOOL"]
    C --> C4["Auto BOOL"]
    S --> S1["Running BOOL"]
    S --> S2["Faulted BOOL"]
    S --> S3["Starting BOOL"]
    S --> S4["FaultCode DINT"]
    S --> S5["RunTime_s DINT"]
    G --> G1["StartTimeout_ms DINT"]
    G --> G2["FeedbackTimeout_ms DINT"]
```

#### UDT Anatomy and Rules

| Item | Description |
| --- | --- |
| Name | Follows tag naming rules (letters, digits, underscores; starts with a letter or underscore; no consecutive or trailing underscores; up to 40 characters; not case-sensitive) |
| Description | Documentation shown in the editor and in tooltips |
| Members | Name, data type, style (radix), External Access, description |
| Member data types | Elementary types, STRING and custom string types, predefined structures, other UDTs, and Add-On-Defined types where the version and context allow |
| Array members | Typically one-dimensional within a UDT member. Tags of a UDT type may have up to three dimensions. |
| Nesting | UDTs may contain UDTs. A nesting depth limit applies (commonly cited as 8 levels) [Unverified: confirm for your version]. |
| Size | Displayed in the editor. It is always a multiple of 4 bytes. |
| External Access | Read/Write, Read Only, or None per member [version-dependent] |

Not every predefined or module-specific structure is permitted as a member in every context. The editor rejects unsupported choices.

#### Creating a UDT

1. In the Controller Organizer, expand **Assets > Data Types**.
2. Right-click **User-Defined** and choose **New Data Type**.
3. Enter the name and description.
4. Add members in the grid: name, data type, style, and description.
5. For an array member, enter the dimension in the data type field (for example `REAL[8]`).
6. Review the **Size** shown at the bottom of the editor.
7. Select **Apply** or **OK**.
8. Create tags of the new type in **Controller Tags** or **Program Tags**.

#### Memory Layout, Alignment, and Size

The controller allocates structure memory with alignment rules:

- BOOL members share a hidden host integer.
- INT members align to 2-byte offsets.
- DINT and REAL members align to 4-byte offsets.
- LINT and LREAL members generally align to 8-byte offsets [version- and controller-dependent].
- The total size is rounded up to a multiple of 4 bytes.

For members with alignment up to 4 bytes, the type size $S$ in bytes is:

$$S = 4\left\lceil \frac{E}{4} \right\rceil$$

where $E$ is the end offset of the last member, including any alignment padding inserted before it. An array of $n$ UDT elements occupies:

$$M = n \times S$$

**Example**

Consider the illustrative `UDT_Motor` from the diagram above, where $S_{Cmd}=4$, $S_{Sts}=12$, and $S_{Cfg}=8$ bytes:

- `Cmd` holds four BOOLs in one hidden host SINT, rounded to 4 bytes.
- `Sts` holds three BOOLs in a hidden SINT at offset 0, `FaultCode` at offset 4, and `RunTime_s` at offset 8, for 12 bytes.
- `Cfg` holds two DINTs, for 8 bytes.
- `UDT_Motor` is therefore $4 + 12 + 8 = 24$ bytes, and an array of 100 motors uses $100 \times 24 = 2400$ bytes.

These sizes are illustrative. The UDT editor shows the authoritative size for your version.

**Member order affects padding.** Place same-size members together and larger members first to reduce wasted space. The diagram compares two orderings of the same four members.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" role="img" aria-labelledby="udtorder">
<title id="udtorder">Member Ordering and Padding (svg_diagram)</title>
<rect width="700" height="300" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Member Ordering and Padding (svg_diagram)</text>
<text x="150" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Poor order: A, B, C, D</text>
<text x="510" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Better order: B, D, A, C</text>
<text x="40" y="88" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">Offset 0</text>
<text x="40" y="128" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">Offset 4</text>
<text x="40" y="168" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">Offset 8</text>
<text x="40" y="208" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">Offset 12</text>
<rect x="70" y="65" width="40" height="36" fill="#cfe8ff" stroke="#333333" />
<text x="90" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">A</text>
<rect x="110" y="65" width="120" height="36" fill="#dddddd" stroke="#333333" />
<text x="170" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">padding (3 B)</text>
<rect x="70" y="105" width="160" height="36" fill="#f3d1f5" stroke="#333333" />
<text x="150" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">B (DINT)</text>
<rect x="70" y="145" width="40" height="36" fill="#d8f5d0" stroke="#333333" />
<text x="90" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">C</text>
<rect x="110" y="145" width="120" height="36" fill="#dddddd" stroke="#333333" />
<text x="170" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">padding (3 B)</text>
<rect x="70" y="185" width="160" height="36" fill="#ffd6d6" stroke="#333333" />
<text x="150" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">D (REAL)</text>
<text x="40" y="248" font-family="Arial, sans-serif" font-size="12" fill="#111111">Total: 16 bytes (6 bytes padding)</text>
<text x="400" y="88" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">Offset 0</text>
<text x="400" y="128" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">Offset 4</text>
<text x="400" y="168" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">Offset 8</text>
<rect x="430" y="65" width="160" height="36" fill="#f3d1f5" stroke="#333333" />
<text x="510" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">B (DINT)</text>
<rect x="430" y="105" width="160" height="36" fill="#ffd6d6" stroke="#333333" />
<text x="510" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">D (REAL)</text>
<rect x="430" y="145" width="40" height="36" fill="#cfe8ff" stroke="#333333" />
<text x="450" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">A</text>
<rect x="470" y="145" width="40" height="36" fill="#d8f5d0" stroke="#333333" />
<text x="490" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">C</text>
<rect x="510" y="145" width="80" height="36" fill="#dddddd" stroke="#333333" />
<text x="550" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">padding (2 B)</text>
<text x="430" y="248" font-family="Arial, sans-serif" font-size="12" fill="#111111">Total: 12 bytes (2 bytes padding)</text>
<text x="350" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">A and C are SINT members, B is DINT, D is REAL. Layout is illustrative; confirm size in the UDT editor.</text>
</svg>

#### Hidden BOOL Host Members

When a UDT contains BOOL members, Studio 5000 creates hidden host members (names beginning with `ZZZZZZZZZZ`) to store the bits. Do not reference or edit these directly. In an L5X export they appear with `Hidden="true"`. Because the hidden host is part of the layout, inserting or removing BOOL members can change the size and offsets of other members.

#### UDT Design Patterns

**Cmd / Sts / Cfg separation.** Split device data by direction of authority:

| Group | Written by | Read by | Example members |
| --- | --- | --- | --- |
| Cmd | HMI, sequence logic | Device logic | `Start`, `Stop`, `Reset`, `Auto` |
| Sts | Device logic | HMI, sequence logic | `Running`, `Faulted`, `FaultCode` |
| Cfg | Engineer or recipe | Device logic | Timeouts, limits, scaling |

This separation clarifies data ownership, makes External Access settings easier to apply (for example, Read Only on Sts), and simplifies HMI binding.

**Device UDT.** One UDT per equipment class (motor, valve, drive, analog input, PID loop), with an array of instances per area.

**Recipe UDT.** A flat set of setpoints (REAL, DINT) and a STRING name, with an array of recipes and one "active recipe" instance.

**Interface UDT.** A fixed-layout structure exchanged with other controllers or systems over produced/consumed tags or MSG, with a heartbeat member and a version member.

**Spare members.** Reserved members (for example `Spare1` DINT) allow limited future expansion without changing the layout. Use them sparingly, because they consume memory and can obscure intent.

**Versioning.** When a layout change would break consumers, create a new type (`UDT_Motor_V2`) rather than silently altering a type shared across controllers or HMI projects.

#### Using UDTs in Logic

Member access uses dot notation, and arrays use subscripts:



```
Motors[3].Cmd.Start
Motors[Idx].Sts.Running
Recipes[ActiveIdx].Cfg.Setpoint
```

Structured Text loop over an array of UDT instances:



```
FOR Idx := 0 TO 9 DO
    IF Motors[Idx].Sts.Faulted = 1 THEN
        Motors[Idx].Cmd.Start := 0;
    END_IF;
END_FOR;
```

**Copying whole structures.** A MOV instruction operates on elementary values. Use COP (byte copy; the length is expressed in elements of the destination type) or CPS (a synchronous copy protected from interruption by higher-priority tasks):



```
COP(Recipes[ActiveIdx],ActiveRecipe,1);
CPS(Motors[2],Motor2_Snapshot,1);
```

Source and destination should be the same UDT. Copying between different layouts silently reinterprets bytes and is a common source of subtle bugs.

**Atomicity.** A single 32-bit element is read or written atomically. Structures and arrays are not. If a higher-priority task can change a structure while a lower-priority task reads it, use CPS or a buffering scheme to avoid mixed old and new data.

**Array bounds.** An out-of-range subscript at run time can trigger a major fault (commonly Type 4, Code 20) unless handled. Validate indices before use.

#### Changing UDTs Safely

A change to a UDT definition can affect every tag, routine, AOI, HMI binding, and produced/consumed link that uses it.

| Impact area | Consideration |
| --- | --- |
| Existing tag values | Layout changes may reorganize or reset values in instances. Back up values before changing. |
| Online edits | Many structural UDT edits are restricted online or require a re-download [version-dependent]. Plan changes offline. |
| Produced/consumed tags | Producer and consumer definitions must match in layout. Mismatches typically cause connection or data errors. |
| HMI/SCADA | Browsed tag paths may change. Re-browse and re-test displays after changes. |
| AOIs | Any AOI whose parameters use the UDT must be re-verified. |
| Source control | Export the UDT to L5X and diff it before and after the change. |

Practical process: export the current UDT, make the change offline, verify the project, compare sizes, update dependent HMI and controllers, then download during a maintenance window.

### Part B: Add-On Instructions

#### Concept

An **Add-On Instruction** is a custom instruction you author in Ladder Diagram, Function Block Diagram, or Structured Text. (Sequential Function Chart is not available for AOI logic.) It has:

- A defined interface of **parameters**
- Its own **local tags** that retain state between executions
- One or more **routines** (Logic, plus optional Prescan, Postscan, and EnableInFalse)
- Documentation (description, revision, help text)

Once defined, you call it from any routine like a built-in instruction, and each use has its own **instance** with independent data.

#### AOI Compared with Related Constructs

| Construct | Encapsulated state | Reusable logic | Typical purpose |
| --- | --- | --- | --- |
| UDT | Data only, no logic | n/a | Group related data |
| Add-On Instruction | Yes, per-instance local tags | Yes | Reusable device or function logic |
| Subroutine (JSR with parameters) | No, uses program-scope tags | Yes (within one program) | Splitting a program into routines |
| Program Parameters | Data exchange only | n/a | Sharing data between programs without controller scope |
| Add-On Profile (AOP) | n/a | n/a | Hardware module or device configuration profiles, **not** logic |

An Add-On Profile configures I/O or devices in the I/O Configuration tree. It is unrelated to an Add-On Instruction despite the similar name.

```mermaid
flowchart TD
    A["Need to organize code or data?"] --> B{"Reusable logic with its own private state?"}
    B -- Yes --> C["Add-On Instruction"]
    B -- No --> D{"Only grouping data?"}
    D -- Yes --> E["User-Defined Data Type"]
    D -- No --> F{"Splitting logic inside one program?"}
    F -- Yes --> G["Routine with JSR"]
    F -- No --> H{"Sharing data across programs?"}
    H -- Yes --> I["Program Parameters or controller-scope tags"]
    H -- No --> J["Reevaluate requirement"]
```

#### AOI Anatomy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 370" width="720" height="370" role="img" aria-labelledby="aoianatomy">
<title id="aoianatomy">Add-On Instruction Anatomy (svg_diagram)</title>
<rect width="720" height="370" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Add-On Instruction Anatomy (svg_diagram)</text>
<rect x="20" y="110" width="170" height="70" fill="#cfe8ff" stroke="#333333" />
<text x="105" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Input parameters</text>
<text x="105" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">copied in (by value)</text>
<text x="105" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">read-only in logic</text>
<line x1="190" y1="145" x2="238" y2="145" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="240" y="50" width="240" height="240" fill="#f5f5f5" stroke="#333333" stroke-width="2" />
<text x="360" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">AOI instance (backing tag)</text>
<rect x="255" y="85" width="210" height="42" fill="#ffe9b8" stroke="#333333" />
<text x="360" y="103" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Logic routine</text>
<text x="360" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">runs when EnableIn is true</text>
<rect x="255" y="135" width="210" height="42" fill="#ffe9b8" stroke="#333333" />
<text x="360" y="153" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Prescan / Postscan</text>
<text x="360" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">optional one-time routines</text>
<rect x="255" y="185" width="210" height="42" fill="#ffe9b8" stroke="#333333" />
<text x="360" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">EnableInFalse routine</text>
<text x="360" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">runs when rung-in is false (ladder)</text>
<rect x="255" y="235" width="210" height="44" fill="#d8f5d0" stroke="#333333" />
<text x="360" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Local tags</text>
<text x="360" y="269" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">retained per instance between scans</text>
<line x1="480" y1="145" x2="528" y2="145" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="530" y="110" width="170" height="70" fill="#f3d1f5" stroke="#333333" />
<text x="615" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Output parameters</text>
<text x="615" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">written by logic</text>
<text x="615" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">copied out after execution</text>
<line x1="340" y1="322" x2="340" y2="292" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="380" y1="292" x2="380" y2="322" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="245" y="324" width="230" height="36" fill="#ffd6d6" stroke="#333333" />
<text x="360" y="341" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">InOut parameters</text>
<text x="360" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">by reference to the caller's tag</text>
</svg>

**Encapsulation rule.** AOI logic can reference only its own parameters and local tags. It cannot directly address controller-scope or program-scope tags. Data must pass in and out through parameters, which makes AOIs portable and predictable.

#### AOI Definition Properties

| Property | Purpose |
| --- | --- |
| Name | Becomes the instruction mnemonic and the Add-On-Defined data type name |
| Description / Extended Description | Shown in instruction help and tooltips |
| Type | Language of the Logic routine: Ladder Diagram, Function Block Diagram, or Structured Text |
| Class | Standard or Safety (Safety applies to GuardLogix and similar controllers) |
| Revision / Revision Note | Version identity (major.minor) and change description |
| Vendor | Author or company |
| Created / Edited | Timestamps maintained by the software |
| Parameters | The interface (see the next section) |
| Local Tags | Private instance data |
| Routines | Logic, Prescan, Postscan, EnableInFalse |
| Signature / Source Protection | Integrity and IP protection options [version-dependent] |

#### Parameters

Every AOI has the built-in parameters **EnableIn** (Input) and **EnableOut** (Output). You add three kinds of user parameters:

| Usage | Passing | Writable by AOI logic | Notes |
| --- | --- | --- | --- |
| Input | By value, copied into the instance at execution | No | Can be a tag or a literal value. Read-only inside the logic. |
| Output | By value, copied back to the caller's tag after logic completes | Yes | Logic writes the instance member, and the caller's tag updates after execution. |
| InOut | By reference | Yes | Logic reads and writes the caller's tag directly. Always required and visible. The argument must be a tag of the exact data type. |

Additional parameter properties:

- **Required** means the argument must be supplied in the call. A parameter that is not Required can still be accessed through the instance tag (`MyInst.Parameter`).
- **Visible** controls whether the parameter appears on the instruction in the calling routine.
- **Default** is the initial value of the parameter in each new instance.
- **External Access** and **Constant** can restrict what external clients and logic may write [version-dependent].
- **Style** controls the display radix and **Description** supports instruction help.

**Key design rules for parameters:**

- Use Input and Output for scalar values (BOOL, DINT, REAL).
- Use InOut for large structures and arrays. By-reference passing avoids the copy cost of by-value parameters and lets the AOI update the caller's data in place. Array parameters are typically passed as InOut [version-dependent].
- A published limit on the number of parameters exists. Consult the AOI programming manual for your version [Unverified: exact limits].

#### Routines and Execution Model

| Routine | When it executes |
| --- | --- |
| Logic | Each time the instruction is scanned with EnableIn true |
| Prescan | Once during prescan, when the controller transitions from Program to Run mode (and in related prescan situations), if enabled in the definition |
| Postscan | When the instruction is postscanned, for example when a parent SFC step or routine is deactivated, if enabled in the definition [verify triggers for your version] |
| EnableInFalse | Each time the instruction is scanned with EnableIn false in a ladder call, if enabled in the definition |

```mermaid
flowchart TD
    P["Controller changes to Run mode"] --> PS["Prescan routine executes once, if enabled"]
    PS --> S["Normal scanning begins"]
    S --> Q{"Instruction scanned. EnableIn true?"}
    Q -- Yes --> I["Copy Input arguments into instance"]
    I --> L["Execute Logic routine"]
    L --> O["Copy Output parameters to caller tags"]
    O --> E["EnableOut set true unless logic changes it"]
    Q -- No --> F["Execute EnableInFalse routine, if enabled"]
    F --> G["EnableOut false"]
```

Important behaviors:

- When the instruction is **not scanned at all** (for example, its routine is not called, its program is inhibited, or a JMP skips it), none of its routines run and its outputs hold their last values. Use EnableInFalse for rung-false handling, and design for the not-scanned case separately.
- In Structured Text and Function Block calls, the instruction runs whenever the statement or block executes, and EnableInFalse is a ladder-specific concept [verify for your version].
- Inside Prescan, design logic to touch only local tags and Output members. Access to InOut parameters during prescan may be restricted or undefined [Unverified: version-dependent].
- Reading an Output parameter within the AOI logic returns the instance's current value, which is useful for seal-in logic.

#### Local Tags and State

Local tags belong to each instance and **retain their values between scans**, so timers, counters, one-shot bits, latches, and filter history all work as they do in program-scope logic. Each instance has its own independent copy, so two instances of one AOI never interfere.

Because each instance holds its own timers and state, AOIs are the standard solution for repeated devices (motors, valves, PID wrappers) that need memory.

#### Creating an AOI

1. In the Controller Organizer, expand **Assets > Add-On Instructions**.
2. Right-click and choose **New Add-On Instruction**.
3. Enter the name, description, language type, revision, and vendor.
4. On the **Parameters** tab, add parameters and set Usage, Data Type, Required, Visible, Default, and Description.
5. On the **Local Tags** tab, add private data (timers, latches, intermediates).
6. Open the **Logic** routine and write the code. Optionally enable and write Prescan, Postscan, and EnableInFalse routines.
7. Fill in **Help** documentation (description and extended description).
8. Verify the definition, then add an instance by using the AOI in a routine and creating the backing tag.
9. Test with a known set of conditions and review the instance behavior online.

#### Calling an AOI

**Ladder Diagram (neutral text, illustrative).** Arguments appear in the order the parameters are defined, limited to visible parameters. Verify the exact order in your project:



```
AOI_MotorCtl(Mtr01_Inst,Motors[1],Mtr01_Permissive,Mtr01_EStopOK,Mtr01_Feedback,Mtr01_Contactor);
```

**Structured Text:**



```
AOI_MotorCtl(Mtr01_Inst, Motors[1], Mtr01_Permissive, Mtr01_EStopOK, Mtr01_Feedback, Mtr01_Contactor);
```

The first argument is the instance (backing) tag, and the remaining arguments follow the visible parameters. A non-required or hidden parameter is reached through the instance tag, for example `Mtr01_Inst.Gain := 2.5;`.

**Arrays of instances.** An array of backing tags allows indexed calls in loops, but each executed instance adds scan time, so measure the cost.

#### Worked Example 1: Linear Scaling AOI

Goal: convert a raw analog value into engineering units with fault detection for an invalid range.

The scaling relationship is:

$$y = y_{min} + \frac{(x - x_{min})(y_{max} - y_{min})}{x_{max} - x_{min}}$$

where $x$ is the raw value, $x_{min}$ and $x_{max}$ are the raw range, and $y_{min}$ and $y_{max}$ are the engineering range.

**Definition: `AOI_ScaleLin` (Structured Text)**

| Name | Usage | Data Type | Required | Visible | Default |
| --- | --- | --- | --- | --- | --- |
| Raw | Input | REAL | Yes | Yes | 0.0 |
| RawMin | Input | REAL | Yes | Yes | 4.0 |
| RawMax | Input | REAL | Yes | Yes | 20.0 |
| EngMin | Input | REAL | Yes | Yes | 0.0 |
| EngMax | Input | REAL | Yes | Yes | 100.0 |
| Clamp | Input | BOOL | Yes | Yes | 1 |
| Eng | Output | REAL | Yes | Yes | 0.0 |
| Fault | Output | BOOL | Yes | Yes | 0 |
| x | Local | REAL | n/a | n/a | 0.0 |
| Span | Local | REAL | n/a | n/a | 0.0 |

**Logic routine:**



```
Span := RawMax - RawMin;

IF Span = 0.0 THEN
    Eng   := EngMin;
    Fault := 1;
ELSE
    x := Raw;
    IF Clamp = 1 THEN
        // Assumes RawMin < RawMax
        IF x < RawMin THEN x := RawMin; END_IF;
        IF x > RawMax THEN x := RawMax; END_IF;
    END_IF;
    Eng   := EngMin + (x - RawMin) * (EngMax - EngMin) / Span;
    Fault := 0;
END_IF;
```

**Call:**



```
AOI_ScaleLin(Tank1_Scale, Tank1_mA, 4.0, 20.0, 0.0, 100.0, 1, Tank1_Level_psi, Tank1_ScaleFault);
```

**Output**

For a 4 to 20 mA signal scaled to 0 to 100 psi:

- `Raw = 12.0` gives $y = 0 + \frac{(12-4)(100-0)}{20-4} = 50.0$ psi.
- `Raw = 4.0` gives 0.0 psi, and `Raw = 20.0` gives 100.0 psi.
- `Raw = 2.0` with `Clamp = 1` gives 0.0 psi (clamped). With `Clamp = 0` it gives a negative extrapolated value.
- `RawMax = RawMin` sets `Fault = 1` and `Eng = EngMin`.

#### Worked Example 2: Motor Control AOI with a UDT Interface

Goal: one AOI controls any motor. All device data lives in a `UDT_Motor` instance passed as an InOut parameter. The AOI owns only transient logic state.

**UDT definitions (illustrative):**



```
UDT_Motor_Cmd
    Start    BOOL
    Stop     BOOL
    Reset    BOOL
    Auto     BOOL

UDT_Motor_Sts
    Running   BOOL
    Faulted   BOOL
    Starting  BOOL
    FaultCode DINT
    RunTime_s DINT

UDT_Motor_Cfg
    StartTimeout_ms    DINT
    FeedbackTimeout_ms DINT

UDT_Motor
    Cmd  UDT_Motor_Cmd
    Sts  UDT_Motor_Sts
    Cfg  UDT_Motor_Cfg
```

**AOI definition: `AOI_MotorCtl` (Ladder Diagram)**

| Name | Usage | Data Type | Required | Visible | Notes |
| --- | --- | --- | --- | --- | --- |
| Motor | InOut | UDT_Motor | Yes | Yes | Device data, shared with HMI |
| Permissive | Input | BOOL | Yes | Yes | Process permissive |
| EStop_OK | Input | BOOL | Yes | Yes | Healthy emergency-stop circuit |
| Feedback_Run | Input | BOOL | Yes | Yes | Auxiliary contact or drive running |
| RunCmd | Output | BOOL | Yes | Yes | Drives the contactor |
| FbkTmr | Local | TIMER | n/a | n/a | Feedback timeout |

**Logic routine (neutral text, illustrative):**



```
// Rung 0: Load feedback timeout preset from configuration
MOV(Motor.Cfg.FeedbackTimeout_ms,FbkTmr.PRE);

// Rung 1: Run command with seal-in and interlocks
[XIC(Motor.Cmd.Start),XIC(RunCmd)]XIO(Motor.Cmd.Stop)XIO(Motor.Sts.Faulted)XIC(Permissive)XIC(EStop_OK)OTE(RunCmd);

// Rung 2: Time the absence of feedback while commanded to run
XIC(RunCmd)XIO(Feedback_Run)TON(FbkTmr,?,?);

// Rung 3: Latch fault on feedback timeout
XIC(FbkTmr.DN)[OTL(Motor.Sts.Faulted),MOV(1,Motor.Sts.FaultCode)];

// Rung 4: Fault reset
XIC(Motor.Cmd.Reset)XIO(FbkTmr.DN)[OTU(Motor.Sts.Faulted),MOV(0,Motor.Sts.FaultCode)];

// Rung 5: Running status
XIC(RunCmd)XIC(Feedback_Run)OTE(Motor.Sts.Running);

// Rung 6: Starting status
XIC(RunCmd)XIO(Feedback_Run)OTE(Motor.Sts.Starting);
```

**EnableInFalse routine (illustrative):**



```
OTU(RunCmd)OTU(Motor.Sts.Running)OTU(Motor.Sts.Starting)RES(FbkTmr);
```

**Prescan routine (illustrative, limited to Output and Local members):**



```
OTU(RunCmd)RES(FbkTmr);
```

**Declare and call:**



```
Tag: Motors        Data Type: UDT_Motor       Dimensions: 10
Tag: Mtr01_Inst    Data Type: AOI_MotorCtl

AOI_MotorCtl(Mtr01_Inst,Motors[1],Mtr01_Permissive,Mtr01_EStopOK,Mtr01_Feedback,Mtr01_Contactor);
```

**Output**

| Scenario | Expected result |
| --- | --- |
| Start pressed, permissive and e-stop healthy | `RunCmd` turns on, `Starting` is true until feedback arrives |
| Feedback arrives before the timeout | `Running` true, `Starting` false |
| No feedback within `FeedbackTimeout_ms` | `Faulted` latches, `FaultCode = 1`, `RunCmd` drops |
| Reset while fault condition is cleared | `Faulted` clears, `FaultCode = 0` |
| Rung-in false | EnableInFalse routine clears outputs and resets the timer |
| Stop pressed | `RunCmd` drops, the seal-in is broken |

Because `RunCmd` is an Output parameter, the contactor tag is updated when the instruction finishes executing, not mid-logic.

#### Documentation, Revision, Signature, and Protection

**Instruction help.** The Description and Extended Description of the AOI and of each parameter appear in the instruction browser and tooltips. Treat them as the AOI's user manual: document units, ranges, timing assumptions, and failure behavior.

**Revision.** Use a consistent major.minor scheme and record the reason for each change in the Revision Note.

**Signature and sealing.** Studio 5000 can generate an AOI signature, a checksum-style identifier that changes when the definition's logic or interface changes. A signed or sealed AOI is used to prove the definition has not been altered. [Version-dependent: availability and exact behavior vary.]

**Source protection.** AOI logic can be protected with a password so that users can call it but not view or edit the internals. Protect distributed libraries that contain intellectual property, and keep the password and an unprotected master copy in a secure location.

**Safety-class AOIs.** On GuardLogix and Compact GuardLogix, Safety-class AOIs can be used in safety tasks, but they have stricter rules (a restricted instruction set, signature requirements, and revalidation after changes). Follow the safety manual and your site's validation procedure. Changing a Safety AOI generally affects the safety signature of the project.

#### Import, Export, and Libraries

- **Export** an AOI (right-click > Export Add-On Instruction) to an L5X file. Referenced data types, such as UDTs used in parameters, are typically included or flagged as dependencies [verify the export options for your version].
- **Import** an AOI into another project using **Import Add-On Instruction**. When a definition with the same name already exists, the import dialog presents options for resolving conflicts. Review the revision and signature before overwriting.
- **Libraries.** Organizations maintain AOI libraries under version control. Rockwell also publishes prebuilt content such as the Library of Process Objects, and tools such as Studio 5000 Application Code Manager can generate code from library objects [verify current product names and availability].

Abbreviated, illustrative L5X for the parameter section of an AOI definition (attributes vary by schema revision):

```xml
<AddOnInstructionDefinition Name="AOI_ScaleLin" Class="Standard" Revision="1.0"
    ExecutePrescan="false" ExecutePostscan="false" ExecuteEnableInFalse="false">
  <Parameters>
    <Parameter Name="Raw" TagType="Base" DataType="REAL" Usage="Input"
        Radix="Float" Required="true" Visible="true" ExternalAccess="Read/Write"/>
    <Parameter Name="Eng" TagType="Base" DataType="REAL" Usage="Output"
        Radix="Float" Required="true" Visible="true" ExternalAccess="Read Only"/>
  </Parameters>
</AddOnInstructionDefinition>
```

#### Online Monitoring and Editing

- **Data Context.** When monitoring an AOI definition online, a context selector chooses which instance's live values to display. This is the main tool for debugging a specific instance.
- **Cross Reference.** Shows where the AOI is used and which tags it touches.
- **Online edits.** Logic edits to AOI routines are possible in many versions through the pending-edit workflow, but changes to the interface (parameters, local tags), to referenced UDTs, and to signed or protected definitions are restricted [version-dependent]. Interface changes are best made offline.
- **Re-download effects.** Changing an AOI's interface can reset local tag values in existing instances. Plan for the effect on timers, counters, and latches.

#### Performance and Memory

- Every executed instance adds scan time. Input and Output parameters of structured type are copied, so prefer InOut for large structures.
- Each instance has its own copy of local tags and parameter storage, so many instances of a large AOI can consume significant controller memory. Use the instance data type size and the controller memory tools to estimate the total.
- An AOI that runs only occasionally (for example, a recipe loader) can be scheduled in a lower-priority or event task.
- Benchmark critical AOIs in the target controller [Unverified: relative performance differs by controller family and firmware].

### Part C: Using UDTs and AOIs Together

A common architecture pairs a **device UDT** with an **AOI**:

```mermaid
flowchart LR
    HMI["HMI faceplate"] <--> UDT["Device UDT instance: Cmd / Sts / Cfg"]
    SEQ["Sequence logic"] --> UDT
    UDT <--> AOI["AOI instance (InOut parameter)"]
    IO["Physical I/O via alias tags"] --> AOI
    AOI --> IO2["Output alias tags"]
```

**Pattern:**

1. Define `UDT_Device` with Cmd, Sts, and Cfg groups.
2. Create an array of `UDT_Device` per area.
3. Define an AOI with the UDT as an InOut parameter and scalar I/O Inputs and Outputs.
4. Call the AOI once per device, indexed into the array.
5. Bind HMI faceplates to the UDT instances.

**Advantages:** compact call interface, one source of truth for device data, easy HMI integration, and simple scaling to many devices.

**Trade-offs:**

- The AOI becomes coupled to the UDT definition. Changing the UDT requires AOI re-verification and testing.
- InOut writes are immediate, so any logic or HMI writing the same members can race with the AOI.
- AOI-defined and UDT-defined types used with produced/consumed tags or across controllers need layout verification [verify support for your version].

### Naming Conventions

| Element | Convention (organizational, not enforced) | Example |
| --- | --- | --- |
| UDT | Prefix or suffix identifying type class | `UDT_Motor`, `Motor_T` |
| UDT sub-structures | Role in the name | `UDT_Motor_Cmd` |
| AOI | Prefix identifying instruction class | `AOI_MotorCtl`, `AOI_ScaleLin` |
| AOI instance tag | Device name plus suffix | `Mtr01_Inst` |
| Parameters | Short, meaningful, with units where useful | `Feedback_Run`, `Timeout_ms` |
| Versions | Suffix on breaking changes | `UDT_Motor_V2` |

Names are limited to 40 characters and are not case-sensitive.

### Best Practices

1. Group data by authority: Cmd, Sts, and Cfg.
2. Order UDT members to minimize padding, and check the displayed size.
3. Keep UDTs stable. Version them when a change would break existing consumers.
4. Pass large structures to AOIs as InOut. Pass scalars as Input and Output.
5. Keep AOIs small, single-purpose, and deterministic. Avoid hidden dependencies.
6. Remember encapsulation: pass every external value in through a parameter.
7. Document every parameter with units, ranges, and behavior.
8. Provide safe states in EnableInFalse and Prescan routines, and test the not-scanned case.
9. Set External Access to Read Only on Sts members and Output parameters to protect them from unintended HMI writes.
10. Use Required to enforce correct wiring of critical parameters.
11. Do not write the same UDT member from both AOI logic and other routines unless intentional.
12. Maintain AOI and UDT libraries in version control as L5X, and keep a test project for regression testing.
13. Increment the revision and write a revision note for every released change.
14. Validate array indices before using them with UDT arrays or AOI instance arrays.
15. Test each AOI in isolation: normal operation, boundaries, fault, reset, rung-false, and first-scan behavior.

### Common Faults and Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Verify error: required parameter missing | A Required parameter has no argument | Supply the argument or clear Required |
| "Cannot write to Input parameter" | Input parameters are read-only inside AOI logic | Copy to a Local tag, or change the Usage to InOut or Output |
| AOI cannot see a controller tag | Encapsulation: logic only sees parameters and locals | Pass the value through a parameter |
| Outputs frozen after a condition changes | The instruction is not being scanned (routine skipped, program inhibited) | Ensure the call is scanned, and use EnableInFalse for rung-false behavior |
| Timer inside AOI does not time | The Logic routine is not executing every scan, or the timer rung is false | Check EnableIn and scan state, and monitor with the correct data context |
| Unexpected first-scan behavior | Prescan not enabled, or Default values differ from expectation | Review Prescan and parameter defaults |
| Values reset after a UDT or AOI edit | Layout or interface change on download | Back up values, plan edits, and re-apply configuration |
| UDT edit rejected online | Structural edit restricted while online | Edit offline and download |
| Consumed or MSG data is garbled | UDT layouts differ between controllers | Compare L5X definitions and sizes, and align both ends |
| HMI cannot find a tag after a change | UDT member or tag was renamed or moved | Re-browse tags and update bindings |
| Major fault, array subscript | Index out of range with a UDT or AOI array | Validate indices, and use the fault handler for diagnostics |
| Import overwrites an AOI unexpectedly | Conflict resolution option chosen without review | Compare revision and signature before importing |

### Key Points

**Key Points**

- A UDT is a custom data structure. An AOI is custom reusable logic with private state.
- UDT size is always a multiple of 4 bytes, and member order affects padding.
- BOOL members use hidden host members and should never be referenced directly.
- Copy whole structures with COP or CPS, not MOV, and keep source and destination layouts identical.
- AOI parameters are Input (by value, read-only), Output (copied out), or InOut (by reference).
- AOI logic can access only its own parameters and local tags.
- AOI routines are Logic, Prescan, Postscan, and EnableInFalse. When an instruction is not scanned at all, none of them run.
- Local tags are retained per instance, which makes AOIs ideal for devices with timers and latches.
- Pairing a device UDT with an AOI that takes it as an InOut parameter is a standard scalable architecture.
- Interface and layout changes ripple through logic, HMIs, and other controllers, so plan, version, and test them.

**Conclusion**

User-Defined Data Types and Add-On Instructions are the core tools for building maintainable, scalable Logix 5000 projects. UDTs give equipment data a consistent, documented structure. AOIs wrap behavior and state into tested, reusable instructions with clear interfaces. Combined with disciplined naming, version control, documentation, and change management, they cut engineering time, reduce errors, and make programs easier to troubleshoot and extend. Verify version-dependent behavior in the documentation for your controller and software revision before standardizing on a design.

**Related Topics**

- Tag Database, scope, and data type fundamentals
- Program Parameters and cross-program data exchange
- Produced/consumed tags and EtherNet/IP connections
- Function Block Diagram and Structured Text authoring inside AOIs
- Safety-class Add-On Instructions and GuardLogix signatures
- Library of Process Objects and Application Code Manager workflows
- FactoryTalk View faceplates and global objects bound to UDTs and AOIs
- L5X generation, diffing, and Git-based version control
- Online edit workflows and change management
- Major and minor fault handling for array and instruction faults
- PackML and ISA-88 state model UDTs
- Add-On Profiles for device and module configuration