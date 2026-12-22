## Bumpless Transfer and Mode Changes


### Prerequisites

Bumpless transfer builds on several earlier ideas. Each is refreshed here before it is used.

- **Process variable (PV):** the measured quantity being controlled, such as temperature, level, flow, or pressure.
- **Setpoint (SP):** the target value for the PV.
- **Controller output (OUT):** the signal sent to the final control element, usually 0–100 %.
- **Error:** $e = SP - PV$ for a reverse acting controller. The sign flips for a direct acting controller.
- **Standard (ideal) PID form:**

$$u(t) = K_c\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\,\frac{de(t)}{dt}\right]$$

where $K_c$ is proportional gain, $T_i$ is integral time, and $T_d$ is derivative time.

- **Integral state:** the accumulated value of the integral term. It is the controller's memory, and it determines where OUT sits when the error is zero.
- **Controller mode:** the operating state of the loop. The common modes are Manual (a person or program sets OUT directly), Auto (the PID algorithm computes OUT from SP and PV), and Cascade (the SP comes from another controller).
- **Anti-windup:** a mechanism that stops the integral state from accumulating while the output is saturated.
- **Discrete-time PID:** the form executed by a PLC at a fixed scan time $T_s$, where the integral becomes a running sum.

**Key Points**

- A **bump** is a sudden, unintended step in OUT (and therefore in the process) at the moment of a mode change, a parameter change, or a startup.
- **Bumpless transfer** is the set of techniques that make the output continuous across such events, so the process sees no disturbance from the switch itself.
- The central idea is simple: before a mode takes control, its internal state must be initialized so that its first output equals the last output of the mode it replaces.

---

### Concrete Example First

A reverse acting temperature loop has run in Manual for an hour. The operator has held OUT at 42 %, and the PV sits at 58 °C. The setpoint is 60 °C. The PID block kept running its calculation in the background without any link to the manual output, and its integral state holds a stale value of 15 %.

The operator switches to Auto.

| Quantity | Value |
| --- | --- |
| Error $e = SP - PV$ | $60 - 58 = 2\ °C$ |
| Proportional term, $K_c = 3$ | $3 \times 2 = 6\ \%$ |
| Stale integral state | 15 % |
| Controller demand on first Auto scan | $6 + 15 = 21\ \%$ |
| Last manual output | 42 % |
| **Step in OUT at the switch** | $21 - 42 = -21\ \%$ |

The heater output drops from 42 % to 21 % in a single scan. The tank cools, the PV falls away from the setpoint, and the integral then needs minutes to rebuild. This is a **bump**.

With bumpless transfer, the integral state would have been initialized to $42 - 6 = 36\ \%$ at the instant of the switch. The first Auto output would have been $6 + 36 = 42\ \%$, identical to the last manual output, and the loop would have continued smoothly.

---

### Why Bumps Matter

| Consequence | Example |
| --- | --- |
| Process upset | A sudden valve movement disturbs flow, pressure, or temperature |
| Product quality loss | A temperature or ratio excursion in a batch |
| Mechanical stress | Water hammer, pump surge, thermal shock |
| Safety trips | A step that pushes PV into an alarm or interlock |
| Operator distrust | Operators avoid using Auto if every switch causes an upset |
| Downstream disturbance | A step in one loop propagates to others |

---

### Where Bumps Come From

A bump appears whenever the output the controller wants to produce differs from the output currently being applied. Typical causes:

| Event | Source of the mismatch |
| --- | --- |
| Manual to Auto | Integral state not aligned with the manual output |
| Auto to Manual | Manual output starts from a value unrelated to the last auto output |
| Local SP to Remote or Cascade SP | New SP differs from the current SP, so the error jumps |
| Cascade to Auto | Secondary SP jumps from the primary's value to the local value |
| Controller selected by a selector | Non-selected controller's state differs from the selected output |
| Parameter change in Auto | $K_c$ or $T_i$ changes while the error is nonzero |
| Action change (direct/reverse) | Sign of the error flips |
| Output limit change | Clamp moves while OUT is inside the old range |
| Power-up or restart | Initial state does not match the field output |
| Sensor fault recovery | PV jumps from a substitute value to the real value |
| Redundant controller changeover | Standby controller's state differs from the active one |
| Tuning set switch (gain scheduling) | New parameters produce a different output for the same state |

```mermaid
flowchart TD
    A[Mode change or event occurs] --> B{Does the new mode's first output equal the last applied output?}
    B -- Yes --> C[Bumpless: process sees no step]
    B -- No --> D[Bump: output steps by the difference]
    D --> E[Process upset, alarms, or product loss]
```

---

### Core Principle: State Initialization

The PID output in the ideal form (proportional on error) is:

$$u = K_c\,e + I + D$$

where $I$ is the integral state and $D$ is the derivative contribution. To make the first output after a switch equal the last output $u_{prev}$, solve for the integral state:

$$I_{init} = u_{prev} - K_c\,e - D$$

When the derivative term is zero or negligible at the instant of transfer, this simplifies to:

$$I_{init} = u_{prev} - K_c\,e$$

The same idea applies to any controller structure: **initialize the stored state so that the algorithm reproduces the previous output.** Different structures store the state in different places, so the formula changes with the structure.

#### Worked Example

A PI controller with $K_c = 2$ switches from Manual to Auto. Last manual output $u_{prev} = 55\ \%$. At the switch, $SP = 80$ and $PV = 76$, so $e = 4$ (reverse acting).

$$I_{init} = 55 - 2 \times 4 = 47\ \%$$

First Auto output: $u = 2 \times 4 + 47 = 55\ \%$, which equals $u_{prev}$.

---

### Technique 1: Integral Tracking (Output Tracking in Manual)

#### Idea

While the loop is in Manual, the PID block continues to calculate, and its integral state is continuously forced to the value that would reproduce the manual output.

#### Rule in Manual Mode (Each Scan)

$$I_k = u_{manual,k} - K_c\,e_k$$

Because this holds on every scan, the instant the mode changes to Auto, $I$ already has the right value.

#### Advantages and Limitations

| Advantages | Limitations |
| --- | --- |
| Transfer is bumpless at any moment | Needs the PID block to execute in Manual |
| Simple and widely supported | Behaves differently if $K_c$ changes during Manual |
| Also keeps the integral bounded (an implicit anti-windup in Manual) | Does not by itself cover setpoint or parameter changes |

---

### Technique 2: Setpoint Tracking (PV Tracking)

#### Idea

Integral tracking aligns OUT. It does not prevent the error from being large when Auto begins. If SP differs from PV at the switch, the proportional term jumps from its Manual-mode value. Setpoint tracking addresses this by forcing the SP to equal the PV while in Manual:

$$SP_k = PV_k \quad \text{(in Manual)}$$

At the moment of transfer, $e = 0$, the proportional term is zero, and the loop starts from rest at the current operating point.

#### Considerations

| Consideration | Explanation |
| --- | --- |
| Operator expectation | The operator sees the SP follow the PV in Manual, then must enter the desired SP after switching |
| Alternative | Retain the operator's SP, but ramp it from the PV to the target after the switch |
| Safety | Starting from $e=0$ avoids an immediate large correction, which suits sensitive processes |

Many control systems provide it as an option, because some plants prefer that the operator's entered SP is preserved.

#### Setpoint Ramp After Transfer

Alternatively, keep the target SP but apply a ramp starting from the PV:

$$SP_{eff,k} = SP_{eff,k-1} + \text{clamp}\left(SP_{target} - SP_{eff,k-1},\ -R\,T_s,\ +R\,T_s\right)$$

with $SP_{eff}$ initialized to the PV at the switch. This gives a smooth approach to the target without a proportional kick.

---

### Technique 3: Back-Calculation (Reset Feedback) Applied to Modes

Back-calculation uses the difference between the output actually applied and the controller's demand to adjust the integral state:

$$I_k = I_{k-1} + \frac{K_c T_s}{T_i}\,e_k + \frac{T_s}{T_t}\left(u_{track,k} - u_{cmd,k}\right)$$

where $T_t$ is the tracking time constant and $u_{track}$ is the output actually applied. If the applied output comes from the operator (Manual), from another controller (a selector), or from a downstream block, the integral state is driven toward the value that reproduces it.

| Use | $u_{track}$ comes from |
| --- | --- |
| Manual mode | Operator's manual output |
| Non-selected controller in a selector | The selected controller's output |
| Controller behind a split-range block | The actual actuator position |
| Controller during a fault or override | The safe or forced output |

The tracking is gradual (time constant $T_t$) and not instantaneous. Use a small $T_t$ (or direct initialization) if the transfer must be exact within a single scan.

---

### Technique 4: Velocity (Incremental) Form

In the velocity form, the controller computes the *change* in output each scan:

$$\Delta u_k = K_c\left[(e_k - e_{k-1}) + \frac{T_s}{T_i}\,e_k + \frac{T_d}{T_s}\,(e_k - 2e_{k-1} + e_{k-2})\right]$$



$$u_k = u_{k-1} + \Delta u_k$$

The stored state **is** the output. In Manual, set $u_{k-1}$ to the manual output. On the switch to Auto, the first calculation starts from $u_{k-1} = u_{manual}$, so the transfer is bumpless by construction.

| Advantages | Limitations |
| --- | --- |
| Bumpless transfer is nearly automatic | Proportional action is integrated, so P-only operation is awkward |
| Natural anti-windup through clamping the output | Harder to inspect the P, I, and D contributions separately |
| Good fit for incremental (raise/lower) actuators | Needs care with the derivative term and noise |

---

### Technique 5: Parameter Change Without a Bump

Changing $K_c$ or $T_i$ in Auto can cause a step in OUT, depending on how the algorithm stores the integral.

#### The Problem

In the form where the integral state stores the *accumulated error* $\int e\,d\tau$ and the output is $K_c[e + \frac{1}{T_i}\int e\,d\tau]$, changing $K_c$ or $T_i$ rescales the stored integral contribution at once. The output steps.

Example: $K_c = 2$ changes to $K_c = 4$ while $e = 3$ and $\int e\,d\tau/T_i = 10$. The output changes from $2(3 + 10) = 26\ \%$ to $4(3 + 10) = 52\ \%$.

#### Remedies

| Remedy | Description |
| --- | --- |
| Store the integral **contribution** (in % of output), not the raw accumulated error | The stored value is then independent of $K_c$ and $T_i$. Only future increments change with the new parameters |
| Rescale the state on a parameter change | Adjust the stored state by the ratio needed to preserve the output |
| Change parameters only in Manual | Operationally simple, but not always practical |
| Ramp the parameter | Move $K_c$ gradually to its new value |

When the integral stores its contribution directly, as in the structured text examples in this reference, a change in $K_c$ changes only the proportional term and the size of future integral increments.

#### Preserving Output on a Gain Change

If the proportional term is $K_c e$ and the integral contribution $I$ is stored directly, then a change from $K_{c,old}$ to $K_{c,new}$ produces a step of $(K_{c,new} - K_{c,old})\,e$ in the proportional term. Compensate by adjusting $I$:

$$I_{new} = I_{old} - (K_{c,new} - K_{c,old})\,e$$

This keeps the total output unchanged at the instant of the change.

---

### Technique 6: Proportional and Derivative Kick Control

Some bumps come from the proportional and derivative terms reacting to a setpoint step.

| Term | Problem | Remedy |
| --- | --- | --- |
| Proportional | A setpoint step produces an immediate jump $K_c\,\Delta SP$ | Setpoint weighting ($b < 1$), or setpoint ramping |
| Derivative | A setpoint step produces a spike in $de/dt$ | Derivative on PV (measurement) only |

Setpoint weighting form:

$$u(t) = K_c\left[b\,SP(t) - PV(t)\right] + \frac{K_c}{T_i}\int_0^t \left[SP(\tau) - PV(\tau)\right]d\tau$$

Derivative on measurement:

$$u_D(t) = -K_c\,T_d\,\frac{dPV(t)}{dt}$$

(for a reverse acting controller; the sign follows the controller action).

These do not fix mode-change bumps, but they reduce the kick that follows a setpoint change made at the same time as the transfer.

---

### Mode Transitions in Detail

#### Manual to Auto

1. During Manual, track the manual output through the integral state (Technique 1).
2. Optionally set $SP = PV$ (Technique 2), or ramp the SP from PV.
3. On the switch, resume the normal algorithm from the initialized state.

#### Auto to Manual

1. At the switch, set the manual output to the **last auto output**.
2. Continue holding that value until the operator changes it.

If the manual output starts from an unrelated value, OUT steps at the instant of the switch.

#### Auto to Cascade (or Local SP to Remote SP)

1. Before the switch, set the secondary's remote SP source to track the secondary's own current SP (or its PV).
2. Initialize the primary's integral state so the primary's output equals the secondary's current SP.
3. Switch the secondary to Cascade.

#### Cascade to Auto

1. The secondary's SP becomes local.
2. Set the local SP to the last remote SP value at the switch.

#### Initialization and Restart

When a PLC starts or a program restarts, controller states default to zero or to retained values. Without handling, the first scan can apply a wrong output.

- Initialize the controller in **Manual** (or in a hold state) with the output equal to the actual field output where known.
- Provide the actuator feedback (position) to initialize the output.
- Retain integral states across warm restarts when appropriate, and reset them on cold starts.

---

### Mode Transition Summary

| Transition | Required action for bumpless transfer |
| --- | --- |
| Manual → Auto | Integral tracks manual output; SP tracks PV or ramps |
| Auto → Manual | Manual output initializes to last auto output |
| Local SP → Remote SP | Remote SP initialized to the local SP, or the integral adjusted to match |
| Remote SP → Local SP | Local SP initialized to the last remote SP |
| Auto → Cascade | Primary output initialized to the secondary's current SP |
| Cascade → Auto | Local SP initialized to the last cascade SP |
| Controller deselected by selector → selected | Tracking through the selector keeps the integral aligned |
| Parameter or tuning set change | Preserve output by rescaling state or storing contribution directly |
| Power-up | Initialize from actuator feedback or start in Manual |
| Failed sensor → recovered sensor | Hold output, then ramp or reinitialize |

```mermaid
stateDiagram-v2
    [*] --> Manual
    Manual --> Auto: Operator switches to Auto
    Auto --> Manual: Operator switches to Manual
    Auto --> Cascade: Remote SP enabled
    Cascade --> Auto: Remote SP disabled
    Manual --> Manual: Output tracks operator value, integral and SP tracking active
    note right of Manual
        Integral state = manual output minus proportional term
        SP follows PV or is ramped after transfer
    end note
    note right of Auto
        Last auto output becomes initial manual output on switch back
    end note
```

---

### Signal Flow for Tracking

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 330" width="740" height="330" font-family="Arial, sans-serif" font-size="13">
<text x="370" y="24" text-anchor="middle" font-weight="bold" font-size="15">Manual/Auto Selector with Integral Tracking (svg_diagram)</text>
<rect x="40" y="70" width="130" height="60" rx="6" fill="#e8f0fe" stroke="#333333" stroke-width="2" />
<text x="105" y="96" text-anchor="middle" fill="#000000">Error</text>
<text x="105" y="114" text-anchor="middle" fill="#000000">e = SP - PV</text>
<line x1="170" y1="100" x2="250" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#arrBT)" />
<rect x="250" y="60" width="170" height="80" rx="6" fill="#fff4e5" stroke="#333333" stroke-width="2" />
<text x="335" y="90" text-anchor="middle" fill="#000000">PID algorithm</text>
<text x="335" y="110" text-anchor="middle" fill="#000000">P + I state + D</text>
<text x="335" y="128" text-anchor="middle" fill="#000000">output u_cmd</text>
<line x1="420" y1="100" x2="500" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#arrBT)" />
<rect x="500" y="60" width="110" height="80" rx="6" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="555" y="95" text-anchor="middle" fill="#000000">Auto / Manual</text>
<text x="555" y="113" text-anchor="middle" fill="#000000">switch</text>
<line x1="610" y1="100" x2="700" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#arrBT)" />
<text x="705" y="92" fill="#000000">OUT</text>
<rect x="460" y="200" width="150" height="50" rx="6" fill="#f3e8fd" stroke="#333333" stroke-width="2" />
<text x="535" y="230" text-anchor="middle" fill="#000000">Manual output</text>
<line x1="535" y1="200" x2="535" y2="142" stroke="#333333" stroke-width="2" marker-end="url(#arrBT)" />
<line x1="460" y1="225" x2="335" y2="225" stroke="#d93025" stroke-width="2" />
<line x1="335" y1="225" x2="335" y2="142" stroke="#d93025" stroke-width="2" marker-end="url(#arrBT)" />
<text x="400" y="217" text-anchor="middle" fill="#d93025">tracking: I = u_manual - Kc e</text>
<line x1="105" y1="130" x2="105" y2="290" stroke="#188038" stroke-width="2" />
<line x1="105" y1="290" x2="640" y2="290" stroke="#188038" stroke-width="2" />
<text x="372" y="284" text-anchor="middle" fill="#188038">SP tracking in Manual: SP = PV (optional)</text>
</svg>

The illustration is schematic and shows the signal paths, not a specific product's internal structure.

---

### Structured Text Implementation

The following IEC 61131-3 function block implements a PI controller with bumpless Manual/Auto transfer, optional setpoint tracking, a setpoint ramp after transfer, and a parameter change compensation. It is a teaching example. A production version also needs derivative action, PV filtering, cascade handling, and alarm handling.

```pascal
FUNCTION_BLOCK FB_PI_Bumpless
VAR_INPUT
    Auto          : BOOL;    // TRUE = automatic, FALSE = manual
    SPTarget      : REAL;    // operator or remote setpoint, engineering units
    PV            : REAL;    // process variable, engineering units
    ManualOut     : REAL;    // manual output, %
    Kc            : REAL;    // controller gain, % per engineering unit (> 0)
    Ti            : REAL;    // integral time, seconds (> 0)
    Ts            : REAL;    // sample period, seconds (> 0)
    OutMin        : REAL;    // output low limit, %
    OutMax        : REAL;    // output high limit, %
    DirectActing  : BOOL;    // TRUE = direct acting, FALSE = reverse acting
    TrackPV       : BOOL;    // TRUE = SP follows PV while in manual
    RampRate      : REAL;    // SP ramp rate after transfer, eng. units per second (0 = no ramp)
END_VAR
VAR_OUTPUT
    OUT           : REAL;    // controller output, %
    SPEff         : REAL;    // effective setpoint used by the algorithm
    Fault         : BOOL;
END_VAR
VAR
    iTerm         : REAL := 0.0;   // integral contribution, % (stored directly)
    e             : REAL;
    uCmd          : REAL;
    iStep         : REAL;
    stepMax       : REAL;
    prevKc        : REAL := 0.0;
    prevAuto      : BOOL := FALSE;
    firstScan     : BOOL := TRUE;
END_VAR

// Parameter validation
IF (Ti <= 0.0) OR (Ts <= 0.0) OR (OutMax <= OutMin) THEN
    Fault := TRUE;
    OUT := OutMin;
    RETURN;
END_IF;
Fault := FALSE;

// First scan after start: begin in a safe state aligned with the manual output
IF firstScan THEN
    SPEff := PV;
    prevKc := Kc;
    firstScan := FALSE;
END_IF;

// Compensate for a gain change in Auto so that OUT does not step
IF Auto AND prevAuto AND (Kc <> prevKc) THEN
    IF DirectActing THEN
        e := PV - SPEff;
    ELSE
        e := SPEff - PV;
    END_IF;
    iTerm := iTerm - (Kc - prevKc) * e;
END_IF;
prevKc := Kc;

// ---------- Manual mode: tracking ----------
IF NOT Auto THEN
    OUT := LIMIT(OutMin, ManualOut, OutMax);

    IF TrackPV THEN
        SPEff := PV;               // error is zero at the moment of transfer
    END_IF;

    IF DirectActing THEN
        e := PV - SPEff;
    ELSE
        e := SPEff - PV;
    END_IF;

    // Integral tracks so that Kc*e + iTerm reproduces the manual output
    iTerm := OUT - Kc * e;
    iTerm := LIMIT(OutMin - OutMax, iTerm, OutMax - OutMin);

    prevAuto := FALSE;
    RETURN;
END_IF;

// ---------- Automatic mode ----------
// Move the effective setpoint toward the target, using a ramp if configured
IF RampRate > 0.0 THEN
    stepMax := RampRate * Ts;
    SPEff := SPEff + LIMIT(-stepMax, SPTarget - SPEff, stepMax);
ELSE
    SPEff := SPTarget;
END_IF;

IF DirectActing THEN
    e := PV - SPEff;
ELSE
    e := SPEff - PV;
END_IF;

iStep := Kc * Ts / Ti * e;
uCmd  := Kc * e + iTerm + iStep;

// Conditional-integration anti-windup
IF uCmd > OutMax THEN
    OUT := OutMax;
    IF iStep < 0.0 THEN
        iTerm := iTerm + iStep;
    END_IF;
ELSIF uCmd < OutMin THEN
    OUT := OutMin;
    IF iStep > 0.0 THEN
        iTerm := iTerm + iStep;
    END_IF;
ELSE
    OUT := uCmd;
    iTerm := iTerm + iStep;
END_IF;

prevAuto := TRUE;

END_FUNCTION_BLOCK
```

**Usage Notes**

- With `TrackPV` TRUE, the effective setpoint equals the PV while in Manual. After the switch to Auto, the setpoint ramps from the PV toward `SPTarget` at `RampRate`, so the transfer starts with zero error and a gentle approach. With `TrackPV` FALSE, the block uses `SPEff` as it was, so the setpoint may differ from the PV at the switch. The integral tracking still removes the output step, but the proportional term then begins from a nonzero error on the first Auto scan.
- The integral contribution is stored directly in percent of output. This makes a change of `Ti` affect only future increments, and the gain-change compensation handles `Kc`.
- The gain compensation keeps the output continuous at the instant of the change. It does not change the later dynamic behavior, which follows the new tuning.
- Switch `DirectActing` only while in Manual, because flipping the sign of the error in Auto produces a step.
- Test the switch in both directions, with the loop at several operating points, before commissioning.

---

### Bumpless Transfer in Special Structures

#### Cascade Control

- **Secondary:** when switched from Local to Cascade, its remote SP must equal its local SP at the instant of the switch, or the primary's output must be initialized to the secondary's current SP.
- **Primary:** when the secondary is in Manual or Local, the primary should track the secondary's SP (and its integral state should follow), so it is ready to take over.

#### Selector and Override Control

Several controllers feed a selector, and only one drives the final element.

- Each non-selected controller tracks the selected output through a **tracking input**.
- When selection changes, the newly selected controller's integral already holds the right value, so the output is continuous.

#### Split-Range Outputs

When one controller drives two actuators, tracking should use the signal that the split-range block reports. The controller's integral then follows the true combined output.

#### Ratio and Feedforward Structures

- **Feedforward added to the PID output:** a change in the feedforward signal moves OUT directly. Turn the feedforward on or off through a ramp, or adjust the PID's integral by the same amount in the opposite direction, so the total is unchanged at the switch.
- **Ratio station:** when the ratio factor or the ratio mode changes, adjust the dependent setpoint using a ramp to avoid a step.

#### Redundant Controllers

A standby controller must receive the active controller's state (integral, output, mode) on every cycle or must track the actual output. After a changeover, the standby then continues from the same output.

---

### Output Rate Limiting as a Safety Net

A **rate limiter** on OUT bounds how fast the output can change:

$$u_{out,k} = u_{out,k-1} + \text{clamp}\left(u_k - u_{out,k-1},\ -R_{max}\,T_s,\ +R_{max}\,T_s\right)$$

It softens any residual bump. It is not a substitute for proper initialization, for two reasons:

- A rate limiter hides state mismatch, so the controller's internal state diverges from the applied output.
- A rate limiter downstream of the PID creates a saturation-like gap that can cause windup unless the PID tracks the limited output (see back-calculation).

[Inference] The usual design is to fix the state initialization first and then add a rate limiter, with tracking, if the process also needs gentle output movement.

---

### Common Test Procedure

1. **Set a baseline.** Run the loop in Auto at a steady operating point and record PV, SP, and OUT.
2. **Test Auto to Manual.** Switch to Manual and confirm that OUT stays at the last auto value with no step.
3. **Hold in Manual.** Change the manual output to a different value, and let the PV settle.
4. **Test Manual to Auto.** Switch to Auto with SP above PV, then with SP below PV, then with SP equal to PV. Confirm OUT is continuous in each case.
5. **Test Local to Remote (or Cascade).** Switch and confirm that the secondary's SP and the output remain continuous.
6. **Test a tuning change in Auto.** Change $K_c$ and $T_i$, and confirm that OUT does not step.
7. **Test restart.** Stop and start the PLC program (warm and cold), and confirm the startup output.
8. **Test selector changeover** where used.
9. **Test at the output limits.** Switch modes while OUT is saturated, to check for combined anti-windup and bumpless behavior.
10. **Record the trends** and document the results.

| Test | Pass criterion |
| --- | --- |
| Auto → Manual | OUT unchanged at the switch |
| Manual → Auto | OUT unchanged on the first Auto scan |
| SP ≠ PV at switch | No step in OUT, proportional behavior follows the configured SP handling |
| Gain change in Auto | No step in OUT |
| Restart | OUT starts at a defined safe or matching value |
| Selector changeover | No step in the final element signal |

---

### Common Pitfalls

- **No tracking in Manual.** The integral holds a stale value and the first Auto scan produces a step.
- **Confusing output continuity with a smooth process.** Even a bumpless transfer can be followed by a large correction if SP differs from PV. Use setpoint tracking or a ramp.
- **Wrong initial output on Auto to Manual.** The manual output must start from the last auto output.
- **Changing tuning parameters in Auto with a raw-error integral state.** A step in OUT results.
- **Flipping direct/reverse action in Auto.** The error sign changes, and OUT steps.
- **Forgetting derivative in the initialization.** If derivative action is active and nonzero at the switch, $I_{init}$ should subtract it, or the derivative state should be initialized to zero change.
- **Ignoring cascade secondaries.** The primary must track the secondary's SP whenever the secondary is not in Cascade.
- **Non-selected controllers that wind up.** Without a tracking input, they hold stale states and cause a bump on selection.
- **Restart behavior.** Default states of zero produce a step at power-up unless the output is initialized from the actuator.
- **Relying on a rate limiter to hide the problem.** The state mismatch remains and can cause windup.
- **Different scaling between the controller and the actuator feedback.** The tracking signal then points to the wrong value.
- **Switching modes during output saturation without tracking.** The output may jump when the integral is realigned.
- **Not testing both directions.** Manual-to-Auto may work while Auto-to-Manual does not.

---

### Checkpoints

**Checkpoint 1.** A PI controller with $K_c = 4$ switches from Manual (OUT = 60 %) to Auto. At the switch, $SP = 50$, $PV = 47$ (reverse acting). What integral state gives a bumpless transfer?

*Answer:* $e = 3$, so $I_{init} = 60 - 4 \times 3 = 48\ \%$. The first Auto output is $4 \times 3 + 48 = 60\ \%$.

**Checkpoint 2.** Why does setting $SP = PV$ during Manual help even when the integral tracks the output?

*Answer:* It makes the error zero at the switch, so the proportional term starts from zero and the loop begins at rest at the current operating point, with no immediate corrective action. Integral tracking alone matches the output, but a nonzero error then drives the PV from the very first scan.

**Checkpoint 3.** A controller changes $K_c$ from 2 to 5 while in Auto with $e = 4$, and the integral contribution is stored directly in percent. By how much should the integral state be adjusted to keep the output unchanged?

*Answer:* $I_{new} = I_{old} - (5 - 2) \times 4 = I_{old} - 12\ \%$.

**Checkpoint 4.** Why is the velocity form said to be bumpless by construction?

*Answer:* The stored state is the output itself. In Manual, the previous output is set to the manual value, so the first calculation in Auto starts from it.

**Checkpoint 5.** A selector chooses between two controllers. What must the non-selected controller do to avoid a bump when it becomes selected?

*Answer:* It must track the selected output through a tracking input, so that its integral state already reproduces the output that is currently applied.

**Checkpoint 6.** After a PLC cold start, a PID block applies 0 % output for the first scan, while the valve was at 70 %. What design change prevents this?

*Answer:* Initialize the controller in Manual with the output set from the actuator feedback (or a known safe value), and resume Auto only after the states are aligned.

**Checkpoint 7.** Why should a rate limiter not be the only defense against bumps?

*Answer:* It hides the mismatch between the controller's state and the applied output, and it can cause windup if the controller does not track the limited output. Proper initialization removes the bump at its source.

**Checkpoint 8.** A loop is switched from Auto to Manual. What should the manual output start from?

*Answer:* The last auto output, so the actuator remains at the same value.

---

**Conclusion**

A bump happens whenever the output a controller wants to produce differs from the output that is currently being applied. Bumpless transfer closes that gap by initializing the controller's state before it takes control: the integral tracks the manual or selected output, the setpoint tracks the PV or ramps from it, gains and parameters change without altering the stored output, and cascades, selectors, and restarts supply the tracking signals they need. Test every mode transition in both directions, at several operating points and at the output limits, and treat rate limiters as a secondary safeguard and not a replacement for proper state initialization.

**Next Steps**

- Anti-windup strategies and their interaction with tracking
- Setpoint weighting and two-degree-of-freedom PID
- Cascade control structure and mode handling
- Override and selector control design
- Split-range control for heating and cooling
- Feedforward control and its switching behavior
- Gain scheduling and bumpless tuning set changes
- PLC restart, retentive data, and safe startup states
- Redundant controller synchronization
- Alarm and mode-change logging for operator accountability