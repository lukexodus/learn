## Selector and Override Control Strategies


### Definition and Core Concept

Selector (override) control is a control architecture in which multiple controllers — each regulating a different process variable but sharing a single manipulated variable — have their outputs (or their measured process variables) fed into a signal-selector block that passes through only the highest or lowest value at any instant. This allows a control system to prioritize among competing control objectives in real time, most commonly to protect equipment or process limits (e.g., pressure, temperature, level) while normally regulating a primary variable, without requiring separate logic-based interlocks or trip systems.

Unlike cascade control (nested master/slave loops) or split-range control (one controller's output distributed across multiple actuators), selector control involves **multiple independent controllers competing for control of a single final element**, with only one "winning" at any given time based on a signal-selection rule.

### Key Points

- The two canonical selector blocks are the **high-select (HS)** and **low-select (LS)**, which pass through the maximum or minimum, respectively, of two or more input signals.
- Selector control is most often used for **override (constraint) control**: a normal (primary) controller regulates the main process objective, while one or more override controllers stand by, only taking control when a safety or equipment limit is approached.
- Only the "active" controller (the one whose output is currently selected) is actually driving the process; the non-selected controller(s) must be prevented from integral windup while idle — this requires explicit **tracking/anti-windup logic** on every controller feeding a selector.
- Selector control operates continuously and proportionally, in contrast to a hard trip/interlock which is a discrete, binary safety action — selectors are a *soft* constraint-handling layer, not a replacement for safety instrumented systems (SIS).

### Common Configurations

**1. Override (Auctioneering) Control for Equipment Protection**

A primary controller (e.g., a level controller, LIC) normally sets the flow of an outlet stream. A secondary override controller (e.g., a low-pressure PIC protecting a pump from cavitation) also computes a demand for the same valve. A low-select block passes through whichever output would result in the more conservative (safer) valve position.

$$u_{final} = \min(u_{LIC},\ u_{PIC})$$

If normal operation keeps $u_{PIC}$ high (pressure healthy, override controller saturated open), $u_{LIC}$ passes through and the level loop operates normally. If pressure drops toward its limit, $u_{PIC}$ falls below $u_{LIC}$ and the selector switches control to the pressure override, closing the valve to protect the pump — automatically and smoothly, without a discrete trip.

**2. Auctioneering (Multiple Sensor) Selection**

When several redundant or spatially distributed sensors measure the same conceptual variable (e.g., multiple temperature points along a reactor or furnace), a high-select or low-select block on the *measurements themselves* (rather than controller outputs) feeds the single worst-case reading into one controller. For example, a furnace tube-wall temperature control might use a high-select across all thermocouples to ensure the controller always reacts to the hottest point, protecting against localized overheating even if the average temperature looks acceptable.

**3. High-Limit and Low-Limit Override**

A single primary controller's output is constrained by one or more limiting controllers via cascaded selector blocks — e.g., a fuel-flow controller might be high-limited by a combustion-air-insufficiency override and low-limited by a minimum-flame-stability override, using two selector blocks in series.

### Block Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" font-family="sans-serif" font-size="14">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Override Control: Pump Protection via Low-Select (svg_diagram)</text>


<rect x="40" y="80" width="150" height="50" fill="#e6f0ff" stroke="black" />
<text x="115" y="110" text-anchor="middle">LT-1 (Level)</text>

<rect x="260" y="80" width="150" height="50" fill="#fff2cc" stroke="black" />
<text x="335" y="110" text-anchor="middle">LIC-1 (PID)</text>
<line x1="190" y1="105" x2="260" y2="105" stroke="black" marker-end="url(#arrow3)" />

<rect x="40" y="260" width="150" height="50" fill="#e6f0ff" stroke="black" />
<text x="115" y="290" text-anchor="middle">PT-1 (Suction P)</text>

<rect x="260" y="260" width="150" height="50" fill="#fff2cc" stroke="black" />
<text x="335" y="290" text-anchor="middle">PIC-1 (PID)</text>
<line x1="190" y1="285" x2="260" y2="285" stroke="black" marker-end="url(#arrow3)" />

<rect x="480" y="170" width="160" height="60" fill="#ffe6e6" stroke="black" />
<text x="560" y="195" text-anchor="middle">Low-Select</text>
<text x="560" y="213" text-anchor="middle">u = min(LIC, PIC)</text>
<line x1="410" y1="105" x2="500" y2="105" stroke="black" />
<line x1="500" y1="105" x2="500" y2="170" stroke="black" marker-end="url(#arrow3)" />
<line x1="410" y1="285" x2="500" y2="285" stroke="black" />
<line x1="500" y1="285" x2="500" y2="230" stroke="black" marker-end="url(#arrow3)" />

<rect x="720" y="170" width="140" height="60" fill="#e6ffe6" stroke="black" />
<text x="790" y="205" text-anchor="middle">Discharge Valve</text>
<line x1="640" y1="200" x2="720" y2="200" stroke="black" marker-end="url(#arrow3)" />

<rect x="480" y="340" width="320" height="60" fill="#f4f4f4" stroke="black" />
<text x="640" y="365" text-anchor="middle">Anti-Windup / External Tracking</text>
<text x="640" y="382" text-anchor="middle">Non-selected controller tracks selector output</text>
<line x1="560" y1="230" x2="560" y2="340" stroke="black" stroke-dasharray="4,3" marker-end="url(#arrow3)" />
<line x1="335" y1="130" x2="335" y2="370" stroke="black" stroke-dasharray="4,3" />
<line x1="335" y1="370" x2="480" y2="370" stroke="black" stroke-dasharray="4,3" marker-end="url(#arrow3)" />
<line x1="335" y1="260" x2="335" y2="370" stroke="black" stroke-dasharray="4,3" />
</svg>

### Worked Example: Compressor Anti-Surge / Discharge Pressure Override

A compressor discharge flow is normally regulated by a flow controller (FIC) to meet downstream demand. A discharge pressure controller (PIC) exists solely to prevent overpressure. Both feed a low-select block driving the recycle/vent valve — but note that in an anti-surge/overpressure protection context, the *low* select is used because a *lower* valve output corresponds to a more open recycle path (more conservative, pressure-relieving) action, depending on valve action convention. [Inference: whether high-select or low-select is correct depends entirely on the fail-safe action and signal convention (direct- vs. reverse-acting) of the specific valve and controllers involved — this must be verified against the actual P&ID and instrument fail-safe specification for each installation, not assumed from the general pattern.]

Suppose at a given instant:

- $FIC$ output (normal duty demand): $u_{FIC} = 65\%$
- $PIC$ output (pressure override, healthy/idle state): $u_{PIC} = 95\%$

$$u_{final} = \min(65,\ 95) = 65\%$$

The flow controller is in control; the pressure controller is saturated near its high limit and idle. If discharge pressure then rises toward its constraint:

$$u_{PIC} \to 40\%$$



$$u_{final} = \min(65,\ 40) = 40\%$$

Control smoothly transfers to the pressure override without any discrete switch or bump, and $u_{PIC}$ becomes the actively driving signal while $FIC$ is now the idle one.

### Anti-Windup and Bumpless Transfer

This is the central implementation challenge in selector control:

- Whenever a controller's output is *not* selected, it is not affecting the process, yet its integral (and any derivative) term will continue to compute based on its own persistent error, driving its internal output further and further from the actual selected value ("winding up").
- When conditions change and that controller's output would need to become selected again, an unclamped integral means its output must first "unwind" back through the entire saturated range before it can meaningfully re-engage — causing severe transfer delay or a bump.
- **Standard solution**: external-reset feedback (also called "tracking" or "batch unit" anti-windup), where every non-selected controller's integral term is continuously forced to track the *selector's actual output* rather than its own unconstrained calculation, so it is always ready for a bumpless handoff the instant it becomes the active signal.
- Most modern DCS/PLC PID function blocks provide a dedicated tracking input (`TRK_IN`/`TRK_VAL` or vendor-equivalent) specifically for this purpose in selector/override configurations.

### Selector Control vs. Related Architectures

| Aspect | Selector/Override Control | Cascade Control | Split-Range Control |
| --- | --- | --- | --- |
| Structure | Multiple controllers, one final element, signal selector chooses winner | Nested master/slave loops on one final path | One controller, output distributed to multiple final elements |
| Purpose | Constraint/limit protection while normally regulating a primary variable | Faster rejection of inner-loop disturbances | Extending range or switching actuator function across the same variable |
| Key implementation risk | Integral windup of idle controllers | Outer loop must be tuned slower than inner loop | Dead zone / discontinuity at crossover |

### Related Topics

- Anti-windup techniques and external-reset (tracking) feedback in PID
- Cascade control architecture (master/slave loop tuning)
- Split-range control and multi-actuator range mapping
- Safety instrumented systems (SIS) vs. soft override control — functional distinctions
- Auctioneering control for redundant sensor arrays
- Bumpless transfer and manual/auto controller switching