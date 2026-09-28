## Routh-Hurwitz Stability Criterion

### Purpose and Context

The Routh-Hurwitz criterion is the standard **algebraic** method for determining BIBO stability (established in the previous topic as "all poles in the strict left half-plane") **without explicitly solving for the roots** of the characteristic polynomial. This is its central practical value: for characteristic equations of order three or higher, closed-form root-finding is often impractical or impossible algebraically, yet Routh-Hurwitz determines the number of right-half-plane roots (and hence stability) using only simple arithmetic operations on the polynomial's coefficients.

### The Characteristic Equation

For a closed-loop system with characteristic equation:

$$a_ns^n + a_{n-1}s^{n-1} + \cdots + a_1s + a_0 = 0$$

stability (per the BIBO criterion established previously) requires all roots to have strictly negative real parts. The Routh-Hurwitz criterion provides a systematic tabular procedure to determine this directly from the coefficients $a_n, a_{n-1}, \ldots, a_0$.

### Necessary (But Not Sufficient) Preliminary Condition

Before constructing the full array, a quick necessary condition can immediately rule out stability: **all coefficients $a_i$ must be present and have the same sign** (all positive, by convention, after ensuring $a_n>0$).

- If any coefficient is **missing** (zero) or has a **different sign** from the others, the system is **immediately known to be unstable** — no further calculation is needed.
- If all coefficients are present and same-signed, this condition is **necessary but not sufficient** — the full Routh array must still be constructed to confirm stability, since this preliminary check alone does not guarantee it.

### Constructing the Routh Array

For a characteristic polynomial of order $n$, the Routh array has $n+1$ rows, arranged as follows for a 4th-order example ($a_4s^4+a_3s^3+a_2s^2+a_1s+a_0$):

$$\begin{array}{c|cccc}
s^4 & a_4 & a_2 & a_0 & \\
s^3 & a_3 & a_1 & 0 & \\
s^2 & b_1 & b_2 & & \\
s^1 & c_1 & & & \\
s^0 & d_1 & & &
\end{array}$$

**First two rows** are filled directly from the polynomial's coefficients, taken in alternating order:

$$s^n:\ a_n, a_{n-2}, a_{n-4},\ldots \qquad s^{n-1}:\ a_{n-1}, a_{n-3}, a_{n-5},\ldots$$

**Subsequent rows** are computed using the standard determinant-based formula, where each new element is calculated from the two rows immediately above it:

$$b_1 = \frac{a_3a_2-a_4a_1}{a_3}, \qquad b_2 = \frac{a_3a_0-a_4\times0}{a_3} = a_0$$



$$c_1 = \frac{b_1a_1-a_3b_2}{b_1}$$



$$d_1 = \frac{c_1b_2-b_1\times0}{c_1} = b_2$$

This pattern — each new entry computed as a $2\times2$ determinant of the two elements directly above and the two elements diagonally above-right, divided by the pivot element from the row immediately above — is applied repeatedly, row by row, until the array is complete down to the $s^0$ row.

### The Stability Criterion (Statement)

**The number of roots with positive real parts (right-half-plane, unstable) equals the number of sign changes in the first column of the completed Routh array.**

$$\text{System is stable} \iff \text{no sign changes in the first column (all entries same sign)}$$

This is the complete statement of the criterion — a purely arithmetic test on the array's first column directly yields the exact count of unstable roots, without ever needing to factor or numerically solve the characteristic polynomial.

### Diagram: Routh-Hurwitz Procedure

```mermaid
flowchart TD
    A[Characteristic polynomial: a_n s^n + ... + a_0] --> B{All coefficients present and same sign?}
    B -- No --> C[Unstable: stop, no array needed]
    B -- Yes --> D[Construct first two rows from polynomial coefficients]
    D --> E[Compute subsequent rows via determinant formula]
    E --> F[Complete array down to s^0 row]
    F --> G[Count sign changes in first column]
    G --> H{Any sign changes?}
    H -- No --> I[Stable: all roots in LHP]
    H -- Yes --> J[Unstable: number of sign changes = number of RHP roots]
```

### Worked Example: Third-Order System

Consider the characteristic equation $s^3+6s^2+11s+6=0$.

**Preliminary check**: all coefficients (1, 6, 11, 6) present and positive — proceed to full array.

**Constructing the array**:

$$\begin{array}{c|cc}
s^3 & 1 & 11\\
s^2 & 6 & 6\\
s^1 & b_1 & \\
s^0 & c_1 &
\end{array}$$



$$b_1 = \frac{(6)(11)-(1)(6)}{6} = \frac{66-6}{6} = 10$$



$$c_1 = \frac{(10)(6)-(6)(0)}{10} = 6$$

Completed array first column: $1, 6, 10, 6$ — **all positive, no sign changes** → system is **stable**. (This matches direct factoring: $s^3+6s^2+11s+6=(s+1)(s+2)(s+3)$, confirming all three roots are indeed real and negative.)

### Worked Example: Detecting Instability

Consider $s^3+2s^2+s+6=0$.

**Preliminary check**: coefficients (1, 2, 1, 6) all present and positive — proceed to array.

$$\begin{array}{c|cc}
s^3 & 1 & 1\\
s^2 & 2 & 6\\
s^1 & b_1 & \\
s^0 & c_1 &
\end{array}$$



$$b_1 = \frac{(2)(1)-(1)(6)}{2} = \frac{2-6}{2} = -2$$



$$c_1 = \frac{(-2)(6)-(2)(0)}{-2} = 6$$

First column: $1, 2, -2, 6$ — **two sign changes** ($2\to-2$, then $-2\to6$) → system has **2 roots in the right half-plane**, confirming instability despite passing the preliminary same-sign coefficient check.

### Special Case 1: Zero in the First Column (Non-Zero Row Otherwise)

If a first-column entry becomes exactly zero while other entries in that row are nonzero, the standard division-by-zero problem in computing the next row is resolved using the **epsilon method**: replace the zero with a small positive constant $\epsilon$, complete the array symbolically in terms of $\epsilon$, then evaluate the sign changes as $\epsilon\to0^+$ (from the positive side).

**[Inference]** This epsilon substitution is a standard, well-established workaround rather than an ad-hoc trick — it correctly handles the mathematical edge case of the algorithm without requiring a fundamentally different method, though it does require care in evaluating the resulting limits correctly, and sign changes must be assessed as $\epsilon$ approaches zero from the positive side specifically (not simply by evaluating at $\epsilon=0$ directly, which would reintroduce the original division-by-zero problem).

### Special Case 2: Entire Row of Zeros

If an entire row of the Routh array becomes all zeros, this indicates the presence of **symmetric roots** — pairs of roots that are symmetric about the origin (a common pattern for purely imaginary roots, or real roots equal in magnitude but opposite in sign). This case requires a specific procedure:

1. Form an **auxiliary polynomial** using the coefficients from the row **immediately above** the zero row.
2. Differentiate the auxiliary polynomial with respect to $s$.
3. Replace the all-zero row with the coefficients of this derivative.
4. Continue the array construction as normal from this point.

The roots of the auxiliary polynomial itself are the symmetric roots referred to above (often purely imaginary, indicating marginal stability at that specific point in a parameterized family, e.g., during a gain-sweep stability analysis).

**[Inference]** This all-zero-row case frequently arises specifically when checking the **critical gain** for stability in a root-locus-style gain sweep (previously discussed in the Nyquist criterion topic's worked example) — the row of zeros appears precisely at the gain value where a pair of roots crosses onto the imaginary axis, making Routh-Hurwitz a convenient algebraic method for finding this exact critical gain, complementing the graphical root-locus and Nyquist approaches to the same underlying question.

### Worked Example: Finding Critical Gain via Routh-Hurwitz

Consider a closed-loop characteristic equation with variable gain $K$: $s^3+3s^2+2s+K=0$.

$$\begin{array}{c|cc}
s^3 & 1 & 2\\
s^2 & 3 & K\\
s^1 & b_1 & \\
s^0 & K &
\end{array}$$



$$b_1 = \frac{(3)(2)-(1)(K)}{3} = \frac{6-K}{3}$$

For stability, all first-column entries must be positive: $1>0$ (always true), $3>0$ (always true), $b_1>0 \implies K<6$, and $K>0$ (from the $s^0$ row, since $K$ itself is that entry).

**Stability range**: $0<K<6$. At exactly $K=6$, $b_1=0$ — this is the critical gain marking the onset of instability, and corresponds directly to the point where a Nyquist plot (previously established) would exhibit a pole pair crossing exactly onto the imaginary axis. This algebraic result can be directly cross-checked against a root-locus or Nyquist-based determination of the same critical gain, and should agree, since both methods describe the identical underlying stability transition.

### Practical Value and Limitations

**Value**: Routh-Hurwitz requires only elementary arithmetic (no root-finding, no numerical iteration), making it well-suited to symbolic analysis (e.g., finding a stability range for a design parameter, as in the worked example above) and to hand or simple-calculator verification without computational tools.

**Limitations**:

- Provides **only** a stable/unstable determination (and count of RHP roots) — it does **not** give the actual root locations, damping ratios, or any transient performance information (unlike root locus, which tracks exact pole trajectories).
- Applies **only** to systems with a polynomial characteristic equation — it does not directly extend to systems with time delays ($e^{-sT_d}$ terms), which are not polynomials in $s$.
- **[Unverified]** For very high-order systems, the arithmetic (particularly with symbolic parameters, as in gain-range problems) can become algebraically cumbersome by hand, though this is a practical/computational limitation rather than a fundamental restriction of the method itself — modern control software packages implement Routh-Hurwitz analysis directly for arbitrary polynomial orders without this hand-calculation burden.

### Common Pitfalls

- **Stopping at the preliminary same-sign check and concluding stability prematurely**: the same-sign/all-present coefficient check is necessary but not sufficient — the full array must still be constructed and checked for sign changes, as the second worked example demonstrates.
- **Counting sign changes incorrectly**: sign changes are counted strictly by consecutive entries in the **first column only**, reading top to bottom — other columns are not used for the stability determination itself (they are used only in computing subsequent first-column entries).
- **Mishandling the zero-in-first-column case incorrectly**: applying the epsilon substitution but then evaluating at $\epsilon=0$ directly (rather than taking the limit as $\epsilon\to0^+$) can produce an incorrect sign-change count.
- **Forgetting the all-zero-row auxiliary polynomial procedure entirely**, and instead attempting to divide by zero directly or arbitrarily skipping the row — this row structurally signals symmetric roots and requires the specific auxiliary-polynomial substitution method described above, not ad-hoc handling.

**Related Topics**

- Definitions of stability (BIBO, Lyapunov) — the formal stability concept this criterion tests
- Nyquist plots and criterion (complementary frequency-domain stability method, cross-checkable via critical gain)
- Root locus design (provides actual root trajectories, complementing Routh-Hurwitz's stable/unstable-only determination)
- Damping ratio, natural frequency, and pole location (root information not provided by Routh-Hurwitz alone)
- Steady-state error analysis (requires confirmed closed-loop stability as a prerequisite, per the Final Value Theorem's validity condition)
- Systems with time delay (a case Routh-Hurwitz does not directly handle)