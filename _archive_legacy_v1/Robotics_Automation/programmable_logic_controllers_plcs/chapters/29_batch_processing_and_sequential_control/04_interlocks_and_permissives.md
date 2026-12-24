## Interlocks and Permissives


### Overview

**Interlocks** and **permissives** are the logic conditions that decide whether a piece of equipment, a sequence step, or a whole process is allowed to start, continue running, or be commanded to a particular state. They are the first line of *control-system-level* protection against equipment damage, product loss, and unsafe operating conditions, and they are also the mechanism that keeps a sequence from doing something physically impossible, such as opening a discharge valve into a vessel that is not ready to receive material.

In a PLC-based batch or sequential system, every controllable device (a control module such as a valve, pump, motor, or damper) carries a set of interlock and permissive conditions. The logic in a phase or sequence requests an action, and the device-level logic decides whether the request is honored. This division keeps sequencing logic simple and keeps protection logic in one predictable place per device.

Naming and exact semantics vary between industries, vendors, and company standards, so treat the definitions below as a widely used convention and confirm them against the site's engineering standard and the platform documentation.

**Safety note:** Interlocks implemented in a standard PLC are *control-system* interlocks. They are not certified safety functions. Any interlock whose failure could injure people, cause an environmental release, or cause catastrophic equipment damage must be evaluated through a hazard analysis (for example HAZOP and LOPA) and, where required, implemented as a safety instrumented function (SIF) in an independent safety system designed to IEC 61511 (process industries), IEC 62061 or ISO 13849 (machinery), or IEC 61508 (general). Hardwired emergency stops and independent protection layers must never depend on standard PLC interlock logic.

### Terminology

| Term | Typical meaning | Effect |
| --- | --- | --- |
| **Permissive** | A condition that must be true *before* an action may be started | Blocks a **start** or **open** command; usually does not affect a device that is already running |
| **Interlock** | A condition that, when active, forces or holds equipment in a defined state, and prevents operation until cleared | Blocks a start *and* trips a running device |
| **Trip** | The action of forcing a device to its safe state because an interlock became active | Stops or closes the device, and typically latches |
| **Lockout** | A condition that keeps a device off until a deliberate reset or action | Often latched and requires manual reset |
| **Override / bypass** | A controlled, logged means of ignoring a condition | Must be authorized, time-limited, and visible |
| **Latched (sealed-in) trip** | The trip stays active after the cause clears until reset | Prevents automatic restart |
| **Non-latched trip** | The trip clears automatically when the cause clears | Suitable only where automatic restart is safe |
| **First-out** | Identification of the *first* trip condition among several that occurred | Speeds diagnosis |
| **Safe state** | The condition the device is driven to when interlocked (valve closed, pump off, heater off) | Defined per device |
| **Sequence permissive / transition condition** | A condition that must be true before a sequence advances to its next step | Blocks step progression |

**Permissive versus interlock in one sentence:** a permissive answers "may I start?", while an interlock answers "must I stop, and may I not start?" Some organizations use the two words interchangeably, or reverse the definitions, so always check the local convention.

### Categories of Conditions

Interlock and permissive conditions are grouped by what they protect. Documenting the *category* helps engineers decide how robust the implementation must be.

| Category | Purpose | Examples |
| --- | --- | --- |
| **Personnel safety** | Prevent injury | Guard door closed, light curtain clear, lockout/tagout, emergency stop |
| **Environmental / process safety** | Prevent release, fire, or explosion | High-high level, high pressure, low flow of cooling water |
| **Equipment protection** | Prevent damage | Pump dry-run (low suction level), motor overload, high bearing temperature, low lube oil pressure |
| **Process / product protection** | Prevent off-spec product or contamination | Correct valve line-up, cleaning complete, temperature in range before dosing |
| **Operational / sequencing** | Ensure correct order of operations | Upstream pump running before downstream valve opens, vessel empty before charge |
| **Mode and authority** | Ensure the correct authority controls the device | Auto mode, manual mode, maintenance mode, local/remote selection |

Personnel and process safety conditions belong in independent systems as described in the safety note. Control-system interlocks in the PLC typically cover the equipment, process, and operational categories, and provide a first layer that keeps the process out of trouble before a safety system ever has to act.

### Where Interlocks Live in the Control Hierarchy

Using the ISA-88 style hierarchy, interlock logic is best placed at the lowest level where the protected condition is known.

| Level | Interlock role | Example |
| --- | --- | --- |
| **Control module** (valve, pump, motor) | Protects the *device itself* and enforces device-level permissives; cannot be overridden by sequence logic | Pump trips on low suction pressure regardless of who commanded it |
| **Equipment module** (dosing skid, heating loop) | Coordinates several devices and enforces group-level conditions | Dosing skid requires the transfer valve open before the pump starts |
| **Unit** (reactor, mixer) | Enforces unit-level conditions | Agitator must be running before heating is enabled |
| **Phase / sequence** | Transition conditions and step permissives | Advance to Heat step only when the charge quantity is complete |

**Principle:** a command from any source (sequence, operator, or manual mode) passes through the *same* device-level interlock logic. If interlocks live only in the sequence, an operator in manual mode can bypass them. If they live in the control module, they always apply.

```mermaid
flowchart LR
    A["Command source: sequence, operator, HMI"] --> B{"Mode and authority check"}
    B -->|"Accepted"| C{"Permissives satisfied?"}
    B -->|"Rejected"| R1["Reject with reason code"]
    C -->|"No"| R2["Block start and report which permissive is missing"]
    C -->|"Yes"| D{"Any interlock active?"}
    D -->|"Yes"| E["Force safe state, latch trip, record first-out"]
    D -->|"No"| F["Output command to device"]
    F --> G["Feedback monitoring"]
    G -->|"Feedback mismatch or fault"| E
    E --> H["Alarm and wait for reset"]
```

### Design Principles

#### Fail-Safe Logic

Choose logic so that a failure drives the device to a safe condition and not a dangerous one.

- **Normally closed (NC) contacts for protective conditions.** A protective limit switch or trip contact wired NC opens when the condition occurs *or* when the wire breaks or power is lost, so a wiring fault looks like a trip. This is called *de-energize-to-trip* wiring.
- **Energize-to-run outputs.** Motors and valves that need a maintained signal to stay on will go to their safe state on loss of signal. Whether a valve should fail open, closed, or in place is a process decision that is set by its actuator design (spring return direction).
- **Trip on bad quality.** For analog inputs, treat a bad-quality or out-of-range signal (wire break, over-range) as a tripping condition or as a defined fallback, and do not silently substitute the last good value.
- **Explicit states for unknown.** A device with no feedback, or with conflicting feedback (both open and closed limit switches active), is in an *unknown* state, and interlock logic should treat that as a fault.

#### Latching and Reset

Whether an interlock latches is a design decision.

| Type | Behavior | Use when |
| --- | --- | --- |
| **Latched** | Trip persists until an operator or engineer resets it after the cause clears | Automatic restart would be unsafe or would hide a fault (high temperature, overload, low lube oil) |
| **Non-latched** | Trip clears as soon as the condition clears | The device may safely start again on its own (for example a low-level pump inhibit that clears when the tank refills) |

A latched trip needs a **reset** that only works when the cause has cleared. A reset that forces the latch off while the condition is still present is a design error, and it should be blocked in the logic. A reset should also not itself start the equipment. It should leave the device off and require a new start command.

#### Separation of Permissives and Interlocks

Keep the two groups in separate, named logic elements, so that the operator display and the diagnostics can say exactly why a device did not start. A common approach is to compute two Boolean results per device:

- `PermissiveOK`, the AND of all start permissives.
- `InterlockActive`, the OR of all trip conditions (or its inverse, `InterlockOK`).

The device logic then reads:

$$\text{RunAllowed} = \text{PermissiveOK} \wedge \neg\text{InterlockActive} \wedge \neg\text{LatchedTrip}$$



$$\text{TripRequest} = \text{InterlockActive}$$

and the running output can be written:

$$\text{Run} = \text{RunCommand} \wedge \text{RunAllowed}$$

**Example:** a transfer pump has permissives "source valve open", "destination valve open", and "mode = Auto or Manual", and interlocks "suction tank level low-low", "discharge pressure high-high", and "motor overload". The pump starts only if all three permissives are true and none of the three interlocks is active. Once running, a loss of the permissive "destination valve open" does not necessarily trip it (a permissive is a start condition), but many designs make it *also* an interlock through the discharge pressure or flow protection, since that is the actual hazard.

#### Avoid Hidden Dependencies

- Do not bury interlock conditions inside sequence steps or HMI scripts.
- Do not use a single interlock signal for unrelated purposes.
- Keep a written **cause-and-effect matrix** that maps each initiating condition to the devices it affects. This is the standard documentation format for interlocks.

#### Keep Interlocks Simple and Deterministic

- Prefer simple Boolean logic, since it is testable and readable.
- Avoid timers, counters, and state-dependent memory inside protective logic unless needed (for example, a short trip delay to reject noise or a start-up bypass).
- Avoid dependence on network communication for protective functions where a failed link would remove protection. If a condition arrives over a network, add a *heartbeat* or quality check and define behavior on loss of communication.

### Cause-and-Effect Matrix

A cause-and-effect (C&E) matrix is the common way to specify interlocks. Rows list causes (initiating conditions), columns list effects (device actions), and an "X" marks a relationship.

**Example: mixing vessel (illustrative)**

| Cause \ Effect | Agitator off | Heater off | Feed valve closed | Discharge valve closed | Alarm |
| --- | --- | --- | --- | --- | --- |
| Level low-low (LSLL) | X | X |  |  | X |
| Level high-high (LSHH) |  |  | X |  | X |
| Temperature high-high (TSHH) |  | X | X |  | X |
| Agitator motor overload |  | X |  |  | X |
| Agitator not running (feedback) |  | X |  |  | X |
| Emergency stop | X | X | X | X | X |

The matrix is a *specification* that drives the logic, the testing, and the operator documentation. Each row becomes a testable case.

### Permissives in Sequential Control

Sequences use two related ideas.

| Concept | Meaning |
| --- | --- |
| **Start permissive** | Conditions that must be true before a phase or step may begin |
| **Transition condition** | The condition that moves a sequence from one step to the next |

A step has three responsibilities: check that it may *start*, perform its actions, and report when it is *complete*. Separating these allows clean handling of Hold and abnormal conditions.

**Example: charge sequence**

| Step | Start permissives | Actions | Transition condition |
| --- | --- | --- | --- |
| 1. Verify | Vessel empty and clean flag set | None | Verified |
| 2. Line-up | Step 1 done | Open source valve and destination valve | Both valves confirmed open |
| 3. Charge | Both valves confirmed open; agitator ready | Start pump; dose material | Totalizer reaches target minus pre-act |
| 4. Stop and isolate | Charge complete | Stop pump; close valves | Valves confirmed closed |

**Feedback-based transitions.** Advance on *confirmation* (limit switch, flow, level), not merely on elapsed time or the command being issued. If a transition uses a time delay instead of feedback, note that the assumption (the device moved) is unverified.

**Timeouts.** Give steps that wait for a condition a maximum time, and treat expiry as a fault with a specific alarm. For a device confirmation the check is:

$$t_{elapsed} > T_{confirm} \Rightarrow \text{Fault: device failed to reach commanded state}$$

Choose $T_{confirm}$ from the device's real travel time plus margin. For example, a valve with a 6 s stroke might use a 10 to 15 s confirmation timeout. [Inference] A margin of 50 to 100% is a common starting point, and the right value depends on the actuator and site practice.

**Interaction with the phase state model.** Interlocks that act while a phase is Running should be reflected in the phase's response: a recoverable condition normally causes the phase to enter Holding (so progress is preserved and the phase can be restarted), while an unsafe condition causes an Abort. A device-level interlock still acts immediately on the device, and the phase learns of it through the device status.

### Implementation in the PLC

The following IEC 61131-3 Structured Text examples are illustrative. Timer syntax, data types, and function-block conventions differ between platforms, so adapt them to the target controller.

#### Device-Level Interlock Block for a Motor

```iecst
FUNCTION_BLOCK FB_MotorInterlock
VAR_INPUT
    cmdRun          : BOOL;    (* run request from sequence or operator *)
    modeAuto        : BOOL;
    modeManual      : BOOL;
    (* permissives: must all be TRUE to start *)
    perm_ValvesOpen : BOOL;
    perm_NotLocked  : BOOL;    (* maintenance lockout not active *)
    (* interlock inputs: TRUE means the protective condition is HEALTHY *)
    il_SuctionOK    : BOOL;    (* NC-wired, healthy when TRUE *)
    il_DischargeOK  : BOOL;
    il_OverloadOK   : BOOL;
    fb_Running      : BOOL;    (* motor contactor auxiliary feedback *)
    cmdReset        : BOOL;
    startupBypass_T : TIME := T#3S;   (* allow flow to establish *)
END_VAR
VAR_OUTPUT
    runOut          : BOOL;
    permOK          : BOOL;
    ilOK            : BOOL;
    tripLatched     : BOOL;
    tripFirstOut    : INT;     (* 0 none, 1 suction, 2 discharge, 3 overload, 4 feedback *)
    fltNoFeedback   : BOOL;
END_VAR
VAR
    rtReset   : R_TRIG;
    tonStart  : TON;
    tonNoFb   : TON;
    anyTrip   : BOOL;
    ilPrev    : BOOL;
END_VAR

rtReset(CLK := cmdReset);

(* 1. Evaluate permissives and interlocks *)
permOK := perm_ValvesOpen AND perm_NotLocked AND (modeAuto OR modeManual);
ilOK   := il_SuctionOK AND il_DischargeOK AND il_OverloadOK;

(* 2. Feedback monitoring: motor commanded but no running feedback *)
tonNoFb(IN := runOut AND NOT fb_Running, PT := T#2S);
fltNoFeedback := tonNoFb.Q;

anyTrip := (NOT ilOK) OR fltNoFeedback;

(* 3. Latch the trip and capture first-out only on the first cause *)
IF anyTrip AND NOT tripLatched THEN
    tripLatched := TRUE;
    IF NOT il_SuctionOK THEN
        tripFirstOut := 1;
    ELSIF NOT il_DischargeOK THEN
        tripFirstOut := 2;
    ELSIF NOT il_OverloadOK THEN
        tripFirstOut := 3;
    ELSE
        tripFirstOut := 4;
    END_IF;
END_IF;

(* 4. Reset only when the cause has cleared and the run command is off *)
IF rtReset.Q AND ilOK AND NOT fltNoFeedback AND NOT cmdRun THEN
    tripLatched  := FALSE;
    tripFirstOut := 0;
END_IF;

(* 5. Output: start needs permissives; run continues unless an interlock trips *)
IF cmdRun AND ilOK AND NOT tripLatched AND (permOK OR runOut) THEN
    runOut := TRUE;
ELSE
    runOut := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

**Output (expected behavior).**

| Situation | Result |
| --- | --- |
| Run command with all permissives and interlocks healthy | `runOut` becomes TRUE |
| Run command while `perm_ValvesOpen` is FALSE | `runOut` stays FALSE and `permOK` is FALSE (no trip is latched) |
| Running, then `perm_ValvesOpen` drops | `runOut` stays TRUE, because a permissive governs the *start* only (`permOK OR runOut`) |
| Running, then suction low (`il_SuctionOK` FALSE) | `runOut` goes FALSE, the trip latches, and `tripFirstOut` = 1 |
| Suction recovers while the run command is still on | The trip stays latched and the motor does not restart |
| Run command removed, then reset pressed with all healthy | The latch clears, and a new run command is required to start |
| Commanded on, but no running feedback for 2 s | `fltNoFeedback` trips the motor and latches first-out 4 |

Notes on the example: the interlock inputs are wired so TRUE means healthy (an NC contact), so a broken wire trips the motor. The `startupBypass_T` input is declared to show where a start-up bypass would be used (for a low-flow or low-pressure interlock that is naturally unhealthy during the first seconds of starting), but it is not used in the logic shown. Applying a bypass timer to a specific interlock should be a deliberate, reviewed design decision and never applied to the whole interlock group.

#### Valve Control Module with Position Verification

```iecst
FUNCTION_BLOCK FB_ValveInterlock
VAR_INPUT
    cmdOpen       : BOOL;
    permOpen      : BOOL;    (* all permissives to OPEN satisfied *)
    ilForceClose  : BOOL;    (* TRUE means an interlock demands closure *)
    fbOpen        : BOOL;    (* open limit switch *)
    fbClosed      : BOOL;    (* closed limit switch *)
    travelTime    : TIME := T#10S;
END_VAR
VAR_OUTPUT
    openOut       : BOOL;
    isOpen        : BOOL;
    isClosed      : BOOL;
    fltTravel     : BOOL;    (* failed to reach commanded position in time *)
    fltInvalid    : BOOL;    (* both or neither limit switch active beyond travel time *)
END_VAR
VAR
    tonTravel     : TON;
    tonInvalid    : TON;
    wantOpen      : BOOL;
END_VAR

(* Open only if commanded, permitted, and no interlock demands closure.
   A close demand overrides any open command. *)
wantOpen := cmdOpen AND permOpen AND NOT ilForceClose AND NOT fltTravel;
openOut  := wantOpen;

isOpen   := fbOpen AND NOT fbClosed;
isClosed := fbClosed AND NOT fbOpen;

(* Travel supervision *)
tonTravel(IN := (openOut AND NOT isOpen) OR (NOT openOut AND NOT isClosed),
          PT := travelTime);
fltTravel := tonTravel.Q;

(* Impossible feedback combination *)
tonInvalid(IN := fbOpen AND fbClosed, PT := T#1S);
fltInvalid := tonInvalid.Q;
END_FUNCTION_BLOCK
```

**Output (expected behavior).** When commanded open with permissives satisfied, `openOut` is TRUE and `isOpen` becomes TRUE when the open limit is reached within `travelTime`. If the valve does not reach the commanded position in time, `fltTravel` alerts. Any active `ilForceClose` immediately drops `openOut`, whatever the command source. A fault latching and reset facility (as in the motor block) would normally be added for the travel fault, and the specifics of spring-return or double-acting actuators affect the wiring and logic.

#### Interlock Bypass (Override) Management

Bypasses are sometimes needed (for commissioning, or when an instrument has failed and repair is pending), but they remove protection and must be controlled.

```iecst
FUNCTION_BLOCK FB_InterlockBypass
VAR_INPUT
    reqBypass     : BOOL;     (* from a protected HMI function *)
    authorized    : BOOL;     (* key switch or elevated user role *)
    maxDuration   : TIME := T#8H;
    condRaw       : BOOL;     (* raw protective condition, TRUE = healthy *)
END_VAR
VAR_OUTPUT
    condEffective : BOOL;     (* condition after the bypass, used by interlock logic *)
    bypassActive  : BOOL;
    bypassExpired : BOOL;
END_VAR
VAR
    tonBypass : TON;
END_VAR

tonBypass(IN := reqBypass AND authorized, PT := maxDuration);
bypassExpired := tonBypass.Q;
bypassActive  := reqBypass AND authorized AND NOT tonBypass.Q;

(* When bypassed, the condition is treated as healthy; otherwise the raw signal is used *)
condEffective := condRaw OR bypassActive;
END_FUNCTION_BLOCK
```

**Bypass rules (common good practice):**

- Restrict to authorized roles and record who, when, and why.
- Make the bypass time-limited, and raise an alarm when it expires.
- Show active bypasses on a dedicated operator display and in shift handover reports.
- Never allow bypass of personnel-safety or safety-system conditions from a standard HMI.
- Apply the bypass to *one condition*, never to an entire interlock group, and only in a specified mode (for example maintenance mode).
- Log all bypass events with timestamps.

Only conditions that can be bypassed on a standard PLC should reach a bypass block. Conditions belonging to the safety system are managed under the site's safety-system bypass (override) procedure, which is a separate, tightly controlled process.

### Handling Instrument Signals in Interlocks

| Topic | Guidance |
| --- | --- |
| **Discrete versus analog trip** | A dedicated discrete level or pressure switch is independent of the transmitter used for control, whereas an analog trip derived from the same transmitter shares its failure modes. Critical interlocks often use a *separate* sensor from the control loop |
| **Trip setpoint and hysteresis** | Use a deadband so a signal hovering at the limit does not chatter the trip. For a high-limit trip at $L_{trip}$ with deadband $\Delta$, the trip clears at $L_{trip} - \Delta$ |
| **Debounce delay** | A short on-delay (for example 0.5 to 2 s) rejects noise spikes. The added delay must be small compared with the time the process needs to reach a hazard |
| **Bad quality handling** | Treat wire break, out-of-range, or a failed communication as a trip condition or defined fallback |
| **Voting** | For higher-integrity needs, use redundant sensors with voting (for example 2oo3). In a standard PLC this improves availability of the *control* interlock, whereas safety-rated voting belongs in a certified safety system |
| **Comparison of redundant signals** | Alarm when two redundant sensors disagree by more than a set amount |

**Example: deadband and time budget for a high-level trip.** A vessel with a cross-sectional area $A = 3\ m^2$ is filled at $Q = 0.02\ m^3/s$. The level rises at:

$$\frac{dh}{dt} = \frac{Q}{A} = \frac{0.02}{3} \approx 0.0067\ m/s$$

If the high-high trip is set 0.30 m below the overflow point, the available time before overflow is:

$$t_{avail} = \frac{0.30}{0.0067} \approx 45\ s$$

The chain of delays (sensor response, scan time, debounce delay, output relay, valve closing time) must fit comfortably inside this time. With 2 s debounce, 0.1 s scan, and a 10 s valve stroke, the total is about 12 s, leaving a margin of roughly 33 s. If the required response cannot be met, the trip level must be moved, the valve made faster, or the function moved to a faster, independent system. Values are illustrative and process-specific.

### First-Out and Alarm Handling

When one event causes many devices to trip, most of the resulting alarms are consequences and not causes. Capturing the *first* cause helps operators.

- Record the first tripping condition with a timestamp, as in the `tripFirstOut` value above.
- Use alarm suppression for consequential alarms carefully, and only where the logic is well understood (see ISA-18.2 and IEC 62682 alarm management practice).
- Provide the reason in plain language on the operator display: "Pump P-101 not permitted: destination valve V-204 not open".
- Distinguish **"not permitted to start"** messages (permissives) from **"tripped"** messages (interlocks), since they lead to different operator actions.

### Diagnostic Display

| Element | Purpose |
| --- | --- |
| **Interlock summary faceplate per device** | Lists each permissive and interlock with a green or red indicator and its description |
| **Permissive-not-met message** | Explains why a start command did nothing |
| **First-out indication** | Shows which condition tripped first |
| **Bypass indicator** | Shows any active bypass, with owner and time remaining |
| **Interlock overview page** | Summarizes active trips and bypasses across the plant area |
| **Event log** | Time-stamped record of trips, resets, bypasses, and mode changes |

### Testing and Validation

Interlocks are only useful if they work when needed, and many are dormant for years, so testing them is a formal activity.

| Test | Method |
| --- | --- |
| **Factory / simulation test** | Exercise every row of the cause-and-effect matrix in simulation, checking each effect and the alarm |
| **Site acceptance / commissioning test** | Test with the real instruments and devices, ideally by creating the actual condition (or, where unsafe, by simulating at the instrument) |
| **Wire-break test** | Disconnect the sensor wiring and confirm the interlock behaves as a trip |
| **Reset test** | Confirm latched trips cannot be reset while the cause persists and that a reset does not start equipment |
| **Bypass test** | Confirm authorization is required, expiry works, and the status is displayed |
| **Timing test** | Measure the response from condition to device action against the time budget |
| **Periodic proof test** | Repeat tests at a defined interval. Safety functions follow the proof-test intervals in the safety manual and safety requirement specification |
| **Change management test** | After any logic change, retest affected interlocks and update the C&E matrix |

Where a condition is dangerous to create, test by forcing the input at the instrument or in the test environment under an approved procedure, and never leave forces in place after the test. Forcing I/O on a running process needs authorization and a documented procedure.

### Common Pitfalls

- **Interlocks only in the sequence.** Manual commands then bypass protection. Place them at the device level.
- **Confusing permissives and interlocks.** A permissive used where a trip is needed leaves a running device unprotected, and an interlock used where a permissive is needed can cause nuisance trips.
- **Non-fail-safe wiring.** A protective contact wired normally open shows "healthy" when the wire is broken.
- **Latch that resets itself.** A trip that clears when the condition clears allows an automatic restart into a hazardous situation.
- **Reset that also starts the equipment.** The reset must leave the device off.
- **Using the same transmitter for control and protection.** One failure removes both.
- **Ignoring response time.** Debounce timers, scan time, and valve stroke may exceed the time available.
- **Permanent bypasses.** "Temporary" bypasses that are never removed. Enforce expiry and reporting.
- **Untested interlocks.** Logic that has never been exercised may hide errors in wiring or configuration.
- **Missing feedback checks.** Assuming a commanded device moved, and continuing the sequence based on the command instead of the feedback.
- **Unclear operator messages.** A device that silently refuses to start generates fault calls.
- **Undocumented changes.** Editing interlock logic without updating the cause-and-effect matrix and drawings.
- **Network dependence.** Interlock conditions carried on a network without heartbeat or quality checks.
- **Treating standard PLC interlocks as safety functions.** Where risk reduction is required, use a properly designed safety system.

**Key Points**

- A **permissive** is a condition required to *start* an action, and an **interlock** is a condition that *trips* (and blocks start of) equipment. Local conventions differ, so confirm the definitions.
- Place interlocks at the **device (control module) level**, so every command source, including manual mode, passes through the same protection.
- Use **fail-safe design**: NC (de-energize-to-trip) contacts, defined behavior on bad signal quality, and explicit handling of unknown or conflicting feedback.
- Decide deliberately between **latched** and **non-latched** trips. Reset only when the cause is cleared, and never let reset start the equipment.
- Specify interlocks in a **cause-and-effect matrix**, which also drives testing and documentation.
- Use **feedback** and **timeouts** for sequence transitions and device confirmation, and not just command issue or elapsed time.
- Control **bypasses** with authorization, time limits, visibility, logging, and per-condition scope.
- Verify that the total **response time** of the trip chain fits within the time available before the hazard develops.
- Capture **first-out** and give operators clear messages that separate "not permitted" from "tripped".
- Standard PLC interlocks are not safety functions. Hazardous conditions require an independent, certified safety system designed under the applicable standards, and hardwired emergency stops remain independent of PLC logic.
- Test every interlock at commissioning and periodically, including wire-break, reset, bypass, and timing behavior.

**Conclusion**

Interlocks and permissives turn process knowledge into enforceable logic. Permissives ensure that the plant is in a suitable condition before anything starts, while interlocks protect equipment and product once it is running. Applying them at the device level, wiring and coding them to fail safe, choosing latching behavior deliberately, and documenting them in a cause-and-effect matrix makes protection consistent no matter who or what issues a command. Just as important are the operational practices around them: controlled bypasses, clear operator diagnostics, first-out capture, and disciplined testing. Where the consequences of failure exceed what a standard controller should be trusted with, the same concepts move into a separately engineered safety system, and the PLC interlocks continue to serve as the first, preventive layer of protection.

**Related Topics**

- Cause-and-effect matrices and interlock specification documents
- Safety instrumented systems and functional safety (IEC 61511, IEC 61508)
- Layers of protection analysis (LOPA) and HAZOP for interlock definition
- Phase logic, state models, and Hold/Abort behavior
- Control module and equipment module design (ISA-88)
- Alarm management and first-out annunciation (ISA-18.2, IEC 62682)
- Motor control circuits, overload protection, and starter feedback
- Valve actuators, fail positions, and position feedback
- Voting architectures (1oo2, 2oo3) and sensor redundancy
- Bypass and override management procedures
- Proof testing and periodic interlock verification
- Machine safety interlocking (guards, light curtains, IEC 62061, ISO 13849)