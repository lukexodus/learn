## Add-On Instructions


### Overview

An **Add-On Instruction (AOI)** is a user-defined, reusable instruction in Rockwell Automation's **Logix 5000** platform (ControlLogix, CompactLogix, GuardLogix, Compact GuardLogix, and emulated controllers). An AOI encapsulates logic, a defined parameter interface, and private local data into a single object that behaves like a native instruction: it is dropped into a ladder rung, an FBD sheet, an ST statement, or an SFC action, and each use is an independent **instance** with its own data.

AOIs are created and maintained in **Studio 5000 Logix Designer** (formerly RSLogix 5000). Availability, limits, and edit behavior vary by controller family, firmware revision, and software version. Verify details in the Logix 5000 Controllers Add-On Instructions Programming Manual and the Product Compatibility and Download Center (PCDC).

**Key Points**

- An AOI has a **defined interface** (Input, Output, and InOut parameters), **local tags**, and one or more **logic routines**.
- Every instance of an AOI owns a separate block of instance data, typically a structure of the AOI's parameters and local tags.
- AOIs standardize equipment behavior (motors, valves, PID wrappers, analog scaling) and reduce duplicated logic.
- AOIs can be **exported and imported** (`.L5X`), **signed** for change detection, and **source protected**.
- AOIs are project-level objects, so a change to the definition affects every instance in the controller.

### Positioning Among Reuse Mechanisms

| Mechanism | Scope of Reuse | Data Ownership | Typical Use |
| --- | --- | --- | --- |
| **Subroutine (`JSR`)** | Within one program | Uses the program's or controller's tags | Splitting a program into steps |
| **Subroutine with parameters** | Within one program | Passed by value or reference | Small helper logic |
| **Program copy (template)** | Whole equipment section | Program-scoped tags per copy | Identical stations or lines |
| **UDT** | Data only | Structure definition | Grouping related data |
| **Add-On Instruction** | Whole controller and exportable | Instance data per call | Equipment and function blocks |
| **Library / Application Code Manager** | Across projects | Managed objects | Enterprise standards [Unverified: naming and capabilities vary by release] |

### AOI Architecture

```mermaid
flowchart TD
    AOI["Add-On Instruction Definition"]
    AOI --> PARAM["Parameters"]
    AOI --> LOCAL["Local Tags"]
    AOI --> ROUT["Routines"]
    AOI --> META["Metadata"]
    PARAM --> IN["Input"]
    PARAM --> OUT["Output"]
    PARAM --> INOUT["InOut"]
    ROUT --> LOGIC["Logic (required)"]
    ROUT --> PRE["Prescan (optional)"]
    ROUT --> EIF["EnableInFalse (optional)"]
    META --> REV["Revision, vendor, description"]
    META --> SIG["Signature"]
    META --> PROT["Source protection"]
    INST["Instance tag: Motor01 (AOI data type)"] -->|"calls"| AOI
```

| Component | Description |
| --- | --- |
| **Parameters** | The public interface: Input, Output, and InOut |
| **Local tags** | Private data retained between executions, invisible to the caller unless configured otherwise |
| **Logic routine** | The main implementation, in Ladder, FBD, ST, or SFC |
| **Prescan routine** | Optional; runs during controller prescan (mode change to Run) to initialize state |
| **EnableInFalse routine** | Optional; runs when the instruction is called with its enable condition false (rung-in false in ladder) |
| **Instance tag** | A tag whose data type is the AOI itself; holds all parameters and local data for one use |
| **Revision information** | Revision number, revision note, vendor, and edited date |

### Parameters

| Usage | Passing Method | Caller Requirement | Typical Content |
| --- | --- | --- | --- |
| **Input** | By value (copied in) | Optional to wire; can be a literal or a tag | Commands, setpoints, permissives |
| **Output** | By value (copied out) | Optional to wire | Status, results, done bits |
| **InOut** | By reference | **Required**; must be a tag of the exact data type | Large structures, arrays, shared data |

Parameter attributes include:

| Attribute | Description |
| --- | --- |
| **Name and data type** | Atomic types, arrays, UDTs, and other AOI types depending on version limits |
| **Required** | If set, the caller must supply the parameter (InOut is always required) |
| **Visible** | Determines whether the parameter is displayed on the instruction in ladder |
| **Constant** | Marks the parameter as read-only within logic |
| **External Access** | Read/Write, Read Only, or None for external clients |
| **Default value** | Initial value in new instances |
| **Description** | Documentation displayed with the instruction |

**Design guidance**

- Pass large structures and arrays as **InOut** to avoid copying overhead.
- Keep the interface small and stable; adding or removing parameters changes every instance.
- The first parameter of a ladder AOI is the instance tag, and the **EnableIn** and **EnableOut** parameters are created automatically by the system.

### Local Tags

| Property | Behavior |
| --- | --- |
| Storage | Part of the instance data; consumes controller memory for each instance |
| Persistence | Values are retained between scans |
| Scope | Accessible only inside the AOI logic (unless exposed via External Access settings) |
| Types | Atomic, arrays, UDTs, and other AOIs (nested) within limits |
| Typical uses | One-shot storage, timers, state variables, internal counters, previous-scan values |

Because each instance has its own local data, **timers and counters used inside an AOI are independent per instance**.

### Execution Model

```mermaid
flowchart TD
    A["Caller executes AOI instruction"] --> B{"EnableIn true?"}
    B -->|"Yes"| C["Copy Input parameters into instance data"]
    C --> D["Execute Logic routine"]
    D --> E["Copy Output parameters from instance data"]
    E --> F["EnableOut set true"]
    B -->|"No"| G["Execute EnableInFalse routine if defined"]
    G --> H["EnableOut set false"]
    I["Controller enters Run: prescan"] --> J["Execute Prescan routine for each instance"]
```

| Event | Behavior |
| --- | --- |
| **Prescan** | Occurs once when the controller transitions from Program to Run mode (and at power-up in Run); the Prescan routine initializes instance data |
| **Normal execution** | Logic routine runs each time the AOI is called with EnableIn true |
| **EnableInFalse** | If defined, runs when EnableIn is false; used for resetting outputs or bits |
| **Not called** | If the AOI call is skipped (for example, inside a `JMP` or an unscheduled program), no routine executes and outputs hold their last values |

Execution details (for example, when Output values are copied) can vary between ladder, FBD, and ST usage and between firmware versions; consult the AOI programming manual.

### Creating an AOI in Logix Designer

1. In the Controller Organizer, right-click **Add-On Instructions** and choose **New Add-On Instruction**.
2. Enter a **name**, description, type (language of the logic routine), revision, and vendor.
3. Open the **Parameters** tab and define Input, Output, and InOut parameters, with data types, defaults, and required/visible flags.
4. Open the **Local Tags** tab and define private data.
5. Write the **Logic** routine (and optionally **Prescan** and **EnableInFalse**).
6. Use **Verify** on the AOI to check for errors.
7. Create an **instance tag** (data type equal to the AOI name) and place the instruction in a routine.
8. Test in **Logix Emulate** or on a test controller.
9. Set the **revision**, document changes, generate the **signature** if required, and apply **source protection** if needed.

### Example: Motor Control AOI

**Interface**

| Name | Usage | Type | Description |
| --- | --- | --- | --- |
| `Cmd_Start` | Input | BOOL | Start command |
| `Cmd_Stop` | Input | BOOL | Stop command |
| `Permissive` | Input | BOOL | Interlocks satisfied |
| `Run_FB` | Input | BOOL | Contactor feedback |
| `FB_Timeout_ms` | Input | DINT | Allowed time for feedback after start |
| `Run_Cmd` | Output | BOOL | Command to the starter |
| `Sts_Running` | Output | BOOL | Motor confirmed running |
| `Sts_Fault` | Output | BOOL | Feedback failure fault |
| `Cmd_Reset` | Input | BOOL | Fault reset |

**Local tags**

| Name | Type | Purpose |
| --- | --- | --- |
| `FB_Timer` | TIMER | Feedback supervision timer |
| `Latched_Run` | BOOL | Internal run latch |

**Logic (Structured Text)**

```pascal
// Reset clears the fault
IF Cmd_Reset THEN
    Sts_Fault := 0;
END_IF;

// Run latch with stop, fault, and permissive dropout
IF Cmd_Start AND Permissive AND NOT Sts_Fault THEN
    Latched_Run := 1;
END_IF;

IF Cmd_Stop OR NOT Permissive OR Sts_Fault THEN
    Latched_Run := 0;
END_IF;

Run_Cmd := Latched_Run;

// Feedback supervision timer
FB_Timer.PRE := FB_Timeout_ms;
FB_Timer.TimerEnable := Run_Cmd AND NOT Run_FB;
TONR(FB_Timer);

IF FB_Timer.DN THEN
    Sts_Fault := 1;
    Latched_Run := 0;
END_IF;

Sts_Running := Run_Cmd AND Run_FB;
```

**Prescan routine**

```pascal
Latched_Run := 0;
Sts_Fault   := 0;
Run_Cmd     := 0;
```

**Calling the AOI from Structured Text**

```pascal
// Instance tags: Conveyor_M1 and Pump_M2 are of data type Motor_Ctrl
Motor_Ctrl(Conveyor_M1, Conv_Start, Conv_Stop, Conv_Perm, Conv_Run_FB, 3000, Conv_Reset, Conv_Run_Out, Conv_Running, Conv_Fault);
```

The argument order in ST follows the AOI parameter order (instance first, then Input, Output, and InOut parameters in defined order). Verify the syntax generated by Logix Designer for the installed version; the example is illustrative.

**Calling the AOI in ladder (textual sketch)**

```plaintext
|--[ Auto_Enable ]--[ Motor_Ctrl  Conveyor_M1  Cmd_Start:=Conv_Start  Cmd_Stop:=Conv_Stop  Permissive:=Conv_Perm ... ]--|
```

Timers used inside the AOI (`TONR` with the `TimerEnable` member in ST) follow Logix timer structure behavior; the exact instruction forms differ between ST and ladder.

### Example: Analog Scaling AOI with InOut Configuration

A common pattern separates **configuration** (a UDT passed as InOut) from **live signals**.

| Name | Usage | Type | Description |
| --- | --- | --- | --- |
| `Raw_In` | Input | DINT | Raw analog counts |
| `Cfg` | InOut | Scale_Cfg_UDT | Configuration: raw and engineering ranges, alarm limits |
| `Eng_Out` | Output | REAL | Scaled engineering value |
| `Sts_Under` | Output | BOOL | Below the low limit |
| `Sts_Over` | Output | BOOL | Above the high limit |

The scaling relation for a linear transform is:

$$EU = EU_{min} + \frac{(Raw - Raw_{min})}{(Raw_{max} - Raw_{min})} \times (EU_{max} - EU_{min})$$

**Logic (Structured Text)**

```pascal
IF (Cfg.RawMax - Cfg.RawMin) <> 0 THEN
    Eng_Out := Cfg.EUMin + (DINT_TO_REAL(Raw_In - Cfg.RawMin) /
               DINT_TO_REAL(Cfg.RawMax - Cfg.RawMin)) * (Cfg.EUMax - Cfg.EUMin);
END_IF;

Sts_Under := Raw_In < Cfg.RawMin;
Sts_Over  := Raw_In > Cfg.RawMax;
```

**Example**: With $Raw_{min}=0$, $Raw_{max}=27648$, $EU_{min}=0$, $EU_{max}=100$, and $Raw=13824$, then $EU = 50$. The guard against a zero divisor avoids a divide-by-zero condition.

Function names for conversion (`DINT_TO_REAL` versus other forms) depend on the ST instruction set of the installed version.

### Nesting and Reuse of AOIs

| Topic | Behavior |
| --- | --- |
| **Nesting** | An AOI can call other AOIs; the nested AOI must be defined in the project, and an AOI cannot call itself recursively |
| **Local instances** | A nested AOI's instance is stored as a local tag of the parent AOI |
| **Dependencies** | Exporting an AOI includes or requires the definitions of nested AOIs and UDTs it uses |
| **Depth and size limits** | Limits exist for nesting depth, parameter counts, and instance sizes; check the controller and software documentation |

### Instances and Data

- Each instance tag is a structure containing the AOI's Input, Output, and InOut references and Local tags.
- **InOut parameters** are stored as references, not copies.
- Instance data can be arrayed (`Motor_Ctrl` `ARRAY[0..9]`) and called in a loop in ST.
- HMIs and other clients can access instance members if the **External Access** setting permits.

**Example: array of instances driven by a loop**

```pascal
// Motors is ARRAY[0..9] OF Motor_Ctrl; Motor_IO is an array of a UDT with the matching signals
FOR Idx := 0 TO 9 DO
    Motor_Ctrl(Motors[Idx], Motor_IO[Idx].Start, Motor_IO[Idx].Stop, Motor_IO[Idx].Perm,
               Motor_IO[Idx].Run_FB, 3000, Motor_IO[Idx].Reset,
               Motor_IO[Idx].Run_Cmd, Motor_IO[Idx].Running, Motor_IO[Idx].Fault);
END_FOR;
```

[Inference: calling an AOI from ST inside a loop is common practice; confirm that the installed version supports the syntax and that scan time remains acceptable.]

### Editing and Online Behavior

| Topic | Behavior |
| --- | --- |
| **Offline edits** | Full editing of parameters, local tags, and logic |
| **Online edits** | Logic edits to an AOI are supported in many versions, but interface changes (adding, removing, or changing parameters or local tags) generally require the controller to be offline; AOIs with source protection or signatures have additional restrictions [Unverified: exact online-edit rules vary by software and firmware version] |
| **Effect of a change** | The definition change propagates to **all instances** |
| **Revision tracking** | Revision number and note are set manually; the **edited date** updates automatically |
| **Data type changes** | Changing a parameter's data type resets or reconfigures the instance data; verify configured values afterward |

### Signatures, Protection, and Validation

| Feature | Description |
| --- | --- |
| **Signature** | A hash-like identifier calculated from the AOI definition; detects any change to logic or interface. Useful for regulated or validated environments. |
| **Signature history** | Records generated signatures over time |
| **Source protection** | Locks and hides the AOI's internal logic behind a source key or password; users can still call the instruction |
| **Source key** | A shared credential used to protect and unprotect multiple objects |
| **Signature and protection interplay** | Applying protection to a signed AOI is common for vendor-supplied libraries |
| **Instruction Help** | A documentation text shown with the instruction; supports revision notes and usage guidance |

Protection prevents casual viewing and modification; it should not be treated as a substitute for network and access security. Stored keys must be managed carefully, because losing a key can block later maintenance.

### Import and Export

| Format | Use |
| --- | --- |
| **`.L5X`** | XML export of an AOI (with dependent data types) for import into another project |
| **`.L5K`** | Legacy text format; limited support for newer features |
| **Import options** | Choose to create new, overwrite an existing definition, or rename; review configuration and conflicts before confirming |

Import behavior with respect to matching names, revisions, and dependencies should be reviewed in the import dialog. Overwriting an AOI definition updates all instances, so test in a copy of the project first.

### Testing AOIs

| Level | Technique |
| --- | --- |
| **Unit test** | A test routine in a scratch project drives Input parameters and checks outputs across normal, boundary, and fault conditions |
| **Emulation** | Run in Studio 5000 Logix Emulate to test without hardware |
| **Timing test** | Verify timers and one-shots across scan boundaries; check behavior under different task periods |
| **Prescan test** | Cycle from Program to Run and confirm initial state |
| **EnableInFalse test** | De-energize the call and verify output and state handling |
| **Multi-instance test** | Run several instances simultaneously to confirm independence |
| **Regression** | Re-run tests after each revision, and archive results with the signature |

**Example test cases for the Motor AOI**

| Test | Stimulus | Expected Result |
| --- | --- | --- |
| Normal start | `Cmd_Start` = 1, `Permissive` = 1, `Run_FB` follows | `Run_Cmd` = 1 and `Sts_Running` = 1 |
| Feedback failure | Start with `Run_FB` = 0 for longer than the timeout | `Sts_Fault` = 1, `Run_Cmd` = 0 |
| Permissive loss | Drop `Permissive` while running | `Run_Cmd` = 0 |
| Fault reset | Pulse `Cmd_Reset` after the fault clears | `Sts_Fault` = 0, restart possible |
| Prescan | Switch to Run | Outputs and latches initialized to 0 |

### Design Guidelines

| Guideline | Rationale |
| --- | --- |
| Keep each AOI focused on one function | Easier to test, document, and reuse |
| Use **InOut** for structures and arrays | Avoids copy overhead and duplicate data |
| Define **defaults** and mark **Required** parameters | Prevents unwired or unconfigured use |
| Avoid dependence on **controller-scoped tags** inside the AOI | Preserves portability; pass data through parameters |
| Hide internal-only parameters (Visible off) | Cleaner ladder appearance |
| Provide status and diagnostic outputs | Helps troubleshooting and HMI integration |
| Include mode handling (Auto, Manual, Maintenance) in equipment AOIs | Standardizes operation |
| Use `Cfg_`, `Cmd_`, `Sts_` naming prefixes | Consistent interface across the library |
| Document with Instruction Help and revision notes | Maintainability and audit trail |
| Version deliberately; avoid breaking interface changes | Every instance is affected by a definition change |
| Avoid excessive nesting | Complexity and memory usage |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Copying large data as Input or Output | Memory and scan time overhead | Use InOut |
| Assuming outputs update when the AOI is not called | Stale outputs | Call the AOI unconditionally, or handle outputs in `EnableInFalse` |
| Relying on one-shots or timers without considering skipped scans | Missed edges or stuck timers | Test with the AOI called from tasks with different periods; use the EnableInFalse routine |
| Changing an interface after wide deployment | Instances need rework | Plan the interface up front and version carefully |
| Referencing controller tags inside the AOI | Reduced portability and hidden dependencies | Pass everything through parameters |
| Forgetting Prescan initialization | Unexpected state after mode change | Initialize latches and state in Prescan |
| Losing the source key | Cannot edit protected AOIs | Store keys in a secured, documented location |
| No test evidence | Cannot prove validated behavior | Archive test results with the AOI signature |
| Too many instances of a large AOI | Memory exhaustion | Check the memory usage of the definition and instance count |

### Comparison with IEC 61131-3 Function Blocks

| Aspect | Logix AOI | IEC 61131-3 Function Block |
| --- | --- | --- |
| Instance data | Instance tag with parameters and local tags | Instance variable |
| Interface | Input, Output, InOut | `VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT` |
| Languages for implementation | LD, FBD, ST, SFC | Any IEC language |
| Initialization | Prescan routine | Initial values and first-cycle logic |
| Disabled execution | EnableInFalse routine | No direct equivalent |
| Protection and signature | Built in | Vendor-specific |
| Portability | Rockwell-specific; export as `.L5X` | Portable in principle via PLCopen XML, subject to vendor extensions [Inference] |

### Summary

**Conclusion**

Add-On Instructions package logic, a defined interface, and per-instance private data into reusable, native-feeling instructions for Logix 5000 controllers. Well-designed AOIs use small, stable interfaces, InOut parameters for large data, Prescan and EnableInFalse routines for predictable state, and signatures, protection, and revision control for maintainability and validation. Because a definition change affects every instance, disciplined testing, version management, and documentation are essential.

**Related Topics**

- User-Defined Data Types and their use as AOI parameters
- Prescan, EnableInFalse, and first-scan handling in Logix
- AOI signatures, source protection, and validated-environment change control
- Equipment phase and module libraries (motors, valves, PID wrappers)
- Rockwell Application Code Manager and library-based standardization
- Structured Text programming inside AOIs
- Importing and exporting objects with `.L5X`
- Testing AOIs with Studio 5000 Logix Emulate
- Tag-based programming and controller organization
- HMI faceplates bound to AOI instance data (FactoryTalk View)
- Comparing AOIs with IEC 61131-3 function blocks and PLCopen XML