## First-Order System Response and Time Constants

### Purpose and Context

The first-order system is the simplest non-trivial dynamic system in control theory and the building block from which second-order and higher-order response analysis is developed. Several plants already derived in this curriculum reduce to first-order form — most notably the DC motor angular velocity transfer function ($\Omega(s)/V_a(s) = K_m/(\tau_m s+1)$) and the RLC current-output transfer function's dominant term. Understanding first-order time-domain behavior is a direct prerequisite to interpreting the more complex overshoot/settling-time metrics used for second-order systems.

### Standard First-Order Transfer Function Form

$$G(s) = \frac{K}{\tau s + 1}$$

or equivalently, in pole-form:

$$G(s) = \frac{K/\tau}{s+1/\tau} = \frac{Kp}{s+p}, \quad p = \frac{1}{\tau}$$

| Parameter | Meaning |
| --- | --- |
| $K$ | DC (steady-state) gain — output-to-input ratio at $t\to\infty$ for a step input |
| $\tau$ | Time constant (seconds) — governs the speed of the response |
| $p = 1/\tau$ | Pole location (must satisfy $p>0$, i.e., $\tau>0$, for a stable system) |

### Step Response Derivation

For a unit step input $R(s) = 1/s$:

$$C(s) = G(s)R(s) = \frac{K}{\tau s+1}\cdot\frac{1}{s} = \frac{K}{s(\tau s+1)}$$

Applying partial fraction expansion (standard distinct-real-pole case, previously established methodology):

$$C(s) = \frac{K}{s} - \frac{K\tau}{\tau s+1} = \frac{K}{s} - \frac{K}{s+1/\tau}$$

Inverse Laplace transform:

$$\boxed{c(t) = K\left(1 - e^{-t/\tau}\right), \quad t\geq 0}$$

This single equation is the complete time-domain description of first-order step response, and essentially every performance metric for first-order systems is derived by evaluating or manipulating this expression.

### The Physical Meaning of the Time Constant

$\tau$ is defined as the time at which the response reaches **63.2%** of its total change toward the final value:

$$c(\tau) = K(1-e^{-1}) = K(1-0.368) = 0.632K$$

This specific percentage arises directly from $e^{-1} \approx 0.368$ and is the standard, universally-used definition for extracting $\tau$ from experimental step-response data (directly reused in the system identification methodology established previously for DC motor parameter extraction).

**Standard response milestones** (all derived by solving $c(t)/K = \text{fraction}$ for $t$):

| Time elapsed | Fraction of final value reached |
| --- | --- |
| $t = \tau$ | 63.2% |
| $t = 2\tau$ | 86.5% |
| $t = 3\tau$ | 95.0% |
| $t = 4\tau$ | 98.2% |
| $t = 5\tau$ | 99.3% |

The common engineering rule of thumb that a first-order system "settles" within **$4$ to $5$ time constants** derives directly from this table — at $4\tau$ the response is within 2% of final value (matching the standard 2% settling-time criterion), and at $5\tau$ within roughly 1%.

### Formal Performance Metrics

**Settling time** (2% criterion, the most common convention):

$$t_s \approx 4\tau$$

(Derived by setting $e^{-t_s/\tau} = 0.02$ and solving: $t_s = -\tau\ln(0.02) \approx 3.91\tau \approx 4\tau$.)

**Rise time** (10%–90%, the standard convention for first-order systems — note this differs from the 0%–100% convention sometimes used for underdamped second-order systems):

$$t_r = \tau\ln(9) \approx 2.2\tau$$

(Derived from $t_{90\%} - t_{10\%}$, where $t_{90\%} = \tau\ln(10)$ and $t_{10\%} = \tau\ln(10/9)$.)

**No overshoot, no oscillation**: a first-order system's step response is always monotonic — it approaches the final value smoothly from one direction and never overshoots, a direct consequence of having only a single real pole (as opposed to the complex conjugate poles responsible for oscillatory overshoot in underdamped second-order systems).

### Worked Example: DC Motor Velocity Response

Using the previously derived DC motor angular velocity transfer function with $K_m = 10\ \text{rad/s/V}$, $\tau_m = 0.2\ \text{s}$, subjected to a 5V step input:

$$\Omega(s) = \frac{10}{0.2s+1}\cdot\frac{5}{s}$$



$$\omega(t) = 5K_m\left(1-e^{-t/\tau_m}\right) = 50\left(1-e^{-t/0.2}\right)\ \text{rad/s}$$

At $t=0.2\ \text{s}$ (one time constant): $\omega = 50(0.632) = 31.6\ \text{rad/s}$

Settling time: $t_s \approx 4(0.2) = 0.8\ \text{s}$ — the motor reaches approximately 98% of its 50 rad/s final speed within 0.8 seconds.

### Impulse and Ramp Response (Completeness)

**Impulse response** ($R(s)=1$): directly the inverse Laplace transform of $G(s)$ itself:

$$c(t) = \frac{K}{\tau}e^{-t/\tau}$$

This decays monotonically from $K/\tau$ at $t=0$ toward zero — physically, the system's natural (unforced) response mode.

**Ramp response** ($R(s) = 1/s^2$):

$$C(s) = \frac{K}{s^2(\tau s+1)}$$

Partial fraction expansion yields:

$$c(t) = K\left(t - \tau + \tau e^{-t/\tau}\right)$$

For large $t$, this approaches $c(t) \to K(t-\tau)$ — a ramp output lagging the ramp input by exactly $\tau$ time units and offset by steady-state tracking error $K\tau$ per unit ramp slope (relevant to steady-state error analysis for type-0 vs. type-1 systems).

### Diagram: First-Order Step Response Curve (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 260">
<text x="100" y="20" font-size="14" font-family="sans-serif" font-weight="bold">First-Order Step Response (svg_diagram)</text>
<line x1="50" y1="220" x2="450" y2="220" stroke="black" stroke-width="2" />
<line x1="50" y1="220" x2="50" y2="40" stroke="black" stroke-width="2" />
<text x="440" y="235" font-size="12" font-family="sans-serif">t</text>
<text x="30" y="45" font-size="12" font-family="sans-serif">c(t)</text>
<line x1="50" y1="60" x2="450" y2="60" stroke="gray" stroke-width="1" stroke-dasharray="4" />
<text x="455" y="63" font-size="11" font-family="sans-serif">K</text>
<path d="M50,220 C 100,220 100,90 180,70 S 280,60 450,60" stroke="blue" stroke-width="2" fill="none" />
<line x1="130" y1="220" x2="130" y2="119" stroke="gray" stroke-width="1" stroke-dasharray="3" />
<line x1="50" y1="119" x2="130" y2="119" stroke="gray" stroke-width="1" stroke-dasharray="3" />
<text x="120" y="235" font-size="11" font-family="sans-serif">tau</text>
<text x="15" y="123" font-size="11" font-family="sans-serif">0.632K</text>
<circle cx="130" cy="119" r="3" fill="red" />
</svg>

### Multiple Time Constants: Effective Dominant Pole

For higher-order systems with one pole much slower than the others (e.g., $\tau_1 \gg \tau_2, \tau_3,\ldots$), the slowest pole dominates the settling behavior — the **dominant pole approximation**. This is why the DC motor's reduced (armature-inductance-neglected) first-order model is justified when the mechanical time constant is significantly larger than the electrical time constant: the faster electrical dynamics settle out well before the mechanical response completes, making its contribution negligible to the overall observed step response shape.

### First-Order Systems with a Zero

A first-order system with an added zero, $G(s) = \dfrac{K(as+1)}{\tau s+1}$, produces a step response with the same exponential time constant $\tau$ but a modified initial slope and potential initial "kick" in the response (overshoot-like behavior from a zero, distinct from pole-driven oscillatory overshoot). **[Inference]** This effect becomes more pronounced as $a$ approaches or exceeds $\tau$, though a full treatment of pole-zero interaction is typically addressed as a distinct topic from pure first-order analysis.

### Common Pitfalls

- **Confusing time constant with settling time**: $\tau$ is the 63.2% point, not the settling time; the two are related by a fixed multiplicative factor ($t_s\approx4\tau$) but are not interchangeable terms.
- **Applying second-order overshoot formulas to first-order systems**: first-order step responses never overshoot; observing overshoot in real data indicates the system is not accurately modeled as purely first-order (a hint to revisit the assumed model order during system identification).
- **Misidentifying $\tau$ from noisy experimental data**: reading the 63.2% point directly off noisy measured data without smoothing or curve-fitting can produce a poor $\tau$ estimate — standard practice fits the full exponential curve via least-squares rather than reading a single point.
- **Forgetting the negative-pole stability requirement**: $\tau > 0$ (equivalently $p>0$) is required for a stable, decaying response; a negative time constant corresponds to an unstable, growing exponential.

**Related Topics**

- Second-order system response and standard performance metrics (overshoot, peak time)
- Electromechanical systems (DC motors) — primary first-order plant example
- System identification from experimental data (time-constant extraction methodology)
- Dominant pole approximation for higher-order system reduction
- Steady-state error and system type classification
- Pole-zero effects on transient response