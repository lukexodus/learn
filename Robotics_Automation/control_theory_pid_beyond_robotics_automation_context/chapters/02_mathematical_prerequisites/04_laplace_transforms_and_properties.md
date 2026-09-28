## Laplace Transforms and Properties


### Definition

The **Laplace transform** converts a time-domain function $f(t)$, defined for $t \geq 0$, into a complex-frequency-domain function $F(s)$, where $s = \sigma + j\omega$ is the complex variable introduced under complex numbers and the complex plane:

$$F(s) = \mathcal{L}\{f(t)\} = \int_0^{\infty} f(t)\,e^{-st}\,dt$$

This transform is the primary tool for converting the linear ordinary differential equations covered under differential equations for dynamic systems into algebraic equations in $s$, which is precisely why solving ODEs "by Laplace transform" was flagged as the preferred method in that topic.

### Why the Laplace Transform Matters for Control

**Key Points**

The Laplace transform accomplishes three things simultaneously that make it indispensable in classical control:

1. Converts differentiation and integration into algebraic multiplication/division by $s$, eliminating the need to solve differential equations directly
2. Automatically incorporates initial conditions into the algebraic solution
3. Produces the **transfer function** $G(s) = Y(s)/U(s)$, the foundational object for block diagrams, stability analysis (pole locations), and frequency response (Bode/Nyquist) — bridging directly to the s-plane geometry established under complex numbers and the complex plane

### Core Properties

**Key Points**

| Property | Time domain | Laplace domain |
| --- | --- | --- |
| Linearity | $af_1(t) + bf_2(t)$ | $aF_1(s) + bF_2(s)$ |
| Differentiation | $\dfrac{df}{dt}$ | $sF(s) - f(0)$ |
| Second differentiation | $\dfrac{d^2f}{dt^2}$ | $s^2F(s) - sf(0) - f'(0)$ |
| Integration | $\displaystyle\int_0^t f(\tau)\,d\tau$ | $\dfrac{F(s)}{s}$ |
| Time shift | $f(t-\tau)u(t-\tau)$ | $e^{-s\tau}F(s)$ |
| Frequency shift | $e^{at}f(t)$ | $F(s-a)$ |
| Convolution | $(f_1 * f_2)(t)$ | $F_1(s)\,F_2(s)$ |
| Initial value theorem | $f(0^+)$ | $\lim_{s\to\infty} sF(s)$ |
| Final value theorem | $\lim_{t\to\infty} f(t)$ | $\lim_{s\to 0} sF(s)$ (valid only if the limit exists, i.e., the system is stable) |

The **linearity property** is a direct application of the superposition principle established under superposition and linearity properties — the Laplace transform itself is a linear operator, which is exactly why it can be applied term-by-term to a linear differential equation.

The **convolution property** is the algebraic counterpart of the time-domain convolution integral $y(t) = (u*h)(t)$ introduced under superposition and linearity properties: multiplication in the $s$-domain replaces the more computationally awkward convolution integral in the time domain, which is the single greatest practical advantage of frequency-domain analysis.

### Differentiation Property: Deriving the Transfer Function

**Example**

Applying the differentiation property to the general linear ODE from differential equations for dynamic systems, assuming **zero initial conditions** (standard practice for defining a transfer function):

$$a_n\frac{d^ny}{dt^n} + \cdots + a_1\frac{dy}{dt} + a_0y = b_m\frac{d^mu}{dt^m} + \cdots + b_0u$$

transforms term-by-term ($\frac{d^ky}{dt^k} \to s^kY(s)$ with zero initial conditions) into:

$$(a_ns^n + \cdots + a_1s + a_0)Y(s) = (b_ms^m + \cdots + b_0)U(s)$$



$$G(s) = \frac{Y(s)}{U(s)} = \frac{b_ms^m + \cdots + b_0}{a_ns^n + \cdots + a_0}$$

This is the exact derivation referenced (but not shown in full) under differential equations for dynamic systems, confirming that the transfer function's denominator polynomial is identical to the characteristic equation and therefore its roots (poles) are identical to the system's eigenvalues, per the equivalence established under linear algebra for control.

### Common Laplace Transform Pairs

**Key Points**

| $f(t)$, $t \geq 0$ | $F(s)$ |
| --- | --- |
| Unit impulse $\delta(t)$ | $1$ |
| Unit step $u(t)$ | $\dfrac{1}{s}$ |
| Ramp $t \cdot u(t)$ | $\dfrac{1}{s^2}$ |
| Exponential $e^{-at}$ | $\dfrac{1}{s+a}$ |
| Sine $\sin(\omega t)$ | $\dfrac{\omega}{s^2+\omega^2}$ |
| Cosine $\cos(\omega t)$ | $\dfrac{s}{s^2+\omega^2}$ |
| Damped sine $e^{-\sigma t}\sin(\omega t)$ | $\dfrac{\omega}{(s+\sigma)^2+\omega^2}$ |
| Damped cosine $e^{-\sigma t}\cos(\omega t)$ | $\dfrac{s+\sigma}{(s+\sigma)^2+\omega^2}$ |

This table maps directly onto the test signals introduced under signals, systems, and block diagrams (step, ramp, impulse, sinusoid) — each has a simple, standard Laplace transform, which is precisely why these signals are the standard choice for evaluating transient and steady-state control system performance.

### Worked Example: Solving an ODE via Laplace Transform

**Example**

Solve $\dot{y}(t) + 3y(t) = 5$, with initial condition $y(0) = 1$, using the Laplace method.

Apply the differentiation property: $sY(s) - y(0) + 3Y(s) = \dfrac{5}{s}$

Substitute $y(0)=1$: $(s+3)Y(s) = 1 + \dfrac{5}{s} = \dfrac{s+5}{s}$

Solve algebraically: $Y(s) = \dfrac{s+5}{s(s+3)}$

Apply **partial fraction expansion**: $\dfrac{s+5}{s(s+3)} = \dfrac{A}{s} + \dfrac{B}{s+3}$. Solving, $A = 5/3$, $B = -2/3$.

$$Y(s) = \frac{5/3}{s} - \frac{2/3}{s+3}$$

Using the standard transform pairs above (inverse transform of $1/s \to u(t)$ and $1/(s+a) \to e^{-at}$):

$$y(t) = \frac{5}{3} - \frac{2}{3}e^{-3t}$$

This complete solution automatically combines the homogeneous and particular solutions referenced under differential equations for dynamic systems into one algebraic procedure, without needing to separately identify $y_h(t)$ and $y_p(t)$.

### Partial Fraction Expansion

**Key Points**

Because standard Laplace transform tables only cover simple rational forms, any transformed expression $Y(s)$ with a polynomial numerator and denominator must generally be decomposed into a sum of simpler terms before it can be inverse-transformed — the technique demonstrated above. The form of the decomposition depends on the denominator's roots (poles):

- **Distinct real poles**: $\dfrac{N(s)}{(s+p_1)(s+p_2)} = \dfrac{A}{s+p_1} + \dfrac{B}{s+p_2}$
- **Repeated real poles**: $\dfrac{N(s)}{(s+p)^2} = \dfrac{A}{s+p} + \dfrac{B}{(s+p)^2}$
- **Complex conjugate poles**: $\dfrac{N(s)}{(s+\sigma)^2+\omega^2}$ kept as a single quadratic term matched to the damped sine/cosine pairs above, rather than split into two complex fractions

### The Final Value Theorem: Predicting Steady-State Error

**Key Points**

The **final value theorem**, $\lim_{t\to\infty}f(t) = \lim_{s\to 0}sF(s)$, is a direct practical tool used to predict a closed-loop system's steady-state error without performing a full inverse transform — provided the system is stable (all closed-loop poles in the left-half s-plane, established under complex numbers and the complex plane).

```mermaid
flowchart TD
    A[Linear ODE with initial conditions] --> B[Apply Laplace Transform]
    B --> C[Algebraic equation in s]
    C --> D[Solve for Y_s_]
    D --> E[Partial Fraction Expansion]
    E --> F[Inverse Laplace Transform via tables]
    F --> G[Time-domain solution y_t_]
```

### The s-Domain as a Bridge

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 220" font-family="sans-serif">
<text x="350" y="20" font-size="14" font-weight="bold" text-anchor="middle">Time Domain vs s-Domain (svg_diagram)</text>
<rect x="40" y="60" width="200" height="100" fill="none" stroke="black" />
<text x="140" y="100" font-size="12" text-anchor="middle">Time Domain</text>
<text x="140" y="120" font-size="11" text-anchor="middle">Differential Equations</text>
<text x="140" y="140" font-size="11" text-anchor="middle">Convolution</text>
<line x1="240" y1="90" x2="440" y2="90" stroke="black" marker-end="url(#lt)" />
<text x="340" y="80" font-size="10" text-anchor="middle">Laplace Transform L{f(t)}</text>
<line x1="440" y1="130" x2="240" y2="130" stroke="black" marker-end="url(#lt)" />
<text x="340" y="150" font-size="10" text-anchor="middle">Inverse Laplace L⁻¹{F(s)}</text>
<rect x="440" y="60" width="200" height="100" fill="none" stroke="black" />
<text x="540" y="100" font-size="12" text-anchor="middle">s-Domain</text>
<text x="540" y="120" font-size="11" text-anchor="middle">Algebraic Equations</text>
<text x="540" y="140" font-size="11" text-anchor="middle">Multiplication</text>

</svg>

### Relevance to PID and Beyond

The Laplace transform is the foundational mathematical operation that converts the continuous-time PID control law $u(t) = K_pe(t) + K_i\int e\,d\tau + K_d\dot e(t)$ into its transfer function form $C(s) = K_p + K_i/s + K_ds$, which is the object actually manipulated in block diagram algebra, root locus design, and frequency-response (Bode/Nyquist) tuning methods. Every subsequent classical-control technique — closed-loop transfer function derivation, stability criteria, steady-state error analysis via the final value theorem — depends directly on the Laplace transform properties established here.

**Related Topics**

- Inverse Laplace transform and partial fraction expansion
- Transfer function derivation from ODEs
- Initial and final value theorems
- PID controller transfer function form
- Convolution theorem and impulse response
- Pole-zero analysis on the s-plane