## Vector Representation of Link Position

### Overview

Representing the position of each link in a mechanism as a **vector** (rather than scalar coordinates alone) is the mathematical foundation that makes systematic kinematic analysis of linkages tractable. Vector representation allows link lengths, joint angles, and closure conditions to be expressed compactly, differentiated cleanly to obtain velocity and acceleration, and combined algebraically (via vector loop equations) to solve for unknown link positions in closed kinematic chains.

---

### Position Vectors and Link Vectors

A **position vector** $\mathbf{r}_P$ locates a point $P$ relative to a chosen origin (typically the fixed frame origin). A **link vector** represents an entire rigid link as a vector running from one of its joint centers to another, with magnitude equal to the link length and direction equal to the link's current orientation.

For a link of fixed length $L$ oriented at angle $\theta$ (measured from a reference axis, typically the positive $x$-axis) in the plane, the link vector is:

$$\mathbf{L} = L\cos\theta\,\hat{\mathbf{i}} + L\sin\theta\,\hat{\mathbf{j}}$$

**Key Points**

- [Confirmed] Because a rigid link has fixed length, its link vector has **constant magnitude** — only its direction $\theta$ can change with time, meaning $\dot{L} = 0$ always holds for a rigid link vector (this is what distinguishes a link vector from a general position vector, which can vary in both magnitude and direction).
- The link vector representation directly encodes the rigid-body constraint: representing a link as a fixed-length vector rotating about its angle $\theta$ is mathematically equivalent to stating "the distance between this link's two joint centers is constant," which is the fundamental definition of rigidity.

---

### Complex Number Notation (Planar Mechanisms)

For planar mechanism analysis, link vectors are very commonly represented using **complex exponential notation**, since it compactly encodes both magnitude and direction and simplifies differentiation:

$$\mathbf{L} = Le^{i\theta} = L(\cos\theta + i\sin\theta)$$

**Key Points**

- [Confirmed] This complex-exponential form is mathematically equivalent to standard 2D Cartesian vector notation ($L\cos\theta\,\hat{\mathbf{i}} + L\sin\theta\,\hat{\mathbf{j}}$) but is often preferred in planar linkage analysis because multiplying by $e^{i\theta}$ directly represents rotation, and differentiating $e^{i\theta}$ with respect to time automatically generates the correct perpendicular (rotated) velocity direction.
- The real part of the complex expression corresponds to the $x$-component; the imaginary part corresponds to the $y$-component.

**Differentiating a Link Vector — Deriving Velocity and Acceleration**

Since $L$ is constant for a rigid link but $\theta = \theta(t)$ varies with time, differentiating $\mathbf{L} = Le^{i\theta}$ with respect to time using the chain rule:

$$\dot{\mathbf{L}} = Li\dot{\theta}e^{i\theta} = iL\omega e^{i\theta}$$

where $\omega = \dot{\theta}$ is the link's angular velocity. Multiplying by $i$ in complex notation corresponds to a 90° counterclockwise rotation — so this expression states that the velocity of the link's endpoint (relative to its other endpoint) is perpendicular to the link, with magnitude $L\omega$, matching the standard rigid-body relation $\mathbf{v} = \boldsymbol{\omega} \times \mathbf{r}$.

Differentiating again for acceleration:

$$\ddot{\mathbf{L}} = iL\alpha e^{i\theta} + i^2L\omega^2e^{i\theta} = iL\alpha e^{i\theta} - L\omega^2 e^{i\theta}$$

This splits naturally into the **tangential component** ($iL\alpha e^{i\theta}$, perpendicular to the link, from angular acceleration $\alpha = \dot{\omega}$) and the **normal/centripetal component** ($-L\omega^2 e^{i\theta}$, directed back along the link toward the reference joint) — directly reproducing the rigid-body acceleration terms derived from vector cross-product notation.

```mermaid
flowchart TD
    A["Link Vector: L = L * e^(i*theta)"] --> B["Differentiate once: velocity"]
    B --> C["v = i*L*omega*e^(i*theta) - perpendicular to link"]
    A --> D["Differentiate twice: acceleration"]
    D --> E["Tangential term: i*L*alpha*e^(i*theta)"]
    D --> F["Normal/centripetal term: -L*omega^2*e^(i*theta)"]
```

---

### Vector Loop Equations for Closed Chains

For a closed kinematic chain (such as a four-bar linkage), the link vectors around the loop must sum to zero (or to a constant vector representing the fixed ground link), forming the **vector loop-closure equation** — the primary tool for position analysis of closed-loop mechanisms.

**Example: Four-Bar Linkage Loop Equation**

For a four-bar linkage with ground link $L_1$, crank $L_2$, coupler $L_3$, and rocker $L_4$, with all angles measured from the fixed $x$-axis:

$$L_2e^{i\theta_2} + L_3e^{i\theta_3} = L_1 + L_4e^{i\theta_4}$$

Expanding via Euler's formula ($e^{i\theta} = \cos\theta + i\sin\theta$) and separating real and imaginary parts yields two scalar equations:

$$L_2\cos\theta_2 + L_3\cos\theta_3 = L_1 + L_4\cos\theta_4$$



$$L_2\sin\theta_2 + L_3\sin\theta_3 = L_4\sin\theta_4$$

Given the input angle $\theta_2$ (the driven crank) and known link lengths $L_1, L_2, L_3, L_4$, these two simultaneous equations solve for the two unknown angles $\theta_3$ and $\theta_4$ — this is the standard **analytical position analysis** method for four-bar linkages, directly built from vector (link) representation.

**Key Points**

- [Confirmed] The vector loop equation approach generalizes directly to more complex single-loop and multi-loop mechanisms (six-bar linkages, slider-crank mechanisms) by writing one loop equation per independent closed loop in the chain, with the number of independent loops equal to $j - n + 1$ for a chain with $j$ joints and $n$ links.
- [Confirmed] For a **slider-crank mechanism**, the vector loop equation substitutes a variable-length link vector for the slider's linear position (since the slider's "link" has a fixed direction but variable length, the inverse situation from a rotating rigid link), e.g.: $L_2e^{i\theta_2} + L_3e^{i\theta_3} = d$, where $d$ is the slider's position along the fixed sliding axis.

---

### Position Vectors of Points on a Link (Not Just Joint-to-Joint Vectors)

Beyond representing an entire link end-to-end, vector representation also locates arbitrary points of interest **on** a link — such as the coupler point on a four-bar linkage's coupler link, used to trace coupler curves.

For a point $P$ on the coupler link, offset from joint $A$ by a fixed distance $L_{AP}$ at a fixed angle $\delta$ relative to the coupler link's own orientation $\theta_3$:

$$\mathbf{r}_P = \mathbf{r}_A + L_{AP}e^{i(\theta_3 + \delta)}$$

**Key Points**

- [Confirmed] Because $L_{AP}$ and $\delta$ are both fixed (the point's location relative to the rigid coupler link does not change), only $\theta_3$ varies with time, allowing the coupler point's absolute position, velocity, and acceleration to be computed directly once $\theta_3(t)$, $\omega_3(t)$, and $\alpha_3(t)$ are known from the loop-equation solution.
- This is the standard method used to generate **coupler curves** — the path traced by a point on the coupler link — used extensively in mechanism synthesis (e.g., straight-line linkages, dwell mechanisms).

---

### Cartesian Vector vs. Complex Number Representation — When to Use Each

| Representation | Best Suited For | Limitation |
| --- | --- | --- |
| Cartesian vectors ($\hat{\mathbf{i}}, \hat{\mathbf{j}}, \hat{\mathbf{k}}$) with cross products | Spatial (3D) mechanisms; general vector mechanics | More cumbersome for purely planar problems; cross products require care with sign conventions |
| Complex exponential ($Le^{i\theta}$) | Planar mechanisms exclusively | Does not extend to 3D — restricted to 2D motion only |
| Homogeneous transformation matrices (4×4) | Serial robotic manipulators, general 3D chains (D-H convention) | Higher computational/notational overhead for simple single-loop planar linkages |

**Key Points**

- [Confirmed] All three representations are mathematically consistent and yield identical numerical results for planar problems — the choice between complex-number and Cartesian-vector notation for planar linkage analysis is a matter of computational convenience and convention, not differing physical content.
- [Inference] Complex-number notation is commonly favored in classical mechanism-design textbooks and hand-calculation workflows specifically because differentiation of $e^{i\theta}$ is algebraically simpler than repeated cross-product expansion, though modern computational kinematic software commonly uses matrix-based (homogeneous transformation) representations internally regardless of the mechanism's planar or spatial nature.

**Related Topics**

- Absolute motion and relative motion
- Fixed frames and moving reference frames
- Vector loop-closure equations for four-bar and slider-crank mechanisms
- Coupler curve synthesis
- Denavit-Hartenberg convention and homogeneous transformations
- Angular velocity and angular acceleration of rigid bodies