## Gear Tooth Nomenclature


### Overview

Gear tooth nomenclature defines the standardized set of terms, reference circles, and linear/angular measurements used to specify, manufacture, and inspect gear teeth. Every gear design and conjugate-action analysis depends on this shared vocabulary, since terms such as "pitch circle" or "pressure angle" carry precise geometric definitions rather than casual meaning.

### Primary Reference Circles

**Key Points**

- **Pitch circle:** The theoretical circle on which tooth thickness and space are nominally equal, and the circle used for center-distance and speed-ratio calculations. It is not a physical feature that can be measured directly on a finished gear; it is a computed reference.
- **Base circle:** The circle from which an involute tooth profile is mathematically generated. Present only in involute gearing; cycloidal gearing instead references two generating circles (see cycloidal tooth profile generation) rather than a single base circle.
- **Addendum circle (outside circle):** The circle bounding the tooth tips; defines the outer diameter of the gear blank.
- **Dedendum circle (root circle):** The circle bounding the tooth roots, at the base of the tooth spaces.
- **Clearance circle:** A circle marking the clearance between the tip of a mating tooth and the root of the mating space, used to verify that addendum and dedendum are compatible between meshing gears.

### Linear Tooth Dimensions

- **Addendum ($a$):** Radial distance from the pitch circle to the addendum circle.
- **Dedendum ($b$):** Radial distance from the pitch circle to the dedendum circle. Standard practice sets $b > a$ to provide working clearance.
- **Whole depth ($h_t$):** Total tooth depth, $h_t = a + b$.
- **Working depth ($h_k$):** Depth of tooth engagement between two mating gears, $h_k = a_1 + a_2$ (sum of the two addenda).
- **Clearance ($c$):** $c = b - a$, the radial gap between one gear's tooth tip and the mating gear's root circle at full mesh.
- **Tooth thickness ($t$):** Arc length (or chordal length, depending on measurement method) of one tooth measured along the pitch circle.
- **Tooth space:** Arc length of the gap between adjacent teeth, measured along the pitch circle.
- **Circular pitch ($p$):** Arc distance from a point on one tooth to the corresponding point on the adjacent tooth, measured along the pitch circle: $p = t + \text{space}$. Also expressed as $p = \dfrac{\pi D}{N}$, where $D$ is pitch diameter and $N$ is tooth count.
- **Backlash:** The clearance between mating tooth surfaces measured at the pitch circle, intentionally introduced to prevent binding from thermal expansion, deflection, and manufacturing tolerance stack-up.

### Size Descriptors

- **Module ($m$):** Metric size measure, $m = \dfrac{D}{N}$ (pitch diameter divided by tooth count), expressed in millimeters. Larger module means larger, coarser teeth.
- **Diametral pitch ($P_d$):** Imperial size measure, $P_d = \dfrac{N}{D}$ (tooth count divided by pitch diameter in inches). Larger diametral pitch means smaller, finer teeth — an inverse relationship to module.
- **Relationship between systems:** $m = \dfrac{25.4}{P_d}$ (module in mm, $P_d$ in teeth per inch).

### Angular and Profile Terms

- **Pressure angle ($\phi$):** The angle between the line of action (common normal to the tooth profiles at the contact point) and the common tangent to the pitch circles at the pitch point. Standard values are $20°$ (current industry default) and the legacy $14.5°$.
- **Line of action:** The straight line along which contact force is transmitted in involute gearing; tangent to both base circles.
- **Path of contact:** The locus traced by the point of contact between mating teeth as the gears rotate.
- **Arc of action:** The arc of the pitch circle traversed by a tooth from the start to the end of engagement.
- **Contact ratio ($m_c$):** The average number of tooth pairs in simultaneous contact, $m_c = \dfrac{\text{length of path of contact}}{\text{base pitch}}$. A contact ratio greater than 1 ensures continuous conjugate action as one pair of teeth disengages before the next fully engages.
- **Base pitch ($p_b$):** Circular pitch measured along the base circle, $p_b = p\cos\phi$.

### Fillet and Tip Features

- **Fillet radius:** The rounded blend at the tooth root that reduces stress concentration; not part of the theoretical involute or cycloidal curve, but a manufacturing and stress-relief feature.
- **Undercut:** A condition where the generating cutter removes material below the theoretical base circle on low-tooth-count pinions, weakening the tooth root and shortening the usable involute profile. [Inference] Undercutting risk is generally understood to increase as tooth count decreases below a threshold that depends on pressure angle and addendum, rather than following a single fixed tooth-count cutoff across all standards.
- **Top land:** The flat (or slightly rounded) surface at the tip of the tooth, between the two addendum-circle intersections.
- **Bottom land:** The surface at the root of the tooth space, between two adjacent fillets.

### Face and Flank Terminology

- **Tooth face:** The portion of the tooth profile surface lying above the pitch circle (between pitch circle and addendum circle).
- **Tooth flank:** The portion of the tooth profile surface lying below the pitch circle (between pitch circle and dedendum circle).
- **Face width:** The axial length of the tooth, measured parallel to the gear axis.

### Diagram: Radial Cross-Section Nomenclature

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420">
<text x="320" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Gear Tooth Nomenclature — Radial Section (svg_diagram)</text>

<circle cx="280" cy="240" r="170" fill="none" stroke="#333" stroke-width="1" stroke-dasharray="2,2" />
<text x="280" y="60" font-size="11" text-anchor="middle" font-family="sans-serif">Addendum circle</text>
<circle cx="280" cy="240" r="140" fill="none" stroke="#2266cc" stroke-width="1.5" />
<text x="280" y="90" font-size="11" text-anchor="middle" font-family="sans-serif" fill="#2266cc">Pitch circle</text>
<circle cx="280" cy="240" r="110" fill="none" stroke="#333" stroke-width="1" stroke-dasharray="4,3" />
<circle cx="280" cy="240" r="95" fill="none" stroke="#cc4422" stroke-width="1.5" />
<text x="280" y="150" font-size="11" text-anchor="middle" font-family="sans-serif" fill="#cc4422">Dedendum (root) circle</text>

<path d="M 250,100 L 260,70 L 300,70 L 310,100 L 300,145 L 260,145 Z" fill="#e8eef5" stroke="#111" stroke-width="1.5" />

<line x1="330" y1="70" x2="330" y2="100" stroke="#2266cc" stroke-width="1" />
<text x="345" y="88" font-size="11" font-family="sans-serif" fill="#2266cc">a (addendum)</text>

<line x1="330" y1="100" x2="330" y2="145" stroke="#cc4422" stroke-width="1" />
<text x="345" y="128" font-size="11" font-family="sans-serif" fill="#cc4422">b (dedendum)</text>

<circle cx="260" cy="140" r="3" fill="#111" />
<line x1="260" y1="140" x2="200" y2="180" stroke="#111" stroke-width="0.75" />
<text x="120" y="185" font-size="11" font-family="sans-serif">Fillet radius</text>


<text x="280" y="65" font-size="10" text-anchor="middle" font-family="sans-serif">Top land</text>

<text x="215" y="150" font-size="10" font-family="sans-serif">Bottom land</text>


<path d="M 260,100 A 140 140 0 0 1 320,105" fill="none" stroke="#118844" stroke-width="2" />
<text x="360" y="115" font-size="11" font-family="sans-serif" fill="#118844">Circular pitch (p) = tooth + space</text>

<line x1="380" y1="70" x2="380" y2="145" stroke="#555" stroke-width="1" />
<text x="395" y="110" font-size="11" font-family="sans-serif" fill="#555">Whole depth (h_t)</text>
</svg>

### Terminology Relationship Map

```mermaid
flowchart TD
    A[Pitch circle] --> B[Addendum a: pitch to tip]
    A --> C[Dedendum b: pitch to root]
    B --> D[Addendum circle]
    C --> E[Dedendum / root circle]
    B --> F[Whole depth ht = a + b]
    C --> F
    A --> G[Circular pitch p = tooth thickness + space]
    A --> H[Module m = D/N or Diametral pitch Pd = N/D]
    G --> I[Base pitch pb = p cos(pressure angle)]
    H --> I
    D --> J[Clearance c = b - a, checked against mating gear]
    E --> J
```

### Worked Example

Given: Module $m = 3\ \text{mm}$, tooth count $N = 40$, standard full-depth system with pressure angle $\phi = 20°$.

- Pitch diameter: $D = mN = 3 \times 40 = 120\ \text{mm}$
- Addendum: $a = m = 3\ \text{mm}$
- Dedendum: $b = 1.25m = 3.75\ \text{mm}$
- Whole depth: $h_t = a + b = 6.75\ \text{mm}$
- Clearance: $c = b - a = 0.75\ \text{mm}$
- Circular pitch: $p = \pi m = \pi \times 3 \approx 9.42\ \text{mm}$
- Outside diameter: $D_o = D + 2a = 120 + 6 = 126\ \text{mm}$
- Root diameter: $D_r = D - 2b = 120 - 7.5 = 112.5\ \text{mm}$

**Next Steps**

- Involute curve generation and the base-circle relationship $D_b = D\cos\phi$
- Standard tooth proportion systems (AGMA full-depth, stub-tooth systems)
- Contact ratio calculation from center distance and pressure angle
- Backlash allowance methods and their effect on tooth thickness specification
- Gear tolerancing and inspection (over-pins measurement, span measurement)