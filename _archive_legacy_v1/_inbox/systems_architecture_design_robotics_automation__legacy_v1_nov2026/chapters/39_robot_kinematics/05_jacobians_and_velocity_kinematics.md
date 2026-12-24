## Jacobians and Velocity Kinematics


### Overview

**Velocity kinematics** describes how joint velocities $\dot q$ produce end-effector velocity. The map between the two is the **Jacobian** $J(q)$, a configuration-dependent matrix that linearizes forward kinematics (FK, the map from joint values to end-effector pose) about the current configuration.

$$\mathcal{V}=J(q)\,\dot q$$

The Jacobian underlies most higher-level robotics functions:

| Use | Role of the Jacobian |
| --- | --- |
| Resolved-rate (Cartesian velocity) control | Converts a commanded tool velocity into joint velocities |
| Numerical inverse kinematics | Supplies the linearization for Newton-type iterations |
| Singularity and dexterity analysis | Its rank and singular values quantify lost or poor mobility |
| Statics and force control | The transpose maps tool wrenches to joint torques |
| Dynamics and operational-space control | Projects joint-space dynamics into task space |
| Calibration and visual servoing | Composite Jacobians relate parameters or image features to motion |

**Key Points**

- The Jacobian is a local, configuration-dependent linear map, so it must be recomputed whenever $q$ changes.
- Several Jacobians exist (geometric, analytic, space, body). They differ in frame, reference point, and orientation parameterization, and mixing them is the most common source of bugs.
- The transpose gives the force-torque relation, and the singular values give the mobility and force limits.

---

### Foundations

#### Differentiating Forward Kinematics

If the task is described by coordinates $x=f(q)\in\mathbb{R}^m$ (for example, position plus Euler angles), the chain rule gives

$$\dot x=\frac{\partial f}{\partial q}\dot q=J_a(q)\,\dot q,\qquad (J_a)_{ij}=\frac{\partial f_i}{\partial q_j}$$

This is the **analytic Jacobian** of that coordinate choice. The Jacobian with respect to a rigid-body velocity (a twist) is called the **geometric Jacobian** and is described below.

#### Rigid-Body Velocity Refresher

A rigid body with pose $T=(R,p)\in SE(3)$ has angular velocity $\omega$ and linear velocity $\dot p$. The **skew-symmetric matrix** $[\omega]$ satisfies $[\omega]a=\omega\times a$. In the base (world) frame,

$$\dot R=[\omega]\,R,\qquad \dot R=R\,[\omega_b]\ \text{ in the body frame}$$

A **twist** $\mathcal V=(\omega,v)\in\mathbb{R}^6$ packages both. Two standard definitions are used:

| Twist | Definition | Components |
| --- | --- | --- |
| Spatial (space) twist $\mathcal V_s$ | $[\mathcal V_s]=\dot T T^{-1}$ | $\omega_s=$ world-frame angular velocity; $v_s=\dot p-\omega_s\times p$ is the velocity of the (imaginary) body point currently at the base origin |
| Body twist $\mathcal V_b$ | $[\mathcal V_b]=T^{-1}\dot T$ | $\omega_b=R^T\omega_s$; $v_b=R^T\dot p$ is the end-effector origin's velocity in the end-effector frame |

They are related by the **adjoint map**, which changes the frame in which a twist is expressed:

\mathcal V_s=\mathrm{Ad}_T\,\mathcal V_b,\qquad \mathrm{Ad}_T=\begin{bmatrix}R&0\\[p]R&R\end{bmatrix}\ \ \text{(for the ordering }(\omega,v))

A **wrench** $F=(f,m)$ (force and moment) is the dual quantity.

#### Changing the Reference Point and Frame

Velocity of a point $Q$ on a rigid body relative to a point $P$ on it: $v_Q=v_P+\omega\times r_{PQ}$ with $r_{PQ}=Q-P$. In matrix form (both expressed in the same frame, ordering $(v,\omega)$):

$$J_Q=\begin{bmatrix}I&-[r_{PQ}]\\0&I\end{bmatrix}J_P$$

Re-expressing a geometric Jacobian in frame $\{A\}$ given its expression in frame $\{B\}$ rotates both blocks:

$$J^{A}=\begin{bmatrix}R_{AB}&0\\0&R_{AB}\end{bmatrix}J^{B}$$



---

### Geometric Jacobian

For a serial chain, the geometric Jacobian is built one column per joint. Let $z_i$ be the world-frame unit axis of joint $i$, $p_i$ a point on that axis, and $p_e$ the end-effector origin:

$$J_i=\begin{bmatrix}z_i\times(p_e-p_i)\\z_i\end{bmatrix}\ \ \text{(revolute)},\qquad J_i=\begin{bmatrix}z_i\\0\end{bmatrix}\ \ \text{(prismatic)}$$

Each column is the end-effector twist produced by moving only that joint at unit speed. With Denavit–Hartenberg frames, $z_{i-1}$ is the third column of the rotation of frame $i-1$ and $p_{i-1}$ is its origin.

**Algorithm (single pass, $O(n)$):**

1. Compute the transform of each frame by successive multiplication, storing $z_i$ and $p_i$.
2. After the last frame, take $p_e$.
3. Fill each column with the cross-product formula.

**Worked example: planar 2R arm** (link lengths $L_1,L_2$; joint angles $q_1,q_2$)

$$p=\begin{bmatrix}L_1\cos q_1+L_2\cos q_{12}\\L_1\sin q_1+L_2\sin q_{12}\end{bmatrix},\qquad J=\begin{bmatrix}-L_1\sin q_1-L_2\sin q_{12}&-L_2\sin q_{12}\\L_1\cos q_1+L_2\cos q_{12}&L_2\cos q_{12}\end{bmatrix}$$

with $q_{12}=q_1+q_2$. Its determinant is

$$\det J=L_1L_2\sin q_2$$

so the arm is singular whenever $q_2=0$ (fully stretched) or $q_2=\pi$ (folded).

---

### Space and Body Jacobians (Product of Exponentials)

Kinematics can be described with **screw axes** $S_i=(\omega_i,v_i)$ expressed in the base frame, with $v_i=-\omega_i\times r_i$ for a revolute axis through $r_i$, and $M$ the home pose of the end-effector:

$$T(q)=e^{[S_1]q_1}\cdots e^{[S_n]q_n}M$$

The **space Jacobian** gives the spatial twist $\mathcal V_s=J_s\dot q$:

$$J_{s,i}=\mathrm{Ad}_{e^{[S_1]q_1}\cdots e^{[S_{i-1}]q_{i-1}}}\,S_i$$

The **body Jacobian** uses body screws $B_i=\mathrm{Ad}_{M^{-1}}S_i$ and gives $\mathcal V_b=J_b\dot q$:

$$J_{b,i}=\mathrm{Ad}_{e^{-[B_n]q_n}\cdots e^{-[B_{i+1}]q_{i+1}}}\,B_i,\qquad J_b=\mathrm{Ad}_{T^{-1}}\,J_s$$

**Conversion to the geometric Jacobian** (velocity of the end-effector origin in the world frame, ordering $(v,\omega)$): since $\dot p=v_s+\omega_s\times p=v_s-[p]\omega_s$,

$$J_g=\begin{bmatrix}J_{s,v}-[p]\,J_{s,\omega}\\J_{s,\omega}\end{bmatrix}$$

**Caution on ordering.** Some references and libraries order twists as $(\omega,v)$ and others as $(v,\omega)$. Check the convention before combining a Jacobian with wrenches, errors, or other libraries' functions.

---

### Analytic Jacobian and Orientation Parameterizations

An **analytic Jacobian** relates $\dot q$ to the derivative of the chosen pose coordinates $(p,\phi)$, where $\phi$ is an orientation parameterization. The angular velocity is linked to the parameter rates by a representation matrix $T_r(\phi)$:

$$\omega=T_r(\phi)\,\dot\phi\;\Rightarrow\;J_a=\begin{bmatrix}I&0\\0&T_r(\phi)^{-1}\end{bmatrix}J_g$$

For ZYX Euler angles (roll $\varphi$ about $x$, pitch $\theta$ about $y$, yaw $\psi$ about $z$, $R=R_z(\psi)R_y(\theta)R_x(\varphi)$), with $\phi=(\varphi,\theta,\psi)$:

$$T_r(\phi)=\begin{bmatrix}\cos\psi\cos\theta&-\sin\psi&0\\\sin\psi\cos\theta&\cos\psi&0\\-\sin\theta&0&1\end{bmatrix},\qquad \det T_r=\cos\theta$$

At $\theta=\pm\pi/2$ (gimbal lock) $T_r$ is singular and $J_a$ is undefined. This is a **representation singularity**, distinct from a physical (kinematic) singularity of the robot. Practical consequences:

- Use the geometric Jacobian, with twist or rotation-vector errors, for control and IK.
- Use an analytic Jacobian only when the task is defined in a minimal coordinate set (for example, matching a specification given in Euler angles).
- For quaternion orientation, the kinematic relation is $\dot{\mathbf q}_{\mathrm{quat}}=\tfrac12\,\omega\otimes\mathbf q_{\mathrm{quat}}$, which has no representation singularity but has a unit-norm constraint.

---

### Velocity Propagation

The Jacobian can also be obtained by propagating velocities link by link from the base. For revolute joints, with $r_{i-1,i}$ the vector from frame $i-1$ to frame $i$:

$$\omega_i=\omega_{i-1}+\dot q_i\,z_{i-1},\qquad v_i=v_{i-1}+\omega_{i-1}\times r_{i-1,i}$$

For a prismatic joint, $\omega_i=\omega_{i-1}$ and $v_i=v_{i-1}+\omega_{i-1}\times r_{i-1,i}+\dot d_i\,z_{i-1}$. Differentiating the end result with respect to $\dot q$ reproduces the geometric Jacobian. This recursion is the first (outward) pass of recursive Newton–Euler algorithms and is how many dynamics libraries produce velocities without forming $J$ explicitly.

---

### Inverse Velocity Kinematics

Given a desired twist $\mathcal V_d$, find joint rates:

$$J(q)\,\dot q=\mathcal V_d$$

| Case | Meaning | Solution |
| --- | --- | --- |
| $n=m$, $J$ full rank | Square, unique | $\dot q=J^{-1}\mathcal V_d$ |
| $n>m$ (redundant), full row rank | Infinitely many | $\dot q=J^{\dagger}\mathcal V_d+(I-J^{\dagger}J)\,\dot q_0$ |
| $n<m$ (under-actuated for the task) | Generally no exact solution | Least squares $\dot q=J^{\dagger}\mathcal V_d$ (minimizes the twist error) |
| Rank-deficient $J$ | Singular | Damped least squares or truncated SVD |

Here $J^\dagger=V\Sigma^{+}U^T$ (from the SVD $J=U\Sigma V^T$) is the Moore–Penrose pseudo-inverse. Each $\dot q_0$ term moves only in the **null space**, producing internal (self) motion without end-effector motion.

**Damped least squares (DLS):**

$$\dot q=J^{T}\big(JJ^{T}+\lambda^{2}I\big)^{-1}\mathcal V_d$$

It minimizes $\lVert J\dot q-\mathcal V_d\rVert^2+\lambda^2\lVert\dot q\rVert^2$, which bounds the gain near singularities at $\tfrac{1}{2\lambda}$ per singular direction.

**Resolved-rate control (closed loop).** With a desired pose trajectory and error $e$:

$$\dot q=J^{\dagger}\big(\mathcal V_d+K\,e\big)$$

The feed-forward term removes tracking lag and the feedback term prevents drift from integrating velocities. When $JJ^\dagger=I$, the error dynamics are $\dot e=-Ke$ (exponential decay).

**Iterative IK connection.** **Numerical inverse kinematics** is the same linearization applied repeatedly: it iterates $q\leftarrow q+J^\dagger e$ (usually damped) until the pose error is within tolerance.

```mermaid
flowchart TD
    A["Desired task twist, current q"] --> B["Compute J of q in a consistent frame"]
    B --> C{"Square and well conditioned?"}
    C -- yes --> D["Solve J dq = V with LU or QR"]
    C -- no --> E{"Smallest singular value below threshold?"}
    E -- yes --> F["Damped least squares or selectively damped inverse"]
    E -- no --> G{"More joints than task dimensions?"}
    G -- yes --> H["Pseudo-inverse plus null-space term"]
    G -- no --> I["Least-squares pseudo-inverse, exact tracking not guaranteed"]
    D --> J["Scale for joint velocity limits"]
    F --> J
    H --> J
    I --> J
    J --> K["Integrate or send velocity command"]
```

---

### Singularities

A configuration $q^*$ is **singular** when $\mathrm{rank}\,J(q^*)<\min(m,n)$. At a singularity:

- The end-effector loses the ability to move in at least one task-space direction, whatever the joint velocities.
- Small task-space velocities in nearby directions need very large joint velocities (the raw inverse gain grows like $1/\sigma_{\min}$).
- Static loads in the lost direction are carried by the structure, with no joint torque needed.

**Classification:**

| Type | Description | Example |
| --- | --- | --- |
| Boundary | At the edge of the workspace | Arm fully stretched or fully folded |
| Interior | Inside the workspace, where axes align | Two wrist axes collinear; wrist center on the first-axis line |
| Representation | Artifact of the parameterization, not the robot | Euler-angle gimbal lock in $J_a$ |

**Planar 2R example.** At $q_2=0$ with $q_1=0$ the arm lies along the $x$-axis and

$$J=\begin{bmatrix}0&0\\2&1\end{bmatrix}$$

The first row is zero, so no joint motion produces velocity along the arm's own axis, and only $y$-velocity is possible.

**Decoupling for spherical-wrist 6R arms.** When the last three joint axes intersect at a point (the wrist center) and the Jacobian is referenced to that point, the three wrist joints produce no linear velocity there. In $(v,\omega)$ ordering the Jacobian becomes block-triangular:

$$J=\begin{bmatrix}J_{11}&0\\J_{21}&J_{22}\end{bmatrix},\qquad \det J=\det J_{11}\,\det J_{22}$$

so arm singularities ($\det J_{11}=0$) and wrist singularities ($\det J_{22}=0$) can be analyzed separately.

**Detection and mitigation:**

- Monitor $\sigma_{\min}(J)$, the condition number $\kappa=\sigma_{\max}/\sigma_{\min}$, or Yoshikawa's measure $w=\sqrt{\det(JJ^T)}$.
- Use damped or selectively damped inverses, ideally with damping that activates only near the singularity.
- Use redundancy to move away (null-space gradient of $w$), or plan paths and trajectories that avoid singular regions.
- Scale or slow task-space velocity as $\sigma_{\min}$ decreases.

---

### Manipulability and Velocity Ellipsoids

Map the set of unit joint rates $\lVert\dot q\rVert\le1$ through $J$. For full row rank, the reachable end-effector velocities form an ellipsoid:

$$\dot x^{T}\big(JJ^{T}\big)^{-1}\dot x\le1$$

Its principal semi-axes are $\sigma_iu_i$, where $U\Sigma V^T=J$. The figure shows this for the planar 2R arm at $q=(0.5,\,1.0)$ rad with unit links.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 290" width="600" height="290" font-family="sans-serif" font-size="12">
<title>Velocity ellipse of a planar 2R arm (svg_diagram)</title>
<text x="300" y="18" text-anchor="middle" font-size="13" fill="currentColor">Joint-rate disc maps to end-effector velocity ellipse (svg_diagram)</text>
<line x1="60" y1="150" x2="240" y2="150" stroke="gray" stroke-width="0.8" />
<line x1="150" y1="60" x2="150" y2="240" stroke="gray" stroke-width="0.8" />
<circle cx="150" cy="150" r="60" fill="#2a7fd4" fill-opacity="0.15" stroke="#2a7fd4" stroke-width="2" />
<text x="150" y="258" text-anchor="middle" fill="currentColor">joint-rate unit disc</text>
<text x="150" y="274" text-anchor="middle" fill="currentColor">(dq1, dq2), radius 1</text>
<line x1="230" y1="150" x2="300" y2="150" stroke="currentColor" stroke-width="1.5" />
<polygon points="300,145 310,150 300,155" fill="currentColor" />
<text x="268" y="142" text-anchor="middle" fill="currentColor">J(q)</text>
<line x1="320" y1="150" x2="580" y2="150" stroke="gray" stroke-width="0.8" />
<line x1="450" y1="45" x2="450" y2="245" stroke="gray" stroke-width="0.8" />
<ellipse cx="450" cy="150" rx="118.5" ry="25.6" transform="rotate(26.16 450 150)" fill="#d9534f" fill-opacity="0.15" stroke="#d9534f" stroke-width="2" />
<line x1="343.6" y1="97.7" x2="556.4" y2="202.3" stroke="currentColor" stroke-dasharray="4 3" />
<line x1="461.3" y1="127" x2="438.7" y2="173" stroke="currentColor" stroke-dasharray="4 3" />
<text x="352" y="90" fill="currentColor">σ1 u1, σ1 = 1.97</text>
<text x="470" y="120" fill="currentColor">σ2 u2, σ2 = 0.43</text>
<text x="450" y="258" text-anchor="middle" fill="currentColor">end-effector velocity ellipse</text>
<text x="450" y="274" text-anchor="middle" fill="currentColor">(dx, dy), q = (0.5, 1.0) rad</text>
</svg>

**Scalar measures:**

| Measure | Definition | Interpretation |
| --- | --- | --- |
| Yoshikawa manipulability | $w=\sqrt{\det(JJ^T)}=\prod_i\sigma_i$ | Volume of the velocity ellipsoid; zero at singularities |
| Minimum singular value | $\sigma_{\min}$ | Worst-case mobility; the direct distance-to-singularity indicator |
| Condition number | $\kappa=\sigma_{\max}/\sigma_{\min}$ | Directional bias; $\kappa=1$ is isotropic |
| Dexterity (reciprocal condition) | $1/\kappa\in[0,1]$ | Normalized isotropy |

**Mixed-unit caution.** Linear rows have units of m/rad of joint, while angular rows are dimensionless per rad, so singular values of the full $6\times n$ Jacobian depend on the chosen length unit. Evaluate position and orientation sub-Jacobians separately or scale by a characteristic length.

**Force ellipsoid.** Restricting joint torques to $\lVert\tau\rVert\le1$ and using $\tau=J^TF$ gives $F^T(JJ^T)F\le1$, an ellipsoid with semi-axes $u_i/\sigma_i$. The velocity and force ellipsoids share principal directions but have reciprocal lengths: directions that are fast are weak, and the reverse.

---

### Statics: Force–Velocity Duality

By virtual work (power conservation), the power at the joints equals the power at the end-effector:

$$\tau^{T}\dot q=F^{T}\mathcal V=F^{T}J\dot q\ \ \Rightarrow\ \ \tau=J^{T}F$$

Here $F=(f,m)$ must use the same frame, reference point, and ordering as the Jacobian rows (for example, $(f,m)$ with $(v,\omega)$). The inverse relation for a square, nonsingular Jacobian is $F=J^{-T}\tau$. Consequences:

- Near a singularity, small joint torques can equilibrate arbitrarily large wrenches along the lost direction, because $J^{-T}$ is large there. Conversely, forces in the lost direction produce no joint torque at all (exactly at the singularity).
- Gravity compensation and impedance control use $\tau=J^TF$ to render a task-space force.
- A first-order Cartesian stiffness from joint stiffness $K_q$ is $K_x\approx J^{-T}K_qJ^{-1}$, ignoring the term from the change of $J$ with configuration under load (valid when loads are small).

---

### Acceleration Kinematics and the Jacobian Derivative

Differentiating $\mathcal V=J\dot q$ in time:

$$\dot{\mathcal V}=J\,\ddot q+\dot J\,\dot q$$

The term $\dot J\dot q$ is the **bias acceleration**, the end-effector acceleration at zero joint acceleration. Acceleration-level control computes

$$\ddot q=J^{\dagger}\big(\dot{\mathcal V}_d-\dot J\dot q\big)+\big(I-J^{\dagger}J\big)\ddot q_0$$

For the space Jacobian, column $i$ depends only on the joints before it, and its derivative uses the Lie bracket (matrix $\mathrm{ad}$, where \mathrm{ad}_{\mathcal V}=\begin{bmatrix}[\omega]&0\\[v]&[\omega]\end{bmatrix}
):

$$\dot J_{s,i}=\sum_{j<i}\dot q_j\;\mathrm{ad}_{J_{s,j}}\,J_{s,i}$$

Alternatives are finite differences of $J$ along the current velocity and automatic differentiation. Most dynamics libraries compute $\dot J\dot q$ directly by an acceleration-propagation pass with $\ddot q=0$.

---

### Extended Applications

- **Operational-space dynamics.** With joint-space inertia matrix $M(q)$, the task-space inertia is $\Lambda=(JM^{-1}J^T)^{-1}$, and a task-space force $F$ is applied as $\tau=J^TF$ plus compensation terms. This is used in operational-space (task-space) control.
- **Visual servoing.** Image-feature rates relate to camera twist via an interaction matrix $L_s$: $\dot s=L_s\mathcal V_c$. With a robot-mounted camera, the composite Jacobian is $L_s\,\mathrm{Ad}\,J$, which maps joint rates to feature rates.
- **Kinematic calibration.** The identification Jacobian $\Phi(q)$ relates small parameter errors $\delta\theta$ (link lengths, joint offsets) to pose error, $\delta x=\Phi\,\delta\theta$, and is solved by least squares over many measured poses.
- **Mobile bases.** For a differential-drive base with wheel radius $r$ and wheel separation $L$, the body twist is $v=\tfrac r2(\omega_R+\omega_L)$ and $\omega=\tfrac rL(\omega_R-\omega_L)$. A mobile manipulator's whole-body Jacobian concatenates base and arm contributions: $J_{wb}=[\,J_{\mathrm{arm}}\ \ J_{\mathrm{base}}\,]$.
- **Parallel manipulators.** Velocity relations take the implicit form $J_x\dot x=J_q\dot q$. Singularities arise when either matrix loses rank (inverse-kinematic or direct-kinematic singularities, per the Gosselin–Angeles classification), and the direct-kinematic type can occur inside the workspace with a gain in end-effector freedom.

---

### Reference Implementation

The listing builds the space, body, geometric, and analytic (ZYX Euler) Jacobians for a 7-DOF arm using screw axes. It verifies each against finite differences or an identity, evaluates manipulability and power duality, checks the Jacobian time derivative, and runs a resolved-rate tracking loop. The arm has axes alternating $z,y,z,y,z,y,z$, with a spherical shoulder, elbow, and spherical wrist.

**Example**

```python
import numpy as np

# ---------- Lie-group helpers ----------
def skew(w):
    return np.array([[0.0, -w[2], w[1]],
                     [w[2], 0.0, -w[0]],
                     [-w[1], w[0], 0.0]])

def adjoint(T):
    R, p = T[:3, :3], T[:3, 3]
    Ad = np.zeros((6, 6))
    Ad[:3, :3] = R
    Ad[3:, :3] = skew(p) @ R
    Ad[3:, 3:] = R
    return Ad

def ad_twist(V):
    """6x6 matrix of the Lie bracket ad_V, twist ordered (omega, v)."""
    A = np.zeros((6, 6))
    A[:3, :3] = skew(V[:3])
    A[3:, :3] = skew(V[3:])
    A[3:, 3:] = skew(V[:3])
    return A

def exp_screw(S, theta):
    w, v = S[:3], S[3:]
    W = skew(w)
    R = np.eye(3) + np.sin(theta) * W + (1 - np.cos(theta)) * (W @ W)
    G = np.eye(3) * theta + (1 - np.cos(theta)) * W + (theta - np.sin(theta)) * (W @ W)
    T = np.eye(4)
    T[:3, :3], T[:3, 3] = R, G @ v
    return T

def inv_T(T):
    R, p = T[:3, :3], T[:3, 3]
    Ti = np.eye(4)
    Ti[:3, :3], Ti[:3, 3] = R.T, -R.T @ p
    return Ti

def log_so3(R):
    c = np.clip((np.trace(R) - 1) / 2, -1, 1)
    th = np.arccos(c)
    vee = np.array([R[2, 1] - R[1, 2], R[0, 2] - R[2, 0], R[1, 0] - R[0, 1]])
    return 0.5 * vee if th < 1e-8 else th / (2 * np.sin(th)) * vee

# ---------- Chain ----------
class Chain:
    def __init__(self, axes, points, M):
        self.S = np.array([np.r_[w, -np.cross(w, p)] for w, p in zip(axes, points)], float)
        self.M, self.n = M, len(axes)
        self.B = np.array([adjoint(inv_T(M)) @ s for s in self.S])   # body screws

    def fk(self, q):
        T = np.eye(4)
        for S, th in zip(self.S, q):
            T = T @ exp_screw(S, th)
        return T @ self.M

    def space_jacobian(self, q):
        J, T = np.zeros((6, self.n)), np.eye(4)
        for i in range(self.n):
            J[:, i] = adjoint(T) @ self.S[i]
            T = T @ exp_screw(self.S[i], q[i])
        return J

    def body_jacobian(self, q):
        J, T = np.zeros((6, self.n)), np.eye(4)
        for i in range(self.n - 1, -1, -1):
            J[:, i] = adjoint(T) @ self.B[i]
            T = T @ exp_screw(self.B[i], -q[i])
        return J

    def geometric_jacobian(self, q):
        """Rows: [linear velocity of EE origin; angular velocity], world frame."""
        Js = self.space_jacobian(q)
        p = self.fk(q)[:3, 3]
        return np.vstack([Js[3:] - skew(p) @ Js[:3], Js[:3]])

    def space_jacobian_dot(self, q, qd):
        Js = self.space_jacobian(q)
        Jd = np.zeros_like(Js)
        for i in range(self.n):
            for j in range(i):
                Jd[:, i] += qd[j] * ad_twist(Js[:, j]) @ Js[:, i]
        return Jd

# ---------- ZYX Euler angles ----------
def euler_zyx(R):
    th = -np.arcsin(np.clip(R[2, 0], -1, 1))
    ps = np.arctan2(R[1, 0], R[0, 0])
    ph = np.arctan2(R[2, 1], R[2, 2])
    return np.array([ph, th, ps])            # (roll, pitch, yaw)

def euler_rate_to_omega(eul):
    ph, th, ps = eul
    return np.array([[np.cos(ps)*np.cos(th), -np.sin(ps), 0],
                     [np.sin(ps)*np.cos(th),  np.cos(ps), 0],
                     [-np.sin(th),            0,          1]])

z, y = np.array([0, 0, 1.0]), np.array([0, 1.0, 0])
axes = [z, y, z, y, z, y, z]
pts = [[0,0,0.3],[0,0,0.3],[0,0,0.3],[0,0,0.7],[0,0,1.1],[0,0,1.1],[0,0,1.1]]
M = np.eye(4); M[2, 3] = 1.2
arm = Chain(axes, pts, M)

if __name__ == "__main__":
    q = np.array([0.4, -0.6, 0.3, 1.2, -0.2, 0.7, 0.5])
    qd = np.array([0.3, -0.2, 0.1, 0.4, -0.3, 0.2, 0.5])
    T = arm.fk(q)
    h = 1e-6

    # 1) Geometric Jacobian vs finite differences of FK
    Jg = arm.geometric_jacobian(q)
    twist = Jg @ qd
    Tn = arm.fk(q + h * qd)
    v_fd = (Tn[:3, 3] - T[:3, 3]) / h
    w_fd = log_so3(Tn[:3, :3] @ T[:3, :3].T) / h
    print("geometric J  max error vs finite diff: %.2e"
          % max(np.max(np.abs(twist[:3] - v_fd)), np.max(np.abs(twist[3:] - w_fd))))

    # 2) Body Jacobian = Ad(T^-1) * space Jacobian
    Js, Jb = arm.space_jacobian(q), arm.body_jacobian(q)
    print("body J = Ad_{T^-1} J_s  max error: %.2e"
          % np.max(np.abs(Jb - adjoint(inv_T(T)) @ Js)))

    # 3) Analytic (ZYX Euler) Jacobian
    eul = euler_zyx(T[:3, :3])
    Tm = euler_rate_to_omega(eul)
    Ja = np.vstack([Jg[:3], np.linalg.solve(Tm, Jg[3:])])
    eul_n = euler_zyx(Tn[:3, :3])
    eul_rate_fd = (eul_n - eul) / h
    print("analytic J   max error vs finite diff: %.2e"
          % np.max(np.abs((Ja @ qd)[3:] - eul_rate_fd)))
    print("det(T(phi)) = cos(pitch) = %.4f (pitch = %.3f rad)" % (np.linalg.det(Tm), eul[1]))

    # 4) Singular values, manipulability, condition number
    s = np.linalg.svd(Jg, compute_uv=False)
    print("singular values:", np.round(s, 4))
    print("manipulability sqrt(det(JJ^T)) = %.4f   cond = %.2f"
          % (np.sqrt(np.linalg.det(Jg @ Jg.T)), s[0] / s[-1]))

    # 5) Power duality: tau^T qd = F^T V
    F = np.array([5.0, -2.0, 8.0, 0.3, -0.1, 0.5])   # [force; moment]
    tau = Jg.T @ F
    print("power  tau.qd = %.6f   F.V = %.6f" % (tau @ qd, F @ twist))

    # 6) d/dt of space Jacobian vs finite difference
    Jd = arm.space_jacobian_dot(q, qd)
    Jd_fd = (arm.space_jacobian(q + h * qd) - Js) / h
    print("Jdot (ad formula) max error vs finite diff: %.2e" % np.max(np.abs(Jd - Jd_fd)))

    # 7) Resolved-rate tracking of a circle (position task, 3x7 Jacobian)
    def run(K, dt=0.002, T_end=2.0, lam=0.01):
        qk = q.copy()
        p0 = arm.fk(qk)[:3, 3]
        r, om = 0.05, np.pi          # radius [m], rad/s (period 2 s)
        errs = []
        for k in range(int(T_end / dt)):
            t = k * dt
            p_d = p0 + r * np.array([np.cos(om*t) - 1, np.sin(om*t), 0])
            pd_dot = r * om * np.array([-np.sin(om*t), np.cos(om*t), 0])
            p = arm.fk(qk)[:3, 3]
            e = p_d - p
            Jv = arm.geometric_jacobian(qk)[:3]
            v_cmd = pd_dot + K * e
            qdot = Jv.T @ np.linalg.solve(Jv @ Jv.T + lam**2 * np.eye(3), v_cmd)
            qk = qk + qdot * dt
            errs.append(np.linalg.norm(e))
        return np.max(errs), errs[-1]
    for K in [0.0, 20.0]:
        mx, fin = run(K)
        print("resolved-rate K=%4.1f  max pos err %.2e m   final err %.2e m" % (K, mx, fin))

    # 8) Planar 2R: determinant and velocity ellipse
    L1 = L2 = 1.0
    def J2(q1, q2):
        s1, c1, s12, c12 = np.sin(q1), np.cos(q1), np.sin(q1+q2), np.cos(q1+q2)
        return np.array([[-L1*s1 - L2*s12, -L2*s12],[L1*c1 + L2*c12, L2*c12]])
    for q2 in [1.0, 0.1, 0.0]:
        J = J2(0.5, q2)
        print("2R q2=%.1f  det=%.4f  L1L2 sin(q2)=%.4f  sigma=%s"
              % (q2, np.linalg.det(J), L1*L2*np.sin(q2), np.round(np.linalg.svd(J, compute_uv=False), 4)))
    J = J2(0.5, 1.0)
    U, S, Vt = np.linalg.svd(J)
    ang = np.degrees(np.arctan2(U[1, 0], U[0, 0]))
    print("ellipse q=(0.5,1.0): sigma1=%.4f sigma2=%.4f  major axis angle=%.2f deg" % (S[0], S[1], ang))
```

**Output**

```plaintext
geometric J  max error vs finite diff: 1.16e-07
body J = Ad_{T^-1} J_s  max error: 3.33e-16
analytic J   max error vs finite diff: 2.68e-07
det(T(phi)) = cos(pitch) = 0.3368 (pitch = 1.227 rad)
singular values: [1.867  1.6129 1.2574 0.4418 0.2411 0.1752]
manipulability sqrt(det(JJ^T)) = 0.0706   cond = 10.66
power  tau.qd = -1.391106   F.V = -1.391106
Jdot (ad formula) max error vs finite diff: 9.61e-08
resolved-rate K= 0.0  max pos err 2.80e-04 m   final err 8.75e-05 m
resolved-rate K=20.0  max pos err 2.67e-05 m   final err 2.53e-05 m
2R q2=1.0  det=0.8415  L1L2 sin(q2)=0.8415  sigma=[1.9746 0.4261]
2R q2=0.1  det=0.0998  L1L2 sin(q2)=0.0998  sigma=[2.2334 0.0447]
2R q2=0.0  det=0.0000  L1L2 sin(q2)=0.0000  sigma=[2.2361 0.    ]
ellipse q=(0.5,1.0): sigma1=1.9746 sigma2=0.4261  major axis angle=153.84 deg
```

Reading the output:

- The geometric and analytic Jacobians match finite differences to about $10^{-7}$ (limited by the $10^{-6}$ difference step), the body-space identity holds to machine precision, and the power equality $\tau^T\dot q=F^T\mathcal V$ holds exactly.
- The Jacobian-derivative formula using the Lie bracket matches a finite-difference derivative.
- The analytic Jacobian becomes ill-defined as $\cos\theta\to0$; here $\cos\theta=0.3368$, so it is still well-behaved.
- For the 2R arm, $\sigma_{\min}$ falls from 0.43 to 0.045 to 0 as $q_2$ goes from 1.0 to 0.1 to 0, matching $\det J=L_1L_2\sin q_2$.
- Resolved-rate tracking is open-loop at $K=0$ (error drifts, about 0.28 mm peak over 2 s because of integration error) and about ten times better with feedback at $K=20$. Exact values depend on step size and integration scheme.

---

### Implementation and Architecture Considerations

- **Single-pass computation.** Compute FK and $J$ in one traversal ($O(n)$), and cache them per configuration so planners, controllers, and monitors do not repeat the work.
- **Explicit conventions.** Encode the frame (world, local, or world-aligned local), the reference point, and the twist ordering in the API or type system. Some libraries expose these as an explicit argument (for example, Pinocchio's reference-frame options), and conventions differ between libraries, so verify against the documentation of your version.
- **Numerical robustness.** Use SVD or rank-revealing QR for rank decisions, choose the singularity threshold relative to the arm's scale, and avoid explicit matrix inverses in real-time paths.
- **Real-time use.** Preallocate buffers, bound the iteration count, and avoid dynamic allocation in the control loop. Code generation or automatic differentiation can produce fast, derivative-consistent kinematics from a model description.
- **Testing.** Run finite-difference checks, body-space identity checks, power-duality checks, and rank/condition sweeps over randomly sampled configurations, plus explicit tests at known singularities.
- **Safety.** Monitor $\sigma_{\min}$ and joint-velocity saturation at runtime, and scale the commanded task velocity rather than clipping joints independently, which would distort the Cartesian path.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Mixing space, body, and geometric Jacobians | Wrong frames, motions in unexpected directions | Tag each Jacobian with frame, reference point, and ordering; use $\mathrm{Ad}$ to convert |
| Using the space-twist linear part as the tool velocity | Velocity is that of the base-origin point, not the end-effector | Apply $J_v=J_{s,v}-[p]J_{s,\omega}$ |
| Euler-angle analytic Jacobian in control | Representation singularity at gimbal lock | Use the geometric Jacobian with twist or rotation-vector errors |
| Pairing wrench and twist with different orderings or frames | Incorrect joint torques | Check that $F^T\mathcal V$ is the intended power |
| Undamped pseudo-inverse near singularities | Large joint velocities, instability | Damped least squares, velocity scaling |
| Treating mixed-unit singular values as meaningful | Misleading manipulability | Separate linear and angular parts or scale |
| Stale Jacobian (not updated each cycle) | Drift and instability | Recompute at the control rate or after each step |
| Integrating $\dot q$ open loop | Task-space drift | Add feedback $Ke$ and use the measured state |

---

**Key Points**

- $\mathcal V=J(q)\dot q$ and $\tau=J^TF$ are two views of the same Jacobian, tied together by power conservation.
- The geometric Jacobian is the standard choice for control; the analytic Jacobian is tied to a coordinate parameterization and inherits its singularities.
- Singular values of $J$ describe mobility, dexterity, and force capability, and they govern how safely inverse velocity solutions can be computed.
- Damping, feedback, and consistent frame conventions are what make Jacobian-based controllers work in practice.

**Conclusion**

Velocity kinematics turns the nonlinear forward-kinematic map into a local linear relationship that supports control, inverse kinematics, statics, singularity analysis, and acceleration-level methods. Reliable systems depend on consistent conventions, numerically robust inverses, and continuous monitoring of conditioning.

**Related Topics**

- Numerical inverse kinematics and Newton-type iterations
- Singularity-robust inverse velocity methods and null-space optimization
- Operational-space control and task-space inertia
- Impedance and admittance control using $J^T$
- Spatial algebra: twists, wrenches, and Lie-group methods
- Recursive Newton–Euler and Featherstone dynamics algorithms
- Visual servoing and interaction matrices
- Parallel-manipulator Jacobians and singularity classification
- Kinematic calibration and parameter identification