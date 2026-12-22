## Sequence Timeouts and Watchdogs


### Overview

A **sequence timeout** is a time limit placed on a step, state, or action within a PLC sequence. If the expected completion condition (a limit switch, a pressure reading, a "done" bit) has not occurred within the allowed time, the PLC treats the situation as a fault and responds in a defined way. A **watchdog** is a supervisory timer or monitoring mechanism that detects when something that should be happening (a program scan, a heartbeat signal, a communication update, a sequence advance) has stopped happening.

Both mechanisms solve the same underlying problem: **a PLC cannot wait forever for a physical event that may never occur.** Sensors fail, actuators jam, air pressure drops, communications are lost, and logic can lock up. Without timeouts and watchdogs, a sequence can stall silently in a state, leaving the machine idle with no diagnostic, or worse, leaving outputs energized in an unsafe or damaging condition.

Two related terms used throughout this topic:

- **State machine**: a control model in which a system is in exactly one state at a time and moves to another state only when a defined condition occurs. A sequential machine control program is commonly written this way.
- **Scan cycle**: the repeating PLC loop of reading inputs, executing the program, and writing outputs. Timers and watchdogs are evaluated in this context.

### Why Timeouts and Watchdogs Matter

| Failure Scenario | Without Supervision | With Supervision |
| --- | --- | --- |
| Cylinder never reaches extended limit switch | Sequence waits indefinitely; operator sees a "frozen" machine | Timeout raises an alarm naming the cylinder and the expected sensor |
| Conveyor motor trips but run feedback never arrives | Downstream steps never start | Timeout transitions the machine to Hold or Abort with a stop reason |
| PLC program enters an endless loop | Scan stops completing; outputs freeze in last state | Hardware watchdog faults the CPU and outputs go to a defined state |
| Network cable to remote I/O is unplugged | Stale data treated as valid | Communication watchdog detects missing heartbeat and forces a safe response |
| HMI or MES stops sending commands | Machine runs on outdated setpoints | Heartbeat watchdog triggers a controlled fallback |

### Categories of Supervision

Timeouts and watchdogs fall into several distinct categories. Choosing the right one for each situation is a core design skill.

| Category | What It Supervises | Typical Implemented By |
| --- | --- | --- |
| **Step (action) timeout** | One step or action in a sequence | TON timer per step, or per-actuator timer |
| **State timeout** | Time spent in a state in a state machine | Timer started on state entry |
| **Sequence (cycle) timeout** | Total time of an entire cycle | Timer running from cycle start to cycle end |
| **Process-value timeout** | Time for an analog value to reach a setpoint (temperature, pressure, level) | Timer plus comparison |
| **Scan-time (task) watchdog** | Maximum allowed program scan duration | CPU firmware, configurable |
| **Heartbeat watchdog** | Liveness of another device or program | Toggle bit plus timer |
| **Communication watchdog** | Valid data exchange over a network or fieldbus | Fieldbus/driver setting, or program logic |
| **Sequence-advance watchdog** | Progress of a step counter or sequence | Timer reset on each step change |
| **Safety watchdog** | Safety-related timing (for example, two-hand control sync time) | Safety-rated hardware or logic |

### Timer Fundamentals Used for Supervision

Supervision typically uses the IEC 61131-3 **TON** (on-delay timer) function block. A TON has an input `IN`, a preset time `PT`, an output `Q`, and an elapsed time `ET`.

- When `IN` becomes TRUE, `ET` starts counting from zero.
- When `ET` reaches `PT`, `Q` becomes TRUE.
- When `IN` becomes FALSE, `ET` resets to zero and `Q` becomes FALSE.

The timeout pattern is: **start the timer when the step is entered, and reset it when the step is left.** If the step's completion condition occurs first, the sequence advances and the timer resets. If the timer reaches `PT` first, a timeout fault is raised.

$$t_{timeout} = t_{nominal} \times k + t_{margin}$$

where $t_{nominal}$ is the normal expected duration of the action, $k$ is a multiplier covering normal variation (commonly between 1.5 and 3, [Inference: a rule of thumb, not a standard value]), and $t_{margin}$ is additional time for conditions such as cold-start or product variation.

### Step Timeout Pattern

```mermaid
flowchart TD
    A[Enter step: energize output, start TON] --> B{Completion condition true?}
    B -->|Yes, before PT| C[Reset timer, advance to next step]
    B -->|No| D{Timer Q true?}
    D -->|No| B
    D -->|Yes| E[Raise timeout alarm with step ID]
    E --> F[Execute fault response: Hold, Stop, or Abort]
```

**Example**

A pneumatic clamp must extend and reach its extended limit switch within 2 seconds nominal.



```
(* Structured Text, IEC 61131-3 *)
VAR
    iStep         : INT;
    tonClampExt   : TON;
    bClampExtCmd  : BOOL;
    bClampExtLS   : BOOL;     // Extended limit switch
    bTimeoutAlarm : BOOL;
    iAlarmStep    : INT;
END_VAR

CASE iStep OF

    10: // Extend clamp
        bClampExtCmd := TRUE;
        tonClampExt(IN := TRUE, PT := T#5s);   // 2.5 x nominal 2 s

        IF bClampExtLS THEN
            tonClampExt(IN := FALSE);          // Reset timer
            iStep := 20;
        ELSIF tonClampExt.Q THEN
            bTimeoutAlarm := TRUE;
            iAlarmStep    := 10;
            bClampExtCmd  := FALSE;            // Remove command
            iStep         := 900;              // Fault step
        END_IF

    20: // Next step ...

    900: // Fault handling
        // Wait for operator acknowledge before resuming

END_CASE
```

**Behavior notes:**

- The timer is invoked every scan while the step is active, and its `IN` is driven FALSE when the step is left. Some vendors' instruction sets require the timer instruction to be executed (or its input made FALSE) in a specific way to reset reliably. Verify reset behavior in the target platform's documentation.
- The preset (`T#5s`) should come from a configurable parameter in production code rather than a hard-coded literal.

### Generic Step Timeout Function Block

A reusable function block avoids duplicating timer logic in every step.

**Example**



```
FUNCTION_BLOCK FB_StepWatchdog
VAR_INPUT
    bStepActive : BOOL;        // TRUE while the supervised step is running
    bDone       : BOOL;        // TRUE when completion condition is satisfied
    tLimit      : TIME;        // Timeout preset
END_VAR
VAR_OUTPUT
    bTimeout    : BOOL;        // Latched until reset
    tElapsed    : TIME;        // For diagnostics / HMI
END_VAR
VAR_INPUT
    bReset      : BOOL;        // Alarm acknowledge
END_VAR
VAR
    tonWd       : TON;
END_VAR

tonWd(IN := bStepActive AND NOT bDone, PT := tLimit);
tElapsed := tonWd.ET;

IF tonWd.Q THEN
    bTimeout := TRUE;          // Latch the fault
END_IF

IF bReset THEN
    bTimeout := FALSE;
END_IF
END_FUNCTION_BLOCK
```

Latching the timeout output ensures the fault remains visible even after the timer resets, so the cause can be diagnosed.

### Timeout Response Strategies

Detecting a timeout is only half the task. The sequence must respond predictably. The correct response depends on the severity and nature of the failure.

| Response | Description | Appropriate When |
| --- | --- | --- |
| **Alarm only** | Log and display, no state change | Non-critical monitoring, advisory information |
| **Hold / Pause** | Pause the sequence, retain product and position, wait for operator | Recoverable fault where the sequence can resume from the same step |
| **Retry** | Repeat the action a limited number of times | Transient failures (for example, a gripper that occasionally misses a part) |
| **Fallback / Alternate path** | Switch to a degraded or alternative sequence | Redundant equipment available |
| **Controlled stop** | End the cycle in an orderly way, then stop | Fault that does not demand immediate shutdown |
| **Abort / Fault stop** | Immediately drive outputs to a safe state and latch a fault | Possible equipment damage or hazard |
| **Return to home** | Run a recovery sequence to a known start position | After clearing the fault, before restart |

#### Retry Logic

Retries must be bounded. An unbounded retry loop recreates the very stall that a timeout was meant to prevent.



```
VAR
    iRetryCount : INT;
    iMaxRetries : INT := 3;
END_VAR

// On timeout of the pick step
IF tonPick.Q THEN
    IF iRetryCount < iMaxRetries THEN
        iRetryCount := iRetryCount + 1;
        iStep := 10;                 // Re-enter pick step
    ELSE
        bPickFault := TRUE;          // Retries exhausted
        iRetryCount := 0;
        iStep := 900;
    END_IF
END_IF
```

**Key rule:** reset the retry counter when the step succeeds, so a later, unrelated failure starts with a full retry allowance.

### State-Machine Integration

In a state machine, the common pattern is a **state-entry timer** that is reset whenever the state changes.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Filling: Start
    Filling --> Draining: LevelHigh
    Filling --> Fault: Timeout
    Draining --> Idle: LevelLow
    Draining --> Fault: Timeout
    Fault --> Idle: AckAndReset
```

**Example**



```
VAR
    iState     : INT;
    iPrevState : INT;
    tonState   : TON;
    tStateLimit: TIME;
    bStateTimeout : BOOL;
END_VAR

// Detect state change and restart timer
IF iState <> iPrevState THEN
    tonState(IN := FALSE);            // Reset
    iPrevState := iState;
END_IF

// Per-state time limits (set when entering state)
CASE iState OF
    1: tStateLimit := T#30s;          // Filling
    2: tStateLimit := T#45s;          // Draining
    ELSE tStateLimit := T#0s;         // 0 = no supervision
END_CASE

tonState(IN := (tStateLimit > T#0s), PT := tStateLimit);
bStateTimeout := tonState.Q;
```

A subtle point: if the timer is only fed by a condition and not reset on state entry, a state that is re-entered quickly may inherit stale elapsed time. Always reset on entry.

#### Timeouts and PackML-Style Acting States

In machines that follow the PackML state model (a standardized set of machine states in which *acting states* such as Resetting, Starting, and Stopping finish automatically when a State Complete signal is raised), every acting state is a candidate for a timeout. If the logic that generates State Complete never fires because a mechanism does not reach its position, the machine hangs in that state. A watchdog on each acting state routes the timeout to Hold or Abort and records a stop reason.

### Sequential Function Chart (SFC) Timeouts

In an SFC, each step has an associated **step time** that most IEC 61131-3 implementations expose as `StepName.T` (elapsed time in the step). A timeout can be written as a parallel transition condition.



```
(* SFC transition conditions, conceptual *)
Step_Extend  --[ ExtendedLS ]-->        Step_Clamp
Step_Extend  --[ Step_Extend.T > T#5s ]--> Step_Fault
```

Both transitions leave the same step. The first transition to evaluate TRUE wins. If both become TRUE in the same scan, the outcome depends on transition priority rules in the SFC implementation, so assign explicit priorities where the platform supports them. The names and syntax for step-time access (`.T`, `.X`) vary across vendors' SFC implementations.

### Ladder Logic Timeout Pattern

In ladder diagram (LD), the same pattern uses a timer rung.



```
Rung 1 (Timer):
|--[ Step10_Active ]--[/ Clamp_Extended_LS ]------( TON Tmr_Clamp  PT:=5000 ms )--|

Rung 2 (Alarm latch):
|--[ Tmr_Clamp.DN ]-----------------------------( L Alarm_Clamp_Timeout )--|

Rung 3 (Reset):
|--[ Alarm_Ack_PB ]-----------------------------( U Alarm_Clamp_Timeout )--|
```

The timer runs only while the step is active and the completion contact (a normally closed instance of the limit switch) is not yet satisfied.

### Analog and Process Timeouts

Process variables such as temperature or pressure change gradually, so a simple "reached value" test needs a time limit and often a **rate-of-change** check.

**Example**



```
(* Heater must reach 80 C within 10 minutes *)
tonHeat(IN := bHeatStep AND (rTemp < 80.0), PT := T#10m);

IF tonHeat.Q THEN
    bHeatTimeout := TRUE;       // Heater failed, sensor failed, or load too large
END_IF
```

A more informative technique is a **no-progress timeout**: restart the timer each time the process value improves by a minimum amount, and fault only if progress stalls.



```
IF rTemp >= rLastProgressTemp + 0.5 THEN
    rLastProgressTemp := rTemp;
    tonNoProgress(IN := FALSE);      // Reset: progress is being made
END_IF
tonNoProgress(IN := bHeatStep AND (rTemp < 80.0), PT := T#2m);
```

This distinguishes a slow but working process from a stalled one.

### Scan-Time (Program) Watchdog

The **scan-time watchdog** is a hardware or firmware timer inside the PLC that measures how long each scan (or each task) takes. The CPU periodically resets (kicks) it as part of normal scan completion. If the program fails to complete within the configured limit, because of an endless loop, a runaway interrupt, or heavy processing, the watchdog expires and the CPU enters a fault state.

| Aspect | Typical Behavior |
| --- | --- |
| Configuration | Watchdog time set in CPU or task properties (milliseconds to seconds) |
| Expiry result | CPU major fault or stop; outputs go to configured fault state (hold last state, or off, per module settings) |
| Recovery | Usually requires clearing the fault and restarting the CPU; some platforms allow a fault routine to run |
| Setting guidance | Set above the worst-case scan time with margin, but low enough to detect real hangs |

$$t_{wd} \geq t_{scan,max} \times k_{wd}$$

where $t_{scan,max}$ is the longest observed or calculated scan time and $k_{wd}$ is a safety factor (commonly 2 or more, [Inference: a typical engineering guideline, not a mandated value]).

**Behavioral disclaimer:** The behavior of outputs after a watchdog fault (hold last state, go to zero, or go to a programmed value) depends on the PLC model and the output module's configuration. Confirm this in vendor documentation and test it during commissioning.

Practical considerations:

- **Avoid unbounded loops** (`WHILE`, `REPEAT`) in the PLC program. A loop whose exit depends on a field input can block the scan indefinitely.
- **Bound every loop** with a maximum iteration count.
- **Periodic tasks** have their own watchdogs, separate from the continuous task, on many platforms. A task that overruns its period may also raise an overlap fault.
- **Do not simply enlarge the watchdog** to make a fault disappear. Investigate the cause of long scans first.

### Heartbeat Watchdog

A **heartbeat** is a signal that one participant toggles or increments at a regular interval to prove it is alive. The monitoring side checks that the signal keeps changing.

```mermaid
sequenceDiagram
    participant S as Supervisor (HMI / MES / Other PLC)
    participant P as PLC
    loop Every 500 ms
        S->>P: Heartbeat bit toggles
        P->>P: Change detected, reset watchdog timer
    end
    Note over S,P: Supervisor fails, heartbeat stops
    P->>P: Watchdog timer reaches PT
    P->>P: Comms-loss fault, fallback response
```

**Example**



```
FUNCTION_BLOCK FB_HeartbeatMonitor
VAR_INPUT
    bHeartbeatIn : BOOL;        // Toggled by the remote party
    tTimeout     : TIME := T#3s;
END_VAR
VAR_OUTPUT
    bCommsOK     : BOOL;
    bCommsLost   : BOOL;
END_VAR
VAR
    bLast        : BOOL;
    tonLoss      : TON;
    bChanged     : BOOL;
END_VAR

bChanged := (bHeartbeatIn <> bLast);
bLast    := bHeartbeatIn;

// Timer runs only while NO change is seen; change resets it
tonLoss(IN := NOT bChanged, PT := tTimeout);

bCommsLost := tonLoss.Q;
bCommsOK   := NOT tonLoss.Q;
END_FUNCTION_BLOCK
```

**Important detail:** the timer input here is `NOT bChanged`, which is TRUE on most scans. Because `bChanged` is TRUE for only one scan per toggle, the timer is reset each time a toggle arrives and accumulates time between toggles. The timeout value must be comfortably larger than the heartbeat period plus network jitter.

#### Heartbeat Variations

| Variation | Description | Strength |
| --- | --- | --- |
| **Toggle bit** | Remote flips a BOOL every period | Simple; detects stopped sender |
| **Counter heartbeat** | Remote increments an integer | Detects a stuck counter and some frozen-update cases |
| **Echo (handshake) heartbeat** | Receiver writes the sender's value back; sender verifies | Verifies a full round trip in both directions |
| **Sequence number plus checksum** | Message carries counter and CRC | Detects stale, duplicated, or corrupted data |

A toggle bit that is produced by a **separate, free-running task or independent hardware** is more trustworthy than one produced inside the same logic that might be hung. If a heartbeat is generated by a code path that continues to run even when the monitored function has failed, it will report "healthy" falsely.

### Communication Watchdog

Industrial networks implement their own watchdogs, typically configured in the fieldbus or driver rather than written by hand.

| Network Type | Supervision Concept |
| --- | --- |
| PROFINET | Cyclic data exchange with a watchdog factor; loss of data frames for the configured number of cycles triggers a device or controller fault [Unverified: exact parameter naming varies by tool and version] |
| EtherNet/IP | Connection timeout derived from RPI (requested packet interval) multiplied by a timeout multiplier |
| Modbus TCP / RTU | Application-level; usually a response timeout and retry count in the master configuration |
| EtherCAT | Per-slave and process-data watchdogs; slave outputs go to a safe state when the watchdog expires |
| CANopen | Node guarding and heartbeat producer/consumer mechanisms |
| Drive fieldbus control words | Drive-side communication-loss timer that triggers a stop or fault if control words stop arriving |

Design points:

- **Every remote output device should have a defined fail-safe behavior** if it loses communication (go to zero, hold last value, or ramp to stop). This is configured in the device itself, because the PLC may be the thing that failed.
- **Distinguish "connection lost" from "data invalid."** A link may be alive but the producing application may be stale. Use status bits, sequence counters, or quality flags.
- **Set the timeout from the update rate.** A timeout of a small multiple of the update period avoids nuisance faults while still detecting loss promptly.

$$t_{comm\_timeout} = N \times t_{update}$$

where $N$ is the allowed number of missed updates and $t_{update}$ is the data exchange period.

### Sequence-Advance (Progress) Watchdog

A **progress watchdog** supervises the entire sequence rather than one step. It resets whenever the step number changes. If the step number stays unchanged for longer than a maximum time, the sequence is considered stalled.

**Example**



```
VAR
    iStep, iStepPrev : INT;
    tonProgress      : TON;
END_VAR

IF iStep <> iStepPrev THEN
    iStepPrev := iStep;
    tonProgress(IN := FALSE);        // Progress made, restart
END_IF

tonProgress(IN := (iStep <> 0) AND (iStep <> 900), PT := T#60s);

IF tonProgress.Q THEN
    bSeqStalled := TRUE;
END_IF
```

This is a useful **backstop** that catches steps whose individual timeouts were forgotten or misconfigured. It does not replace per-step timeouts, because a per-step timeout produces a far more specific diagnostic (which step, which sensor).

### Cycle-Time (Sequence Overall) Timeout

A **cycle-time watchdog** measures the total duration of a full machine cycle. Exceeding it may indicate gradual degradation (for example, a slowing actuator) even when no individual step times out.

```mermaid
flowchart LR
    A[Cycle start: start TON_Cycle] --> B[Steps 10..N execute]
    B --> C{Cycle complete?}
    C -->|Yes| D[Capture elapsed time, reset TON_Cycle]
    C -->|No, TON_Cycle.Q| E[Cycle overrun alarm]
    D --> F[Compare to expected cycle time]
    F --> G[Log trend for predictive maintenance]
```

Capturing the **elapsed time of each step** (not just alarming on overrun) enables trending. A gradually increasing extend time for one cylinder can indicate wear, leakage, or a restriction before it becomes a hard fault. This is a common basis for predictive maintenance analytics.

### Diagnostics: Making Timeouts Actionable

A timeout alarm is valuable only if it tells the operator what failed. Include:

| Diagnostic Item | Purpose |
| --- | --- |
| **Step or state identifier** | Where the sequence stalled |
| **Expected condition** | Which sensor or signal was awaited |
| **Elapsed time and limit** | How far over the limit it was |
| **Output states at time of fault** | Whether the command was actually energized |
| **Timestamp** | Correlation with other events |
| **Stop reason code** | Classification for downtime reporting |

**Example** of a diagnostic record structure:



```
TYPE ST_TimeoutRecord :
STRUCT
    iStepID      : INT;
    sDescription : STRING[80];   // "Clamp 1 extend: awaiting LS_Clamp1_Ext"
    tLimit       : TIME;
    tElapsed     : TIME;
    dtTimestamp  : DATE_AND_TIME;
    iReasonCode  : INT;
END_STRUCT
END_TYPE
```

An alarm message such as "Step 10 timeout: Clamp 1 did not reach extended position within 5 s (LS_Clamp1_Ext)" is far more useful than "Sequence fault."

#### Distinguishing Likely Root Causes

Part of good alarm design is guiding troubleshooting. For a cylinder timeout, the probable causes include:

| Observation | Likely Cause |
| --- | --- |
| Output energized, valve not shifting | Valve or coil failure, wiring fault |
| Valve shifts, cylinder moves slowly | Low air pressure, flow control set too tight, leak |
| Cylinder reaches end of travel but input is off | Limit switch misaligned or failed, wiring fault |
| Input is stuck ON before command | Sensor failed or shorted, so the step may complete instantly |

The last row highlights an important companion check: an **instant-completion check**. If a "done" signal is already TRUE before the action starts, that is also a fault. A **stuck-on sensor** can bypass timeouts entirely, because the step completes immediately and the actual motion never happens.

### Fault Recovery and Restart

After a timeout fault, the program must define how to get back to production.

1. **Latch the fault** so it cannot self-clear.
2. **Drive outputs to a safe condition** appropriate to the fault.
3. **Require operator acknowledgment** (and often a separate reset command).
4. **Verify the machine is in a known position** before restarting, using a recovery or homing sequence if needed.
5. **Clear timers and retry counters**, so the first scan after reset begins from a clean state.
6. **Restart from the correct step**, which may be the beginning of the cycle or the interrupted step, depending on process safety.

Resuming mid-sequence is acceptable only when the process state is fully known. Otherwise, a return-to-home and restart from the beginning is safer.

### Safety-Related Watchdogs

Timeouts and watchdogs in standard PLC logic are **not safety functions**. Standard-program watchdogs are not certified to protect people.

- Safety-relevant timing (for example, the permitted simultaneity window of a two-hand control, or the maximum discrepancy time between two redundant safety inputs) is implemented in **safety-rated relays, safety PLCs, or certified safety function blocks**, per standards such as ISO 13849-1 and IEC 62061.
- A standard PLC watchdog may *supplement* safety but should not be credited as a safety function in a risk assessment unless it is implemented and validated in safety-rated hardware and software.
- Safety systems also use **discrepancy timers** for dual-channel inputs: if the two channels disagree for longer than a set time, the system faults.

**Behavioral disclaimer:** Safety timing requirements are application- and risk-assessment-specific. Consult the applicable machine safety standards and a qualified safety engineer.

### Choosing Timeout Values

Poorly chosen limits cause either **nuisance faults** (too short) or **slow fault detection** (too long).

| Factor | Effect on Timeout Choice |
| --- | --- |
| Normal action duration | Establishes the baseline |
| Variation (temperature, supply pressure, load, product) | Increases the margin required |
| Cold start versus warmed-up | May need a longer first-cycle allowance |
| Consequence of a late fault detection | Shorter limit where damage can occur quickly |
| Operator tolerance for false alarms | Longer limit if nuisance trips are costly |
| Mechanical wear over time | Allow some margin, and trend actual times |

Practical approach:

1. **Measure** the actual step durations during commissioning across many cycles.
2. **Record** minimum, average, and maximum.
3. **Set** the limit above the observed maximum with margin.
4. **Expose** limits as adjustable parameters protected by access level.
5. **Review** them after the machine has run for a period in production.

$$t_{limit} = t_{max,observed} + k_{margin} \cdot \sigma$$

where $t_{max,observed}$ is the longest observed duration, $\sigma$ is the standard deviation of observed durations, and $k_{margin}$ is a chosen factor [Inference: this statistical formulation is a common engineering practice rather than a codified standard].

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Timer not reset on step entry | Stale elapsed time causes immediate false timeout | Reset timer on every state/step change |
| Timer not reset on step exit | Next entry starts with leftover time | Drive `IN` FALSE when step inactive |
| Timeout that merely sets a flag | Sequence still stalls; flag unnoticed | Tie the flag to a defined state transition |
| Unbounded retry | Endless loop of failed attempts | Cap retry count and escalate |
| Hard-coded time presets | Re-compiling needed to tune | Use parameters/recipe data |
| Timeout alarm without context | Slow troubleshooting | Include step ID, signal, and times |
| Watchdog fed by non-essential code | Watchdog never trips despite real failure | Feed it only from logic that reflects true health |
| Heartbeat sourced from the monitored logic itself | False "healthy" indication | Generate from independent source |
| Setting the scan watchdog too high | Hangs go undetected for long periods | Size it just above worst-case scan time |
| Ignoring stuck-on sensors | Steps complete instantly and skip motion | Add instant-completion and sequence-plausibility checks |
| Timer instructions skipped by program jumps | Timer state frozen or inconsistent | Avoid jumping over timer instructions (platform-dependent behavior) |
| Treating standard watchdogs as safety | Compliance and personnel risk | Use safety-rated components for safety functions |

### Testing and Commissioning

1. **Force the fault**: block each actuator or hold each sensor off, and confirm the timeout fires at the expected time.
2. **Measure the timeout time** against the configured preset.
3. **Verify the response**: confirm the correct state transition, outputs, and alarm text.
4. **Test acknowledge and reset**: confirm the fault latches, requires acknowledgment, and clears correctly.
5. **Test retries**: confirm the limit is honored and the counter resets on success.
6. **Disconnect communications**: unplug network cables or stop the remote partner and verify the heartbeat and fieldbus watchdogs.
7. **Check remote device fail-safe behavior** independently of the PLC.
8. **Test power-up and restart** after a fault to confirm no stale timer or latched bits cause wrong behavior.
9. **Exercise the scan watchdog** in a controlled test environment, [Inference: for example by deliberately extending scan time on a non-production system], and observe the output behavior.
10. **Test stuck-on sensors** by simulating a sensor already TRUE at step entry.

### Design Best Practices

- **Supervise every step that waits on a physical event.** If a step ends on a sensor, it needs a time limit.
- **Use layered supervision**: step timeouts for precision, a progress watchdog as backstop, a scan watchdog for program health, and communication watchdogs for networked devices.
- **Make timeout responses deterministic** and tied to the state machine, not merely to a visible alarm.
- **Standardize** with a reusable function block so behavior and diagnostics are consistent across the program.
- **Store limits as parameters** with sensible defaults and access control.
- **Log elapsed times** to support trending and predictive maintenance.
- **Document** each timeout's purpose, value, and response in the functional specification.
- **Treat a timeout as information**: use it to drive diagnostics and downtime classification, not only to stop the machine.

**Key Points**

- A **timeout** limits how long a sequence waits for an expected event; a **watchdog** detects that something that should be happening has stopped.
- Use the **start-on-entry, reset-on-exit** TON pattern, and ensure timers are reset on every step or state change.
- Detection must lead to a **defined response**: alarm, hold, bounded retry, controlled stop, or abort.
- Layer supervision: **step**, **sequence progress**, **cycle time**, **scan-time**, **heartbeat**, and **communication** watchdogs each cover different failure modes.
- **Retries must be bounded**, and counters must reset on success.
- Good alarms identify the **step, expected signal, elapsed time, and limit**.
- Watch for **stuck-on sensors** that complete steps instantly and bypass timeouts.
- Timeout values should be based on **measured data** and kept as adjustable parameters.
- Standard PLC watchdogs are **not safety functions**; safety timing belongs in safety-rated hardware and logic.
- Output behavior after watchdog expiry and exact timer reset semantics vary by PLC platform and should be verified in vendor documentation.

**Related Topics**

- PackML acting-state completion logic and stop-reason recording
- Alarm management (priorities, latching, acknowledgment, shelving)
- Fault handling and error recovery sequences
- Retry and fallback strategies in pick-and-place and handling sequences
- Heartbeat and handshake design between PLC, HMI, and MES
- Fieldbus diagnostics and fail-safe configuration (PROFINET, EtherNet/IP, EtherCAT)
- Scan-time analysis, task configuration, and cyclic versus event tasks
- Predictive maintenance using step-time trending
- Safety timing functions (discrepancy time, two-hand synchronization) in safety PLCs
- Sequential Function Chart (SFC) step-time variables and transition priorities
- Homing and recovery sequences after a fault