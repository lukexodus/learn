## Coriolis Acceleration in Sliding Contact

### Overview

**Coriolis acceleration** is an additional acceleration term that arises whenever a point moves (slides) relative to a reference frame that is itself rotating. In mechanism kinematics, this occurs specifically at **sliding contact joints on rotating members** — a slider moving along a rotating slotted arm, a follower sliding relative to a rotating cam, or any prismatic pair mounted on a link that is itself rotating. Unlike the normal and tangential acceleration components (which apply to points rigidly fixed to a rotating body), Coriolis acceleration is unique to the case where relative sliding motion is combined with frame rotation, and omitting it is one of the most common sources of error in acceleration analysis of mechanisms containing sliding joints.

---

### Origin of the Coriolis Term

Recall the general acceleration transport equation relating a point $P$'s absolute acceleration to its motion as observed within a rotating reference frame (see fixed frames and moving reference frames):

$$\mathbf{a}_P = \mathbf{a}_{O'} + \dot{\boldsymbol{\omega}} \times \mathbf{r}_{P/O'} + \boldsymbol{\omega} \times (\boldsymbol{\omega} \times \mathbf{r}_{P/O'}) + 2\boldsymbol{\omega} \times \mathbf{v}_{rel} + \mathbf{a}_{rel}$$

The **Coriolis acceleration** is the fourth term:

$$\mathbf{a}_{cor} = 2\boldsymbol{\omega} \times \mathbf{v}_{rel}$$

**Key Points**

- [Confirmed] This term arises specifically because **two independent effects couple together**: the reference frame's rotation ($\boldsymbol{\omega}$) and the point's motion relative to that frame ($\mathbf{v}_{rel}$). If either factor is zero — the frame is not rotating, or the point is not sliding relative to the frame — the Coriolis term vanishes entirely.
- [Confirmed] The Coriolis term is **not** the same as the tangential acceleration term ($\dot{\boldsymbol{\omega}} \times \mathbf{r}_{P/O'}$, which depends on angular acceleration and radial position) nor the normal/centripetal term ($\boldsymbol{\omega} \times (\boldsymbol{\omega} \times \mathbf{r}_{P/O'})$, which depends on angular velocity and radial position) — it is a distinct, independent contribution that must be added on top of both.
- The factor of **2** in the Coriolis term is not arbitrary: it arises mathematically because there are two separate physical contributions that both produce identical Coriolis-type terms upon careful derivation — one from the changing direction of $\mathbf{v}_{rel}$ as the frame rotates, and one from the changing magnitude of the rotational velocity contribution as the point's relative position changes — and these two contributions combine additively.

---

### Magnitude and Direction

$$a_{cor} = 2\omega \, v_{rel}$$

The direction of $\mathbf{a}_{cor}$ is obtained by rotating $\mathbf{v}_{rel}$ by 90° in the sense of $\boldsymbol{\omega}$'s rotation (i.e., perpendicular to $\mathbf{v}_{rel}$, in the plane of motion for planar problems).

**Key Points**

- [Confirmed] Because both $\omega$ (from prior velocity analysis of the rotating link) and $v_{rel}$ (the sliding speed relative to that link, also generally known from the velocity-level analysis) are established **before** acceleration analysis begins, the Coriolis term's magnitude and direction are **fully known** at the point in the analysis where acceleration is being solved — placing it in the same category as the normal/centripetal term (known immediately) rather than the tangential term (unknown until solved), as established in normal and tangential acceleration components.
- [Confirmed] This "known in advance" property means that, in both the graphical acceleration polygon method and the analytical differentiation method, the Coriolis vector can be drawn or included directly as a known quantity, with only the associated tangential acceleration component of the sliding link remaining as the genuinely unknown quantity to be solved for.

```mermaid
flowchart TD
    A["Coriolis acceleration: a_cor = 2 * omega x v_rel"] --> B[Requires BOTH frame rotation omega AND relative sliding v_rel]
    B --> C{Either omega = 0 or v_rel = 0?}
    C -->|Yes| D[Coriolis term vanishes]
    C -->|No, both nonzero| E["Magnitude = 2*omega*v_rel, known from prior velocity analysis"]
    E --> F[Direction: v_rel rotated 90 degrees in sense of omega]
```

---

### Canonical Example: The Slotted-Arm (Whitworth-Type) Mechanism

Consider a slider (pin) constrained to move within a slot in a rotating arm, while the arm itself rotates about a fixed pivot at angular velocity $\omega$ and angular acceleration $\alpha$ — the defining kinematic arrangement of Whitworth quick-return mechanisms and slotted-lever mechanisms (see inversions of kinematic chains).

Using polar coordinates with $r$ as the slider's distance along the slot from the pivot, and $\dot r$, $\ddot r$ as its relative sliding velocity and acceleration along the slot:

$$\mathbf{a}_P = \left(\ddot r - r\omega^2\right)\hat{\mathbf{e}}_r + \left(r\alpha + 2\dot r\,\omega\right)\hat{\mathbf{e}}_\theta$$

**Key Points**

- [Confirmed] The term $2\dot r\,\omega$ appearing in the tangential ($\hat{\mathbf{e}}_\theta$) direction is exactly the Coriolis acceleration for this configuration, with $v_{rel} = \dot r$ (the sliding speed along the slot) and $\omega$ the arm's rotation rate.
- [Confirmed] This term exists **regardless of whether the arm's angular velocity is constant or changing** ($\alpha = 0$ or not) — it depends only on the *product* of $\omega$ and $\dot r$, meaning even a slot rotating at constant angular velocity produces a nonzero Coriolis acceleration on a slider that is actively sliding along that slot at that instant.
- [Confirmed] A common conceptual error is to assume that if the slider is momentarily at its position of maximum or minimum radial extent (a point where the radial acceleration might seem to dominate), the Coriolis term can be neglected — this is incorrect, since the Coriolis term depends on $\dot r$ (sliding *velocity*, not radial position), and is generally still present at essentially any configuration where the slider has nonzero sliding speed relative to the rotating arm.

---

### Practical Sources of Coriolis Acceleration in Mechanisms

| Mechanism Type | Sliding Element | Rotating Frame | Where Coriolis Term Applies |
| --- | --- | --- | --- |
| Whitworth quick-return mechanism | Sliding block/pin in the slotted rotating arm | The rotating arm itself | At the pin-slot sliding contact |
| Slotted-lever shaper mechanism | Sliding block in the oscillating slotted lever | The oscillating (rotating) lever | At the sliding block contact |
| Scotch yoke mechanism | Sliding pin within the yoke's slot | The rotating crank pin's circular path relative to the sliding yoke frame | At the pin-yoke contact, depending on which frame is chosen for analysis |
| Rotating machinery with radially-sliding components (e.g., some centrifugal governor mechanisms) | Radially sliding mass or weight | The rotating shaft/frame | At the sliding mass, as it moves radially while the whole assembly rotates |

**Key Points**

- [Confirmed] In every case listed, the common structural feature is a **prismatic (sliding) pair mounted on or within a rotating body** — this is the general geometric signature that signals a Coriolis term must be included in the acceleration analysis; a purely revolute-jointed chain (like a standard four-bar linkage with no sliding joints) never requires a Coriolis term, since the relative acceleration method for rigid-body-only chains reduces to just the normal and tangential components.

---

### Coriolis Acceleration in the Acceleration Polygon Method

**Key Points**

- [Confirmed] When constructing an acceleration polygon (see relative acceleration method) for a mechanism containing a sliding joint on a rotating link, the Coriolis component must be added as an additional **known vector** (magnitude $2\omega v_{rel}$, direction perpendicular to $v_{rel}$) at the appropriate point in the vector chain, alongside the already-known normal component — only the remaining tangential-direction line (representing the still-unknown relative acceleration along the sliding direction, $\ddot r$, or the unknown angular acceleration of the arm) is left to be resolved by intersection.
- [Confirmed] Omitting the Coriolis vector from an acceleration polygon for a mechanism with sliding contact on a rotating member produces a **systematically incorrect** result — this is not a minor approximation error but a fundamentally missing term in the vector equation, since the Coriolis contribution is not small relative to the other terms in typical mechanism operating ranges (unlike, for example, some higher-order effects that might reasonably be neglected as small perturbations).

```mermaid
flowchart TD
    A[Mechanism has sliding joint on a rotating link] --> B[Compute known normal/centripetal component]
    A --> C["Compute known Coriolis component: 2*omega*v_rel"]
    B --> D[Add both known vectors to acceleration polygon]
    C --> D
    D --> E[Draw remaining unknown tangential-direction line]
    E --> F[Resolve by intersection with corresponding line from other side of loop]
```

---

### Distinguishing Coriolis Acceleration from Centripetal Acceleration

| Aspect | Centripetal (Normal) Acceleration | Coriolis Acceleration |
| --- | --- | --- |
| Formula | $-\omega^2\mathbf{r}$ | $2\boldsymbol{\omega}\times\mathbf{v}_{rel}$ |
| Requires | Rotation ($\omega \neq 0$) and nonzero radial position | Rotation ($\omega \neq 0$) **and** relative sliding ($v_{rel} \neq 0$) |
| Present for a point rigidly fixed to a rotating body | Yes (as long as $\omega \neq 0$) | No (since $v_{rel} = 0$ for a rigidly fixed point by definition) |
| Present for a point sliding along a non-rotating straight guide | No (guide is not rotating, so $\omega = 0$) | No |
| Present for a point sliding along a rotating guide/slot | Yes (contributes to normal-direction term via the guide's own rotation) | Yes — this is precisely the case where the Coriolis term appears |

**Key Points**

- [Confirmed] This comparison highlights that Coriolis acceleration is specifically the term that distinguishes a **sliding-on-a-rotating-body** kinematic case from either a purely rigid-body-rotation case (only normal and tangential terms) or a purely translating-sliding case (no rotational terms at all) — it is the unique signature of the combined rotation-plus-sliding condition.

**Related Topics**

- Relative acceleration method
- Normal and tangential acceleration components
- Fixed frames and moving reference frames
- Inversions of kinematic chains (Whitworth quick-return mechanism)
- Absolute motion and relative motion
- Analytical velocity analysis by differentiation