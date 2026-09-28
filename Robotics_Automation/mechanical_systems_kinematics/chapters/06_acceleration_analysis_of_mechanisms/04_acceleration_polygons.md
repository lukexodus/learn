## Acceleration Polygons

### Purpose and Conceptual Foundation

Acceleration polygons are graphical vector constructions used to determine the acceleration of every point in a mechanism once the velocity analysis (via a velocity polygon) has already been completed. The technique extends the relative-motion approach used in velocity analysis by adding the centripetal (normal) and tangential acceleration components that arise from rotating links.

For any two points $A$ and $B$ on the same rigid link, the relative acceleration equation is:

$$\vec{a}_B = \vec{a}_A + \vec{a}_{B/A}^{n} + \vec{a}_{B/A}^{t}$$

where:

- $\vec{a}_{B/A}^{n} = \omega^2 \cdot r_{AB}$, directed from $B$ toward $A$ (centripetal component)
- $\vec{a}_{B/A}^{t} = \alpha \times r_{AB}$, directed perpendicular to link $AB$ (tangential component), magnitude $\alpha \cdot r_{AB}$

The acceleration polygon plots these vector sums to scale, allowing angular accelerations and unknown point accelerations to be extracted graphically rather than through simultaneous equations.

### Prerequisite: Velocity Analysis

An acceleration polygon cannot be constructed without prior knowledge of:

- All link angular velocities ($\omega$)
- All relevant linear velocities (from the velocity polygon)

This is because the centripetal term depends on $\omega^2$, which is only known once velocity analysis is complete. **[Inference]** In practice, most textbook problems solve the velocity polygon and acceleration polygon in immediate succession within the same diagram sheet, though this is a pedagogical convention rather than a strict requirement of the method itself.

### The Coriolis Acceleration Component

When one of the two points lies on a link that slides relative to another (as in a slider or a sliding contact pair), an additional term is required:

$$\vec{a}_B = \vec{a}_A + \vec{a}_{B/A}^{n} + \vec{a}_{B/A}^{t} + \vec{a}_{cor} + \vec{a}_{rel}$$

The Coriolis component is:

$$\vec{a}_{cor} = 2\,\vec{\omega} \times \vec{v}_{rel}$$

- Magnitude: $2 \omega v_{rel}$
- Direction: rotate $\vec{v}_{rel}$ by $90°$ in the direction of $\omega$

$\vec{a}_{rel}$ is the acceleration of the sliding point relative to the coincident point on the other link, directed along the sliding path (unknown magnitude, known direction — this is the second unknown solved graphically alongside $\alpha$).

### Step-by-Step Construction Procedure

**Step 1 — Establish the Pole Point**

Select a pole (origin) $o'$ on the acceleration diagram representing zero acceleration — typically a fixed pivot. All absolute accelerations radiate from this pole.

**Step 2 — Plot Known Accelerations**

For a crank rotating at constant $\omega$ about a fixed center $O$, point $A$ has only a centripetal component (no tangential term if $\alpha_{crank} = 0$):

$$a_A = \omega^2 \cdot OA$$

Plot vector $o'a'$ parallel to $AO$ (pointing from $A$ toward $O$), scaled by the chosen acceleration scale factor.

**Step 3 — Add Centripetal Components for Each Subsequent Link**

For the next point $B$ connected to $A$ by a rigid link, draw a vector from $a'$ representing $\vec{a}_{B/A}^{n}$:

- Magnitude: $\omega_{AB}^2 \cdot AB$
- Direction: parallel to $BA$, pointing from $B$ toward $A$

Label the tip of this vector as point $n$ (or similar notation) on the diagram.

**Step 4 — Add Tangential Component Direction Line**

From point $n$, draw a line perpendicular to link $AB$ (direction of $\vec{a}_{B/A}^{t}$), but leave the magnitude undetermined (unknown length, since $\alpha_{AB}$ is not yet known).

**Step 5 — Draw the Locus Line from the Second Fixed Point**

If $B$ moves relative to another known point (e.g., a fixed pivot or another link with known acceleration), draw the corresponding centripetal and tangential construction from that second reference, again leaving the tangential magnitude as a line of unknown length in its known direction.

**Step 6 — Intersection Solves the Unknowns**

The intersection of the two tangential locus lines gives point $b'$, the tip of the absolute acceleration vector for $B$. The two unknowns (tangential magnitudes, hence $\alpha_{AB}$ and $\alpha_{BC}$ or equivalent) are solved simultaneously by this graphical intersection — analogous to solving two scalar equations in two unknowns.

**Step 7 — Extract Angular Accelerations**

$$\alpha_{AB} = \frac{a_{B/A}^{t}}{AB}$$

Direction of $\alpha$ is determined by the sense of the tangential vector relative to the link, applied consistently (clockwise or counterclockwise) about the link's instant center.

**Step 8 — Locate Coincident/Interior Points**

For a point $P$ on a link with known ratio position (e.g., a coupler point), use the same proportionality method used in velocity polygons:

$$\frac{a'p'}{a'b'} = \frac{AP}{AB}$$

$p'$ lies on the line $a'b'$ at the proportional distance, provided $P$ lies on the straight line $AB$ on the physical link. If $P$ is offset from line $AB$, triangle $a'b'p'$ must be constructed similar to triangle $ABP$ on the mechanism (image technique).

### Worked Example: Slider-Crank Mechanism

**Given:** Crank $OA = 50\ \text{mm}$, connecting rod $AB = 150\ \text{mm}$, $\omega_{crank} = 100\ \text{rad/s}$ (constant, so $\alpha_{crank} = 0$), crank angle $\theta = 45°$ from IDC, slider $B$ moves along a fixed horizontal line through $O$.

**Step 1: Centripetal acceleration of A**

$$a_A^n = \omega_{crank}^2 \cdot OA = (100)^2 \times 0.05 = 500\ \text{m/s}^2$$

Direction: parallel to $AO$, pointing from $A$ to $O$.

**Step 2: Plot $o'a'$**

Using scale $1\ \text{mm} = 10\ \text{m/s}^2$, draw $o'a' = 50\ \text{mm}$ in the direction from $A$ toward $O$.

**Step 3: Centripetal component of B relative to A**

From the velocity polygon, suppose $\omega_{AB} = 20\ \text{rad/s}$ (obtained previously). Then:

$$a_{B/A}^{n} = \omega_{AB}^2 \cdot AB = (20)^2 \times 0.15 = 60\ \text{m/s}^2$$

Draw this vector from $a'$, parallel to $BA$, pointing from $B$ toward $A$, giving point $n$ at $6\ \text{mm}$ on the chosen scale.

**Step 4: Tangential direction from n**

Draw a line through $n$ perpendicular to $AB$ — unknown length.

**Step 5: Constraint on B (slider)**

Since $B$ slides along a fixed horizontal guide, its absolute acceleration must lie along that horizontal line. Draw a horizontal line through pole $o'$.

**Step 6: Intersection**

The intersection of the horizontal line (through $o'$) with the perpendicular line (through $n$) gives $b'$. Measure $o'b'$ to obtain $a_B$ (the slider's linear acceleration) directly from the diagram, and measure $nb'$ to obtain $a_{B/A}^{t}$, from which:

$$\alpha_{AB} = \frac{a_{B/A}^{t}}{AB}$$

**[Unverified]** The specific numerical result for $a_B$ depends on the exact graphical measurement or an analytical cross-check using loop-closure equations; the procedure above establishes the method rather than a single definitive numeric outcome, since actual results are scale- and drafting-precision dependent in manual construction.

### Diagram: Acceleration Polygon Topology (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 420">
<text x="300" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Acceleration Polygon Construction (svg_diagram)</text>

<circle cx="120" cy="340" r="4" fill="#000" />
<text x="105" y="365" font-size="14">o' (pole)</text>

<line x1="120" y1="340" x2="120" y2="180" stroke="#1a6dd8" stroke-width="2" marker-end="url(#arrow)" />
<text x="130" y="180" font-size="13" fill="#1a6dd8">a' (a_A^n = ω²·OA)</text>

<line x1="120" y1="180" x2="260" y2="140" stroke="#d81a1a" stroke-width="2" marker-end="url(#arrow)" />
<text x="260" y="130" font-size="13" fill="#d81a1a">n (a_B/A^n)</text>

<line x1="260" y1="140" x2="380" y2="230" stroke="#d81a1a" stroke-width="2" stroke-dasharray="6,4" />
<text x="330" y="255" font-size="12" fill="#d81a1a">tangential locus (⊥ AB)</text>

<line x1="120" y1="340" x2="450" y2="340" stroke="#1a8f3c" stroke-width="2" stroke-dasharray="6,4" />
<text x="380" y="358" font-size="12" fill="#1a8f3c">slider locus (horizontal)</text>

<circle cx="345" cy="340" r="5" fill="#000" />
<text x="352" y="335" font-size="14" font-weight="bold">b'</text>

<line x1="260" y1="140" x2="345" y2="340" stroke="#7a1ad8" stroke-width="1.5" stroke-dasharray="2,3" />

<line x1="120" y1="340" x2="345" y2="340" stroke="#000" stroke-width="0" />

<rect x="440" y="60" width="150" height="120" fill="#f7f7f7" stroke="#999" />
<text x="450" y="80" font-size="12" font-weight="bold">Legend</text>
<line x1="450" y1="95" x2="470" y2="95" stroke="#1a6dd8" stroke-width="2" />
<text x="475" y="99" font-size="11">o'a' (known accel.)</text>
<line x1="450" y1="115" x2="470" y2="115" stroke="#d81a1a" stroke-width="2" />
<text x="475" y="119" font-size="11">a'n (centripetal)</text>
<line x1="450" y1="135" x2="470" y2="135" stroke="#d81a1a" stroke-width="2" stroke-dasharray="4,3" />
<text x="475" y="139" font-size="11">tangential locus</text>
<line x1="450" y1="155" x2="470" y2="155" stroke="#1a8f3c" stroke-width="2" stroke-dasharray="4,3" />
<text x="475" y="159" font-size="11">2nd locus line</text>
</svg>

### Mermaid Flow of the Construction Logic

```mermaid
flowchart TD
    A[Velocity polygon complete: all ω known] --> B[Select pole o' at zero-acceleration reference]
    B --> C[Plot known absolute acceleration vectors from pole]
    C --> D[Add centripetal component omega squared times r for next link]
    D --> E[Draw tangential direction line perpendicular to link, unknown length]
    E --> F{Second constraint available?}
    F -->|Fixed guide / another link| G[Draw second locus line from its known point]
    F -->|Coincident sliding point| H[Add Coriolis component then draw relative-slip locus]
    G --> I[Intersection of loci gives unknown acceleration point]
    H --> I
    I --> J[Measure tangential segment to compute angular acceleration alpha]
    J --> K[Locate interior coupler points via proportional/image construction]
```

### Common Pitfalls

- **Direction reversal of centripetal vectors:** the centripetal component always points from the point under study *toward* the reference point (e.g., $B$ toward $A$), not the reverse — a frequent sign error.
- **Confusing velocity polygon and acceleration polygon scales:** these are independent scale factors (e.g., mm per m/s vs. mm per m/s²) and must not be conflated.
- **Omitting the Coriolis term:** any point that both rotates and translates relative to another link (common in quick-return mechanisms, Scotch yokes with sliding pins) requires the Coriolis component; omitting it is one of the most common analysis errors.
- **Assuming zero crank angular acceleration without verification:** this holds only when the crank is driven at constant angular velocity — not universally true for all mechanisms in a compound train.

### Analytical Cross-Check

For verification or when precision exceeds manual drafting capability, the same relationships can be solved analytically by resolving the vector equation into orthogonal components:

$$a_{Bx} = a_{Ax} + \omega_{AB}^2 (A_x - B_x) - \alpha_{AB}(A_y - B_y)$$



$$a_{By} = a_{Ay} + \omega_{AB}^2 (A_y - B_y) + \alpha_{AB}(A_x - B_x)$$

Solving this system directly yields $\alpha_{AB}$ and the unknown linear acceleration without graphical construction — **[Inference]** this analytical form is generally preferred in computer-aided kinematic analysis, while the graphical polygon method remains primarily pedagogical and useful for quick manual verification.

**Related Topics:**

- Velocity polygons and instantaneous center method
- Coriolis acceleration in sliding-contact mechanisms
- Klein's construction for slider-crank acceleration
- Analytical (loop-closure equation) kinematic analysis
- Four-bar linkage acceleration analysis
- Coupler-point acceleration curves (cognate linkages)