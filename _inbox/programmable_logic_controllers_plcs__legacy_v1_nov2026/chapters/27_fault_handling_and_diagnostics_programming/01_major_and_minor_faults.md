## Major and Minor Faults


### Prerequisites

Fault classification builds on a handful of concepts. Each is defined here so the rest of the material can rely on it.

| Term | Definition |
| --- | --- |
| **Scan cycle** | The repeating PLC sequence: read inputs, execute program logic, write outputs, perform housekeeping and diagnostics. |
| **Task** | A schedulable unit of PLC program execution: cyclic, event-driven, or continuous. |
| **Controller modes** | The operating states of a PLC, typically Run, Program (or Stop), and sometimes Remote or Test variants. Outputs and logic execution differ in each. |
| **Fault** | A condition in which the controller, a program, a module, or a connected device does not behave as designed. |
| **Diagnostic** | Information that a controller or program records to describe a fault or abnormal condition (a code, a timestamp, a location). |
| **Watchdog** | A timer that raises a fault if a task or the controller does not complete its work within a configured time. |
| **I/O module** | A hardware unit that exchanges signals between the controller and field devices. |
| **Safe state** | A defined output condition (for example, all outputs off, or outputs held at specified values) that the process can tolerate when the controller cannot continue normally. |
| **Fault routine / organization block** | A user-written program unit that the controller runs when a specific fault occurs, so the program can respond instead of the controller simply stopping. |

If any of these terms is unfamiliar, review it first. Fault classification is a decision about how the controller should respond to an abnormal condition, and that decision depends on controller modes, tasks, and safe states.

### Concrete Starting Example

A packaging line controller runs a program that scales a measured weight. One scan, a recipe value used as a divisor is loaded as zero because an operator cleared a field.

Two different outcomes are possible, depending on how the platform and program classify and handle this condition:

- **Outcome A:** The controller treats the division by zero as a **non-fatal (minor) fault**. It records the event in a diagnostic area, sets a status bit, substitutes a defined result, and keeps running. The line continues, and a maintenance alarm appears on the HMI.
- **Outcome B:** The controller treats the same condition as a **fatal (major) fault**. It stops executing the program, drives outputs to their configured fault state, and shows a fault indicator. The line stops until someone clears the fault and restarts the controller.

Neither outcome is automatically right. Outcome A keeps production running but may hide a real problem. Outcome B protects the process but costs downtime. Fault classification is the mechanism that determines which outcome occurs, and fault programming is the practice of controlling it deliberately.

This is the central idea of the topic. **A fault is not just an error message. It is a classified event with a defined controller response, and the program should be designed around that response.**

### Terminology Across Platforms

The terms "major" and "minor" are used most explicitly by some vendors. Other vendors use different words for the same underlying idea.

| Concept | Common names |
| --- | --- |
| Fault that stops the controller or program execution | Major fault, fatal fault, critical error, CPU fault, STOP-causing error, unrecoverable fault |
| Fault that is recorded but does not stop execution | Minor fault, non-fatal fault, warning, recoverable fault, diagnostic event |

[Unverified] The exact names, numbering, fault codes, and which specific conditions fall into each class differ by vendor, product family, and firmware version. The tables below describe general patterns and should be checked against the documentation for the target controller.

**Key Points**

- "Major" and "minor" are best understood as **response categories**: does the controller stop, or does it continue?
- The same underlying condition (for example, an arithmetic overflow) may be classified differently on different platforms, or configurable on the same platform.
- A fault being "minor" does not mean it is unimportant. It means the controller does not stop by itself.

### Definitions

#### Major Fault

A **major fault** is a condition severe enough that the controller cannot safely or reliably continue normal execution. The typical default response is:

1. Program execution stops (the controller enters a faulted or stopped state).
2. Outputs move to their configured fault state (off, hold, or a specified value).
3. A fault code and description are recorded.
4. The controller usually requires an explicit clear and restart action, and the fault cause must be addressed first.

On platforms that support it, a **fault routine** (or equivalent error-handling block) can intercept some major faults, correct the condition, and let the controller resume, so that the fault does not become a full stop.

#### Minor Fault

A **minor fault** is an abnormal condition that the controller records but does not treat as a reason to stop. The typical response is:

1. Execution continues.
2. A status bit or diagnostic entry is set.
3. The program can inspect the status and respond.
4. Some minor-fault status information remains set until the program or user clears it.

**Key Points**

- A major fault removes the controller's ability to continue. A minor fault leaves that decision to the program.
- A minor fault that nobody monitors is a hidden defect. It is a diagnostic opportunity that is wasted.

### Classification Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" role="img">
<rect width="900" height="360" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Fault Classification and Typical Response (svg_diagram)</text>
<rect x="340" y="50" width="220" height="44" fill="#dddddd" stroke="#333333" stroke-width="2" />
<text x="450" y="77" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">Abnormal condition detected</text>
<line x1="450" y1="94" x2="450" y2="120" stroke="#333333" stroke-width="2" />
<line x1="200" y1="120" x2="700" y2="120" stroke="#333333" stroke-width="2" />
<line x1="200" y1="120" x2="200" y2="150" stroke="#333333" stroke-width="2" />
<line x1="700" y1="120" x2="700" y2="150" stroke="#333333" stroke-width="2" />
<rect x="60" y="150" width="280" height="44" fill="#e15759" />
<text x="200" y="177" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#ffffff">Major (fatal) fault</text>
<rect x="560" y="150" width="280" height="44" fill="#edc948" />
<text x="700" y="177" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Minor (non-fatal) fault</text>
<rect x="60" y="210" width="280" height="110" fill="#fdecec" stroke="#333333" />
<text x="200" y="236" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Execution stops</text>
<text x="200" y="260" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Outputs go to fault state</text>
<text x="200" y="284" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Fault code recorded</text>
<text x="200" y="308" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Clear and restart required</text>
<rect x="560" y="210" width="280" height="110" fill="#fdf8e0" stroke="#333333" />
<text x="700" y="236" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Execution continues</text>
<text x="700" y="260" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Status bit or event recorded</text>
<text x="700" y="284" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Program decides the response</text>
<text x="700" y="308" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">May be cleared by program</text>
<path d="M 340 172 L 560 172" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,4" fill="none" />
<text x="450" y="166" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">can be re-classified by handlers</text>
</svg>

### Typical Fault Sources

Faults arise from several distinct areas. Grouping them by source helps with diagnosis and with deciding how each should be handled.

| Source category | Examples | Commonly classified as |
| --- | --- | --- |
| **Program execution** | Array index out of range, division by zero, arithmetic overflow, invalid data conversion, stack overflow, jump to a missing label, recursion limit | Platform-dependent: some major, some minor |
| **Task and timing** | Task watchdog timeout, task overrun, missed periodic release | Often major (watchdog), sometimes minor (overlap counter) |
| **I/O and modules** | Module missing, module failure, wrong module in slot, I/O connection lost, field power loss, wire break | Often minor for a single module, major if configured as critical |
| **Communication** | Network connection lost, message timeout, remote device unreachable | Usually minor or event-based |
| **Memory and storage** | Memory error, corrupted program, invalid project, battery low, storage card error | Major for corruption, minor for battery warnings |
| **Hardware and power** | Power supply fault, temperature out of range, internal hardware failure | Major or minor depending on severity |
| **Configuration and mode** | Download in progress, invalid configuration, version mismatch | Major or stop-causing |
| **Application-defined** | Process limits exceeded, interlock violations, device failures detected by program logic | Defined by the programmer, not by the controller |

**Key Points**

- The first seven categories are detected by the **controller**. The last is detected by **your program**.
- A well-designed system treats both types in a uniform way, so that operators and maintenance see one coherent fault picture.

### Detailed Response Behavior

#### What Happens on a Major Fault

A typical sequence on a platform that follows the common pattern:

```mermaid
flowchart TD
    A["Fault condition detected"] --> B{"Fault routine or<br/>handler configured<br/>for this fault type?"}
    B -- "No" --> C["Controller enters faulted state"]
    C --> D["Program execution stops"]
    D --> E["Outputs move to configured fault state"]
    E --> F["Fault code and details stored"]
    F --> G["Fault indicator shown"]
    G --> H["Cause corrected, fault cleared,<br/>controller restarted"]
    B -- "Yes" --> I["Handler runs"]
    I --> J{"Handler corrected the<br/>condition and cleared fault?"}
    J -- "Yes" --> K["Execution resumes"]
    J -- "No" --> C
```

[Unverified] Whether a handler is available for a particular fault type, what the handler may do, and whether it can resume execution depends on the platform and the specific fault. Some faults are not recoverable by any user code.

#### What Happens on a Minor Fault

1. The controller sets a diagnostic indicator (a bit in a status structure, an entry in a diagnostic buffer, or an event in a log).
2. Execution continues without interruption.
3. The program may read the indicator and take action.
4. The indicator may latch until cleared, or may clear itself when the condition ends. This varies by fault type.

#### Output Behavior on Faults

A major fault leads to a configured **output fault state**. Typical options:

| Option | Meaning | Typical use |
| --- | --- | --- |
| **Outputs off (de-energize)** | All outputs go to zero or off | Most processes, where off is the safe state |
| **Hold last state** | Outputs keep their last value | Processes where abrupt shutdown is harmful, such as a mixer that should not stop mid-batch |
| **Predefined values** | Each output goes to a specified value | Valves that must move to a defined position |

[Inference] The best choice depends on the process hazard analysis. Hold-last-state can be dangerous if the process condition changes while the controller is not in control. Configuration options and defaults differ by platform and module type.

### Reading Fault Information

Platforms provide fault information in several forms. The names below are generic categories.

| Information source | Contents | Typical use in programs |
| --- | --- | --- |
| **Controller fault status** | Flags showing that a major or minor fault has occurred | Alarm and diagnostic displays |
| **Fault code and subcode** | Numeric identification of the fault type and detail | Lookup of descriptive text, fault routing |
| **Fault location** | Task, program, routine, or instruction where the fault occurred | Maintenance troubleshooting |
| **Timestamp** | When the fault occurred | Event ordering, post-event analysis |
| **Diagnostic buffer or log** | A history of faults and events | Root-cause analysis |
| **Module and connection status** | Health of each I/O module or communication connection | Fault isolation, redundancy decisions |
| **Task statistics** | Scan time, overrun count, watchdog state | Timing diagnostics |

**Key Points**

- Record the fault code, location, and timestamp as soon as a fault is detected. Many controllers overwrite this information when a new fault occurs.
- A diagnostic buffer has finite size, and older entries may be lost during a fault storm.

### Programming Fault Responses

#### Pattern 1: Monitoring Minor Fault Indicators

Minor faults are only useful if the program looks at them. A common pattern is a dedicated diagnostic routine that reads the controller's status and publishes cleaned-up alarms.

```iecst
// Diagnostic routine, run in a slow task (for example 100 ms)
// GetControllerStatus() is a placeholder for the platform's status access.

stStatus := GetControllerStatus();

// Latch the first occurrence so a brief fault is not missed
IF stStatus.bMinorFault THEN
    bMinorFaultLatched := TRUE;
    IF NOT bMinorFaultCaptured THEN
        udiMinorCode      := stStatus.udiFaultCode;
        sMinorLocation    := stStatus.sLocation;
        dtMinorTimestamp  := GetDateTime();       // placeholder
        bMinorFaultCaptured := TRUE;
    END_IF
END_IF

// Operator or maintenance reset
IF bFaultResetRequest THEN
    bMinorFaultLatched  := FALSE;
    bMinorFaultCaptured := FALSE;
    ClearMinorFaultStatus();                      // placeholder
    bFaultResetRequest  := FALSE;
END_IF
```

**Notes**

- The latch ensures a short-lived minor fault is not lost between HMI refreshes.
- Capturing the first fault preserves the original cause. Later faults are often consequences.
- `GetControllerStatus`, `GetDateTime`, and `ClearMinorFaultStatus` are placeholders for platform-specific functions or system tags.

#### Pattern 2: Fault Routine or Handler for Major Faults

On platforms that support user fault handlers, the handler is a program unit that the controller runs when a fault occurs. A well-structured handler:

1. Reads the fault code and location.
2. Decides whether the fault is recoverable.
3. Logs the details to persistent or visible storage.
4. Corrects the condition if appropriate (for example, resets a bad index to a safe value).
5. Clears the fault only for conditions known to be safe to clear.
6. Leaves unrecoverable faults to stop the controller.

```iecst
// Fault handler (pseudo-structure; actual syntax is platform-specific)
udiCode := GetFaultCode();           // placeholder
udiSub  := GetFaultSubCode();        // placeholder

CASE udiCode OF
    C_FAULT_ARRAY_INDEX:             // an indexing error, treated as recoverable here
        iFaultIdx := C_SAFE_INDEX;   // reset the offending index to a known safe value
        LogFault(udiCode, udiSub);
        udiRecoveredCount := udiRecoveredCount + 1;
        IF udiRecoveredCount <= C_MAX_RECOVERIES THEN
            ClearFault();            // placeholder: allow execution to resume
        END_IF

    C_FAULT_WATCHDOG:                // timing fault, not safely recoverable here
        LogFault(udiCode, udiSub);   // log only, and let the controller stop

    ELSE                             // unknown fault: do not clear
        LogFault(udiCode, udiSub);
END_CASE
```

**Notes**

- Include a **recovery counter** with a limit (`C_MAX_RECOVERIES`). A handler that clears the same fault every scan can hide a permanent defect while the process continues in an uncontrolled way.
- Do not clear a fault just to keep running unless the process hazard analysis supports it.
- [Unverified] The names `GetFaultCode`, `GetFaultSubCode`, and `ClearFault` are placeholders. The ability to resume after clearing, and which faults can be cleared, are platform-specific.

#### Pattern 3: Defensive Programming to Prevent Faults

The best fault handling is avoiding the fault. Typical preventive measures:

| Hazard | Preventive technique |
| --- | --- |
| Division by zero | Check the divisor before dividing, and use a defined fallback |
| Array index out of range | Clamp the index with `LIMIT` before use |
| Arithmetic overflow | Use a larger data type for intermediate results, or range-check inputs |
| Invalid conversions | Validate the value range before converting |
| Unbounded loops | Use constant loop limits or clamped counts |
| Uninitialized data | Initialize variables explicitly at declaration or on first scan |
| Bad parameters from HMI | Validate range and relationships when accepted |

**Example**

```iecst
// Guarded division
IF rDivisor <> 0.0 THEN
    rResult := rNumerator / rDivisor;
    bDivError := FALSE;
ELSE
    rResult := rLastGoodResult;      // defined fallback
    bDivError := TRUE;               // application-level diagnostic
END_IF

// Guarded array access
iIdx := LIMIT(0, iRequestedIdx, C_ARRAY_MAX);
rValue := aData[iIdx];
bIdxClamped := (iIdx <> iRequestedIdx);
```

**Key Points**

- A guard converts a potential platform fault into an **application-level diagnostic** that the program fully controls.
- Guarding costs a small amount of execution time. In fast tasks, include it in the time budget.
- Floating-point checks: comparing to exactly zero is acceptable for a divisor guard, but values very close to zero can still produce very large results. Where relevant, use a tolerance, for example `ABS(rDivisor) > C_MIN_DIVISOR`.

### I/O and Module Faults

I/O faults are among the most common faults in operating plants.

| Condition | Typical indication | Typical program response |
| --- | --- | --- |
| Module missing or failed | Module status bit, connection fault | Alarm, switch dependent logic to a safe mode |
| Field wiring fault (wire break, short) | Channel diagnostic, out-of-range value | Mark the signal as bad quality, use a fallback |
| Field power loss | Module or channel diagnostic | Alarm, hold or stop dependent equipment |
| Remote I/O connection lost | Connection status, communication timeout | Alarm, defined output state, re-establish when available |
| Wrong module or configuration mismatch | Configuration fault | Usually a stop or inhibit, depends on the platform |

#### Controlling Whether an I/O Fault Is Major

[Unverified] Many platforms let the engineer decide, per module or per connection, whether a loss of that module causes a major fault (stopping the controller) or is only reported as a diagnostic. A typical design guide:

| Module role | Typical choice |
| --- | --- |
| Critical to safe operation, and process cannot continue without it | Major fault on loss |
| Non-critical, with a defined degraded mode | Minor fault, with program handling |
| Optional equipment that may be disconnected | Minor fault or ignored, with an application status |

#### Signal Quality Pattern

Rather than reacting only to the module fault, carry a **quality flag** with each critical signal.

```iecst
// Per-signal handling
bQualityGood := bModuleOk AND NOT bWireBreak AND (rRaw >= C_RAW_MIN) AND (rRaw <= C_RAW_MAX);

IF bQualityGood THEN
    rProcessValue := rRaw * rGain + rOffset;
    udiBadCount   := 0;
ELSE
    udiBadCount := udiBadCount + 1;
    // use last good value for a short time, then force a safe condition
    IF udiBadCount > C_BAD_LIMIT THEN
        bSignalFault := TRUE;
    END_IF
END_IF
```

The pattern separates **detection** (quality evaluation) from **response** (hold, substitute, alarm), and gives a controlled transition to a fault condition.

### Task and Timing Faults

| Condition | Meaning | Common classification |
| --- | --- | --- |
| **Watchdog timeout** | A task ran longer than its configured limit | Usually major |
| **Task overrun / overlap** | A cyclic task was not finished when its next release came | Often a counter or minor indication, with configurable behavior |
| **Missed release** | A periodic task did not start on schedule | Platform-dependent |
| **Excessive jitter** | Start times varied more than allowed | Usually monitored by the program |

**Key Points**

- Watchdog values should be set relative to the measured worst-case execution time and the process deadline, as a last-resort safety net.
- Treat repeated overruns as a **design fault** and not an operational nuisance. They usually mean the time budget is wrong.
- A major fault from a watchdog is intentional, and prevents a runaway program from controlling outputs indefinitely.

### Fault Severity Policy

A consistent policy ties the platform's classification to the plant's needs. A simple, practical scheme is a layered severity model that sits above the controller's own major/minor division.

| Level | Name | Meaning | Typical response |
| --- | --- | --- | --- |
| 0 | Information | Normal event worth recording | Log only |
| 1 | Warning | Degraded condition, no immediate action needed | Alarm on HMI, notify maintenance |
| 2 | Minor fault | Function impaired but process can continue | Alarm, switch to degraded mode |
| 3 | Major process fault | Process must stop in a controlled manner | Controlled shutdown sequence |
| 4 | Critical / controller major fault | Controller cannot continue | Controller stops, outputs to fault state |

**Key Points**

- Levels 0 to 3 are decided by **your program**. Level 4 is decided by the **controller**.
- A good design uses levels 1 to 3 to avoid reaching level 4 whenever possible: detect and manage problems early, shut down in a controlled way instead of letting the controller stop abruptly.
- [Inference] This scheme is a design convention. It is not defined by IEC 61131-3, and each organization may use its own scale.

### Fault Latching, Reset, and Restart

#### Latching

Faults are usually **latched**: they stay active after the cause disappears until someone acknowledges and resets them. This ensures that transient problems are seen.

#### Reset Rules

1. **Reset only after the cause is gone.** If the condition is still active, a reset should not clear the fault (or the fault should immediately reassert).
2. **Require authorization for severe faults.** A reset for a major process fault typically needs an operator or maintenance action, not an automatic reset.
3. **Do not allow unlimited automatic reset.** If the program tries to restart automatically after a fault, bound the number of attempts in a time window.
4. **Record every reset** with the operator, time, and fault being cleared, where the platform allows.

```iecst
// Bounded automatic retry
IF bFaultActive AND bCauseCleared AND (udiRetries < C_MAX_RETRIES) THEN
    tRetryDelay(IN := TRUE, PT := T#5s);
    IF tRetryDelay.Q THEN
        bFaultActive := FALSE;
        udiRetries   := udiRetries + 1;
        tRetryDelay(IN := FALSE);
    END_IF
END_IF

// Retry counter decays after a long healthy period
tHealthy(IN := NOT bFaultActive, PT := T#10m);
IF tHealthy.Q THEN
    udiRetries := 0;
END_IF
```

#### Restart After a Major Fault

After a major fault, the controller needs a deliberate restart. A **restart checklist** should include:

1. Identify the fault code, location, and cause from the diagnostic information.
2. Correct the underlying problem (program, hardware, configuration, field device).
3. Verify that the process is in a state in which a restart is safe.
4. Clear the fault and return the controller to Run.
5. Confirm initialization behavior (first-scan logic, retained versus non-retained data).

**Key Points**

- Restart behavior (what data is retained, which outputs are set on the first scan) must be designed. A restart that leaves actuators in unexpected positions can be hazardous.
- [Unverified] Retentive memory behavior and first-scan flags differ by platform and configuration.

### Fault Logging and Diagnostics

A fault that is not recorded cannot be analyzed later. A minimal fault record contains:

| Field | Purpose |
| --- | --- |
| Timestamp | Ordering and correlation with process events |
| Fault code and subcode | Identification |
| Severity level | Priority and routing |
| Source (module, task, routine, device) | Location |
| Description or text ID | Operator information |
| Process context (mode, recipe, key values) | Root-cause analysis |
| Acknowledge and reset records | Accountability |

**First-out analysis:** when one fault triggers many others, the first one is usually the cause. Record the **first** fault separately from the flood of consequences.

```iecst
// First-out capture
IF bAnyFaultActive AND NOT bFirstOutLocked THEN
    udiFirstOutCode := udiCurrentFaultCode;
    dtFirstOutTime  := GetDateTime();       // placeholder
    bFirstOutLocked := TRUE;
END_IF

IF bFirstOutReset THEN
    bFirstOutLocked := FALSE;
END_IF
```

**Key Points**

- Use a **ring buffer** for a fault history, and count dropped entries if the buffer is full.
- Rate-limit logging of repeating faults, so a chattering condition does not flood the log and push out the original cause.
- Store critical diagnostics where they survive a controller stop or power cycle, if the platform supports that (retentive memory or storage).

### Comparison: Major vs. Minor Faults

| Aspect | Major fault | Minor fault |
| --- | --- | --- |
| Controller response | Stops execution (default) | Continues execution |
| Outputs | Go to configured fault state | Remain under program control |
| Detection by | Controller firmware | Controller firmware or program |
| Typical causes | Watchdog, memory corruption, severe program errors, critical module loss | Recoverable program conditions, non-critical module or communication issues, warnings |
| Recovery | Clear fault and restart (or handler resumes) | Program response, or automatic clearing |
| Risk if ignored | Downtime, possible process upset | Silent degradation, hidden defects |
| Program's role | Prepare handler, define safe state, enable post-mortem | Monitor, latch, alarm, and respond |

### Worked Example: Designing Fault Handling for a Filling Station

**Scenario:** a filling station has a weigh cell on a remote I/O module, a recipe table, and a 10 ms control task. The design requirements are:

1. A weigh cell failure must stop filling in a controlled way, not stop the controller.
2. A recipe index error must never stop the controller, and must raise a maintenance alarm.
3. A task watchdog timeout must stop the controller (default behavior is accepted).
4. All faults must be logged with a first-out record.

**Step 1: Classify each condition**

| Condition | Detected by | Class | Response |
| --- | --- | --- | --- |
| Weigh cell module lost | Module status | Minor (controller), Level 3 (application) | Controlled stop of the fill sequence, alarm |
| Weigh cell value out of range | Program quality check | Level 2 | Hold last good value for 500 ms, then controlled stop |
| Recipe index out of range | Program guard | Level 2 | Clamp index, use default recipe, alarm |
| Task watchdog timeout | Controller | Major | Controller stops, outputs to fault state |
| Remote I/O connection lost | Connection status | Minor (controller), Level 3 (application) | Controlled stop, alarm, wait for reconnection |

**Step 2: Set the controller configuration**

- The weigh cell module and the remote I/O connection are configured so that their loss does **not** cause a controller major fault. The program handles them.
- The task watchdog is left to cause a major fault.
- The output fault state is set to **outputs off**, since de-energized valves close (the safe state for this process).

**Step 3: Program the responses**

```iecst
// Quality evaluation
bWeighOk := bWeighModuleOk AND bRemoteIoConnected
            AND (rWeightRaw >= C_RAW_MIN) AND (rWeightRaw <= C_RAW_MAX);

// Short hold, then controlled stop
tBadHold(IN := NOT bWeighOk, PT := T#500ms);
IF bWeighOk THEN
    rWeight := rWeightRaw * rGain + rOffset;
END_IF
IF tBadHold.Q THEN
    bFaultWeigh := TRUE;                 // Level 3: triggers controlled shutdown
END_IF

// Guarded recipe index
iRecipeIdx := LIMIT(0, iRecipeReq, C_RECIPE_MAX);
IF iRecipeIdx <> iRecipeReq THEN
    iRecipeIdx   := C_DEFAULT_RECIPE;
    bAlarmRecipe := TRUE;                // Level 2: maintenance alarm
END_IF
```

**Step 4: Verify**

| Test | Expected result |
| --- | --- |
| Unplug the weigh cell module | Fill stops in a controlled way after 500 ms, controller stays in Run, alarm shows |
| Send an out-of-range recipe number | Default recipe used, maintenance alarm raised, controller stays in Run |
| Force a task overrun beyond the watchdog (on a test system) | Controller stops, outputs go off, fault code recorded |
| Restore the module and reset | Fault clears only after the module is healthy and an operator resets |

**Output**



```
Weigh cell loss:   controller Run, fill sequence stopped, alarm Level 3
Recipe index bad:  controller Run, default recipe, alarm Level 2
Watchdog timeout:  controller Major fault, outputs off, restart required
```

**Conclusion:** by moving detection and response for application-level conditions into the program, the design reserves controller major faults for genuinely unrecoverable conditions. The station fails in a controlled way for common field problems, and still stops hard if the controller itself cannot be trusted.

### Safety and Standards Considerations

- **Functional safety is separate.** Safety-rated functions (emergency stop, guard interlocks, safe speed monitoring) are handled by certified safety controllers or safety modules following standards such as IEC 61508, IEC 62061, and ISO 13849. Their fault handling follows the manufacturer's safety manual. A standard controller's major or minor fault classification does not provide safety integrity.
- **Safe state definition.** Define the safe state of every output, based on a hazard analysis. The output fault state configuration must match it.
- **Do not suppress faults to "keep running".** Clearing faults automatically in a handler can mask a developing hazard. Any automatic recovery should be justified in the design documentation.
- **Document the fault design.** Record which conditions are major, which are minor, what each response is, and why.

[Inference] Regulatory and customer requirements for fault handling vary by industry (for example, machinery, process, pharmaceutical, or building automation). Confirm them for the specific application.

### Common Pitfalls

| Pitfall | Why it hurts | Remedy |
| --- | --- | --- |
| Ignoring minor faults | Hidden defects grow until they become major | Monitor and alarm on minor fault indicators |
| Clearing every fault in a handler | Masks permanent defects, process runs uncontrolled | Clear only known-safe faults, with a bounded recovery count |
| Relying on the controller to catch program errors | A program error can stop the machine | Guard divisions, indices, and conversions in code |
| Leaving output fault state at default | The default may not match the process safe state | Set it explicitly per module, from the hazard analysis |
| Making every module loss a major fault | Nuisance stops for non-critical devices | Classify by role, with degraded modes where possible |
| Making no module loss a major fault | The controller runs blind on missing critical I/O | Make critical module loss visible and handled |
| Not capturing first-out | Root cause is buried among consequences | Latch the first fault separately |
| Overwriting fault information on each new fault | Original cause lost | Copy diagnostic data to the program's own log promptly |
| Unlimited automatic restart | Repeated stress on equipment, hidden defect | Bound retries, require authorization after the limit |
| Letting a diagnostic buffer overflow silently | Lost history | Rate-limit repeated entries and count drops |
| Confusing diagnostic with safety | False sense of integrity | Use certified safety hardware for safety functions |
| Not testing fault paths | Handlers fail when first needed | Simulate faults on a test system and verify the response |

### Fault Handling Design Checklist

| Question | Pass condition |
| --- | --- |
| Is every anticipated fault condition classified and documented? | Yes, with a defined response |
| Is the output fault state set for every module? | Yes, matching the safe state |
| Are critical and non-critical modules distinguished in configuration? | Yes |
| Are minor fault indicators read, latched, and alarmed? | Yes |
| Are divisors, indices, and conversions guarded? | Yes |
| Is there a first-out record? | Yes |
| Are fault handlers limited in what they clear, with a recovery counter? | Yes |
| Is automatic restart bounded and authorized? | Yes |
| Is the fault history stored with timestamps and context? | Yes |
| Has each fault response been tested by simulation? | Yes |
| Are safety functions separate from standard fault handling? | Yes |
| Does restart behavior (retained data, first scan) match the process needs? | Yes |

### Checkpoint: Verify Understanding

Answer these before moving on. Answers follow.

1. In general terms, what distinguishes a major fault from a minor fault?
2. A program divides by a recipe value that is occasionally zero. Name two ways the design can keep this from stopping the controller.
3. Why is it risky for a fault handler to clear a fault automatically every time it occurs?
4. A remote I/O module that feeds a non-critical indicator light is lost. Should this normally cause a controller major fault? Explain.
5. Why record the first fault separately from later faults?
6. Can a standard controller's major-fault behavior replace a safety controller for an emergency stop? Explain.

**Answers**

1. A major fault stops the controller (or program execution) and sends outputs to their configured fault state, usually needing a deliberate clear and restart. A minor fault is recorded but execution continues, leaving the response to the program.
2. Any two of: check the divisor before dividing and use a defined fallback, validate the recipe value when it is entered so zero is rejected, or provide a handler that substitutes a safe value (where the platform supports it).
3. It can mask a permanent defect, so the process keeps running without correct control. A recovery counter and a limit, and clearing only known-safe faults, reduce this risk.
4. No. Losing a non-critical module should normally be a minor fault or application alarm, since a controller stop would cause unnecessary downtime. The module role determines the classification.
5. One fault often triggers a chain of consequent faults. The first one is usually closest to the root cause, and later entries can overwrite or bury it.
6. No. Safety functions require certified safety hardware and logic that meet the applicable standards. A standard controller's fault classification does not provide a safety integrity level.

### Summary

**Key Points**

- **Major faults** stop the controller and send outputs to a configured fault state. **Minor faults** are recorded while execution continues and the program decides the response.
- Names, codes, and classification rules differ by platform, so confirm them in the target documentation.
- The best fault handling is **prevention**: guard divisions, indices, conversions, and loops so that platform faults become application-level diagnostics.
- Configure **module and connection behavior** deliberately: critical losses become visible and handled, and non-critical losses do not cause nuisance stops.
- Set the **output fault state** from the hazard analysis, not from the default.
- Use a **layered severity model** in the program so that most problems are managed before they become controller major faults.
- **Latch, log, and capture first-out** information with timestamps and context, and protect diagnostic history from being lost.
- Bound recovery and restart attempts, require authorization for severe faults, and design restart behavior explicitly.
- Test every fault path by simulation, and keep safety functions on certified safety hardware.

**Conclusion**

Major and minor faults are the controller's classification of how serious an abnormal condition is. A robust design does not leave this classification to chance: it prevents avoidable faults in code, decides which conditions should stop the controller and which should be handled by the program, defines safe output states, and records enough information to find root causes. The result is a system that fails in a controlled and diagnosable way.

**Related Topics**

- Fault routines and organization blocks for error handling
- Watchdog configuration and task timing faults
- I/O module diagnostics and connection monitoring
- Alarm management and alarm prioritization
- Diagnostic buffers, event logs, and first-out analysis
- Safe state definition and output fault-state configuration
- Retentive memory, first-scan logic, and restart behavior
- Controlled shutdown and degraded-mode sequences
- Signal quality, validation, and substitution strategies
- Functional safety architectures (IEC 61508, IEC 62061, ISO 13849)
- Fault injection and simulation for testing
- Remote diagnostics and condition monitoring