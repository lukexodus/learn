## Balancing of Masses in Different Planes

### Overview

Balancing of masses rotating in different planes along a shaft addresses a more general and more physically realistic problem than single-plane balancing: when eccentric masses are distributed at different axial positions along a shaft, their individual centrifugal forces may sum to zero (force balance) while still producing a net **unbalanced couple** that tends to rock or tilt the shaft. Complete balance requires that both the resultant force **and** the resultant couple vanish simultaneously.

### Why a Reference Plane Is Needed

Each mass $m_i$ lies at radius $r_i$, angular position $\theta_i$, and axial distance $l_i$ from an arbitrarily chosen **reference plane**. To analyze forces and couples together, every mass's centrifugal effect is transferred to the reference plane using two concepts:

- **Force at the reference plane**: $m_i r_i$ (unchanged by axial position)
- **Couple about the reference plane**: $m_i r_i l_i$, since a force acting at axial distance $l_i$ from the reference plane produces a moment $F_i \cdot l_i = m_i r_i \omega^2 \cdot l_i$

The reference plane is typically chosen to coincide with one of the actual mass planes, simplifying calculations because that mass then contributes zero couple about its own plane.

### Conditions for Complete Balance

**Key Points**

For a shaft with masses in several planes to be completely balanced, two independent vector conditions must both hold:

1. **Force balance** (net centrifugal force = 0):



   $$\sum_{i=1}^{n} m_i r_i = 0 \quad \text{(vector sum)}$$
2. **Couple balance** (net moment about the reference plane = 0):



   $$\sum_{i=1}^{n} m_i r_i l_i = 0 \quad \text{(vector sum)}$$

Each condition expands into two scalar equations (horizontal and vertical components), giving four total scalar equations to satisfy:

$$\sum m_i r_i \cos\theta_i = 0, \qquad \sum m_i r_i \sin\theta_i = 0$$



$$\sum m_i r_i l_i \cos\theta_i = 0, \qquad \sum m_i r_i l_i \sin\theta_i = 0$$

Since two independent balancing masses (each with two degrees of freedom — magnitude/radius and angular position) provide four unknowns, two balancing masses placed in two arbitrarily chosen planes are generally sufficient to satisfy all four equations.

### General Solution Procedure

**Key Points**

- Select a reference plane, commonly at the location of one existing mass or at one end of the shaft.
- Select two planes, $L$ (left) and $R$ (right), in which the balancing masses $m_L$ and $m_R$ will be placed. These are usually chosen at the extreme ends of the shaft for practicality.
- Tabulate for every mass: $m_i$, $r_i$, $\theta_i$, distance $l_i$ from the reference plane, $m_i r_i$, and $m_i r_i l_i$.
- Solve the **couple polygon** first (using $m_i r_i l_i$ vectors) to find the balancing couple needed at plane $R$ (the couple equation does not involve the reference-plane mass if the reference plane is chosen through it, and it does not involve the mass in plane $L$ if $L$ is used as the reference for couples — a common simplification is to take moments about plane $L$ so that $m_L$ drops out of the couple equation entirely).
- Solve the **force polygon** second (using $m_i r_i$ vectors, including the now-known $m_R r_R$ contribution) to find $m_L r_L$.

### Step-by-Step Method (Reference Plane at Plane L)

**Key Points**

- Take plane $L$ as the reference plane, so $l_L = 0$.
- For the **couple equation**, moments are taken about plane $L$; since $l_L = 0$, $m_L$ does not appear in the couple equation — only the known masses and $m_R$ (at distance $l_R$) appear.
- Draw the **couple polygon**: plot $m_i r_i l_i$ vectors for all known masses head-to-tail at their respective angles $\theta_i$. The vector needed to close this polygon equals $m_R r_R l_R$, giving both magnitude and angular position $\theta_R$ of the balancing mass in plane $R$.
- Once $m_R r_R$ is known (having divided out $l_R$), draw the **force polygon**: plot all known $m_i r_i$ vectors plus the now-determined $m_R r_R$ vector head-to-tail. The closing vector of this polygon gives $m_L r_L$ and its angular position $\theta_L$.

### Worked Example

**Example**

A shaft carries three masses and requires balancing masses in two end planes, $L$ and $R$. Data (with plane $L$ as reference, so $l_L = 0$):

| Mass | $m_i$ (kg) | $r_i$ (mm) | $\theta_i$ (°) | $l_i$ (mm) | $m_i r_i$ | $m_i r_i l_i$ |
| --- | --- | --- | --- | --- | --- | --- |
| A | 8 | 80 | 0 | 100 | 640 | 64,000 |
| B | 6 | 100 | 90 | 250 | 600 | 150,000 |
| C | 5 | 120 | 210 | 400 | 600 | 240,000 |
| R | $m_R$ | $r_R$ | $\theta_R$ | 500 | — | — |

**Step 1 — Couple polygon (about plane L):**

Resolve $m_i r_i l_i$ into components:

$$H_c = 64000\cos0° + 150000\cos90° + 240000\cos210°$$



$$H_c = 64000 + 0 - 207846 = -143846 \text{ kg·mm}^2$$



$$V_c = 64000\sin0° + 150000\sin90° + 240000\sin210°$$



$$V_c = 0 + 150000 - 120000 = 30000 \text{ kg·mm}^2$$

Resultant of known couples:

$$(mrl)_{\text{known}} = \sqrt{(-143846)^2 + (30000)^2} \approx 146945 \text{ kg·mm}^2$$



$$\theta_{\text{known}} = \tan^{-1}\left(\frac{30000}{-143846}\right) \approx 168.2° \ (\text{2nd quadrant})$$

The balancing couple at plane $R$ must close this polygon, so it acts at $\theta_R = 168.2° - 180° = -11.8°$ (i.e., $348.2°$), with magnitude $146945$ kg·mm².

$$m_R r_R = \frac{146945}{500} \approx 293.9 \text{ kg·mm}, \quad \theta_R \approx 348.2°$$

**Step 2 — Force polygon (including $m_R r_R$):**

$$H_f = 640\cos0° + 600\cos90° + 600\cos210° + 293.9\cos348.2°$$



$$H_f = 640 + 0 - 519.6 + 287.6 = 408.0 \text{ kg·mm}$$



$$V_f = 640\sin0° + 600\sin90° + 600\sin210° + 293.9\sin348.2°$$



$$V_f = 0 + 600 - 300 - 60.9 = 239.1 \text{ kg·mm}$$

Resultant to be balanced by $m_L r_L$:

$$(mr)_{\text{known}} = \sqrt{408.0^2 + 239.1^2} \approx 472.9 \text{ kg·mm}$$

$$m_L r_L$$ must be equal and opposite:

$$\theta_L = 180° + \tan^{-1}\left(\frac{239.1}{408.0}\right) \approx 180° + 30.4° = 210.4°$$

**Output**

Choosing $r_L = 90$ mm and $r_R = 110$ mm:

$$m_L = \frac{472.9}{90} \approx 5.25 \text{ kg at } \theta_L \approx 210.4°$$



$$m_R = \frac{293.9}{110} \approx 2.67 \text{ kg at } \theta_R \approx 348.2°$$

### Couple and Force Polygon Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 320">
<text x="20" y="20" font-size="15" font-weight="bold">Couple and Force Polygons (svg_diagram)</text>


<text x="60" y="45" font-size="12" font-weight="bold">Couple Polygon (mrl)</text>

<line x1="80" y1="180" x2="150" y2="180" stroke="`#1f77b4`" stroke-width="3" />

<text x="90" y="195" font-size="10" fill="`#1f77b4`">A</text>

<line x1="150" y1="180" x2="150" y2="80" stroke="`#ff7f0e`" stroke-width="3" />

<text x="155" y="130" font-size="10" fill="`#ff7f0e`">B</text>

<line x1="150" y1="80" x2="60" y2="115" stroke="`#2ca02c`" stroke-width="3" />

<text x="90" y="90" font-size="10" fill="`#2ca02c`">C</text>

<line x1="60" y1="115" x2="80" y2="180" stroke="`#9467bd`" stroke-width="3" stroke-dasharray="5,3" />

<text x="30" y="150" font-size="10" fill="`#9467bd`">closing = R</text>

<circle cx="80" cy="180" r="3" fill="black" />


<line x1="300" y1="30" x2="300" y2="290" stroke="#ccc" stroke-width="1" />


<text x="380" y="45" font-size="12" font-weight="bold">Force Polygon (mr)</text>

<line x1="380" y1="200" x2="440" y2="200" stroke="`#1f77b4`" stroke-width="3" />

<text x="400" y="215" font-size="10" fill="`#1f77b4`">A</text>

<line x1="440" y1="200" x2="440" y2="140" stroke="`#ff7f0e`" stroke-width="3" />

<text x="445" y="170" font-size="10" fill="`#ff7f0e`">B</text>

<line x1="440" y1="140" x2="400" y2="160" stroke="`#2ca02c`" stroke-width="3" />

<text x="405" y="150" font-size="10" fill="`#2ca02c`">C</text>

<line x1="400" y1="160" x2="420" y2="205" stroke="`#8c564b`" stroke-width="3" />

<text x="420" y="185" font-size="10" fill="`#8c564b`">R</text>

<line x1="420" y1="205" x2="380" y2="200" stroke="`#9467bd`" stroke-width="3" stroke-dasharray="5,3" />

<text x="380" y="220" font-size="10" fill="`#9467bd`">closing = L</text>

<circle cx="380" cy="200" r="3" fill="black" />

</svg>

### Solution Flow

```mermaid
flowchart TD
    A[Select reference plane, e.g. plane L] --> B[Tabulate m_i, r_i, theta_i, l_i for all masses]
    B --> C[Compute m_i r_i and m_i r_i l_i for each mass]
    C --> D[Draw couple polygon using m_i r_i l_i vectors]
    D --> E[Closing vector gives m_R r_R and theta_R]
    E --> F[Draw force polygon using m_i r_i vectors plus m_R r_R]
    F --> G[Closing vector gives m_L r_L and theta_L]
    G --> H[Choose radii r_L and r_R]
    H --> I[Solve m_L and m_R]
    I --> J[System balanced: net force and net couple both zero]
```

### Analytical (Non-Graphical) Alternative

**Key Points**

- The same result can be obtained purely analytically by resolving all $m_i r_i l_i$ and $m_i r_i$ vectors into horizontal and vertical components and solving the resulting simultaneous equations directly, without drawing polygons.
- This approach is preferred for computer implementation or when high precision is required, since graphical measurement introduces reading error.
- The governing equations are identical to those in the "Conditions for Complete Balance" section; only the solution technique (vector polygon vs. direct trigonometric resolution) differs.

### Practical Considerations

- **[Inference]** In real machine design, the two balancing planes are usually constrained by available structural features (e.g., flywheel rim, coupling flange, or crank webs) rather than freely chosen, which may require re-deriving the couple/force equations about the actual available planes rather than idealized end planes.
- The choice of which plane serves as the reference for the couple equation is arbitrary but should be made at one of the balancing planes ($L$ or $R$) to eliminate one unknown from the couple equation, simplifying the two-stage solution.
- This method assumes rigid-body (rigid-rotor) behavior; at very high speeds where shaft flexure becomes significant, flexible-rotor balancing techniques (multi-plane, multi-speed) are required instead.
- Residual couple unbalance manifests physically as a rocking or gyroscopic moment on the bearings, distinct from the pure radial force seen in single-plane unbalance, and is typically diagnosed using two-plane vibration/phase measurement on a balancing machine.

### Next Steps

- Balancing of several masses in the same plane (prerequisite single-plane force balance concept)
- Primary and secondary balancing of reciprocating masses
- Partial balancing of locomotive engines (hammer blow, swaying couple)
- Balancing machines: hard-bearing vs. soft-bearing types
- Field balancing using influence coefficient method