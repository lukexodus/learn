## The Kennedy Aronhold Theorem

### Overview

The **Kennedy-Aronhold theorem** (also written as the Aronhold-Kennedy theorem, and commonly abbreviated to **Kennedy's theorem**) is the foundational constructive principle underlying the instantaneous center of velocity method for planar mechanism velocity analysis. It provides the geometric rule needed to locate **secondary instant centers** — instant centers between links that are not directly connected by a physical joint — by exploiting a collinearity relationship among any three rigid bodies in relative planar motion.

---

### Statement of the Theorem

**Kennedy-Aronhold Theorem:** For any three rigid bodies in general planar motion relative to one another (any of which may be the fixed ground link), the three instantaneous centers of velocity relating each pair of the three bodies **must lie on a single straight line**.

**Key Points**

- [Confirmed] "Three rigid bodies" here does not require all three to be physically connected in a single chain — the theorem applies to any three bodies, whether they are directly linked by joints, connected only through intermediate links, or entirely unconnected members of a larger mechanism.
- [Confirmed] The theorem is symmetric with respect to which of the three instant centers is treated as "unknown" — given any two of the three collinear instant centers for a given triple of bodies, the theorem constrains the third to lie somewhere on the line joining them (its exact position along that line is then determined by intersecting with a second such line from a different triple of bodies).
- The theorem was independently developed by **Siegfried Aronhold** and **Alexander Blair Wolfe Kennedy** in the 19th century, and is credited to both names in most mechanism-design literature.

---

### Why the Theorem Holds: Conceptual Justification

**Key Points**

- [Confirmed] The theorem follows from the requirement that the relative velocity between any two bodies, evaluated at their mutual instant center, must be **zero** by the very definition of an instant center — and that this zero-relative-velocity condition, when considered across three bodies simultaneously via the chain of relative motions (body 1 relative to body 2, body 2 relative to body 3, body 1 relative to body 3), forces a specific geometric alignment.
- [Inference] A common informal justification presented in mechanism-design texts considers a point at the intersection of two of the instant centers' connecting lines and shows that consistent velocity direction requirements (the velocity of that point, viewed via two different chains of relative motion through the three bodies, must agree in direction) can only be satisfied if the third instant center also lies on that same line — though a fully rigorous proof typically proceeds via vector/algebraic velocity-field arguments rather than this geometric intuition alone.

---

### Applying the Theorem: The Linkage (Circle) Diagram Method

For mechanisms with more than four links, systematically tracking which instant centers are known and which remain to be found becomes essential, since the total number of instant centers grows quickly:

$$N = \binom{n}{2} = \frac{n(n-1)}{2}$$

**The Circle Diagram Bookkeeping Method**

1. Draw a circle with $n$ points arranged around its circumference, one point per link (including the ground link).
2. Draw a solid line connecting two points immediately whenever that pair's instant center is a **primary instant center** — i.e., the two links are directly connected by an actual physical joint.
3. For each remaining (secondary) instant center, identify **two different triples** of links, each containing the two links whose instant center is sought, such that the *other two* instant centers in each triple are already known (represented by existing lines on the diagram).
4. Draw a dashed line for each such triple relationship, and the desired secondary instant center is located at the intersection of the two corresponding physical construction lines on the actual mechanism drawing.
5. Repeat until all $N$ instant centers are found, using previously-found secondary instant centers as building blocks for subsequent ones if needed.

```mermaid
flowchart TD
    A[Draw circle with one point per link] --> B[Connect points directly for primary instant centers - actual joints]
    B --> C{All instant centers found?}
    C -->|No| D[Identify unfound pair - e.g. links 2 and 4]
    D --> E[Find two triples of links where the other two IC in each triple are already known]
    E --> F[Draw the two corresponding lines on the physical mechanism drawing]
    F --> G[Intersection gives the secondary instant center]
    G --> C
    C -->|Yes| H[Velocity analysis proceeds using all instant centers]
```

---

### Worked Example: Six-Bar Mechanism Instant Center Determination

Consider a six-link mechanism ($n = 6$), requiring $N = \binom{6}{2} = 15$ total instant centers. Suppose the primary instant centers (at actual joints) account for 7 of these (a typical count for a single-loop six-bar mechanism with 7 revolute joints), leaving 8 secondary instant centers to be found via Kennedy's theorem.

**Example determination of $I_{25}$** (instant center between non-adjacent links 2 and 5), assuming $I_{12}, I_{15}$ are primary (both link 2 and link 5 connect to ground) and $I_{23}, I_{35}$ or a similar chain through link 3 are known:

- **Triple (1, 2, 5):** Requires $I_{12}$ and $I_{15}$ already known (both primary, at the respective ground pivots) — these two points define one line, and $I_{25}$ must also lie on the line through $I_{12}$ and $I_{15}$...

**Key Points**

- [Confirmed] In practice, a single triple only constrains $I_{25}$ to lie on **one** line; a **second**, independent triple (e.g., involving link 3 or link 4 as the third body, with its own pair of already-known instant centers) is required to produce a second line, and $I_{25}$ is located at the **intersection** of these two lines — this two-line intersection requirement is the standard practical procedure any time Kennedy's theorem is applied to find a genuinely unknown secondary instant center.
- [Confirmed] For more complex multi-loop mechanisms, some secondary instant centers may require first finding *other* secondary instant centers as intermediate steps before the final desired instant center can be constructed — the circle diagram method's systematic bookkeeping becomes increasingly valuable as this dependency chain grows longer.

---

### Relationship to the Four-Bar Linkage Case

For the simpler four-bar linkage case, only two secondary instant centers exist ($I_{13}$ and $I_{24}$), each found via a single, direct application of the theorem using only primary instant centers as the known reference points (see the instantaneous center of velocity method for the fully worked four-bar example) — the six-bar case above illustrates why the general circle-diagram bookkeeping procedure becomes necessary once a mechanism's link count grows beyond this simplest case.

| Mechanism | Total Links $n$ | Total Instant Centers $N$ | Typical Primary (Joint) Instant Centers | Typical Secondary (Kennedy's Theorem) Instant Centers |
| --- | --- | --- | --- | --- |
| Four-bar linkage | 4 | 6 | 4 | 2 |
| Slider-crank mechanism | 4 | 6 | 4 (including the slider's "joint" as a point at infinity along the perpendicular to the sliding direction) | 2 |
| Six-bar linkage (Watt or Stephenson type) | 6 | 15 | 7 (typical) | 8 (typical) |

**Key Points**

- [Confirmed] For a **prismatic (sliding) joint**, the "instant center" between the slider and the link it slides relative to is a special case: it lies at **infinity**, in the direction perpendicular to the line of sliding — this is a direct consequence of the fact that pure translation can be viewed as rotation about a center infinitely far away, and this special case must be handled correctly (as a point at infinity, i.e., a direction rather than a finite point) when applying Kennedy's theorem to mechanisms containing slider joints, such as the slider-crank mechanism.

---

### Practical Significance and Limitations

**Key Points**

- [Confirmed] Kennedy's theorem is the theoretical justification that makes the entire instant center method for velocity ratio analysis possible for mechanisms with more than four links — without it, secondary instant centers (which are essential for finding velocity ratios between non-adjacent links) would have no systematic construction method.
- [Confirmed] The theorem is purely a statement about **velocity** relationships at a single instant — it provides no direct information about acceleration, and does not extend to an analogous "center of zero relative acceleration" collinearity theorem in general use, consistent with the broader limitation of instant-center-based methods not extending naturally to acceleration analysis.
- [Inference] While Kennedy's theorem is most commonly presented and applied as a graphical/geometric construction technique, the underlying collinearity condition can equally be expressed and solved as a system of linear equations (representing each line as an equation and solving for line intersections algebraically), making the theorem's logic directly implementable in computational mechanism-analysis software, though most modern automated kinematic solvers rely instead on the differentiated loop-closure equation approach rather than an explicit Kennedy's-theorem-based algorithm.

**Related Topics**

- The instantaneous center of velocity method
- Absolute motion and relative motion
- Centrodes: fixed and moving
- Velocity and acceleration polygons (relative velocity method)
- Analytical position analysis using loop equations
- Slider-crank mechanism kinematics