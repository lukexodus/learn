## Loops and Conditional Statements in Structured Text


### Overview

Conditional statements and loops are the control-flow constructs that allow Structured Text (ST) to express branching decisions and repetitive processing, distinguishing it from the purely combinational, single-pass evaluation model of Ladder Diagram and Function Block Diagram. IEC 61131-3 defines two categories of conditional statement (`IF` and `CASE`) and three categories of loop (`FOR`, `WHILE`, and `REPEAT`). While the basic syntax of these constructs was introduced alongside general ST syntax, this topic focuses on their practical selection criteria, nesting behavior, and the specific scan-cycle implications of using loops within a real-time PLC execution environment.

### Choosing Between IF and CASE

**Key Points**

- `IF`/`ELSIF`/`ELSE` is best suited to conditions involving relational comparisons, ranges, or combinations of multiple independent Boolean variables — situations where the branching logic is not simply a single variable matching one of several discrete, enumerable values.
- `CASE` is best suited when branching depends on the value of a single selector variable matching one of several known, discrete values (or small value ranges) — such as a mode-select integer, a state-machine step number, or an enumerated status code. Expressing the same logic with a long `ELSIF` chain is possible but generally less readable than the equivalent `CASE` structure once more than two or three discrete values are involved.
- `CASE` structures execute more predictably in terms of readability at scale (a long list of `ELSIF` branches becomes progressively harder to scan visually), while `IF`/`ELSIF` remains necessary whenever the branching condition cannot be reduced to a single selector variable's discrete value.

### Nested Conditional Structures



```
IF SystemInAuto THEN
    IF TankLevel > HighAlarmSP THEN
        InletValve := FALSE;
        HighAlarm := TRUE;
    ELSIF TankLevel < LowAlarmSP THEN
        InletValve := TRUE;
        LowAlarm := TRUE;
    ELSE
        HighAlarm := FALSE;
        LowAlarm := FALSE;
    END_IF;
ELSE
    InletValve := ManualValveCmd;
END_IF;
```

**Key Points**

- Nesting `IF` structures allows a compound decision to be expressed as a hierarchy of conditions, but nesting depth beyond two or three levels generally becomes difficult to read and maintain; restructuring deeply nested logic using early-exit patterns, combined Boolean conditions, or decomposition into separate Function Blocks is generally preferable once nesting becomes excessive. [Inference — general code-readability practice]
- Consistent indentation of each nested level is essential for readability in ST, since — unlike graphical Ladder rungs, where nesting is visually self-evident from the branch structure — ST's nesting is conveyed only through indentation and matching `END_IF` keywords, with no inherent graphical cue.

### Loop Selection Criteria

| Loop Type | Best suited when... |
| --- | --- |
| `FOR` | The number of iterations is known and fixed in advance (e.g., iterating over a fixed-size array) |
| `WHILE` | The number of iterations is not known in advance, and the loop should not execute at all if the initial condition is already false |
| `REPEAT` | The number of iterations is not known in advance, but the loop body must execute at least once regardless of the condition |

### FOR Loop: Nested Iteration Example



```
FOR Row := 0 TO 9 DO
    FOR Col := 0 TO 4 DO
        IF SensorGrid[Row, Col] THEN
            ActiveSensorCount := ActiveSensorCount + 1;
        END_IF;
    END_FOR;
END_FOR;
```

**Key Points**

- Nested `FOR` loops are commonly used to traverse multi-dimensional arrays, iterating an outer loop variable across rows and an inner loop variable across columns (or vice versa).
- The total iteration count of nested loops is the product of each loop's individual iteration count (10 × 5 = 50 iterations in the example above) — a consideration relevant to scan-time impact when nesting loops over larger array dimensions.

### WHILE Loop: Search Pattern



```
SearchIndex := 0;
Found := FALSE;
WHILE (SearchIndex < ArraySize) AND (NOT Found) DO
    IF PartIDArray[SearchIndex] = TargetPartID THEN
        Found := TRUE;
        FoundIndex := SearchIndex;
    END_IF;
    SearchIndex := SearchIndex + 1;
END_WHILE;
```

**Key Points**

- Combining the array-bounds check (`SearchIndex < ArraySize`) with the search-termination condition (`NOT Found`) in a single `WHILE` condition ensures the loop terminates either when the target is found or when the entire array has been searched, whichever occurs first — omitting either half of this compound condition risks either an out-of-bounds array access or unnecessarily continuing to search after the target has already been found.

### REPEAT Loop: Guaranteed First Execution



```
Attempts := 0;
REPEAT
    Attempts := Attempts + 1;
    SendCommand(CommandCode);
UNTIL (AckReceived) OR (Attempts >= MaxRetries)
END_REPEAT;
```

**Key Points**

- The `REPEAT` structure's guarantee of at least one execution is appropriate here because the command must be sent at least once regardless of any pre-existing condition — a `WHILE` loop checking `AckReceived` before the first send would incorrectly skip sending the command entirely if `AckReceived` happened to already be `TRUE` from a prior, unrelated operation.
- Including a bounded retry limit (`Attempts >= MaxRetries`) alongside the primary success condition (`AckReceived`) in the `UNTIL` clause is a defensive pattern preventing an unbounded loop if the expected acknowledgment never arrives.

### EXIT and CONTINUE Within Loops



```
FOR i := 0 TO 99 DO
    IF DataArray[i] = 0 THEN
        CONTINUE;  (* skip zero values, proceed to next iteration *)
    END_IF;
    IF DataArray[i] < 0 THEN
        EXIT;  (* stop entirely on first negative value found *)
    END_IF;
    RunningTotal := RunningTotal + DataArray[i];
END_FOR;
```

**Key Points**

- `EXIT` immediately terminates the entire enclosing loop, transferring control to the statement immediately following the loop's closing keyword (`END_FOR`, `END_WHILE`, `END_REPEAT`).
- `CONTINUE` skips the remainder of the current iteration's body and proceeds directly to the next iteration's condition check (for `WHILE`/`REPEAT`) or increment step (for `FOR`).
- In nested loops, both `EXIT` and `CONTINUE` typically affect only the innermost enclosing loop, not any outer loop; affecting an outer loop from within a nested inner loop generally requires an explicit flag variable checked by the outer loop, since ST does not provide a labeled or multi-level break/continue mechanism in the base IEC 61131-3 standard. [Inference — verify against target platform for any vendor-specific extensions]

### Scan-Cycle Safety for Loop Termination

**Key Points**

- Every loop whose termination condition depends on a calculated or externally-influenced value (rather than a simple fixed-count `FOR` loop) should be evaluated for the theoretical possibility that its termination condition never becomes true, which would cause an infinite loop and a resulting scan-time watchdog fault.
- A common defensive pattern is to always include a secondary, hard iteration-count ceiling combined via `OR` (for `WHILE`) or as part of the `UNTIL` condition (for `REPEAT`) with the loop's primary logical termination condition, guaranteeing the loop cannot run indefinitely regardless of whether the primary condition ever resolves as expected.
- `FOR` loops are inherently protected against this risk by their fixed, pre-determined iteration bounds, provided the loop bounds themselves and the step value are not modified from within the loop body in a way that could alter the iteration count unexpectedly (some platforms explicitly disallow or discourage modifying the `FOR` loop's control variable within the loop body for exactly this reason). [Inference — platform-specific restriction, verify against target IDE]

### Diagram: Loop Selection Decision Flow

```mermaid
flowchart TD
    A[Is iteration count known and fixed in advance?] -->|Yes| B[Use FOR Loop]
    A -->|No| C[Must the loop body execute at least once?]
    C -->|Yes| D[Use REPEAT Loop]
    C -->|No| E[Use WHILE Loop]
    D --> F[Add bounded safety guard to UNTIL condition]
    E --> G[Add bounded safety guard to WHILE condition]
```

### Common Errors and Pitfalls

**Key Points**

- **Off-by-one errors in FOR loop bounds**: Using an incorrect upper or lower bound (e.g., `TO 20` instead of `TO 19` for a zero-based, 20-element array) causes either an out-of-bounds access or omission of the final valid element.
- **WHILE condition true from a stale prior state**: Failing to explicitly re-initialize a loop's controlling variables (such as a `Found` flag) before entering a `WHILE` loop can cause the loop to be skipped or terminated incorrectly if that variable retains a value from a previous, unrelated execution.
- **REPEAT used where WHILE was actually needed**: Using `REPEAT` for a scenario where the loop body must NOT execute if the initial condition is already satisfied incorrectly forces at least one unwanted execution.
- **Unbounded loops without a safety iteration ceiling**: Omitting a secondary, hard-bounded iteration guard on a `WHILE` or `REPEAT` loop whose primary termination condition depends on an external or calculated value risks a scan-time watchdog fault if that condition never resolves as expected. [Inference — best-practice recommendation]
- **Misapplied EXIT/CONTINUE scope in nested loops**: Assuming `EXIT` or `CONTINUE` affects an outer loop when used within a nested inner loop, when in fact it affects only the innermost loop, produces logic that does not behave as intended.

**Next Steps**

- Structured Text Syntax and Control Structures
- Function Blocks and Program Organizational Units (POUs)
- Arrays and User-Defined Data Structures
- Task Configuration and Scan-Time Management
- Sequential Function Chart (SFC) Language
- String Handling and Text Processing in Structured Text