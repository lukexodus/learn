## Valve Characterization and Stiction


### Overview

A **control valve** is the final control element in most process loops. Its behavior determines how well any controller, whether PID, cascade, or model-based, can regulate the process. Two valve properties dominate loop performance:

- **Valve characteristic**: the relationship between valve stem position (or controller output) and the flow that results. A nonlinear characteristic makes the effective process gain change with operating point.
- **Stiction (static friction)**: a nonlinear friction effect that makes the stem stick, then jump, instead of moving smoothly. It causes limit cycles, poor setpoint tracking, and excessive actuator wear.

A refresher on the baseline: a **PID controller** computes an output signal (0 to 100 percent) from the error between setpoint and process variable. The controller assumes that a change in output produces a proportional, smooth, repeatable change in the manipulated flow. Characterization addresses the "proportional" assumption. Stiction compensation and diagnosis address the "smooth and repeatable" assumption.

**Key Points**

- The **inherent characteristic** is measured at constant pressure drop. The **installed characteristic** is what the process actually sees and differs because pressure drop varies with flow.
- Valve characterization in a PLC is typically implemented as a **lookup-table or piecewise-linear function** that linearizes the combined valve and process response.
- Stiction is a **static friction** phenomenon, distinct from backlash (deadband), though both produce limit cycles and are often confused.
- A stiction-induced limit cycle typically appears as a **square or trapezoid wave on the controller output (OP)** and a **triangular or sawtooth wave on the process variable (PV)**. This is a diagnostic pattern, not a guarantee.
- Tuning a PID tighter does not cure stiction. The correct remedy is usually **mechanical** (maintenance, positioner, packing, valve selection). Software compensation is a secondary measure.
- Behavior descriptions in this topic are general. Specific valve, positioner, and PLC platform behavior varies by manufacturer, model, and firmware.

---

### Control Valve Fundamentals

#### Valve Assembly Components

| Component | Function | Relevance to Performance |
| --- | --- | --- |
| Valve body and trim (plug, seat, cage) | Creates the flow restriction | Defines the inherent characteristic |
| Stem and packing | Transmits motion and seals the process | Primary source of friction and stiction |
| Actuator (pneumatic diaphragm, piston, electric) | Provides the force to move the stem | Determines speed, force margin, and dynamics |
| Positioner | Closed-loop stem position controller | Reduces friction effects, adds its own dynamics |
| Position feedback | Reports actual stem position | Enables diagnostics when available |
| I/P converter | Converts 4 to 20 mA to pneumatic pressure | Part of the actuation chain |

#### Terminology

- **Rangeability (turndown)**: ratio of maximum to minimum controllable flow, for example 50:1.
- **Valve gain**: slope of the flow-versus-position curve at the current operating point.
- **Flow coefficient $C_v$**: flow in US gpm of water that produces a 1 psi pressure drop across the valve at a given opening.
- **Valve authority** $\beta$: ratio of the pressure drop across the fully open valve to the total system pressure drop (valve plus piping and equipment).

$$\beta = \frac{\Delta P_{valve,\,open}}{\Delta P_{total}}$$

Higher authority preserves the inherent characteristic. Low authority distorts it.

---

### Inherent Valve Characteristics

The **inherent characteristic** relates relative flow $q = Q/Q_{max}$ to relative stem travel $x = X/X_{max}$ at constant pressure drop across the valve.

#### Quick-Opening

$$q \approx \sqrt{x}$$

(approximate form). Large flow change at small opening. Used for on/off service and where a large initial flow is needed. [Inference] This is a common idealized description. Real quick-opening trims are defined by manufacturer curves.

#### Linear

$$q = x$$

Flow is proportional to travel. Valve gain is constant.

#### Equal-Percentage

$$q = R^{\,x-1}$$

where $R$ is the **inherent rangeability** (typically 30 to 50). Each equal increment of travel changes flow by an equal percentage of the flow at the starting point. The valve gain increases with opening:

$$\frac{dq}{dx} = q\,\ln R$$

#### Comparison

| Characteristic | Flow at 50% Travel (R = 50) | Gain Behavior | Typical Use |
| --- | --- | --- | --- |
| Quick-opening | Very high (about 70% for the square-root form) | High at low travel, falling | On/off, relief, batch charge |
| Linear | 50% | Constant | Liquid level, systems with constant pressure drop, gas flow with large pressure drop |
| Equal-percentage | $50^{-0.5} \approx 14.1\%$ | Rises with opening | Systems where pressure drop falls as flow rises, temperature and pressure control |

**Worked example**: for an equal-percentage valve with $R = 50$ at $x = 0.5$:

$$q = 50^{0.5-1} = 50^{-0.5} = \frac{1}{\sqrt{50}} \approx 0.141$$

At $x = 0.6$: $q = 50^{-0.4} \approx 0.209$. A 10 percent travel change raised flow by about 48 percent of the starting flow, showing the "equal percentage" behavior (a constant ratio of $50^{0.1} \approx 1.48$ per 10 percent travel).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 440" width="100%" role="img" aria-label="Inherent valve characteristics">
<text x="350" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Inherent Valve Characteristics, R = 50 (svg_diagram)</text>
<line x1="80" y1="50" x2="80" y2="370" stroke="currentColor" stroke-width="1.5" marker-start="url(#v1)" />
<line x1="80" y1="370" x2="640" y2="370" stroke="currentColor" stroke-width="1.5" marker-end="url(#v1)" />
<text x="360" y="410" text-anchor="middle" font-size="13" fill="currentColor">Relative stem travel x (%)</text>
<text x="22" y="210" font-size="13" fill="currentColor" transform="rotate(-90 22 210)" text-anchor="middle">Relative flow q (%)</text>
<g font-size="11" fill="currentColor">
<text x="80" y="388" text-anchor="middle">0</text>
<text x="192" y="388" text-anchor="middle">20</text>
<text x="304" y="388" text-anchor="middle">40</text>
<text x="416" y="388" text-anchor="middle">60</text>
<text x="528" y="388" text-anchor="middle">80</text>
<text x="640" y="388" text-anchor="middle">100</text>
<text x="68" y="374" text-anchor="end">0</text>
<text x="68" y="310" text-anchor="end">20</text>
<text x="68" y="246" text-anchor="end">40</text>
<text x="68" y="182" text-anchor="end">60</text>
<text x="68" y="118" text-anchor="end">80</text>
<text x="68" y="54" text-anchor="end">100</text>
</g>
<line x1="80" y1="370" x2="640" y2="50" stroke="#2f7fd1" stroke-width="2.5" />
<text x="560" y="140" font-size="12" fill="#2f7fd1">Linear</text>
<polyline points="80,330 108,260 136,215 192,160 248,120 304,92 360,72 416,60 472,54 528,51 640,50" fill="none" stroke="#d13b3b" stroke-width="2.5" />
<text x="150" y="100" font-size="12" fill="#d13b3b">Quick-opening (sqrt form, shifted for illustration)</text>
<polyline points="80,368 136,365 192,360 248,351 304,337 360,317 416,291 472,254 528,205 584,135 640,50" fill="none" stroke="#e08a00" stroke-width="2.5" />
<text x="400" y="320" font-size="12" fill="#e08a00">Equal-percentage</text>
</svg>

The curves above are schematic. Exact shapes depend on trim design and manufacturer data.

---

### Installed Valve Characteristics

In a real system, the pressure drop across the valve is not constant. As flow increases, frictional losses in piping and equipment rise, and the pressure available across the valve falls. This distorts the inherent characteristic.

#### Installed Characteristic Model

For a valve with relative opening characteristic $f(x)$ (the inherent curve, with $f(1) = 1$) in series with a fixed resistance and a constant source pressure, a widely used relationship is:

$$q(x) = \frac{f(x)}{\sqrt{\beta + (1-\beta)\,f(x)^{2}}}$$

where $\beta$ is the valve authority defined earlier and $q$ is relative flow normalized to the fully-open installed flow. With $\beta = 1$, $q = f(x)$ and the inherent curve is preserved. As $\beta$ decreases, the installed curve moves toward quick-opening behavior.

**Worked example**: linear inherent valve ($f(x) = x$) with $\beta = 0.25$ at $x = 0.5$:

$$q = \frac{0.5}{\sqrt{0.25 + 0.75 \times 0.25}} = \frac{0.5}{\sqrt{0.4375}} = \frac{0.5}{0.6614} \approx 0.756$$

The linear valve delivers about 76 percent of maximum flow at 50 percent travel, so its installed behavior resembles a quick-opening valve. An equal-percentage inherent characteristic is often chosen so that the installed curve becomes closer to linear in low-authority systems.

#### Selection Guidance

| Condition | Typical Starting Choice |
| --- | --- |
| High authority ($\beta > 0.5$), small pressure drop variation | Linear inherent often acceptable |
| Moderate to low authority, pressure drop falls with flow | Equal-percentage |
| Wide rangeability needed with varying load | Equal-percentage |
| On/off or relief service | Quick-opening |

This is a general guideline, and application-specific sizing calculations should confirm the choice.

#### Effect on the Control Loop

The **loop gain** is the product of controller gain, valve gain, process gain, and sensor gain. A valve whose gain varies strongly with opening makes the loop gain vary with operating point:

$$K_{loop}(x) = K_c \cdot K_v(x) \cdot K_p \cdot K_s$$

A loop tuned at high valve gain becomes sluggish at low gain. A loop tuned at low valve gain oscillates at high gain. As a rule of thumb, [Inference] valve gain variation of more than about 2:1 over the operating range often justifies characterization or gain scheduling, though the threshold depends on loop robustness margins.

---

### Valve Characterization in the PLC

**Characterization** inserts a nonlinear function between the controller output and the valve command, so that the overall relationship from controller output to flow becomes approximately linear.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 220" width="100%" role="img" aria-label="Characterizer signal path">
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Characterizer Signal Path (svg_diagram)</text>
<rect x="20" y="80" width="110" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="75" y="115" text-anchor="middle" font-size="13" fill="currentColor">PID</text>
<rect x="190" y="80" width="130" height="60" rx="6" fill="none" stroke="#e08a00" stroke-width="2" />
<text x="255" y="105" text-anchor="middle" font-size="13" fill="#e08a00">Characterizer</text>
<text x="255" y="123" text-anchor="middle" font-size="11" fill="#e08a00">g(OP), inverse of valve</text>
<rect x="380" y="80" width="110" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="435" y="105" text-anchor="middle" font-size="13" fill="currentColor">Positioner</text>
<text x="435" y="123" text-anchor="middle" font-size="11" fill="currentColor">and valve f(x)</text>
<rect x="550" y="80" width="110" height="60" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="605" y="105" text-anchor="middle" font-size="13" fill="currentColor">Process</text>
<line x1="130" y1="110" x2="188" y2="110" stroke="currentColor" stroke-width="2" marker-end="url(#v2)" />
<text x="160" y="102" text-anchor="middle" font-size="11" fill="currentColor">OP</text>
<line x1="320" y1="110" x2="378" y2="110" stroke="currentColor" stroke-width="2" marker-end="url(#v2)" />
<text x="350" y="102" text-anchor="middle" font-size="11" fill="currentColor">x cmd</text>
<line x1="490" y1="110" x2="548" y2="110" stroke="currentColor" stroke-width="2" marker-end="url(#v2)" />
<text x="520" y="102" text-anchor="middle" font-size="11" fill="currentColor">Q</text>
<line x1="660" y1="110" x2="740" y2="110" stroke="currentColor" stroke-width="2" marker-end="url(#v2)" />
<text x="705" y="102" text-anchor="middle" font-size="11" fill="currentColor">PV</text>
<path d="M 700 110 L 700 180 L 75 180 L 75 142" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#v2)" />
<text x="390" y="198" text-anchor="middle" font-size="11" fill="currentColor">Feedback</text>
</svg>

#### Design Concept

If the installed characteristic is $Q = h(x)$ and the goal is $Q \propto OP$, the characterizer implements:

$$x = h^{-1}(OP)$$

The characterizer is the **inverse** of the installed valve curve.

#### Design Steps

1. Obtain the installed flow-versus-position curve (valve manufacturer data, plant step tests, or the installed characteristic equation).
2. Normalize both axes to 0 to 100 percent.
3. Swap axes to form the inverse relationship (valve command as a function of desired flow).
4. Choose breakpoints (typically 5 to 11 points, concentrated where the curve is steepest).
5. Load the points into a **lookup table** or **piecewise-linear function block**.
6. Verify that the table is **monotonic** and covers 0 to 100 percent.
7. Validate the combined curve on the actual process.

#### Worked Example: Table Generation

Consider an installed equal-percentage valve with $R = 50$ and $\beta = 1$ (inherent curve only), $q = 50^{x-1}$. The inverse is:

$$x = 1 + \frac{\ln q}{\ln R}$$

Using $q$ as the desired flow fraction. The inverse is undefined at $q = 0$ because the idealized curve does not reach zero flow, so practical designs define the table above the minimum controllable flow $q_{min} = 1/R = 0.02$ and map $OP = 0$ to $x = 0$ (or to the lowest stable position) explicitly.

To make flow linear in OP over $q \in [0.02, 1]$, define $q = 0.02 + 0.98 \cdot OP$ with $OP \in [0, 1]$:

| OP (%) | Desired q | Valve Position $x$ (%) |
| --- | --- | --- |
| 0 | 0.020 | 0.0 |
| 10 | 0.118 | 45.3 |
| 25 | 0.265 | 66.1 |
| 50 | 0.510 | 82.8 |
| 75 | 0.755 | 92.9 |
| 100 | 1.000 | 100.0 |

Check one entry: at $OP = 10\%$, $q = 0.02 + 0.098 = 0.118$ and $x = 1 + \ln(0.118)/\ln(50) = 1 + (-2.137)/(3.912) = 0.4537$, which agrees with 45.3 percent.

The characterizer maps small controller outputs to large valve openings, cancelling the equal-percentage valve's low gain at small openings.

#### Structured Text: Piecewise-Linear Characterizer

```iecst
FUNCTION_BLOCK FB_Characterizer
VAR_INPUT
    rIn : REAL;    // Controller output, 0..100
END_VAR
VAR_IN_OUT
    aX : ARRAY[1..6] OF REAL;   // Input breakpoints, ascending
    aY : ARRAY[1..6] OF REAL;   // Output values
END_VAR
VAR_OUTPUT
    rOut     : REAL;
    bTableOK : BOOL;
END_VAR
VAR
    i     : INT;
    rIn_C : REAL;
    rSpan : REAL;
    rFrac : REAL;
END_VAR

// Validate: breakpoints strictly ascending
bTableOK := TRUE;
FOR i := 1 TO 5 DO
    IF aX[i + 1] <= aX[i] THEN
        bTableOK := FALSE;
    END_IF;
END_FOR;

IF NOT bTableOK THEN
    rOut := LIMIT(0.0, rIn, 100.0);   // Fall back to pass-through
    RETURN;
END_IF;

// Clamp input to the table range
rIn_C := LIMIT(aX[1], rIn, aX[6]);

// Find segment
i := 1;
WHILE (i < 5) AND (rIn_C > aX[i + 1]) DO
    i := i + 1;
END_WHILE;

// Linear interpolation
rSpan := aX[i + 1] - aX[i];
rFrac := (rIn_C - aX[i]) / rSpan;
rOut  := aY[i] + rFrac * (aY[i + 1] - aY[i]);
END_FUNCTION_BLOCK
```

**Example call data** (values from the table above):

```iecst
aX := [0.0, 10.0, 25.0, 50.0, 75.0, 100.0];
aY := [0.0, 45.3, 66.1, 82.8, 92.9, 100.0];
```

For `rIn = 40.0`: segment 3 (25 to 50), `rFrac = (40 - 25)/25 = 0.6`, `rOut = 66.1 + 0.6 × (82.8 − 66.1) = 76.12`.

Notes:

- Validate breakpoints at startup, because a non-monotonic table produces a non-monotonic loop and can cause oscillation.
- Platform-specific function blocks (for example vendor "curve" or "lookup" blocks) can replace custom code. Their interpolation rules and extrapolation behavior vary by vendor.
- Many positioners and DCS-style blocks offer **built-in characterization** (linear, equal-percentage, custom). Applying characterization in both the positioner and the PLC causes double compensation. Confirm which one is active.

#### Alternative: Gain Compensation

Instead of a lookup table, scale the controller gain using the valve gain at the current operating point:

$$K_c(x) = \frac{K_{c,0}\,K_v(x_0)}{K_v(x)}$$

This is a form of **gain scheduling** based on valve position or flow. It is simpler to retrofit but does not alter the output signal shape.

---

### Stiction: Definition and Mechanics

**Stiction** is the combination of **static friction** and the way friction changes once motion starts. The stem will not move until the actuator force exceeds a breakaway threshold. Once movement begins, friction drops, and the stem jumps beyond where the controller intended.

#### Related Nonlinearities

| Phenomenon | Description | Typical Signature |
| --- | --- | --- |
| Stiction | Stem sticks, then slips. Static friction exceeds kinetic friction. | Stick-slip, limit cycles, jumps |
| Backlash (deadband) | Mechanical looseness. Output must reverse through a gap before motion resumes. | Delay on direction reversal, no jump |
| Hysteresis | Output depends on the direction of approach (broad term including friction and backlash) | Loop-shaped input-output plot |
| Resolution | Smallest step the positioner and actuator can produce | Quantized motion |
| Dead zone (positioner) | Intentional input range that produces no motion | Ignores small signal changes |
| Overshoot after break-free | Stem travels farther than commanded after slip | Slip jump |

#### Physical Causes

- Tight or over-torqued **packing**, hardened or degraded packing material.
- Process deposits, scale, polymer buildup, or corrosion on the stem or trim.
- Misaligned or bent stem, damaged guides.
- Rotary valve **seal friction** (high shaft seal load in ball and butterfly valves).
- Insufficient **actuator force margin**.
- Poorly tuned or faulty **positioner** (low gain, air supply issues, clogged relays).
- Low supply air pressure or restricted tubing.
- Temperature extremes that change friction properties.

#### Stick-Slip Cycle

1. Controller output moves in small increments, but the **actuator force** has not yet exceeded static friction. The stem does not move and the PV drifts.
2. The controller integrator keeps increasing the OP.
3. Force reaches the breakaway level, the stem **slips** and jumps a larger distance than needed.
4. The PV is driven past setpoint and the controller reverses.
5. During the reversal the stem sticks again, and the cycle repeats.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 460" width="100%" role="img" aria-label="Stiction limit cycle waveforms">
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Stiction Limit Cycle Waveforms (svg_diagram)</text>
<text x="40" y="58" font-size="13" fill="currentColor">PV (process variable)</text>
<line x1="40" y1="70" x2="40" y2="190" stroke="currentColor" stroke-width="1.5" />
<line x1="40" y1="190" x2="740" y2="190" stroke="currentColor" stroke-width="1.5" marker-end="url(#v3)" />
<line x1="40" y1="130" x2="740" y2="130" stroke="#e08a00" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="700" y="124" font-size="11" fill="#e08a00">SP</text>
<polyline points="40,130 90,100 140,84 190,100 240,130 290,160 340,176 390,160 440,130 490,100 540,84 590,100 640,130 690,160 740,176" fill="none" stroke="#2f7fd1" stroke-width="2.5" />
<text x="260" y="76" font-size="11" fill="#2f7fd1">Triangular or sawtooth PV</text>
<text x="40" y="238" font-size="13" fill="currentColor">Controller output OP</text>
<line x1="40" y1="250" x2="40" y2="370" stroke="currentColor" stroke-width="1.5" />
<line x1="40" y1="370" x2="740" y2="370" stroke="currentColor" stroke-width="1.5" marker-end="url(#v3)" />
<polyline points="40,310 90,285 140,270 140,270 190,285 240,310 290,335 340,350 390,335 440,310 490,285 540,270 590,285 640,310 690,335 740,350" fill="none" stroke="#d13b3b" stroke-width="2.5" />
<text x="260" y="262" font-size="11" fill="#d13b3b">Controller output oscillates smoothly (integrator driven)</text>
<text x="40" y="408" font-size="13" fill="currentColor">Valve position x (stepped)</text>
<line x1="40" y1="418" x2="40" y2="450" stroke="currentColor" stroke-width="1.5" />
<line x1="40" y1="450" x2="740" y2="450" stroke="currentColor" stroke-width="1.5" />
<polyline points="40,440 140,440 140,424 290,424 290,440 440,440 440,424 590,424 590,440 740,440" fill="none" stroke="#2f7fd1" stroke-width="2.5" />
</svg>

The schematic above is idealized. Actual loops show noise, and the waveform shapes depend on controller tuning, process dynamics, and the size of the stick-slip jump.

#### Stiction Models

**Two-parameter (S, J) model**: the stiction band $S$ and slip jump $J$ describe stiction behavior in many process-control studies.

- If $|u(k) - x_{stuck}| \le S$ then the valve stays at its current position.
- If $|u(k) - x_{stuck}| > S$ then the valve jumps and settles at $x = u(k) - \text{sign}(\cdot)\,(S - J)$ (conventions differ between publications).

The percent of travel represented by $S$ and $J$ is typically 0.5 to a few percent in a problematic valve. [Inference] Values above roughly 1 percent are often considered significant for fast loops, but acceptable levels depend on the loop and process.

**Physics-based (Karnopp) friction model**: the actuator force balance:

$$m\,\ddot{x} = F_{air} - F_{spring} - F_{friction}$$

with $F_{friction}$ switching between static friction (while velocity is near zero) and kinetic (Coulomb plus viscous) friction once the stem moves. Used in simulation to study compensation strategies.

---

### Effects of Stiction on Loop Performance

| Effect | Consequence |
| --- | --- |
| Sustained limit-cycle oscillation in PV | Increased product variability, off-spec production |
| Excess valve travel | Premature packing and seal wear, positioner wear |
| Poor setpoint tracking | Offset until the integrator accumulates enough force |
| Reduced effective resolution | Inability to make fine adjustments |
| Interaction with other loops | Oscillation propagates through the plant |
| Increased energy use | Compressor, pump, and heating load variation |
| Alarm nuisance | Repeated PV deviation alarms |

#### Why Integral Action Causes Limit Cycles

An integrating controller keeps changing OP while the valve is stuck. When the valve finally breaks away, the integrated OP is larger than required, so the PV overshoots. The nonlinear element (stiction) in a loop with an integrator (the PID or an integrating process) is the classical condition for a **self-sustained oscillation** described by the **describing function** method. [Inference] This is why stiction-induced limit cycles are especially common in loops with integral action or integrating processes such as level control.

---

### Detecting and Diagnosing Stiction

Valve problems are often misattributed to controller tuning. A systematic diagnosis avoids unnecessary retuning.

#### Distinguishing Oscillation Sources

| Cause | Typical Characteristics |
| --- | --- |
| Aggressive tuning | Near-sinusoidal OP and PV, frequency near the loop crossover, disappears when gain is reduced |
| Stiction | OP smooth or triangular, PV rectangular or sawtooth, oscillation **persists or worsens** when gain is lowered |
| External disturbance | Oscillation frequency matches an upstream cycle, appears in other variables |
| Backlash | Delay on reversals, dead band on the OP-PV or OP-position plot, no jump |
| Sensor issue | Noise or quantization visible in PV only |

These are patterns, not rules. Real data often combines multiple effects.

#### Simple Field Tests

1. **Manual (open-loop) step tests**: place the loop in manual and make small steps (for example ±0.1, ±0.2, ±0.5, ±1, ±2 percent) in both directions. Record the PV and, if available, valve position feedback. A stuck valve shows no response to small steps, followed by a larger-than-expected response once the step exceeds the stiction band.
2. **Bump test with ramp**: slowly ramp the OP and observe when the stem begins to move. The OP change before motion starts estimates the stiction band plus any backlash.
3. **Gain reduction test**: reduce controller gain. Oscillation caused by tuning declines, while stiction-induced oscillation continues, often with lower frequency.
4. **Valve-position plot**: plot position feedback versus OP. A **parallelogram or rectangular hysteresis loop** is a classical indicator of stiction. A loop that is stretched horizontally indicates deadband.
5. **PV versus OP plot (when no position feedback)**: elliptical or lens-shaped loops often appear with stiction, though this is less reliable than position-based plots.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="100%" role="img" aria-label="Hysteresis loops for stiction and backlash">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Valve Position vs OP Plots (svg_diagram)</text>
<g>
<text x="170" y="52" text-anchor="middle" font-size="13" fill="currentColor">Stiction (stick-slip)</text>
<line x1="40" y1="60" x2="40" y2="290" stroke="currentColor" stroke-width="1.5" marker-start="url(#v4)" />
<line x1="40" y1="290" x2="300" y2="290" stroke="currentColor" stroke-width="1.5" marker-end="url(#v4)" />
<text x="170" y="316" text-anchor="middle" font-size="11" fill="currentColor">OP</text>
<text x="20" y="175" font-size="11" fill="currentColor" transform="rotate(-90 20 175)" text-anchor="middle">Valve position</text>
<polygon points="80,250 80,250 190,250 230,100 120,100" fill="none" stroke="#d13b3b" stroke-width="2.5" />
<text x="170" y="180" text-anchor="middle" font-size="11" fill="#d13b3b">flat sections then jumps</text>
</g>
<g>
<text x="520" y="52" text-anchor="middle" font-size="13" fill="currentColor">Backlash (deadband)</text>
<line x1="390" y1="60" x2="390" y2="290" stroke="currentColor" stroke-width="1.5" marker-start="url(#v4)" />
<line x1="390" y1="290" x2="650" y2="290" stroke="currentColor" stroke-width="1.5" marker-end="url(#v4)" />
<text x="520" y="316" text-anchor="middle" font-size="11" fill="currentColor">OP</text>
<text x="370" y="175" font-size="11" fill="currentColor" transform="rotate(-90 370 175)" text-anchor="middle">Valve position</text>
<polygon points="430,260 520,260 610,90 520,90" fill="none" stroke="#2f7fd1" stroke-width="2.5" />
<text x="520" y="185" text-anchor="middle" font-size="11" fill="#2f7fd1">sloped sides, offset on reversal</text>
</g>
</svg>

The schematic is idealized. Measured plots are noisy and require careful interpretation.

#### Data-Driven Detection Methods

| Method | Principle | Data Needed |
| --- | --- | --- |
| OP-PV shape analysis | Fits a shape (for example ellipse or square-wave pattern) to the OP-PV relationship | OP and PV |
| Cross-correlation | Examines the correlation between OP and PV at zero lag | OP and PV |
| Waveform shape (curve-fitting) | Fits sinusoid or triangle to PV and OP segments to see which fits better | OP and PV |
| Bicoherence / nonlinearity tests | Detects nonlinear signal content | PV |
| Hammerstein model fitting | Fits a static nonlinearity followed by a linear model | OP, PV |
| Position-based quantification | Measures the sticking band from valve position versus OP | OP and valve position |

Specific published methods and their reliability vary. [Inference] Methods that use valve position feedback generally give clearer results than those using only OP and PV, because the nonlinearity can be observed directly.

#### Simple Online Stiction Indicators in the PLC

If valve position feedback is wired to the PLC, the PLC can compute indicators:

- **Position error** $e_x = OP_{cmd} - x_{fb}$, persistently large followed by sudden collapse indicates stick-slip.
- **Count of position reversals** per minute.
- **Total valve travel** per hour (a sum of $|\Delta x|$).
- **Oscillation indicators** on PV (zero-crossing count around setpoint, amplitude, period).

```iecst
FUNCTION_BLOCK FB_ValveHealth
VAR_INPUT
    bEnable    : BOOL;
    rOPCmd     : REAL;   // Commanded position (OP), %
    rPosFB     : REAL;   // Position feedback, %
    rTs        : REAL;   // Execution period, s
    rErrThresh : REAL;   // Position error alarm threshold, %
    rWinTime   : REAL;   // Evaluation window, s
END_VAR
VAR_OUTPUT
    rTravel    : REAL;   // Accumulated travel in window, %
    nReversals : INT;    // Direction reversals in window
    rMaxErr    : REAL;   // Maximum position error in window
    bSuspect   : BOOL;   // Possible stiction or sticking indication
END_VAR
VAR
    rLastPos   : REAL;
    rTravelAcc : REAL;
    nRevAcc    : INT;
    rMaxErrAcc : REAL;
    rTimer     : REAL;
    rDelta     : REAL;
    iLastDir   : INT := 0;
    iDir       : INT;
    rErr       : REAL;
    bFirst     : BOOL := TRUE;
END_VAR

IF NOT bEnable THEN
    bFirst := TRUE;
    rTimer := 0.0;
    RETURN;
END_IF;

IF bFirst THEN
    rLastPos := rPosFB;
    bFirst := FALSE;
END_IF;

rDelta := rPosFB - rLastPos;
rErr   := ABS(rOPCmd - rPosFB);

// Ignore position changes below resolution to avoid counting noise
IF ABS(rDelta) > 0.05 THEN
    rTravelAcc := rTravelAcc + ABS(rDelta);
    IF rDelta > 0.0 THEN iDir := 1; ELSE iDir := -1; END_IF;
    IF (iLastDir <> 0) AND (iDir <> iLastDir) THEN
        nRevAcc := nRevAcc + 1;
    END_IF;
    iLastDir := iDir;
    rLastPos := rPosFB;
END_IF;

IF rErr > rMaxErrAcc THEN rMaxErrAcc := rErr; END_IF;

rTimer := rTimer + rTs;
IF rTimer >= rWinTime THEN
    rTravel    := rTravelAcc;
    nReversals := nRevAcc;
    rMaxErr    := rMaxErrAcc;
    bSuspect   := (rMaxErrAcc > rErrThresh) AND (nRevAcc >= 6);
    rTravelAcc := 0.0;
    nRevAcc    := 0;
    rMaxErrAcc := 0.0;
    rTimer     := 0.0;
END_IF;
END_FUNCTION_BLOCK
```

Notes:

- `bSuspect` is a **screening indicator**, not a diagnosis. Thresholds are application-specific and should be tuned against known healthy and degraded valves.
- A large position error can also reflect a saturated actuator or low supply pressure.
- The resolution threshold (0.05 percent here) depends on the position sensor.

---

### Quantifying Stiction

| Quantity | How to Estimate | Notes |
| --- | --- | --- |
| Stiction band $S$ | OP change (in manual) required before the valve moves after a direction reversal | Often expressed in percent of travel |
| Slip jump $J$ | Size of the position jump when the valve breaks away | Requires position feedback |
| Deadband | Total OP change on reversal before any motion | Includes backlash, positioner dead zone |
| Resolution | Smallest repeatable position change | Related to positioner and actuator |

**Worked example**: in manual mode, the OP is stepped in +0.1 percent increments from 50.0 percent while the valve position feedback is recorded. The stem remains still until the OP reaches 50.8 percent, when it jumps to 50.6 percent. The estimated stiction band is about 0.8 percent and the slip jump is about 0.6 percent in the direction tested. Repeating the test in the downward direction after the same reversal gives a separate estimate. Averaging both directions gives a more representative result.

---

### Mitigating Valve Problems

#### Order of Preference

1. **Fix the valve mechanically**: repair, repack, clean, or replace parts. This eliminates the source.
2. **Improve the actuation hardware**: install or tune a positioner, use a larger actuator, upgrade to a low-friction packing, replace with a rotary valve or a different trim style where appropriate.
3. **Specify better valves for critical loops**: low-friction designs, high-resolution digital positioners, and appropriate sizing.
4. **Adjust control strategy**: reduce or remove integral action where acceptable, add deadband logic, or use compensation methods.
5. **Apply software compensation** as a temporary or supplemental measure.

#### Positioners

A **positioner** is a local feedback controller that compares the commanded and actual stem position and adjusts air pressure. It reduces the effect of friction by increasing the actuator force available when the stem lags.

- Digital positioners (for example HART or fieldbus capable) can report diagnostics such as friction estimates, travel, cycle counts, and signature plots, depending on the product.
- Poor positioner tuning (too low gain) lets stiction through. Too high a gain can cause positioner oscillation.
- Positioner configuration such as characterization, travel cutoffs, and tight shutoff settings affect behavior at the ends of the range.

[Inference] Positioner effectiveness depends heavily on the actuator size, supply pressure stability, and packing friction. A positioner cannot fully compensate for severe friction.

#### Controller-Side Strategies

| Technique | Description | Trade-Offs |
| --- | --- | --- |
| Reduce integral action or increase $T_i$ | Slows the buildup that causes the overshoot at breakaway | Slower disturbance recovery |
| Deadband (gap) control | Controller output unchanged while the error is inside a band | Allows a small steady offset, reduces valve motion |
| Output filtering with minimum move | Ignore OP changes smaller than the stiction band | May cause offset or sluggish control |
| Two-stage or boosted correction pulses (knocker) | Briefly adds a small pulse to overcome static friction | Can increase wear and noise if misapplied |
| Valve position feedback in a cascade | Outer controller manipulates a position setpoint, inner loop controls actual position | Needs reliable position sensor |
| Fixed small dither | Small high-frequency signal to keep the stem moving | Increases wear, generally not preferred |
| Adaptive or stiction-compensating algorithms | Estimates band and applies a compensating move | Complex, sensitive to model errors |

#### Knocker (Pulse) Compensation

The **knocker** adds a short pulse in the direction of required movement whenever the controller output has changed in the same direction for several samples without producing PV motion. Parameters are the pulse amplitude (comparable to the stiction band), pulse width, and trigger conditions.

A published conceptual form is:

$$u_{applied}(k) = u_{ctrl}(k) + A_k\,\text{sign}\big(\Delta u_{ctrl}(k)\big)\,\mathbb{1}_{\text{trigger}}(k)$$

where $A_k$ is the pulse amplitude and $\mathbb{1}_{\text{trigger}}$ is an indicator function that is 1 when a pulse is fired. [Unverified] Reported performance of knocker and similar compensators varies across studies and installations, and they can increase valve travel and wear.

#### Structured Text: Deadband (Gap) Output Filter

```iecst
FUNCTION_BLOCK FB_OutputGap
VAR_INPUT
    bEnable   : BOOL;
    rOPIn     : REAL;    // PID output, %
    rGap      : REAL;    // Minimum change that will be passed on, %
    rTrack    : REAL;    // Actual valve command (tracking input)
END_VAR
VAR_OUTPUT
    rOPOut    : REAL;
    bMoved    : BOOL;
END_VAR
VAR
    rLast     : REAL;
    bInit     : BOOL := FALSE;
END_VAR

IF NOT bEnable OR NOT bInit THEN
    rLast  := rTrack;   // Follow actual command for bumpless enable
    rOPOut := rTrack;
    bMoved := FALSE;
    bInit  := TRUE;
ELSE
    IF ABS(rOPIn - rLast) >= rGap THEN
        rLast  := rOPIn;
        bMoved := TRUE;
    ELSE
        bMoved := FALSE;
    END_IF;
    rOPOut := rLast;
END_IF;
END_FUNCTION_BLOCK
```

Notes:

- The gap should be of the same order as the stiction band, not larger than the process tolerance for offset.
- An integral term inside the PID continues to accumulate while the gap holds the output. This can still cause overshoot when the output is finally passed. Use anti-windup or back-calculation where the PID block supports it.
- Platform-specific PID blocks may offer built-in deadband or "minimum output change" parameters. Behavior (for example whether the integrator freezes inside the deadband) varies by vendor.

#### Stiction-Aware Tuning Practices

- Avoid very high controller gain with integral action on a known sticky valve.
- For integrating processes (for example level), consider **proportional-dominant** control with minimal integral action.
- Use gap action on non-critical **averaging level** loops, where a limit cycle can be tolerated but valve wear matters.
- [Inference] Adjustments of this kind change the nature of the oscillation but do not remove the root cause, so mechanical correction remains the primary remedy.

---

### Combined Characterization and Stiction Strategy

Valve characterization and stiction interact. Strong nonlinearity at low openings can magnify stiction effects, because the valve gain is low and small controller moves have little effect, so the integrator grows larger before the stem moves.

```mermaid
flowchart TD
    A["Loop performs poorly: oscillation or sluggish response"] --> B{"Is valve position feedback available?"}
    B -- Yes --> C["Plot position vs OP and check for stick-slip"]
    B -- No --> D["Run manual step tests and OP-PV analysis"]
    C --> E{"Hysteresis or flat sections present?"}
    D --> E
    E -- Yes --> F["Quantify stiction band and slip jump"]
    E -- No --> G{"Does gain vary strongly with operating point?"}
    F --> H["Mechanical repair or positioner tuning"]
    H --> I["Re-test valve performance"]
    I --> J{"Acceptable?"}
    J -- No --> K["Consider software mitigation: gap, reduced integral, compensation"]
    J -- Yes --> G
    K --> G
    G -- Yes --> L["Apply characterizer or gain scheduling"]
    G -- No --> M["Retune PID on healthy valve"]
    L --> M
    M --> N["Monitor valve travel and oscillation indicators"]
```

Recommended order of work:

1. Check and repair the valve and positioner **before** retuning.
2. Select and verify the valve characteristic and sizing for the application.
3. Apply characterization or gain scheduling if valve gain varies significantly.
4. Tune the PID on the repaired, characterized loop.
5. Monitor valve travel and diagnostic indicators over time.

---

### Sizing and Selection Considerations

- A valve that is **oversized** operates at small openings where the gain is high (for linear) or very low (for equal-percentage), and where stiction effects are proportionally larger. Operating between roughly 20 and 80 percent travel at normal flow is a common design target. [Inference] This range is a rule of thumb that varies by valve type and trim.
- A valve that is **undersized** may lack capacity at peak load and operate near full open, where the gain is low.
- Verify sizing at **minimum, normal, and maximum** flow cases.
- Consider **split-range** arrangements (two valves) when rangeability exceeds what one valve provides. Split-range requires careful handling of the overlap region and of each valve's characteristic.
- **Rotary valves** often have lower packing friction per unit of thrust but may have shaft-seal friction and **lost motion** in linkages. Linkage backlash must be checked.

#### Split-Range Characterization

For two valves $V_1$ (small) and $V_2$ (large) controlled by one PID output $OP$:

| OP Range | Action |
| --- | --- |
| 0 to 50 percent | $V_1$ opens from 0 to 100 percent, $V_2$ closed |
| 50 to 100 percent | $V_1$ remains fully open, $V_2$ opens from 0 to 100 percent |

```iecst
// Split range (illustrative, non-overlapping)
IF rOP <= 50.0 THEN
    rV1 := rOP * 2.0;
    rV2 := 0.0;
ELSE
    rV1 := 100.0;
    rV2 := (rOP - 50.0) * 2.0;
END_IF;
```

The combined flow characteristic is generally **not linear** at the transition, and each valve section may need its own characterizer. Small valves and large valves also have different stiction behavior.

---

### Instrumentation and Data Collection

| Data | Use |
| --- | --- |
| OP (controller output) | Basis for all valve analysis |
| Valve position feedback | Direct measurement of the actual stem position |
| PV and SP | Loop performance and oscillation analysis |
| Supply air pressure | Rules out pneumatic supply problems |
| Positioner diagnostics (HART, fieldbus, or vendor tools) | Friction, travel, cycles, signature |
| Sampling at a suitable rate | At least several samples per oscillation period, typically 1 s or faster for flow loops |
| Trend duration | Several oscillation cycles |

**Valve signature tests** (partial or full stroke) performed with a digital positioner or a diagnostic system give a plot of actuator pressure versus stem position. Friction appears as the vertical separation between the up-stroke and down-stroke lines, depending on the product.

#### Time Synchronization and Quantization

- OP, PV, and position data should have a consistent time base.
- Analog input resolution and signal filtering affect detection. Heavy filtering can mask the sharp transitions that indicate stiction.
- Low-resolution data (for example 8-bit trends or heavy compression in historians) can make stiction detection unreliable. Raw or lightly compressed data should be used for analysis.

---

### Commissioning and Verification Procedure

1. **Inspect** the valve, actuator, positioner, and air supply. Verify tubing, fittings, and filter regulator condition.
2. **Calibrate** the positioner and verify travel (0, 25, 50, 75, 100 percent).
3. **Perform stroke tests** in both directions and note any stick, jump, or lost motion.
4. **Run manual step tests** at several operating points (low, middle, high) to detect nonlinearities and stiction.
5. **Identify installed characteristic** (plant step tests at several openings).
6. **Build and load the characterizer table**. Check monotonicity and bumpless transfer when enabling or disabling it.
7. **Retune the controller** with the characterizer active.
8. **Check performance** with setpoint and disturbance tests across the operating range.
9. **Install monitoring** (travel, reversals, position error, oscillation) and set alarm limits.
10. **Document** the stiction band, characterizer table, positioner settings, and test results.

---

### Common Pitfalls

- **Retuning the PID to fix a valve problem**: lowers performance without removing the cause.
- **Double characterization**: applying the same compensation in both the positioner and the PLC.
- **Non-monotonic lookup tables**: lead to reversal of the loop gain sign.
- **Ignoring actuator saturation**: a saturated valve looks like a stuck valve in the data.
- **Applying deadband without anti-windup**: causes larger overshoot when the output is released.
- **Over-filtering the PV or OP**: hides the signature of stiction and adds phase lag.
- **Treating all oscillation as tuning-related**: external disturbances and process interactions can also produce cycles.
- **Using too few breakpoints in the characterizer**: leaves residual nonlinearity.
- **Operating the valve too close to closed**: stiction, flow instability, and cavitation concerns increase.
- **Neglecting seasonal or process changes**: friction changes with temperature and with deposit buildup, so test results can drift over time.
- **Using dither or knockers on a valve with a limited number of cycles**: can shorten service life.

---

### Performance Monitoring

| Metric | Purpose |
| --- | --- |
| Valve travel (cumulative %/hour) | Proxy for wear and oscillation |
| Reversal count | Detects hunting |
| Time at limits (0 or 100 percent) | Identifies undersized or oversized valves, or saturation |
| Position error statistics | Reveals sticking and positioner issues |
| PV standard deviation and oscillation index | Overall loop health |
| Stiction-band estimates over time | Detects degradation trend |
| Maintenance records | Correlates failures with performance changes |

A simple oscillation index can be calculated as the ratio of PV variance in a specified frequency band to total variance. [Inference] Specific thresholds for a "bad" loop depend on the process and are typically set by comparing against a healthy baseline for that loop.

---

### Typical Applications

| Domain | Valve Concern | Typical Practice |
| --- | --- | --- |
| Flow control | Linear or equal-percentage choice, stiction in small valves | Characterization, positioner with diagnostics |
| Pressure control | Wide gain variation | Equal-percentage valves, scheduling |
| Level control | Integrating process, stiction produces limit cycle | Gap control, reduced integral action |
| Temperature control | Slow process hides valve issues until instability appears | Positioner tuning, characterization |
| Neutralization (pH) | Extreme nonlinearity and small reagent valves | Characterizer plus split range |
| Boiler and steam | High-temperature packing friction | Maintenance schedule, valve position feedback |
| Compressor anti-surge | Fast valves, stiction is critical | High-performance positioners, stroking tests |
| Slurry and polymer service | Deposit-driven stiction | Rotary valves, flushing, periodic cleaning |

---

**Conclusion**

Valve characterization and stiction are the two main final-element issues that limit control-loop performance. Characterization compensates for a **systematic, repeatable nonlinearity** between valve position and flow by inserting an inverse curve into the signal path, using a validated lookup table or gain scheduling. Stiction is a **non-smooth friction nonlinearity** that causes limit cycles, excessive travel, and poor tracking, and it cannot be tuned away. The correct sequence is to diagnose the valve with manual tests and data analysis, repair or upgrade the mechanical and positioner hardware, apply characterization where gain varies significantly, and then tune the controller. Software mitigation such as gap logic, reduced integral action, or compensation pulses is a secondary measure. Ongoing monitoring of travel, reversals, and position error helps detect degradation before it affects product quality.

**Related Topics**

- Control valve sizing and flow coefficient ($C_v$) calculations
- Positioner tuning and digital valve diagnostics (HART, fieldbus)
- Control loop performance monitoring and oscillation diagnosis
- Describing function analysis of nonlinear loops
- Hammerstein models and system identification of valve nonlinearity
- Anti-windup and bumpless transfer in PID controllers
- Split-range and valve sequencing control
- Gain scheduling for nonlinear process gain
- Level control: averaging versus tight control
- Backlash and deadband compensation
- Valve signature testing and predictive maintenance
- Cavitation, flashing, and noise in control valves
- Cascade control with valve position feedback
- Actuator selection (pneumatic, electric, hydraulic)