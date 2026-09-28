## Static balancing of a single rotating mass

### Overview and Definition

Static balancing addresses the fundamental problem of an **unbalanced rotating mass** — a rotor, disk, or wheel whose center of mass does not coincide with its axis of rotation — producing a rotating centrifugal force that, refer to shaking force and shaking moment, is transmitted through the supporting bearings into the machine's frame and foundation as a once-per-revolution shaking disturbance. Static balancing is the simplest and most fundamental balancing problem in rotating machinery design: correcting this single-mass eccentricity so that the rotor's center of mass lies on (or acceptably close to) the axis of rotation.

### Physical Origin of the Unbalance Force

Any rotating mass element $m$ located at a radial distance $r$ (the **eccentricity**) from the axis of rotation, spinning at constant angular velocity $\omega$, experiences a centripetal acceleration directed toward the axis:

$$a = \omega^2 r$$

By D'Alembert's principle (refer to D'Alembert's principle and inertia forces), the corresponding inertia force — the reaction the rotating mass exerts outward on its supporting structure through the bearings — is the familiar **centrifugal force**:

$$F_{\text{unbalance}} = m\omega^2 r$$

This force rotates in direction along with the mass (always pointing radially outward from the axis, through the mass's instantaneous position), producing a **rotating** shaking force at the bearings, distinct in character from the reciprocating (back-and-forth, sinusoidally varying along one line) shaking force typical of slider-crank mechanisms — refer to the reciprocating mass discussion under shaking force and shaking moment for contrast.

### Static Unbalance Definition

**Static unbalance** specifically refers to the case where the rotor's center of mass is offset from the rotation axis by a distance $e$ (eccentricity), but the rotor's principal axis of inertia remains **parallel to** the rotation axis (no angular/tilt component to the imbalance) — distinguishing it from **dynamic unbalance**, where the principal inertia axis is tilted relative to the rotation axis (covered separately as a distinct balancing problem for rotors with axial mass distribution, typically requiring two-plane balancing rather than the single-plane correction sufficient for pure static unbalance).

**Unbalance quantity:** the standard engineering measure of static unbalance is the product of the unbalanced mass and its eccentricity:

$$U = m \cdot e$$

expressed in units such as g·mm or oz·in — this "unbalance" quantity, rather than the mass and eccentricity separately, is the standard specification and measurement quantity in balancing practice (including balancing machine calibration and industry balance quality grade standards), since the resulting centrifugal force at any given speed depends on this product directly:

$$F_{\text{unbalance}} = U \cdot \omega^2$$

### Static Balancing Correction Method

**Principle:** to eliminate static unbalance, a **correction mass** $m_c$ is added (or, equivalently, material is removed from the opposite side, reducing effective mass at that location) at a specific radius $r_c$, positioned diametrically opposite the original unbalance mass (180° around the rotor from the unbalance location), such that the correction mass's own centrifugal force exactly cancels the original unbalance force:

$$m_c \cdot r_c = m \cdot e = U$$

This single equation is the entire static balancing design relationship: **any combination** of correction mass and correction radius satisfying $m_c r_c = U$ will achieve balance — a smaller correction mass placed at a larger radius achieves the same balancing effect as a larger correction mass at a smaller radius, since it is the product (analogous to a first moment of mass) that matters, not the mass or radius individually. This flexibility is frequently exploited in practice, placing correction weights at the largest practical radius available on the rotor to minimize the actual added mass required.

**Single-plane correction sufficiency:** because static unbalance (by definition) involves no axial tilt component, the entire correction can be applied in a **single transverse plane** (any convenient plane along the rotor's axis, since the unbalance itself is effectively concentrated with no axial distribution complication) — this is the origin of the term "static" balancing: the rotor can, in principle, be balanced using a purely static test (e.g., placing the rotor on a pair of frictionless knife-edge ways and observing which way it rotates under gravity to settle with the heavy side down, without needing to spin the rotor at all), distinguishing it from dynamic balancing methods that require actual rotation to detect and correct.

### Static Balancing Test Methods

**Knife-edge (gravity) test:** the rotor is supported on two parallel, level, low-friction knife-edges (or an equivalent low-friction roller/ways arrangement) allowing free rotation about its own axis under gravity alone. If the rotor carries a static unbalance, gravity will rotate the heavy side to the bottom position; the unbalance location is identified directly from this settling position, and correction mass is added at the diametrically opposite (top, at rest) position, with the required magnitude determined either by trial-and-error (adding small trial weights until the rotor exhibits no preferential settling position, remaining at rest in any angular orientation) or calculated directly if the unbalance $U$ has been independently measured.

**Balancing machine methods:** for higher precision or production-scale balancing, dedicated balancing machines spin the rotor at a controlled speed and measure the resulting bearing vibration/force amplitude and phase (angular position) using sensors, computing the required correction mass and angular location directly from the measured signal — a method applicable to both static and dynamic unbalance, though for the specific static-unbalance case discussed here, a single-plane measurement suffices.

### Worked Example — Static Balancing Correction Calculation

A flywheel has an identified unbalance mass $m = 15\text{ g}$ located at radius $r = 180\text{ mm}$ from the rotation axis (determined from a knife-edge test showing the flywheel consistently settles with this location at the bottom).

**Step 1 — Compute the unbalance quantity:**

$$U = m \cdot r = (15\text{ g})(180\text{ mm}) = 2{,}700\text{ g·mm}$$

**Step 2 — Select a practical correction radius** — the flywheel's design allows correction weights to be added at a maximum practical radius of $r_c = 220\text{ mm}$ (slightly larger than the original unbalance radius, taking advantage of available rim space):

$$m_c = \frac{U}{r_c} = \frac{2{,}700}{220} \approx 12.3\text{ g}$$

**Step 3 — Placement:** the 12.3 g correction mass is added at radius 220 mm, at the angular position diametrically opposite (180° from) the original identified unbalance location.

**Verification via centrifugal force cancellation:** at any operating speed $\omega$, the two centrifugal forces (original unbalance and correction mass) are:

$$F_{\text{original}} = m\omega^2 r = (0.015)(\omega^2)(0.180) = 0.0027\,\omega^2\text{ N}$$



$$F_{\text{correction}} = m_c\omega^2 r_c = (0.0123)(\omega^2)(0.220) = 0.0027\,\omega^2\text{ N}$$

The two forces are equal in magnitude at every speed $\omega$ (confirming the balancing relationship $m_c r_c = mr$ holds independent of operating speed) and, being applied 180° apart, are opposite in direction at every instant of rotation, canceling to produce zero net shaking force from this source.

### Balance Quality Grades and Residual Unbalance

In practice, achieving perfect ($U=0$) balance is neither achievable nor necessary; industry standards (commonly referencing ISO 21940, the successor to the earlier ISO 1940 standard) define **balance quality grades** (e.g., G1, G2.5, G6.3, G16, G40, with lower numbers indicating tighter/higher-quality balance) specifying the maximum permissible **residual specific unbalance** (residual unbalance per unit rotor mass, related to the maximum allowable eccentricity of the rotor's mass center) appropriate for different classes of rotating machinery, ranging from very fine balance grades for precision grinding spindles to coarser grades acceptable for low-speed rigid rotors such as some flywheels and pulleys. [Unverified] Specific grade selection depends on the rotor's operating speed, the sensitivity of the surrounding machine/structure to vibration, and applicable industry or equipment-specific standards, so the appropriate grade for a given application should be selected from the current standard and the equipment manufacturer's specification rather than assumed generically.

### Comparison — Static vs. Dynamic Unbalance (Context for Distinguishing the Two Problems)

| Aspect | Static Unbalance (this topic) | Dynamic Unbalance |
| --- | --- | --- |
| Principal inertia axis relative to rotation axis | Parallel, offset | Tilted (angular misalignment) |
| Correction planes required | Single plane | Two planes (minimum) |
| Detectable via gravity/knife-edge test alone | Yes | No (requires actual rotation) |
| Typical rotor geometry prone to this unbalance type | Thin disk-like rotors (short axial length relative to diameter) | Long, axially-extended rotors (shafts, long rolls) |

### Illustration — Static Unbalance Correction

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Static Unbalance Correction (svg_diagram)</text>
<circle cx="320" cy="190" r="110" fill="#eceff1" stroke="#333" stroke-width="2" />
<circle cx="320" cy="190" r="4" fill="#333" />
<circle cx="410" cy="220" r="12" fill="#c0392b" />
<text x="440" y="225" font-size="11" fill="#c0392b">Unbalance mass m at radius r</text>
<line x1="320" y1="190" x2="410" y2="220" stroke="#c0392b" stroke-width="2" stroke-dasharray="3,2" />
<circle cx="230" cy="160" r="10" fill="#1a7a3c" />
<text x="140" y="150" font-size="11" fill="#1a7a3c">Correction mass mc at rc, 180° opposite</text>
<line x1="320" y1="190" x2="230" y2="160" stroke="#1a7a3c" stroke-width="2" stroke-dasharray="3,2" />
<line x1="410" y1="220" x2="440" y2="250" stroke="#c0392b" stroke-width="2" marker-end="url(#sbarr1)" />
<text x="445" y="265" font-size="10" fill="#c0392b">F = mω²r</text>
<line x1="230" y1="160" x2="200" y2="130" stroke="#1a7a3c" stroke-width="2" marker-end="url(#sbarr2)" />
<text x="150" y="120" font-size="10" fill="#1a7a3c">F_c = mc·ω²·rc (equal, opposite)</text>
</svg>

### Static Balancing Procedure Flow

```mermaid
flowchart TD
    A[Identify rotor as candidate for static-only balancing: thin disk, no axial tilt component] --> B[Perform knife-edge gravity test or balancing machine single-plane measurement]
    B --> C[Determine unbalance location angle and quantity U = m times e]
    C --> D[Select practical correction radius rc on rotor geometry]
    D --> E[Compute required correction mass mc = U / rc]
    E --> F[Add correction mass at rc, 180 degrees opposite original unbalance location]
    F --> G[Re-test: verify rotor exhibits no preferential settling position]
    G --> H{Residual unbalance within target balance quality grade?}
    H -->|No| I[Add trim correction mass, re-test]
    I --> G
    H -->|Yes| J[Balancing complete]
```

**Related Topics**

- Dynamic (two-plane) balancing of extended rotors
- Balance quality grades per ISO 21940 and application-specific selection
- Shaking force generation from rotating unbalance and its bearing/frame transmission
- Balancing machine measurement principles (amplitude and phase detection)
- Reciprocating mass balancing in slider-crank mechanisms (contrast with rotating unbalance)
- Flywheel design and energy storage considerations alongside balance requirements