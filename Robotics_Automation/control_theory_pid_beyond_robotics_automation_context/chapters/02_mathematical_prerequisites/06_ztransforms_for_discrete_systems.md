## Z-Transforms for Discrete Systems


### Definition

The **Z-transform** converts a discrete-time signal $x[k]$, defined for $k = 0, 1, 2, \ldots$, into a complex-frequency-domain function $X(z)$, where $z$ is a complex variable. It is the discrete-time counterpart of the Laplace transform established under Laplace transforms and properties, playing an identical structural role for the discrete-time systems introduced under continuous-time vs. discrete-time systems.

$$X(z) = \mathcal{Z}\{x[k]\} = \sum_{k=0}^{\infty} x[k]\,z^{-k}$$

### The Relationship Between s and z

**Key Points**

The formal mapping between the Laplace and Z-transform domains, arising directly from the sampling relationship $x[k] = x(kT_s)$ established under continuous-time vs. discrete-time systems, is:

$$z = e^{sT_s}$$

where $T_s$ is the sampling period. This single relationship is the theoretical bridge underlying every discretization method (ZOH, Tustin, Euler) already introduced, and it directly explains why the stability boundary transforms as it does: since $s = j\omega$ (the imaginary axis, the boundary of the s-plane stable region per complex numbers and the complex plane) maps to $z = e^{j\omega T_s}$, which has magnitude $|z|=1$ for all real $\omega$ — the unit circle.

### Core Properties

**Key Points**

| Property | Time domain | Z-domain |
| --- | --- | --- |
| Linearity | $ax_1[k] + bx_2[k]$ | $aX_1(z) + bX_2(z)$ |
| Time shift (delay) | $x[k-1]$ | $z^{-1}X(z)$ |
| Time shift (advance) | $x[k+1]$ | $zX(z) - z\,x[0]$ |
| Convolution | $(x_1 * x_2)[k]$ | $X_1(z)\,X_2(z)$ |
| Initial value theorem | $x[0]$ | $\lim_{z\to\infty} X(z)$ |
| Final value theorem | $\lim_{k\to\infty} x[k]$ | $\lim_{z\to 1} (z-1)X(z)$ |

The **time-shift property** is the discrete-time analogue of Laplace differentiation, and is by far the most heavily used property in control applications: $z^{-1}$ acts as a "unit delay" operator, meaning multiplying by $z^{-1}$ in the frequency domain corresponds exactly to shifting a sequence back by one sample — the natural operation for describing recursive digital filters and discrete controllers implemented in embedded code.

The **linearity property** is again a direct consequence of the superposition principle established under superposition and linearity properties, applied here to discrete-time linear systems.

### Common Z-Transform Pairs

**Key Points**

| $x[k]$, $k \geq 0$ | $X(z)$ | ROC (Region of Convergence) |
| --- | --- | --- |
| Unit impulse $\delta[k]$ | $1$ | All $z$ |
| Unit step $u[k]$ | $\dfrac{z}{z-1}$ | $\|z\| > 1$ |
| $a^k$ | $\dfrac{z}{z-a}$ | $\|z\| > \|a\|$ |
| $k\,a^k$ | $\dfrac{az}{(z-a)^2}$ | $\|z\| > \|a\|$ |
| $\cos(\omega_0 k)$ | $\dfrac{z(z-\cos\omega_0)}{z^2-2z\cos\omega_0+1}$ | $\|z\| > 1$ |
| $\sin(\omega_0 k)$ | $\dfrac{z\sin\omega_0}{z^2-2z\cos\omega_0+1}$ | $\|z\| > 1$ |

These pairs mirror the Laplace transform table established under Laplace transforms and properties (impulse, step, exponential, sinusoid), confirming that the same standard test signals used in continuous-time analysis have direct discrete-time equivalents.

### The Pulse Transfer Function

**Key Points**

Analogous to the continuous transfer function $G(s) = Y(s)/U(s)$, a discrete LTI system is characterized by its **pulse transfer function**:

$$G(z) = \frac{Y(z)}{U(z)}$$

derived either directly from a discrete difference equation (via the time-shift property, exactly paralleling the Laplace-based derivation shown under Laplace transforms and properties) or by discretizing a continuous $G(s)$ using ZOH, Tustin, or Euler methods (already introduced under continuous-time vs. discrete-time systems).

**Example**

Given the discrete difference equation for a first-order digital filter: $y[k] = 0.8\,y[k-1] + 0.2\,u[k]$

Apply the Z-transform using the time-shift property ($y[k-1] \to z^{-1}Y(z)$, assuming zero initial conditions):

$$Y(z) = 0.8\,z^{-1}Y(z) + 0.2\,U(z)$$



$$Y(z)(1 - 0.8z^{-1}) = 0.2\,U(z)$$



$$G(z) = \frac{Y(z)}{U(z)} = \frac{0.2}{1 - 0.8z^{-1}} = \frac{0.2z}{z - 0.8}$$

This directly parallels the ODE-to-transfer-function derivation shown for the continuous case under Laplace transforms and properties, with $z^{-1}$ playing the role that $1/s$ plays for integration in continuous time.

### Stability in the Z-Domain

**Key Points**

Building on the s-plane/z-plane comparison table introduced under continuous-time vs. discrete-time systems, a discrete LTI system is stable if and only if **all poles of $G(z)$ lie strictly inside the unit circle**: $|z_i| < 1$ for every pole $z_i$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 300" font-family="sans-serif">
<text x="250" y="20" font-size="14" font-weight="bold" text-anchor="middle">Z-Plane Pole Locations and Stability (svg_diagram)</text>
<line x1="60" y1="160" x2="440" y2="160" stroke="black" />
<line x1="250" y1="30" x2="250" y2="290" stroke="black" />
<circle cx="250" cy="160" r="100" fill="#ddd" opacity="0.4" stroke="black" />
<text x="250" y="165" font-size="11" text-anchor="middle">stable region |z| &lt; 1</text>
<text x="445" y="164" font-size="11">Re</text>
<text x="255" y="35" font-size="11">Im</text>
<circle cx="330" cy="160" r="5" fill="black" />
<text x="330" y="180" font-size="9" text-anchor="middle">stable pole (|z|&lt;1)</text>
<circle cx="410" cy="160" r="5" fill="red" />
<text x="410" y="180" font-size="9" text-anchor="middle" fill="red">unstable pole (|z|&gt;1)</text>
<circle cx="250" cy="60" r="5" fill="orange" />
<text x="290" y="60" font-size="9" fill="orange">marginal (|z|=1)</text>
</svg>

| Pole location | Behavior |
| --- | --- |
| $0 < z < 1$ (real, inside unit circle) | Decaying, non-oscillatory sequence |
| $-1 < z < 0$ (real, inside unit circle) | Decaying sequence alternating in sign |
| Complex pair inside unit circle | Decaying oscillatory sequence |
| $\|z\| = 1$ | Marginally stable, sustained oscillation or constant offset |
| $\|z\| > 1$ | Unbounded, growing sequence |

The **Jury stability test** is the discrete-time analogue of the Routh-Hurwitz criterion, providing an algebraic method to determine whether all roots of a discrete characteristic polynomial lie inside the unit circle without explicitly computing the roots — directly paralleling the role Routh-Hurwitz plays for continuous s-domain characteristic equations.

### Inverse Z-Transform

**Key Points**

Analogous to the inverse Laplace transform workflow established for continuous systems, the standard practical method for finding $x[k]$ from $X(z)$ is:

1. Expand $X(z)/z$ (or $X(z)$ directly, depending on convention) via **partial fraction expansion**
2. Match each term to a standard Z-transform pair from the table above
3. Sum the corresponding time-domain sequences

**Example**

Given $G(z) = \dfrac{0.2z}{z-0.8}$ from the digital filter example above, matching directly against the standard pair $\dfrac{z}{z-a} \to a^k$:

$$g[k] = 0.2\,(0.8)^k, \quad k \geq 0$$

This is the discrete-time **unit pulse response** of the filter — the discrete-time equivalent of an impulse response, and by the convolution property, fully characterizes the filter's response to any input sequence via discrete convolution $y[k] = \sum_{i} u[i]\,g[k-i]$.

### Relevance to PID and Beyond

The Z-transform provides the rigorous mathematical framework for analyzing the discrete-time PID implementation already derived under continuous-time vs. discrete-time systems: applying the Z-transform to the discrete PID difference equation yields a discrete PID transfer function $C(z) = K_p + K_i\dfrac{T_s z}{z-1} + K_d\dfrac{z-1}{T_s z}$ (or equivalent forms depending on the discretization method used), enabling the same closed-loop stability analysis, steady-state error prediction (via the Z-domain final value theorem), and pole-placement design techniques used in continuous-time PID design — but now correctly accounting for the sampling period $T_s$ and the unit-circle stability boundary rather than the continuous left-half-plane criterion.

**Related Topics**

- Pulse transfer functions and discrete difference equations
- Jury stability test
- Discrete-time PID transfer function forms
- Inverse Z-transform via partial fractions
- Mapping between s-plane and z-plane
- Discrete convolution and the unit pulse response