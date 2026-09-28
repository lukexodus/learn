## Structured Text Syntax and Control Structures


### Overview

Structured Text (ST) is one of the five IEC 61131-3 programming languages and the only one modeled directly on textual, high-level programming language conventions rather than a graphical relay- or flowchart-based paradigm. ST resembles Pascal in its syntax and structure, using keyword-delimited blocks, explicit statement termination, and standard programming control structures (conditionals, loops, case selection). It is commonly used for complex mathematical calculations, string manipulation, and algorithmic logic that would be cumbersome to express graphically in Ladder Diagram or Function Block Diagram, and is frequently used within action blocks and transitions of Sequential Function Charts.

### Basic Syntax Conventions

**Key Points**

- Every executable statement in ST terminates with a semicolon (`;`).
- Assignment uses the `:=` operator (distinct from the equality comparison operator `=`), e.g., `MotorSpeed := 1500.0;`.
- Comments are enclosed in `(* comment text *)` for block comments, with some platforms also supporting `//` for single-line comments.
- ST is generally case-insensitive for keywords and identifiers on most platforms, though consistent capitalization conventions (e.g., PascalCase for variables) are widely adopted as a readability practice. [Inference — case-sensitivity behavior is platform-dependent; verify against target IDE]
- Whitespace (including line breaks and indentation) is not syntactically significant beyond separating tokens, allowing free-form formatting; consistent indentation is nonetheless a strong readability convention, particularly for nested control structures.

### Variable Declaration



```
VAR
    Counter      : INT := 0;
    Temperature  : REAL;
    MotorRunning : BOOL := FALSE;
END_VAR
```

**Key Points**

- Variable declarations are grouped within `VAR...END_VAR` blocks (with variants such as `VAR_INPUT`, `VAR_OUTPUT`, `VAR_IN_OUT`, and `VAR_GLOBAL` governing scope and parameter-passing role, covered under Program Organizational Units).
- Initial values may be assigned at declaration using `:=`; if omitted, the variable typically defaults to a type-appropriate zero-equivalent value (`0`, `FALSE`, etc.), though default initialization behavior can vary by platform. [Inference — verify default initialization behavior against target platform]

### Conditional Structures

**IF / THEN / ELSIF / ELSE / END_IF**



```
IF TankLevel > HighSetpoint THEN
    InletValve := FALSE;
ELSIF TankLevel < LowSetpoint THEN
    InletValve := TRUE;
ELSE
    InletValve := InletValve;  (* hold current state *)
END_IF;
```

**Key Points**

- `ELSIF` (note: not `ELSE IF`) allows chaining multiple mutually exclusive conditions without nested `IF` blocks.
- The `ELSE` branch is optional; if omitted and none of the `IF`/`ELSIF` conditions are true, no assignment within that structure occurs for that scan.
- Every `IF` structure must be explicitly closed with `END_IF;` — omitting this is a common syntax error, particularly when converting from other languages with brace-delimited blocks.

**CASE / OF / ELSE / END_CASE**



```
CASE OperatingMode OF
    0: MachineState := 'IDLE';
    1: MachineState := 'RUNNING';
    2, 3: MachineState := 'FAULT_OR_ESTOP';
    ELSE
        MachineState := 'UNKNOWN';
END_CASE;
```

**Key Points**

- `CASE` provides multi-way branching based on the value of a single selector expression (typically an integer or enumerated type), analogous to a switch statement in many general-purpose languages.
- Multiple discrete values can be grouped under a single branch using a comma-separated list (`2, 3:`), and some platforms support value ranges (e.g., `10..20:`) as well. [Inference — range-list support varies by platform]
- An `ELSE` branch handles any selector value not explicitly matched by the listed cases; omitting it means no assignment occurs for unmatched values, which can leave a variable holding a stale prior value if not otherwise accounted for.

### Iterative (Loop) Structures

**FOR Loop**



```
FOR i := 0 TO 19 BY 1 DO
    IF TankArray[i].Level > TankArray[i].HighAlarmSP THEN
        AnyTankAlarm := TRUE;
    END_IF;
END_FOR;
```

- Iterates a control variable (`i`) from a starting value to an ending value, incrementing (or decrementing, with a negative `BY` step) by the specified step size each iteration.
- The `BY` clause is optional and defaults to `1` if omitted.

**WHILE Loop**



```
WHILE (SearchIndex < ArraySize) AND (NOT Found) DO
    IF SearchArray[SearchIndex] = TargetValue THEN
        Found := TRUE;
    END_IF;
    SearchIndex := SearchIndex + 1;
END_WHILE;
```

- Evaluates its condition **before** each iteration; if the condition is false at the outset, the loop body never executes.

**REPEAT Loop**



```
REPEAT
    Accumulator := Accumulator + Increment;
    LoopCount := LoopCount + 1;
UNTIL LoopCount >= 10
END_REPEAT;
```

- Evaluates its condition **after** each iteration (at `UNTIL`), guaranteeing the loop body executes at least once, unlike `WHILE`.

**Key Points**

- All loop structures support an `EXIT;` statement to immediately terminate the loop before its normal termination condition is reached, and (on most platforms) a `CONTINUE;` statement to skip directly to the next iteration.

### Scan-Time and Loop Safety Considerations

**Key Points**

- Because a single PLC scan must complete within a bounded time to maintain deterministic real-time behavior, loop structures (particularly `WHILE` and `REPEAT`) carry a distinctive risk not present in graphical languages: a loop condition that never becomes true (or false, for `REPEAT`) can cause an infinite loop that prevents the scan from ever completing, typically resulting in a watchdog timeout fault on the controller.
- Loops with a bounded, predictable iteration count (such as a `FOR` loop iterating a fixed number of times over a known-size array) are inherently safer from this perspective than `WHILE`/`REPEAT` loops whose termination depends on a calculated or externally-influenced condition; when using `WHILE`/`REPEAT`, including a secondary bounded safety counter (e.g., a maximum-iteration guard combined with `OR` in the loop condition) is a common defensive practice. [Inference — general real-time systems safety practice, not universally mandated but widely recommended]
- Very large loop iteration counts, even when bounded and guaranteed to terminate, can still individually consume enough scan time within a single execution to cause the containing task to exceed its configured scan period, particularly on time-critical fast tasks; loop-heavy calculations are sometimes deliberately spread across multiple scans (processing a portion of the total work per scan, using an index variable that persists between scans) when the full-array processing time is a concern. [Inference — general scan-time management practice]

### Boolean and Relational Operators

| Operator | Meaning |
| --- | --- |
| `AND` | Logical AND |
| `OR` | Logical OR |
| `XOR` | Logical exclusive OR |
| `NOT` | Logical negation |
| `=`, `<>` | Equal, not equal |
| `<`, `>`, `<=`, `>=` | Relational comparisons |

**Key Points**

- Standard operator precedence applies (e.g., `NOT` before `AND` before `OR`), but liberal use of explicit parentheses is widely recommended to make precedence unambiguous to future readers, regardless of the language's default precedence rules. [Inference — general coding style recommendation]

### Function and Function Block Calls Within ST



```
MyTimer(IN := StartCondition, PT := T#5s);
IF MyTimer.Q THEN
    ProcessComplete := TRUE;
END_IF;
```

**Key Points**

- Function Blocks are called using their instance name followed by parenthesized, named parameter assignments; their output members are then accessed via dot notation, exactly mirroring the same underlying instances used elsewhere in a Ladder or FBD context — ST, Ladder, and FBD can all reference and call the same underlying Function Block instances within a single IEC 61131-3-compliant project.

### Diagram: ST Control Structure Decision Flow

```mermaid
flowchart TD
    A[Start of ST Network] --> B{IF Condition?}
    B -->|TRUE| C[THEN Branch Statements]
    B -->|FALSE| D{ELSIF Condition?}
    D -->|TRUE| E[ELSIF Branch Statements]
    D -->|FALSE| F[ELSE Branch Statements]
    C --> G[END_IF]
    E --> G
    F --> G
    G --> H[Continue to Next Statement]
```

### Common Errors and Pitfalls

**Key Points**

- **Missing block terminators**: Omitting `END_IF;`, `END_FOR;`, `END_WHILE;`, `END_CASE;`, or similar closing keywords is among the most frequent syntax errors, particularly for programmers transitioning from brace-delimited languages.
- **Confusing assignment and equality operators**: Using `=` where `:=` was intended (or vice versa) produces either a syntax error or, in a comparison context, an unintended assignment-like construct, depending on the specific language context.
- **Unbounded or improperly guarded loops**: Writing a `WHILE` or `REPEAT` loop whose termination condition can fail to become true under some runtime scenario risks a scan-time watchdog fault; bounding such loops with a secondary iteration-count safety guard mitigates this. [Inference — best-practice recommendation]
- **Unhandled CASE selector values**: Omitting the `ELSE` branch in a `CASE` structure and assuming all possible selector values are explicitly covered can leave associated variables in a stale, unintended state if an unanticipated selector value occurs.
- **Excessive scan-time consumption from large loops**: Processing very large arrays or performing computationally intensive work within a single-scan loop, without considering the impact on overall scan time, can degrade the responsiveness of time-critical logic elsewhere in the task. [Inference — general scan-time management consideration]

**Next Steps**

- Function Blocks and Program Organizational Units (POUs)
- Arrays and User-Defined Data Structures
- Math and Arithmetic Instructions
- Sequential Function Chart (SFC) Language
- Comparison Instructions
- Task Configuration and Scan-Time Management