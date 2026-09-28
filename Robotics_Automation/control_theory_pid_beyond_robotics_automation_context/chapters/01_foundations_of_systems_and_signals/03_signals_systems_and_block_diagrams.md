## Signals, Systems, and Block Diagrams


### Signals

A **signal** is a function that conveys information by varying over time (or another independent variable such as space or frequency). In control and robotics, signals represent physical quantities: voltages, positions, velocities, forces, temperatures, or abstract quantities like error values.

**Classification of Signals**

| Criterion | Categories |
| --- | --- |
| Time domain | Continuous-time $x(t)$ vs. discrete-time $x[k]$ |
| Amplitude | Continuous-amplitude (analog) vs. discrete-amplitude (digital/quantized) |
| Determinism | Deterministic vs. stochastic (random/noisy) |
| Periodicity | Periodic vs. aperiodic |
| Energy | Energy signals (finite total energy) vs. power signals (finite average power) |

A signal that is both discrete-time and discrete-amplitude is termed a **digital signal** — the form in which a microcontroller or digital signal processor actually receives sensor data after analog-to-digital conversion (ADC).

**Common Test Signals**

Control engineers use standardized reference signals to characterize system response:

- **Step input**: $r(t) = A \cdot u(t)$, where $u(t)$ is the unit step function. Models a sudden setpoint change (e.g., commanding a motor to instantly jump to a new speed).
- **Ramp input**: $r(t) = A t \cdot u(t)$. Models a constantly increasing reference (e.g., tracking a linearly moving target).
- **Impulse input**: $r(t) = A \delta(t)$. An idealized instantaneous disturbance, used to derive the impulse response, which for LTI systems fully characterizes the system.
- **Sinusoidal input**: $r(t) = A \sin(\omega t)$. Used for frequency-response analysis (Bode plots).

### Systems

A **system** is an entity that processes an input signal $u(t)$ to produce an output signal $y(t)$, typically written as an operator:

$$y(t) = \mathcal{H}\{u(t)\}$$

This is a refresher-level restatement of the dynamical system concept: internally, most physical systems relevant to control are dynamical systems whose output depends on an internal state evolving via differential or difference equations.

**Key System Properties**

- **Linearity**: A system is linear if it satisfies superposition: $\mathcal{H}\{a u_1 + b u_2\} = a\mathcal{H}\{u_1\} + b\mathcal{H}\{u_2\}$.
- **Time-invariance**: A system is time-invariant if a time-shifted input produces an identically time-shifted output: $\mathcal{H}\{u(t - \tau)\} = y(t - \tau)$.
- **Causality**: The output at time $t$ depends only on present and past inputs, never future ones — a hard physical requirement for any real-time controllable system.
- **Stability**: Bounded input produces bounded output (BIBO stability), a property analyzed extensively once feedback loops are introduced.
- **Memory**: A system has memory if its output depends on past inputs/states, not just the instantaneous input (any dynamical system with a nonzero state has memory; a static gain $y = Kx$ does not).

Systems satisfying both linearity and time-invariance are called **LTI systems** — the foundation of classical control theory, since they are fully characterized by either their impulse response $h(t)$ or their transfer function $G(s)$, and the output for any input can be computed via convolution:

$$y(t) = (u * h)(t) = \int_{-\infty}^{\infty} u(\tau) h(t - \tau)\,d\tau$$

### Block Diagrams

A **block diagram** is the standard graphical language for representing how signals flow through interconnected system components. Each block represents a mathematical operation (typically a transfer function in the Laplace domain), and lines with arrows represent signal flow direction.

**Core Block Diagram Elements**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 300" font-family="sans-serif">
<text x="360" y="20" font-size="14" font-weight="bold" text-anchor="middle">Block Diagram Primitive Elements (svg_diagram)</text>


<text x="60" y="55" font-size="12" font-weight="bold">1. Block (transfer function)</text>

<line x1="20" y1="80" x2="70" y2="80" stroke="black" marker-end="url(#ar)" />

<rect x="70" y="60" width="80" height="40" fill="none" stroke="black" />

<text x="110" y="84" font-size="12" text-anchor="middle">G(s)</text>

<line x1="150" y1="80" x2="200" y2="80" stroke="black" marker-end="url(#ar)" />

<text x="15" y="72" font-size="10">u(t)</text>

<text x="205" y="84" font-size="10">y(t)</text>



<text x="380" y="55" font-size="12" font-weight="bold">2. Summing junction</text>

<circle cx="420" cy="80" r="14" fill="none" stroke="black" />

<text x="420" y="85" font-size="14" text-anchor="middle">Σ</text>

<line x1="370" y1="70" x2="406" y2="76" stroke="black" marker-end="url(#ar)" />

<text x="365" y="65" font-size="10">+r</text>

<line x1="370" y1="95" x2="406" y2="86" stroke="black" marker-end="url(#ar)" />

<text x="365" y="105" font-size="10">-y</text>

<line x1="434" y1="80" x2="480" y2="80" stroke="black" marker-end="url(#ar)" />

<text x="485" y="84" font-size="10">e = r - y</text>



<text x="60" y="160" font-size="12" font-weight="bold">3. Pickoff (branch) point</text>

<line x1="20" y1="190" x2="150" y2="190" stroke="black" marker-end="url(#ar)" />

<circle cx="90" cy="190" r="2.5" fill="black" />

<line x1="90" y1="190" x2="90" y2="230" stroke="black" />

<line x1="90" y1="230" x2="150" y2="230" stroke="black" marker-end="url(#ar)" />

<text x="155" y="194" font-size="10">forward path</text>

<text x="155" y="234" font-size="10">feedback/tap path</text>



<text x="380" y="160" font-size="12" font-weight="bold">4. Signal flow arrow</text>

<line x1="380" y1="190" x2="460" y2="190" stroke="black" marker-end="url(#ar)" />

<text x="465" y="194" font-size="10">direction of signal propagation</text>

</svg>

**Element Definitions**

- **Block**: Represents a system's transfer function $G(s)$; multiplies the input signal (in the Laplace domain) by $G(s)$ to produce the output.
- **Summing junction (comparator)**: Adds or subtracts multiple signals; the $+/-$ signs on each incoming arrow indicate the operation. This is the element that computes the error signal $e(t) = r(t) - y(t)$ central to feedback control (a concept formally introduced when comparing open-loop and closed-loop control structures).
- **Pickoff point**: A single signal branches into two or more identical copies, routed to different parts of the diagram (e.g., feeding the output back to a summing junction while also sending it onward).
- **Arrow**: Indicates signal flow direction; block diagrams are strictly directional and causal.

### Block Diagram Reduction Rules

Complex block diagrams can be algebraically simplified into a single equivalent transfer function using standard reduction rules:

**Series (cascade) combination:**

$$G_{eq}(s) = G_1(s) \, G_2(s)$$

**Parallel combination:**

$$G_{eq}(s) = G_1(s) + G_2(s)$$

**Feedback loop combination** (negative feedback, forward path $G(s)$, feedback path $H(s)$):

$$G_{eq}(s) = \frac{G(s)}{1 + G(s)H(s)}$$

This feedback reduction formula is the same closed-loop transfer function structure encountered when comparing open-loop and closed-loop control, generalized here to include a non-unity feedback element $H(s)$ (e.g., sensor dynamics or scaling).

```mermaid
flowchart LR
    R[Reference R(s)] --> Sum((Σ))
    Sum --> G[Forward Path G(s)]
    G --> Y[Output Y(s)]
    Y --> H[Feedback Path H(s)]
    H --> Sum
```

### Worked Example: Reducing a Two-Block Feedback Diagram

**Example**

Consider a forward path $G(s) = \dfrac{10}{s+2}$ and a feedback path $H(s) = 1$ (unity feedback, i.e., the sensor directly measures the output with no scaling or dynamics).

Applying the feedback reduction formula:

$$G_{eq}(s) = \frac{G(s)}{1 + G(s)H(s)} = \frac{\frac{10}{s+2}}{1 + \frac{10}{s+2}} = \frac{10}{s + 2 + 10} = \frac{10}{s + 12}$$

The closed-loop system behaves as a single first-order transfer function with a pole at $s = -12$, faster than the open-loop pole at $s = -2$ — illustrating how feedback can reshape system dynamics (here, increasing bandwidth/speed of response) purely through algebraic block diagram reduction, without needing to re-derive the underlying differential equations.

### Signal Flow Graphs (Alternative Representation)

**Key Points**

For highly interconnected systems, **signal flow graphs (SFGs)** offer an alternative to block diagrams, representing signals as nodes and system relationships as directed, weighted edges (branches). Complex SFGs are reduced using **Mason's Gain Formula**:

$$T = \frac{\sum_k P_k \Delta_k}{\Delta}$$

where $P_k$ is the gain of the $k$-th forward path, $\Delta$ is the graph determinant accounting for all loop gains, and $\Delta_k$ is the cofactor of $\Delta$ for the $k$-th forward path (computed by removing loops touching that path). Mason's formula is [Inference, though standard and well-established] generally preferred over manual block diagram reduction for diagrams with many overlapping feedback loops, since it avoids repeated algebraic simplification steps.

### Relevance to PID and Beyond

Block diagrams are the primary visual and analytical tool used throughout classical control design: PID controllers themselves are drawn as a block $C(s) = K_p + \dfrac{K_i}{s} + K_d s$ placed in the forward path of a unity-feedback loop. Every subsequent topic — stability analysis, root locus, frequency response, controller tuning — is expressed and manipulated through the block diagram formalism and the signal classifications introduced here (particularly step, ramp, and impulse test signals used to evaluate transient and steady-state performance).

**Related Topics**

- Laplace transform and the s-domain
- Transfer function derivation from differential equations
- Impulse response and convolution
- Mason's Gain Formula and signal flow graphs
- Step, ramp, and impulse response analysis
- Block diagram algebra (series, parallel, feedback reduction)