## IEC 61131 Part 3 Programming Languages


### Overview

**IEC 61131-3** is the international standard that defines the programming languages, software model, data types, and execution semantics for **Programmable Logic Controllers (PLCs)** and related industrial controllers. It is Part 3 of the IEC 61131 family, which covers general information, equipment requirements, programming, user guidelines, communications, safety, and exchange formats.

The standard exists to give automation engineers a common, vendor-neutral foundation, so that skills, libraries, and program structure transfer across platforms such as CODESYS-based controllers, Beckhoff TwinCAT, Siemens TIA Portal, Rockwell Studio 5000, Mitsubishi GX Works, and others. In practice, no vendor implements the standard identically, so engineers work with a **common core plus vendor dialects and extensions**.

**Key Points**

- The standard defines **five languages**: Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), Instruction List (IL), and Sequential Function Chart (SFC). IL is marked deprecated in the third edition.
- It also defines a **software model** (Configuration, Resource, Task, Program Organization Units) and a **type system** (elementary, derived, and generic types).
- Editions: first edition 1993, second edition 2003, third edition 2013. The third edition added object-oriented features (classes, methods, interfaces, inheritance), namespaces, references, and additional data types. Later revisions may exist; confirm the edition supported by a specific toolchain.
- Languages can be mixed within one project: each Program Organization Unit (POU) is written in one language, but POUs of different languages call each other freely.

### Edition History and Ecosystem

| Edition | Year | Notable Content |
| --- | --- | --- |
| 1st | 1993 | Defined LD, FBD, IL, ST, SFC, basic software model |
| 2nd | 2003 | Refinements, additional data types, SFC clarifications, standardization of namespaces for libraries is **not** yet included |
| 3rd | 2013 | Classes, methods, interfaces, inheritance, polymorphism, namespaces, `REF_TO` references, `LTIME`, `CONTINUE`, extensible functions, `NON_RETAIN`, IL deprecated |

Related standards and organizations:

- **PLCopen**: industry association producing coding guidelines, the **PLCopen Motion Control** function block specification, the **PLCopen XML (TC6)** exchange format, and safety-related function blocks.
- **IEC 61131-10**: standardizes an XML exchange format for IEC 61131-3 programs, based on PLCopen XML [verify the current edition status for your toolchain].
- **IEC 61499**: a related event-driven function block standard for distributed control (separate from 61131-3).

### Software Model (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" role="img" font-family="Helvetica, Arial, sans-serif">
<title>IEC 61131-3 Software Model (svg_diagram)</title>
<text x="450" y="28" font-size="18" font-weight="bold" text-anchor="middle" fill="#222222">IEC 61131-3 Software Model (svg_diagram)</text>
<rect x="20" y="50" width="860" height="360" rx="10" fill="#efefef" stroke="#444444" />
<text x="40" y="72" font-size="13" font-weight="bold" fill="#222222">CONFIGURATION (whole PLC system, VAR_GLOBAL, access paths)</text>
<rect x="40" y="90" width="620" height="300" rx="8" fill="#e3edf8" stroke="#444444" />
<text x="56" y="110" font-size="13" font-weight="bold" fill="#222222">RESOURCE 1 (processing unit, resource-level globals)</text>
<rect x="60" y="130" width="180" height="40" rx="4" fill="#f6efa6" stroke="#444444" />
<text x="150" y="154" font-size="12" text-anchor="middle" fill="#222222">TASK Fast (2 ms, prio 1)</text>
<rect x="260" y="130" width="180" height="40" rx="4" fill="#f6efa6" stroke="#444444" />
<text x="350" y="154" font-size="12" text-anchor="middle" fill="#222222">TASK Main (20 ms, prio 5)</text>
<rect x="460" y="130" width="180" height="40" rx="4" fill="#f6efa6" stroke="#444444" />
<text x="550" y="154" font-size="12" text-anchor="middle" fill="#222222">TASK Event (on SINGLE input)</text>
<rect x="60" y="200" width="180" height="40" rx="4" fill="#bfe3b4" stroke="#444444" />
<text x="150" y="224" font-size="12" text-anchor="middle" fill="#222222">PROGRAM MotionPrg</text>
<rect x="260" y="200" width="180" height="40" rx="4" fill="#bfe3b4" stroke="#444444" />
<text x="350" y="224" font-size="12" text-anchor="middle" fill="#222222">PROGRAM LinePrg</text>
<rect x="460" y="200" width="180" height="40" rx="4" fill="#bfe3b4" stroke="#444444" />
<text x="550" y="224" font-size="12" text-anchor="middle" fill="#222222">PROGRAM DiagPrg</text>
<rect x="60" y="290" width="180" height="60" rx="4" fill="#f8d6a8" stroke="#444444" />
<text x="150" y="315" font-size="12" text-anchor="middle" fill="#222222">FUNCTION_BLOCK</text>
<text x="150" y="331" font-size="12" text-anchor="middle" fill="#222222">instances (stateful)</text>
<rect x="260" y="290" width="180" height="60" rx="4" fill="#f8d6a8" stroke="#444444" />
<text x="350" y="315" font-size="12" text-anchor="middle" fill="#222222">FUNCTION</text>
<text x="350" y="331" font-size="12" text-anchor="middle" fill="#222222">(stateless)</text>
<rect x="460" y="290" width="180" height="60" rx="4" fill="#f8d6a8" stroke="#444444" />
<text x="550" y="315" font-size="12" text-anchor="middle" fill="#222222">CLASS, METHOD,</text>
<text x="550" y="331" font-size="12" text-anchor="middle" fill="#222222">INTERFACE (3rd ed.)</text>
<g stroke="#555555" stroke-width="1.5">
<line x1="150" y1="170" x2="150" y2="200" />
<line x1="350" y1="170" x2="350" y2="200" />
<line x1="550" y1="170" x2="550" y2="200" />
<line x1="150" y1="240" x2="150" y2="290" />
<line x1="350" y1="240" x2="350" y2="290" />
<line x1="550" y1="240" x2="550" y2="290" />
</g>
<rect x="680" y="90" width="180" height="300" rx="8" fill="#e3edf8" stroke="#444444" stroke-dasharray="6,4" />
<text x="770" y="120" font-size="13" font-weight="bold" text-anchor="middle" fill="#222222">RESOURCE 2</text>
<text x="770" y="145" font-size="12" text-anchor="middle" fill="#222222">(e.g., second CPU or</text>
<text x="770" y="161" font-size="12" text-anchor="middle" fill="#222222">soft PLC runtime)</text>
<text x="770" y="200" font-size="12" text-anchor="middle" fill="#222222">its own tasks,</text>
<text x="770" y="216" font-size="12" text-anchor="middle" fill="#222222">programs, and</text>
<text x="770" y="232" font-size="12" text-anchor="middle" fill="#222222">POU instances</text>
<text x="450" y="402" font-size="11" text-anchor="middle" fill="#222222">Resources exchange data through global variables and access paths</text>
</svg>

**Hierarchy summary**

| Element | Meaning |
| --- | --- |
| **Configuration** | The complete control system for a PLC installation. Holds global variables and access paths. |
| **Resource** | A processing unit (CPU, soft PLC runtime). Hosts tasks and programs. |
| **Task** | A scheduling entity: periodic (`INTERVAL`), event-driven (`SINGLE` rising edge), with a `PRIORITY`. |
| **Program** | A POU bound to a task. Has persistent internal state between calls. |
| **Function Block (FB)** | A POU with instance data (state). Instantiated and called repeatedly. |
| **Function (FUN)** | A stateless POU that returns a value (outputs depend only on inputs). |
| **Class / Method / Interface** | Object-oriented constructs from the third edition. |

### Lexical Rules and Common Syntax

| Element | Rule or Example |
| --- | --- |
| Case sensitivity | Identifiers and keywords are **not** case-sensitive in the standard (`Motor` equals `MOTOR`) |
| Comments | `(* block comment *)`, `// line comment` (the latter added in the third edition) |
| Identifiers | Letters, digits, underscores; no leading digit; no consecutive underscores in strict form |
| Statement end | Semicolon `;` in ST |
| Assignment | `:=` |
| Equality / inequality | `=` and `<>` |
| Numeric literals | `255`, `16#FF`, `2#1111_1111`, `8#377`, `3.14`, `1.0E-3` |
| Typed literals | `INT#-5`, `REAL#3.14`, `BYTE#16#A5` |
| Time literals | `T#1d2h3m4s500ms`, `T#-10s`, `LTIME#1s500ms` |
| Date/time literals | `D#2026-10-03`, `TOD#14:30:00`, `DT#2026-10-03-14:30:00` |
| String literals | `'single byte'` for STRING, `"wide"` for WSTRING |

### Variables, Scopes, and Direct Addressing

#### Variable Declaration Blocks

| Block | Purpose |
| --- | --- |
| `VAR` | Local variables (persist inside programs and FB instances) |
| `VAR_INPUT` | Inputs passed by value into an FB or function |
| `VAR_OUTPUT` | Outputs returned from an FB or function |
| `VAR_IN_OUT` | Passed by reference; the caller's variable is read and modified |
| `VAR_TEMP` | Temporary variables, re-initialized each call |
| `VAR_GLOBAL` | Global within a resource or configuration |
| `VAR_EXTERNAL` | Reference to a global declared elsewhere |
| `VAR_CONFIG` | Configuration of located variables in a configuration |

Qualifiers: `RETAIN` (survives power cycle or restart, subject to restart type), `NON_RETAIN`, `CONSTANT`.

#### Direct (Located) Variables

Located variables bind a symbol to a physical or memory address using the `AT` keyword:

```iecst
VAR
    StartPB   AT %IX0.0 : BOOL;     // input bit, byte 0, bit 0
    MotorOut  AT %QX1.2 : BOOL;     // output bit, byte 1, bit 2
    TempRaw   AT %IW10  : INT;      // input word at byte offset 10
    SetpointM AT %MD20  : REAL;     // memory double word
END_VAR
```

| Prefix | Location | Size prefix | Size |
| --- | --- | --- | --- |
| `%I` | Input | `X` | 1 bit |
| `%Q` | Output | `B` | Byte |
| `%M` | Memory | `W` | Word (16 bits) |
|  |  | `D` | Double word (32 bits) |
|  |  | `L` | Long word (64 bits) |

Best practice is to confine direct addresses to a single I/O mapping layer and use symbolic names everywhere else. Many modern toolchains map I/O through device configuration instead of explicit addresses.

### Data Types

#### Elementary Types

| Category | Types |
| --- | --- |
| Boolean | `BOOL` |
| Signed integers | `SINT` (8), `INT` (16), `DINT` (32), `LINT` (64) |
| Unsigned integers | `USINT`, `UINT`, `UDINT`, `ULINT` |
| Bit strings | `BYTE` (8), `WORD` (16), `DWORD` (32), `LWORD` (64) |
| Floating point | `REAL` (32-bit IEEE 754), `LREAL` (64-bit IEEE 754) |
| Time and date | `TIME`, `LTIME`, `DATE`, `TIME_OF_DAY` (`TOD`), `DATE_AND_TIME` (`DT`) |
| Characters and strings | `CHAR`, `WCHAR`, `STRING`, `WSTRING` |

Integer ranges follow two's complement. For a signed $n$-bit integer the range is:

$$-2^{n-1} \;\le\; x \;\le\; 2^{n-1}-1$$

For example, `INT` ($n=16$) ranges from $-32768$ to $32767$. Overflow behavior (wraparound versus error) is implementation dependent.

#### Derived Types

```iecst
TYPE
    E_Mode : (Manual := 0, Auto := 1, Maintenance := 2);   // enumeration

    T_Percent : INT (0..100);                               // subrange

    T_Axis : STRUCT                                        // structure
        Position : LREAL;
        Velocity : LREAL;
        Enabled  : BOOL;
    END_STRUCT;

    T_Buffer : ARRAY[0..9] OF REAL;                         // array alias
END_TYPE
```

#### Generic Types

Generic types (`ANY`, `ANY_NUM`, `ANY_INT`, `ANY_REAL`, `ANY_BIT`, `ANY_STRING`, `ANY_DATE`) apply to standard functions that accept several types, such as `ADD`, `MAX`, or `SEL`. User-defined generics for POUs are limited in the standard (`ANY` types are mainly for standard library functions). Vendors may provide extended mechanisms.

#### Type Conversion

Implicit conversion is limited to **widening** conversions in the standard (for example `INT` to `DINT`, `REAL` to `LREAL`). Other conversions are explicit:

```iecst
Result := INT_TO_REAL(RawValue);
Scaled := REAL_TO_INT(Value * 10.0);     // rounds (rounding rule is defined for REAL_TO_INT)
Word1  := DWORD_TO_WORD(BigValue);       // truncation of upper bits
```

A scaling formula frequently needed in analog handling:

$$EU = EU_{min} + (raw - raw_{min}) \cdot \frac{EU_{max} - EU_{min}}{raw_{max} - raw_{min}}$$

```iecst
FUNCTION FC_Scale : REAL
VAR_INPUT
    Raw    : INT;
    RawMin : INT;
    RawMax : INT;
    EuMin  : REAL;
    EuMax  : REAL;
END_VAR
VAR
    span : REAL;
END_VAR

IF RawMax = RawMin THEN
    FC_Scale := EuMin;                           // guard against division by zero
ELSE
    span := INT_TO_REAL(RawMax) - INT_TO_REAL(RawMin);
    FC_Scale := EuMin + (INT_TO_REAL(Raw) - INT_TO_REAL(RawMin))
                        * (EuMax - EuMin) / span;
END_IF;
END_FUNCTION
```

**Floating-point note**: never test `REAL` values for exact equality after computation. Use a tolerance:

$$|a - b| < \varepsilon$$

with $\varepsilon$ chosen for the application (a 32-bit `REAL` carries roughly seven significant decimal digits).

### The Five Languages

#### Comparison Table

| Language | Kind | Strengths | Weaknesses | Typical Use |
| --- | --- | --- | --- | --- |
| **LD** (Ladder Diagram) | Graphical | Familiar to electricians, easy to troubleshoot online, good for Boolean interlocks | Poor for math, loops, data structures; large programs sprawl | Discrete logic, interlocks, motor starters |
| **FBD** (Function Block Diagram) | Graphical | Clear signal flow, reusable blocks, good for analog and process control | Layout effort, execution order can be ambiguous | Continuous control, signal processing, PID chains |
| **ST** (Structured Text) | Textual | Compact, powerful (loops, arrays, structs), version-control friendly, supports OOP | Less visual online diagnostics for non-programmers | Algorithms, data handling, state machines, libraries |
| **IL** (Instruction List) | Textual | Low-level, compact | Deprecated, hard to read and maintain | Legacy maintenance only |
| **SFC** (Sequential Function Chart) | Graphical/organizational | Models sequential processes explicitly, aligns with GRAFCET and process steps | Needs discipline; complex branching can be hard to read | Batch and machine sequences, startup/shutdown sequences |

Vendor tools may also offer **CFC (Continuous Function Chart)**, a free-placement graphical language with explicit execution order. It is a vendor extension in some environments, not a language of the standard.

#### The Same Logic in Each Language

A motor seal-in circuit: the motor runs when start is pressed, keeps running through a latch, and stops when the stop circuit opens or a fault occurs.

**Ladder Diagram (LD)**

```plaintext
|----[ StartPB ]----+----[ StopOK ]----[/ Fault ]----( Run )----|
|                   |
|----[   Run   ]----+
```

`[ ]` is a normally-open contact (passes power when the variable is TRUE), `[/ ]` is a normally-closed contact (passes power when the variable is FALSE), and `( )` is a coil that writes the rung result to the variable.

**Function Block Diagram (FBD)**

```plaintext
StartPB ---+
|>=1 (OR)---+
Run -------+            |
|& (AND)---- Run
StopOK -----------------+
|
Fault ----[NOT]---------+
```

**Structured Text (ST)**

```iecst
Run := (StartPB OR Run) AND StopOK AND NOT Fault;
```

**Instruction List (IL, deprecated)**

```plaintext
LD    StartPB
OR    Run
AND   StopOK
ANDN  Fault
ST    Run
```

IL operates on an implicit accumulator ("current result"). `ANDN` means AND with the negated operand.

**Sequential Function Chart (SFC)** models the same machine at sequence level: steps for Idle, Running, Faulted, with transitions between them. See the SFC section below.

### Structured Text in Depth

#### Operator Precedence (highest to lowest)

| Level | Operators |
| --- | --- |
| 1 | Parentheses `( )` |
| 2 | Function and method calls |
| 3 | Exponentiation `**` |
| 4 | Negation `-`, complement `NOT` |
| 5 | `*`, `/`, `MOD` |
| 6 | `+`, `-` |
| 7 | `<`, `>`, `<=`, `>=` |
| 8 | `=`, `<>` |
| 9 | `AND`, `&` |
| 10 | `XOR` |
| 11 | `OR` |

Use explicit parentheses when mixing operators. For example, `A AND B OR C` evaluates as `(A AND B) OR C`.

#### Control Statements

```iecst
// Selection
IF Temperature > 80.0 THEN
    CoolingOn := TRUE;
ELSIF Temperature < 70.0 THEN
    CoolingOn := FALSE;
ELSE
    ;   // empty statement: keep current state
END_IF;

CASE Mode OF
    0:        HandleManual();
    1, 2:     HandleAuto();
    10..19:   HandleService();
ELSE
    HandleUnknown();
END_CASE;

// Iteration (bounded loops only in PLC code)
FOR i := 0 TO 9 BY 1 DO
    Sum := Sum + Samples[i];
END_FOR;

WHILE Index < Count AND NOT Found DO
    IF Table[Index] = Target THEN
        Found := TRUE;
    ELSE
        Index := Index + 1;
    END_IF;
END_WHILE;

REPEAT
    Attempts := Attempts + 1;
UNTIL Attempts >= 3
END_REPEAT;

// Loop control: EXIT leaves the loop, CONTINUE (3rd edition) skips to the next iteration
FOR i := 0 TO 99 DO
    IF Items[i].Skip THEN CONTINUE; END_IF;
    IF Items[i].Done THEN EXIT; END_IF;
END_FOR;

// RETURN leaves the POU early
IF NOT Enable THEN RETURN; END_IF;
```

Loops execute completely within one task invocation. Their worst-case iteration count adds directly to the task's execution time, so unbounded or condition-dependent loops are risky. A loop that waits for an input to change cannot work, because inputs are updated only between task executions.

#### Calling Function Blocks and Functions

```iecst
VAR
    Delay : TON;
    Edge  : R_TRIG;
END_VAR

// Formal call: parameters named, order irrelevant (preferred)
Delay(IN := Start, PT := T#5s);
Edge(CLK := Start);

// Reading outputs after the call
IF Delay.Q THEN Done := TRUE; END_IF;

// Function call returns a value
Scaled := FC_Scale(Raw := AI0, RawMin := 0, RawMax := 27648, EuMin := 0.0, EuMax := 100.0);
```

Function block instances **must be called every scan** where their state needs updating. A timer instance called only inside a branch that is sometimes skipped will not update as expected.

### Ladder Diagram in Depth

| Element | Meaning |
| --- | --- |
| Power rails | Left rail represents TRUE; right rail is the return |
| Normally open contact `[ ]` | Passes power when its variable is TRUE |
| Normally closed contact `[/]` | Passes power when its variable is FALSE |
| Rising edge contact `[P]` | Passes power for one execution on FALSE to TRUE |
| Falling edge contact `[N]` | Passes power for one execution on TRUE to FALSE |
| Coil `( )` | Writes rung state to a BOOL |
| Negated coil `(/)` | Writes the inverse |
| Set coil `(S)` | Latches TRUE until reset |
| Reset coil `(R)` | Latches FALSE |
| Function / FB boxes | Called inside rungs; `EN` input enables execution, `ENO` output indicates successful execution |

A rung is evaluated left to right and top to bottom. Parallel branches are OR, serial contacts are AND. Practices:

- One coil per output variable (avoid duplicate coils, since the last one evaluated wins).
- Prefer set/reset only where the latch behavior is intended and clearly documented.
- Keep rungs short enough to troubleshoot online.

### Function Block Diagram in Depth

FBD connects block outputs to block inputs with signal lines. Key properties:

- **Execution order** follows data dependencies. Where dependencies do not fix the order, the tool assigns an order (often by network position) that users can usually inspect and sometimes override. Do not rely on an implicit order.
- **Feedback loops** (a block output wired back into an earlier input) introduce one-execution delays, so they should be made explicit with a feedback variable.
- `EN`/`ENO` mechanisms enable or chain execution conditions, as in ladder logic.
- FBD is well suited to analog signal chains, for example: scaling, filtering, limiting, PID control, and selection.

### Sequential Function Chart in Depth

SFC organizes a sequential process into **steps**, **transitions**, and **actions**.

| Element | Description |
| --- | --- |
| **Step** | A state of the sequence. Active or inactive. One initial step is active at startup. |
| **Transition** | A Boolean condition that, when TRUE and all preceding steps are active, deactivates the preceding steps and activates the following steps. |
| **Action** | Logic executed in connection with a step, written in any IEC language. |
| **Action qualifier** | Defines when and how long an action executes relative to step activity. |
| **Alternative branch (selection)** | Only one path is taken, chosen by transition conditions. |
| **Simultaneous branch (parallel)** | All paths activate together and rejoin when all complete. |

**Action qualifiers**

| Qualifier | Meaning |
| --- | --- |
| `N` | Non-stored: active while the step is active |
| `S` | Set (stored): becomes active, stays until reset |
| `R` | Reset: overrides and clears a stored action |
| `L` | Time-limited: active for a given duration, at most while the step is active |
| `D` | Time-delayed: starts after a delay if the step is still active |
| `P` | Pulse: executes once when the step activates |
| `SD`, `DS`, `SL` | Combinations of stored with delayed or limited behavior |
| `P1`, `P0` | Pulse on step activation / deactivation (third edition) |

**Example: fill and mix sequence**

```mermaid
stateDiagram-v2
    [*] --> S_Init
    S_Init --> S_Fill: StartCmd AND TankEmpty
    S_Fill --> S_Mix: LevelHigh
    S_Fill --> S_Fault: FillTimeout
    S_Mix --> S_Drain: MixTimer elapsed
    S_Drain --> S_Init: TankEmpty
    S_Fault --> S_Init: AckFault
```

Each state corresponds to an SFC step. The edge labels correspond to transition conditions. Actions attached to steps would, for example, open the fill valve (`N` qualifier on S_Fill), start the mixer (`N` on S_Mix), or pulse a batch counter (`P` on S_Drain).

The standard also defines a **textual SFC form**, shown here for illustration (tool support for editing SFC as text is uncommon, since most environments use a graphical editor):

```plaintext
INITIAL_STEP Init:
END_STEP

STEP Fill:
    FillValveAct(N);
END_STEP

TRANSITION FROM Init TO Fill := StartCmd AND TankEmpty;
END_TRANSITION

TRANSITION FROM Fill TO Mix := LevelHigh;
END_TRANSITION

ACTION FillValveAct:
    FillValve := TRUE;
END_ACTION
```

**Design guidance**

- Keep transitions free of side effects (no assignments inside transition conditions).
- Make sequences resettable and define behavior on abort or fault.
- Limit SFC nesting and parallel branches to what operators can follow.
- SFC implementations in practice include vendor-specific details (for example, Siemens GRAPH differs from the standard SFC in structure and features).

### Standard Function Blocks and Functions

#### Timers

| FB | Behavior |
| --- | --- |
| `TON` (on-delay) | `Q` goes TRUE after `IN` has been TRUE for `PT`; resets when `IN` goes FALSE |
| `TOF` (off-delay) | `Q` goes TRUE with `IN`; falls `PT` after `IN` goes FALSE |
| `TP` (pulse) | A rising edge on `IN` produces a pulse of duration `PT` on `Q`, regardless of `IN` afterward |

All timers expose `ET` (elapsed time). Timer resolution in practice is bounded by the task cycle time, because elapsed time is evaluated when the instance is called.

#### Counters

| FB | Behavior |
| --- | --- |
| `CTU` | Counts up on rising edge of `CU`; `R` resets; `Q` TRUE when `CV >= PV` |
| `CTD` | Counts down on rising edge of `CD`; `LD` loads `PV`; `Q` TRUE when `CV <= 0` |
| `CTUD` | Up/down counter with `QU` and `QD` outputs |

#### Edge Detection and Bistables

| FB | Behavior |
| --- | --- |
| `R_TRIG` | `Q` is TRUE for one execution when `CLK` changes FALSE to TRUE |
| `F_TRIG` | `Q` is TRUE for one execution when `CLK` changes TRUE to FALSE |
| `SR` | Set-dominant bistable (`S1`, `R` inputs, `Q1` output) |
| `RS` | Reset-dominant bistable (`S`, `R1` inputs, `Q1` output) |

#### Standard Functions (selection)

| Group | Examples |
| --- | --- |
| Numeric | `ABS`, `SQRT`, `LN`, `LOG`, `EXP`, `SIN`, `COS`, `TAN`, `ATAN` |
| Arithmetic | `ADD`, `SUB`, `MUL`, `DIV`, `MOD`, `EXPT` |
| Selection | `SEL`, `MAX`, `MIN`, `LIMIT`, `MUX` |
| Comparison | `GT`, `GE`, `EQ`, `LE`, `LT`, `NE` |
| Bit shift and rotate | `SHL`, `SHR`, `ROL`, `ROR` |
| String | `LEN`, `LEFT`, `RIGHT`, `MID`, `CONCAT`, `INSERT`, `DELETE`, `REPLACE`, `FIND` |
| Conversion | `*_TO_*` (for example `INT_TO_REAL`), `TRUNC`, `BCD_TO_INT` |

Exact set, naming of conversions, and rounding or overflow behavior can vary by vendor.

### Example: State Machine Function Block in ST

A reusable fill/mix controller implementing the sequence above, with output logic in one place (single writer per output) and state transitions in a `CASE` statement:

```iecst
TYPE E_FillMixState :
(
    Idle     := 0,
    Filling  := 10,
    Mixing   := 20,
    Draining := 30,
    Faulted  := 90
);
END_TYPE

FUNCTION_BLOCK FB_FillMix
VAR_INPUT
    Start      : BOOL;
    Abort      : BOOL;
    AckFault   : BOOL;
    LevelHigh  : BOOL;
    TankEmpty  : BOOL;
    MixTime    : TIME := T#30s;
    FillMaxTime: TIME := T#120s;
END_VAR
VAR_OUTPUT
    FillValve  : BOOL;
    DrainValve : BOOL;
    Mixer      : BOOL;
    Busy       : BOOL;
    State      : E_FillMixState;
END_VAR
VAR
    StartEdge : R_TRIG;
    AckEdge   : R_TRIG;
    MixTmr    : TON;
    FillTmr   : TON;
END_VAR

StartEdge(CLK := Start);
AckEdge(CLK := AckFault);

// Supervision timers run only in their respective states
FillTmr(IN := (State = E_FillMixState#Filling), PT := FillMaxTime);
MixTmr(IN := (State = E_FillMixState#Mixing), PT := MixTime);

// State transitions
IF Abort THEN
    State := E_FillMixState#Idle;
ELSE
    CASE State OF
        E_FillMixState#Idle:
            IF StartEdge.Q AND TankEmpty THEN
                State := E_FillMixState#Filling;
            END_IF;

        E_FillMixState#Filling:
            IF LevelHigh THEN
                State := E_FillMixState#Mixing;
            ELSIF FillTmr.Q THEN
                State := E_FillMixState#Faulted;
            END_IF;

        E_FillMixState#Mixing:
            IF MixTmr.Q THEN
                State := E_FillMixState#Draining;
            END_IF;

        E_FillMixState#Draining:
            IF TankEmpty THEN
                State := E_FillMixState#Idle;
            END_IF;

        E_FillMixState#Faulted:
            IF AckEdge.Q THEN
                State := E_FillMixState#Idle;
            END_IF;
    END_CASE;
END_IF;

// Outputs derived from state in exactly one place
FillValve  := (State = E_FillMixState#Filling);
Mixer      := (State = E_FillMixState#Mixing);
DrainValve := (State = E_FillMixState#Draining);
Busy       := (State <> E_FillMixState#Idle) AND (State <> E_FillMixState#Faulted);
END_FUNCTION_BLOCK
```

Notes: enumerated-type qualified names (`E_FillMixState#Filling`) are supported by the standard, but some toolchains accept or require different qualification syntax. The `Abort` branch deliberately overrides all other transitions, which is a design decision to document for operators.

### Object-Oriented Features (Third Edition)

The third edition adds classes, methods, interfaces, inheritance, and polymorphism. Support differs significantly across vendors: CODESYS-based systems and TwinCAT implement them widely, while other platforms support a subset or none.

```iecst
INTERFACE I_Actuator
    METHOD Open  : BOOL END_METHOD
    METHOD Close : BOOL END_METHOD
END_INTERFACE

FUNCTION_BLOCK FB_SolenoidValve IMPLEMENTS I_Actuator
VAR_OUTPUT
    Coil : BOOL;
END_VAR

METHOD Open : BOOL
    Coil := TRUE;
    Open := TRUE;
END_METHOD

METHOD Close : BOOL
    Coil := FALSE;
    Close := TRUE;
END_METHOD
END_FUNCTION_BLOCK

FUNCTION_BLOCK FB_MotorValve EXTENDS FB_BaseValve IMPLEMENTS I_Actuator
// Inherits state and behavior from FB_BaseValve; overrides or implements methods as needed
END_FUNCTION_BLOCK
```

Polymorphic use through the interface:

```iecst
VAR
    valveA    : FB_SolenoidValve;
    valveB    : FB_MotorValve;
    actuators : ARRAY[1..2] OF I_Actuator;
    i         : INT;
END_VAR

actuators[1] := valveA;
actuators[2] := valveB;

FOR i := 1 TO 2 DO
    actuators[i].Open();
END_FOR;
```

In graphical IDEs, methods are often edited as separate objects attached to a function block rather than in a single text file, so the textual layout above is a conceptual representation. Features usually described with the object-oriented model include access specifiers (`PUBLIC`, `PRIVATE`, `PROTECTED`, `INTERNAL`), `ABSTRACT`, `FINAL`, `THIS`, and `SUPER`. Also introduced were **references** (`REF_TO`, `REF()`, dereference `^`, `NULL`) and **namespaces** to avoid name collisions between libraries. Pointer and reference usage must be handled carefully in safety-related or real-time code, and many coding standards restrict it.

### Example: Motion Control with PLCopen Function Blocks

PLCopen Motion Control defines standard function blocks for axis control. They follow a consistent **Execute / Done / Busy / Error** handshake: `Execute` is edge-triggered, and the block reports completion or failure through its outputs.

```iecst
PROGRAM Pick_Axis
VAR
    axis1     : AXIS_REF;          // vendor-provided axis reference type
    power     : MC_Power;
    moveAbs   : MC_MoveAbsolute;
    reset     : MC_Reset;

    Step      : INT := 0;
    PickPos   : LREAL := 250.0;
    PlacePos  : LREAL := 10.0;
    ErrorFlag : BOOL;
END_VAR

power(Axis := axis1, Enable := TRUE,
      Enable_Positive := TRUE, Enable_Negative := TRUE);

CASE Step OF
    0:  // Wait for power
        IF power.Status THEN Step := 10; END_IF;

    10: // Command move to pick position
        moveAbs(Axis := axis1, Execute := TRUE, Position := PickPos,
                Velocity := 100.0, Acceleration := 500.0,
                Deceleration := 500.0, Jerk := 0.0);
        IF moveAbs.Done THEN
            moveAbs(Axis := axis1, Execute := FALSE);   // re-arm for the next command
            Step := 20;
        ELSIF moveAbs.Error THEN
            ErrorFlag := TRUE;
            moveAbs(Axis := axis1, Execute := FALSE);
            Step := 99;
        END_IF;

    20: // Command move to place position
        moveAbs(Axis := axis1, Execute := TRUE, Position := PlacePos,
                Velocity := 100.0, Acceleration := 500.0,
                Deceleration := 500.0, Jerk := 0.0);
        IF moveAbs.Done THEN
            moveAbs(Axis := axis1, Execute := FALSE);
            Step := 10;
        ELSIF moveAbs.Error THEN
            ErrorFlag := TRUE;
            moveAbs(Axis := axis1, Execute := FALSE);
            Step := 99;
        END_IF;

    99: // Error handling
        reset(Axis := axis1, Execute := TRUE);
        IF NOT reset.Busy AND reset.Done THEN
            reset(Axis := axis1, Execute := FALSE);
            ErrorFlag := FALSE;
            Step := 0;
        END_IF;
END_CASE;
END_PROGRAM
```

Naming (`AXIS_REF`, parameter lists, `Status` outputs) follows the PLCopen specification, but exact types, optional parameters, and buffer modes depend on the vendor library. The block must be called every cycle so that it can update `Done`, `Busy`, and `Error`.

### Example: Unit-Testing a Function Block in ST

A scan-by-scan test harness steps through scenarios, one per execution. This pattern runs in a simulator or on the target, and many environments provide dedicated frameworks (for example, test managers or open-source libraries such as TcUnit for TwinCAT) [availability and features depend on the toolchain].

```iecst
FUNCTION_BLOCK FB_Hysteresis
VAR_INPUT
    Value    : REAL;
    OnLevel  : REAL;
    OffLevel : REAL;
END_VAR
VAR_OUTPUT
    Out : BOOL;
END_VAR

IF Value >= OnLevel THEN
    Out := TRUE;
ELSIF Value <= OffLevel THEN
    Out := FALSE;
END_IF;
END_FUNCTION_BLOCK

PROGRAM Test_Hysteresis
VAR
    uut    : FB_Hysteresis;
    Step   : INT := 0;
    Failed : BOOL := FALSE;
    Done   : BOOL := FALSE;
    Passed : BOOL := FALSE;
END_VAR

CASE Step OF
    0:  // Below band: output must be off
        uut(Value := 20.0, OnLevel := 30.0, OffLevel := 25.0);
        Failed := Failed OR uut.Out;
        Step := 1;
    1:  // Above on-level: output must turn on
        uut(Value := 31.0, OnLevel := 30.0, OffLevel := 25.0);
        Failed := Failed OR NOT uut.Out;
        Step := 2;
    2:  // Inside the band: output must hold TRUE
        uut(Value := 27.0, OnLevel := 30.0, OffLevel := 25.0);
        Failed := Failed OR NOT uut.Out;
        Step := 3;
    3:  // Below off-level: output must turn off
        uut(Value := 24.0, OnLevel := 30.0, OffLevel := 25.0);
        Failed := Failed OR uut.Out;
        Step := 4;
    4:
        Passed := NOT Failed;
        Done := TRUE;
END_CASE;
END_PROGRAM
```

### Language Selection Guidance

| Task | Suggested Language | Reason |
| --- | --- | --- |
| Interlocks, permissives, simple discrete logic | LD or ST | Readable for maintenance staff, easy online monitoring |
| Analog scaling, filtering, PID chains | FBD or ST | Signal flow clarity, reusable blocks |
| Data handling, arrays, recipes, string processing | ST | Loops, structures, expressions |
| Machine sequences and startup/shutdown | SFC or ST state machine | Explicit states and transitions |
| Reusable libraries and framework code | ST (with OOP where supported) | Encapsulation, testability, text-based version control |
| Legacy maintenance of IL code | IL | Only where migration is not yet feasible |

Mixing languages by strength is common: for instance, an SFC for the overall sequence, ST for actions and calculations, and LD for safety-adjacent interlock displays. Team standards should define which languages are used for which POU categories so that maintainers know what to expect.

### Vendor Dialects and Interoperability

| Platform (typical) | Languages commonly offered | Notable differences |
| --- | --- | --- |
| CODESYS and derivatives | LD, FBD, ST, IL, SFC, CFC | Broad OOP support; many OEM controllers use this base |
| Beckhoff TwinCAT 3 | LD, FBD, ST, IL, SFC, CFC | CODESYS-style language set with extensive OOP, tight PC and real-time integration |
| Siemens TIA Portal | LAD, FBD, SCL (ST-based), STL (IL-like, availability depends on CPU family), GRAPH (SFC-like) | Block-based project structure (OB, FB, FC, DB); optimized data access; PLC data types differ in details |
| Rockwell Studio 5000 (Logix) | LD, FBD, ST, SFC | Tag-based memory, Add-On Instructions, program/routine organization; IL not supported |
| Mitsubishi GX Works3, Omron Sysmac Studio, others | LD, ST, FBD, SFC (varies) | Vendor-specific libraries, device memory conventions |

This table is a general summary. Language availability and features vary by product family and software version, so confirm against current vendor documentation.

**Portability strategies**

- Keep business logic in standard-conformant ST and function blocks, with a thin hardware-abstraction layer for I/O and vendor libraries.
- Use **PLCopen XML** export and import for migration, accepting that vendor-specific libraries, pragmas, hardware configuration, and safety programs generally do not transfer automatically.
- Avoid vendor-specific extensions in core libraries, or isolate them behind interfaces.
- Test ported code thoroughly: differences in rounding, overflow handling, string length defaults, initialization order, and timer behavior can change results.

### Coding Practices

1. **Use symbolic names** and a single I/O mapping layer instead of scattered direct addresses.
2. **Encapsulate** logic in function blocks with clear inputs, outputs, and documented behavior.
3. **Prefer FB instances over global variables** for state; limit globals to shared data and configuration.
4. **Write each output in one place** to avoid last-write-wins surprises.
5. **Use edge detection** (`R_TRIG`, `F_TRIG`) for once-per-event actions.
6. **Avoid blocking loops** and keep loop bounds explicit and small.
7. **Make conversions explicit** and guard divisions, array indices, and string operations.
8. **Define initialization and retention** explicitly for every persistent variable.
9. **Do not share timer or counter instances** between independent functions.
10. **Declare constants** with `CONSTANT` and use enumerations instead of magic numbers.
11. **Follow PLCopen coding guidelines** or an internal standard for naming, structure, comments, and complexity limits.
12. **Version control** projects in text-friendly formats (PLCopen XML or native text export where available) and review changes.

### Common Pitfalls

- Using IL in new projects despite its deprecation.
- Duplicate coils or multiple assignments to the same output.
- Comparing `REAL` values with `=` after computation.
- Silent integer overflow or truncation in conversions and arithmetic.
- Calling an FB instance conditionally, so timers and edge detectors miss updates.
- Confusing `VAR` (persistent in FBs and programs) with `VAR_TEMP` (reinitialized each call), leading to stale or lost state.
- Assuming default `STRING` length is large enough (many toolchains default to 80 characters).
- Modifying a `FOR` loop counter inside the loop body.
- Relying on implicit FBD execution order or on feedback without an explicit variable.
- Assuming identical behavior for restart, retention, and overflow across vendors.
- Placing side effects inside SFC transition conditions.
- Writing OOP-heavy code that the target runtime or the maintenance team cannot support.

**Conclusion**

IEC 61131-3 provides the common language framework of industrial automation: a defined software model, a typed variable system, standard function blocks, and five complementary languages. Effective use means choosing the right language for each task (LD and FBD for visible signal logic, ST for algorithms and libraries, SFC for sequences), structuring programs as well-encapsulated function blocks, applying disciplined coding rules, and treating vendor differences as a known risk managed through abstraction layers and testing. Because every PLC executes these programs in a cyclic, sampled manner, language-level constructs such as edge detection, bounded loops, state machines, and single-writer outputs are the idioms that turn the standard into reliable control software.

**Related Topics**

- PLCopen coding guidelines and static analysis for IEC 61131-3 code
- PLCopen Motion Control and PLCopen Safety function blocks
- IEC 61131-3 object-oriented programming patterns (interfaces, inheritance, dependency injection for I/O)
- PLCopen XML (IEC 61131-10) import, export, and migration workflows
- IEC 61499 function blocks and distributed event-driven control
- State machine frameworks and PackML for machine sequencing
- Unit testing and simulation for PLC code (test frameworks, virtual commissioning)
- Version control, code review, and CI/CD for PLC projects
- Structured text for numerical algorithms (PID, filtering, interpolation)
- Safety programming (ISO 13849, IEC 61508) with certified function blocks