## Partial Fraction Expansion for System Response

### Purpose and Context

Partial fraction expansion (PFE) decomposes a rational Laplace-domain transfer function or response expression into a sum of simpler terms whose inverse Laplace transforms are directly available from standard tables. In control theory, this is the primary bridge between a system's algebraic representation $C(s) = G(s)R(s)$ and its time-domain behavior $c(t)$, which is what actually matters for evaluating overshoot, settling time, and stability margins on a physical or simulated plant.

Given a rational function:

$$F(s) = \frac{N(s)}{D(s)}$$

where $N(s)$ and $D(s)$ are polynomials in $s$, PFE rewrites $F(s)$ as a sum of terms, each corresponding to one root (pole) of $D(s)$.

### Precondition: Proper Rational Functions

PFE applies directly only to **strictly proper** rational functions, where $\deg(N) < \deg(D)$. If $F(s)$ is improper ($\deg(N) \geq \deg(D)$), polynomial long division must first be performed:

$$F(s) = Q(s) + \frac{N_r(s)}{D(s)}$$

where $Q(s)$ is a polynomial (contributing impulse functions and derivatives of impulses in the time domain) and $N_r(s)/D(s)$ is the strictly proper remainder, which is then expanded normally.

**[Inference]** In most control system transfer functions derived from physical systems, the order of the denominator exceeds the numerator due to inherent system dynamics (inertia, capacitance, etc.), so this division step is often unnecessary in practice — but it must always be checked.

### Case 1: Distinct Real Poles

If $D(s)$ factors into distinct real roots:

$$F(s) = \frac{N(s)}{(s+p_1)(s+p_2)\cdots(s+p_n)} = \frac{K_1}{s+p_1} + \frac{K_2}{s+p_2} + \cdots + \frac{K_n}{s+p_n}$$

Each residue $K_i$ is found via the cover-up method:

$$K_i = \left[(s+p_i) F(s)\right]_{s=-p_i}$$

**Example**

$$F(s) = \frac{s+3}{(s+1)(s+2)}$$



$$K_1 = \left[\frac{s+3}{s+2}\right]_{s=-1} = \frac{2}{1} = 2, \qquad K_2 = \left[\frac{s+3}{s+1}\right]_{s=-2} = \frac{1}{-1} = -1$$



$$F(s) = \frac{2}{s+1} - \frac{1}{s+2}$$

Inverse transforming term-by-term using $\mathcal{L}^{-1}\left\{\frac{1}{s+p}\right\} = e^{-pt}$:

$$f(t) = 2e^{-t} - e^{-2t}, \quad t \geq 0$$

Each distinct real pole $-p_i$ corresponds to a pure exponential mode $e^{-p_i t}$, so the sign of $p_i$ directly determines whether that mode decays (stable, $p_i > 0$) or grows (unstable, $p_i < 0$, i.e., a right-half-plane pole).

### Case 2: Repeated Real Poles

If a pole $-p$ repeats with multiplicity $m$:

$$F(s) = \frac{N(s)}{(s+p)^m D_2(s)} = \frac{K_m}{(s+p)^m} + \frac{K_{m-1}}{(s+p)^{m-1}} + \cdots + \frac{K_1}{s+p} + \text{(terms from } D_2(s))$$

The highest-order coefficient uses direct cover-up:

$$K_m = \left[(s+p)^m F(s)\right]_{s=-p}$$

Lower-order coefficients require successive differentiation:

$$K_{m-k} = \frac{1}{k!}\left[\frac{d^k}{ds^k}\left((s+p)^m F(s)\right)\right]_{s=-p}$$

**Example**

$$F(s) = \frac{1}{(s+1)^2(s+2)}$$

Let $\phi(s) = (s+1)^2 F(s) = \dfrac{1}{s+2}$.

$$K_2 = \phi(-1) = \frac{1}{1} = 1$$



$$K_1 = \left[\frac{d}{ds}\phi(s)\right]_{s=-1} = \left[\frac{-1}{(s+2)^2}\right]_{s=-1} = -1$$

For the simple pole at $s=-2$: $K_3 = \left[(s+2)F(s)\right]_{s=-2} = \dfrac{1}{(-1)^2} = 1$

$$F(s) = \frac{1}{(s+1)^2} - \frac{1}{s+1} + \frac{1}{s+2}$$

Using $\mathcal{L}^{-1}\left\{\dfrac{1}{(s+p)^2}\right\} = t\,e^{-pt}$:

$$f(t) = t e^{-t} - e^{-t} + e^{-2t}$$

Repeated poles introduce polynomial-in-$t$ multipliers ($t$, $t^2$, etc.) onto the exponential mode. This is significant for stability analysis: even a repeated pole exactly on the imaginary axis (marginally stable for a simple pole) becomes **unstable** when repeated, since $t \cdot e^{j\omega t}$ grows unboundedly in magnitude while a simple $e^{j\omega t}$ does not.

### Case 3: Complex Conjugate Poles

Complex poles always appear in conjugate pairs for real-coefficient systems: $s = -\sigma \pm j\omega_d$. Rather than working with complex residues directly, the standard control-theory approach keeps the pair as an irreducible quadratic factor:

$$F(s) = \frac{N(s)}{\left[(s+\sigma)^2 + \omega_d^2\right] D_2(s)} = \frac{As + B}{(s+\sigma)^2 + \omega_d^2} + \text{(other terms)}$$

This is then algebraically split to match two standard Laplace pairs:

$$\mathcal{L}^{-1}\left\{\frac{s+\sigma}{(s+\sigma)^2+\omega_d^2}\right\} = e^{-\sigma t}\cos(\omega_d t), \qquad \mathcal{L}^{-1}\left\{\frac{\omega_d}{(s+\sigma)^2+\omega_d^2}\right\} = e^{-\sigma t}\sin(\omega_d t)$$

**Example: Standard Second-Order System**

For a closed-loop system with natural frequency $\omega_n$ and damping ratio $\zeta < 1$ subjected to a unit step input:

$$C(s) = \frac{\omega_n^2}{s(s^2+2\zeta\omega_n s + \omega_n^2)}$$

The denominator's quadratic factors as $(s+\sigma)^2 + \omega_d^2$ where $\sigma = \zeta\omega_n$ (the real part, governing decay rate) and $\omega_d = \omega_n\sqrt{1-\zeta^2}$ (the damped natural frequency).

Expansion (a standard, frequently-tabulated result) gives:

$$c(t) = 1 - e^{-\zeta\omega_n t}\left(\cos(\omega_d t) + \frac{\zeta}{\sqrt{1-\zeta^2}}\sin(\omega_d t)\right)$$

which is commonly rewritten in single-sinusoid form:

$$c(t) = 1 - \frac{e^{-\zeta\omega_n t}}{\sqrt{1-\zeta^2}}\sin(\omega_d t + \theta), \qquad \theta = \cos^{-1}(\zeta)$$

This single expansion is the algebraic origin of essentially every standard second-order time-domain performance metric: percent overshoot, peak time, settling time, and rise time formulas are all derived by manipulating this closed-form $c(t)$.

### Residue Interpretation and Physical Meaning

| Pole type | Expansion term | Time response mode | Stability implication |
| --- | --- | --- | --- |
| Real, distinct | $K/(s+p)$ | $Ke^{-pt}$ | Decays if $p>0$ |
| Real, repeated ($m$-fold) | $K/(s+p)^m$ | $K\,t^{m-1}e^{-pt}/(m-1)!$ | Unstable if repeated on $j\omega$-axis |
| Complex conjugate pair | $(As+B)/[(s+\sigma)^2+\omega_d^2]$ | $e^{-\sigma t}(\text{sinusoid at }\omega_d)$ | Oscillatory decay if $\sigma>0$ |
| Pole at origin | $K/s$ | $K$ (constant/step) | Marginal — integrator mode |

The residues $K_i$ are not merely algebraic bookkeeping — each residue's magnitude scales that mode's contribution to the total response, meaning a pole with a very small residue may be nearly unobservable in the output even if its time constant is slow, a consideration relevant to model-order reduction.

### Diagram: Expansion Workflow

```mermaid
flowchart TD
    A[Rational function F of s] --> B{deg N greater than or equal to deg D?}
    B -- Yes --> C[Perform polynomial long division]
    C --> D[Strictly proper remainder]
    B -- No --> D
    D --> E{Factor D of s}
    E --> F[Distinct real poles]
    E --> G[Repeated real poles]
    E --> H[Complex conjugate pairs]
    F --> I[Cover-up method for K_i]
    G --> J[Cover-up plus derivatives]
    H --> K[Quadratic factor plus sin/cos split]
    I --> L[Sum of terms: inverse Laplace transform]
    J --> L
    K --> L
    L --> M[Time-domain response c of t]
```

### Common Pitfalls

- **Forgetting the improper-fraction check**: applying cover-up directly to an improper $F(s)$ yields incorrect residues.
- **Sign errors in cover-up**: the factor used is $(s + p_i)$ matching the pole at $s = -p_i$; a mismatched sign is one of the most frequent manual-computation errors.
- **Treating complex poles as two independent real poles**: this produces complex-valued $K_i$ that must be recombined; the quadratic-factor method avoids this entirely and is standard practice in control engineering.
- **[Unverified]** Manual PFE for systems beyond 3rd–4th order is rarely done by hand in practice; symbolic tools (MATLAB's `residue`, SymPy's `apart`) are standard, though the underlying algorithm (implemented via these tools) is identical to the by-hand method described here.

### Computational Verification

```python
from sympy import symbols, apart, inverse_laplace_transform, laplace_transform
s, t = symbols('s t')
F = (s + 3) / ((s + 1)*(s + 2))
expansion = apart(F, s)
print(expansion)  # -1/(s + 2) + 2/(s + 1)
```

Numerically, MATLAB's `[r, p, k] = residue(num, den)` returns the residues, pole locations, and direct-term polynomial for the same decomposition, and is the conventional verification tool in control system design workflows.

**Related Topics**

- Inverse Laplace transform tables and standard pairs
- Final value theorem and initial value theorem
- Second-order system standard forms and performance metrics (overshoot, settling time, peak time)
- Pole-zero placement and its relation to time-domain response shape
- Dominant pole approximation for higher-order system reduction
- Convolution theorem and its relation to transfer function multiplication