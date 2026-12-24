## Fault Latching and Reset Logic


### Overview

**Fault latching** means a detected fault is stored in memory so it persists after the condition that caused it has disappeared. **Reset logic** is the set of rules that decides when, how and by whom that stored fault may be cleared, and what the machine is allowed to do afterwards.

Most faults in real equipment are transient or intermittent: a motor overload relay cools down, a loose terminal reconnects, a pressure dips and recovers. If the program follows the condition directly, the fault flag disappears together with the symptom. Operators then see nothing, maintenance finds no evidence, and the machine may restart on its own into the same problem. Latching preserves the evidence and holds the safe reaction in place, and reset logic ensures the fault is cleared only deliberately and only when it is safe to do so.

Three ideas are used throughout:

- **Fault condition (active):** the live, instantaneous state of the monitored cause.
- **Latched fault:** the stored state, which stays TRUE until a valid reset. It can be TRUE while the condition is already FALSE.
- **Reset:** a deliberate, validated action that clears latched faults whose conditions are no longer present.

**Key Points**

- Keep **active** (live condition), **latched** (stored fault) and **unacknowledged** (not yet seen by the operator) as separate pieces of state.
- A fault latch should be **set-dominant**: a persisting fault must win over a simultaneous reset, so a reset cannot clear a present fault.
- Reset on a **new edge** (a press, or a release for monitored resets), never on a held level, and detect stuck or taped reset inputs.
- A reset must **only clear the fault state**. It must never restart the machine, so a separate, deliberate start command is required afterwards.
- Gate the reset with **permissives**: condition cleared, safe state reached, emergency stop released, authorization present.
- Latched faults must drive the **safe reaction** themselves, so the outputs stay off even after the condition clears.
- Decide per fault whether it is **latching**, **auto-clearing** or **auto-retry with lockout**, and what happens at **power loss, STOP-to-RUN and program download**.
- Capture the **first-out** fault, log set, acknowledge and reset events, and expose reset-refused reasons to the operator.
- Standard PLC latching logic is not a certified safety function. Safety reset functions require safety-rated hardware and logic.

---

### Terminology

| Term | Meaning |
| --- | --- |
| Latch (memory bit) | A bit that holds its state after the set trigger disappears |
| Seal-in (self-hold) | Ladder pattern in which a rung's own output contact bypasses the set condition to hold the output |
| Set-dominant | When set and reset are TRUE together, the result is set (the IEC 61131-3 `SR` block behaves this way) |
| Reset-dominant | When set and reset are TRUE together, the result is reset (the IEC 61131-3 `RS` block behaves this way) |
| Acknowledge | Operator confirms the fault has been seen. It silences the horn and changes the display state, and does **not** clear a latch |
| Reset | Clears latched fault state once permissives are met |
| Horn silence | Silences the audible device only |
| Edge-triggered reset | Reset acts once on a state change of the reset input, not on the level |
| Monitored reset | Reset accepted only on the release (falling edge) of a valid press, which makes a taped-down or shorted button ineffective |
| Auto-reset | Fault clears itself once the condition is gone for a defined time |
| Auto-retry | Program issues a limited number of automatic resets and restart attempts |
| Lockout | State entered after repeated failures in which automatic recovery is disabled and a manual maintenance reset is required |
| First-out | Identification of the fault that occurred first when several faults cascade |
| Retentive | Memory that keeps its value across power loss or CPU mode changes, depending on platform and configuration |
| Safe state | Defined output and process configuration in which the machine poses minimal hazard |
| Restart interlock | Logic that prevents machine motion from resuming automatically after a stop or fault |

---

### Why Latch Faults

| Situation | Without latching | With latching |
| --- | --- | --- |
| Overload relay trips and self-resets after cooling | Motor restarts unexpectedly when the contact closes | Motor stays off until an operator resets |
| Intermittent loose wire | Fault flickers, operator never sees it | Fault is recorded and displayed until reset |
| Brief pressure dip stops a process | Alarm vanishes before anyone reads it | Event remains visible with its time and first-out information |
| Guard opened briefly | Machine resumes when the guard closes | Restart interlock requires reset and start |
| Chattering input near a threshold | Alarm and reaction flap repeatedly | Single latched event plus an occurrence counter |
| Cascading failures | Only the last fault is visible | First-out preserves the root cause |
| Post-event analysis | No evidence | Fault code, count, and log entries |

Latching is not appropriate for every signal. Informational conditions and warnings that carry no hazard are usually better **non-latching**, otherwise operators must reset conditions that are not faults and begin to reset reflexively.

---

### Latch Fundamentals

#### Set and Reset Dominance

For discrete step $k$, with set input $S_k$, reset input $R_k$ and stored state $Q_k$:

$$\text{Set-dominant:}\quad Q_k = S_k \lor \left(\lnot R_k \land Q_{k-1}\right)$$



$$\text{Reset-dominant:}\quad Q_k = \lnot R_k \land \left(S_k \lor Q_{k-1}\right)$$

| Condition | Set-dominant result | Reset-dominant result |
| --- | --- | --- |
| $S=1,\ R=0$ | 1 | 1 |
| $S=0,\ R=1$ | 0 | 0 |
| $S=1,\ R=1$ | **1** | **0** |
| $S=0,\ R=0$ | holds | holds |

For **fault latches use set dominance**: while the fault condition is present the latch must be TRUE regardless of the reset input. Reset-dominant latches are appropriate for run or enable commands, where a stop request must beat a start request.

#### Seal-in Ladder Pattern

A seal-in rung achieves set dominance by placing the reset contact only in the holding branch:

```plaintext
        FaultCond                                          FaultLatch
|--+-----] [-------------------------------+---------------( )---|
|                                       |
|     FaultLatch        ResetPulse      |
    +------] [---------------]/[------------+
```

- The condition is outside the reset path, so a present fault always sets the latch.
- The reset acts only on the holding branch, so it can clear the latch only after the condition is gone.
- Use a **one-scan pulse** for `ResetPulse` (derived from an edge detector), not the raw button level.

#### Platform Primitives

| Platform feature | Behavior | Notes |
| --- | --- | --- |
| IEC 61131-3 `SR` block | Set-dominant bistable | Preferred for fault latches |
| IEC 61131-3 `RS` block | Reset-dominant bistable | Preferred for run or enable bits |
| Set/Reset (S/R) coils (for example in Siemens ladder) | Retains until explicitly reset | Dominance depends on rung order |
| Latch/Unlatch coils (OTL/OTU in Rockwell ladder) | Output retains until unlatched | Commonly retains across power cycles and mode changes, so verify behavior |
| Seal-in rung | Self-holding output | Loses state when the rung is not scanned or at power loss unless the bit is retentive |

**Order dependence:** with separate set and reset instructions, the **last one executed in the scan wins**. To obtain set dominance, place the reset logic **before** the set logic so the set is executed last. Never rely on accidental ordering; document it, and test the "both true" case.

---

### Fault Lifecycle and State Model

A latched fault with acknowledgment moves through the following states. This mirrors common alarm-state models such as the one in ANSI/ISA-18.2 (verify against the edition in use).

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> ActiveUnacked: condition qualified, latch set
    ActiveUnacked --> ActiveAcked: acknowledge
    ActiveUnacked --> ClearedUnacked: condition clears, latch holds
    ActiveAcked --> ClearedAcked: condition clears, latch holds
    ClearedUnacked --> ClearedAcked: acknowledge
    ClearedAcked --> Normal: reset accepted
    ClearedUnacked --> Normal: reset accepted, acknowledges implicitly
    ClearedAcked --> ActiveAcked: condition returns
    ClearedUnacked --> ActiveUnacked: condition returns
    ActiveUnacked --> ActiveUnacked: reset refused, condition present
    ActiveAcked --> ActiveAcked: reset refused, condition present
```

| State | Condition | Latched | Acknowledged | Typical HMI presentation |
| --- | --- | --- | --- | --- |
| Normal | absent | no | n/a | Normal color |
| Active, unacknowledged | present | yes | no | Flashing red, horn on |
| Active, acknowledged | present | yes | yes | Steady red |
| Cleared, unacknowledged | absent | yes | no | Flashing, indicates "returned to normal, awaiting acknowledgment" |
| Cleared, acknowledged | absent | yes | yes | Steady, "reset available" indication |

#### Acknowledge, Silence and Reset Are Different

| Action | Clears the latch? | Effect |
| --- | --- | --- |
| Horn silence | No | Silences the audible device only |
| Acknowledge | No | Marks the fault as seen and stops flashing |
| Reset | Yes, when permitted | Clears latched faults whose conditions are gone |

Combining these into one button invites reflexive resets and loses the distinction between "I have seen it" and "it is safe to clear".

#### Machine-Level View

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Running: new start edge and no faults
    Running --> Faulted: fault latches, outputs to safe state
    Faulted --> Faulted: reset refused
    Faulted --> ResetReady: all conditions cleared
    ResetReady --> Faulted: condition returns
    ResetReady --> Stopped: reset accepted
    Stopped --> Faulted: fault latches while stopped
```

The machine always returns to **Stopped** after a reset, never directly to **Running**.

---

### Fault Classification by Reset Policy

The reset policy is a design decision for each fault, chosen from the hazard and risk assessment and the equipment's needs.

| Class | Behavior | Typical examples | Reset requirement |
| --- | --- | --- | --- |
| Information / warning | Follows the condition, never stored | Filter nearing service interval, minor deviation | None |
| Auto-clearing fault | Clears itself after the condition has been absent for a healthy time | Short communication dropout to a non-critical device | None, with healthy-time hysteresis |
| Latching fault, operator reset | Held until a validated reset | Overload trip, failed-to-start, process trip | Operator reset after condition clear and safe state |
| Latching fault, authorized reset | Same, but the reset needs a higher access level | Motor over-temperature, repeated trips, safety-related sensor fault | Maintenance or supervisor authorization, possibly after a cooldown |
| Auto-retry with lockout | Limited automatic resets, then lockout | Sticky valve, transient starter trip on non-hazardous equipment | Automatic within limits, then manual maintenance reset |
| Safety-related stop | Latched in the safety system, restart interlocked | Emergency stop, guard interlock | Manual reset through the safety reset function, then separate start |

Decide for every fault: Does it need latching? Who may reset it? What state must the machine be in? Is any automatic retry allowed, and if so, how many?

---

### Reset Logic Design

#### Reset Sources

| Source | Advantages | Risks and design points |
| --- | --- | --- |
| Hardwired local pushbutton | Operator is present at the machine, independent of the network | Wire it normally-open so a wire break cannot cause a reset. A shorted or taped button must be detected |
| HMI button | Convenient, can be gated by user level | Network latency, bit left TRUE, remote reset of a machine nobody can see |
| Remote or SCADA command | Enables unmanned stations | Only for faults where an unobserved restart is acceptable, and only while the link is healthy |
| Automatic (retry) | No operator needed | Only for non-hazardous, bounded cases with a retry limit |
| Drive or device reset | Clears the device's own fault memory | Usually requires a rising edge in the device control word, and the PLC fault state and device fault state must both be cleared |

Reset requests from multiple sources should pass through one **reset arbiter** (conditioning block) so edge detection, authorization and stuck checks are applied in one place.

#### Reset Request Decision Flow

```mermaid
flowchart TD
    A["Reset request from any source"] --> B{"Source enabled and authorized?"}
    B -->|No| X["Ignore and log as rejected"]
    B -->|Yes| C{"Valid press: debounced, not stuck, new edge?"}
    C -->|No| X
    C -->|Yes| D{"Fault condition cleared?"}
    D -->|No| Y["Refuse: fault still present"]
    D -->|Yes| E{"Permissives met: safe state, e-stop released, guards closed, cooldown elapsed?"}
    E -->|No| Y2["Refuse: show missing permissive"]
    E -->|Yes| F["Clear latch, clear first-out, log event"]
    F --> G["Machine goes to Stopped state"]
    G --> H["Wait for separate start command on a new edge"]
```

#### Reset Permissive Equation

$$\text{ResetOK} = \lnot\text{Active} \;\land\; \text{SafeState} \;\land\; \lnot\text{EStop} \;\land\; \text{Authorized} \;\land\; \lnot\text{ResetStuck} \;\land\; \text{CooldownElapsed}$$

Typical permissives:

- The fault condition is absent (enforced by set dominance as well).
- The machine is in its safe state: outputs off, no motion, no run feedback.
- Emergency stop released, guards closed, energy sources in the required state.
- The operator or caller is authorized for this fault class.
- A minimum cooldown has elapsed for thermal faults (a timer that starts when the thermal trip latches).
- The reset input is not stuck.

When a reset is refused, tell the operator **why**. A silent refusal is a common source of support calls.

#### Edge Rather Than Level

A level-triggered reset has two serious weaknesses. A button held down or taped over would clear every fault the instant its condition vanishes, so the reset action loses its meaning. A stuck HMI bit would also silently reset the next fault immediately. Use a one-scan pulse produced from a state change.

**Reset on press** (rising edge) is simple. **Reset on release** (falling edge) is the monitored variant used for manual reset devices in many safety relay designs: a button that is shorted, taped or jammed never produces the release and therefore never resets. The button must also have been pressed for a minimum time and not for more than a maximum time before the release is accepted.

#### Pulse Width and Sampling

A reset pulse is only seen if it lasts long enough for the PLC to sample it. For a hardwired input the pulse must span at least one scan plus input filter time. For a bit written over a network or by an HMI that is polled with period $T_{poll}$:

$$T_{pulse} \ge T_{poll} + T_{scan} + T_{filter}$$

A reliable pattern for HMI or network bits is the **PLC-owned handshake**: the HMI sets the bit, the PLC acts on it and then writes it back to FALSE, so the pulse width is independent of the HMI's timing.

#### Stuck Reset Detection

A reset input that remains TRUE longer than a maximum time (for example several seconds) indicates a jammed button, a wiring short or a stuck HMI bit. The program should:

1. Raise a diagnostic ("reset input stuck").
2. Ignore the input until it has been released at least once.
3. Not generate a reset pulse on release after a stuck event.

Also treat a reset input that is already TRUE at power-up as "blocked until released".

#### Reset Is Not Restart

Resetting a fault must not cause hazardous movement. After a valid reset the machine returns to a **stopped, ready** state, and a **separate start command** is required. Typical rules:

- The start command must be a **new edge**. A start button held down during the reset must not start the machine.
- Run requests stored before the fault must be **cleared** by the fault, so they cannot reappear when the latch clears.
- Restoring power or releasing an emergency stop must not by itself restart motion.
- Sequences are re-initialized to a defined home or idle step after a reset, and they never resume mid-sequence unless that has been assessed as safe.

#### Reset Scope

| Scope | Description | Considerations |
| --- | --- | --- |
| Individual fault reset | Clears one fault | Fine-grained but slow for cascades |
| Group or unit reset | Clears all faults of one machine section | Common operator expectation |
| Global reset | Clears every latched fault | Use only with a visible list of what was cleared |
| Device reset | Clears a drive or intelligent device fault | Needs sequencing with the PLC reset |

A group or global reset clears only the faults whose conditions are gone. Faults that are still present remain latched, and the operator is informed.

#### Drive and Device Faults

Drives and smart devices keep their own fault memory. A robust sequence is usually: remove the run command, wait for the device to report stopped, issue a **finite-duration** reset pulse on the device's reset bit (many devices act on a rising edge and need the bit to return to FALSE before the next reset), wait for the device-ready status, then allow a new start. Leaving the reset bit permanently TRUE can prevent later resets from being recognized. Bit names, edge requirements and timing vary by device, so verify them in the device documentation.

---

### Timing Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 370" width="760" height="370" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="760" height="370" fill="#ffffff" stroke="#cccccc" />
<text x="20" y="24" font-size="15" font-weight="bold" fill="#111111">Fault Latch and Reset Timing (svg_diagram)</text>
<g stroke="#bbbbbb" stroke-dasharray="4 3" stroke-width="1">
<line x1="200" y1="56" x2="200" y2="300" />
<line x1="260" y1="56" x2="260" y2="300" />
<line x1="300" y1="56" x2="300" y2="300" />
<line x1="390" y1="56" x2="390" y2="300" />
<line x1="450" y1="56" x2="450" y2="300" />
<line x1="540" y1="56" x2="540" y2="300" />
<line x1="590" y1="56" x2="590" y2="300" />
</g>
<g fill="#eeeeee" stroke="#666666">
<circle cx="200" cy="46" r="9" />
<circle cx="260" cy="46" r="9" />
<circle cx="300" cy="46" r="9" />
<circle cx="390" cy="46" r="9" />
<circle cx="450" cy="46" r="9" />
<circle cx="540" cy="46" r="9" />
<circle cx="590" cy="46" r="9" />
</g>
<g font-size="11" text-anchor="middle" fill="#111111">
<text x="200" y="50">1</text>
<text x="260" y="50">2</text>
<text x="300" y="50">3</text>
<text x="390" y="50">4</text>
<text x="450" y="50">5</text>
<text x="540" y="50">6</text>
<text x="590" y="50">7</text>
</g>
<g font-size="12" fill="#111111">
<text x="14" y="80">Fault condition</text>
<text x="14" y="145">Reset pulse</text>
<text x="14" y="210">Latched fault</text>
<text x="14" y="268">Run permissive</text>
<text x="14" y="282">(NOT latched)</text>
</g>
<g fill="none" stroke-width="2.5">
<path d="M150,90 H200 V62 H260 V90 H390 V62 H540 V90 H730" stroke="#c0392b" />
<path d="M150,155 H300 V127 H330 V155 H450 V127 H480 V155 H590 V127 H620 V155 H730" stroke="#2c6fbb" />
<path d="M150,220 H200 V192 H300 V220 H390 V192 H590 V220 H730" stroke="#d68910" />
<path d="M150,285 H200 V257 H300 V285 H300 V257 H390 V285 H590 V257 H730" stroke="#1e8449" />
</g>
<g font-size="11" fill="#111111">
<text x="20" y="324">1 Fault qualifies: latch sets, run permissive drops. 2 Condition clears: latch still holds.</text>
<text x="20" y="340">3 Reset edge with condition clear: latch clears. 4 Fault recurs: latch sets again.</text>
<text x="20" y="356">5 Reset while fault present: refused. 6 Condition clears: latch holds. 7 New reset edge: latch clears.</text>
</g>
</svg>

The diagram shows two key behaviors: the latch outlasts the condition (between marks 2 and 3, and between 6 and 7), and a reset applied while the condition is present (mark 5) has no effect, so a **new** reset edge is needed after the condition clears.

---

### Persistence and Power-Cycle Behavior

Whether a latched fault survives power loss or a mode change is a design decision, and platform behavior must be verified.

| Event | Typical design intent | Notes |
| --- | --- | --- |
| Short power dip with controller ride-through | Latches continue unchanged | Depends on power supply holdup |
| Power cycle (warm restart) | Safety-related and trip faults are retained. Warnings and auto-clear faults are re-evaluated | Retentive memory behavior varies by platform and configuration |
| Cold start / memory clear | Latches cleared, and the first-scan logic must re-evaluate every condition | Document this clearly. A cold start must not make a hazardous machine appear healthy |
| STOP to RUN | Usually same as warm restart | Check which variables are retentive |
| Program download or online change | May reinitialize non-retentive data or the instances of changed blocks | Test the effect on latch state before release |
| Reset input held TRUE at startup | Treated as blocked until released once | Prevents a stuck reset from clearing faults at boot |

Design points:

- Decide which latches are **retentive** and keep that set small and deliberate.
- After a power cycle the program should **re-evaluate conditions** on the first scans, not assume the retained latch reflects the present state.
- A retained latch must **not** be cleared automatically at start-up. A reset is still required.
- Non-volatile memory has finite write endurance on some platforms, so avoid writing frequently changing values (such as fast counters) to retentive storage [Inference: depends on hardware, so check the vendor documentation].
- Retain the **cause data** (fault code word, first-out, occurrence counts, time of last event) together with the latch so the evidence survives a restart.

---

### First-Out and Event Capture

When one failure causes several others (loss of cooling then over-temperature then pump trip), the first fault is usually the root cause. A **first-out** function captures which fault appeared first.

Rules:

1. Capture the first-out only when **no latched fault** exists. Later faults do not overwrite it.
2. Faults that appear in the **same scan** cannot be ordered by the scan logic. Record all of them as a set (a mask), and report the lowest index or a defined priority as a tie-break.
3. Clear the first-out when the last latch clears.
4. For ordering finer than the scan time, use input modules or devices with **hardware time stamping** (sequence-of-events) and import their time stamps.
5. Faults shorter than the scan time may be missed entirely. Use hardware input latching, interrupt-driven inputs or fast tasks where such transients matter.

Consequential-alarm suppression builds on first-out: while a first-out fault is active, downstream process alarms derived from the same cause can be flagged or suppressed so the operator sees the root cause.

#### Fault History Record

| Field | Purpose |
| --- | --- |
| Sequence number | Orders events independent of clock changes |
| Time stamp | When the event happened |
| Event type | Set, clear, acknowledge, reset, reset refused, lockout |
| Fault code or mask | Which fault |
| Source | Local button, HMI, remote, automatic retry, user identity where available |
| Machine state | Mode and step at the time (useful for diagnosis) |

A circular buffer in the PLC provides evidence even when SCADA or historian connections are down. Time stamps from the controller's clock may jump when the clock is synchronized, so the sequence number is the reliable ordering field.

---

### Automatic Retry and Lockout

For non-hazardous equipment with sticky or transient faults, automatic recovery can reduce nuisance stops. It must be bounded.

Typical scheme:

1. Fault latches and the machine stops.
2. After a **retry delay**, if the condition has cleared, the program issues a reset pulse and a start attempt.
3. A **retry counter** increments for each attempt.
4. If the count exceeds the limit within the allowed period, the program enters **lockout** and only a manual maintenance reset can clear it.
5. A sufficiently long **stable run** period resets the counter.

Each retry usually includes a start, so check the limit against the equipment's permitted starting frequency:

$$\frac{N_{retry,max} + 1}{T_{window}} \le N_{starts,allowed\ per\ unit\ time}$$

where $N_{retry,max}$ is the retry limit, $T_{window}$ is the observation window and the right-hand side comes from the manufacturer's data for the motor or actuator.

Rules for auto-retry:

- Never use it for faults involving hazards to people, fire, release of energy or product, or damage that a repeat attempt could worsen.
- Prefer a retry delay that allows the cause to settle (cooling, pressure recovery).
- Announce every retry on the HMI and log it.
- Do not mask repeated trips. A fault that needs several retries per day is a maintenance issue, so expose the counters.
- After lockout, require a manual reset by an authorized user.

---

### Scan Order and Concurrency

Execution order inside the scan decides whether latching responds promptly and consistently.

| Step | Action | Reason |
| --- | --- | --- |
| 1 | Read inputs (process image) | Single consistent snapshot |
| 2 | Condition reset requests (edge, debounce, stuck, authorization) | Produces one clean pulse per scan |
| 3 | Evaluate fault conditions and qualification timers | Produces the condition word |
| 4 | Update latches (reset first, then set) | Set dominance within the scan |
| 5 | Update first-out, acknowledge state and event log | Uses the new latch state |
| 6 | Run machine states and sequences using the latch results | Reaction in the same scan |
| 7 | Write outputs | No one-scan lag between fault and output |

Concurrency rules:

- **Single writer:** only the fault manager writes the latch word. Other code reads it.
- Keep HMI **command bits** (reset, acknowledge) in separate words from status bits, so an HMI write cannot overwrite PLC-owned bits in the same word.
- If faults are evaluated in a slower task than the outputs are written, the reaction is delayed by that task period. Put the latch logic in a task at least as fast as the reaction demands.
- An edge detector instance must be called **exactly once per scan** (calling it conditionally or twice produces missed or duplicate edges).
- Do not call the same function block instance from two tasks.

---

### Reference Implementation in IEC 61131-3 Structured Text

The following code is a vendor-neutral sketch. Syntax details (timer behavior, bit-shift functions, enumeration access, retentive declarations) differ between platforms such as CODESYS-based systems, TIA Portal SCL and Studio 5000, and behavior may vary with scan-time configuration and firmware. Adapt it to the target dialect and test it on the target controller.

#### Fault Code Bit Assignments (Pump Example)

| Bit mask | Meaning | Reset policy |
| --- | --- | --- |
| 16#0001 | Motor overload relay tripped | Latching, operator reset |
| 16#0002 | Failed to start (no run feedback) | Latching, operator reset |
| 16#0004 | Suction pressure low | Latching, operator reset |
| 16#0008 | Motor winding over-temperature | Latching, operator reset (cooldown advisable) |
| 16#0010 | Drive communication lost | Non-latching, follows condition |

#### Reset Conditioner

Combines the reset sources, applies authorization, requires a minimum press time, detects stuck inputs and produces a one-scan pulse.

```iecst
FUNCTION_BLOCK FB_ResetConditioner
VAR_INPUT
    xPbLocal        : BOOL;                // hardwired momentary pushbutton, normally open
    xHmiReset       : BOOL;                // HMI reset bit
    xRemoteReset    : BOOL;                // remote or network reset command
    xLocalEnabled   : BOOL := TRUE;
    xHmiEnabled     : BOOL;                // authorization from the HMI access level
    xRemoteEnabled  : BOOL;                // remote mode active and link healthy
    xOnRelease      : BOOL := TRUE;        // TRUE: pulse on release of a valid press
    tMinPress       : TIME := T#100ms;     // minimum valid press duration
    tMaxPress       : TIME := T#10s;       // longer than this = stuck input
END_VAR
VAR_OUTPUT
    xResetPulse     : BOOL;                // one-scan reset request
    xResetStuck     : BOOL;                // input held longer than tMaxPress
    xResetHeld      : BOOL;                // combined raw input
END_VAR
VAR
    xRaw            : BOOL;
    xValid          : BOOL;
    xArmed          : BOOL;
    xBlocked        : BOOL;
    xFirstScan      : BOOL := TRUE;
    tonDeb          : TON;
    tonStuck        : TON;
    rtValid         : R_TRIG;
    ftRaw           : F_TRIG;
END_VAR

xRaw := (xPbLocal    AND xLocalEnabled)
     OR (xHmiReset   AND xHmiEnabled)
     OR (xRemoteReset AND xRemoteEnabled);
xResetHeld := xRaw;

// A reset input that is already TRUE at start-up must be released once before it is accepted
IF xFirstScan AND xRaw THEN
    xBlocked := TRUE;
END_IF
IF NOT xRaw THEN
    xBlocked := FALSE;
END_IF
xFirstScan := FALSE;

tonDeb  (IN := xRaw AND (NOT xBlocked), PT := tMinPress);
tonStuck(IN := xRaw,                    PT := tMaxPress);
xResetStuck := tonStuck.Q;

xValid := tonDeb.Q AND (NOT tonStuck.Q);
rtValid(CLK := xValid);
ftRaw  (CLK := xRaw);

// Decide the pulse first (uses the arming state from the previous scan)
IF xOnRelease THEN
    xResetPulse := ftRaw.Q AND xArmed;
ELSE
    xResetPulse := rtValid.Q;
END_IF

// Arming bookkeeping after the pulse decision
IF NOT xRaw THEN
    xArmed := FALSE;
ELSIF xValid THEN
    xArmed := TRUE;
ELSIF tonStuck.Q THEN
    xArmed := FALSE;                       // a stuck press never produces a pulse on release
END_IF
```

Notes:

- With `xOnRelease := TRUE` the pulse appears only after a press that lasted between `tMinPress` and `tMaxPress`. A taped button or a shorted wire never produces one.
- If a legitimate HMI pulse can be shorter than `tMinPress`, use the PLC-owned handshake pattern described earlier and tune the timers.
- Timer re-arm behavior and exact elapsed-time semantics differ slightly between platforms.

#### Single Fault Latch

Handles one fault with qualification delay, set-dominant latching, an optional non-latching mode, reset permissives and an occurrence counter.

```iecst
FUNCTION_BLOCK FB_FaultLatch
VAR_INPUT
    xCondition      : BOOL;                // fault condition (TRUE = fault present)
    xEnable         : BOOL := TRUE;
    tOnDelay        : TIME := T#0s;        // qualification time before the fault counts
    xLatching       : BOOL := TRUE;        // FALSE: clears itself after tHealthy
    tHealthy        : TIME := T#2s;        // healthy time for non-latching mode
    xResetPulse     : BOOL;                // one-scan pulse from the reset conditioner
    xResetAllowed   : BOOL := TRUE;        // safe state, authorization, cooldown
END_VAR
VAR_OUTPUT
    xActive         : BOOL;                // qualified condition present now
    xLatched        : BOOL;                // stored state (declare retentive where needed)
    xFault          : BOOL;                // active OR latched
    xResetReady     : BOOL;                // latched, condition gone, reset permitted
    xResetRefused   : BOOL;                // one-scan pulse: reset attempted but refused
    udiOccurrences  : UDINT;
END_VAR
VAR
    tonQual         : TON;
    tonHealthy      : TON;
    rtActive        : R_TRIG;
END_VAR

tonQual(IN := xEnable AND xCondition, PT := tOnDelay);
IF tOnDelay = T#0s THEN
    xActive := xEnable AND xCondition;
ELSE
    xActive := tonQual.Q;
END_IF

rtActive(CLK := xActive);
IF rtActive.Q THEN
    udiOccurrences := udiOccurrences + 1;
END_IF

tonHealthy(IN := NOT xActive, PT := tHealthy);
xResetRefused := FALSE;

IF xActive THEN
    xLatched      := TRUE;                 // set dominates reset
    xResetRefused := xResetPulse;          // reset while the condition persists
ELSIF xResetPulse AND xLatched THEN
    IF xResetAllowed THEN
        xLatched := FALSE;
    ELSE
        xResetRefused := TRUE;
    END_IF
ELSIF (NOT xLatching) AND tonHealthy.Q THEN
    xLatched := FALSE;                     // non-latching: clears after the healthy time
END_IF

xFault      := xActive OR xLatched;
xResetReady := xLatching AND xLatched AND (NOT xActive) AND xResetAllowed;
```

For the output `xLatched` to survive power loss, the instance must reside in the platform's retentive or persistent memory area. How retention applies to function block instances differs between platforms.

#### Multi-Fault Manager (16 Faults in a Word)

Manages up to 16 faults with set-dominant latching, group reset, acknowledgment, first-out and reset-ready logic.

```iecst
FUNCTION_BLOCK FB_FaultManager16
VAR_INPUT
    wCond            : WORD;                // qualified conditions, one bit per fault
    wLatchMask       : WORD := 16#FFFF;     // 1 = latching, 0 = non-latching
    xResetPulse      : BOOL;
    xResetAllowed    : BOOL := TRUE;
    xAckPulse        : BOOL;
END_VAR
VAR_OUTPUT
    wActive          : WORD;                // current conditions
    wLatched         : WORD;                // stored faults (declare retentive where needed)
    wUnacked         : WORD;                // faults not yet acknowledged
    wFirstOut        : WORD;                // set of bits captured as first-out
    iFirstOutIdx     : INT := -1;           // lowest bit index in wFirstOut, -1 = none
    xAnyFault        : BOOL;                // any latched or active fault
    xAnyLatched      : BOOL;
    xResetReady      : BOOL;                // latched faults exist, none still active, reset allowed
    xResetRefused    : BOOL;                // pulse: at least one latched fault could not be cleared
    wResetBlockedBy  : WORD;                // bits that were still active during a reset
END_VAR
VAR
    wPrevCond        : WORD;
    wRise            : WORD;
    wPreSet          : WORD;
    i                : INT;
END_VAR

wActive := wCond;
wRise   := wCond AND (NOT wPrevCond);
wPrevCond := wCond;
xResetRefused   := FALSE;
wResetBlockedBy := 16#0000;

// ---- 1. Reset first, so that set dominates later in the same scan ----
IF xResetPulse THEN
    IF xResetAllowed THEN
        wLatched := wLatched AND wCond;            // keep only bits whose condition persists
    END_IF
    wResetBlockedBy := wLatched AND wCond;
    IF (NOT xResetAllowed) OR (wResetBlockedBy <> 16#0000) THEN
        xResetRefused := TRUE;
    END_IF
END_IF
wPreSet := wLatched;                               // latch state after reset, before new sets

// ---- 2. Set (dominant) ----
wLatched := wLatched OR (wCond AND wLatchMask);

// ---- 3. Acknowledge: clear first, then register new events so they are never lost ----
IF xAckPulse THEN
    wUnacked := 16#0000;
END_IF
wUnacked := wUnacked OR wRise;

// ---- 4. First-out ----
IF (wPreSet = 16#0000) AND ((wCond AND wLatchMask) <> 16#0000) THEN
    wFirstOut    := wCond AND wLatchMask;
    iFirstOutIdx := -1;
    FOR i := 0 TO 15 DO
        IF (SHR(wFirstOut, i) AND 16#0001) <> 16#0000 THEN
            iFirstOutIdx := i;
            EXIT;
        END_IF
    END_FOR
END_IF
IF wLatched = 16#0000 THEN
    wFirstOut    := 16#0000;
    iFirstOutIdx := -1;
END_IF

// ---- 5. Summary flags ----
xAnyLatched := (wLatched <> 16#0000);
xAnyFault   := xAnyLatched OR (wActive <> 16#0000);
xResetReady := xAnyLatched AND ((wLatched AND wCond) = 16#0000) AND xResetAllowed;
```

Notes:

- `wLatched AND wCond` on reset implements set dominance for a group reset: only conditions that have cleared are released.
- Faults appearing in the same scan are all captured in `wFirstOut`, and `iFirstOutIdx` reports the lowest index as a documented tie-break.
- `SHR` on a `WORD` and the typing of the `AND` constant may need adaptation on some platforms.
- Non-latching bits (mask bit 0) appear in `wActive` and `xAnyFault` while present, and they never enter `wLatched`.

#### Automatic Retry With Lockout

```iecst
FUNCTION_BLOCK FB_AutoRetry
VAR_INPUT
    xFaulted         : BOOL;               // retryable latched fault present
    xConditionClear  : BOOL;               // underlying condition currently absent
    tRetryDelay      : TIME := T#30s;
    uiMaxRetries     : UINT := 3;
    tStableTime      : TIME := T#10m;      // fault-free time that clears the retry count
    xLockoutReset    : BOOL;               // manual maintenance reset (edge-detected)
END_VAR
VAR_OUTPUT
    xRetryPulse      : BOOL;               // one-scan pulse: feed to the reset path
    xLockout         : BOOL;
    uiRetries        : UINT;
END_VAR
VAR
    tonDelay         : TON;
    tonStable        : TON;
    rtDelay          : R_TRIG;
    rtLockRst        : R_TRIG;
END_VAR

rtLockRst(CLK := xLockoutReset);
xRetryPulse := FALSE;

tonDelay(IN := xFaulted AND xConditionClear AND (NOT xLockout), PT := tRetryDelay);
rtDelay(CLK := tonDelay.Q);

IF rtDelay.Q THEN
    IF uiRetries >= uiMaxRetries THEN
        xLockout := TRUE;                  // automatic recovery stops, latch stays set
    ELSE
        uiRetries   := uiRetries + 1;
        xRetryPulse := TRUE;
    END_IF
END_IF

tonStable(IN := (NOT xFaulted) AND (NOT xLockout), PT := tStableTime);
IF tonStable.Q THEN
    uiRetries := 0;
END_IF

IF rtLockRst.Q THEN
    xLockout  := FALSE;
    uiRetries := 0;
END_IF
```

The retry pulse is an additional reset source for the fault latch. It must be ORed with the conditioned manual reset only for fault classes where automatic recovery is acceptable.

#### Event Log (Circular Buffer)

```iecst
TYPE ST_FaultEvent :
STRUCT
    udiSeq    : UDINT;
    dtStamp   : DT;
    iType     : INT;       // 1=SET 2=CLEAR 3=ACK 4=RESET 5=RESET_REFUSED 6=LOCKOUT
    wCode     : WORD;
    iSource   : INT;       // 1=local button 2=HMI 3=remote 4=auto retry
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_EventLog
VAR_INPUT
    xPush     : BOOL;
    dtNow     : DT;
    iType     : INT;
    wCode     : WORD;
    iSource   : INT;
END_VAR
VAR_IN_OUT
    aLog      : ARRAY[0..49] OF ST_FaultEvent;
END_VAR
VAR_OUTPUT
    uiHead    : UINT;                       // next write position
    udiSeq    : UDINT;                      // running sequence number
END_VAR
VAR
    rtPush    : R_TRIG;
END_VAR

rtPush(CLK := xPush);
IF rtPush.Q THEN
    udiSeq := udiSeq + 1;
    aLog[uiHead].udiSeq  := udiSeq;
    aLog[uiHead].dtStamp := dtNow;
    aLog[uiHead].iType   := iType;
    aLog[uiHead].wCode   := wCode;
    aLog[uiHead].iSource := iSource;
    uiHead := (uiHead + 1) MOD 50;
END_IF
```

This block records one event per scan per instance. When several event types can occur in the same scan, use one instance per event type or a small queue in front of it.

**Example**

A pump with an overload relay, run feedback, a suction pressure switch and a motor temperature relay. It uses the reset conditioner and the fault manager, and restarts only on a new start edge after a valid reset.

```iecst
PROGRAM PRG_PumpFaults
VAR
    // I/O (addresses are examples)
    xPbReset       AT %IX0.0 : BOOL;     // normally open reset pushbutton
    xEStopOK       AT %IX0.1 : BOOL;     // TRUE = emergency stop released
    xOverloadOK    AT %IX0.2 : BOOL;     // TRUE = overload relay healthy (NC contact)
    xMotorTempOK   AT %IX0.3 : BOOL;     // TRUE = thermistor relay healthy
    xRunFb         AT %IX0.4 : BOOL;     // contactor auxiliary contact
    xSuctionOK     AT %IX0.5 : BOOL;     // TRUE = suction pressure healthy
    xCmdRunOut     AT %QX0.0 : BOOL;     // contactor coil

    // HMI and communication signals
    xStartReq      : BOOL;
    xStopReq       : BOOL;
    xHmiResetBit   : BOOL;
    xHmiAuth       : BOOL;
    xHmiAck        : BOOL;
    xDriveCommLost : BOOL;

    // Logic objects (fbFaults should be placed in retentive memory)
    fbReset        : FB_ResetConditioner;
    fbFaults       : FB_FaultManager16;
    tonNoStart     : TON;
    tonNoSuction   : TON;
    rtStart        : R_TRIG;
    wCond          : WORD;
    xResetOK       : BOOL;
    xCmdRun        : BOOL;
END_VAR

// ---- 1. Reset conditioning ----
fbReset(xPbLocal := xPbReset, xHmiReset := xHmiResetBit, xHmiEnabled := xHmiAuth,
        xRemoteReset := FALSE, xRemoteEnabled := FALSE, xOnRelease := TRUE);

// ---- 2. Condition word ----
tonNoStart  (IN := xCmdRun AND (NOT xRunFb),      PT := T#5s);
tonNoSuction(IN := xCmdRun AND (NOT xSuctionOK),  PT := T#3s);

wCond := 16#0000;
IF NOT xOverloadOK  THEN wCond := wCond OR 16#0001; END_IF
IF tonNoStart.Q     THEN wCond := wCond OR 16#0002; END_IF
IF tonNoSuction.Q   THEN wCond := wCond OR 16#0004; END_IF
IF NOT xMotorTempOK THEN wCond := wCond OR 16#0008; END_IF
IF xDriveCommLost   THEN wCond := wCond OR 16#0010; END_IF

// ---- 3. Reset permissive: safe state ----
xResetOK := xEStopOK AND (NOT xCmdRun) AND (NOT xRunFb);

// ---- 4. Latch, acknowledge, first-out ----
fbFaults(wCond := wCond, wLatchMask := 16#000F,       // bit 4 is non-latching
         xResetPulse := fbReset.xResetPulse, xResetAllowed := xResetOK,
         xAckPulse := xHmiAck);

// ---- 5. Run control: start needs a new edge, stop and faults dominate ----
rtStart(CLK := xStartReq);
IF rtStart.Q AND (NOT fbFaults.xAnyFault) AND xEStopOK THEN
    xCmdRun := TRUE;
END_IF
IF xStopReq OR fbFaults.xAnyFault OR (NOT xEStopOK) THEN
    xCmdRun := FALSE;
END_IF

xCmdRunOut := xCmdRun;
```

Design points illustrated:

- The latch drives the stop through `xAnyFault`, so the pump stays off even after the condition clears.
- Reset is accepted only when the pump is stopped and the emergency stop is released.
- Start requires a **new edge**, so a start button held down during a reset cannot start the pump.
- The drive communication fault is non-latching: it stops the pump while present and needs no reset when it clears.
- Stop and fault logic is placed **after** the start logic, so it wins within the scan.

**Output**

Illustrative event sequence (times are example figures, not measured data):

| Time | Event | `wActive` | `wLatched` | First-out index | Result |
| --- | --- | --- | --- | --- | --- |
| 0 s | Pump running, no faults | 0000 | 0000 | -1 | Normal |
| 10.0 s | Overload relay trips | 0001 | 0001 | 0 | Pump stops, fault unacknowledged |
| 25 s | Overload relay cools, contact closes | 0000 | 0001 | 0 | Latch holds, reset available |
| 30 s | E-stop pressed, operator presses and releases reset | 0000 | 0001 | 0 | Reset refused (not in safe state), latch holds |
| 45 s | E-stop released, operator presses and releases reset | 0000 | 0000 | -1 | Latch cleared, pump remains stopped |
| 46 s | Start button has been held since 40 s | 0000 | 0000 | -1 | No start: no new rising edge |
| 50 s | Start released, then pressed | 0000 | 0000 | -1 | Pump runs |
| 60 s | Suction pressure drops | 0000 | 0000 | -1 | 3 s qualification timer running |
| 63 s | Suction fault qualifies | 0004 | 0004 | 2 | Pump stops |
| 63.4 s | Motor temperature relay trips as a consequence | 000C | 000C | 2 (unchanged) | First-out still points to suction pressure (root cause) |
| 90 s | Causes cleared. Operator holds reset for 12 s | 0000 | 000C | 2 | Stuck flag at 10 s, no reset on release |
| 95 s | Operator presses and releases reset normally | 0000 | 0000 | -1 | Both latches cleared, pump remains stopped |
| 120 s | Drive communication lost | 0010 | 0000 | -1 | Pump stops (non-latching), no reset needed |
| 130 s | Communication restored | 0000 | 0000 | -1 | Fault gone, a new start edge is allowed |

Exact values depend on scan timing and timer settings.

---

### HMI, Alarming and Diagnostic Exposure

- Show the **lifecycle state** of each fault (active, cleared awaiting reset, acknowledged) with distinct visual treatment.
- Enable the **reset button only when a reset is possible**, and show a clear "reset ready" indication. When a reset is refused, display the **reason** (condition still present, E-stop pressed, machine not stopped, cooldown running, not authorized).
- Display the **first-out** fault prominently and show later faults as consequences.
- Show the **occurrence count** and time of last occurrence, which reveal chronic problems.
- Show whether a fault is **latching** or **auto-clearing** so operators know whether a reset is expected.
- Log **who** reset, from which source and which faults were cleared. Require a higher access level for sensitive fault classes.
- Show **reset input stuck** and **retry lockout** as explicit diagnostics.
- Keep the acknowledge and reset buttons visually and functionally separate.
- Prevent **alarm floods** by suppressing consequential alarms while a first-out fault is active, while still logging them.

---

### Safety Considerations

- A latch in a standard PLC is **not** a certified safety function. Safety-related stops (emergency stop, guard interlocks, light curtains, safety-rated limits) must be handled by safety relays or safety controllers with certified function blocks.
- Machinery safety standards place requirements on **manual reset** and on **restart prevention**. ISO 13849-1 describes a manual reset function, IEC 60204-1 and ISO 13850 address restart prevention and emergency stop reset, and IEC 62061 and IEC 61508 address the related functional-safety aspects. Verify clause details against the edition in force.
- Common principles: the reset must be a **deliberate manual action**, the reset device is placed where the operator has a view of the danger zone and cannot reach it from inside, and the reset **must not itself start** machine motion.
- Safety relays and safety controllers commonly offer **monitored (falling-edge) manual reset**, so a bridged or taped reset input does not defeat the restart interlock.
- Resetting a safety function should not clear **non-safety** faults implicitly (and vice versa) unless the design states this explicitly.
- Do not use auto-reset or auto-retry for hazardous conditions.
- Any claim of diagnostic coverage or performance level for a reset or latch function requires analysis and validation with the safety hardware. It cannot be assumed from generic standard-PLC code.

---

### Commissioning and Testing

Latching and reset behavior must be proven with deliberate fault injection, including the awkward cases.

| Test | Method | Expected result |
| --- | --- | --- |
| Basic latch | Trigger the fault, then clear the condition | Latch holds, reaction stays in place, display shows "cleared, awaiting reset" |
| Set dominance | Hold reset while the condition is present | Latch stays set, reset refused with reason |
| New edge required | Clear the condition while the reset is held | No reset occurs until a new, valid edge |
| Reset permissives | Attempt reset with E-stop pressed, machine running, or cooldown active | Reset refused, correct reason displayed |
| Taped reset button | Hold the pushbutton for longer than the maximum press time | Stuck diagnostic, no reset at release |
| Shorted reset wire | Bridge the reset input | Stuck diagnostic, no resets accepted |
| Broken reset wire | Disconnect the reset wire | No reset possible (fail-safe), no false resets |
| Reset at power-up | Power up with the reset input held | Input blocked until released |
| Power cycle with latched fault | Cycle power while latched | Retentive latches restored as designed, no automatic clearing |
| Cold start | Perform a memory clear | Documented behavior, conditions re-evaluated on first scans |
| STOP-to-RUN | Switch the CPU from STOP to RUN | Latch state per retention design |
| Download / online change | Change logic with a latched fault present | Latch state per design, no unintended clearing or setting |
| Restart interlock | Hold the start button during reset | No start until a new start edge |
| Reset-and-run attempt | Reset while a persistent fault remains | Fault re-latches, no motion |
| First-out | Create two cascading faults | First-out identifies the earlier one |
| Same-scan faults | Trigger two faults at once | Both captured, tie-break documented and working |
| Non-latching fault | Trigger and clear the condition | Clears after the healthy time, no reset needed |
| Retry limit | Force repeated failure | Retries stop at the limit and lock out |
| Lockout reset | Press the normal reset during lockout | Normal reset ineffective, maintenance reset required |
| HMI reset bit stuck | Hold the HMI reset TRUE | No repeated resets, stuck diagnostic |
| Authorization | Attempt reset from an unauthorized user or source | Rejected and logged |
| Event log | Run the scenarios above | Set, acknowledge, reset and refused events recorded with source |
| Drive reset | Reset a drive fault through the PLC | Correct sequence: stop, reset pulse, ready status, then new start |

Document each setting (delays, limits, permissives, retention choices) with its rationale, and retest after changes to the program, firmware, hardware or retention configuration.

---

### Common Pitfalls and Best Practices

**Pitfalls**

- Using a **reset-dominant** latch for faults, so a held reset hides a present fault.
- **Level-triggered reset** that clears faults whenever the button is held, taped or stuck.
- Resetting by **restarting** the machine, so a reset also triggers motion.
- Stored **run requests** that reappear when the latch clears.
- Latching **everything**, which trains operators to reset reflexively, or latching **nothing**, which hides intermittent problems.
- Combining **acknowledge, silence and reset** into one action.
- Clearing latched faults **automatically at start-up** or on STOP-to-RUN, so a hazardous condition is forgotten.
- Retaining too much, or too little, without having decided which latches must survive power loss.
- Not re-evaluating conditions after a restart, trusting a retained latch to describe present reality.
- Separate set and reset instructions with **unintended order dependence** (last write wins).
- Edge detectors called **conditionally** or twice per scan, missing or duplicating pulses.
- Several writers (PLC and HMI) sharing one status word.
- A reset pulse **too short** for a polled network path.
- Allowing reset while the machine is **not in a safe state**.
- **Unlimited auto-retry** that damages equipment or repeats a hazardous start.
- Missing first-out, so only the last symptom is visible.
- Silent refusal of a reset with no reason displayed.
- Ignoring faults shorter than the scan time that were never captured.
- Resetting the PLC latch without resetting the **device's own** fault memory, or the reverse.
- Treating standard PLC logic as the safety reset function.

**Best practices**

- Keep **active, latched and unacknowledged** state in separate bits and give each fault an explicit reset policy.
- Make fault latches **set-dominant**, with reset conditioned on the absence of the fault.
- Condition every reset request in **one block**: edge detection, minimum and maximum press time, authorization, stuck detection and start-up blocking.
- Prefer a **monitored (release-edge)** reset for physical manual reset devices.
- After a reset, always return to a **stopped, ready** state, and require a new start edge.
- Gate reset with **permissives** (safe state, E-stop released, cooldown elapsed, authorization) and report the missing one.
- Drive the safe reaction from the **latched** state, evaluated before outputs are written in the same scan.
- Decide and document **retention** behavior for power loss, STOP-to-RUN, cold start and download.
- Provide **first-out**, occurrence counters and an event log with sequence numbers and reset sources.
- Bound any auto-retry with a **retry limit, time window and lockout** that needs a manual reset.
- Use a **single writer** for fault status and separate command words for HMI actions.
- Test every path with injected faults, including the "both set and reset" and "held button" cases.

---

### Vendor Implementation Notes

The following is general orientation. Verify names, retention behavior and availability in the documentation for the specific hardware and firmware revision.

- **Siemens (TIA Portal, S7-1200/1500):** Ladder offers set and reset coils as well as `SR` and `RS` flip-flop boxes, and SCL offers `R_TRIG`/`F_TRIG` edge instructions. Retention is configured per data block variable or via the retain memory area, and the startup organization block can be used to run initialization logic and re-evaluate conditions. Behavior of non-retentive data after STOP-to-RUN and after downloads depends on configuration.
- **Rockwell Automation (Studio 5000):** Output Latch (OTL) and Output Unlatch (OTU) retain state and commonly survive power cycles and mode changes, while one-shot instructions (ONS, OSR, OSF) provide edges. Order matters because the last executed instruction wins. The controller fault handler and fault routines can be used to log and react to major faults, and tag values at power-up follow the controller's configuration.
- **CODESYS-based controllers:** Retentive and persistent variable declarations control what survives warm restarts and downloads, and the difference between the two varies between runtimes. The IEC `SR` and `RS` blocks are available in the standard library.
- **Beckhoff (TwinCAT):** Persistent variables can be written to non-volatile storage, and behavior across system restarts and online changes must be verified for the specific version. EtherCAT drives typically expose fault reset in the control word and the fault state in the status word.
- **Drives and remote devices:** Fault reset is commonly a rising-edge bit in the control word, and the drive may stay in a fault state until the bit has been seen as FALSE and then TRUE again. The reset pulse must be long enough for the drive's update cycle.
- **Safety controllers and relays:** Use the certified reset, acknowledge and restart-interlock function blocks or relay features (automatic, manual or monitored start) provided with the safety system, and configure them in the safety engineering tool.

---

### Conclusion

**Conclusion**

Fault latching turns transient symptoms into durable, reviewable events, and reset logic ensures they are cleared only when that is deliberate and safe. A robust design separates the live condition, the stored latch and the acknowledgment state; makes latches set-dominant; conditions reset requests into clean, validated, edge-based pulses with stuck-input detection; and gates reset with permissives such as safe state, released emergency stop, authorization and cooldown. The reset only clears fault state: the machine returns to a stopped state and needs a new start command. Each fault class has a documented policy (non-latching, latching, authorized, bounded auto-retry with lockout), the retention behavior across power loss, mode changes and downloads is decided and tested, and first-out, counters and an event log preserve the evidence. Where a failure could cause serious harm, the stop and reset functions must be implemented with certified safety components and analyzed against the relevant functional-safety standards.

**Related Topics**

- Alarm management, acknowledgment and first-out annunciation
- Fail-safe design and safe-state definition
- Restart interlocks and machine state models
- Retentive memory, startup organization and restart types
- Motor protection, overload handling and starting-frequency limits
- Drive fault handling and control word reset sequencing
- Input plausibility and sensor validation
- Actuator feedback monitoring
- Watchdog and heartbeat logic
- Sequence-of-events recording and time stamping
- Safety relays, monitored reset and safety controller restart functions
- Access control and operator authorization levels