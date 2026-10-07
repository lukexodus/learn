## Structured text coding standards and readability


### Overview

Structured Text (ST), the textual language of IEC 61131-3, gives programmers enough freedom to write code that is compact and cryptic, or clear and maintainable. PLC programs typically live for a decade or more, are modified by many people (often under time pressure during commissioning or a production stoppage), and control physical equipment where misreading a line can cause downtime or hazard. **Coding standards** are agreed conventions that make code predictable, and **readability** is the measurable outcome: how quickly a competent engineer who did not write the code can understand what it does, why, and how to change it safely.

Standards address several layers:

| Layer | Examples |
| --- | --- |
| Lexical / formatting | Indentation, capitalization, line length, spacing, comment style |
| Naming | Prefixes, casing, units, descriptive names for variables and POUs |
| Structure | POU size, nesting depth, single responsibility, modularity |
| Language usage | Allowed and forbidden constructs, type conversion rules, loop limits |
| Documentation | Header blocks, interface descriptions, change history |
| Process | Code review, static analysis, version control, testing |

**Key Points**

- Consistency matters more than any specific convention. A mediocre convention applied uniformly beats a superior one applied inconsistently.
- Readable code reduces commissioning time, troubleshooting time, and the risk of errors introduced during modification.
- Published guidelines exist and can be adopted or adapted, notably the PLCopen *Coding Guidelines* for IEC 61131-3 and MISRA-style rule sets for safety-oriented code. Vendors also publish style guides, such as Siemens' programming guideline for S7 and Rockwell's *Logix5000 Controllers Style Guide*. Exact titles, editions, and rule numbers change over time. [Unverified: verify current versions before citing them in a project standard.]
- Standards should be written down, versioned, enforced by review and tooling, and revised when they prove impractical.

### Why Readability Matters in PLC Programming

| Factor | Consequence |
| --- | --- |
| Long lifecycle | Original authors are often unavailable when changes are needed |
| Online editing and troubleshooting | People read code on a laptop next to a stopped machine, under pressure |
| Mixed skill levels | Technicians, controls engineers, and integrators all touch the code |
| Physical consequences | Misinterpretation can damage equipment or endanger people |
| Multi-vendor and multi-site reuse | Portable, uniform code is cheaper to support |
| Regulated industries | Auditors and validators need traceable, understandable logic |

A useful mental model is that code is read many more times than it is written:

$$\text{Total cost} \approx C_{write} + N_{reads} \cdot C_{read}, \qquad N_{reads} \gg 1$$

Reducing $C_{read}$ through clear conventions usually outweighs any effort saved when writing.

### Formatting and Layout

#### Indentation and Whitespace

Use consistent indentation (commonly 4 spaces; avoid mixing tabs and spaces because editors render tabs differently).

```iecst
// Good
IF xEnable THEN
    IF rLevel > rHiLimit THEN
        xHiAlarm := TRUE;
    ELSE
        xHiAlarm := FALSE;
    END_IF;
END_IF;

// Bad: no indentation, several statements per line
IF xEnable THEN IF rLevel > rHiLimit THEN xHiAlarm := TRUE; ELSE xHiAlarm := FALSE; END_IF; END_IF;
```

Rules commonly adopted:

- **One statement per line.**
- Indent the body of `IF`, `CASE`, `FOR`, `WHILE`, and `REPEAT` by one level.
- Put spaces around operators (`:=`, `+`, `<=`, `AND`) and after commas.
- Limit line length (for example, 100–120 characters) so code fits on a laptop screen without horizontal scrolling.
- Separate logical sections with a blank line.
- Align related assignments in a block when it helps comparison, but do not let alignment cause noisy diffs when a name changes.

```iecst
// Aligned block: easy to compare values at a glance
rKp      := 1.20;
rTi      := 30.0;
rTd      := 0.0;
rOutMin  := 0.0;
rOutMax  := 100.0;
```

#### Keyword and Identifier Casing

ST is case-insensitive, so `IF`, `if`, and `If` mean the same, and so do `Motor` and `MOTOR` as identifiers. Choose a convention and hold to it:

| Element | Common Convention |
| --- | --- |
| Keywords (`IF`, `THEN`, `END_IF`, `FUNCTION_BLOCK`) | UPPERCASE |
| Standard functions and types (`INT`, `REAL`, `TON`) | UPPERCASE |
| Variables | camelCase or PascalCase with a type prefix |
| Constants | UPPER_SNAKE_CASE |
| POU names | Prefix plus PascalCase (`FB_MotorControl`) |

Because the compiler treats different-case spellings as one identifier, do not create two variables that differ only in case (`Speed` and `speed`). It compiles as a duplicate declaration and, where it does not, misleads readers.

#### Parentheses for Clarity

Add parentheses around mixed operators even where precedence would suffice:

```iecst
// Precedence-dependent: reader must remember AND binds tighter than OR
xRun := xStartA OR xStartB AND xPermit;

// Explicit
xRun := xStartA OR (xStartB AND xPermit);
```

The first form is parsed as the second, and it may not be what the author intended, so explicit parentheses both document and protect intent.

### Naming Conventions

#### Principles

1. **Names describe purpose, not implementation.** `rTankLevel_m` is better than `rTemp3` or `rX`.
2. **Include units** for physical quantities (`rFlow_m3h`, `tFillTimeout`, `rPressure_bar`).
3. **Be consistent** in vocabulary. Choose one of `Start`/`Run`/`Enable` for a concept and stick to it.
4. **Avoid abbreviations** that are not project-wide standards. If used, keep a glossary.
5. **Avoid encoding meaning in numbers** (`Motor1`, `Motor2` are fine for identical devices, but `Flag17` is not).
6. **Booleans read as statements**: `xIsRunning`, `xHasFault`, `xEnableAuto`, not `xMotor` or `xFlag`.

#### Type Prefixes (Hungarian-Style Notation)

Many PLC teams use short type prefixes, which help when the declaration is off-screen and when reading online monitoring tables. Whether to use prefixes is debated: some argue modern editors show types on hover, others value the compact cue in monitoring windows. Pick one approach per project.

| Prefix | Type | Example |
| --- | --- | --- |
| `x` or `b` | `BOOL` | `xRunning` |
| `i` | `INT` | `iStepNo` |
| `di` | `DINT` | `diTotalCount` |
| `w` | `WORD` | `wStatus` |
| `dw` | `DWORD` | `dwFlags` |
| `r` | `REAL` | `rSetpoint` |
| `lr` | `LREAL` | `lrVolume_m3` |
| `s` | `STRING` | `sMessage` |
| `t` | `TIME` | `tDelay` |
| `a` | `ARRAY` | `aSamples` |
| `st` | `STRUCT` instance | `stRecipe` |
| `e` | Enumeration | `eState` |
| `fb` | Function block instance | `fbMotor1` |
| `tmr` / `cnt` / `trig` | Timer / counter / edge detector instance | `tmrStart`, `trigPart` |

#### POU and Type Naming

| Item | Convention (example) |
| --- | --- |
| Programs | `PRG_Main`, `PRG_LineControl` |
| Function blocks | `FB_Motor`, `FB_PIDLoop` |
| Functions | `F_Scale`, `F_CRC16` |
| Methods | Verb phrases: `Open`, `Close`, `Reset` |
| Structures | `ST_Recipe`, `ST_MotorCmd` |
| Enumerations | `E_State`, `E_Mode` |
| Interfaces | `I_Valve` |
| Global variable lists | `GVL_IO`, `GVL_Alarms` |

#### Constants and Enumerations Over Magic Numbers

```iecst
// Bad: what does 3 mean?
IF iMode = 3 THEN
    ...
END_IF;

// Good: named constant
VAR CONSTANT
    MODE_MAINT : INT := 3;
END_VAR
IF iMode = MODE_MAINT THEN ...

// Better: enumeration
TYPE E_Mode : (Off, Manual, Auto, Maintenance); END_TYPE
IF eMode = E_Mode.Maintenance THEN ...
```

Enumerations also let the compiler catch invalid assignments and make `CASE` statements self-documenting.

#### Naming Physical I/O

Map hardware addresses to symbolic names in one place, and use the names everywhere else:

```iecst
VAR_GLOBAL
    xPB_Start_Line1     AT %IX0.0 : BOOL;     // Start pushbutton, line 1
    xPB_Stop_Line1      AT %IX0.1 : BOOL;     // Stop pushbutton (NC contact)
    xM101_Run_Cmd       AT %QX0.0 : BOOL;     // Motor M101 contactor
    rLT201_Level_Raw    AT %IW10  : INT;      // Tank T201 level transmitter LT-201, raw count
END_VAR
```

Using instrument tag names from the P&ID (`LT201`, `M101`) ties code to plant documentation.

### Comments and Documentation

#### What to Comment

Comments should explain **why**, not restate **what**.

```iecst
// Bad: restates the code
iCount := iCount + 1;     // increment count

// Good: explains intent
iCount := iCount + 1;     // one increment per detected part; edge-triggered upstream

// Good: records a non-obvious decision
// Hold inlet valve closed for 2 s after high level to let foam collapse (see FAT report item 14)
tmrFoam(IN := xHighLevel, PT := T#2s);
```

Guidelines:

- Comment **intent, assumptions, units, and constraints**, not syntax.
- Keep comments **near** the code they describe, and update them when code changes. A wrong comment is worse than none.
- Use a consistent comment style: `//` for single-line, `(* ... *)` for blocks (block comments are the standard IEC syntax, and nesting behavior varies by platform). [Unverified: nested comment support varies.]
- Do not leave **commented-out code** in released programs. Version control keeps history.
- Mark temporary work explicitly (`TODO:`, `FIXME:`) and track it to closure.

#### Header Blocks

A header at the top of each POU documents purpose and history:

```iecst
(*
 * Name        : FB_Motor
 * Purpose     : Start/stop control of a single-speed motor with run-feedback supervision
 * Author      : <name>
 * Created     : <date>
 * Version     : 1.3
 * Dependencies: TON, R_TRIG (IEC standard)
 * Inputs      : xStart (pulse), xStop, xOverloadOK (TRUE=healthy), xRunFB
 * Outputs     : xContactor, xRunning, xFault
 * Notes       : Fault latches until xStop pulse. Start check time via tStartCheck.
 * Change log  :
 *   1.3  Added feedback supervision timer
 *   1.2  Overload input polarity changed to TRUE=healthy
 *)
FUNCTION_BLOCK FB_Motor
```

Many platforms and source-control tools track authorship and history automatically. Use those where available, and keep the manual header for purpose, interface semantics, and design notes.

#### Interface Documentation

Document each input and output with **units, range, polarity, and behavior on fault**:

```iecst
VAR_INPUT
    rSetpoint_degC : REAL;        // Temperature setpoint, 0..150 degC; clamped internally
    xOverloadOK    : BOOL;        // TRUE = healthy (NC contact wired); FALSE = tripped
    tStartCheck    : TIME := T#3s;// Max time from contactor on to run feedback
END_VAR
```

Documenting **polarity** (normally-closed vs normally-open, TRUE = healthy vs TRUE = fault) prevents a large class of wiring and logic mistakes.

### Program Structure and Modularity

#### Size and Complexity Limits

| Metric | Typical Guideline |
| --- | --- |
| POU length | Fits within one to two screens (for example, under 100–200 lines) |
| Nesting depth | Three levels or fewer of `IF`/loop nesting |
| Parameters | Under about 10 inputs for a function or block |
| Cyclomatic complexity | Under about 10 per POU |
| Loop bounds | All loops bounded with known maximum |

Cyclomatic complexity estimates the number of independent paths:

$$V(G) = E - N + 2P$$

where $E$ is edges, $N$ nodes, and $P$ connected components of the control-flow graph. In practice it is often approximated as the number of decision points plus one. Higher values mean more test cases are needed and code is harder to understand.

```iecst
// Refactoring deep nesting with guard-style structure
// Before
IF xSystemOK THEN
    IF NOT xEStop THEN
        IF rLevel > 20.0 THEN
            xPumpRun := TRUE;
        END_IF;
    END_IF;
END_IF;

// After: compute permissives explicitly, then act
xPermissive := xSystemOK AND NOT xEStop;
xLevelOK    := rLevel > 20.0;
xPumpRun    := xPermissive AND xLevelOK;
```

#### Single Responsibility

Each POU should do one thing and be named for it. A block called `FB_TankControl` that also handles alarms, reporting, and recipe management is hard to reuse and test. Split into `FB_LevelControl`, `FB_AlarmManager`, `FB_BatchReport`, and compose them.

#### Layered Architecture

```mermaid
flowchart TD
    A[PRG_Main: orchestration only] --> B[Input mapping: hardware to symbolic signals]
    A --> C[Equipment modules: FB_Motor, FB_Valve, FB_PID]
    A --> D[Process logic: sequences and state machines]
    A --> E[Alarm and diagnostics]
    A --> F[Output mapping: symbolic signals to hardware]
    C --> G[Utility functions: F_Scale, F_Clamp, F_CRC]
    D --> C
```

Separating input mapping, logic, and output mapping means hardware changes touch one layer, and logic can be tested against simulated signals.

#### Single Point of Output Assignment

Assign each output variable in **one** place per scan. Multiple assignments in different locations make the final value depend on execution order and are a leading cause of "why is my output flickering" defects.

```iecst
// Bad: xValveOpen written in several places
IF xModeAuto THEN xValveOpen := xAutoCmd; END_IF;
// ...far below
IF xFlush THEN xValveOpen := TRUE; END_IF;

// Good: decide in one statement
xValveOpen := (xModeAuto AND xAutoCmd) OR xFlush;
```

#### Global Variables

Limit global variables: use them for hardware I/O maps, shared configuration, and unavoidable cross-task data. Pass everything else through POU interfaces. Global coupling makes code hard to test, hides dependencies, and creates race conditions between tasks.

### Language Usage Rules

#### Recommended Practices

| Topic | Guidance |
| --- | --- |
| Assignment vs comparison | `:=` assigns, `=` compares. Never mix them mentally |
| Type conversion | Use explicit conversion functions; comment lossy conversions |
| Floating-point equality | Never `=` on `REAL`. Use a tolerance |
| Integer division | Multiply before dividing; convert to `REAL` when a fraction is needed |
| Loops | Prefer `FOR` for known counts; cap `WHILE`/`REPEAT` with iteration limits |
| Waiting | Never wait in a loop for I/O or timers; use state machines |
| Function block calls | Once per scan, unconditionally, with all inputs assigned |
| `CASE` | Always include `ELSE`, and prefer enumerations |
| `RETURN` and `EXIT` | Use sparingly; document early exits |
| Recursion | Avoid (prohibited by the standard) |
| Pointers and dynamic memory | Avoid in portable or safety code |
| Direct addresses (`%IX0.0`) | Only in the I/O mapping layer |
| Vendor extensions | Isolate in dedicated modules |

#### Constructs Often Restricted or Banned

Many organizations restrict the following. Whether a specific rule applies depends on the project's risk profile:

- `GOTO`-like jumps (where the platform offers labels and jumps).
- Pointer arithmetic and unchecked casts.
- Implicit type conversions.
- Dynamic memory allocation at runtime.
- Recursion.
- Unbounded loops.
- Multiple assignments to the same output.
- Write access to inputs from program logic.
- Mixing signed and unsigned arithmetic in one expression.

Safety-related coding standards (for example MISRA C for C, and analogous IEC 61131-3 profiles or IEC 61508-informed subsets used in functional safety) impose stricter rules. [Unverified: check applicable standards for safety projects. Functional safety logic should generally run on certified safety hardware with certified tools.]

### Defensive Programming

| Practice | Example |
| --- | --- |
| Validate inputs | Range-check analog values before use |
| Guard denominators | `IF ABS(rDen) > 1.0E-9 THEN ...` |
| Check array indexes | Validate before access |
| Provide `ELSE` defaults | Enter a safe state on unexpected values |
| Initialize explicitly | Declare initial values, set first-scan state |
| Fail safe | De-energize outputs on fault where appropriate |
| Log and flag faults | Diagnostic outputs rather than silent correction |

```iecst
FUNCTION F_SafeDivide : REAL
VAR_INPUT
    rNum, rDen  : REAL;
    rFallback   : REAL;
END_VAR

IF ABS(rDen) > 1.0E-9 THEN
    F_SafeDivide := rNum / rDen;
ELSE
    F_SafeDivide := rFallback;
END_IF;

END_FUNCTION
```

### Readability Techniques

#### Name Intermediate Results

Break long expressions into named parts:

```iecst
// Hard to read
xRun := (xAuto AND NOT xFault AND rLevel > rLoLevel AND NOT xEStop AND xPermit) OR (xManual AND xManStart AND NOT xEStop);

// Readable
xSafeToRun  := NOT xEStop AND NOT xFault;
xAutoRun    := xAuto AND xPermit AND (rLevel > rLoLevel);
xManualRun  := xManual AND xManStart;
xRun        := xSafeToRun AND (xAutoRun OR xManualRun);
```

The refactored form also makes each condition visible in online monitoring, which speeds up troubleshooting.

#### Prefer Positive Conditions

```iecst
// Harder: double negatives
IF NOT xNotReady THEN ...

// Clearer
IF xReady THEN ...
```

#### Use Early Defaults, Then Override

```iecst
xAlarm := FALSE;                  // default
IF rTemp > rHiTemp THEN
    xAlarm := TRUE;
END_IF;
```

Or compute the Boolean directly (`xAlarm := rTemp > rHiTemp;`) when there is no additional logic.

#### State Machines With Enumerations

```iecst
TYPE E_Seq : (Idle, Fill, Heat, Hold, Drain, Fault); END_TYPE

CASE eSeq OF
    E_Seq.Idle:  ...
    E_Seq.Fill:  ...
    E_Seq.Heat:  ...
END_CASE;
```

Named states are self-documenting compared with `iStep := 30;`.

#### Hysteresis and Thresholds as Named Constants

```iecst
VAR CONSTANT
    LEVEL_HI_ON  : REAL := 90.0;    // % start of high alarm
    LEVEL_HI_OFF : REAL := 85.0;    // % clear point (5 % hysteresis)
END_VAR
```

#### Before and After Example

```iecst
// BEFORE: cryptic
IF a > 90 AND NOT b THEN c := TRUE; END_IF;
IF d THEN c := FALSE; END_IF;
x := y * 0.0036 + z;

// AFTER: readable
IF (rTankLevel_pct > LEVEL_HI_ON) AND NOT xAlarmBypass THEN
    xHiAlarm := TRUE;
END_IF;
IF xAlarmReset THEN
    xHiAlarm := FALSE;
END_IF;
// Convert flow in L/s to m3/h: 3600 s/h / 1000 L/m3 = 3.6
rFlow_m3h := rFlow_Ls * 3.6 + rBypassFlow_m3h;
```

The second version names each signal, documents the constant, and shows units.

### Standards Frameworks and Tooling

| Resource | Purpose |
| --- | --- |
| PLCopen Coding Guidelines | Vendor-neutral rules for IEC 61131-3 programs (naming, structure, language use) |
| Vendor style guides | Platform-specific naming and structure recommendations |
| Company/site standards | Project templates, library conventions, I/O naming |
| IEC 61131-3 | Language definition; source of what is portable |
| ISA-88 / ISA-95 | Batch and enterprise-integration structures often used to organize equipment modules |
| IEC 61508 / IEC 61511 / ISO 13849 | Functional safety frameworks that influence coding restrictions |

**Tooling**

| Tool Type | Use |
| --- | --- |
| Static analysis / linters | Automated checks for naming, unused variables, complexity, forbidden constructs (available in several IDEs and third-party tools) |
| Cross-reference tools | Find all uses of a variable or block |
| Version control (Git, SVN, vendor tools) | History, diffs, review |
| Text-based export (PLCopen XML, structured text files) | Enables diff/merge and code review in standard tools |
| Simulation and unit-test frameworks | Verify behavior against requirements |
| Templates and libraries | Enforce uniform structure |

Availability of static analysis and text export differs by platform. [Unverified: verify capabilities of the target IDE.]

### Code Review

A structured review catches defects and spreads knowledge.

| Review Item | Question |
| --- | --- |
| Naming and units | Are names descriptive and consistent, with units where needed? |
| Interfaces | Are inputs/outputs documented with polarity, range, and fault behavior? |
| Scan behavior | Is each FB instance called exactly once per scan? Any conditional calls? |
| Loops | Are all loops bounded? Any waiting loops? |
| Outputs | Is each output assigned in one place? |
| Type handling | Are conversions explicit and range-checked? |
| Defensive coding | Are divisions, array indexes, and inputs guarded? |
| Fail-safe behavior | What happens on sensor failure, communication loss, and restart? |
| Complexity | Can anything be split or simplified? |
| Comments | Do comments explain intent and match the code? |
| Test evidence | Are the changes covered by tests or simulation? |

A review checklist can be embedded in the pull-request template or the engineering change process.

### Worked Example: Refactoring Legacy Code

**Original (hard to maintain):**

```iecst
PROGRAM P1
VAR
    a : BOOL; b : BOOL; c : BOOL; d : REAL; e : REAL; f : INT; g : TON;
END_VAR
IF a THEN IF NOT b THEN c := TRUE; END_IF; END_IF;
IF b THEN c := FALSE; END_IF;
g(IN := c AND d > 50, PT := T#3s);
IF g.Q THEN f := f + 1; END_IF;
e := d * 0.1 + 5;
END_PROGRAM
```

**Problems:** meaningless names, no comments or units, multiple statements per line, conditional writes to `c` in two places, magic numbers, a counter that increments every scan while `g.Q` is `TRUE`.

**Refactored:**

```iecst
(*
 * PRG_CoolingFan
 * Purpose : Run cooling fan when temperature exceeds limit for 3 s; count fan trips.
 *)
PROGRAM PRG_CoolingFan
VAR
    // Inputs
    xFanEnable      : BOOL;       // Enable from operator (TRUE = allowed)
    xFanInhibit     : BOOL;       // Inhibit from safety/maintenance (TRUE = force off)
    rTemp_degC      : REAL;       // Process temperature, degrees C

    // Outputs
    rTempAdj_degC   : REAL;       // Temperature corrected by calibration offset
    iFanStartCount  : INT;        // Number of qualified high-temperature events

    // Internal
    xFanRun         : BOOL;
    tmrHighTemp     : TON;
    trigHighTemp    : R_TRIG;
END_VAR
VAR CONSTANT
    TEMP_LIMIT_DEGC   : REAL := 50.0;
    CAL_GAIN          : REAL := 0.1;
    CAL_OFFSET_DEGC   : REAL := 5.0;
END_VAR

// 1. Decide fan demand in one statement (single point of assignment)
xFanRun := xFanEnable AND NOT xFanInhibit;

// 2. Qualify the high-temperature condition with a 3 s on-delay
tmrHighTemp(IN := xFanRun AND (rTemp_degC > TEMP_LIMIT_DEGC), PT := T#3s);

// 3. Count qualified events once per occurrence (edge, not level)
trigHighTemp(CLK := tmrHighTemp.Q);
IF trigHighTemp.Q THEN
    iFanStartCount := iFanStartCount + 1;
END_IF;

// 4. Calibrated temperature for display
rTempAdj_degC := rTemp_degC * CAL_GAIN + CAL_OFFSET_DEGC;

END_PROGRAM
```

**Improvements:** descriptive names with units, documented header, constants replacing magic numbers, single assignment for demand, edge-triggered counting (which also fixes a functional bug), timer called unconditionally once per scan, and a logical order of steps with comments explaining intent.

### SVG: Elements of Readable ST

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 260" width="680" height="260" font-family="Arial, Helvetica, sans-serif" font-size="12">
<text x="340" y="20" text-anchor="middle" font-size="14" font-weight="bold">Pillars of Readable Structured Text (svg_diagram)</text>
<rect x="20" y="45" width="140" height="70" fill="#e8f0fe" stroke="#1a56db" />
<text x="90" y="70" text-anchor="middle" font-weight="bold">Formatting</text>
<text x="90" y="88" text-anchor="middle" font-size="11">indent, spacing,</text>
<text x="90" y="103" text-anchor="middle" font-size="11">one statement/line</text>
<rect x="180" y="45" width="140" height="70" fill="#fef3c7" stroke="#b45309" />
<text x="250" y="70" text-anchor="middle" font-weight="bold">Naming</text>
<text x="250" y="88" text-anchor="middle" font-size="11">prefixes, units,</text>
<text x="250" y="103" text-anchor="middle" font-size="11">tag-aligned names</text>
<rect x="340" y="45" width="140" height="70" fill="#dcfce7" stroke="#15803d" />
<text x="410" y="70" text-anchor="middle" font-weight="bold">Structure</text>
<text x="410" y="88" text-anchor="middle" font-size="11">small POUs, layers,</text>
<text x="410" y="103" text-anchor="middle" font-size="11">single responsibility</text>
<rect x="500" y="45" width="160" height="70" fill="#fce7f3" stroke="#be185d" />
<text x="580" y="70" text-anchor="middle" font-weight="bold">Documentation</text>
<text x="580" y="88" text-anchor="middle" font-size="11">headers, intent comments,</text>
<text x="580" y="103" text-anchor="middle" font-size="11">interface polarity/units</text>
<rect x="20" y="140" width="220" height="70" fill="#f3f4f6" stroke="#374151" />
<text x="130" y="165" text-anchor="middle" font-weight="bold">Language Discipline</text>
<text x="130" y="183" text-anchor="middle" font-size="11">explicit conversions, bounded loops,</text>
<text x="130" y="198" text-anchor="middle" font-size="11">one FB call/scan, guarded math</text>
<rect x="260" y="140" width="190" height="70" fill="#f3f4f6" stroke="#374151" />
<text x="355" y="165" text-anchor="middle" font-weight="bold">Process</text>
<text x="355" y="183" text-anchor="middle" font-size="11">code review, static analysis,</text>
<text x="355" y="198" text-anchor="middle" font-size="11">version control, testing</text>
<rect x="470" y="140" width="190" height="70" fill="#f3f4f6" stroke="#374151" />
<text x="565" y="165" text-anchor="middle" font-weight="bold">Outcome</text>
<text x="565" y="183" text-anchor="middle" font-size="11">faster troubleshooting,</text>
<text x="565" y="198" text-anchor="middle" font-size="11">safer modification</text>
</svg>

### Common Anti-Patterns

| Anti-Pattern | Why It Hurts | Remedy |
| --- | --- | --- |
| Cryptic names (`a`, `tmp1`, `flag3`) | Reader cannot infer purpose | Descriptive, unit-bearing names |
| Magic numbers | Meaning and tuning are hidden | Named constants and enumerations |
| Giant POUs ("god blocks") | Untestable, unreusable | Split by responsibility |
| Deep nesting | High cognitive load | Named intermediate conditions, refactoring |
| Duplicate logic (copy-paste) | Fixes must be repeated, versions diverge | Extract functions or function blocks |
| Commented-out code | Clutter, uncertainty about intent | Remove and rely on version control |
| Outdated or misleading comments | Worse than none | Update with code, review comments |
| Multiple output writers | Order-dependent behavior | Single assignment point |
| Conditional FB calls | Stale outputs | Unconditional calls, gated inputs |
| Excessive global variables | Hidden coupling | Interfaces and structures |
| Clever one-liners | Hard to debug and verify | Clear, stepwise code |
| Inconsistent conventions | Slows every reader | Written standard, review enforcement |
| Hard-coded I/O addresses in logic | Painful hardware changes | Single I/O mapping layer |
| Undocumented polarity | Wiring/logic mistakes | State TRUE meaning in the declaration |
| No error or fault outputs | Silent failures | Status and diagnostic outputs |

### Best Practices Summary

1. **Adopt a written coding standard**, based on PLCopen guidelines or an equivalent, and version it.
2. **Automate what you can**: linters, templates, and build checks reduce debate and review effort.
3. **Use descriptive, unit-bearing, consistently prefixed names**, aligned with plant tag names.
4. **Format uniformly**: one statement per line, consistent indentation, parentheses for mixed operators.
5. **Comment intent and assumptions**, not syntax. Keep headers and interface documentation current.
6. **Keep POUs small and single-purpose**, and structure the project in layers.
7. **Replace magic numbers** with constants and enumerations.
8. **Assign each output once**, and call each function block instance once per scan.
9. **Bound every loop, guard every division and array access**, and convert types explicitly.
10. **Design for fault and restart behavior** with safe defaults and diagnostic outputs.
11. **Review every change** with a checklist, and test against simulation before download to a live controller.
12. **Use version control** with meaningful commit messages and tagged releases.
13. **Refactor continuously**, since readability decays without maintenance.
14. **Isolate vendor-specific code** to preserve portability where it matters.
15. **Follow applicable safety standards** for safety-related logic, using certified platforms and tools.

### Adoption Roadmap

```mermaid
flowchart TD
    A[Assess current code and pain points] --> B[Select baseline: PLCopen guidelines and vendor style guide]
    B --> C[Write project standard: naming, layout, structure, forbidden constructs]
    C --> D[Create templates and libraries implementing the standard]
    D --> E[Configure static analysis and version control]
    E --> F[Train the team and introduce review checklists]
    F --> G[Apply to new code; refactor legacy code opportunistically]
    G --> H[Measure results: defects, commissioning time, review findings]
    H --> I[Revise the standard based on feedback]
    I --> F
```

### Conclusion

Coding standards and readability turn Structured Text from merely working code into maintainable, reviewable, and safer code. Effective standards cover formatting, naming, comments, structure, language usage, and process, and they are backed by templates, libraries, static analysis, version control, and structured review. In PLC work, where programs outlive their authors and are read under pressure at the machine, the highest-value practices are descriptive unit-bearing names, documented interface polarity, named constants and enumerations, small single-purpose POUs, a single point of output assignment, one unconditional call per function block instance per scan, bounded loops, and guarded arithmetic. Published guidelines such as PLCopen's and vendor style guides provide starting points, but the real benefit comes from a written, enforced, and periodically revised standard that the whole team follows consistently. Verify platform-specific details, tool capabilities, and any applicable safety-standard requirements against current documentation before finalizing project rules.

### Related Topics

- PLCopen coding guidelines for IEC 61131-3
- Vendor programming style guides (Siemens, Rockwell, CODESYS, Beckhoff)
- Static analysis and linting for PLC code
- Version control and change management for PLC projects
- Code review practices in industrial automation
- Library design and versioning of function blocks
- Object-oriented PLC programming and interface design
- Unit testing and simulation of Structured Text
- Functional safety programming rules (IEC 61508, IEC 61511, ISO 13849)
- Calling functions and function blocks from Structured Text
- State machine design patterns in Structured Text
- Documentation standards: P&IDs, control narratives, and functional specifications