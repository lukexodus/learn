## Forward and Inverse Kinematics with Tool Offsets


### Overview

**Forward kinematics (FK)** computes the pose of a robot's flange (or tool) from its joint values. **Inverse kinematics (IK)** solves the opposite problem: given a desired pose of the tool, find the joint values that achieve it. When an end-effector is mounted, the quantity that matters to the process is the pose of the **Tool Center Point (TCP)**, not the flange. The **tool offset** is the constant homogeneous transform ${}^{F}T_{T}$ from the flange frame $\{F\}$ to the tool frame $\{T\}$, and it must be folded into both FK and IK.

Refresher on **homogeneous transformations**: a pose is encoded as a $4 \times 4$ matrix $T = \begin{bmatrix} R & \mathbf{p} \\ \mathbf{0}^{T} & 1 \end{bmatrix}$ with $R \in SO(3)$ and position $\mathbf{p}$. Poses compose by matrix multiplication, ${}^{A}T_{C} = {}^{A}T_{B}\,{}^{B}T_{C}$, and invert with $T^{-1} = \begin{bmatrix} R^{T} & -R^{T}\mathbf{p} \\ \mathbf{0}^{T} & 1 \end{bmatrix}$.

Refresher on the **TCP**: the TCP is the working reference point of the end-effector (for example, a welding wire tip or the midpoint between gripper fingertips), and the tool frame attached there is what the controller moves along programmed paths.

**Key Points**

- FK with a tool offset: ${}^{B}T_{T}(\mathbf{q}) = {}^{B}T_{F}(\mathbf{q})\,{}^{F}T_{T}$.
- IK with a tool offset: solve for the flange target ${}^{B}T_{F}^{*} = {}^{B}T_{T}^{*}\,({}^{F}T_{T})^{-1}$, then apply the robot's flange IK.
- The tool offset changes the wrist-center location for spherical-wrist robots and, therefore, affects analytic IK decoupling.
- Differential kinematics (the Jacobian) must also be re-expressed at the TCP, because long tools amplify angular motion into linear tip motion.

---

### Notation and Frame Chain

| Symbol | Meaning |
| --- | --- |
| $\{B\}$ | Robot base frame |
| $\{F\}$ | Flange (mechanical interface) frame |
| $\{T\}$ | Tool frame with origin at the TCP |
| $\mathbf{q} \in \mathbb{R}^{n}$ | Joint vector ($n = 6$ for a typical industrial arm) |
| ${}^{B}T_{F}(\mathbf{q})$ | Flange pose from FK, joint-dependent |
| ${}^{F}T_{T}$ | Constant tool offset |
| ${}^{B}T_{T}^{*}$ | Desired TCP pose in the base frame |

```mermaid
flowchart LR
    Q["Joint vector q"] -->|"FK (DH / PoE)"| BF["^B T_F(q): flange pose"]
    BF -->|"multiply by ^F T_T"| BT["^B T_T: TCP pose"]
    GT["Desired TCP pose ^B T_T*"] -->|"multiply by (^F T_T)^-1"| GF["Flange target ^B T_F*"]
    GF -->|"flange IK"| Q2["Joint solutions q*"]
```

---

### Forward Kinematics of a Serial Arm

#### Denavit-Hartenberg (DH) Formulation

For a serial chain with $n$ revolute or prismatic joints, each link contributes a homogeneous transform. In the **standard (distal) DH convention**, link $i$ is described by four parameters: link length $a_i$, link twist $\alpha_i$, link offset $d_i$, and joint angle $\theta_i$:

$${}^{i-1}T_{i} = R_z(\theta_i)\,\text{Trans}_z(d_i)\,\text{Trans}_x(a_i)\,R_x(\alpha_i)$$

Expanded:

$${}^{i-1}T_{i} = \begin{bmatrix} \cos\theta_i & -\sin\theta_i\cos\alpha_i & \sin\theta_i\sin\alpha_i & a_i\cos\theta_i \\ \sin\theta_i & \cos\theta_i\cos\alpha_i & -\cos\theta_i\sin\alpha_i & a_i\sin\theta_i \\ 0 & \sin\alpha_i & \cos\alpha_i & d_i \\ 0 & 0 & 0 & 1 \end{bmatrix}$$

The flange pose is the ordered product:

$${}^{B}T_{F}(\mathbf{q}) = {}^{0}T_{1}(q_1)\;{}^{1}T_{2}(q_2)\cdots{}^{n-1}T_{n}(q_n)$$

where a fixed base transform and a fixed final link-to-flange transform may be included if the DH frames do not coincide with $\{B\}$ and $\{F\}$.

[Unverified] Modified (proximal) DH and standard DH assign frames differently and yield different parameter tables for the same robot; verify which convention a given parameter table uses before implementing.

#### Product of Exponentials (PoE) Formulation

An alternative that avoids frame-assignment conventions describes each joint as a screw axis $\mathcal{S}_i = [\boldsymbol{\omega}_i;\,\mathbf{v}_i]$ expressed in the base frame:

$${}^{B}T_{F}(\mathbf{q}) = e^{[\mathcal{S}_1]q_1}\,e^{[\mathcal{S}_2]q_2}\cdots e^{[\mathcal{S}_n]q_n}\,M$$

where $M$ is the flange pose at the zero (home) configuration. For a revolute joint with unit axis direction $\boldsymbol{\omega}$ through point $\mathbf{q}_s$, $\mathbf{v} = -\boldsymbol{\omega}\times\mathbf{q}_s$.

**Tool offset in PoE form**: replace the home pose with the TCP's home pose, $M_T = M\,{}^{F}T_{T}$, so that

$${}^{B}T_{T}(\mathbf{q}) = e^{[\mathcal{S}_1]q_1}\cdots e^{[\mathcal{S}_n]q_n}\,M_T$$

The screw axes are unchanged by the tool; only the home configuration $M$ changes. This is a compact way to incorporate any tool.

#### Forward Kinematics With Tool Offset

$${}^{B}T_{T}(\mathbf{q}) = {}^{B}T_{F}(\mathbf{q})\;{}^{F}T_{T}$$

In block form, the TCP position and orientation are:

$${}^{B}R_{T} = {}^{B}R_{F}(\mathbf{q})\,{}^{F}R_{T}, \qquad {}^{B}\mathbf{p}_{T} = {}^{B}R_{F}(\mathbf{q})\,{}^{F}\mathbf{p}_{T} + {}^{B}\mathbf{p}_{F}(\mathbf{q})$$

The second term shows how the tool offset $\,{}^{F}\mathbf{p}_{T}$ is rotated by the flange orientation and added to the flange position, so tip position depends on wrist orientation.

---

### Worked Example: Planar Two-Link Arm With a Tool Offset

Consider a planar 2R arm in the $x$-$y$ plane with link lengths $L_1$ and $L_2$, joint angles $\theta_1$, $\theta_2$. The flange (end of link 2) pose is:

$$x_F = L_1\cos\theta_1 + L_2\cos(\theta_1+\theta_2), \qquad y_F = L_1\sin\theta_1 + L_2\sin(\theta_1+\theta_2), \qquad \phi_F = \theta_1 + \theta_2$$

A tool of length $d$ is mounted along the flange $x$-axis, with the TCP at $(d, 0)$ in the flange frame and no rotation offset. Then:

$$x_T = x_F + d\cos\phi_F, \qquad y_T = y_F + d\sin\phi_F, \qquad \phi_T = \phi_F$$

**Numerical FK**: $L_1 = 400$ mm, $L_2 = 300$ mm, $d = 100$ mm, $\theta_1 = 30^\circ$, $\theta_2 = 45^\circ$.

- $\phi_F = 75^\circ$
- $x_F = 400\cos 30^\circ + 300\cos 75^\circ = 346.41 + 77.65 = 424.06$ mm
- $y_F = 400\sin 30^\circ + 300\sin 75^\circ = 200.00 + 289.78 = 489.78$ mm
- $x_T = 424.06 + 100\cos 75^\circ = 424.06 + 25.88 = 449.94$ mm
- $y_T = 489.78 + 100\sin 75^\circ = 489.78 + 96.59 = 586.37$ mm

**Planar IK with tool offset**: given a desired TCP pose $(x_T^*, y_T^*, \phi^*)$, first recover the flange target by subtracting the rotated tool offset:

$$x_F^* = x_T^* - d\cos\phi^*, \qquad y_F^* = y_T^* - d\sin\phi^*$$

Then solve the standard two-link IK for the flange point:

$$\cos\theta_2 = \frac{x_F^{*2} + y_F^{*2} - L_1^2 - L_2^2}{2L_1L_2}$$



$$\theta_2 = \pm\arccos(\cos\theta_2)$$



$$\theta_1 = \text{atan2}(y_F^*, x_F^*) - \text{atan2}\left(L_2\sin\theta_2,\; L_1 + L_2\cos\theta_2\right)$$

The sign of $\theta_2$ selects **elbow-up** versus **elbow-down**. Reachability requires $|\cos\theta_2| \le 1$; otherwise the flange target lies outside the workspace.

**Numerical IK check**: using the TCP pose from above, $\phi^* = 75^\circ$: $x_F^* = 449.94 - 25.88 = 424.06$ and $y_F^* = 586.37 - 96.59 = 489.78$, which recovers the original flange point. Then $\cos\theta_2 = (424.06^2 + 489.78^2 - 400^2 - 300^2)/(2 \cdot 400 \cdot 300)$. Computing: $424.06^2 = 179{,}robot$... explicitly $179{,}827$, $489.78^2 = 239{,}884$, sum $= 419{,}711$, minus $250{,}000$ gives $169{,}711$, divided by $240{,}000$ yields $0.7071$, so $\theta_2 = 45^\circ$ (elbow-down branch), matching the original input.

---

### Inverse Kinematics With a Tool Offset (General Case)

#### Step 1: Convert the TCP Target to a Flange Target

$${}^{B}T_{F}^{*} = {}^{B}T_{T}^{*}\,\left({}^{F}T_{T}\right)^{-1}$$

with the structured inverse:

$$\left({}^{F}T_{T}\right)^{-1} = \begin{bmatrix} {}^{F}R_{T}^{T} & -{}^{F}R_{T}^{T}\,{}^{F}\mathbf{p}_{T} \\ \mathbf{0}^{T} & 1 \end{bmatrix}$$

#### Step 2: Solve the Flange IK

Apply the manipulator's IK (analytic or numeric) to ${}^{B}T_{F}^{*}$ to obtain candidate joint vectors $\{\mathbf{q}^{(k)}\}$.

#### Step 3: Select a Solution

Choose among candidates using joint limits, collision checks, proximity to the current configuration, and singularity avoidance (see Solution Selection below).

#### Why the Offset Matters for IK

Because the offset shifts the flange target relative to the TCP target, an unreachable TCP pose can arise even when the TCP position is inside the nominal flange workspace. A long tool pointing at a workpiece may demand the flange to be far from the workpiece along the tool axis, changing reachability and the available orientation range.

---

### Analytic IK for a Six-Axis Arm With a Spherical Wrist

Many industrial robots (for example, PUMA-style and several common 6R arms) have three consecutive wrist axes intersecting at a single **wrist center** $\mathbf{p}_w$. This allows the IK to decouple into a position problem for joints 1 to 3 and an orientation problem for joints 4 to 6.

#### Wrist Center With the Tool Offset

For a spherical wrist with flange offset $d_6$ along the flange $z$-axis from the wrist center, and a tool offset ${}^{F}T_{T}$, the wrist center is found by backing off from the TCP:

$$\mathbf{p}_w = \mathbf{p}_{T}^{*} - R_{T}^{*}\left({}^{F}R_{T}^{T}\,{}^{F}\mathbf{p}_{T}\right)\!\Big|_{\text{via flange}} - d_6\,\hat{\mathbf{z}}_F^{*}$$

More clearly, first compute the flange target $({}^{B}R_{F}^{*}, {}^{B}\mathbf{p}_{F}^{*})$ from Step 1, and then:

$$\mathbf{p}_w = {}^{B}\mathbf{p}_{F}^{*} - d_6\,{}^{B}R_{F}^{*}\,\hat{\mathbf{e}}_z, \qquad \hat{\mathbf{e}}_z = [0,\,0,\,1]^{T}$$

The wrist center is thus determined by the flange target, which depends on the tool offset. Different tools therefore produce different wrist-center locations for the same TCP target.

#### Decoupled Solution Outline

1. **Wrist center**: compute $\mathbf{p}_w$ as above.
2. **Joint 1**: $\theta_1 = \text{atan2}(p_{w,y}, p_{w,x})$ (and $\theta_1 + \pi$ for the "back" solution), adjusted for any shoulder offset.
3. **Joints 2 and 3**: solve the planar two-link problem in the arm plane using the distance from the shoulder to the wrist center (law of cosines), yielding elbow-up and elbow-down branches.
4. **Orientation**: compute ${}^{3}R_{6} = \left({}^{0}R_{3}\right)^{T}\,{}^{B}R_{F}^{*}$, then extract $\theta_4,\theta_5,\theta_6$ from the Euler-angle structure of the wrist (for example, ZYZ):

$$\theta_5 = \text{atan2}\left(\sqrt{r_{13}^2 + r_{23}^2},\; r_{33}\right)$$



$$\theta_4 = \text{atan2}(r_{23}, r_{13}), \qquad \theta_6 = \text{atan2}(r_{32}, -r_{31})$$

where $r_{ij}$ are the entries of ${}^{3}R_{6}$. The wrist-flip alternative sets $\theta_5 \to -\theta_5$ with $\theta_4 \to \theta_4 + \pi$ and $\theta_6 \to \theta_6 + \pi$. The exact formulas depend on the wrist's axis arrangement and sign conventions of the specific robot.

#### Number of Solutions

A general 6R arm with a spherical wrist yields up to **8 distinct solutions** for a reachable pose: 2 (shoulder left/right) × 2 (elbow up/down) × 2 (wrist flip/no-flip). Additional solutions exist by adding $2\pi$ multiples within joint limits. A general 6R without special geometry has up to 16 solutions, usually found numerically.

```mermaid
flowchart TD
    A[Desired TCP pose ^B T_T*] --> B[Compute flange target ^B T_F* = ^B T_T* x inverse of ^F T_T]
    B --> C[Compute wrist center p_w = p_F* - d6 * R_F* * ez]
    C --> D[Solve joint 1: two shoulder branches]
    D --> E[Solve joints 2 and 3: elbow up / down]
    E --> F[Compute ^3 R_6 = transpose of ^0 R_3 times R_F*]
    F --> G[Solve joints 4, 5, 6: wrist flip / no flip]
    G --> H[Filter by joint limits and collisions]
    H --> I[Select best solution]
```

---

### Numerical Inverse Kinematics

When no closed form exists (non-spherical wrists, redundant arms, offset wrists), iterative methods solve IK using the Jacobian.

#### Task-Space Error Definition

Define the pose error between the current TCP pose ${}^{B}T_{T}(\mathbf{q})$ and the target ${}^{B}T_{T}^{*}$ as a 6-vector $\mathbf{e} = [\mathbf{e}_p;\,\mathbf{e}_R]$:

$$\mathbf{e}_p = \mathbf{p}_T^{*} - \mathbf{p}_T(\mathbf{q}), \qquad \mathbf{e}_R = \text{log}\left(R_T^{*}\,R_T(\mathbf{q})^{T}\right)^{\vee}$$

where $\text{log}(\cdot)^{\vee}$ extracts the rotation vector (axis times angle) from the relative rotation, expressed in the base frame.

#### Jacobian at the TCP

The **geometric Jacobian** $J(\mathbf{q}) \in \mathbb{R}^{6\times n}$ maps joint rates to the TCP's linear and angular velocity:

$$\begin{bmatrix} \mathbf{v}_T \\ \boldsymbol{\omega}_T \end{bmatrix} = J_T(\mathbf{q})\,\dot{\mathbf{q}}$$

For revolute joint $i$ with unit axis $\mathbf{z}_{i-1}$ passing through point $\mathbf{o}_{i-1}$ (both expressed in the base frame), the column is:

$$J_{T,i} = \begin{bmatrix} \mathbf{z}_{i-1}\times\left(\mathbf{p}_T - \mathbf{o}_{i-1}\right) \\ \mathbf{z}_{i-1} \end{bmatrix}$$

The tool offset appears through $\mathbf{p}_T$: the linear part uses the TCP position rather than the flange position, so a longer tool lengthens the lever arm $\mathbf{p}_T - \mathbf{o}_{i-1}$ and increases the linear velocity produced per unit joint rate.

**Relation between flange and TCP Jacobians**: with $\mathbf{r} = {}^{B}R_{F}\,{}^{F}\mathbf{p}_{T}$ (the tool offset vector expressed in the base frame),

$$J_T = \begin{bmatrix} I & -[\mathbf{r}]_{\times} \\ 0 & I \end{bmatrix} J_F$$

This follows from $\mathbf{v}_T = \mathbf{v}_F + \boldsymbol{\omega}\times\mathbf{r}$, and it shows exactly how a tool offset modifies the differential kinematics. The angular Jacobian is unchanged.

#### Damped Least Squares (Levenberg-Marquardt) Update

Newton-type updates with the pseudoinverse are unstable near singularities. The damped least-squares update is:

$$\Delta\mathbf{q} = J^{T}\left(J J^{T} + \lambda^{2} I\right)^{-1}\mathbf{e}$$

with damping factor $\lambda > 0$. Iterate $\mathbf{q}_{k+1} = \mathbf{q}_k + \Delta\mathbf{q}$ until $\|\mathbf{e}\|$ falls below a tolerance or a maximum iteration count is reached. Larger $\lambda$ improves stability near singularities at the cost of slower convergence and residual error.

#### Numerical IK Code (Python)

```python
import numpy as np

def skew(v):
    return np.array([[0, -v[2], v[1]],
                     [v[2], 0, -v[0]],
                     [-v[1], v[0], 0]])

def rot_log(R):
    """Rotation matrix -> rotation vector (axis * angle)."""
    cos_t = (np.trace(R) - 1.0) / 2.0
    cos_t = np.clip(cos_t, -1.0, 1.0)
    theta = np.arccos(cos_t)
    if theta < 1e-9:
        return np.zeros(3)
    if abs(theta - np.pi) < 1e-6:
        # near pi: extract axis from the symmetric part
        A = (R + np.eye(3)) / 2.0
        k = np.sqrt(np.maximum(np.diag(A), 0))
        # fix signs using off-diagonal entries
        k[1] = np.copysign(k[1], R[0, 1] + R[1, 0]) if k[0] > 1e-6 else k[1]
        k[2] = np.copysign(k[2], R[0, 2] + R[2, 0]) if k[0] > 1e-6 else k[2]
        return theta * k / (np.linalg.norm(k) + 1e-12)
    w = np.array([R[2, 1] - R[1, 2], R[0, 2] - R[2, 0], R[1, 0] - R[0, 1]])
    return theta / (2.0 * np.sin(theta)) * w

def ik_dls(fk_flange, jac_flange, T_F_T, T_goal_tcp, q0,
           lam=0.05, tol=1e-6, max_iter=200, step_limit=0.2):
    """
    fk_flange(q)   -> 4x4 flange pose in base
    jac_flange(q)  -> 6xn geometric Jacobian at the flange origin (linear over angular)
    T_F_T          -> 4x4 tool offset (flange -> TCP)
    T_goal_tcp     -> 4x4 desired TCP pose in base
    """
    q = np.array(q0, dtype=float)
    for _ in range(max_iter):
        T_B_F = fk_flange(q)
        T_B_T = T_B_F @ T_F_T
        e_p = T_goal_tcp[:3, 3] - T_B_T[:3, 3]
        e_R = rot_log(T_goal_tcp[:3, :3] @ T_B_T[:3, :3].T)
        e = np.concatenate([e_p, e_R])
        if np.linalg.norm(e) < tol:
            return q, True

        # Shift the Jacobian from the flange to the TCP
        r = T_B_F[:3, :3] @ T_F_T[:3, 3]
        Lmat = np.eye(6)
        Lmat[:3, 3:] = -skew(r)
        J = Lmat @ jac_flange(q)

        JJt = J @ J.T + (lam ** 2) * np.eye(6)
        dq = J.T @ np.linalg.solve(JJt, e)

        # Limit the step size for robustness
        n = np.linalg.norm(dq)
        if n > step_limit:
            dq *= step_limit / n
        q += dq
    return q, False
```

The routine explicitly shifts the flange Jacobian to the TCP using $J_T = L(\mathbf{r})\,J_F$, with $L = \begin{bmatrix} I & -[\mathbf{r}]_\times \\ 0 & I\end{bmatrix}$, so any tool offset is handled uniformly.

**Convergence behavior** [Inference]: Newton-type IK converges quickly near the solution but may fail from poor initial guesses or near singularities; results depend on the initial guess, damping value, and joint limits, so seeding with the previous solution along a path is standard practice.

---

### Redundancy and Tool Symmetry

Tool geometry can introduce extra freedom or constraints.

| Situation | Effect on IK | Handling |
| --- | --- | --- |
| Axisymmetric tool (welding torch, drill, deburring tool, dispensing needle) | Rotation about the tool axis does not affect the process, so one DOF is redundant for a 5-DOF task | Treat as 5D task; use the free rotation to avoid limits, singularities, or collisions |
| Symmetric gripper (parallel jaws) | Grasp is equivalent under 180° rotation about the approach axis | Evaluate both grasp orientations and choose the better joint solution |
| Redundant arm ($n > 6$, e.g., 7-DOF) | Infinite solution family (null space) | Add secondary objectives via null-space projection |

#### Null-Space Optimization for Redundancy

For a redundant manipulator, the general velocity solution is:

$$\dot{\mathbf{q}} = J^{+}\,\mathbf{v} + \left(I - J^{+}J\right)\dot{\mathbf{q}}_0$$

where $J^{+}$ is the pseudoinverse, $\mathbf{v}$ is the commanded TCP twist, and $\dot{\mathbf{q}}_0$ is an arbitrary joint velocity projected into the null space. A common choice is the gradient of a secondary cost such as distance to joint limits:

$$\dot{\mathbf{q}}_0 = -k\,\nabla_{\mathbf{q}}\,H(\mathbf{q}), \qquad H(\mathbf{q}) = \sum_{i}\left(\frac{q_i - \bar{q}_i}{q_{i,\max} - q_{i,\min}}\right)^{2}$$

where $\bar{q}_i$ is the mid-range joint value. The null-space term moves joints without altering the TCP twist (to first order).

**Example: Symmetric Tool as a Free Angle**

For a drilling task, the target constrains the TCP position and the tool axis direction (5 constraints), leaving rotation $\gamma$ about the tool axis free. Sweeping $\gamma$ over $[0, 2\pi)$ produces a one-parameter family of flange targets:

$${}^{B}T_{T}^{*}(\gamma) = {}^{B}T_{T,0}^{*}\,R_z(\gamma)$$

Each $\gamma$ yields a flange target and a set of joint solutions; the best $\gamma$ maximizes a margin such as distance to joint limits or manipulability.

---

### Singularities and the Tool Offset

At a **kinematic singularity**, the Jacobian loses rank ($\det J = 0$ for square $J$), some Cartesian directions become unattainable, and joint rates grow without bound for commanded motions.

| Singularity type (6R arm with spherical wrist) | Condition | Consequence |
| --- | --- | --- |
| Wrist singularity | $\theta_5 = 0$ (axes 4 and 6 aligned, for the typical wrist arrangement) | Joints 4 and 6 become indistinguishable; only their sum is determined |
| Shoulder singularity | Wrist center lies on the joint-1 axis | Joint 1 is indeterminate; small motions demand large $\dot\theta_1$ |
| Elbow singularity | Arm fully stretched or folded ($\theta_3$ at extension limit) | Loss of radial motion capability |

The tool offset changes where these singularities occur in TCP space. The **wrist singularity** depends on the flange orientation, and the **shoulder** and **elbow** conditions depend on the wrist-center location, which shifts with the tool offset. A tool that extends far beyond the flange, or that places the wrist center near the base axis for certain target orientations, can bring singularities into the working area.

**Manipulability measure** (Yoshikawa):

$$w(\mathbf{q}) = \sqrt{\det\left(J J^{T}\right)}$$

which approaches zero near singularities. Use $w$ or the smallest singular value $\sigma_{\min}(J)$ to monitor proximity. The condition number:

$$\kappa(J) = \frac{\sigma_{\max}(J)}{\sigma_{\min}(J)}$$

indicates how unevenly the arm can move in different directions; high values warn of near-singular behavior.

**Practical implication for tooling**: because $J_T = L(\mathbf{r})J_F$, a long tool amplifies angular joint motion into linear tip motion by the lever arm $|\mathbf{r}|$. For example, with $|\mathbf{r}| = 0.3$ m and a wrist-joint rate of 1 rad/s, the tip acquires up to about 0.3 m/s of additional linear velocity from that rotation alone. This affects speed limits, especially in collaborative applications, where the TCP speed (not the flange speed) is what safety limits typically constrain.

---

### Solution Selection

When multiple IK solutions exist, choose according to a prioritized rule set:

1. **Joint limits**: discard solutions violating mechanical or software limits (accounting for multi-turn joints).
2. **Collision-free**: check the arm, tool, and part against the environment and self-collision.
3. **Continuity**: prefer the solution minimizing joint-space distance from the previous configuration to avoid configuration flips mid-path:

$$\mathbf{q}^{*} = \arg\min_{k}\;\left\|W\left(\mathbf{q}^{(k)} - \mathbf{q}_{prev}\right)\right\|_{2}$$

with weight matrix $W$ (larger weights on heavier proximal joints).

4. **Singularity margin**: prefer solutions with larger manipulability $w(\mathbf{q})$.

5. **Cable and dress-pack limits**: avoid excessive wrist winding.

**Configuration flags**: industrial controllers use configuration parameters (for example, shoulder, elbow, and wrist flags, or turn numbers) stored with each taught point to disambiguate among IK solutions. [Unverified] The naming and encoding of these flags differ by manufacturer.

---

### Cartesian Path Interpolation With Tool Offsets

For straight-line and reorientation paths of the TCP, interpolate the TCP pose and solve IK at each step.

#### Linear Interpolation

Position: $\mathbf{p}(s) = (1-s)\,\mathbf{p}_0 + s\,\mathbf{p}_1$ with $s \in [0,1]$.

Orientation: spherical linear interpolation (SLERP) of unit quaternions $\mathbf{q}_0, \mathbf{q}_1$:

$$\mathbf{q}(s) = \frac{\sin\left((1-s)\Omega\right)}{\sin\Omega}\,\mathbf{q}_0 + \frac{\sin(s\Omega)}{\sin\Omega}\,\mathbf{q}_1, \qquad \cos\Omega = \mathbf{q}_0\cdot\mathbf{q}_1$$

For each $s$, form ${}^{B}T_{T}^{*}(s)$, convert to a flange target via the inverse tool offset, and solve IK seeded with the previous solution.

#### Reorientation About the TCP

A key property of a correct TCP: pure orientation changes keep the tip fixed. With $\mathbf{p}_T$ constant and $R_T(s)$ varying, the flange target becomes:

$${}^{B}\mathbf{p}_{F}^{*}(s) = \mathbf{p}_T - R_T(s)\,{}^{F}R_{T}^{T}\,{}^{F}\mathbf{p}_{T}, \qquad {}^{B}R_{F}^{*}(s) = R_T(s)\,{}^{F}R_{T}^{T}$$

The flange therefore moves along an arc around the fixed tip as the orientation changes. If the TCP were wrong, the tip would drift.

#### Sampling Guidance

- Choose the Cartesian step size to bound the maximum joint step (for example, so that $\|\Delta\mathbf{q}\|_\infty$ stays under a set limit).
- Monitor the Jacobian condition; slow the motion or add damping approaching singularities.
- Recompute IK at the controller's interpolation rate; typical industrial controllers interpolate at millisecond-level cycles, though rates vary by controller.

---

### Worked Example: Spherical-Wrist Robot With a Tilted Tool

**Given**: a 6R arm with a spherical wrist and $d_6 = 80$ mm. A torch is mounted with offset ${}^{F}T_{T}$ = rotation $R_y(20^\circ)$ and translation $[50,\;0,\;300]^{T}$ mm. Target TCP pose in the base frame: position $[700,\;100,\;300]^{T}$ mm, orientation $R_T^{*} = R_x(180^\circ)$ (tool axis pointing down).

**Step 1: Flange target**

$${}^{B}R_{F}^{*} = R_T^{*}\,\left({}^{F}R_{T}\right)^{T} = R_x(180^\circ)\,R_y(-20^\circ)$$



$${}^{B}\mathbf{p}_{F}^{*} = \mathbf{p}_T^{*} - {}^{B}R_{F}^{*}\,{}^{F}\mathbf{p}_{T}$$

Evaluate with $R_x(180^\circ) = \text{diag}(1,-1,-1)$ and $R_y(-20^\circ) = \begin{bmatrix} 0.9397 & 0 & -0.3420 \\ 0 & 1 & 0 \\ 0.3420 & 0 & 0.9397 \end{bmatrix}$:

$${}^{B}R_{F}^{*} = \begin{bmatrix} 0.9397 & 0 & -0.3420 \\ 0 & -1 & 0 \\ -0.3420 & 0 & -0.9397 \end{bmatrix}$$



$${}^{B}R_{F}^{*}\begin{bmatrix} 50 \\ 0 \\ 300 \end{bmatrix} = \begin{bmatrix} 46.99 - 102.60 \\ 0 \\ -17.10 - 281.91 \end{bmatrix} = \begin{bmatrix} -55.61 \\ 0 \\ -299.01 \end{bmatrix}$$



$${}^{B}\mathbf{p}_{F}^{*} = \begin{bmatrix} 700 \\ 100 \\ 300 \end{bmatrix} - \begin{bmatrix} -55.61 \\ 0 \\ -299.01 \end{bmatrix} = \begin{bmatrix} 755.61 \\ 100 \\ 599.01 \end{bmatrix} \text{ mm}$$

**Step 2: Wrist center**

$$\mathbf{p}_w = {}^{B}\mathbf{p}_{F}^{*} - d_6\,{}^{B}R_{F}^{*}\,\hat{\mathbf{e}}_z = \begin{bmatrix} 755.61 \\ 100 \\ 599.01 \end{bmatrix} - 80\begin{bmatrix} -0.3420 \\ 0 \\ -0.9397 \end{bmatrix} = \begin{bmatrix} 782.97 \\ 100 \\ 674.18 \end{bmatrix} \text{ mm}$$

**Step 3: Joint 1**: $\theta_1 = \text{atan2}(100,\,782.97) \approx 7.28^\circ$ (ignoring shoulder offset), with an alternative branch at $\theta_1 + 180^\circ$.

**Steps 4 to 6**: solve joints 2 and 3 from the wrist-center distance using the law of cosines with the robot's link lengths, then extract joints 4 to 6 from ${}^{3}R_{6} = ({}^{0}R_{3})^{T}\,{}^{B}R_{F}^{*}$.

**Observation**: the wrist center for the tilted torch differs substantially from the case with no tool offset, illustrating why IK must use the correct tool data, and why swapping a tool without updating the TCP produces gross positioning errors.

---

### Implementation Patterns in Robotics Software

#### ROS 2 and MoveIt

MoveIt plans for a specified **tip link**. Define the TCP as a fixed link attached to the flange in the robot description, then set it as the tip of the planning group's kinematic chain, so IK solvers (KDL, TRAC-IK, or analytic plugins such as IKFast) target the TCP.

```xml
<link name="tool0"/>
<link name="tcp"/>
<joint name="tool0_to_tcp" type="fixed">
  <parent link="tool0"/>
  <child link="tcp"/>
  <origin xyz="0.050 0.0 0.300" rpy="0 0.349 0"/>  <!-- 20 deg about Y -->
</joint>
```

When the tool changes, alter only this fixed joint, and regenerate any analytic IK plugin if it was built for a different tip link. [Unverified] IKFast plugins are generated for a specific base and tip link; changing the tip link generally requires regenerating the solver, whereas numeric solvers adapt automatically.

#### Controller-Level Tool Data

Industrial controllers store tool data (TCP transform and payload) and use it internally in Cartesian motion commands. When a linear move to a Cartesian target is commanded, the controller performs: tool offset removal, IK, solution selection by configuration flags, and joint interpolation or Cartesian interpolation with repeated IK.

#### Consistency Checks (FK-IK Round Trip)

```python
def roundtrip_check(fk_flange, ik_solve, T_F_T, q_test, tol=1e-6):
    T_B_T = fk_flange(q_test) @ T_F_T             # forward with tool
    T_F_goal = T_B_T @ np.linalg.inv(T_F_T)       # equals fk_flange(q_test)
    q_sols = ik_solve(T_F_goal)                    # all IK solutions
    ok = any(np.linalg.norm(fk_flange(q) @ T_F_T - T_B_T) < tol for q in q_sols)
    return ok
```

Round-trip testing (FK then IK then FK) across random joint samples is a standard unit test that catches convention errors (DH conventions, offsets, angle wrapping).

---

### Sources of Error and Accuracy

| Error source | Effect on FK/IK | Mitigation |
| --- | --- | --- |
| Inaccurate tool offset | Systematic tip error $\delta\mathbf{x} = R_F\,\delta\mathbf{t}$, direction rotating with the flange | Multi-point calibration; reorientation verification |
| Tool axis angular error | Tip error up to $L\,\delta\theta$ for tool length $L$ | Orientation calibration; rigid mounting |
| Robot kinematic parameter error (link lengths, joint zeros) | Position error that varies across the workspace | Kinematic calibration with an external measurement system |
| Joint compliance and payload deflection | Load-dependent tip error | Correct payload data; stiffness-aware models |
| Thermal drift | Slow parameter change | Warm-up cycles; periodic recalibration |
| Numerical conditioning | IK failure near singularities | Damped least squares; solution filtering |

**Repeatability versus absolute accuracy**: robots are typically much more repeatable than absolutely accurate, so a taught point at a given TCP is reproduced well, but a point computed offline from a CAD model may show larger errors unless kinematic and tool calibration are performed. [Inference] Magnitudes vary by robot model and payload and should be taken from the manufacturer's specification.

---

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Omitting the tool offset inverse in IK | Flange, not TCP, reaches the target | Apply ${}^{B}T_{F}^{*} = {}^{B}T_{T}^{*}({}^{F}T_{T})^{-1}$ |
| Applying the offset on the wrong side of the product | Tip lands rotated or mirrored | Keep chain order ${}^{B}T_{F}\,{}^{F}T_{T}$ |
| Mixing DH conventions | FK disagrees with the robot | Round-trip test and compare with controller-reported poses |
| Ignoring wrist-center shift for analytic IK | Wrong joint 1 to 3 solutions | Recompute $\mathbf{p}_w$ from the flange target |
| Using the flange Jacobian for TCP velocity | Wrong tip speeds, poor Cartesian control | Shift the Jacobian with $L(\mathbf{r})$ |
| Solution flipping mid-path | Sudden large joint motions | Continuity-based selection; keep configuration flags constant |
| Not treating axisymmetric tools as redundant | Unnecessary infeasibility | Use the free tool-axis rotation as a search variable |
| Unreachable orientation due to a long tool | IK failure although the point is reachable | Check reachability of the flange target; vary the free angle or tool geometry |

---

### Conclusion

Tool offsets enter kinematics through one constant transform, ${}^{F}T_{T}$, yet they influence every layer of the problem. In forward kinematics the offset is post-multiplied onto the flange pose to give the TCP pose. In inverse kinematics its inverse is post-multiplied onto the desired TCP pose to give the flange target, which then feeds either an analytic solver (where the offset shifts the wrist center) or an iterative Jacobian-based solver (where the offset appears as a lever arm in the TCP Jacobian). Correct handling extends to solution selection, singularity analysis, redundancy resolution for axisymmetric tools, and Cartesian path interpolation, and its accuracy is bounded by the quality of the calibrated tool data and the robot's kinematic parameters.

**Related Topics**

- Jacobian analysis, manipulability ellipsoids, and singularity avoidance
- Wrench and velocity transformation between flange, sensor, and TCP frames
- Redundancy resolution and null-space control for 7-DOF arms
- Analytic IK generation tools (IKFast) and numeric solvers (KDL, TRAC-IK)
- Trajectory generation: joint-space versus Cartesian interpolation and time-optimal parameterization
- Kinematic calibration for absolute accuracy
- Tool Center Point calibration methods (pivot, multi-point, vision-based)
- Dynamic modeling with tool payload (mass, center of gravity, inertia)
- Collision checking including tool geometry
- Cartesian impedance and compliance control at the TCP