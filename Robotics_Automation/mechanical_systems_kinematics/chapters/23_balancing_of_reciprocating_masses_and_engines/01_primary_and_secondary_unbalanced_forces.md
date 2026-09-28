## Primary and Secondary Unbalanced Forces

### Overview

Primary and secondary unbalanced forces arise from the non-uniform acceleration of the reciprocating mass (piston, crosshead, and connected parts) in a slider-crank mechanism. Unlike a purely rotating mass, whose centrifugal force has constant magnitude and simply rotates in direction, a reciprocating mass moves back and forth along a straight line with an acceleration that varies non-sinusoidally with crank angle. This complex motion is mathematically decomposed into harmonic components, of which the **primary** (first harmonic) and **secondary** (second harmonic) are the dominant unbalanced force terms requiring separate treatment.

### Kinematic Basis: Reciprocating Mass Acceleration

For a slider-crank mechanism with crank radius $r$, connecting rod length $l$, crank angle $\theta$ (measured from inner dead centre), and angular velocity $\omega$, the exact displacement of the reciprocating mass is:

$$x = r(1 - \cos\theta) + l\left(1 - \sqrt{1 - \frac{r^2}{l^2}\sin^2\theta}\right)$$

Using the binomial approximation for $\dfrac{r}{l}\sin\theta$ (valid since $r/l$ is small in practical engines), the acceleration is approximated as:

$$a \approx \omega^2 r\left(\cos\theta + \frac{r}{l}\cos2\theta\right)$$

This is the standard **approximate acceleration formula**, and it is the basis for separating the reciprocating inertia force into two distinct harmonic terms.

### Definition of Primary and Secondary Forces

**Key Points**

The inertia force of the reciprocating mass $m$ is $F = ma$, giving:

$$F = m\omega^2 r\cos\theta + m\omega^2 r\left(\frac{r}{l}\right)\cos2\theta$$

- **Primary unbalanced force**: $F_P = m\omega^2 r\cos\theta$ — varies at the same frequency as the crankshaft rotation (once per revolution), identical in form to the force from an equivalent rotating mass $m$ at radius $r$.
- **Secondary unbalanced force**: $F_S = m\omega^2 r\left(\dfrac{r}{l}\right)\cos2\theta$ — varies at **twice** the crankshaft rotational frequency, with magnitude scaled down by the ratio $r/l$ compared to the primary force.
- Since $r/l$ is typically small (commonly in the range of 0.2–0.3 for many engine designs), the secondary force is smaller in magnitude than the primary force but cannot be neglected, particularly at high speeds since inertia force scales with $\omega^2$.

### Physical Interpretation via Equivalent Rotating Masses

**Key Points**

- The **primary force** $F_P = m\omega^2 r\cos\theta$ is exactly the force that would be produced by an imaginary mass $m$ rotating at radius $r$ with the crank, but with its motion **projected onto the line of stroke** — equivalently modeled as two equal masses of $m/2$ rotating in opposite directions at radius $r$ and angular velocity $\omega$, whose components perpendicular to the stroke cancel while their components along the stroke add to reproduce $F_P$.
- The **secondary force** $F_S$ can similarly be modeled as two equal masses of $\left(\dfrac{m}{2}\right)\left(\dfrac{r}{l}\right)$ rotating in opposite directions at radius $r$, but at angular velocity $2\omega$ (twice crank speed) — again with only the stroke-line components surviving after superposition.
- This equivalent-rotating-mass representation is the conceptual basis for **partial primary balancing** and **partial secondary balancing** techniques, since a portion of the rotating-mass model can be cancelled using conventional rotating counterweights, while the remaining portion, along with any perpendicular ("hammer blow") components, remains as residual unbalance.

### Direction and Effect on the Engine Frame

**Key Points**

- Both primary and secondary forces act **along the line of stroke** (the direction of piston travel) since they derive from the linear reciprocating acceleration; they do not act perpendicular to the stroke.
- Only a portion of the primary force can typically be balanced using rotating counterweights without introducing an unwanted perpendicular ("hammer blow") component, which is why primary balancing is always a partial, compromise solution in single-cylinder engines — this trade-off is addressed in the "partial balancing" family of techniques.
- The secondary force, being smaller in magnitude but oscillating at twice the frequency, is significant at high engine speeds because inertia effects scale with $\omega^2$; secondary forces are typically addressed using a **secondary balancer** (contra-rotating shafts running at $2\omega$) rather than simple crankshaft counterweights, since ordinary counterweights rotate at crank speed $\omega$, not $2\omega$.
- In multi-cylinder engines, the arrangement of cranks (firing order and phase spacing) can cause primary and/or secondary forces from individual cylinders to cancel each other at the engine level even without any added counterweight — this is a central design consideration in in-line and V-engine layouts.

### Worked Example

**Example**

A single-cylinder engine has a reciprocating mass $m = 4$ kg, crank radius $r = 0.1$ m, connecting rod length $l = 0.4$ m, and runs at $N = 1800$ rpm.

**Step 1 — Angular velocity:**

$$\omega = \frac{2\pi N}{60} = \frac{2\pi \times 1800}{60} \approx 188.5 \text{ rad/s}$$

**Step 2 — Obliquity ratio:**

$$n = \frac{l}{r} = \frac{0.4}{0.1} = 4, \qquad \frac{r}{l} = 0.25$$

**Step 3 — Primary force amplitude** (maximum value, at $\theta = 0°$ or $180°$):

$$F_{P,\max} = m\omega^2 r = 4 \times (188.5)^2 \times 0.1 \approx 14{,}206 \text{ N}$$

**Step 4 — Secondary force amplitude** (maximum value, at $\theta = 0°, 90°, 180°, 270°$ giving $\cos2\theta = \pm1$):

$$F_{S,\max} = m\omega^2 r \left(\frac{r}{l}\right) = 14{,}206 \times 0.25 \approx 3{,}552 \text{ N}$$

**Output**

At this speed, the primary inertia force reaches a maximum of approximately 14.2 kN, while the secondary inertia force reaches approximately 3.55 kN — about 25% of the primary force, consistent with the $r/l$ scaling ratio. Note that the secondary force completes two full cycles for every one revolution of the crank, so its peaks occur at both dead centres and at both mid-stroke positions.

### Force Variation Over One Revolution

```mermaid
flowchart TD
    A[Crank angle theta from 0 to 360 degrees] --> B[Primary force = m omega^2 r cos theta]
    A --> C[Secondary force = m omega^2 r times r/l times cos 2theta]
    B --> D[Primary force: one full cycle per revolution, max at theta = 0 and 180]
    C --> E[Secondary force: two full cycles per revolution, max at theta = 0, 90, 180, 270]
    D --> F[Total reciprocating inertia force = Primary + Secondary superposed]
    E --> F
```

### Force vs. Crank Angle Illustration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 300">
<text x="90" y="20" font-size="14" font-weight="bold">Primary vs Secondary Force (svg_diagram)</text>
<line x1="40" y1="150" x2="470" y2="150" stroke="#999" stroke-width="1" />
<text x="475" y="155" font-size="10">theta</text>
<line x1="40" y1="40" x2="40" y2="260" stroke="#999" stroke-width="1" />
<text x="10" y="45" font-size="10">Force</text>


<path d="M 40,50 C 111,50 111,250 182,250 S 253,50 253,50 S 324,250 396,250 S 467,50 467,50" fill="none" stroke="`#1f77b4`" stroke-width="2.5" />

<text x="380" y="65" font-size="10" fill="`#1f77b4`">Primary (1x)</text>



<path d="M 40,125 C 76,125 76,175 111,175 S 147,125 182,125 S 218,175 253,175 S 289,125 324,125 S 360,175 396,175 S 431,125 467,125" fill="none" stroke="`#ff7f0e`" stroke-width="2.5" />

<text x="380" y="115" font-size="10" fill="`#ff7f0e`">Secondary (2x)</text>

<text x="35" y="275" font-size="9">0</text>

<text x="180" y="275" font-size="9">180</text>

<text x="450" y="275" font-size="9">360 deg</text>

</svg>

### Practical Considerations

- **[Inference]** In real engines, higher-order harmonic terms (third, fourth, etc.) also exist in the exact acceleration expression beyond the approximate two-term expansion, but these are conventionally neglected in standard balancing analysis because their amplitudes fall off rapidly and their practical contribution to bearing loads and vibration is small compared to the primary and secondary terms.
- The relative significance of secondary force increases with a smaller $l/r$ ratio (shorter connecting rod relative to crank throw), which is why engines with short connecting rods (small $n = l/r$) place greater emphasis on secondary balancing.
- Multi-cylinder engine layouts are frequently chosen specifically to achieve natural primary and/or secondary force (and couple) cancellation through symmetric crank arrangement, reducing or eliminating the need for added counterweight mass — this is a major factor in the historical preference for specific cylinder counts and V-angles in engine design.
- Secondary balancing devices (such as contra-rotating balance shafts running at twice crankshaft speed) add mechanical complexity and parasitic power loss, so they are typically justified only when secondary vibration would otherwise be objectionable for the given application (e.g., passenger vehicle refinement standards) rather than being universally applied.

### Next Steps

- Partial balancing of reciprocating masses (compromise treatment of the primary force)
- Balancing of multi-cylinder in-line engines (harmonic cancellation via crank phasing)
- Balancing of V-engines
- Secondary balancer mechanisms and contra-rotating shaft design
- Hammer blow and swaying couple in locomotive balancing