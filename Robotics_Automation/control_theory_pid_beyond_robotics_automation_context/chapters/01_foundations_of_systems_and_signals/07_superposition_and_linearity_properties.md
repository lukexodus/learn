## Superposition and Linearity Properties


### The Superposition Principle

**Superposition** is the defining property of linear systems: the response of a system to a combination of inputs equals the corresponding combination of the responses to each input applied individually. It decomposes into two independently verifiable sub-properties, which together are necessary and sufficient conditions for linearity — this formalizes and extends the linearity test already introduced when distinguishing linear from nonlinear systems.

$$\mathcal{H}\{a\,u_1(t) + b\,u_2(t)\} = a\,\mathcal{H}\{u_1(t)\} + b\,\mathcal{H}\{u_2(t)\} \quad \forall a, b \in \mathbb{R}, \ \forall u_1, u_2$$

### The Two Component Properties

**Key Points**

**1. Additivity (Superposition of inputs)**

$$\mathcal{H}\{u_1(t) + u_2(t)\} = \mathcal{H}\{u_1(t)\} + \mathcal{H}\{u_2(t)\}$$

The response to the sum of two inputs equals the sum of the individual responses. Physically: if two independent disturbances or commands act on a system simultaneously, their combined effect is exactly the sum of what each would produce alone.

**2. Homogeneity (Scaling / Proportionality)**

$$\mathcal{H}\{a\,u(t)\} = a\,\mathcal{H}\{u(t)\} \quad \forall a \in \mathbb{R}$$

Scaling the input by a constant factor scales the output by the same factor. Doubling the input doubles the output; a zero input produces a zero output (a direct consequence, since $a=0$ implies $\mathcal{H}\{0\} = 0$ for any linear system — the absence of any offset/bias term).

Both properties must hold for **all** inputs and **all** scalar values, not merely for a convenient test case — a system that satisfies one property but not the other is nonlinear.

### Testing Procedure

**Example**

Consider a system $y(t) = u(t)^2$.

**Homogeneity test**: Apply $a\,u(t)$: $\mathcal{H}\{a\,u(t)\} = (a\,u(t))^2 = a^2 u(t)^2$. Expected linear result would be $a\,\mathcal{H}\{u(t)\} = a\,u(t)^2$. Since $a^2 u(t)^2 \neq a\,u(t)^2$ for $a \neq 0,1$, homogeneity fails. The system is **nonlinear**.

**Example**

Consider a system $y(t) = 4u(t) - 2\dot{u}(t)$.

**Additivity test**: $\mathcal{H}\{u_1 + u_2\} = 4(u_1+u_2) - 2(\dot u_1+\dot u_2) = [4u_1 - 2\dot u_1] + [4u_2 - 2\dot u_2] = \mathcal{H}\{u_1\} + \mathcal{H}\{u_2\}$. Passes.

**Homogeneity test**: $\mathcal{H}\{a\,u\} = 4au - 2a\dot u = a(4u - 2\dot u) = a\,\mathcal{H}\{u\}$. Passes.

Both hold for all $a, u_1, u_2$, so this system is **linear** — note it involves a derivative operator, confirming that linearity permits differentiation/integration operations as long as they act linearly on the signal (no products of signals, no nonlinear functions applied to the signal).

### Why Superposition Enables Powerful Analysis Tools

**Key Points**

Superposition is the single property that makes the entire apparatus of classical linear systems theory possible. Its practical consequences include:

- **Impulse response fully characterizes the system**: For an LTI system, once the response to a single unit impulse $h(t)$ is known, the response to *any* input can be computed via convolution, because any signal can be decomposed into a (continuous) sum of scaled, shifted impulses:

$$y(t) = \int_{-\infty}^{\infty} u(\tau)\,h(t-\tau)\,d\tau = (u * h)(t)$$

- **Frequency-domain (transfer function) analysis is valid**: The Laplace transform $G(s) = \mathcal{L}\{h(t)\}$ exists as a well-defined, fixed function precisely because superposition guarantees the input-output relationship doesn't depend on signal magnitude or the presence of other simultaneous inputs.
- **Decomposition into simpler test signals**: A complex input can be broken into steps, ramps, and sinusoids; the total response is the sum of each component's individual response. This underlies step-response and frequency-response (Bode plot) testing methodologies.
- **Modal decomposition**: For a linear state-space system, the total response can be decomposed into the sum of independent modes, each associated with one eigenvalue of $A$ — directly enabling pole/eigenvalue-based stability and performance analysis.
- **Separation of forced and natural response**: $y(t) = y_{homogeneous}(t) + y_{particular}(t)$ — the total solution to a linear differential equation splits cleanly into the system's unforced natural behavior and the response driven by the input, and these can be analyzed and summed independently.

```mermaid
flowchart TD
    A[Complex Input u_t] --> B[Decompose into u1, u2, u3 ...]
    B --> C1[Response to u1: y1]
    B --> C2[Response to u2: y2]
    B --> C3[Response to u3: y3]
    C1 --> D[Sum: y = y1 + y2 + y3]
    C2 --> D
    C3 --> D
    D --> E[Equals true response to full input u_t]
```

### Visualizing Superposition

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" font-family="sans-serif">
<text x="360" y="20" font-size="14" font-weight="bold" text-anchor="middle">Superposition: Two Inputs Summed (svg_diagram)</text>

<text x="120" y="50" font-size="11" text-anchor="middle">u1(t)</text>

<line x1="40" y1="90" x2="200" y2="90" stroke="black" />

<path d="M 50 85 L 90 60 L 130 85 L 170 60" stroke="black" fill="none" stroke-width="2" />

<line x1="210" y1="90" x2="260" y2="90" stroke="black" marker-end="url(#s1)" />

<rect x="260" y="70" width="70" height="40" fill="none" stroke="black" />

<text x="295" y="94" font-size="10" text-anchor="middle">H</text>

<line x1="330" y1="90" x2="380" y2="90" stroke="black" marker-end="url(#s1)" />

<text x="410" y="94" font-size="11">y1(t)</text>

<text x="120" y="150" font-size="11" text-anchor="middle">u2(t)</text>

<line x1="40" y1="190" x2="200" y2="190" stroke="black" />

<path d="M 50 195 L 90 165 L 130 195 L 170 175" stroke="black" fill="none" stroke-width="1.5" stroke-dasharray="4,2" />

<line x1="210" y1="190" x2="260" y2="190" stroke="black" marker-end="url(#s1)" />

<rect x="260" y="170" width="70" height="40" fill="none" stroke="black" />

<text x="295" y="194" font-size="10" text-anchor="middle">H</text>

<line x1="330" y1="190" x2="380" y2="190" stroke="black" marker-end="url(#s1)" />

<text x="410" y="194" font-size="11">y2(t)</text>

<text x="560" y="45" font-size="11" text-anchor="middle" font-weight="bold">u1+u2 through H</text>

<text x="560" y="60" font-size="10" text-anchor="middle">equals y1+y2</text>

<line x1="470" y1="140" x2="640" y2="140" stroke="black" />

<path d="M 480 140 L 520 100 L 560 140 L 600 105 L 630 130" stroke="black" fill="none" stroke-width="2" />

</svg>

### Superposition in State-Space Form

For an LTI state-space system $\dot{x} = Ax + Bu$, the full solution given initial state $x(0)$ and input $u(t)$ decomposes via the **variation of parameters** formula into two additive (superposed) components:

$$x(t) = \underbrace{e^{At}x(0)}_{\text{zero-input response}} + \underbrace{\int_0^t e^{A(t-\tau)}Bu(\tau)\,d\tau}_{\text{zero-state response}}$$

This is a direct application of superposition: the total response is the sum of (1) how the system evolves from its initial condition with no input at all, and (2) how the system responds to the input alone starting from rest ($x(0)=0$). Each term can be computed and analyzed independently.

### Failure of Superposition: Practical Consequences

**Key Points**

When a real physical system violates superposition (as covered in the sources of nonlinearity discussed under linear vs. nonlinear systems — saturation, dead zone, hysteresis, trigonometric coupling), the following classical tools become invalid or require modification:

- Transfer functions cannot be defined, since the input-output ratio depends on signal amplitude
- Step, ramp, and frequency responses no longer generalize — a system's response to a small step reveals nothing reliable about its response to a large step
- Convolution-based response computation fails, since the impulse response itself is no longer input-independent
- Controller design methods relying on transfer functions (root locus, Bode-based loop shaping, PID tuning rules such as Ziegler-Nichols derived from linear assumptions) become approximate at best, valid only in the local region where the linear approximation holds

This is precisely why **linearization** (introduced when comparing linear vs. nonlinear systems) is performed before applying linear design tools to a nonlinear plant: it manufactures local superposition validity around an operating point where none exists globally.

### Relevance to PID and Beyond

Superposition is the mathematical bedrock underlying essentially every classical control-design tool applied to PID controllers: transfer function representation of the plant, the closed-loop sensitivity formula, Bode/Nyquist frequency-response analysis, and root-locus design all implicitly assume the plant and controller combination obeys superposition. Confirming (or approximately establishing, via linearization) that a system satisfies additivity and homogeneity is the necessary first checkpoint before any of these subsequent analytical techniques can be legitimately applied.

**Related Topics**

- Impulse response and convolution
- Zero-input and zero-state response decomposition
- Transfer function derivation from LTI assumptions
- Linearization and local validity of superposition
- Modal decomposition and eigenvalue analysis
- Step, ramp, and frequency response testing