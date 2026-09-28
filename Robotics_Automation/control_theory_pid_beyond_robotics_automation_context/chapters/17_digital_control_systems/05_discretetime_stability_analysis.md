## Discrete-Time Stability Analysis

### Overview

Discrete-time stability analysis determines whether a digital control system's closed-loop response remains bounded and well-behaved, using the criterion that all poles of the discrete transfer function must lie strictly inside the unit circle in the $z$-plane. While the underlying concept parallels continuous-time stability analysis, the tools used to verify stability differ substantially because the relevant stability region (the unit circle) is a fundamentally different geometric shape than the continuous-time stability region (the left-half plane), requiring dedicated discrete-time analytical methods.

### The Fundamental Discrete-Time Stability Criterion

A discrete-time LTI system with transfer function $G(z) = N(z)/D(z)$ is **bounded-input-bounded-output (BIBO) stable** if and only if all roots of the characteristic equation $D(z)=0$ (the poles) satisfy:

$$|z_i| < 1 \quad \text{for all poles } z_i$$

**Key Points:**

- This is the discrete-time analogue of requiring all continuous-time poles to lie in the strict left-half $s$-plane, connected directly via the mapping $z=e^{sT_s}$.
- A pole exactly on the unit circle ($|z_i|=1$) produces a marginally stable, non-decaying oscillatory or constant mode — bounded, but not asymptotically convergent — analogous to a continuous-time pole exactly on the imaginary axis.
- Unlike continuous-time analysis, where "left-half plane" gives an intuitive sign-based test on real parts, the discrete-time unit-circle criterion involves a magnitude condition on (generally complex) roots, which is less immediately amenable to simple sign-based tests — motivating the specialized algebraic methods described below.

### Direct Root-Finding

For low-order systems, the most straightforward approach is to compute the characteristic polynomial's roots numerically and check their magnitudes directly.

```python
import numpy as np

# Example: closed-loop characteristic polynomial
# D(z) = z^3 - 1.5z^2 + 0.7z - 0.1
coeffs = [1, -1.5, 0.7, -0.1]
poles = np.roots(coeffs)

print(f"Poles: {poles}")
print(f"Magnitudes: {np.abs(poles)}")
print(f"Stable (all |z| < 1): {np.all(np.abs(poles) < 1.0)}")
```

**Key Points:**

- Direct root-finding is exact and unambiguous for a specific numerical polynomial, but does not directly reveal how stability depends on a *design parameter* (e.g., a controller gain $K$) without repeated re-evaluation across a range of parameter values — this is precisely the gap that algebraic stability criteria (Jury's test) and root locus methods address.

### The Jury Stability Criterion

The **Jury stability test** is the discrete-time analogue of the continuous-time Routh-Hurwitz criterion: an algebraic procedure that determines whether all roots of a polynomial lie inside the unit circle **without explicitly computing the roots**, by constructing a table from the polynomial's coefficients and checking a sequence of necessary and sufficient conditions.

For a characteristic polynomial:

$$D(z) = a_nz^n + a_{n-1}z^{n-1} + \cdots + a_1z + a_0, \quad a_n > 0$$

**Necessary conditions** (must all hold for stability):

$$D(1) > 0, \qquad (-1)^nD(-1) > 0, \qquad |a_0| < a_n$$

If these necessary conditions pass, the full **Jury array** is constructed from the coefficients, and a set of additional inequality conditions derived from the array's rows must all be satisfied for the polynomial to be confirmed stable (all roots strictly inside the unit circle).

**Key Points:**

- The Jury test's necessary conditions are quick to check and can immediately rule out instability in many cases without needing the full array construction.
- Like the Routh-Hurwitz criterion in continuous time, the Jury test is particularly valuable for **symbolic** stability analysis — determining the *range* of a design parameter (e.g., controller gain $K$) for which closed-loop stability holds — since it works directly with polynomial coefficients rather than requiring root computation at each candidate parameter value.

### Worked Example: Jury Test for a Second-Order System

For a second-order characteristic polynomial $D(z) = a_2z^2 + a_1z + a_0$, the Jury stability conditions simplify to three readily checkable inequalities:

$$D(1) = a_2+a_1+a_0 > 0$$



$$D(-1) = a_2-a_1+a_0 > 0$$



$$|a_0| < a_2$$

```python
import numpy as np

def jury_second_order(a2, a1, a0):
    """Jury stability test for second-order D(z) = a2*z^2 + a1*z + a0, a2 > 0."""
    cond1 = (a2 + a1 + a0) > 0          # D(1) > 0
    cond2 = (a2 - a1 + a0) > 0          # D(-1) > 0
    cond3 = abs(a0) < a2                 # |a0| < a2
    stable = cond1 and cond2 and cond3
    return stable, {"D(1)>0": cond1, "D(-1)>0": cond2, "|a0|<a2": cond3}

# Example: D(z) = z^2 - 1.3z + 0.4
result, details = jury_second_order(1.0, -1.3, 0.4)
print(f"Stable: {result}")
print(details)

# Cross-check via direct root computation
poles = np.roots([1.0, -1.3, 0.4])
print(f"Poles: {poles}, magnitudes: {np.abs(poles)}")
```

**Output**: for $D(z)=z^2-1.3z+0.4$, all three Jury conditions should evaluate as satisfied, and direct root computation should confirm both poles lie strictly inside the unit circle, illustrating agreement between the algebraic Jury test and direct numerical root-finding for this example.

### The Bilinear (Tustin) Transform Approach: Applying Routh-Hurwitz Indirectly

An alternative and widely used technique maps the $z$-plane problem back into a form where the familiar continuous-time **Routh-Hurwitz criterion** can be applied directly, using the substitution:

$$z = \frac{1+w}{1-w}$$

(a bilinear transform, sometimes called the **w-transform**, distinct from but related to Tustin's discretization formula). This substitution maps the interior of the unit circle in $z$ onto the left-half plane in $w$, so applying Routh-Hurwitz to the transformed polynomial $D(w)$ answers the original discrete-time stability question.

**Key Points:**

- This approach is attractive for engineers already comfortable with Routh-Hurwitz from continuous-time analysis, avoiding the need to learn the Jury array construction as a separate technique.
- The substitution introduces additional algebraic complexity (the transformed polynomial $D(w)$ generally has a more complicated coefficient structure than $D(z)$), which is the primary practical tradeoff against using the Jury test directly.

### Discrete-Time Root Locus

Just as continuous-time root locus traces closed-loop pole locations in the $s$-plane as a gain parameter $K$ varies, **discrete-time root locus** traces closed-loop pole locations in the $z$-plane as $K$ varies, using the same angle and magnitude conditions on the open-loop transfer function $G(z)H(z)$, but interpreted relative to the unit-circle stability boundary rather than the imaginary axis.

```mermaid
flowchart TD
    A["Open-loop discrete transfer function G(z)H(z)"] --> B["Characteristic equation: 1 + K*G(z)H(z) = 0"]
    B --> C["Trace pole locations in z-plane as K varies from 0 to infinity"]
    C --> D{"Do poles cross the unit circle?"}
    D -->|"Yes"| E["System becomes unstable beyond that gain K"]
    D -->|"No"| F["System remains stable for all tested K"]
```

**Key Points:**

- The construction rules (angle condition, asymptotes, breakaway points) are algebraically identical to continuous-time root locus; only the *interpretation* of the stability boundary changes from "imaginary axis crossing" to "unit circle crossing."
- Discrete-time root locus is particularly useful for visualizing how a design parameter choice (e.g., a discretized PID gain) trades off between stability margin and closed-loop speed of response, since poles moving toward $z=0$ (the origin) generally correspond to faster decay, while poles approaching the unit circle boundary indicate diminishing stability margin.

### Sensitivity to Sampling Period

A discrete-time system's stability is not a fixed, sampling-rate-independent property in the same sense as its continuous-time counterpart — the discrete-time characteristic polynomial's coefficients themselves depend on $T_s$ (through the discretization process), meaning a controller design that is stable at one sampling rate is not automatically stable if the sampling rate is changed without re-analysis.

**Key Points:**

- Coarser sampling (larger $T_s$) generally moves discrete-time poles closer to (or potentially outside) the unit circle for a fixed underlying continuous-time design, since the mapping $z=e^{sT_s}$ compresses the achievable pole magnitudes less favorably as $T_s$ grows — meaning digital controllers can lose stability margin, or even become outright unstable, purely from being sampled too slowly relative to their continuous-time design intent.
- This is a distinct concern from the sampling theorem's aliasing condition (which concerns signal reconstruction fidelity) — a sampling rate can be fast enough to avoid signal aliasing while still being too slow to preserve adequate closed-loop stability margin for a given controller design, since closed-loop stability margin typically requires faster sampling than the bare Nyquist minimum.

### Stability Margin Concepts in Discrete Time

| Continuous-Time Concept | Discrete-Time Analogue | Notes |
| --- | --- | --- |
| Gain margin | Gain margin | Same definition, evaluated via discrete-time frequency response $G(e^{j\omega T_s})$ |
| Phase margin | Phase margin | Same definition; ZOH-induced phase lag reduces effective margin at higher frequencies relative to a continuous design |
| Distance of poles from imaginary axis | Distance of poles from unit circle | Larger distance generally correlates with greater relative stability, though the geometric interpretation (magnitude vs. real-part) differs |
| Routh-Hurwitz criterion | Jury stability criterion (or bilinear-transform + Routh-Hurwitz) | Algebraic, root-free stability tests |

### Practical Considerations for Robotics and Automation

**Key Points:**

- **Verifying stability after discretization:** because discretization (ZOH, Tustin, Euler methods) can shift pole locations differently depending on the method chosen, it is standard practice to explicitly verify discrete-time stability of the *actual implemented digital controller* — not merely assume that a stable continuous-time design remains stable after discretization, particularly at coarser sampling rates or with approximate discretization methods (forward Euler) that do not guarantee exact stability preservation.
- **Real-time computational constraints vs. stability margin:** in embedded robotics applications, the achievable sampling rate is often constrained by available computation time per control cycle (especially for computationally heavier controllers like NMPC); discrete-time stability analysis provides the quantitative basis for determining the minimum acceptable sampling rate before this computational constraint compromises stability margin.
- **Combined analysis with the s-to-z mapping:** understanding how continuous-time damping ratio and natural frequency requirements translate into required $z$-plane pole locations (via the exponential mapping) allows discrete-time stability analysis to be tied back to physically meaningful continuous-time performance specifications (settling time, overshoot) throughout the design process.

### Related Topics

- Mapping Between S-Plane and Z-Plane
- Discrete Transfer Functions and Difference Equations
- Zero-Order Hold and Discretization Methods
- Sampling Theorem and Aliasing
- Root Locus Design Methods
- Routh-Hurwitz Stability Criterion (continuous-time analogue)
- Gain and Phase Margin Analysis
- Digital PID Controller Tuning and Implementation