## On-Delay, Off-Delay, and Retentive Timers


### Overview

Timers are function block instructions used in ladder logic to introduce controlled time delays into a program's execution, enabling behaviors such as delayed starts, delayed shutdowns, minimum run times, pulse generation, and elapsed-time accumulation. IEC 61131-3 defines three standard timer function blocks — **TON** (Timer On-Delay), **TOF** (Timer Off-Delay), and **TONR/RTO** (Retentive Timer On-Delay, sometimes called TONR) — each with distinct behavior regarding how elapsed time accumulates and resets.

### Common Timer Structure

**Key Points**

- All standard IEC 61131-3 timers are implemented as function blocks with a common interface pattern: a Boolean input that enables/starts timing (commonly `IN`), a preset time duration input (`PT`, using the `TIME` data type, e.g., `T#5s`), a Boolean output indicating the timing condition has been met (`Q`), and an elapsed time output (`ET`) showing current accumulated time.
- Timer accuracy and resolution depend on the PLC's scan cycle time and the specific timer implementation; elapsed time is typically updated once per scan based on the actual time elapsed since the previous scan, meaning very short scan cycles or time-critical applications may require attention to scan time consistency for precise timing. [Inference — platform-dependent precision characteristics]
- Vendor-specific ladder implementations may expose timers as instruction blocks with slightly different pin naming (e.g., Rockwell's TON instruction uses `.EN`, `.TT`, `.DN`, `.ACC`, `.PRE` bits/values rather than IEC-standard `IN`, `Q`, `ET`, `PT`), but the underlying timing behavior described here is consistent across platforms for each timer category.

### Timer On-Delay (TON)

**Behavior**

- While the `IN` input is `TRUE`, the timer's elapsed time (`ET`) counts upward from zero, incrementing with real time.
- Once `ET` reaches the preset value (`PT`), the output `Q` becomes `TRUE` and remains `TRUE` for as long as `IN` remains `TRUE`.
- If `IN` becomes `FALSE` at any point — whether before or after `PT` is reached — `ET` immediately resets to zero and `Q` returns to `FALSE`.

**Timing Diagram**

```mermaid
sequenceDiagram
    participant IN
    participant ET
    participant Q
    Note over IN,Q: TON Behavior
    IN->>IN: TRUE at t=0
    ET->>ET: Ramps 0 to PT
    Note over Q: Q=TRUE only after ET reaches PT
    IN->>IN: FALSE (any time)
    ET->>ET: Resets to 0 immediately
    Q->>Q: Resets to FALSE immediately
```

**Typical Application**

Delaying an action after a condition becomes true — for example, delaying a conveyor's downstream motor start by 3 seconds after the upstream motor starts, to allow the upstream motor to reach running speed first.

**Example Ladder Usage**



```
—| |———[TON: IN=UpstreamRunning, PT=T#3s]———
 UpstreamRunning

—|TON.Q|———————————————————————(  )—
              DownstreamMotorEnable
```

`DownstreamMotorEnable := TRUE` once `UpstreamRunning` has been continuously `TRUE` for 3 seconds.

### Timer Off-Delay (TOF)

**Behavior**

- While the `IN` input is `TRUE`, the output `Q` is immediately `TRUE`, and `ET` remains at zero.
- When `IN` transitions from `TRUE` to `FALSE`, the timer begins counting `ET` upward from zero; `Q` remains `TRUE` throughout this delay period.
- Once `ET` reaches `PT`, `Q` becomes `FALSE`. If `IN` becomes `TRUE` again before `PT` is reached, `ET` resets to zero and `Q` remains `TRUE` continuously (the off-delay is effectively cancelled).

**Timing Diagram**

```mermaid
sequenceDiagram
    participant IN
    participant ET
    participant Q
    Note over IN,Q: TOF Behavior
    IN->>IN: TRUE
    Q->>Q: TRUE immediately
    IN->>IN: FALSE
    Note over Q: Q stays TRUE during delay
    ET->>ET: Counts 0 to PT
    Note over Q: Q goes FALSE only after ET reaches PT
```

**Typical Application**

Keeping an output active for a period after its triggering condition ends — for example, keeping a cooling fan running for 2 minutes after a motor is commanded to stop, to dissipate residual heat.

**Example Ladder Usage**



```
—| |———[TOF: IN=MotorRunCmd, PT=T#2m]———
 MotorRunCmd

—|TOF.Q|———————————————————————(  )—
              CoolingFanRun
```

`CoolingFanRun` remains `TRUE` for 2 minutes after `MotorRunCmd` becomes `FALSE`.

### Retentive Timer On-Delay (TONR / RTO)

**Behavior**

- Functions similarly to TON in that `ET` accumulates while `IN` is `TRUE` and `Q` becomes `TRUE` once `ET` reaches `PT`.
- The critical distinction: when `IN` becomes `FALSE`, `ET` **does not reset to zero** — it retains its current accumulated value. Timing resumes from that retained value the next time `IN` becomes `TRUE`.
- A separate, explicit **Reset** input or instruction is required to return `ET` to zero; this is typically a distinct function block input (`R` in some IEC representations) or an associated Reset (RES) instruction targeting the same timer instance.

**Timing Diagram**

```mermaid
sequenceDiagram
    participant IN
    participant ET
    participant Q
    Note over IN,Q: TONR/RTO Behavior
    IN->>IN: TRUE (t=0 to t=2s)
    ET->>ET: Accumulates to 2s
    IN->>IN: FALSE
    Note over ET: ET HOLDS at 2s (no reset)
    IN->>IN: TRUE again
    ET->>ET: Resumes counting from 2s
    Note over Q: Q=TRUE once ET reaches PT
    Note over ET: Explicit Reset instruction required to zero ET
```

**Typical Application**

Accumulating total run time across multiple, interrupted operating periods — for example, tracking cumulative pump run time toward a maintenance interval, where the pump cycles on and off intermittently throughout a shift but the accumulated on-time must persist across each off period.

**Example Ladder Usage**



```
—| |———[TONR: IN=PumpRunning, PT=T#500h]———
 PumpRunning

—|TONR.Q|——————————————————————(  )—
              MaintenanceDue

—| |———[RES: TONR instance]————
 MaintResetButton
```

`MaintenanceDue` becomes `TRUE` once the pump's cumulative running time reaches 500 hours, regardless of how many separate on/off cycles it took to accumulate that time; `MaintResetButton` explicitly zeroes the accumulator after service is performed.

### Comparative Summary

| Timer Type | ET Behavior on IN=FALSE | Q Behavior | Typical Use |
| --- | --- | --- | --- |
| TON | Resets to 0 | FALSE until ET reaches PT while IN is continuously TRUE | Delayed turn-on |
| TOF | Continues counting from 0 (starts on the FALSE transition) | TRUE immediately on IN=TRUE; stays TRUE during the off-delay period | Delayed turn-off |
| TONR / RTO | Holds/retains current value | Requires explicit reset to clear ET; Q reflects accumulated total against PT | Cumulative/interrupted time accumulation |

### Key Distinctions and Design Considerations

**Key Points**

- The single most important distinguishing factor among the three timer types is what happens to the elapsed time when the enabling input goes false: TON resets immediately, TOF begins its own delay countdown, and TONR retains its value indefinitely pending an explicit reset.
- Because TONR requires a separate Reset instruction, omitting it is a common design oversight — without a reachable reset path, the retentive timer's accumulated value will only ever increase (up to its data type's maximum) and never return to zero, which is problematic if the intended function is a discrete-cycle timer rather than a genuine cumulative counter.
- Multiple timers instances must each reference distinct memory for `ET`/`Q` (a distinct function block instance) — reusing the same timer instance across different rungs or conditions without understanding IEC 61131-3 function block instantiation semantics leads to conflicting or overwritten timing behavior, since each instance maintains its own internal state.
- Preset time (`PT`) is commonly hard-coded as a literal `TIME` value (e.g., `T#5s200ms`) but can also be sourced from a variable, allowing timer durations to be adjusted at runtime (e.g., via an HMI-writable recipe parameter) without a program change.

### Common Errors and Pitfalls

**Key Points**

- **Choosing TON where TOF was intended (or vice versa)**: Misapplying an on-delay timer to an off-delay requirement (or the reverse) produces logic that appears superficially similar but behaves incorrectly at the critical transition edge.
- **Forgetting to reset a retentive timer**: As above, a TONR/RTO without a reachable reset path will only accumulate time, which is correct for true cumulative applications but a bug if a resettable, cycle-based timer was actually intended.
- **Assuming timer resolution finer than the scan cycle allows**: Specifying a preset time shorter than or comparable to the PLC's scan cycle time can result in inconsistent or missed timing transitions; the timer's practical resolution is bounded by scan time. [Inference — general real-time systems principle, exact impact is platform-dependent]
- **Instance reuse across multiple, logically distinct rungs**: Referencing the same timer function block instance in more than one place in the program without understanding the shared-state implications leads to one usage's timing interfering with another's.

**Next Steps**

- Counters (CTU, CTD, CTUD) in Ladder Logic
- Edge-Triggered (One-Shot) Contacts and Coils
- Function Block Instantiation in IEC 61131-3
- Retentive Memory and RETAIN Variable Configuration
- Sequential Function Chart (SFC) Time-Based Transitions
- HMI-Driven Recipe Parameters for Timer Presets