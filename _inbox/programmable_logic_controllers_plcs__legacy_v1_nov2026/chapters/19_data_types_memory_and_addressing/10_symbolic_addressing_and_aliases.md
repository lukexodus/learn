## Symbolic Addressing and Aliases


### Overview

**Symbolic addressing** means referring to PLC data by a meaningful name (a **symbol**) instead of by its absolute memory location. A symbol is a label bound to a data item, such as `Pump1_Start` bound to input `%IX0.3`, or `Tank1.Level_PV` bound to a location the compiler selects automatically.

An **alias** is an additional name that refers to the same underlying data item as another name or address. Aliases let the programmer give the same physical point or variable a different name, for example one name for the hardware point and another for its role in the logic, without duplicating the data.

Together, symbols and aliases form the naming layer between the program logic and the physical or logical memory of the controller.

**Key Points**

- A symbol is a name resolved to a memory location at compile time or download time. Names normally cost no extra scan time on most platforms, though behavior varies by vendor.
- Absolute addresses identify where data lives. Symbols identify what the data means.
- An alias is a second name for the same storage, not a copy. Reading or writing through either name affects the same data.
- Aliases decouple logic from hardware. Rewiring or reassigning an I/O point means editing one alias or mapping, not every reference.
- Syntax, supported features, and naming limits differ between vendors and software versions. Verify against the documentation for the target platform.

---

### Absolute Versus Symbolic Addressing

| Aspect | Absolute Addressing | Symbolic Addressing |
| --- | --- | --- |
| Identifier | Memory location (`%IX0.3`, `M10.1`, `N7:5`) | Name (`Start_PB`, `Pump1.Run`) |
| Meaning conveyed | None without documentation | Described by the name |
| Effect of moving data | References must be edited | Name stays valid; the binding changes |
| Documentation burden | Separate symbol and comment tables | Largely built into the code |
| Risk of conflicts | Overlap and reuse errors | Duplicate-name errors caught by the compiler |
| Raw communication | Simple, offset-based | May require exposed layout or symbolic drivers |

Both forms can coexist in one project, and many tools display either on demand.

---

### How Symbol Resolution Works

A symbol passes through several stages before it becomes a memory access.

```mermaid
flowchart LR
    A[Source: Pump1.Run] --> B[Compiler / symbol table lookup]
    B --> C[Resolved address or offset]
    C --> D[Machine code memory access]
    D --> E[Controller memory]
    B --> F[Symbol info stored for online monitoring and HMI access]
```

| Stage | Description |
| --- | --- |
| Editing | The programmer enters a name; the tool checks it against declared symbols |
| Compilation | The compiler replaces each symbol with its resolved location in generated code |
| Download | Code (and, depending on platform, symbol information) is transferred to the controller |
| Online monitoring | The tool uses symbol information to display names and values |
| External access | HMI, SCADA, or OPC UA clients may browse and read symbols by name if the controller exposes them |

On many platforms the symbol is resolved during compilation, so symbolic access in logic has no inherent runtime penalty. [Inference] On platforms that resolve symbols at runtime (for example for external symbolic reads), a small overhead may exist. Verify behavior for the target controller.

---

### Forms of Symbolic Addressing

#### Variable Declaration with Automatic Allocation

The compiler chooses the memory location.

```iecst
VAR_GLOBAL
    nProductCount : DINT;
    rTankLevel    : REAL;
    bAlarmActive  : BOOL;
END_VAR
```

The programmer never sees the address and cannot depend on it.

#### Symbol Bound to a Direct Address (`AT`)

IEC 61131-3 allows a symbol to be attached to an absolute address.

```iecst
VAR_GLOBAL
    bStartPB      AT %IX0.0 : BOOL;
    bStopPB       AT %IX0.1 : BOOL;
    bMotorContact AT %QX0.0 : BOOL;
    iTankLevelRaw AT %IW4   : INT;
END_VAR
```

The symbol is the name used in logic. The address remains the hardware or memory binding. Whether `AT` is allowed on a given variable class (for example, inside function blocks) depends on the implementation.

#### Symbol Tables and Tag Tables

Many platforms store the name-to-address mapping in a separate table.

| Column | Purpose |
| --- | --- |
| Symbol / Name | Name used in logic |
| Address | Absolute location |
| Data type | `BOOL`, `INT`, `REAL`, and so on |
| Comment / Description | Human-readable explanation |
| Scope or access flags | Visibility and external access |

Examples: S7-300/400 symbol tables, TIA Portal PLC tag tables, Mitsubishi comment and label lists, and legacy Allen-Bradley symbol databases. In such tables, the address is the primary reference and the name is a label.

#### Structured Symbols and Member Access

Names can be hierarchical. A dot separates a parent from its member.

```iecst
Pump1.bRunCmd
Fans[3].bFault
Line2.Conv3.eState
```

The hierarchy documents equipment structure directly in the name.

---

### Aliases

#### Concept

An alias maps one name to another name or to a physical address. It does not allocate new storage.



```
(svg_diagram) Alias Relationship
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" width="700" height="300" font-family="monospace" font-size="13">
<title>(svg_diagram) Alias Relationship</title>
<rect x="0" y="0" width="700" height="300" fill="#ffffff" stroke="#999999" />
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold">(svg_diagram) Alias Relationship</text>
<rect x="20" y="60" width="180" height="50" fill="#e8f0fe" stroke="#333333" />
<text x="110" y="90" text-anchor="middle">PB_Start (alias)</text>
<rect x="20" y="130" width="180" height="50" fill="#e8f0fe" stroke="#333333" />
<text x="110" y="160" text-anchor="middle">Line1_StartCmd (alias)</text>
<rect x="270" y="95" width="180" height="50" fill="#e8fee8" stroke="#333333" />
<text x="360" y="125" text-anchor="middle">Base: Local:3:I.Pt05</text>
<rect x="520" y="95" width="160" height="50" fill="#fff3e0" stroke="#333333" />
<text x="600" y="125" text-anchor="middle">Physical input bit</text>
<line x1="200" y1="85" x2="270" y2="110" stroke="#333333" stroke-width="2" />
<line x1="200" y1="155" x2="270" y2="130" stroke="#333333" stroke-width="2" />
<line x1="450" y1="120" x2="520" y2="120" stroke="#333333" stroke-width="2" />

<text x="20" y="225">Two names, one storage location.</text>

<text x="20" y="250">Changing the base binding redirects every alias without editing logic.</text>

<text x="20" y="275">Syntax and capability vary by platform and version.</text>

</svg>

#### Alias Tags in Logix-Style Platforms

In Rockwell Studio 5000 Logix Designer, an **alias tag** is a tag type whose value is the value of another tag (the base tag) or of a member or bit of another tag. It is commonly used to give friendly names to I/O module points.

| Item | Example |
| --- | --- |
| Base tag (I/O point) | `Local:3:I.Data.5` |
| Alias tag | `Start_PB` → `Local:3:I.Data.5` |
| Base tag (structure member) | `Pump1.Status.Running` |
| Alias to member | `Pump1_Running` → `Pump1.Status.Running` |

Properties of alias tags in this environment:

- No separate storage is allocated; the alias refers to the base tag.
- The alias must have a compatible type with its base. Aliasing a bit of a larger integer is permitted.
- Aliases can be chained in some versions (an alias of an alias). Verify the limits for the software version.
- Because an alias has no independent value, it cannot be given a different initial value than its base.
- Changing which hardware point an alias targets is a single edit in the tag database.

#### Alias Equivalents on Other Platforms

| Platform | Mechanism | Notes |
| --- | --- | --- |
| IEC 61131-3 | `AT` assignments, `VAR_EXTERNAL`, `REF_TO` / `REFERENCE TO` (Edition 3 and vendor extensions) | `REFERENCE TO` creates a reference to another variable; support varies |
| CODESYS / TwinCAT | `AT %I*` incomplete addresses mapped in the I/O configuration; `REFERENCE TO`; pointers | Mapping of I/O channels to variables is done in the device tree |
| Siemens TIA Portal | PLC tags bound to addresses; array and structure access via `ARRAY[*]`, `ANY`, `VARIANT`, slice access (for example `.%X3`) | There is no general alias tag type [Unverified for newest versions]; the same effect is obtained through tag tables and structured interfaces |
| Mitsubishi GX Works3 | Labels with device assignment (`D100`) and global/local labels | A label bound to a device acts as a symbolic name for it |
| Omron Sysmac Studio | Variables bound to I/O ports in the I/O map; `AT` specifications for specific addresses | Global variables assigned to device ports |
| Legacy platforms (SLC, S7-300) | Symbol table entries | The symbol is a label on an address; two symbols pointing to the same address are possible but may generate warnings |

Where no native alias type exists, the equivalent effect is usually achieved by mapping one hardware point to one well-named symbol and then using that symbol only through a defined interface (for example, a copy at the start of the scan).

#### Alias Versus Copy

| Property | Alias | Copy (`Dest := Source`) |
| --- | --- | --- |
| Storage | Shared | Separate |
| Update timing | Immediate, always identical | Only when the copy executes |
| Writes affect source | Yes | No |
| Scan-consistency | Reflects live value during the scan | Frozen at copy time |
| Typical use | Naming and hardware abstraction | Snapshots, isolation, scaling, conversion |

A copy can protect logic from mid-scan changes, whereas an alias exposes the live value at each read. Inputs read through process-image aliases still follow the process image rules of the platform.

#### Alias Versus Pointer or Reference

| Property | Alias | Pointer / Reference |
| --- | --- | --- |
| Binding time | Fixed at design time | Often assigned at runtime |
| Redirectable at runtime | No | Yes (pointer) |
| Safety checks | Compiler-enforced types | Pointers may bypass checks |
| Typical risk | Over-aliasing confuses readers | Invalid pointers cause faults |

Prefer aliases or named references over raw pointers when binding is static.

---

### Practical Example: Hardware Abstraction Using Aliases

**Example**

A packaging line uses a start pushbutton wired to a discrete input module. The logic is written once against role-based names, and the hardware binding is isolated in one place.

Logix-style alias definitions (shown as a table because alias tags are configured in the tag editor):

| Tag Name | Type | Base Tag | Description |
| --- | --- | --- | --- |
| `Local:3:I.Data.5` | Base (module I/O) | n/a | Slot 3 input channel 5 |
| `PB_Start` | Alias | `Local:3:I.Data.5` | Operator start pushbutton |
| `Local:4:O.Data.0` | Base (module I/O) | n/a | Slot 4 output channel 0 |
| `Motor1_Contactor` | Alias | `Local:4:O.Data.0` | Motor 1 contactor coil |

Logic in Structured Text, written against the alias names only:

```iecst
IF PB_Start AND NOT Fault_Active THEN
    Motor1_Run := TRUE;
END_IF

Motor1_Contactor := Motor1_Run;
```

IEC 61131-3 style equivalent with an `AT` binding:

```iecst
VAR_GLOBAL
    PB_Start         AT %IX0.5 : BOOL;
    Motor1_Contactor AT %QX0.0 : BOOL;
END_VAR

VAR_GLOBAL
    Motor1_Run   : BOOL;
    Fault_Active : BOOL;
END_VAR
```

**Output**

| Scenario | Action Required | Edits Needed in Logic |
| --- | --- | --- |
| Start button moved to another input channel | Re-point `PB_Start` to the new channel (or change the `AT` address / I/O mapping) | None |
| Module replaced by a different model | Update the base I/O tag mapping and aliases | None |
| Same button reused by a second routine | Reference `PB_Start` in the new routine | None |
| Button renamed for a new machine layout | Rename the symbol (many tools update references automatically) | None or automatic |

The logic remains stable while hardware changes are isolated to the binding layer. Specific tool behavior (such as automatic reference update on rename) varies by vendor and version.

---

### Layered Naming Architecture

A well-structured project separates names into layers, with aliases or symbol bindings connecting the layers.

```mermaid
flowchart TD
    A[Physical layer: terminals, channels, modules] --> B[Hardware symbols: I/O tags or AT-bound variables]
    B --> C[Alias / interface layer: role-based names]
    C --> D[Logic layer: equipment modules, function blocks, routines]
    D --> E[Exposure layer: HMI, SCADA, OPC UA tags]
```

| Layer | Naming Focus | Example |
| --- | --- | --- |
| Physical | Wiring and module location | `Rack0_Slot3_Ch5` |
| Hardware symbol | Direct point identity | `DI_Slot3_Ch5` |
| Role-based alias | Function in the process | `PB_Start`, `LS_Gate_Closed` |
| Logic | Equipment and state | `Conv3.Run`, `Conv3.eState` |
| Exposure | Operator-facing data | `HMI.Conv3.RunCmd` |

Each layer can change independently as long as the interface to the next layer stays the same.

---

### Scope and Visibility of Symbols

| Scope | Visibility | Alias Considerations |
| --- | --- | --- |
| Global / controller | All programs and tasks | Aliases to I/O are normally global so every program can use them |
| Program / local | One program or POU | Local aliases or references can simplify reusable code |
| Function block instance | One instance | Pass external signals in through inputs rather than aliasing global data inside the block |
| Temporary | One call | Not applicable to aliasing hardware |

**Best practice:** do not let reusable function blocks reference global names directly. Pass signals through `VAR_INPUT` and `VAR_OUTPUT`, and make the caller responsible for binding them to real points. This keeps blocks portable and testable.

```iecst
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    bStartCmd : BOOL;
    bStopCmd  : BOOL;
    bFeedback : BOOL;
END_VAR
VAR_OUTPUT
    bContactor : BOOL;
    bFault     : BOOL;
END_VAR
// ... logic uses only its own interface
END_FUNCTION_BLOCK
```

```iecst
// Caller binds the interface to real symbols
fbMotor1(
    bStartCmd  := PB_Start,
    bStopCmd   := PB_Stop,
    bFeedback  := Motor1_Aux,
    bContactor => Motor1_Contactor
);
```

---

### Symbolic Addressing for Communications

#### HMI and SCADA

Many HMI and SCADA tools import symbols from the controller project. Operators then bind screen objects to names such as `Tank1.Level_PV`. If the controller rearranges memory after a download, symbolic bindings remain valid, while absolute-offset bindings would break.

#### OPC UA and Symbolic Servers

Controllers with an OPC UA server expose symbols as nodes with names, data types, and access rights. Namespace, naming rules, and which variables are published depend on platform configuration.

#### Access Control

| Control | Purpose |
| --- | --- |
| External read/write flags | Limit which symbols clients may access |
| Read-only exposure | Protect setpoints and status values from external writes |
| Publish lists | Expose only chosen symbols |

Expose the minimum necessary data. Excess symbolic exposure increases the attack surface and the maintenance burden.

#### Interface Stability

Rename or restructure published symbols with care. External clients rely on names, so a rename is an interface change. Treat exposed symbols as a versioned contract. Aliases can help here: keep the old external name as an alias of the renamed internal tag during a transition, where the platform supports it.

---

### Naming Conventions for Symbols and Aliases

| Element | Guideline | Example |
| --- | --- | --- |
| Role-based I/O alias | Function first, then qualifier | `PB_Start`, `LS_Door_Open`, `PT_Tank1_Pressure` |
| Hardware symbol | Type, location | `DI_S3_C05`, `AO_S6_C00` |
| Equipment hierarchy | Area, line, unit, signal | `A1_L2_Conv3_Run` or `A1.L2.Conv3.Run` |
| Data-type prefix | Single letter or short code | `b`, `i`, `d`, `r`, `s`, `e`, `t` |
| Direction hints | `Cmd`, `Fb`, `Sts`, `SP`, `PV` | `Pump1.Cmd_Run`, `Pump1.Fb_Running` |
| Constants | Prefix or uppercase | `c_MaxLevel`, `MAX_LEVEL` |

Rules of thumb:

1. Describe function, not address. A name containing `X0_5` ties the logic to hardware that may change.
2. Use consistent abbreviations from a project dictionary.
3. Keep names within platform length limits and permitted-character rules, which vary.
4. Avoid names that differ only by case or by a single character.
5. Avoid reusing one alias for multiple unrelated purposes.
6. Include engineering units for analog values in the name or description where helpful (`Tank1_Level_m`).

---

### Documentation, Descriptions, and Cross-References

- Write a **description** for every symbol and alias. Many tools display it online and in printouts.
- Maintain an I/O list that ties physical terminals, hardware symbols, and role-based aliases together.
- Use cross-reference reports to find every read and write of a symbol or its aliases.
- Check for **unused** symbols and **multiple writers**. Two writers to one symbol, or to one symbol and its alias, is a frequent source of defects.
- Export symbol tables periodically and keep them under version control.

| Report | Use |
| --- | --- |
| Cross-reference | Locate all uses of a name or address |
| Unused symbols | Remove dead data |
| Address usage / memory map | Check overlaps and free ranges |
| Alias report | Confirm which names share storage |

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Writing to a symbol and its alias from different routines | Both writes target the same storage; the last write wins, producing hard-to-trace behavior | Enforce a single-writer rule; use cross-reference reports |
| Treating an alias as a copy | Unexpected change of the source value | Document alias relationships and review aliases of outputs |
| Aliasing an input and writing to it | Forcing a read-only point from logic; may be blocked or ignored | Keep inputs read-only in logic |
| Address-encoded names (`I0_3_Start`) | Misleading names after rewiring | Use function-based names |
| Duplicate symbols bound to the same address in legacy tables | Silent double use of one location | Run duplicate-address checks |
| Changing the base of an alias without checking dependents | Behavior changes in all logic using the alias | Review cross-references before editing |
| Excessive alias chains | Readability suffers; tracing is slow | Limit to one level where possible |
| Mismatched data types between alias and base | Compile errors or truncation | Match types explicitly or use conversion |
| Renaming exposed symbols without updating clients | HMI or SCADA bindings break | Version interfaces; update clients; keep transitional aliases if supported |
| Hard-coding hardware names in reusable blocks | Blocks cannot be reused on other machines | Pass signals through block interfaces |
| Ignoring process-image behavior | Alias reads of inputs may reflect the image rather than live hardware | Understand platform I/O update rules |

---

### Best Practices

**Design**

- Create a thin, well-named binding layer between hardware and logic.
- Use role-based aliases for all I/O used by logic. Keep hardware-position names only at the binding layer.
- Group related signals into user-defined types and expose them as structured symbols.
- Use the narrowest scope that fits the need.

**Maintenance**

- Treat the symbol table as part of the program and put it under version control.
- Review alias definitions during commissioning and after any hardware change.
- Re-run cross-references after bulk renames or re-mappings.
- Confirm on a test system that renamed or re-pointed symbols behave as expected.

**Safety and Reliability**

- Keep safety-related signals in clearly named and separately controlled symbol groups. Follow the vendor's rules for safety-rated tags and I/O.
- Document any case where an alias intentionally gives two names to a writable point.
- Validate values received through symbolic external writes before using them in control decisions.

**Conclusion**

Symbolic addressing replaces opaque memory locations with meaningful names, and aliases let one storage location carry more than one name without duplicating data. Together they separate what a signal means from where it physically resides, which improves readability, simplifies hardware changes, and supports reusable program structures. The main costs are the need for disciplined naming, careful control of who writes to each symbol, and awareness that implementation details such as alias types, binding syntax, and symbol exposure vary by platform and software version.

**Related Topics**

- IEC 61131-3 direct variable representation and the `AT` keyword
- Tag-based and address-based memory models
- I/O configuration, device trees, and I/O mapping
- Process image and I/O update timing
- User-defined types, structures, and arrays
- Function block interfaces: `VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT`
- References and pointers in IEC 61131-3 (`REFERENCE TO`, `POINTER TO`)
- Variable scope and `VAR_GLOBAL` / `VAR_EXTERNAL`
- OPC UA information modeling and symbol publishing
- Naming conventions and PLC coding standards
- Cross-reference and I/O list management
- Version control for PLC projects and symbol tables