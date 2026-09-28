## Peaucellier and Hart Mechanisms

### Conceptual Foundation

The Peaucellier–Lipkin linkage and Hart's inversor (Hart's straight-line mechanism) are the two principal exact straight-line linkages developed in 19th-century kinematics, both achieving mathematically perfect linear motion through purely revolute-jointed rigid-link mechanisms by mechanically realizing the geometric transformation known as circle inversion. This entry extends the general introduction given under exact straight-line mechanisms with a focused, side-by-side derivation and comparison of the two specific linkages, including the explicit proportional relationships that make each work.

### The Inversion Principle (Shared Mathematical Basis)

Both mechanisms rely on the same classical inversive-geometry theorem: given a fixed **center of inversion** $O$ and a fixed **inversion constant** $k$, a point $P$ and its inverse $Q$ satisfy

$$OP \cdot OQ = k \quad (\text{both measured along the same ray from } O)$$

and the theorem states that **a circle passing through $O$ maps, under this inversion, to a straight line**. If a linkage can be built that rigidly enforces the constant-product relationship $OP \cdot OQ = k$ for every configuration it can reach, and a second constraint forces $P$ to move along a circle passing through $O$, then $Q$ is mathematically guaranteed to trace an exact straight line — not an approximation, but a direct geometric consequence of the enforced inversion relationship.

### The Peaucellier–Lipkin Linkage — Detailed Construction

**Link inventory.** The classical construction uses:

- A **rhombus** of four equal-length links (commonly denoted length $a$), pinned together at their four corners, with two opposite corners labeled $P$ and $Q$ (the inversion-related point pair).
- Two additional equal-length links (each of length $b$) connecting the *other* two opposite corners of the rhombus to a single fixed pivot $O$ (the inversion center).
- A **driving crank** of fixed length $c$, pivoted at a second fixed point $O'$, with its free end connected to point $P$ — forcing $P$ to move along a circle of radius $c$ centered at $O'$.

**Why this circle passes through the inversion center.** **[Inference]** The driving crank's fixed pivot $O'$ is positioned at a specific fixed distance from $O$ such that $OO' = c$ — i.e., exactly equal to the crank length. This is the specific proportional condition that ensures the circle traced by $P$ (radius $c$, centered at $O'$) **passes through $O$ itself**, since the distance from $O'$ to $O$ equals the circle's own radius $c$. This proportional relationship between the driving-crank length and the $OO'$ fixed-pivot spacing is what completes the mechanical realization of the "circle through the inversion center" condition required by the inversion theorem.

**Deriving the inversion constant $k$.** By the geometry of the rhombus-and-arms sub-linkage (applying the Pythagorean theorem to the right triangles formed by the rhombus diagonal and the two arm links), the constant product is:

$$k = OP \cdot OQ = b^2 - a^2$$

**[Inference]** This specific algebraic result follows from decomposing the rhombus-and-arms assembly into its constituent right triangles along the rhombus's diagonal through $P$ and $Q$; a full step-by-step geometric proof is standard in dedicated linkage-synthesis derivations, and the key takeaway for practical purposes is that $k$ is fixed entirely by the two link lengths $a$ (rhombus side) and $b$ (arm length), independent of the mechanism's instantaneous configuration — confirming that $OP \cdot OQ$ truly remains constant as the linkage moves, which is the essential property required for the inversion theorem to apply.

**Resulting straight line.** With $P$ constrained to the circle through $O$ (via the driving crank) and $OP \cdot OQ = k$ enforced rigidly by the rhombus-and-arms geometry, point $Q$ traces an **exact straight line**, oriented perpendicular to the line $OO'$ (the line connecting the inversion center to the driving crank's fixed pivot).

### Hart's Inversor — Detailed Construction

**Link inventory.** Hart's mechanism achieves the same exact inversion relationship using only **six links** (compared to the Peaucellier–Lipkin linkage's rhombus-plus-arms assembly, typically counted as seven or eight links depending on convention), based on a **crossed-parallelogram** (antiparallelogram) linkage rather than a rhombus.

**Topology principle.** **[Inference]** Hart's construction uses four links arranged as a crossed parallelogram (an antiparallelogram, where opposite sides are equal in length but the linkage is connected in a "crossed" rather than a simple parallel configuration), with the inversion-related points $P$ and $Q$ and the fixed inversion center $O$ all located at specific points along this crossed-parallelogram structure — rather than at the corners of a simple rhombus as in the Peaucellier construction. The precise placement of $O$, $P$, and $Q$ along the antiparallelogram's links (typically at points dividing certain links in specific fixed proportions, not necessarily at the links' endpoints) is the key geometric insight that allows Hart's construction to achieve the same $OP \cdot OQ = \text{constant}$ inversion relationship with fewer total links than Peaucellier's rhombus-based approach.

**[Unverified]** The precise algebraic relationship defining $k$ in terms of Hart's crossed-parallelogram link lengths and the specific fixed division points for $O$, $P$, and $Q$ is more involved than the Peaucellier case's relatively direct Pythagorean derivation, and is typically presented via a dedicated geometric proof in specialized linkage-synthesis references rather than reproduced as a single simple formula here; the qualitative result — that Hart's construction achieves an equivalent constant-inversion-product relationship using an antiparallelogram base rather than a rhombus — is the key comparative takeaway.

### Side-by-Side Structural Comparison

| Aspect | Peaucellier–Lipkin Linkage | Hart's Inversor |
| --- | --- | --- |
| Base quadrilateral | Rhombus (four equal sides, simple/uncrossed) | Antiparallelogram (crossed, opposite sides equal) |
| Total link count | Typically 7–8 (rhombus + 2 arms + driving crank) | 6 |
| Location of inversion-related points $P$, $Q$ | Opposite corners of the rhombus | Specific fixed-proportion points along the antiparallelogram's links (not necessarily corners) |
| Inversion constant derivation | Direct Pythagorean-theorem result: $k = b^2 - a^2$ | More involved geometric derivation specific to the antiparallelogram proportions |
| Mechanical compactness | Larger link count, more joints | More compact; fewer joints for the same exact-inversion function |
| Historical priority | Generally credited first (Peaucellier, with Lipkin's independent contribution) | Discovered subsequently, demonstrating a more economical solution to the same problem |

### Worked Numeric Example: Peaucellier–Lipkin Inversion Constant

**Given:** Rhombus side length $a = 40\ \text{mm}$, arm length $b = 70\ \text{mm}$.

**Step 1 — Compute the inversion constant:**

$$k = b^2 - a^2 = 70^2 - 40^2 = 4900 - 1600 = 3300\ \text{mm}^2$$

**Step 2 — Confirm the driving-crank/fixed-pivot condition:** for the traced circle to pass through $O$, the driving crank length $c$ must equal the fixed distance $OO'$:

$$c = OO'$$

If, for example, $c = 90\ \text{mm}$ is chosen as the driving crank length, then the fixed pivot $O'$ must be positioned exactly $90\ \text{mm}$ from $O$ for the mechanism to function correctly as an exact straight-line generator.

**Step 3 — Interpretation.** With $k = 3300\ \text{mm}^2$ fixed by the rhombus-and-arm proportions, and the circle-through-$O$ condition satisfied by the $c = OO'$ relationship, point $Q$ traces an exact straight line as the driving crank rotates through its accessible range of motion (bounded by where the linkage's links can physically reach without interference or full extension/folding).

**[Unverified]** The specific *length* and *orientation* of the traced straight-line segment (as opposed to the fact that it is exact) depend on the full set of link lengths and the driving crank's actual range of accessible rotation, which would require a complete position-analysis sweep to characterize numerically for this specific illustrative dimension set; the calculation above establishes the governing proportional relationships, not a complete dimensioned engineering drawing.

### Diagram: Peaucellier–Lipkin Rhombus-and-Arms Layout (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Peaucellier–Lipkin Linkage Layout (svg_diagram)</text>

<circle cx="160" cy="220" r="4" fill="#000" />
<text x="140" y="245" font-size="12">O (inversion center)</text>

<line x1="160" y1="220" x2="260" y2="160" stroke="#e08b00" stroke-width="2.5" />
<line x1="160" y1="220" x2="260" y2="280" stroke="#e08b00" stroke-width="2.5" />
<text x="190" y="150" font-size="10" fill="#e08b00">arm b</text>

<circle cx="260" cy="160" r="4" fill="#1a8f3c" />
<circle cx="260" cy="280" r="4" fill="#1a8f3c" />
<circle cx="330" cy="220" r="5" fill="#1a6dd8" />
<text x="336" y="215" font-size="12" fill="#1a6dd8">P</text>
<circle cx="200" cy="220" r="5" fill="#d81a1a" />
<text x="170" y="205" font-size="12" fill="#d81a1a">Q</text>
<line x1="260" y1="160" x2="330" y2="220" stroke="#1a8f3c" stroke-width="2.5" />
<line x1="330" y1="220" x2="260" y2="280" stroke="#1a8f3c" stroke-width="2.5" />
<line x1="260" y1="280" x2="200" y2="220" stroke="#1a8f3c" stroke-width="2.5" />
<line x1="200" y1="220" x2="260" y2="160" stroke="#1a8f3c" stroke-width="2.5" />
<text x="280" y="185" font-size="10" fill="#1a8f3c">rhombus side a</text>

<circle cx="410" cy="140" r="4" fill="#000" />
<text x="415" y="135" font-size="12">O' (driving crank pivot)</text>
<line x1="410" y1="140" x2="330" y2="220" stroke="#7a1ad8" stroke-width="2.5" />
<text x="360" y="165" font-size="10" fill="#7a1ad8">crank c</text>

<line x1="200" y1="80" x2="200" y2="360" stroke="#d81a1a" stroke-width="2" stroke-dasharray="4,3" />
<text x="130" y="90" font-size="11" fill="#d81a1a">exact line traced by Q</text>

<text x="320" y="400" text-anchor="middle" font-size="11" fill="#333">c = OO' ensures P's circular path passes through O, forcing Q onto an exact straight line</text>

</svg>

### Construction Sequence

```mermaid
flowchart TD
    A[Build rhombus or antiparallelogram base sub-linkage] --> B[Add arm links connecting base to fixed inversion center O]
    B --> C[Verify OP times OQ equals constant k for the chosen link lengths]
    C --> D[Add driving crank of length c pivoted at fixed point Oprime]
    D --> E{Is OOprime set equal to crank length c?}
    E -->|Yes| F[Circle traced by P passes through O]
    E -->|No| G[Adjust Oprime position or crank length c to satisfy the condition]
    G --> E
    F --> H[Point Q traces an exact straight line by the inversion theorem]
```

### Practical and Historical Notes

**Peaucellier–Lipkin priority and naming.** **[Inference]** The linkage is generally attributed to Charles-Nicolas Peaucellier, a French army officer and engineer, with the mechanism also independently associated with Yom Tov Lipman Lipkin — the dual naming convention ("Peaucellier–Lipkin linkage" or "Peaucellier's cell") reflects this historical dual-attribution rather than a joint original collaboration.

**Hart's later, more economical solution.** **[Inference]** Harry Hart's subsequent discovery that the same exact inversion property could be achieved with a six-link antiparallelogram-based mechanism, rather than the Peaucellier–Lipkin construction's larger link count, is generally regarded as demonstrating that Peaucellier's celebrated original solution, while historically first, was not link-count-minimal — an instructive example in mechanism theory of an initial breakthrough solution later being improved upon in mechanical economy while preserving the identical exact mathematical property.

**Comparative industrial adoption.** As discussed generally under exact straight-line mechanisms, both linkages saw considerably less direct industrial production deployment than the simpler approximate four-bar solutions (Watt, Chebyshev, Roberts), owing to the added link/joint count and associated friction, backlash, and manufacturing-precision demands — their primary lasting significance lies in kinematic theory, mathematics education (as physical demonstrations of inversive geometry), and specialized applications where mechanically guaranteed exactness is specifically valued over the reduced complexity of an approximate solution.

### Common Pitfalls

- **Omitting or mis-specifying the $c = OO'$ proportional condition:** this single relationship is what converts an otherwise-generic rhombus-and-arms assembly (which merely enforces the constant-product inversion relationship $OP \cdot OQ = k$) into a mechanism that actually produces an exact straight line — without it, $P$ traces some circle not passing through $O$, and $Q$'s traced path, while still governed by the inversion relationship, is a circle rather than a line (a general property of inversive geometry: only circles through the inversion center map to straight lines; other circles map to other circles).
- **Confusing the rhombus-based Peaucellier construction with the antiparallelogram-based Hart construction as though they were the same topology with different names:** they are genuinely distinct linkage architectures (simple rhombus versus crossed antiparallelogram) that happen to achieve the same underlying mathematical inversion property through different specific geometric arrangements.
- **Assuming the derived inversion constant formula $k = b^2-a^2$ applies to Hart's mechanism as well:** this specific algebraic result is derived from the Peaucellier rhombus geometry specifically; Hart's antiparallelogram-based construction requires its own, different derivation for its effective inversion constant.
- **Treating "exact" straight-line output as guaranteeing an unlimited or arbitrarily long traced segment:** as with any physical linkage, the mechanism's finite link lengths and joint-interference limits bound the actual range of motion over which the exact straight line can be physically traced — exactness describes the *shape* of the path within the mechanism's reachable configurations, not an unbounded traversable length.

**Related Topics:**

- Exact straight-line mechanisms
- Approximate straight-line mechanisms
- Watt and Chebyshev linkages
- Coupler point curves and their properties
- Inversive geometry applications in mechanism design
- Precision-point synthesis methods for planar mechanisms