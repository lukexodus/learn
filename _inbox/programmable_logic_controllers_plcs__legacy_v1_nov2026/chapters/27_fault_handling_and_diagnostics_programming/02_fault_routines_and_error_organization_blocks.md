## Fault Routines and Error Organization Blocks


### Prerequisites

Fault routines and error organization blocks build on a handful of concepts. Each is defined here so the rest of the material can rely on it.

| Term | Definition |
| --- | --- |
| **Scan cycle** | The repeating PLC sequence: read inputs, execute program logic, write outputs, perform housekeeping and diagnostics. |
| **Task** | A schedulable unit of PLC program execution: cyclic, event-driven, or continuous. |
| **Controller modes** | The operating states of a PLC, typically Run and Stop (or Program). Logic execution and output behavior differ in each. |
| **Fault** | A condition in which the controller, a program, a module, or a connected device does not behave as designed. |
| **Major fault** | A fault severe enough that the controller's default response is to stop execution and send outputs to their configured fault state. |
| **Minor fault** | A fault that is recorded while execution continues. The program decides whether to respond. |
| **Fault code and subcode** | Numeric identifiers that describe the type and detail of a fault. |
| **Safe state** | A defined output condition that the process can tolerate when the controller cannot continue normally. |
| **Preemption** | A higher-priority program unit interrupting a lower-priority one, which resumes afterward. |
| **Organization block (OB)** | In some controller families, a program unit that the operating system calls in response to a defined event (cyclic execution, an interrupt, a startup, or an error). |
| **Handler** | A user-written program unit that the controller runs when a specific event or fault occurs. |

If any of these terms is unfamiliar, review it first. A fault routine is a handler for faults, and writing one is not meaningful without fault classification, controller modes, and safe states.

### Concrete Starting Example

A bottling line program reads a recipe index from an HMI and uses it to select a fill volume from an array. One shift, an operator types an index of 250 into a field, and the array has only 100 entries.

Two outcomes are possible, depending on whether the controller has a handler for this kind of fault.

- **Without a handler:** the controller detects an out-of-range array access, classifies it as a major fault, stops program execution, and drives outputs to their configured fault state. The whole line stops until someone identifies the fault, clears it, and restarts the controller.
- **With a handler:** the controller calls a user-written fault routine instead of stopping. The routine reads the fault code, sees an indexing error, resets the index to a safe default, logs the event, raises a maintenance alarm, and clears the fault. The line keeps running on the default recipe, and the operator sees a message.

Neither outcome is automatically correct. The handler keeps production running but could also hide a real defect if it is written carelessly. The default stop protects the process but costs downtime. A fault routine is the mechanism that puts this decision into the hands of the programmer.

This is the central idea of the topic. **A fault routine or error organization block is a user-written program unit that the controller calls when an error occurs, so that the response is designed instead of left to the default.** The rest of the material builds the vocabulary, structures, and cautions for doing this well.

### Terminology Across Platforms

The same underlying idea appears under different names and structures, depending on the vendor and the programming standard.

| Concept | Common names |
| --- | --- |
| Handler called for a fault | Fault routine, fault handler, error organization block, error OB, exception handler, diagnostic callback |
| Handler for a specific event class | Programming error OB, I/O access error OB, diagnostic interrupt OB, rack or station failure OB, time error OB |
| Container that holds the handler | Program fault routine, controller fault handler, system fault block, global error handler |
| Instruction-level error response | Error output, status output, ENO (enable out), error-handling instruction, try/catch construct in some runtimes |

[Unverified] The exact names, numbering, the list of events that have handlers, and whether a handler is optional or mandatory differ by vendor, product family, and firmware version. The material below describes common patterns and should be checked against the documentation for the target controller.

**Key Points**

- The IEC 61131-3 standard defines the languages and program organization units (programs, function blocks, functions). It does not define a universal error-handler mechanism. Handler structures are vendor-specific extensions.
- Some platforms attach handlers to **event types** (an OB for each class of error). Others attach them to **scopes** (a routine at the program level, and another at the controller level).
- Whatever the structure, the questions are the same: what triggers the handler, what information it can read, what it may change, and what happens when it finishes.

### Two Common Handler Models

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" role="img">
<rect width="900" height="420" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Two Common Fault Handler Models (svg_diagram)</text>
<rect x="40" y="50" width="390" height="340" fill="#f4f8fd" stroke="#333333" stroke-width="2" />
<text x="235" y="78" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Model A: Scoped fault routines</text>
<rect x="70" y="95" width="330" height="40" fill="#4e79a7" />
<text x="235" y="120" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#ffffff">Fault occurs in a routine of Program X</text>
<line x1="235" y1="135" x2="235" y2="160" stroke="#333333" stroke-width="2" />
<rect x="70" y="160" width="330" height="40" fill="#f28e2b" />
<text x="235" y="185" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">1. Program X fault routine (if present)</text>
<line x1="235" y1="200" x2="235" y2="225" stroke="#333333" stroke-width="2" />
<rect x="70" y="225" width="330" height="40" fill="#edc948" />
<text x="235" y="250" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">2. Controller fault handler (if present)</text>
<line x1="235" y1="265" x2="235" y2="290" stroke="#333333" stroke-width="2" />
<rect x="70" y="290" width="330" height="40" fill="#e15759" />
<text x="235" y="315" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#ffffff">3. Default response: controller stops</text>
<text x="235" y="360" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Handler runs, may clear fault and resume</text>
<rect x="470" y="50" width="390" height="340" fill="#f4faf4" stroke="#333333" stroke-width="2" />
<text x="665" y="78" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Model B: Event-typed error OBs</text>
<rect x="500" y="95" width="330" height="40" fill="#59a14f" />
<text x="665" y="120" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Operating system detects error event</text>
<line x1="665" y1="135" x2="665" y2="160" stroke="#333333" stroke-width="2" />
<rect x="500" y="160" width="330" height="40" fill="#76b7b2" />
<text x="665" y="185" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Event class selects the matching error OB</text>
<line x1="665" y1="200" x2="665" y2="225" stroke="#333333" stroke-width="2" />
<rect x="500" y="225" width="330" height="40" fill="#f28e2b" />
<text x="665" y="250" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">OB present: runs, then returns</text>
<line x1="665" y1="265" x2="665" y2="290" stroke="#333333" stroke-width="2" />
<rect x="500" y="290" width="330" height="40" fill="#e15759" />
<text x="665" y="315" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#ffffff">OB absent: default response (often stop)</text>
<text x="665" y="360" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Presence of the OB changes the default reaction</text>
</svg>

#### Model A: Scoped Fault Routines

A fault is routed first to the narrowest handler, such as one belonging to the program or task in which the fault occurred, then to a wider handler, such as a controller-level one, and finally to the default response. This resembles exception handling in general-purpose languages, in which the nearest handler is tried first.

#### Model B: Event-Typed Error Organization Blocks

The controller defines a set of error event classes, and each class has its own organization block number or slot. If the program contains a block for that event class, the operating system calls it. If the block is absent, the platform applies a default response for that class, which for some classes is to stop the controller and for others is to continue.

**Key Points**

- In Model B, **adding an empty error OB can change the controller's behavior** from stopping to continuing, since its mere presence tells the platform that the error is handled. [Unverified] This behavior is platform-specific, so confirm it in the product documentation before relying on it. An empty handler that silently swallows errors is dangerous.
- In Model A, a handler that does not clear the fault normally leaves the default stop in effect.

### What a Handler Receives

A handler is only useful if it can learn what happened. Most platforms provide information through one of three channels.

| Channel | Description | Typical content |
| --- | --- | --- |
| **Start information** | Values passed to the handler when it begins (for example, fixed local variables of the OB) | Event class, fault code, priority, address of the failing module, program location, timestamp |
| **System status structure** | A controller-wide object the program can read | Current major and minor fault flags, fault code, subcode, fault location |
| **Instruction or function call** | A call to read or write fault data | Get-fault-information and clear-fault instructions |

#### Typical Information Fields

| Field | Purpose |
| --- | --- |
| Fault type or class | Routes the response (programming error, I/O error, timing error, and so on) |
| Fault code and subcode | Identifies the specific condition |
| Location | Task, program, routine, rung, instruction, or module address where it occurred |
| Timestamp | Orders events and supports root-cause analysis |
| Fault state or direction | Whether the fault is arriving or departing (incoming or outgoing event) |
| Additional data | Failing operand, index value, or channel number, where available |

**Key Points**

- **Capture the information immediately.** Many platforms overwrite the fault information when the next fault occurs.
- Treat the data as read-only unless the platform explicitly provides a way to modify it.
- [Unverified] Which fields are available differs by fault type and platform. Do not assume that every field is populated for every fault.

### What a Handler May Do

The handler's power depends on the platform. Typical capabilities, from least to most intrusive:

| Capability | Description | Risk level |
| --- | --- | --- |
| **Observe and log** | Read fault data and record it | Low |
| **Raise alarms and set flags** | Publish an application-level diagnostic | Low |
| **Substitute a value** | Replace a bad operand, index, or result with a defined safe value | Medium |
| **Trigger a controlled shutdown** | Set a program flag that starts a shutdown sequence | Medium |
| **Clear the fault and resume** | Tell the controller the fault is handled and execution may continue | High |
| **Change the controller mode** | Request a stop or a restart | High |

**Key Points**

- A handler that only observes and logs leaves the default response in place, which is the safest starting design.
- Clearing a fault says "this is handled and it is safe to continue." That is a safety-relevant decision, and it needs justification.
- [Inference] A handler should do as little as it needs to do. Each additional action is another place for a mistake to hide.

### Execution Context of a Handler

A handler runs in an unusual situation: the program has already failed at a point that is not normal. Several design constraints follow.

1. **Short and bounded.** A handler runs while the controller is in an abnormal state. It must not contain unbounded loops or long operations. A slow handler can itself trigger a watchdog fault.
2. **No blocking.** It must not wait for communications, locks, or operator input.
3. **Limited instructions.** [Unverified] Some platforms restrict which instructions are allowed in a handler (for example, no communication instructions).
4. **Priority.** Error OBs on some platforms run at a defined priority that can preempt the cyclic program. The handler's execution time is charged to everything it preempts.
5. **Reentrancy.** A second fault can occur while a handler is running. Platforms differ in whether the handler is interrupted, queued, or the second fault escalates to a stop.
6. **Data consistency.** The program may have been interrupted in the middle of a multi-step update. Data that the faulted routine was changing may be inconsistent when the handler runs.

**Key Points**

- Design the handler as if it will run on the worst possible day: while the process is under stress, other faults are arriving, and data is half-updated.
- Keep the handler **independent**. If it depends on data or function blocks that may themselves be corrupted, it can fail at the moment it is needed.

### Handler Behavior Flow

```mermaid
flowchart TD
    A["Fault detected by controller"] --> B{"Handler available<br/>for this fault?"}
    B -- "No" --> C["Default response<br/>(typically stop, outputs to fault state)"]
    B -- "Yes" --> D["Handler starts"]
    D --> E["Capture fault code, subcode,<br/>location, timestamp"]
    E --> F["Classify: recoverable or not?"]
    F -- "Not recoverable" --> G["Log, raise alarm,<br/>do NOT clear"]
    G --> C
    F -- "Recoverable" --> H{"Recovery count within limit?"}
    H -- "No" --> G
    H -- "Yes" --> I["Apply safe substitute or correction"]
    I --> J["Log, increment recovery counter,<br/>raise application alarm"]
    J --> K["Clear fault (if platform allows)"]
    K --> L["Execution resumes"]
```

### Designing a Handler: Step by Step

#### Step 1: Decide Which Faults to Handle

Start from the list of faults that are plausible for the application and decide, for each, what the response should be.

| Question | Guidance |
| --- | --- |
| Can the program prevent this fault by checking inputs first? | If yes, prevent it in code. A guard is simpler and more predictable than a handler. |
| Is it safe to continue after this fault? | If not, do not clear it. Log and let the controller stop, or run a controlled shutdown. |
| Is the cause temporary or permanent? | Temporary causes may allow limited retries. Permanent causes should escalate. |
| Is the fault covered by a hazard analysis? | If the fault can affect safety, the response must follow the safety design, and this handler is not a safety function. |

**Key Points**

- A handler is the **last line of defense**, not the first. Defensive programming that prevents the fault is preferable wherever it is possible.
- Handle only faults you understand. Leave unknown faults to the default response.

#### Step 2: Capture Information First

The first action in any handler should be to copy the fault information into program-owned variables.

```iecst
// Fault handler (pseudo-structure; names are placeholders for platform functions)
VAR
    udiCode     : UDINT;
    udiSub      : UDINT;
    sLocation   : STRING[80];
    dtWhen      : DATE_AND_TIME;
END_VAR

udiCode   := GetFaultCode();         // placeholder
udiSub    := GetFaultSubCode();      // placeholder
sLocation := GetFaultLocation();     // placeholder
dtWhen    := GetDateTime();          // placeholder

// First-out capture: keep the earliest fault separate from later consequences
IF NOT bFirstOutLocked THEN
    udiFirstOutCode := udiCode;
    udiFirstOutSub  := udiSub;
    sFirstOutLoc    := sLocation;
    dtFirstOutTime  := dtWhen;
    bFirstOutLocked := TRUE;
END_IF
```

#### Step 3: Classify and Route

Use the fault code to decide what to do. A `CASE` statement over the code is typical.

```iecst
CASE udiCode OF
    C_FLT_ARRAY_INDEX, C_FLT_DIV_ZERO:
        // Programming errors with a safe correction available
        eAction := E_ACTION_RECOVER;

    C_FLT_IO_MODULE_LOST:
        // Hardware condition: let the application respond, do not mask
        eAction := E_ACTION_ALARM_ONLY;

    C_FLT_WATCHDOG:
        // Timing fault: never clear
        eAction := E_ACTION_STOP;

    ELSE
        // Unknown fault: log and leave to the default response
        eAction := E_ACTION_STOP;
END_CASE
```

**Notes**

- `C_FLT_*` names are constants that the project defines to match the platform's fault code values.
- The `ELSE` branch matters. **Unknown means do not clear.**

#### Step 4: Apply the Response

```iecst
CASE eAction OF
    E_ACTION_RECOVER:
        IF udiRecoveredCount < C_MAX_RECOVERIES THEN
            // Correct the condition (example: reset an offending index)
            iRecipeIdx        := C_DEFAULT_RECIPE;
            udiRecoveredCount := udiRecoveredCount + 1;
            bAlarmRecoverable := TRUE;         // application-level alarm
            ClearFault();                      // placeholder
        ELSE
            bAlarmEscalated := TRUE;           // too many recoveries: do not clear
        END_IF

    E_ACTION_ALARM_ONLY:
        bAlarmHardware := TRUE;                // application handles the rest

    E_ACTION_STOP:
        bAlarmCritical := TRUE;                // leave the fault uncleared
END_CASE
```

#### Step 5: Bound Recovery

An unbounded handler that clears the same fault every scan can hide a permanent defect.

```iecst
// Recovery counter decays after a long healthy period (runs in a normal task)
tHealthy(IN := NOT bFaultRecoveredRecently, PT := T#10m);
IF tHealthy.Q THEN
    udiRecoveredCount := 0;
END_IF
```

**Key Points**

- Use a **limit** (`C_MAX_RECOVERIES`) and a **time window** so repeated faults escalate to a stop instead of looping.
- A handler that recovers 50 times in an hour indicates a defect that needs fixing, not a condition to live with.

#### Step 6: Make the Result Visible

The handler should leave evidence that it ran.

| Evidence | Purpose |
| --- | --- |
| Counter of handler executions, per fault type | Detects trends |
| First-out record | Preserves the root cause |
| Application alarm shown to operators | Tells people something happened |
| Entry in a persistent log | Supports later analysis |
| Last-recovery timestamp | Shows how recently recovery occurred |

### Handling Specific Fault Categories

| Category | Typical handler strategy | Cautions |
| --- | --- | --- |
| **Programming errors** (index out of range, divide by zero, overflow, conversion errors) | Substitute a safe value, log, alarm, and clear. Better still, guard against them in code. | Do not clear repeatedly without a limit. Fix the root cause. |
| **I/O access errors** (read or write to a missing or failed module) | Mark affected signals as bad quality, switch dependent logic to a degraded or safe mode, alarm. | Clearing the fault does not restore the module. Keep the signal quality flag active. |
| **Module or station failure** (remote I/O offline, rack failure) | Controlled shutdown of dependent equipment, alarm, wait for restoration, bounded re-enable. | An output on a failed module cannot actually be controlled. Plan for the module's own output fault state. |
| **Diagnostic events** (wire break, short circuit, over-temperature on a module) | Alarm, set signal quality, and decide the process response. | Diagnostic data may be channel-specific. Read it promptly. |
| **Time errors** (task overrun, watchdog) | Log, count, alarm. Usually leave a watchdog fault uncleared. | A timing fault means the time budget is wrong. Treat repeated overruns as a design defect. |
| **Communication errors** | Mark remote data as stale, use a fallback, retry connections with a bounded limit. | Do not let a communication handler block. |
| **Startup and mode-transition errors** | Run initialization of faulted data, refuse to start if unsafe. | Restart behavior depends on retentive data, so check it. |

### Instruction-Level Error Handling

Not all error handling needs a fault routine. Many instructions and function blocks report their own errors through outputs, and these are the first line of response.

| Mechanism | Description |
| --- | --- |
| **Error and status outputs** | A function block sets an error flag and a status code instead of causing a controller fault. |
| **ENO (enable out)** | In languages that support it, an output that signals whether the block executed correctly. |
| **Return codes** | A function returns a value that indicates success or the type of failure. |
| **Block-level diagnostic structures** | Communication and motion blocks commonly provide a status structure with busy, done, error, and error ID values. |

**Example: checking a function block's error output**

```iecst
fbRead(Execute := bTrigger, Source := stRemote);

IF fbRead.Error THEN
    udiCommError   := fbRead.ErrorID;      // capture
    bRemoteStale   := TRUE;                // mark data as stale
    rRemoteValue   := rLastGoodValue;      // defined fallback
ELSIF fbRead.Done THEN
    rLastGoodValue := rRemoteValue;
    bRemoteStale   := FALSE;
END_IF
```

**Key Points**

- Handling an error through the instruction's own error output keeps the fault **local** and avoids ever reaching the controller's fault mechanism.
- A fault routine should catch what **escapes** these local checks. It is a safety net behind them.

### Layered Error Handling Strategy

A robust design uses several layers, from most local to most global.

| Layer | Mechanism | Purpose |
| --- | --- | --- |
| 1 | Input validation and guards | Prevent faults by checking values before use |
| 2 | Instruction error outputs and return codes | Handle expected errors at the point of use |
| 3 | Application-level fault logic (severity levels, controlled shutdown) | Manage degraded operation and orderly shutdown |
| 4 | Fault routines and error OBs | Catch unexpected controller-detected faults |
| 5 | Controller default response (stop, outputs to fault state) | Final protection when nothing else applies |
| 6 | Independent safety system | Protect people and equipment regardless of the standard controller's state |

**Key Points**

- Each layer reduces the load on the next. If layer 4 runs often, layers 1 to 3 are incomplete.
- Layer 6 is separate and certified. The handler layers do not substitute for it.

### Worked Example: Fault Routine for a Filling Station

**Scenario:** a filling station controller has these requirements.

1. An array indexing or divide-by-zero error in the recipe code must not stop the controller. It must fall back to a default recipe and raise a maintenance alarm.
2. Loss of the remote weigh-cell module must not stop the controller. It must cause a controlled stop of the fill sequence.
3. A task watchdog timeout must stop the controller, with outputs off.
4. Every handler action must be logged with first-out capture.
5. No more than 3 automatic recoveries may occur in a 10-minute window. A fourth must escalate.

**Step 1: Classify each fault**

| Fault | Handler action | Clear fault? |
| --- | --- | --- |
| Array index out of range | Reset index to the default recipe, alarm Level 2 | Yes, within the recovery limit |
| Division by zero | Substitute last good result, alarm Level 2 | Yes, within the recovery limit |
| Remote module lost | Set the signal quality flag, raise the controlled-stop request, alarm Level 3 | No (the module fault is handled by the application) |
| Task watchdog | Log only, alarm critical | No, controller stops |
| Unknown fault | Log only | No |

**Step 2: Write the handler**

```iecst
// ---- Fault handler (pseudo-structure) ----
udiCode := GetFaultCode();               // placeholder
udiSub  := GetFaultSubCode();            // placeholder
dtWhen  := GetDateTime();                // placeholder

// First-out
IF NOT bFirstOutLocked THEN
    udiFirstOutCode := udiCode;
    dtFirstOutTime  := dtWhen;
    bFirstOutLocked := TRUE;
END_IF

// Log into a ring buffer
aLog[uiLogHead].udiCode := udiCode;
aLog[uiLogHead].udiSub  := udiSub;
aLog[uiLogHead].dtWhen  := dtWhen;
uiLogHead := (uiLogHead + 1) MOD C_LOG_SIZE;

CASE udiCode OF
    C_FLT_ARRAY_INDEX, C_FLT_DIV_ZERO:
        IF udiRecoveries < 3 THEN
            iRecipeIdx        := C_DEFAULT_RECIPE;
            rResult           := rLastGoodResult;
            udiRecoveries     := udiRecoveries + 1;
            bAlarmMaint       := TRUE;
            ClearFault();                // placeholder
        ELSE
            bAlarmEscalated   := TRUE;   // leave uncleared: controller stops
        END_IF

    C_FLT_MODULE_LOST:
        bWeighCellBad       := TRUE;     // quality flag used by the sequence
        bRequestControlStop := TRUE;     // sequence performs a controlled stop
        bAlarmProcess       := TRUE;

    ELSE
        bAlarmCritical      := TRUE;     // watchdog and unknown: do not clear
END_CASE
```

**Step 3: Recovery window (runs in a normal slow task)**

```iecst
tWindow(IN := udiRecoveries > 0, PT := T#10m);
IF tWindow.Q THEN
    udiRecoveries := 0;
    tWindow(IN := FALSE);
END_IF
```

**Step 4: Verify on a test system**

| Test | Expected result |
| --- | --- |
| Force an index of 250 on a 100-entry array | Default recipe used, maintenance alarm, controller stays in Run |
| Force the same fault 4 times in 10 minutes | The first 3 are recovered. The 4th is not cleared and the controller stops |
| Disconnect the weigh-cell module | Fill sequence stops in a controlled way, controller stays in Run |
| Force a task overrun beyond the watchdog | Controller stops, outputs off, fault logged |
| Force an unknown fault code | Logged, not cleared |

**Output**



```
Index error (1st-3rd in window): recovered, default recipe, controller Run
Index error (4th in window):     not cleared, controller stops
Weigh cell lost:                  controlled stop of sequence, controller Run
Watchdog timeout:                 controller stops, outputs off
```

**Conclusion:** the handler recovers only faults whose safe correction is known, bounds how often it does so, and leaves everything else to the controller's default response. Application-level conditions are handled in the program, so that the controller's fault mechanism is reserved for the unexpected.

### Testing Fault Routines

A handler that was never executed is an untested handler. Faults are rare, and the first real occurrence should not be the first run.

| Technique | Description |
| --- | --- |
| **Fault injection** | Deliberately cause the fault on a test system: write an out-of-range index, force a zero divisor, disconnect a module, or add an artificial delay. |
| **Simulation** | Use a simulated controller or I/O to trigger conditions that are hazardous or impractical to produce physically. |
| **Test-only trigger variables** | Include a clearly marked set of test inputs that force a fault condition. Remove or lock them for production. |
| **Boundary and repetition tests** | Trigger the fault repeatedly to verify recovery limits and escalation. |
| **Concurrent fault tests** | Trigger a second fault while the handler is running, to check reentrancy behavior. |
| **Restart and power-cycle tests** | Verify that logs, counters, and first-out data behave as designed across a stop and restart. |
| **Timing measurement** | Measure the handler's execution time and verify that it fits within the time budget of any task it preempts. |

**Key Points**

- Test on a system that is not connected to a live process, or with outputs disabled.
- Verify both the **recovery path** and the **escalation path**.
- Re-test after every platform firmware update, since fault handling behavior can change between versions. [Inference] This is a precaution based on the platform-specific nature of the mechanism.

### Common Pitfalls

| Pitfall | Why it hurts | Remedy |
| --- | --- | --- |
| An empty or "do nothing" error handler | May suppress the default stop, so the controller runs on with an unhandled error | Make every handler log and alarm, and confirm the platform behavior with an empty block |
| Clearing every fault | Masks permanent defects and lets the process run uncontrolled | Clear only known-safe faults, with a bounded recovery count |
| Not capturing fault data first | The data is overwritten by the next fault | Copy fault information into program variables at the start |
| Unknown faults handled like known ones | An unrecognized condition may be serious | Default to "log and do not clear" |
| Long or blocking code in the handler | Can trigger a watchdog or delay other work | Keep the handler short and non-blocking |
| Relying on handlers instead of guards | Handlers become the main control path | Prevent predictable faults in code |
| Handler depends on possibly corrupted data | Fails when needed | Keep handler logic simple and self-contained |
| No recovery limit | An endless recovery loop hides a defect | Add a counter and a time window |
| Never testing the handler | First real fault exposes the bug | Inject faults on a test system |
| Using the handler as a safety function | Standard handlers do not provide a safety integrity level | Use certified safety hardware and logic |
| Ignoring output behavior after recovery | Outputs may be in an unexpected state | Define and verify the output state after a recovery |
| No visibility for operators | Faults are silently absorbed | Always raise an application alarm when a handler acts |
| Assuming the same behavior on every platform or firmware version | Handler rules differ | Verify against the target's documentation and re-test after updates |

### Design Checklist

| Question | Pass condition |
| --- | --- |
| Is each plausible fault classified (recover, alarm only, or stop)? | Yes, and documented |
| Are predictable faults prevented by guards before reaching the handler? | Yes |
| Does the handler capture fault data first? | Yes |
| Is there a first-out record? | Yes |
| Are unknown faults left uncleared? | Yes |
| Is there a recovery limit and time window? | Yes |
| Is the handler short, bounded, and non-blocking? | Yes |
| Does every handler action raise a visible alarm and a log entry? | Yes |
| Is the output behavior after recovery defined and verified? | Yes |
| Has each handler path been tested by fault injection? | Yes |
| Does the design avoid treating the handler as a safety function? | Yes |
| Is the platform's handler behavior (including an empty block) confirmed in documentation? | Yes |

### Checkpoint: Verify Understanding

Answer these before moving on. Answers follow.

1. What is the main purpose of a fault routine or error organization block?
2. Why should a handler copy the fault information into its own variables as its first action?
3. A handler clears a particular fault every time it occurs, with no limit. What risk does this create, and what is a remedy?
4. Why should an unknown fault code normally be left uncleared?
5. In a layered error-handling design, where does a fault routine sit relative to input guards and instruction error outputs?
6. Can a standard controller's fault routine serve as a safety function for an emergency stop? Explain.

**Answers**

1. It lets the programmer define the response to a fault (log, correct, alarm, shut down in a controlled way, or recover) instead of leaving it to the controller's default response.
2. Many platforms overwrite fault information when the next fault occurs, so the original data can be lost.
3. It can hide a permanent defect and let the process run without correct control. A recovery counter with a limit and a time window, so repeated faults escalate to a stop, is a remedy.
4. An unrecognized condition cannot be assumed safe to continue after. Leaving it uncleared keeps the controller's default protective response in effect.
5. It sits behind them. Guards prevent faults, instruction error outputs handle expected errors locally, and the fault routine catches unexpected faults that escape both.
6. No. Safety functions need certified safety hardware and logic that meet the applicable standards. A standard controller's handler provides no safety integrity level.

### Summary

**Key Points**

- A **fault routine** or **error organization block** is a user-written handler that the controller calls when a fault occurs, so the response is designed rather than defaulted.
- Handler structures are **vendor-specific**. Common models are scoped fault routines and event-typed error OBs. Confirm the target platform's rules, including the effect of an empty block.
- A handler receives **fault code, subcode, location, and timestamp** through start information, status structures, or function calls. Capture them first.
- A handler may range from observing and logging to clearing the fault. **Do the least necessary**, and clear only faults whose safe correction is known.
- Keep handlers **short, bounded, non-blocking, and independent**, since they run when the system is in an abnormal state.
- Use **layers**: guards, instruction error outputs, application fault logic, then fault routines as a safety net, with the controller default and an independent safety system behind them.
- **Bound recovery** with a count and a time window, make every action visible with alarms and logs, and keep **first-out** data.
- **Test every handler path** by fault injection, and re-test after firmware changes.

**Conclusion**

Fault routines and error organization blocks turn the controller's response to an unexpected error from a fixed default into a designed behavior. Used well, they handle known conditions gracefully, preserve diagnostic evidence, and escalate everything else to a controlled or hard stop. Used carelessly, they hide defects and let a process run without proper control. A sound design prevents predictable faults in code, uses handlers only as a safety net, bounds every recovery, and verifies each path on a test system.

**Related Topics**

- Major and minor fault classification and controller response
- Defensive programming and input validation
- Watchdog configuration and task timing faults
- I/O module and station diagnostics
- Diagnostic interrupts and event-driven organization blocks
- Alarm management and fault severity models
- First-out analysis, event logs, and diagnostic buffers
- Safe state definition and output fault-state configuration
- Controlled shutdown and degraded-mode sequences
- Retentive memory, first-scan logic, and restart behavior
- Fault injection, simulation, and test strategies
- Functional safety architectures (IEC 61508, IEC 62061, ISO 13849)