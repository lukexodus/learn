## Graphical Position Layout of Linkages

### Overview

**Graphical position layout** is the process of constructing a scaled drawing of a linkage's configuration at a specified input position, using classical drafting construction techniques (compass arcs, protractors, scale rulers, or their CAD equivalents) to locate every joint center that satisfies the mechanism's fixed link-length constraints. It is the graphical counterpart to solving the analytical loop-closure equation, and remains the essential first step for both graphical velocity/acceleration analysis (via velocity and acceleration polygons) and for quick visual verification of a linkage's behavior across its motion cycle.

---

### The Fundamental Construction Principle

For any linkage, each rigid link is a fixed-length segment connecting two joint centers. Graphical layout exploits a single geometric fact repeatedly: **the locus of points at a fixed distance from a given center is a circle** (compass arc). Locating an unknown joint position therefore reduces to finding the intersection of one or more compass arcs, each representing the fixed-length constraint imposed by a link connected to a known point.

**Key Points**

- [Confirmed] This construction is the direct graphical equivalent of solving the vector loop-closure equation algebraically — both methods enforce the same underlying rigidity constraint (fixed link length), differing only in whether the solution is obtained by geometric intersection or algebraic/trigonometric computation.
- A position layout must be performed at a specific, single value of the input variable (e.g., one specific crank angle) — unlike an analytical closed-form solution, which can be evaluated symbolically across a continuous range, a graphical layout produces one static configuration per construction.

---

### Step-by-Step Construction: Four-Bar Linkage

Consider a four-bar linkage with known link lengths: ground link $O_2O_4 = L_1$, crank $O_2A = L_2$, coupler $AB = L_3$, rocker $O_4B = L_4$, with the crank driven to a specified angle $\theta_2$.

**Step 1 — Establish the fixed frame and ground link.** Draw the ground pivots $O_2$ and $O_4$ at their fixed, known separation $L_1$, typically along a horizontal reference line. This step fixes the coordinate frame for the entire construction (see fixed frames and moving reference frames).

**Step 2 — Locate the crank pin $A$.** From $O_2$, draw a line at the specified angle $\theta_2$ (measured from the reference axis using a protractor or CAD angle constraint) with length $L_2$ to scale. This directly places point $A$, since the crank's position is fully and independently determined by the given input angle — no intersection is needed at this step.

**Step 3 — Locate the coupler/rocker joint $B$ by circle intersection.** Point $B$ must simultaneously satisfy two constraints: it lies at distance $L_3$ from the now-known point $A$ (the coupler length), and at distance $L_4$ from the fixed point $O_4$ (the rocker length). Draw:

- A compass arc of radius $L_3$ centered at $A$
- A compass arc of radius $L_4$ centered at $O_4$

The intersection of these two arcs gives the location of $B$.

**Step 4 — Resolve the assembly ambiguity.** The two arcs from Step 3 generally intersect at **two points**, corresponding to the two mathematically valid assembly configurations of the linkage (the "open" and "crossed" branches — directly corresponding to the two solutions of Freudenstein's equation in the analytical method). The correct physical branch must be selected based on the intended assembly of the actual mechanism (typically determined by physical continuity from a previous known configuration, or by the designer's specification).

```mermaid
flowchart TD
    A[Fix ground pivots O2 and O4 at distance L1] --> B["Draw crank arm to angle theta2, length L2, locating point A"]
    B --> C["Draw compass arc radius L3 centered at A"]
    B --> D["Draw compass arc radius L4 centered at O4"]
    C --> E[Two arcs intersect at two candidate points]
    D --> E
    E --> F[Select correct assembly branch for point B]
```

---

### Handling the Assembly Ambiguity

**Key Points**

- [Confirmed] The two-intersection ambiguity in Step 4 is not a construction error — it reflects a genuine mathematical property of the closed-loop constraint (the same quadratic-in-nature solution structure that produces two roots in the analytical tangent half-angle method).
- **Continuity-based selection:** When performing layout across a sequence of incrementally changing input angles (to build up a full motion cycle), the correct branch at each step is chosen as the intersection point **closer to the previous configuration's location** for that joint — this enforces physical continuity of motion and avoids the drawing "jumping" to the other, physically inaccessible-from-here branch.
- **Toggle positions:** At certain critical input angles, the two arcs become tangent (touching at exactly one point) rather than crossing at two distinct points — these configurations, called **toggle positions**, mark the limits of a rocker's oscillation range in a crank-rocker mechanism and are of direct engineering interest for determining a mechanism's extreme positions.

---

### Extending the Method: Slider-Crank Layout

For a slider-crank mechanism (crank $O_2A = L_2$ at angle $\theta_2$, connecting rod $AB = L_3$, slider $B$ constrained to move along a fixed straight-line axis), the construction differs slightly in its final step, since one constraint is a **line** rather than a **fixed point**:

**Step 1 — Locate $A$** exactly as in the four-bar case (known crank length and angle).

**Step 2 — Locate $B$ by arc-line intersection.** Draw a compass arc of radius $L_3$ centered at $A$, and intersect it with the fixed sliding axis (a straight line, typically horizontal, representing the piston/slider guideway). The intersection point(s) give the slider position $B$.

**Key Points**

- [Confirmed] This arc-line intersection generally also yields two solutions, corresponding to the two crank positions that produce the connecting rod reaching the same slider position from "above" versus "below" the sliding axis — for a standard in-line slider-crank (no offset), these two solutions are symmetric about the sliding axis, and only one corresponds to the physically assembled mechanism.

---

### Multi-Loop and Coupler-Point Extensions

**Coupler point construction:** To locate a point $P$ rigidly attached to the coupler link (used for tracing coupler curves), once $A$ and $B$ are both located from the main loop construction, point $P$ is found by constructing the known fixed triangle $A$-$B$-$P$ (with $AP$, $BP$, and the included angle all fixed by the coupler link's rigid geometry) directly on top of the already-drawn coupler link $AB$ — effectively transferring a fixed triangular template to the current position of segment $AB$.

**Multi-loop mechanisms:** For mechanisms with more than one independent closed loop (e.g., six-bar linkages), graphical layout proceeds loop-by-loop: the first loop is constructed exactly as in the four-bar procedure above, and any point shared with a second loop then serves as a known input to that loop's own arc-intersection construction, propagating the layout sequentially through the mechanism.

```mermaid
flowchart TD
    A[Solve first independent loop] --> B[Obtain positions of shared joint - e.g. point B]
    B --> C[Use shared joint as known input to second loop]
    C --> D[Solve second loop by arc intersection]
    D --> E[Continue sequentially for additional loops]
```

---

### Graphical Layout Compared to Analytical Position Solution

| Aspect | Graphical Layout | Analytical (Loop-Closure) Solution |
| --- | --- | --- |
| Underlying principle | Compass-arc intersection enforcing fixed link length | Algebraic solution of the vector loop-closure equation |
| Assembly ambiguity | Two arc intersections; branch chosen visually/by continuity | Two roots of Freudenstein's quadratic; branch chosen by sign convention or continuity in the numerical solver |
| Precision | Limited by drafting/measurement accuracy | Limited only by numerical solver tolerance |
| Output per construction | One specific configuration (one input angle) | Can be evaluated symbolically or swept rapidly across a full input range |
| Toggle position identification | Visually apparent as tangent (single-intersection) arcs | Occurs where the discriminant of Freudenstein's quadratic equals zero |
| Best suited for | Quick conceptual verification, teaching, rapid CAD sketch validation | Final engineering analysis, motion simulation, design optimization |

**Key Points**

- [Confirmed] Both methods enforce identical geometric constraints and, absent drawing error, yield identical numerical joint positions — see graphical versus analytical analysis methods for the broader comparison of these two approaches across position, velocity, and acceleration analysis.
- [Inference] Modern CAD sketch tools effectively perform this same compass-arc-intersection construction automatically and precisely when a designer applies distance and coincidence constraints between joint points, meaning the classical graphical layout technique remains directly relevant conceptually even when the actual drawing is generated computationally rather than by hand.

**Related Topics**

- Loop closure equations
- Graphical versus analytical analysis methods
- Toggle positions and limiting configurations of linkages
- Freudenstein's equation and the two-branch assembly ambiguity
- Coupler curve construction and synthesis
- Velocity and acceleration polygons