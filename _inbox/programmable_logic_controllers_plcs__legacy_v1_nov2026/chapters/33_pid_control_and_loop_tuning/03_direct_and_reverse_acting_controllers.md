## Direct and Reverse Acting Controllers

### Prerequisites

Direct and reverse action depend on a few earlier ideas. Each is refreshed here.

- **Process variable (PV):** the measured quantity being controlled, such as temperature, level, flow, or pressure.
- **Setpoint (SP):** the target value for the PV.
- **Controller output (OUT, also called CV or MV):** the signal the controller sends to the final control element (valve, heater, drive), usually 0–100 %.
- **Error:** the difference between the setpoint and the PV. The most common convention is $e = SP - PV$.
- **Negative feedback:** the controller must push the PV back toward the setpoint. If it pushes the PV away, the loop is unstable.
- **Process gain (sign and size):** how much the PV changes in steady state per unit change in OUT. A positive gain means more OUT leads to a higher PV. A negative gain means more OUT leads to a lower PV.

**Key Points**

- Whether a controller must be direct or reverse acting is decided by the **process**, not by preference.
- The controller action must be chosen so the loop is a negative feedback loop.

---

### Concrete Examples First

#### Example A: Heating a Tank

A heater element is driven by the controller output. More output means more heat, so temperature rises. The process gain is **positive**.

- PV below SP: the tank is too cold, so the controller must **increase** OUT.
- PV above SP: the tank is too hot, so the controller must **decrease** OUT.

OUT moves **opposite** to the PV. This is a **reverse acting** controller.

#### Example B: Cooling a Tank

A cooling-water valve (air-to-open) is driven by the controller output. More output means more coolant, so temperature falls. The process gain is **negative**.

- PV above SP: the tank is too hot, so the controller must **increase** OUT (more cooling).
- PV below SP: the tank is too cold, so the controller must **decrease** OUT.

OUT moves **in the same direction** as the PV. This is a **direct acting** controller.

#### Example C: Level Control

| Loop | Valve effect of more OUT | Level effect of more OUT | Required action |
| --- | --- | --- | --- |
| Inlet valve (fills tank), air-to-open | Opens | Level rises | Reverse |
| Outlet valve (drains tank), air-to-open | Opens | Level falls | Direct |

The same tank, the same sensor, and the same PID algorithm need **opposite** controller actions depending on which valve is manipulated.

---

### Formal Definitions

**Direct acting controller:** OUT **increases** when PV increases (with SP held constant).

**Reverse acting controller:** OUT **decreases** when PV increases (with SP held constant).

Terminology note: some products and textbooks define "direct" and "reverse" relative to the sign of the error, or label the setting differently (for example "increase/decrease," "heat/cool," or "normal/reverse"). The meaning above, based on how OUT responds to a rising PV, is the most common. Always confirm the definition in the documentation of the specific controller or function block.

```mermaid
flowchart LR
    PVup[PV rises above SP] --> D[Direct acting: OUT increases]
    PVup --> R[Reverse acting: OUT decreases]
    PVdn[PV falls below SP] --> D2[Direct acting: OUT decreases]
    PVdn --> R2[Reverse acting: OUT increases]
```

---

### Illustrations

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" font-family="Arial, sans-serif" font-size="13">
<text x="380" y="24" text-anchor="middle" font-weight="bold" font-size="15">Closed-Loop Signal Flow (svg_diagram)</text>
<text x="20" y="125" fill="#000000">SP</text>
<line x1="45" y1="120" x2="110" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<circle cx="130" cy="120" r="18" fill="#ffffff" stroke="#333333" stroke-width="2" />
<text x="104" y="112" fill="#000000">+</text>
<text x="138" y="158" fill="#000000">−</text>
<line x1="148" y1="120" x2="210" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="152" y="108" fill="#000000">e</text>
<rect x="210" y="85" width="140" height="70" rx="6" fill="#e8f0fe" stroke="#333333" stroke-width="2" />
<text x="280" y="115" text-anchor="middle" fill="#000000">Controller</text>
<text x="280" y="134" text-anchor="middle" fill="#000000">Direct or Reverse</text>
<line x1="350" y1="120" x2="410" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="372" y="110" fill="#000000">OUT</text>
<rect x="410" y="85" width="110" height="70" rx="6" fill="#fff4e5" stroke="#333333" stroke-width="2" />
<text x="465" y="115" text-anchor="middle" fill="#000000">Valve /</text>
<text x="465" y="134" text-anchor="middle" fill="#000000">Actuator</text>
<line x1="520" y1="120" x2="570" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="570" y="85" width="100" height="70" rx="6" fill="#e6f4ea" stroke="#333333" stroke-width="2" />
<text x="620" y="125" text-anchor="middle" fill="#000000">Process</text>
<line x1="670" y1="120" x2="735" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="738" y="110" fill="#000000">PV</text>
<line x1="700" y1="120" x2="700" y2="215" stroke="#333333" stroke-width="2" />
<line x1="700" y1="215" x2="500" y2="215" stroke="#333333" stroke-width="2" />
<rect x="380" y="195" width="120" height="40" rx="6" fill="#f3e8fd" stroke="#333333" stroke-width="2" />
<text x="440" y="219" text-anchor="middle" fill="#000000">Sensor</text>
<line x1="380" y1="215" x2="130" y2="215" stroke="#333333" stroke-width="2" />
<line x1="130" y1="215" x2="130" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="380" y="262" text-anchor="middle" fill="#000000">e = SP − PV (reverse acting convention); the action setting flips the sign of the controller response</text>
</svg>
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 540 330" width="540" height="330" font-family="Arial, sans-serif" font-size="13">
<text x="270" y="24" text-anchor="middle" font-weight="bold" font-size="15">Proportional Response vs PV (svg_diagram)</text>
<line x1="60" y1="280" x2="500" y2="280" stroke="#333333" stroke-width="2" />
<line x1="60" y1="280" x2="60" y2="50" stroke="#333333" stroke-width="2" />
<text x="280" y="312" text-anchor="middle" fill="#000000">PV (engineering units)</text>
<text x="18" y="170" fill="#000000" transform="rotate(-90 18,170)">OUT (%)</text>
<line x1="270" y1="280" x2="270" y2="50" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="270" y="297" text-anchor="middle" fill="#000000">SP</text>
<line x1="60" y1="165" x2="500" y2="165" stroke="#888888" stroke-width="1" stroke-dasharray="5,4" />
<text x="30" y="169" fill="#000000">50</text>
<line x1="100" y1="250" x2="440" y2="80" stroke="#1a73e8" stroke-width="3" />
<text x="380" y="72" fill="#1a73e8">Direct acting</text>
<line x1="100" y1="80" x2="440" y2="250" stroke="#d93025" stroke-width="3" />
<text x="380" y="262" fill="#d93025">Reverse acting</text>
<circle cx="270" cy="165" r="5" fill="#000000" />
</svg>

The second illustration assumes a proportional-only controller with a 50 % bias. At PV = SP both types output the bias. Away from SP, direct acting output rises with PV, and reverse acting output falls with PV.

---

### The Governing Principle

#### Loop Sign Rule

Define the controller as $u = K_c\,(SP - PV)$ and let $K_{proc}$ be the combined steady-state gain of everything between OUT and the measured PV (actuator, process, and sensor/transmitter). Negative feedback requires:

$$K_c \cdot K_{proc} > 0$$

- If $K_{proc} > 0$ (more OUT raises the PV), then $K_c > 0$, which is **reverse acting**.
- If $K_{proc} < 0$ (more OUT lowers the PV), then $K_c < 0$, which in practice is configured as **direct acting**.

Most PLC PID blocks keep the tuning gain positive and use a separate action setting that flips the sign of the error. A unified form uses a sign factor $s$:

$$e = s\,(SP - PV), \qquad s = \begin{cases} +1 & \text{reverse acting} \\ -1 & \text{direct acting} \end{cases}$$

The parallel PID law with this error is:

$$u(t) = K_c\left[e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\,\frac{de(t)}{dt}\right]$$

If the derivative acts on the measurement only (to avoid a kick on setpoint changes), the derivative term must carry the action sign too:

$$u_D(t) = -s\,K_c\,T_d\,\frac{dPV(t)}{dt}$$

**Key Points**

- Flipping the action must flip the sign of the proportional, integral, **and** derivative contributions together. Block implementations do this automatically. Hand-written code must do it deliberately.
- $K_{proc}$ includes the sign contributions of the **valve fail action**, positioner action, analog output scaling, and transmitter span direction, not only the physical process.

---

### Sources of Sign Inversion in the Loop

To find the sign of $K_{proc}$, trace the signal from the controller output to the PV and count inversions.

| Element | Non-inverting | Inverting |
| --- | --- | --- |
| Final element | Air-to-open valve (more OUT, more opening) | Air-to-close valve (more OUT, less opening) |
| Analog output scaling | 4–20 mA maps to 0–100 % | Reverse scaled (20–4 mA maps to 0–100 %) |
| Positioner | Direct-acting | Reverse-acting |
| Process | Energy or material added raises PV | Energy or material added lowers PV |
| Transmitter | Higher PV gives higher signal | Reverse-ranged transmitter |

An **even** number of inversions gives a positive $K_{proc}$, so the controller is reverse acting. An **odd** number gives a negative $K_{proc}$, so the controller is direct acting.

---

### Loop Action Reference Table

| Application | Final element | Effect of more OUT on PV | Controller action |
| --- | --- | --- | --- |
| Heating with steam valve | Air-to-open (fail closed) | PV rises | Reverse |
| Heating with steam valve | Air-to-close (fail open) | PV falls | Direct |
| Cooling with chilled-water valve | Air-to-open | PV falls | Direct |
| Cooling with chilled-water valve | Air-to-close | PV rises | Reverse |
| Flow control, valve in the line | Air-to-open | Flow rises | Reverse |
| Level control, inlet valve | Air-to-open | Level rises | Reverse |
| Level control, outlet valve | Air-to-open | Level falls | Direct |
| Pressure control, supply valve into vessel | Air-to-open | Pressure rises | Reverse |
| Pressure control, vent/relief valve | Air-to-open | Pressure falls | Direct |
| Motor speed via VFD | Drive speed reference | Speed rises | Reverse |

**Design order:**

1. Choose the valve fail position for process safety (for example, a steam valve to a reactor usually fails closed).
2. Determine the sign of $K_{proc}$ with that hardware.
3. Set the controller action to give negative feedback.

---

### Worked Examples

#### Worked Example 1: Identifying Action from a Manual Step Test

With the controller in **Manual** and the process steady:

| Observation | Value |
| --- | --- |
| OUT before | 40 % |
| OUT after | 45 % |
| PV before | 60.0 °C |
| PV after (steady state) | 63.0 °C |

$$K_{proc} = \frac{\Delta PV}{\Delta OUT} = \frac{63.0 - 60.0}{45 - 40} = +0.6\ \frac{°C}{\%}$$

The gain is positive, so the controller must be **reverse acting**.

#### Worked Example 2: Identical Magnitude, Opposite Action

Both loops use $K_c = 2\ \%/°C$, $T_i = 30\ \text{s}$, $T_s = 1\ \text{s}$, $SP = 70\ °C$, and the PI form with $e = s\,(SP - PV)$.

| Loop | Action | PV | Error | Proportional term | Integral step | Output |
| --- | --- | --- | --- | --- | --- | --- |
| Heater | Reverse | 65 °C | $+5$ | 10.0 % | 0.33 % | about 10.3 % (more heat) |
| Cooler | Direct | 75 °C | $+5$ | 10.0 % | 0.33 % | about 10.3 % (more cooling) |

The tuning is the same. Only the error sign convention changes, and each loop moves its actuator in the direction that corrects the deviation.

#### Worked Example 3: Consequence of the Wrong Action

A heater loop is mistakenly set to **direct acting** with $SP = 70\ °C$ and $PV = 65\ °C$:

- Error is $PV - SP = -5$, so the proportional term is $-10\ \%$.
- OUT is clamped to 0 %, so the heater turns **off**.
- The tank cools further, the error becomes more negative, and OUT stays at 0 %.

If instead the PV rises above SP, the error turns positive and OUT increases to 100 %. This heats the tank further, which is **positive feedback**. The PV runs away from the setpoint until it hits a physical limit or a safety interlock.

**Key Points**

- Wrong action does not cause slow oscillation, as poor tuning does. It typically drives OUT to a limit (0 % or 100 %) and holds it there.
- Integral action accelerates the saturation because the integral term accumulates in the wrong direction.

---

### Structured Text Implementation

The following IEC 61131-3 function block shows a PI controller with a selectable action and clamping-based anti-windup. It is intended as a teaching example. Production code should also include bumpless transfer, output tracking, and derivative handling as required.

```pascal
FUNCTION_BLOCK FB_PI_Action
VAR_INPUT
    Enable       : BOOL;   // TRUE = automatic mode
    SP           : REAL;   // setpoint, engineering units
    PV           : REAL;   // process variable, engineering units
    Kc           : REAL;   // controller gain, % per engineering unit (> 0)
    Ti           : REAL;   // integral time, seconds (> 0)
    Ts           : REAL;   // sample period, seconds (> 0)
    DirectActing : BOOL;   // TRUE = direct acting, FALSE = reverse acting
    OutMin       : REAL;   // typically 0.0
    OutMax       : REAL;   // typically 100.0
END_VAR
VAR_OUTPUT
    OUT   : REAL;
    Error : REAL;
END_VAR
VAR
    iTerm : REAL := 0.0;   // accumulated integral contribution, %
    iStep : REAL;
    uRaw  : REAL;
END_VAR

// Guard against disabled state and invalid parameters
IF (NOT Enable) OR (Ti <= 0.0) OR (Ts <= 0.0) THEN
    iTerm := 0.0;
    OUT   := OutMin;
    Error := 0.0;
    RETURN;
END_IF;

// Action selection: flips the sign of the error and therefore of P and I terms
IF DirectActing THEN
    Error := PV - SP;
ELSE
    Error := SP - PV;
END_IF;

iStep := Kc * Ts / Ti * Error;
uRaw  := Kc * Error + iTerm + iStep;

// Clamp output; integrate only when doing so does not push further into saturation
IF uRaw > OutMax THEN
    OUT := OutMax;
    IF iStep < 0.0 THEN
        iTerm := iTerm + iStep;
    END_IF;
ELSIF uRaw < OutMin THEN
    OUT := OutMin;
    IF iStep > 0.0 THEN
        iTerm := iTerm + iStep;
    END_IF;
ELSE
    OUT   := uRaw;
    iTerm := iTerm + iStep;
END_IF;

END_FUNCTION_BLOCK
```

**Usage Notes**

- Keep $K_c$ positive and use `DirectActing` to choose the action. Entering a negative gain in a block that also has an action setting can cancel the intended action. Behavior varies by block, so check the documentation.
- Change the action only while the loop is in **Manual**. A sudden sign flip while in Auto causes an abrupt output jump.
- If the action is derived from a parameter (for example, a recipe or a valve-type setting), include a commissioning check that the resulting action matches the loop's design.

---

### Vendor Configuration Notes

[Unverified] The parameter names below are recalled from vendor documentation and can differ by product, software version, and firmware. Confirm them in the current manual before use.

| Platform | Typical way action is set |
| --- | --- |
| Rockwell Logix PID instruction | A control-action bit selects whether the error is calculated as $SP - PV$ (reverse) or $PV - SP$ (direct) |
| Rockwell function-block PID (for example, PIDE) | A direction or action parameter in the configuration |
| Siemens TIA Portal PID_Compact | An "Invert control logic" option in the controller configuration |
| CODESYS and IEC-library PID blocks | A direct/reverse input, a sign-inverted gain, or a separate "reverse" input, depending on the library |
| Standalone loop controllers | A "Direct/Reverse" or "Heat/Cool" parameter |

---

### Split-Range and Cascade Cases

#### Split-Range (Heating and Cooling from One Controller)

One controller output drives two valves:

- OUT 0–50 % opens the cooling valve from 100 % open down to 0 % (reverse-scaled).
- OUT 50–100 % opens the heating valve from 0 % up to 100 % open.

Because more OUT eventually means more heat, the overall controller is **reverse acting** with respect to temperature. The cooling valve's reverse scaling is handled in the output scaling, not by changing the controller action.

#### Cascade Control

Each controller in a cascade is configured independently.

- The **secondary (inner)** controller's action follows the effect of its own valve on its own PV (for example, jacket temperature).
- The **primary (outer)** controller's action follows the effect of the **secondary's setpoint** on the primary PV (for example, reactor temperature).

For a reactor heated by a jacket: raising the jacket setpoint raises the reactor temperature, so the primary is reverse acting.

---

### Commissioning and Troubleshooting

```mermaid
flowchart TD
    A[Start: identify the control loop] --> B[Place controller in Manual]
    B --> C[Make a small step change in OUT]
    C --> D{Does PV increase in steady state?}
    D -- Yes --> E[Process gain is positive]
    D -- No --> F[Process gain is negative]
    E --> G[Set controller to Reverse Acting]
    F --> H[Set controller to Direct Acting]
    G --> I[Verify with a small SP step in Auto]
    H --> I
    I --> J{PV moves toward SP without OUT saturating?}
    J -- Yes --> K[Action is correct; proceed to tuning]
    J -- No --> L[Recheck valve fail action, scaling, and error sign]
    L --> B
```

**Procedure**

1. Confirm the process is steady and the loop is in Manual.
2. Record the PV, then make a small OUT step (for example, 5 %) that is safe for the process.
3. Wait for the PV to settle (or at least for its direction to be clear) and record the direction of change.
4. Set the action using the loop sign rule.
5. Return to Auto with the setpoint equal to the current PV, then apply a small setpoint step and confirm the PV moves toward the new setpoint.

**Symptoms of Wrong Action**

| Symptom | Likely explanation |
| --- | --- |
| OUT goes to 0 % or 100 % and stays there | Positive feedback driving the output into saturation |
| PV moves away from SP after a setpoint change | Action opposite to the process requirement |
| Loop works at one valve configuration but fails after valve replacement | Valve fail action or positioner action changed |
| Loop worked until an I/O module or scaling edit | Analog output or transmitter scaling inverted |
| PV responds the wrong way only in Manual-to-Auto transfer | Output tracking or bumpless-transfer logic using a mismatched sign |

**Preventive Measures**

- Document the valve fail action and the required controller action together in the loop sheet.
- Add a **deviation alarm** ($|SP - PV|$ beyond a threshold for a set time) to catch a wrong-action loop quickly.
- Add an **output saturation timer alarm** (OUT at a limit for longer than a set time).
- Include the action check in the loop's commissioning checklist, and repeat it after any change to the valve, positioner, or analog I/O scaling.

---

### Common Pitfalls

- **Confusing process action with controller action.** A direct-acting *process* (more OUT raises PV) needs a *reverse* acting controller. The names refer to different things, so be explicit about which one is meant.
- **Ignoring fail action.** Swapping an air-to-open valve for an air-to-close valve inverts the loop sign.
- **Double inversion.** Reverse-scaling the analog output and also setting a reversed controller action can cancel each other. Count every inversion.
- **Negative gain plus action flag.** Using both can cancel the intended action in some blocks.
- **Flipping action online.** Doing so in Auto causes an output step and can upset the process.
- **Assuming "reverse" means "wrong" or unusual.** Reverse acting is the most common configuration for flow, heating, and fill-type loops with air-to-open valves.

---

### Checkpoints

**Checkpoint 1.** A steam valve (air-to-close, fails open) heats a heat exchanger. What controller action is required?

*Answer:* More OUT closes the valve, so less steam and lower temperature, giving a negative $K_{proc}$. The controller must be **direct acting**.

**Checkpoint 2.** A level loop uses an air-to-open outlet valve. The level is above SP. Should OUT rise or fall?

*Answer:* OUT should **rise** to drain faster, so the controller is **direct acting**.

**Checkpoint 3.** A reverse acting controller has $SP = 50$, $PV = 54$, and $K_c = 1.5$ (proportional only, bias 40 %). What is OUT?

*Answer:* $e = SP - PV = -4$, so $OUT = 40 + 1.5 \times (-4) = 34\ \%$. OUT decreases when PV is above SP, as expected.

**Checkpoint 4.** After replacing a control valve, a flow loop immediately drives OUT to 100 % and the flow collapses. What is the most likely cause?

*Answer:* The new valve probably has the opposite fail action (or positioner action) from the old one, so $K_{proc}$ flipped sign. The controller action must be switched, or the valve configuration corrected.

---

**Conclusion**

Direct and reverse action is a sign-matching requirement. The controller must respond opposite to the combined sign of the actuator, process, and sensor so that every deviation produces a corrective move. Determine the sign with a Manual step test, count inversions from valve, scaling, and positioner, set the action once, and verify it before tuning.

**Related Topics**

- Process gain, time constant, and dead time identification (step tests)
- Proportional, integral, and derivative term behavior
- Integral windup and anti-windup strategies
- Bumpless transfer and output tracking
- Manual/Auto/Cascade mode handling in PID blocks
- Split-range and heating/cooling control
- Cascade, ratio, and feedforward control signs
- Valve selection: fail-safe position, positioners, and characteristics
- Analog I/O scaling and transmitter ranging
- Loop alarming: deviation and saturation alarms
- Tuning methods (Ziegler–Nichols, Cohen–Coon, lambda tuning)