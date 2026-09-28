## Contact Ratio Calculations

### Overview

Contact ratio quantifies the average number of tooth pairs simultaneously in mesh as a gear pair rotates, and it is the primary numerical criterion for verifying continuous conjugate action in involute gearing. Contact ratio is derived from the length of the path of contact (the segment of the line of action over which teeth are engaged) divided by the base pitch. A companion concept, contact ratio, is related to but distinct from the path of contact and arc of contact themselves, which describe the geometric locus of engagement; contact ratio converts that locus into a dimensionless load-sharing metric.

### Governing Formula

$$m_c = \frac{Z}{p_b}$$

where $Z$ is the total length of the path of contact and $p_b$ is the base pitch, $p_b = \pi m \cos\phi$ (module $m$, pressure angle $\phi$), or equivalently $p_b = \dfrac{\pi D_b}{N}$ using base circle diameter $D_b$.

**Key Points**

- $m_c = 1$ means exactly one tooth pair is in contact at any instant, with contact transferring instantaneously from one pair to the next — a theoretical minimum with zero margin for manufacturing error or deflection.
- $m_c > 1$ (non-integer) means that for part of the mesh cycle two tooth pairs share load, and for the remainder only one pair carries it; the fractional part indicates the proportion of the cycle with two pairs engaged.
- $m_c$ is dimensionless and depends only on tooth geometry (addendum, base circle radii, center distance, pressure angle) — not on module scale directly, since module cancels between numerator and denominator when expressed in normalized (dimensionless) form.

### Expanded Formula from Addendum Circle Radii

Combining the path-of-contact geometry with the base pitch definition, contact ratio for an external spur gear pair is commonly expressed as:

$$m_c = \frac{\sqrt{R_{a1}^2 - r_{b1}^2} + \sqrt{R_{a2}^2 - r_{b2}^2} - C\sin\phi}{\pi m \cos\phi}$$

where:

- $R_{a1}, R_{a2}$ = addendum circle radii of pinion and gear
- $r_{b1}, r_{b2}$ = base circle radii of pinion and gear ($r_b = R\cos\phi$)
- $C$ = center distance, $C = R_1 + R_2$
- $\phi$ = pressure angle
- $m$ = module

This form directly sums the two addendum-circle-to-base-circle chord lengths and subtracts the fixed center-distance projection term $C\sin\phi$, giving the total path of contact length in the numerator.

### Step-by-Step Calculation Procedure

1. Compute pitch radii $R_1 = \dfrac{mN_1}{2}$, $R_2 = \dfrac{mN_2}{2}$ from module and tooth counts.
2. Compute base radii $r_{b1} = R_1\cos\phi$, $r_{b2} = R_2\cos\phi$.
3. Compute addendum circle radii $R_{a1} = R_1 + a_1$, $R_{a2} = R_2 + a_2$ (typically $a_1 = a_2 = m$ for standard full-depth teeth).
4. Compute center distance $C = R_1 + R_2$.
5. Compute the two chord terms $\sqrt{R_{a1}^2 - r_{b1}^2}$ and $\sqrt{R_{a2}^2 - r_{b2}^2}$.
6. Sum the chord terms and subtract $C\sin\phi$ to obtain total path of contact length $Z$.
7. Compute base pitch $p_b = \pi m \cos\phi$.
8. Divide: $m_c = Z / p_b$.
9. Compare against the design minimum (commonly $m_c \geq 1.2$–$1.4$ for general power transmission; higher for precision or high-speed applications).

### Worked Example

Given: Pinion $N_1 = 20$ teeth, gear $N_2 = 40$ teeth, module $m = 4\ \text{mm}$, pressure angle $\phi = 20°$, standard full-depth addendum $a = m = 4\ \text{mm}$.

- $R_1 = \dfrac{4 \times 20}{2} = 40\ \text{mm}$; $R_2 = \dfrac{4\times40}{2} = 80\ \text{mm}$
- $r_{b1} = 40\cos(20°) \approx 40 \times 0.9397 = 37.59\ \text{mm}$
- $r_{b2} = 80\cos(20°) \approx 80 \times 0.9397 = 75.18\ \text{mm}$
- $R_{a1} = 40 + 4 = 44\ \text{mm}$; $R_{a2} = 80 + 4 = 84\ \text{mm}$
- $C = 40 + 80 = 120\ \text{mm}$
- $C\sin\phi = 120 \times \sin(20°) \approx 120 \times 0.3420 = 41.04\ \text{mm}$

Chord terms:

$$\sqrt{44^2 - 37.59^2} = \sqrt{1936 - 1413.0} = \sqrt{523.0} \approx 22.87\ \text{mm}$$



$$\sqrt{84^2 - 75.18^2} = \sqrt{7056 - 5652.0} = \sqrt{1404.0} \approx 37.47\ \text{mm}$$

Total path of contact:

$$Z = 22.87 + 37.47 - 41.04 = 19.30\ \text{mm}$$

Base pitch:

$$p_b = \pi \times 4 \times \cos(20°) \approx 12.566 \times 0.9397 \approx 11.81\ \text{mm}$$

Contact ratio:

$$m_c = \frac{19.30}{11.81} \approx 1.63$$

**Output:** $m_c \approx 1.63$, meaning that for approximately 63% of the meshing cycle, two tooth pairs are simultaneously in contact, and for the remaining 37%, only one pair carries the load. This value exceeds the typical minimum design threshold of $1.2$, indicating acceptable continuity of conjugate action for this gear pair. [Inference] Whether $1.63$ is fully adequate for a given application also depends on load, speed, and required smoothness criteria beyond the geometric contact ratio alone, since contact ratio addresses kinematic continuity rather than stress or dynamic load-sharing directly.

### Effect of Design Parameters on Contact Ratio

**Key Points**

- **Increasing pressure angle** ($\phi$) generally decreases contact ratio, because both the base pitch grows (via $\cos\phi$ in the denominator lessening less quickly than expected) and the path of contact geometry shortens; standard $20°$ systems have measurably lower contact ratios than legacy $14.5°$ systems for equivalent tooth proportions.
- **Increasing addendum** increases contact ratio, since it lengthens both chord terms in the numerator, extending the path of contact. This is the basis for long-addendum or high-contact-ratio (HCR) gear designs.
- **Increasing tooth count** (for fixed module) increases contact ratio, since larger pitch and base radii lengthen the chord terms relative to base pitch growth.
- **Center distance increase beyond nominal** (e.g., due to assembly tolerance) decreases contact ratio, since $C\sin\phi$ grows while the chord terms are fixed by the addendum circles — this is a key reason contact ratio is sensitive to mounting precision. [Inference] The magnitude of this sensitivity depends on the specific pressure angle and tooth proportions in use, so it should be checked numerically for a given design rather than assumed.

### Contact Ratio Calculation Flow

```mermaid
flowchart TD
    A[Input: N1, N2, module m, pressure angle phi, addenda a1, a2] --> B[Compute pitch radii R1, R2]
    B --> C[Compute base radii rb1 = R1 cos(phi), rb2 = R2 cos(phi)]
    B --> D[Compute addendum radii Ra1 = R1+a1, Ra2 = R2+a2]
    B --> E[Compute center distance C = R1 + R2]
    C --> F[Chord term 1: sqrt(Ra1^2 - rb1^2)]
    D --> F
    C --> G[Chord term 2: sqrt(Ra2^2 - rb2^2)]
    D --> G
    E --> H[Center distance term: C sin(phi)]
    F --> I[Path of contact Z = chord1 + chord2 - C sin(phi)]
    G --> I
    H --> I
    I --> J[Base pitch pb = pi m cos(phi)]
    J --> K[Contact ratio mc = Z / pb]
    K --> L{mc greater than or equal to design minimum?}
    L -->|Yes| M[Design acceptable for continuous conjugate action]
    L -->|No| N[Increase addendum, tooth count, or reduce pressure angle]
```

### Diagram: Two-Pair vs. Single-Pair Contact Zones

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 260">
<text x="340" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Contact Ratio: Single- and Double-Pair Zones (svg_diagram)</text>
<line x1="60" y1="150" x2="620" y2="150" stroke="#333" stroke-width="2" />
<text x="60" y="175" font-size="10" font-family="sans-serif">Start of path (approach begins)</text>
<text x="560" y="175" font-size="10" font-family="sans-serif">End of path (recess ends)</text>

<line x1="60" y1="140" x2="60" y2="160" stroke="#333" stroke-width="1.5" />
<line x1="200" y1="140" x2="200" y2="160" stroke="#333" stroke-width="1.5" />
<line x1="340" y1="140" x2="340" y2="160" stroke="#333" stroke-width="1.5" />
<line x1="480" y1="140" x2="480" y2="160" stroke="#333" stroke-width="1.5" />
<line x1="620" y1="140" x2="620" y2="160" stroke="#333" stroke-width="1.5" />
<text x="130" y="135" font-size="9" text-anchor="middle" font-family="sans-serif">base pitch pb</text>

<rect x="60" y="190" width="140" height="20" fill="#cc4422" opacity="0.5" />
<text x="130" y="205" font-size="9" text-anchor="middle" font-family="sans-serif" fill="#fff">2 pairs</text>
<rect x="200" y="190" width="140" height="20" fill="#2266cc" opacity="0.5" />
<text x="270" y="205" font-size="9" text-anchor="middle" font-family="sans-serif" fill="#fff">1 pair</text>
<rect x="340" y="190" width="140" height="20" fill="#cc4422" opacity="0.5" />
<text x="410" y="205" font-size="9" text-anchor="middle" font-family="sans-serif" fill="#fff">2 pairs</text>
<rect x="480" y="190" width="140" height="20" fill="#2266cc" opacity="0.5" />
<text x="550" y="205" font-size="9" text-anchor="middle" font-family="sans-serif" fill="#fff">1 pair</text>

<text x="340" y="240" font-size="11" text-anchor="middle" font-family="sans-serif">Total path of contact spans mc x base pitch (here mc ≈ 1.6)</text>

</svg>

**Conclusion**

Contact ratio calculation converts the geometric path of contact into a single dimensionless figure of merit for meshing continuity, and its sensitivity to pressure angle, addendum, tooth count, and center distance makes it a primary lever — alongside profile shift and high-contact-ratio tooth forms — for designers seeking smoother, quieter, or more fault-tolerant gear meshes.

**Next Steps**

- High-contact-ratio (HCR) gear tooth design and long-addendum systems
- Profile shift (addendum modification) and its effect on contact ratio
- Total contact ratio in helical gears (transverse + overlap/face contact ratio)
- Effect of center-distance tolerance stack-up on contact ratio in production
- Load-sharing and single-tooth bending stress at minimum single-pair contact