## Ratio Control


### Definition and Core Concept

Ratio control is a multi-loop control architecture in which one process variable (the **wild flow**, or uncontrolled/independent variable) is measured, and a second process variable (the **controlled flow**) is manipulated to maintain a fixed proportional relationship to it. Rather than controlling either flow to an absolute setpoint directly, the system controls the *ratio* $R = \dfrac{F_2}{F_1}$ between them, where $F_1$ is the wild (uncontrolled) flow and $F_2$ is the controlled flow.

This architecture is common wherever two or more streams must be blended, combusted, or reacted in a fixed proportion — fuel-to-air ratio in combustion systems, reagent dosing in water treatment, blending of chemical constituents, and reflux ratio control in distillation columns.

### Key Points

- Ratio control is fundamentally a **feedforward-style** architecture: the wild flow acts as a load disturbance that is measured and compensated for, rather than rejected after it has already affected the controlled variable.
- Unlike cascade control (covered elsewhere in this chapter as a nested master/slave loop structure), ratio control's defining feature is a *multiplicative* relationship between two measured flows, not a serial correction of one controller's output by another.
- The ratio setpoint $R_{sp}$ is typically a slowly changing operator-entered value, while the wild flow $F_1$ can vary rapidly due to upstream demand.
- Accuracy of ratio control depends heavily on the accuracy and dynamic response of both flow measurement instruments; mismatched sensor lag between the two streams introduces transient ratio errors during upsets.

### Architecture Variants

**1. Open-Loop (Uncompensated) Ratio Control**

The wild flow signal $F_1$ is multiplied by the ratio setpoint $R_{sp}$ to directly generate the setpoint for the controlled flow loop:

$$SP_{2} = R_{sp} \times F_1$$

This setpoint is fed into a standard single-loop PID controller on $F_2$, which manipulates a control valve or variable-speed pump to drive the measured $F_2$ to $SP_2$. There is no feedback trim based on the actual achieved ratio — the architecture assumes the flow transmitters and the $F_2$ control loop are accurate enough that computing the target from $F_1$ alone is sufficient.

**2. Closed-Loop (Compensated) Ratio Control**

An additional outer loop measures the *actual* ratio $R_{actual} = F_2 / F_1$ and compares it to $R_{sp}$, generating a trim signal that corrects for instrument drift, valve nonlinearity, or calibration error:

$$e_R = R_{sp} - \dfrac{F_2}{F_1}$$

This error is passed through a ratio-trim controller (usually PI) whose output either adjusts the effective ratio setpoint or biases the $F_2$ flow controller's setpoint. This variant is more robust to sensor and final-control-element inaccuracies but introduces an additional control loop with its own tuning and stability considerations, and division by a small or noisy $F_1$ can cause the computed ratio to become numerically unstable.

### Block Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480" font-family="sans-serif" font-size="14">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Closed-Loop Ratio Control (svg_diagram)</text>


<rect x="40" y="80" width="140" height="50" fill="#e6f0ff" stroke="black" />
<text x="110" y="110" text-anchor="middle">FT-1 (Wild Flow)</text>

<rect x="260" y="80" width="140" height="50" fill="#fff2cc" stroke="black" />
<text x="330" y="105" text-anchor="middle">Ratio Station</text>
<text x="330" y="122" text-anchor="middle">SP2 = Rsp x F1</text>

<rect x="260" y="10" width="140" height="40" fill="#f4f4f4" stroke="black" />
<text x="330" y="34" text-anchor="middle">Rsp (Operator)</text>
<line x1="330" y1="50" x2="330" y2="80" stroke="black" marker-end="url(#arrow)" />
<line x1="180" y1="105" x2="260" y2="105" stroke="black" marker-end="url(#arrow)" />

<rect x="480" y="80" width="140" height="50" fill="#fff2cc" stroke="black" />
<text x="550" y="110" text-anchor="middle">FIC-2 (PID)</text>
<line x1="400" y1="105" x2="480" y2="105" stroke="black" marker-end="url(#arrow)" />

<rect x="700" y="80" width="140" height="50" fill="#e6ffe6" stroke="black" />
<text x="770" y="110" text-anchor="middle">Control Valve</text>
<line x1="620" y1="105" x2="700" y2="105" stroke="black" marker-end="url(#arrow)" />

<rect x="700" y="200" width="140" height="50" fill="#e6e6e6" stroke="black" />
<text x="770" y="230" text-anchor="middle">Process / Header</text>
<line x1="770" y1="130" x2="770" y2="200" stroke="black" marker-end="url(#arrow)" />

<rect x="480" y="200" width="140" height="50" fill="#e6f0ff" stroke="black" />
<text x="550" y="230" text-anchor="middle">FT-2 (Controlled Flow)</text>
<line x1="700" y1="225" x2="620" y2="225" stroke="black" marker-end="url(#arrow)" />

<line x1="550" y1="200" x2="550" y2="130" stroke="black" stroke-dasharray="4,3" marker-end="url(#arrow)" />

<rect x="260" y="200" width="140" height="50" fill="#ffe6e6" stroke="black" />
<text x="330" y="222" text-anchor="middle">Divider</text>
<text x="330" y="240" text-anchor="middle">R_actual = F2/F1</text>
<line x1="480" y1="225" x2="400" y2="225" stroke="black" marker-end="url(#arrow)" />
<line x1="110" y1="130" x2="110" y2="225" stroke="black" />
<line x1="110" y1="225" x2="260" y2="225" stroke="black" marker-end="url(#arrow)" />

<rect x="40" y="320" width="200" height="60" fill="#fff2cc" stroke="black" />
<text x="140" y="345" text-anchor="middle">Ratio Trim Controller (PI)</text>
<text x="140" y="362" text-anchor="middle">eR = Rsp - R_actual</text>
<line x1="330" y1="250" x2="330" y2="300" stroke="black" />
<line x1="330" y1="300" x2="140" y2="300" stroke="black" />
<line x1="140" y1="300" x2="140" y2="320" stroke="black" marker-end="url(#arrow)" />
<line x1="240" y1="350" x2="330" y2="350" stroke="black" />
<line x1="330" y1="350" x2="330" y2="130" stroke="black" stroke-dasharray="4,3" marker-end="url(#arrow)" />
<text x="345" y="345" font-size="12">trim to Ratio Station</text>
</svg>

### Worked Example: Fuel-Air Ratio Control

Consider a combustion process where air flow $F_1$ is the wild variable (set by combustion demand / firing rate) and fuel flow $F_2$ must track it at a stoichiometric or excess-air ratio.

Given:

- Desired ratio: $R_{sp} = 0.06$ (fuel-to-air mass flow ratio)
- Measured air flow: $F_1 = 12{,}000\ \text{kg/h}$

Open-loop setpoint calculation:

$$SP_2 = R_{sp} \times F_1 = 0.06 \times 12000 = 720\ \text{kg/h}$$

The fuel flow controller (FIC-2) then drives measured fuel flow to 720 kg/h using standard PID action. If a closed-loop trim is present and the actual measured fuel flow settles at 705 kg/h due to valve droop, the actual ratio is:

$$R_{actual} = \dfrac{705}{12000} = 0.0588$$



$$e_R = 0.06 - 0.0588 = 0.0012$$

This small positive error is passed to the ratio-trim PI controller, which nudges $R_{sp}$'s effective value upward (or biases $SP_2$ directly) until $R_{actual}$ converges to $0.06$.

**In practice**, ratio control for fuel-air systems is almost always implemented as **cross-limited ratio control** — a safety-driven variant where, during rapid load changes, fuel flow is prevented from leading air flow (to avoid fuel-rich, potentially explosive conditions) and air flow is prevented from lagging too far behind fuel flow. This is achieved with high-select/low-select logic on the fuel and air setpoints, layered on top of the base ratio calculation. [Inference: exact cross-limiting logic and gain settings are unit- and code-specific, e.g., NFPA 85 combustion safety requirements, and vary by installation.]

### Tuning Considerations

- **Wild loop bandwidth**: The controlled-flow loop (FIC-2) must respond faster than the rate of change of the wild flow $F_1$; otherwise the ratio transiently deviates during every load change, even with perfect calibration.
- **Trim loop gain**: The ratio-trim PI controller should be tuned significantly slower than the underlying flow loop (typically 5–10x slower) since it is correcting for slow drift and calibration bias, not rejecting fast disturbances. Aggressive trim tuning can cause the trim loop to fight the primary flow loop's dynamics, producing oscillation.
- **Signal conditioning near zero flow**: In closed-loop ratio schemes, the divider $F_2/F_1$ becomes ill-conditioned as $F_1 \to 0$. Standard practice is to inhibit the ratio-trim calculation below a minimum wild-flow threshold, holding the last valid trim value.
- **Linear vs. square-root flow signals**: If flow transmitters use differential-pressure elements (orifice plates, venturis), the raw signal is proportional to $\sqrt{\Delta P}$, not flow, so square-root extraction must occur before the ratio multiplication/division — an easy source of ratio error if omitted or duplicated.

### Ratio Control vs. Feedforward and Cascade

| Aspect | Ratio Control | Cascade Control | Pure Feedforward |
| --- | --- | --- | --- |
| Structure | Two flows locked by a multiplicative setpoint | Nested master/slave loops correcting the same physical path | Disturbance measured and compensated without any correction loop |
| Primary use case | Blending, combustion, dosing | Loops with fast inner disturbances (e.g., valve positioner inside a temperature loop) | Known, measurable disturbances with a predictable process model |
| Feedback present | Optional (closed-loop variant) | Always (both loops closed) | Typically none (often combined with feedback trim externally) |

### Related Topics

- Cross-limited combustion control and NFPA 85 fuel-air safety interlocks
- Feedforward control and disturbance-model-based compensation
- Cascade control architecture (master/slave loop tuning)
- Flow measurement signal linearization (square-root extraction, turndown considerations)
- Blending control for multi-stream chemical dosing systems
- Override and selector control (high-select/low-select logic)