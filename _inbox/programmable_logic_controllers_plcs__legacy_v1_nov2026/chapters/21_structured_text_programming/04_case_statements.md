## CASE Statements

A `CASE` statement is the multi-way selection construct of the IEC 61131-3 Structured Text (ST) language. It evaluates one integer-compatible expression (the **selector**) and executes exactly one of several statement groups, depending on which constant label matches the selector's value. It is the standard ST tool for state machines, operating-mode dispatch, command decoding, and value classification. In all of these, a long chain of `IF ... ELSIF` comparisons against the same variable would be harder to read and maintain.

### Purpose and Role

PLC programs repeatedly need to answer "which of N known cases am I in?" Typical examples include:

- Which operating mode is selected (Off, Manual, Auto)?
- Which step of a sequence is active (Idle, Fill, Mix, Drain)?
- Which command code did the HMI or a supervisory system send?
- Which alarm band does a diagnostic code belong to?

`CASE` expresses these questions directly. The selector appears once, each case is a labelled branch, and an optional `ELSE` branch catches every unlisted value.

**Key Points**

- The selector is evaluated **once** per execution of the `CASE` statement.
- Only **one** branch executes. IEC 61131-3 has no fall-through, so no `break` statement is needed.
- Labels must be **constants**, either literals or declared constants. Variables are not allowed.
- Labels can be single values, comma-separated lists, subranges (`a..b`), or combinations of these.
- `ELSE` is optional but strongly recommended for defensive programming.
- If no label matches and there is no `ELSE`, nothing in the statement executes.

### Syntax

```iecst
CASE <selector_expression> OF
    <label_list_1>:
        <statements>;
    <label_list_2>:
        <statements>;
    ...
ELSE
    <default_statements>;
END_CASE;
```

**Label list forms**

| Form | Example | Meaning |
| --- | --- | --- |
| Single value | `5:` | Matches when selector = 5 |
| Value list | `1, 3, 7:` | Matches 1, 3, or 7 |
| Subrange | `10..19:` | Matches any integer from 10 through 19 inclusive |
| Mixed | `0, 5..9, 99:` | Matches 0, 5 through 9, or 99 |
| Enumerated value | `E_Mode.AUTO:` | Matches an enumeration member (platform-dependent notation) |
| Declared constant | `STATE_IDLE:` | Matches the value of a `CONSTANT` |

**Selector data types**

| Supported | Not supported |
| --- | --- |
| `SINT`, `INT`, `DINT`, `LINT` | `REAL`, `LREAL` |
| `USINT`, `UINT`, `UDINT`, `ULINT` | `STRING`, `WSTRING` |
| `BYTE`, `WORD`, `DWORD` (platform-dependent) | `BOOL` (use `IF` instead) |
| Enumerated types (IEC 61131-3 Edition 2 and later; platform-dependent) | Structures, arrays |

Behavior, accepted types, and diagnostics vary by vendor and firmware or IDE version. Always verify them against your platform's documentation.

### Execution Semantics

```mermaid
flowchart TD
    A([Enter CASE]) --> B[Evaluate selector once]
    B --> C{Matches label set 1?}
    C -- Yes --> D[Execute branch 1]
    C -- No --> E{Matches label set 2?}
    E -- Yes --> F[Execute branch 2]
    E -- No --> G{ELSE branch present?}
    G -- Yes --> H[Execute ELSE branch]
    G -- No --> I[Execute nothing]
    D --> J([END_CASE - continue program])
    F --> J
    H --> J
    I --> J
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" font-family="Arial, sans-serif" font-size="13">
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-weight="bold" fill="#111111">CASE Dispatch Model (svg_diagram)</text>
<rect x="20" y="120" width="140" height="50" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="90" y="141" text-anchor="middle" fill="#111111">Selector</text>
<text x="90" y="158" text-anchor="middle" fill="#111111">iState = 20</text>
<rect x="250" y="45" width="200" height="40" rx="6" fill="#f3f4f6" stroke="#555555" />
<text x="350" y="70" text-anchor="middle" fill="#111111">10: Branch A</text>
<rect x="250" y="100" width="200" height="40" rx="6" fill="#bbf7d0" stroke="#15803d" stroke-width="2" />
<text x="350" y="125" text-anchor="middle" fill="#111111">20, 30: Branch B (selected)</text>
<rect x="250" y="155" width="200" height="40" rx="6" fill="#f3f4f6" stroke="#555555" />
<text x="350" y="180" text-anchor="middle" fill="#111111">40..49: Branch C</text>
<rect x="250" y="210" width="200" height="40" rx="6" fill="#f3f4f6" stroke="#555555" />
<text x="350" y="235" text-anchor="middle" fill="#111111">ELSE: Default branch</text>
<rect x="520" y="120" width="100" height="50" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="570" y="150" text-anchor="middle" fill="#111111">END_CASE</text>
<line x1="160" y1="145" x2="248" y2="65" stroke="#333333" marker-end="url(#arr)" />
<line x1="160" y1="145" x2="248" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="160" y1="145" x2="248" y2="175" stroke="#333333" marker-end="url(#arr)" />
<line x1="160" y1="145" x2="248" y2="230" stroke="#333333" marker-end="url(#arr)" />
<line x1="450" y1="120" x2="518" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="320" y="282" text-anchor="middle" fill="#111111">Exactly one branch runs per execution; no fall-through</text>
</svg>

**Scan-cycle implications**

A PLC executes its program cyclically (the **scan cycle**: read inputs, execute logic, write outputs). Each time the `CASE` statement is reached in a scan, it evaluates the selector and runs one branch. Several consequences follow:

1. If a branch changes the selector variable (for example, advancing a state variable), the new value takes effect on the **next** scan unless the code explicitly re-evaluates the `CASE`. This is usually the desired behavior in state machines.
2. Only the active branch's statements execute. Outputs assigned in other branches are not touched during that scan, so they hold their previous values (see Common Pitfalls).
3. Function block instances called only inside inactive branches are not executed. Whether that matters depends on the block (see the timer pattern below).

### Basic Examples

#### Operating Mode Selection

**Example**

```iecst
PROGRAM PRG_ModeControl
VAR
    iMode           : INT := 0;     (* 0=Off, 1=Manual, 2=Auto *)
    xRunEnable      : BOOL;
    xManualJogOK    : BOOL;
    xAutoSeqEnable  : BOOL;
    xModeFault      : BOOL;
END_VAR

(* Default all mode-dependent outputs to a safe value *)
xRunEnable     := FALSE;
xManualJogOK   := FALSE;
xAutoSeqEnable := FALSE;
xModeFault     := FALSE;

CASE iMode OF
    0:  (* OFF *)
        xRunEnable := FALSE;

    1:  (* MANUAL *)
        xRunEnable   := TRUE;
        xManualJogOK := TRUE;

    2:  (* AUTO *)
        xRunEnable     := TRUE;
        xAutoSeqEnable := TRUE;

ELSE
    (* Invalid selector value: fail safe *)
    xModeFault := TRUE;
END_CASE;
```

**Output**

| `iMode` | `xRunEnable` | `xManualJogOK` | `xAutoSeqEnable` | `xModeFault` |
| --- | --- | --- | --- | --- |
| 0 | FALSE | FALSE | FALSE | FALSE |
| 1 | TRUE | TRUE | FALSE | FALSE |
| 2 | TRUE | FALSE | TRUE | FALSE |
| 7 | FALSE | FALSE | FALSE | TRUE |

The "default then override" pattern at the top of the example guarantees that outputs from a previously active branch never remain stuck on.

#### Value Lists and Ranges

**Example**

```iecst
VAR
    iAlarmCode : INT;
    iSeverity  : INT;   (* 0=None, 1=Info, 2=Warning, 3=Critical, 9=Unknown *)
END_VAR

CASE iAlarmCode OF
    0:                  iSeverity := 0;
    1, 2, 3:            iSeverity := 1;
    10..19:             iSeverity := 2;
    20..29, 99:         iSeverity := 3;
ELSE
    iSeverity := 9;
END_CASE;
```

**Output**

| `iAlarmCode` | `iSeverity` |
| --- | --- |
| 0 | 0 |
| 2 | 1 |
| 15 | 2 |
| 25 | 3 |
| 99 | 3 |
| 50 | 9 |

Labels must not overlap. In the example, `20..29` and `99` are disjoint. Most compilers reject duplicate or overlapping labels, but diagnostics vary by platform.

#### Using Named Constants

**Example**

```iecst
VAR CONSTANT
    ST_IDLE     : INT := 0;
    ST_RUNNING  : INT := 10;
    ST_STOPPING : INT := 20;
    ST_FAULT    : INT := 99;
END_VAR

VAR
    iState : INT := ST_IDLE;
END_VAR

CASE iState OF
    ST_IDLE:      (* wait for start *)
    ST_RUNNING:   (* run process *)
    ST_STOPPING:  (* ramp down *)
    ST_FAULT:     (* hold safe outputs *)
ELSE
    iState := ST_FAULT;
END_CASE;
```

Named constants replace "magic numbers" and make the code self-documenting. Whether named constants are accepted as labels depends on the platform, so verify this for your target.

### State Machines with CASE

The most important use of `CASE` in PLC programming is the **finite state machine (FSM)**. An FSM is a model in which a controller is in exactly one of a finite set of states at a time and moves between states when defined transition conditions become true. A state variable holds the current state, and `CASE` dispatches on it.

```mermaid
stateDiagram-v2
    [*] --> IDLE
    IDLE --> PRECHECK : xStart AND NOT xEStop
    PRECHECK --> FILLING : checks OK
    PRECHECK --> FAULT : check failed
    FILLING --> SETTLING : level >= setpoint
    FILLING --> FAULT : fill timeout
    SETTLING --> DISCHARGE : settle timer done
    DISCHARGE --> IDLE : level <= low limit
    FAULT --> IDLE : xReset
```

#### Complete Filling Station Example

**Example**

Enumeration definition (IEC 61131-3 Edition 2 style, as used in CODESYS-based systems):

```iecst
TYPE E_FillState :
(
    IDLE      := 0,
    PRECHECK  := 10,
    FILLING   := 20,
    SETTLING  := 30,
    DISCHARGE := 40,
    FAULT     := 90
);
END_TYPE
```

Program:

```iecst
PROGRAM PRG_FillStation
VAR
    eState          : E_FillState := E_FillState.IDLE;
    ePrevState      : E_FillState := E_FillState.IDLE;
    xStateEntry     : BOOL;

    (* Inputs *)
    xStart          : BOOL;
    xEStopOK        : BOOL;
    xReset          : BOOL;
    rLevel          : REAL;          (* 0.0 - 100.0 percent *)

    (* Parameters *)
    rFillSetpoint   : REAL := 90.0;
    rLowLimit       : REAL := 5.0;

    (* Outputs *)
    xInletValve     : BOOL;
    xOutletValve    : BOOL;
    xFaultLamp      : BOOL;

    (* Timers *)
    tFillTimeout    : TON;
    tSettle         : TON;
END_VAR

(* 1. Detect first scan of a newly entered state *)
xStateEntry := (eState <> ePrevState);
ePrevState  := eState;

(* 2. Call timers every scan; their IN depends on the current state *)
tFillTimeout(IN := (eState = E_FillState.FILLING),  PT := T#120S);
tSettle     (IN := (eState = E_FillState.SETTLING), PT := T#5S);

(* 3. Default outputs to safe values; states re-assert as needed *)
xInletValve  := FALSE;
xOutletValve := FALSE;
xFaultLamp   := FALSE;

(* 4. State dispatch *)
CASE eState OF

    E_FillState.IDLE:
        IF xStart AND xEStopOK THEN
            eState := E_FillState.PRECHECK;
        END_IF;

    E_FillState.PRECHECK:
        IF NOT xEStopOK THEN
            eState := E_FillState.FAULT;
        ELSIF rLevel < rFillSetpoint THEN
            eState := E_FillState.FILLING;
        ELSE
            eState := E_FillState.FAULT;   (* tank already full *)
        END_IF;

    E_FillState.FILLING:
        xInletValve := TRUE;
        IF NOT xEStopOK OR tFillTimeout.Q THEN
            eState := E_FillState.FAULT;
        ELSIF rLevel >= rFillSetpoint THEN
            eState := E_FillState.SETTLING;
        END_IF;

    E_FillState.SETTLING:
        (* valves closed by default *)
        IF NOT xEStopOK THEN
            eState := E_FillState.FAULT;
        ELSIF tSettle.Q THEN
            eState := E_FillState.DISCHARGE;
        END_IF;

    E_FillState.DISCHARGE:
        xOutletValve := TRUE;
        IF NOT xEStopOK THEN
            eState := E_FillState.FAULT;
        ELSIF rLevel <= rLowLimit THEN
            eState := E_FillState.IDLE;
        END_IF;

    E_FillState.FAULT:
        xFaultLamp := TRUE;
        IF xReset AND xEStopOK THEN
            eState := E_FillState.IDLE;
        END_IF;

ELSE
    (* Unknown state value (memory corruption, bad cast, etc.) *)
    eState := E_FillState.FAULT;
END_CASE;
```

**Output**

Scan-by-scan trace for one successful cycle (`xEStopOK` = TRUE throughout; timers abbreviated):

| Scan | Event | `eState` at start of scan | `eState` at end of scan | `xInletValve` | `xOutletValve` |
| --- | --- | --- | --- | --- | --- |
| 1 | Idle, no start | IDLE | IDLE | FALSE | FALSE |
| 2 | `xStart` = TRUE | IDLE | PRECHECK | FALSE | FALSE |
| 3 | Level 20.0 < 90.0 | PRECHECK | FILLING | FALSE | FALSE |
| 4 to n | Level rising | FILLING | FILLING | TRUE | FALSE |
| n+1 | Level 90.0 reached | FILLING | SETTLING | TRUE | FALSE |
| n+2 to m | Settle timer running | SETTLING | SETTLING | FALSE | FALSE |
| m+1 | Settle timer done | SETTLING | DISCHARGE | FALSE | FALSE |
| m+2 to p | Draining | DISCHARGE | DISCHARGE | FALSE | TRUE |
| p+1 | Level 5.0 reached | DISCHARGE | IDLE | FALSE | TRUE |

Notice that the transition scan still asserts the old state's output (for example `xInletValve` on scan n+1). The new state's outputs take effect on the next scan. If this one-scan overlap matters for your process, place output logic after the `CASE` statement and base it on the **new** state value.

#### Separating Transition Logic from Output Logic

A robust variant keeps the `CASE` statement responsible only for transitions and drives outputs in a second block that reads the resulting state:

```iecst
(* Block A: transitions *)
CASE eState OF
    E_FillState.IDLE:
        IF xStart AND xEStopOK THEN eState := E_FillState.PRECHECK; END_IF;
    (* ... other transitions ... *)
ELSE
    eState := E_FillState.FAULT;
END_CASE;

(* Block B: outputs, derived from the final state of this scan *)
xInletValve  := (eState = E_FillState.FILLING);
xOutletValve := (eState = E_FillState.DISCHARGE);
xFaultLamp   := (eState = E_FillState.FAULT);
```

Because every output is assigned unconditionally from the state, no output can be left latched by a branch that did not execute.

#### State Entry Actions

Some actions must run **once** when a state is entered (resetting a counter, sending a command pulse, latching a timestamp). Use the `xStateEntry` flag computed from the previous state value:

```iecst
CASE eState OF
    E_FillState.FILLING:
        IF xStateEntry THEN
            diFillCycleCount := diFillCycleCount + 1;   (* executes once per entry *)
        END_IF;
        xInletValve := TRUE;
END_CASE;
```

### Nested CASE Statements

A `CASE` can be placed inside a branch of another `CASE`. This suits hierarchical designs, such as an outer operating-mode machine with an inner sequence machine active only in Auto mode.

**Example**

```iecst
CASE iMode OF
    1:  (* MANUAL *)
        xJogEnable := TRUE;

    2:  (* AUTO: run the inner sequence *)
        CASE iAutoStep OF
            0:  IF xStart THEN iAutoStep := 10; END_IF;
            10: xConveyorRun := TRUE;
                IF xPartAtStop THEN iAutoStep := 20; END_IF;
            20: xConveyorRun := FALSE;
                xPressDown   := TRUE;
                IF xPressAtBottom THEN iAutoStep := 30; END_IF;
            30: xPressDown := FALSE;
                IF xPressAtTop THEN iAutoStep := 0; END_IF;
        ELSE
            iAutoStep := 0;
        END_CASE;

ELSE
    iAutoStep := 0;      (* reset inner machine outside Auto mode *)
    xJogEnable := FALSE;
END_CASE;
```

Keep nesting shallow (two levels is a practical limit). Beyond that, move each inner machine into its own function block, method, or program organization unit.

### Command Dispatch

**Example**

```iecst
VAR
    iHmiCmd     : INT;      (* written by HMI; 0 = no command *)
    xPumpStart  : BOOL;
    xPumpStop   : BOOL;
    xAlarmAck   : BOOL;
END_VAR

xPumpStart := FALSE;
xPumpStop  := FALSE;
xAlarmAck  := FALSE;

CASE iHmiCmd OF
    0:      ;                          (* no command: empty statement *)
    1:      xPumpStart := TRUE;
    2:      xPumpStop  := TRUE;
    3, 4:   xAlarmAck  := TRUE;        (* 3 = ack one, 4 = ack all *)
ELSE
    ;                                  (* ignore unknown codes, or log them *)
END_CASE;

iHmiCmd := 0;   (* consume the command so it acts as a one-scan pulse *)
```

Resetting the command register after dispatch converts a level command into a one-scan pulse, which prevents repeated execution on every scan. If the HMI or a network master writes the register asynchronously, consider a handshake instead, such as a command counter or an acknowledge bit.

### Platform Notes

The IEC 61131-3 standard defines the construct, but implementations differ in what they accept.

| Platform / Environment | Notes (verify against your version's documentation) |
| --- | --- |
| CODESYS and CODESYS-based runtimes | Supports lists, ranges, constants, and enumerations as labels. `END_CASE;` terminates the statement. |
| Beckhoff TwinCAT 3 | CODESYS-compatible syntax, including enumerations. Inline `//` comments are accepted. |
| Siemens TIA Portal (SCL) | Syntax is `CASE ... OF ... ELSE ... END_CASE;`. Local variables are referenced with `#`. Labels may use lists and ranges. Enumeration support varies by CPU family and version. |
| Rockwell Studio 5000 (Logix ST) | Selector is a numeric expression. Labels are typically numeric values, lists, or ranges. Enumerated types are not part of the language, so states are conventionally `DINT` values. Check whether named constants are accepted as labels in your firmware. |
| Other vendors (Omron, Mitsubishi, Schneider, etc.) | Most IEC-compliant IDEs support the same core syntax. Support for ranges and enumerations varies. |

[Inference] Some compilers translate dense integer labels into a jump table, which can make a `CASE` faster than an equivalent `IF/ELSIF` chain. This is unbenchmarked and depends on the compiler, so the readability benefit of `CASE` matters more than any speed difference.

### CASE versus IF/ELSIF

| Criterion | `CASE` | `IF/ELSIF` |
| --- | --- | --- |
| Compares one integer or enumerated value against constants | Ideal | Verbose |
| Compares different variables or relational conditions | Not possible | Required |
| REAL, BOOL, or STRING comparison | Not supported | Supported |
| Ranges of integer values | `a..b` | `(x >= a) AND (x <= b)` |
| Mutual exclusivity enforced | Yes, one branch only | Only by ordering conditions |
| Readability for state machines | High | Degrades as branches increase |
| Overlapping conditions allowed | No (labels must be unique) | Yes (first true wins) |

Use `CASE` when the decision is a discrete choice on a single integer-compatible value. Use `IF` when the decision depends on comparisons, floating-point values, or multiple independent variables.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Assigning an output only inside a branch | When the state changes, the output keeps its last value and appears "stuck" | Default outputs before the `CASE`, or derive outputs from the state after it |
| Calling a `TON` (or other time-dependent function block) only inside its state's branch | The timer is not called while inactive, so `IN` may not be cleared and the elapsed time may be misinterpreted on re-entry | Call timers every scan, outside the `CASE`, with `IN` driven by `(eState = ...)` |
| Missing `ELSE` | Unexpected selector values silently do nothing, and a corrupted state variable can hang the machine | Always add `ELSE` that moves to a safe or fault state |
| Using magic numbers | Hard to read and maintain, and easy to mistype | Use enumerations or named constants |
| Using a `REAL` selector | Compile error, and floating-point equality is unreliable anyway | Scale and convert to an integer with explicit rounding before the `CASE` |
| Variable label values (`iLimit:`) | Compile error, since labels must be constants | Use `IF` for variable comparisons |
| Overlapping or duplicate labels | Compile error or ambiguous logic | Keep label sets disjoint |
| Expecting fall-through (as in C) | Statements intended to run for several labels run for only one | Use a label list (`1, 2, 3:`) to share a branch |
| Expecting a state change to run the new branch immediately | The new branch runs on the next scan | Design for one-state-per-scan behavior, or restructure deliberately |
| Writing the state variable from several places | Race conditions and unpredictable transitions | Allow only one writer (the `CASE` itself), plus an explicit reset or init path |
| Missing semicolon after `END_CASE` | Compile error | Terminate with `END_CASE;` |
| Huge branch bodies | Unreadable, hard to test | Move logic into functions, function blocks, or methods and call them from the branch |

### Best Practices

1. Use enumerated types when the platform supports them, and named constants otherwise.
2. Always include an `ELSE` branch that drives the system to a defined safe state and raises a diagnostic.
3. Keep exactly one place where the state variable is written for normal transitions.
4. Separate transition logic from output logic where practical.
5. Default outputs to their safe value before dispatching.
6. Add per-state supervision timeouts so a stalled sequence becomes a fault instead of a silent hang.
7. Expose the current state to the HMI as a number or text for diagnostics.
8. Comment each label with the state's purpose, entry conditions, and exit conditions.
9. Space state numbers (0, 10, 20, ...) so new states can be inserted without renumbering.
10. Treat `CASE` logic as process control only. Emergency stop and other safety functions belong in safety-rated hardware or safety programs, not in standard ST state machines.

### Testing and Debugging

- **Online monitoring:** Watch the state variable while the machine runs and confirm each transition matches the intended condition.
- **Forced transitions:** In a simulation or commissioning environment, write each state value manually to confirm every branch drives the correct outputs. Include an out-of-range value to test `ELSE`.
- **Transition logging:** Record previous state, new state, and a timestamp on change. A small ring buffer is often enough for post-mortem analysis.
- **Coverage checklist:** For each state, test every outgoing transition, every fault path, and the reset path.
- **Behavior caveat:** Breakpoint and single-step behavior on a running controller varies by platform and can affect process timing. Use these features only in safe, simulated, or offline conditions.

### Conclusion

The `CASE` statement gives Structured Text a clear, compiler-checked way to select one of many mutually exclusive actions from a single integer or enumerated selector. Used with named states, a defensive `ELSE`, unconditional timer calls, and a default-then-override output strategy, it forms the backbone of reliable PLC sequencing, mode handling, and command decoding.

**Related Topics**

- IF/THEN/ELSIF/ELSE selection statements
- Finite state machine design and state-transition diagrams
- Enumerated data types and named constants (`TYPE ... END_TYPE`, `VAR CONSTANT`)
- Sequential Function Chart (SFC) as an alternative to ST state machines
- Timers (TON, TOF, TP) and their use in state supervision
- Rising-edge and falling-edge detection (R_TRIG, F_TRIG) for one-shot commands
- FOR, WHILE, and REPEAT iteration statements
- Functions, function blocks, methods, and actions for modularizing branch logic
- Alarm and fault handling patterns, including latching, acknowledge, and reset
- HMI command interfaces and handshake protocols