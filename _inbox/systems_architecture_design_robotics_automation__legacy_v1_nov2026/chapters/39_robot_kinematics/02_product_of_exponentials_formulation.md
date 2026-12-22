## Product of Exponentials Formulation

### Overview

The **Product of Exponentials (POE) formulation** expresses the forward kinematics of an open-chain robot as an ordered product of matrix exponentials, one per joint, multiplied by a constant matrix $M$ that records the end-effector pose when every joint variable is zero. It was introduced for robot kinematics by Brockett (1984) and is developed in detail in Murray, Li and Sastry (1994) and in Lynch and Park, *Modern Robotics* (2017).

Refresher on the underlying objects: a **rigid-body pose** is an element of the Special Euclidean group $SE(3)$, represented by a $4 \times 4$ homogeneous transformation matrix

$$T = \begin{bmatrix} R & p \\ \mathbf{0}^\top & 1 \end{bmatrix}, \qquad R \in SO(3),\; p \in \mathbb{R}^3$$

and the **forward kinematics (FK)** problem asks for the pose $T(\theta)$ of the end-effector given the joint vector $\theta = (\theta_1, \dots, \theta_n)$. The Denavit-Hartenberg (DH) method, a common alternative, assigns one coordinate frame per link and describes each link-to-link transform with four parameters. POE needs only two frames: a fixed **space frame** $\{s\}$ and an **end-effector (body) frame** $\{b\}$.

**Key Points**

- The POE space form is $T(\theta) = e^{[\mathcal{S}_1]\theta_1}\,e^{[\mathcal{S}_2]\theta_2}\cdots e^{[\mathcal{S}_n]\theta_n}\,M$.
- Each $\mathcal{S}_i \in \mathbb{R}^6$ is the **screw axis** of joint $i$, written in the fixed space frame with the robot at its home (zero) configuration.
- Only two frames are needed. No per-link frame assignment rules exist, so there is no equivalent of the DH constraints (DH1, DH2) and no index-shift ambiguity.
- The **body form** $T(\theta) = M\,e^{[\mathcal{B}_1]\theta_1}\cdots e^{[\mathcal{B}_n]\theta_n}$ uses screw axes expressed in the end-effector frame. The two forms are mathematically identical and are related by $\mathcal{B}_i = [\mathrm{Ad}_{M^{-1}}]\,\mathcal{S}_i$.
- Revolute, prismatic, and helical joints are all handled by the same formula. Only the screw axis differs.
- The Jacobian, singularity analysis, and Newton-Raphson inverse kinematics follow naturally from the same objects (twists, adjoints, matrix exponentials and logarithms).
- Library conventions differ (for example the order of angular and linear components of a 6-vector, and whether screw axes are stored as rows or columns). Always check the convention of the library or source in use.

### Mathematical Foundations

#### Rotations and the Lie Algebra $\mathfrak{so}(3)$

The cross product with a vector $\omega = (\omega_1, \omega_2, \omega_3)$ is a linear map represented by a skew-symmetric matrix:

$$[\omega] = \begin{bmatrix} 0 & -\omega_3 & \omega_2 \\ \omega_3 & 0 & -\omega_1 \\ -\omega_2 & \omega_1 & 0 \end{bmatrix}, \qquad [\omega]\,x = \omega \times x$$

For a unit axis $\hat\omega$ and angle $\theta$, the matrix exponential has the closed form known as **Rodrigues' formula**:

$$e^{[\hat\omega]\theta} = I + \sin\theta\,[\hat\omega] + (1-\cos\theta)\,[\hat\omega]^2 \in SO(3)$$

This is the rotation by $\theta$ about the axis $\hat\omega$.

#### Twists and the Lie Algebra $\mathfrak{se}(3)$

A **spatial velocity (twist)** is $\mathcal{V} = (\omega, v) \in \mathbb{R}^6$ with angular part $\omega$ and linear part $v$. Its matrix form is

$$[\mathcal{V}] = \begin{bmatrix} [\omega] & v \\ \mathbf{0}^\top & 0 \end{bmatrix} \in \mathfrak{se}(3)$$

#### Screw Axes

A **screw axis** is a normalized twist, written $\mathcal{S} = (\omega, v)$, with either:

- $\lVert\omega\rVert = 1$ (rotation component present), or
- $\omega = \mathbf{0}$ and $\lVert v\rVert = 1$ (pure translation).

Geometrically, a screw axis is a line in space, a **pitch** $h$ (translation per radian of rotation), and a direction. If $\hat\omega$ is the unit direction of the line and $q$ is any point on the line, then

$$\mathcal{S} = \begin{bmatrix} \hat\omega \\ v \end{bmatrix}, \qquad v = -\hat\omega \times q + h\,\hat\omega$$

The term $-\hat\omega \times q$ is the linear velocity of the point of the moving body that is momentarily at the origin of $\{s\}$ when the body rotates at unit rate about the line. It is not the velocity of the point $q$, which is zero.

| Joint type | $\omega$ | $v$ | $\theta$ means |
| --- | --- | --- | --- |
| Revolute | unit axis direction $\hat\omega$ | $-\hat\omega \times q$ | Rotation angle (rad) |
| Prismatic | $\mathbf{0}$ | unit sliding direction $\hat v$ | Translation distance (length) |
| Helical (pitch $h$) | unit axis direction $\hat\omega$ | $-\hat\omega \times q + h\hat\omega$ | Rotation angle; translation is $h\theta$ |

By **Chasles-Mozzi theorem**, every rigid-body displacement can be realized as a screw motion, which is why $e^{[\mathcal{S}]\theta}$ can represent any $SE(3)$ element for a suitable $\mathcal{S}$ and $\theta$.

#### Matrix Exponential on $\mathfrak{se}(3)$

For a screw axis $\mathcal{S} = (\omega, v)$ and scalar $\theta$:

**Case $\lVert\omega\rVert = 1$:**

$$e^{[\mathcal{S}]\theta} = \begin{bmatrix} e^{[\omega]\theta} & \left(I\theta + (1-\cos\theta)[\omega] + (\theta - \sin\theta)[\omega]^2\right)v \\ \mathbf{0}^\top & 1 \end{bmatrix}$$

**Case $\omega = \mathbf{0}$, $\lVert v\rVert = 1$:**

$$e^{[\mathcal{S}]\theta} = \begin{bmatrix} I & v\theta \\ \mathbf{0}^\top & 1 \end{bmatrix}$$

The matrix $e^{[\mathcal{S}]\theta}$ is the rigid displacement obtained by following the screw motion defined by $\mathcal{S}$ for "distance" $\theta$.

#### Matrix Logarithm

The inverse operation recovers $(\mathcal{S}, \theta)$ from a given $T = (R, p)$:

- If $R = I$: $\omega = \mathbf{0}$, $v = p/\lVert p\rVert$, $\theta = \lVert p\rVert$.
- Otherwise, $\theta = \arccos\!\left(\tfrac{\operatorname{tr}R - 1}{2}\right)$ and, for $\operatorname{tr} R \neq -1$, $[\omega] = \dfrac{R - R^\top}{2\sin\theta}$ and

$$v = G^{-1}(\theta)\,p, \qquad G^{-1}(\theta) = \frac{1}{\theta}I - \frac{1}{2}[\omega] + \left(\frac{1}{\theta} - \frac{1}{2}\cot\frac{\theta}{2}\right)[\omega]^2$$

- The case $\operatorname{tr}R = -1$ ($\theta = \pi$) needs special handling because $\sin\theta = 0$. Implementations typically extract $\omega$ from the diagonal of $R$ and select a sign.

The logarithm is used in inverse kinematics and pose-error computation.

#### Adjoint Representation

The **adjoint map** transforms a twist from one frame to another. For $T = (R, p)$:

$$[\mathrm{Ad}_T] = \begin{bmatrix} R & \mathbf{0} \\ [p]R & R \end{bmatrix} \in \mathbb{R}^{6 \times 6}, \qquad \mathcal{V}_a = [\mathrm{Ad}_{T_{ab}}]\,\mathcal{V}_b$$

Useful identities:

$$[\mathrm{Ad}_{T_1 T_2}] = [\mathrm{Ad}_{T_1}][\mathrm{Ad}_{T_2}], \qquad [\mathrm{Ad}_T]^{-1} = [\mathrm{Ad}_{T^{-1}}]$$



$$T\,[\mathcal{S}]\,T^{-1} = [\,\mathrm{Ad}_T\,\mathcal{S}\,], \qquad T\,e^{[\mathcal{S}]\theta}\,T^{-1} = e^{[\mathrm{Ad}_T\mathcal{S}]\theta}$$

The last identity says that conjugating a screw motion by a rigid transform gives a screw motion about the transformed axis. It is the key to deriving the body form and the Jacobian.

### Product of Exponentials: Space Form

#### Statement

Let the robot have $n$ one-degree-of-freedom joints, and define:

- $\{s\}$: a fixed space frame (typically at the base).
- $\{b\}$: an end-effector frame rigidly attached to the last link (typically at the tool center point).
- **Home configuration:** $\theta = \mathbf{0}$. The pose of $\{b\}$ relative to $\{s\}$ at home is $M \in SE(3)$.
- $\mathcal{S}_i$: screw axis of joint $i$, expressed in $\{s\}$ with the robot at the home configuration.

Then

$$T_{sb}(\theta) = e^{[\mathcal{S}_1]\theta_1}\,e^{[\mathcal{S}_2]\theta_2}\cdots e^{[\mathcal{S}_n]\theta_n}\,M$$

#### Derivation

Start with the robot at home, so the end-effector is at $M$.

1. **Move joint $n$ only.** Joint $n$ rotates (or slides) the end-effector about its own axis. In the space frame at home, that axis is $\mathcal{S}_n$. The new pose is $e^{[\mathcal{S}_n]\theta_n} M$, where the left multiplication applies a screw motion about a fixed space-frame axis.
2. **Then move joint $n-1$.** Joint $n-1$ carries links $n-1$ and $n$ together as a rigid body. Its axis, expressed in the space frame at home, is $\mathcal{S}_{n-1}$. Applying the screw motion about that fixed axis moves the already-displaced end-effector:

$$T = e^{[\mathcal{S}_{n-1}]\theta_{n-1}}\,e^{[\mathcal{S}_n]\theta_n}\,M$$

3. **Repeat** down to joint 1, which moves the entire arm about $\mathcal{S}_1$.

The reasoning works because the axis of joint $i$ is not moved by joints $i, \dots, n$ but only by joints $1, \dots, i-1$. Applying the exponentials from the last joint to the first, each in the original (home) axis location, gives the expression above. Equivalently, reading the product left to right follows the chain from base to tip.

**Key observation:** each $\mathcal{S}_i$ is always specified at the home configuration. It is not recomputed for the current configuration.

#### Why No Per-Link Frames Are Needed

The standard DH method requires a frame on each link and four parameters between neighboring frames, and special cases arise when adjacent axes are parallel or intersecting. In POE, each joint is described directly as a line in a single frame plus a pitch. Any joint axis orientation is representable, and there are no frame-placement rules to violate.

### Product of Exponentials: Body Form

Express the same joint axes in the end-effector frame $\{b\}$ at home, giving $\mathcal{B}_i$. Using $e^{[\mathcal{S}]\theta} M = M\,(M^{-1} e^{[\mathcal{S}]\theta} M) = M\,e^{[\mathrm{Ad}_{M^{-1}}\mathcal{S}]\theta}$ repeatedly:

$$T_{sb}(\theta) = M\,e^{[\mathcal{B}_1]\theta_1}\,e^{[\mathcal{B}_2]\theta_2}\cdots e^{[\mathcal{B}_n]\theta_n}, \qquad \mathcal{B}_i = [\mathrm{Ad}_{M^{-1}}]\,\mathcal{S}_i, \quad \mathcal{S}_i = [\mathrm{Ad}_M]\,\mathcal{B}_i$$

#### Space Form versus Body Form

| Aspect | Space form | Body form |
| --- | --- | --- |
| Screw axes expressed in | Fixed space frame $\{s\}$ | End-effector frame $\{b\}$ |
| Product order | Exponentials, then $M$ | $M$, then exponentials |
| Convenient when | Joint axes are known from base-frame CAD or a kinematic drawing | The task is defined relative to the tool (sensor-based control, tool-frame errors) |
| Effect of changing the base frame | All $\mathcal{S}_i$ and $M$ change | $\mathcal{B}_i$ unchanged; only the left-multiplied base transform changes |
| Effect of changing the tool frame | $M$ changes; $\mathcal{S}_i$ unchanged | $M$ and all $\mathcal{B}_i$ change |
| Associated Jacobian | Space Jacobian $J_s$ | Body Jacobian $J_b$ |

Changes of frame are handled algebraically. For a new space frame $\{s'\}$ with known $T_{s's}$:

$$\mathcal{S}'_i = [\mathrm{Ad}_{T_{s's}}]\,\mathcal{S}_i, \qquad M' = T_{s's}\,M$$

For a new tool frame offset $T_{bb'}$ from the old body frame:

$$M' = M\,T_{bb'}, \qquad \mathcal{S}_i \text{ unchanged}, \qquad \mathcal{B}'_i = [\mathrm{Ad}_{T_{bb'}^{-1}}]\,\mathcal{B}_i$$

### Constructing a POE Model

```mermaid
flowchart TD
    A["Choose fixed space frame s and end-effector frame b"] --> B["Put the robot at its home configuration: all joint variables zero"]
    B --> C["Read M: pose of frame b expressed in frame s at home"]
    C --> D["For each joint i: find a unit axis direction w_i and a point q_i on the axis, both in frame s"]
    D --> E{"Joint type?"}
    E -->|"Revolute"| F["S_i = (w_i, -w_i x q_i)"]
    E -->|"Prismatic"| G["S_i = (0, v_i) with unit sliding direction v_i"]
    E -->|"Helical, pitch h"| H["S_i = (w_i, -w_i x q_i + h w_i)"]
    F --> I["Space form: T = exp(S1 th1) ... exp(Sn thn) M"]
    G --> I
    H --> I
    I --> J["Optional: B_i = Ad(M^-1) S_i gives body form M exp(B1 th1) ... exp(Bn thn)"]
    J --> K["Verify against CAD, simulator, or manufacturer data"]
```

#### Step-by-Step Procedure

1. Choose $\{s\}$ (commonly at the base with $z$ up) and the tool frame $\{b\}$.
2. Pose the robot at its home configuration. A convenient home pose is one where the arm is stretched out or aligned with the frame axes, so that the axes and points are easy to read off.
3. Determine $M$: the position and orientation of $\{b\}$ in $\{s\}$ at home.
4. For every joint, read off the unit direction $\hat\omega_i$ of its axis and any point $q_i$ on it, in $\{s\}$ coordinates. The choice of point along the axis does not matter, since changing $q_i$ along $\hat\omega_i$ gives the same $v_i$.
5. Form $\mathcal{S}_i$ according to the joint type.
6. Evaluate the product and check against known poses.

#### Illustration: Planar 2R Arm at Home

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="100%" role="img" aria-label="Planar 2R arm at home configuration with screw axes">
<rect x="0" y="0" width="780" height="360" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="17" font-weight="bold" fill="#111827">Planar 2R Home Configuration and Screw Axes (svg_diagram)</text>
<text x="30" y="62" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111827">S1 = (ω1; v1) = (0, 0, 1; 0, 0, 0)</text>
<text x="30" y="82" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111827">S2 = (ω2; v2) = (0, 0, 1; 0, -L1, 0)</text>
<text x="30" y="102" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#111827">M = identity rotation, position (L1 + L2, 0, 0)</text>
<text x="30" y="122" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#374151">All joint axes (z) point out of the page.</text>
<line x1="110" y1="230" x2="360" y2="230" stroke="#cbd5e1" stroke-width="10" stroke-linecap="round" />
<line x1="360" y1="230" x2="540" y2="230" stroke="#cbd5e1" stroke-width="10" stroke-linecap="round" />
<line x1="110" y1="230" x2="195" y2="230" stroke="#1f2937" stroke-width="2" marker-end="url(#pa)" />
<text x="198" y="222" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">x_s</text>
<line x1="110" y1="230" x2="110" y2="150" stroke="#1f2937" stroke-width="2" marker-end="url(#pa)" />
<text x="118" y="156" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">y_s</text>
<text x="66" y="214" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111827">{s}</text>
<line x1="540" y1="230" x2="610" y2="230" stroke="#1f2937" stroke-width="2" marker-end="url(#pa)" />
<text x="613" y="234" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">x_b</text>
<line x1="540" y1="230" x2="540" y2="165" stroke="#1f2937" stroke-width="2" marker-end="url(#pa)" />
<text x="548" y="172" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">y_b</text>
<text x="500" y="212" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#111827">{b}</text>
<circle cx="110" cy="230" r="14" fill="#ffffff" stroke="#1f2937" stroke-width="2" />
<circle cx="110" cy="230" r="3.5" fill="#1f2937" />
<circle cx="360" cy="230" r="14" fill="#ffffff" stroke="#1f2937" stroke-width="2" />
<circle cx="360" cy="230" r="3.5" fill="#1f2937" />
<circle cx="540" cy="230" r="6" fill="#1f2937" />
<text x="110" y="266" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">joint 1, q1 = (0, 0, 0)</text>
<text x="360" y="266" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">joint 2, q2 = (L1, 0, 0)</text>
<text x="540" y="266" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">tool frame at home</text>
<line x1="113" y1="292" x2="357" y2="292" stroke="#b91c1c" stroke-width="2" marker-start="url(#pr)" marker-end="url(#pr)" />
<text x="235" y="310" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#b91c1c">L1</text>
<line x1="363" y1="292" x2="537" y2="292" stroke="#b91c1c" stroke-width="2" marker-start="url(#pr)" marker-end="url(#pr)" />
<text x="450" y="310" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#b91c1c">L2</text>
</svg>

### Worked Examples

#### Example 1: Planar 2R Arm

Two revolute joints with parallel $z$-axes, link lengths $L_1$ and $L_2$, and $\{s\}$ at joint 1.

| $i$ | $\hat\omega_i$ | $q_i$ | $v_i = -\hat\omega_i \times q_i$ | $\mathcal{S}_i$ |
| --- | --- | --- | --- | --- |
| 1 | $(0,0,1)$ | $(0,0,0)$ | $(0,0,0)$ | $(0,0,1,\;0,0,0)$ |
| 2 | $(0,0,1)$ | $(L_1,0,0)$ | $(0,-L_1,0)$ | $(0,0,1,\;0,-L_1,0)$ |

$$M = \begin{bmatrix} 1 & 0 & 0 & L_1 + L_2 \\ 0 & 1 & 0 & 0 \\ 0 & 0 & 1 & 0 \\ 0 & 0 & 0 & 1 \end{bmatrix}$$

**Derivation by geometry.** Joint 2 rotates the tool point $(L_1+L_2, 0)$ about the point $(L_1, 0)$ by $\theta_2$, giving $(L_1 + L_2\cos\theta_2,\; L_2\sin\theta_2)$. Joint 1 then rotates this about the origin by $\theta_1$:

$$x = L_1\cos\theta_1 + L_2\cos(\theta_1+\theta_2), \qquad y = L_1\sin\theta_1 + L_2\sin(\theta_1+\theta_2), \qquad \phi = \theta_1 + \theta_2$$

For $L_1 = 1$, $L_2 = 0.5$, $\theta = (30^\circ, 45^\circ)$: $x \approx 0.9954$, $y \approx 0.9830$, $\phi = 75^\circ$.

#### Example 2: SCARA Robot (RRPR) with a Prismatic Joint

Two revolute joints with vertical axes, a vertical prismatic joint that moves the tool **downward** for positive $\theta_3$, and a final revolute joint (tool roll). Home pose: tool at $(L_1 + L_2, 0, h_0)$ with orientation equal to that of $\{s\}$.

| $i$ | Type | $\mathcal{S}_i = (\omega_i; v_i)$ |
| --- | --- | --- |
| 1 | R | $(0,0,1;\;0,0,0)$ |
| 2 | R | $(0,0,1;\;0,-L_1,0)$ |
| 3 | P | $(0,0,0;\;0,0,-1)$ |
| 4 | R | $(0,0,1;\;0,-(L_1+L_2),0)$ |

$$T(\theta) = e^{[\mathcal{S}_1]\theta_1}e^{[\mathcal{S}_2]\theta_2}e^{[\mathcal{S}_3]\theta_3}e^{[\mathcal{S}_4]\theta_4}M$$

Evaluating gives:

$$p = \begin{bmatrix} L_1\cos\theta_1 + L_2\cos(\theta_1+\theta_2) \\ L_1\sin\theta_1 + L_2\sin(\theta_1+\theta_2) \\ h_0 - \theta_3 \end{bmatrix}, \qquad R = R_z(\theta_1 + \theta_2 + \theta_4)$$

Because every rotation axis was chosen as $+z$, the tool heading is simply the sum of the three revolute angles. A DH table for the same robot may use a flipped $z$-axis on the lower joints and so produce a sign change on one angle. The physical robot is identical, but the POE axes were chosen to avoid the flip. Whether the controller's joint sign matches this choice must be verified for each real robot.

#### Example 3: 6R Industrial Arm (UR5-Type)

The screw axes below follow the UR5 example in Lynch and Park's *Modern Robotics*, using approximate dimensions. The space frame is placed at the base with the arm stretched along $+x$ at home, which is **not** the same frame as a DH base frame, so poses are related by a fixed transform. Verify dimensions against manufacturer documentation before using them on hardware.

Dimensions (m): $W_1 = 0.109$, $W_2 = 0.082$, $L_1 = 0.425$, $L_2 = 0.392$, $H_1 = 0.089$, $H_2 = 0.095$.

| $i$ | $\hat\omega_i$ | $q_i$ | $\mathcal{S}_i = (\omega_i; v_i)$ |
| --- | --- | --- | --- |
| 1 | $(0,0,1)$ | $(0,0,0)$ | $(0,0,1;\;0,0,0)$ |
| 2 | $(0,1,0)$ | $(0,0,H_1)$ | $(0,1,0;\;-H_1,0,0)$ |
| 3 | $(0,1,0)$ | $(L_1,0,H_1)$ | $(0,1,0;\;-H_1,0,L_1)$ |
| 4 | $(0,1,0)$ | $(L_1+L_2,0,H_1)$ | $(0,1,0;\;-H_1,0,L_1+L_2)$ |
| 5 | $(0,0,-1)$ | $(L_1+L_2,W_1,0)$ | $(0,0,-1;\;-W_1,L_1+L_2,0)$ |
| 6 | $(0,1,0)$ | $(L_1+L_2,0,H_1-H_2)$ | $(0,1,0;\;H_2-H_1,0,L_1+L_2)$ |

$$M = \begin{bmatrix} -1 & 0 & 0 & L_1 + L_2 \\ 0 & 0 & 1 & W_1 + W_2 \\ 0 & 1 & 0 & H_1 - H_2 \\ 0 & 0 & 0 & 1 \end{bmatrix}$$

The first three joints position the wrist, and the last three have axes that are mutually perpendicular. The structure of these screw axes (parallel axes 2, 3, 4 and an offset wrist) is typical of industrial arms, and the same table drives forward kinematics, Jacobians, and numerical inverse kinematics.

### Implementation

#### Core NumPy Library

```python
import numpy as np

def skew(w):
    return np.array([[0.0, -w[2], w[1]],
                     [w[2], 0.0, -w[0]],
                     [-w[1], w[0], 0.0]])

def inv_T(T):
    R, p = T[:3, :3], T[:3, 3]
    Ti = np.eye(4)
    Ti[:3, :3] = R.T
    Ti[:3, 3] = -R.T @ p
    return Ti

def adjoint(T):
    R, p = T[:3, :3], T[:3, 3]
    Ad = np.zeros((6, 6))
    Ad[:3, :3] = R
    Ad[3:, :3] = skew(p) @ R
    Ad[3:, 3:] = R
    return Ad

def twist_matrix(V):
    """se(3) matrix [V] for V = (omega, v)."""
    X = np.zeros((4, 4))
    X[:3, :3] = skew(V[:3])
    X[:3, 3] = V[3:]
    return X

def screw_axis(direction, q=None, h=0.0, prismatic=False):
    """Revolute/helical: direction = axis, q = point on axis, h = pitch.
       Prismatic: direction = sliding direction (q and h ignored)."""
    d = np.asarray(direction, float)
    d = d / np.linalg.norm(d)
    if prismatic:
        return np.r_[np.zeros(3), d]
    q = np.zeros(3) if q is None else np.asarray(q, float)
    return np.r_[d, -np.cross(d, q) + h * d]

def exp_se3(S, theta):
    """Closed-form exp([S] theta). Requires |omega| = 1, or omega = 0 with |v| = 1."""
    S = np.asarray(S, float)
    w, v = S[:3], S[3:]
    T = np.eye(4)
    if np.linalg.norm(w) < 1e-12:
        T[:3, 3] = v * theta
        return T
    K = skew(w)
    R = np.eye(3) + np.sin(theta) * K + (1 - np.cos(theta)) * (K @ K)
    G = np.eye(3) * theta + (1 - np.cos(theta)) * K + (theta - np.sin(theta)) * (K @ K)
    T[:3, :3] = R
    T[:3, 3] = G @ v
    return T

def fk_space(M, S, theta):
    """S: (n, 6) array, one screw axis per row, in the space frame at home."""
    T = np.eye(4)
    for Si, th in zip(S, theta):
        T = T @ exp_se3(Si, th)
    return T @ M

def body_axes(M, S):
    Ad = adjoint(inv_T(M))
    return np.array([Ad @ Si for Si in S])

def fk_body(M, B, theta):
    T = M.copy()
    for Bi, th in zip(B, theta):
        T = T @ exp_se3(Bi, th)
    return T

def jacobian_space(S, theta):
    """J_s(theta): column i is Ad(e^{[S1]th1}...e^{[S_{i-1}]th_{i-1}}) S_i."""
    n = len(theta)
    J = np.zeros((6, n))
    T = np.eye(4)
    for i in range(n):
        J[:, i] = adjoint(T) @ S[i]
        T = T @ exp_se3(S[i], theta[i])
    return J
```

#### Planar 2R: FK and Space/Body Consistency

```python
L1, L2 = 1.0, 0.5
M = np.eye(4)
M[0, 3] = L1 + L2
S = np.array([
    screw_axis([0, 0, 1], q=[0, 0, 0]),
    screw_axis([0, 0, 1], q=[L1, 0, 0]),
])
theta = np.radians([30.0, 45.0])

T = fk_space(M, S, theta)
x, y = T[0, 3], T[1, 3]
phi = np.degrees(np.arctan2(T[1, 0], T[0, 0]))
print(f"x={x:.4f}, y={y:.4f}, phi={phi:.1f} deg")

B = body_axes(M, S)
print(np.allclose(T, fk_body(M, B, theta)))
```

**Output**



```
x=0.9954, y=0.9830, phi=75.0 deg
True
```

#### UR5-Type Arm with a Hand-Checkable Configuration

At $\theta = (\pi/2, 0, 0, 0, 0, 0)$ only joint 1 moves, so the home pose is simply rotated by $90^\circ$ about the base $z$-axis. This makes the result easy to verify by hand: the position $(0.817, 0.191, -0.006)$ becomes $(-0.191, 0.817, -0.006)$.

```python
W1, W2, L1, L2, H1, H2 = 0.109, 0.082, 0.425, 0.392, 0.089, 0.095

M = np.array([[-1, 0, 0, L1 + L2],
              [ 0, 0, 1, W1 + W2],
              [ 0, 1, 0, H1 - H2],
              [ 0, 0, 0, 1]], dtype=float)

S = np.array([
    [0, 0,  1,       0,       0,       0],
    [0, 1,  0,     -H1,       0,       0],
    [0, 1,  0,     -H1,       0,      L1],
    [0, 1,  0,     -H1,       0, L1 + L2],
    [0, 0, -1,     -W1, L1 + L2,       0],
    [0, 1,  0, H2 - H1,       0, L1 + L2],
], dtype=float)

theta = np.array([np.pi / 2, 0, 0, 0, 0, 0])
T = fk_space(M, S, theta)
for row in np.round(T, 3) + 0.0:        # "+ 0.0" removes negative zeros
    print(" ".join(f"{v:8.3f}" for v in row))
```

**Output**



```
   0.000    0.000   -1.000   -0.191
  -1.000    0.000    0.000    0.817
   0.000    1.000    0.000   -0.006
   0.000    0.000    0.000    1.000
```

The same computation using the `modern_robotics` Python package (installable with `pip install modern_robotics`; function names and signatures may differ between versions) stores screw axes as **columns**:

```python
import modern_robotics as mr

Slist = S.T                       # 6 x n, one screw axis per column
T_mr = mr.FKinSpace(M, Slist, theta)
print(np.allclose(T, T_mr))
```

#### Building Screw Axes from a URDF-Style Chain

A URDF `joint` stores a fixed `origin` transform from the parent link to the joint frame and an `axis` expressed in the joint frame. At the zero configuration, the child frame coincides with the joint frame, so screw axes are obtained by chaining origins:

```python
def trans(x=0.0, y=0.0, z=0.0):
    T = np.eye(4)
    T[:3, 3] = [x, y, z]
    return T

def screw_axes_from_chain(joints):
    """joints: list of (origin_T, axis_in_joint_frame, type) with type 'revolute' or 'prismatic'.
       Returns (S, T_home) where T_home is the pose of the last joint frame at zero configuration."""
    T = np.eye(4)
    S = []
    for origin, axis, jtype in joints:
        T = T @ origin
        w = T[:3, :3] @ np.asarray(axis, float)      # axis in the space frame
        q = T[:3, 3]                                  # point on the axis
        if jtype == "revolute":
            S.append(np.r_[w, -np.cross(w, q)])
        else:
            S.append(np.r_[np.zeros(3), w])
    return np.array(S), T

joints = [
    (trans(),        [0, 0, 1], "revolute"),
    (trans(x=1.0),   [0, 0, 1], "revolute"),
]
S, T_home = screw_axes_from_chain(joints)
M = T_home @ trans(x=0.5)          # append fixed tool transform
print(np.round(S, 3) + 0.0)
print(np.round(M[:3, 3], 3))
```

**Output**



```
[[ 0.  0.  1.  0.  0.  0.]
 [ 0.  0.  1.  0. -1.  0.]]
[1.5 0.  0. ]
```

Whitespace in printed NumPy arrays may vary slightly between versions. A joint `axis` that is not unit length must be normalized first, and URDF `rpy` rotations must be converted to a rotation matrix before use.

### Velocity Kinematics from the POE

#### Space Jacobian

Differentiating $T(\theta)$ and right-multiplying by $T^{-1}$ gives the **spatial twist** $\mathcal{V}_s$, defined by $[\mathcal{V}_s] = \dot{T}\,T^{-1}$:

$$\mathcal{V}_s = J_s(\theta)\,\dot\theta$$

Column $i$ of $J_s$ is the screw axis of joint $i$ transported to its current location by the preceding joints:

$$J_{s,1} = \mathcal{S}_1, \qquad J_{s,i} = \left[\mathrm{Ad}_{\,e^{[\mathcal{S}_1]\theta_1}\cdots e^{[\mathcal{S}_{i-1}]\theta_{i-1}}}\right]\mathcal{S}_i \quad (i \ge 2)$$

This follows from the product rule: each factor $e^{[\mathcal{S}_i]\theta_i}$ contributes $[\mathcal{S}_i]\dot\theta_i$ conjugated by the product of preceding exponentials, and the trailing terms cancel against $T^{-1}$.

**Caution:** the linear part of $\mathcal{V}_s$ is the velocity of the point of the body that is instantaneously at the origin of $\{s\}$. It is not the velocity of the end-effector origin. The velocity of a point $p$ in the space frame is $v_s + \omega_s \times p$.

#### Body Jacobian

$$\mathcal{V}_b = J_b(\theta)\,\dot\theta, \qquad J_b(\theta) = [\mathrm{Ad}_{T_{bs}(\theta)}]\,J_s(\theta)$$

Column-wise, $J_{b,n} = \mathcal{B}_n$ and $J_{b,i} = [\mathrm{Ad}_{e^{-[\mathcal{B}_n]\theta_n}\cdots e^{-[\mathcal{B}_{i+1}]\theta_{i+1}}}]\,\mathcal{B}_i$.

#### Force Mapping and Singularities

For a wrench $\mathcal{F}$ expressed in the same frame as the Jacobian, the joint torques that balance it at rest are $\tau = J^\top \mathcal{F}$. A configuration is **singular** when $J$ loses rank, meaning some end-effector twists cannot be produced by any $\dot\theta$.

#### Finite-Difference Validation

```python
def numeric_space_twist(M, S, theta, i, eps=1e-6):
    tp, tm = theta.copy(), theta.copy()
    tp[i] += eps
    tm[i] -= eps
    dT = (fk_space(M, S, tp) - fk_space(M, S, tm)) / (2 * eps)
    X = dT @ inv_T(fk_space(M, S, theta))          # [V_s] for this joint
    return np.r_[[X[2, 1], X[0, 2], X[1, 0]], X[:3, 3]]

# Planar 2R model from earlier
L1, L2 = 1.0, 0.5
M = np.eye(4); M[0, 3] = L1 + L2
S = np.array([screw_axis([0, 0, 1], q=[0, 0, 0]),
              screw_axis([0, 0, 1], q=[L1, 0, 0])])
theta = np.radians([30.0, 45.0])

J = jacobian_space(S, theta)
ok = all(np.allclose(J[:, i], numeric_space_twist(M, S, theta, i), atol=1e-6) for i in range(2))
print(ok)
```

**Output**



```
True
```

### Inverse Kinematics Using the POE

#### Numerical (Newton-Raphson) Method

Given a desired pose $T_{sd}$ and an initial guess $\theta_0$, iterate using the **body-frame error twist** obtained from the matrix logarithm:

$$[\mathcal{V}_b] = \log\!\left(T_{sb}(\theta_k)^{-1}\,T_{sd}\right), \qquad \theta_{k+1} = \theta_k + J_b^{\dagger}(\theta_k)\,\mathcal{V}_b$$

where $J_b^\dagger$ is the Moore-Penrose pseudoinverse. Iteration stops when $\lVert\omega_b\rVert < \epsilon_\omega$ and $\lVert v_b\rVert < \epsilon_v$.

```mermaid
flowchart LR
    A["Initial guess theta_k"] --> B["FK: T_sb(theta_k)"]
    B --> C["Error twist: V_b = log(T_sb^-1 T_sd)"]
    C --> D{"Within tolerance?"}
    D -->|"Yes"| E["Return theta_k"]
    D -->|"No"| F["theta_k+1 = theta_k + pinv(J_b) V_b"]
    F --> B
```

Practical notes:

- Convergence depends on the initial guess and may land on any of several valid solutions, or fail near singularities.
- Damped least squares (replace $J^\dagger$ with $J^\top(JJ^\top + \lambda^2 I)^{-1}$) improves behavior near singularities.
- Joint limits are handled by clamping, projection, or constrained optimization.

#### Analytical Approach: Paden-Kahan Subproblems

For arms with intersecting or parallel axes, closed-form solutions can be assembled from canonical subproblems that exploit the POE structure. **Subproblem 1** (rotation about a single axis): given a unit axis $\omega$ through point $r$, and points $p$ and $q$, find $\theta$ such that rotating $p$ about the axis by $\theta$ gives $q$. With $u = p - r$, $v = q - r$, $u' = u - \omega\omega^\top u$, $v' = v - \omega\omega^\top v$:

$$\theta = \operatorname{atan2}\!\left(\omega^\top (u' \times v'),\; u'^\top v'\right)$$

A solution exists only if $\omega^\top u = \omega^\top v$ and $\lVert u'\rVert = \lVert v'\rVert$. Two further subproblems handle two sequential rotations about intersecting axes and a rotation that brings a point to a specified distance from another point.

### Comparison with Other Representations

| Aspect | Standard DH | Modified DH | POE | URDF |
| --- | --- | --- | --- | --- |
| Frames needed | One per link, with strict placement rules | One per link, different placement rules | Two ($\{s\}$ and $\{b\}$) | One per joint and link, flexible placement |
| Parameters per joint | 4 | 4 | Screw axis (6-vector with constraints) | Origin ($xyz$, $rpy$) plus axis |
| Home configuration | Implicit, defined by frame placement | Implicit | Explicit through $M$ | Implicit at zero joint values |
| Special cases | Parallel and intersecting axes need rules | Parallel axes need rules | None for FK | None for FK |
| Joint types | R, P (helical needs extension) | R, P | R, P, helical in one formula | R, P, continuous, fixed, and others |
| Geometric meaning of parameters | Moderate | Moderate | Direct (axis line plus pitch) | Direct (3D placement) |
| Typical use | Textbooks, data sheets | Dynamics, calibration texts | Lie-group approaches, calibration, modern robotics texts | ROS ecosystem, simulation, visualization |

A standard DH link transform $\mathrm{Rot}_z(\theta)\mathrm{Trans}_z(d)\mathrm{Trans}_x(a)\mathrm{Rot}_x(\alpha)$ is itself a product of four elementary exponentials, so any DH robot can be converted to POE. The reverse is not unique, since many DH tables can describe one robot.

#### Calibration

POE has been described in the literature as **parametrically continuous**, meaning that small changes in the physical geometry correspond to small changes in the screw-axis parameters even when adjacent axes are nearly parallel. This is the main reason it is used for kinematic calibration, where DH parameters become ill-conditioned for adjacent near-parallel axes (Okamura and Park, 1996). Calibration with POE perturbs the screw axes $\mathcal{S}_i$ and the home pose $M$ and fits them to measured poses. Keep the unit-norm and pitch constraints on $\mathcal{S}_i$ in the solver, or re-normalize after each update.

### Handling Practical Details

- **Joint offsets and zero positions.** The home configuration is where $\theta = 0$. If the controller's zero differs from the model's zero, either re-derive $M$ and $\mathcal{S}_i$ for the controller's zero pose, or use $\theta_i = q_i + \delta_i$ with a calibrated offset $\delta_i$.
- **Joint direction.** Reversing the positive direction of a revolute joint flips the sign of $\omega_i$ and $v_i$ together. The controller's positive direction must match the model.
- **Tool changes.** In space form, a new tool only changes $M$ to $M\,T_{bb'}$.
- **Base changes.** In space form, re-express all axes and $M$ with $[\mathrm{Ad}_{T_{s's}}]$ as given earlier.
- **Branching (tree) structures.** Each end-effector has its own product along its own path from the base, with its own $M$. Shared joints reuse the same $\mathcal{S}_i$.
- **Multi-DOF joints.** A spherical joint can be modeled as three revolute joints with intersecting axes, and a universal joint as two.
- **Numerical hygiene.** Normalize $\hat\omega_i$ when constructing axes. Periodically re-orthonormalize $R$ in long compositions if drift matters. Compare with tolerances rather than testing for exact zeros.
- **Efficiency.** The closed-form exponential costs only a few trigonometric evaluations and a handful of small matrix products per joint, so a full FK evaluation is linear in $n$.

### Verification and Debugging Checklist

1. Evaluate FK at $\theta = \mathbf{0}$ and confirm the result equals $M$.
2. Check that every revolute axis has $\lVert\omega\rVert = 1$ and every prismatic axis has $\omega = 0$, $\lVert v\rVert = 1$.
3. For revolute joints, check $\omega_i \cdot v_i = 0$ (zero pitch). For helical joints, $\omega_i\cdot v_i = h_i$.
4. Move one joint at a time and verify the tool traces the expected circle (revolute) or line (prismatic).
5. Compare against a simulator, CAD model, or manufacturer-provided FK for several random configurations.
6. Check $R^\top R \approx I$ and $\det R \approx +1$ for the result.
7. Confirm space and body forms agree via $\mathcal{B}_i = [\mathrm{Ad}_{M^{-1}}]\mathcal{S}_i$.
8. Validate $J_s$ against finite differences, as in the code above.
9. Confirm units (radians versus degrees, meters versus millimeters) are consistent.

### Limitations

- POE as written applies to **open kinematic chains** with one-degree-of-freedom joints. Closed chains and parallel mechanisms add loop-closure constraints that the product alone does not capture.
- The screw-axis representation is **non-minimal** (six numbers for a line plus pitch, with constraints), which matters for calibration and optimization.
- The model is rigid. Joint flexibility, backlash, and gear coupling must be modeled separately.
- Nominal geometry gives nominal accuracy. Per-unit calibration data is needed for high absolute accuracy.
- Numerical inverse kinematics is local and depends on the initial guess.

### Common Pitfalls

- Defining screw axes at the **current** configuration instead of the home configuration.
- Using $v = \hat\omega \times q$ instead of $v = -\hat\omega \times q$.
- Reversing the multiplication order of the exponentials, or placing $M$ on the wrong side in space versus body form.
- Forgetting $M$ or mixing up $M$ with the identity.
- Using a non-unit $\hat\omega$ in the closed-form exponential.
- Mixing space-form axes with body-form products (or the reverse).
- Assuming the six-vector ordering is $(\omega, v)$ in every library. Some libraries put linear before angular components, so check each library's convention.
- Treating the linear part of the space twist as the end-effector velocity.
- Assuming the DH base frame and the POE space frame coincide when comparing poses.

**Conclusion**

The Product of Exponentials formulation describes a serial robot with just two frames, a home pose $M$, and one screw axis per joint. Forward kinematics is the ordered product of $e^{[\mathcal{S}_i]\theta_i}$ followed by $M$, and the body form is an equivalent rearrangement through the adjoint map. The same ingredients (twists, adjoints, exponentials, logarithms) give the space and body Jacobians, Newton-Raphson inverse kinematics, and a calibration-friendly parameterization. The key to using it correctly is disciplined bookkeeping: screw axes defined at the home configuration in a clearly stated frame, consistent six-vector ordering, and validation of results against CAD, simulation, or manufacturer data.

**Next Steps**

- Screw Theory and Rigid-Body Motion on $SE(3)$
- Space and Body Jacobians and Singularity Analysis
- Numerical Inverse Kinematics with the Matrix Logarithm
- Paden-Kahan Subproblems and Closed-Form Inverse Kinematics
- Kinematic Calibration Using the Product of Exponentials
- Velocity and Force Transmission through the Adjoint Map
- Lie-Group Dynamics: Recursive Newton-Euler in Spatial Notation
- Kinematics of Parallel and Closed-Chain Mechanisms
- Converting Between URDF, DH, and POE Models