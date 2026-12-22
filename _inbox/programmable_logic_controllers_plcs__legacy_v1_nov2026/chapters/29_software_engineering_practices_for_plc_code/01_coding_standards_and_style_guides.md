## Coding Standards and Style Guides


### Overview

A coding standard is a documented set of rules for how PLC code is structured, named, formatted, commented, and reviewed. A style guide is the part of a standard that covers appearance and naming conventions. Together they make programs from different authors look and behave consistently, so that a technician at 3 a.m. can find a fault in a routine they have never seen before.

PLC code has a long service life, is modified by many people over decades, and often runs equipment where an error causes downtime, damage, or injury. Standards address this by:

1. **Readability:** consistent naming, layout, and comments reduce the time needed to understand code.
2. **Maintainability:** modular structure and predictable patterns make changes safer.
3. **Defect prevention:** restricting risky constructs (unbounded loops, implicit conversions, duplicate coils) removes whole classes of errors.
4. **Portability and reuse:** vendor-neutral conventions and standard library blocks ease migration and reuse across projects.
5. **Reviewability and automation:** rules that are objective can be checked by tools, which leaves reviewers free to examine logic.
6. **Compliance support:** in regulated and safety-related work, a documented standard is part of the evidence for a controlled development process.

**Key Points**

- A standard is only useful if it is **short enough to be read, specific enough to be checked, and enforced** through review and tooling.
- Separate **rules** (mandatory, checkable) from **recommendations** (preferred, with justified exceptions) and state a deviation procedure.
- Vendor IDEs differ in supported languages, naming restrictions, comment syntax, and formatting features. Verify every rule against the toolchain you actually use.
- Published guidelines (for example the PLCopen coding guidelines, IEC 61131-3 itself, and vendor style guides) are good starting points, but their content and numbering change between editions, so confirm against the current documents [Unverified: specific rule numbers and wording vary by edition].

---

### Core Concepts and Terminology

| Term | Concise Definition |
| --- | --- |
| Coding standard | A mandatory set of rules and recommendations covering structure, naming, formatting, and constructs |
| Style guide | The portion of a standard that governs naming, layout, and comments |
| Naming convention | A rule that maps the role and type of an item to the form of its identifier |
| Hungarian notation | A prefix scheme that encodes the data type or scope in the name (for example `bRun`, `iCount`) |
| Identifier | The name of a variable, function, function block, type, or other program element |
| POU | Program Organization Unit: a program, function block, or function |
| UDT / DUT | User-defined data type (structure, enumeration, alias) |
| Cyclomatic complexity | A count of independent decision paths through code, a proxy for testing effort |
| Static analysis | Automated examination of source code without executing it |
| Linter | A static analysis tool focused on style and common mistakes |
| Code review | Systematic examination of changes by a person other than the author |
| Deviation | A documented, approved exception to a rule |
| Magic number | A literal value in code whose meaning is not obvious from the context |
| Dead code | Code that can never execute or whose results are never used |
| Technical debt | The accumulated cost of shortcuts that make later changes slower or riskier |

---

### Why Standards Matter in PLC Work

| Problem Without a Standard | Typical Consequence | Standard's Remedy |
| --- | --- | --- |
| Every engineer names things differently | Searching and cross-referencing become slow | Naming convention with fixed prefixes and patterns |
| Logic copied and modified per machine | Fixes do not propagate; versions drift | Reusable function blocks and library rules |
| Hidden side effects and scan-order dependencies | Intermittent faults after a change | Rules for write-once outputs and explicit data flow |
| Uncommented tuning values | Nobody knows why a setpoint is 73.5 | Rules for constants, units, and comments |
| Inconsistent alarm and state handling | Operators cannot predict behavior | Standard state models and alarm interfaces |
| Unreviewable code | Defects reach commissioning | Checklists and automated rules |

---

### Structure of a Coding Standard

```mermaid
flowchart TD
    A["Coding standard"] --> B["Scope and applicability"]
    A --> C["Naming conventions"]
    A --> D["Program structure and architecture"]
    A --> E["Language usage rules (LD, FBD, ST, SFC)"]
    A --> F["Data types and variable declarations"]
    A --> G["Formatting and comments"]
    A --> H["Error handling and diagnostics"]
    A --> I["Safety and restricted constructs"]
    A --> J["Review, tooling, and deviation process"]
```

A practical standard document contains:

| Section | Content |
| --- | --- |
| Scope | Which projects, platforms, and languages the standard covers |
| Normative references | IEC 61131-3, vendor guides, company policies, safety standards |
| Rules and recommendations | Numbered, individually testable statements with rationale |
| Examples | A compliant and a non-compliant sample for important rules |
| Deviation procedure | Who may approve an exception and how it is recorded |
| Tool configuration | Settings for IDE, linter, and formatter that implement the rules |
| Revision history | Version, date, and reason for each change to the standard |

#### Rule Format

Write each rule so it can be checked without opinion:

| Field | Example |
| --- | --- |
| ID | `NAM-004` |
| Level | Mandatory |
| Statement | Boolean variable names shall begin with a verb or state prefix such as `Is`, `Has`, `Can`, or `Enable`. |
| Rationale | The prefix signals that the value is true or false and makes conditions read as sentences. |
| Compliant | `IsMotorRunning` |
| Non-compliant | `MotorRunning2` |
| Check | Automated (naming rule in linter) |

---

### Naming Conventions

Names are the most visible part of a style guide. A good name states **what** the item is and **where** it fits, without needing a comment.

#### General Principles

| Principle | Guidance |
| --- | --- |
| Descriptive | Use meaningful words, not `x1`, `temp`, or `data` |
| Consistent casing | Choose one case style per identifier class and keep to it |
| Pronounceable and searchable | Avoid obscure abbreviations. Keep a short list of approved abbreviations |
| Units where relevant | Include the unit for physical quantities (`TankLevel_mm`, `Speed_rpm`) |
| Language | Use one language for all identifiers, including comments |
| Length | Long enough to be clear, short enough to fit the editor and HMI mapping (platform limits vary) |
| No special characters | Avoid characters or reserved words that some tools and protocols reject |
| Case-insensitivity | IEC 61131-3 identifiers are case-insensitive, so names differing only by case are forbidden |

#### Casing Styles

| Style | Example | Typical Use |
| --- | --- | --- |
| PascalCase | `ConveyorSpeed` | Variables, POU names, types |
| camelCase | `conveyorSpeed` | Local variables (where chosen) |
| UPPER_SNAKE_CASE | `MAX_BATCH_COUNT` | Constants |
| snake_case | `conveyor_speed` | Less common; sometimes in vendor libraries |

Pick one style per class and record it. Mixed styles inside one class are a defect in the standard.

#### Prefix Schemes by Element Type

A common scheme prefixes the element type, which helps in languages and tools that show only the name.

| Element | Prefix | Example |
| --- | --- | --- |
| Function block | `FB_` | `FB_Motor` |
| Function | `FC_` or `F_` | `FC_ScaleAnalog` |
| Program | `PRG_` | `PRG_Main` |
| Structure type | `ST_` | `ST_Recipe` |
| Enumeration type | `E_` | `E_State` |
| Interface | `I_` | `I_Drive` |
| Global variable list | `GVL_` | `GVL_Process` |
| Constant | `C_` or UPPER_SNAKE | `C_MaxTemp` |

#### Variable Prefix Schemes

| Data Type | Prefix | Example |
| --- | --- | --- |
| BOOL | `b` | `bStart` |
| INT / DINT | `i` / `di` | `iCount`, `diTotal` |
| REAL | `r` | `rTemperature` |
| STRING | `s` | `sBatchName` |
| TIME | `t` | `tDelay` |
| Timer instance | `ton`, `tof` | `tonStartup` |
| Array | `a` | `aSensors` |
| Structure instance | `st` | `stRecipe` |
| Enum instance | `e` | `eState` |
| Pointer | `p` | `pBuffer` |

Type prefixes are debated. They help in tools that do not show types, but they add noise, become wrong when a type changes, and may be unnecessary with modern IDEs that display types on hover. If you use them, make them mandatory and automated. If you do not, rely on descriptive names and strict typing. State the decision and the reason in the standard.

#### Scope and Direction Prefixes

| Scope | Convention | Example |
| --- | --- | --- |
| Input parameter | `i` prefix or none, per standard | `iSetpoint` |
| Output parameter | `o` prefix or none | `oReady` |
| In/Out parameter | `io` prefix or none | `ioData` |
| Global | `g` prefix | `gProductionCount` |
| Static/instance data | `m` or none | `mState` |
| Local temporary | none | `index` |

Do not combine direction prefixes with type prefixes in a way that makes names unreadable (for example `iobStartPermit`). Pick one scheme and apply it fully.

#### Boolean Naming

Booleans should read naturally in an `IF`:

| Poor | Better | Reason |
| --- | --- | --- |
| `Motor` | `IsMotorRunning` | A state, not an object |
| `Alarm1` | `IsHighLevelAlarmActive` | Describes the condition |
| `Flag7` | `HasPartArrived` | Meaning is explicit |
| `NotReady` | `IsReady` | Avoid negative names; they create double negatives |

Avoid negated boolean names. `IF NOT NotReady` is error-prone.

#### Naming I/O and Tag Structure

A structured tag path conveys location and function:

```text
<Area>_<Equipment>_<Signal>_<Type>
Example: Mix_Pump01_Run_Cmd
         Mix_Tank02_Level_PV
         Mix_Valve05_Open_FB
```

| Suffix | Meaning |
| --- | --- |
| `_Cmd` | Command from logic to device |
| `_FB` | Feedback from device |
| `_PV` | Process value |
| `_SP` | Setpoint |
| `_Alm` | Alarm bit |
| `_En` | Enable |
| `_Sts` | Status word or structure |

Align PLC tag names with the HMI, SCADA, and documentation naming so that one name identifies a signal everywhere.

#### Names of Types and Enumerations

```iecst
TYPE E_MachineState :
(
    Idle := 0,
    Starting,
    Running,
    Stopping,
    Faulted
);
END_TYPE
```

Use enumerations for states and modes instead of bare integers. The names document the code, and the compiler can reject invalid values on strongly typed platforms.

**Example: Poor vs Good Naming**

```iecst
// Poor
IF x1 AND NOT y3 THEN
    z := z + 1;
END_IF;

// Good
IF IsPartPresent AND NOT IsConveyorJammed THEN
    PartCount := PartCount + 1;
END_IF;
```

---

### Program Structure and Architecture Rules

#### Modular Decomposition

| Rule | Rationale |
| --- | --- |
| One responsibility per POU | Easier testing and reuse |
| Hierarchy from top-level program to equipment modules to control modules | Mirrors the physical plant; supports isolation of faults |
| Keep POUs small enough to review on one or two screens | Reviewers miss defects in long routines |
| Separate **interlocking**, **sequencing**, **device control**, and **I/O mapping** | Each concern can be changed and tested independently |
| Reuse function blocks for repeated devices | One fix serves all instances |
| No hidden global state changes inside functions | Functions should be side-effect free |

A layered structure:

```mermaid
flowchart TD
    A["Main program (task entry)"] --> B["Input mapping and scaling"]
    A --> C["Mode and state management"]
    A --> D["Sequence control"]
    A --> E["Device and equipment modules"]
    A --> F["Alarm and diagnostics handling"]
    A --> G["Output mapping and safety gating"]
    B --> C
    C --> D
    D --> E
    E --> G
    E --> F
```

Execution order inside the main program should follow data flow: read inputs, derive conditions, run logic, then write outputs.

#### Single Writer Rule

Each output or coil should be assigned in **one place**. Multiple writers cause the last writer in the scan to win, which creates hidden priority and order dependence.

```iecst
// Non-compliant: two places write MotorRun
IF Mode = AUTO THEN
    MotorRun := AutoRunRequest;
END_IF;
// ... 300 lines later ...
IF ManualJog THEN
    MotorRun := TRUE;
END_IF;

// Compliant: one assignment that combines all conditions explicitly
MotorRun := ((Mode = AUTO) AND AutoRunRequest) OR ((Mode = MANUAL) AND ManualJog);
```

In Ladder Diagram, the equivalent is one output coil per address. Duplicate coils are normally prohibited. Set/reset instructions on one bit from many rungs are restricted for the same reason.

#### State Machines

| Rule | Example |
| --- | --- |
| Use an enumeration for the state variable | `eState : E_MachineState` |
| Use `CASE` with an `ELSE` branch for undefined states | Catches memory corruption |
| One transition decision per state, evaluated in a defined order | Avoids ambiguity |
| State outputs assigned from the state, not from scattered flags | Keeps outputs consistent |
| Log or expose the current state | Aids diagnostics |

```iecst
CASE eState OF
    E_MachineState.Idle:
        IF StartRequest AND IsReady THEN
            eState := E_MachineState.Starting;
        END_IF;

    E_MachineState.Starting:
        IF IsAtSpeed THEN
            eState := E_MachineState.Running;
        ELSIF HasFault THEN
            eState := E_MachineState.Faulted;
        END_IF;

    E_MachineState.Running:
        IF StopRequest THEN
            eState := E_MachineState.Stopping;
        ELSIF HasFault THEN
            eState := E_MachineState.Faulted;
        END_IF;

    E_MachineState.Stopping:
        IF IsStopped THEN
            eState := E_MachineState.Idle;
        END_IF;

    E_MachineState.Faulted:
        IF FaultReset AND NOT HasFault THEN
            eState := E_MachineState.Idle;
        END_IF;

ELSE
    eState := E_MachineState.Faulted;     // undefined state: go to a safe state
END_CASE;
```

#### Function vs Function Block

| Use | When |
| --- | --- |
| Function | The result depends only on the inputs and no memory is needed (scaling, conversion) |
| Function block | State, timers, edge detection, or multiple outputs are needed |
| Program | Top-level unit attached to a task |
| Method/action | Behavior that belongs to a function block's data (object-oriented platforms) |

Functions must not use hidden state or write to globals.

#### Interfaces and Reuse

Define standard interfaces for equipment blocks so that all motors, valves, and drives expose the same structure of commands and status.

```iecst
TYPE ST_DeviceCmd :
STRUCT
    Enable   : BOOL;
    Start    : BOOL;
    Stop     : BOOL;
    Reset    : BOOL;
END_STRUCT
END_TYPE

TYPE ST_DeviceSts :
STRUCT
    IsReady    : BOOL;
    IsRunning  : BOOL;
    HasFault   : BOOL;
    FaultCode  : UINT;
END_STRUCT
END_TYPE
```

Version library blocks and record which projects use which version.

---

### Variable Declaration and Data Type Rules

| Rule | Rationale |
| --- | --- |
| Declare every variable explicitly; no implicit declarations | Avoids typos creating new variables [Inference: behavior depends on the IDE] |
| Initialize variables with defined values | Predictable start-up |
| Use the narrowest scope possible (local before global) | Limits unintended coupling |
| Avoid global variables except for defined interface areas | Globals make dependencies invisible |
| Declare one variable per line with a comment where meaning is not obvious | Readability |
| Use `VAR CONSTANT` for fixed values | Prevents accidental change and magic numbers |
| Do not reuse a variable for different purposes | Each variable has one meaning |
| Use explicit type conversion functions | Prevents silent truncation or loss of precision |
| Avoid `LREAL` or `STRING` unless needed | Performance and memory |
| Limit use of retentive variables | Retentive memory is limited and persists stale data |

#### Constants and Magic Numbers

```iecst
// Non-compliant
IF Temperature > 85.0 THEN ... END_IF;
tonDelay(IN := Trigger, PT := T#7S);

// Compliant
VAR CONSTANT
    C_OVERTEMP_LIMIT_C : REAL := 85.0;     // degC, from process spec PS-104
    C_STARTUP_DELAY    : TIME := T#7S;     // time for pressure to stabilize
END_VAR

IF Temperature > C_OVERTEMP_LIMIT_C THEN ... END_IF;
tonDelay(IN := Trigger, PT := C_STARTUP_DELAY);
```

Obvious literals such as `0`, `1`, or `TRUE` need no names. Anything that represents a limit, a size, a time, or a configurable value does.

#### Explicit Type Conversion

```iecst
// Non-compliant: relies on implicit conversion (not supported or differs by platform)
Result := Count / 3;

// Compliant: conversion and intent are visible
Result := DINT_TO_REAL(Count) / 3.0;
```

Integer division truncates. State in the code or comment whether truncation is intended.

#### Initialization

```iecst
VAR
    bInitDone   : BOOL := FALSE;
    iState      : INT  := 0;
    rSetpoint   : REAL := 20.0;
END_VAR

IF NOT bInitDone THEN
    // one-time start-up logic
    bInitDone := TRUE;
END_IF;
```

Use the platform's first-scan indicator where available instead of hand-rolled flags when it fits.

---

### Language-Specific Rules

#### Structured Text (ST)

| Rule | Rationale |
| --- | --- |
| One statement per line | Easier diffs and debugging |
| Use `END_IF`, `END_CASE`, `END_FOR` consistently with matching indentation | Structure is visible |
| Avoid deep nesting (for example more than 3 to 4 levels) | Complexity grows quickly |
| No unbounded loops (`WHILE` with a condition that may never end) | Watchdog faults |
| Do not modify the loop counter inside a `FOR` | Behavior is error-prone |
| Do not rely on short-circuit evaluation | Implementation-dependent in IEC 61131-3 |
| Avoid `GOTO`/`JMP`-style jumps | Breaks structure |
| Use parentheses to make operator precedence explicit | Avoids misreading |
| Avoid assignments inside conditions | Not allowed in ST, but similar tricks exist in other languages |
| Every `CASE` has an `ELSE` | Handles unexpected values |

```iecst
// Non-compliant: precedence relied upon
Run := A OR B AND C;

// Compliant: explicit grouping
Run := A OR (B AND C);
```

#### Ladder Diagram (LD)

| Rule | Rationale |
| --- | --- |
| One output coil per address | Single writer |
| Left-to-right, top-to-bottom flow; no backward flow | Reads naturally |
| One logical idea per rung, with a rung comment | Reviewability |
| Limit rung width and depth | Fits on screen and printout |
| Avoid mixing latching (set/reset) and standard coils for the same bit | Hidden priority |
| Use normally-open contacts for start conditions and consider fail-safe wiring in the I/O design | Wire-break behavior is a design decision, so document it |
| Avoid excessive parallel branches | Hard to trace |

#### Function Block Diagram (FBD)

| Rule | Rationale |
| --- | --- |
| Place blocks in signal-flow order | Execution order is visible |
| Avoid crossing connection lines | Readability |
| Avoid feedback loops that depend on execution order | One-scan delays are easy to miss |
| Name every block instance | Avoids anonymous instances |
| Limit one network to a screen | Reviewability |

#### Sequential Function Chart (SFC)

| Rule | Rationale |
| --- | --- |
| Steps named by their purpose (`S10_FillTank`) | Self-documenting |
| One action per step where practical | Clarity |
| Transition conditions contain only conditions, not actions | Separation of concerns |
| Provide an explicit reset or abort path | Recovery from interruption |
| Avoid parallel branches that write the same variable | Race conditions |

#### Instruction List (IL)

Instruction List was deprecated in the third edition of IEC 61131-3. Prohibit it in new code unless a platform forces its use.

---

### Formatting and Layout

| Aspect | Typical Rule |
| --- | --- |
| Indentation | One consistent unit, such as 4 spaces. No mixing tabs and spaces |
| Line length | Maximum of about 100 to 120 characters |
| Blank lines | One blank line between logical blocks |
| Keywords | Choose uppercase (`IF`, `THEN`) or lowercase and keep to it. Uppercase is common in ST |
| Operators | Space around operators (`a := b + c`) |
| Alignment | Align `:=` in declaration blocks if it helps. Avoid alignment that breaks on rename |
| Braces/blocks | Matching `END_` keywords at the same indent as the opening keyword |
| File encoding | UTF-8 where the tool allows. Avoid non-ASCII characters in identifiers |
| Line endings | A single style within a repository (LF or CRLF) |

**Example: Formatted Declaration Block**

```iecst
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    Enable      : BOOL;                  // allow operation
    StartCmd    : BOOL;                  // rising edge starts the motor
    StopCmd     : BOOL;                  // dominant over StartCmd
END_VAR
VAR_OUTPUT
    IsRunning   : BOOL;                  // run feedback confirmed
    HasFault    : BOOL;                  // latched until reset
END_VAR
VAR
    tonFeedback : TON;                   // feedback supervision timer
    rtStart     : R_TRIG;                // start edge detector
END_VAR
```

Layout rules can be enforced by a formatter where the platform provides one, which removes style discussions from code review.

---

### Comments and Documentation

#### Principles

| Principle | Guidance |
| --- | --- |
| Explain **why**, not **what** | `// Delay lets the pressure settle before sampling` rather than `// start timer` |
| Keep comments accurate | A wrong comment is worse than none |
| Comment at the right level | POU header, rung or network, and non-obvious lines |
| Avoid commented-out code | Use version control to keep history |
| Mark open work with a tag and an owner | `TODO(jsmith): handle sensor failover` |
| Use one language | The language of the maintenance team |
| Document units and ranges | `// 0..100 %`, `// mm` |

#### POU Header Template

```iecst
(*
  Name        : FB_Motor
  Purpose     : Controls one fixed-speed motor with start/stop, feedback
                supervision, and latched fault.
  Inputs      : Enable, StartCmd, StopCmd, RunFeedback, Reset
  Outputs     : RunCmd, IsRunning, HasFault
  Behavior    : StopCmd dominates StartCmd. Fault if RunFeedback is not
                received within FeedbackTimeout after RunCmd.
  Assumptions : Reset is a rising edge generated by the HMI or a pushbutton.
  Safety      : Not a safety function. Emergency stop is handled in hardware
                and in the safety program.
  Version     : 1.3.0
  Changes     : 1.3.0 Added feedback timeout. 1.2.1 Fixed reset edge.
*)
```

#### Change Documentation

| Practice | Content |
| --- | --- |
| Version history | Date, author, reason, and reference to the change request |
| Revision markers in code | Only when version control is unavailable. Otherwise, use commit messages |
| Link to requirements | Reference the specification section or ticket ID near the code it implements |

**Key Points**

- Commit messages, tickets, and design documents are the right place for history. Code comments should describe the current behavior and the reasons behind it.
- Documentation embedded in the project (comments, descriptions) is easier to keep current than separate documents, but separate functional specifications are still needed for the overall design.

---

### Error Handling, Diagnostics, and Defensive Programming

| Rule | Example |
| --- | --- |
| Validate inputs at module boundaries | Range-check analog values and setpoints |
| Handle sensor and communication failure explicitly | Bad-quality flag, wire-break detection, timeout |
| Go to a defined safe state on unexpected conditions | `ELSE` branch of `CASE` sets a fault state |
| Protect against division by zero and invalid array indexes | Check before use |
| Report faults with codes and text IDs | Consistent fault code table |
| Latch faults until reset | Operators see short faults |
| Distinguish **warnings** from **faults** | Different consequences |
| Provide counters and timestamps for faults | Troubleshooting |

```iecst
IF Divisor <> 0.0 THEN
    Ratio := Numerator / Divisor;
ELSE
    Ratio := 0.0;
    FaultCode := C_FAULT_DIV_ZERO;      // reported to diagnostics
END_IF;
```

```iecst
// Array bound protection
IF (Index >= 0) AND (Index <= 99) THEN     // see note on short-circuiting in the ST rules
    Value := Data[Index];
ELSE
    Value := 0.0;
    FaultCode := C_FAULT_INDEX;
END_IF;
```

Because this expression has no array access in the condition itself, it is safe even if all operands are evaluated.

#### Standard Fault Code Table

| Range | Category |
| --- | --- |
| 1000..1999 | Process faults (over-temperature, low level) |
| 2000..2999 | Device faults (motor feedback, valve position) |
| 3000..3999 | Communication faults |
| 4000..4999 | Software faults (index range, state error) |
| 5000..5999 | Safety system diagnostics |

The ranges above are an example. Define your own and keep them consistent across projects.

---

### Safety-Related and Restricted Constructs

For functional safety software, standards such as IEC 61508 and IEC 61131-6 (safety PLC programming) and vendor-specific safety programming manuals impose stricter rules. Typical restrictions include:

| Restriction | Reason |
| --- | --- |
| Limited language subset (often LD or FBD with certified blocks) | Smaller, analyzable behavior |
| Use only certified safety function blocks | Verified implementations |
| No dynamic memory, pointers, or recursion | Predictable behavior |
| No unbounded loops | Deterministic execution time |
| Separate safety and standard program areas | Prevents interference |
| Controlled change process with impact analysis and re-validation | Safety lifecycle |
| Documented verification of every change | Evidence for the safety case |

Do not apply an optimization or a shortcut to a safety function without following the project's safety lifecycle. Safety rules vary with the safety integrity level, the standard, and the vendor [Unverified: confirm requirements in the applicable standard edition and safety manual].

#### Commonly Prohibited or Restricted Constructs

| Construct | Typical Status |
| --- | --- |
| Recursion | Prohibited |
| Pointers and references (outside defined cases) | Restricted |
| `WHILE`/`REPEAT` without a proven bound | Prohibited or strictly limited |
| Duplicate coils / multiple writers | Prohibited |
| Direct manipulation of forced I/O in released code | Prohibited |
| Implicit conversions | Prohibited or flagged |
| Dead and unreachable code | Prohibited |
| Magic numbers | Flagged |
| Writes to system variables or safety-related data from standard logic | Prohibited |
| Self-modifying logic or dynamic program changes at runtime | Prohibited |

---

### Complexity and Quality Metrics

Metrics provide objective thresholds that a standard can enforce.

#### Cyclomatic Complexity

For a control-flow graph with $E$ edges, $N$ nodes, and $P$ connected components:

$$V(G) = E - N + 2P$$

For a single routine, this equals the number of decision points plus one.

**Example**

```iecst
IF A THEN                  // decision 1
    X := 1;
ELSIF B THEN               // decision 2
    X := 2;
END_IF;

FOR i := 0 TO 9 DO         // decision 3
    IF Arr[i] > Limit THEN // decision 4
        Count := Count + 1;
    END_IF;
END_FOR;
```

$$V(G) = 4 + 1 = 5$$

Compound conditions (`A AND B`) can be counted as additional decisions depending on the tool, so compare numbers produced by the same tool.

| Metric | Typical Limit (Example) |
| --- | --- |
| Cyclomatic complexity per POU | 10 to 15 (higher requires justification) |
| Nesting depth | 3 to 4 |
| Lines per POU | 100 to 200 |
| Parameters per function block | 8 to 12 |
| Number of global variables | As few as possible; each needs justification |
| Comment density | Meaningful comments rather than a fixed ratio |

The limits above are common starting points and should be tuned to the project. A strict numeric target without judgment produces artificial code splitting.

#### Maintainability Index and Duplication

| Metric | Meaning |
| --- | --- |
| Code duplication ratio | Percentage of repeated code blocks. High values point to missing function blocks |
| Fan-in / fan-out | How many callers use a POU, and how many POUs it calls. High fan-out suggests too many responsibilities |
| Unused variable count | Candidates for removal |
| Warnings per thousand lines | Trend indicator for hygiene |

---

### Enforcement: Review, Tools, and Process

#### Code Review

A checklist keeps reviews consistent.

| Category | Checklist Item |
| --- | --- |
| Naming | Do names follow the convention and describe their meaning? |
| Structure | Is each POU focused? Is the single-writer rule met? |
| Logic | Are all states, modes, and failure cases handled? Is there a defined safe state? |
| Data | Are types, ranges, units, and initial values correct? Are magic numbers removed? |
| Robustness | Are inputs validated? Are loops bounded? Is division safe? |
| Timing | Is task assignment correct? Does the change affect scan time? |
| Documentation | Are headers and comments current and in the right language? |
| Testing | Are there tests or a simulation record for the change? |
| Safety | Does the change touch safety logic? Was the safety process followed? |
| Version control | Is the commit atomic with a clear message and ticket reference? |

#### Review Workflow

```mermaid
flowchart TD
    A["Author changes code in a branch"] --> B["Automated checks: build, linter, naming, metrics"]
    B --> C{"Checks pass?"}
    C -- No --> A
    C -- Yes --> D["Peer review with checklist"]
    D --> E{"Approved?"}
    E -- No --> F["Comments returned to author"]
    F --> A
    E -- Yes --> G["Simulation or test run"]
    G --> H{"Tests pass?"}
    H -- No --> A
    H -- Yes --> I["Merge and tag release"]
    I --> J["Deploy with controlled change record"]
```

#### Automated Tooling

| Tool Type | Purpose | Examples (verify availability and licensing) |
| --- | --- | --- |
| IDE static analysis | Naming, unused variables, complexity, rule checks | CODESYS Static Analysis, TwinCAT Static Analysis, vendor equivalents [Unverified: availability varies by product and license] |
| Standalone linters | Custom rule sets on exported source | PLCopen XML or text-export based linters, general-purpose scripts |
| Formatters | Apply layout rules automatically | Tool-specific; limited in some IDEs |
| Version control | History, diffs, branching | Git (text export or XML-based project formats required) |
| CI servers | Run checks on every push | Jenkins, GitLab CI, GitHub Actions |
| Documentation generators | Produce reference docs from comments | Tool-specific |

PLC projects stored in binary formats are hard to diff. Where the platform supports text-based or XML export (for example PLCopen XML or file-based project formats), use it so that reviews and automated checks can operate on readable changes.

#### Simple Custom Naming Check (Python)

This script checks an exported ST file for function block names that do not start with `FB_`. It is a teaching sketch and handles only a basic case.

```python
import re
import sys

FB_PATTERN = re.compile(r"^\s*FUNCTION_BLOCK\s+([A-Za-z_][A-Za-z0-9_]*)", re.IGNORECASE | re.MULTILINE)

def check_file(path):
    errors = []
    with open(path, encoding="utf-8") as f:
        text = f.read()
    for match in FB_PATTERN.finditer(text):
        name = match.group(1)
        if not name.startswith("FB_"):
            line = text.count("\n", 0, match.start()) + 1
            errors.append(f"{path}:{line}: function block '{name}' must start with 'FB_' (rule NAM-010)")
    return errors

if __name__ == "__main__":
    problems = []
    for p in sys.argv[1:]:
        problems.extend(check_file(p))
    for msg in problems:
        print(msg)
    sys.exit(1 if problems else 0)
```

**Output**

```text
src/Motor.st:3: function block 'Motor' must start with 'FB_' (rule NAM-010)
```

A real linter needs a proper parser, since regular expressions can be fooled by comments or strings.

#### Continuous Integration Sketch

```yaml
# .gitlab-ci.yml (illustrative)
stages: [lint, build, test]

naming_check:
  stage: lint
  script:
    - python tools/check_naming.py src/*.st

static_analysis:
  stage: lint
  script:
    - ./tools/run_static_analysis.sh      # vendor CLI where available

build_project:
  stage: build
  script:
    - ./tools/build_project.sh

simulation_tests:
  stage: test
  script:
    - ./tools/run_sim_tests.sh
```

Command-line access to the build and analysis tools varies by vendor and license, so confirm what your IDE offers.

---

### Adopting and Maintaining a Standard

#### Introduction Process

```mermaid
flowchart TD
    A["Assess existing code and pain points"] --> B["Select a base: PLCopen, vendor guide, or company draft"]
    B --> C["Draft rules with rationale and examples"]
    C --> D["Pilot on one project"]
    D --> E["Collect feedback and adjust"]
    E --> F["Approve, publish, and train the team"]
    F --> G["Enforce through review and automation"]
    G --> H["Review the standard periodically"]
    H --> C
```

#### Legacy Code

Existing programs rarely comply. Do not rewrite everything at once.

| Approach | Description |
| --- | --- |
| Apply to new code only | Lowest risk |
| Boy Scout rule | Bring code into compliance when you modify it |
| Isolate and wrap | Wrap legacy blocks behind a compliant interface |
| Refactor with tests | Only where tests or simulation protect behavior |
| Record exceptions | A baseline list of known non-compliances so new violations are visible |

Refactoring running control code carries risk. Make renaming and formatting changes in separate commits from logic changes so that a reviewer can verify that behavior did not change.

#### Deviations

| Element | Content |
| --- | --- |
| Rule ID | The rule being waived |
| Location | File, POU, and line or network |
| Reason | Technical justification |
| Approver and date | Accountable person |
| Expiry or review date | Prevents permanent exceptions |

#### Governance

| Role | Responsibility |
| --- | --- |
| Standard owner | Maintains the document and approves changes |
| Reviewers | Apply the checklist and enforce rules |
| Developers | Follow the standard and propose improvements |
| Quality/safety lead | Ensures consistency with the safety process |

Version the standard itself, record why rules change, and state which version applies to which project.

---

### Worked Example: Refactoring Non-Compliant Code

#### Original Code

```iecst
PROGRAM Main
VAR
    a : BOOL; b : BOOL; c : BOOL;
    t1 : TON;
    n : INT;
END_VAR

IF a AND NOT b THEN c := TRUE; END_IF;
IF b THEN c := FALSE; END_IF;
t1(IN := c, PT := T#5s);
IF t1.Q THEN n := n + 1; END_IF;
IF n > 100 THEN c := FALSE; END_IF;
```

#### Issues Identified

| Issue | Rule Violated |
| --- | --- |
| Meaningless names (`a`, `b`, `c`, `n`, `t1`) | Descriptive naming |
| Multiple statements per line | Formatting |
| `c` is written in three places | Single writer |
| Magic numbers (`5s`, `100`) | Constants |
| `n` can be incremented every scan while the timer output stays true | Logic defect, increments each scan |
| No comments or header | Documentation |
| No handling when the counter reaches the limit beyond clearing `c` | Defined behavior |

The counter defect deserves attention: `t1.Q` stays `TRUE` while the timer input is held, so `n` increments on every scan, not once per timeout. A rising-edge detector is the usual fix.

#### Refactored Code

```iecst
(*
  Name    : PRG_FillCycle
  Purpose : Starts a fill, runs it for a fixed time, and counts completed fills.
            Stops permanently when the fill limit is reached.
*)
PROGRAM PRG_FillCycle
VAR_INPUT
    StartRequest : BOOL;     // pushbutton or HMI command
    StopRequest  : BOOL;     // dominant over StartRequest
END_VAR
VAR_OUTPUT
    IsFilling    : BOOL;
END_VAR
VAR CONSTANT
    C_FILL_TIME  : TIME := T#5S;    // process spec PS-210
    C_MAX_FILLS  : INT  := 100;     // batch size limit
END_VAR
VAR
    tonFill      : TON;
    rtFillDone   : R_TRIG;
    FillCount    : INT := 0;
    IsLimitReached : BOOL;
END_VAR

// --- Fill request latch: stop dominates, limit blocks new starts ---
IsLimitReached := FillCount >= C_MAX_FILLS;
IsFilling := (StartRequest OR IsFilling)
             AND NOT StopRequest
             AND NOT IsLimitReached
             AND NOT tonFill.Q;

// --- Fill duration ---
tonFill(IN := IsFilling, PT := C_FILL_TIME);

// --- Count each completed fill exactly once ---
rtFillDone(CLK := tonFill.Q);
IF rtFillDone.Q THEN
    FillCount := FillCount + 1;
END_IF;
END_PROGRAM
```

#### Review of the Result

| Improvement | Effect |
| --- | --- |
| Descriptive names and a header | Purpose is visible without tracing the logic |
| Single assignment of `IsFilling` | One place to understand all start and stop conditions |
| Constants for time and limit | Values documented and changeable in one place |
| Rising-edge detector on the timer output | Counts once per fill |
| Stop dominates start | Explicit priority |
| Clear section comments | Reviewable structure |

**Key Points**

- `IsFilling` reads its own previous value in the seal-in term. Because the statement executes in order, `tonFill.Q` is the value from the previous call of the timer, which is a one-scan delay that is acceptable here. Review such dependencies deliberately.
- After the timer expires, `IsFilling` drops, so the timer input falls and `tonFill.Q` resets. The edge detector has already captured the completion in the same scan.
- Verify the behavior in simulation before release. The structure above is a style illustration and not a complete production design.

---

### Sample Standard Excerpt

The following extract illustrates the level of detail and testability to aim for.

| ID | Level | Rule | Check |
| --- | --- | --- | --- |
| NAM-001 | Mandatory | Identifiers shall be in English PascalCase, except constants (UPPER_SNAKE_CASE). | Linter |
| NAM-004 | Mandatory | Boolean names shall start with `Is`, `Has`, `Can`, `Enable`, or `Req`. | Linter |
| NAM-010 | Mandatory | Function block names shall start with `FB_`, functions with `FC_`, structures with `ST_`. | Linter |
| NAM-015 | Mandatory | Physical quantities shall carry the unit as a suffix (`_mm`, `_degC`, `_bar`). | Review |
| STR-002 | Mandatory | Each output shall be assigned in exactly one location. | Static analysis |
| STR-007 | Recommended | A POU should not exceed 150 lines or a cyclomatic complexity of 15. | Metrics tool |
| DAT-003 | Mandatory | Numeric literals other than 0, 1, and -1 shall be declared as named constants. | Linter / review |
| DAT-005 | Mandatory | Type conversions shall be explicit. | Compiler warning level |
| LOG-001 | Mandatory | Every `CASE` statement shall contain an `ELSE` branch. | Linter |
| LOG-004 | Mandatory | Loops shall have a fixed, documented upper bound. | Review / static analysis |
| FMT-001 | Mandatory | Indentation shall use 4 spaces. Tabs are not permitted. | Formatter |
| DOC-002 | Mandatory | Each POU shall have a header with purpose, inputs, outputs, and version. | Review / linter |
| DOC-005 | Mandatory | Commented-out code shall not be committed. | Review |
| SAF-001 | Mandatory | Safety program code shall follow the project's safety programming standard in addition to these rules. | Safety review |

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Standard too long or vague | Nobody reads or follows it | Keep it concise, testable, and example-driven |
| No enforcement | Rules decay | Use checklists, automation, and management support |
| Style rules that conflict with the IDE or vendor library | Constant friction | Align with tool conventions or define wrappers |
| Overly rigid numeric limits | Artificial code splitting | Allow justified deviations |
| Rules introduced without rationale | Rules are ignored or resented | State the reason for each rule |
| Prefix schemes that become incorrect after type changes | Misleading names | Automate checks or drop type prefixes |
| Reformatting and logic changes in the same commit | Unreviewable diffs | Separate commits |
| Standard never updated | Obsolete rules | Schedule periodic reviews and track feedback |
| Applying one standard to safety and standard code identically | Gaps in safety evidence | Add a safety-specific layer |

---

### Best Practices

1. **Start from an existing guideline** (for example PLCopen guidelines or the vendor's style guide) and adapt it, rather than writing from scratch.
2. **Keep rules objective and checkable,** and automate every rule that a tool can verify.
3. **Explain the rationale** for each rule so developers apply the intent and not only the wording.
4. **Name things for the reader,** using descriptive, consistent, unit-aware names that match the HMI and documentation.
5. **Enforce single-writer outputs and explicit data flow,** so that scan order does not hide behavior.
6. **Use enumerations, constants, and structures** instead of bare numbers.
7. **Build reusable, versioned function blocks** with standard interfaces.
8. **Handle faults and invalid states explicitly,** with a defined safe state and consistent fault codes.
9. **Review every change with a checklist,** and separate formatting changes from logic changes.
10. **Use version control and, where possible, text-based project formats,** so changes are visible and traceable.
11. **Apply the standard to new code first,** and bring legacy code into compliance gradually with test protection.
12. **Track deviations formally** with an owner, a reason, and an expiry date.
13. **Version and review the standard itself,** and train new team members on it.
14. **Never trade safety or clarity for style convenience.** Safety code follows the safety standard first.

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Developers ignore the standard | Too long, no enforcement, unclear value | Shorten it, automate checks, and show benefits with before/after examples |
| Frequent review disputes over style | Subjective rules | Convert opinions to objective rules or a formatter setting |
| Linter reports hundreds of violations on legacy code | Standard applied retroactively | Baseline existing violations and fail only on new ones |
| Names exceed tool or protocol limits | Naming scheme too verbose | Define an abbreviation list and maximum length |
| Diffs unreadable in version control | Binary project format | Use text/XML export or a diff tool supplied by the vendor |
| Intermittent behavior after refactoring | Execution order or scan-delay changed | Compare logic order, retest in simulation, and review one-scan dependencies |
| Library blocks drift between projects | No version control of libraries | Central library repository with version numbers |
| Conflicting rules between company and vendor libraries | Overlapping guidelines | Define precedence and wrap vendor blocks in compliant interfaces |
| Rules conflict with safety manual | Generic standard applied to safety code | Safety manual takes precedence; add a safety annex |
| Standard out of date | No owner or review cycle | Assign an owner and schedule reviews |

---

### Practice Exercises

1. Draft ten naming rules for your organization covering function blocks, variables, constants, booleans, and I/O tags. For each rule, write the ID, statement, rationale, and a compliant and non-compliant example.
2. Take the non-compliant `Main` program in the worked example and identify at least six violations of a coding standard of your choice. Then write your own refactored version and justify each change.
3. Write a Python script that scans exported Structured Text for `CASE` statements lacking an `ELSE` branch and reports the line numbers. List the cases your script would handle incorrectly.
4. Compute the cyclomatic complexity of a routine containing three `IF` statements, one `ELSIF`, one `CASE` with four branches, and one `FOR` loop. State your counting convention.
5. Design a review checklist for a safety-related change, including the additional evidence required beyond the standard checklist.
6. Convert a ladder rung with a duplicate coil on `MotorRun` into a single, explicit assignment that preserves the intended priority between manual and automatic modes.
7. Create a deviation record template and use it to document an approved exception for a loop that cannot be given a fixed upper bound.
8. Propose a plan to bring a 50,000-rung legacy project toward a new standard without disrupting production. Specify what is changed first and how behavior is protected.

**Conclusion**

Coding standards and style guides turn individual habits into shared engineering practice. For PLC code, they cover naming, structure, data handling, language-specific constructs, formatting, documentation, fault handling, and the extra restrictions that safety-related software requires. They are effective when the rules are concise, objective, justified, and enforced through checklists, static analysis, version control, and continuous integration. Metrics such as cyclomatic complexity and nesting depth support the rules but need judgment. Adopting a standard in an existing organization works best incrementally: apply it to new code, improve legacy code when it is touched, record deviations formally, and review the standard regularly. Confirm tool capabilities, language features, and safety requirements against the documentation of the specific platform and the applicable standards.

**Related Topics**

- Version control and branching strategies for PLC projects
- Code review practices and checklists
- Static analysis and automated code quality tools for IEC 61131-3
- Modular design, libraries, and reusable function blocks
- PLCopen coding guidelines and IEC 61131-3 language details
- Unit testing and simulation-based testing of PLC code
- Safety PLC programming standards (IEC 61508, IEC 61131-6)
- Documentation practices and technical writing for control software
- Refactoring techniques for legacy PLC programs
- Continuous integration and delivery for industrial automation