## Split-Range Control


### Definition and Core Concept

Split-range control is a control architecture in which a single controller's output signal is divided across two (or more) final control elements, each acting over a distinct, non-overlapping (or partially overlapping) portion of the controller's output range. This allows one control loop to manipulate two different actuators sequentially to cover a wider range of process action than either actuator could achieve alone, or to switch between heating/cooling, charging/venting, or coarse/fine control mechanisms using a single measured variable and a single controller.

The defining characteristic distinguishing split-range from cascade or ratio control (covered elsewhere in this chapter) is that split-range involves **one controller output driving multiple final elements through range-mapping logic**, rather than multiple nested control loops or a multiplicative relationship between two flows.

### Key Points

- The controller itself (the PID algorithm) is unaware that its output is being split — it computes a single 0–100% output based on process error, exactly as in a standard single-loop configuration.
- The splitting occurs downstream, in signal-conditioning/characterization blocks (historically pneumatic relays or I/P positioners with staggered spring ranges; in modern DCS/PLC systems, implemented as software function blocks).
- Common applications: simultaneous heating/cooling of a reactor jacket, pressure control via both a vent valve and a makeup/pressurizing valve, dual-valve control for wide-rangeability flow control (small trim valve + large valve).
- Split-range control introduces the risk of a discontinuity or dead zone at the transition point between the two elements if the ranges are not carefully overlapped or aligned; this is a primary tuning and commissioning concern.

### Standard Architecture

A single PID controller output $u(t) \in [0, 100]\%$ is mapped through two independent linear (or characterized) transfer functions to generate the individual valve demand signals $V_1$ and $V_2$.

**Example: Heating/Cooling Split (0–50% = Cooling, 50–100% = Heating)**

$$V_{cool}(u) =
\begin{cases}
100 - 2u & 0 \le u < 50 \\
0 & 50 \le u \le 100
\end{cases}$$



$$V_{heat}(u) =
\begin{cases}
0 & 0 \le u < 50 \\
2(u - 50) & 50 \le u \le 100
\end{cases}$$

At $u = 50\%$, both valves are commanded fully closed — this is the control system's "null" or dead-band point, corresponding to no net heating or cooling demand.

### Block Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" font-family="sans-serif" font-size="14">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Split-Range Control: Reactor Temperature (svg_diagram)</text>


<rect x="40" y="160" width="140" height="50" fill="#e6f0ff" stroke="black" />
<text x="110" y="190" text-anchor="middle">TT-1 (Temp)</text>

<rect x="260" y="160" width="140" height="50" fill="#fff2cc" stroke="black" />
<text x="330" y="190" text-anchor="middle">TIC-1 (PID)</text>
<line x1="180" y1="185" x2="260" y2="185" stroke="black" marker-end="url(#arrow2)" />

<rect x="260" y="80" width="140" height="40" fill="#f4f4f4" stroke="black" />
<text x="330" y="104" text-anchor="middle">Temp SP</text>
<line x1="330" y1="120" x2="330" y2="160" stroke="black" marker-end="url(#arrow2)" />

<rect x="480" y="160" width="160" height="50" fill="#ffe6e6" stroke="black" />
<text x="560" y="182" text-anchor="middle">Split-Range Block</text>
<text x="560" y="198" text-anchor="middle">0-50% / 50-100%</text>
<line x1="400" y1="185" x2="480" y2="185" stroke="black" marker-end="url(#arrow2)" />

<rect x="700" y="100" width="150" height="50" fill="#e6ffff" stroke="black" />
<text x="775" y="130" text-anchor="middle">Cooling Valve (0-50%)</text>
<line x1="640" y1="175" x2="700" y2="130" stroke="black" marker-end="url(#arrow2)" />

<rect x="700" y="230" width="150" height="50" fill="#ffece6" stroke="black" />
<text x="775" y="260" text-anchor="middle">Heating Valve (50-100%)</text>
<line x1="640" y1="195" x2="700" y2="245" stroke="black" marker-end="url(#arrow2)" />

<rect x="330" y="320" width="240" height="50" fill="#e6e6e6" stroke="black" />
<text x="450" y="350" text-anchor="middle">Reactor Jacket / Process</text>
<line x1="775" y1="150" x2="775" y2="345" stroke="black" />
<line x1="775" y1="345" x2="570" y2="345" stroke="black" marker-end="url(#arrow2)" />
<line x1="775" y1="280" x2="775" y2="345" stroke="black" />
<line x1="330" y1="320" x2="110" y2="320" stroke="black" />
<line x1="110" y1="320" x2="110" y2="210" stroke="black" stroke-dasharray="4,3" marker-end="url(#arrow2)" />
</svg>

### Range Mapping Table

For a controller output range of 0–100%, a typical two-way split configuration:

| Controller Output (u) | Valve A (e.g., Cooling) | Valve B (e.g., Heating) |
| --- | --- | --- |
| 0% | 100% open | 0% (closed) |
| 25% | 50% open | 0% (closed) |
| 50% | 0% (closed) | 0% (closed) |
| 75% | 0% (closed) | 50% open |
| 100% | 0% (closed) | 100% open |

Some designs use **overlapping split ranges** (e.g., Valve A active 0–55%, Valve B active 45–100%) to guarantee a smooth handoff and avoid a true dead zone, at the cost of brief simultaneous actuation near the crossover — acceptable when the two actions are not directly antagonistic, but potentially wasteful (e.g., simultaneously heating and cooling) if they are.

### Worked Example: Reactor Jacket Temperature Control

A reactor must be held at $85\,^\circ\text{C}$. A single TIC-1 controller output drives:

- 0–50%: chilled water valve (cooling), inverse-acting (0% output → valve fully open)
- 50–100%: steam valve (heating), direct-acting (100% output → valve fully open)

If the PID computes $u = 30\%$ (process running cool, needs less cooling than max):

$$V_{cool} = 100 - 2(30) = 40\%\ \text{open}$$



$$V_{heat} = 0\%$$

If an exothermic reaction spike drives $u$ to $80\%$ (needs heating — note this indicates the *cooling demand has dropped below zero*, i.e., actual heating is required):

$$V_{heat} = 2(80 - 50) = 60\%\ \text{open}$$



$$V_{cool} = 0\%$$

**Note on valve sizing**: The two valves need not have identical $C_v$ characteristics or identical fail-safe actions; split-range control is often deliberately used to pair a small "trim" valve for fine control near normal operating conditions with a large valve for coarse/emergency correction, each occupying a different segment of the split range. [Inference: exact split points and valve $C_v$ ratios are process- and vendor-specific design decisions, not universal standards.]

### Commissioning and Tuning Considerations

- **Dead-zone verification**: After configuring split points, the crossover region must be tested to confirm neither valve exhibits excessive stiction or backlash exactly at the handoff, which can produce limit-cycling as the controller output hovers near the split point.
- **Valve characterization mismatch**: If one leg (e.g., the heating valve) has an equal-percentage trim and the other (cooling) has linear trim, the effective process gain seen by the single PID controller changes discontinuously at the crossover — this can require gain scheduling or characterizer blocks on each output leg to linearize the combined response.
- **Fail-safe behavior**: Because two independent final control elements are involved, loss-of-signal or loss-of-air failure modes must be evaluated for *both* legs; a common design intent is fail-safe-closed on both to avoid uncontrolled simultaneous heating and cooling on signal loss.
- **Anti-windup**: Standard PID anti-windup logic still applies to the single underlying controller output; the split itself does not need separate anti-windup unless additional cascaded or overridden logic is layered on top.

### Related Topics

- Valve characterization (linear, equal-percentage, quick-opening) and its effect on loop gain
- Override/selector control (high-select, low-select) as an alternative multi-actuator strategy
- Cascade control architecture and inner/outer loop tuning
- Ratio control for multi-stream flow proportioning
- Wide-rangeability flow control using dual valves in parallel
- Anti-windup and bumpless transfer in PID implementations