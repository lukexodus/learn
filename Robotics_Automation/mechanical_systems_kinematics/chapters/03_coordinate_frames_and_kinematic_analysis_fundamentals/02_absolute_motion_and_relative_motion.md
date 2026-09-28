## Absolute Motion and Relative Motion

### Overview

**Absolute motion** describes the position, velocity, and acceleration of a point or body as measured relative to a fixed (inertial/ground) reference frame. **Relative motion** describes the same quantities measured with respect to another moving point or body. Nearly all practical kinematic analysis of mechanisms — linkages, gear trains, robotic manipulators — depends on systematically relating relative motion between adjacent links to absolute motion in the fixed frame, since most mechanisms are chains of bodies whose direct absolute motion is not immediately obvious, but whose relative motion at each joint is simple and known.

---

### Defining Absolute and Relative Motion

**Absolute position, velocity, acceleration** of point $P$: measured directly with respect to the fixed frame origin $O$, denoted $\mathbf{r}_P$, $\mathbf{v}_P$, $\mathbf{a}_P$ (no subscript needed beyond the point itself, since the fixed frame is implied).

**Relative position, velocity, acceleration** of point $B$ with respect to point $A$ (both potentially moving): denoted $\mathbf{r}_{B/A}$, $\mathbf{v}_{B/A}$, $\mathbf{a}_{B/A}$, read as "the position/velocity/acceleration of $B$ relative to $A$."

**Key Points**

- [Confirmed] Absolute motion can be understood as a special case of relative motion — specifically, motion relative to a fixed point (the origin of the inertial frame), which by definition has zero absolute velocity and acceleration itself.
- The relative position vector directly decomposes total position via vector addition: $\mathbf{r}_B = \mathbf{r}_A + \mathbf{r}_{B/A}$.

---

### The Relative Velocity Equation

Differentiating the position relation with respect to time gives the fundamental **relative velocity equation**:

$$\mathbf{v}_B = \mathbf{v}_A + \mathbf{v}_{B/A}$$

This states: the absolute velocity of $B$ equals the absolute velocity of $A$ plus the velocity of $B$ *as seen from* $A$.

**Case 1 — $A$ and $B$ are two points on the same rigid body:**

If $A$ and $B$ belong to the same rigid link rotating with angular velocity $\boldsymbol{\omega}$, the relative velocity term simplifies to a pure rotation contribution (no relative translation is possible within a rigid body):

$$\mathbf{v}_{B/A} = \boldsymbol{\omega} \times \mathbf{r}_{B/A}$$

giving the standard **rigid-body velocity equation**:

$$\mathbf{v}_B = \mathbf{v}_A + \boldsymbol{\omega} \times \mathbf{r}_{B/A}$$

**Case 2 — $A$ and $B$ are points on different, independently moving bodies (or a point sliding relative to a body):**

The relative velocity term $\mathbf{v}_{B/A}$ is not restricted to pure rotation and may include a translational sliding component — this is the case requiring the full moving-frame transport equation (with Coriolis terms) when $B$ slides relative to a rotating body $A$.

---

### The Relative Acceleration Equation

Differentiating the velocity relation gives the **relative acceleration equation**:

$$\mathbf{a}_B = \mathbf{a}_A + \mathbf{a}_{B/A}$$

**For two points on the same rigid body** (Case 1 above), the relative acceleration term expands into two distinct components:

$$\mathbf{a}_{B/A} = \dot{\boldsymbol{\omega}} \times \mathbf{r}_{B/A} + \boldsymbol{\omega} \times (\boldsymbol{\omega} \times \mathbf{r}_{B/A})$$

giving the full rigid-body acceleration equation:

$$\mathbf{a}_B = \mathbf{a}_A + \boldsymbol{\alpha} \times \mathbf{r}_{B/A} + \boldsymbol{\omega} \times (\boldsymbol{\omega} \times \mathbf{r}_{B/A})$$

where $\boldsymbol{\alpha} = \dot{\boldsymbol{\omega}}$ is angular acceleration. The two relative acceleration terms have direct physical meaning:

| Term | Name | Direction | Present When |
| --- | --- | --- | --- |
| $\boldsymbol{\alpha} \times \mathbf{r}_{B/A}$ | Tangential acceleration | Perpendicular to $\mathbf{r}_{B/A}$, in direction of rotation | Angular velocity $\omega$ is changing ($\alpha \neq 0$) |
| $\boldsymbol{\omega} \times (\boldsymbol{\omega} \times \mathbf{r}_{B/A})$ | Normal (centripetal) acceleration | Along $\mathbf{r}_{B/A}$, directed from $B$ toward $A$ | Angular velocity $\omega \neq 0$ (regardless of whether it's changing) |

```mermaid
flowchart TD
    A["v_B = v_A + omega x r_(B/A)"] --> B[Absolute velocity of point A]
    A --> C["Relative velocity term: rotation of rigid body"]
    D["a_B = a_A + alpha x r_(B/A) + omega x (omega x r_(B/A))"] --> E[Absolute acceleration of point A]
    D --> F[Tangential term - alpha changing]
    D --> G[Normal/centripetal term - always present if omega nonzero]
```

---

### Worked Example: Velocity Analysis of a Four-Bar Linkage

Consider a four-bar linkage with crank $O_2A$ rotating at known angular velocity $\omega_2$, connected via coupler $AB$ to rocker $O_4B$. Points $A$ and $B$ lie on different rigid links, so the relative velocity method is applied at each link boundary sequentially.

**Step 1 — Absolute velocity of point $A$** (point $A$ is on the crank, which rotates about fixed pivot $O_2$):

$$\mathbf{v}_A = \boldsymbol{\omega}_2 \times \mathbf{r}_{A/O_2}$$

Since $O_2$ is a fixed pivot, $\mathbf{v}_{O_2} = 0$, so $\mathbf{v}_A$ is fully determined directly from the known crank angular velocity — this is absolute motion, computed with no need for a separate relative-motion step.

**Step 2 — Relative velocity of $B$ with respect to $A$** (both $A$ and $B$ lie on the same rigid coupler link, which has unknown angular velocity $\omega_3$):

$$\mathbf{v}_B = \mathbf{v}_A + \boldsymbol{\omega}_3 \times \mathbf{r}_{B/A}$$

**Step 3 — Absolute velocity of $B$, independently expressed via the rocker** (point $B$ also lies on the rocker, rotating about fixed pivot $O_4$ with unknown $\omega_4$):

$$\mathbf{v}_B = \boldsymbol{\omega}_4 \times \mathbf{r}_{B/O_4}$$

**Step 4 — Solve simultaneously:** Equating the two expressions for $\mathbf{v}_B$ from Steps 2 and 3 gives a single vector equation with two unknown scalars ($\omega_3$ and $\omega_4$), solvable via a velocity polygon (graphical method) or direct vector/complex-number algebra (analytical method).

**Key Points**

- [Confirmed] This sequential relative-velocity approach — computing absolute velocity of a driven point directly, then chaining relative velocity equations link-by-link — is the standard method (the **relative velocity method**) for velocity analysis of any closed-loop linkage, and generalizes directly to acceleration analysis using the corresponding relative acceleration equation.
- [Confirmed] The graphical equivalent of this algebra is the **velocity polygon** (or **velocity vector diagram**), historically used before widespread computational tools and still valuable for building physical intuition about relative motion in linkages.

---

### Absolute vs. Relative Motion: Comparative Summary

| Aspect | Absolute Motion | Relative Motion |
| --- | --- | --- |
| Reference | Fixed/inertial frame | Another point or body (which may itself be moving) |
| Notation | $\mathbf{v}_P$, $\mathbf{a}_P$ (single subscript) | $\mathbf{v}_{B/A}$, $\mathbf{a}_{B/A}$ (relative subscript notation) |
| Directly known for | Points on links connected to the fixed frame (e.g., crank pivots) | Points connected within the same or an adjacent moving link |
| Computation method | Direct differentiation of position, or direct rotation formula about a fixed pivot | Rigid-body relative velocity/acceleration equations, or full transport equation with Coriolis terms if sliding is involved |
| Primary use in linkage analysis | Establishes the known "driving" motion (e.g., crank driven at constant $\omega$) | Propagates known motion through the chain to determine unknown link velocities/accelerations |

---

### Relation to Relative-Motion Analysis with Sliding Contact

When a point slides along a moving body (rather than being rigidly fixed to it, as in the four-bar example above), the relative velocity/acceleration equations must include the additional **Coriolis** and **sliding-relative** terms from the general moving-frame transport theorem:

$$\mathbf{v}_P = \mathbf{v}_{O'} + \boldsymbol{\omega} \times \mathbf{r}_{P/O'} + \mathbf{v}_{rel}$$



$$\mathbf{a}_P = \mathbf{a}_{O'} + \boldsymbol{\alpha} \times \mathbf{r}_{P/O'} + \boldsymbol{\omega} \times (\boldsymbol{\omega} \times \mathbf{r}_{P/O'}) + 2\boldsymbol{\omega} \times \mathbf{v}_{rel} + \mathbf{a}_{rel}$$

**Key Points**

- [Confirmed] The rigid-body relative motion equations presented above are the special case of these more general equations where $\mathbf{v}_{rel} = 0$ and $\mathbf{a}_{rel} = 0$ (no sliding, i.e., $B$ is rigidly attached to the same body as $A$) — this is precisely why the Coriolis term vanishes for two points on the same rigid link, but reappears whenever a slider, roller, or similar sliding contact is present in the mechanism, such as in slotted-lever quick-return mechanisms.

**Related Topics**

- Fixed frames and moving reference frames
- Coriolis and centripetal acceleration in rotating machinery
- Velocity polygons and instant center method
- Angular velocity and angular acceleration of rigid bodies
- Four-bar linkage velocity and acceleration analysis
- Denavit-Hartenberg convention and manipulator Jacobians