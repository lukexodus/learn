## Conditional statements: IF and CASE


### Overview

Conditional statements let a Structured Text (ST) program choose which statements to execute based on the current value of Boolean expressions or integer-like selectors. ST, the textual language defined in IEC 61131-3, provides two selection statements:

| Statement | Selects Based On | Best For |
| --- | --- | --- |
| `IF ... THEN ... ELSIF ... ELSE ... END_IF;` | Boolean conditions | Range tests, compound conditions, priority-ordered decisions |
| `CASE ... OF ... END_CASE;` | Integer, enumeration, or subrange selector value | Multi-way branching on discrete values, state machines, mode selection |

Both statements execute inside the PLC scan cycle, so they are evaluated once per scan (or once per call of the enclosing Program Organization Unit, POU). Unlike ladder logic, where every rung is scanned regardless, an ST conditional executes only the chosen branch, so outputs assigned only in a non-selected branch keep their previous values. This distinction is a common source of latching bugs and is covered in detail below.

**Key Points**

- Conditions in `IF` and `ELSIF` must be `BOOL` expressions.
- `CASE` selectors must be integer types (`SINT`, `INT`, `DINT`, `USINT`, etc.) or enumerations. `REAL`, `BOOL` (on most platforms), and `STRING` selectors are not permitted by the standard.
- Every conditional is terminated by its own terminator (`END_IF;` or `END_CASE;`) followed by a semicolon.
- Statements inside a branch that are not executed do not modify their targets; variables retain their prior values.
- Behavior details such as `CASE` range syntax and duplicate-label handling can vary by vendor. Check the target platform's documentation.

### The IF Statement

#### Syntax

```iecst
IF condition1 THEN
    statements1;
ELSIF condition2 THEN
    statements2;
ELSIF condition3 THEN
    statements3;
ELSE
    statements_default;
END_IF;
```

- `ELSIF` (one word, no space) adds further conditions and may appear zero or more times.
- `ELSE` is optional and appears at most once, at the end.
- Conditions are tested from top to bottom, and only the first branch whose condition is `TRUE` executes. Remaining conditions are not evaluated (at the statement level; see the note on expression evaluation below).

#### Execution Flow

```mermaid
flowchart TD
    A[Enter IF] --> B{condition1?}
    B -->|TRUE| C[Execute statements1]
    B -->|FALSE| D{condition2?}
    D -->|TRUE| E[Execute statements2]
    D -->|FALSE| F{condition3?}
    F -->|TRUE| G[Execute statements3]
    F -->|FALSE| H[Execute ELSE statements]
    C --> Z[END_IF: continue after statement]
    E --> Z
    G --> Z
    H --> Z
```

#### Simple IF

```iecst
IF Temperature > 100.0 THEN
    OverTempAlarm := TRUE;
END_IF;
```

If the condition is `FALSE`, `OverTempAlarm` is not modified. It will stay `TRUE` once set until something else resets it. To make the alarm follow the condition, assign in both directions:

```iecst
IF Temperature > 100.0 THEN
    OverTempAlarm := TRUE;
ELSE
    OverTempAlarm := FALSE;
END_IF;

// Equivalent, simpler form for a pure Boolean result
OverTempAlarm := Temperature > 100.0;
```

The direct Boolean assignment is usually preferred when the branches would only set `TRUE` or `FALSE`.

#### IF / ELSE

```iecst
IF AutoMode THEN
    ValveCmd := PID_Output;
ELSE
    ValveCmd := ManualOutput;
END_IF;
```

#### IF / ELSIF / ELSE Chain

```iecst
IF Level >= 95.0 THEN
    Zone := 4;          // critical high
ELSIF Level >= 80.0 THEN
    Zone := 3;          // high
ELSIF Level >= 20.0 THEN
    Zone := 2;          // normal
ELSIF Level >= 5.0 THEN
    Zone := 1;          // low
ELSE
    Zone := 0;          // critical low
END_IF;
```

Because evaluation stops at the first `TRUE` condition, **order matters**. Conditions must be arranged from most specific or most restrictive to least. If the first test above were `Level >= 5.0`, every level above 5 would be classified as zone 1.

#### Nested IF

```iecst
IF SystemEnabled THEN
    IF NOT EmergencyStop THEN
        IF TankLevel > 20.0 THEN
            PumpRun := TRUE;
        ELSE
            PumpRun := FALSE;
        END_IF;
    ELSE
        PumpRun := FALSE;
    END_IF;
ELSE
    PumpRun := FALSE;
END_IF;
```

Deep nesting hurts readability. A flatter alternative uses a single Boolean expression:

```iecst
PumpRun := SystemEnabled AND NOT EmergencyStop AND (TankLevel > 20.0);
```

or guard clauses that set a safe default first:

```iecst
PumpRun := FALSE;                       // safe default
IF SystemEnabled AND NOT EmergencyStop THEN
    IF TankLevel > 20.0 THEN
        PumpRun := TRUE;
    END_IF;
END_IF;
```

#### Compound Conditions

Conditions may combine relational and logical operators. The precedence of relational operators is higher than `AND`, and `AND` is higher than `OR`, but parentheses make intent explicit and protect against mistakes.

```iecst
IF (Temp > 80.0 AND Pressure > 5.0) OR ManualTrip THEN
    Shutdown := TRUE;
END_IF;
```

**Common precedence trap**

```iecst
// Intended: (A OR B) AND Permit
IF A OR B AND Permit THEN ...     // actually A OR (B AND Permit): Permit is bypassed when A is TRUE

IF (A OR B) AND Permit THEN ...   // correct
```

#### Evaluation of Operands Inside Conditions

The standard does not require short-circuit evaluation of `AND` and `OR` within an expression. A condition such as the following may still read the array element even when the first test fails:

```iecst
// Potentially unsafe
IF (Index <= 9) AND (Table[Index] > 0) THEN ...
```

Use nesting to guarantee ordering:

```iecst
IF Index >= 0 AND Index <= 9 THEN
    IF Table[Index] > 0 THEN
        // safe access
    END_IF;
END_IF;
```

[Unverified: some compilers do short-circuit, and some provide `AND_THEN`/`OR_ELSE`. Do not rely on either without confirming on the target.]

#### Edge-Triggered Conditions

An `IF` tests the current value each scan. A condition that stays `TRUE` executes its branch every scan. For one-shot behavior use a rising-edge detector function block (`R_TRIG`).

```iecst
VAR
    StartEdge : R_TRIG;
    Counter   : INT;
END_VAR

StartEdge(CLK := StartPB);

IF StartEdge.Q THEN
    Counter := Counter + 1;       // increments once per press
END_IF;

// Without the edge detector:
IF StartPB THEN
    Counter := Counter + 1;       // increments every scan while pressed
END_IF;
```

#### Latching Behavior

Because non-selected branches do nothing, `IF` can implement seal-in logic:

```iecst
IF StartPB THEN
    MotorRun := TRUE;
END_IF;
IF StopPB OR Overload THEN
    MotorRun := FALSE;      // placed after the start test: stop dominates
END_IF;
```

Order of the two statements determines priority: the later assignment wins within a scan.

$$\text{Final value of } MotorRun = \text{last executed assignment in the scan}$$

Equivalent Boolean form:

```iecst
MotorRun := (StartPB OR MotorRun) AND NOT StopPB AND NOT Overload;
```

### The CASE Statement

#### Syntax

```iecst
CASE selector OF
    value1:
        statements1;
    value2, value3:
        statements2;
    value4..value6:
        statements3;
ELSE
    statements_default;
END_CASE;
```

- The **selector** is an integer-type or enumerated-type expression.
- Each **case label** is a constant: a single value, a comma-separated list, or a subrange written `low..high`.
- `ELSE` is optional but strongly recommended.
- There is no fall-through: only the statements of the matching label execute, and no `break` is needed (unlike C).
- Labels within one `CASE` must not overlap. Overlap is a compile-time error on standard-compliant compilers. [Unverified: check per platform.]

#### Execution Flow

```mermaid
flowchart TD
    A[Evaluate selector once] --> B{Matches value1?}
    B -->|Yes| C[Execute statements1]
    B -->|No| D{Matches value2 or value3?}
    D -->|Yes| E[Execute statements2]
    D -->|No| F{In range value4..value6?}
    F -->|Yes| G[Execute statements3]
    F -->|No| H[ELSE branch if present]
    C --> Z[END_CASE]
    E --> Z
    G --> Z
    H --> Z
```

The selector expression is evaluated once, and its value is compared to the labels.

#### Basic Example

```iecst
CASE Mode OF
    0:  // Off
        Motor := FALSE;
        Lamp  := FALSE;

    1:  // Manual
        Motor := ManualStart;
        Lamp  := TRUE;

    2:  // Auto
        Motor := AutoDemand;
        Lamp  := TRUE;

ELSE
    // Invalid mode: fail safe
    Motor := FALSE;
    Fault := TRUE;
END_CASE;
```

#### Multiple Values and Ranges

```iecst
CASE ErrorCode OF
    0:
        Status := 'OK';
    1, 2, 3:
        Status := 'Warning';
    100..199:
        Status := 'Communication fault';
    200..299:
        Status := 'Sensor fault';
ELSE
    Status := 'Unknown';
END_CASE;
```

#### CASE With Enumerations

Enumerated types make state logic self-documenting and allow the compiler to catch typos.

```iecst
TYPE E_State : (Idle, Starting, Running, Stopping, Fault); END_TYPE

VAR
    eState : E_State := E_State.Idle;
END_VAR

CASE eState OF
    E_State.Idle:
        IF StartCmd THEN eState := E_State.Starting; END_IF;

    E_State.Starting:
        MotorCmd := TRUE;
        IF RunFeedback THEN eState := E_State.Running; END_IF;

    E_State.Running:
        IF StopCmd THEN eState := E_State.Stopping; END_IF;

    E_State.Stopping:
        MotorCmd := FALSE;
        IF NOT RunFeedback THEN eState := E_State.Idle; END_IF;

    E_State.Fault:
        MotorCmd := FALSE;
        IF ResetCmd THEN eState := E_State.Idle; END_IF;
END_CASE;
```

Enumeration value qualification (`E_State.Idle` versus bare `Idle`) depends on the platform and version. Some platforms require qualification, others allow either. [Unverified: check the target platform.]

#### Restrictions on the Selector

| Selector Type | Allowed? | Notes |
| --- | --- | --- |
| `INT`, `DINT`, `SINT`, `USINT`, `UINT`, `UDINT` | Yes | Standard |
| Enumeration | Yes | Standard |
| Subrange type | Yes | Standard |
| `BYTE`, `WORD`, `DWORD` | Platform dependent | Bit strings may or may not be accepted |
| `BOOL` | Usually no | Use `IF` |
| `REAL`, `LREAL` | No | Convert or use `IF` chains |
| `STRING` | No (standard) | Some vendors extend |

To branch on a real-valued quantity, quantize it into an integer or use `IF/ELSIF`:

```iecst
CASE REAL_TO_INT(Temperature / 10.0) OF   // decade buckets
    0..4:  Band := 1;   // below 50
    5..9:  Band := 2;   // 50 to 99
ELSE
    Band := 3;
END_CASE;
```

The rounding behavior of `REAL_TO_INT` affects boundary values, so `IF/ELSIF` on the real value is usually clearer.

### IF Versus CASE: Choosing Between Them

| Situation | Preferred | Reason |
| --- | --- | --- |
| Boolean flags and compound conditions | `IF` | CASE cannot express Boolean logic |
| Numeric ranges on a real value | `IF/ELSIF` | CASE needs integers |
| Many discrete integer or enum values | `CASE` | Cleaner, less repetitive |
| State machines | `CASE` on an enum | Readable and easily extended |
| Conditions with different variables | `IF/ELSIF` | CASE tests one selector |
| Priority-ordered rules | `IF/ELSIF` | Order defines priority |
| Menu, recipe, or mode selection | `CASE` | Natural fit |

An equivalent pair:

```iecst
// IF version
IF Cmd = 1 THEN
    Action := 10;
ELSIF Cmd = 2 THEN
    Action := 20;
ELSIF Cmd = 3 THEN
    Action := 30;
ELSE
    Action := 0;
END_IF;

// CASE version
CASE Cmd OF
    1: Action := 10;
    2: Action := 20;
    3: Action := 30;
ELSE
    Action := 0;
END_CASE;
```

Execution cost differences are usually negligible for small chains. Compilers may implement `CASE` as a jump table for dense labels, whereas `IF` chains test sequentially. [Inference: performance depends on the compiler and CPU, and has not been benchmarked here.]

### Scan-Cycle Considerations

- A conditional is evaluated once each time its POU executes. There is no waiting inside an `IF` or `CASE`.
- Assigning a state in a `CASE` branch takes effect immediately for later statements in the same scan, so a state transition can cause the new state's branch to be skipped until the next scan if the `CASE` has already passed it.

```iecst
CASE eState OF
    E_State.Idle:
        IF StartCmd THEN
            eState := E_State.Starting;    // Starting branch runs NEXT scan
        END_IF;
    E_State.Starting:
        MotorCmd := TRUE;
END_CASE;
```

The `Starting` branch executes on the scan after the transition. If immediate execution is needed, evaluate transitions first, then run state actions in a separate `CASE`.

```iecst
// Pass 1: transitions
CASE eState OF
    E_State.Idle:
        IF StartCmd THEN eState := E_State.Starting; END_IF;
    // ...
END_CASE;

// Pass 2: outputs based on the (possibly new) state
CASE eState OF
    E_State.Idle:     MotorCmd := FALSE;
    E_State.Starting: MotorCmd := TRUE;
    // ...
END_CASE;
```

This two-pass pattern separates state *decisions* from state *outputs* and is a common way to avoid glitches.

- Keep the total scan time below the watchdog limit:

$$T_{scan} = T_{inputs} + T_{logic} + T_{outputs} + T_{overhead} < T_{watchdog}$$

### Worked Examples

#### Example 1: Tank Level Zones With Alarms

```iecst
PROGRAM PRG_TankZones
VAR
    rLevel     : REAL;
    iZone      : INT;
    xLoLoAlarm : BOOL;
    xHiHiAlarm : BOOL;
    xInletOpen : BOOL;
END_VAR

// Classify
IF rLevel >= 95.0 THEN
    iZone := 4;
ELSIF rLevel >= 80.0 THEN
    iZone := 3;
ELSIF rLevel >= 20.0 THEN
    iZone := 2;
ELSIF rLevel >= 5.0 THEN
    iZone := 1;
ELSE
    iZone := 0;
END_IF;

// Act on the zone
CASE iZone OF
    0:  xLoLoAlarm := TRUE;  xHiHiAlarm := FALSE; xInletOpen := TRUE;
    1:  xLoLoAlarm := FALSE; xHiHiAlarm := FALSE; xInletOpen := TRUE;
    2:  xLoLoAlarm := FALSE; xHiHiAlarm := FALSE; // hold inlet state (hysteresis via latching)
    3:  xLoLoAlarm := FALSE; xHiHiAlarm := FALSE; xInletOpen := FALSE;
    4:  xLoLoAlarm := FALSE; xHiHiAlarm := TRUE;  xInletOpen := FALSE;
ELSE
    xInletOpen := FALSE;    // defensive default
END_CASE;

END_PROGRAM
```

**Output (expected behavior)**

| Level (%) | iZone | Inlet | HiHi | LoLo |
| --- | --- | --- | --- | --- |
| 2 | 0 | Open | FALSE | TRUE |
| 10 | 1 | Open | FALSE | FALSE |
| 50 | 2 | Unchanged | FALSE | FALSE |
| 85 | 3 | Closed | FALSE | FALSE |
| 97 | 4 | Closed | TRUE | FALSE |

In zone 2 the inlet state is intentionally not assigned, so it holds its previous value and creates a hysteresis band between the closing point (80 %) and the opening point (20 %).

#### Example 2: Mode Selector With Safe Default

```iecst
CASE iSelector OF
    1:  // Local
        rSetpoint := rLocalSP;
        xRemoteEn := FALSE;

    2:  // Remote
        rSetpoint := rRemoteSP;
        xRemoteEn := TRUE;

    3:  // Maintenance
        rSetpoint := 0.0;
        xRemoteEn := FALSE;
        xMaintLamp := TRUE;

ELSE
    // Unexpected selector (e.g., corrupted HMI value)
    rSetpoint := 0.0;
    xRemoteEn := FALSE;
    xFault    := TRUE;
END_CASE;
```

#### Example 3: Alarm Priority With IF / ELSIF

```iecst
IF xEmergencyStop THEN
    eAlarm := E_Alarm.EStop;
ELSIF xOverload THEN
    eAlarm := E_Alarm.Overload;
ELSIF rTemp > rHiTemp THEN
    eAlarm := E_Alarm.HighTemp;
ELSIF NOT xPermissive THEN
    eAlarm := E_Alarm.NotReady;
ELSE
    eAlarm := E_Alarm.None;
END_IF;
```

Only the highest-priority active condition is reported because the chain stops at the first `TRUE` test.

#### Example 4: Pump Sequencer State Machine

```iecst
TYPE E_Seq : (Idle, LeadStart, LagStart, Run, Cooldown, Fault); END_TYPE

VAR
    eSeq    : E_Seq;
    tmrLag  : TON;
    tmrCool : TON;
    xLead, xLag : BOOL;
END_VAR

tmrLag(IN := (eSeq = E_Seq.LeadStart), PT := T#10s);
tmrCool(IN := (eSeq = E_Seq.Cooldown), PT := T#30s);

CASE eSeq OF
    E_Seq.Idle:
        xLead := FALSE; xLag := FALSE;
        IF rLevel > 70.0 AND NOT xFault THEN eSeq := E_Seq.LeadStart; END_IF;

    E_Seq.LeadStart:
        xLead := TRUE;
        IF rLevel > 85.0 AND tmrLag.Q THEN eSeq := E_Seq.LagStart; END_IF;
        IF rLevel < 30.0 THEN eSeq := E_Seq.Cooldown; END_IF;

    E_Seq.LagStart:
        xLead := TRUE; xLag := TRUE;
        IF rLevel < 60.0 THEN eSeq := E_Seq.Run; END_IF;

    E_Seq.Run:
        xLead := TRUE; xLag := FALSE;
        IF rLevel < 30.0 THEN eSeq := E_Seq.Cooldown; END_IF;
        IF rLevel > 85.0 THEN eSeq := E_Seq.LagStart; END_IF;

    E_Seq.Cooldown:
        xLead := FALSE; xLag := FALSE;
        IF tmrCool.Q THEN eSeq := E_Seq.Idle; END_IF;

    E_Seq.Fault:
        xLead := FALSE; xLag := FALSE;
        IF xResetCmd THEN eSeq := E_Seq.Idle; END_IF;
END_CASE;
```

Each timer is called once per scan outside the `CASE`, which avoids the mistake of calling a function block instance only inside certain branches (which would freeze its internal timing when the branch is inactive).

### Function Block Calls Inside Conditionals

Calling a function block instance conditionally is a frequent source of bugs. Timers, counters, and edge detectors update their internal state only when called.

```iecst
// Problematic: the timer only updates while Enable is TRUE
IF Enable THEN
    Tmr(IN := Sensor, PT := T#5s);
END_IF;
// When Enable goes FALSE, Tmr.Q and Tmr.ET hold their last values (stale)

// Preferred: call unconditionally, gate the input
Tmr(IN := Sensor AND Enable, PT := T#5s);
```

**Key Points**

- Call each FB instance exactly once per scan, outside conditionals where possible.
- Use the conditional to decide *what to do with the outputs*, not whether to call the block.

### Truth Table and State Table Documentation

For non-trivial branching, document intent with a decision table, and then implement it.

| Start | Stop | Overload | MotorRun (next) |
| --- | --- | --- | --- |
| 0 | 0 | 0 | unchanged |
| 1 | 0 | 0 | 1 |
| x | 1 | x | 0 |
| x | x | 1 | 0 |

```iecst
IF StopPB OR Overload THEN
    MotorRun := FALSE;
ELSIF StartPB THEN
    MotorRun := TRUE;
END_IF;
// Neither condition true: MotorRun keeps its value (latched)
```

### SVG: IF/ELSIF/ELSE Versus CASE

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 260" width="660" height="260" font-family="Arial, Helvetica, sans-serif" font-size="12">
<text x="330" y="20" text-anchor="middle" font-size="14" font-weight="bold">IF Chain vs CASE Selection (svg_diagram)</text>
<text x="150" y="45" text-anchor="middle" font-weight="bold">IF / ELSIF / ELSE</text>
<rect x="90" y="55" width="120" height="30" fill="#e8f0fe" stroke="#1a56db" />
<text x="150" y="75" text-anchor="middle">cond1 ?</text>
<rect x="90" y="110" width="120" height="30" fill="#e8f0fe" stroke="#1a56db" />
<text x="150" y="130" text-anchor="middle">cond2 ?</text>
<rect x="90" y="165" width="120" height="30" fill="#e8f0fe" stroke="#1a56db" />
<text x="150" y="185" text-anchor="middle">cond3 ?</text>
<rect x="90" y="215" width="120" height="30" fill="#fef3c7" stroke="#b45309" />
<text x="150" y="235" text-anchor="middle">ELSE</text>
<line x1="150" y1="85" x2="150" y2="110" stroke="#111" marker-end="url(#ah)" />
<line x1="150" y1="140" x2="150" y2="165" stroke="#111" marker-end="url(#ah)" />
<line x1="150" y1="195" x2="150" y2="215" stroke="#111" marker-end="url(#ah)" />
<text x="160" y="103" font-size="10">F</text>
<text x="160" y="158" font-size="10">F</text>
<text x="160" y="209" font-size="10">F</text>
<text x="240" y="75" font-size="11">T: body 1</text>
<text x="240" y="130" font-size="11">T: body 2</text>
<text x="240" y="185" font-size="11">T: body 3</text>
<line x1="210" y1="70" x2="235" y2="70" stroke="#111" marker-end="url(#ah)" />
<line x1="210" y1="125" x2="235" y2="125" stroke="#111" marker-end="url(#ah)" />
<line x1="210" y1="180" x2="235" y2="180" stroke="#111" marker-end="url(#ah)" />
<text x="500" y="45" text-anchor="middle" font-weight="bold">CASE selector OF</text>
<rect x="440" y="100" width="120" height="40" fill="#dcfce7" stroke="#15803d" />
<text x="500" y="124" text-anchor="middle">selector value</text>
<rect x="600" y="55" width="50" height="28" fill="#f3f4f6" stroke="#374151" />
<text x="625" y="73" text-anchor="middle">1: A</text>
<rect x="600" y="95" width="50" height="28" fill="#f3f4f6" stroke="#374151" />
<text x="625" y="113" text-anchor="middle">2: B</text>
<rect x="600" y="135" width="50" height="28" fill="#f3f4f6" stroke="#374151" />
<text x="625" y="153" text-anchor="middle">3..5: C</text>
<rect x="600" y="175" width="50" height="28" fill="#fef3c7" stroke="#b45309" />
<text x="625" y="193" text-anchor="middle">ELSE</text>
<line x1="560" y1="115" x2="600" y2="69" stroke="#111" marker-end="url(#ah)" />
<line x1="560" y1="120" x2="600" y2="109" stroke="#111" marker-end="url(#ah)" />
<line x1="560" y1="125" x2="600" y2="149" stroke="#111" marker-end="url(#ah)" />
<line x1="560" y1="130" x2="600" y2="189" stroke="#111" marker-end="url(#ah)" />
</svg>

### Common Errors and Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Using `=` vs `:=` confusion (`IF x := 1 THEN`) | Compile error | `IF x = 1 THEN` for comparison |
| Writing `ELSE IF` instead of `ELSIF` | Opens a nested `IF` needing its own `END_IF;` | Use `ELSIF` unless nesting is intended |
| Missing `END_IF;` or `END_CASE;` | Syntax error, often reported far from the actual mistake | Match every opener with its terminator, and indent consistently |
| Conditions in the wrong order in an `ELSIF` chain | Wrong branch is selected | Test the most restrictive condition first |
| Overlapping `CASE` labels | Compile error or platform-defined precedence | Keep labels disjoint |
| Omitting `ELSE` in `CASE` | Unexpected selector values silently ignored | Add a fail-safe `ELSE` |
| Assuming C-style fall-through in `CASE` | Missing behavior for grouped cases | Use `1, 2, 3:` label lists |
| Comparing `REAL` with `=` | Unreliable due to rounding | `ABS(a - b) < epsilon` |
| Output assigned only in one branch | Output stays latched from a previous scan | Assign in every branch or set a default before the conditional |
| Conditionally calling timers, counters, or edge detectors | Stale internal state | Call unconditionally and gate inputs |
| Relying on short-circuit evaluation | Array out-of-range access | Nest the `IF` statements |
| Chained comparisons (`0 < x < 10`) | Compile error | `(x > 0) AND (x < 10)` |
| Very deep nesting | Hard to read and test | Refactor into functions, guard clauses, or `CASE` |
| Modifying the selector inside its own `CASE` and expecting re-dispatch | Next branch runs on the next scan, not the same scan | Use the two-pass pattern where needed |

### Best Practices

1. **Set safe defaults first**, then override them in branches. This avoids unintended latched outputs.
2. **Always include `ELSE`** in a `CASE`, using it to enter a safe or fault state.
3. **Prefer enumerations** over raw integers for `CASE` selectors.
4. **Parenthesize** compound conditions.
5. **Keep branches short.** Move long logic into functions or function blocks.
6. **Order `ELSIF` chains** by priority and specificity, and comment the priority rationale.
7. **Use `R_TRIG`/`F_TRIG`** for one-shot actions rather than relying on the state of a level signal.
8. **Avoid magic numbers** in labels and conditions: use named constants and enumerations.
9. **Test every branch**, including the default, on a simulator before deployment.
10. **Keep safety functions separate:** safety-related interlocks belong on a certified safety controller or hardwired circuits, not only in standard ST conditionals.

### Testing Strategy

| Test | Purpose |
| --- | --- |
| Each branch of each `IF` and `CASE` | Coverage of all paths |
| Boundary values (for example 79.99, 80.0, 80.01 for `>= 80.0`) | Correct boundary handling |
| Out-of-range selector values | Verify the `ELSE` branch behavior |
| Simultaneous conditions | Confirm the intended priority |
| Power-cycle and mode-change behavior | Retained state and initialization |
| Sensor failure values (0, saturated, `NaN`) | Robust handling of bad data |

### Conclusion

`IF` and `CASE` are the two selection statements in Structured Text. `IF/ELSIF/ELSE` evaluates Boolean conditions in order and is suited to ranges, compound conditions, and priority rules. `CASE` dispatches on the value of an integer or enumerated selector, with lists, subranges, and an `ELSE` default, and is well suited to modes and state machines. Reliable use depends on understanding that unselected branches do not modify variables, that evaluation happens once per scan, that function blocks should be called unconditionally, and that fail-safe defaults must be provided explicitly. Behavior details differ by platform, so verify them against the target controller's documentation and test all branches.

### Related Topics

- Loop statements in Structured Text: `FOR`, `WHILE`, `REPEAT`
- State machine design patterns in Structured Text
- Expressions, operators, and assignment statements
- Enumerations, subranges, and user-defined types
- Edge detection and one-shot logic (`R_TRIG`, `F_TRIG`)
- Timers and counters used with conditional logic
- Sequential Function Chart as an alternative to `CASE` state machines
- Structured Text coding standards and readability guidelines
- Functional safety considerations for conditional logic
- Unit testing and simulation of Structured Text branches