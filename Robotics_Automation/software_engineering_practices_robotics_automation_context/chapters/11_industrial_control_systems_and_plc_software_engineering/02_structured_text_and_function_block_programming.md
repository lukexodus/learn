## Structured Text and Function Block Programming


### Overview

Structured Text (ST) is the high-level, Pascal/Ada-like textual language defined under IEC 61131-3 (the standard governing PLC programming languages, covering a common software model shared by five languages). Function Block programming refers to the encapsulation pattern — standardized under the same specification — where reusable logic units with persistent internal state are defined once and instantiated multiple times. This topic covers ST syntax and semantics in depth, and how function blocks are authored, instantiated, and composed, primarily using ST as the implementation language.

### Structured Text Syntax Fundamentals

#### Variable Declarations

```pascal
PROGRAM Main
VAR
    Temperature   : REAL;
    SetpointHigh  : REAL := 80.0;
    PumpRunning   : BOOL;
    CycleCount    : DINT := 0;
    StatusText    : STRING(40);
    Readings      : ARRAY[0..9] OF REAL;
END_VAR
```

- **Key Points**
  - Variables are strongly typed; implicit type coercion is limited and vendor-dependent, so explicit type conversion functions (`INT_TO_REAL`, `REAL_TO_DINT`, etc.) are the standard-compliant approach.
  - Initial values are assigned with `:=` at declaration; uninitialized variables typically default to zero/FALSE/empty, though this may vary by platform and should not be relied upon for safety-relevant logic without explicit initialization.
  - Scope qualifiers (`VAR`, `VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT`, `VAR_GLOBAL`, `VAR_TEMP`) control visibility and persistence across scan cycles.

#### Control Flow Constructs

```pascal
// IF / ELSIF / ELSE
IF Temperature > SetpointHigh THEN
    Alarm := TRUE;
ELSIF Temperature > (SetpointHigh - 5.0) THEN
    Warning := TRUE;
ELSE
    Alarm := FALSE;
    Warning := FALSE;
END_IF;

// CASE (analogous to switch/select)
CASE State OF
    0: InitSequence();
    1, 2: RunSequence();
    3..5: HoldSequence();
ELSE
    FaultSequence();
END_CASE;

// FOR loop
FOR i := 0 TO 9 DO
    Total := Total + Readings[i];
END_FOR;

// WHILE loop
WHILE (Level < TargetLevel) AND NOT Timeout DO
    FillValve := TRUE;
END_WHILE;

// REPEAT loop
REPEAT
    Attempts := Attempts + 1;
UNTIL Attempts >= MaxAttempts OR ConnectionOK
END_REPEAT;
```

- **Key Points**
  - `CASE` supports single values, comma-separated lists, and ranges (`3..5`).
  - Loop constructs execute fully within a single scan cycle unless the vendor's runtime specifically supports interruption — an unbounded or long-running loop can stall the entire scan cycle and trip a watchdog fault, which is a common ST programming pitfall for engineers coming from general-purpose languages.

#### Operators

Standard arithmetic (`+ - * / MOD`), comparison (`= <> < > <= >=`), and boolean (`AND OR XOR NOT`) operators are defined, along with bitwise operations on integer types. Operator precedence follows conventional mathematical ordering, with parentheses recommended for clarity in complex expressions.

$$Output = (Kp \times error) + (Ki \times \sum error \times dt)$$

```pascal
Output := (Kp * Error) + (Ki * ErrorIntegral * dt);
```

### Function Blocks (FB)

#### Concept: Instances and Persistent State

A **Function Block** is a POU (Program Organization Unit) that, unlike a Function, retains internal state (memory) between scan cycles. Each use of a function block requires a named **instance**, and each instance has its own independent copy of internal variables — this is the core distinction from a stateless `FUNCTION`.

```pascal
FUNCTION_BLOCK FB_Debounce
VAR_INPUT
    RawInput   : BOOL;
    DebounceMs : TIME := T#50ms;
END_VAR
VAR_OUTPUT
    Stable     : BOOL;
END_VAR
VAR
    Timer      : TON;
END_VAR

Timer(IN := RawInput, PT := DebounceMs);
Stable := Timer.Q;
```

Instantiating and calling it from a program:

```pascal
PROGRAM Main
VAR
    LimitSwitch1 : FB_Debounce;
    LimitSwitch2 : FB_Debounce;
END_VAR

LimitSwitch1(RawInput := DI_Switch1, DebounceMs := T#100ms);
LimitSwitch2(RawInput := DI_Switch2, DebounceMs := T#50ms);

IF LimitSwitch1.Stable AND LimitSwitch2.Stable THEN
    AllowMotion := TRUE;
END_IF;
```

Each instance (`LimitSwitch1`, `LimitSwitch2`) maintains its own internal `TON` timer state independently — this is what makes function blocks the standard mechanism for reusable, stateful logic components across the codebase.

#### Functions vs. Function Blocks vs. Programs

| POU Type | Retains State? | Returns | Typical Use |
| --- | --- | --- | --- |
| `FUNCTION` | No | Single value (via function name) | Pure calculations (scaling, math, conversions) |
| `FUNCTION_BLOCK` | Yes (per instance) | Multiple outputs via `VAR_OUTPUT` | Stateful logic (timers, filters, sequencers) |
| `PROGRAM` | Yes (global lifetime) | N/A | Top-level logic mapped to a task/resource |

```pascal
FUNCTION F_ScaleAnalog : REAL
VAR_INPUT
    RawValue : INT;
    RawMin, RawMax : REAL;
    EngMin, EngMax : REAL;
END_VAR

F_ScaleAnalog := EngMin + ((RawValue - RawMin) / (RawMax - RawMin)) * (EngMax - EngMin);
```

### Composing Function Blocks: Hierarchical Design

Function blocks can instantiate other function blocks internally, enabling hierarchical composition — a standard pattern for building complex behaviors from simpler, tested primitives.

```mermaid
flowchart TD
    subgraph FB_MotorController ["FB_MotorController (svg_diagram omitted - text label)"]
        A["FB_Debounce (start/stop inputs)"]
        B["FB_RampGenerator (accel/decel)"]
        C["FB_FaultMonitor (overcurrent, stall)"]
    end
    A --> FB_MotorController
    B --> FB_MotorController
    C --> FB_MotorController
    FB_MotorController --> Output["Motor Speed Command"]
```

```pascal
FUNCTION_BLOCK FB_MotorController
VAR_INPUT
    StartCmd, StopCmd : BOOL;
    SpeedSetpoint      : REAL;
    CurrentFeedback     : REAL;
END_VAR
VAR_OUTPUT
    MotorCommand : REAL;
    Fault        : BOOL;
END_VAR
VAR
    StartDebounce : FB_Debounce;
    RampGen       : FB_RampGenerator;
    FaultMon      : FB_FaultMonitor;
END_VAR

StartDebounce(RawInput := StartCmd);
RampGen(Target := SpeedSetpoint, Enable := StartDebounce.Stable AND NOT StopCmd);
FaultMon(Current := CurrentFeedback);

MotorCommand := RampGen.Output;
Fault := FaultMon.Fault;
```

### Standard Library Function Blocks

IEC 61131-3 defines a set of standard function blocks that most compliant runtimes implement:

- **Timers**: `TON` (on-delay), `TOF` (off-delay), `TP` (pulse).
- **Counters**: `CTU` (count up), `CTD` (count down), `CTUD` (up/down).
- **Bistables**: `SR` (set-dominant), `RS` (reset-dominant) — latch behavior differs by which input takes priority when both are true simultaneously.
- **Edge detection**: `R_TRIG` (rising edge), `F_TRIG` (falling edge).

```pascal
VAR
    RisingEdgeDetect : R_TRIG;
END_VAR

RisingEdgeDetect(CLK := StartButton);
IF RisingEdgeDetect.Q THEN
    CycleCount := CycleCount + 1;
END_IF;
```

- **Key Points**
  - `SR` and `RS` differ only in which input dominates when `SET` and `RESET` are simultaneously `TRUE`: `SR` favors Set, `RS` favors Reset. This distinction is a common source of subtle logic bugs and should be chosen deliberately, not by default.
  - Edge-detection function blocks (`R_TRIG`/`F_TRIG`) are the standard mechanism for converting a level signal into a single-scan pulse, commonly used to trigger counters or one-shot actions.

### Structured Text and Object-Oriented Extensions

[Unverified] The IEC 61131-3 third edition (2013) introduced optional object-oriented extensions — including `FUNCTION_BLOCK` inheritance (`EXTENDS`), interfaces (`IMPLEMENTS`), and method/property syntax — though support for these features varies significantly by vendor and toolchain, and many industrial platforms implement only a subset or none of them. Engineers should verify specific OOP feature support against target platform documentation (e.g., CODESYS, TwinCAT, Siemens TIA Portal) before relying on them.

```pascal
FUNCTION_BLOCK FB_BaseSensor
VAR_OUTPUT
    Value : REAL;
END_VAR
METHOD PUBLIC Read : BOOL
    // base implementation
END_METHOD
END_FUNCTION_BLOCK

FUNCTION_BLOCK FB_TemperatureSensor EXTENDS FB_BaseSensor
METHOD PUBLIC Read : BOOL
    // overridden implementation with unit conversion
END_METHOD
END_FUNCTION_BLOCK
```

### Design Patterns and Best Practices

- **Key Points**
  - **State machines in ST**: implement using `CASE` on an enumerated or integer state variable, with each case representing one discrete state — this is the standard idiomatic pattern for sequential logic in ST, paralleling Sequential Function Chart semantics but expressed textually.
  - **Encapsulate reusable behavior in function blocks**, not copy-pasted rung/code blocks, to centralize bug fixes and enable unit-level testing.
  - **Avoid unbounded loops**: `WHILE`/`REPEAT` loops must have a guaranteed exit condition reachable within the scan cycle budget, or they will stall the PLC scan and may trigger a watchdog fault.
  - **Separate calculation from actuation**: compute outputs in local/temp variables and assign to physical outputs only once at the end of logic, avoiding partial/intermediate output states mid-scan.
  - **Use meaningful, consistent naming conventions** (e.g., Hungarian-style prefixes: `b` for BOOL, `r` for REAL, `i` for INT) since many industrial teams rely on this for readability in the absence of strong static typing visualization.

### Example: State Machine Pattern in ST

```pascal
FUNCTION_BLOCK FB_FillSequence
VAR_INPUT
    StartCmd : BOOL;
    Level    : REAL;
    HighSP   : REAL := 90.0;
END_VAR
VAR_OUTPUT
    FillValve : BOOL;
    Done      : BOOL;
END_VAR
VAR
    State : INT := 0;
END_VAR

CASE State OF
    0: // Idle
        Done := FALSE;
        IF StartCmd THEN
            State := 10;
        END_IF;

    10: // Filling
        FillValve := TRUE;
        IF Level >= HighSP THEN
            FillValve := FALSE;
            State := 20;
        END_IF;

    20: // Complete
        Done := TRUE;
        IF NOT StartCmd THEN
            State := 0;
        END_IF;
END_CASE;
```

### Related Topics

- IEC 61131-3 Programming Languages and Ladder Logic
- PLC Scan Cycle Timing and Determinism
- Sequential Function Charts for Batch Process Control
- PID Control Implementation in Structured Text
- Unit Testing Strategies for PLC Function Blocks
- CODESYS and Vendor-Specific PLC Toolchains
- Safety-Rated Function Blocks and IEC 61508 Compliance