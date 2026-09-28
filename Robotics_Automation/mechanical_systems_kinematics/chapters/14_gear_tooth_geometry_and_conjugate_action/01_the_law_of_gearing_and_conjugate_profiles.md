## The Law of Gearing and Conjugate Profiles


### Overview

The law of gearing is the fundamental geometric condition that gear tooth profiles must satisfy to transmit rotary motion at a constant angular velocity ratio between two meshing gears, regardless of the specific point of contact along the tooth profiles at any instant. Any pair of tooth profiles satisfying this condition are termed **conjugate profiles**, and the vast majority of gear tooth forms used in practice — most notably the involute profile — are specific conjugate profile solutions selected because they satisfy the law of gearing while also offering practical manufacturing and operational advantages.

**Key Points**

- The law of gearing states that, for constant angular velocity ratio, the common normal to the two tooth profiles at their point of contact must always pass through a fixed point on the line connecting the two gear centers — the **pitch point**
- Any two curves whose contact satisfies this condition throughout the mesh cycle are conjugate profiles; conjugate profiles are not unique to a single curve family, though the involute is by far the most widely used in practice
- The pitch point's fixed location on the line of centers directly determines the constant velocity ratio between the two gears, linking the law of gearing to the basic gear ratio relationship

### Statement of the Law of Gearing

Consider two gears rotating about fixed centers $O_1$ and $O_2$, with tooth profiles in contact at some point $P$. Let the common normal to the two tooth surfaces at $P$ be the line $n$-$n$. The **law of gearing** states:

> For the two gears to transmit motion at a constant angular velocity ratio, the common normal to the tooth profiles at every instantaneous point of contact must intersect the line of centers $O_1O_2$ at a single, fixed point.

This fixed point of intersection is called the **pitch point**, denoted $P_0$, and it does not move as the gears rotate, even though the actual point of physical tooth contact $P$ continuously moves along the tooth profiles during engagement.

### Derivation via Velocity Analysis

The law of gearing follows directly from the requirement that the velocity components of the two contacting tooth surfaces, measured along their common normal direction, must be equal (otherwise the surfaces would either separate or interpenetrate, both physically impossible for meshing rigid teeth in continuous contact).

Let $\mathbf{v}_1$ and $\mathbf{v}_2$ be the velocities of the contact point $P$ considered as fixed to gear 1 and gear 2 respectively. The condition for continuous contact without interpenetration is that the components of $\mathbf{v}_1$ and $\mathbf{v}_2$ along the common normal direction $\hat{n}$ must be equal:

$$\mathbf{v}_1 \cdot \hat{n} = \mathbf{v}_2 \cdot \hat{n}$$

Since $\mathbf{v}_1 = \boldsymbol{\omega}_1 \times \mathbf{r}_{O_1P}$ and $\mathbf{v}_2 = \boldsymbol{\omega}_2 \times \mathbf{r}_{O_2P}$ (with $\boldsymbol{\omega}_1$, $\boldsymbol{\omega}_2$ the angular velocities of the two gears and $\mathbf{r}_{O_1P}$, $\mathbf{r}_{O_2P}$ the position vectors from each center to the contact point), applying this equality and using the geometric relationship between the normal line's intersection with the line of centers leads directly to the requirement that this intersection point be fixed for the velocity ratio $\omega_1/\omega_2$ to remain constant.

### Relationship Between the Pitch Point and Velocity Ratio

The fixed pitch point $P_0$ divides the line of centers $O_1O_2$ into two segments, and the constant angular velocity ratio between the two gears is inversely proportional to the ratio of these segment lengths:

$$\frac{\omega_1}{\omega_2} = \frac{O_2 P_0}{O_1 P_0}$$

This relationship directly connects the law of gearing (a statement about tooth contact geometry) to the familiar gear ratio expression used throughout gear train analysis, since the pitch point's position along the line of centers is exactly what defines the two gears' pitch circle radii: $O_1 P_0 = r_1$ (pitch radius of gear 1) and $O_2 P_0 = r_2$ (pitch radius of gear 2), giving the standard result $\omega_1/\omega_2 = r_2/r_1$.

### Conjugate Action

Two tooth profiles that satisfy the law of gearing throughout their entire period of contact — meaning the common normal passes through the fixed pitch point at every instant of engagement, not merely at isolated points — are said to exhibit **conjugate action**, and the two profiles are called **conjugate profiles** (or a conjugate pair).

**Key implications of conjugate action**:

- Conjugate action guarantees a constant instantaneous velocity ratio throughout the entire meshing cycle of a single tooth pair, which is essential for smooth, vibration-free power transmission — any departure from conjugate action introduces velocity ratio fluctuation, analogous in effect (though different in origin) to the velocity fluctuation seen in a misaligned universal joint
- Conjugate action is a property of the *pair* of profiles together, not of either profile alone — a given tooth curve on gear 1 has a corresponding conjugate curve on gear 2 that is generally different in shape (except in special symmetric cases), determined by the law of gearing applied to that specific pairing

### The Involute as the Dominant Conjugate Profile Choice

While the law of gearing can in principle be satisfied by many different curve families (a fact sometimes demonstrated by generating a valid, if impractical, conjugate profile for an arbitrarily chosen mating curve), the **involute of a circle** has become overwhelmingly the standard tooth profile used in practical gear design, for several practical reasons that extend beyond merely satisfying the law of gearing:

- **Manufacturing convenience**: involute tooth profiles can be generated using relatively simple, standardized cutting tools (hobs, shaper cutters) with straight-sided cutting edges, since the involute's generating property relates directly to a straight line rolling on a circle
- **Center distance tolerance**: involute gears maintain conjugate action (constant velocity ratio) even if the actual center distance between the two gears deviates slightly from the theoretical design value — a practically important robustness property not shared by all conjugate profile families, since small manufacturing or assembly variations in center distance are common and would otherwise disrupt conjugate action
- **Interchangeability**: because involute tooth geometry is defined by a small set of standardized parameters (module or diametral pitch, pressure angle), involute gears of the same standard specification can mesh correctly with one another even if manufactured by different sources, supporting standardization and interchangeable parts across the gear industry

[Inference] The combination of manufacturing simplicity and center-distance tolerance is generally cited as the primary reason the involute profile displaced earlier historical tooth forms (such as the cycloidal tooth profile, still used in some specialized clock and instrument gearing) as the dominant standard in general industrial and mechanical gear design; this is an engineering and economic conclusion based on these practical advantages rather than involute profiles being the only mathematically valid conjugate solution, since cycloidal and other conjugate profile families remain mathematically valid (if less commonly used) alternatives.

### Law of Gearing Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340">
<text x="320" y="22" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Law of Gearing — Common Normal Through the Pitch Point (svg_diagram)</text>
<circle cx="180" cy="190" r="4" fill="black" />
<text x="180" y="215" text-anchor="middle" font-family="sans-serif" font-size="12">O1</text>
<circle cx="460" cy="190" r="4" fill="black" />
<text x="460" y="215" text-anchor="middle" font-family="sans-serif" font-size="12">O2</text>
<line x1="180" y1="190" x2="460" y2="190" stroke="black" stroke-width="1.5" />
<text x="320" y="205" text-anchor="middle" font-family="sans-serif" font-size="10">Line of centers</text>
<circle cx="320" cy="190" r="4" fill="black" />
<text x="320" y="175" text-anchor="middle" font-family="sans-serif" font-size="12">P0 (pitch point, fixed)</text>
<circle cx="180" cy="190" r="140" fill="none" stroke="black" stroke-width="1" stroke-dasharray="4,3" />
<circle cx="460" cy="190" r="140" fill="none" stroke="black" stroke-width="1" stroke-dasharray="4,3" />
<path d="M 280 130 C 300 145, 305 160, 310 175" fill="none" stroke="black" stroke-width="2.5" />
<path d="M 310 175 C 330 165, 345 150, 355 130" fill="none" stroke="black" stroke-width="2.5" />
<text x="270" y="120" font-family="sans-serif" font-size="11">Tooth profile, gear 1</text>
<text x="365" y="120" font-family="sans-serif" font-size="11">Tooth profile, gear 2</text>
<circle cx="310" cy="175" r="4" fill="none" stroke="black" stroke-width="2" />
<text x="310" y="160" text-anchor="middle" font-family="sans-serif" font-size="10">Contact point P</text>
<line x1="250" y1="230" x2="370" y2="120" stroke="black" stroke-width="1.5" stroke-dasharray="6,3" />
<text x="240" y="245" font-family="sans-serif" font-size="11">Common normal n-n (must pass through P0)</text>
</svg>

### Law of Gearing Logical Flow

```mermaid
flowchart TD
    A["Two gear teeth in contact at point P, rotating about fixed centers O1 and O2"] --> B["Require: no separation, no interpenetration at contact"]
    B --> C["Velocity components along common normal at P must be equal for both surfaces"]
    C --> D["This equality holds for constant omega1/omega2 only if common normal always passes through one fixed point on line O1-O2"]
    D --> E["That fixed point is defined as the pitch point P0"]
    E --> F["Angular velocity ratio omega1/omega2 = O2P0 / O1P0 (constant, since P0 is fixed)"]
    F --> G["Any tooth profile pair satisfying this at every instant of contact: conjugate profiles"]
    G --> H["Involute chosen in practice: satisfies law of gearing plus manufacturing and center-distance-tolerance advantages"]
```

### Practical Design Consequences

- **Basis for pitch circles and gear ratio**: the pitch point's fixed division of the line of centers directly establishes the pitch circle radii of both gears, which are the reference circles used throughout gear tooth sizing, module/diametral pitch specification, and gear train ratio calculations
- **Basis for evaluating non-conjugate (defective) tooth forms**: any manufacturing error, tooth profile modification, or non-standard tooth form that fails to satisfy the law of gearing at some point during mesh will produce a momentary deviation from the constant velocity ratio, manifesting as vibration, noise, or increased dynamic loading — the law of gearing therefore serves as the fundamental correctness criterion against which real tooth profiles (and manufacturing deviations from the ideal profile) are evaluated
- **Foundation for involute properties**: the specific geometric properties of the involute profile (constant pressure angle line of action, tolerance to center distance variation) discussed in subsequent gear geometry topics are direct consequences of the involute satisfying the law of gearing in a particularly convenient way, rather than independent, unrelated facts about the involute curve

### Related Topics

- Involute tooth profile geometry and generation
- Pressure angle and the line of action in gear meshing
- Base circle, pitch circle, and addendum/dedendum circles
- Cycloidal tooth profiles (alternative conjugate profile family)
- Gear train velocity ratio calculation
- Interference and undercutting in involute gear teeth