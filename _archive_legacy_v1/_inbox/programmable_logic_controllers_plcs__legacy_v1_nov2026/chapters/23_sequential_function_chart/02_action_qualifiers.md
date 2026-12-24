## Action Qualifiers


### Definition and Purpose

An **action qualifier** is the attribute in an SFC action association that defines **when** and **for how long** an action is active relative to the activity of the step it belongs to. The qualifier is the rule that turns a step's active/inactive state into the action's active/inactive state.

Three refreshers define the surrounding concepts:

- **Sequential Function Chart (SFC)** is an IEC 61131-3 graphical language that describes sequential behavior using steps, transitions, and actions.
- **Step** is a state of the sequence. It is either active or inactive, and its active state is exposed as the step flag `stepname.X`. The elapsed active time is exposed as `stepname.T`.
- **Action** is a Boolean variable or a logic body (ST, LD, FBD, or IL in older editions) that is associated with a step through an **action association**.

An action association consists of a **qualifier**, an **action name**, an optional **indicator variable**, and, for time-based qualifiers, a **duration** of type `TIME`.

**Key Points**

- The step does not execute logic. The action association binds logic to the step, and the qualifier decides when that logic is enabled.
- A qualifier does not change the step. It only changes the **action's** activity.
- Qualifiers fall into three groups: **non-stored** (activity follows the step), **stored** (activity persists beyond the step until reset), and **time-based** (activity depends on a delay or a limit).
- The standard defines the qualifier set and its meaning. Editor support, optional qualifiers, and scan-level timing differ by platform and version, so verify them in the manufacturer's documentation.

---

### Qualifier Reference

| Qualifier | Name | Duration needed | Stored | Summary |
| --- | --- | --- | --- | --- |
| (none) / N | Non-stored | No | No | Active while the step is active |
| S | Set (stored) | No | Yes | Becomes active when the step activates, stays active until an R |
| R | Reset (overriding) | No | n/a | Deactivates a stored action |
| L | Time limited | Yes | No | Active from step activation for the duration, or until the step ends, whichever is first |
| D | Time delayed | Yes | No | Becomes active after the delay, provided the step is still active, and ends with the step |
| P | Pulse | No | No | Active for a single execution when the step activates |
| SD | Stored and time delayed | Yes | Yes | After the delay (if the step is still active), becomes active and stays stored |
| DS | Delayed and stored | Yes | Yes | After the delay (if the step is still active at that time), becomes active and stored |
| SL | Stored and time limited | Yes | Yes | Becomes active at step activation, stored, and ends after the duration |
| P1 | Pulse (rising edge) | No | No | Single execution on step activation (later editions) |
| P0 | Pulse (falling edge) | No | No | Single execution on step deactivation (later editions) |

The core set is **N, R, S, L, D, P, SD, DS, SL**. `P1` and `P0` appear in later editions of IEC 61131-3 and are not supported by every tool. Definitions of SD versus DS are subtle and are described in the platform documentation, so test them rather than assuming.

---

### Qualifier Groups

```mermaid
flowchart TD
    Q["Action qualifiers"] --> NS["Non-stored: N"]
    Q --> ST["Stored: S, R (reset), SD, DS, SL"]
    Q --> TB["Time-based: L, D, SD, DS, SL"]
    Q --> PU["Pulse: P, P1, P0"]
    ST -. "persist beyond step, need R" .-> NS
    TB -. "need a TIME duration" .-> ST
```

| Group | Qualifiers | Defining property |
| --- | --- | --- |
| Non-stored | N | Action activity equals step activity |
| Stored | S, SD, DS, SL (cleared by R) | Action stays active after the step ends |
| Time-limited | L, SL | Action ends after a duration |
| Time-delayed | D, SD, DS | Action starts after a delay |
| Pulse | P, P1, P0 | Action executes for a single scan or event |

---

### Qualifier Behavior in Detail

#### N: Non-Stored

The action is active exactly while the step is active.

$$A_N(t) = X_s(t)$$

where $X_s$ is the step active flag. It is the default when no qualifier is shown. Use it for outputs that should exist only in the state: valve open, motor on, heater enabled.

#### S and R: Set and Reset

An **S** action activates when its step activates and remains active after the step deactivates. An **R** association in some step (possibly a different one) deactivates it.

$$A_S(t) = \begin{cases} 1 & \text{if } X_s \text{ rises (S) and no reset is applied} \\ 0 & \text{if an R association for the same action is active} \end{cases}$$

R overrides S. The pair must name the **same action**. A stored action with no R path stays active across abort, restart (if retentive), and loop-back.

#### L: Time Limited

The action is active from step activation until the duration expires or the step deactivates.

$$A_L(t) = X_s(t)\ \wedge\ (t_{step} < T_L)$$

where $t_{step}$ is the time since the step activated and $T_L$ is the qualifier duration. It is non-stored: if the step ends before $T_L$, the action ends with it.

#### D: Time Delayed

The action becomes active after the delay, provided the step is still active at that time, and it stays active until the step deactivates.

$$A_D(t) = X_s(t)\ \wedge\ (t_{step} \ge T_D)$$

If the step lasts less than $T_D$, the action **never** becomes active.

#### P: Pulse

The action executes once when the step activates. Its active flag lasts for one execution cycle of the SFC evaluation.

$$A_P(k) = X_s(k) \wedge \overline{X_s(k-1)}$$

Use it for one-shot commands: increment a counter, send a start request, log an event. The pulse repeats each time the step is re-entered.

#### P1 and P0: Edge Pulses

`P1` fires on step activation (like P in common implementations), and `P0` fires on step deactivation:

$$A_{P1}(k) = X_s(k) \wedge \overline{X_s(k-1)},\qquad A_{P0}(k) = \overline{X_s(k)} \wedge X_s(k-1)$$

`P0` is useful for exit actions such as clean-up. Where it is not supported, put the exit action on the next step with P.

#### SD: Stored and Time Delayed

After the delay, if the step is still active, the action becomes active and is stored. It then remains active until an R, even after the step ends.

#### DS: Delayed and Stored

The action starts after the delay and is stored, **provided the step is still active at the end of the delay**. A step that ends before the delay expires cancels the pending start. SD and DS are close in meaning, and implementations may differ in how they treat a step that ends exactly at the delay boundary, so verify the exact semantic in the tool documentation.

#### SL: Stored and Time Limited

The action starts when the step activates, is stored, and ends after the duration even if the step is no longer active.

$$A_{SL}(t) = (t - t_{act}) < T_{SL}$$

where $t_{act}$ is the time of step activation. It guarantees a minimum run time regardless of how quickly the step ends. A new activation of the step restarts the timing, and platform behavior for re-entry during a running SL interval should be confirmed.

---

### Timing Diagram

Assume the step becomes active at $t=0$ and inactive at $t=10\ \text{s}$. The delay for D, SD, and DS is 3 s. The limit for L and SL is 4 s. A later R is applied at $t=15\ \text{s}$ for the stored actions.

| Qualifier | Action active during | Notes |
| --- | --- | --- |
| N | 0 to 10 s | Follows the step |
| S | 0 to 15 s | Stored, cleared by R at 15 s |
| L (4 s) | 0 to 4 s | Limited by duration |
| D (3 s) | 3 to 10 s | Delayed start, ends with the step |
| P | One scan at 0 s | Single execution |
| SD (3 s) | 3 to 15 s | Stored after the delay |
| DS (3 s) | 3 to 15 s | Same as SD in this case |
| SL (4 s) | 0 to 4 s | Stored and limited, independent of step end |
| P0 | One scan at 10 s | Falling-edge pulse |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 470" width="860" height="470" font-family="sans-serif" font-size="12">
<title>Action Qualifier Timing (svg_diagram)</title>
<text x="430" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Action Qualifier Timing (svg_diagram)</text>
<line x1="120" y1="40" x2="120" y2="440" stroke="currentColor" stroke-width="1" stroke-dasharray="3 3" />
<line x1="520" y1="40" x2="520" y2="440" stroke="currentColor" stroke-width="1" stroke-dasharray="3 3" />
<line x1="720" y1="40" x2="720" y2="440" stroke="currentColor" stroke-width="1" stroke-dasharray="3 3" />
<text x="120" y="456" text-anchor="middle" font-size="11" fill="currentColor">t = 0 s (step on)</text>
<text x="520" y="456" text-anchor="middle" font-size="11" fill="currentColor">t = 10 s (step off)</text>
<text x="720" y="456" text-anchor="middle" font-size="11" fill="currentColor">t = 15 s (R)</text>

<text x="110" y="64" text-anchor="end" fill="currentColor">Step X</text>

<polyline points="80,70 120,70 120,50 520,50 520,70 800,70" fill="none" stroke="currentColor" stroke-width="2" />

<text x="110" y="104" text-anchor="end" fill="currentColor">N</text>

<polyline points="80,110 120,110 120,90 520,90 520,110 800,110" fill="none" stroke="currentColor" stroke-width="2" />

<text x="110" y="144" text-anchor="end" fill="currentColor">S (R at 15 s)</text>

<polyline points="80,150 120,150 120,130 720,130 720,150 800,150" fill="none" stroke="currentColor" stroke-width="2" />

<text x="110" y="184" text-anchor="end" fill="currentColor">L (4 s)</text>

<polyline points="80,190 120,190 120,170 220,170 220,190 800,190" fill="none" stroke="currentColor" stroke-width="2" />

<text x="110" y="224" text-anchor="end" fill="currentColor">D (3 s)</text>

<polyline points="80,230 190,230 190,210 520,210 520,230 800,230" fill="none" stroke="currentColor" stroke-width="2" />

<text x="110" y="264" text-anchor="end" fill="currentColor">P</text>

<polyline points="80,270 120,270 120,250 130,250 130,270 800,270" fill="none" stroke="currentColor" stroke-width="2" />

<text x="110" y="304" text-anchor="end" fill="currentColor">SD (3 s)</text>

<polyline points="80,310 190,310 190,290 720,290 720,310 800,310" fill="none" stroke="currentColor" stroke-width="2" />

<text x="110" y="344" text-anchor="end" fill="currentColor">SL (4 s)</text>

<polyline points="80,350 120,350 120,330 220,330 220,350 800,350" fill="none" stroke="currentColor" stroke-width="2" />

<text x="110" y="384" text-anchor="end" fill="currentColor">P0</text>

<polyline points="80,390 520,390 520,370 530,370 530,390 800,390" fill="none" stroke="currentColor" stroke-width="2" />

<text x="20" y="425" font-size="11" fill="currentColor">Horizontal scale: 40 px per second. Pulse widths are drawn as one scan, not to scale.</text>

</svg>

**Key Points**

- N, L, D, and P are **non-stored**: their activity ends no later than the step.
- S, SD, DS, and SL are **stored**: they can outlast the step, so every stored action needs a defined end (R or a limit).
- A short step can prevent D, SD, and DS from ever starting.

---

### Interaction of Qualifiers on One Action

One action can be associated with a step several times, and with several steps, each with its own qualifier. Behavior is defined by how the standard combines the association results.

| Case | Behavior |
| --- | --- |
| Same action, S in step A and R in step B | Action is set when A activates and cleared when B activates (the usual pattern) |
| Same action, S and R both active at once | R is overriding, so the action is cleared |
| Same action, N in two different steps | Action is active while either step is active |
| Same action, N in a step and S in another | Action is active if either the N or the stored condition holds |
| Same action, L and N in the same step | Combined activity depends on the tool, so avoid it |

When an action is a Boolean variable, avoid combinations whose result is hard to predict. Separate variables with separate gating are easier to review.

---

### Qualifier Execution Model

For each action association the runtime derives an **action flag** from the qualifier and the step state, then runs the action body when the flag is TRUE.

```mermaid
flowchart TD
    A["Transitions fire, step flags X and T update"] --> B["Evaluate qualifier logic per action association"]
    B --> C["Combine associations per action: stored state, R override"]
    C --> D["Action flag TRUE?"]
    D -->|"Yes"| E["Execute action body"]
    D -->|"No, but flag was TRUE last scan"| F["Final execution with flag FALSE (clean-up), if supported"]
    D -->|"No"| G["Skip action"]
    E --> H["Update indicator variable"]
    F --> H
```

**Timing notes**

- A newly active step normally evaluates its outgoing transition in a **following** scan, so a step lasts at least one scan. A P action on it still runs once.
- Duration qualifiers are measured against the controller's timing, so their resolution is limited by the scan period. A 3 s delay in a 100 ms scan fires within one scan of 3 s.
- The final execution on deactivation, so an action can see its flag go FALSE, is described by the standard, but support varies. Do not rely on it for safety clean-up without confirming it.

**Execution-order consequences**

- Boolean actions are assigned each scan according to the combined flag. A non-stored Boolean action returns to FALSE when its flag clears.
- Action **bodies** that write outputs do not automatically clear them, unless the body handles the FALSE case or the platform performs the final execution.
- Two actions writing the same output depend on action execution order. Write each physical output from one place.

---

### Worked Example: Qualifiers in a Washing Sequence

**Requirements**

1. Open the inlet valve while filling.
2. Start a wash pump 5 s after the wash starts (so the pump runs only when liquid covers it), and stop it when the wash ends.
3. Add detergent with a one-scan pulse at the start of washing.
4. Keep the drain valve open for at least 20 s after draining starts, even if the level switch clears early.
5. Light a "cycle running" beacon from the start of fill until the end of drain, using a stored action.

**Association table**

| Step | Qualifier | Action | Purpose |
| --- | --- | --- | --- |
| S_FILL | N | `A_InletValve` | Valve open while filling |
| S_FILL | S | `A_Beacon` | Beacon on from the start of the cycle |
| S_WASH | P | `A_DosePulse` | One-shot detergent dose |
| S_WASH | D (T#5s) | `A_WashPump` | Pump starts 5 s into the step |
| S_DRAIN | SL (T#20s) | `A_DrainValve` | Drain valve open at least 20 s |
| S_INIT | R | `A_Beacon` | Beacon cleared when idle |
| S_ABORT | R | `A_Beacon` | Beacon cleared on abort |
| S_ABORT | R | `A_DrainValve` | Drain valve stored action cleared on abort |

**Example: Action bodies as flags in Structured Text**

```iecst
// A_InletValve (N): set a command flag
xCmdInlet := TRUE;

// A_DosePulse (P): runs once on entry to S_WASH
iDoseCount := iDoseCount + 1;
xCmdDose   := TRUE;          // cleared by the output layer after the pulse

// A_WashPump (D, T#5s): command flag
xCmdWashPump := TRUE;

// A_DrainValve (SL, T#20s): command flag
xCmdDrain := TRUE;

// A_Beacon (S ... R): Boolean action variable xBeacon
```

**Example: Output gating (outside the SFC)**

```iecst
// One writer per physical output, combining flags with interlocks
xInletValve := xCmdInlet    AND xInletIlkOk;
xWashPump   := xCmdWashPump AND xPumpIlkOk AND NOT xFault;
xDrainValve := xCmdDrain    AND xDrainIlkOk;
xBeaconLamp := xBeacon;
xDosePump   := xCmdDose     AND xDoseIlkOk;

// Clear the pulse flag so it lasts one scan (platform-dependent ordering, test it)
xCmdDose := FALSE;
```

**Output** (hand-derived timeline, assuming a 100 ms scan and the step times given)

| Time | Active step | `A_InletValve` | `A_DosePulse` | `A_WashPump` | `A_DrainValve` | `A_Beacon` |
| --- | --- | --- | --- | --- | --- | --- |
| 0 s | S_FILL | on | off | off | off | on (S) |
| 60 s | S_WASH | off | one scan | off | off | on |
| 65 s | S_WASH | off | off | on (D elapsed) | off | on |
| 180 s | S_DRAIN | off | off | off | on (SL starts) | on |
| 190 s (level switch clears) | S_INIT | off | off | off | on (SL still running) | off (R) |
| 200 s | S_INIT | off | off | off | off (20 s elapsed) | off |

Here the drain valve stays open beyond the end of S_DRAIN because SL is stored. In a real design the drain valve output must still pass the interlock layer, and the SL behavior must be confirmed against the platform.

**Example: D qualifier on a short step**

If S_WASH lasts only 4 s because of a fault transition, `A_WashPump` (D, T#5s) never starts. The pump stays off, which is the desired fail-safe effect for a pump that needs liquid cover. The same rule would silently suppress a D-qualified alarm, so use D only where "never started" is acceptable.

---

### Qualifier Selection Guide

| Need | Suggested qualifier | Remarks |
| --- | --- | --- |
| Output on only during the state | N | Preferred default for clarity and safety |
| Output that must outlast the step, ended by a later step | S with R | Always define the R path, including abort and init |
| One-shot event on entry | P (or P1) | Counter increments, start requests, logging |
| One-shot event on exit | P0 where supported, otherwise P on the next step | Check tool support |
| Fixed-length output regardless of step length | SL | Minimum on-time, such as a flush |
| Fixed-length output that must stop with the step | L | Maximum on-time, such as a dose that cannot exceed the step |
| Start after a settling delay, only if the state persists | D | Pump start, agitator start after fill |
| Start after a delay and then hold | SD or DS | Rare, confirm exact semantics |
| Clear a stored output | R | Place it in init, abort, and every step that ends the use |

**Decision flow**

```mermaid
flowchart TD
    A["Should the action end when the step ends?"] -->|"Yes"| B["Needs a delay or limit?"]
    A -->|"No"| C["Stored: S, SD, DS or SL"]
    B -->|"Neither"| N["N"]
    B -->|"Delay"| D["D"]
    B -->|"Limit"| L["L"]
    A -->|"Single event only"| P["P, P1 or P0"]
    C --> C1["Fixed duration after start?"]
    C1 -->|"Yes"| SL["SL"]
    C1 -->|"No, started after a delay"| SD["SD or DS"]
    C1 -->|"No, immediate"| S["S, with R elsewhere"]
```

---

### Stored Actions and Safety

Stored actions (S, SD, DS, SL) can outlast their step, so they are a common source of latent defects.

| Risk | Cause | Mitigation |
| --- | --- | --- |
| Output stays on after abort | The abort path never executes R | Add R associations in the abort and initial steps for every stored action |
| Output stays on after restart | Retentive stored flag restored on power-up | Define retention explicitly and clear stored actions on initialization |
| Output stays on after a manual step or force | Chart state and stored state disagree | Add a re-initialization procedure that resets all stored actions |
| Two steps race to set and reset | S and R active at once, with R overriding | Review sequences and make set/reset ordering explicit |
| Output driven past a hazard limit | Stored action not interlocked | Gate all physical outputs through an interlock layer |

**Design rules**

1. Prefer **N** wherever the output can follow the state.
2. For every S, SD, DS, or SL action, document **who resets it** and when.
3. Reset all stored actions in the **initial** step and the **abort** step.
4. Do not use stored actions as the only protection for a hazard. Interlocks and trips belong in a separate logic layer.
5. Keep the hazard-related output path independent of SFC state where a risk assessment requires it.

---

### Timing Accuracy and Scan Effects

| Topic | Behavior |
| --- | --- |
| Resolution | Durations are measured in scan increments, so $T_{eff} \approx T_{set} \pm T_{scan}$ |
| Pulse width | A P action lasts one SFC evaluation, which can be shorter than a slow device needs. Latch the pulse in the receiving logic or use SL for a defined width |
| Slow tasks | If the SFC runs in a slower task, qualifier times and pulses have coarser resolution |
| Jitter | An overrunning task adds timing error to L, D, SD, DS, and SL |
| Boundary cases | A step ending within one scan of the delay can produce either outcome, so avoid designs that depend on it |

$$T_{eff} \in \big[\,T_{set},\ T_{set} + T_{scan}\,\big]\ \text{(typical, platform dependent)}$$

**Example: Pulse width mismatch**

An action with P sets a command flag for one 10 ms scan, but a drive requires a 100 ms start pulse. The drive ignores the pulse. The fix is to extend the pulse downstream, for example with a `TP` timer in the output layer, or to use SL with `T#100ms`.

```iecst
tpStart(IN := xCmdStartPulse, PT := T#100ms);
xDriveStart := tpStart.Q;
```

---

### Testing and Commissioning

1. **Test each qualifier with a long and a short step.** For L, D, SD, DS, and SL, hold the step for less than, equal to, and greater than the duration.
2. **Test stored actions across abort and restart.** Trigger an abort while each stored action is active and verify that it clears.
3. **Test S and R together.** Activate both at once and confirm that R overrides.
4. **Test re-entry.** Loop back to a step while a stored or time-limited action is still active, and observe the platform behavior.
5. **Test pulse actions.** Confirm that P executes once per activation, and that downstream logic captures a one-scan pulse.
6. **Test with real scan times.** Measure whether time-based qualifiers match their set values within one scan.
7. **Check indicator variables.** Confirm that they reflect the action state as documented.
8. **Check single writers.** Use the cross-reference to ensure every output has one writer.
9. **Remove forces** and record that none remain.
10. **Record results** with the project and library versions.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Stored action without a reset | Output stays on after the step, abort, or restart | Document and implement R in every ending path |
| D qualifier on a step that may be shorter than the delay | Action never starts, silently | Ensure step duration exceeds the delay, or choose another qualifier |
| L used where a minimum run time is required | Action ends early with the step | Use SL for a guaranteed duration |
| SL used where the action must stop with the step | Output continues after the step ends | Use L, or reset the action explicitly |
| P pulse too short for the device | Command missed | Stretch the pulse downstream or use SL |
| Same action in several steps with mixed qualifiers | Hard-to-predict combined activity | Use separate action variables |
| Two actions writing one output | Order-dependent result | Use flags and a single gating layer |
| Reliance on final-scan clean-up of an action body | Output stuck if the platform does not run the final scan | Clear outputs explicitly in the next step or gating layer |
| Assuming P0, P1, or SD/DS semantics are identical across tools | Behavior differs after migration | Check support and test on the target platform |
| Qualifier time hard-coded in many places | Inconsistent timing, hard changes | Use named `TIME` constants where the tool permits |
| Stored actions used for protection | Hazard protection depends on chart state | Implement protection in independent interlock logic |

---

### Vendor Considerations

Details differ by platform and version, so verify them in the manufacturer's documentation.

| Aspect | Siemens (S7-GRAPH, TIA Portal) | Rockwell (Studio 5000) | CODESYS |
| --- | --- | --- | --- |
| Qualifier model | S7-GRAPH defines its own action types for events and interlocks, which differ from IEC qualifiers | IEC-style qualifiers on SFC actions (such as N, S, R, L, D, P) | N, S, R, L, D, P, SD, DS, SL |
| Edge pulses P1 and P0 | Not applicable in the same form | Verify in the documentation | Verify in the documentation |
| Action body languages | S7-GRAPH syntax | Structured Text | ST, LD, FBD, and others |
| Stored action reset | Event-based actions in the step definition | R qualifier on an action association | R qualifier on an action association |
| Duration constants | Block-specific time entries | `TIME`-style duration or tag | `TIME` literal such as `T#5s` |

---

### Standards and Related Frameworks

- **IEC 61131-3** defines the SFC language, action associations, and the qualifier set.
- **IEC 60848 (GRAFCET)** defines the GRAFCET language from which SFC is derived, including continuous, stored, and event-based action concepts with their own notation.
- **IEC 61512 / ISA-88** define the batch control model whose phases are commonly implemented as SFC steps with qualified actions.
- **PLCopen coding guidelines** give naming and structure recommendations that apply to SFC.
- **IEC 61508 and IEC 61511** apply where SFC logic contributes to safety functions, and may restrict stored actions and require added verification.

**Conclusion**

Action qualifiers decide how a step's activity becomes an action's activity. N follows the step, S and R store and clear, L and D limit and delay, P and its edge variants fire once, and SD, DS, and SL combine storing with timing. Reliable use depends on choosing the least powerful qualifier that does the job, giving every stored action a defined end in the initial and abort paths, checking short-step cases for delayed actions, passing all physical outputs through a single interlock-and-gating layer, and testing with real scan times. Because qualifier support, edge pulse qualifiers, and execution details vary by vendor and version, confirm them in the platform documentation and verify them on the target controller.

**Related Topics**

- Steps, transitions, and action associations in SFC
- SFC branching: selection and simultaneous divergence and convergence
- Step supervision, timeouts, and fault handling patterns
- Abort, hold, and restart strategies for sequences
- Stored action management and reset design
- Pulse stretching, one-shot logic, and edge detection
- Interlocking SFC outputs with permissive and trip logic
- GRAFCET action types (IEC 60848) compared with SFC qualifiers
- Batch phase design with ISA-88 and SFC
- Testing and simulation of sequential control logic