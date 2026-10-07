## Master Control Relay Instructions


A **Master Control Relay (MCR)** instruction defines a zone of program logic whose non-retentive outputs are forced OFF when the zone's controlling condition is false. In hardwired relay panels, a master control relay was a physical relay that removed power from a group of circuits at once. The PLC MCR instruction reproduces this idea in software: a pair of instructions (a start and an end) bracket a group of rungs, and the state of the start rung determines whether the bracketed rungs behave normally or are forced into a de-energized condition. Typical uses include zone shutdown by mode or station, disabling a machine section when a guard opens, and resetting the outputs of a sequence by dropping a single condition.

Instruction names, mnemonics, zone rules, and the treatment of timers, counters, and function blocks inside a de-energized zone vary by manufacturer, platform, and firmware version. Always verify against the instruction reference for the specific controller in use.

**A software MCR is not a safety device.** It must not be used as a substitute for a hardwired emergency stop or safety relay circuit, because it depends on the controller executing correctly. Safety-related power removal should use hardwired safety circuits or certified safety controllers and safety-rated logic, following the applicable standards and risk assessment.

### Concept Overview

```mermaid
flowchart TD
    A[Program Control Instructions] --> B[Jump and Label]
    A --> C[Subroutine Call and Return]
    A --> D[Master Control Relay Zone]
    A --> E[Structured IF / CASE]
    D --> D1[MCR start rung: zone enable]
    D --> D2[Rungs inside the zone]
    D --> D3[MCR end rung: zone boundary]
    D --> D4[Zone true: normal execution]
    D --> D5[Zone false: non-retentive outputs off]
```

| Element | Purpose |
| --- | --- |
| MCR start (zone begin) | Rung whose condition enables or disables the zone |
| Zone rungs | Logic between the start and end instructions |
| MCR end (zone end) | Marks the end of the zone; normal behavior resumes after it |
| Zone state | True (enabled) or false (disabled), set each scan by the start rung |

### Execution Behavior

The zone start rung is evaluated each scan. Behavior depends on its result:

- **Rung true:** The zone is enabled. Rungs inside the zone execute exactly as if the MCR were not present.
- **Rung false:** The zone is disabled. On most platforms the rungs inside are **still scanned**, but every non-retentive output instruction in the zone is forced to the de-energized state, regardless of its rung input conditions.

```mermaid
flowchart TD
    S[Scan reaches MCR start rung] --> C{Start rung true?}
    C -- Yes --> N[Scan zone rungs normally]
    C -- No --> F[Scan zone rungs with outputs forced de-energized]
    N --> E[MCR end]
    F --> E
    E --> R[Continue with rungs after the zone]
```

**Key Points**

- The zone is scanned in both cases, so scan time is not saved when the zone is disabled. This is a key difference from a jump or an un-called subroutine, which skip execution entirely.
- Only outputs written by instructions inside the zone are affected. Rungs outside the zone are not changed.
- Data instructions (move, math, copy) inside a disabled zone may or may not execute depending on the platform. In many Rockwell implementations, non-output instructions such as `MOV` and `ADD` on a false rung do not execute anyway because their rung is false, but instructions that execute on rung-false conditions (for example, some `OSR` or `TON` behaviors) still process. [Unverified] Confirm platform behavior for each instruction type.

### Effect on Instruction Types

| Instruction type inside a disabled zone | Typical behavior |
| --- | --- |
| Standard (non-retentive) output coil, such as `OTE` | Forced OFF |
| Latch / unlatch coils (`OTL`, `OTU`) | Retain their state; **not** affected by the zone |
| Set / reset (`SET`/`RST`) coils | Retain their state; not affected |
| On-delay timer (`TON`) | Rung is false; timer resets (accumulator cleared, done bit off) |
| Retentive timer (`RTO`) | Holds accumulated value; timing stops |
| Counters (`CTU`, `CTD`) | Hold the count; count instructions do not increment on a false rung, and the count is not cleared |
| One-shot instructions | Evaluated with a false rung; the internal edge memory is updated so a new rising edge is possible when the zone re-enables |
| Move / math / copy | Not executed while their rung is false |
| PID and other function blocks | Platform dependent; execution may continue or stop [Unverified] |

**Key Points**

- The most important consequence: **latched outputs stay latched** when the MCR zone is disabled. Since `OTL`, `SET`, and similar retentive instructions keep their state, an MCR does not stop a motor that was started with a latch coil.
- Because timers respond to a false rung, an on-delay timer in a disabled zone resets, while a retentive timer holds its value. This differs from a skipped region, where all timers freeze.
- A disabled zone still executes. If an instruction inside the zone writes outputs unconditionally through a mechanism other than a rung-controlled coil (for example, function block outputs or structured text code), the zone may not affect it. [Unverified] Confirm on the target platform.

### Ladder Diagram Usage

In Rockwell (SLC 500, PLC-5, and legacy Logix implementations) the zone is defined by two `MCR` instructions:



```
Rung 0:  Zone_Enable ----------------------------( MCR )         (* zone start *)

Rung 1:  Start_PB   Stop_PB ---------------------( Motor_1 )
Rung 2:  Sensor_1   -----------------------------( Valve_1 )
Rung 3:  Cycle_Req  -----------------------------( Latch_Cycle )   (* OTL: not affected *)

Rung 4:  ----------------------------------------( MCR )         (* zone end, unconditional *)
```

**Output**



```
Zone_Enable = TRUE   -> Rungs 1 to 3 operate normally
Zone_Enable = FALSE  -> Motor_1 and Valve_1 forced OFF (non-retentive OTE outputs);
                        Latch_Cycle keeps its previous state
```

**Key Points**

- The end `MCR` rung is normally unconditional (no input contacts), so the zone always closes.
- The instruction pair must be balanced: every start needs a matching end.
- Between the two `MCR` instructions, the rungs are ordinary ladder rungs.

### Platform Variations

| Platform | Mnemonic(s) | Notes |
| --- | --- | --- |
| Rockwell SLC 500 / PLC-5 / MicroLogix | `MCR` (start and end) | Zone bounded by two MCR rungs; latches unaffected |
| Rockwell Logix (ControlLogix/CompactLogix) | Not supported as a standard ladder instruction in current versions | Use rung conditions, `AFI`, or structured programming instead. [Unverified] Verify per firmware and software version |
| Mitsubishi MELSEC | `MC` (master control) and `MCR` (reset) with nesting number `N0` to `N14` | Nesting supported; zone false forces outputs OFF and resets timers |
| Omron | `IL` (interlock) and `ILC` (interlock clear) | Outputs in the zone are turned OFF, timers reset; can be nested using `MILH`/`MILR` on some models |
| Siemens (S7-300/400 STL) | `MCR(`, `)MCR`, `MCRA`, `MCRD` | Master control relay with a stack (nesting up to 8 levels); acts on `=` and transfer instructions; **not** available in TIA Portal S7-1200/1500 LAD |
| Siemens (TIA Portal S7-1200/1500) | No MCR | Use conditional logic and structured programming |
| IEC 61131-3 | No standard MCR instruction | Achieved with conditional logic, function block enable inputs (`EN`), or structured statements |

[Unverified] The table lists representative behavior. Mnemonics and semantics change across versions, so confirm in the current manual before use.

### Mitsubishi Master Control Example



```
Rung 0:  M0 ----------------------------------[ MC N0 M100 ]      (* zone start, nesting N0 *)
Rung 1:  X0 ----------------------------------( Y0 )
Rung 2:  X1 ----------------------------------( T0 K50 )
Rung 3:  ----------------------------------[ MCR N0 ]             (* zone end *)
```

When `M0` is OFF, the outputs and timers in the zone are turned OFF or reset. When `M0` is ON, normal operation resumes.

### Omron Interlock Example



```
Rung 0:  Interlock_OK ------------------------[ IL ]              (* zone start *)
Rung 1:  Start_PB ----------------------------( Output_1 )
Rung 2:  ------------------------------------[ ILC ]             (* zone end *)
```

When `Interlock_OK` is OFF, outputs in the zone are turned OFF, timers are reset, and other instructions behave according to Omron's interlock rules (for example, differential-up and down instructions and shift registers hold their values). [Unverified] Confirm exact instruction-by-instruction behavior.

### Siemens STL MCR Example



```
      A     Zone_Enable
      MCR(                    (* open MCR zone with RLO result *)
      A     Start_PB
      =     Motor_1           (* forced to 0 if the MCR is false *)
      L     100
      T     MW10              (* transfer writes 0 if the MCR is false *)
      )MCR                    (* close zone *)
```

In Siemens STL, a false MCR causes the `=`, `S`, `R`, and transfer instructions (such as `T`) inside the zone to write zero (or reset) rather than the normal value, and the zone must be activated with `MCRA` and closed with `MCRD`. Not all languages and controller families support it.

### Nested MCR Zones

Some platforms allow a zone inside another zone.

```mermaid
flowchart TD
    A[MCR Zone A: Line enable] --> B[Rungs in Line]
    A --> C[MCR Zone B: Station 1 enable]
    C --> D[Rungs in Station 1]
    C --> E[End Zone B]
    A --> F[End Zone A]
```

**Key Points**

- With nesting, an inner zone operates only when both the outer and inner start conditions are true. If the outer zone is false, the inner zone is also disabled.
- Platforms differ: Mitsubishi uses nesting numbers (`N0`, `N1`, ...), Siemens uses a stack with a limited depth, and some platforms (for example, certain Allen-Bradley families) do not allow nesting. [Unverified] Confirm nesting rules and limits.
- Keep nesting shallow, and document the zone hierarchy clearly, because troubleshooting is hard when several zones influence one output.

### MCR Versus Jump and Subroutine Control

| Feature | MCR / Interlock zone | Jump / Label | Conditional subroutine call | Structured IF |
| --- | --- | --- | --- | --- |
| Rungs inside are scanned | Yes | No (skipped) | No (not called) | No (not executed) |
| Scan time saved when disabled | No | Yes | Yes | Yes |
| Non-retentive outputs | Forced OFF | Frozen at last state | Frozen at last state | Depends on code |
| Latched outputs | Unchanged | Unchanged | Unchanged | Depends on code |
| On-delay timers | Reset | Frozen | Frozen | Frozen if not called |
| Typical use | Shut down a zone's outputs | Skip logic, save scan time | Modular reuse, mode logic | Structured conditions |

**Key Points**

- Use MCR when the goal is to de-energize outputs of a section. Use a jump or subroutine when the goal is to skip execution or save scan time.
- Do not assume the behaviors are interchangeable. Frozen outputs from a jump can be hazardous, while an MCR forces standard outputs OFF.

### Practical Examples

#### Example 1: Mode Zone (Manual Section)



```
Rung 0:  Mode_Manual ------------------------( MCR )
Rung 1:  Jog_Fwd_PB  Guard_Closed ------------( Conv_Fwd )
Rung 2:  Jog_Rev_PB  Guard_Closed ------------( Conv_Rev )
Rung 3:  ------------------------------------( MCR )
```

When the machine is not in manual mode, the jog outputs are de-energized even if a jog pushbutton is pressed.

#### Example 2: Station Disable



```
Rung 0:  Station2_Enabled ---------------------( MCR )
Rung 1:  [ Station 2 sequence rungs with OTE outputs ]
Rung 2:  ------------------------------------( MCR )
```

Setting `Station2_Enabled` false de-energizes the OTE outputs in Station 2. A separate rung outside the zone should also unlatch or reset any latch bits and step counters used by the sequence.

#### Example 3: Combining an MCR with Explicit Latch Reset

Since latches survive a disabled zone, add a reset rung outside the zone:



```
Rung 0:  NOT Zone_Enable -----------------[ Latch_A := OFF ]   (* OTU outside the zone *)
Rung 1:  Zone_Enable ---------------------( MCR )
Rung 2:  Cycle_Start ---------------------( Latch_A )          (* OTL inside zone *)
Rung 3:  Latch_A -------------------------( Valve_1 )
Rung 4:  ---------------------------------( MCR )
```

**Output**



```
Zone_Enable = TRUE,  Cycle_Start pulse -> Latch_A ON, Valve_1 ON
Zone_Enable -> FALSE                    -> Valve_1 (OTE) forced OFF; Latch_A cleared by Rung 0
```

### Safety and Reliability Considerations

- A software MCR **does not provide electrical isolation**. An output module failure (for example, a shorted output transistor or a welded relay contact) can leave a load energized even if the program commands OFF.
- Emergency-stop and safeguarding functions must be implemented with hardwired safety relays or a safety-rated controller, with an appropriate performance level or safety integrity level as determined by risk assessment. Refer to the applicable standards for the machine and region.
- Retentive instructions (latches, sets) are unaffected by an MCR zone. Verify that no critical latched output can remain energized during zone shutdown.
- Restart behavior matters. When the zone is re-enabled, ensure that outputs do not restart unexpectedly. Provide a deliberate start command and, where required, a manual reset.
- Consider what happens on power-up and on the first scan; the zone start condition should be defined and stable at that point.

### Design Guidelines and Best Practices

- Keep zones small and focused on one machine section or function.
- Always pair a start with an end, and check the balance of zone instructions during verification.
- Do not place safety, alarm, or fault-handling logic inside a zone that can be disabled, unless disabling the zone is the intended safe behavior.
- Use non-retentive output coils inside zones when the goal is automatic de-energization, and avoid latch coils there or provide separate reset logic.
- Reset sequence bits, step numbers, and latches explicitly when a zone is disabled.
- Avoid nested zones unless the platform supports them and the hierarchy is documented.
- Use comment rungs marking the beginning and end of each zone and stating the enabling condition.
- Avoid using an MCR as a routine substitute for structured, conditional logic. Where available, function block enable inputs, subroutine calls, or `IF` statements are clearer.
- Test the zone in both states and during state changes, including timers, counters, one-shots, and latched outputs.
- Confirm the platform's support before designing around MCR; some current platforms do not offer the instruction.

### Common Errors and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Output stays ON when zone is disabled | Output driven by a latch (`OTL`/`SET`) inside the zone | Add explicit unlatch logic outside the zone or use non-retentive coils |
| Output stays OFF even though rung logic is true | Output is inside a disabled MCR zone | Check the zone start condition and nesting |
| Verification error: unmatched MCR | Missing zone start or end | Add the matching instruction; keep pairs balanced |
| Timer resets unexpectedly | On-delay timer in a zone that toggles | Move timer outside the zone or use a retentive timer if appropriate |
| Counter value unchanged when zone disabled | Counter holds its count on a false rung | Add a reset rung outside the zone if needed |
| Scan time not reduced | MCR zones are still scanned | Use jumps or conditional subroutine calls to skip execution |
| Unexpected behavior on nested zones | Outer zone disabled | Check every enclosing zone condition |
| Motor restarts unexpectedly after zone re-enabled | Start condition still true when zone becomes active | Require a new start edge or a reset acknowledgment |
| Instruction unavailable | Platform does not support MCR | Use conditional logic, enable inputs, or structured code instead |
| Function block outputs continue changing | Block not controlled by zone | Add enable logic or reset the block explicitly |

### Testing and Commissioning Checklist

1. Force the zone condition true and false; record the state of every output, timer, counter, and latch in the zone.
2. Verify that latched and retentive outputs behave as intended when the zone is disabled.
3. Confirm that restart after re-enabling is safe and requires the intended operator action.
4. Test nested zones by disabling each level separately.
5. Confirm that alarm, fault, and safety-related logic lies outside any zone that could hide it.
6. Verify the hardwired safety circuit independently of the program.
7. Test first-scan and power-cycle behavior with the zone in each state.

**Conclusion**

Master control relay instructions define a zone of logic in which non-retentive outputs are forced OFF when a controlling condition is false, mirroring the function of a hardwired master control relay. Unlike jumps and conditional subroutine calls, an MCR zone is still scanned, so it does not save scan time, and latch or set coils inside it keep their state. Correct use requires understanding how each instruction type responds to a disabled zone, resetting latched data explicitly, keeping zones small and well documented, and confirming platform-specific behavior and availability. A software MCR must never replace hardwired emergency-stop or safety circuits.

**Related Topics**

- Jump and label instructions
- Subroutines and subroutine calls
- Latch, unlatch, and set/reset instructions
- Timers and counters behavior on false rungs
- Interlock and permissive design
- Emergency-stop circuits and safety relays
- Safety PLCs and functional safety standards
- Structured Text control statements (IF, CASE)
- First-scan and power-up initialization
- Always-false instruction (AFI) and rung disable techniques