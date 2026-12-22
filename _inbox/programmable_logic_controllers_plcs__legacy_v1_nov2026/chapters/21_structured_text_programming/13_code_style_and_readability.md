## Code Style and Readability


### Introduction and Motivation

**Structured Text (ST)** is the IEC 61131-3 high-level textual language for PLCs, with a Pascal-like syntax of assignments, `IF`/`CASE` selection, `FOR`/`WHILE`/`REPEAT` iteration, functions, and function blocks. Because ST is free-form text, the compiler accepts a very wide range of layouts and naming habits. Two programs with identical behavior can differ enormously in how quickly a human can understand, review, troubleshoot, and safely modify them.

Industrial control code has a long service life. A machine program may run for decades, be maintained by people who never met the original author, and be modified under time pressure during production outages. **Readability is therefore a safety, reliability, and cost concern, not a cosmetic one.**

A commonly cited software-engineering observation is that code is read far more often than it is written. This can be expressed as a lifetime-cost model:

$$C_{total} = C_{write} + n_{read} \cdot C_{read} + n_{mod} \cdot C_{mod}$$

where $C_{write}$ is the one-time authoring cost, $n_{read}$ is the number of times the code is read (reviews, troubleshooting, audits), $C_{read}$ is the cost per reading, $n_{mod}$ is the number of modifications, and $C_{mod}$ is the cost per modification. [Inference] For long-lived PLC programs, $n_{read} \cdot C_{read}$ and $n_{mod} \cdot C_{mod}$ typically dominate $C_{write}$, so investment in style pays back many times over. The exact ratios vary by project.

**Key Points**

- Style conventions exist to reduce the effort and error rate of *reading* code.
- Consistency across a project matters more than any individual rule.
- Style is not a substitute for correct logic, but it makes incorrect logic visible.
- Naming, layout, commenting, structure, and constants each contribute to readability.
- Organizational standards, customer specifications, and platform conventions may override the recommendations here. Follow the governing standard where one exists.
- Compiler behavior, editor features, and available static-analysis rules vary by vendor and version. Verify against your target platform's documentation.

---

### Principles of Readable Code

| Principle | Meaning | Practical consequence |
| --- | --- | --- |
| **Consistency** | Similar things look and behave similarly. | One naming scheme, one layout, one pattern per problem. |
| **Clarity over cleverness** | Obvious code beats compact code. | Avoid tricks that need explanation. |
| **Single responsibility** | Each unit does one job. | Small functions and function blocks. |
| **Explicitness** | Intent is visible, not implied. | Parentheses, named constants, explicit type conversions. |
| **Locality** | Related things are close together. | Declare, use, and document concepts in one place. |
| **Observability** | State can be inspected online. | Named intermediate signals, exposed diagnostics. |
| **Least surprise** | Code does what a reader expects. | Defaults before conditionals, one writer per variable. |

```mermaid
flowchart TD
    A[Readable ST code] --> B[Naming]
    A --> C[Layout and formatting]
    A --> D[Comments and documentation]
    A --> E[Structure and decomposition]
    A --> F[Constants and types]
    A --> G[Defensive conventions]
    B --> H[Faster review and troubleshooting]
    C --> H
    D --> H
    E --> H
    F --> H
    G --> H
    H --> I[Fewer defects and lower lifetime cost]
```

---

### Naming Conventions

Names are the most important readability tool. A good name tells the reader *what a thing is* and *what it is for* without needing to look at its declaration.

#### General Naming Rules

- Use **descriptive names** that state purpose: `bConveyorRunCmd`, not `b1` or `x`.
- Use a **consistent case style** throughout the project (for example `PascalCase` for types and POUs, `camelCase` after a type prefix for variables).
- Avoid **abbreviations** that are not universally understood in the plant. Document the approved abbreviation list when abbreviations are necessary.
- Use **positive, unambiguous Boolean names**: `bDoorClosed` is clearer than `bNotDoorOpen`.
- Avoid names that differ only by case or by a single character (`bStart` versus `bStArt`, `nCount1` versus `nCountl`).
- Do not reuse a name for a different meaning in a different scope when the scopes are visible together.
- IEC 61131-3 identifiers are **not case sensitive** in standard-compliant implementations, so `Motor` and `MOTOR` refer to the same identifier. Do not depend on case to distinguish names.
- Respect the platform's identifier rules: allowed characters, length limits, and reserved words differ between vendors.

#### Type-Prefix (Hungarian-Style) Notation

Many ST projects prefix a variable name with a short code for its data type, so the type is visible at every point of use.

| Prefix | IEC type | Example |
| --- | --- | --- |
| `b` | `BOOL` | `bMotorRun` |
| `n` | `INT` / `DINT` (generic integer) | `nPartCount` |
| `i` | `INT` (loop index, in some conventions) | `iIndex` |
| `ud` | `UDINT` | `udCycleCount` |
| `f` | `REAL` | `fTankLevel` |
| `lr` | `LREAL` | `lrPosition` |
| `t` | `TIME` | `tSettleTime` |
| `s` | `STRING` | `sMessage` |
| `a` | `ARRAY` | `aRecipeValues` |
| `st` | `STRUCT` instance | `stRecipe` |
| `e` | Enumeration | `eState` |
| `fb` | Function block instance | `fbPumpControl` |
| `ton`, `tof`, `tp` | Timer instances | `tonStartDelay` |
| `rt`, `ft` | `R_TRIG`, `F_TRIG` instances | `rtStartButton` |

The prefix set above is a widely used convention, not part of the IEC standard. Choose a set, document it, and apply it uniformly. Some organizations deliberately avoid type prefixes and rely on IDE tooltips instead. Either choice is acceptable if applied consistently.

#### Scope and Direction Markers

Additional prefixes or suffixes can signal scope or data direction.

| Convention | Example | Meaning |
| --- | --- | --- |
| `g` prefix | `gbEmergencyStop` | Global variable |
| `c` or `C_` prefix, or upper case | `MAX_ITEMS`, `cMaxItems` | Constant |
| `i` / `o` direction tag | `bi_Start`, `bo_Valve` | Input / output signal (use with care, since `i` is also used for indices) |
| `_` suffix patterns | `bPump_Cmd`, `bPump_Fbk` | Command and feedback pairing |

#### Naming by Role

| Role | Pattern | Example |
| --- | --- | --- |
| Command (to equipment) | `<Equipment><Action>Cmd` | `bPump1StartCmd` |
| Feedback (from equipment) | `<Equipment><State>Fbk` | `bPump1RunningFbk` |
| Status flag | `<Subject><State>` | `bTankFull` |
| Request / acknowledge | `...Req` / `...Ack` | `bFillReq`, `bFillAck` |
| Alarm | `<Subject><Condition>Alm` | `bTankHighLevelAlm` |
| Setpoint | `<Quantity>SP` | `fTempSP` |
| Process value | `<Quantity>PV` | `fTempPV` |
| Enumeration members | `<ENUM>_<MEMBER>` | `MS_RUNNING` |
| Function block types | `FB_<Name>` | `FB_MotorControl` |
| Functions | `F_<Name>` or verb phrase | `F_ScaleAnalog` |
| Program types | `PRG_<Name>` | `PRG_Main` |
| Structure types | `ST_<Name>` | `ST_Recipe` |

**Example**

```iecst
// Poor: cryptic, no type or role information
x1 := a AND NOT b2;
t5(IN := x1, PT := T#3S);

// Better: purpose and role are visible
bPumpStartPermit := bAutoMode AND NOT bTankHighLevelAlm;
tonPumpStartDelay(IN := bPumpStartPermit, PT := T#3S);
```

#### Names to Avoid

| Avoid | Why | Prefer |
| --- | --- | --- |
| `temp`, `tmp`, `flag`, `var1` | No meaning | A name that states the purpose |
| `data`, `value`, `info` alone | Too generic | `fFlowRateRaw`, `sRecipeName` |
| Negated Booleans (`bNotReady`) | Double negatives in conditions (`NOT bNotReady`) | `bReady` |
| Single letters (except short loop indices) | Cannot be searched or understood | Descriptive names |
| Names that embed values (`nTen`) | Break when the value changes | `nMaxRetries` |
| Misleading names | Reader trusts the name over the code | Rename when behavior changes |

---

### Layout and Formatting

#### Indentation

- Indent each nested block by a **fixed amount**. Use the same width throughout the project (commonly 4 spaces, or 2 in compact conventions).
- Prefer **spaces over tabs** where the project is shared across editors, because tab width rendering varies. Whichever is chosen, never mix them.
- Align `END_IF`, `END_CASE`, `END_FOR`, `END_WHILE`, and `END_REPEAT` with their opening keyword.

```iecst
IF bRunRequest THEN
    IF bPermitOK THEN
        bMotorRun := TRUE;
    ELSE
        bMotorRun := FALSE;
        nFaultCode := 12;
    END_IF
END_IF
```

#### Keyword Case

IEC 61131-3 keywords are case insensitive, but a uniform convention improves scanning. The most common convention is **UPPERCASE keywords** (`IF`, `THEN`, `END_IF`, `CASE`, `OF`) and mixed-case identifiers, which makes control structure visually distinct from data.

#### Line Length

- Keep lines to a reasonable limit (commonly 80 to 120 characters) so they fit side by side in review tools and on programming-terminal screens.
- Break long expressions at logical operators, with continuation lines indented consistently.

```iecst
bConveyorRun := bAutoMode
                AND bGuardsClosed
                AND bEStopOK
                AND NOT bJamDetected
                AND (bDownstreamRun OR bBufferNotFull);
```

#### One Statement per Line

```iecst
// Poor
bA := TRUE; bB := FALSE; nCount := 0;

// Better
bA := TRUE;
bB := FALSE;
nCount := 0;
```

#### Whitespace

- Put spaces around assignment (`:=`), comparison, arithmetic, and Boolean operators.
- Put a space after commas in argument lists.
- Do not put a space before a semicolon.
- Use blank lines to separate logical groups of statements, never more than one or two consecutive blank lines.

```iecst
// Poor
fY:=fA*fX+fB;

// Better
fY := fA * fX + fB;
```

#### Aligning Assignments and Declarations

Aligning the `:` and `:=` in declaration blocks makes columns easy to scan:

```iecst
VAR
    bMotorRun      : BOOL;
    bMotorFault    : BOOL;
    nStartAttempts : INT   := 0;
    fSpeedSP       : REAL  := 0.0;
    tStartTimeout  : TIME  := T#10S;
END_VAR
```

Do not over-align to the point where a rename forces reformatting of many lines. Moderate alignment within a declaration block is usually sufficient.

#### Parentheses

Operator precedence in ST places `AND` above `OR` in binding strength, and parenthesized expressions are evaluated first. Rely on explicit parentheses rather than memorized precedence.

```iecst
// Intended: (A OR B) AND C
bResult := bA OR bB AND bC;         // Actually: bA OR (bB AND bC)
bResult := (bA OR bB) AND bC;       // Explicit and correct
```

A useful rule: **parenthesize every expression that mixes `AND` with `OR`**, and every expression that mixes arithmetic operators in a non-obvious way.

---

### Comments and Documentation

#### Comment Syntax in ST

| Form | Syntax | Notes |
| --- | --- | --- |
| Block comment | `(* ... *)` | Standard IEC form. Nesting support varies by vendor, so avoid nested block comments. |
| Line comment | `// ...` | Supported by many modern environments as a common extension. Verify on your platform. |

Use whichever form your platform supports uniformly. Where portability across vendors matters, `(* ... *)` is the safest choice.

#### What to Comment

The guiding rule: **comment *why*, not *what*.** The code already states what it does. A comment should state the intent, the reason, the assumption, the constraint, or the trap.

```iecst
// Poor: restates the code
nCount := nCount + 1;          // increment count

// Better: explains intent
nCount := nCount + 1;          // counts rejected parts only, reset at shift change

// Poor
IF fLevel > 80.0 THEN          // if level greater than 80

// Better
IF fLevel > HIGH_LEVEL_LIMIT THEN   // vendor spec: foam carry-over above 80 percent
```

#### Comment Types and Placement

| Comment type | Placement | Content |
| --- | --- | --- |
| **File / POU header** | Top of each POU | Purpose, author, revision, key assumptions. |
| **Section banner** | Before a major logical block | One-line summary of what the block achieves. |
| **Decision / rationale** | Beside non-obvious logic | Why this approach, units, sources of limits. |
| **Warning** | Before hazardous code | What must not change, and why. |
| **Declaration comment** | After each variable | Units, range, meaning. |
| **TODO / FIXME** | Where work remains | What is missing. Track and remove before release. |

#### POU Header Template

```iecst
(* ====================================================================
   POU:         FB_TankFill
   Purpose:     Controls filling of a batch tank from level and timer inputs.
   Interfaces:  See VAR_INPUT / VAR_OUTPUT declarations below.
   Assumptions: bLevelHigh is a normally closed (fail-safe) sensor, so
                a broken wire reads as a high-level condition.
   Revision:    1.2 - 2026-03-14 - Added fill timeout fault (ticket 4471)
   ==================================================================== *)
```

#### Declaration Comments with Units

Units and ranges are among the most valuable comments, because unit errors cause real process faults:

```iecst
VAR_INPUT
    fTempPV    : REAL;    // process temperature [degC], valid 0..150
    fFlowPV    : REAL;    // flow rate [m3/h], valid 0..40
    tFillLimit : TIME;    // maximum permitted fill duration [ms resolution]
END_VAR
```

#### Section Banners

```iecst
// ---------------------------------------------------------
// Input conditioning
// ---------------------------------------------------------

// ---------------------------------------------------------
// Sequence logic
// ---------------------------------------------------------

// ---------------------------------------------------------
// Output assignment
// ---------------------------------------------------------
```

#### Comment Hygiene

- **Keep comments current.** A misleading comment is worse than none. Update comments in the same edit as the code.
- **Do not leave commented-out code** in released programs. Use version control to retain history. If code must be temporarily disabled, mark it with a dated explanation and an owner.
- **Avoid noise comments** such as banner art, revision logs scattered through the body, or comments on every line.
- **Avoid storing history in comments** when a version-control system exists, because comment-based change logs drift out of sync.
- Write comments in the language agreed for the project, and keep terminology consistent with operator screens and documentation.

---

### Structure and Decomposition

#### Program Organization

IEC 61131-3 offers **Program Organization Units (POUs)**: programs, function blocks (FBs), and functions. Decompose to keep each unit small and focused.

| Guideline | Rationale |
| --- | --- |
| One responsibility per POU | Easier to understand, test, and reuse. |
| Keep POUs short enough to read without extensive scrolling | A commonly used heuristic is one screen to a few screens. This is a convention rather than a standard. |
| Limit parameter lists | Many parameters indicate a unit doing too much. Group related ones into a `STRUCT`. |
| Use FBs for anything with memory (timers, edges, state) | Each instance holds its own state. |
| Use functions for pure computations | Same inputs yield the same outputs, with no hidden state. |
| Hide implementation details behind a clean interface | Callers depend only on inputs and outputs. |

#### Control-Flow Complexity

Deep nesting and long branch chains are the main sources of unreadable ST. A rough measure is **cyclomatic complexity**, the number of independent paths through a unit:

$$V(G) = E - N + 2P$$

where $E$ is the number of edges, $N$ the number of nodes in the control-flow graph, and $P$ the number of connected components. For a single unit, this is often approximated as the number of decision points plus one. [Inference] A commonly cited rule of thumb treats values above roughly 10 as a signal to consider splitting a unit, but this threshold is a convention, not a standard, and should be tuned to your team and application.

##### Reducing Nesting with Guard Clauses

Standard ST has no early-return statement in all environments (`RETURN` is part of the standard, but its use is sometimes restricted by coding standards). Where permitted, early exit flattens structure. Where not, use a flag or restructure logic.

```iecst
// Deeply nested
IF bEnable THEN
    IF bPermitOK THEN
        IF NOT bFaultActive THEN
            IF bDemand THEN
                bRun := TRUE;
            END_IF
        END_IF
    END_IF
END_IF

// Flattened with a combined condition and named intermediates
bReadyToRun := bEnable AND bPermitOK AND NOT bFaultActive;
IF bReadyToRun AND bDemand THEN
    bRun := TRUE;
END_IF
```

#### Single Point of Assignment

Assigning one variable from many places is the single most common source of confusing ST logic, because the **last write in the scan wins**.

```iecst
// Poor: bValve written from several unrelated places
IF bModeA THEN bValve := TRUE; END_IF
// ... 200 lines later ...
IF bModeB THEN bValve := FALSE; END_IF

// Better: one assignment, all conditions together
bValve := bModeA AND NOT bModeB;
```

Rule: **each output, state variable, and command should be written in exactly one location**, and that location should be easy to find.

#### Separating Logic Layers

A readable POU often follows a fixed layered structure:

1. **Input conditioning**: copy and scale inputs, detect edges, debounce.
2. **Decision logic**: modes, permissives, state transitions.
3. **Output assignment**: derive all outputs from the decisions.
4. **Diagnostics**: expose status and fault information.

```mermaid
flowchart LR
    A[Input conditioning] --> B[Decision logic]
    B --> C[Output assignment]
    B --> D[Diagnostics]
    C --> E[Physical outputs]
```

**Example**

```iecst
FUNCTION_BLOCK FB_PumpControl
VAR_INPUT
    bAutoMode      : BOOL;       // TRUE = automatic mode selected
    bStartDemand   : BOOL;       // request to run the pump
    bLowSuction    : BOOL;       // low suction pressure switch, TRUE = fault
    bRunFeedback   : BOOL;       // motor starter auxiliary contact
END_VAR
VAR_OUTPUT
    bPumpRunCmd    : BOOL;       // command to motor starter
    bPumpFaulted   : BOOL;       // latched fault indication
END_VAR
VAR
    bPermitToRun   : BOOL;
    tonFbkTimeout  : TON;        // feedback confirmation timer
END_VAR

// ---------------------------------------------------------
// Input conditioning
// ---------------------------------------------------------
tonFbkTimeout(IN := bPumpRunCmd AND NOT bRunFeedback, PT := T#5S);

// ---------------------------------------------------------
// Decision logic
// ---------------------------------------------------------
bPermitToRun := bAutoMode AND NOT bLowSuction AND NOT bPumpFaulted;

IF tonFbkTimeout.Q THEN
    bPumpFaulted := TRUE;            // no feedback after command: latch fault
END_IF

// ---------------------------------------------------------
// Output assignment (single point of assignment)
// ---------------------------------------------------------
bPumpRunCmd := bPermitToRun AND bStartDemand;
```

---

### Constants, Types, and Magic Numbers

A **magic number** is an unexplained literal in code. It hides meaning, resists searching, and must be changed in every location when a value changes.

```iecst
// Poor
IF fTankLevel > 85.0 THEN
    nState := 3;
END_IF

// Better
VAR CONSTANT
    HIGH_LEVEL_LIMIT : REAL := 85.0;     // percent of tank span
END_VAR

IF fTankLevel > HIGH_LEVEL_LIMIT THEN
    eState := FS_DISCHARGING;
END_IF
```

#### Guidelines

- Replace every non-trivial literal with a **named constant**. Trivial literals such as `0`, `1`, and `TRUE`/`FALSE` in obvious roles are usually acceptable.
- Use **enumerations** for state and mode values instead of integer codes (where the platform supports them; otherwise use named integer constants).
- Use **structures** to group related data (`ST_Recipe`, `ST_MotorData`) instead of loose parallel variables.
- Use **named time constants** or inputs for durations: `T#5S` buried in logic should become a parameter or a constant.
- Express **units** in comments or names (`fTempDegC`, `tTimeoutMs`).
- Make array bounds constants, and base loops on them.

#### Enumerations for Readability

```iecst
TYPE E_PumpMode :
(
    PM_OFF    := 0,
    PM_MANUAL := 1,
    PM_AUTO   := 2
) INT;
END_TYPE
```

```iecst
CASE ePumpMode OF
    PM_OFF:    bPumpRunCmd := FALSE;
    PM_MANUAL: bPumpRunCmd := bManualRunCmd;
    PM_AUTO:   bPumpRunCmd := bPermitToRun AND bStartDemand;
ELSE
    bPumpRunCmd := FALSE;        // undefined mode: fail to a safe condition
END_CASE
```

Enumeration syntax, scoping, and qualified-access rules differ among platforms. Prefix member names (such as `PM_`) to avoid collisions.

#### Explicit Type Conversion

Mixed-type arithmetic should use explicit conversion functions so that the reader sees where precision or range changes:

```iecst
// Poor: implicit or ambiguous conversion (behavior depends on compiler)
fAverage := nSum / nCount;

// Better: explicit conversion shows intent and avoids integer division
fAverage := INT_TO_REAL(nSum) / INT_TO_REAL(nCount);
```

Integer division truncates in ST, so the "poor" form above may silently lose the fractional part on platforms that permit the implicit assignment. Compiler strictness varies.

---

### Expressions and Boolean Readability

#### Prefer Positive Logic

```iecst
// Hard to read: stacked negations
IF NOT (NOT bGuardOpen OR bBypass) THEN

// Clearer: positive names, minimal negation
IF bGuardClosed AND NOT bBypass THEN
```

Apply De Morgan's laws to simplify when needed:

$$\overline{A \cdot B} = \overline{A} + \overline{B}, \qquad \overline{A + B} = \overline{A} \cdot \overline{B}$$

```iecst
// These are equivalent
bX := NOT (bA AND bB);
bX := (NOT bA) OR (NOT bB);
```

Choose the form that reads most naturally for the situation, and prefer positively named signals so negation is rarely needed.

#### Name Intermediate Conditions

Long Boolean expressions hide which term blocks an output, and individual terms cannot be watched online. Break them into named intermediates:

```iecst
// Poor: opaque
bRun := bA AND bB AND NOT bC AND (bD OR bE) AND NOT bF;

// Better: each condition is named and observable
bPermitSafety := bGuardsClosed AND bEStopOK;
bNoFault      := NOT bJam AND NOT bOverload;
bDemand       := bAutoDemand OR bManualDemand;
bRun          := bPermitSafety AND bNoFault AND bDemand;
```

This is especially valuable in ST because, unlike ladder, many editors do not show power flow through each term of an expression. [Inference] Intermediate signals therefore play the role that visible contacts play in ladder. Online-monitoring capabilities differ by platform.

#### Avoid Comparing Booleans to Literals

```iecst
// Poor
IF bAlarm = TRUE THEN
IF bReady = FALSE THEN

// Better
IF bAlarm THEN
IF NOT bReady THEN
```

#### Floating-Point Comparisons

Do not test floating-point values for exact equality. Compare against a tolerance:

```iecst
IF ABS(fActual - fTarget) < POSITION_TOLERANCE THEN
    bInPosition := TRUE;
END_IF
```

---

### Control Structures and Readability

#### IF versus CASE

| Situation | Preferred construct |
| --- | --- |
| One or two conditions | `IF ... THEN ... END_IF` |
| Mutually exclusive branches on one integer or enumeration | `CASE ... OF` |
| Prioritized conditions | `IF ... ELSIF ... END_IF` (order defines priority) |
| Many unrelated conditions | Separate `IF` statements, preferably in separate sections |

```iecst
// Poor: long ELSIF chain on a single variable
IF nMode = 0 THEN
    ...
ELSIF nMode = 1 THEN
    ...
ELSIF nMode = 2 THEN
    ...
END_IF

// Better: CASE with named values and a defensive ELSE
CASE eMode OF
    MODE_OFF:    ...
    MODE_MANUAL: ...
    MODE_AUTO:   ...
ELSE
    ...          // undefined value: fail safe
END_CASE
```

#### Always Provide a Defensive `ELSE` in CASE

A `CASE` without `ELSE` silently does nothing for an unexpected value. Use `ELSE` to drive to a defined safe condition or raise a fault code.

#### Defaults Before Conditionals

A variable assigned only inside an `IF` branch keeps its previous value when the branch does not execute, which creates an unintended latch. Assign a default first:

```iecst
// Unintended latch
IF bCondition THEN
    bOutput := TRUE;
END_IF

// Explicit default, then conditional override
bOutput := FALSE;
IF bCondition THEN
    bOutput := TRUE;
END_IF

// Or, for simple cases, a direct assignment
bOutput := bCondition;
```

#### Loops

- Prefer `FOR` loops with constant or clamped bounds.
- Keep loop bodies short.
- Never modify the control variable of a `FOR` loop inside the body.
- Add an independent iteration cap to `WHILE` and `REPEAT`.
- Never use loops to wait for physical events. Use states and timers across scans.

#### Avoiding Jumps

The `JMP` statement (where supported) and unstructured `RETURN` and `EXIT` use can produce hard-to-follow control flow. Many coding standards restrict or ban `JMP`. Use structured constructs instead. Where `EXIT` is used, keep the loop body small enough that the exit is obvious.

---

### Before-and-After Refactoring Example

**Example**

*Original code (functional but hard to read):*

```iecst
IF a THEN IF NOT b THEN IF c > 50 THEN d := TRUE; ELSE d := FALSE; END_IF ELSE d := FALSE; END_IF ELSE d := FALSE; END_IF
IF d AND t1.Q THEN o1 := TRUE; END_IF
IF e THEN o1 := FALSE; END_IF
t1(IN := d, PT := T#3S);
```

Problems: cryptic names, magic numbers, collapsed layout, deep nesting, an implicit latch on `o1`, a timer called after its output is used (which introduces a one-scan lag), and an unexplained literal.

*Refactored code:*

```iecst
VAR CONSTANT
    MIN_PRESSURE_BAR : REAL := 50.0;     // minimum suction pressure for pump start
END_VAR

VAR
    bPumpPermit   : BOOL;
    tonStartDelay : TON;
    bPumpRunCmd   : BOOL;
END_VAR

// ---------------------------------------------------------
// Permissive: auto mode, no overload, adequate suction pressure
// ---------------------------------------------------------
bPumpPermit := bAutoMode
               AND NOT bOverload
               AND (fSuctionPressure > MIN_PRESSURE_BAR);

// ---------------------------------------------------------
// Start delay: permissive must be stable for 3 s before starting
// ---------------------------------------------------------
tonStartDelay(IN := bPumpPermit, PT := T#3S);

// ---------------------------------------------------------
// Output: single point of assignment, stop request has priority
// ---------------------------------------------------------
bPumpRunCmd := tonStartDelay.Q AND NOT bStopRequest;
```

Improvements: descriptive names, named constant with unit and reason, flat layout, one assignment for the output (no implicit latch), timer called before its output is read, and comments stating intent. The behavior of the refactored version is not identical to the original, because the original latched `o1` until `e` was true, while the refactored version does not latch. In a real refactoring, confirm intended behavior with the process owner and test equivalence explicitly rather than assuming it.

---

### Readability for Online Troubleshooting

Most PLC code is read while debugging a live machine. Design for that situation.

| Practice | Benefit |
| --- | --- |
| Named intermediate Booleans for each permissive | Each condition is watchable individually. |
| Expose state and fault code outputs | HMI and watch tables show *where* and *why*. |
| Add a "waiting for" text or code per state | Shows which condition blocks progress. |
| Keep related variables in structures | One watch window shows a whole device. |
| Group diagnostic outputs together | Faster fault location. |
| Avoid overloading one variable for several meanings | Watch values stay interpretable. |
| Keep cyclic timers and edge detectors visible | Elapsed time and edge state can be inspected. |

```iecst
CASE eState OF
    FS_FILLING:  sWaitingFor := 'Level high sensor';
    FS_SETTLING: sWaitingFor := 'Settle timer';
    FS_FAULT:    sWaitingFor := 'Operator reset';
ELSE
    sWaitingFor := '';
END_CASE
```

---

### Illustration: Anatomy of a Readable POU

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="760" height="460" role="img">
<title>Anatomy of a Readable POU (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Anatomy of a Readable POU (svg_diagram)</text>
<rect x="40" y="50" width="480" height="380" rx="8" fill="#f7f7f7" stroke="#333333" stroke-width="1.5" />
<rect x="55" y="62" width="450" height="52" rx="4" fill="#dbe9fb" stroke="#333333" stroke-width="1" />
<text x="70" y="84" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">1. Header comment</text>
<text x="70" y="102" font-family="sans-serif" font-size="11" fill="#111111">purpose, assumptions, revision</text>
<rect x="55" y="124" width="450" height="64" rx="4" fill="#fdebc8" stroke="#333333" stroke-width="1" />
<text x="70" y="146" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">2. Declarations</text>
<text x="70" y="164" font-family="sans-serif" font-size="11" fill="#111111">typed, prefixed names, units and ranges in comments, named constants</text>
<rect x="55" y="198" width="450" height="52" rx="4" fill="#d8f0d8" stroke="#333333" stroke-width="1" />
<text x="70" y="220" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">3. Input conditioning</text>
<text x="70" y="238" font-family="sans-serif" font-size="11" fill="#111111">scaling, edges, debounce, timers called every scan</text>
<rect x="55" y="260" width="450" height="52" rx="4" fill="#d8f0d8" stroke="#333333" stroke-width="1" />
<text x="70" y="282" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">4. Decision logic</text>
<text x="70" y="300" font-family="sans-serif" font-size="11" fill="#111111">named permissives, CASE with defensive ELSE</text>
<rect x="55" y="322" width="450" height="46" rx="4" fill="#d8f0d8" stroke="#333333" stroke-width="1" />
<text x="70" y="344" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">5. Output assignment</text>
<text x="70" y="360" font-family="sans-serif" font-size="11" fill="#111111">single point of assignment per output</text>
<rect x="55" y="378" width="450" height="40" rx="4" fill="#e8dbf5" stroke="#333333" stroke-width="1" />
<text x="70" y="402" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">6. Diagnostics: state, fault code, waiting-for text</text>

<text x="545" y="90" font-family="sans-serif" font-size="12" fill="`#111111`">Consistent layout:</text>

<text x="545" y="110" font-family="sans-serif" font-size="11" fill="`#111111`">- fixed indentation</text>

<text x="545" y="128" font-family="sans-serif" font-size="11" fill="`#111111`">- UPPERCASE keywords</text>

<text x="545" y="146" font-family="sans-serif" font-size="11" fill="`#111111`">- one statement per line</text>

<text x="545" y="164" font-family="sans-serif" font-size="11" fill="`#111111`">- explicit parentheses</text>

<text x="545" y="182" font-family="sans-serif" font-size="11" fill="`#111111`">- section banners</text>

<text x="545" y="214" font-family="sans-serif" font-size="12" fill="`#111111`">Comment why, not what.</text>

<text x="545" y="234" font-family="sans-serif" font-size="12" fill="`#111111`">No dead code.</text>

<text x="545" y="254" font-family="sans-serif" font-size="12" fill="`#111111`">No magic numbers.</text>

</svg>

The diagram is a schematic of a recommended layout, not a mandated structure.

---

### Common Style Defects and Remedies

| Defect | Consequence | Remedy |
| --- | --- | --- |
| Cryptic or generic names | Reader must trace every variable to its source. | Descriptive, role-based names. |
| Inconsistent naming schemes | Searches and reviews become unreliable. | Adopt and enforce one convention. |
| Magic numbers | Hidden meaning, error-prone changes. | Named constants with units. |
| Deep nesting | Hard to follow, hard to test. | Named intermediates, flatter structure, smaller POUs. |
| Multiple writers to one variable | Last-write-wins surprises. | Single point of assignment. |
| Comments restating code | Noise, drift from code. | Comment intent and rationale. |
| Stale comments | Actively misleading. | Update comments with code. |
| Commented-out code left in | Confusion about what is live. | Delete it and rely on version control. |
| Implicit latching via missing defaults | Outputs stuck ON. | Assign defaults first. |
| Mixed AND/OR without parentheses | Precedence errors. | Always parenthesize mixed expressions. |
| Monolithic POUs of thousands of lines | Cannot be understood or reused. | Decompose into focused FBs and functions. |
| `CASE` without `ELSE` | Undefined values go unnoticed. | Defensive `ELSE` branch. |
| Copy-paste duplication | Fixes applied in one copy and not the others. | Extract a function block or function. |
| Overloaded variables with several meanings | Misinterpretation online. | One variable, one meaning. |
| Inconsistent time or unit handling | Process errors. | Units in names or comments, explicit conversions. |
| Unused variables and dead code | Clutter and false leads. | Remove, and enable compiler warnings. |

---

### Enforcing Style: Standards, Reviews, and Tooling

#### Written Coding Standard

A written standard turns individual preferences into shared rules. A useful standard covers:

1. Naming conventions (prefixes, case, role patterns).
2. Layout rules (indentation, keyword case, line length).
3. Commenting rules (headers, units, rationale).
4. Structural rules (POU size, nesting depth, single point of assignment).
5. Prohibited or restricted constructs (`JMP`, unbounded loops, direct hardware addressing in logic).
6. Required constructs (defensive `ELSE`, named constants, enumerations).
7. Library and template usage.

Widely referenced starting points include the **PLCopen Coding Guidelines for IEC 61131-3** and vendor-published programming style guides. Adopt or adapt them to fit organizational needs. Which guidelines apply may be dictated by a customer or sector.

#### Code Review

| Review step | Focus |
| --- | --- |
| Walk-through against the standard | Naming, layout, comments, prohibited constructs. |
| Logic review | Transition completeness, defaults, single-writer rule. |
| Boundary review | Loop bounds, array indices, overflow, scaling limits. |
| Readability pass | Could a new technician follow this at 3 a.m.? |
| Testability pass | Can each branch be exercised? |

Plain-text ST works well with line-based review tools. Where the project format is a binary or vendor-specific one, use the platform's export-to-text facilities if available.

#### Automated Tooling

| Tool type | Purpose | Notes |
| --- | --- | --- |
| Compiler warnings | Unused variables, type issues, unreachable code | Enable the strictest setting that the project can maintain. |
| Static analysis | Naming checks, complexity metrics, unbounded loops, magic numbers | Availability and rule sets vary by vendor and third-party tools. |
| Code formatters | Automatic indentation and keyword case | Support for PLC languages is limited and platform-specific. |
| Templates and snippets | Consistent headers and structures | Provided by many IDEs. |
| Version control hooks | Check headers or naming before commit | Requires a text-based project representation. |

[Unverified] The degree of automation available for ST style enforcement differs significantly across vendors and versions, so confirm which checks your toolchain actually provides.

---

### Style Checklist

| # | Check | Pass criterion |
| --- | --- | --- |
| 1 | Do names state purpose, type, and role? | Yes, per the project convention. |
| 2 | Is the naming scheme consistent across the project? | Yes. |
| 3 | Is indentation uniform, with keywords aligned? | Yes. |
| 4 | Is there one statement per line? | Yes. |
| 5 | Are mixed `AND`/`OR` expressions parenthesized? | Yes. |
| 6 | Are magic numbers replaced by named constants? | Yes. |
| 7 | Are states and modes enumerations or named constants? | Yes. |
| 8 | Does each `CASE` have a defensive `ELSE`? | Yes. |
| 9 | Is each output written in exactly one place? | Yes. |
| 10 | Do conditional assignments have defaults to prevent unintended latching? | Yes. |
| 11 | Do comments explain why, with units and ranges? | Yes. |
| 12 | Is there a POU header with purpose and assumptions? | Yes. |
| 13 | Is commented-out code absent? | Yes. |
| 14 | Is nesting limited and are long expressions decomposed? | Yes. |
| 15 | Are POUs small and single-purpose? | Yes. |
| 16 | Are loops bounded and free of waiting logic? | Yes. |
| 17 | Are intermediate conditions named for online observability? | Yes. |
| 18 | Are unused variables and dead code removed? | Yes. |

---

### Practice Exercises

1. **Rename:** Rewrite the following declarations using a consistent type-prefix scheme and role-based names, and add units in comments: `x`, `y1`, `temp`, `flag`, `t5`, `cnt`.
2. **Reformat:** Reformat a single-line collapsed `IF`/`ELSIF` chain into a properly indented, aligned structure with uppercase keywords and one statement per line.
3. **Eliminate magic numbers:** Given a routine containing literals `85`, `3`, `30`, and `T#5S`, define constants, enumerations, or parameters with units and reasons.
4. **Single writer:** Find an output assigned in four different places in a sample routine. Refactor to a single point of assignment, and describe how the behavior changes if the original relied on last-write-wins.
5. **Flatten nesting:** Take a five-level nested `IF` and reduce it to at most two levels using named intermediate Booleans.
6. **Comment audit:** Review a program section and classify each comment as *what*, *why*, *stale*, or *noise*. Rewrite the weak ones.
7. **Precedence review:** Parenthesize `bX := bA OR bB AND bC OR bD AND NOT bE;` under two different intended meanings, and build a truth table showing where the two differ.
8. **Standard drafting:** Write a one-page coding standard for a small team covering naming prefixes, layout, header template, and three prohibited constructs, with a rationale for each rule.
9. **Refactor with verification:** Refactor a poorly styled ST function block, then design a test table proving behavioral equivalence, including edge cases such as simultaneous set and reset conditions and power-up values.

---

### Best Practices

- **Adopt one written standard** and apply it uniformly. Consistency outweighs individual preference.
- **Name for the reader.** Names should convey purpose, role, and (if your convention uses prefixes) type.
- **Format for scanning.** Use fixed indentation, uppercase keywords, one statement per line, and moderate line length.
- **Comment intent, not mechanics.** Record why, units, ranges, sources of limits, and warnings.
- **Delete dead code.** Rely on version control for history.
- **Replace magic numbers** with named constants and enumerations.
- **Parenthesize** every expression that mixes `AND` with `OR`.
- **Use a single point of assignment** for outputs, commands, and state variables.
- **Assign defaults before conditionals** to prevent accidental latching.
- **Always include a defensive `ELSE`** in `CASE` statements.
- **Keep POUs small and focused,** and move reusable logic into function blocks and functions.
- **Name intermediate conditions** so each can be watched online.
- **Expose diagnostics:** state, fault code, and waiting-for reason.
- **Review code with the troubleshooter in mind,** not only the author.
- **Use compiler warnings, static analysis, and peer review** to enforce the standard where tooling allows.
- **Confirm platform specifics** (comment syntax, identifier rules, enumeration scoping, available analysis tools) in the target vendor's documentation.

---

**Conclusion**

Code style and readability determine how safely and economically a Structured Text program can be understood, troubleshot, and modified over its entire service life. Readable ST rests on descriptive and consistent naming, uniform layout, comments that explain intent and units, small single-purpose units, named constants and enumerations in place of magic numbers, explicit parentheses, a single point of assignment for every output, and defensive defaults. Naming intermediate conditions restores online observability that ladder gets from visible power flow. These practices are most effective when captured in a written standard, enforced through code review and tooling, and verified against the capabilities of the target platform.

**Related Topics**

- PLCopen coding guidelines and organizational coding standards
- Function block and function design in IEC 61131-3
- State machines in ST
- Loop safety and scan time considerations
- Structured Text versus ladder tradeoffs
- Enumerations, structures, and arrays for data modeling
- Static analysis and automated code-quality tools for PLC projects
- Version control and code review workflows for PLC code
- Unit testing and simulation of ST function blocks
- HMI and diagnostic integration for maintainable machines