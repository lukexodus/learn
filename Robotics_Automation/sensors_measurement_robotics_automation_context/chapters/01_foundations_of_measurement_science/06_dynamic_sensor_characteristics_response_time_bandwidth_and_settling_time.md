## Dynamic Sensor Characteristics: Response Time, Bandwidth, and Settling Time


### Overview

Dynamic characteristics describe how a sensor's output evolves over time in response to a time-varying input, in contrast to static characteristics, which describe behavior only after transients have decayed. In robotics and automation, most measurands of practical interest — joint angles during motion, contact forces during manipulation, velocities during navigation — are inherently time-varying, making dynamic response the determining factor in whether a sensor can be trusted inside a real-time feedback control loop. Response time, bandwidth, and settling time are the primary metrics used to characterize this behavior.

### Modeling Sensor Dynamic Response

Sensors are commonly modeled as linear time-invariant (LTI) systems of first or second order, since most sensing elements are dominated by a single energy-storage mechanism (first order) or an interplay of two (second order, typically involving mass/inertia and a restoring force with damping).

**First-Order Sensor Model**

Many thermal and simple electrical sensors (e.g., thermocouples, thermistors, RC-filtered signal chains) are well-approximated by a first-order differential equation:

$$\tau \frac{dy}{dt} + y = K x(t)$$

where $\tau$ is the **time constant**, $K$ is the static sensitivity, $x(t)$ is the input, and $y(t)$ is the output.

For a step input of magnitude $x_0$, the step response is:

$$y(t) = K x_0 \left(1 - e^{-t/\tau}\right)$$

**Second-Order Sensor Model**

Sensors with inertial or mechanically resonant elements (e.g., accelerometers, pressure diaphragms, mechanical gyroscopes) are typically modeled as second-order systems:

$$\frac{1}{\omega_n^2}\frac{d^2y}{dt^2} + \frac{2\zeta}{\omega_n}\frac{dy}{dt} + y = K x(t)$$

where $\omega_n$ is the **natural (undamped) angular frequency** and $\zeta$ is the **damping ratio**.

| Damping Condition | $\zeta$ Value | Step Response Behavior |
| --- | --- | --- |
| Underdamped | $0 < \zeta < 1$ | Oscillatory, overshoots before settling |
| Critically damped | $\zeta = 1$ | Fastest response without overshoot |
| Overdamped | $\zeta > 1$ | Slow, no overshoot |

### Response Time

**Response time** quantifies how quickly a sensor's output reaches a specified fraction of its final value following a step change in input. Two conventions dominate practice.

**Time Constant ($\tau$)** — for first-order systems, the time required to reach $63.2\%$ ($1 - 1/e$) of the final value change. By convention, "fully settled" for practical purposes is often approximated at $5\tau$ (99.3% of final value).

| Elapsed Time | % of Final Value Reached |
| --- | --- |
| $1\tau$ | 63.2% |
| $2\tau$ | 86.5% |
| $3\tau$ | 95.0% |
| $4\tau$ | 98.2% |
| $5\tau$ | 99.3% |

**$T_{10-90}$ Rise Time** — the time to transition from 10% to 90% of the final value change, commonly used for optical and some electronic sensors where the initial lag near 0% is less physically meaningful to capture.

**Example**

A thermocouple with $\tau = 2.5\ s$ is suddenly immersed in a fluid at a new steady temperature. To reach 95% of the final reading:

$$t_{95\%} = 3\tau = 3 \times 2.5\ s = 7.5\ s$$

If this thermocouple is used to monitor a process that changes temperature over a 1-second timescale, its response is far too slow to track the process accurately — the sensor output will substantially lag and smooth out the true thermal dynamics.

### Visualizing First-Order Step Response

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">First-Order Step Response (svg_diagram)</text>
<line x1="70" y1="280" x2="650" y2="280" stroke="#374151" stroke-width="1.5" />
<line x1="70" y1="280" x2="70" y2="50" stroke="#374151" stroke-width="1.5" />
<text x="360" y="315" text-anchor="middle" font-size="12" fill="#374151">Time</text>
<text x="30" y="165" text-anchor="middle" font-size="12" fill="#374151" transform="rotate(-90 30 165)">Output</text>

<line x1="70" y1="80" x2="650" y2="80" stroke="#9ca3af" stroke-width="1" stroke-dasharray="4,3" />
<text x="600" y="72" font-size="11" fill="#6b7280">Final value (100%)</text>

<line x1="70" y1="205" x2="200" y2="205" stroke="#059669" stroke-width="1" stroke-dasharray="3,2" />
<line x1="200" y1="205" x2="200" y2="280" stroke="#059669" stroke-width="1" stroke-dasharray="3,2" />
<text x="205" y="200" font-size="11" fill="#059669">63.2% at t = tau</text>

<path d="M 70 280 C 130 220, 160 210, 200 205 C 280 190, 350 130, 450 95 C 520 88, 580 82, 650 80" fill="none" stroke="#2563eb" stroke-width="2.5" />

<text x="200" y="305" text-anchor="middle" font-size="11" fill="`#374151`">tau</text>

</svg>

### Bandwidth

**Bandwidth** defines the range of input signal frequencies over which a sensor faithfully reproduces the input's amplitude and phase, within specified tolerance. It is most commonly reported as the **-3 dB bandwidth**: the frequency at which the output amplitude has dropped to $1/\sqrt{2} \approx 70.7\%$ of its low-frequency (DC) value.

For a first-order system, bandwidth relates directly to the time constant:

$$f_{-3dB} = \frac{1}{2\pi\tau}$$

For a second-order underdamped system, bandwidth relates to natural frequency and damping ratio:

$$f_{BW} \approx \frac{f_n}{2\pi}\sqrt{1 - 2\zeta^2 + \sqrt{2 - 4\zeta^2 + 4\zeta^4}}$$

**Key Points**

- Time constant and bandwidth are inversely related — a fast-responding sensor (small $\tau$) inherently has wide bandwidth, and vice versa; this is a fundamental trade-off, not an independent design choice.
- A sensor's usable bandwidth in a real application must exceed the highest frequency component of interest in the physical phenomenon being measured (per the sensing-side analogue of the Nyquist criterion applied to analog signal fidelity, separate from digital sampling-rate Nyquist considerations).
- Sensors are frequently deliberately bandwidth-limited (via analog low-pass filtering) below their raw physical response bandwidth to suppress out-of-band noise and prevent aliasing prior to digitization — this is a standard anti-aliasing design pattern in sensor front-ends feeding an ADC.

### Settling Time

**Settling time** ($t_s$) is the time required for a system's output, following a step input, to enter and remain within a specified error band (commonly $\pm 2\%$ or $\pm 5\%$) around the final steady-state value. Unlike the time constant (a fixed property of a first-order system), settling time for a second-order underdamped system depends on both $\omega_n$ and $\zeta$, since overshoot and ringing must fully decay before the output remains within tolerance.

For a second-order underdamped system, settling time to within a $\pm 2\%$ band is commonly approximated as:

$$t_s \approx \frac{4}{\zeta \omega_n}$$

**Key Points**

- Settling time is distinct from rise time: a lightly damped (underdamped, low $\zeta$) sensor can have a fast initial rise time yet a long settling time due to persistent oscillatory ringing around the final value.
- Overshoot magnitude for a second-order underdamped step response is given by $M_p = e^{-\pi\zeta/\sqrt{1-\zeta^2}}$, directly trading off against settling time as $\zeta$ is varied by design (e.g., via mechanical damping or electronic filtering).
- In force/torque sensors and accelerometers used for robotic contact sensing, excessive settling time or ringing can produce misleading transient readings that a fast control loop may misinterpret as genuine rapid load changes.

### Visualizing Underdamped Second-Order Response

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" font-family="sans-serif">
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Underdamped Second-Order Step Response (svg_diagram)</text>
<line x1="70" y1="280" x2="650" y2="280" stroke="#374151" stroke-width="1.5" />
<line x1="70" y1="280" x2="70" y2="50" stroke="#374151" stroke-width="1.5" />
<text x="360" y="315" text-anchor="middle" font-size="12" fill="#374151">Time</text>
<text x="30" y="165" text-anchor="middle" font-size="12" fill="#374151" transform="rotate(-90 30 165)">Output</text>

<line x1="70" y1="150" x2="650" y2="150" stroke="#9ca3af" stroke-width="1" stroke-dasharray="4,3" />
<rect x="70" y="140" width="580" height="20" fill="#d1fae5" fill-opacity="0.5" />
<text x="600" y="142" font-size="11" fill="#6b7280">+/-2% band</text>

<path d="M 70 280 C 110 180, 130 90, 160 80 C 190 72, 220 130, 250 155 C 280 175, 310 145, 340 148 C 370 150, 400 138, 430 150 C 470 152, 520 150, 650 150" fill="none" stroke="#2563eb" stroke-width="2.5" />

<line x1="430" y1="150" x2="430" y2="280" stroke="#dc2626" stroke-width="1.5" stroke-dasharray="3,2" />
<text x="435" y="270" font-size="11" fill="#dc2626">Settling time t_s</text>
<text x="160" y="65" font-size="11" fill="#2563eb">Overshoot</text>
</svg>

### Comparative Summary

| Characteristic | Question Answered | First-Order Analogue | Governs |
| --- | --- | --- | --- |
| Time constant / response time | How fast does output initially react? | $\tau$ | Ability to track fast transients |
| Bandwidth | Over what frequency range is output faithful? | $f_{-3dB} = 1/(2\pi\tau)$ | Maximum trackable signal frequency |
| Settling time | When does output stay within tolerance of final value? | $\approx 5\tau$ (first-order) | Sample-and-move timing in control loops |

### System-Level Relevance in Robotics and Automation

```mermaid
flowchart TD
    A["Physical Phenomenon<br/>(time-varying, frequency content up to f_signal)"] --> B["Sensor Dynamic Response<br/>tau, omega_n, zeta"]
    B --> C{"Sensor bandwidth<br/>f_-3dB >= f_signal?"}
    C -->|No| D["Signal attenuated/distorted<br/>Amplitude and phase lag introduced"]
    C -->|Yes| E["Faithful signal reproduction"]
    D --> F["Control loop acts on<br/>distorted feedback"]
    E --> G["Control loop acts on<br/>accurate, timely feedback"]
    F --> H["Risk: instability, sluggish response,<br/>or missed fast events"]
    G --> I["Stable, well-tuned closed-loop control"]
```

**Example**

A robot arm's force-torque sensor is specified with a natural frequency $f_n = 500\ Hz$ and damping ratio $\zeta = 0.6$ (underdamped). The arm's contact-force control loop runs at $1\ kHz$ and must detect and react to contact transients occurring within approximately $5\ ms$.

Settling time estimate: $t_s \approx 4/(\zeta \omega_n) = 4/(0.6 \times 2\pi \times 500) \approx 2.12\ ms$

**Conclusion**

Since the sensor's settling time (~2.12 ms) is comfortably shorter than the ~5 ms contact-transient timescale the control loop must react to, the sensor's dynamic response is unlikely to be the limiting factor for this application — though the control loop's own sample period ($1\ ms$ at $1\ kHz$) and any additional filtering delay in the signal chain would need to be added to the total loop latency budget before drawing a final conclusion about overall system responsiveness to contact events.

### Common Pitfalls

- Selecting a sensor based solely on static accuracy specifications while overlooking whether its bandwidth is sufficient for the dynamics of the intended application — a highly accurate but slow sensor can be functionally useless in a fast control loop.
- Confusing rise time with settling time for underdamped sensors, underestimating the true time required before a reading can be trusted as representative of steady state.
- Failing to account for additional phase lag and effective bandwidth reduction introduced by anti-aliasing filters or digital signal-processing stages downstream of the physical sensing element.
- Assuming a manufacturer's quoted bandwidth or time-constant figure holds under all loading, mounting, or coupling-medium conditions; response dynamics, especially for thermal and mechanically coupled sensors, are frequently condition-dependent. [Unverified] the degree of this dependence for a specific sensor should be confirmed against its datasheet's stated test conditions rather than assumed to generalize.

### Related Topics

- Static Sensor Characteristics: Linearity, Hysteresis, and Dead Band
- Analog Signal Conditioning and Anti-Aliasing Filter Design
- Sampling Theory and the Nyquist-Shannon Sampling Criterion
- Control Loop Timing, Latency Budgets, and Closed-Loop Stability
- Second-Order System Response and Damping Ratio Design Trade-offs
- Force/Torque Sensing in Robotic Manipulation and Contact Detection