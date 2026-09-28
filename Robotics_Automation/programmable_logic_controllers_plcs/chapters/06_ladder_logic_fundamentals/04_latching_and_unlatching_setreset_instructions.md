## Latching and Unlatching (Set/Reset) Instructions

### Overview

Set and Reset instructions (commonly abbreviated SET/RST, S/R, or OTL/OTU depending on vendor nomenclature) are retentive output instructions used to create memory behavior in ladder logic — a Boolean variable that, once forced to a state by its rung's logic, holds that state independently across scans until an explicit, separate instruction changes it. This contrasts with a standard (non-retentive) coil, whose output state is entirely re-determined every scan by its rung's current logic. Set/Reset instructions are one of the two principal mechanisms (the other being the seal-in circuit pattern) for implementing latching behavior in Ladder Diagram.

### The Set Instruction

**Symbol and Behavior**



```
—| |———————————(S)—
   Condition        Variable
```

- When `Condition` evaluates true, the instruction forces `Variable` to `TRUE` (sets it).
- Once set, `Variable` remains `TRUE` on every subsequent scan — including scans where `Condition` becomes `FALSE` — until a corresponding Reset instruction targeting the same variable executes.
- If `Condition` is false, the Set instruction has no effect on `Variable` in that scan (it does not force it false; it simply does nothing).

**Vendor-Specific Naming**

| Convention | Instruction Name |
| --- | --- |
| IEC 61131-3 generic | S coil (`—(S)—`) |
| Rockwell/Allen-Bradley (RSLogix/Studio 5000) | OTL — Output Latch |
| Siemens (TIA Portal, STEP 7) | S — Set coil |
| Generic/textbook | Latch |

### The Reset Instruction

**Symbol and Behavior**



```
—| |———————————(R)—
   Condition        Variable
```

- When `Condition` evaluates true, the instruction forces `Variable` to `FALSE` (resets/unlatches it).
- Once reset, `Variable` remains `FALSE` on every subsequent scan until a corresponding Set instruction targeting the same variable executes again.
- If `Condition` is false, the Reset instruction has no effect on `Variable` in that scan.

**Vendor-Specific Naming**

| Convention | Instruction Name |
| --- | --- |
| IEC 61131-3 generic | R coil (`—(R)—`) |
| Rockwell/Allen-Bradley | OTU — Output Unlatch |
| Siemens | R — Reset coil |
| Generic/textbook | Unlatch |

### Retentivity Across Power Cycles

**Key Points**

- Whether a Set/Reset variable retains its state through a PLC power cycle or a warm/cold restart depends on the variable's declared memory class, not on the Set/Reset instruction itself.
- If the underlying variable is declared as a retentive memory type (e.g., allocated in retentive/non-volatile memory, or explicitly marked `RETAIN` in IEC 61131-3-compliant declarations), its Set/Reset state survives a power loss or controlled restart.
- If the variable is declared as a standard, non-retentive memory type, it is typically reinitialized to its default value (usually `FALSE`, or a configured initial value) on a cold restart, even though the Set/Reset logic itself behaved retentively during continuous runtime. This distinction — instruction-level latching behavior during run-time versus variable-level retentivity across power cycles — is a frequent source of confusion, and the two are configured independently on most platforms. [Inference — verify variable retention configuration on the target platform, as defaults vary by vendor]

### Set/Reset Pair Conflict Resolution

A common and important edge case arises when both the Set and Reset instructions for the same variable could be triggered true in the same scan.

**Key Points**

- Because rungs execute top-to-bottom in program order, whichever instruction (Set or Reset) is scanned *later* in the program typically takes precedence and determines the variable's final state for that scan, when both conditions are simultaneously true.
- This scan-order dependency means that program placement of the Set and Reset rungs relative to one another is a meaningful design decision, not an arbitrary one. A common convention is to place the Reset rung after the Set rung when a "reset takes priority" behavior is desired (e.g., ensuring a fault/reset condition always wins over a start command), or vice versa if "set takes priority" is intended.
- Some platforms provide additional guarded instructions or documentation recommending explicit interlocking (e.g., ensuring Set and Reset conditions are logically mutually exclusive) to avoid relying on scan-order precedence altogether; this is generally the safer design practice. [Inference — best-practice recommendation, verify platform-specific behavior in vendor documentation]

### Comparison: Set/Reset vs. Seal-In Coil Pattern

| Aspect | Set/Reset Instructions | Seal-In (Non-Retentive Coil) Pattern |
| --- | --- | --- |
| Number of instructions | Two separate instructions (S and R), potentially on different rungs, anywhere in the program | Single coil, with feedback contact wired into its own rung |
| Readability | Set and Reset conditions can be physically separated in the program, which can obscure the full latching behavior when scanning the code | Both the "turn on" and "turn off" conditions are visible on a single rung |
| Conflict behavior | Governed by scan-order precedence between separate Set/Reset rungs | Governed entirely by the single rung's Boolean expression; no ambiguity since it's one Boolean equation evaluated per scan |
| Typical use case | Latching conditions triggered from multiple, possibly distant, locations in the program (e.g., a fault latch set by many different fault-detection rungs, reset by a single acknowledgment rung) | Simple, localized start/stop or enable/disable logic contained in one place |

**Key Points**

- Set/Reset instructions are particularly well suited to alarm and fault-latching schemes, where numerous independent fault conditions throughout a program may each need to set a common "Fault Active" bit, while a single, centralized acknowledgment/reset rung clears it.
- The seal-in coil pattern is generally preferred for simple, self-contained start/stop logic where all relevant conditions naturally belong on one rung.

### Practical Example: Fault Latch with Multiple Set Sources



```
Rung 1:  —| |—————————————————————(S)—
          OverTemp                     FaultLatched

Rung 2:  —| |—————————————————————(S)—
          OverPressure                 FaultLatched

Rung 3:  —| |——| |———————————————(R)—
          AckButton  NOT(OverTemp)     FaultLatched
                     AND NOT(OverPressure)
```

**Key Points**

- `FaultLatched` becomes and remains `TRUE` if either `OverTemp` or `OverPressure` occurs, even momentarily, because the Set instruction latches the bit.
- `FaultLatched` is only cleared when `AckButton` is pressed *and* both underlying fault conditions have already cleared — a common design pattern preventing an operator from acknowledging and clearing a fault indication while the actual fault condition is still physically present.
- This structure would be considerably harder to express clearly using a single non-retentive coil, since the "on" conditions originate from multiple independent rungs.

### Diagram: Set/Reset State Behavior Over Time

```mermaid
stateDiagram-v2
    [*] --> Reset_State: Initial / Power-up (if non-retentive var)
    Reset_State --> Set_State: Set condition TRUE
    Set_State --> Set_State: Set condition FALSE (holds latched)
    Set_State --> Reset_State: Reset condition TRUE
    Reset_State --> Reset_State: Reset condition FALSE (holds unlatched)
```

### Common Errors and Pitfalls

**Key Points**

- **Assuming automatic reset**: A frequent beginner error is expecting a Set-latched variable to clear itself once the original triggering condition goes away — by design, it will not, without an explicit Reset.
- **Missing or unreachable Reset condition**: A Set instruction with no corresponding Reset instruction anywhere in the program (or a Reset condition that can never become true) results in a variable that, once set, remains permanently latched, potentially requiring a program download or manual force to clear.
- **Duplicate Set/Reset targets in conflicting rungs without considering scan order**: Placing Set and Reset rungs for the same variable without deliberately considering their relative program order can result in intermittent, hard-to-diagnose behavior when both conditions can occasionally be true simultaneously.
- **Confusing instruction-level latching with variable-level retentivity**: Assuming a Set/Reset variable will automatically survive a power cycle, when the underlying variable has not been separately configured as retentive memory, can lead to unexpected state loss on restart. [Inference — configuration-dependent, verify on target platform]

**Next Steps**

- Seal-In (Latching) Circuits and Start/Stop Logic
- Edge-Triggered (One-Shot) Contacts and Coils
- Retentive Memory Configuration and RETAIN Variables
- Alarm and Fault Management Logic Patterns
- Timers (TON, TOF, TONR) in Ladder Logic
- Sequential Function Chart (SFC) as an Alternative to Latch-Based Sequencing