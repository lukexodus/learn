## Klein Construction for Slider-Crank Mechanisms

### Conceptual Foundation

The Klein construction is a specialized graphical method for determining the velocity and acceleration of every point in a slider-crank mechanism using a single geometric diagram superimposed directly on the mechanism's configuration diagram, rather than requiring a separately-scaled velocity polygon and acceleration polygon. It exploits the fact that, for constant crank angular velocity, the velocity and acceleration diagrams of a slider-crank chain are geometrically similar to (or directly derivable from) triangles already present in the mechanism's space diagram.

This distinguishes it from the general relative-velocity/relative-acceleration polygon method: Klein's method produces the acceleration diagram as a scaled figure similar to the actual linkage geometry, eliminating the need to solve simultaneous vector equations graphically at each configuration.

### Applicability and Assumptions

- **[Inference]** Strictly applicable to the single-slider crank-mechanism topology (crank–connecting rod–slider), not to general four-bar or higher-order linkages, since its geometric shortcuts depend on the specific triangle relationships of this chain.
- Requires the crank to rotate at **constant angular velocity** ($\alpha_{crank} = 0$). If the crank has angular acceleration, the standard Klein diagram must be modified with an additional correction term.
- The slider must translate along a straight line passing through (or offset from) the crank's fixed center $O$.

### Mechanism Notation

- $O$ — fixed crank center
- $A$ — crank pin (rotating end of the connecting rod)
- $B$ — slider (piston) pin, constrained to translate along line $OB$
- $r = OA$ — crank radius
- $l = AB$ — connecting rod length
- $\omega$ — constant crank angular velocity
- $\theta$ — crank angle measured from the line of stroke (IDC position)

### Step 1: Constructing the Klein Velocity Diagram

**Procedure:**

1. Draw the mechanism in its current configuration: $O$, $A$, $B$ collinear constraint along the stroke line.
2. At $A$, draw $AO$ extended.
3. Draw a circle centered at the midpoint of $OA$ with diameter $OA$ (i.e., passing through both $O$ and $A$).
4. From $B$, draw a line perpendicular to $AB$ (i.e., perpendicular to the connecting rod), intersecting the extension of $AO$ (or the circle) at a point $C$.
5. Triangle $OAC$ (or the resulting quadrilateral $OACB$, depending on convention) forms the **velocity diagram**, scaled directly by $\omega$.

**Interpretation:** The line $OA$ itself represents the crank, and since $v_A = \omega \cdot OA$ is already perpendicular to $OA$ by definition of rotation, the constructed triangle's sides are proportional to the actual velocities:

$$v_A = \omega \cdot OA \qquad (\text{known directly})$$



$$v_B = \omega \cdot OC$$



$$v_{B/A} = \omega \cdot AC$$

where $OC$ and $AC$ are measured directly from the constructed geometric figure — no separate scale conversion beyond multiplying by $\omega$.

### Step 2: Constructing the Klein Acceleration Diagram

The acceleration diagram is built as an extension of the velocity construction, producing a quadrilateral $O A D E$ (labeling varies by textbook) whose sides directly represent scaled accelerations:

**Procedure:**

1. Retain the velocity diagram (circle on $OA$, point $C$ as constructed above).
2. Draw $AD$ along $AO$ extended, such that $AD = \dfrac{(AC)^2}{AB}$ — this represents the centripetal acceleration component of $B$ relative to $A$, scaled by $\omega^2$.
3. From $D$, draw a line parallel to $AB$.
4. From $C$ (or via a perpendicular construction depending on the textbook variant), draw a line parallel to $OA$, or perpendicular to $AB$ depending on convention, intersecting the line from $D$ at point $E$.
5. The resulting figure $OAED$ (quadrilateral) represents the acceleration diagram, where each segment corresponds to an acceleration component scaled by $\omega^2$:

$$a_A = \omega^2 \cdot OA \quad (\text{centripetal, known directly since crank } \alpha = 0)$$



$$a_B = \omega^2 \cdot OE$$



$$a_{B/A}^{n} = \omega^2 \cdot AD$$



$$a_{B/A}^{t} = \omega^2 \cdot DE$$

**Key distinguishing feature:** unlike the general acceleration polygon, no separate vector-tip intersection process is needed — the quadrilateral $OAED$ is constructed as a **similar/derived figure directly on the space diagram**, using only compass-and-straightedge geometric relationships (right-angle projections and a mean-proportional construction for $AD$).

### The Mean Proportional Step (Geometric Basis for AD)

The step $AD = \dfrac{(AC)^2}{AB}$ is a classical mean-proportional (geometric mean) construction:

$$AC^2 = AD \cdot AB \quad \Longrightarrow \quad AD : AC = AC : AB$$

This is constructed using a semicircle on diameter $AB$ (extended if necessary) with $AC$ erected as a perpendicular, using the standard geometric-mean theorem (altitude-on-hypotenuse relation in a right triangle), avoiding the need for arithmetic calculation — the entire construction remains compass-and-straightedge.

### Angular Acceleration of the Connecting Rod

Once $DE$ (representing $a_{B/A}^{t}$) is measured from the diagram:

$$\alpha_{AB} = \frac{a_{B/A}^{t}}{AB} = \frac{\omega^2 \cdot DE}{AB}$$

The direction (sense) of $\alpha_{AB}$ is read directly from the orientation of segment $DE$ relative to the connecting rod in the constructed figure.

### Worked Example

**Given:** $OA = 60\ \text{mm}$, $AB = 200\ \text{mm}$, $\omega = 50\ \text{rad/s}$ (constant), crank angle $\theta = 60°$ from IDC, slider line passes through $O$ (in-line slider-crank, no offset).

**Step 1 — Velocity diagram:**

- Draw circle on diameter $OA$.
- Drop perpendicular from $B$ to line $AB$, extended to intersect the circle (or line $AO$ extended) at $C$.
- Suppose measurement from the scaled drawing gives $OC = 52\ \text{mm}$ and $AC = 45\ \text{mm}$ (illustrative construction values, drawing-dependent).

$$v_A = \omega \cdot OA = 50 \times 0.060 = 3.0\ \text{m/s}$$



$$v_B = \omega \cdot OC = 50 \times 0.052 = 2.6\ \text{m/s}$$



$$v_{B/A} = \omega \cdot AC = 50 \times 0.045 = 2.25\ \text{m/s}$$

**Step 2 — Acceleration diagram:**

$$AD = \frac{(AC)^2}{AB} = \frac{(0.045)^2}{0.200} = 0.0101\ \text{m} = 10.1\ \text{mm}$$

Construct $D$ along $AO$ extended at this distance from $A$. Draw line through $D$ parallel to $AB$; draw the complementary projection line to locate $E$. Suppose the resulting measured lengths are $OE = 58\ \text{mm}$ and $DE = 22\ \text{mm}$.

$$a_A = \omega^2 \cdot OA = (50)^2 \times 0.060 = 150\ \text{m/s}^2$$



$$a_B = \omega^2 \cdot OE = 2500 \times 0.058 = 145\ \text{m/s}^2$$



$$a_{B/A}^{n} = \omega^2 \cdot AD = 2500 \times 0.0101 = 25.25\ \text{m/s}^2$$



$$a_{B/A}^{t} = \omega^2 \cdot DE = 2500 \times 0.022 = 55\ \text{m/s}^2$$



$$\alpha_{AB} = \frac{55}{0.200} = 275\ \text{rad/s}^2$$

**[Unverified]** The specific measured lengths ($OC$, $AC$, $OE$, $DE$) are illustrative of the construction procedure; actual values depend on precise geometric drafting or an equivalent analytical solution of the same triangle relations, and would normally be cross-checked against the closed-form slider-crank kinematic equations.

### Analytical Cross-Check (Closed-Form Slider-Crank Equations)

For verification, the slider-crank position, velocity, and acceleration can be expressed directly:

$$x_B = r\cos\theta + \sqrt{l^2 - r^2\sin^2\theta}$$



$$v_B = -r\omega\sin\theta\left(1 + \frac{r\cos\theta}{\sqrt{l^2 - r^2\sin^2\theta}}\right)$$



$$a_B = -r\omega^2\cos\theta - r\omega^2\left(\frac{r\sin^2\theta \cdot \cos\theta / l + \sin^2\theta}{\left(1-(r/l)^2\sin^2\theta\right)^{3/2}}\right)$$

**[Inference]** This closed-form approach is what modern computational kinematic software uses internally; the Klein construction survives in curricula primarily as a compact, single-diagram graphical technique for hand analysis and conceptual instruction rather than as a production analysis method.

### Diagram: Klein Construction Geometry (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 400">
<text x="310" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Klein Construction — Velocity and Acceleration Figure (svg_diagram)</text>

<line x1="40" y1="320" x2="580" y2="320" stroke="#999" stroke-width="1" stroke-dasharray="4,3" />

<circle cx="120" cy="320" r="4" fill="#000" />
<text x="100" y="345" font-size="13">O</text>

<line x1="120" y1="320" x2="220" y2="200" stroke="#1a6dd8" stroke-width="2" />
<circle cx="220" cy="200" r="4" fill="#1a6dd8" />
<text x="228" y="198" font-size="13" fill="#1a6dd8">A</text>

<line x1="220" y1="200" x2="420" y2="320" stroke="#1a8f3c" stroke-width="2" />
<circle cx="420" cy="320" r="4" fill="#1a8f3c" />
<text x="428" y="318" font-size="13" fill="#1a8f3c">B (slider)</text>

<circle cx="170" cy="260" r="70" fill="none" stroke="#999" stroke-width="1" stroke-dasharray="3,3" />

<circle cx="180" cy="192" r="4" fill="#d81a1a" />
<text x="188" y="188" font-size="13" fill="#d81a1a">C</text>
<line x1="220" y1="200" x2="180" y2="192" stroke="#d81a1a" stroke-width="1.5" />
<line x1="120" y1="320" x2="180" y2="192" stroke="#d81a1a" stroke-width="1.5" />

<circle cx="245" cy="150" r="4" fill="#7a1ad8" />
<text x="253" y="148" font-size="13" fill="#7a1ad8">D (on AO extended)</text>
<line x1="220" y1="200" x2="245" y2="150" stroke="#7a1ad8" stroke-width="1.5" />

<circle cx="330" cy="215" r="4" fill="#e08b00" />
<text x="338" y="213" font-size="13" fill="#e08b00">E</text>
<line x1="245" y1="150" x2="330" y2="215" stroke="#e08b00" stroke-width="1.5" stroke-dasharray="4,3" />
<line x1="120" y1="320" x2="330" y2="215" stroke="#e08b00" stroke-width="1.5" stroke-dasharray="4,3" />

<rect x="440" y="60" width="165" height="150" fill="#f7f7f7" stroke="#999" />
<text x="450" y="80" font-size="12" font-weight="bold">Legend</text>
<line x1="450" y1="95" x2="470" y2="95" stroke="#1a6dd8" stroke-width="2" />
<text x="475" y="99" font-size="11">Crank OA</text>
<line x1="450" y1="112" x2="470" y2="112" stroke="#1a8f3c" stroke-width="2" />
<text x="475" y="116" font-size="11">Conn. rod AB</text>
<line x1="450" y1="129" x2="470" y2="129" stroke="#d81a1a" stroke-width="2" />
<text x="475" y="133" font-size="11">Velocity fig. (OC, AC)</text>
<line x1="450" y1="146" x2="470" y2="146" stroke="#7a1ad8" stroke-width="2" />
<text x="475" y="150" font-size="11">AD (mean proportional)</text>
<line x1="450" y1="163" x2="470" y2="163" stroke="#e08b00" stroke-width="2" stroke-dasharray="4,3" />
<text x="475" y="167" font-size="11">Accel. fig. (OE, DE)</text>
<circle cx="460" cy="185" r="3" fill="#999" />
<text x="475" y="189" font-size="11">Dashed = constructed circle</text>
</svg>

### Flow of the Construction Sequence

```mermaid
flowchart TD
    A[Draw mechanism configuration: O, A, B collinear along stroke] --> B[Draw circle on diameter OA]
    B --> C[Drop perpendicular from B to AB line, locate point C]
    C --> D[Velocity diagram formed: OA, OC, AC scaled by omega]
    D --> E[Compute AD via mean proportional: AD = AC^2 / AB]
    E --> F[Mark D along AO extended at distance AD]
    F --> G[Draw line through D parallel to AB]
    G --> H[Project complementary line to locate point E]
    H --> I[Acceleration diagram formed: OE, AD, DE scaled by omega^2]
    I --> J[Extract alpha_AB from DE divided by AB]
```

### Comparison: Klein Construction vs. General Acceleration Polygon

| Aspect | Klein Construction | General Acceleration Polygon |
| --- | --- | --- |
| Applicability | Slider-crank mechanisms only | Any planar linkage topology |
| Crank condition | Requires constant $\omega$ ($\alpha_{crank}=0$) | No such restriction |
| Diagram location | Superimposed on the space (configuration) diagram | Separate polygon diagram with its own pole |
| Construction basis | Geometric similarity, mean-proportional theorem | Vector triangle/polygon closure |
| Scale factor | Single multiplication by $\omega$ or $\omega^2$ | Chosen velocity/acceleration scale factors |
| Best use case | Compact hand-drawn analysis of engine/piston mechanisms | General mechanism analysis, including Coriolis cases |

### Common Pitfalls

- **Applying Klein's method to offset slider-cranks without adjustment:** the classical construction assumes the slider line passes through $O$; an offset slider-crank requires modification of the base triangle before the mean-proportional step applies correctly. **[Inference]** Most standard textbook treatments present only the in-line case; offset variants are typically handled via the general acceleration polygon instead.
- **Neglecting non-zero crank angular acceleration:** if $\alpha_{crank} \neq 0$, an additional tangential term $\alpha_{crank} \cdot OA$ must be superimposed on the diagram, which most basic Klein construction descriptions omit.
- **Mislabeling the mean-proportional segment:** $AD$ must be constructed as the geometric mean between $AC$ and $AB$, not their arithmetic mean — a frequent drafting error.

**Related Topics:**

- Acceleration polygons (general relative-acceleration polygon method)
- Coriolis acceleration in sliding-contact mechanisms
- Closed-form slider-crank kinematic equations
- Offset slider-crank mechanism analysis
- Analytical vector-loop method for planar mechanisms
- Piston engine kinematics and mechanical advantage analysis