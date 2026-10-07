## Output Coils, Latches, and Unlatches


### Overview

In **Ladder Diagram (LD)**, the IEC 61131-3 graphical language derived from relay schematics, a **coil** is the output element that writes the rung's incoming **power flow** (the Boolean state carried along the rung) to a BOOL variable. Coils normally sit at the right end of a rung. Three behaviors matter most:

- **Output (standard) coil:** the variable follows the rung state on every scan.
- **Latch (set) coil:** the variable is forced TRUE when the rung is TRUE and is otherwise left unchanged.
- **Unlatch (reset) coil:** the variable is forced FALSE when the rung is TRUE and is otherwise left unchanged.

A **scan** is one cycle of the PLC runtime: read inputs, evaluate logic, write outputs. Coils execute when their rung is evaluated within the scan, and physical outputs are typically updated from the **output image** at the end of the scan.

**Key Points**

- A standard coil both sets and clears its variable, so it always reflects the current rung state.
- Set and reset coils only write when their rung is TRUE, so the variable holds its value between events.
- Coil symbols, instruction names, and placement rules vary by vendor. Behavior and syntax may vary by product and version.

### Coil Types and Symbols

| Coil | Common Symbol | IEC 61131-3 Name | Behavior |
| --- | --- | --- | --- |
| Output (standard) | `--( )--` | Coil | Variable := power flow |
| Negated output | `--(/)--` | Negated coil | Variable := NOT power flow |
| Set (latch) | `--(S)--` | Set coil | Variable := TRUE if power flow is TRUE, else unchanged |
| Reset (unlatch) | `--(R)--` | Reset coil | Variable := FALSE if power flow is TRUE, else unchanged |
| Positive transition | `--(P)--` | Positive transition-sensing coil | Variable TRUE for one scan on a rising edge of power flow |
| Negative transition | `--(N)--` | Negative transition-sensing coil | Variable TRUE for one scan on a falling edge of power flow |

Some environments use different names, for example "output latch" (OTL) and "output unlatch" (OTU) in Rockwell-style tools. [Unverified: exact mnemonics and symbols depend on the tool and version.]

### Behavior Tables

| Power Flow | `( )` | `(/)` | `(S)` | `(R)` |
| --- | --- | --- | --- | --- |
| FALSE | Variable = FALSE | Variable = TRUE | Unchanged | Unchanged |
| TRUE | Variable = TRUE | Variable = FALSE | Variable = TRUE | Variable = FALSE |

With $Q$ as the rung power flow and $V_{n}$ as the variable value after the current scan:

$$V_{n} = Q \quad \text{(standard coil)}$$



$$V_{n} = \lnot Q \quad \text{(negated coil)}$$



$$V_{n} = V_{n-1} \lor Q \quad \text{(set coil)}$$



$$V_{n} = V_{n-1} \land \lnot Q \quad \text{(reset coil)}$$

### Standard Output Coil

A standard coil is **non-retentive by construction**: when the rung goes FALSE, the variable goes FALSE on the same scan.

```plaintext
|---[ Start_Cmd ]---[ Guard_Ok ]---------------( Conveyor_Run )---|
```

```iecst
Conveyor_Run := Start_Cmd AND Guard_Ok;
```

**Output**

| Scan | Start_Cmd | Guard_Ok | Conveyor_Run |
| --- | --- | --- | --- |
| 1 | TRUE | TRUE | TRUE |
| 2 | TRUE | FALSE | FALSE |
| 3 | FALSE | TRUE | FALSE |

### Seal-In (Latching Without Set/Reset Coils)

A **seal-in** circuit uses a standard coil and a parallel contact of its own output to hold the output on after the momentary start condition ends. Because the coil is standard, the rung remains the only writer of the variable and the state is fully determined by the rung logic.

```plaintext
|---+---[ Start_PB ]---+---[ Stop_Ok ]---[ Overload_Ok ]---( Motor_Run )---|
|   |                  |                                                   |
|   +---[ Motor_Run ]--+                                                   |
```

$$Motor\_Run = (Start\_PB \lor Motor\_Run) \land Stop\_Ok \land Overload\_Ok$$

```iecst
Motor_Run := (Start_PB OR Motor_Run) AND Stop_Ok AND Overload_Ok;
```

Here `Stop_Ok` and `Overload_Ok` are BOOL variables that are TRUE when healthy (typical of devices wired normally closed).

**Key Points**

- Dropping the rung (stop pressed, overload tripped, or power loss) breaks the seal automatically, and the output does not restart by itself unless the start condition is present again.
- The seal-in is inherently **stop-dominant**, because the stop contact is in series with both the start and the seal-in paths.

### Set (Latch) and Reset (Unlatch) Coils

Set and reset coils store state in the variable itself. The variable stays TRUE after a set event until a reset event, regardless of the rung state in between.

```plaintext
|---[ Start_PB ]------------------------------( S )-- Motor_Run---|
|                                                                 |
|---[/ Stop_Ok ]------------------------------( R )-- Motor_Run---|
```

The reset rung uses an NC contact on `Stop_Ok`, so it passes power when the stop condition exists (`Stop_Ok` is FALSE).

**Output (scan-by-scan)**

| Scan | Start_PB | Stop_Ok | Set rung | Reset rung | Motor_Run |
| --- | --- | --- | --- | --- | --- |
| 1 | FALSE | TRUE | FALSE | FALSE | FALSE |
| 2 | TRUE | TRUE | TRUE | FALSE | TRUE |
| 3 | FALSE | TRUE | FALSE | FALSE | TRUE (held) |
| 4 | FALSE | FALSE | FALSE | TRUE | FALSE |
| 5 | FALSE | TRUE | FALSE | FALSE | FALSE (held) |

Equivalent Structured Text:

```iecst
IF Start_PB THEN
    Motor_Run := TRUE;
END_IF;
IF NOT Stop_Ok THEN
    Motor_Run := FALSE;
END_IF;
```

### Set/Reset Dominance and Rung Order

If the set and reset rungs are both TRUE in the same scan, the **rung evaluated last** determines the final value, since each write overwrites the previous one.

```mermaid
flowchart TD
    A[Set rung evaluated] --> B{Reset rung TRUE?}
    B -- Yes --> C[Reset coil writes FALSE, overrides set]
    B -- No --> D[Variable keeps TRUE from set coil]
    C --> E[Result: reset dominant]
    D --> F[Result: latched TRUE]
```

| Rung Order | Dominance | Typical Use |
| --- | --- | --- |
| Set rung first, reset rung last | Reset dominant | Start/stop logic, where stop must win (safer default) |
| Reset rung first, set rung last | Set dominant | Alarm latching, where an active alarm must not be cleared while the fault persists |

Dominance that depends on rung placement is easy to break during edits, so many teams use the standard bistable function blocks, which make dominance explicit:

| Block | Dominance | Inputs and Output |
| --- | --- | --- |
| `SR` | Set dominant | `SET1`, `RESET`, output `Q1` |
| `RS` | Reset dominant | `SET`, `RESET1`, output `Q1` |

```iecst
MotorLatch(SET := Start_PB, RESET1 := NOT Stop_Ok);   (* RS: reset dominant *)
Motor_Run := MotorLatch.Q1;
```

[Unverified: instance parameter names follow the standard in most tools but may differ in some.]

### Comparing Latching Approaches

| Approach | Writers of Variable | Dominance | Readability | Notes |
| --- | --- | --- | --- | --- |
| Seal-in with standard coil | One rung | Stop dominant by wiring of contacts | High | Preferred for simple start/stop |
| `S` and `R` coils | Two or more rungs | Depends on rung order | Moderate | Compact, but scattered writes are hard to trace |
| `SR` / `RS` function block | One call | Explicit in block choice | High | Recommended when dominance must be explicit |

### Retention and Power-Cycle Behavior

A latched variable holds its value only for as long as the variable is retained. What happens at power loss, warm restart, cold start, or program download depends on the variable's retention qualifier and the runtime.

```iecst
VAR RETAIN
    Batch_Active : BOOL;
END_VAR
VAR
    Motor_Run    : BOOL;   (* non-retentive: returns to its initial value at restart *)
END_VAR
```

| Qualifier | Typical Effect |
| --- | --- |
| (none) | Value re-initialized at restart |
| `RETAIN` | Value preserved across power cycle or warm restart |
| `PERSISTENT` | Value also preserved across program downloads (Edition 3) |

**Key Points**

- A retained latched **motor output** can cause the equipment to restart unexpectedly when power returns. Prefer non-retained latches for anything that drives motion, heat, or other hazards, and require a fresh start command after a restart.
- Retentive latches suit process state that must survive a restart, for example a "batch in progress" flag.
- Storage capacity, restart semantics, and download behavior of `RETAIN` and `PERSISTENT` vary by platform. [Unverified: check the target controller's documentation.]

### Transition-Sensing Coils

Positive and negative transition coils produce a **one-scan pulse** when the rung power flow changes state. They are useful for triggering a single action from a held condition.

```plaintext
|---[ Cycle_Start ]---------------------------( P )-- Start_Pulse---|
```

```iecst
StartEdge(CLK := Cycle_Start);
Start_Pulse := StartEdge.Q;
```

Each edge coil or `R_TRIG`/`F_TRIG` instance stores its own previous value, so sharing one instance across unrelated logic causes interference. Some tools provide edge coils, and others require the function blocks. Support varies by vendor.

### Multiple Coils and Parallel Outputs

| Pattern | Description | Guidance |
| --- | --- | --- |
| Several coils in parallel on one rung | Each coil receives the same power-flow state | Acceptable, and useful for fanning out one condition |
| Same variable driven by multiple standard coils in different rungs | The last write in the scan wins | Avoid, since earlier writes are overwritten and debugging is difficult |
| Standard coil plus `S` or `R` coils on the same variable | Behavior depends on rung order | Avoid, or document carefully |

```plaintext
|---[ Enable ]---+---( Lamp_1 )-----------------------------|
|                 |                                          |
|                 +---( Lamp_2 )-----------------------------|
```

Some environments restrict coils to one per rung or to the far right of the rung. Check the target tool.

### Worked Example: Alarm Latch With Acknowledge

An alarm that stays latched after the fault clears until the operator acknowledges it, and that cannot be cleared while the fault is still present (set dominant):

```plaintext
|---[ Fault_Active ]---------------------------( R )-- Alarm_Latched---|   (evaluated first)
|                                                                     |
|---[ Ack_PB ]---[/ Fault_Active ]---------------( R )-- Alarm_Latched---|
```

The version below is clearer and safer using the set-dominant block:

```iecst
AlarmLatch(SET1 := Fault_Active, RESET := Ack_PB);   (* SR: set dominant *)
Alarm_Latched := AlarmLatch.Q1;
```

**Output**

| Scan | Fault_Active | Ack_PB | Alarm_Latched | Explanation |
| --- | --- | --- | --- | --- |
| 1 | FALSE | FALSE | FALSE | Normal |
| 2 | TRUE | FALSE | TRUE | Fault sets the alarm |
| 3 | FALSE | FALSE | TRUE | Alarm remains after the fault clears |
| 4 | FALSE | TRUE | FALSE | Acknowledge clears it |
| 5 | TRUE | TRUE | TRUE | Set dominant: acknowledge cannot clear an active fault |

### Coils and the Scan Cycle

```mermaid
flowchart TD
    S[Scan start] --> I[Copy inputs to input image]
    I --> R1[Evaluate rungs top to bottom]
    R1 --> W[Coils write to variables and output image]
    W --> O[Output image copied to physical outputs]
    O --> E[Scan end]
```

- A coil's write is visible to rungs evaluated **after** it in the same scan and to all rungs on the next scan.
- Rungs evaluated before the coil see the previous scan's value.
- A physical output changes only when the output image is written to the hardware, typically at the end of the scan. [Unverified: some controllers offer immediate-output instructions or update I/O on separate schedules.]
- An output can therefore flicker internally within a scan (for example, set by one rung and cleared by a later rung) while the physical output only ever sees the final value.

### Safety and Design Considerations

- **Stop dominance:** for equipment that can cause harm, ensure the stop path wins over any start or set condition.
- **Restart behavior:** decide explicitly what happens after power loss, an emergency stop, or a mode change, and avoid retaining run commands.
- **Fault reset:** require a deliberate operator action to reset latched faults, and prevent an automatic restart from clearing them.
- **Hardware protection:** a coil state is a command, not a guarantee. Welded contactors and failed output modules exist, so use feedback contacts and hardware interlocks where required.
- **Safety functions:** emergency stop and safety interlocks should use certified safety relays or safety PLCs under the applicable standards. Standard ladder coils and latches are not a safety function. [Unverified: required performance levels depend on the machine, region, and standards applied.]

### Best Practices

- Prefer a **single standard coil per output variable**, written in exactly one place.
- Use seal-in or `RS`/`SR` blocks when a latch is needed, and reserve raw `S`/`R` coils for cases where scattered writes are unavoidable.
- When using `S` and `R` coils, place both in adjacent rungs, and comment which one dominates and why.
- Keep the reset condition for every latch clearly documented and easy to find.
- Do not retain latched outputs that start motion or energize hazardous equipment.
- Use intermediate BOOL variables rather than driving physical outputs directly from many rungs, then map the final variable to the output once.
- Use edge coils or `R_TRIG`/`F_TRIG` instances only once each.
- Name latched variables for the state they hold (for example, `Alarm_Latched`, `Batch_Active`).
- Test both the set and reset paths, including the case where both are TRUE in the same scan.

### Common Pitfalls

- Writing the same variable with multiple standard coils, so that only the last write takes effect.
- Forgetting that `S` and `R` coils do not clear or set the variable when their rung is FALSE.
- Depending on rung order for dominance without documenting it, then breaking it when rungs are moved.
- Scattering `S` and `R` coils for one variable across a program.
- Retaining a latched run command, causing an unexpected restart after power returns.
- Latching an output but forgetting the condition that clears it, leaving a stuck state.
- Mixing a standard coil and `S`/`R` coils on the same variable.
- Sharing one edge-detector instance between unrelated rungs.
- Assuming a coil's write is immediately visible on the physical output or to earlier rungs in the same scan.
- Assuming symbols, mnemonics, and coil placement rules are identical across vendors.

**Conclusion**

Standard coils reflect the rung state on every scan, while set and reset coils hold state in the variable until an opposing event occurs. Seal-in circuits and the `SR`/`RS` function blocks achieve latching with a single, well-defined writer and explicit dominance, whereas raw `S`/`R` coils are compact but make dominance depend on rung order. Sound designs use one writer per output, choose stop-dominant behavior for hazardous equipment, control retention deliberately, and rely on certified safety hardware for safety functions.

**Related Topics**

- Seal-in circuits and start/stop design patterns
- `SR` and `RS` bistable function blocks
- Edge detection: transition coils, `R_TRIG`, and `F_TRIG`
- Retentive memory, `RETAIN`, and `PERSISTENT` variables
- Scan cycle, I/O image, and rung execution order
- Alarm handling: latching, acknowledgment, and reset logic
- Interlocks and permissive design
- Timers and counters in ladder logic
- Troubleshooting latched outputs with online monitoring