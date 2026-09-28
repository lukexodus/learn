## Relative Acceleration Method

### Overview

The **relative acceleration method** determines the linear and angular accelerations of every link in a mechanism by systematically applying the fundamental relative acceleration equation, moving link-by-link through the kinematic chain — directly paralleling the relative velocity method, but extending the analysis one differentiation order further. Because acceleration involves an additional derivative beyond velocity, the relative acceleration equation contains an extra term (the centripetal/normal component) not present in the velocity equation, requiring more careful construction whether performed graphically (via an acceleration polygon) or analytically.

---

### The Governing Equation

For two points $A$ and $B$ located on the **same rigid link**, rotating with angular velocity $\omega$ and angular acceleration $\alpha = \dot\omega$, the relative acceleration equation is (see absolute motion and relative motion for the full derivation):

$$\mathbf{a}_B = \mathbf{a}_A + \boldsymbol{\alpha} \times \mathbf{r}_{B/A} + \boldsymbol{\omega} \times (\boldsymbol{\omega} \times \mathbf{r}_{B/A})$$

This is conventionally split into two named relative acceleration components:

$$\mathbf{a}_{B/A}^{t} = \boldsymbol{\alpha} \times \mathbf{r}_{B/A} \qquad \text{(tangential component)}$$



$$\mathbf{a}_{B/A}^{n} = \boldsymbol{\omega} \times (\boldsymbol{\omega} \times \mathbf{r}_{B/A}) = -\omega^2\mathbf{r}_{B/A} \qquad \text{(normal/centripetal component)}$$

**Key Points**

- [Confirmed] The **normal component** has magnitude $\omega^2 \cdot r_{B/A}$ and is always directed **along the link**, from $B$ toward $A$ (i.e., toward the center of the link's rotation) — critically, this component's magnitude is fully known **as soon as $\omega$ is known** from the prior velocity analysis, with no dependence on $\alpha$ at all.
- [Confirmed] The **tangential component** has magnitude $\alpha \cdot r_{B/A}$ and is directed **perpendicular to the link** — its magnitude is generally unknown until the acceleration analysis is solved, since $\alpha$ (angular acceleration) is typically among the unknowns being sought.
- This asymmetry — normal component known immediately, tangential component unknown until solved — is the central structural feature that shapes the entire relative acceleration method, both graphically and analytically: the normal components can always be drawn/computed first, while only the tangential components require the final simultaneous-equation or intersection step.

```mermaid
flowchart TD
    A["a_B = a_A + alpha x r_(B/A) + omega x (omega x r_(B/A))"] --> B["Normal component: magnitude = omega^2 * r, direction along link toward A"]
    A --> C["Tangential component: magnitude = alpha * r (unknown), direction perpendicular to link"]
    B --> D[Known immediately once omega is known from velocity analysis]
    C --> E[Requires solving the acceleration equation - unknown until determined]
```

---

### Prerequisite: Velocity Analysis Must Precede Acceleration Analysis

**Key Points**

- [Confirmed] The relative acceleration method **cannot** be applied until the corresponding relative velocity method (or an equivalent velocity analysis) has already determined every link's angular velocity $\omega$ — this is because the normal/centripetal acceleration term depends directly on $\omega^2$, making velocity results a hard prerequisite input to acceleration analysis, not an independent parallel calculation.
- This sequential dependency (position → velocity → acceleration, each building on the previous) is a general feature of mechanism kinematic analysis regardless of whether graphical or analytical methods are used, and mirrors the same sequential structure seen in analytical velocity analysis by differentiation, which itself requires the position solution as a prerequisite.

---

### Analytical (Differentiation) Form of the Relative Acceleration Method

Differentiating the velocity loop equation once more with respect to time (see analytical velocity analysis by differentiation for the velocity-level derivation) produces the **acceleration loop equation**. For a four-bar linkage:

$$\left(i\alpha_2 - \omega_2^2\right)L_2e^{i\theta_2} + \left(i\alpha_3 - \omega_3^2\right)L_3e^{i\theta_3} - \left(i\alpha_4 - \omega_4^2\right)L_4e^{i\theta_4} = 0$$

**Key Points**

- [Confirmed] Separating this into real and imaginary parts produces two scalar equations that are **linear in the unknown angular accelerations** $\alpha_3$ and $\alpha_4$ (since $\theta_2, \theta_3, \theta_4, \omega_2, \omega_3, \omega_4$, and the driven input $\alpha_2$ are all already known from the prior position and velocity analyses) — exactly paralleling the linearity of the velocity loop equation, and solvable via the same matrix/Cramer's-rule approach.
- [Confirmed] The coefficient matrix of this linear system in $(\alpha_3, \alpha_4)$ is **identical** to the coefficient matrix used for solving $(\omega_3, \omega_4)$ in the velocity loop equation — both derive from the same underlying Jacobian of the position loop-closure constraint, evaluated at the same configuration; only the right-hand-side vector differs (the velocity system's right-hand side involves $\omega_2$ terms, while the acceleration system's right-hand side involves both $\alpha_2$ and $\omega^2$ terms from all three links).

---

### Graphical Form: Constructing the Acceleration Polygon

The acceleration polygon parallels the velocity polygon's construction (see relative velocity method and velocity polygons), starting from a pole point $O_a$ representing all points of zero absolute acceleration (fixed pivots, assuming the ground link itself is not accelerating).

**Step 1 — Plot the known input acceleration.** For a crank driven at known $\omega_2$ and $\alpha_2$, the crank pin $A$'s total acceleration has both normal and tangential components relative to fixed pivot $O_2$:

$$a_A^n = \omega_2^2 L_2 \quad \text{(directed from } A \text{ toward } O_2\text{)}, \qquad a_A^t = \alpha_2 L_2 \quad \text{(perpendicular to crank)}$$

Both components are fully known (since $\omega_2$ and $\alpha_2$ are the specified driven input), so vector $\overrightarrow{O_aA}$ is drawn directly as the sum of these two known vectors.

**Step 2 — Draw the known normal component for the next link.** For coupler $AB$: draw the normal component $a_{B/A}^n = \omega_3^2 L_3$ (magnitude known, since $\omega_3$ was already found from velocity analysis), directed from $B$ toward $A$, starting from the tip of $\overrightarrow{O_aA}$.

**Step 3 — Draw the unknown-magnitude tangential direction line.** From the tip of the vector drawn in Step 2, draw a line perpendicular to coupler $AB$ (the direction of $a_{B/A}^t$; magnitude still unknown, since $\alpha_3$ is not yet determined).

**Step 4 — Repeat Steps 2–3 from the ground/rocker side.** Draw the known normal component $a_B^n = \omega_4^2 L_4$ from the pole $O_a$ (directed from $B$ toward $O_4$), then draw a line perpendicular to rocker $O_4B$ from the tip of that vector (the direction of $a_B^t$; magnitude unknown).

**Step 5 — Locate point $b$ by intersection.** The intersection of the two perpendicular direction lines (from Steps 3 and 4) gives point $b$, resolving both unknown tangential magnitudes simultaneously, and yielding $\overrightarrow{O_ab} = \mathbf{a}_B$ directly.

```mermaid
flowchart TD
    A["Pole O_a represents zero acceleration (fixed points)"] --> B["Draw a_A: known normal + tangential components from crank alpha2, omega2"]
    B --> C["From tip of a_A, draw known normal component of a_B/A (omega3^2 * L3)"]
    C --> D["From tip of that, draw line perpendicular to AB (unknown tangential direction)"]
    B --> E["From pole, draw known normal component of a_B (omega4^2 * L4)"]
    E --> F["From tip of that, draw line perpendicular to O4-B (unknown tangential direction)"]
    D --> G[Intersection locates point b]
    F --> G
    G --> H["O_a-b vector = a_B"]
```

---

### Recovering Angular Accelerations

Once the tangential relative acceleration vectors are resolved from the polygon (or from the analytical linear solve), angular accelerations follow directly:

$$\alpha_3 = \frac{a_{B/A}^t}{L_{AB}}, \qquad \alpha_4 = \frac{a_B^t}{L_{O_4B}}$$

**Key Points**

- [Confirmed] As with the velocity polygon method, the rotational **sense** (clockwise or counterclockwise) of each angular acceleration must be determined by inspecting the direction of the corresponding tangential vector on the polygon relative to its link, then transferring that sense back to the physical mechanism — a step requiring the same care as in velocity analysis.
- The **similar-triangle shortcut** used for finding coupler-point velocities (see relative velocity method and velocity polygons) extends directly to acceleration: once $\alpha_3$ (and $\omega_3$) are known, a coupler point $P$'s acceleration can be found by constructing triangle $abp$ on the acceleration polygon similar to the physical triangle $ABP$, since the full acceleration vector (normal + tangential) transforms consistently under the same rigid-body relationship.

---

### The Coriolis Acceleration Term: Sliding Contact Cases

**Key Points**

- [Confirmed] When a point **slides** relative to a rotating body (rather than being rigidly fixed to it) — as occurs at the slotted-arm joint of a Whitworth quick-return mechanism, or the follower-cam contact of certain cam mechanisms — the full relative acceleration equation requires an **additional Coriolis term**, $2\boldsymbol{\omega} \times \mathbf{v}_{rel}$ (see fixed frames and moving reference frames for the full transport-theorem derivation), on top of the normal and tangential components already discussed.
- [Confirmed] The Coriolis term's magnitude, $2\omega v_{rel}$, is directed perpendicular to $\mathbf{v}_{rel}$ (i.e., perpendicular to the direction of sliding, in the plane of motion) — like the normal/centripetal term, this component's magnitude is **fully known** once $\omega$ and $v_{rel}$ are both established from the prior velocity analysis, so it can be drawn/computed alongside the other known components before resolving the remaining unknown tangential-direction vector.

---

### Relative Acceleration Method Compared to Alternatives

| Aspect | Relative Acceleration Method (Graphical Polygon) | Analytical Differentiation Method |
| --- | --- | --- |
| Prerequisite | Full velocity analysis (angular velocities) must be completed first | Full position and velocity analysis (analytical) must be completed first |
| Known components | Normal/centripetal (and Coriolis, if sliding) components known directly from prior $\omega$ results | Same — coefficient matrix built from known $\theta, \omega$ values |
| Unknown components | Tangential components, resolved via line intersection | Angular accelerations $\alpha$, resolved via linear system solution |
| Precision | Limited by drafting/measurement accuracy | Limited only by numerical solver precision |
| Best suited for | Single-configuration verification, teaching, building physical intuition for centripetal/tangential/Coriolis distinctions | Full motion-cycle simulation, repeated evaluation, computational design work |

**Related Topics**

- Absolute motion and relative motion
- Relative velocity method and velocity polygons
- Analytical velocity analysis by differentiation
- Coriolis and centripetal acceleration in rotating machinery
- Toggle positions and limit positions
- Fixed frames and moving reference frames