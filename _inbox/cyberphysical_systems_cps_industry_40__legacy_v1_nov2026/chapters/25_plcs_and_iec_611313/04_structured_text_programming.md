## Structured Text Programming


### Overview

Structured Text (ST) is a high-level, textual programming language defined in IEC 61131-3. Its syntax descends from Pascal and Ada, and it provides assignments, conditionals, loops, function and function block invocations, and strongly typed data structures. ST is the language of choice in PLC projects for algorithms, mathematical computation, string and array handling, state machines, communication handling, and reusable library code. In Cyber-Physical Systems (CPS) and Industry 4.0, ST is also the natural bridge between control engineering and software engineering practice, since it supports version control with plain-text diffs, code review, unit testing frameworks, and object-oriented extensions.

ST executes inside the PLC **scan cycle**: inputs are copied into an input image, program statements execute sequentially, and results are copied to the output image. Statement order within a program organization unit therefore determines behavior, and a value read before it is written in the same scan carries the previous scan's value.

**Key Points**

- ST is a **strongly typed, procedural** language with statements terminated by semicolons.
- It is **case-insensitive** for keywords and identifiers under the standard.
- It supports `IF`, `CASE`, `FOR`, `WHILE`, `REPEAT`, `EXIT`, `CONTINUE` (3rd edition), and `RETURN`.
- Function blocks are invoked with named parameter assignment, and each use needs its own instance.
- IEC 61131-3 standardizes the core language, while data type support, extensions, and some behaviors vary by vendor and firmware version.

---

### Language Fundamentals

#### Program Structure

An ST program unit consists of a **declaration section** followed by a **statement body**.

```iecst
PROGRAM Example
VAR
    Counter   : INT := 0;       // Local variable with initial value
    Enable    : BOOL;
END_VAR

// Statement body
IF Enable THEN
    Counter := Counter + 1;
END_IF;
END_PROGRAM
```

#### Program Organization Units (POUs)

| POU | Keyword pair | State | Typical use |
| --- | --- | --- | --- |
| **Program** | `PROGRAM` / `END_PROGRAM` | Retains variables between scans | Top-level logic assigned to a task |
| **Function Block** | `FUNCTION_BLOCK` / `END_FUNCTION_BLOCK` | Per-instance internal state | Motors, valves, PID wrappers, state machines |
| **Function** | `FUNCTION` / `END_FUNCTION` | Stateless | Scaling, limit checks, conversions |

#### Comments and Lexical Elements

```iecst
(* Block comment, may span multiple lines *)
// Single-line comment (supported by most tools; part of the 3rd edition)
Value := 10;   // Statements end with a semicolon
```

Block comments with `(* ... *)` are universal. The `//` form is widely supported, though older tools may not accept it.

#### Variable Declaration Sections

| Section | Purpose |
| --- | --- |
| `VAR` | Local variables |
| `VAR_INPUT` | Parameters passed into a POU |
| `VAR_OUTPUT` | Values returned from a POU |
| `VAR_IN_OUT` | Parameters passed by reference (read and write) |
| `VAR_GLOBAL` | Global variables |
| `VAR_EXTERNAL` | References to global variables |
| `VAR_TEMP` | Temporary variables, reinitialized on each call |
| `VAR CONSTANT` | Read-only constants |
| `VAR RETAIN` | Values preserved across power cycles (warm restart semantics vary by vendor) |

#### Direct Addressing

```iecst
VAR
    Start_PB  AT %IX0.0 : BOOL;    // Input bit
    Motor     AT %QX0.0 : BOOL;    // Output bit
    Temp_Raw  AT %IW2   : INT;     // Input word
    Setpoint  AT %MW10  : REAL;    // Memory word
END_VAR
```

Symbolic names are preferred, and direct addresses should be confined to one I/O mapping location for portability. Address formats differ across vendors, and some platforms use tag-based addressing instead.

---

### Data Types

#### Elementary Types

| Category | Types | Typical range or note |
| --- | --- | --- |
| **Boolean** | `BOOL` | `FALSE` / `TRUE` |
| **Bit strings** | `BYTE`, `WORD`, `DWORD`, `LWORD` | 8, 16, 32, 64 bits |
| **Signed integers** | `SINT`, `INT`, `DINT`, `LINT` | 8, 16, 32, 64 bits |
| **Unsigned integers** | `USINT`, `UINT`, `UDINT`, `ULINT` | 8, 16, 32, 64 bits |
| **Floating point** | `REAL`, `LREAL` | 32-bit and 64-bit IEEE 754 |
| **Time and date** | `TIME`, `DATE`, `TIME_OF_DAY` (`TOD`), `DATE_AND_TIME` (`DT`) | Literals such as `T#5s`, `T#1h30m` |
| **Strings** | `STRING`, `WSTRING` | Single-byte and wide characters |

The range of a signed $n$-bit integer is:

$$-2^{n-1} \le x \le 2^{n-1} - 1$$

For example, `INT` (16-bit) spans $-32768$ to $32767$. Overflow behavior (wraparound versus fault) varies by platform [Unverified for any given CPU; consult the vendor documentation].

#### Literals

```iecst
Flag    := TRUE;
Count   := 16#FF;          // Hexadecimal literal (255)
Mask    := 2#1010_0101;    // Binary literal with separator
Ratio   := 3.14;           // REAL literal
Delay   := T#2s500ms;      // TIME literal
Name    := 'Pump_01';      // STRING literal
Typed   := INT#100;        // Typed literal
```

#### Derived Types

```iecst
TYPE
    // Enumeration
    E_State : (IDLE, STARTING, RUNNING, STOPPING, FAULT);

    // Subrange
    T_Percent : INT (0..100);

    // Array
    T_Temps : ARRAY[1..8] OF REAL;

    // Structure
    ST_Motor :
    STRUCT
        Run       : BOOL;
        Speed_Ref : REAL;
        Current   : REAL;
        Hours     : UDINT;
    END_STRUCT;
END_TYPE
```

Structures group related data (a motor record, a recipe, a message), and arrays of structures are the foundation of recipe handling, batch logging, and equipment templates.

#### Type Conversion

IEC 61131-3 is strongly typed, so mixing types requires **explicit conversion**.

```iecst
RealVal := INT_TO_REAL(IntVal);
IntVal  := REAL_TO_INT(RealVal);     // Rounding behavior is implementation-defined in some tools
TimeVal := DINT_TO_TIME(Ms);
```

Many modern tools support implicit widening conversions (for example `INT` to `DINT` or `REAL`) in some contexts. Explicit conversion is the safer, more portable practice.

---

### Operators and Expressions

#### Operator Precedence (Highest to Lowest)

| Precedence | Operator | Description |
| --- | --- | --- |
| 1 | `( )` | Parenthesization |
| 2 | `Function( )` | Function evaluation |
| 3 | `**` | Exponentiation |
| 4 | `-` (unary), `NOT` | Negation, complement |
| 5 | `*`, `/`, `MOD` | Multiply, divide, modulo |
| 6 | `+`, `-` | Add, subtract |
| 7 | `<`, `>`, `<=`, `>=` | Relational |
| 8 | `=`, `<>` | Equality, inequality |
| 9 | `AND`, `&` | Boolean AND |
| 10 | `XOR` | Boolean exclusive OR |
| 11 | `OR` | Boolean OR |

Use parentheses liberally to make intent explicit.

```iecst
Result := (A + B) * C;                  // Arithmetic
Permit := Start AND NOT Fault OR Manual;   // Parsed as (Start AND NOT Fault) OR Manual
```

#### Short-Circuit Evaluation

The standard does not require Boolean short-circuit evaluation, and behavior varies between implementations. Do not depend on it to guard unsafe operations.

```iecst
// Unsafe: Arr[Idx] may be evaluated even if Idx is out of range
IF (Idx <= 10) AND (Arr[Idx] > 5) THEN ...

// Safer: nest the conditions
IF Idx <= 10 THEN
    IF Arr[Idx] > 5 THEN
        ...
    END_IF;
END_IF;
```

---

### Control Statements

#### IF / ELSIF / ELSE

```iecst
IF Level > 90.0 THEN
    Alarm := TRUE;
ELSIF Level < 10.0 THEN
    LowAlarm := TRUE;
ELSE
    Alarm := FALSE;
    LowAlarm := FALSE;
END_IF;
```

#### CASE

```iecst
CASE State OF
    0:          Output := FALSE;
    1, 2:       Output := TRUE;
    3..5:       Output := Flag;       // Range of values
ELSE
    Output := FALSE;                  // Default branch
END_CASE;
```

`CASE` is the standard construct for state machines when combined with an enumeration.

#### FOR

```iecst
Sum := 0;
FOR i := 1 TO 10 BY 1 DO
    Sum := Sum + Data[i];
END_FOR;
```

#### WHILE and REPEAT

```iecst
WHILE Index < 100 AND NOT Found DO
    IF Table[Index] = Target THEN
        Found := TRUE;
    ELSE
        Index := Index + 1;
    END_IF;
END_WHILE;

REPEAT
    Attempts := Attempts + 1;
UNTIL Success OR Attempts >= 3
END_REPEAT;
```

- `WHILE` tests the condition before each iteration, while `REPEAT` tests after, so it executes at least once.
- `EXIT` terminates the innermost loop, and `CONTINUE` (3rd edition) skips to the next iteration. Support varies by tool.

**Key Points**

- Every loop executes **within a single scan**. A long or unbounded loop increases scan time and can trigger the **watchdog** fault.
- Always bound loops by a fixed maximum iteration count. Spread large workloads across scans using an index that advances a few elements per cycle.

#### RETURN

`RETURN` exits the current POU immediately, which is useful for guard clauses.

```iecst
IF NOT Enable THEN
    Output := 0.0;
    RETURN;
END_IF;
```

---

### Calling Functions and Function Blocks

#### Functions

```iecst
Clamped := LIMIT(MN := 0.0, IN := Raw, MX := 100.0);
Larger  := MAX(A, B);
Chosen  := SEL(G := UseAlt, IN0 := ValA, IN1 := ValB);
Pick    := MUX(K := Index, IN0 := V0, IN1 := V1, IN2 := V2);
```

Functions are stateless: the output depends only on inputs at the time of the call.

#### Function Blocks

A function block requires a declared **instance**, and the instance stores the state between calls.

```iecst
PROGRAM Timing
VAR
    StartTimer : TON;
    BtnEdge    : R_TRIG;
    PartCount  : CTU;
    Start_PB   : BOOL;
    Photoeye   : BOOL;
    Reset_PB   : BOOL;
END_VAR

BtnEdge(CLK := Start_PB);

StartTimer(IN := BtnEdge.Q, PT := T#3s);

PartCount(CU := Photoeye, R := Reset_PB, PV := 10);

IF StartTimer.Q THEN
    // Delay elapsed
END_IF;

IF PartCount.Q THEN
    // Batch complete, CV >= PV
END_IF;
END_PROGRAM
```

Outputs are accessed as `Instance.Output`. **Each logical use needs its own instance**, otherwise two uses corrupt each other's state.

#### Standard Function Blocks

| FB | Purpose | Key pins |
| --- | --- | --- |
| `TON` / `TOF` / `TP` | On-delay, off-delay, pulse timers | `IN`, `PT`, `Q`, `ET` |
| `CTU` / `CTD` / `CTUD` | Counters | `CU`/`CD`, `R`/`LD`, `PV`, `Q`, `CV` |
| `R_TRIG` / `F_TRIG` | Rising and falling edge detection | `CLK`, `Q` |
| `SR` / `RS` | Set-dominant and reset-dominant bistables | `SET`/`SET1`, `RESET`/`RESET1`, `Q1` |

Timers and counters are updated only when the instance is called, so timer resolution is bounded by the execution period of the task. Call a timer **every scan**, not conditionally inside an `IF`, otherwise its elapsed time and edge detection will not behave as expected.

```iecst
// Incorrect: timer only called when Enable is TRUE, so it never sees IN go FALSE
IF Enable THEN
    T1(IN := Cond, PT := T#5s);
END_IF;

// Correct: call every scan and gate the result
T1(IN := Enable AND Cond, PT := T#5s);
```

---

### Writing Function Blocks

```iecst
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    Start      : BOOL;
    Stop_OK    : BOOL;    // TRUE when stop circuit healthy
    Fault_OK   : BOOL;    // TRUE when drive healthy
    Feedback   : BOOL;    // Contactor auxiliary feedback
END_VAR
VAR_OUTPUT
    Run        : BOOL;
    Fail       : BOOL;
END_VAR
VAR
    StartEdge  : R_TRIG;
    FbTimer    : TON;
END_VAR

StartEdge(CLK := Start);

// Seal-in with permissives
Run := (StartEdge.Q OR Run) AND Stop_OK AND Fault_OK AND NOT Fail;

// Feedback supervision: contactor should follow command within 1 s
FbTimer(IN := Run AND NOT Feedback, PT := T#1s);
Fail := FbTimer.Q;
END_FUNCTION_BLOCK
```

Usage:

```iecst
VAR
    Conv1 : FB_Motor;
    Conv2 : FB_Motor;
END_VAR

Conv1(Start := Start1, Stop_OK := EStop_OK, Fault_OK := Drv1_OK, Feedback := K1_Aux);
Conv2(Start := Start2, Stop_OK := EStop_OK, Fault_OK := Drv2_OK, Feedback := K2_Aux);

Motor1 := Conv1.Run;
Motor2 := Conv2.Run;
```

#### Writing Functions

```iecst
FUNCTION ScaleAnalog : REAL
VAR_INPUT
    Raw     : INT;
    RawMin  : INT;
    RawMax  : INT;
    EuMin   : REAL;
    EuMax   : REAL;
END_VAR

IF RawMax = RawMin THEN
    ScaleAnalog := EuMin;      // Guard against divide-by-zero
    RETURN;
END_IF;

ScaleAnalog := EuMin + (INT_TO_REAL(Raw - RawMin) / INT_TO_REAL(RawMax - RawMin)) * (EuMax - EuMin);
END_FUNCTION
```

The scaling equation implemented:

$$EU = EU_{min} + \frac{Raw - Raw_{min}}{Raw_{max} - Raw_{min}}\,(EU_{max} - EU_{min})$$



---

### Object-Oriented Extensions (IEC 61131-3, 3rd Edition)

The 3rd edition adds object-oriented features to function blocks. Support depends on the vendor and the engineering tool [Unverified for any given toolchain].

| Feature | Description |
| --- | --- |
| **Methods** | Functions attached to a function block, with access to its state |
| **Properties** | Getter and setter accessors that look like variables |
| **Inheritance** | `EXTENDS` derives one function block from another |
| **Interfaces** | `INTERFACE` / `IMPLEMENTS` define contracts independent of implementation |
| **Access specifiers** | `PUBLIC`, `PRIVATE`, `PROTECTED`, `INTERNAL` |
| **Polymorphism** | Calls through an interface or base reference dispatch to the actual type |

```iecst
INTERFACE I_Device
    METHOD Start : BOOL
    END_METHOD
    METHOD Stop : BOOL
    END_METHOD
END_INTERFACE

FUNCTION_BLOCK FB_Valve IMPLEMENTS I_Device
VAR
    IsOpen : BOOL;
END_VAR

METHOD Start : BOOL
    IsOpen := TRUE;
    Start  := TRUE;
END_METHOD

METHOD Stop : BOOL
    IsOpen := FALSE;
    Stop   := TRUE;
END_METHOD
END_FUNCTION_BLOCK
```

Object-oriented design supports reusable equipment modules and device abstraction, which fits modular production concepts in Industry 4.0. Memory use and execution determinism should be validated on the target CPU, since dynamic dispatch and instance sizes can affect resource budgets.

---

### Core Programming Patterns

#### Pattern 1: State Machine with CASE

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> STARTING: StartCmd AND Permissive
    STARTING --> RUNNING: Feedback confirmed
    STARTING --> FAULT: Start timeout
    RUNNING --> STOPPING: StopCmd
    RUNNING --> FAULT: Fault detected
    STOPPING --> IDLE: Stopped confirmed
    FAULT --> IDLE: Reset AND Fault cleared
```

```iecst
TYPE E_State : (IDLE, STARTING, RUNNING, STOPPING, FAULT); END_TYPE

PROGRAM Sequencer
VAR
    State      : E_State := IDLE;
    StartTmr   : TON;
    StartCmd, StopCmd, Permissive, Feedback, FaultActive, Reset : BOOL;
    Drive_Run  : BOOL;
END_VAR

StartTmr(IN := (State = STARTING), PT := T#5s);

CASE State OF
    E_State.IDLE:
        Drive_Run := FALSE;
        IF StartCmd AND Permissive THEN
            State := E_State.STARTING;
        END_IF;

    E_State.STARTING:
        Drive_Run := TRUE;
        IF Feedback THEN
            State := E_State.RUNNING;
        ELSIF StartTmr.Q THEN
            State := E_State.FAULT;
        END_IF;

    E_State.RUNNING:
        IF StopCmd THEN
            State := E_State.STOPPING;
        ELSIF FaultActive THEN
            State := E_State.FAULT;
        END_IF;

    E_State.STOPPING:
        Drive_Run := FALSE;
        IF NOT Feedback THEN
            State := E_State.IDLE;
        END_IF;

    E_State.FAULT:
        Drive_Run := FALSE;
        IF Reset AND NOT FaultActive THEN
            State := E_State.IDLE;
        END_IF;
END_CASE;
END_PROGRAM
```

Enumeration qualification (`E_State.IDLE`) is supported by modern tools, and older tools may require unqualified names. Assign outputs in a single place per state to avoid conflicting writes.

#### Pattern 2: Discrete PID Controller

The textbook discrete (positional) PID law with sample time $T_s$:

$$u_k = K_p\,e_k + K_i\,T_s\sum_{j=0}^{k} e_j + K_d\,\frac{e_k - e_{k-1}}{T_s}$$

```iecst
FUNCTION_BLOCK FB_PID
VAR_INPUT
    SP, PV     : REAL;
    Kp, Ki, Kd : REAL;
    Ts         : REAL;       // Sample time in seconds
    OutMin     : REAL;
    OutMax     : REAL;
    Enable     : BOOL;
END_VAR
VAR_OUTPUT
    Out        : REAL;
END_VAR
VAR
    Err, PrevErr, Integral, Deriv, Raw : REAL;
END_VAR

IF NOT Enable OR Ts <= 0.0 THEN
    Integral := 0.0;
    PrevErr  := 0.0;
    Out      := 0.0;
    RETURN;
END_IF;

Err   := SP - PV;
Deriv := (Err - PrevErr) / Ts;
Raw   := Kp * Err + Ki * (Integral + Err * Ts) + Kd * Deriv;

// Conditional-integration anti-windup: only integrate when not saturated
IF (Raw > OutMin) AND (Raw < OutMax) THEN
    Integral := Integral + Err * Ts;
END_IF;

Out := LIMIT(MN := OutMin, IN := Kp * Err + Ki * Integral + Kd * Deriv, MX := OutMax);
PrevErr := Err;
END_FUNCTION_BLOCK
```

This is a teaching implementation. Production code typically adds derivative filtering, bumpless transfer, setpoint weighting, and output tracking. Vendor PID blocks differ in parameterization (gain versus proportional band, series versus parallel form), so verify conventions before substituting one for another. Run PID instances in a **fixed-interval cyclic task** so that $T_s$ is constant.

#### Pattern 3: Moving Average Filter with Arrays

```iecst
FUNCTION_BLOCK FB_MovAvg
VAR_INPUT
    In  : REAL;
END_VAR
VAR_OUTPUT
    Out : REAL;
END_VAR
VAR CONSTANT
    N : INT := 8;
END_VAR
VAR
    Buf  : ARRAY[0..7] OF REAL;
    Idx  : INT := 0;
    Sum  : REAL;
    i    : INT;
END_VAR

Buf[Idx] := In;
Idx := (Idx + 1) MOD N;

Sum := 0.0;
FOR i := 0 TO N - 1 DO
    Sum := Sum + Buf[i];
END_FOR;

Out := Sum / INT_TO_REAL(N);
END_FUNCTION_BLOCK
```

The filter computes:

$$\bar{x}_k = \frac{1}{N}\sum_{i=0}^{N-1} x_{k-i}$$

Until the buffer fills, the output is biased low because the buffer initializes to zero. Preload it on the first call if this matters.

#### Pattern 4: Recipe Handling with Structures

```iecst
TYPE ST_Recipe :
STRUCT
    Name      : STRING[20];
    Temp_SP   : REAL;
    Mix_Time  : TIME;
    Speed     : REAL;
END_STRUCT
END_TYPE

VAR
    Recipes   : ARRAY[1..10] OF ST_Recipe;
    Active    : ST_Recipe;
    RecipeNo  : INT;
END_VAR

IF RecipeNo >= 1 AND RecipeNo <= 10 THEN
    Active := Recipes[RecipeNo];     // Structure assignment copies all fields
END_IF;
```

Always range-check array indices. Out-of-range access behavior varies, with some platforms faulting the CPU and others reading adjacent memory.

#### Pattern 5: Rising-Edge Counter with Rollover Safety

```iecst
VAR
    Pulse     : R_TRIG;
    Total     : UDINT;
    Input_Sig : BOOL;
END_VAR

Pulse(CLK := Input_Sig);
IF Pulse.Q THEN
    IF Total < 4294967295 THEN      // UDINT maximum
        Total := Total + 1;
    END_IF;
END_IF;
```

Explicit saturation avoids silent wraparound where it would corrupt production totals.

---

### Execution, Timing, and Determinism

#### Scan-Aware Reasoning

```mermaid
flowchart TD
    A[Input scan: physical inputs copied to input image] --> B[Execute POUs in task order, statement by statement]
    B --> C[Output scan: output image copied to physical outputs]
    C --> D[Housekeeping and communications]
    D --> A
```

- Statements run in written order, so a value consumed before it is produced carries the previous scan's value.
- Physical outputs change only at the output scan. Assigning an output several times in one scan sends only the final value to the field.
- Edge-detection blocks and timers must be called once per scan with consistent conditions.

#### Task Assignment

```iecst
CONFIGURATION Plant
  RESOURCE CPU1 ON PLC
    TASK FastTask(INTERVAL := T#10ms, PRIORITY := 1);
    TASK SlowTask(INTERVAL := T#100ms, PRIORITY := 5);
    PROGRAM P_Control WITH FastTask : Sequencer;
    PROGRAM P_Log     WITH SlowTask : DataLogging;
  END_RESOURCE
END_CONFIGURATION
```

Higher-priority tasks may preempt lower-priority ones in preemptive implementations. Exact scheduling policy and I/O consistency between tasks are vendor-dependent.

**Execution-time budget**: for a cyclic task with period $T_{task}$, the worst-case execution time must satisfy:

$$WCET < T_{task}$$

In practice a margin is kept (for example, utilization below roughly 70 % is a common engineering heuristic [Inference: a rule of thumb rather than a standard requirement]). A task overrun raises a diagnostic event or fault depending on configuration.

---

### Strings, Time, and Data Handling

```iecst
// String functions (standard set; availability varies slightly by tool)
Len    := LEN(Msg);
Joined := CONCAT('Pump_', INT_TO_STRING(Id));
Sub    := MID(Msg, 4, 3);                 // 4 characters... length 4, position 3 in some tools
Pos    := FIND(Msg, 'ERR');
Msg    := INSERT(Msg, 'X', 5);
Msg    := DELETE(Msg, 2, 3);
Msg    := REPLACE(Msg, 'OK', 2, 1);
```

Argument order for `MID`, `INSERT`, `DELETE`, and `REPLACE` follows the standard definitions, but verify against the target platform's library, since this is a frequent source of off-by-one errors. String operations are comparatively slow and non-deterministic in duration, so keep them out of fast cyclic tasks and prefer a slower background task.

```iecst
// Time arithmetic
Elapsed := Now - StartTime;               // TIME arithmetic
Seconds := TIME_TO_REAL(Elapsed) / 1000.0;   // Conversion units and function names vary by tool
```

Time-to-number conversions differ by vendor (milliseconds are most common), so check the platform documentation.

---

### Worked Example: Batch Mixer Controller

**Example**

**Requirements**

- A mixer motor runs a recipe-defined time at a recipe-defined speed.
- The sequence is: Idle, Fill, Heat, Mix, Drain, Done.
- Heating uses hysteresis around a recipe temperature.
- A tank temperature sensor fault (out of range) aborts the batch.

```iecst
TYPE E_Step : (IDLE, FILL, HEAT, MIX, DRAIN, DONE, ABORT); END_TYPE

PROGRAM BatchMixer
VAR
    Step       : E_Step := IDLE;
    StartCmd   : BOOL;
    Reset      : BOOL;
    Level_Hi   : BOOL;
    Level_Lo   : BOOL;
    Temp_Raw   : INT;
    Temp_C     : REAL;
    Sensor_OK  : BOOL;
    Recipe     : ST_Recipe;
    FillValve  : BOOL;
    DrainValve : BOOL;
    Heater     : BOOL;
    MixerRun   : BOOL;
    MixerSpeed : REAL;
    MixTmr     : TON;
    StartEdge  : R_TRIG;
END_VAR

StartEdge(CLK := StartCmd);

// Analog scaling (raw range 0..27648 assumed for 0..150 C; platform-specific)
Temp_C    := ScaleAnalog(Temp_Raw, 0, 27648, 0.0, 150.0);
Sensor_OK := (Temp_Raw > 0) AND (Temp_Raw < 27648);

// Mix timer called every scan
MixTmr(IN := (Step = MIX), PT := Recipe.Mix_Time);

// Safety-of-process abort (not a personnel-safety function)
IF NOT Sensor_OK AND Step <> IDLE AND Step <> ABORT THEN
    Step := ABORT;
END_IF;

CASE Step OF
    IDLE:
        FillValve := FALSE; Heater := FALSE; MixerRun := FALSE; DrainValve := FALSE;
        IF StartEdge.Q AND Sensor_OK THEN
            Step := FILL;
        END_IF;

    FILL:
        FillValve := TRUE;
        IF Level_Hi THEN
            FillValve := FALSE;
            Step := HEAT;
        END_IF;

    HEAT:
        // Hysteresis: on below SP - 2, off above SP
        IF Temp_C < Recipe.Temp_SP - 2.0 THEN
            Heater := TRUE;
        ELSIF Temp_C >= Recipe.Temp_SP THEN
            Heater := FALSE;
            Step := MIX;
        END_IF;

    MIX:
        MixerRun   := TRUE;
        MixerSpeed := Recipe.Speed;
        IF MixTmr.Q THEN
            MixerRun := FALSE;
            Step := DRAIN;
        END_IF;

    DRAIN:
        DrainValve := TRUE;
        IF Level_Lo THEN
            DrainValve := FALSE;
            Step := DONE;
        END_IF;

    DONE:
        IF Reset THEN
            Step := IDLE;
        END_IF;

    ABORT:
        FillValve := FALSE; Heater := FALSE; MixerRun := FALSE; DrainValve := FALSE;
        IF Reset AND Sensor_OK THEN
            Step := IDLE;
        END_IF;
END_CASE;
END_PROGRAM
```

**Output / behavior**

1. A rising edge on `StartCmd` with a healthy sensor moves `Step` from `IDLE` to `FILL`.
2. The fill valve opens until the high-level switch trips, then heating begins.
3. The heater turns on below the lower threshold and the sequence advances to `MIX` when the setpoint is reached.
4. `MixTmr` runs for `Recipe.Mix_Time`, then the mixer stops and the drain opens.
5. At low level, the sequence reaches `DONE` and waits for `Reset`.
6. A sensor fault in any active step forces all outputs off through `ABORT`.

**Conclusion**: the program combines enumerated states, structured recipe data, timers called every scan, analog scaling, and fail-safe handling in readable, reviewable text. The timer for `MIX` is called outside the `CASE` so it sees `IN` fall when the step changes.

---

### Common Pitfalls and Troubleshooting

| Issue | Cause | Remedy |
| --- | --- | --- |
| Timer never resets or behaves oddly | Timer call placed inside a conditional branch | Call timers and edge detectors unconditionally every scan |
| State machine skips steps | Multiple state assignments in one scan | Use a single transition per scan, or structure transitions with `ELSIF` |
| Watchdog fault | Unbounded or very long `WHILE`/`FOR` loop | Bound iterations and spread work across scans |
| Edge detector fires on first scan | Previous-state memory initialized FALSE with input already TRUE | Initialize or inhibit on the first scan |
| Output flicker | Output assigned in multiple places with different conditions | Assign each output in exactly one location |
| Type mismatch compile errors | Mixing `INT`, `DINT`, `REAL` without conversion | Use explicit conversion functions |
| Integer overflow or wrap | Counter or accumulator exceeds type range | Use wider types or saturate explicitly |
| Divide-by-zero or `NaN` | Unchecked divisor or invalid math | Guard inputs, and check results where supported |
| Array out-of-range fault | Unchecked index | Range-check indices before use |
| Shared function block state | One instance used for multiple devices | Declare a separate instance per use |
| Integral windup in PID | Saturated output continues integrating | Use anti-windup (conditional integration or back-calculation) |
| Retained state surprises after power restore | `RETAIN` variables restore stale sequence state | Initialize sequence state on cold start, or require an explicit start |

**Debugging tools**: online variable monitoring and watch lists, breakpoints and single-cycle stepping (where supported), trace and data-logging features for fast signals, forcing (use with extreme caution because it bypasses logic and can create hazards), and cross-reference listings.

---

### Best Practices

- Adopt a documented **naming convention** (for example, prefixes for types, function blocks, inputs, and outputs) and use descriptive symbolic names.
- Keep POUs **small and single-purpose**, and encapsulate repeated equipment logic in function blocks with standardized interfaces.
- Assign each output **in exactly one place**, and avoid scattered writes.
- Call timers, counters, and edge detectors **unconditionally every scan**.
- Use **enumerations** with `CASE` for states instead of magic numbers.
- Bound all loops, range-check array indices, and guard divisions.
- Prefer **explicit type conversion**, and avoid reliance on implementation-defined behavior.
- Keep string handling, file operations, and heavy computation out of fast cyclic tasks.
- Define explicit **startup, shutdown, and fault** behavior for every output.
- Do not implement **personnel-safety functions** (emergency stop, light curtains, guard interlocks) in standard ST alone. Use safety-rated hardware and logic per applicable standards (for example IEC 62061 and ISO 13849).
- Use **version control**, code review, static analysis where available, and simulation or unit testing (for example, frameworks supported by the engineering tool) before deployment.
- Use ST for algorithms, data handling, and state machines, and use Ladder or FBD where visual signal flow aids maintenance. Mixed-language projects are common.
- Exchange projects between tools using **PLCopen XML** where supported, noting that vendor-specific libraries and pragmas may not transfer [Unverified for any given toolchain].

**Key Points**

- ST combines readability of a high-level language with the deterministic, cyclic execution of the PLC scan model.
- Correct behavior depends on understanding **scan order**, **function block instances**, **task timing**, and **bounded execution**.
- Vendor implementations differ in supported data types, string and time functions, object-oriented features, addressing, and compiler behavior, even though IEC 61131-3 provides the common foundation. Behavior may vary by platform and firmware version.

---

**Related Topics**

- Sequential Function Chart (SFC) and state-machine design
- Ladder Diagram programming
- Function Block Diagram programming
- Instruction List (IL) and its deprecation in recent editions of the standard
- IEC 61131-3 data types, variables, and Program Organization Units
- Object-oriented programming in IEC 61131-3 (methods, interfaces, inheritance)
- Task configuration, scheduling, and interrupt-driven execution
- PID tuning, anti-windup, and cascade or feed-forward control
- PLCopen XML exchange and PLCopen motion control blocks
- Unit testing and CI/CD for PLC code
- Safety logic and functional safety (IEC 61508, IEC 62061, ISO 13849)
- Communication from ST code (OPC UA, Modbus TCP, MQTT) in Industry 4.0 architectures