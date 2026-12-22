## Singularities and Manipulability

### Overview

A **kinematic singularity** is a robot configuration where the **Jacobian** $J(q)$ loses rank. The Jacobian is the configuration-dependent matrix that maps joint velocities to end-effector velocity (a twist, the stacked linear and angular velocity):

$$\mathcal V=J(q)\,\dot q,\qquad J\in\mathbb{R}^{m\times n}$$

At a singularity the end-effector cannot move in some task-space direction, however the joints move. **Manipulability** measures how well the robot can move or apply force from a given configuration. Singularities are the extreme case where it drops to zero.

Both concepts matter for four reasons:

- **Control:** velocity commands become ill-conditioned or infeasible near singularities.
- **Motion planning and task design:** paths through or near singular regions cause large joint velocities or stops.
- **Mechanical design:** link offsets, joint ranges, and base placement shape where singularities lie.
- **Safety:** unplanned joint-speed spikes, force amplification, and loss of control authority.

**Key Points**

- Singularity means $\mathrm{rank}\,J<\min(m,n)$, and the singular values of $J$ quantify the distance to it.
- Manipulability measures (determinant-based, minimum singular value, condition number) answer different questions, and no single one is universally best.
- Velocity capability and force capability are reciprocal: directions that move fast are mechanically weak, and the reverse.
- Practical systems detect proximity to singularities, regularize the inverse (damping), and use redundancy or planning to stay away.

---

### Mathematical Foundations

#### Singular Value Decomposition

Write the **singular value decomposition** (SVD) of the Jacobian as

$$J=U\Sigma V^{T},\qquad \sigma_1\ge\sigma_2\ge\dots\ge\sigma_{\min(m,n)}\ge0$$

where $U=[u_1\cdots u_m]$ spans task space and $V=[v_1\cdots v_n]$ spans joint space. If $r$ singular values are nonzero, then $\mathrm{rank}\,J=r$.

| Subspace | Spanned by | Meaning |
| --- | --- | --- |
| Range of $J$ | $u_1,\dots,u_r$ | Task-space twists the robot can produce |
| Left null space ($\ker J^T$) | $u_{r+1},\dots,u_m$ | Task-space directions that cannot be moved (lost mobility) |
| Null space ($\ker J$) | $v_{r+1},\dots,v_n$ | Joint motions that produce no end-effector motion (self-motion) |

#### Definition of a Singularity

A configuration $q^*$ is singular when $\mathrm{rank}\,J(q^*)<\min(m,n)$. Equivalent tests:

| Jacobian shape | Singular when |
| --- | --- |
| Square ($m=n$) | $\det J=0$ |
| Wide ($n>m$, redundant) | $\det(JJ^T)=0$ |
| Tall ($n<m$) | $\det(J^TJ)=0$ |

For $\det(JJ^T)$, the **Cauchy–Binet formula** gives

$$\det(JJ^{T})=\sum_{S}\big(\det J_{S}\big)^{2}$$

where the sum runs over all $m\times m$ minors $J_S$ formed by choosing $m$ of the $n$ columns. So a redundant arm is singular only when every $m\times m$ minor vanishes, which explains why redundancy makes singularities rarer.

#### Consequences at a Singularity

1. **Lost mobility:** no joint velocity produces end-effector velocity along $\ker J^T$.
2. **Unbounded joint rates nearby:** the minimum-norm solution of $J\dot q=\mathcal V$ is $\dot q=\sum_i\frac{u_i^T\mathcal V}{\sigma_i}v_i$, so the demand along the weakest direction scales as $1/\sigma_{\min}$.
3. **Static load capacity without torque:** a wrench in $\ker J^T$ produces zero joint torque, because $\tau=J^TF$. The structure carries the load.
4. **Extra self-motion:** the null-space dimension grows by the rank drop, so the joints can move without moving the tool.
5. **Branch changes:** different inverse-kinematic solution branches often meet at a singularity, which is where configuration switches (for example, elbow flips) occur.

#### Distance to Singularity

The **Eckart–Young–Mirsky theorem** states that the smallest perturbation (in the spectral norm) that makes a full-rank $J$ rank-deficient has size equal to its smallest singular value:

$$\min_{\mathrm{rank}\,\tilde J<r}\lVert J-\tilde J\rVert_2=\sigma_{r}$$

By **Weyl's inequality**, $\lvert\sigma_i(J)-\sigma_i(\tilde J)\rvert\le\lVert J-\tilde J\rVert_2$, so $\sigma_{\min}$ changes no faster than $J$ itself. This makes it a well-behaved "distance to singularity" indicator.

---

### Classification of Singularities

| Category | Description | Typical example |
| --- | --- | --- |
| Boundary | Occurs at the edge of the reachable workspace | Arm fully stretched or fully folded |
| Interior | Occurs inside the workspace when joint axes align | Two wrist axes collinear; wrist center on the base axis |
| Representation (algorithmic) | Artifact of a parameterization or algorithm, not the mechanism | Euler-angle gimbal lock in an analytic Jacobian; conflicts between prioritized tasks |
| Task-dependent | Depends on which components of the task are controlled | Position-only task of a wrist-aligned arm is not singular, but the full 6D task is |

#### Six-Axis Arms with a Spherical Wrist

For a 6R arm whose last three axes intersect at a wrist center, the Jacobian referenced to that point is block-triangular, so

$$\det J=\det J_{11}\cdot\det J_{22}$$

and arm and wrist singularities separate. For an anthropomorphic arm (vertical shoulder axis, two parallel horizontal axes, and a ZYZ wrist) the determinant factorizes into three recognizable terms. For the demo arm in the implementation section, with upper-arm and forearm lengths $L_2$ and $L_3$ and $r$ the horizontal distance from the base axis to the wrist center,

$$\det J=-\,L_2L_3\,\sin q_3\;\cdot\;r\;\cdot\;\sin q_5,\qquad r=L_2\sin q_2+L_3\sin(q_2+q_3)$$

(the sign depends on conventions). This is verified numerically below. The three factors are the three standard industrial-arm singularities:

| Factor | Condition | Name | Geometry |
| --- | --- | --- | --- |
| $\sin q_3=0$ | Elbow straight or folded | Elbow (extended) singularity | Wrist center on the workspace boundary |
| $r=0$ | Wrist center on the first-joint axis | Shoulder (overhead) singularity | Joint 1 and the arm plane undefined |
| $\sin q_5=0$ | Wrist axes 4 and 6 collinear | Wrist singularity | Only the sum or difference of $q_4$ and $q_6$ is controllable |

Manufacturers use their own names and labels for these, but the geometry is the same.

#### Seven-DOF Arms

A redundant arm with a spherical shoulder, elbow, and spherical wrist can avoid wrist and shoulder singularities by self-motion. Boundary singularities (fully stretched elbow) remain, because they reduce the arm's reach in a way that no internal motion can recover.

#### Algorithmic Singularities in Prioritized Control

In prioritized (null-space) control, a secondary task $J_2$ is projected into the null space $N_1$ of the primary task. If $J_2N_1$ loses rank while $J_1$ and $J_2$ are individually full rank, an **algorithmic singularity** occurs. The tasks conflict even though no mechanical singularity exists.

---

### Worked Example: Planar 2R Arm

For link lengths $L_1,L_2$ and angles $q_1,q_2$ (with $q_{12}=q_1+q_2$), the position Jacobian is

$$J=\begin{bmatrix}-L_1\sin q_1-L_2\sin q_{12}&-L_2\sin q_{12}\\L_1\cos q_1+L_2\cos q_{12}&L_2\cos q_{12}\end{bmatrix},\qquad \det J=L_1L_2\sin q_2$$

The arm is singular at $q_2=0$ (stretched) and $q_2=\pi$ (folded). At $q=(0,0)$ with unit links,

$$J=\begin{bmatrix}0&0\\2&1\end{bmatrix}$$

The first row is zero, so the tip cannot move along the arm's axis ($x$), only perpendicular to it ($y$). The singular direction is the left null space direction $u_2=(1,0)$.

For unit links, $J^TJ$ has trace $3+2\cos q_2$ and determinant $\sin^2q_2$, so

$$\sigma_{1,2}^{2}=\tfrac12\Big(t\pm\sqrt{t^{2}-4\sin^{2}q_2}\Big),\qquad t=3+2\cos q_2$$

and the singular values depend only on $q_2$, not on $q_1$.

---

### Manipulability Measures

| Measure | Definition | Interpretation | Caveats |
| --- | --- | --- | --- |
| Yoshikawa manipulability | $w=\sqrt{\det(JJ^T)}=\prod_i\sigma_i$ | Volume of the velocity ellipsoid; zero at a singularity | A large product can hide one tiny $\sigma_i$; depends on units |
| Minimum singular value | $\sigma_{\min}$ | Worst-case mobility; distance to singularity | Ignores the other directions |
| Condition number | $\kappa=\sigma_{\max}/\sigma_{\min}$ | Directional bias; $\kappa=1$ is isotropic | Unbounded at singularities; depends on units |
| Local conditioning index | $1/\kappa\in[0,1]$ | Bounded isotropy measure | Same unit dependence |
| Transmission ratios | See below | Capability along a specific task direction | Needs the direction to be specified |
| Global conditioning index (GCI) | $\dfrac{\int_{W}(1/\kappa)\,dW}{\int_{W}dW}$ | Average conditioning over a workspace $W$ | Needs workspace sampling |

#### Velocity and Force Ellipsoids

Mapping unit joint rates ($\lVert\dot q\rVert\le1$) through $J$ gives the **velocity manipulability ellipsoid**

$$\dot x^{T}\big(JJ^{T}\big)^{-1}\dot x\le1,\qquad\text{semi-axes }\sigma_iu_i$$

Mapping unit joint torques through $\tau=J^TF$ gives the **force manipulability ellipsoid**

$$F^{T}\big(JJ^{T}\big)F\le1,\qquad\text{semi-axes }u_i/\sigma_i$$

The two share axes but have reciprocal lengths. Along a unit task direction $u$, the **transmission ratios** (the ellipsoid extent along $u$) are

$$\alpha_v(u)=\big(u^{T}(JJ^{T})^{-1}u\big)^{-1/2},\qquad \alpha_f(u)=\big(u^{T}JJ^{T}u\big)^{-1/2}$$

A configuration that moves fast along $u$ ($\alpha_v$ large) is mechanically weak along $u$ ($\alpha_f$ small), and the reverse.

The figure plots, for the planar 2R arm with unit links, the singular values and the manipulability $w$ as functions of the elbow angle $q_2$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 540 300" width="540" height="300" font-family="sans-serif" font-size="12">
<title>Singular values and manipulability of a planar 2R arm (svg_diagram)</title>
<text x="270" y="18" text-anchor="middle" font-size="13" fill="currentColor">Planar 2R arm: singular values and manipulability vs elbow angle (svg_diagram)</text>
<line x1="60" y1="250" x2="490" y2="250" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="250" x2="60" y2="30" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="30" x2="60" y2="250" stroke="#d9534f" stroke-width="0.5" stroke-dasharray="3 3" />
<line x1="480" y1="30" x2="480" y2="250" stroke="#d9534f" stroke-width="0.5" stroke-dasharray="3 3" />
<text x="60" y="268" text-anchor="middle" fill="currentColor">0</text>
<text x="270" y="268" text-anchor="middle" fill="currentColor">π/2</text>
<text x="480" y="268" text-anchor="middle" fill="currentColor">π</text>
<text x="270" y="288" text-anchor="middle" fill="currentColor">elbow angle q2 [rad]</text>
<text x="52" y="254" text-anchor="end" fill="currentColor">0</text>
<text x="52" y="208" text-anchor="end" fill="currentColor">0.5</text>
<text x="52" y="162" text-anchor="end" fill="currentColor">1.0</text>
<text x="52" y="116" text-anchor="end" fill="currentColor">1.5</text>
<text x="52" y="70" text-anchor="end" fill="currentColor">2.0</text>
<polyline fill="none" stroke="#d9534f" stroke-width="2.5" points="60.0,45.0 95.0,46.7 130.0,51.7 165.0,60.0 200.0,71.2 235.0,85.3 270.0,101.7 305.0,119.7 340.0,137.7 375.0,151.6 410.0,157.3 445.0,158.3 480.0,158.3" />
<polyline fill="none" stroke="#2a7fd4" stroke-width="2.5" points="60.0,250.0 95.0,239.3 130.0,228.8 165.0,218.7 200.0,209.3 235.0,200.7 270.0,193.3 305.0,187.7 340.0,185.2 375.0,189.6 410.0,204.7 445.0,226.3 480.0,250.0" />
<polyline fill="none" stroke="#3a9a4a" stroke-width="2.5" stroke-dasharray="6 3" points="60.0,250.0 95.0,226.3 130.0,204.2 165.0,185.2 200.0,170.6 235.0,161.5 270.0,158.3 305.0,161.5 340.0,170.6 375.0,185.2 410.0,204.2 445.0,226.3 480.0,250.0" />
<text x="68" y="44" fill="currentColor" font-size="11">singular (stretched)</text>
<text x="400" y="44" text-anchor="middle" fill="currentColor" font-size="11">singular (folded)</text>
<line x1="150" y1="64" x2="174" y2="64" stroke="#d9534f" stroke-width="2.5" />
<text x="180" y="68" fill="currentColor">sigma_max</text>
<line x1="150" y1="82" x2="174" y2="82" stroke="#2a7fd4" stroke-width="2.5" />
<text x="180" y="86" fill="currentColor">sigma_min</text>
<line x1="150" y1="100" x2="174" y2="100" stroke="#3a9a4a" stroke-width="2.5" stroke-dasharray="6 3" />
<text x="180" y="104" fill="currentColor">w = sin q2</text>
</svg>

Notes on reading the plot:

- $\sigma_{\min}$ and $w$ both reach zero at the two singular elbow angles.
- $w$ peaks at $q_2=\pi/2$, but $\sigma_{\min}$ peaks at a larger elbow angle (about $2\pi/3$), so the "best" posture depends on the measure.

#### Mixed Units and Task-Specific Measures

A full $6\times n$ Jacobian mixes rows with units of m per rad (linear) and unitless (angular), so its singular values depend on the chosen length unit. Two common remedies:

- Evaluate **position manipulability** $w_v=\sqrt{\det(J_vJ_v^T)}$ and **orientation manipulability** $w_\omega=\sqrt{\det(J_\omega J_\omega^T)}$ separately.
- Scale the rows by a characteristic length (for example, the tool length) before taking singular values.

#### Dynamic Manipulability

Static velocity ellipsoids ignore inertia. At zero velocity and neglecting gravity, $\ddot x=JM^{-1}\tau$, where $M(q)$ is the joint-space inertia matrix. Bounding the torque norm to 1 gives the **dynamic manipulability ellipsoid** with matrix $(JM^{-1})(JM^{-1})^T$, which describes achievable end-effector accelerations.

---

### Behavior Near Singularities

#### Joint-Rate Demand

For a commanded twist component of size $c_i=u_i^T\mathcal V$ along $u_i$, the minimum-norm solution requires $\lVert\dot q\rVert=\lvert c_i\rvert/\sigma_i$ for that component. In the example output below, a 0.1 m/s request along the weakest direction at $\sigma_{\min}=0.0224$ requires 4.47 rad/s from the pseudo-inverse.

#### Force Amplification

For the dual problem, $F=J^{-T}\tau$ (square nonsingular case) has gain $1/\sigma_{\min}$ in the weak direction. Small joint torques can then balance large end-effector loads along $u_{\min}$ (strong in force, slow in motion), and external loads in that direction are felt as almost no joint torque.

#### Trade-Off of Damping

Damped least squares (DLS) replaces $1/\sigma_i$ by $\sigma_i/(\sigma_i^2+\lambda^2)$:

$$\dot q=J^{T}\big(JJ^{T}+\lambda^{2}I\big)^{-1}\mathcal V=\sum_i\frac{\sigma_i}{\sigma_i^2+\lambda^2}(u_i^T\mathcal V)\,v_i$$

The joint-rate gain is bounded by $1/(2\lambda)$. The price is a tracking error: only the fraction $\frac{\sigma_i^2}{\sigma_i^2+\lambda^2}$ of the commanded component along $u_i$ is delivered, so a residual fraction $\frac{\lambda^2}{\sigma_i^2+\lambda^2}$ is sacrificed. With $\sigma_i\ll\lambda$ almost none of that component is realized.

---

### Manipulability Gradient and Null-Space Optimization

For a redundant arm, internal (null-space) motion can improve manipulability without changing the end-effector pose:

$$\dot q=J^{\dagger}\big(\dot x_d+Ke\big)+\big(I-J^{\dagger}J\big)\,k\,\nabla_q w$$

For full row rank,

$$\frac{\partial w}{\partial q_j}=w\;\mathrm{tr}\!\Big(\frac{\partial J}{\partial q_j}\,J^{\dagger}\Big)$$

which follows from $\partial\ln w=\tfrac12\,\mathrm{tr}\big((JJ^T)^{-1}\partial(JJ^T)\big)$. In practice the gradient is often computed by finite differences of $w$, which costs $2n$ Jacobian evaluations.

Cautions:

- The achievable improvement can be limited by the geometry. For a shoulder-elbow-wrist arm, the elbow angle is fixed by the shoulder-to-wrist distance, so only the swivel angle can change.
- Maximizing $w$ does not guarantee a larger $\sigma_{\min}$, since a product can grow while its smallest factor stays small. If worst-case mobility matters, optimize $\sigma_{\min}$ or a smooth function of $\kappa$ instead.
- Joint-limit penalties should be combined with the manipulability term, since pushing toward high manipulability can approach limits.

---

### Handling Singularities

| Strategy | Mechanism | Pros | Cons |
| --- | --- | --- | --- |
| Avoid by design | Choose link offsets, joint ranges, mounting pose, and tool placement so singular regions fall outside the used workspace | No runtime cost | Needs prior knowledge of tasks |
| Avoid by planning | Plan joint-space paths, check $\sigma_{\min}$ along them, reorient or re-grasp | Predictable | Task-space path may be constrained |
| Damped least squares | $\lambda$ bounds joint rates | Simple, smooth | Tracking error; needs tuning |
| Adaptive damping | $\lambda^2=\lambda_{\max}^2\big(1-(\sigma_{\min}/\varepsilon)^2\big)$ for $\sigma_{\min}<\varepsilon$, else 0 | Accurate away from singularities | Threshold tuning |
| Selectively damped least squares | Damp each singular direction individually | Better convergence | More computation |
| Truncated SVD | Drop components with $\sigma_i<\varepsilon$ | Simple | Discontinuous output, chatter at the threshold |
| Filtered SVD | Use smooth filter factors such as $\sigma^2/(\sigma^2+\lambda^2)$ | Continuous | Equivalent to damping |
| Null-space optimization | Redundant arms increase $w$ or $\sigma_{\min}$ | Keeps the task exact | Needs redundancy; local |
| Task relaxation | Drop or loosen unimportant DOF (for example, tool roll) | Removes the lost direction | Task-specific |
| Speed scaling | Scale commanded speed by a factor like $\min(1,\sigma_{\min}/\sigma_{\mathrm{warn}})$ | Predictable and safe | Slower motion |
| Singularity-consistent tracking | Reparameterize speed along the path so joint velocities stay bounded while the geometric path is followed | Keeps the path | Timing deviates from the plan |
| Joint-space recovery | Command a joint-space move away from the singular region | Robust | Interrupts the task |

**Hysteresis.** If thresholds trigger mode changes, use separate enter and exit thresholds to avoid chatter.

```mermaid
flowchart TD
    A["Control cycle: read joint state q"] --> B["Compute J and singular values"]
    B --> C{"sigma_min above warning threshold?"}
    C -- yes --> D["Normal resolved-rate command"]
    C -- no --> E{"sigma_min above stop threshold?"}
    E -- yes --> F["Damped inverse, scale task speed, null-space escape"]
    E -- no --> G["Hold task motion and raise singularity fault"]
    D --> H["Joint limit and velocity scaling"]
    F --> H
    H --> I["Send joint command"]
    G --> J["Allow joint-space recovery move only"]
```

---

### Workspace Analysis and Design Use

**Manipulability map.** Estimate a measure over the workspace by sampling:

1. Sample joint configurations uniformly within limits (or grid the Cartesian workspace and solve IK).
2. At each sample, compute $J$ and the chosen measure ($w$, $\sigma_{\min}$, or $1/\kappa$).
3. Bin by position or orientation, and aggregate (mean, minimum, or percentile).

Uses include placing a robot base relative to a task, picking tool or fixture poses that stay clear of singularities, comparing candidate robot designs by GCI, and choosing the posture for a target task from a capability map. Cost scales with the number of samples times the cost of one Jacobian and SVD (both small for $n\le10$).

---

### Singularities of Parallel Manipulators

Parallel mechanisms have an implicit velocity relation between platform twist $\dot x$ and actuated-joint rates $\dot q$:

$$A\,\dot x+B\,\dot q=0$$

The classification by Gosselin and Angeles:

| Type | Condition | Effect |
| --- | --- | --- |
| Inverse kinematic (Type 1) | $\det B=0$ | Nonzero actuator rates produce no platform velocity; usually at the workspace boundary |
| Direct kinematic (Type 2) | $\det A=0$ | Platform can move with all actuators locked (uncontrolled freedom); can occur inside the workspace |
| Combined (Type 3) | Both | Both effects |

Type 2 singularities are the dangerous ones for parallel robots, because the platform loses stiffness and control authority in the interior of the workspace.

---

### Reference Implementation

The listing computes manipulability measures, transmission ratios, damping trade-offs, Cauchy–Binet and gradient checks, the Eckart–Young property, the determinant factorization of a 6R arm with a spherical wrist, and a null-space manipulability ascent for a 7-DOF arm.

**Example**

```python
import itertools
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

def exp_screw(S, th):
    w, v = S[:3], S[3:]
    W = skew(w)
    R = np.eye(3) + np.sin(th) * W + (1 - np.cos(th)) * (W @ W)
    G = np.eye(3) * th + (1 - np.cos(th)) * W + (th - np.sin(th)) * (W @ W)
    T = np.eye(4)
    T[:3, :3], T[:3, 3] = R, G @ v
    return T

def log_so3(R):
    c = np.clip((np.trace(R) - 1) / 2, -1, 1)
    th = np.arccos(c)
    vee = np.array([R[2, 1] - R[1, 2], R[0, 2] - R[2, 0], R[1, 0] - R[0, 1]])
    return 0.5 * vee if th < 1e-8 else th / (2 * np.sin(th)) * vee

class Chain:
    def __init__(self, axes, points, M):
        self.S = np.array([np.r_[w, -np.cross(w, p)] for w, p in zip(axes, points)], float)
        self.M, self.n = M, len(axes)

    def fk(self, q):
        T = np.eye(4)
        for S, th in zip(self.S, q):
            T = T @ exp_screw(S, th)
        return T @ self.M

    def jacobian(self, q):
        """World-frame geometric Jacobian, rows [linear; angular]."""
        Js, T = np.zeros((6, self.n)), np.eye(4)
        for i in range(self.n):
            Js[:, i] = adjoint(T) @ self.S[i]
            T = T @ exp_screw(self.S[i], q[i])
        p = (T @ self.M)[:3, 3]
        return np.vstack([Js[3:] - skew(p) @ Js[:3], Js[:3]])

# ---------- Measures ----------
def measures(J):
    s = np.linalg.svd(J, compute_uv=False)
    return dict(sigma=s, w=np.prod(s), sigma_min=s[-1], cond=s[0] / s[-1])

def transmission_ratios(J, u):
    """Velocity and force transmission ratios along unit task direction u."""
    A = J @ J.T
    return (u @ np.linalg.solve(A, u)) ** -0.5, (u @ A @ u) ** -0.5

def w_of(chain, q):
    J = chain.jacobian(q)
    return np.sqrt(max(np.linalg.det(J @ J.T), 0.0))

def grad_w(chain, q, h=1e-6):
    g = np.zeros(chain.n)
    for j in range(chain.n):
        d = np.zeros(chain.n); d[j] = h
        g[j] = (w_of(chain, q + d) - w_of(chain, q - d)) / (2 * h)
    return g

def dls(J, V, lam=0.1):
    return J.T @ np.linalg.solve(J @ J.T + lam**2 * np.eye(J.shape[0]), V)

z, y = np.array([0, 0, 1.0]), np.array([0, 1.0, 0])
M7 = np.eye(4); M7[2, 3] = 1.2
arm7 = Chain([z, y, z, y, z, y, z],
             [[0,0,0.3],[0,0,0.3],[0,0,0.3],[0,0,0.7],[0,0,1.1],[0,0,1.1],[0,0,1.1]], M7)
M6 = np.eye(4); M6[2, 3] = 1.5
arm6 = Chain([z, y, y, z, y, z],
             [[0,0,0],[0,0,0.4],[0,0,0.9],[0,0,1.4],[0,0,1.4],[0,0,1.4]], M6)

def J2(q1, q2, L1=1.0, L2=1.0):
    s1, c1, s12, c12 = np.sin(q1), np.cos(q1), np.sin(q1 + q2), np.cos(q1 + q2)
    return np.array([[-L1*s1 - L2*s12, -L2*s12], [L1*c1 + L2*c12, L2*c12]])

if __name__ == "__main__":
    # 1) Planar 2R: measures as q2 -> 0
    print("planar 2R (unit links):  q2[rad]   w      sigma_max  sigma_min   cond")
    for q2 in [np.pi/2, 1.0, 0.5, 0.1, 0.01, 0.0]:
        s = np.linalg.svd(J2(0.5, q2), compute_uv=False)
        c = "%9.1f" % (s[0] / s[1]) if s[1] > 1e-12 else "      inf"
        print("                         %6.3f  %6.4f   %6.4f    %7.4f  %s"
              % (q2, np.prod(s), s[0], s[1], c))

    # 2) Transmission ratios along x near the stretched pose
    for q2 in [1.0, 0.1]:
        J = J2(0.0, q2)
        vr, fr = transmission_ratios(J, np.array([1.0, 0.0]))
        print("q=(0,%.1f)  along x: velocity ratio %.4f, force ratio %.4f" % (q2, vr, fr))

    # 3) Joint-rate demand along the weakest direction, q = (0.5, 0.05)
    J = J2(0.5, 0.05)
    U, S, Vt = np.linalg.svd(J)
    V = 0.1 * U[:, 1]                       # 0.1 m/s along weakest direction
    qd_pinv = np.linalg.pinv(J) @ V
    print("sigma = %s" % np.round(S, 4))
    print("pinv  |dq| = %.3f rad/s" % np.linalg.norm(qd_pinv))
    for lam in [0.05, 0.1, 0.2]:
        qd = dls(J, V, lam)
        print("DLS lam=%.2f  |dq| = %.3f rad/s   delivered fraction = %.3f  (formula %.3f)"
              % (lam, np.linalg.norm(qd), (J @ qd) @ V / (V @ V), S[1]**2 / (S[1]**2 + lam**2)))

    # 4) Cauchy-Binet: det(J J^T) = sum of squared maximal minors (7-DOF, position task)
    q = np.array([0.4, -0.6, 0.3, 1.2, -0.2, 0.7, 0.5])
    Jv = arm7.jacobian(q)[:3]
    cb = sum(np.linalg.det(Jv[:, list(c)])**2 for c in itertools.combinations(range(7), 3))
    print("Cauchy-Binet: det(JJ^T) = %.6e  sum minors^2 = %.6e" % (np.linalg.det(Jv @ Jv.T), cb))

    # 5) Gradient of w: analytic trace formula vs finite differences
    J = arm7.jacobian(q)
    Jp = np.linalg.pinv(J)
    h = 1e-6
    ga = np.zeros(7)
    for j in range(7):
        d = np.zeros(7); d[j] = h
        dJ = (arm7.jacobian(q + d) - arm7.jacobian(q - d)) / (2 * h)
        ga[j] = np.sqrt(np.linalg.det(J @ J.T)) * np.trace(dJ @ Jp)
    print("grad w: trace formula vs finite diff, max diff %.2e" % np.max(np.abs(ga - grad_w(arm7, q))))

    # 6) Eckart-Young: sigma_min = distance to nearest rank-deficient matrix
    U, S, Vt = np.linalg.svd(J)
    Jr = J - S[-1] * np.outer(U[:, -1], Vt[len(S) - 1])
    print("sigma_min = %.4f, ||J - J_rank5|| = %.4f, rank(J_rank5) = %d"
          % (S[-1], np.linalg.norm(J - Jr, 2), np.linalg.matrix_rank(Jr, tol=1e-9)))

    # 7) 6R arm with spherical wrist: det J factorization
    L2 = L3 = 0.5
    rng = np.random.default_rng(3)
    print("6R det(J) / (L2 L3 sin q3 * r * sin q5) for random q:")
    for _ in range(4):
        q6 = rng.uniform(-2, 2, 6)
        r = L2*np.sin(q6[1]) + L3*np.sin(q6[1] + q6[2])
        d = np.linalg.det(arm6.jacobian(q6))
        print("   ratio = %+.6f" % (d / (L2*L3*np.sin(q6[2])*r*np.sin(q6[4]))))
    qw = np.array([0.3, 0.6, 1.0, 0.4, 0.5, -0.2])
    for q5 in [0.5, 0.1, 0.01, 0.0]:
        qq = qw.copy(); qq[4] = q5
        m = measures(arm6.jacobian(qq))
        print("   wrist q5=%.2f  sigma_min=%.5f  cond=%s" % (q5, m["sigma_min"],
              "%.1f" % m["cond"] if m["sigma_min"] > 1e-12 else "inf"))

    # 8) Null-space manipulability ascent holding the end-effector pose (7-DOF)
    q0 = np.array([0.4, -0.6, 0.3, 1.2, -0.2, 0.7, 0.5])
    T_d = arm7.fk(q0)
    qk, dt, k, K = q0.copy(), 0.01, 20.0, 10.0
    print("null-space ascent: initial w = %.4f, sigma_min = %.4f"
          % (w_of(arm7, qk), measures(arm7.jacobian(qk))["sigma_min"]))
    for it in range(3000):
        T = arm7.fk(qk)
        e = np.r_[T_d[:3, 3] - T[:3, 3], log_so3(T_d[:3, :3] @ T[:3, :3].T)]
        J = arm7.jacobian(qk)
        Jp = np.linalg.pinv(J, rcond=1e-6)
        N = np.eye(7) - Jp @ J
        qdot = Jp @ (K * e) + N @ (k * grad_w(arm7, qk))
        qk = qk + dt * qdot
    T = arm7.fk(qk)
    e = np.r_[T_d[:3, 3] - T[:3, 3], log_so3(T_d[:3, :3] @ T[:3, :3].T)]
    m = measures(arm7.jacobian(qk))
    print("                   final   w = %.4f, sigma_min = %.4f" % (m["w"], m["sigma_min"]))
    print("                   pose error: %.2e m, %.2e rad" % (np.linalg.norm(e[:3]), np.linalg.norm(e[3:])))
    print("                   q_final =", np.round(qk, 3))
```

**Output**

```plaintext
planar 2R (unit links):  q2[rad]   w      sigma_max  sigma_min   cond
                          1.571  1.0000   1.6180     0.6180        2.6
                          1.000  0.8415   1.9746     0.4261        4.6
                          0.500  0.4794   2.1694     0.2210        9.8
                          0.100  0.0998   2.2334     0.0447       50.0
                          0.010  0.0100   2.2360     0.0045      500.0
                          0.000  0.0000   2.2361     0.0000        inf
q=(0,1.0)  along x: velocity ratio 0.5155, force ratio 0.8403
q=(0,0.1)  along x: velocity ratio 0.0448, force ratio 7.0829
sigma = [2.2354 0.0224]
pinv  |dq| = 4.473 rad/s
DLS lam=0.05  |dq| = 0.745 rad/s   delivered fraction = 0.167  (formula 0.167)
DLS lam=0.10  |dq| = 0.213 rad/s   delivered fraction = 0.048  (formula 0.048)
DLS lam=0.20  |dq| = 0.055 rad/s   delivered fraction = 0.012  (formula 0.012)
Cauchy-Binet: det(JJ^T) = 8.675378e-03  sum minors^2 = 8.675378e-03
grad w: trace formula vs finite diff, max diff 3.69e-11
sigma_min = 0.1752, ||J - J_rank5|| = 0.1752, rank(J_rank5) = 5
6R det(J) / (L2 L3 sin q3 * r * sin q5) for random q:
   ratio = -1.000000
   ratio = -1.000000
   ratio = -1.000000
   ratio = -1.000000
   wrist q5=0.50  sigma_min=0.16190  cond=12.1
   wrist q5=0.10  sigma_min=0.03748  cond=52.6
   wrist q5=0.01  sigma_min=0.00376  cond=524.8
   wrist q5=0.00  sigma_min=0.00000  cond=inf
null-space ascent: initial w = 0.0706, sigma_min = 0.1752
                   final   w = 0.0798, sigma_min = 0.1732
                   pose error: 9.87e-07 m, 5.81e-06 rad
                   q_final = [-0.599 -0.749  0.129  1.2    1.257  1.031 -0.21 ]
```

Reading the output:

- **Planar 2R:** $w=\sin q_2$, and the condition number grows roughly as $1/q_2$ (500 at $q_2=0.01$) before diverging at the singularity.
- **Transmission ratios:** moving from $q_2=1.0$ to $q_2=0.1$, the velocity ratio along $x$ falls from 0.52 to 0.045 while the force ratio rises from 0.84 to 7.08. This is the velocity-force duality.
- **Joint-rate demand and damping:** a 0.1 m/s request along the weakest direction demands 4.47 rad/s from the pseudo-inverse. DLS with $\lambda=0.05$ cuts this to 0.745 rad/s but delivers only 16.7% of the requested component, matching the formula $\sigma^2/(\sigma^2+\lambda^2)$.
- **Identities:** the Cauchy–Binet sum, the trace formula for $\nabla w$, and the Eckart–Young rank-5 approximation (error norm equal to $\sigma_{\min}$) all check out numerically.
- **6R arm:** $\det J$ equals $-L_2L_3\sin q_3\cdot r\cdot\sin q_5$ for random configurations. Near the wrist singularity, $\sigma_{\min}$ is about $0.375\,q_5$ here, so it shrinks linearly with distance to the singular configuration.
- **Null-space ascent:** $w$ rises from 0.0706 to 0.0798 (about 13%) while the pose is held to about $10^{-6}$ m. The elbow joint $q_4$ remains 1.2 because the elbow angle is fixed by the pose for this geometry. Notice that $\sigma_{\min}$ did not improve (0.1752 to 0.1732), which shows that increasing $w$ is not the same as increasing worst-case mobility.

---

### Architecture and Implementation Considerations

- **Monitor component.** Compute $\sigma_{\min}$ (or $\kappa$) once per control cycle from the Jacobian that the controller already needs, publish it as a diagnostic signal, and feed it to damping, speed scaling, and safety logic.
- **Cost.** An SVD of a $6\times n$ matrix is small for $n\le10$ and suited to real-time use with preallocated buffers. A cheaper alternative is the eigenvalues of the $6\times6$ matrix $JJ^T$ (square roots give singular values). The determinant alone is cheaper but loses directional information.
- **Thresholds.** Express thresholds relative to the robot's scale (and units), validate them in simulation, and use separate enter/exit values for hysteresis. Typical values are robot-specific, so tune per platform.
- **Scaling of units.** Weight linear and angular rows so that measures are meaningful and do not change when the unit of length changes.
- **Interaction with other limits.** Joint limits, velocity limits, and singularity avoidance should be resolved in a single prioritized optimization where possible, since handling them separately can produce conflicting commands.
- **Controller behavior.** Industrial controllers typically reduce speed, stop, or raise a fault near singularities, and the exact behavior is vendor-specific. Programs should check what happens at the arm's singular configurations before deployment.
- **Testing.** Sweep configurations through each known singular condition (elbow, shoulder, wrist), verify that $\sigma_{\min}$ goes to zero as expected, check that the damped inverse keeps joint velocities bounded, and log the delivered versus requested twist for regression tracking.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Relying only on $\det J$ | Ignores directional information; scales with units | Use $\sigma_{\min}$ and $\kappa$ |
| Using $w$ as a safety measure | A large product can hide a tiny singular value | Monitor $\sigma_{\min}$ |
| Mixed-unit singular values | Rankings change with the unit of length | Scale rows or separate position and orientation |
| Truncated SVD with a hard cutoff | Discontinuous commands, chatter | Smooth filter factors or damping |
| Fixed large damping everywhere | Persistent tracking error | Adaptive damping, activated near singularities only |
| Hard thresholds without hysteresis | Mode chatter | Separate enter and exit thresholds |
| Ignoring singularities of the chosen task subset | Surprise failures when the task changes | Evaluate the Jacobian actually used for control |
| Euler-angle analytic Jacobian in control | Representation singularities | Use the geometric Jacobian with twist-based errors |
| Assuming redundancy removes all singularities | Boundary singularities remain | Plan around workspace boundaries |

---

**Key Points**

- Singularities are rank losses of the Jacobian, and the singular values describe the distance to them and the direction of lost mobility.
- $\sigma_{\min}$ is the most direct safety indicator, while $w$ and $\kappa$ complement it.
- Velocity and force transmission are reciprocal, so near-singular directions are fast to push against but slow to move.
- Damping trades tracking accuracy for bounded joint rates, and redundancy, planning, and design reduce the need for it.

**Conclusion**

Singularity and manipulability analysis converts a purely geometric property of the mechanism into quantities that a controller can monitor and act on every cycle. A robust system pairs a well-chosen measure with regularized inverses, speed scaling, and planning or design choices that keep operation away from singular regions.

**Related Topics**

- Jacobians and velocity kinematics (geometric, space, and body Jacobians)
- Numerical inverse kinematics with damped least squares and Levenberg–Marquardt
- Redundancy resolution and task-priority null-space control
- Workspace analysis, reachability maps, and capability maps
- Joint-limit avoidance and constrained quadratic-programming control
- Parallel manipulator kinematics and Type 1/2/3 singularities
- Operational-space control and dynamic manipulability
- Kinematic design and base placement optimization
- Safety monitoring and fault handling in robot controllers