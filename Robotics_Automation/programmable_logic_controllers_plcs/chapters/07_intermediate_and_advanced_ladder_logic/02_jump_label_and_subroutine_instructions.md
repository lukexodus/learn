## Jump, Label, and Subroutine Instructions


### Overview

Jump, Label, and Subroutine instructions are program-control elements that alter the normal, linear top-to-bottom execution flow of a ladder program. They allow sections of logic to be conditionally skipped, repeated program segments to be encapsulated and reused, and complex programs to be organized into smaller, more manageable, hierarchically callable units. These instructions are distinct from the pure Boolean logic of contacts and coils in that they affect *which* logic executes during a scan, rather than computing a data value.

### Jump and Label Instructions (JMP/LBL)

**Behavior**

- A **Jump (JMP)** instruction, when its rung condition is `TRUE`, causes program execution to skip immediately to a corresponding **Label (LBL)** instruction elsewhere in the same program, bypassing all rungs physically located between the jump and the label.
- Rungs skipped by a jump are not evaluated at all during that scan — their coils retain whatever state they held from the previous scan (or their last executed state), rather than being re-evaluated or defaulting to false.
- The Label instruction itself performs no logic; it is simply a named target marker that a Jump instruction references.
- Jumps are typically restricted to targets within the same program or routine (forward or backward), and jumping into or out of certain program structures (e.g., into the middle of a subroutine from outside it) is commonly disallowed by the platform's compiler. [Inference — restriction specifics vary by vendor]

**Graphical Representation**



```
—| |———————————(JMP LBL_SkipSection)—
 SkipCondition

  ... (rungs here are skipped when SkipCondition is TRUE) ...

—————————————————————————(LBL_SkipSection)—
```

**Typical Application**

Bypassing a section of logic that is not relevant under certain operating modes — for example, skipping an entire block of manual-jog logic when the machine is in automatic mode, to reduce unnecessary scan-time evaluation of irrelevant rungs.

**Key Points**

- Because skipped coils retain their last-evaluated state rather than resetting, careless use of jumps can leave outputs "stuck" in whatever state they held before the jump began skipping them — a frequent source of confusion, since it deviates from the otherwise universal assumption that every rung is re-evaluated every scan.
- Overuse of jumps to reduce scan time is generally discouraged as a primary optimization technique on modern processors, where scan times for straightforward Boolean logic are typically fast enough that the readability cost of non-linear program flow outweighs the marginal scan-time benefit; jumps are better reserved for genuine conditional-execution requirements (e.g., mode-dependent logic sections) than as a general performance technique. [Inference — general practice recommendation, actual scan-time impact is highly platform/program-dependent]

### Subroutine Instructions (JSR/RET)

**Behavior**

- A **Jump to Subroutine (JSR)** instruction transfers execution to a separately defined subroutine (a distinct, named routine or program organizational unit), executes all logic within that subroutine, and then returns execution to the rung immediately following the JSR instruction in the calling routine.
- A **Return (RET)** instruction, placed within the subroutine, explicitly ends the subroutine's execution and returns control to the caller; if omitted, execution implicitly returns upon reaching the end of the subroutine's rungs.
- Subroutines can typically accept input parameters and return output parameters, allowing the same subroutine logic to operate on different data depending on how it is called, analogous to a function call in a general-purpose programming language.
- Subroutines can generally call other subroutines (nested calls), though most platforms impose a maximum nesting depth, and recursive subroutine calls (a subroutine calling itself, directly or indirectly) are typically disallowed or unsupported in standard ladder logic environments. [Inference — recursion support varies by platform, generally not standard practice in ladder logic]

**Graphical Representation**



```
—| |———————————(JSR: MotorStartSequence, Param1, Param2)—
 CallCondition
```

**Typical Application**

Encapsulating a commonly repeated sequence of logic — such as a standardized motor start/stop/fault-handling sequence used identically across many individual motors in a facility — into a single subroutine called once per motor instance with motor-specific parameters, avoiding duplicated logic throughout the main program.

**Key Points**

- Subroutines are foundational to modular program organization, allowing a large control application to be decomposed into logically distinct, independently testable and maintainable units (e.g., separate subroutines for alarm handling, communication, individual machine stations, or safety interlocking).
- Unlike a jump, which merely skips forward or backward within the *same* linear rung sequence, a subroutine call transfers execution into an entirely separate, named program unit and guarantees return to the calling point — the calling routine's subsequent logic is not skipped, merely deferred until the subroutine completes.
- Passing parameters by reference versus by value affects whether changes made to a parameter inside the subroutine are reflected back in the calling routine's variable; the specific parameter-passing semantics (by value, by reference, in/out direction) are governed by the platform's function block and program organizational unit (POU) declaration rules under IEC 61131-3. [Inference — verify parameter-passing semantics against target platform's POU declaration conventions]

### Comparison: Jump vs. Subroutine

| Aspect | Jump (JMP/LBL) | Subroutine (JSR/RET) |
| --- | --- | --- |
| Scope | Within the same routine/program | Transfers to a separate, distinct program unit |
| Return behavior | Does not return; program continues linearly from the label forward | Always returns to the point immediately after the call |
| Skipped/called logic re-execution | Skipped rungs are NOT executed this scan | Called subroutine logic IS executed, just organized separately |
| Typical use | Conditionally bypassing a section of logic in the same routine | Reusable, modular, parameterizable logic blocks |
| Parameters | Not applicable | Commonly supports input/output parameters |

### Program Organizational Units (POU) Context

**Key Points**

- In IEC 61131-3 terminology, subroutines correspond conceptually to callable Program Organizational Units — Functions, Function Blocks, or Programs — each with defined scope and parameter-passing rules; the ladder-specific JSR/RET instruction pair is the graphical mechanism by which one POU invokes another within a Ladder Diagram context.
- A Function Block, unlike a simple subroutine, maintains its own persistent internal state across calls (each instance retains its own data), whereas a basic subroutine call as described here typically does not inherently persist state between calls unless explicitly declared with retentive or instance-specific variables.

### Diagram: Program Flow with Jump and Subroutine

```mermaid
flowchart TD
    Start[Scan Begins: Rung 1] --> Check{SkipCondition TRUE?}
    Check -->|Yes| Label[Jump to LBL_SkipSection]
    Check -->|No| Middle[Execute Skippable Rungs Normally]
    Middle --> Label
    Label --> Call{CallCondition TRUE?}
    Call -->|Yes| Sub[JSR: Execute MotorStartSequence Subroutine]
    Sub --> Return[RET: Return to Caller]
    Return --> Next[Continue Main Program After JSR]
    Call -->|No| Next
    Next --> End[Scan Ends]
```

### Common Errors and Pitfalls

**Key Points**

- **Stuck coil states after a jump**: Assuming that a rung skipped by a Jump instruction resets its coil to `FALSE` — in fact, it retains its prior state, which can cause an output to remain energized (or de-energized) unexpectedly when jump conditions change.
- **Excessive nesting or complex jump patterns**: Programs with jumps that cross each other, jump into unexpected sections, or nest deeply can become extremely difficult to trace and debug, undermining the visual, top-to-bottom clarity that is one of Ladder Diagram's core advantages.
- **Uncontrolled or unintended recursion**: Attempting to call a subroutine from within itself (directly or through a chain of calls) on a platform that does not explicitly support recursion can produce a stack overflow fault or undefined behavior. [Inference — platform-dependent fault behavior]
- **Overusing jumps as a substitute for proper program structuring**: Relying heavily on jumps to manage program flow, where subroutines or separate program organizational units would provide clearer modular structure, is generally considered poor programming practice in modern PLC development. [Inference — style/best-practice recommendation]

**Next Steps**

- Function Blocks and Program Organizational Units (POUs)
- Modular Program Architecture and Task Configuration
- Structured Text (ST) Language Fundamentals
- Sequential Function Chart (SFC) as an Alternative to Jump-Based Flow Control
- Data Move and Copy Instructions
- Fault Handling and Diagnostic Program Structuring