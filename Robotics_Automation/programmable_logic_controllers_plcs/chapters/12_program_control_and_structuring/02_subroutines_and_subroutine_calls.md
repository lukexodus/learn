## Subroutines and Subroutine Calls


A **subroutine** is a named, self-contained block of PLC logic that is executed only when another part of the program calls it. A **subroutine call** transfers execution from the calling routine to the subroutine, runs the subroutine's logic, and then returns control to the instruction following the call. Subroutines let a Programmable Logic Controller (PLC) program be divided into modular, reusable, testable units such as motor control, alarm handling, analog scaling, recipe loading, and communications. They reduce duplicated logic, simplify troubleshooting, support team development, and can reduce scan time by executing code only when needed.

Terminology, instruction names, parameter-passing methods, recursion support, and the treatment of outputs in un-called code vary by manufacturer, platform, and firmware version. Always verify against the instruction reference for the specific controller in use.

### Concept Overview

```mermaid
flowchart TD
    A[Program Structuring Units] --> B[Subroutine / Routine]
    A --> C[Function FC / FUNCTION]
    A --> D[Function Block FB]
    A --> E[Add-On Instruction / UDFB]
    B --> B1[Call instruction JSR / CALL]
    B --> B2[Return instruction RET]
    B --> B3[Parameters in / out]
    B --> B4[Nesting]
    C --> C1[No internal memory]
    D --> D1[Instance data retained]
    E --> E1[Encapsulated logic + parameters]
```

| Element | Purpose |
| --- | --- |
| Caller (main routine) | Contains the call instruction and continues after the subroutine returns |
| Call instruction | Transfers execution to the subroutine (`JSR`, `CALL`, `CAL`, `CALC`) |
| Subroutine body | The logic executed when called |
| Return instruction | Ends the subroutine and returns to the caller (`RET`, `RETC`, `SBR`/`RET` pair) |
| Parameters | Values passed into (input) and out of (output) the subroutine |
| Local data | Variables accessible only inside the subroutine |

### Execution Flow of a Subroutine Call

```mermaid
flowchart TD
    M1[Main routine: rung n] --> C{Call condition true?}
    C -- No --> M2[Main routine: rung n+1]
    C -- Yes --> S[Save return address]
    S --> P[Copy input parameters]
    P --> B[Execute subroutine body]
    B --> R[Return instruction or end of routine]
    R --> O[Copy output parameters]
    O --> M2
```

**Key Points**

- When the call condition is true, the controller saves the address of the next instruction (the **return address**), jumps to the start of the subroutine, executes it, and resumes at the saved address.
- When the call condition is false, the subroutine is **not scanned**. Instructions inside it do not execute, and outputs written only there keep their last values (behavior for timers, counters, and function blocks depends on the platform).
- A subroutine executes within the same scan as its caller, so its execution time adds to the scan time.
- A call typically resumes from the top of the subroutine each time it is called. A subroutine does not remember where it stopped.

### Ladder Diagram Calls

In ladder logic, a call is an output-type instruction placed at the end of a rung.



```
|   Start_Auto                                         |
|-----| |------------------------------( JSR Auto_Seq )|
```

If `Start_Auto` is true, the routine `Auto_Seq` executes. Otherwise, it is skipped.

Common vendor forms:

| Platform | Call | Return | Notes |
| --- | --- | --- | --- |
| Rockwell Logix (ControlLogix/CompactLogix) | `JSR` | `RET` (optional at end) | Routine defined inside a program; parameters via input/output parameters of `JSR` |
| Rockwell SLC 500 / PLC-5 | `JSR` | `RET` | Subroutine file with `SBR` at the top; file number identifies the target |
| Siemens (TIA Portal) | `CALL` of FC/FB, or drag-and-drop block call | Automatic at block end, or `RET` | Blocks use interface sections (Input, Output, InOut, Temp, Static) |
| Mitsubishi MELSEC | `CALL P<n>` | `RET` | Subroutine identified by pointer; placed after `FEND` |
| Omron | `SBS` (subroutine call) | `RET` | Subroutine defined between `SBN` and `RET` |
| IEC 61131-3 | Call by name (`name(...)`), `CAL`, `CALC`, `CALCN` (IL) | `RET`, `RETC`, `RETCN` | Functions and function blocks are the standard structuring units |

[Unverified] Mnemonics are representative; confirm exact names and behavior in the current manual for the target platform and version.

### Structured Text Calls

In Structured Text (ST), calls are written by name:



```
(* Function call returning a value *)
scaled := ScaleAnalog(raw := ai_raw, raw_min := 6242.0, raw_max := 31208.0,
                      eu_min := 0.0, eu_max := 10.0);

(* Function block instance call *)
Pump1(cmd_start := start_pb, cmd_stop := stop_pb, fb_running := run_fb);
running_lamp := Pump1.running;

(* Program or routine call, platform specific *)
Auto_Seq();
```

**Key Points**

- Named parameter assignment (`:=` for inputs, `=>` for outputs in IEC ST) improves readability and reduces argument-order errors.
- Calls in ST are ordinary statements inside `IF` and `CASE` structures, so conditional execution is expressed structurally.

### Subroutine Types in IEC 61131-3

IEC 61131-3 defines three program organization units (POUs) that act as subroutines:

| POU | Internal memory | Return value | Typical use |
| --- | --- | --- | --- |
| `FUNCTION` | None; local variables are re-initialized on each call | One return value plus optional outputs | Stateless calculations: scaling, conversion, checksum |
| `FUNCTION_BLOCK` | Yes; each **instance** keeps its own static data | Outputs via instance members | Devices with state: motor, valve, PID, debounce timer |
| `PROGRAM` | Yes; instantiated by task configuration | Not applicable | Top-level organization unit assigned to a task |

**Example (Function)**



```
FUNCTION Scale : REAL
VAR_INPUT
    raw     : INT;
    raw_min : REAL;
    raw_max : REAL;
    eu_min  : REAL;
    eu_max  : REAL;
END_VAR

IF raw_max <> raw_min THEN
    Scale := eu_min + (INT_TO_REAL(raw) - raw_min) / (raw_max - raw_min)
                     * (eu_max - eu_min);
ELSE
    Scale := eu_min;
END_IF;
END_FUNCTION
```

**Example (Function Block with State)**



```
FUNCTION_BLOCK FB_Motor
VAR_INPUT
    start   : BOOL;
    stop    : BOOL;
    fb_run  : BOOL;
END_VAR
VAR_OUTPUT
    cmd     : BOOL;
    fault   : BOOL;
END_VAR
VAR
    start_timer : TON;       (* instance memory retained between calls *)
END_VAR

IF stop THEN
    cmd := FALSE;
ELSIF start THEN
    cmd := TRUE;
END_IF;

start_timer(IN := cmd AND NOT fb_run, PT := T#3s);
fault := start_timer.Q;
END_FUNCTION_BLOCK
```

Two instances (`Pump1`, `Pump2`) of `FB_Motor` each keep an independent `cmd`, `fault`, and `start_timer`, though they share the same code.

**Key Points**

- A function has no persistent memory; calling it twice with the same inputs returns the same result (when it uses no external or global state).
- A function block keeps state per instance, so the same logic can be reused for many devices while each device retains its own data.
- Timers, counters, and edge-detect blocks inside a function are typically not allowed or not retained, because functions have no instance memory. Place them in a function block.

### Parameter Passing

#### Methods

| Method | Description | Effect |
| --- | --- | --- |
| Pass by value | A copy of the argument is given to the subroutine | Changes inside do not affect the caller's variable |
| Pass by reference | The subroutine works on the caller's variable (via `VAR_IN_OUT` or a pointer/reference) | Changes are visible to the caller immediately |
| Global (shared) data | Subroutine reads and writes tags visible to all routines | No formal interface; couples code to specific tags |
| Input/Output parameters of the call | Values copied into and out of the routine at call time | Common in Logix `JSR` parameters |

#### Interface Sections (IEC Style)

| Section | Direction | Notes |
| --- | --- | --- |
| `VAR_INPUT` | Caller to subroutine | Read-only inside on most platforms |
| `VAR_OUTPUT` | Subroutine to caller | Written inside, read by the caller |
| `VAR_IN_OUT` | Both directions, by reference | Requires a writable variable at the call |
| `VAR` (static) | Internal, retained between calls in a function block | Function blocks only |
| `VAR_TEMP` | Internal, exists for one call | Not retained; value is undefined at the start of each call |

**Example (Passing an Array by Reference)**



```
FUNCTION_BLOCK FB_Average
VAR_IN_OUT
    samples : ARRAY[0..9] OF REAL;
END_VAR
VAR_OUTPUT
    avg : REAL;
END_VAR
VAR
    i   : INT;
    sum : REAL;
END_VAR

sum := 0.0;
FOR i := 0 TO 9 DO
    sum := sum + samples[i];
END_FOR;
avg := sum / 10.0;
END_FUNCTION_BLOCK
```

Passing a large array by reference avoids copying all ten elements on each call, whereas passing by value copies them. [Unverified] The relative cost depends on the platform's parameter mechanism.

**Key Points**

- Use formal parameters rather than shared global tags wherever possible, so a subroutine can be reused without modifying its internals.
- Match data types exactly between call arguments and the interface; mismatches can cause compile errors or implicit conversion side effects.
- Be careful that a parameter passed by value does not update the caller's variable, a common source of "my output never changes" faults.
- Arguments to `VAR_IN_OUT` must be variables, not constants or expressions.

### Data Scope and Local Variables

| Scope | Visibility | Lifetime |
| --- | --- | --- |
| Global / controller scope | All programs and routines | Whole runtime |
| Program scope | Routines within one program | Whole runtime |
| Local (routine or block) | Only inside the subroutine | Per call (temporary) or per instance (static) |

**Key Points**

- Local variables prevent name collisions and protect internal data from accidental modification.
- Temporary variables have undefined values at the start of a call unless initialized in the code. [Unverified] Some platforms initialize temporary data to zero; do not rely on it.
- Static (instance) data in function blocks persists between scans, which is what allows internal timers, latches, and state machines to work.
- Retentive attributes on static data determine whether values survive power loss or a restart.

### Nesting and Call Depth

Subroutines may call other subroutines, forming a **call stack**. On each call, the controller stores a return address (and sometimes local data), so the nesting depth is limited.

```mermaid
flowchart TD
    M[Main routine] --> A[Line_Control]
    A --> B[Station_1_Control]
    B --> C[Motor_Block]
    B --> D[Valve_Block]
    A --> E[Station_2_Control]
    E --> C
```

**Key Points**

- The maximum nesting depth is platform dependent (for example, some legacy controllers allow a small fixed number of levels, while others allow much greater depth limited by stack memory). [Unverified] Confirm the limit for the target controller.
- Deep nesting increases the stack memory used and makes logic harder to trace. Keep the hierarchy shallow and logical.
- A reusable block such as `Motor_Block` can be called from multiple parents, but with a function (no state) or, for function blocks, a separate instance per caller.

#### Recursion

**Recursion** occurs when a subroutine calls itself, directly or indirectly. Most PLC platforms disallow or do not support recursion, and IEC 61131-3 states that recursion is not permitted in standard-compliant programs. [Unverified] Confirm before using it. Recursion can exhaust stack memory, so use loops with bounded counters instead.

Stack usage for nested calls can be estimated as:

$$S_{total} \approx \sum_{k=1}^{d} \left( S_{ret} + S_{local,k} \right)$$

where $d$ is the nesting depth, $S_{ret}$ is the size of a return frame, and $S_{local,k}$ is the temporary data of the $k$-th nested call.

### Return Instructions

A subroutine ends when execution reaches its final rung or statement, or when an explicit return is executed.

| Return type | Description |
| --- | --- |
| Implicit return | Reaching the last rung/statement returns automatically |
| Unconditional return (`RET`) | Immediately returns to the caller |
| Conditional return (`RETC`, `RETCN`, or `RET` on a conditional rung) | Returns only if a condition is true (or false) |

**Example (Early Exit)**



```
Rung 0:  Not_Enabled ---------------( RET )          (* leave immediately when disabled *)
Rung 1:  [ main subroutine logic ]
Rung 2:  [ more subroutine logic ]
```

**Key Points**

- Early returns simplify logic by leaving the routine when preconditions are not met, but skipping logic below a return has the same "frozen output" effect as a jump. Outputs written only by the skipped rungs keep their last values.
- Some platforms require the return instruction only when returning a value (for example, a parameter output in Logix `RET`).
- In Structured Text, `RETURN` exits a function or function block immediately.

### Subroutine Call Conditions and Frozen Outputs

Since an un-called subroutine does not execute, its logic is not evaluated. The consequences resemble those of a jump:

| Item inside an un-called subroutine | Typical result |
| --- | --- |
| Standard output coils | Retain the last state |
| Latch/unlatch instructions | State retained |
| Timers and counters | Not updated; values frozen (platform dependent) |
| One-shot bits | Edge memory not updated; a false edge may occur upon the next call |
| Function blocks (PID, etc.) | Not executed; outputs and internal state remain stale |

**Key Points**

- Do not place safety, emergency-stop, or fault-handling logic in a subroutine that is called conditionally.
- Before a subroutine stops being called, explicitly reset the outputs it controls, or put output-writing logic in a routine that is called on every scan.
- On some platforms a **pre-scan** or **first-scan** invocation (or a special **postscan/prescan** routine) initializes data. [Unverified] Availability depends on the vendor.

### Function Block Instances and Reuse

A function block or Add-On Instruction (AOI) packages logic, parameters, and state into a reusable unit. Each use of the block is an **instance** with its own data.

```mermaid
flowchart LR
    T[FB_Motor type definition] --> I1[Pump1 instance]
    T --> I2[Pump2 instance]
    T --> I3[Fan1 instance]
    I1 --> D1[(Pump1 data)]
    I2 --> D2[(Pump2 data)]
    I3 --> D3[(Fan1 data)]
```

**Example**



```
VAR
    Pump1 : FB_Motor;
    Pump2 : FB_Motor;
END_VAR

Pump1(start := Pump1_Start, stop := Pump1_Stop, fb_run := Pump1_Run);
Pump2(start := Pump2_Start, stop := Pump2_Stop, fb_run := Pump2_Run);

Pump1_Cmd := Pump1.cmd;
Pump2_Cmd := Pump2.cmd;
```

**Key Points**

- Correcting or improving the block definition updates every instance, which makes maintenance more consistent.
- Vendor implementations include Siemens function blocks with instance data blocks, Rockwell Add-On Instructions, CODESYS function blocks, and Mitsubishi user-defined function blocks. [Unverified] Editing, versioning, and online-change rules differ.
- Using multi-instances (a function block instance declared inside another function block) preserves modularity while avoiding separate data blocks on some platforms.

### Subroutine Design Methodology

A common approach is a hierarchical structure:

| Level | Content | Example |
| --- | --- | --- |
| 1. Main / scheduler | Calls the level-2 routines in a fixed order | `Main` |
| 2. Area / machine routines | Line- or station-level control | `Line_A`, `Packaging` |
| 3. Equipment modules | Control of individual devices | Motor, valve, conveyor |
| 4. Utility functions | Stateless helpers | Scaling, limits, checksum |

**Recommended main routine order**



```
Main:
  1. Input processing (scale, filter, debounce)
  2. Safety and fault logic
  3. Mode selection (manual / auto)
  4. Sequence and process logic (calls)
  5. Output processing (interlocks, final permissives)
```

**Key Points**

- Group logic by function or equipment, with a single routine responsible for writing each output to avoid double-coil conflicts.
- Keep each subroutine focused on one task, small enough to be understood and tested on its own.
- Give routines names that describe their purpose (`Conveyor_Ctrl`, `Alarm_Handler`) and document interfaces with comments.

### Practical Examples

#### Example 1: Ladder Subroutine Call with Parameters (Rockwell Style)



```
Rung 0: Auto_Mode ---------( JSR  Scale_AI  Input: Raw_Level, 0, 32767, 0.0, 100.0
                                             Return: Level_Pct )
```

The `Scale_AI` routine receives its inputs, computes the result, and uses `RET` to pass the result back to `Level_Pct`.

#### Example 2: Mode-Based Subroutine Calls



```
Rung 0:  Mode_Auto   --------------------( JSR Auto_Sequence )
Rung 1:  Mode_Manual --------------------( JSR Manual_Control )
Rung 2:  ---------------------------------( JSR Always_Alarms )
```

`Always_Alarms` is called unconditionally, so alarm logic executes on every scan. The mode-specific routines run only when selected.

**Output**



```
Mode_Auto = TRUE,  Mode_Manual = FALSE -> Auto_Sequence and Always_Alarms execute
Mode_Auto = FALSE, Mode_Manual = TRUE  -> Manual_Control and Always_Alarms execute
```

Before a mode change, the automatic outputs should be reset because `Auto_Sequence` stops executing when the mode changes.

#### Example 3: Reusable Analog Scaling Function



```
(* Structured Text *)
level_pct  := Scale(raw := AI_Level_Raw, raw_min := 0.0,    raw_max := 32767.0,
                    eu_min := 0.0, eu_max := 100.0);
temp_degC  := Scale(raw := AI_Temp_Raw,  raw_min := 6242.0, raw_max := 31208.0,
                    eu_min := 0.0, eu_max := 150.0);
```

The same function serves several signals; only the arguments change.

**Output**



```
AI_Level_Raw = 16384 -> level_pct ≈ 50.0
AI_Temp_Raw  = 18725 -> temp_degC = 75.0
```

#### Example 4: Multiple Instances of a Valve Block



```
VAR
    Valve : ARRAY[1..8] OF FB_Valve;
END_VAR

FOR i := 1 TO 8 DO
    Valve[i](open_cmd := Open_Cmd[i],
             fb_open  := Fb_Open[i],
             fb_close := Fb_Close[i]);
    Valve_Fault[i] := Valve[i].fault;
END_FOR;
```

An array of function block instances processes eight valves with one definition. [Unverified] Support for arrays of function block instances depends on the platform.

### Subroutines Versus Jumps and Other Constructs

| Feature | Subroutine call | Jump/Label | Macro / copy-paste | Structured IF/CASE |
| --- | --- | --- | --- | --- |
| Returns to caller | Yes | No | Not applicable | Yes |
| Reusable | Yes | Limited | Duplicates logic | Limited |
| Parameters | Yes | No | Manual edits | No |
| Local data | Yes | No | No | No |
| Scope | Across routines | Within one routine | Not applicable | Within one routine |
| Risk | Nesting depth, frozen outputs | Frozen outputs, loops | Inconsistent edits | Low |

Subroutines are generally preferred over jumps for modularity, while jumps and labels are limited to controlling flow within a single routine.

### Performance and Scan-Time Considerations

- A call adds overhead: saving the return address, copying parameters, and running the body.
- Total scan time is the sum of all executed routines plus overhead:

$$T_{scan} = T_{io} + \sum_{k} T_{routine,k} \cdot c_k + T_{overhead}$$

where $c_k = 1$ if routine $k$ is called during the scan and $0$ otherwise.

- Calling only the routines needed for the current mode or state reduces average scan time. Conversely, the worst-case scan time (all routines called) must stay below the watchdog limit.
- Large parameter copies (big arrays or strings passed by value) increase call time. Use references where the platform supports them.
- [Unverified] Execution times vary by CPU and firmware; measure with the controller's scan-time diagnostics.

### Interaction with Tasks and Interrupts

- Subroutines are executed in the context of the task that calls them. A routine called from both a continuous task and an event task can be entered by a higher-priority task while the lower-priority task is running.
- A shared function block instance or shared static data accessed from multiple tasks can be corrupted if updated mid-call. [Inference] Give each task its own instance, or serialize access using a single owner task or a lock mechanism.
- Functions with no static data and no global writes are generally safe to call from multiple tasks, but this depends on the platform's reentrancy rules. [Unverified] Confirm reentrancy support.

### Online Editing and Version Management

- Changing a subroutine's interface (adding, removing, or reordering parameters) may require recompiling every caller and may reset instance data on function blocks.
- Some platforms permit online edits to routine logic but restrict online interface changes. [Unverified] Behavior varies by version.
- Use version numbers and change logs on shared libraries, and test changes in a simulator before deploying.

### Common Errors and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Output stays ON after subroutine stops being called | Subroutine not scanned; output not reset | Reset outputs before leaving, or write outputs in an always-called routine |
| Subroutine never runs | Call rung false, wrong routine name, or routine not in the executed program | Check call condition and routine assignment |
| Wrong result from parameter | Type mismatch, wrong argument order, or pass by value expectation | Use named parameters; confirm data types and direction |
| Instance data shared unexpectedly | Same instance used by several callers or tasks | Declare separate instances |
| Timer inside function never counts | Timer placed in a stateless function or a conditionally-called routine | Move timer to a function block called every scan |
| Verification error on call | Interface changed without updating callers | Update call parameters; recompile |
| Controller faults on call depth | Excessive nesting or recursion | Flatten hierarchy; remove recursion |
| Watchdog timeout | Heavy routines all called in one scan | Time-slice work or move to a slower periodic task |
| Local variable holds garbage | Temporary variable not initialized | Initialize temporary data before use |
| One-shot triggers twice | Edge memory in a routine that is skipped | Keep edge logic in an always-executed section |
| Data changes unexpectedly | Global tag written from several routines | Restrict each tag to one writer; use parameters |

### Best Practices

- Divide the program by function and equipment, with one clear purpose per subroutine.
- Pass data through formal parameters rather than through hidden global tags.
- Use functions for stateless calculations and function blocks (or AOIs) for anything requiring memory, timers, or edge detection.
- Keep safety, alarm, and fault-handling logic in routines that always execute.
- Write each output from exactly one location to avoid conflicting writers.
- Reset outputs and internal states when a subroutine stops being called, or design the block with an enable input that drives outputs to a safe state.
- Limit nesting depth and avoid recursion.
- Give every routine a clear name, description, and comments for inputs and outputs.
- Use consistent naming conventions and a shared library for reusable blocks.
- Document assumptions, units, and valid ranges in the interface.
- Test each subroutine in isolation with boundary values, then test the integrated system, including mode transitions and first-scan behavior.
- Measure worst-case scan time with all routines called.

**Conclusion**

Subroutines and subroutine calls provide the foundation for modular PLC programming: named blocks of logic are invoked when needed, receive data through parameters, and return control to the caller. Correct use depends on understanding the differences among routines, functions, and function blocks, how parameters are passed, where data lives and how long it persists, and what happens to outputs, timers, and edge bits when a subroutine is not called. Keeping the structure hierarchical and shallow, placing always-required logic in unconditional calls, resetting outputs explicitly, and confirming platform-specific rules for nesting, reentrancy, and online changes produce programs that are easier to maintain, reuse, and verify.

**Related Topics**

- Jump and label instructions
- Function blocks, functions, and Add-On Instructions (AOIs)
- Program organization units and task configuration
- Master Control Relay (MCR) and zone control
- Structured Text control statements (IF, CASE, FOR, WHILE, REPEAT, RETURN)
- User-defined data types and structured tags
- Scan cycle, scan-time monitoring, and watchdog timers
- Interrupts, event tasks, and reentrancy
- Program libraries, version control, and reuse standards
- Online editing and change management