## Creating and Using User-Defined Function Blocks


### Overview

User-defined Function Blocks (FBs) are custom, reusable Program Organizational Units that encapsulate a specific piece of control logic along with the persistent internal state needed to execute it, authored by the programmer rather than provided as part of the IEC 61131-3 standard library. While standard timers and counters are themselves examples of Function Blocks, creating custom Function Blocks allows a control application's own recurring logic patterns — a standardized motor starter, a valve control sequence, an alarm handler — to be written once, tested thoroughly, and then instantiated repeatedly wherever that same behavior is needed, with each instance maintaining fully independent internal state.

### Function Block Structure and Declaration

A user-defined Function Block declaration consists of a name, an interface (input, output, and in-out variables), internal (local) variables, and a body containing the executable logic, written in any IEC 61131-3 language.

**Declaration Skeleton**



```
FUNCTION_BLOCK MotorStarter
VAR_INPUT
    RunCommand   : BOOL;
    FaultReset   : BOOL;
    OverloadTrip : BOOL;
END_VAR
VAR_OUTPUT
    MotorRun     : BOOL;
    Faulted      : BOOL;
END_VAR
VAR
    RunHoursTimer : TON;
    RunHours      : REAL;
END_VAR

(* Body logic here, in ST, Ladder, or another IEC 61131-3 language *)
IF OverloadTrip THEN
    Faulted := TRUE;
    MotorRun := FALSE;
END_IF;

IF FaultReset THEN
    Faulted := FALSE;
END_IF;

IF RunCommand AND NOT Faulted THEN
    MotorRun := TRUE;
ELSE
    MotorRun := FALSE;
END_IF;

END_FUNCTION_BLOCK
```

**Key Points**

- `VAR_INPUT` declares parameters supplied by the calling code each time the block is invoked; `VAR_OUTPUT` declares results made available to the calling code after execution; `VAR` (without `_INPUT`/`_OUTPUT`) declares internal, private variables that persist across calls but are not directly visible to the calling code.
- `VAR_IN_OUT` (not shown above) declares a parameter that is both read and modified by the block, passed by reference — changes made to a `VAR_IN_OUT` parameter inside the block are reflected back in the calling code's original variable, unlike `VAR_INPUT`, which is generally passed by value (the block receives a copy).
- The internal `RunHoursTimer` (an instance of the standard `TON` Function Block) demonstrates that user-defined Function Blocks can themselves instantiate and use other Function Blocks internally — Function Block composition/nesting is fully supported and commonly used.

### Instantiation

Once defined, a Function Block type is used by declaring named instance variables of that type, exactly as a built-in type like `INT` or `BOOL` would be declared:



```
VAR
    Conveyor1 : MotorStarter;
    Conveyor2 : MotorStarter;
    MixerMotor : MotorStarter;
END_VAR
```

Each instance variable (`Conveyor1`, `Conveyor2`, `MixerMotor`) allocates its own completely independent copy of all the Function Block's internal and output variables, even though all three share the identical underlying `MotorStarter` logic definition.

### Calling a Function Block Instance

**In Structured Text**



```
Conveyor1(RunCommand := Station1RunPB, FaultReset := Station1ResetPB, OverloadTrip := Conveyor1Overload);
IF Conveyor1.MotorRun THEN
    Conveyor1Contactor := TRUE;
END_IF;
```

**In Ladder Diagram**

The instance is represented as a rectangular block symbol on the rung, with named input pins wired on the left and named output pins wired on the right, functioning within the rung exactly as a coil or comparison instruction would, but executing the block's full internal logic when called.

**Key Points**

- Named parameter assignment (`RunCommand := ...`) is generally preferred over strictly positional parameter passing where the language supports it, since it makes the call self-documenting and less prone to error if the block's parameter order is later changed.
- A Function Block instance must actually be called (executed) within a scan for its outputs to be updated for that scan; simply declaring an instance without calling it does not execute its logic.

### Design Considerations for Reusable Function Blocks

**Key Points**

- A well-designed Function Block interface should expose exactly the inputs and outputs genuinely needed by calling code, avoiding both an overly narrow interface (forcing awkward workarounds by calling code) and an overly broad interface (exposing internal implementation details that should remain private, and making the block harder to use correctly).
- Internal state that is genuinely private to the block's own operation (such as an internal timer used only for the block's own debounce logic) should be declared as a local `VAR`, not exposed as an output, unless calling code genuinely needs visibility into that intermediate state.
- Establishing a consistent naming convention across a library of custom Function Blocks (e.g., always naming the primary command input `RunCommand`, the primary status output `Running`) improves the learnability and consistency of a facility's or organization's overall Function Block library, reducing the cognitive burden of learning each new block's specific interface. [Inference — general software-engineering and library-design best practice]

### Function Blocks vs. Programs vs. Functions (Contextual Recap)

**Key Points**

- Unlike a Program (a top-level unit assigned to a task), a Function Block is called from within other POUs (Programs or other Function Blocks) and does not run independently on its own configured schedule — it executes only when and as often as its calling code invokes it.
- Unlike a Function (which is stateless and produces the same output given the same inputs every time), a Function Block's output can differ across calls with identical input values, because its behavior depends on its accumulated internal state (e.g., the `RunHours` accumulator in the example above continues increasing across calls even if `RunCommand` is repeatedly `TRUE`).

### Testing and Validation Considerations

**Key Points**

- Because a Function Block encapsulates both logic and state behind a well-defined interface, it can generally be tested somewhat in isolation from the larger program that will eventually call it — supplying a range of representative input value combinations and verifying the resulting outputs and internal state transitions match expected behavior before the block is integrated into and relied upon by a larger control application. [Inference — general software-testing practice, applicability depends on the specific development environment's simulation/testing capabilities]
- Thorough testing of a reusable Function Block is particularly valuable precisely because it will typically be instantiated many times throughout a program (or across multiple programs/projects); a defect in a widely-reused block has a correspondingly wide impact compared to a defect isolated to a single, non-reused rung.

### Diagram: Function Block Instance Data Encapsulation

```mermaid
flowchart TD
    A[MotorStarter Definition: Logic Template] --> B[Conveyor1 Instance]
    A --> C[Conveyor2 Instance]
    A --> D[MixerMotor Instance]
    B --> B1[Own RunHours, Faulted, MotorRun]
    C --> C1[Own RunHours, Faulted, MotorRun]
    D --> D1[Own RunHours, Faulted, MotorRun]
    B1 -.independent from.-> C1
    C1 -.independent from.-> D1
```

### Common Errors and Pitfalls

**Key Points**

- **Confusing VAR_INPUT with VAR_IN_OUT semantics**: Assuming a `VAR_INPUT` parameter's modifications inside the block will be reflected back in the calling code's variable, when in fact `VAR_INPUT` is typically passed by value, can produce logic that appears not to "save" changes as expected; `VAR_IN_OUT` (passed by reference) must be used when bidirectional modification is genuinely required.
- **Forgetting to call an instantiated Function Block**: Declaring a Function Block instance but never actually invoking it within the scan leaves its outputs unchanged from their previous (or default initial) values, which can be mistaken for a logic defect within the block itself.
- **Overexposing internal state as outputs**: Making every internal variable a `VAR_OUTPUT` "just in case" undermines encapsulation, clutters the block's interface, and makes it harder for calling code to distinguish genuinely important status outputs from internal implementation detail.
- **Inconsistent interface naming across a Function Block library**: Using different naming conventions for functionally equivalent parameters across different custom Function Blocks (e.g., `Run` in one block, `Start` in another, `Enable` in a third, all meaning essentially the same thing) increases the learning burden for anyone using multiple blocks from the same library. [Inference — library-design best practice]
- **Insufficient testing before widespread reuse**: Deploying a custom Function Block into many instances throughout a large program before adequately validating its behavior across the range of expected (and edge-case) input conditions multiplies the impact of any latent defect. [Inference — general software-quality practice]

**Next Steps**

- Modular Program Organization Units
- Structured Text Syntax and Control Structures
- Arrays and User-Defined Data Structures
- Ladder Diagram (LD) Language
- Function Block Diagram (FBD) Language
- Task Configuration and Scan-Time Management