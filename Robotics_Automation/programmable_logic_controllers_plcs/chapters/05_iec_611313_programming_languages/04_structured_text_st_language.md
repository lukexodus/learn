## Structured Text (ST) Language

### Overview

Structured Text is a high-level, textual programming language defined within IEC 61131-3, with syntax closely resembling Pascal. Unlike the graphical languages (Ladder Diagram, Function Block Diagram, Sequential Function Chart), Structured Text expresses control logic as written code — conditional statements, loops, and mathematical expressions — making it particularly well suited to complex calculations, algorithmic logic, and data manipulation tasks that would be cumbersome or unwieldy to express graphically.

### Key Points

- Structured Text uses conventional programming constructs: IF/THEN/ELSE conditionals, CASE statements, FOR/WHILE/REPEAT loops, and standard arithmetic/logical expressions.
- Its textual format is particularly advantageous for complex mathematical calculations, string manipulation, array processing, and algorithmic logic compared to graphical languages.
- Structured Text can typically be used to write entire programs, or embedded as the logic within individual function blocks called from Ladder Diagram or Function Block Diagram elsewhere in the same project.
- Programmers with a general software development background often find Structured Text more immediately approachable than the graphical languages, given its resemblance to conventional programming languages.

### Basic Syntax Elements

**Variable Assignment**

```plaintext
Motor_Speed := 1500;
```

The `:=` operator represents assignment in Structured Text, distinguishing it from the `=` comparison operator used within conditional expressions.

**IF/THEN/ELSE Conditional Statements**

```plaintext
IF Start_PB AND NOT Fault THEN
    Motor_Run := TRUE;
ELSIF Stop_PB THEN
    Motor_Run := FALSE;
ELSE
    Motor_Run := Motor_Run;
END_IF;
```

**CASE Statements**

Used for multi-branch selection based on a single variable's value, often more readable than an extended chain of IF/ELSIF statements when many discrete options exist:

```plaintext
CASE Recipe_Number OF
    1: Target_Temp := 180;
    2: Target_Temp := 210;
    3: Target_Temp := 250;
ELSE
    Target_Temp := 0;
END_CASE;
```

### Loop Constructs

**FOR Loop** — executes a block of code a specific, predetermined number of times:

```plaintext
FOR i := 1 TO 10 DO
    Data_Array[i] := i * 2;
END_FOR;
```

**WHILE Loop** — executes a block of code repeatedly as long as a specified condition remains TRUE, checked before each iteration:

```plaintext
WHILE Buffer_Index < Max_Buffer_Size DO
    Buffer_Index := Buffer_Index + 1;
END_WHILE;
```

**REPEAT Loop** — executes a block of code repeatedly until a specified condition becomes TRUE, checked after each iteration (guaranteeing at least one execution):

```plaintext
REPEAT
    Checksum := Checksum + Data_Array[Index];
    Index := Index + 1;
UNTIL Index > Array_Length
END_REPEAT;
```

### Loop Construct Comparison Diagram

```mermaid
flowchart TD
    A[Structured Text Loop Types] --> B[FOR Loop]
    A --> C[WHILE Loop]
    A --> D[REPEAT Loop]
    B --> B1[Fixed number of iterations known in advance]
    C --> C1[Condition checked before each iteration]
    D --> D1[Condition checked after each iteration - runs at least once]
```

[Inference] Caution around loop constructs in PLC programming is warranted specifically because a poorly bounded WHILE or REPEAT loop (one whose exit condition never becomes true due to a logic error) could cause the scan cycle to hang indefinitely within that single scan, potentially triggering a watchdog timeout fault; this risk is generally less applicable to FOR loops with a fixed, known iteration count, though even FOR loops with very large iteration counts could still meaningfully extend scan time if not carefully bounded relative to the application's timing requirements.

### Common Operators

| Category | Operators |
| --- | --- |
| Arithmetic | `+`, `-`, `*`, `/`, `MOD` (modulo) |
| Comparison | `=`, `<>` (not equal), `<`, `>`, `<=`, `>=` |
| Logical | `AND`, `OR`, `XOR`, `NOT` |
| Assignment | `:=` |

### Function and Function Block Calls in Structured Text

Structured Text can call standard functions and instantiated function blocks, similar to how they would be used in Ladder Diagram or Function Block Diagram:

```plaintext
My_Timer(IN := Start_Condition, PT := T#5s);
IF My_Timer.Q THEN
    Process_Step := Process_Step + 1;
END_IF;
```

This example calls a previously declared TON timer function block instance (`My_Timer`), passing the enable condition and preset time as parameters, then checks the timer's `Q` (done) output in a subsequent conditional statement.

### Structured Text Program Flow Diagram

```mermaid
flowchart TD
    A[Program Start] --> B{IF Start_PB AND NOT Fault}
    B -->|TRUE| C[Motor_Run := TRUE]
    B -->|FALSE| D{ELSIF Stop_PB}
    D -->|TRUE| E[Motor_Run := FALSE]
    D -->|FALSE| F[Motor_Run unchanged]
    C --> G[Continue Program]
    E --> G
    F --> G
```

### Array and Structure Handling

Structured Text provides relatively natural syntax for working with arrays and structured data types, which can become visually cumbersome to represent in graphical languages:

```plaintext
FOR i := 0 TO 9 DO
    IF Sensor_Array[i] > High_Limit THEN
        Alarm_Array[i] := TRUE;
    ELSE
        Alarm_Array[i] := FALSE;
    END_IF;
END_FOR;
```

This example iterates through a 10-element sensor array, setting a corresponding alarm flag for any element exceeding a defined high limit — a pattern that would require considerably more rungs and repeated logic if implemented directly in Ladder Diagram without leveraging array-indexing instructions.

### String Manipulation Example

```plaintext
Batch_Message := CONCAT('Batch #', INT_TO_STRING(Batch_Number));
Batch_Message := CONCAT(Batch_Message, ' Complete');
```

[Unverified] Exact string function names (CONCAT, INT_TO_STRING, and similar) and their precise syntax vary across manufacturers' Structured Text implementations; while string concatenation and numeric-to-string conversion are common capabilities across most platforms, specific function names and calling conventions should be confirmed against the particular platform's Structured Text instruction reference.

### Structured Text Strengths and Limitations

| Well-Suited For | Less Well-Suited For |
| --- | --- |
| Complex mathematical calculations and algorithms | Simple discrete on/off logic (often more verbose than equivalent Ladder rung) |
| Array and data structure manipulation | Applications where live rung-state visualization aids troubleshooting (Ladder's visual state highlighting has no direct equivalent) |
| String handling and text processing | Personnel without programming background may find it less immediately intuitive than Ladder |
| Loop-based repetitive calculations | — |

[Inference] A commonly cited trade-off is that Structured Text, while highly capable and often more concise for complex logic, generally lacks the same immediate live-troubleshooting visual feedback that Ladder Diagram provides (highlighted energized contacts and coils), since ST code does not have an equivalent direct visual "current state" overlay in the same intuitive way; troubleshooting ST logic more typically involves examining variable values directly rather than tracing a visually highlighted logic path, though modern programming environments increasingly offer debugging tools such as breakpoints and variable watch windows to help offset this difference.

### Practical Example: PID Setpoint Ramping Logic

A common Structured Text application is implementing custom setpoint ramping logic that would be cumbersome in Ladder Diagram:

```plaintext
IF Ramp_Enable THEN
    IF Current_Setpoint < Target_Setpoint THEN
        Current_Setpoint := Current_Setpoint + Ramp_Rate;
        IF Current_Setpoint > Target_Setpoint THEN
            Current_Setpoint := Target_Setpoint;
        END_IF;
    ELSIF Current_Setpoint > Target_Setpoint THEN
        Current_Setpoint := Current_Setpoint - Ramp_Rate;
        IF Current_Setpoint < Target_Setpoint THEN
            Current_Setpoint := Target_Setpoint;
        END_IF;
    END_IF;
END_IF;
```

This logic incrementally moves `Current_Setpoint` toward `Target_Setpoint` by a fixed `Ramp_Rate` each scan, clamping the result to avoid overshooting the target — a calculation-heavy pattern well suited to Structured Text's expressive conditional and arithmetic syntax.

### Conclusion

Structured Text provides a high-level, textual programming approach within the IEC 61131-3 framework, offering conventional programming constructs — conditionals, loops, and expressive arithmetic — that excel at complex calculations, array/data structure manipulation, and algorithmic logic. While generally lacking Ladder Diagram's intuitive live-state visual troubleshooting advantage, Structured Text's expressive power makes it a valuable complementary language, frequently used within function blocks or dedicated program sections alongside graphical languages elsewhere in the same overall PLC application.

**Related Topics**

- Overview of the IEC 61131-3 Standard
- Ladder Diagram (LD) Language
- Function Block Diagram (FBD) Language
- Program Organization Units: Programs, Function Blocks, and Functions
- Integer, Floating Point, and String Data Types
- PID Control Loop Fundamentals in PLC Programming