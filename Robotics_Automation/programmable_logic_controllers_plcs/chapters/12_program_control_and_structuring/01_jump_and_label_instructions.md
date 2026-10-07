## Jump and Label Instructions


Jump and label instructions let a Programmable Logic Controller (PLC) program alter the normal top-to-bottom, left-to-right execution order of a program. A **label** marks a target location in a program organization unit (routine, block, or function). A **jump** instruction, when its condition is true, transfers execution directly to that label, skipping any logic in between. The skipped logic is **not executed** during that scan, so its outputs are frozen at their last values (for standard coil and data-move instructions), which has significant consequences for safe design. Typical uses include skipping unused sections (manual versus automatic modes), conditional execution of recipe or mode logic, error-exit paths, scan-time reduction, and simple loop or retry constructs.

Instruction names, mnemonics, scope rules, and the behavior of skipped logic vary by manufacturer, platform, and firmware version. Always verify against the instruction reference for the specific controller in use.

### Concept Overview

```mermaid
flowchart TD
    A[Program Control Flow] --> B[Sequential Scan]
    A --> C[Jump and Label]
    A --> D[Subroutine Call and Return]
    A --> E[Master Control Relay]
    A --> F[Conditional Blocks IF / CASE]
    C --> C1[Unconditional jump]
    C --> C2[Conditional jump]
    C --> C3[Forward jump: skip logic]
    C --> C4[Backward jump: repeat logic]
    C --> C5[Label target]
```

| Element | Purpose |
| --- | --- |
| Label | Names a destination position within the same routine or program unit |
| Jump (conditional) | Transfers execution to a label when the rung/input condition is true |
| Jump (unconditional) | Always transfers execution to the label |
| Forward jump | Target label appears after the jump; logic between is skipped |
| Backward jump | Target label appears before the jump; logic between is re-executed (loop) |

### Normal Scan Versus Jump Execution

A PLC scan typically reads inputs, executes the program in order, then updates outputs. A jump changes only the **execution path** within the program step. Inputs are still read and outputs are still written at the normal points of the scan.

```mermaid
flowchart TD
    S[Start of scan] --> I[Read inputs]
    I --> R1[Rung 1]
    R1 --> J{Jump condition true?}
    J -- No --> R2[Rung 2]
    R2 --> R3[Rung 3]
    R3 --> L[Label: Rung 4]
    J -- Yes --> L
    L --> R4[Rung 4 and later]
    R4 --> O[Write outputs]
    O --> E[End of scan]
```

**Key Points**

- When the jump is true, Rungs 2 and 3 in the diagram are not scanned.
- Outputs controlled only by skipped rungs hold their last state, because no logic updates them. A standard output coil that was ON before the jump stays ON while skipped (platform dependent; see the next section).
- Timers and counters located in skipped rungs are not updated during the jump, so a timer that is timing does not accumulate time while skipped (behavior varies by instruction type and platform).

### Behavior of Skipped Logic

Understanding what happens to skipped logic is the most important safety and correctness topic for jump instructions.

| Instruction type in skipped area | Typical behavior while skipped |
| --- | --- |
| Standard output coil (OTE-style) | Not evaluated; output retains its last state |
| Latch/unlatch coils | Not evaluated; state retained |
| Timer (TON/TOF/RTO) | Not evaluated; accumulated value frozen. Some timers based on system clock (for example, certain RTO or millisecond-clock designs) may behave differently. [Unverified] |
| Counter (CTU/CTD) | Not evaluated; count frozen; missed input transitions are not counted |
| Move/math instructions | Not executed; destination values unchanged |
| PID and other function blocks | Not executed; outputs frozen; internal state may become stale |
| One-shot (edge) instructions | Edge memory bit is not updated; an edge may be falsely detected or missed on the scan after the skip ends |

**Key Points**

- Never place logic that must always run (safety functions, emergency stops, watchdog resets, alarm handling) inside a region that can be jumped over.
- An output that is frozen ON by skipped logic can create a hazardous condition, for example a motor that continues running because the rung that would turn it off was skipped.
- When skipping a section that drives outputs, explicitly turn those outputs off (or to a safe value) before the jump, or place the reset logic outside the skipped region.
- Skipped-region behavior for one-shots, timers, and function blocks is a common source of intermittent faults; test transitions into and out of the skipped state.

### Label Instructions

A label is a marker with a unique name or number within its scope. It performs no action itself; it only defines where execution resumes.

#### Label Naming and Scope

- Labels are typically **local** to a routine, program organization unit (POU), or function block. A jump generally cannot target a label in a different routine.
- Label names must be unique within their scope.
- Some legacy platforms use numeric labels (for example, `LBL 5`), while IEC-style and Logix platforms use symbolic names (for example, `Skip_Manual`).
- Structured Text in IEC 61131-3 defines a `JMP` statement with labels in some implementations, but many vendors do not support it or discourage it. [Unverified] Confirm support on the target platform.

**Key Points**

- Use descriptive names that state the purpose (`Skip_Auto_Logic`, `End_Of_Recipe`) rather than arbitrary numbers.
- A jump to a label that does not exist, or to duplicate labels, is a compile/verification error on most platforms.

### Jump Instruction Forms

#### Ladder Diagram

In Ladder Diagram (LD), a jump is drawn as an output-type instruction at the end of a rung. If the rung condition is true, execution continues at the referenced label.



```
|     Mode_Manual                                    |
|-----| |--------------------------------( JMP Manual_End )---|
|                                                    |
|   ... rungs to be skipped in manual mode ...       |
|                                                    |
|-----------------------------------------[ LBL Manual_End ]--|
```

Common vendor forms:

| Platform | Jump | Label |
| --- | --- | --- |
| Rockwell Logix / SLC / PLC-5 | `JMP` | `LBL` |
| Siemens (TIA Portal LAD/FBD) | `JMP`, `JMPN` (jump if not), `JMP_LIST`, `SWITCH` | Label (a named jump label such as `LBL1`) |
| Mitsubishi MELSEC | `CJ` (conditional jump), `SCJ`, `JMP` | Pointer (`P0`, `P1`, ...) |
| IEC 61131-3 LD | `JMP`, `JMPC` (conditional), `JMPCN` (jump if not) | Label |
| Omron | `JMP`, `CJP`, `CJPN` | `JME` (jump end) |

[Unverified] Mnemonics and exact semantics are representative and version dependent; confirm in the current manual.

#### Instruction List and Structured Text

In IEC Instruction List (IL) a jump is expressed with mnemonics:



```
      LD    Mode_Manual
      JMPC  Skip_Auto        (* jump if accumulator is TRUE *)
      (* ... automatic logic ... *)
Skip_Auto:
      LD    Start_Cmd
      ST    Motor_Run
```

Structured Text (ST) discourages arbitrary jumps. The same intent is normally expressed with `IF` or `CASE`, which are structured, readable, and avoid the frozen-output problem of skipped code:



```
IF NOT Mode_Manual THEN
    (* automatic logic executes only when not in manual *)
    Auto_Sequence();
END_IF;
```

#### Function Block Diagram

In Function Block Diagram (FBD) or Siemens LAD/FBD, jump elements can be placed in a network with a condition input. Some platforms allow jumps only at the end of a network or restrict jumping into the middle of an interlocked block. Verify the placement rules.

### Conditional and Unconditional Jumps

| Type | Description | Example use |
| --- | --- | --- |
| Conditional | Jumps only when the rung condition is true | Skip auto logic when in manual mode |
| Unconditional | Rung condition is always true (for example, an always-on contact) | Jump to an end-of-routine label |
| Jump if not (negated) | Jumps when the condition is false | Execute a section only when a bit is on |

**Example (Rockwell-style ladder)**



```
Rung 0:  Mode_Manual  ------------------------( JMP Manual_Section )

Rung 1:  ... automatic conveyor logic ...
Rung 2:  ... automatic mixer logic ...

Rung 3:  ------------------------------------( LBL Manual_Section )
Rung 4:  ... manual jog logic (always scanned) ...
```

**Output**



```
Mode_Manual = TRUE   -> Rungs 1 and 2 are skipped; rung 4 executes
Mode_Manual = FALSE  -> Rungs 1, 2, and 4 all execute
```

### Forward Jumps

A forward jump moves execution ahead to a label later in the same routine. It is the safest and most common form.

**Typical applications**

- **Mode selection:** Skip automatic sequence logic when the machine is in manual mode.
- **Feature enablement:** Skip logic for an optional machine feature that is not installed.
- **Conditional processing:** Skip data-handling rungs unless a new-data flag is set, to reduce scan time.
- **Error exit:** Jump to the end of a routine when a fault is detected.

**Example (Structured error-exit pattern in ladder)**



```
Rung 0:  Sensor_Fault  -------------------------( JMP Routine_End )
Rung 1:  ... normal processing that requires a valid sensor ...
Rung 2:  ... more processing ...
Rung 3:  --------------------------------------( LBL Routine_End )
Rung 4:  Sensor_Fault -----------------------( Alarm_Sensor )      (* runs every scan *)
```

The alarm rung is placed after the label so that it always executes.

### Backward Jumps and Loops

A backward jump targets a label above the jump instruction and creates a loop, repeating logic within a single scan. This is legal on many platforms but is risky.

```mermaid
flowchart TD
    A[Label: Loop_Start] --> B[Process element i]
    B --> C[i = i + 1]
    C --> D{i less than N?}
    D -- Yes --> A
    D -- No --> E[Continue program]
```

**Example (Ladder loop over an array, Rockwell-style)**



```
Rung 0:  First_Scan_Trigger ----[ MOV 0 -> idx ]
Rung 1:  ------------------------------------( LBL Loop_Start )
Rung 2:  ------[ MOV Data[idx] -> Work ]
Rung 3:  ------[ ADD Sum Work -> Sum ]
Rung 4:  ------[ ADD idx 1 -> idx ]
Rung 5:  idx < 10 -------------------------( JMP Loop_Start )
```

**Key Points**

- A loop executes entirely inside one scan, so the scan time increases with the number of iterations. A loop with too many iterations, or one that never terminates, triggers the **watchdog timer**, causing a major fault and stopping the controller.
- Always include a guaranteed exit condition that cannot be missed, for example a counter that increments on every pass, and keep the maximum iteration count small and bounded.
- An unbounded loop that waits for an external input to change never exits, because inputs are updated only at the start of the scan (unless immediate-input instructions are used). This is a classic programming error.
- Some platforms prohibit backward jumps or restrict them; others allow them but warn. [Unverified] Confirm the rule on the target platform.
- Where available, prefer `FOR` loops in Structured Text or vendor loop instructions, which make bounds explicit.

The worst-case loop cost can be approximated as:

$$T_{scan} \approx T_{base} + N_{iter}\cdot T_{body}$$

where $T_{base}$ is the scan time without the loop, $N_{iter}$ is the number of iterations, and $T_{body}$ is the time for one pass of the loop body. The result must remain well below the watchdog setting.

**Example**

With $T_{base} = 4$ ms, $T_{body} = 0.05$ ms, and $N_{iter} = 200$:

$$T_{scan} \approx 4 + 200 \times 0.05 = 14 \text{ ms}$$

If the watchdog is set to 10 ms, this program faults. [Inference] Actual times depend on CPU, instruction types, and firmware; measure on the target hardware.

### Jump Placement Rules and Restrictions

Restrictions differ between platforms, so treat this list as typical guidance:

- The jump and its label must be in the **same routine or program unit**.
- Jumping **into or out of** certain structures is not allowed. Examples include the middle of a subroutine, an instruction-defined block (such as a Master Control Reset zone on some platforms), a Sequential Function Chart (SFC) step action, or an interrupt routine.
- Nested or overlapping jump regions can be confusing and error-prone; some platforms restrict them.
- Jumps within a Function Block Diagram may be limited to specific sheet positions.
- A label on some platforms must be on its own rung, and it may need to be the first instruction in that rung.
- Skipping over a region that contains the instruction that resets a one-shot or edge bit can cause missed or false edges.

### Jump Versus Other Control Instructions

| Feature | Jump/Label (JMP/LBL) | Subroutine Call (JSR/RET) | Master Control Relay (MCR) | Structured IF/CASE |
| --- | --- | --- | --- | --- |
| Transfers execution | Yes, within a routine | Yes, to another routine, then returns | No, executes everything | Conditional execution |
| Returns automatically | No | Yes | Not applicable | Yes |
| Skipped code executes | No | Not called | Yes, but non-retentive outputs de-energized | No |
| Outputs in skipped region | Frozen | Frozen (routine not called) | Turned off (non-retentive) | Depends on language |
| Parameters passed | No | Often yes | No | Not applicable |
| Readability | Lower if overused | High | Moderate | High |
| Main risk | Frozen outputs, loops | Recursion, deep nesting | Latched outputs unaffected | Fewer risks |

**Key Points**

- MCR zones **execute** the rungs inside but force non-retentive outputs to de-energize when the MCR is false, while jump regions **do not execute** and leave outputs in their last state. The two mechanisms are not interchangeable.
- Subroutines provide modularity, parameter passing, and a defined return point, while jumps provide none of these. Prefer subroutines for reusable logic.

### Practical Examples

#### Example 1: Manual/Auto Mode Selection



```
Rung 0: Mode_Manual ------------------( JMP Skip_Auto )
Rung 1: [ auto sequence logic ]
Rung 2: [ auto motor commands ]
Rung 3: ------------------------------( LBL Skip_Auto )
Rung 4: [ common alarms, always executed ]
Rung 5: Mode_Manual  Jog_Pushbutton ---( Jog_Motor )
```

**Design notes**

- Before switching to manual, clear or reset automatic outputs so they do not stay energized. One method is to include a rung ahead of the jump that unlatches all auto-driven outputs on the mode-change edge.



```
Rung -1: Mode_Manual_Rising_Edge ---[ Auto_Motor_Run := FALSE ]
                                 ---[ Auto_Valve_Open := FALSE ]
```

#### Example 2: Skipping Unused Equipment (Configuration Bit)



```
Rung 0: NOT Cfg_Has_Cooler --------------( JMP Skip_Cooler )
Rung 1: [ cooler control logic ]
Rung 2: [ cooler alarms ]
Rung 3: ---------------------------------( LBL Skip_Cooler )
```

This is efficient for machines with option variants, but modern designs often use separate function blocks that are called conditionally.

#### Example 3: Scan-Time Reduction by Skipping Idle Processing



```
Rung 0: NOT New_Recipe_Request ---------( JMP Skip_Recipe_Load )
Rung 1: [ COP recipe table to working area ]
Rung 2: [ validate recipe values ]
Rung 3: ---------------------------------( LBL Skip_Recipe_Load )
```

The recipe processing runs only when a new recipe is requested, saving scan time on all other scans.

#### Example 4: Jump Table Using Indexed Jumps

Some platforms provide an indexed jump (Siemens `JMP_LIST`, IEC-style `SWITCH`/`CASE`, Mitsubishi indexed pointers) that selects one of several labels based on an integer.



```
JMP_LIST  K := step_number
          DEST0 -> Step_0
          DEST1 -> Step_1
          DEST2 -> Step_2

Step_0:  [ logic for step 0 ]  JMP End_Steps
Step_1:  [ logic for step 1 ]  JMP End_Steps
Step_2:  [ logic for step 2 ]
End_Steps:
```

**Key Points**

- Indexed jumps implement a case structure. A `CASE` statement in Structured Text is usually clearer and safer.
- Include handling for an out-of-range index; behavior for an unmatched value is platform dependent (often falls through to the next instruction).

### Design Guidelines and Best Practices

- **Keep jumps short and forward.** Long-distance jumps over many rungs hurt readability and troubleshooting.
- **Never skip safety logic.** Emergency stop, guard interlocks, and fault handling must always execute. Place them before the first jump or after the last label.
- **Handle outputs explicitly.** Reset outputs to a safe state when leaving a mode, or use a routine structure in which outputs are written by exactly one location that always runs.
- **Avoid backward jumps.** Use `FOR`/`WHILE` constructs with bounded counts, or spread work across scans using an index.
- **Bound every loop.** Use a maximum iteration count and confirm the worst-case scan time against the watchdog setting.
- **Use meaningful label names** and add rung comments explaining why the section is skipped.
- **Prefer subroutines and structured code.** Use `JSR`, function blocks, and `IF`/`CASE` where available; use jumps when the platform's language lacks a better construct.
- **Be careful with timers, counters, and one-shots** inside skipped regions; place them outside, or reset them when the region is entered or left.
- **Do not write to the same output in both skipped and unskipped rungs** unless the behavior on each path is understood.
- **Test both paths** (jump taken and not taken), the transitions between them, and power-up behavior.
- **Document jump usage** in the software design so that maintenance personnel understand the execution flow.

### Common Errors and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Output stuck ON after mode change | Rung that turns the output off was skipped | Reset outputs before the jump or move output logic outside the skipped region |
| Timer does not time out | Timer rung is inside the skipped region while the enable is true | Move timer outside the region or handle re-entry explicitly |
| Counter misses pulses | Counting rung skipped when the pulse occurred | Place counters where they always execute |
| Verification error: label not found | Label missing, misspelled, or in another routine | Add the label in the same routine and check spelling |
| Duplicate label error | Two labels with the same name in one scope | Rename labels to be unique |
| Controller faults with watchdog timeout | Backward jump loop is unbounded or too long | Add a guaranteed exit and a maximum count; time-slice the work |
| One-shot fires unexpectedly after skipping | Edge memory bit not updated while skipped | Keep edge detection outside the region or re-initialize on entry |
| PID output frozen or windup after skip | Function block not executing while jumped | Set the loop to manual/tracking before skipping, and re-initialize on resume |
| Logic behaves differently online vs. offline | Different jump target or edits made in run mode | Recheck jump and label placement after online edits |
| Cannot download: jump into restricted structure | Jump crosses an MCR zone, SFC action, or routine boundary | Restructure so the jump and label are in the same allowed region |
| Hard-to-trace logic | Many nested or overlapping jumps | Replace with subroutines or structured conditions |

### Testing and Commissioning Checklist

1. Force the jump condition true and false and observe each outputs' state on both paths.
2. Confirm every output driven within a skippable region is returned to a safe state when the region is skipped.
3. Verify timers, counters, and one-shots behave correctly on entry to and exit from the skipped region.
4. Measure scan time (minimum, maximum, and average) with the jump taken and not taken; for loops, test the maximum iteration count.
5. Confirm that safety and alarm logic executes on every scan regardless of jump state.
6. Review online edits: jumps and labels inserted or moved in run mode can change execution order unexpectedly.
7. Test power-cycle and mode-change scenarios, including first-scan behavior.

**Conclusion**

Jump and label instructions redirect the scan to a chosen location within a routine, enabling mode-dependent execution, skipped options, scan-time savings, and simple loops. The construct is powerful but carries specific risks: skipped logic does not run, so outputs, timers, counters, one-shots, and function blocks in the skipped region freeze in their last state, and backward jumps can exceed the watchdog time. Safe use relies on keeping jumps forward and short, placing safety and alarm logic where it always executes, resetting outputs explicitly, bounding any loop, and verifying platform-specific rules for label scope, placement, and skipped-region behavior. Where structured alternatives such as subroutines, function blocks, and `IF`/`CASE` are available, they usually provide clearer and safer program control.

**Related Topics**

- Subroutine call and return instructions (JSR, RET, SBR)
- Master Control Relay (MCR) and zone control
- Structured Text control statements (IF, CASE, FOR, WHILE, REPEAT, EXIT)
- Sequential Function Chart (SFC) and step/transition control
- Scan cycle, scan-time monitoring, and watchdog timers
- One-shot and edge-detection instructions
- Program organization units: routines, function blocks, and functions
- Task configuration: continuous, periodic, and event tasks
- Fault handling and major/minor fault routines
- Indexed and indirect addressing with jump tables