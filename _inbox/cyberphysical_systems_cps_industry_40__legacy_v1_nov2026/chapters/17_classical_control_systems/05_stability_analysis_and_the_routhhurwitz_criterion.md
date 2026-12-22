## Stability Analysis and the Routh-Hurwitz Criterion


### Purpose and Scope

**Stability** is the first requirement of any control loop. A controller that cannot keep a plant's response bounded is useless, however well it meets speed or accuracy targets. The **Routh-Hurwitz criterion** is an algebraic test that determines how many roots of a polynomial lie in the open right half of the complex plane, without computing the roots.

Two terms are used throughout. The **characteristic equation** of an LTI (linear time-invariant) system is the denominator of its transfer function set to zero. For a unity-feedback loop with open-loop transfer function $L(s)=N(s)/D(s)$ it is $1+L(s)=0$, equivalently $D(s)+N(s)=0$. The **poles** are its roots, and they determine the natural modes of the response.

In Cyber-Physical Systems (CPS) and Industry 4.0, these tools are used to:

- Find the range of controller gain for which a loop (motor drive, temperature loop, flow loop, servo axis) remains stable
- Obtain the **ultimate gain** and **ultimate period** used by Ziegler-Nichols tuning without risking sustained oscillation on real equipment
- Check stability analytically across a tunable parameter (gain, integral time, delay)
- Screen designs quickly before simulation or hardware-in-the-loop testing
- Provide a closed-form stability condition that can be embedded in auto-tuning and commissioning software

**Key Points**

- The Routh-Hurwitz test applies to polynomials with real coefficients, so it handles the characteristic equations of finite-dimensional LTI systems.
- It reports the **number** of right-half-plane (RHP) roots, not their locations.
- Its main strength is symbolic: it yields inequalities in unknown parameters such as a gain $K$.

### Stability Concepts

**Definitions for LTI systems**

| Concept | Definition | Pole condition |
| --- | --- | --- |
| Asymptotic stability | With zero input, every state trajectory decays to the origin | All poles of $A$ (eigenvalues) satisfy $\mathrm{Re}(p_i)<0$ |
| BIBO stability | Every bounded input produces a bounded output | Impulse response is absolutely integrable: $\int_0^\infty |g(t)|\,dt<\infty$; for a rational $G(s)$, all poles of the reduced transfer function have $\mathrm{Re}(p_i)<0$ |
| Marginal stability | Bounded response for zero input, but not decaying | Simple (non-repeated) poles on the imaginary axis, none in the RHP |
| Instability | Some response grows without bound | Any pole with $\mathrm{Re}(p_i)>0$, or a repeated pole on the imaginary axis |

For a minimal realization (controllable and observable), asymptotic stability and BIBO stability coincide. In a non-minimal realization, an unstable mode can be hidden from the input-output transfer function by pole-zero cancellation. The system then looks BIBO stable but is **internally unstable**. This is why cancelling an unstable plant pole with a controller zero is unsafe.

**Natural modes by pole location**

| Pole | Mode | Behavior |
| --- | --- | --- |
| $s=-a$, $a>0$ | $e^{-at}$ | Decays |
| $s=0$ | constant | Integrator, marginal |
| $s=a>0$ | $e^{at}$ | Grows |
| $s=-\sigma\pm j\omega_d$, $\sigma>0$ | $e^{-\sigma t}\cos(\omega_d t+\phi)$ | Decaying oscillation |
| $s=\pm j\omega_0$ | $\cos(\omega_0 t+\phi)$ | Sustained oscillation |
| $s=\sigma\pm j\omega_d$, $\sigma>0$ | $e^{\sigma t}\cos(\omega_d t+\phi)$ | Growing oscillation |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 540 320" width="540" height="320" role="img" style="color:#444">
<title>s-Plane Stability Regions (svg_diagram)</title>
<text x="10" y="20" font-size="14" font-family="sans-serif" fill="currentColor">s-Plane Stability Regions (svg_diagram)</text>
<rect x="290" y="35" width="230" height="240" fill="currentColor" opacity="0.10" />
<line x1="40" y1="155" x2="515" y2="155" stroke="currentColor" stroke-width="1.5" />
<line x1="290" y1="35" x2="290" y2="275" stroke="currentColor" stroke-width="1.5" />
<text x="480" y="173" font-size="12" font-family="sans-serif" fill="currentColor">Re(s)</text>
<text x="298" y="50" font-size="12" font-family="sans-serif" fill="currentColor">Im(s)</text>
<text x="80" y="60" font-size="12" font-family="sans-serif" fill="currentColor">Stable region (Re &lt; 0)</text>
<text x="360" y="60" font-size="12" font-family="sans-serif" fill="currentColor">Unstable region (Re &gt; 0)</text>
<text x="296" y="292" font-size="11" font-family="sans-serif" fill="currentColor">Imaginary axis: marginal boundary</text>
<g stroke="currentColor" stroke-width="2.5" fill="none">
<line x1="164" y1="89" x2="176" y2="101" /><line x1="176" y1="89" x2="164" y2="101" />
<line x1="164" y1="209" x2="176" y2="221" /><line x1="176" y1="209" x2="164" y2="221" />
<line x1="94" y1="149" x2="106" y2="161" /><line x1="106" y1="149" x2="94" y2="161" />
<line x1="284" y1="89" x2="296" y2="101" /><line x1="296" y1="89" x2="284" y2="101" />
<line x1="284" y1="209" x2="296" y2="221" /><line x1="296" y1="209" x2="284" y2="221" />
<line x1="394" y1="149" x2="406" y2="161" /><line x1="406" y1="149" x2="394" y2="161" />
</g>
<text x="105" y="80" font-size="11" font-family="sans-serif" fill="currentColor">decaying oscillation</text>
<text x="70" y="180" font-size="11" font-family="sans-serif" fill="currentColor">decaying exponential</text>
<text x="196" y="108" font-size="11" font-family="sans-serif" fill="currentColor">sustained oscillation</text>
<text x="360" y="180" font-size="11" font-family="sans-serif" fill="currentColor">growing exponential</text>
<text x="10" y="312" font-size="11" font-family="sans-serif" fill="currentColor">x = pole location. Routh-Hurwitz counts poles to the right of the imaginary axis.</text>
</svg>

### Necessary Conditions on the Characteristic Polynomial

Let the characteristic polynomial be

$$\Delta(s)=a_n s^n+a_{n-1}s^{n-1}+\dots+a_1 s+a_0,\qquad a_n>0$$

**Necessary condition.** If all roots lie in the open left half-plane, then every coefficient $a_i$ is strictly positive. The contrapositive gives a quick screen: if any coefficient is zero or negative (while others are positive), at least one root is in the closed right half-plane, and the system is **not** asymptotically stable.

**Sufficiency by order**

- For $n=1$ and $n=2$, positive coefficients are also sufficient.
- For $n\ge3$, positive coefficients are necessary but not sufficient. For example, $s^3+s^2+s+5$ has all positive coefficients but is unstable (the condition $a_2a_1>a_3a_0$, i.e. $1>5$, fails).

### The Routh Array

**Construction.** Arrange the coefficients in the first two rows, alternating:

| Row | Col 1 | Col 2 | Col 3 | $\dots$ |
| --- | --- | --- | --- | --- |
| $s^n$ | $a_n$ | $a_{n-2}$ | $a_{n-4}$ | $\dots$ |
| $s^{n-1}$ | $a_{n-1}$ | $a_{n-3}$ | $a_{n-5}$ | $\dots$ |
| $s^{n-2}$ | $b_1$ | $b_2$ | $b_3$ | $\dots$ |
| $s^{n-3}$ | $c_1$ | $c_2$ | $c_3$ | $\dots$ |
| $\vdots$ | $\vdots$ |  |  |  |
| $s^0$ | $z_1$ |  |  |  |

Each subsequent entry is the negative determinant of a $2\times2$ block from the two rows above, divided by the first element of the row immediately above:

$$b_1=\frac{a_{n-1}a_{n-2}-a_n a_{n-3}}{a_{n-1}},\qquad b_2=\frac{a_{n-1}a_{n-4}-a_n a_{n-5}}{a_{n-1}}$$



$$c_1=\frac{b_1 a_{n-3}-a_{n-1}b_2}{b_1},\qquad c_2=\frac{b_1 a_{n-5}-a_{n-1}b_3}{b_1}$$

Missing entries are treated as zero. The array has $n+1$ rows, and rows get shorter toward the bottom.

**Routh-Hurwitz theorem.** The number of roots of $\Delta(s)$ in the open right half-plane equals the number of **sign changes** in the first column of the Routh array (assuming no special cases). In particular:

$$\text{All roots in the open LHP}\iff\text{all first-column entries are nonzero and have the same sign}$$

**Useful simplification.** Any row may be multiplied by a positive constant without changing the sign pattern. This is used to avoid fractions.

```mermaid
flowchart TD
    A["Form characteristic polynomial, a_n > 0"] --> B{"Any coefficient zero or negative?"}
    B -- "Yes" --> U["Not asymptotically stable (necessary condition fails)"]
    B -- "No" --> C["Build first two rows from alternating coefficients"]
    C --> D["Compute next row from the two rows above"]
    D --> E{"First element of new row is zero?"}
    E -- "No" --> F{"Entire row is zero?"}
    E -- "Yes, rest of row nonzero" --> G["Special case 1: replace 0 by epsilon, continue"]
    G --> F
    F -- "Yes" --> H["Special case 2: form auxiliary polynomial A(s) from row above, differentiate, replace zero row"]
    H --> I{"Array complete?"}
    F -- "No" --> I
    I -- "No" --> D
    I -- "Yes" --> J["Count sign changes in first column"]
    J --> K{"Sign changes = 0?"}
    K -- "No" --> U2["Unstable: number of RHP roots = number of sign changes"]
    K -- "Yes, no zero row occurred" --> S["Asymptotically stable"]
    K -- "Yes, zero row occurred" --> M["Roots on imaginary axis: marginal or unstable if repeated"]
```

### Worked Examples

**Example 1: stable cubic**

$$\Delta(s)=s^3+6s^2+11s+6=(s+1)(s+2)(s+3)$$

| Row | Col 1 | Col 2 |
| --- | --- | --- |
| $s^3$ | 1 | 11 |
| $s^2$ | 6 | 6 |
| $s^1$ | $\dfrac{6\cdot11-1\cdot6}{6}=10$ | 0 |
| $s^0$ | $\dfrac{10\cdot6-6\cdot0}{10}=6$ |  |

First column: $1,6,10,6$ has no sign changes, so there are no RHP roots. This matches the known roots $-1,-2,-3$.

**Example 2: unstable quartic**

$$\Delta(s)=s^4+2s^3+3s^2+4s+5$$

| Row | Col 1 | Col 2 | Col 3 |
| --- | --- | --- | --- |
| $s^4$ | 1 | 3 | 5 |
| $s^3$ | 2 | 4 | 0 |
| $s^2$ | $\dfrac{2\cdot3-1\cdot4}{2}=1$ | $\dfrac{2\cdot5-1\cdot0}{2}=5$ | 0 |
| $s^1$ | $\dfrac{1\cdot4-2\cdot5}{1}=-6$ | 0 |  |
| $s^0$ | $\dfrac{-6\cdot5-1\cdot0}{-6}=5$ |  |  |

First column: $1,2,1,-6,5$ has two sign changes ($1\to-6$ and $-6\to5$), so there are two RHP roots. Numerically, the roots are approximately $0.288\pm1.416j$ and $-1.288\pm0.858j$.

### Special Case 1: Zero in the First Column

If the first element of a row is zero but other elements of that row are nonzero, the next row would require division by zero.

**Epsilon method.** Replace the zero by a small positive number $\varepsilon$, continue, and then take the limit $\varepsilon\to0^+$ to read the signs.

**Alternative: reciprocal polynomial.** Substitute $s=1/z$ and multiply through by $z^n$. This reverses the coefficient order. The number of RHP roots is unchanged (for polynomials with $a_0\neq0$), and the new array may avoid the zero.

**Example**

$$\Delta(s)=s^4+s^3+2s^2+2s+3$$

| Row | Col 1 | Col 2 |
| --- | --- | --- |
| $s^4$ | 1 | 2 (then 3 in col 3) |
| $s^3$ | 1 | 2 |
| $s^2$ | $\dfrac{1\cdot2-1\cdot2}{1}=0\to\varepsilon$ | $\dfrac{1\cdot3-1\cdot0}{1}=3$ |
| $s^1$ | $\dfrac{\varepsilon\cdot2-1\cdot3}{\varepsilon}=2-\dfrac{3}{\varepsilon}\to-\infty$ | 0 |
| $s^0$ | 3 |  |

First column signs: $+,+,+(\varepsilon),-,+$, which gives two sign changes and therefore two RHP roots. Repeating the analysis with $\varepsilon\to0^-$ also gives two changes, which confirms the result.

### Special Case 2: Entire Row of Zeros

A row of all zeros means the polynomial has roots located symmetrically about the origin: pairs of real roots $\pm\sigma$, pairs of imaginary roots $\pm j\omega$, or quadruplets $\pm\sigma\pm j\omega$.

**Procedure**

1. Form the **auxiliary polynomial** $A(s)$ from the row **above** the zero row, using that row's entries as coefficients of alternating powers (the row labeled $s^k$ gives powers $s^k,s^{k-2},\dots$).
2. $A(s)$ is an even polynomial, and its roots are exactly the symmetric roots of $\Delta(s)$. It divides $\Delta(s)$ exactly.
3. Replace the zero row by the coefficients of $dA/ds$.
4. Continue the array normally.

**Reading the result.** Sign changes counted from the $A(s)$ row downward equal the number of RHP roots of $A(s)$. By symmetry, an equal number lie in the LHP, and the remainder lie on the imaginary axis. Sign changes above that row count RHP roots among the remaining factors.

**Example**

$$\Delta(s)=s^5+2s^4+24s^3+48s^2-25s-50$$

| Row | Col 1 | Col 2 | Col 3 |
| --- | --- | --- | --- |
| $s^5$ | 1 | 24 | $-25$ |
| $s^4$ | 2 | 48 | $-50$ |
| $s^3$ | 0 | 0 | 0 |

The $s^3$ row is entirely zero. The auxiliary polynomial from the $s^4$ row is

$$A(s)=2s^4+48s^2-50=2(s^2+25)(s^2-1),\qquad \frac{dA}{ds}=8s^3+96s$$

Replace the zero row with $8,\ 96$ and continue:

| Row | Col 1 | Col 2 |
| --- | --- | --- |
| $s^3$ | 8 | 96 |
| $s^2$ | $\dfrac{8\cdot48-2\cdot96}{8}=24$ | $\dfrac{8\cdot(-50)-2\cdot0}{8}=-50$ |
| $s^1$ | $\dfrac{24\cdot96-8\cdot(-50)}{24}\approx112.67$ | 0 |
| $s^0$ | $-50$ |  |

First column: $1,2,8,24,112.67,-50$ has one sign change, so there is one RHP root. The full factorization is

$$\Delta(s)=(s+2)(s^2+25)(s^2-1)$$

with roots $-2,\ \pm j5,\ +1,\ -1$. This confirms one RHP root ($s=+1$) and one imaginary-axis pair ($\pm j5$).

**Key Points**

- A zero row always signals symmetric roots, so the system cannot be asymptotically stable.
- If no RHP roots exist and the only extra roots are a **simple** imaginary pair, the system is marginally stable. The Routh array alone does not distinguish simple from repeated imaginary roots, and repeated imaginary roots are unstable. Check by factoring $A(s)$.

### Hurwitz Determinants and Closed-Form Conditions

The Hurwitz formulation tests stability using determinants of a matrix built from the same coefficients. For $a_n>0$, the polynomial has all roots in the open LHP if and only if all leading principal minors $\Delta_1,\dots,\Delta_n$ of the Hurwitz matrix are strictly positive.

For $n=4$:

$$H=\begin{bmatrix}a_3&a_1&0&0\\a_4&a_2&a_0&0\\0&a_3&a_1&0\\0&a_4&a_2&a_0\end{bmatrix}$$



$$\Delta_1=a_3,\qquad\Delta_2=a_3a_2-a_4a_1,\qquad\Delta_3=a_1\Delta_2-a_3^2a_0,\qquad\Delta_4=a_0\Delta_3$$

The first column of the Routh array is $a_n,\ \Delta_1/a_n$-style ratios of consecutive minors ($\Delta_1,\ \Delta_2/\Delta_1,\ \Delta_3/\Delta_2,\dots$), which is why the two tests agree.

**Closed-form stability conditions** (with $a_n>0$)

| Order | Conditions for all roots in the open LHP |
| --- | --- |
| 1 | $a_1>0,\ a_0>0$ |
| 2 | $a_2>0,\ a_1>0,\ a_0>0$ |
| 3 | $a_i>0$ for all $i$, and $a_2a_1>a_3a_0$ |
| 4 | $a_i>0$ for all $i$, $a_3a_2>a_4a_1$, and $a_3a_2a_1>a_4a_1^2+a_3^2a_0$ |

These expressions are convenient for parametric design, because they turn stability into explicit inequalities in controller gains.

### Application: Stability Range of a Feedback Gain

Consider a unity-feedback loop with proportional gain $K$ around the plant

$$P(s)=\frac{1}{s(s+2)(s+5)}$$

The open-loop transfer function is $L(s)=KP(s)$, and the characteristic equation $1+L(s)=0$ becomes

$$s(s+2)(s+5)+K=s^3+7s^2+10s+K=0$$

| Row | Col 1 | Col 2 |
| --- | --- | --- |
| $s^3$ | 1 | 10 |
| $s^2$ | 7 | $K$ |
| $s^1$ | $\dfrac{70-K}{7}$ | 0 |
| $s^0$ | $K$ |  |

For stability, all first-column entries must be positive:

$$K>0\quad\text{and}\quad 70-K>0\ \Rightarrow\ 0<K<70$$

**At the boundary $K=70$.** The $s^1$ row vanishes. The auxiliary polynomial from the $s^2$ row is $7s^2+70=0$, giving $s=\pm j\sqrt{10}\approx\pm j3.162$ rad/s. The loop sustains oscillation at this frequency:

$$K_u=70,\qquad \omega_u=\sqrt{10}\ \text{rad/s},\qquad P_u=\frac{2\pi}{\omega_u}\approx1.99\ \text{s}$$

**Link to Ziegler-Nichols ultimate-gain tuning.** The classical PID rule uses $K_p=0.6K_u$, $T_i=P_u/2$, $T_d=P_u/8$. Here that gives $K_p=42$, $T_i\approx0.99$ s, $T_d\approx0.25$ s. This rule is known to produce aggressive, oscillatory responses, so the result should be verified by simulation and retuned if needed. Routh-Hurwitz provides $K_u$ and $P_u$ analytically, so the physical plant does not need to be driven to sustained oscillation.

**Key Points**

- Stability is only the minimum requirement. A gain close to $K_u$ gives a lightly damped response with little robustness margin.
- Real plants have saturation and delay, so the true ultimate gain differs from the linear-model value.

### Relative Stability by Shifting the Imaginary Axis

To check that all poles lie to the left of $\mathrm{Re}(s)=-\sigma_0$ (a minimum decay rate), substitute $s=z-\sigma_0$ into $\Delta(s)$ and apply Routh-Hurwitz to the polynomial in $z$.

**Example.** For $\Delta(s)=s^3+6s^2+11s+6$ and $\sigma_0=0.5$, substituting $s=z-0.5$ gives

$$z^3+4.5z^2+5.75z+1.875$$

| Row | Col 1 | Col 2 |
| --- | --- | --- |
| $z^3$ | 1 | 5.75 |
| $z^2$ | 4.5 | 1.875 |
| $z^1$ | $\dfrac{4.5\cdot5.75-1.875}{4.5}\approx5.33$ | 0 |
| $z^0$ | 1.875 |  |

All first-column entries are positive, so every root of $\Delta(s)$ has $\mathrm{Re}(s)<-0.5$. This agrees with the roots $-1,-2,-3$. Using $\sigma_0=1$ would produce a zero row (root at $z=0$, i.e. $s=-1$), showing that $-1$ is exactly the boundary.

This technique connects a settling-time requirement ($t_s\approx4/\sigma$ for a 2% band, an approximation for the dominant poles) to a Routh test on the shifted polynomial.

### Time Delays and the Padé Approximation

A pure delay contributes the factor $e^{-sT_d}$, which is not rational, so Routh-Hurwitz cannot be applied directly. A common workaround is a **Padé approximation**, with the first-order form

$$e^{-sT_d}\approx\frac{1-sT_d/2}{1+sT_d/2}$$

**Example.** Take $L(s)=\dfrac{K\,e^{-sT_d}}{s+1}$. With the first-order Padé approximation, the characteristic equation is

$$\left(1+\frac{T_d}{2}s\right)(s+1)+K\left(1-\frac{T_d}{2}s\right)=\frac{T_d}{2}s^2+\left(1+\frac{T_d}{2}-\frac{KT_d}{2}\right)s+(1+K)=0$$

For this second-order polynomial with $T_d>0$ and $K>-1$, positive coefficients give the condition

$$1+\frac{T_d}{2}-\frac{KT_d}{2}>0\ \Rightarrow\ K<1+\frac{2}{T_d}$$

For $T_d=0.2$ s this predicts $K<11$.

**Accuracy caveat.** Solving the exact delay model (phase condition $\arctan\omega+\omega T_d=\pi$ and gain condition $K=\sqrt{1+\omega^2}$) gives a critical gain of about $8.5$ at $\omega\approx8.44$ rad/s for $T_d=0.2$ s. The first-order Padé result of 11 is therefore optimistic. Treat Padé-based Routh results as approximate, and prefer frequency-domain methods (Nyquist, Bode margins) or higher-order approximations when delay is significant. Networked CPS loops and sampled implementations add delay, so this matters in practice.

### Extensions

**Discrete-time systems.** For a sampled-data system with characteristic polynomial $\Delta(z)$, stability requires all roots inside the unit circle. Two common approaches:

- **Jury test**: a tabular criterion applied directly in $z$. For $z^2+a_1z+a_0$, the conditions are $|a_0|<1$, $1+a_1+a_0>0$, and $1-a_1+a_0>0$.
- **Bilinear transformation**: substitute $z=\dfrac{1+w}{1-w}$, which maps the unit disk interior to the left half of the $w$-plane, then apply Routh-Hurwitz in $w$.

**Uncertain parameters.** When coefficients vary within known intervals, $a_i\in[\underline{a}_i,\overline{a}_i]$, **Kharitonov's theorem** states that the whole family of polynomials is stable if and only if four specific extreme polynomials built from the interval endpoints are stable. This offers a fast robust check for parametric uncertainty, but it does not cover coupled (non-interval) parameter variations.

**State-space and Lyapunov view.** For $\dot x=Ax$, the system is asymptotically stable if and only if, for any symmetric positive definite $Q$, the Lyapunov equation

$$A^TP+PA=-Q$$

has a symmetric positive definite solution $P$. Routh-Hurwitz applied to $\det(sI-A)$ answers the same question algebraically. For nonlinear systems, Lyapunov methods apply but Routh-Hurwitz does not (except through linearization about an equilibrium, which gives local conclusions only).

### Computing the Test in Python

**Example: Routh array with special-case handling**

```python
import numpy as np

def routh(coeffs, eps=1e-9):
    """Return (array, rhp_sign_changes, zero_row_found) for a polynomial
    given by coefficients in descending powers (leading coefficient > 0)."""
    c = np.array(coeffs, dtype=float)
    n = len(c) - 1
    cols = (n + 2) // 2
    R = np.zeros((n + 1, cols))
    R[0, :len(c[0::2])] = c[0::2]
    R[1, :len(c[1::2])] = c[1::2]
    zero_row = False

    for i in range(2, n + 1):
        # Special case 2: whole previous row is zero -> auxiliary polynomial
        if np.all(R[i - 1] == 0):
            zero_row = True
            order = n - (i - 2)                  # power of the row above
            powers = order - 2 * np.arange(cols)
            mask = powers > 0
            d = (R[i - 2] * powers)[mask]        # coefficients of dA/ds
            R[i - 1, :] = 0.0
            R[i - 1, :len(d)] = d
        # Special case 1: zero pivot with nonzero remainder -> epsilon
        if R[i - 1, 0] == 0:
            R[i - 1, 0] = eps
        for j in range(cols - 1):
            R[i, j] = (R[i - 1, 0] * R[i - 2, j + 1]
                       - R[i - 2, 0] * R[i - 1, j + 1]) / R[i - 1, 0]

    col = R[:, 0]
    signs = np.sign(col[col != 0])
    changes = int(np.sum(signs[1:] != signs[:-1]))
    return R, changes, zero_row

def status(changes, zero_row):
    if changes > 0:
        return "unstable"
    return "marginal" if zero_row else "stable"

cases = {
    "s^3+6s^2+11s+6":             [1, 6, 11, 6],
    "s^4+2s^3+3s^2+4s+5":         [1, 2, 3, 4, 5],
    "s^4+s^3+2s^2+2s+3":          [1, 1, 2, 2, 3],
    "s^5+2s^4+24s^3+48s^2-25s-50": [1, 2, 24, 48, -25, -50],
}
for name, p in cases.items():
    _, ch, zr = routh(p)
    print(f"{name:<30}: {status(ch, zr):<9} (sign changes = {ch})")

print()
for K in [10, 50, 69, 70, 71, 100]:
    _, ch, zr = routh([1, 7, 10, K])
    print(f"K = {K:>3}: {status(ch, zr):<9} (sign changes = {ch})")

print()
for K in [50, 100]:
    r = np.roots([1, 7, 10, K])
    print(f"K = {K:>3}: max Re(pole) = {r.real.max():.3f}")
```

**Output** (approximate; formatting and floating-point details may vary by platform and library version):



```
s^3+6s^2+11s+6                : stable    (sign changes = 0)
s^4+2s^3+3s^2+4s+5            : unstable  (sign changes = 2)
s^4+s^3+2s^2+2s+3             : unstable  (sign changes = 2)
s^5+2s^4+24s^3+48s^2-25s-50   : unstable  (sign changes = 1)

K =  10: stable    (sign changes = 0)
K =  50: stable    (sign changes = 0)
K =  69: stable    (sign changes = 0)
K =  70: marginal  (sign changes = 0)
K =  71: unstable  (sign changes = 2)
K = 100: unstable  (sign changes = 2)

K =  50: max Re(pole) = -0.186
K = 100: max Re(pole) = 0.229
```

The root-based cross-check agrees with the Routh result: at $K=50$ the dominant poles have negative real parts, and at $K=100$ a complex pair has crossed into the right half-plane. The epsilon value in the code is a numerical stand-in for the limit $\varepsilon\to0^+$, so very ill-conditioned polynomials may need exact or symbolic arithmetic.

**Example: symbolic gain range with SymPy**

```python
import sympy as sp

s, K = sp.symbols('s K', real=True)
char_poly = sp.expand(s*(s + 2)*(s + 5) + K)
a3, a2, a1, a0 = sp.Poly(char_poly, s).all_coeffs()

# Third-order conditions: all coefficients positive and a2*a1 > a3*a0
cond = sp.And(a2 > 0, a1 > 0, a0 > 0, a2*a1 > a3*a0)
print(sp.solve_univariate_inequality(sp.And(K > 0, a2*a1 > a3*a0).args[0], K))
print(sp.reduce_inequalities([K > 0, a2*a1 - a3*a0 > 0], K))
```

**Output** (approximate; printed form depends on the SymPy version):



```
(0, oo)
(0 < K) & (K < 70)
```

The first line is the trivial positivity condition on $a_0=K$ alone, and the second is the combined condition $0<K<70$, matching the Routh result.

### Stability in CPS and Industry 4.0 Practice

- **Commissioning limits**: the analytic $K_u$ can be used to set safe upper bounds on controller gain parameters in PLC or drive configuration, with an additional margin to cover model error.
- **Auto-tuners**: relay-feedback auto-tuning identifies $K_u$ and $P_u$ experimentally. Routh-Hurwitz on the nominal model offers a sanity check on the identified values.
- **Parameter drift**: a plant parameter that changes over the asset's life (inertia, friction, thermal resistance) shifts the stability boundary, so the stable gain range should be checked at the extremes of the expected parameter range.
- **Networked and sampled loops**: communication delay and sampling reduce the stable gain range. Include them in the model, using discrete-time tests or delay-aware analysis, rather than relying on a delay-free Routh test.
- **Security perspective**: an attacker who can inject delay, bias, or gain changes into a loop may push it across a stability boundary. Knowing the stable parameter range helps define safety interlocks and anomaly thresholds. Specific attack feasibility depends on the system architecture.

### Limitations and Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating positive coefficients as sufficient for $n\ge3$ | False conclusion of stability | Complete the Routh array or check the Hurwitz conditions |
| Forgetting that a zero row signals symmetric roots | Misclassifying an oscillatory boundary as stable | Form the auxiliary polynomial and factor it |
| Counting zero as a sign | Wrong count of RHP roots | Use the $\varepsilon$ method or reciprocal polynomial |
| Treating marginal stability as acceptable | Sustained oscillation, no robustness | Require margin (relative stability, gain and phase margin) |
| Applying the test to a non-polynomial characteristic equation | Invalid result | Use Padé or a frequency-domain method, and state the approximation |
| Hidden pole-zero cancellations | Internal instability unseen at the output | Analyze the state-space model or the full interconnection |
| Using the linear result for a saturating plant | Bounded limit cycles or windup despite "stable" linear model | Add saturation and anti-windup analysis, simulate |
| High-order polynomials in floating-point | Round-off can corrupt first-column signs | Use exact arithmetic, scaling, or state-space eigenvalue methods |
| Expecting damping or speed information | None is provided | Combine with root locus, time-response, or margin analysis |
| Assuming results hold across operating points | Nonlinear plants change the linearized coefficients | Re-linearize and re-test at each operating point |

**Conclusion**

Stability of an LTI system is determined by the locations of its characteristic roots, and the Routh-Hurwitz criterion counts right-half-plane roots directly from the polynomial coefficients. The Routh array handles the general case, its two special cases (a zero pivot and an entire zero row) are resolved by the epsilon method and the auxiliary polynomial, and the equivalent Hurwitz determinants yield explicit inequalities for low orders. The most practical use in control design is deriving the range of a gain or other parameter that keeps the loop stable, including the ultimate gain and period used in Ziegler-Nichols tuning, and checking relative stability by shifting the imaginary axis. The test is limited to polynomial characteristic equations and does not quantify damping or robustness, so in CPS and Industry 4.0 it is combined with delay-aware, frequency-domain, and simulation-based verification.

**Related Topics**

- Root Locus Analysis
- Frequency-Response Analysis (Bode and Nyquist Plots)
- Nyquist Stability Criterion
- Gain Margin, Phase Margin, and Robustness
- PID Controller Design and Ziegler-Nichols Tuning
- Lyapunov Stability Theory
- Jury Stability Test and Discrete-Time Stability
- Robust Stability and Kharitonov's Theorem
- Time-Delay Systems and Padé Approximation
- Anti-Windup and Saturation Effects on Stability