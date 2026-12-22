## Feedback Loops in FBD


### Introduction and Motivation

A **Function Block Diagram (FBD)** program is a graph of elements (functions, function block instances, variables, constants) joined by directed wires. Most wires carry values forward, from producers to consumers. A **feedback loop** exists when a value flows *backward*: an element's output is wired, directly or through other elements, to an input of an element that precedes it in the data flow, or to itself.

Feedback is not a defect. It is how FBD expresses memory, latching, filtering, integration, accumulation, ramping, and closed-loop behavior. It is also one of the most common sources of subtle FBD bugs, because a feedback wire hides a **delay** (usually one scan), depends on **execution order**, and depends on a **start-up value**.

**Refresher:** The **scan cycle** reads physical inputs into an input image, executes the user program, and writes the output image to the physical outputs. Within the program, a value assigned earlier in the scan is visible to elements evaluated later in the same scan, while an element evaluated *before* the assignment sees the value from the previous scan.

**Key Points**

- A feedback loop makes the dependency graph **cyclic**, so no pure topological execution order exists without a break.
- In a cyclic program, some wire must carry the **previous scan's value**. That wire is the **delay element** of the loop.
- The safest practice is to **break every loop with a named, initialized variable**, so the delay and its position are visible and deterministic.
- Standard blocks (`SR`, `RS`, `CTU`, `TON`, `PID`, integrators) contain their feedback internally and should be preferred to hand-wired loops where one fits.
- The behavior of unbroken loops (compile error, implicit delay, order-dependent break) varies by vendor and version. Verify against your target platform's documentation.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Feedback loop** | A cycle in the wiring: an output eventually feeds back to an earlier input. |
| **Feedback wire** | The specific wire evaluated "backward" (consumer before producer). |
| **Algorithmic (algebraic) loop** | A cycle with no delay or memory element, so a same-scan solution would need simultaneous equations. |
| **Unit delay** | A one-scan delay element, written $z^{-1}$ in discrete-time notation. |
| **Feedback variable** | A named variable placed on the feedback path to store the previous value. |
| **Positive feedback** | Feedback that reinforces the change (latching, regeneration). |
| **Negative feedback** | Feedback that opposes the change (regulation, filtering). |
| **Loop gain** | The product of gains around the loop, which determines stability. |
| **Initial value** | The value of the feedback variable on the first scan. |
| **Windup** | Accumulation in a loop state while an output is saturated. |
| **Closed loop (process)** | A loop that passes through the physical plant and I/O, not just program memory. |

---

### The Formal Model: Cycles in the Dependency Graph

An FBD network is a directed graph $G = (V, E)$. A valid single-pass evaluation order exists if and only if $G$ is acyclic:

$$G \text{ acyclic} \iff \exists \text{ topological order}$$

A feedback loop introduces a cycle:

$$e_1 \to e_2 \to \cdots \to e_n \to e_1$$

To execute, the runtime must **cut** at least one edge, so that edge reads a stored value from the previous scan. Cutting edge $(e_n, e_1)$ means $e_1$ is evaluated first, using the stored output of $e_n$:

$$x_1[k] = f_1\big(x_n[k-1], u[k]\big), \quad x_2[k] = f_2\big(x_1[k]\big), \;\ldots,\; x_n[k] = f_n\big(x_{n-1}[k]\big)$$

where $k$ is the scan index and $u$ are external inputs. Which edge is cut determines where the delay lands, so moving the order moves the delay.

```mermaid
flowchart LR
    E1[e1 evaluated first] --> E2[e2]
    E2 --> E3[e3 evaluated last]
    E3 -. previous-scan value, z^-1 .-> E1
```

#### Minimum Delay Rule

A well-formed loop contains **at least one** unit delay or one stateful block that stores its own state. A loop with zero delay is an algorithmic loop:

$$\text{loop delay} \ge 1 \text{ scan} \quad \Rightarrow \quad \text{well-posed}$$

#### Cut Position and Observable Behavior

Cutting at different wires gives different intermediate values, but the same loop state sequence only if the loop is evaluated consistently every scan. What the **rest of the program** reads depends on the cut:

| Cut position | Effect |
| --- | --- |
| Just before the output element | Output lags the loop computation by one scan. |
| Just after the output element | Output is current. The loop input is one scan old. |
| Inside a stateful block | The block hides the cut. Behavior is documented by the block. |

---

### Taxonomy of Feedback Loops

```mermaid
flowchart TD
    A[Feedback in FBD] --> B[Internal to a standard block]
    A --> C[Explicit feedback variable]
    A --> D[Implicit wire feedback]
    A --> E[Closed loop through the plant]
    B --> B1[SR, RS, CTU, TON, PID]
    C --> C1[Filters, integrators, ramps, state storage]
    D --> D1[Hand-wired seal-in, unbroken loops]
    E --> E1[PID with sensor and actuator]
```

| Category | Where the memory lives | Visibility | Recommendation |
| --- | --- | --- | --- |
| **Internal to a standard block** | Inside the function block instance | Hidden but documented | Preferred |
| **Explicit feedback variable** | A named variable on the loop | Visible | Preferred for custom loops |
| **Implicit wire feedback** | A wire drawn backward, tool decides the cut | Poor | Avoid |
| **Closed loop through the plant** | Physical process and I/O update | Outside the program | Design with scan time in mind |

---

### Positive Feedback: Latching

#### Hand-Wired Seal-In

A start/stop seal-in uses positive feedback. The motor output is fed back to hold itself on:

$$M[k] = \big(Start[k] \lor M[k-1]\big) \land \lnot Stop[k] \land \lnot Overload[k]$$

```mermaid
flowchart LR
    ST[bStart] --> OR1[OR]
    FB[bMotorFb feedback variable] --> OR1
    OR1 --> AND1[AND]
    SP[bStop NOT] --> AND1
    OL[bOverload NOT] --> AND1
    AND1 --> M[bMotor]
    M -.stored for next scan.-> FB
```

Equivalent ST with an explicit, ordered feedback variable:

```iecst
bMotor := (bStart OR bMotorFb) AND NOT bStop AND NOT bOverload;
bMotorFb := bMotor;                // store AFTER computing, read next scan
```

The read of `bMotorFb` occurs before its write in the same scan, so it carries the previous scan's value. The loop has exactly one unit delay.

#### Standard Bistable Alternative

The bistable function blocks `SR` (set-dominant) and `RS` (reset-dominant) contain the feedback internally and make dominance explicit:

```iecst
VAR
    rsMotor : RS;
END_VAR

rsMotor(SET := bStart, RESET1 := bStop OR bOverload);
bMotorRun := rsMotor.Q1;
```

| Property | Hand-wired loop | `RS` / `SR` block |
| --- | --- | --- |
| Dominance on simultaneous set and reset | Implicit in the expression | Named and documented |
| Sensitivity to execution order | Yes | No |
| Start-up value | Depends on the variable's initial value | Block initial value |
| Readability | Requires recognition of the pattern | Standard symbol |

#### Latch With Cause-Cleared Reset

```iecst
rtReset(CLK := bResetPB);
rsFault(SET := bOverload OR bFeedbackLoss,
        RESET1 := rtReset.Q AND NOT bOverload);
bFault := rsFault.Q1;
```

The fault is latched until an edge-triggered reset arrives *and* the cause has cleared. Otherwise `SET` reasserts the fault.

**Key Points**

- Positive feedback with loop gain of 1 or more regenerates itself, which is exactly what a latch needs.
- Use `RS` where stop or fault must win, and `SR` where a set condition must never be lost.
- Latching safety functions must use certified safety logic. A standard block is for functional control.

---

### Negative Feedback: Filters and Smoothing

#### First-Order Low-Pass Filter

A discrete first-order filter feeds the previous output back:

$$y[k] = y[k-1] + \alpha\,\big(x[k] - y[k-1]\big), \qquad 0 < \alpha \le 1$$

Equivalently, $y[k] = (1-\alpha)\,y[k-1] + \alpha\,x[k]$. The loop gain around $y$ is $(1-\alpha)$, so the loop is stable when $|1-\alpha| < 1$, which holds for $0 < \alpha \le 1$ (and for $\alpha < 2$ in a purely mathematical sense, but values above 1 overshoot and are not used for smoothing).

For a scan period $T_s$ and desired time constant $\tau$, a common approximation is:

$$\alpha = \frac{T_s}{\tau + T_s}$$

```mermaid
flowchart LR
    X[fInput x] --> SUB1[SUB]
    YP[fYPrev feedback variable] --> SUB1
    SUB1 --> MUL1[MUL]
    AL[fAlpha] --> MUL1
    MUL1 --> ADD1[ADD]
    YP --> ADD1
    ADD1 --> Y[fOutput y]
    Y -.stored, evaluated last.-> YP
```

```iecst
VAR
    fInput   : REAL;
    fOutput  : REAL;
    fYPrev   : REAL;           // feedback variable
    fAlpha   : REAL := 0.2;
    bInit    : BOOL := TRUE;
END_VAR

IF bInit THEN
    fYPrev := fInput;          // avoid a start-up transient
    bInit  := FALSE;
END_IF

fOutput := fYPrev + fAlpha * (fInput - fYPrev);
fYPrev  := fOutput;            // store AFTER the computation
```

**Key Points**

- Because $\alpha$ depends on $T_s$, the filter's real-time behavior changes if the scan time varies. Run filters in a **fixed-period cyclic task**, or compute $\alpha$ from the measured elapsed time.
- Without initialization, `fYPrev := 0.0` makes the output climb from zero on start-up, which can trigger false alarms.
- The store (`fYPrev := fOutput`) must be ordered *after* the computation and *after* any other reader of `fYPrev` that expects the old value.

---

### Accumulation: Integrators, Ramps, and Totalizers

An integrator or totalizer adds each scan's contribution to a stored state:

$$s[k] = s[k-1] + u[k]\,T_s$$

```iecst
VAR
    fFlow      : REAL;        // [m3/h]
    fTotal     : REAL;        // [m3], the feedback state
    fTs        : REAL;        // scan period [h]
END_VAR

fTotal := fTotal + fFlow * fTs;
```

#### Rate-Limited Ramp

A ramp follows a target but cannot move faster than a maximum rate per scan:

$$y[k] = y[k-1] + \text{clamp}\big(r[k] - y[k-1],\; -\Delta_{max},\; +\Delta_{max}\big)$$

```iecst
fDelta  := LIMIT(-fMaxStep, fTarget - fRamp, fMaxStep);
fRamp   := fRamp + fDelta;      // fRamp is the feedback state
```

#### Hazards of Accumulating Loops

| Hazard | Consequence | Remedy |
| --- | --- | --- |
| **No reset path** | State grows without bound. | Provide an explicit reset input. |
| **Floating-point drift** | Small errors accumulate over long runs. | Periodically recompute, or use integer arithmetic where possible. |
| **Overflow or saturation of integer states** | Wrap or clamp, platform-dependent. | Use `DINT` or `LREAL`, and range-check. |
| **Windup** | State keeps growing while output is saturated. | Clamp the state or use anti-windup. |
| **Variable scan time** | Time-integral is wrong if $T_s$ is assumed constant. | Use a cyclic task, or measure elapsed time. |

---

### Closed-Loop Control Through the Plant

In process control, the feedback path passes through the **physical process** rather than only through program memory.

```mermaid
flowchart LR
    SP[fSetpoint] --> ERR[SUB error]
    PV[fProcessValue] --> ERR
    ERR --> PID1[PID instance]
    PID1 --> LIM[LIMIT 0..100]
    LIM --> AO[fValveCmd]
    AO -.actuator, process, sensor, I/O update.-> PV
```

The error is $e[k] = SP[k] - PV[k]$, and a discrete PID in positional form is commonly written:

$$u[k] = K_p\,e[k] + K_i\,T_s \sum_{j=0}^{k} e[j] + \frac{K_d}{T_s}\big(e[k] - e[k-1]\big)$$

The sums and differences contain program-level feedback (integral state and previous error), which the `PID` block manages internally. The process feedback is outside the program.

**Delays in the closed loop (all add phase lag):**

| Delay source | Typical size |
| --- | --- |
| Input scan and filter | Up to one scan, plus filter time constant |
| Program execution order | Zero to one scan per reversed link |
| Output update | Up to one scan |
| Actuator and process dynamics | Process-dependent, often dominant |
| Sensor and transmitter response | Device-dependent |

Scan-related delay is usually negligible when the process time constant is much longer than $T_s$. A common rule of thumb is that the control task period should be a small fraction (often a tenth or less) of the dominant process time constant. [Inference] This is a guideline, not a requirement, and it should be tuned to the application.

#### Windup and Anti-Windup

If the actuator saturates (valve fully open) while the error persists, the integral state keeps accumulating. When the error finally reverses, the controller stays saturated until the excess integral unwinds. Anti-windup limits or back-calculates the integral. Whether and how the vendor `PID` block implements it varies, so check its documentation.

**Key Points**

- Never implement a process control loop with a hand-wired feedback network if the platform provides a tested `PID` block.
- The loop's behavior depends on the task period, so run control loops in a **fixed-period cyclic task**.
- Always provide a defined output state when the loop is disabled, in manual, or faulted (bumpless transfer where required).

---

### Execution Order and the Delay Position

**Refresher:** Execution order inside an FBD network is set by data dependency, supplemented by tool-specific rules (editor position, explicit order numbers, network sequence). Feedback wires are exactly where dependency gives no answer, so tool rules decide.

Because the position of the unit delay follows the execution order, reordering elements in a loop can change the observable behavior:

| Order | Observable effect |
| --- | --- |
| Loop body runs before the store | Loop sees the previous scan's value, store captures the new one. This is the intended pattern. |
| Store runs before the loop body | Loop reads the value that was *just* stored, so the delay disappears and an algorithmic loop forms. |
| Another reader runs between body and store | It sees the new value, while the loop itself saw the old one. |

```mermaid
sequenceDiagram
    participant R as Reader of fYPrev
    participant B as Loop body
    participant S as Store fYPrev := fOutput
    R->>R: Read fYPrev (value from scan k-1)
    B->>B: Compute fOutput from fYPrev and input
    S->>S: Write fYPrev (value for scan k+1)
    Note over R,S: Intended order: read, compute, store
```

#### Rules for Deterministic Loops

1. Give the **store** assignment the **latest** order number, or place it in the **last network** of the loop.
2. Ensure **every reader** of the old value is ordered **before** the store.
3. Ensure **no other element writes** the feedback variable.
4. Show execution-order numbers during review, and confirm that the only backward read is the declared feedback variable.

---

### Algorithmic Loops: The Case of No Delay

An **algorithmic loop** is a cycle in which every element is a pure function, so there is no stored value to carry a delay. Example: output $y$ depends on $y$ through arithmetic only:

$$y = a + b\,y$$

A same-scan solution would be $y = a/(1-b)$ (for $b \ne 1$), but an FBD runtime executes elements once in some order and does not solve equations. Tool behavior varies:

| Tool behavior | Consequence |
| --- | --- |
| **Compile error or warning** | The programmer must add an explicit delay. |
| **Implicit previous-scan read** | Silent one-scan delay, order-dependent. |
| **Undefined or initial value on first scan** | Start-up transient. |

Fix by inserting an explicit feedback variable, which makes it a difference equation:

$$y[k] = a[k] + b\,y[k-1]$$

This converges for $|b| < 1$ and diverges for $|b| > 1$.

```iecst
fY := fA + fB * fYPrev;         // difference equation, well-posed
fYPrev := fY;
```

---

### Feedback Through Standard Function Blocks

Standard blocks contain feedback internally, which is why they are safe to use without explicit loops.

| Block | Internal feedback | Notes |
| --- | --- | --- |
| `SR`, `RS` | Stored output $Q1$ | Dominance defined by block. |
| `R_TRIG`, `F_TRIG` | Stored previous `CLK` | Produces a one-scan pulse. |
| `CTU`, `CTD`, `CTUD` | Stored count `CV` and previous `CU`/`CD` | Edge-triggered counting. |
| `TON`, `TOF`, `TP` | Stored start time or elapsed time | Updated per call. |
| `PID` (vendor) | Integral state and previous error or process value | Anti-windup behavior varies. |

**Refresher:** A **function block instance** keeps private state. Call each instance exactly **once per scan**, unconditionally, and after the logic that drives its inputs.

#### Loops Around a Standard Block

Wiring a block's own output back to its input adds a *second* feedback on top of the internal one.

**Example: self-resetting counter**

```iecst
ctuCase(CU := bBottle, RESET := bResetCase, PV := 24);
bCaseFull  := ctuCase.Q;
bResetCase := bCaseFull AND bCaseRemoved;     // consumed on the NEXT scan
```

`bResetCase` is computed after the call and read at the next call, so the reset acts one scan late. If the reset were `bCaseFull` alone, the counter would reset itself in the scan after reaching `PV`, making `Q` a one-scan pulse that downstream logic might miss. Add a confirming condition (`bCaseRemoved`) so the reset is intentional.

**Example: timer that restarts itself**

```iecst
tonCycle(IN := NOT tonCycle.Q, PT := T#1S);     // self-feedback on IN
bTick := tonCycle.Q;
```

Here `tonCycle.Q` rises after 1 s, which drives `IN` low in the next scan and resets the timer, producing a one-scan pulse every second plus one scan of reset time. The period is therefore approximately $PT + T_{scan}$ to $PT + 2T_{scan}$, and the pulse width is one scan. [Inference] The exact period depends on how the runtime updates `Q` and `ET`.

---

### Oscillation, Stability, and Chatter

Feedback can produce unwanted oscillation.

#### Chatter Around a Threshold

A comparison that drives its own input flips every scan when the threshold sits at the operating point.

```iecst
// Poor: output feeds back into the comparison and chatters
bValve := fLevel > fLimit;
```

If the valve action changes the level quickly across the limit, the output toggles rapidly. Add a **hysteresis** (deadband) with separate on and off thresholds:

$$Q[k] = \begin{cases} 1 & x[k] > T_{on} \\ 0 & x[k] < T_{off} \\ Q[k-1] & \text{otherwise} \end{cases}, \qquad T_{on} > T_{off}$$

```iecst
IF fLevel > fLimitOn THEN
    bPumpStop := TRUE;
ELSIF fLevel < fLimitOff THEN
    bPumpStop := FALSE;
END_IF                                         // between thresholds: hold (feedback via memory)
```

The hold behavior is itself a feedback loop through `bPumpStop`'s stored value. Many platforms offer a `HYSTERESIS` block as a vendor extension.

#### Stability of Discrete Loops

For a linear loop $x[k] = g\,x[k-1] + u[k]$, the loop is stable when:

$$|g| < 1$$

For $g < 0$ the response alternates in sign each scan, and for $|g| > 1$ it grows without bound. Gains and time steps must be chosen so the *discrete* loop is stable at the actual scan time, which is not the same as stability of the continuous prototype.

| Symptom | Likely cause |
| --- | --- |
| Output alternates every scan | Loop gain negative near $-1$, or a threshold with no hysteresis. |
| Output grows without bound | $|g| \ge 1$ or missing saturation and anti-windup. |
| Slow drift | Floating-point accumulation in an integrator. |
| Output differs after scan-time change | Gains tuned for a different $T_s$. |
| Oscillation in a control loop | Excess gain, dead time in the loop, or order-induced delay. |

```mermaid
stateDiagram-v2
    [*] --> Off
    Off --> On : x above T_on
    On --> Off : x below T_off
    On --> On : T_off <= x <= T_on, hold
    Off --> Off : T_off <= x <= T_on, hold
```

---

### Start-Up, Initialization, and Restart

The first value read by a feedback wire is its **initial value**, which the program must define deliberately.

| Situation | Behavior |
| --- | --- |
| **Cold start** | Variables take declared initial values. |
| **Warm restart** | Retentive variables keep state, non-retentive ones reinitialize. Vendor-specific. |
| **Online change** | Feedback variables may keep or lose state, depending on the platform. |
| **Mode change (manual to auto)** | Loop state may no longer match the plant, so a bump can occur. |
| **Switch to STOP and back to RUN** | Retention depends on the declaration and the platform. |

#### Initialization Practices

- **Declare initial values** for every feedback variable.
- **Preload filters** with the first measured value, rather than zero, to avoid a start-up transient.
- **Preload integrators** with the current output when switching from manual to auto (bumpless transfer).
- **Reset on mode change or fault** when the state is no longer meaningful.
- **Decide retention explicitly.** Resuming a loop state after a power outage can be unsafe if the process moved.

```iecst
// Bumpless transfer: track the output while in manual
IF bManual THEN
    fIntegral := fOutputManual - fProportionalTerm;    // preload so auto starts at the manual output
END_IF
```

---

### Feedback and Conditional Execution

Feedback state advances only when the loop is executed. Skipping the loop freezes its state.

| Skip mechanism | Effect on a feedback loop |
| --- | --- |
| Jump over the network | State frozen, outputs retain previous values. |
| `EN = FALSE` on a block | Block body skipped, internal state frozen, outputs not guaranteed to reset. |
| Call inside a `CASE` branch | State frozen when the branch is inactive, with stale `Q` or `ET`. |
| Task not running | Entire loop frozen. |

**Guidelines**

- Keep loops that must keep running **outside** skippable regions.
- When a loop is deliberately paused, **reset or freeze** its state on purpose, and handle re-entry explicitly (reinitialize, track, or resume).
- Never assume that disabling a loop clears its output. Assign the output a defined value.

---

### Illustration: Loop Anatomy and Delay Placement

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img">
<title>Anatomy of an FBD Feedback Loop (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Anatomy of an FBD Feedback Loop (svg_diagram)</text>
<rect x="30" y="120" width="110" height="44" rx="5" fill="#f2f2f2" stroke="#333333" stroke-width="1.5" />
<text x="85" y="147" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Input x[k]</text>
<rect x="210" y="105" width="130" height="74" rx="5" fill="#dbe9fb" stroke="#333333" stroke-width="1.5" />
<text x="275" y="136" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Loop body</text>
<text x="275" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">y = f(x, yPrev)</text>
<rect x="410" y="120" width="110" height="44" rx="5" fill="#d8f0d8" stroke="#333333" stroke-width="1.5" />
<text x="465" y="147" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Output y[k]</text>
<rect x="590" y="120" width="140" height="44" rx="5" fill="#f2f2f2" stroke="#333333" stroke-width="1.5" />
<text x="660" y="147" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Downstream logic</text>
<rect x="260" y="250" width="160" height="50" rx="5" fill="#fdebc8" stroke="#333333" stroke-width="1.5" />
<text x="340" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Feedback variable</text>
<text x="340" y="290" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">yPrev, unit delay z^-1</text>
<line x1="140" y1="142" x2="208" y2="142" stroke="#333333" stroke-width="1.5" marker-end="url(#fbarr)" />
<line x1="340" y1="142" x2="408" y2="142" stroke="#333333" stroke-width="1.5" marker-end="url(#fbarr)" />
<line x1="520" y1="142" x2="588" y2="142" stroke="#333333" stroke-width="1.5" marker-end="url(#fbarr)" />
<path d="M465,164 L465,275 L422,275" fill="none" stroke="#cc0000" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#fbarr)" />
<text x="560" y="230" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#cc0000">1. store after compute</text>
<path d="M258,275 L230,275 L230,181 L250,181 L250,180" fill="none" stroke="#cc0000" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#fbarr)" />
<text x="140" y="230" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#cc0000">2. read next scan</text>

<text x="390" y="338" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Order per scan: read yPrev, compute y, store y into yPrev.</text>

</svg>

The diagram is schematic and shows the recommended read, compute, store sequence.

---

### Design Patterns for Feedback in FBD

#### Pattern 1: Explicit Feedback Variable

Place a named variable on the feedback path, initialize it, and order the store last. This is the default for any custom loop.

#### Pattern 2: Use a Standard Block Instead

Replace hand-wired latches, edge memories, counters, and timers with `SR`, `RS`, `R_TRIG`, `CTU`, `TON`.

#### Pattern 3: State Variable Owned by One Network

Keep the state variable written in exactly one network. Other networks only read it.

#### Pattern 4: Hysteresis for Threshold Loops

Use separate on and off thresholds with a held output, so a threshold crossing does not chatter.

#### Pattern 5: Saturation and Anti-Windup

Clamp any accumulating state, and clamp or back-calculate the integral when the output saturates:

```iecst
fIntegral := LIMIT(fIntMin, fIntegral + fKi * fTs * fError, fIntMax);
```

#### Pattern 6: Reset and Preload Paths

Give each accumulating loop an explicit reset, and a preload (tracking) input for mode transfers.

#### Pattern 7: Rate Limiting

Bound the change per scan with `LIMIT`, so an abrupt target cannot create a step that excites downstream loops.

#### Pattern 8: Supervisory Watchdog on Loop Outputs

Detect a runaway loop (output pegged, no response to setpoint change for a defined time) with a `TON` watchdog, and drive it to a defined safe or manual state:

```iecst
tonLoopWdg(IN := bAuto AND (ABS(fSetpoint - fProcessValue) > fBand)
                 AND (fOutput >= fOutMax), PT := T#60S);
bLoopSaturatedAlarm := tonLoopWdg.Q;
```

---

### Translating Feedback Between FBD and ST

| FBD feature | ST equivalent |
| --- | --- |
| Feedback variable on a wire | A variable read before it is written in the same scan |
| Store element placed last | A final assignment at the end of the sequence |
| Order number on the store | Statement order |
| Standard block with internal state | Instance call with named parameters |
| Hand-wired latch | `bQ := (bSet OR bQ) AND NOT bReset;` |
| Unit delay | `fPrev := fCurrent;` after use |
| Algorithmic loop | Not expressible without a delay, since ST statements are sequential |

**Example: network to ST in intended order**

```iecst
// 1. read old state, compute
fError   := fSetpoint - fProcessValue;
fIntNew  := LIMIT(fIntMin, fIntState + fKi * fTs * fError, fIntMax);
fOutput  := LIMIT(fOutMin, fKp * fError + fIntNew, fOutMax);

// 2. store state for the next scan
fIntState := fIntNew;
```

Statement order in ST fixes the delay position. If the FBD tool derives a different order, its behavior differs by one scan at the affected link. Use an ST mirror of critical loops during review.

---

### Testing and Debugging Feedback Loops

| Technique | Purpose |
| --- | --- |
| **Scan-by-scan trace** | Record loop signals each scan after a step input, and compare with the difference equation. |
| **Step response test** | Apply a step and check settling, overshoot, and steady-state value. |
| **Initial-value test** | Start from cold and warm restarts, and check the first scans. |
| **Saturation test** | Drive the loop into its limits, and verify windup protection and recovery. |
| **Mode-transfer test** | Switch manual/auto and verify no bump. |
| **Scan-time variation test** | Change the task period, and verify filters and integrators still behave. |
| **Order review** | Display order numbers and confirm read, compute, store sequence. |
| **Fault injection** | Freeze, disconnect, or drift the feedback sensor, and verify watchdogs and safe states. |
| **ST mirror comparison** | Run an ST model alongside the FBD and compare outputs. |

#### Expected Trace for a First-Order Filter

For $\alpha = 0.5$, $y[0] = 0$, and a step input $x[k] = 1$ for $k \ge 1$:

| Scan $k$ | $x[k]$ | $y[k]$ |
| --- | --- | --- |
| 0 | 0 | 0.000 |
| 1 | 1 | 0.500 |
| 2 | 1 | 0.750 |
| 3 | 1 | 0.875 |
| 4 | 1 | 0.9375 |

The output approaches 1 geometrically, with error multiplied by $(1-\alpha) = 0.5$ each scan. A trace that deviates from this sequence reveals an ordering or initialization defect.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Unbroken algorithmic loop | Compile error, or an arbitrary hidden delay | Insert an explicit feedback variable. |
| Store ordered before the loop body | Delay vanishes, loop reads its own new value | Store last, and verify order numbers. |
| Another element writes the feedback variable | State corrupted | Single writer for the state. |
| Uninitialized feedback variable | Start-up transient or false trip | Declare and preload initial values. |
| Hand-wired latch in a crowded layout | Delay lands unpredictably | Use `SR` or `RS`. |
| Threshold comparison with no hysteresis | Output chatters | Add a deadband with held state. |
| Integrator with no limit | Windup, overflow, or drift | Clamp, add anti-windup, add reset. |
| Filter tuned for one scan time but run in a variable-period task | Behavior changes with load | Use a fixed-period cyclic task. |
| Loop in a skippable network or `CASE` branch | Frozen state, stale outputs | Keep loops outside skippable regions. |
| Assuming `EN = FALSE` resets the output | Stale value | Assign a defined output. |
| Counter reset from its own `Q` with no confirmation | Missed `Q` pulse downstream | Add a confirming condition. |
| Resuming retained loop state after power loss | Unsafe or inconsistent restart | Reinitialize or validate before resuming. |
| Mixing mode logic into the loop without tracking | Bump on transfer | Provide tracking or preload. |
| Assuming the tool's implicit loop handling is portable | Porting differences | Break loops explicitly. |
| Ignoring dead time in the plant path | Instability in closed-loop control | Tune with measured dynamics, and reduce gain. |

---

### Design Checklist

| # | Check | Pass criterion |
| --- | --- | --- |
| 1 | Is every loop identified and documented? | Yes, with its purpose and delay. |
| 2 | Is every loop broken by a named variable or standard block? | Yes. |
| 3 | Is every feedback variable initialized deliberately? | Yes. |
| 4 | Is the store ordered after the computation and all old-value readers? | Yes. |
| 5 | Does exactly one element write each feedback variable? | Yes. |
| 6 | Are standard blocks used instead of hand-built loops where possible? | Yes. |
| 7 | Are accumulating states limited, resettable, and protected from windup? | Yes. |
| 8 | Do threshold loops use hysteresis? | Yes. |
| 9 | Is the loop in a fixed-period task where timing matters? | Yes. |
| 10 | Is the loop outside skippable networks, jumps, and conditional branches? | Yes. |
| 11 | Is restart, retention, and mode-transfer behavior defined? | Yes. |
| 12 | Is the loop tested for step response, saturation, and scan-time change? | Yes. |
| 13 | Is a watchdog or supervisory check provided for runaway behavior? | Yes. |
| 14 | Has the loop been mirrored in ST or a trace table and compared? | Yes. |

---

### Practice Exercises

1. **Identify the cut:** For a loop `e1 → e2 → e3 → e1`, list the three possible cut positions, and describe what each downstream reader sees in each case.
2. **Seal-in comparison:** Build a start/stop seal-in with an explicit feedback variable and again with `RS`. Assert start and stop in the same scan, and record the results of each.
3. **Filter implementation:** Implement $y[k] = y[k-1] + 0.2\,(x[k] - y[k-1])$ with a preloaded feedback variable. Predict the first five outputs for a unit step, then verify them with a trace.
4. **Order experiment:** Reorder the store ahead of the loop body, and describe the resulting behavior and the loss of the delay.
5. **Totalizer:** Build a flow totalizer with reset and range protection. Compute how long it takes a single-precision `REAL` totalizer to lose resolution at a given flow rate [Inference] (use the platform's documented `REAL` precision).
6. **Hysteresis design:** Replace a single-threshold level alarm with a hysteresis version. Specify the on and off thresholds for a noisy signal with a peak-to-peak noise of 2 percent.
7. **Windup demonstration:** Simulate a PI loop with a saturated actuator and no anti-windup, then add a clamp, and compare the recovery time.
8. **Bumpless transfer:** Implement manual to auto transfer by preloading the integral, and test it with a nonzero manual output.
9. **Algorithmic loop repair:** Convert $y = a + b\,y$ into a difference equation, and determine the range of $b$ for which it converges.
10. **Scan-time sensitivity:** Run a filter whose $\alpha$ is fixed at design time in a task whose period doubles. Describe the change in effective time constant, and implement a fix that computes $\alpha$ from the measured period.
11. **Self-resetting timer:** Analyze the period and pulse width of a `TON` whose `IN` is driven by `NOT` its own `Q`. State the assumptions about how `Q` updates.
12. **Review:** Take an FBD with an unlabeled backward wire, an uninitialized state, and two networks writing one variable, and produce a defect list with corrections.

---

### Best Practices

- **Name every loop.** Place a named, initialized variable on each feedback path so the delay and its position are visible.
- **Prefer standard blocks** (`SR`, `RS`, `CTU`, `TON`, `PID`) to hand-wired loops when one fits.
- **Order read, compute, store** in that sequence, and verify the store has the latest order number.
- **Use one writer per state variable,** and let other elements only read it.
- **Initialize and preload** feedback variables to a meaningful value, and decide retention across restarts explicitly.
- **Run timing-sensitive loops in a fixed-period cyclic task,** or compute coefficients from the measured period.
- **Add hysteresis** to threshold loops, and **limits and anti-windup** to accumulating loops.
- **Provide reset, tracking, and bumpless-transfer paths** for loops that can be paused, switched, or faulted.
- **Keep loops out of skippable regions,** and give disabled loops a defined output.
- **Comment every intentional delay** with its purpose, so design is distinguishable from accident.
- **Add supervisory watchdogs** that detect saturation, runaway, or lost feedback signals and drive a defined safe state.
- **Test with step inputs, saturation, restart, mode change, and scan-time variation,** and compare against an ST mirror or trace table.
- **Keep safety functions in certified safety logic,** and use standard-logic loops for functional control only.
- **Confirm platform specifics** (unbroken-loop handling, execution-order rules, retention, `PID` internals, `EN`/`ENO` semantics) in the target vendor's documentation.

---

**Conclusion**

A feedback loop in FBD turns a one-way dataflow graph into a cyclic one, and every cyclic program must carry at least one stored value from the previous scan. That stored value is the loop's unit delay, and its position depends on execution order. Well-designed loops make the delay explicit with a named, initialized feedback variable (or hide it inside a standard block), order the read, compute, and store steps deliberately, keep a single writer per state, and protect against chatter, windup, overflow, and drift with hysteresis, limits, and resets. Closed-loop process control adds delays from the input scan, output update, actuator, and process, so loop timing should be tied to a fixed-period task and tuned against the plant's dynamics. Because unbroken-loop handling, execution-order rules, retention semantics, and `PID` internals differ between platforms, confirm them in the target documentation, and keep safety functions in certified safety logic.

**Related Topics**

- Execution order in FBD and CFC order numbering
- FBD networks and signal flow
- Standard function blocks (`SR`, `RS`, `R_TRIG`, `CTU`, `TON`)
- PID control, anti-windup, and bumpless transfer
- Discrete-time filters and difference equations
- Hysteresis, deadband, and alarm limit blocks
- Retentive memory, restart behavior, and initialization
- Task configuration and fixed-period cyclic execution
- Tuning and stability analysis of discrete control loops
- Mirroring and testing graphical logic in Structured Text