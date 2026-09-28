## Relative Velocity Method and Velocity Polygons

### Overview

The **relative velocity method** determines the linear and angular velocities of every link in a mechanism by systematically applying the fundamental relative velocity equation, $\mathbf{v}_B = \mathbf{v}_A + \mathbf{v}_{B/A}$, moving link-by-link through the kinematic chain. The **velocity polygon** (or **velocity vector diagram**) is the graphical realization of this method: a separate scaled drawing, distinct from the mechanism's own position layout, in which absolute and relative velocity vectors are constructed to determine unknown magnitudes and directions directly by geometric intersection. Together, these constitute the standard technique for full velocity analysis of any planar linkage — more comprehensive in output than the instantaneous center method, since it directly yields the velocity of every point of interest, not merely angular velocity ratios.

---

### The Governing Equation

For two points $A$ and $B$ located on the **same rigid link**, the relative velocity equation reduces to a pure rotation term (see absolute motion and relative motion):

$$\mathbf{v}_B = \mathbf{v}_A + \boldsymbol{\omega} \times \mathbf{r}_{B/A}$$

**Key Points**

- [Confirmed] The relative velocity term $\boldsymbol{\omega} \times \mathbf{r}_{B/A}$ always has a magnitude of $\omega \cdot r_{B/A}$ and a direction **perpendicular to the line $AB$** — this perpendicularity is the essential geometric fact exploited in constructing a velocity polygon, since it fixes the *direction* of the unknown relative velocity vector even when its *magnitude* is not yet known.
- For points on different, independently moving links connected by a common pin joint, the same equation applies directly at the shared pin (since the pin has one physical velocity, shared by both links at that location), allowing the chain of relative velocity equations to propagate from one link to the next across the mechanism.

---

### Constructing a Velocity Polygon: General Procedure

A velocity polygon is built starting from a **pole point** $O_v$, representing all points in the mechanism with **zero absolute velocity** (i.e., all fixed ground pivots are represented by this single point on the velocity diagram, since their absolute velocity is zero by definition).

**Step 1 — Plot the known input velocity.** For a crank rotating at known angular velocity $\omega_2$ about fixed pivot $O_2$, the velocity of the crank pin $A$ is $v_A = \omega_2 L_2$, directed perpendicular to the crank $O_2A$. From the pole $O_v$, draw a vector $\overrightarrow{O_vA}$ of this magnitude (to a chosen velocity scale) in this direction. This vector represents $\mathbf{v}_A$ directly, since $O_2$ is fixed (zero velocity) and $A$'s velocity relative to $O_2$ *is* its absolute velocity.

**Step 2 — Apply the relative velocity equation for the next link.** For coupler link $AB$ connecting to rocker pivot $O_4$ via point $B$: $\mathbf{v}_B = \mathbf{v}_A + \mathbf{v}_{B/A}$. From the tip of $\overrightarrow{O_vA}$ (already plotted), draw a line in the direction **perpendicular to coupler $AB$** (representing $\mathbf{v}_{B/A}$, direction known, magnitude unknown).

**Step 3 — Apply the constraint from the other end.** Point $B$ is also on the rocker, rotating about the fixed pivot $O_4$. Therefore $\mathbf{v}_B$ must also be perpendicular to the rocker $O_4B$. From the pole $O_v$ (representing $O_4$'s zero velocity), draw a second line in the direction **perpendicular to rocker $O_4B$**.

**Step 4 — Locate point $b$ by intersection.** The intersection of the two lines from Steps 2 and 3 gives point $b$ on the velocity diagram. The vector $\overrightarrow{O_vb}$ represents $\mathbf{v}_B$ (magnitude read directly from the diagram using the velocity scale), and the vector $\overrightarrow{ab}$ represents $\mathbf{v}_{B/A}$.

```mermaid
flowchart TD
    A["Pole O_v represents all zero-velocity (fixed) points"] --> B["Draw v_A: known magnitude, perpendicular to crank O2-A"]
    B --> C["From tip of v_A, draw line perpendicular to coupler AB (direction of v_B/A)"]
    B --> D["From pole O_v, draw line perpendicular to rocker O4-B (direction of v_B)"]
    C --> E[Intersection locates point b]
    D --> E
    E --> F["O_v-b vector = v_B; a-b vector = v_B/A"]
```

---

### Recovering Angular Velocities from the Velocity Polygon

Once the relative velocity vector $\mathbf{v}_{B/A}$ (segment $\overrightarrow{ab}$ on the polygon) is known, the coupler's angular velocity is found directly:

$$\omega_3 = \frac{v_{B/A}}{L_{AB}} = \frac{|\overrightarrow{ab}|}{L_{AB}}$$

Similarly, the rocker's angular velocity is found from $\mathbf{v}_B$ directly:

$$\omega_4 = \frac{v_B}{L_{O_4B}} = \frac{|\overrightarrow{O_vb}|}{L_{O_4B}}$$

**Key Points**

- [Confirmed] The *direction* of each angular velocity (clockwise or counterclockwise) is determined by inspecting the sense of the corresponding velocity vector relative to its link on the polygon, and mentally transferring that rotational sense back onto the actual mechanism drawing — this step requires care and is a common source of error for those new to the method.
- [Confirmed] Once $\omega_3$ is known, the velocity of **any other point** on the coupler link (such as a coupler point $P$ used for coupler curve tracing) can be found by adding one further relative velocity vector to the existing polygon, using the same perpendicular-direction construction principle applied to the known $\omega_3$.

---

### Extending to Points Not at the Primary Joints: The Auxiliary Point Method

For a coupler point $P$ (not located at $A$ or $B$), its velocity is found via:

$$\mathbf{v}_P = \mathbf{v}_A + \boldsymbol{\omega}_3 \times \mathbf{r}_{P/A}$$

**Key Points**

- [Confirmed] Because $\omega_3$ is already known (found in the previous step from segment $\overrightarrow{ab}$), $\mathbf{v}_{P/A}$ has both known magnitude ($\omega_3 \cdot r_{P/A}$) and known direction (perpendicular to $AP$) — this is a fully determined vector, unlike the earlier construction steps where only direction was initially known.
- [Confirmed] A widely used graphical shortcut for this step is that **triangle $abp$ on the velocity polygon is similar to triangle $ABP$ on the actual mechanism** (both triangles are related by the same rotation and scaling, since all points are rigidly fixed on the same coupler link) — this allows point $p$ to be located directly on the velocity polygon by constructing a triangle geometrically similar to the physical coupler triangle, without needing to separately compute $\omega_3 \cdot r_{P/A}$ and draw a new perpendicular line.

```mermaid
flowchart TD
    A["Points a, b already located on velocity polygon"] --> B["Coupler point P has known relationship to A, B: triangle ABP"]
    B --> C["Construct similar triangle abp on velocity polygon"]
    C --> D["Vector O_v-p = velocity of point P"]
```

---

### Velocity Analysis for the Slider-Crank Mechanism

For a slider-crank mechanism, the same general procedure applies, with one modification at the slider joint: since the slider moves along a **fixed straight-line path**, its absolute velocity direction is constrained to be **parallel to the sliding axis** (rather than perpendicular to a rotating link, as at a revolute joint).

**Procedure:**

1. Plot $\mathbf{v}_A$ (crank pin velocity) from the pole, exactly as before.
2. From the tip of $\mathbf{v}_A$, draw a line perpendicular to the connecting rod $AB$ (direction of $\mathbf{v}_{B/A}$).
3. From the pole, draw a line **parallel to the sliding axis** (direction of $\mathbf{v}_B$, the slider's absolute velocity).
4. The intersection gives point $b$, yielding both the slider's linear velocity ($\overrightarrow{O_vb}$) and the connecting rod's angular velocity (from $\overrightarrow{ab}/L_{AB}$).

---

### Velocity Polygon Method Compared to Other Techniques

| Aspect | Velocity Polygon (Relative Velocity Method) | Instantaneous Center Method | Analytical (Differentiated Loop Equation) Method |
| --- | --- | --- | --- |
| Output scope | Full velocity of every point analyzed (magnitude and direction) | Primarily angular velocity ratios between links | Full velocity of every joint variable, expressed algebraically |
| Construction basis | Sequential application of $\mathbf{v}_B = \mathbf{v}_A + \mathbf{v}_{B/A}$ | Kennedy's theorem and instant center location | Direct time-differentiation of the position loop-closure equation |
| Precision | Limited by drafting/measurement accuracy | Limited by drafting/measurement accuracy | Limited only by numerical solver precision |
| Speed for multiple configurations | Slow — full reconstruction needed per configuration | Slow — full reconstruction needed per configuration | Fast — direct evaluation once formulated |
| Extends to acceleration analysis | Yes — directly, via the analogous acceleration polygon | No — instant centers are a velocity-only concept | Yes — directly, via a second time-differentiation |
| Best suited for | Full graphical velocity determination; teaching; verification | Quick velocity ratio queries; gear/cam contact analysis | Final engineering analysis; simulation across full motion cycle |

**Key Points**

- [Confirmed] The velocity polygon method and the analytical differentiated-loop-equation method solve mathematically identical relationships and, absent construction/rounding error, produce identical numerical results — the two are the graphical and analytical realizations of the same underlying physics (see graphical versus analytical analysis methods for the general comparison).
- [Confirmed] Unlike the instant center method, the velocity polygon method extends naturally and directly to **acceleration analysis** via the analogous acceleration polygon, since the same relative-motion equation structure (now including centripetal and tangential terms) applies with only the addition of magnitude-known normal-acceleration vectors before the same perpendicular-direction construction logic for the tangential components.

**Related Topics**

- Absolute motion and relative motion
- The instantaneous center of velocity method
- The Kennedy Aronhold theorem
- Acceleration polygons and the relative acceleration method
- Coupler curve tracing and analysis
- Analytical position analysis using loop equations