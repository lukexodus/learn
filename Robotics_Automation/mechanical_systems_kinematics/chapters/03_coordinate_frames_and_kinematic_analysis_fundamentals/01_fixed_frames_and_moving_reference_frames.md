## Fixed Frames and Moving Reference Frames

### Overview

A **reference frame** is a coordinate system relative to which position, velocity, and acceleration of a point or body are measured. In kinematic analysis, every motion description is inherently frame-dependent: the same physical motion appears differently — sometimes trivially, sometimes with additional inertial terms — depending on whether it is observed from a **fixed (inertial) frame** or a **moving (non-inertial) frame**. Correctly distinguishing and relating these frames is foundational to analyzing linkages, rotating machinery, robotic manipulators, and vehicle dynamics.

---

### Fixed (Inertial) Reference Frames

A **fixed frame**, also called a **global**, **inertial**, or **ground frame**, is a coordinate system assumed to be stationary (or moving at constant velocity with no rotation) for the purposes of the analysis. In classical mechanics, an inertial frame is one in which Newton's first law holds without correction — a body with no net force experiences no acceleration as observed from that frame.

**Key Points**

- [Confirmed] In mechanism analysis, the fixed frame is conventionally attached to the **ground link** — the link designated as stationary once a kinematic chain becomes a mechanism (see kinematic inversions, where different link choices for "ground" redefine the fixed frame).
- [Confirmed] All absolute position, velocity, and acceleration values reported for a mechanism (e.g., "the end-effector moves at 2 m/s") are implicitly measured relative to the fixed frame unless otherwise stated.
- Strictly, no frame attached to the Earth's surface is perfectly inertial (Earth rotates and orbits), but for the vast majority of mechanism and machine kinematics problems, an Earth-fixed frame is treated as inertial to an excellent approximation, since the accelerations introduced by Earth's rotation are negligible compared to typical mechanism accelerations.

---

### Moving Reference Frames

A **moving frame**, also called a **body-fixed** or **local frame**, is a coordinate system attached to a moving link or body, translating and/or rotating along with it. Moving frames are essential when analyzing motion of a point relative to a body that is itself moving relative to the fixed frame — such as a point on a rotating link, or a slider moving along a rotating arm.

**Key Points**

- [Confirmed] A moving frame is fully described, at any instant, by its **origin position** relative to the fixed frame and its **orientation** (rotation matrix or angle) relative to the fixed frame — both of which are generally functions of time.
- Multiple moving frames can be nested in a serial chain (e.g., in a robotic manipulator, each link has its own body-fixed frame, and the D-H convention defines the transformation from each frame to the next).
- A moving frame is **non-inertial** whenever it accelerates or rotates relative to the fixed frame — this is precisely the condition under which "fictitious" (inertial pseudo-) accelerations such as Coriolis and centripetal terms appear when analyzing motion within that frame.

```mermaid
flowchart TD
    A[Fixed Global Frame - Ground Link] --> B[Moving Frame 1 - Link 1]
    B --> C[Moving Frame 2 - Link 2]
    C --> D[Moving Frame 3 - Link 3]
    D --> E[Point of Interest P]
    A -.absolute position/velocity of P.-> E
```

---

### The General Relative Motion Equation

The relationship between the motion of a point $P$ as observed from a fixed frame $O$ and from a moving frame $O'$ (with origin translating and axes rotating at angular velocity $\boldsymbol{\omega}$) is given by the **rigid-body transport theorem**.

**Position:**

$$\mathbf{r}_P = \mathbf{r}_{O'} + \mathbf{r}_{P/O'}$$

where $\mathbf{r}_{O'}$ is the position of the moving frame's origin relative to the fixed frame, and $\mathbf{r}_{P/O'}$ is the position of $P$ relative to the moving frame's origin.

**Velocity (the key relative-motion equation):**

$$\mathbf{v}_P = \mathbf{v}_{O'} + \boldsymbol{\omega} \times \mathbf{r}_{P/O'} + \mathbf{v}_{rel}$$

where:

- $\mathbf{v}_{O'}$ = velocity of the moving frame's origin relative to the fixed frame
- $\boldsymbol{\omega} \times \mathbf{r}_{P/O'}$ = velocity contribution due to the moving frame's rotation
- $\mathbf{v}_{rel}$ = velocity of $P$ *as measured within* the moving frame (i.e., relative to the moving frame itself)

**Acceleration (including the Coriolis term):**

$$\mathbf{a}_P = \mathbf{a}_{O'} + \dot{\boldsymbol{\omega}} \times \mathbf{r}_{P/O'} + \boldsymbol{\omega} \times (\boldsymbol{\omega} \times \mathbf{r}_{P/O'}) + 2\boldsymbol{\omega} \times \mathbf{v}_{rel} + \mathbf{a}_{rel}$$

**Key Points**

- [Confirmed] The term $2\boldsymbol{\omega} \times \mathbf{v}_{rel}$ is the **Coriolis acceleration**, which arises specifically when a point moves (has nonzero $\mathbf{v}_{rel}$) *relative to* a frame that is itself rotating ($\boldsymbol{\omega} \neq 0$) — it vanishes if either the frame is non-rotating or the point is stationary relative to the moving frame.
- [Confirmed] The term $\boldsymbol{\omega} \times (\boldsymbol{\omega} \times \mathbf{r}_{P/O'})$ is the **centripetal acceleration**, directed toward the axis of rotation, present whenever the moving frame rotates and $P$ has nonzero position relative to that frame's origin.
- $\dot{\boldsymbol{\omega}} \times \mathbf{r}_{P/O'}$ is the **tangential (angular acceleration) term**, present only when the moving frame's rotation rate is itself changing.

---

### Example: Slider on a Rotating Arm

A classic application illustrating why the fixed/moving frame distinction matters: a slider moves outward along a rotating arm at constant relative speed $\dot{r}$, while the arm rotates at constant angular velocity $\omega$ (no angular acceleration, so $\dot{\omega}=0$).

Using a moving (rotating) reference frame attached to the arm, with $r$ as the slider's radial distance from the pivot:

$$\mathbf{v}_P = \dot{r}\,\hat{\mathbf{e}}_r + r\omega\,\hat{\mathbf{e}}_\theta$$



$$\mathbf{a}_P = \left(\ddot{r} - r\omega^2\right)\hat{\mathbf{e}}_r + \left(2\dot{r}\omega\right)\hat{\mathbf{e}}_\theta$$

Here, $-r\omega^2$ is the centripetal term and $2\dot{r}\omega$ is the Coriolis term — **both terms exist purely because the analysis frame (attached to the rotating arm) is non-inertial**; if the same slider's absolute motion were instead computed directly in the fixed frame using $x = r\cos\theta$, $y = r\sin\theta$ and differentiating directly, the identical acceleration components would emerge automatically, without needing to separately identify "Coriolis" and "centripetal" as distinct named terms — they are artifacts of the frame decomposition, not extra physical forces.

**Key Points**

- [Confirmed] Slotted-lever and Whitworth quick-return mechanisms (crank-slotted-arm designs) are directly analyzed using this rotating-frame formulation, since they physically contain a slider translating along a rotating link.

---

### Choosing Between Fixed and Moving Frame Analysis

| Consideration | Favors Fixed-Frame Analysis | Favors Moving-Frame Analysis |
| --- | --- | --- |
| Point moves relative to a rotating/translating body | No | Yes — required when relative motion within a moving body must be tracked |
| Simplicity of describing constraint | Simple for points rigidly attached to a single link | Simpler for points sliding/moving *within* a rotating or translating link |
| Need for Coriolis/centripetal terms | Not applicable if using fixed-frame coordinates throughout (terms appear automatically upon differentiation, not as separate named quantities) | Terms must be explicitly included when the transport theorem is applied |
| Multi-link serial chains (robotics) | Impractical for many links (requires expressing every link's motion directly in global coordinates) | Standard approach — each link has its own body-fixed frame; D-H transformations chain them to the fixed base frame |

---

### Application in Robotic Manipulator Kinematics

In serial robotic manipulators, each link $i$ has an associated moving (body-fixed) frame, and the **Denavit-Hartenberg (D-H) convention** systematically defines the transform $^{i-1}T_i$ relating frame $i$ to frame $i-1$. The end-effector's pose relative to the fixed base frame is obtained by chaining these transforms:

$$^{0}T_n = \,^{0}T_1\,^{1}T_2 \cdots\, ^{n-1}T_n$$

**Key Points**

- [Confirmed] This chained-transform approach is a direct, structured application of the fixed-frame/moving-frame relationship: frame 0 is the fixed (base) frame, and each subsequent frame $i$ is a moving frame whose position and orientation relative to frame $i-1$ is parameterized by that joint's variable ($\theta_i$ for revolute, $d_i$ for prismatic).
- Manipulator **Jacobian** matrices, which relate joint velocities to end-effector velocity, are derived by systematically applying the moving-frame velocity transport equation across the entire chain — making the fixed/moving frame distinction not just a conceptual tool but the direct computational basis of robot velocity kinematics.

**Related Topics**

- Denavit-Hartenberg convention and homogeneous transformations
- Coriolis and centripetal acceleration in rotating machinery
- Velocity and acceleration analysis of linkages (relative velocity method)
- Manipulator Jacobian matrices
- Quick-return mechanisms (Whitworth, slotted-lever)
- Angular velocity and angular acceleration of rigid bodies