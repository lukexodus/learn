## Balancing of In-Line Multi-Cylinder Engines

### Overview

Balancing of in-line multi-cylinder engines extends the single-cylinder primary/secondary force analysis to a full engine with multiple cylinders arranged along a common crankshaft axis, each with its own crank angle and axial position. Because each cylinder's reciprocating mass generates its own primary and secondary inertia force along its (common, parallel) line of stroke, the engine-level unbalance is found by **superposing** these individual force and couple contributions across all cylinders, and the arrangement of crank angles and cylinder spacing is deliberately chosen to cancel as much of this net force/couple as possible without added counterweights.

### General Conditions for a Balanced In-Line Engine

**Key Points**

For an engine with $n$ cylinders, each with reciprocating mass $m_i$, crank radius $r_i$ (usually identical $r$ for all cylinders), crank angle $\theta_i$ (relative to a reference cylinder), and axial distance $l_i$ from a reference plane, four separate balance conditions are examined:

1. **Primary force balance**: $\sum m_i r_i \cos\theta_i = 0$ (resultant primary force zero)
2. **Primary couple balance**: $\sum m_i r_i l_i \cos\theta_i = 0$ (resultant primary couple zero)
3. **Secondary force balance**: $\sum m_i r_i \cos2\theta_i = 0$ (resultant secondary force zero, using the same $r/l$ scaling factor common to all cylinders if uniform)
4. **Secondary couple balance**: $\sum m_i r_i l_i \cos2\theta_i = 0$ (resultant secondary couple zero)

An engine that satisfies all four conditions is termed **completely balanced** for both primary and secondary effects; in practice, many practical engine layouts satisfy the primary force and couple conditions but leave a residual secondary force or couple, since secondary balance is harder to achieve simultaneously with primary balance for a given crank arrangement.

### The Role of Crank Phasing and Cylinder Spacing

**Key Points**

- **Crank phasing** (the angular offset between cylinders' cranks) determines whether individual primary force vectors $m_i r_i \angle\theta_i$ sum to zero when added as a vector polygon — this is identical in principle to the single-plane rotating-mass balance condition, but applied to the reciprocating (projected) force components.
- **Cylinder spacing** (axial distance $l_i$ between cylinders) determines the magnitude of any resulting couple, since a couple requires both a force and a lever arm; even if forces cancel perfectly (zero resultant force), a couple can still exist if the individual forces do not all act through the same axial plane.
- Symmetric crank arrangements (i.e., where the arrangement of cranks about the engine's central axial plane is a mirror image) tend to naturally cancel both force and couple simultaneously, because each force component has an equal and oppositely-lever-armed partner on the other side of the centerline.
- Secondary force analysis uses $\cos2\theta_i$ rather than $\cos\theta_i$, meaning that a crank phasing which balances the primary force does not automatically balance the secondary force (since doubling the angles changes the vector directions differently for each cylinder) — this is why secondary balance must be checked as a separate, independent condition.

### Common In-Line Engine Configurations

**Key Points**

- **Two-cylinder in-line engine** (cranks at $180°$): Primary forces are equal and opposite (cancel), but since the two cylinders are axially separated, a primary couple remains unless further countermeasures are used. Secondary forces (using $\cos2\theta$ with $\theta$ and $\theta+180°$ giving identical $\cos2\theta$ values) **add** rather than cancel, producing a significant secondary force — a well-known characteristic vibration signature of 180°-twin engines.
- **Three-cylinder in-line engine** (cranks at $120°$ intervals): Primary forces from three equally-spaced cranks sum to zero (symmetric vector polygon), and with symmetric axial spacing about the centre cylinder, the primary couple also vanishes. However, a residual secondary couple typically remains due to the asymmetric effect of doubling three unevenly... (in this case, evenly spaced, but doubled to $240°$ intervals, which is again evenly the same spacing, yet the specific phase relative to cylinder position still yields incomplete secondary couple cancellation in the general case) — the three-cylinder configuration is commonly cited as **primary-balanced but with residual secondary and other higher-order imbalance** requiring case-by-case verification.
- **Four-cylinder in-line engine** (typical automotive layout, cranks at $0°$–$180°$–$180°$–$0°$, i.e., outer pistons together, inner pistons together, outer and inner $180°$ apart): Primary forces and primary couple both cancel due to symmetry, but the classic **inline-four secondary vibration** — a well-documented and widely referenced characteristic of this configuration — arises because all four secondary force contributions add in phase (since $\cos2\theta$ evaluates identically for $0°$ and $180°$ cranks), producing a net secondary force at twice engine speed. This residual secondary force is the reason many inline-four engines employ **secondary balance shafts** rotating at twice crankshaft speed.
- **Six-cylinder in-line engine** (cranks typically at $0°$–$240°$–$120°$–$120°$–$240°$–$0°$ or equivalent symmetric arrangement): Widely regarded as achieving **complete primary and secondary force and couple balance** without added counterweights, due to the high degree of both angular and axial symmetry available with six evenly-phased, symmetrically-spaced cylinders — this is a major reason for the historical reputation of inline-six engines for smoothness.

### Worked Example: Four-Cylinder In-Line Engine Primary Check

**Example**

A four-cylinder in-line engine has cylinders 1, 2, 3, 4 spaced along the crankshaft with equal reciprocating mass $m$ and crank radius $r$ in each cylinder. Crank angles (standard automotive firing arrangement) are: $\theta_1 = 0°$, $\theta_2 = 180°$, $\theta_3 = 180°$, $\theta_4 = 0°$.

**Step 1 — Primary force check:**

$$\sum m_i r_i \cos\theta_i = mr(\cos0° + \cos180° + \cos180° + \cos0°) = mr(1 - 1 - 1 + 1) = 0$$

Primary force is balanced.

**Step 2 — Primary couple check** (taking axial positions symmetric about the engine centre, e.g., $l_1 = -1.5d$, $l_2 = -0.5d$, $l_3 = +0.5d$, $l_4 = +1.5d$ for cylinder spacing $d$):

$$\sum m_i r_i l_i \cos\theta_i = mr\left[(-1.5d)(1) + (-0.5d)(-1) + (0.5d)(-1) + (1.5d)(1)\right]$$



$$= mr\left[-1.5d + 0.5d - 0.5d + 1.5d\right]d = 0$$

Primary couple is balanced.

**Step 3 — Secondary force check** (using $\cos2\theta_i$):

$$\sum m_i r_i \left(\frac{r}{l}\right)\cos2\theta_i = mr\left(\frac{r}{l}\right)\left[\cos0° + \cos360° + \cos360° + \cos0°\right] = mr\left(\frac{r}{l}\right)(1+1+1+1)$$



$$= 4\,mr\left(\frac{r}{l}\right) \neq 0$$

**Output**

The classic inline-four crank arrangement fully balances both primary force and primary couple, but leaves a **net secondary force** equal to four times the single-cylinder secondary amplitude, confirming the well-known secondary vibration characteristic of this engine layout — the reason such engines often incorporate contra-rotating secondary balance shafts at $2\omega$ to cancel this residual term.

### Balancing Analysis Flow

```mermaid
flowchart TD
    A[Define cylinders: mass m_i, radius r_i, crank angle theta_i, axial position l_i] --> B[Compute primary force sum: sum m_i r_i cos theta_i]
    B --> C{Primary force zero?}
    C -->|No| D[Adjust crank phasing or add primary counterweights]
    C -->|Yes| E[Compute primary couple sum: sum m_i r_i l_i cos theta_i]
    E --> F{Primary couple zero?}
    F -->|No| G[Adjust cylinder spacing or crank arrangement]
    F -->|Yes| H[Compute secondary force sum: sum m_i r_i cos 2theta_i]
    H --> I{Secondary force zero?}
    I -->|No| J[Consider secondary balance shaft at 2x speed]
    I -->|Yes| K[Compute secondary couple sum: sum m_i r_i l_i cos 2theta_i]
    K --> L{Secondary couple zero?}
    L -->|No| M[Residual secondary couple accepted or countered separately]
    L -->|Yes| N[Engine completely balanced: primary and secondary, force and couple]
```

### Crank Arrangement Diagram: Inline-Four (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 260">
<text x="90" y="20" font-size="14" font-weight="bold">Inline-Four Crank Phasing (svg_diagram)</text>
<line x1="60" y1="130" x2="440" y2="130" stroke="#999" stroke-width="1" />

<circle cx="120" cy="130" r="35" fill="none" stroke="black" stroke-width="1.5" />
<line x1="120" y1="130" x2="120" y2="95" stroke="#1f77b4" stroke-width="3" />
<text x="100" y="180" font-size="10">Cyl 1: 0deg</text>

<circle cx="220" cy="130" r="35" fill="none" stroke="black" stroke-width="1.5" />
<line x1="220" y1="130" x2="220" y2="165" stroke="#ff7f0e" stroke-width="3" />
<text x="195" y="180" font-size="10">Cyl 2: 180deg</text>

<circle cx="320" cy="130" r="35" fill="none" stroke="black" stroke-width="1.5" />
<line x1="320" y1="130" x2="320" y2="165" stroke="#2ca02c" stroke-width="3" />
<text x="295" y="180" font-size="10">Cyl 3: 180deg</text>

<circle cx="420" cy="130" r="35" fill="none" stroke="black" stroke-width="1.5" />
<line x1="420" y1="130" x2="420" y2="95" stroke="#d62728" stroke-width="3" />
<text x="400" y="180" font-size="10">Cyl 4: 0deg</text>

<text x="130" y="220" font-size="10">Symmetric about engine centreline: primary force and couple cancel;</text>

<text x="130" y="235" font-size="10">secondary forces add in phase (residual secondary vibration).</text>

</svg>

### Practical Considerations

- **[Inference]** The specific residual imbalance of the three-cylinder configuration (noted above as needing case-by-case verification) depends on the exact firing order and axial spacing convention adopted, since multiple valid three-cylinder crank layouts exist; a definitive imbalance statement for a specific engine should be verified against that engine's actual crank and firing-order specification rather than assumed from the general odd-cylinder pattern alone.
- The inline-six engine's reputation for smoothness is a direct, well-documented consequence of its crank symmetry achieving all four balance conditions (primary force, primary couple, secondary force, secondary couple) without added counterweights, which is a comparatively rare property among common in-line configurations.
- Adding counterweights on the crankshaft can address a **primary couple**, but cannot address a **secondary force or couple** without a mechanism rotating at $2\omega$, since ordinary crank-mounted counterweights rotate at crankshaft speed $\omega$ only — this constraint is why secondary imbalance in engines like the inline-four is conventionally handled by dedicated secondary balance shafts rather than crankshaft counterweight redesign.
- Firing order (the sequence in which cylinders ignite) is a separate consideration from force/couple balance — driven primarily by even torque delivery and crankshaft torsional loading — and while related to crank phasing, it does not have to coincide with the balancing-optimal crank arrangement, so real engines often reflect a compromise between these two design objectives.

### Next Steps

- Primary and secondary unbalanced forces (foundational single-cylinder theory)
- Balancing of V-engines
- Partial balancing of locomotives (comparison case with rotating-only partial balancing)
- Secondary balance shaft design and contra-rotating mechanisms
- Torsional vibration and firing order considerations in multi-cylinder crankshafts