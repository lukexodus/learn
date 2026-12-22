## Batch Exceptions and Hold Logic


### Overview

A **batch exception** is any condition during batch execution that deviates from the planned, expected, or safe course of the recipe. Examples include an instrument failure, a material charge outside tolerance, a temperature excursion, an equipment fault, a lost utility, an operator-initiated stop, or a failed interlock check. **Hold logic** is the set of control strategies that detect these conditions, suspend or modify procedural execution in a controlled way, preserve the batch's state, and allow either a safe resumption or a deliberate termination.

In a PLC-based batch system, exception handling is implemented across several layers: field-level interlocks and safety systems, equipment-module and phase logic with a defined state model, and the batch server or MES that coordinates procedural flow, operator prompts, and records. A well-designed system handles exceptions deterministically, records them in the batch record, and never leaves the process in an undefined state.

This topic covers exception classification, the ISA-88 state model and its commands, phase-level hold implementation, safe-state design, restart strategies, handling at the unit-procedure and recipe levels, interaction with alarms and interlocks, operator interaction, records and deviations, failure handling, and validation.

### Foundational Concepts

#### Standards Refresher

- **ISA-88 (IEC 61512)** is the batch control standard. Its procedural model is Procedure, Unit Procedure, Operation, Phase. A **phase** is the lowest procedural element and is typically implemented in PLC code. ISA-88 Part 1 defines a **procedural state model** with states and commands, and **ISA-88 Part 2 / related guidance (and ISA-TR88.00.02, "Machine and Unit States")** describes a widely used state model for equipment. The PackML model (ISA-TR88.00.02) is a related machine-state model used mainly in packaging.
- **Exception handling** in ISA-88 is the set of recipe and equipment behaviors that respond to abnormal conditions. The standard allows exception handling to be built into recipe procedures, into equipment control, or both.
- **Interlocks** are logic that inhibits or forces actions based on process or equipment conditions. **Safety instrumented functions (SIF)**, governed by IEC 61511 / IEC 61508, are separate from batch exception handling and must not depend on it.

#### Key Terms

| Term | Meaning |
| --- | --- |
| Exception | An abnormal condition that requires a response beyond the normal procedural path |
| Hold | A command and state that suspends normal execution while keeping the batch alive and its state preserved |
| Held state | The state reached after hold actions complete and the equipment is in its defined hold condition |
| Restart | Resumption of a held phase or procedure, usually from a defined restart point |
| Stop | A controlled, orderly termination of normal execution; the phase moves to Stopped |
| Abort | An immediate, less orderly termination used for abnormal conditions; the phase moves to Aborted |
| Fail-safe state | A defined equipment condition that minimizes hazard or product loss when an exception occurs |
| Restart point | The position and parameters from which a phase or procedure resumes |
| Deviation | A documented departure from the approved recipe or procedure, typically requiring quality evaluation |
| Interlock | Logic that prevents an unsafe or incorrect action |
| Permissive | A condition that must be true before an action is allowed |
| Latch | A condition that remains active until explicitly reset |

**Key Points**

- A hold is not an alarm. An alarm informs people. A hold changes what the controller does. Many exceptions generate both.
- Safety functions must work independently of batch logic. A hold is a process-control response and must not replace a safety interlock.
- Every exception handling path must lead to a defined state: continuing, held, stopped, or aborted. No path may leave a phase indeterminate.

### Exception Classification

| Category | Examples | Typical Response |
| --- | --- | --- |
| Process deviation | Temperature, pressure, pH, or level outside limits; reaction not proceeding as expected | Hold, correct, resume, or abort |
| Material exception | Wrong or unreleased lot, expired lot, insufficient quantity, charge outside tolerance | Block start, hold, deviation, or override with authorization |
| Equipment fault | Pump trip, valve fails to reach position, agitator overload, scale fault | Fail to safe state, hold or abort, maintenance |
| Instrument fault | Bad quality signal, out-of-range reading, discrepancy between redundant sensors | Substitute, hold, or abort depending on criticality |
| Utility loss | Steam, cooling water, compressed air, power, nitrogen | Hold with safe state; restart after utility restored |
| Communication fault | Loss of link to batch server, scanner, or remote I/O | Degraded mode, hold, or fail closed |
| Operator action | Manual hold, stop, abort, parameter change, override | Controlled transition and logging |
| Sequence exception | Step timeout, unexpected state, missing confirmation | Hold with prompt |
| Quality exception | In-process test failure, sample result out of specification | Hold pending QA disposition |
| Safety event | SIS trip, emergency stop, gas detection | Safety system action; batch logic goes to aborted or held per design |
| Scheduling/resource exception | Equipment not available, cleaning status invalid, allocation conflict | Prevent start, delay, or reallocate |

#### Severity and Response Mapping

| Severity | Description | Typical Batch Response |
| --- | --- | --- |
| Informational | No process impact | Log only |
| Advisory | Potential concern, process continues | Alarm and log |
| Recoverable | Process can resume after correction | Hold, then restart |
| Product-impacting | Product may be compromised | Hold, QA disposition required |
| Process-critical | Further execution unsafe or pointless | Abort or controlled stop |
| Safety-critical | Hazard to people or environment | Safety system action, then batch abort or hold per design |

[Inference] The mapping of an exception to a response should be derived from a documented risk assessment (for example, HAZOP and process FMEA), because the correct response depends on the chemistry, equipment, and product risk of the specific process.

### The ISA-88 Procedural State Model

Phases, and commonly unit procedures and procedures, follow a state model with **acting states** (transitional states in which logic is running) and **waiting states** (stable states that persist until a command arrives).

| State | Type | Meaning |
| --- | --- | --- |
| Idle | Waiting | Ready to start |
| Running | Acting | Normal execution |
| Complete | Waiting | Finished normally |
| Pausing | Acting | Transitioning to Paused |
| Paused | Waiting | Suspended by an intentional pause |
| Holding | Acting | Executing hold logic |
| Held | Waiting | Hold logic complete; waiting for restart, stop, or abort |
| Restarting | Acting | Returning from Held to Running |
| Stopping | Acting | Executing stop logic |
| Stopped | Waiting | Stopped by command |
| Aborting | Acting | Executing abort logic |
| Aborted | Waiting | Aborted; requires reset before reuse |

Commands include Start, Pause, Resume, Hold, Restart, Stop, Abort, and Reset. The exact set of states, command names, and permitted transitions differs between standards, vendors, and sites. Verify against the batch platform documentation you use.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running : Start
    Running --> Complete : Normal end
    Running --> Pausing : Pause
    Pausing --> Paused : Pause logic done
    Paused --> Running : Resume
    Running --> Holding : Hold or exception
    Pausing --> Holding : Hold or exception
    Paused --> Holding : Hold
    Holding --> Held : Hold logic done
    Held --> Restarting : Restart
    Restarting --> Running : Restart logic done
    Restarting --> Holding : Exception during restart
    Running --> Stopping : Stop
    Holding --> Stopping : Stop
    Held --> Stopping : Stop
    Paused --> Stopping : Stop
    Stopping --> Stopped : Stop logic done
    Running --> Aborting : Abort
    Holding --> Aborting : Abort
    Held --> Aborting : Abort
    Paused --> Aborting : Abort
    Stopping --> Aborting : Abort
    Restarting --> Aborting : Abort
    Stopped --> Aborting : Abort
    Aborting --> Aborted : Abort logic done
    Complete --> Idle : Reset
    Stopped --> Idle : Reset
    Aborted --> Idle : Reset
```

**Key Points**

- **Abort has priority.** It can be commanded from almost any non-terminal state, because an abnormal condition may require immediate action even during a stop or hold.
- **Stop** is a normal-end command, orderly and often leaves the process in a safe, restartable-from-scratch condition. **Abort** is a forced termination, which may leave material in the vessel and require recovery procedures.
- **Hold** preserves the position within the phase so the batch can continue from where it left off or from a defined restart point.
- A phase should publish its state to the batch system, and the batch system should send commands. The phase decides how to execute them safely.
- Waiting states are stable. Acting states have a finite duration and end by a transition, so every acting state needs a **timeout or completion condition** to avoid being stuck.

### Exception Detection

#### Detection Mechanisms

| Mechanism | Description | Typical Use |
| --- | --- | --- |
| Limit check | Compare a measurement to high/low limits, with deadband and time delay | Temperature, pressure, level |
| Rate-of-change check | Detect excessive or insufficient slope | Heating rate, runaway detection |
| Deviation from setpoint | Compare PV to SP beyond tolerance for a time | Loop control failure, valve stuck |
| Step timeout | Phase or step takes longer than expected | Stuck valves, blocked lines |
| Feedback mismatch | Command and feedback disagree | Valve, pump, motor feedback |
| Quality and range check | Bad quality flag or out-of-range signal | Instrument failure, broken wire |
| Redundancy discrepancy | Compare redundant sensors (voting) | Critical measurements |
| Permissive loss | Required condition becomes false | Cooling water pressure, door closed |
| Communication watchdog | Heartbeat stops | Server link loss |
| Sequence integrity check | Unexpected state or out-of-order action | Recipe corruption, logic faults |
| Operator command | Manual hold, stop, abort | Operator judgment |

#### Debounce, Deadband, and Delay

Raw limit crossings can cause nuisance holds. Common conditioning techniques:

- **On-delay** before declaring an exception, so brief noise does not cause a hold.
- **Deadband (hysteresis)** on the return to normal so the condition does not chatter.
- **Rate limiting** or filtering of the measurement.

The deviation condition for a loop can be expressed as:

$$|PV - SP| > \text{Dev}_{\text{limit}} \quad \text{for} \quad t > t_{\text{delay}}$$

The delay and limit should be based on the process dynamics and the product risk. [Unverified] Typical delay values vary widely by process (seconds for fast pressure loops, minutes for large thermal systems), so they must be set from process knowledge.

### Hold Strategies

Exceptions can be handled at several levels. The choice affects how much of the batch is suspended and how disruptive the hold is.

| Strategy | Scope | Description | Typical Use |
| --- | --- | --- | --- |
| Local phase hold | One phase | The phase moves to Holding/Held; other phases may continue | An independent parallel phase (for example, agitation) failing |
| Unit-level hold | One unit procedure | All active phases in the unit hold | A unit-wide condition, such as a utility loss |
| Procedure-level hold | Entire batch | All units executing the batch hold | A batch-wide condition, such as a quality issue |
| Hold with auto-restart | Phase or unit | After the cause clears and conditions remain stable, the batch restarts automatically | Short, well-understood transients |
| Hold with manual restart | Phase or unit | Operator or supervisor must authorize restart | Most product- or safety-relevant exceptions |
| Hold with QA disposition | Batch | Quality must evaluate before restart | Out-of-specification in-process results |
| Controlled stop | Phase or unit | Orderly end of execution; restart from start | Non-recoverable but benign conditions |
| Abort | Phase, unit, or batch | Immediate termination and safe state | Severe exceptions |

**Key Points**

- Auto-restart reduces downtime but increases risk. [Inference] It is generally appropriate only for exceptions with a well-understood cause, minimal product impact, and verified recovery conditions. Otherwise manual restart with confirmation is safer.
- Parallel phases can interact. Holding one phase may require holding or modifying others to maintain a consistent process state, for example, holding a heating phase when agitation stops.
- Define explicitly which phases are **hold-propagating** (they cause others to hold) and which are **hold-receiving**.

### Safe State and Hold Actions

When a phase enters Holding, it executes a defined set of actions that move equipment to its **hold state**. The hold state differs by equipment and phase.

| Phase Type | Typical Hold Actions |
| --- | --- |
| Charge by weight | Close feed valve, stop feeder, latch the weight, keep the scale running |
| Heating | Reduce or close steam/heat, maintain agitation, keep monitoring temperature |
| Cooling | Maintain cooling or maintain current state depending on risk |
| Agitation | Often continue, to avoid settling or runaway, unless the cause is the agitator |
| Reaction with exotherm | Maintain cooling and agitation, stop feeds, consider quench logic if defined |
| Transfer | Stop pump, close valves in the correct sequence, preserve partial quantity |
| Pressurization | Isolate, hold pressure or vent per design |
| Drying or evaporation | Stop heat, maintain vacuum or release as defined |

The hold state is not always "everything off." Stopping an agitator in an exothermic reaction can be hazardous, and so holds must be **designed per phase and process**, informed by hazard analysis.

#### Hold Design Rules

1. **Define the hold state** for each phase type explicitly in the functional specification.
2. **Do not rely on operator timing.** Hold actions run automatically and in a defined order.
3. **Fail to a known state.** If the hold logic itself cannot complete (for example, a valve does not close), escalate to the next level (abort or safety function).
4. **Preserve context.** Latch actual quantities, elapsed times, loop outputs, and the step position needed for restart.
5. **Keep monitoring.** Critical monitoring (temperature, pressure, level) continues during Held and may itself trigger an escalation.
6. **Maintain permissives.** A held phase should not allow inadvertent restart while the cause persists.

### Implementing Phase Hold Logic in a PLC

The following IEC 61131-3 Structured Text example implements a phase state machine with Running, Holding, Held, Restarting, Stopping, Stopped, Aborting, and Aborted states, a latched exception mechanism, and context preservation. Data types, retentive declarations, timer syntax, and string handling vary by platform and version. Adapt the code to your controller's documentation.

**Example**

```iecst
TYPE E_PhaseState :
(
    IDLE       := 0,
    RUNNING    := 1,
    COMPLETE   := 2,
    HOLDING    := 3,
    HELD       := 4,
    RESTARTING := 5,
    STOPPING   := 6,
    STOPPED    := 7,
    ABORTING   := 8,
    ABORTED    := 9
);
END_TYPE

TYPE E_PhaseCmd :
(
    NONE    := 0,
    START   := 1,
    HOLD    := 2,
    RESTART := 3,
    STOP    := 4,
    ABORT   := 5,
    RESET   := 6
);
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_ChargePhase
VAR_INPUT
    Cmd            : E_PhaseCmd;      // From batch server or HMI; consumed on a rising change
    Target_kg      : REAL;
    SlowPoint_kg   : REAL;            // Switch to slow feed at or above this weight
    CutOff_kg      : REAL;            // Close feed at or above this weight
    ScaleNet_kg    : REAL;
    ScaleGoodQual  : BOOL;
    ScaleStable    : BOOL;
    FeedValveOpen_FB   : BOOL;        // Position feedback
    FeedValveClosed_FB : BOOL;
    ExcHighHigh    : BOOL;            // External exception inputs, for example high-high level
    StepTimeout_s  : TIME;
END_VAR
VAR_OUTPUT
    State          : E_PhaseState;
    FeedFast       : BOOL;
    FeedSlow       : BOOL;
    ExcActive      : BOOL;
    ExcCode        : INT;             // 0=None 1=ScaleBadQuality 2=ValveFeedbackFault 3=StepTimeout 4=ExternalHold
    Actual_kg      : REAL;            // Latched at completion
END_VAR
VAR RETAIN
    LatchedWeight_kg : REAL;          // Context preserved across hold and power cycles
    ElapsedRun       : TIME;
END_VAR
VAR
    prevCmd     : E_PhaseCmd;
    tStep       : TON;
    tValve      : TON;
    newCmd      : BOOL;
END_VAR

newCmd  := (Cmd <> prevCmd) AND (Cmd <> E_PhaseCmd.NONE);
prevCmd := Cmd;

// 1. Exception detection (only while a process-active state)
IF State = E_PhaseState.RUNNING THEN
    tStep(IN := TRUE, PT := StepTimeout_s);

    IF NOT ScaleGoodQual THEN
        ExcActive := TRUE; ExcCode := 1;
    END_IF;

    // Feedback mismatch: feed commanded but valve not open after 3 s
    tValve(IN := (FeedFast OR FeedSlow) AND NOT FeedValveOpen_FB, PT := T#3S);
    IF tValve.Q THEN
        ExcActive := TRUE; ExcCode := 2;
    END_IF;

    IF tStep.Q THEN
        ExcActive := TRUE; ExcCode := 3;
    END_IF;

    IF ExcHighHigh THEN
        ExcActive := TRUE; ExcCode := 4;
    END_IF;
ELSE
    tStep(IN := FALSE, PT := StepTimeout_s);
    tValve(IN := FALSE, PT := T#3S);
END_IF;

// 2. Abort has priority from any non-terminal state
IF newCmd AND Cmd = E_PhaseCmd.ABORT AND
   State <> E_PhaseState.ABORTED AND State <> E_PhaseState.IDLE THEN
    State := E_PhaseState.ABORTING;
END_IF;

// 3. State machine
CASE State OF

    E_PhaseState.IDLE:
        FeedFast := FALSE; FeedSlow := FALSE;
        IF newCmd AND Cmd = E_PhaseCmd.START THEN
            ExcActive := FALSE; ExcCode := 0;
            LatchedWeight_kg := 0.0;
            State := E_PhaseState.RUNNING;
        END_IF;

    E_PhaseState.RUNNING:
        IF ExcActive OR (newCmd AND Cmd = E_PhaseCmd.HOLD) THEN
            State := E_PhaseState.HOLDING;
        ELSIF newCmd AND Cmd = E_PhaseCmd.STOP THEN
            State := E_PhaseState.STOPPING;
        ELSE
            IF ScaleNet_kg < SlowPoint_kg THEN
                FeedFast := TRUE;  FeedSlow := FALSE;
            ELSIF ScaleNet_kg < CutOff_kg THEN
                FeedFast := FALSE; FeedSlow := TRUE;
            ELSE
                FeedFast := FALSE; FeedSlow := FALSE;
                IF ScaleStable AND FeedValveClosed_FB THEN
                    Actual_kg := ScaleNet_kg;               // Latch at stable completion
                    State := E_PhaseState.COMPLETE;
                END_IF;
            END_IF;
        END_IF;

    E_PhaseState.HOLDING:
        // Hold actions: close feed, latch weight, wait for valve closed feedback
        FeedFast := FALSE; FeedSlow := FALSE;
        LatchedWeight_kg := ScaleNet_kg;
        IF FeedValveClosed_FB THEN
            State := E_PhaseState.HELD;
        ELSIF newCmd AND Cmd = E_PhaseCmd.STOP THEN
            State := E_PhaseState.STOPPING;
        END_IF;
        // An escalation timer on the closing action is recommended; see Key Points.

    E_PhaseState.HELD:
        FeedFast := FALSE; FeedSlow := FALSE;
        IF newCmd AND Cmd = E_PhaseCmd.RESTART THEN
            // Restart permitted only when the cause is cleared
            IF NOT ExcHighHigh AND ScaleGoodQual THEN
                ExcActive := FALSE; ExcCode := 0;
                tStep(IN := FALSE, PT := StepTimeout_s);    // Reset the step timer per site policy
                State := E_PhaseState.RESTARTING;
            END_IF;
        ELSIF newCmd AND Cmd = E_PhaseCmd.STOP THEN
            State := E_PhaseState.STOPPING;
        END_IF;

    E_PhaseState.RESTARTING:
        // Re-verify that the scale reading is consistent with the latched context
        IF ABS(ScaleNet_kg - LatchedWeight_kg) <= 0.5 THEN   // Tolerance is site specific
            State := E_PhaseState.RUNNING;                   // Resumes from the current weight
        ELSE
            ExcActive := TRUE; ExcCode := 4;
            State := E_PhaseState.HOLDING;                   // Unexplained weight change
        END_IF;

    E_PhaseState.STOPPING:
        FeedFast := FALSE; FeedSlow := FALSE;
        IF FeedValveClosed_FB THEN
            State := E_PhaseState.STOPPED;
        END_IF;

    E_PhaseState.ABORTING:
        FeedFast := FALSE; FeedSlow := FALSE;
        LatchedWeight_kg := ScaleNet_kg;
        State := E_PhaseState.ABORTED;

    E_PhaseState.COMPLETE, E_PhaseState.STOPPED, E_PhaseState.ABORTED:
        FeedFast := FALSE; FeedSlow := FALSE;
        IF newCmd AND Cmd = E_PhaseCmd.RESET THEN
            State := E_PhaseState.IDLE;
        END_IF;

END_CASE;
```

**Key Points**

- Outputs are driven **by state**, so every state has defined output behavior. An undefined output in a state is a common cause of unsafe holds.
- `ExcActive` is **latched**. It does not clear when the cause disappears, so a transient cannot allow an unintended auto-restart. Clearing occurs only on an explicit restart or reset.
- **Restart verification** compares live data with the latched context. This detects the case where material was added or removed during the hold.
- Position **feedback** (`FeedValveClosed_FB`), not the command, confirms that the hold action completed. [Inference] A real implementation should add an **escalation timer** to the Holding and Stopping states so that failure to reach the safe condition raises a higher-severity alarm or an abort.
- Rising-change command detection (`newCmd`) prevents a command that stays asserted from being re-executed each scan.
- The exact timing of when a timer resets on a hold (restart from zero, or resume accumulated time) is a **site policy** that must be specified. Elapsed-time-dependent phases, such as a hold at temperature, usually need accumulated-time handling.

### Restart Strategies

When a held phase resumes, the system must decide where and how to continue. Restart behavior is phase-specific.

| Restart Type | Behavior | Typical Use |
| --- | --- | --- |
| Resume from current position | Continue from where it stopped, using the latched context | Charging by weight, timed holds with accumulated time |
| Restart from beginning of phase | Re-execute the phase, possibly with adjusted parameters | Idempotent phases, such as a mixing step |
| Restart from a defined step | Resume at a named restart point within the phase | Multi-step phases |
| Restart with adjusted targets | Modify target (for example, remaining quantity) | Partial charges |
| Skip and continue | Mark phase complete without finishing | Authorized, documented override only |
| Restart with recipe change | Adjust parameters under change control | Rare; requires authorization and audit |

#### Restart Parameter Calculation

For a partial charge, the remaining target after a hold:

$$m_{\text{remaining}} = m_{\text{target}} - m_{\text{charged}}$$

where $m_{\text{charged}}$ is the weight latched at hold or the re-measured vessel gain, whichever the site's restart rule specifies. For a timed hold, the remaining time is:

$$t_{\text{remaining}} = t_{\text{required}} - t_{\text{accumulated in spec}}$$

where $t_{\text{accumulated in spec}}$ counts only the time during which the process was within its specified limits. [Inference] Whether time spent out of specification counts toward the requirement depends on the process validation, so this rule must be taken from the approved process definition.

**Key Points**

- **Restart eligibility** should be explicit. A phase should declare which holds allow restart and which allow only stop or abort.
- Restarting after a long hold may require **re-verification** (material status, expiry, equipment clean status, calibration). Long holds can invalidate assumptions made at start.
- Document the **maximum hold time** for time- or temperature-sensitive products. Exceeding it should force a quality decision, not an automatic restart.

### Hierarchical Exception Handling

Exceptions can be handled at different levels of the procedural hierarchy.

| Level | Handler | Responsibility |
| --- | --- | --- |
| Control module / equipment module | PLC logic | Local faults, device-level interlocks, fail-safe positions |
| Phase | PLC phase logic | State transitions, hold actions, context latching |
| Operation / unit procedure | Batch server or PLC sequencer | Coordinating phases within a unit; parallel phase consistency |
| Procedure | Batch server | Cross-unit coordination, batch-level hold, operator prompts |
| Recipe-level exception branch | Recipe procedure | Defined alternative paths, such as a rework or correction sequence |

```mermaid
flowchart TD
    CM["Control Module: device fault, interlock"] --> EM["Equipment Module: fail-safe action"]
    EM --> PH["Phase: state change to Holding / Aborting"]
    PH --> UP["Unit Procedure: coordinate parallel phases"]
    UP --> PR["Procedure: batch-level hold, prompts"]
    PR --> OP["Operator / Supervisor decision"]
    PR --> QA["QA disposition (quality exceptions)"]
    OP -->|"Restart / Stop / Abort"| PR
    QA -->|"Release / Reject / Rework"| PR
```

#### Exception Handling Within Recipes

Recipes can include **exception procedures** that run when a defined condition occurs. Examples:

- A **correction branch** that adds a trim quantity of a material when an in-process test result is slightly out of range.
- A **rework branch** that sends the batch through an additional processing step.
- A **safe-shutdown procedure** that runs a defined sequence of phases to place the unit in a stable state.

Such branches must be approved as part of the master recipe, because they are planned alternative paths and are different from ad hoc operator intervention. [Unverified] Support for recipe-level exception branching differs between batch platforms, so verify with your product.

### Interaction with Alarms and Interlocks

| Layer | Purpose | Action | Independence |
| --- | --- | --- | --- |
| Alarm | Inform the operator | Annunciation and logging | Software |
| Process interlock | Prevent or force a process action | Inhibit or trip equipment | Control system |
| Batch hold | Suspend procedural execution | State transition | Batch/phase logic |
| Safety instrumented function | Prevent hazardous events | Move process to safe state | Independent of BPCS, per IEC 61511 |

**Key Points**

- A batch hold should be treated as part of the **basic process control system (BPCS)**. Safety-critical protection should be implemented in a separate, independent safety system.
- A trip or interlock may force a phase into Holding or Aborting. The batch layer should **learn about the cause** through a reason code, not only the resulting state.
- **Alarm flood** during a hold should be managed. Alarms that are expected consequences of the hold (for example, low flow after a pump stops intentionally) should be **suppressed or shelved by state** under a documented alarm philosophy. [Unverified] Alarm management practices should follow the site's alarm philosophy and applicable guidance such as ISA-18.2.
- **Interlock bypass** is a high-risk activity. Require authorization, a time limit, an audit entry, and a visible indication, and report all bypasses in the batch record.

### Operator Interaction and Authorization

| Action | Typical Control |
| --- | --- |
| Manual hold | Permitted to operators; reason code recommended |
| Restart | Permitted to operators or supervisors based on severity; may require a confirmation prompt |
| Stop | Permitted to operators |
| Abort | Typically restricted, with confirmation |
| Override of a failed check | Requires supervisor or QA authority and an electronic signature |
| Parameter change during hold | Requires authorization, reason, and audit entry |
| Skip phase | Highly restricted; documented reason and approval |
| Interlock bypass | Restricted, time-limited, audited |

**Operator Prompts**

A held batch usually presents the operator with a structured prompt:

1. The exception description and the time it occurred.
2. The current state and the held phase.
3. Relevant measurements and limits.
4. Allowed actions (Restart, Stop, Abort, Edit parameters).
5. A mandatory **reason code** and optional comment.
6. Signature requirements.

**Key Points**

- Reason codes should come from a **controlled list** so that data can be analyzed. Free-text-only reasons make trend analysis difficult.
- Restart should require that the **cause is cleared**. The system should check the condition rather than relying only on operator assertion where measurement is possible.
- Avoid **confirmation fatigue**. Prompts for trivial events encourage reflexive acknowledgment and reduce the value of confirmations that matter.

### Records, Deviations, and Quality Disposition

Every exception that affects the batch should appear in the batch record.

| Record Element | Content |
| --- | --- |
| Event time | UTC timestamp at the source, with sequence number |
| Exception identity | Code, description, source tag, phase, unit |
| Process snapshot | Values of relevant variables at the time of exception |
| State transitions | Running to Holding to Held to Restarting to Running, with times |
| Duration | Time in hold, and total hold time per phase |
| Operator actions | Commands, user, reason code, comment, signature |
| Overrides and bypasses | Identity, authorization, reason, duration |
| Quantities | Material charged before and after the hold, partial transfers |
| Disposition | Outcome (resume, correct, rework, reject), who approved, when |
| Deviation link | Reference to a quality deviation or CAPA record |

**Example**

```sql
CREATE TABLE batch_exception (
    exception_id   BIGSERIAL PRIMARY KEY,
    batch_id       VARCHAR(32)  NOT NULL,
    unit_id        VARCHAR(32)  NOT NULL,
    phase_name     VARCHAR(32),
    start_utc      TIMESTAMP    NOT NULL,
    end_utc        TIMESTAMP,
    exc_code       VARCHAR(16)  NOT NULL,
    severity       VARCHAR(16)  NOT NULL
                   CHECK (severity IN ('INFO','ADVISORY','RECOVERABLE','PRODUCT_IMPACT','CRITICAL','SAFETY')),
    description    VARCHAR(256),
    state_before   VARCHAR(16),
    state_after    VARCHAR(16),
    resolution     VARCHAR(16)
                   CHECK (resolution IN ('RESUMED','STOPPED','ABORTED','REWORK','OPEN')),
    resolved_by    VARCHAR(16),
    reason_code    VARCHAR(16),
    comment_text   VARCHAR(512),
    deviation_ref  VARCHAR(32),
    source_id      VARCHAR(32),
    source_seq     BIGINT,
    UNIQUE (source_id, source_seq)          -- Idempotent PLC re-delivery
);
```

Query to summarize hold time per phase for a batch:

```sql
SELECT phase_name,
       COUNT(*)                                        AS hold_count,
       SUM(EXTRACT(EPOCH FROM (end_utc - start_utc)))  AS total_hold_seconds
FROM batch_exception
WHERE batch_id = 'B-2026-0420'
  AND end_utc IS NOT NULL
GROUP BY phase_name
ORDER BY total_hold_seconds DESC;
```

**Output**

```text
==============================================================
 EXCEPTION LOG  -  Batch B-2026-0420
==============================================================
 # Time (UTC)  Phase        Code   Sev      Event
 1 06:21:08    CHARGE_SUGAR  E102   RECOV    Scale quality bad (3.2 s)
        State: RUNNING -> HOLDING -> HELD   Latched: 312.4 kg
        Restart 06:26:40 by jdoe  Reason: R05 Cable reseated
        Resumed from 312.4 kg; final 500.3 kg (tol +/-1.0%)  PASS
 2 07:10:44    HEAT         E207   PROD     Temp > 85.0 C for 20 s (max 86.2 C)
        State: RUNNING -> HOLDING -> HELD
        Disposition: QA review required   Dev: DEV-0402
        Restart 07:38:15 by asmith / QA: mlee (e-sig)
--------------------------------------------------------------
 Total hold time: CHARGE_SUGAR 332 s | HEAT 1651 s
 Open exceptions: 0     Overrides: 0     Bypasses: 0
==============================================================
```

**Key Points**

- Record the **cause** and the **response**, not only the state change. Reviewers need to know why the hold happened.
- Held-time totals matter for products with a hold-time limit, and they are useful for process capability and downtime analysis.
- Link exceptions to **deviation and CAPA** systems so recurring causes get corrective action.
- Raw exception data should not be edited. Corrections add new records with reasons.

### Handling Specific Exception Scenarios

#### Material Charge Exceptions

| Scenario | Handling |
| --- | --- |
| Wrong, unreleased, or expired lot scanned | Charge phase blocked before start; rejected scan logged |
| Charge overshoots tolerance | Phase holds or completes with FAIL flag; deviation prompt; possible trim or rework per recipe |
| Charge undershoots at cut-off | Auto-trim within allowed limits, else hold with prompt |
| Scale fault mid-charge | Hold; latch last stable weight; re-verify on restart |
| Supply exhausted | Hold; allow change of container or lot with re-verification; record lot change and quantities from each lot |
| Container change during charge | Record both lots and the quantity attributed to each to preserve genealogy |

#### Process Parameter Exceptions

| Scenario | Handling |
| --- | --- |
| Temperature high | Hold heating; maintain agitation and cooling; evaluate against allowed excursion and duration |
| Temperature low | Hold timer based on in-spec time; extend or fail depending on validated rules |
| Pressure high | Isolate feed and vent per design; escalate to safety system if limits reached |
| pH out of range | Hold; prompt for correction per approved recipe branch or QA decision |
| Level high-high | Stop all feeds; independent high-level safety device is expected to act regardless of batch logic |

#### Equipment and Utility Exceptions

| Scenario | Handling |
| --- | --- |
| Pump trip | Stop dependent transfers; hold; latch transferred quantity; maintenance request |
| Agitator failure | Hold phases dependent on mixing; consider product settling and exotherm risk |
| Valve fails to reach position | Hold; do not advance; require manual verification before restart |
| Loss of cooling | Stop heat and feeds; apply defined safe-state actions; possible abort |
| Loss of compressed air | Air-to-open and air-to-close valves go to their fail positions; hold and verify |
| Power loss and recovery | See power loss recovery section below |

#### Communication Exceptions

| Scenario | Handling |
| --- | --- |
| Loss of link to batch server | Phase continues only if designed to run autonomously; otherwise hold. Queue records locally |
| Scanner failure | Block lot-tracked charges; allow only supervised manual entry under override |
| Remote I/O loss | Affected inputs have bad quality; trigger instrument-fault handling |

### Power Loss and Controller Restart Recovery

A controller restart in the middle of a batch is a severe exception. Common design goals are that the batch is not lost, the state is not misinterpreted, and the process does not restart unattended.

1. **Retain** batch state, phase states, latched quantities, and queued records in retentive memory (retention capacity and behavior vary by controller).
2. On startup, detect that a restart occurred (for example, using a controller restart flag) and **log a restart event** with timestamp.
3. Force active phases into **Held** (or the site-defined restart state), not Running, regardless of their state before the power loss.
4. **Compare** retained context with live conditions (weights, temperatures, levels, valve positions) and flag inconsistencies.
5. Require **operator and, where needed, supervisor confirmation** before resuming.
6. Reconcile data with the server (resend unacknowledged records; check sequence numbers).

**Example**

```iecst
// Run in the first scan after a cold or warm restart (platform specific restart detection)
IF FirstScan OR RestartDetected THEN
    FOR i := 1 TO MAX_PHASES DO
        IF PhaseState[i] = E_PhaseState.RUNNING OR
           PhaseState[i] = E_PhaseState.RESTARTING THEN
            PhaseState[i]      := E_PhaseState.HELD;     // Never resume unattended
            PhaseExcCode[i]    := 90;                    // Controller restart
            PhaseExcActive[i]  := TRUE;
            LogEvent(PhaseId[i], 90, 'CONTROLLER_RESTART');
        ELSIF PhaseState[i] = E_PhaseState.HOLDING THEN
            PhaseState[i] := E_PhaseState.HELD;          // Outputs already de-energized
        END_IF;
    END_FOR;
END_IF;
```

[Unverified] Retention behavior, restart flags, and the state of outputs on restart vary by controller platform and configuration. Verify them in the platform documentation and test them on the actual system.

### Timing, Time Limits, and Hold-Time Management

Some products have a **maximum allowed hold time** between steps or a **maximum cumulative hold time** for a batch. The system should track these automatically.

| Item | Purpose |
| --- | --- |
| Per-hold time limit | Escalate (alarm, prompt, QA) if a hold exceeds the limit |
| Cumulative hold time | Track total held time across all holds in a batch |
| Step-to-step maximum | Limit the time between process steps (for example, between mixing and filling) |
| Time-in-spec accumulation | Count only time in valid range toward timed process requirements |

Cumulative hold time:

$$T_{\text{hold}} = \sum_{k=1}^{n} \left(t_{\text{end},k} - t_{\text{start},k}\right)$$

and an exception is escalated when $T_{\text{hold}} > T_{\text{limit}}$. The limit should come from stability or process validation data.

### Reliability and Failure Handling of the Hold Logic Itself

| Failure Scenario | Recommended Design |
| --- | --- |
| Hold action does not complete (valve does not close) | Escalation timer; alarm; transition to Aborting; independent protection if hazardous |
| Command lost or duplicated | Rising-change detection; command acknowledgment counter; idempotent handling |
| Batch server unavailable during a hold | Phase remains Held; local HMI path to restart under authority; queue records locally |
| Conflicting commands (Hold and Restart together) | Defined priority: Abort > Stop > Hold > Restart |
| Stuck in an acting state | Acting-state timeouts with escalation |
| State and output disagree | Outputs are derived from state each scan; diagnostics compare state with feedback |
| Unexpected state value (corrupted memory) | `ELSE` branch in the state machine forces Aborting and raises an alarm |
| Restart while the cause persists | Restart permissive checks the live condition |
| Nuisance holds from noise | On-delay, deadband, filtering, validated limits |
| Parallel phases drift out of sync | Unit-level coordination and hold propagation rules |

### Design Procedure

1. **Identify exceptions** per phase and unit using process hazard analysis, FMEA, and operating experience.
2. **Classify** each by severity and select the response (log, alarm, hold, stop, abort).
3. **Define the hold state** for every phase and equipment module.
4. **Define restart eligibility** and restart behavior per phase, including re-verification and time rules.
5. **Define authorization** for restart, override, and bypass.
6. **Specify records**: what is captured, with reason codes and signature requirements.
7. **Define interfaces** between PLC phases and the batch server (state, commands, reason codes, handshakes).
8. **Implement** using standardized, reusable phase and equipment-module templates.
9. **Test** normal paths, every exception path, concurrent exceptions, and recovery from power and network loss.
10. **Review** exception data after go-live to tune limits and delays and to reduce nuisance holds.

### Validation and Testing

| Test Case | Expected Result |
| --- | --- |
| Operator issues Hold in Running | Phase goes to Holding then Held; outputs go to the defined hold state |
| Exception while Running | Latched exception; Holding then Held; reason code visible to batch server |
| Cause clears while Held | Phase remains Held; exception stays latched until restart or reset |
| Restart with cause present | Restart refused with a visible reason |
| Restart with cause cleared | Restarting then Running; resumes from latched context |
| Valve fails to close during Holding | Escalation timer expires; alarm; abort per design |
| Abort commanded in Holding, Held, Stopping | Aborting then Aborted; safe state reached |
| Simultaneous Hold and Abort | Abort wins |
| Duplicate command delivery | Single transition; no repeated actions |
| Scale quality lost mid-charge | Hold; latched weight; correct remainder on restart |
| Weight changes during hold beyond tolerance | Restart detects mismatch and re-holds |
| Server link lost during hold | Local state preserved; records queued; none lost on reconnect |
| Power cycle in Running | Phase comes up Held; restart event logged; no unattended resumption |
| Power cycle in Holding | Phase comes up Held; outputs de-energized |
| Maximum hold time exceeded | Escalation and QA prompt generated |
| Operator override without authority | Denied and logged |
| Interlock bypass | Time-limited, visible, audited, reported in the batch record |
| Corrupted state value | Forced to Aborting; alarm raised |
| Parallel phase hold propagation | Dependent phases hold per the defined rules |
| Exception report for a test batch | All events, durations, reason codes, and signatures match expected data |

### Best Practices and Common Pitfalls

**Best Practices**

- Use a **standard state model** for all phases, and implement it with a reusable template so behavior is consistent and testable.
- Define the **hold state per phase** from the process hazard analysis, not from a generic "turn everything off" rule.
- **Latch exceptions** and require an explicit restart that re-checks live conditions.
- Drive outputs by **state**, and confirm actions with **feedback**, not commands.
- Give every acting state a **timeout and escalation path**.
- Keep safety functions **independent** of batch logic.
- Pass **reason codes** from the PLC to the batch server, not only the state.
- Treat **restart after long holds or power loss** as requiring re-verification and explicit authorization.
- Use **controlled reason-code lists** and require signatures for overrides.
- Make every PLC-to-server message **acknowledged and idempotent**.
- Review hold statistics regularly to remove nuisance triggers and to find process improvements.
- Test **failure modes** as deliberately as normal operation.

**Common Pitfalls**

- Using a hold where an independent safety interlock is required.
- Setting a hold state that is hazardous for the process (for example, stopping agitation in an exothermic reaction).
- Allowing an exception to clear automatically and restart unattended.
- Not latching quantities and context, so a restart repeats or loses a charge.
- Assuming a command means the action happened, instead of verifying with feedback.
- Leaving acting states without timeouts, so the batch stalls silently.
- Letting an alarm flood hide the root cause during a hold.
- Ignoring parallel-phase interactions during a hold.
- Treating Stop and Abort as interchangeable.
- Resuming after power loss directly into Running.
- Accepting free-text-only reasons, which defeats analysis.
- Applying the same on-delay to fast and slow measurements.
- Allowing unlimited bypass or override without time limits, authorization, or recording.
- Failing to report exceptions, overrides, and holds in the batch record.

**Conclusion**

Batch exception and hold logic is the part of a batch system that governs behavior when the process does not go as planned. A sound design classifies exceptions by severity, uses a well-defined phase state model with explicit hold, stop, and abort paths, defines a process-appropriate hold state for each phase, latches context so restart is accurate, and verifies conditions before resuming. It keeps safety functions independent, protects against failures in the hold logic itself, and records every exception with its cause, response, authorization, and disposition. Thorough testing of exception paths, concurrent faults, and power and network loss is what shows that the system behaves predictably when it matters most.

**Related Topics**

- ISA-88 Phase State Model and Phase Logic Design
- ISA-TR88.00.02 and PackML Machine States
- Equipment Modules and Control Modules Interlocks
- Alarm Management and ISA-18.2 Alarm Philosophy
- Safety Instrumented Systems and IEC 61511 Interaction with Batch Control
- Recipe-Level Exception Branches and Rework Procedures
- Batch Reports and Traceability
- Material and Ingredient Tracking
- Electronic Signatures, Overrides, and Audit Trails
- Deviation Management and CAPA
- Power Loss Recovery and Retentive Data Design
- Hold-Time Studies and Process Validation
- Process Hazard Analysis (HAZOP) and FMEA for Batch Processes
- Batch Server to PLC Handshake and OPC UA Interfaces