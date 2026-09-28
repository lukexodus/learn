## Inverse Laplace Transforms


### Definition

The **inverse Laplace transform** converts a complex-frequency-domain function $F(s)$ back into its corresponding time-domain function $f(t)$, reversing the operation established under Laplace transforms and properties:

$$f(t) = \mathcal{L}^{-1}\{F(s)\}$$

Formally, this is defined by the complex Bromwich (Mellin) integral:

$$f(t) = \frac{1}{2\pi j}\int_{\sigma - j\infty}^{\sigma + j\infty} F(s)\,e^{st}\,ds$$

**Key Points**

In control engineering practice, this contour integral is essentially never evaluated directly. Instead, the standard workflow decomposes $F(s)$ into a sum of simple terms via **partial fraction expansion** (introduced under Laplace transforms and properties) and matches each term against a table of known transform pairs — the same table used in the forward direction. This table-and-decomposition approach is the practical inverse Laplace transform method used throughout classical control analysis.

### The Standard Workflow

```mermaid
flowchart TD
    A[Rational function F_s_ = N_s_/D_s_] --> B[Factor denominator D_s_]
    B --> C{Root type?}
    C -->|Distinct real roots| D[Simple partial fractions]
    C -->|Repeated real roots| E[Fractions with increasing powers]
    C -->|Complex conjugate roots| F[Quadratic term, keep paired]
    D --> G[Match terms to Laplace transform table]
    E --> G
    F --> G
    G --> H[Sum inverse-transformed terms = f_t_]
```

### Case 1: Distinct Real Poles

**Example**

Given $F(s) = \dfrac{6}{(s+1)(s+3)}$, decompose:

$$\frac{6}{(s+1)(s+3)} = \frac{A}{s+1} + \frac{B}{s+3}$$

Solve using the **cover-up method**: multiply both sides by $(s+1)$ and set $s=-1$: $A = \dfrac{6}{(-1+3)} = 3$. Multiply by $(s+3)$ and set $s=-3$: $B = \dfrac{6}{(-3+1)} = -3$.

$$F(s) = \frac{3}{s+1} - \frac{3}{s+3}$$

Matching each term against the standard pair $\dfrac{1}{s+a} \to e^{-at}$ (from the transform table established under Laplace transforms and properties):

$$f(t) = 3e^{-t} - 3e^{-3t}$$

### Case 2: Repeated Real Poles

**Key Points**

When the denominator contains a repeated factor $(s+p)^k$, the partial fraction expansion requires one term for each power up to $k$:

$$\frac{N(s)}{(s+p)^k} = \frac{A_1}{s+p} + \frac{A_2}{(s+p)^2} + \cdots + \frac{A_k}{(s+p)^k}$$

**Example**

Given $F(s) = \dfrac{s+5}{(s+2)^2}$, decompose:

$$\frac{s+5}{(s+2)^2} = \frac{A}{s+2} + \frac{B}{(s+2)^2}$$

Multiply through by $(s+2)^2$: $s+5 = A(s+2) + B$. Matching coefficients: $A = 1$ (coefficient of $s$), and setting $s=-2$: $-2+5 = B \Rightarrow B=3$.

$$F(s) = \frac{1}{s+2} + \frac{3}{(s+2)^2}$$

Using the pairs $\dfrac{1}{s+a}\to e^{-at}$ and $\dfrac{1}{(s+a)^2}\to t\,e^{-at}$:

$$f(t) = e^{-2t} + 3t\,e^{-2t}$$

This directly confirms the repeated-root time-domain form ($t^{k-1}e^{\lambda t}$ terms) already stated in the characteristic-equation table under differential equations for dynamic systems — the inverse Laplace transform reproduces exactly the same polynomial-modulated exponential structure derived there from the ODE perspective.

### Case 3: Complex Conjugate Poles

**Key Points**

For complex conjugate poles $s = -\sigma \pm j\omega$, the quadratic factor $(s+\sigma)^2+\omega^2$ is **kept intact** rather than split into two separate complex-valued fractions — matching it directly against the damped sine/cosine pairs from the transform table is far more practical than working with complex coefficients.

**Example**

Given $F(s) = \dfrac{10}{s^2+4s+13}$, complete the square in the denominator: $s^2+4s+13 = (s+2)^2 + 9$, so $\sigma=2$, $\omega=3$.

Rewrite the numerator to match the standard damped-sine pair $\dfrac{\omega}{(s+\sigma)^2+\omega^2}\to e^{-\sigma t}\sin(\omega t)$:

$$F(s) = \frac{10}{(s+2)^2+9} = \frac{10}{3}\cdot\frac{3}{(s+2)^2+9}$$



$$f(t) = \frac{10}{3}e^{-2t}\sin(3t)$$

This is the exact mechanism by which underdamped second-order step responses (referenced under complex numbers and the complex plane, where complex poles $-\zeta\omega_n \pm j\omega_n\sqrt{1-\zeta^2}$ were shown to produce decaying oscillations) are recovered analytically in the time domain from a transfer function.

### Handling Improper Fractions

**Key Points**

If $F(s) = N(s)/D(s)$ is **improper** (degree of numerator $\geq$ degree of denominator), **polynomial long division** must be performed first to separate out a direct polynomial term (which inverse-transforms to impulse functions and their derivatives) before applying partial fraction expansion to the remaining proper-fraction remainder. Physically realizable transfer functions of dynamical systems are virtually always **strictly proper** or at least **proper** (numerator degree $\leq$ denominator degree), so this case arises mainly in intermediate algebraic manipulation rather than in final system transfer functions.

### Worked Example: Full Closed-Loop Step Response

**Example**

Consider the closed-loop system derived under signals, systems, and block diagrams, $G_{eq}(s) = \dfrac{10}{s+12}$, subjected to a unit step input $R(s) = 1/s$.

$$Y(s) = G_{eq}(s)R(s) = \frac{10}{s(s+12)}$$

Partial fraction expansion: $\dfrac{10}{s(s+12)} = \dfrac{A}{s} + \dfrac{B}{s+12}$. Cover-up method: $A = 10/12 = 5/6$ (set $s=0$), $B = 10/(-12) = -5/6$ (set $s=-12$).

$$Y(s) = \frac{5/6}{s} - \frac{5/6}{s+12}$$

Inverse transforming using $1/s \to u(t)$ and $1/(s+a) \to e^{-at}$:

$$y(t) = \frac{5}{6}\left(1 - e^{-12t}\right)$$

This is the complete analytical step response: the output rises from zero and asymptotically approaches a steady-state value of $5/6$ — a value that could also have been predicted instantly using the final value theorem ($\lim_{s\to0}sY(s) = 10/12 = 5/6$) introduced under Laplace transforms and properties, without needing the full inverse transform at all.

### Visualizing the Round Trip

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 200" font-family="sans-serif">
<text x="350" y="20" font-size="14" font-weight="bold" text-anchor="middle">Forward and Inverse Laplace Transform Cycle (svg_diagram)</text>
<rect x="40" y="70" width="160" height="60" fill="none" stroke="black" />
<text x="120" y="105" font-size="12" text-anchor="middle">f(t), time domain</text>
<line x1="200" y1="85" x2="360" y2="85" stroke="black" marker-end="url(#it)" />
<text x="280" y="75" font-size="10" text-anchor="middle">L{f(t)} — forward</text>
<rect x="360" y="70" width="160" height="60" fill="none" stroke="black" />
<text x="440" y="105" font-size="12" text-anchor="middle">F(s), s-domain</text>
<line x1="360" y1="115" x2="200" y2="115" stroke="black" marker-end="url(#it)" />
<text x="280" y="145" font-size="10" text-anchor="middle">L⁻¹{F(s)} — inverse (via partial fractions + table)</text>

</svg>

### Practical Shortcuts: Avoiding Full Inversion

**Key Points**

Control engineers frequently extract key performance information directly from $F(s)$ **without** performing a full inverse transform:

- **Final value theorem**: $\lim_{t\to\infty}f(t) = \lim_{s\to0}sF(s)$ — gives the steady-state value directly (valid only if the system is stable).
- **Initial value theorem**: $f(0^+) = \lim_{s\to\infty}sF(s)$ — gives the initial response value directly.
- **Pole inspection alone**: The pole locations of $F(s)$ (without inverting) immediately reveal the qualitative shape of $f(t)$ — real negative poles give decaying exponentials, complex poles with negative real parts give decaying oscillations, per the s-plane region table established under complex numbers and the complex plane — often sufficient for design purposes without ever computing the explicit time-domain expression.

### Relevance to PID and Beyond

The inverse Laplace transform is the final step that converts an algebraically derived closed-loop transfer function — for instance, the closed-loop system resulting from combining a PID controller $C(s) = K_p + K_i/s + K_ds$ with a plant $G(s)$ — back into an explicit, interpretable time-domain response $y(t)$, allowing direct verification of rise time, overshoot, settling time, and steady-state error against design specifications. In practice, engineers rely heavily on the shortcuts above (final/initial value theorems, pole inspection) rather than full inversion, but the partial-fraction-and-table method developed here remains the rigorous foundation for predicting exact transient behavior analytically.

**Related Topics**

- Partial fraction expansion techniques
- Laplace transform pairs and properties
- Pole-zero analysis and qualitative response prediction
- Final and initial value theorems
- Second-order underdamped step response derivation
- Transfer function to time-domain conversion