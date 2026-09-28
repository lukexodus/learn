## Root Locus Method


### Purpose and Context

The root locus method is the standard graphical technique for visualizing how a closed-loop system's poles migrate through the s-plane as a single parameter — conventionally the open-loop gain $K$ — varies from zero to infinity. It directly connects the pole-location geometry established earlier (the $\zeta$/$\omega_n$/pole-position relationships) to a practical design procedure: rather than testing individual gain values one at a time via Routh-Hurwitz, root locus reveals the **entire family** of closed-loop pole trajectories at once, enabling direct selection of a gain that places poles at a desired location satisfying transient-response specifications.

### The Closed-Loop Characteristic Equation

For a standard unity-feedback closed-loop system with open-loop transfer function $KG(s)$ (gain $K$ times a fixed transfer function $G(s)$), the closed-loop characteristic equation is:

$$1+KG(s) = 0 \implies KG(s) = -1$$

Root locus plots, in the s-plane, **all values of $s$ that satisfy this equation for some $K\geq0$** — equivalently, the locus of all possible closed-loop pole locations as $K$ sweeps from $0$ to $\infty$.

### The Magnitude and Angle Conditions

Since $s$ is complex, $KG(s)=-1$ splits into two separate real conditions:

**Angle condition** (determines *which points* in the s-plane lie on the root locus, independent of the specific $K$ value):

$$\angle G(s) = 180°(2k+1), \quad k=0,\pm1,\pm2,\ldots$$

**Magnitude condition** (determines the specific $K$ value *at* a given point already known to satisfy the angle condition):

$$K = \frac{1}{|G(s)|}$$

**This separation is the entire practical foundation of the method**: a point $s$ is on the root locus if and only if it satisfies the angle condition alone (a purely geometric test, independent of $K$); once such a point is identified, the corresponding gain $K$ is found separately and directly via the magnitude condition.

### Standard Rules for Sketching Root Locus

Given $G(s) = \dfrac{\prod_i(s+z_i)}{\prod_j(s+p_j)}$ with $m$ zeros and $n$ poles, the following systematic rules (derived directly from the angle condition) govern the locus shape:

**Rule 1 — Number of branches**: equals $n$ (the number of open-loop poles) — each branch starts at one open-loop pole ($K=0$) and terminates at either an open-loop zero or infinity ($K\to\infty$).

**Rule 2 — Real-axis segments**: a point on the real axis is part of the root locus if and only if the total number of open-loop poles and zeros to its **right** is **odd** — a direct consequence of the angle condition applied along the real axis, where each real pole/zero to the right contributes exactly $180°$ to the angle sum.

**Rule 3 — Asymptotes** (for branches heading to infinity, when $n>m$): there are $n-m$ asymptotes, radiating from the **centroid**:

$$\sigma_A = \frac{\sum p_j - \sum z_i}{n-m}$$

at angles:

$$\theta_A = \frac{180°(2k+1)}{n-m}, \quad k=0,1,\ldots,n-m-1$$

**Rule 4 — Breakaway/break-in points**: points where two or more branches meet and then separate (breakaway, typically where two real-axis branches diverge into a complex pair) or merge (break-in), found by solving $\dfrac{dK}{ds}=0$ along the real-axis segments of the locus.

**Rule 5 — Imaginary-axis crossings**: found either graphically (where the locus visually crosses the imaginary axis) or algebraically via the Routh-Hurwitz array's all-zero-row case (previously established) — this crossing point marks the exact critical gain $K_{crit}$ beyond which the system becomes unstable.

### Diagram: Root Locus Construction Workflow

```mermaid
flowchart TD
    A[Identify open-loop poles and zeros of G of s] --> B[Rule 2: Mark real-axis segments where pole+zero count to the right is odd]
    A --> C[Rule 3: Compute asymptote centroid and angles if n greater than m]
    A --> D[Rule 4: Find breakaway/break-in points via dK/ds = 0]
    A --> E[Rule 5: Find imaginary-axis crossing via Routh-Hurwitz auxiliary polynomial]
    B --> F[Sketch complete locus connecting poles, zeros, asymptotes, breakaway points]
    C --> F
    D --> F
    E --> F
    F --> G[Select desired closed-loop pole location on locus]
    G --> H[Compute corresponding K via magnitude condition: K = 1 / |G at that point|]
```

### Worked Example: Second-Order System Root Locus

Consider $G(s) = \dfrac{1}{s(s+4)}$ (two open-loop poles at $s=0$ and $s=-4$, no zeros).

**Rule 1**: $n=2$ poles, $m=0$ zeros → 2 branches.

**Rule 2**: real-axis segment between $s=-4$ and $s=0$ (exactly one pole to the right at any point in this interval — odd count) is on the locus.

**Rule 3**: $n-m=2$ asymptotes; centroid $\sigma_A = \dfrac{(0+(-4))-0}{2}=-2$; angles $\theta_A = \dfrac{180°(2k+1)}{2} = 90°, 270°$ (i.e., straight up and down from $\sigma_A=-2$).

**Rule 4 — Breakaway point**: setting $K=-1/G(s) = -s(s+4) = -s^2-4s$, differentiate and set to zero:

$$\frac{dK}{ds} = -2s-4 = 0 \implies s=-2$$

This confirms the breakaway point at $s=-2$ (matching the asymptote centroid in this simple symmetric case) — the point where the two real-axis branches meet and split into a complex-conjugate pair heading vertically along the asymptotes.

**Resulting locus shape**: two branches start at $s=0$ and $s=-4$, move toward each other along the real axis, meet at the breakaway point $s=-2$, then split and travel vertically (along the $\sigma=-2$ line) to infinity as $K\to\infty$ — this is precisely the classic root locus shape for this two-real-pole system, directly explaining the transition from overdamped (real poles) to underdamped (complex poles) behavior as gain increases, previously discussed qualitatively in the damping-regime topics.

### Diagram: This Example's Root Locus (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 280">
<text x="80" y="20" font-size="14" font-family="sans-serif" font-weight="bold">Root Locus: G(s) = 1/[s(s+4)] (svg_diagram)</text>
<line x1="40" y1="140" x2="440" y2="140" stroke="black" stroke-width="1.5" />
<line x1="240" y1="40" x2="240" y2="260" stroke="black" stroke-width="1.5" />
<text x="445" y="145" font-size="11">Re</text>
<text x="245" y="45" font-size="11">Im</text>
<circle cx="240" cy="140" r="4" fill="red" />
<text x="230" y="160" font-size="10" fill="red">pole s=0</text>
<circle cx="160" cy="140" r="4" fill="red" />
<text x="130" y="160" font-size="10" fill="red">pole s=-4</text>
<line x1="160" y1="140" x2="200" y2="140" stroke="blue" stroke-width="2" />
<circle cx="200" cy="140" r="3" fill="green" />
<text x="180" y="125" font-size="9" fill="green">breakaway s=-2</text>
<line x1="200" y1="140" x2="200" y2="40" stroke="blue" stroke-width="2" />
<line x1="200" y1="140" x2="200" y2="260" stroke="blue" stroke-width="2" />
</svg>

### Connecting Root Locus to Transient Specifications

Recall from the pole-location topic that %OS-determining $\zeta$ corresponds to a radial line at angle $\theta=\cos^{-1}\zeta$ from the negative real axis, and settling-time-determining $\sigma=\zeta\omega_n$ corresponds to a vertical line. Root locus design directly exploits this: **overlay these constant-$\zeta$ and constant-$\sigma$ design boundary lines onto the root locus plot**, and select the specific gain $K$ that places the closed-loop pole at the **intersection** of the locus and the desired specification region — this is the standard, complete practical workflow connecting root locus (a graphical tool showing all *achievable* pole locations for a given plant) to a specific desired transient-response specification (previously established via the four standard metrics).

### Worked Example: Gain Selection to Meet a Specification

Continuing the $G(s)=1/[s(s+4)]$ example: suppose the specification requires $\zeta=0.5$ (for $\%OS\approx16\%$, from the standard formula).

**Step 1**: draw the radial line at $\theta=\cos^{-1}(0.5)=60°$ from the negative real axis, through the origin.

**Step 2**: find where this line intersects the vertical asymptote branch of the locus ($\sigma=-2$ line, established above): at $\sigma=-2$, the line at $60°$ from the negative real axis satisfies $\tan(60°)=\omega_d/2 \implies \omega_d = 2\sqrt3\approx3.46$.

**Step 3**: the target closed-loop pole is $s=-2\pm j3.46$; compute the required gain via the magnitude condition:

$$K = \frac{1}{|G(s)|}\bigg|_{s=-2+j3.46} = |s(s+4)|\bigg|_{s=-2+j3.46} = |(-2+j3.46)(2+j3.46)|$$



$$= |(-2)(2)+(-2)(j3.46)+(j3.46)(2)+(j3.46)(j3.46)| = |-4-j6.93+j6.93-12| = |-16| = 16$$

**Result**: $K=16$ places the closed-loop poles at exactly $s=-2\pm j3.46$, achieving the desired $\zeta=0.5$ specification — this is the complete, standard root-locus-based gain-selection design procedure.

### Effect of Adding Compensator Poles and Zeros

Since root locus depends entirely on the open-loop pole/zero configuration (Rules 1–5 above are all defined purely in terms of these), adding a compensator (e.g., the lead/lag compensators built from the PD/PI zero effects established earlier) directly **reshapes the entire locus** by introducing new open-loop poles/zeros — this is the fundamental mechanism by which compensator design achieves a desired closed-loop pole location that the *uncompensated* plant's root locus cannot reach for any value of $K$ alone.

**[Inference]** This connects directly to the earlier poles-and-zeros-on-transient-response topic: a compensator's added zero, by Rule 2 and Rule 3 above, can pull real-axis locus segments and asymptote angles toward more favorable regions of the s-plane, which is precisely the mechanism (rather than just "increasing gain") by which lead compensation achieves faster response or improved damping beyond what simple proportional gain adjustment on the uncompensated plant permits.

### Common Pitfalls

- **Confusing the angle condition (which points qualify) with the magnitude condition (what gain applies there)**: these are two separate steps — a point must first satisfy the angle condition to be on the locus at all, and only then does the magnitude condition yield the specific $K$ value.
- **Applying Rule 2 (real-axis segments) incorrectly**: the count must include poles and zeros strictly to the **right** of the test point, and the segment qualifies only when this count is **odd** — an easy off-by-one or direction error.
- **Forgetting that root locus assumes a single varying parameter (conventionally gain $K$)**: the standard rules as presented assume $K$ is the sole varying quantity; root locus with respect to a different varying parameter (e.g., a pole location itself) requires reformulating the characteristic equation accordingly, a specific extension technique beyond the basic gain-locus method described here.
- **Neglecting to verify the resulting design against the full closed-loop system**, including checking that other (non-dominant) closed-loop poles do not significantly violate the dominant pole approximation assumptions relied upon when translating the $\zeta$, $\omega_n$ specification onto the locus.

**Related Topics**

- Damping ratio, natural frequency, and pole location (source of the constant-$\zeta$, constant-$\sigma$ design lines overlaid on root locus)
- Routh-Hurwitz stability criterion (algebraic cross-check for the imaginary-axis crossing gain)
- Dominant pole approximation (validity check for reduced-order design via root locus)
- Compensator design (lead/lag) — direct application of reshaping the locus via added poles/zeros
- Rise time, settling time, overshoot, peak time (target specifications translated into locus design regions)
- Nyquist plots and criterion (alternative frequency-domain perspective on the same gain-driven stability transition)