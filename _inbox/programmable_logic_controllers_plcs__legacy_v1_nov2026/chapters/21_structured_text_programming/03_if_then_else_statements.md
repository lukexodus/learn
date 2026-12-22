## IF THEN ELSE Statements


### Overview

The **IF statement** is the primary conditional selection construct in **Structured Text (ST)**, the IEC 61131-3 high-level textual language for PLCs. It evaluates a Boolean expression and executes one block of statements when the expression is TRUE. Optional `ELSIF` branches test additional conditions in order, and an optional `ELSE` branch runs when no condition is TRUE.

A **Boolean expression** is any expression that evaluates to a `BOOL` value (TRUE or FALSE), such as a comparison (`Level > 80.0`), a Boolean variable, or a combination of these using `AND`, `OR`, `XOR`, and `NOT`.

The complete syntax is:

```iecst
IF <BoolExpr1> THEN
    <statements>
ELSIF <BoolExpr2> THEN
    <statements>
ELSIF <BoolExpr3> THEN
    <statements>
ELSE
    <statements>
END_IF
```

Only the first branch whose condition is TRUE executes. All remaining branches are skipped, even if their conditions would also be TRUE.

**Key Points**

- The condition must be a `BOOL` expression. ST does not treat non-zero integers as TRUE, so `IF Count THEN` is a type error when `Count` is an `INT`. Write `IF Count <> 0 THEN`.
- The statement ends with `END_IF`. A semicolon after `END_IF` is customary in many tools and is required by some. Check your platform's compiler behavior.
- The keyword is `ELSIF`, not `ELSEIF` and not `ELSE IF`. Writing `ELSE IF` starts a nested `IF` that needs its own `END_IF`.
- Conditions are tested top to bottom, so the order of branches defines priority.
- A branch that is not executed leaves its outputs unchanged. This retains the previous value of any variable assigned only inside the `IF`, which is a frequent source of "stuck" outputs.
- The `IF` evaluates once each time the POU executes. It is not a loop, and it does not wait for the condition to become TRUE.
- Do not rely on short-circuit evaluation of `AND` and `OR` inside the condition. Use nested `IF` statements when one test protects another.
- Exact syntax tolerances (semicolon after `THEN`, empty branches) vary by vendor. Verify them in your platform's documentation.

### Typical Applications

| Application | Example |
| --- | --- |
| Alarm generation | Set `HighAlarm` when temperature exceeds a limit |
| Mode selection | Choose between manual and automatic setpoints |
| Interlocks and permissives | Allow a motor start only when conditions are met |
| Hysteresis control | Open a fill valve at a low level and close it at a high level |
| Fault handling | Switch to a safe state when a sensor fails |
| Range and validity checks | Reject out-of-range input before calculation |
| Guarding operations | Prevent division by zero or an invalid array index |
| Priority logic | Choose the highest-priority request among several |
| Edge and event handling | Execute a one-time action when a flag changes |

### Execution Flow

```mermaid
flowchart TD
    A["Start of IF statement"] --> B{"Condition 1 TRUE?"}
    B -->|"Yes"| C["Execute block 1"]
    B -->|"No"| D{"Condition 2 TRUE? (ELSIF)"}
    D -->|"Yes"| E["Execute block 2"]
    D -->|"No"| F{"ELSE present?"}
    F -->|"Yes"| G["Execute ELSE block"]
    F -->|"No"| H["Do nothing, outputs keep values"]
    C --> I["END_IF: continue after statement"]
    E --> I
    G --> I
    H --> I
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" role="img">
<title>IF ELSIF ELSE Branch Priority (svg_diagram)</title>
<rect x="0" y="0" width="720" height="330" fill="#ffffff" stroke="#999999" />
<text x="360" y="24" text-anchor="middle" font-family="Arial" font-size="16" font-weight="bold" fill="#111111">IF ELSIF ELSE Branch Priority (svg_diagram)</text>
<rect x="30" y="46" width="200" height="40" fill="#cde7ff" stroke="#333333" />
<text x="130" y="71" text-anchor="middle" font-family="Courier New" font-size="13" fill="#111111">IF Temp &gt; 100 THEN</text>
<rect x="280" y="46" width="200" height="40" fill="#f4b6b0" stroke="#333333" />
<text x="380" y="71" text-anchor="middle" font-family="Courier New" font-size="13" fill="#111111">Trip := TRUE</text>
<text x="500" y="71" font-family="Arial" font-size="12" fill="#111111">Checked 1st: highest priority</text>
<rect x="30" y="106" width="200" height="40" fill="#cde7ff" stroke="#333333" />
<text x="130" y="131" text-anchor="middle" font-family="Courier New" font-size="13" fill="#111111">ELSIF Temp &gt; 80 THEN</text>
<rect x="280" y="106" width="200" height="40" fill="#ffe3b3" stroke="#333333" />
<text x="380" y="131" text-anchor="middle" font-family="Courier New" font-size="13" fill="#111111">Warn := TRUE</text>
<text x="500" y="131" font-family="Arial" font-size="12" fill="#111111">Checked only if 1st is FALSE</text>
<rect x="30" y="166" width="200" height="40" fill="#cde7ff" stroke="#333333" />
<text x="130" y="191" text-anchor="middle" font-family="Courier New" font-size="13" fill="#111111">ELSIF Temp &lt; 10 THEN</text>
<rect x="280" y="166" width="200" height="40" fill="#d9f2d0" stroke="#333333" />
<text x="380" y="191" text-anchor="middle" font-family="Courier New" font-size="13" fill="#111111">LowTemp := TRUE</text>
<text x="500" y="191" font-family="Arial" font-size="12" fill="#111111">Checked only if 1st, 2nd FALSE</text>
<rect x="30" y="226" width="200" height="40" fill="#cde7ff" stroke="#333333" />
<text x="130" y="251" text-anchor="middle" font-family="Courier New" font-size="13" fill="#111111">ELSE</text>
<rect x="280" y="226" width="200" height="40" fill="#f2f2f2" stroke="#333333" />
<text x="380" y="251" text-anchor="middle" font-family="Courier New" font-size="13" fill="#111111">Normal := TRUE</text>
<text x="500" y="251" font-family="Arial" font-size="12" fill="#111111">Runs when none above match</text>

<text x="30" y="296" font-family="Arial" font-size="12" fill="`#111111`">Only one branch executes per pass. For Temp = 105, only the first branch runs, although 105 &gt; 80 is also TRUE.</text>

<text x="30" y="316" font-family="Arial" font-size="12" fill="`#111111`">Order the conditions from most restrictive or highest priority to least.</text>

</svg>

### Syntax Forms

#### Form 1: IF ... THEN ... END_IF

```iecst
IF Level > HighLimit THEN
    HighAlarm := TRUE;
END_IF
```

When the condition is FALSE, nothing happens and `HighAlarm` keeps its previous value. In this form, the alarm never clears itself.

#### Form 2: IF ... THEN ... ELSE ... END_IF

```iecst
IF Level > HighLimit THEN
    HighAlarm := TRUE;
ELSE
    HighAlarm := FALSE;
END_IF
```

Both outcomes are assigned, so `HighAlarm` always reflects the current condition. This is equivalent to the single assignment `HighAlarm := Level > HighLimit;`, and for a pure Boolean result the direct assignment is shorter and clearer.

#### Form 3: IF ... ELSIF ... END_IF

```iecst
IF Mode = 1 THEN
    Speed := 500;
ELSIF Mode = 2 THEN
    Speed := 1000;
END_IF
```

If neither condition is TRUE, `Speed` is not modified.

#### Form 4: IF ... ELSIF ... ELSE ... END_IF

```iecst
IF Mode = 1 THEN
    Speed := 500;
ELSIF Mode = 2 THEN
    Speed := 1000;
ELSE
    Speed := 0;                 // defined default
END_IF
```

A final `ELSE` that assigns a safe default ensures the output is defined for every input.

### Conditions

#### Valid Condition Expressions

| Condition form | Example |
| --- | --- |
| Boolean variable | `IF Running THEN` |
| Negated Boolean | `IF NOT Fault THEN` |
| Comparison | `IF Temp >= 75.0 THEN` |
| Combined comparison | `IF (Temp > 20.0) AND (Temp < 80.0) THEN` |
| Function result | `IF ABS(Error) < 0.5 THEN` |
| Function block output | `IF Timer1.Q THEN` |
| Bit test | `IF (Status AND 16#0004) <> 0 THEN` |
| Enumeration comparison | `IF State = E_State.Running THEN` |
| String comparison | `IF Recipe = 'A100' THEN` |

#### Common Condition Mistakes

| Mistake | Problem | Fix |
| --- | --- | --- |
| `IF Count THEN` with an `INT` | Type error, because an integer is not a `BOOL` | `IF Count <> 0 THEN` |
| `IF X := 5 THEN` | `:=` is assignment, which is invalid here | `IF X = 5 THEN` |
| `IF A > 5 AND B < 10 THEN` mixed with `OR` and no parentheses | Precedence surprises | Add parentheses |
| `IF Word AND 16#01 <> 0 THEN` | `<>` binds tighter than `AND`, causing a type error | `IF (Word AND 16#01) <> 0 THEN` |
| `IF RealA = RealB THEN` | Exact equality on floating point rarely holds | `IF ABS(RealA - RealB) < Tol THEN` |
| `IF Flag = TRUE THEN` | Valid but redundant | `IF Flag THEN` |
| `IF Flag = FALSE THEN` | Valid but harder to read | `IF NOT Flag THEN` |

#### Operator Precedence in Conditions

From highest to lowest: parentheses, function calls, `**`, unary `-` and `NOT`, `*` `/` `MOD`, `+` `-`, relational (`<`, `>`, `<=`, `>=`), equality (`=`, `<>`), `AND` (`&`), `XOR`, `OR`.

Because `AND` binds tighter than `OR`, the following two conditions differ:

```iecst
IF A OR B AND C THEN        // A OR (B AND C)
IF (A OR B) AND C THEN      // different logic
```

Parenthesize any condition that combines `AND` and `OR`.

### Examples

#### Example 1: Simple Alarm with Manual Reset

**Scenario:** A high-temperature alarm latches when the limit is exceeded and clears only on operator reset when the temperature is back to normal.

```iecst
IF Temp > HIGH_LIMIT THEN
    TempAlarm := TRUE;                       // latch on
ELSIF AlarmReset AND (Temp <= HIGH_LIMIT - DEADBAND) THEN
    TempAlarm := FALSE;                      // clear only on reset and recovery
END_IF
```

**Output**

| Temp | AlarmReset | Previous `TempAlarm` | New `TempAlarm` |
| --- | --- | --- | --- |
| 85.0 (limit 80.0) | FALSE | FALSE | TRUE |
| 78.0 | FALSE | TRUE | TRUE (latched) |
| 78.0 | TRUE | TRUE | TRUE (inside deadband of 5.0, not recovered enough) |
| 70.0 | TRUE | TRUE | FALSE |

This table assumes `HIGH_LIMIT = 80.0` and `DEADBAND = 5.0`. The alarm holds its value in the cases where neither branch runs, which is the intended latching behavior.

#### Example 2: Hysteresis (Two-Point) Level Control

**Scenario:** A fill valve opens at 30 percent level and closes at 80 percent. Between those levels, it keeps its previous state.

```iecst
IF NOT AutoEnable THEN
    FillValve := FALSE;
ELSIF Level <= LEVEL_START THEN
    FillValve := TRUE;
ELSIF Level >= LEVEL_STOP THEN
    FillValve := FALSE;
END_IF
// Between LEVEL_START and LEVEL_STOP the previous value of FillValve is retained
```

Hysteresis is a gap between the on threshold and the off threshold. It prevents rapid output cycling when a noisy signal sits near a single threshold. The retained value relies on `FillValve` being a variable that persists between scans, such as a `PROGRAM` or `FUNCTION_BLOCK` variable. A local variable inside a `FUNCTION` does not persist between calls.

**Output**

| Level (%) | AutoEnable | Previous `FillValve` | New `FillValve` |
| --- | --- | --- | --- |
| 25.0 | TRUE | FALSE | TRUE |
| 55.0 | TRUE | TRUE | TRUE (retained) |
| 85.0 | TRUE | TRUE | FALSE |
| 55.0 | TRUE | FALSE | FALSE (retained) |
| 25.0 | FALSE | TRUE | FALSE |

#### Example 3: Priority Logic with ELSIF

**Scenario:** A pump has a trip, an inhibit, a manual command, and an automatic demand. Priority runs from top to bottom.

```iecst
IF EStop OR Overload THEN
    PumpCmd    := FALSE;
    PumpStatus := 3;                   // tripped
ELSIF Maintenance THEN
    PumpCmd    := FALSE;
    PumpStatus := 2;                   // inhibited
ELSIF ManualMode THEN
    PumpCmd    := ManualStart;
    PumpStatus := 1;                   // manual
ELSIF AutoDemand THEN
    PumpCmd    := TRUE;
    PumpStatus := 0;                   // automatic running
ELSE
    PumpCmd    := FALSE;
    PumpStatus := 0;                   // idle
END_IF
```

The safety-related conditions appear first, so they override everything below. Every branch assigns both `PumpCmd` and `PumpStatus`, so neither output is ever left holding a stale value.

**Output**

| EStop | Maintenance | ManualMode | ManualStart | AutoDemand | `PumpCmd` | `PumpStatus` |
| --- | --- | --- | --- | --- | --- | --- |
| TRUE | any | any | any | any | FALSE | 3 |
| FALSE | TRUE | any | any | any | FALSE | 2 |
| FALSE | FALSE | TRUE | TRUE | any | TRUE | 1 |
| FALSE | FALSE | FALSE | n/a | TRUE | TRUE | 0 |
| FALSE | FALSE | FALSE | n/a | FALSE | FALSE | 0 |

This example assumes `Overload` is FALSE in the table rows shown. In a real design, an emergency stop should also be implemented in hardwired or safety-rated logic, not only in standard ST.

#### Example 4: Guarding Division and Array Access

```iecst
// Guard division
IF Count > 0 THEN
    Average := Sum / INT_TO_REAL(Count);
ELSE
    Average := 0.0;
    AvgInvalid := TRUE;
END_IF

// Guard array index: nested IF guarantees order of evaluation
IF (Index >= 0) THEN
    IF (Index <= 9) THEN
        Value := Data[Index];
    END_IF
END_IF
```

Because the standard does not guarantee short-circuit evaluation, a combined condition such as `(Index <= 9) AND (Data[Index] > 0)` may still read `Data[Index]` when the index is out of range. Nesting the tests prevents that. Newer editions of IEC 61131-3 add `AND_THEN` and `OR_ELSE` for guaranteed short-circuiting [Inference: support depends on the vendor's edition].

#### Example 5: Nested IF Statements

```iecst
IF SystemReady THEN
    IF Mode = 1 THEN
        IF Temp < SETPOINT THEN
            HeaterOn := TRUE;
        ELSE
            HeaterOn := FALSE;
        END_IF
    ELSE
        HeaterOn := FALSE;
    END_IF
ELSE
    HeaterOn := FALSE;
END_IF
```

Each `IF` needs its own `END_IF`, and the indentation shows which `ELSE` belongs to which `IF`. The compiler pairs an `ELSE` with the nearest unclosed `IF`. Deep nesting is hard to read. The same logic can be flattened with one combined condition:

```iecst
HeaterOn := SystemReady AND (Mode = 1) AND (Temp < SETPOINT);
```

#### Example 6: Edge Detection with IF

A **rising edge** is the transition of a Boolean from FALSE to TRUE. The `IF` statement can detect one by comparing the current value with the value from the previous scan:

```iecst
IF StartCmd AND NOT StartCmd_Prev THEN
    SequenceStep := 1;                // executes once per rising edge
END_IF
StartCmd_Prev := StartCmd;            // store current value for the next scan
```

The previous-value variable must keep its value between scans and must be updated at the end of the logic, after the test. A standard `R_TRIG` function block provides the same behavior in a ready-made form:

```iecst
StartTrig(CLK := StartCmd);
IF StartTrig.Q THEN
    SequenceStep := 1;
END_IF
```

#### Example 7: Selecting a Value by Range

```iecst
IF Temp < 0.0 THEN
    Zone := 0;                        // frozen
ELSIF Temp < 20.0 THEN
    Zone := 1;                        // cold
ELSIF Temp < 60.0 THEN
    Zone := 2;                        // normal
ELSIF Temp < 90.0 THEN
    Zone := 3;                        // hot
ELSE
    Zone := 4;                        // overheat
END_IF
```

Each branch implicitly includes the failure of all earlier conditions, so the tests only need the upper bound. For `Temp = 45.0`, the first two conditions are FALSE and the third is TRUE, so `Zone` is 2.

#### Example 8: Fault Handling and Safe-State Fallback

```iecst
IF SensorFault THEN
    ControlOutput := SAFE_OUTPUT;     // defined fallback value
    ControlMode   := 0;               // control disabled
ELSIF NOT Enable THEN
    ControlOutput := 0.0;
    ControlMode   := 0;
ELSE
    Error         := Setpoint - ProcessValue;
    ControlOutput := LIMIT(MN := 0.0, IN := Kp * Error, MX := 100.0);
    ControlMode   := 1;
END_IF
```

Putting the fault condition first means the normal calculation never runs with an invalid input.

### IF versus Other Constructs

| Need | Preferred construct | Reason |
| --- | --- | --- |
| Result is just a Boolean | Direct assignment: `Alarm := Level > Limit;` | Shorter, avoids stuck outputs |
| One branch on a single integer or enumeration | `CASE` | Clearer than a long `ELSIF` chain |
| Choose one of two values | `SEL(G, IN0, IN1)` or an `IF`/`ELSE` | `SEL` evaluates both inputs, so use `IF` when evaluating an input has side effects or risk |
| Clamp a value to a range | `LIMIT(MN, IN, MX)` | Concise and standard |
| Repeat a block | `FOR`, `WHILE`, `REPEAT` | `IF` does not loop |
| Ranges of real values | `IF`/`ELSIF` | `CASE` needs integer or enumerated selectors |
| Mutually exclusive states in a machine | `CASE` on a state variable | Easier to audit |

### Scan-Cycle Behavior

An `IF` statement runs every time its POU executes, normally once per scan. Understanding what happens between scans matters:

1. **Retained assignments:** A variable assigned only inside a branch keeps its last value in scans where that branch does not run.
2. **No waiting:** The program does not pause at an `IF` until a condition is TRUE. On each scan, the statement tests the current values and moves on.
3. **Execution time:** A taken branch adds the execution time of its statements, and a long chain of conditions adds the evaluation time of each failing test. This is usually small but should be considered in fast tasks.
4. **Order within a scan:** Later statements see the values written by earlier statements in the same scan. An input that changes mid-scan can be seen with different values in different tests, depending on how the platform updates its input image, so copy it to a local variable when a consistent snapshot is needed.

For one-shot actions (such as incrementing a counter on a pushbutton press), use edge detection, otherwise the action repeats on every scan while the condition stays TRUE:

```iecst
// WRONG: increments every scan while the button is held
IF PartSensor THEN
    PartCount := PartCount + 1;
END_IF

// CORRECT: increments once per rising edge
IF PartSensor AND NOT PartSensor_Prev THEN
    PartCount := PartCount + 1;
END_IF
PartSensor_Prev := PartSensor;
```

### Equivalent Logic Forms

An `IF` that assigns a Boolean can usually be written as a Boolean expression. For example:

```iecst
IF A AND B THEN
    Out := TRUE;
ELSE
    Out := FALSE;
END_IF
```

is equivalent to:

```iecst
Out := A AND B;
```

A seal-in (latch) in ladder terms:

```iecst
IF Start THEN
    Run := TRUE;
ELSIF Stop OR Fault THEN
    Run := FALSE;
END_IF
```

Here `Run` is set when `Start` is TRUE, even if `Stop` is also TRUE in the same scan, because the first branch has priority. This is a **set-dominant** latch. To make stop dominant, reorder the branches:

```iecst
IF Stop OR Fault THEN
    Run := FALSE;
ELSIF Start THEN
    Run := TRUE;
END_IF
```

For motor control, the stop-dominant form is normally required.

| Latch type | Winning condition when both are TRUE | Typical use |
| --- | --- | --- |
| Set-dominant | Start | Alarm latching, where setting must not be missed |
| Reset-dominant (stop-dominant) | Stop | Motor and equipment start/stop |

### Design Considerations and Best Practices

1. **Use a final `ELSE` to define a default.** When every possible input must produce a defined output, an explicit default prevents stale values.
2. **Order branches by priority.** Place safety, fault, and override conditions first, and routine conditions last.
3. **Keep conditions simple.** Break complex Boolean expressions into named Boolean variables, such as `CanStart := DoorClosed AND NOT Fault AND PressureOK;`.
4. **Parenthesize combined conditions.** Mixed `AND`/`OR` expressions are easier to review and safer.
5. **Test one variable consistently.** Use `CASE` when many branches compare one integer or enumeration to constants.
6. **Limit nesting depth.** More than about three levels is hard to follow. Flatten with combined conditions, early default assignments, or separate functions and function blocks.
7. **Assign outputs in one place.** If several `IF` statements write the same variable, the last one in the scan wins, which makes the behavior hard to trace. Prefer one writer per variable.
8. **Default before test.** Assign a default value first and override it in the `IF`, as an alternative to an `ELSE`:

```iecst
   Alarm := FALSE;
   IF Level > HighLimit THEN
       Alarm := TRUE;
   END_IF
```

This is acceptable when done consistently, but a direct Boolean assignment is simpler.

9. **Use hysteresis for analog thresholds.** Separate on and off limits prevent chatter.

10. **Never rely on short-circuit evaluation.** Use nested `IF` statements for guards, unless your platform explicitly supports and documents `AND_THEN` and `OR_ELSE`.

11. **Do not test `REAL` values with exact equality.** Use a tolerance.

12. **Avoid empty branches and stray semicolons.** `IF X THEN;` can create an empty statement on tolerant compilers and silently change the logic.

13. **Comment the reason, not the mechanism.** Explain why a branch exists, particularly for overrides and workarounds.

14. **Test every branch**, including the `ELSE` and the boundary values of each comparison.

15. **Use certified safety logic for safety functions.** Standard ST `IF` statements do not provide safety integrity by themselves. Safety logic follows the vendor's certified language subset.

### Common Errors

| Error | Example | Fix |
| --- | --- | --- |
| Missing `THEN` | `IF X > 5` | Add `THEN` |
| Missing `END_IF` | Block not closed | Close every `IF` |
| `ELSEIF` or `ELSE IF` | `ELSEIF X > 5 THEN` | Use `ELSIF` |
| Semicolon after `THEN` | `IF X THEN;` | Remove it |
| Assignment in a condition | `IF X := 1 THEN` | Use `=` |
| Integer used as condition | `IF Count THEN` | `IF Count <> 0 THEN` |
| Missing semicolon inside a branch | `Y := 1` | Add `;` |
| Unparenthesized mixed logic | `A OR B AND C` | Add parentheses |
| Unreachable branch | `IF X > 5 ... ELSIF X > 10 ...` (the second never runs) | Order from most restrictive to least |
| Output left stale | Assigned only in one branch | Add `ELSE` or a default assignment |
| Action repeating every scan | Level-triggered counter | Use edge detection |
| Dangling `ELSE` confusion | Nested `IF` without clear indentation | Indent consistently and comment |

**Unreachable branch example:**

```iecst
IF Temp > 50.0 THEN
    Level := 1;
ELSIF Temp > 80.0 THEN       // never executes: any Temp > 80 already matched above
    Level := 2;
END_IF
```

Reorder so that the most restrictive condition comes first:

```iecst
IF Temp > 80.0 THEN
    Level := 2;
ELSIF Temp > 50.0 THEN
    Level := 1;
END_IF
```

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Output never turns off | Assigned only in a TRUE branch, with no clearing path | Add an `ELSE`, a reset condition, or a direct assignment |
| Output flickers near a threshold | Single threshold with a noisy signal | Add hysteresis or a filter |
| `IF` body always executes | Stray semicolon after `THEN`, or a condition that is always TRUE | Remove the semicolon, and monitor the condition online |
| Branch never executes | Earlier condition always matches, or the condition is unreachable | Reorder branches, and test boundaries |
| Counter increments continuously | Level-triggered condition | Use a rising-edge detection |
| Compile error on the condition | Non-`BOOL` expression or mixed types | Use explicit comparison and conversion |
| Logic behaves differently after adding `OR` | Precedence changed the grouping | Add parentheses |
| Runtime fault inside a guarded expression | Operands evaluated despite the guard | Use nested `IF` statements |
| Output changes only every other scan | Written in more than one place, or conflicting writers | Search for all assignments to the variable |
| Value does not persist between calls | Variable is local to a `FUNCTION` | Use a `FUNCTION_BLOCK` or `PROGRAM` variable |
| Online edit changes behavior unexpectedly | Retained variable state differs from the cold start | Review initial and retained values |

### Commissioning and Review Checklist

1. Confirm that every `IF` has `THEN`, `END_IF`, and consistent indentation.
2. Check that all conditions are `BOOL` expressions and that mixed `AND`/`OR` logic is parenthesized.
3. Verify the branch order matches the intended priority.
4. Confirm that every output has a defined value in every branch, or is intentionally held.
5. Test each branch and the boundary values of every comparison, such as `<`, `<=`, and `=` at the exact limit.
6. Verify hysteresis behavior by sweeping the input up and down through the thresholds.
7. Check that one-shot actions use edge detection.
8. Confirm that division, array access, and square-root operations are guarded.
9. Check that no `REAL` equality tests remain.
10. Test the behavior of fault and fallback branches by simulating sensor failure.
11. Confirm that each variable has one writer, or that multiple writers are documented.
12. Review for nesting depth and simplify where possible.

### Practice Exercise

**Problem:** Write ST code for a booster pump with these requirements:

1. If an overload or low suction pressure (`SuctionPressure < 1.5` bar) is active, the pump must stop, and a `Trip` alarm must latch until `Reset` is pressed with both conditions cleared.
2. If the pump is not tripped, `AutoMode` is TRUE, and discharge pressure is below 4.0 bar, start the pump. Stop it when the pressure reaches 5.5 bar.
3. In manual mode, the pump follows `ManualStart`.
4. Provide a status code: 0 = idle, 1 = running auto, 2 = running manual, 3 = tripped.

**Solution outline:**

1. Compute a `TripCondition` Boolean first to keep the main `IF` readable.
2. Latch `Trip` with a reset-dominant structure that clears only when `Reset` is pressed and the trip condition is gone.
3. Use the trip at the top of the priority chain.
4. Use hysteresis (4.0 bar on, 5.5 bar off) for automatic mode, which retains the previous command between the two thresholds.
5. Assign the status code in each branch.

**Example**

```iecst
PROGRAM PRG_BoosterPump
VAR
    Overload        : BOOL;
    SuctionPressure : REAL;       // bar
    DischargePress  : REAL;       // bar
    AutoMode        : BOOL;
    ManualStart     : BOOL;
    Reset           : BOOL;
    Trip            : BOOL;
    TripCondition   : BOOL;
    PumpCmd         : BOOL;
    Status          : INT;
END_VAR
VAR CONSTANT
    SUCTION_MIN : REAL := 1.5;
    PRESS_START : REAL := 4.0;
    PRESS_STOP  : REAL := 5.5;
END_VAR

TripCondition := Overload OR (SuctionPressure < SUCTION_MIN);

// Trip latch: sets on condition, clears only on reset with the condition gone
IF TripCondition THEN
    Trip := TRUE;
ELSIF Reset THEN
    Trip := FALSE;
END_IF

// Command and status, in priority order
IF Trip THEN
    PumpCmd := FALSE;
    Status  := 3;
ELSIF NOT AutoMode THEN
    PumpCmd := ManualStart;
    IF PumpCmd THEN
        Status := 2;
    ELSE
        Status := 0;
    END_IF
ELSE
    // automatic mode with hysteresis
    IF DischargePress < PRESS_START THEN
        PumpCmd := TRUE;
    ELSIF DischargePress >= PRESS_STOP THEN
        PumpCmd := FALSE;
    END_IF
    IF PumpCmd THEN
        Status := 1;
    ELSE
        Status := 0;
    END_IF
END_IF
END_PROGRAM
```

**Output**

| Scenario | `Trip` | `PumpCmd` | `Status` |
| --- | --- | --- | --- |
| Auto, discharge 3.5 bar, no faults | FALSE | TRUE | 1 |
| Auto, discharge 4.8 bar, was running | FALSE | TRUE (retained) | 1 |
| Auto, discharge 5.6 bar | FALSE | FALSE | 0 |
| Suction 1.2 bar | TRUE | FALSE | 3 |
| Reset pressed while suction is still 1.2 bar | TRUE | FALSE | 3 |
| Suction restored to 2.0 bar and Reset pressed | FALSE | follows mode | 0, 1, or 2 |
| Manual mode with `ManualStart` TRUE | FALSE | TRUE | 2 |

In the trip latch, the `TripCondition` branch comes first, so a held reset cannot clear the trip while the fault is still present. A pump trip handled only in standard ST is not a safety function. Protective shutdowns that carry personnel or equipment risk need hardwired or safety-rated implementations.

**Conclusion**

The `IF THEN ELSIF ELSE END_IF` statement gives Structured Text its basic decision-making ability. It evaluates `BOOL` conditions from top to bottom, executes only the first matching branch, and leaves variables unchanged when no branch assigns them. Reliable use depends on writing explicit Boolean conditions, ordering branches by priority, defining defaults with a final `ELSE`, parenthesizing combined conditions, using hysteresis for analog thresholds, detecting edges for one-shot actions, and guarding operations with nested `IF` statements instead of depending on short-circuit evaluation. Because tolerated syntax variations, evaluation details, and variable persistence rules differ across vendors, verify them in the documentation for your controller and test every branch, including boundary values, on the actual hardware.

**Related Topics**

- CASE statements and multi-way selection
- Boolean expressions, operator precedence, and parentheses
- Comparison operators and floating-point tolerance
- Hysteresis, deadband, and anti-chatter techniques
- Edge detection with `R_TRIG` and `F_TRIG`
- Latching, seal-in, and set/reset dominance
- State machines in Structured Text
- Loops: FOR, WHILE, and REPEAT
- Guarding against division by zero and invalid array indexes
- Selection functions: `SEL`, `MUX`, `LIMIT`, `MIN`, `MAX`
- Scan cycle behavior and variable persistence
- Safety-rated logic versus standard control logic