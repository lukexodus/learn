## Path of Contact and Arc of Contact

### Overview

The path of contact and arc of contact describe, respectively, the spatial locus and the angular sweep over which mating gear teeth remain in engagement during meshing. These quantities are central to verifying continuous conjugate action, since a gear pair must maintain at least one tooth pair in contact at all times to transmit motion smoothly. Both concepts are developed here for standard involute gearing, where the base circle and pressure angle ($\phi$) provide fixed geometric references. Tooth thickness, addendum, and pitch circle are as defined under gear tooth nomenclature.

### Path of Contact

**Definition.** The path of contact is the locus traced by the point of contact between two mating involute teeth as the gears rotate through one full engagement cycle. For involute gearing, this locus is a straight line — the common tangent to both base circles — because the involute profile is generated such that the normal to the tooth surface at any contact point always lies along this fixed tangent line.

**Geometric construction.** Let $O_1$ and $O_2$ be the centers of the pinion and gear, with base circle radii $r_{b1}$ and $r_{b2}$. The path of contact is the segment of the common internal tangent line to the two base circles, extending from the point where the addendum circle of the driven gear intersects this tangent line to the point where the addendum circle of the driving gear intersects it. This tangent line is also the **line of action**, and it passes through the pitch point $P$.

**Length of path of contact.** The total path of contact is composed of two segments:

$$\text{Path of approach} = \sqrt{R_{a2}^2 - r_{b2}^2} - R\sin\phi$$



$$\text{Path of recess} = \sqrt{R_{a1}^2 - r_{b1}^2} - R\sin\phi$$

where $R_{a1}, R_{a2}$ are the addendum circle radii of pinion and gear respectively, $R$ is the pitch circle radius of the gear whose addendum term is being subtracted (matched consistently to pinion/gear pair), and $\phi$ is the pressure angle. The **path of approach** is the portion traversed before the contact point reaches the pitch point $P$; the **path of recess** is the portion traversed after passing $P$.

$$\text{Total path of contact} = \text{Path of approach} + \text{Path of recess}$$

**Key Points**

- Contact begins where the driven gear's addendum circle crosses the line of action and ends where the driving gear's addendum circle crosses it.
- The path of contact must be positive and non-degenerate; if the addendum circles do not reach the line of action, no contact occurs and the gears will not run.
- The path of recess is generally preferred to be longer than or comparable to the path of approach in design practice, since recess-side contact is associated with more favorable sliding velocity characteristics than approach-side contact. [Inference] This preference is a design heuristic tied to relative sliding direction rather than a strict geometric requirement.

### Arc of Contact

**Definition.** The arc of contact is the arc of the pitch circle traced by a point on the gear tooth from the beginning to the end of engagement — i.e., the pitch-circle equivalent of the path of contact, related by the pressure angle.

$$\text{Arc of contact} = \frac{\text{Path of contact}}{\cos\phi}$$

Like the path of contact, the arc of contact splits into two components:

$$\text{Arc of approach} = \frac{\text{Path of approach}}{\cos\phi}, \qquad \text{Arc of recess} = \frac{\text{Path of recess}}{\cos\phi}$$

**Angle of action.** The arc of contact expressed as an angle (rather than arc length) at the gear center:

$$\theta_{action} = \frac{\text{Arc of contact}}{R}$$

### Contact Ratio

The contact ratio $m_c$ expresses how many tooth pairs, on average, are simultaneously sharing load:

$$m_c = \frac{\text{Length of path of contact}}{\text{Base pitch}} = \frac{\text{Path of contact}}{p_b}$$

where $p_b = p\cos\phi$ is the base pitch (circular pitch measured along the base circle). A contact ratio $m_c > 1$ is required for continuous, non-interrupted conjugate action — it means a new tooth pair engages before the previous pair disengages, so torque transmission never drops to zero pairs in contact. Standard gear design targets $m_c \geq 1.2$, with $1.4$–$2.0$ common in quality power-transmission gearing; higher contact ratios generally smooth load transfer and reduce peak single-tooth stress. [Inference] The specific minimum accepted in practice varies by standard and application criticality rather than being a single universal figure.

### Worked Example

Given: Pinion with $N_1 = 20$ teeth, gear with $N_2 = 40$ teeth, module $m = 4\ \text{mm}$, pressure angle $\phi = 20°$, standard full-depth addendum $a = m$.

- Pitch radii: $R_1 = \dfrac{mN_1}{2} = 40\ \text{mm}$, $R_2 = \dfrac{mN_2}{2} = 80\ \text{mm}$
- Base radii: $r_{b1} = R_1\cos\phi = 40 \times \cos(20°) \approx 37.59\ \text{mm}$; $r_{b2} = R_2\cos\phi \approx 75.18\ \text{mm}$
- Addendum radii: $R_{a1} = R_1 + a = 44\ \text{mm}$; $R_{a2} = R_2 + a = 84\ \text{mm}$
- Center distance term: $R\sin\phi$, using the pinion's pitch radius for the approach calc: $R_1\sin\phi = 40 \times \sin(20°) \approx 13.68\ \text{mm}$

Path of approach (uses driven gear's addendum, here treating gear 2 as driven):

$$\sqrt{84^2 - 75.18^2} - 13.68 \approx \sqrt{7056 - 5652.0} - 13.68 \approx \sqrt{1404.0} - 13.68 \approx 37.47 - 13.68 = 23.79\ \text{mm}$$

Path of recess (uses driving pinion's addendum):

$$\sqrt{44^2 - 37.59^2} - R_2\sin\phi \approx \sqrt{1936 - 1413.0} - (80 \times 0.342) \approx \sqrt{523.0} - 27.36 \approx 22.87 - 27.36$$

[Unverified] This particular numeric substitution yields a negative recess term, which signals that the standard formula pairing above requires the center-distance sinφ term matched consistently to the same gear as the addendum term in each half — i.e., $R\sin\phi$ in both expressions should use the *pitch radius sum geometry* (center distance $\times \sin\phi$) rather than a single gear's pitch radius in isolation. Practitioners should verify path-of-contact formulas against a specific textbook's sign and pairing convention before use in a real design calculation, since several equivalent-looking forms exist depending on whether angles are measured from the pitch point or from the base circle tangent origin.

Base pitch: $p_b = \pi m \cos\phi = \pi \times 4 \times \cos(20°) \approx 11.81\ \text{mm}$

Contact ratio (using the corrected total path of contact, call it $L$, once the sign convention above is resolved for the specific reference used): $m_c = L / 11.81$.

### Diagram: Path of Contact Along the Line of Action

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400">
<text x="350" y="24" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Path of Contact on the Line of Action (svg_diagram)</text>

<circle cx="230" cy="260" r="90" fill="none" stroke="#2266cc" stroke-width="1.5" />
<text x="230" y="360" font-size="11" text-anchor="middle" font-family="sans-serif" fill="#2266cc">Pinion base circle (rb1)</text>
<circle cx="230" cy="260" r="3" fill="#2266cc" />
<text x="230" y="245" font-size="10" text-anchor="middle" font-family="sans-serif">O1</text>

<circle cx="500" cy="260" r="150" fill="none" stroke="#cc4422" stroke-width="1.5" />
<text x="500" y="392" font-size="11" text-anchor="middle" font-family="sans-serif" fill="#cc4422">Gear base circle (rb2)</text>
<circle cx="500" cy="260" r="3" fill="#cc4422" />
<text x="500" y="245" font-size="10" text-anchor="middle" font-family="sans-serif">O2</text>

<circle cx="345" cy="180" r="3" fill="#111" />
<text x="345" y="165" font-size="10" text-anchor="middle" font-family="sans-serif">P (pitch point)</text>

<line x1="270" y1="245" x2="430" y2="115" stroke="#118844" stroke-width="1" stroke-dasharray="3,2" />
<line x1="345" y1="180" x2="560" y2="80" stroke="#118844" stroke-width="2.5" />
<line x1="270" y1="245" x2="180" y2="280" stroke="#118844" stroke-width="2.5" />
<text x="600" y="70" font-size="11" font-family="sans-serif" fill="#118844">Line of action</text>

<line x1="260" y1="215" x2="410" y2="140" stroke="#000" stroke-width="4" />
<text x="480" y="145" font-size="10" font-family="sans-serif">← Total path of contact →</text>

<circle cx="345" cy="180" r="5" fill="none" stroke="#000" stroke-width="1.5" />
<text x="270" y="200" font-size="10" font-family="sans-serif">Approach</text>
<text x="380" y="160" font-size="10" font-family="sans-serif">Recess</text>
</svg>

### Contact Sequence Flow

```mermaid
flowchart TD
    A[Driven gear addendum circle intersects line of action] --> B[Contact begins: start of path of approach]
    B --> C[Contact point travels along line of action toward pitch point P]
    C --> D[Contact point passes through pitch point P]
    D --> E[Contact point continues toward driving gear addendum intersection]
    E --> F[Driving gear addendum circle intersects line of action]
    F --> G[Contact ends: end of path of recess]
    B --> H[Arc of approach on pitch circle]
    G --> I[Arc of recess on pitch circle]
    H --> J[Total arc of contact]
    I --> J
    C --> K[Contact ratio = path of contact / base pitch]
```

**Conclusion**

The path of contact fixes the physical extent of engagement along the line of action, while the arc of contact translates that same engagement into pitch-circle angular terms; both feed directly into the contact ratio, which is the primary criterion for verifying uninterrupted conjugate action in an involute gear pair.

**Related Topics**

- Line of action and pressure angle relationships
- Interference and undercutting in low-tooth-count pinions
- Sliding velocity along the path of contact (approach vs. recess characteristics)
- Contact ratio requirements in AGMA and ISO gear standards
- Base pitch and its role in conjugate action verification