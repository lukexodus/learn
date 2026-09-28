## Root Locus Rules and Sketching Techniques

### Purpose and Context

This topic provides the complete, detailed rule set for hand-sketching root locus diagrams, expanding significantly on the five-rule summary introduced in the previous root locus topic. Where that topic established the conceptual foundation (angle/magnitude conditions) and demonstrated the rules on a single simple example, this topic works through the **full standard rule set** systematically, including several rules not previously detailed (angle of departure/arrival, more complex breakaway calculations), and demonstrates them on a higher-order example requiring the complete toolkit.

### The Complete Standard Rule Set

**Rule 1 — Number of branches**: equals $n$, the number of open-loop poles. Each branch begins ($K=0$) at an open-loop pole and terminates ($K\to\infty$) at an open-loop zero or at infinity.

**Rule 2 — Branches on the real axis**: a real-axis point lies on the locus if and only if the number of open-loop poles plus zeros strictly to its right is **odd**.

**Rule 3 — Number of asymptotes**: equals $n-m$ (poles minus zeros), for the branches that go to infinity as $K\to\infty$.

**Rule 4 — Asymptote centroid**:

$$\sigma_A = \frac{\sum_j p_j - \sum_i z_i}{n-m}$$

**Rule 5 — Asymptote angles**:

$$\theta_A = \frac{(2k+1)180°}{n-m}, \quad k=0,1,\ldots,(n-m-1)$$

**Rule 6 — Breakaway and break-in points**: real-axis points where the locus leaves (breakaway) or enters (break-in) the real axis, found by solving:

$$\frac{dK}{ds} = 0 \quad \text{where } K=\frac{-1}{G(s)} \text{ (or equivalently } \frac{d}{ds}\left[\frac{1}{G(s)}\right]=0\text{)}$$

subject to the constraint that the solution must actually lie on a real-axis segment established by Rule 2.

**Rule 7 — Angle of departure (from complex open-loop poles) and angle of arrival (at complex open-loop zeros)**: computed using the angle condition applied at a point infinitesimally close to the complex pole/zero of interest:

$$\theta_{departure} = 180° - \sum(\text{angles from other poles}) + \sum(\text{angles from zeros})$$

(with an analogous, sign-adjusted formula for angle of arrival at a complex zero)

**Rule 8 — Imaginary-axis crossing**: found via the Routh-Hurwitz array's all-zero-row method (previously established), giving both the critical gain $K_{crit}$ and the exact crossing frequency $\omega_{crossing}$.

**Rule 9 — Sum of closed-loop pole locations is invariant** (a useful cross-check): for $n-m\geq2$, the sum of all closed-loop pole real parts remains constant (equal to the sum of open-loop pole real parts) regardless of $K$ — a consequence of Vieta's formulas applied to the characteristic polynomial's second-highest-order coefficient, which does not depend on $K$ when $n-m\geq2$.

### Diagram: Complete Rule Application Order

```mermaid
flowchart TD
    A[List open-loop poles and zeros: n poles, m zeros] --> B[Rule 1: n branches total]
    B --> C[Rule 2: Mark valid real-axis segments]
    C --> D[Rule 3-5: Compute number, centroid, angles of asymptotes]
    D --> E[Rule 6: Solve dK/ds = 0 for breakaway/break-in points on real-axis segments]
    E --> F{Any complex open-loop poles or zeros?}
    F -- Yes --> G[Rule 7: Compute angle of departure/arrival at each]
    F -- No --> H[Skip Rule 7]
    G --> I[Rule 8: Find imaginary-axis crossing via Routh-Hurwitz auxiliary polynomial]
    H --> I
    I --> J[Sketch complete locus connecting all features]
    J --> K[Rule 9: Cross-check via invariant pole-sum, if n-m >= 2]
```

### Worked Example: Fourth-Order System with Complex Poles

Consider $G(s) = \dfrac{1}{(s+1)(s^2+2s+5)}$, i.e., open-loop poles at $s=-1$ (real) and $s=-1\pm j2$ (complex conjugate pair, from $s^2+2s+5=0$), no zeros.

**Rule 1**: $n=3$ poles, $m=0$ zeros → 3 branches.

**Rule 2**: real-axis segment to the left of $s=-1$ (one pole — the real one at $-1$ — to the right at any point in this region; the complex poles do not lie on the real axis and do not count for this real-axis-only rule) — the segment $s<-1$ is on the locus.

**Rules 3–5 — Asymptotes**: $n-m=3$ asymptotes.

$$\sigma_A = \frac{(-1)+(-1+j2)+(-1-j2)}{3} = \frac{-3}{3} = -1$$

(Note the imaginary parts of the complex pole pair cancel exactly, as they always do in this centroid calculation, leaving a real-valued centroid as required.)

$$\theta_A = \frac{(2k+1)180°}{3} = 60°, 180°, 300°, \quad k=0,1,2$$

**Rule 7 — Angle of departure from the complex pole $s=-1+j2$**: using the angle condition, the sum of angles from all *other* poles to this point must combine with the (unknown) departure angle to total $180°$ (mod $360°$).

Angle from pole at $s=-1$ to the point $s=-1+j2$: this vector is purely vertical (both points share real part $-1$), so the angle is exactly $90°$.

Angle from the conjugate pole at $s=-1-j2$ to the point $s=-1+j2$: this vector spans a vertical distance of $4$ (from $-2$ to $+2$) with zero horizontal distance, so this angle is also exactly $90°$.

$$\theta_{departure} = 180° - (90°+90°) = 0°$$

**[Inference]** A departure angle of exactly $0°$ in this specific symmetric configuration indicates the locus leaves the complex pole moving initially in the direction of increasing (less negative) real part — i.e., toward the imaginary axis — a typical qualitative signal that increasing gain in this configuration tends to reduce the relative stability margin of this branch, consistent with the general intuition that adding poles further from the real axis (relative to a real pole) often produces branches that curve toward instability more readily as gain increases.

### Diagram: Fourth-Order Example Locus Sketch (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 300">
<text x="60" y="20" font-size="14" font-family="sans-serif" font-weight="bold">Root Locus with Complex Open-Loop Poles (svg_diagram)</text>
<line x1="40" y1="150" x2="440" y2="150" stroke="black" stroke-width="1.5" />
<line x1="240" y1="40" x2="240" y2="260" stroke="black" stroke-width="1.5" />
<text x="445" y="155" font-size="11">Re</text>
<text x="245" y="45" font-size="11">Im</text>
<circle cx="200" cy="150" r="4" fill="red" />
<text x="175" y="170" font-size="9" fill="red">s=-1</text>
<circle cx="200" cy="90" r="4" fill="red" />
<text x="205" y="88" font-size="9" fill="red">s=-1+j2</text>
<circle cx="200" cy="210" r="4" fill="red" />
<text x="205" y="222" font-size="9" fill="red">s=-1-j2</text>
<line x1="40" y1="150" x2="200" y2="150" stroke="blue" stroke-width="2" />
<path d="M200,90 Q230,70 260,40" stroke="blue" stroke-width="2" fill="none" />
<path d="M200,210 Q230,230 260,260" stroke="blue" stroke-width="2" fill="none" />
<line x1="200" y1="150" x2="80" y2="150" stroke="blue" stroke-width="2" />
<text x="90" y="140" font-size="9" fill="blue">asymptote 180°</text>
</svg>

### Detailed Treatment: Breakaway Point Calculation with Higher-Order Denominators

For systems with more than two open-loop poles/zeros, the breakaway-point equation $dK/ds=0$ becomes a higher-order polynomial in $s$, and **not every root of this equation is a valid breakaway point** — an important refinement not fully addressed in the simpler previous example.

**Validity check**: a computed root of $dK/ds=0$ is a genuine breakaway/break-in point **only if it also lies on a real-axis segment established by Rule 2**, and additionally, the corresponding $K$ value (from the magnitude condition) must be **real and non-negative** ($K\geq0$, since gain is conventionally restricted to non-negative values in standard root locus).

**[Inference]** Complex or negative roots of $dK/ds=0$ are mathematically valid solutions to that equation but do **not** correspond to actual root locus features under the standard positive-gain convention — this is a frequently overlooked subtlety when working through breakaway-point calculations for systems more complex than the simple two-real-pole case, and each candidate root should be checked against both the real-axis-segment condition and the non-negative-gain condition before being accepted as a genuine breakaway point.

### Sketching Checklist (Practical Procedure Summary)

| Step | Action | Rule(s) used |
| --- | --- | --- |
| 1 | Plot all open-loop poles (×) and zeros (○) in the s-plane | — |
| 2 | Mark valid real-axis segments | Rule 2 |
| 3 | Compute and draw asymptotes (centroid + angles) | Rules 3–5 |
| 4 | Solve for and validate breakaway/break-in points | Rule 6 |
| 5 | Compute angle of departure/arrival at any complex poles/zeros | Rule 7 |
| 6 | Find imaginary-axis crossing (if any) via Routh-Hurwitz | Rule 8 |
| 7 | Connect all features into continuous, symmetric branches (locus is always symmetric about the real axis, since complex poles/zeros of a real-coefficient system always occur in conjugate pairs) | All above |
| 8 | Cross-check using pole-sum invariance | Rule 9 |

### The Symmetry Property

**Every root locus is symmetric about the real axis.** This follows directly from the fact that the characteristic polynomial has real coefficients (since it is built from a physical system's real-valued transfer function), meaning any complex root must have its conjugate also present as a root — a structural guarantee that significantly simplifies sketching, since only the upper half of the locus needs to be worked out in detail, with the lower half following automatically by mirror symmetry.

### Common Pitfalls

- **Applying Rule 2's odd-count real-axis test using total poles+zeros anywhere on the real axis, rather than strictly to the right of the test point**: the direction of counting (specifically to the right) is essential and a frequent source of sketching errors.
- **Accepting all algebraic roots of the breakaway equation without validity-checking against the real-axis-segment and non-negative-gain conditions**: as emphasized above, this is a common oversight specifically for higher-order systems where $dK/ds=0$ produces multiple roots.
- **Forgetting that complex poles/zeros do not contribute to the real-axis segment test (Rule 2)**: only real-axis poles and zeros are counted for that specific rule, since complex conjugate pairs contribute a net-zero effect on the real-axis angle condition by symmetry.
- **Miscalculating angle of departure/arrival by forgetting to include contributions from zeros** (with the opposite sign convention from pole contributions) when zeros are present in addition to poles — the general formula requires summing angle contributions from both poles and zeros correctly signed, not poles alone.

**Related Topics**

- Root locus method (introductory conceptual foundation for this detailed rule-set topic)
- Routh-Hurwitz stability criterion (used directly in Rule 8's imaginary-axis crossing determination)
- Damping ratio, natural frequency, and pole location (design specification overlay onto the sketched locus)
- Dominant pole approximation (relevant when a sketched locus has multiple branches of differing significance)
- Compensator design (lead/lag) — practical application reshaping the locus via added poles/zeros
- Effect of poles and zeros on transient response (physical consequence of the locus features sketched here)