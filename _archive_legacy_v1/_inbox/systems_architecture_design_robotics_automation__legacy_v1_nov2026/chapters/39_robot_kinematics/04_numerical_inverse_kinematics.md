## Numerical Inverse Kinematics

### Overview

**Inverse kinematics (IK)** finds joint values $q\in\mathbb{R}^n$ that place a robot's end-effector at a desired pose. **Forward kinematics (FK)** is the opposite map, from joint values to the end-effector pose $T(q)\in SE(3)$. $SE(3)$ is the group of rigid-body transforms, each a rotation $R\in SO(3)$ plus a translation $p\in\mathbb{R}^3$.

$$\text{Find } q \text{ such that } T(q)=T_d,\qquad q_{\min}\le q\le q_{\max}$$

**Numerical IK** solves this equation iteratively. It linearizes FK around the current guess, takes a step that reduces the pose error, and repeats until the error is below a tolerance. Analytic IK instead derives a closed-form expression for $q$.

| Aspect | Analytic (closed-form) IK | Numerical (iterative) IK |
| --- | --- | --- |
| Applicability | Special geometries only (e.g., 6R arms with a spherical wrist or three parallel axes, per Pieper's criterion) | Any serial chain, any DOF count, redundant or under-actuated |
| Output | All discrete solutions at once (up to 8 for typical 6R arms, up to 16 for a general 6R) | One solution, chosen by the seed |
| Speed | Microseconds, deterministic | Iteration-dependent, typically more expensive |
| Redundant robots ($n>m$) | Needs extra parameterization | Handles natively through null-space methods |
| Constraints | Checked after the fact | Can be built into the update (joint limits, secondary goals) |
| Failure modes | Few (unreachable pose) | Local minima, singularities, non-convergence |
| Maintenance | A new solver per kinematic structure | One generic solver, parameterized by the kinematic model |

**Key Points**

- Numerical IK is a nonlinear root-finding or least-squares problem, so it is local: the solution depends on the seed.
- Almost every practical solver is a variation of Newton's method with a regularized Jacobian inverse.
- Singularities, joint limits, and orientation-error representation decide whether a solver is robust in production.
- In a system architecture, the IK solver is a replaceable component behind a stable interface, and it must be tested with randomized and adversarial inputs.

---

### Problem Formulation

#### Kinematic Model

A serial chain with $n$ joints has the FK map

$$T(q)=\begin{bmatrix}R(q)&p(q)\\0&1\end{bmatrix}$$

A common compact form is the **product of exponentials** (PoE). Each joint $i$ has a screw axis $S_i=(\omega_i,v_i)$ defined in the base frame, and $M$ is the end-effector pose at $q=0$:

$$T(q)=e^{[S_1]q_1}e^{[S_2]q_2}\cdots e^{[S_n]q_n}\,M$$

For a revolute joint with a unit axis $\omega_i$ passing through point $r_i$, the linear part is $v_i=-\omega_i\times r_i$.

#### Pose Error

The solver needs a 6-vector error that goes to zero only when the pose is reached. Using base-frame quantities:

$$e(q)=\begin{bmatrix}e_p\\e_\omega\end{bmatrix}=\begin{bmatrix}p_d-p(q)\\\log\!\big(R_dR(q)^{T}\big)^{\vee}\end{bmatrix}\in\mathbb{R}^6$$

Here $\log(\cdot)^\vee$ converts a rotation matrix into its rotation vector (axis times angle). The vector $e_\omega$ is the angular displacement, in the base frame, that rotates the current orientation into the desired one.

#### Cost Function

$$\phi(q)=\tfrac12\,e(q)^{T}We(q),\qquad W=\mathrm{diag}(w_pI_3,\;w_rI_3)$$

Position is in meters and orientation in radians, so the weights set their relative importance. A common choice is $w_r\approx$ the characteristic length of the tool, which makes 1 rad of error comparable to that many meters. This is a modeling choice, not a universal constant.

**Partially constrained tasks.** A task such as "point the tool axis at the target, any roll" is handled by deleting rows of $J$ and $e$ (a task-space mask) so the solver ignores the free directions.

---

### The Jacobian and Linearization

The **geometric Jacobian** $J(q)\in\mathbb{R}^{6\times n}$ maps joint velocities to the end-effector linear and angular velocity:

$$\begin{bmatrix}\dot p\\\omega\end{bmatrix}=J(q)\,\dot q=\begin{bmatrix}J_v\\J_\omega\end{bmatrix}\dot q$$

For a revolute joint $i$ with world-frame axis $z_i$ through point $p_i$, and end-effector origin $p_e$:

$$J_i=\begin{bmatrix}z_i\times(p_e-p_i)\\z_i\end{bmatrix},\qquad\text{prismatic joint: }J_i=\begin{bmatrix}z_i\\0\end{bmatrix}$$

With PoE, column $i$ of the **space Jacobian** is the adjoint transform of the $i$-th screw by the preceding joint transforms:

$$J_{s,i}=\mathrm{Ad}_{e^{[S_1]q_1}\cdots e^{[S_{i-1}]q_{i-1}}}\,S_i$$

Stacking these columns gives $J_s=[J_{s\omega};J_{sv}]$. Here $J_{sv}$ is the velocity of the point of the body that currently coincides with the base origin, not of the end-effector. The Jacobian of the end-effector origin is

$$J_v=J_{sv}-[p_e]\,J_{s\omega},\qquad J_\omega=J_{s\omega}$$

Because $e=x_d-x(q)$, a small joint step $\Delta q$ changes the error to first order:

$$e(q+\Delta q)\approx e(q)-J(q)\Delta q$$

Setting the new error to zero gives the **linear system at the heart of every Jacobian-based IK method**:

$$J(q)\,\Delta q=e(q)$$

**Computing $J$:** analytic or geometric formulas are preferred. Finite differences, $J_{\cdot j}\approx\frac{f(q+he_j)-f(q)}{h}$, cost $n$ extra FK evaluations and add truncation noise. Automatic differentiation is a good alternative when the kinematic model comes from a generic description such as URDF.

**Note on orientation.** The exact derivative of the log-map error includes an extra $SO(3)$ factor (the inverse left Jacobian of $SO(3)$) that is omitted above. It tends to the identity as the error goes to zero, so it affects only the transient far from the target. Most solvers ignore it.

---

### Newton–Raphson Iteration

Starting from a seed $q_0$:

$$q_{k+1}=q_k+\Delta q_k,\qquad \Delta q_k=J^{\dagger}(q_k)\,e(q_k)$$

where $J^\dagger$ is a (possibly regularized) pseudo-inverse. When $J$ is square and nonsingular, $J^\dagger=J^{-1}$ and this is the classical Newton method, which converges **quadratically** near a solution.

**Example (planar 2R, link lengths $L_1=L_2=1$)**

FK is $p(q)=\big(\cos q_1+\cos(q_1+q_2),\;\sin q_1+\sin(q_1+q_2)\big)$ and

$$J=\begin{bmatrix}-\sin q_1-\sin q_{12}&-\sin q_{12}\\\cos q_1+\cos q_{12}&\cos q_{12}\end{bmatrix}$$

Take $q_0=(0,\pi/2)$ and target $p_d=(0.9,\,1.1)$. At $q_0$ the end-effector is at $(1,1)$, so $e=(-0.1,\,0.1)$ and

$$J=\begin{bmatrix}-1&-1\\1&0\end{bmatrix},\quad J^{-1}=\begin{bmatrix}0&1\\-1&-1\end{bmatrix},\quad\Delta q=J^{-1}e=(0.1,\;0)$$

The new configuration is $q_1=(0.1,\pi/2)$. Its FK position is $(0.89517,\,1.09484)$, so the error norm falls from $0.1414$ to $0.0071$ in one iteration. A second iteration reduces it by roughly another two orders of magnitude, which shows the quadratic rate.

**Stopping criteria.** Terminate when any of these holds:

1. Success: $\lVert e_p\rVert<\epsilon_p$ and $\lVert e_\omega\rVert<\epsilon_\omega$.
2. Stall: $\lVert\Delta q\rVert<\epsilon_q$ with the error still above tolerance (a local minimum or an unreachable target).
3. Budget: the iteration or wall-clock limit is exceeded.

---

### Jacobian-Based Update Rules

#### Jacobian Transpose

The gradient of $\phi=\tfrac12\lVert e\rVert^2$ is $\nabla\phi=-J^{T}e$, so gradient descent gives

$$\Delta q=\alpha\,J^{T}e,\qquad \alpha=\frac{\langle e,\,JJ^{T}e\rangle}{\langle JJ^{T}e,\,JJ^{T}e\rangle}$$

The step size $\alpha$ above is the one suggested by Buss's IK survey. It needs no matrix inversion and does not blow up at singularities, but its convergence is only linear and often slow.

#### Pseudo-Inverse (Minimum-Norm Least Squares)

$$\Delta q=J^{\dagger}e,\qquad J^{\dagger}=V\Sigma^{+}U^{T}\ \text{ for } J=U\Sigma V^{T}$$

For full row rank ($n\ge m$), $J^\dagger=J^{T}(JJ^{T})^{-1}$. Among all steps that best satisfy $J\Delta q=e$, it picks the one with the smallest $\lVert\Delta q\rVert$. Near a singularity the smallest singular value $\sigma_{\min}\to0$ and the step gain grows like $1/\sigma_{\min}$, which makes the iteration unstable.

#### Damped Least Squares (DLS, Levenberg–Marquardt Form)

DLS trades accuracy against step size:

$$\min_{\Delta q}\ \lVert J\Delta q-e\rVert^{2}+\lambda^{2}\lVert\Delta q\rVert^{2}\;\Rightarrow\;\Delta q=J^{T}\big(JJ^{T}+\lambda^{2}I\big)^{-1}e=\big(J^{T}J+\lambda^{2}I\big)^{-1}J^{T}e$$

In SVD form each singular direction is filtered separately:

$$\Delta q=\sum_{i}\frac{\sigma_i}{\sigma_i^{2}+\lambda^{2}}\,(u_i^{T}e)\,v_i$$

The per-direction gain $\frac{\sigma}{\sigma^2+\lambda^2}$ has a maximum of $\frac{1}{2\lambda}$ at $\sigma=\lambda$, so no joint step can blow up. For $\sigma\gg\lambda$ it approaches the pseudo-inverse gain $1/\sigma$.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 300" width="520" height="300" font-family="sans-serif" font-size="12">

<title>Per-direction gain: pseudo-inverse vs damped least squares (svg_diagram)</title>
<text x="260" y="16" text-anchor="middle" font-size="13" fill="currentColor">Per-direction gain vs singular value, λ = 0.5 (svg_diagram)</text>
<line x1="60" y1="250" x2="480" y2="250" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="250" x2="60" y2="30" stroke="currentColor" stroke-width="1.5" />
<line x1="160" y1="250" x2="160" y2="195" stroke="gray" stroke-dasharray="4 3" />
<line x1="60" y1="195" x2="160" y2="195" stroke="gray" stroke-dasharray="4 3" />
<text x="60" y="268" text-anchor="middle" fill="currentColor">0</text>
<text x="160" y="268" text-anchor="middle" fill="currentColor">0.5</text>
<text x="260" y="268" text-anchor="middle" fill="currentColor">1.0</text>
<text x="360" y="268" text-anchor="middle" fill="currentColor">1.5</text>
<text x="460" y="268" text-anchor="middle" fill="currentColor">2.0</text>
<text x="270" y="288" text-anchor="middle" fill="currentColor">singular value σ</text>
<text x="52" y="254" text-anchor="end" fill="currentColor">0</text>
<text x="52" y="199" text-anchor="end" fill="currentColor">1</text>
<text x="52" y="144" text-anchor="end" fill="currentColor">2</text>
<text x="52" y="89" text-anchor="end" fill="currentColor">3</text>
<text x="52" y="34" text-anchor="end" fill="currentColor">4</text>
<text x="14" y="140" text-anchor="middle" fill="currentColor" transform="rotate(-90 14 140)">gain</text>
<polyline fill="none" stroke="#d9534f" stroke-width="2.5" points="110,30 120,66.7 140,112.5 160,140 210,176.7 260,195 360,213.3 460,222.5" />
<polyline fill="none" stroke="#2a7fd4" stroke-width="2.5" points="60,250 80,228.8 110,206 160,195 210,199.2 260,206 360,217 460,224.1" />
<circle cx="160" cy="195" r="4" fill="#2a7fd4" />
<text x="168" y="186" fill="currentColor">peak 1/(2λ) at σ = λ</text>
<line x1="300" y1="50" x2="326" y2="50" stroke="#d9534f" stroke-width="2.5" />
<text x="332" y="54" fill="currentColor">pseudo-inverse: 1/σ (clipped at 4)</text>
<line x1="300" y1="70" x2="326" y2="70" stroke="#2a7fd4" stroke-width="2.5" />
<text x="332" y="74" fill="currentColor">DLS: σ/(σ²+λ²)</text>
</svg>

#### Adaptive Damping

A fixed $\lambda$ slows convergence away from singularities. A widely used scheme (Nakamura–Hanafusa, Chiaverini) damps only when $\sigma_{\min}$ falls below a threshold $\varepsilon$:

$$\lambda^{2}=\begin{cases}0,&\sigma_{\min}\ge\varepsilon\\\lambda_{\max}^{2}\Big(1-\big(\sigma_{\min}/\varepsilon\big)^{2}\Big),&\sigma_{\min}<\varepsilon\end{cases}$$

#### Levenberg–Marquardt with Error-Based Damping

Treat IK as nonlinear least squares and solve

$$\big(J^{T}WJ+W_n\big)\Delta q=J^{T}We,\qquad W_n=\Big(\tfrac12e^{T}We+\bar\lambda\Big)I$$

This is Sugihara's formulation. The damping is proportional to the current error, so it is large when far from the target or when the target is unreachable. It shrinks as the iteration converges, which restores fast local convergence. Classical LM instead adapts a damping factor $\mu$ using the gain ratio

$$\rho=\frac{\phi(q)-\phi(q+\Delta q)}{\text{predicted reduction}}$$

It accepts the step and decreases $\mu$ when $\rho$ is large, and rejects the step and increases $\mu$ otherwise.

#### Selectively Damped Least Squares (SDLS)

Buss and Kim's SDLS computes a separate clamp bound for each singular direction, based on how far the end-effector would move along it. It avoids global damping and keeps convergence speed in the well-conditioned directions.

#### Quasi-Newton Jacobian Updates

Broyden's rank-one update reuses the Jacobian from the previous iteration, saving kinematic differentiation when FK is expensive:

$$B_{k+1}=B_k+\frac{(\Delta e-B_k\Delta q)\,\Delta q^{T}}{\Delta q^{T}\Delta q}$$

Convergence is superlinear rather than quadratic. For rigid-body chains the analytic Jacobian is usually cheap enough that this is unnecessary.

#### Method Comparison

| Method | Update | Cost per iteration | Near singularity | Convergence |
| --- | --- | --- | --- | --- |
| Transpose | $\alpha J^Te$ | Lowest | Stable | Linear (slow) |
| Pseudo-inverse | $J^\dagger e$ | SVD or QR | Unstable ($\sim1/\sigma_{\min}$) | Quadratic (square, nonsingular) |
| DLS | $J^T(JJ^T+\lambda^2I)^{-1}e$ | One small solve or SVD | Bounded by $1/(2\lambda)$ | Superlinear to quadratic as $\lambda\to0$ |
| LM (error-based) | $(J^TWJ+W_n)^{-1}J^TWe$ | One $n\times n$ solve | Robust, handles unreachable targets | Superlinear |
| SDLS | Per-direction clamp | SVD | Robust | Good, no global damping |
| QP / SQP | Constrained optimization | Highest | Constraint-aware | Depends on solver |

---

### Orientation Error Representations

Orientation is the most common source of IK bugs. Common choices:

| Representation | Error definition | Notes |
| --- | --- | --- |
| Rotation vector (log map) | $e_\omega=\log(R_dR^T)^\vee$ | Exact, singularity-free except the sign ambiguity at $\pi$; used in the reference implementation below |
| Quaternion | $\Delta=q_d\otimes q^{-1}$, then $e_\omega=2\,\mathrm{sign}(\Delta_w)\,\vec{\Delta}$ | Flip the sign when $\Delta_w<0$ to take the shortest rotation; exact angle is $2\,\mathrm{atan2}(\lVert\vec\Delta\rVert,\Delta_w)$ |
| Cross-product (rotation columns) | $e_\omega=\tfrac12\sum_k c_k\times c_{d,k}$ over the three columns of $R$ | Cheap, accurate for small errors, degrades near $\pi$ |
| Euler angle difference | $\alpha_d-\alpha$ | Avoid: Euler-rate Jacobians have representation singularities (e.g., gimbal lock) |

**Frame consistency.** If the error is expressed in the base frame, use a Jacobian in the base frame. If it is expressed in the end-effector (body) frame, use the body Jacobian. Mixing frames produces steps that converge slowly or diverge.

---

### Singularities and Conditioning

A configuration is **singular** when $J$ loses rank, so some task-space directions cannot be reached by any joint velocity. Useful indicators:

- Singular values $\sigma_1\ge\dots\ge\sigma_r$ of $J$ (with $r=\min(m,n)$) and the **condition number** $\kappa=\sigma_1/\sigma_r$.
- **Yoshikawa manipulability** $w(q)=\sqrt{\det(JJ^T)}=\prod_i\sigma_i$, which goes to zero at a singularity.

Typical sources for 6-DOF and 7-DOF arms are fully stretched or folded elbows (boundary singularities), wrist alignment where two wrist axes become collinear, and shoulder alignment where the wrist center lies on the first joint axis.

**Why it matters.** The raw pseudo-inverse step in direction $i$ is $\frac{u_i^Te}{\sigma_i}v_i$. A small $\sigma_i$ combined with any component of the error along $u_i$ yields an enormous joint step. In practice this appears as joint jumps, oscillation, or divergence. Damping (above) and step clamping (below) are the standard remedies.

---

### Redundancy Resolution

When $n>m$ (for example, a 7-DOF arm on a 6D task), there is a continuous family of solutions, called the **self-motion manifold**. The general solution of $J\Delta q=e$ is

$$\Delta q=J^{\dagger}e+\big(I-J^{\dagger}J\big)\,\Delta q_0$$

The projector $N=I-J^\dagger J$ maps any joint-space vector into the null space of $J$, so it changes the posture without moving the end-effector (to first order). The free term $\Delta q_0$ typically descends the gradient of a secondary cost $H(q)$:

$$\Delta q_0=-k\,\nabla H(q)$$

| Secondary objective | Cost $H(q)$ |
| --- | --- |
| Stay near the joint-range midpoints (Liégeois) | $\tfrac{1}{2n}\sum_i\Big(\frac{q_i-\bar q_i}{q_{i,\max}-q_{i,\min}}\Big)^2$ |
| Stay near a preferred posture | $\tfrac12\lVert q-q_{\mathrm{ref}}\rVert^2$ |
| Maximize manipulability | $-w(q)$ |
| Maximize distance to obstacles | $-d_{\min}(q)$ |

**Weighted pseudo-inverse.** To penalize motion of heavy or slow joints, use $J_W^\dagger=W_q^{-1}J^T\big(JW_q^{-1}J^T\big)^{-1}$ with $W_q\succ0$.

**Task priority.** For two tasks, a primary task ($J_1$, $e_1$) and a secondary one ($J_2$, $e_2$):

$$\Delta q=J_1^{\dagger}e_1+\big(J_2N_1\big)^{\dagger}\big(e_2-J_2J_1^{\dagger}e_1\big),\qquad N_1=I-J_1^{\dagger}J_1$$

The secondary task is attempted only inside the null space of the primary task. Near singularities of either task, the null-space projector should also use damped inverses.

---

### Joint Limits and Constraints

Pure Jacobian iterations are unconstrained, so limits need explicit handling:

| Strategy | Mechanism | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Clamping | Clip $q$ to $[q_{\min},q_{\max}]$ after each step | Trivial | The solver can stall against a limit that the unconstrained step keeps pushing into |
| Saturate-and-resolve (active set) | Clamp violating joints, zero their Jacobian columns, re-solve for the remaining joints | Good use of remaining freedom | Several solves per iteration |
| Null-space limit avoidance | Gradient of a limit-penalty cost projected into $N$ | Smooth, works with redundancy | Needs redundancy; soft only |
| QP with bounds | $\min\tfrac12\lVert J\Delta q-e\rVert^2_W+\tfrac{\lambda^2}{2}\lVert\Delta q\rVert^2$ s.t. $q_{\min}-q\le\Delta q\le q_{\max}-q$ | Hard constraints, extensible | Needs a QP solver in the loop |
| Trust region | Bound $\lVert\Delta q\rVert_\infty\le\Delta_{\max}$ | Prevents wild steps | Needs a tuning parameter |

**Continuous (wrapping) joints.** After solving, normalize each such joint to $(-\pi,\pi]$ and choose the representative closest to the seed, to avoid unnecessary multi-turn motion.

---

### Optimization-Based Formulation

Instead of a hand-built Newton iteration, IK can be handed to a nonlinear optimizer:

$$\min_{q}\ \tfrac12\,e(q)^{T}We(q)+\tfrac{\mu}{2}\lVert q-q_{\mathrm{ref}}\rVert^{2}\quad\text{s.t.}\quad q_{\min}\le q\le q_{\max},\ \ g(q)\le0$$

Constraints $g(q)\le0$ can encode self-collision clearance, workspace bounds, or tool-axis cones. Typical solvers include SQP (e.g., SLSQP), L-BFGS-B for bound-only problems, and interior-point methods such as IPOPT. Optimization-based IK is slower per call than a tuned Jacobian iteration but easier to extend with new constraints.

**Differential (per-step) QP.** Solving a small QP each iteration (or each control tick) gives hard velocity and limit constraints:

$$\min_{\Delta q}\ \tfrac12\lVert J\Delta q-e\rVert_W^{2}+\tfrac{\lambda^{2}}{2}\lVert\Delta q\rVert^{2}\ \ \text{s.t.}\ \ \underline{\Delta q}\le\Delta q\le\overline{\Delta q},\ \ d+\nabla d^{T}\Delta q\ge d_{\min}$$

The last inequality linearizes a collision-distance constraint with distance $d$.

---

### Step Control, Convergence, and Complexity

- **Step clamping.** Scale $\Delta q$ so that $\lVert\Delta q\rVert_\infty\le\Delta_{\max}$ (for example 0.3–0.5 rad). This keeps the linearization valid.
- **Backtracking line search.** Halve the step until $\phi(q+\alpha\Delta q)<\phi(q)$ (Armijo-style). A fixed small number of halvings is enough in practice.
- **Convergence regimes.** Newton or Gauss–Newton is quadratic or superlinear near a solution, the transpose is linear, and LM sits in between. The region of convergence is limited by the seed.
- **Unreachable targets.** A damped solver converges to a least-squares compromise pose with nonzero residual, so always check the final error rather than assuming success.
- **Cost per iteration.** FK and the Jacobian are $O(n)$. An SVD or linear solve costs about $O(m^2n)$ for a short, wide Jacobian, which is very small for arms with $n\le10$.
- **Typical iteration counts.** Roughly 5–30 iterations from a good seed (see the reference output below) [Inference: depends on tolerance, robot, and target distance].

---

### Seeding and Multi-Start Strategies

Because the problem is nonconvex, the seed matters:

1. **Current joint state or previous solution.** Best for tracking, since the solution stays on the same branch and motion is continuous.
2. **Random restarts** inside the joint limits when the first attempt fails (see the multi-start result below).
3. **Posture library or reachability map** precomputed over the workspace; use the nearest stored configuration.
4. **Analytic or approximate seed** from a simplified kinematic model (for example, a closed-form solution for a spherical-wrist approximation), then refine numerically.
5. **Parallel multi-solver strategy.** Run a fast Newton solver and a more global solver concurrently and return the first success. This is the idea behind TRAC-IK, which runs a KDL Newton-based solver alongside an SQP solver (NLopt).

---

### Differential IK for Real-Time Control

For controlling a robot along a path, IK is solved incrementally every control cycle, which is the **resolved-rate** or **closed-loop IK (CLIK)** scheme:

$$\dot q=J^{\dagger}(q)\big(\dot x_d+K\,e\big),\qquad q_{t+\Delta t}=q_t+\dot q\,\Delta t$$

where $K\succ0$ is a gain matrix. When $JJ^\dagger=I$ the error dynamics become $\dot e=-Ke$, which decays exponentially. It is essentially one Newton step per control tick, warm-started from the current state. Practical points:

- Use damped inverses near singularities and scale $\dot q$ uniformly if any joint velocity limit is exceeded, so the Cartesian direction is preserved.
- The feed-forward term $\dot x_d$ removes tracking lag, and the feedback term $Ke$ prevents numerical drift from open-loop integration.
- Limits and null-space terms are handled exactly as in the iterative solver.

---

### Algorithm Flow

```mermaid
flowchart TD
    A["Inputs: target pose T_d, seed q0, joint limits"] --> B["Forward kinematics: T(q)"]
    B --> C["Pose error e = position error, rotation-vector error"]
    C --> D{"Within tolerance?"}
    D -- yes --> Z["Return q: success"]
    D -- no --> E{"Iteration or time budget left?"}
    E -- no --> F["Return best q: failure, restart or fallback solver"]
    E -- yes --> G["Compute Jacobian J(q)"]
    G --> H["Damped step dq from J and e"]
    H --> I["Add null-space secondary term"]
    I --> K["Clamp step size, backtrack on cost"]
    K --> L["Project q onto joint limits"]
    L --> B
```

---

### Reference Implementation

The listing below implements FK, the Jacobian, three update rules (transpose, pseudo-inverse, adaptive DLS), step clamping, backtracking, joint-limit clamping, and an optional null-space posture bias. The demo arm is a generic 7-DOF chain with a spherical shoulder, an elbow, and a spherical wrist (joint axes alternate $z,y,z,y,z,y,z$).

**Example**

```python
import time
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

def exp_screw(S, theta):
    """4x4 transform of a unit-axis revolute screw S = (omega, v)."""
    w, v = S[:3], S[3:]
    W = skew(w)
    R = np.eye(3) + np.sin(theta) * W + (1.0 - np.cos(theta)) * (W @ W)
    G = np.eye(3) * theta + (1.0 - np.cos(theta)) * W + (theta - np.sin(theta)) * (W @ W)
    T = np.eye(4)
    T[:3, :3], T[:3, 3] = R, G @ v
    return T

def log_so3(R):
    """Rotation vector (axis * angle) of a rotation matrix."""
    c = np.clip((np.trace(R) - 1.0) / 2.0, -1.0, 1.0)
    theta = np.arccos(c)
    vee = np.array([R[2, 1] - R[1, 2], R[0, 2] - R[2, 0], R[1, 0] - R[0, 1]])
    if theta < 1e-8:
        return 0.5 * vee
    if np.pi - theta < 1e-6:                     # near 180 deg: axis from (R+I)/2
        B = (R + np.eye(3)) / 2.0
        i = np.argmax(np.diag(B))
        return np.pi * B[:, i] / np.sqrt(B[i, i])
    return theta / (2.0 * np.sin(theta)) * vee

# ---------- Serial chain (product of exponentials) ----------
class SerialChain:
    def __init__(self, axes, points, M, q_min, q_max):
        self.S = np.array([np.r_[w, -np.cross(w, p)] for w, p in zip(axes, points)], float)
        self.M, self.q_min, self.q_max = M, np.asarray(q_min, float), np.asarray(q_max, float)
        self.n = len(axes)

    def fk(self, q):
        T = np.eye(4)
        for S, th in zip(self.S, q):
            T = T @ exp_screw(S, th)
        return T @ self.M

    def jacobian(self, q):
        """World-frame geometric Jacobian [Jv; Jw] and the end-effector pose."""
        Js = np.zeros((6, self.n))
        T = np.eye(4)
        for i in range(self.n):
            Js[:, i] = adjoint(T) @ self.S[i]
            T = T @ exp_screw(self.S[i], q[i])
        T = T @ self.M
        Jw = Js[:3]
        Jv = Js[3:] - skew(T[:3, 3]) @ Jw
        return np.vstack([Jv, Jw]), T

def pose_error(T, T_d):
    return np.r_[T_d[:3, 3] - T[:3, 3], log_so3(T_d[:3, :3] @ T[:3, :3].T)]

# ---------- Step rules ----------
def step_transpose(J, e):
    g = J @ (J.T @ e)
    a = (e @ g) / max(g @ g, 1e-12)              # Buss's step size
    return a * (J.T @ e)

def step_pinv(J, e, rcond=1e-10):
    return np.linalg.pinv(J, rcond=rcond) @ e

def step_dls(J, e, lam_max=0.1, eps=0.05):
    U, s, Vt = np.linalg.svd(J, full_matrices=False)
    lam2 = 0.0 if s[-1] >= eps else (1.0 - (s[-1] / eps) ** 2) * lam_max ** 2
    return Vt.T @ ((s / (s ** 2 + lam2)) * (U.T @ e))

# ---------- Solver ----------
def solve_ik(chain, T_d, q0, method="dls", tol_pos=1e-5, tol_rot=1e-5,
             max_iter=200, max_step=0.5, q_ref=None, k_null=0.1):
    q = np.clip(np.asarray(q0, float), chain.q_min, chain.q_max)
    n = chain.n
    for k in range(max_iter):
        J, T = chain.jacobian(q)
        e = pose_error(T, T_d)
        if np.linalg.norm(e[:3]) < tol_pos and np.linalg.norm(e[3:]) < tol_rot:
            return q, True, k, e
        if method == "transpose":
            dq = step_transpose(J, e)
        elif method == "pinv":
            dq = step_pinv(J, e)
        else:
            dq = step_dls(J, e)
        if q_ref is not None:                    # null-space posture bias
            N = np.eye(n) - np.linalg.pinv(J, rcond=1e-4) @ J
            dq = dq + N @ (k_null * (q_ref - q))
        big = np.max(np.abs(dq))
        if big > max_step:                       # step clamping
            dq *= max_step / big
        cost, alpha = e @ e, 1.0
        for _ in range(5):                       # backtracking line search
            q_try = np.clip(q + alpha * dq, chain.q_min, chain.q_max)
            e_try = pose_error(chain.fk(q_try), T_d)
            if e_try @ e_try < cost:
                break
            alpha *= 0.5
        q = q_try
    return q, False, max_iter, e

# ---------- 7-DOF example arm ----------
z, y = np.array([0, 0, 1.0]), np.array([0, 1.0, 0])
axes   = [z, y, z, y, z, y, z]
points = [[0,0,0.3],[0,0,0.3],[0,0,0.3],[0,0,0.7],[0,0,1.1],[0,0,1.1],[0,0,1.1]]
M = np.eye(4); M[2, 3] = 1.2
lim = np.array([2.8, 1.7, 2.8, 2.5, 2.8, 2.0, 2.8])
arm = SerialChain(axes, points, M, -lim, lim)

if __name__ == "__main__":
    # 1) Single solve to a reachable target
    q_true = np.array([0.4, -0.6, 0.3, 1.2, -0.2, 0.7, 0.5])
    T_d = arm.fk(q_true)
    q0 = np.array([0.0, 0.3, 0.0, 0.8, 0.0, 0.4, 0.0])
    q_sol, ok, iters, e = solve_ik(arm, T_d, q0, "dls")
    print("single solve  success:", ok, " iterations:", iters)
    print("  q_sol:", np.round(q_sol, 4))
    print("  pos err [m]: %.2e  rot err [rad]: %.2e"
          % (np.linalg.norm(e[:3]), np.linalg.norm(e[3:])))

    # 2) Benchmark on random reachable targets with random seeds
    rng = np.random.default_rng(7)
    N = 300
    targets, seeds = [], []
    for _ in range(N):
        targets.append(arm.fk(rng.uniform(-0.8 * lim, 0.8 * lim)))
        seeds.append(rng.uniform(-0.8 * lim, 0.8 * lim))
    for m in ["transpose", "pinv", "dls"]:
        succ, its, t0 = 0, [], time.perf_counter()
        for Td, s in zip(targets, seeds):
            _, ok, it, _ = solve_ik(arm, Td, s, m)
            succ += ok
            if ok:
                its.append(it)
        ms = (time.perf_counter() - t0) / N * 1e3
        print("%-10s success %5.1f%%  mean iters %6.1f  mean time %.2f ms"
              % (m, 100 * succ / N, np.mean(its), ms))

    # 3) Multi-start DLS (random restarts after a failed attempt)
    succ, starts = 0, []
    for Td, s in zip(targets, seeds):
        q_start = s
        for r in range(6):
            _, ok, _, _ = solve_ik(arm, Td, q_start, "dls")
            if ok:
                succ += 1
                starts.append(r + 1)
                break
            q_start = rng.uniform(-0.8 * lim, 0.8 * lim)
    print("multi-start DLS: success %.1f%%, mean starts %.2f"
          % (100 * succ / N, np.mean(starts)))

    # 4) First step near a singular configuration
    q = np.array([0.0, 0.02, 0.0, 0.02, 0.0, 0.02, 0.0])
    J, _ = arm.jacobian(q)
    s = np.linalg.svd(J, compute_uv=False)
    e = np.array([0.02, 0.0, 0.05, 0.0, 0.0, 0.0])
    print("singular values:", np.round(s, 4), " cond: %.1f" % (s[0] / s[-1]))
    print("pinv step norm: %.3f rad" % np.linalg.norm(step_pinv(J, e)))
    print("dls  step norm: %.3f rad" % np.linalg.norm(step_dls(J, e)))
```

**Output**

```plaintext
single solve  success: True  iterations: 6
  q_sol: [-0.0879 -0.6835  0.2462  1.2     0.5829  0.7586  0.0539]
  pos err [m]: 2.92e-09  rot err [rad]: 4.05e-09
transpose  success   1.3%  mean iters  148.5  mean time 67.65 ms
pinv       success  73.7%  mean iters   25.8  mean time 49.40 ms
dls        success  65.0%  mean iters   34.8  mean time 56.29 ms
multi-start DLS: success 94.0%, mean starts 1.50
singular values: [1.9996 1.9541 0.5014 0.0501 0.0071 0.0033]  cond: 612.3
pinv step norm: 15.486 rad
dls  step norm: 0.036 rad
```

The numbers above come from one run, and timings depend on the machine. Reading them:

- **Redundancy:** the single solve reaches the target pose to about $10^{-9}$, but with different joint values than the configuration used to generate the target. The elbow joint ($q_4=1.2$) matches because it is fixed by the shoulder-to-wrist distance, while the other joints sit at a different point on the self-motion manifold.
- **Method comparison:** the transpose method is very slow (about 1% converge within 200 iterations). Undamped pseudo-inverse succeeded slightly more often than DLS on these well-conditioned random targets, because damping only matters near singularities and the DLS parameters here slow convergence slightly. Failures are likely mostly local minima against joint limits [Inference: not verified per case]. This is a single illustrative benchmark, not a general ranking.
- **Restarts:** random restarts lift success from 65% to 94%, with 1.5 starts on average.
- **Near singularity:** at a nearly stretched pose with $\kappa\approx612$, the same small task-space request produces a 15.5 rad joint step from the pseudo-inverse but only 0.036 rad from adaptive DLS.
- **Speed:** timing is dominated by interpreted-Python overhead; compiled implementations are typically orders of magnitude faster [Inference].

---

### Software Architecture Considerations

#### Solver Interface

Define IK behind a narrow interface so solvers can be swapped without touching planners or controllers:

```plaintext
IKSolver:
    solve(target_pose, seed_joints, options) -> {status, joints, residual, iterations}
    options: tolerances, time budget, joint limits override, task mask, secondary goals
    status:  SUCCESS | NO_CONVERGENCE | UNREACHABLE | LIMIT_VIOLATION | TIMEOUT
```

Returning the residual and a reason code lets callers decide whether to retry, fall back, or report an error.

#### Common Implementations

| Library or component | IK approach |
| --- | --- |
| KDL | Newton-Raphson pose solver with a velocity solver built on the pseudo-inverse or weighted DLS, with a joint-limit-aware variant |
| TRAC-IK | KDL Newton solver and an SQP solver run concurrently |
| BioIK | Memetic (evolutionary plus gradient-based local search) solver for multi-goal and constrained problems |
| IKFast | Generates analytic solvers for supported kinematics (not numerical) |
| MoveIt 2 kinematics plugins | Plug-in interface for swapping the solver; KDL is the default, and other solvers (e.g., pick_ik) are available as plugins |
| Pinocchio, Drake, and similar rigid-body libraries | Provide kinematics and Jacobians; IK examples use damped least squares, QP, or general nonlinear programming |

Availability and defaults vary by version, so confirm in the documentation of your release.

#### Real-Time and Deployment Concerns

- **Deterministic runtime.** In a control loop, use differential IK with a fixed iteration cap, preallocated buffers, and no dynamic allocation, and always warm-start from the current state.
- **Planning-time IK** (goal sampling, constraint projection) may call IK thousands of times. Use multi-start, caching, and parallel threads, and treat failure as a normal outcome.
- **Numerical safety.** Guard against NaNs, clamp steps, and validate the solution by recomputing FK before sending commands to hardware.
- **Collision and safety.** A converged IK solution only means the pose is reached. Check self-collision, environment collision, and velocity continuity separately, ideally in a validation layer between the solver and the controller.
- **Branch consistency.** For tracking, select among multiple solutions by closeness to the current configuration to avoid sudden configuration flips.

#### Testing

1. **Round-trip test:** sample random $q$, compute $T=\mathrm{FK}(q)$, run IK from a perturbed seed, and compare FK of the result to $T$.
2. **Jacobian check** against finite differences (the reference implementation agrees to about $10^{-7}$ for $h=10^{-6}$).
3. **Stress cases:** near-singular poses, targets outside the workspace, targets at orientation errors near $\pi$, and limits at both ends.
4. **Regression metrics:** success rate, iterations, solve time distribution (including worst case), and solution continuity along paths.

---

### Failure Modes and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Joint jumps or oscillation near a pose | Singularity with undamped pseudo-inverse | Use adaptive DLS or LM, clamp the step |
| Stops with residual error, steps near zero | Local minimum or joint limit blocking progress | Active-set handling, random restart, different seed |
| Slow convergence | Transpose method, over-damping, step clamp too small | Switch to LM/DLS with adaptive damping, tune $\Delta_{\max}$ |
| Orientation never converges | Frame mismatch between error and Jacobian, or Euler-angle error | Use the log-map error and a Jacobian in the same frame |
| Position fine, orientation off (or reverse) | Unbalanced weights between meters and radians | Tune $W$ |
| Target flips by 360° in rotation | Quaternion sign ambiguity | Enforce $\Delta_w\ge0$ |
| Different answers on each call | Random seed or different branches | Fix seeding, prefer seeds near the current state |
| Solution violates limits slightly | Clamping after the step breaks the linearization | Use backtracking or a QP with bounds |
| Unreachable target reported as success | Success defined only by a loose tolerance | Report the residual and check it against the requirement |

---

### Best Practices

1. Use an analytic Jacobian and validate it numerically.
2. Express orientation error with the rotation vector (log map) or a sign-corrected quaternion, never Euler angle differences.
3. Prefer damped methods (adaptive DLS or LM) over the plain pseudo-inverse in any production solver.
4. Clamp step size and use backtracking to keep the linearization valid.
5. Handle joint limits explicitly, using an active set or QP for hard constraints.
6. Exploit redundancy through null-space terms for limit avoidance and posture preferences.
7. Warm-start from the current configuration in control loops, and add random restarts for planning.
8. Return structured results (status, residual, iterations) rather than just joint values.
9. Validate every solution by FK, collision checks, and continuity before execution.

**Key Points**

- The core of numerical IK is the linear system $J\Delta q=e$, solved with a regularized inverse inside a Newton-style loop.
- Damping, step clamping, and orientation-error choice determine robustness more than the basic update rule.
- Redundancy and joint limits are managed with null-space projection, active sets, or QP.
- IK is local, so seeding strategy and restarts directly set the success rate.

**Conclusion**

Numerical inverse kinematics generalizes to any kinematic chain and extends naturally to constraints and secondary objectives. Reliable results require an accurate Jacobian, a consistent orientation error, singularity-robust damping, step control, and sound seeding. In a robotics software architecture it should be isolated behind a status-reporting interface and verified with randomized and adversarial testing.

**Related Topics**

- Analytic inverse kinematics and Pieper's criterion
- Singularity analysis and manipulability ellipsoids
- Redundancy resolution and task-priority control
- Differential kinematics and resolved-rate control
- Whole-body inverse kinematics with QP solvers
- Collision-aware IK and constraint projection in motion planning
- Learning-based IK and neural seed generation
- Automatic differentiation for kinematic Jacobians
- Real-time IK implementation and code generation