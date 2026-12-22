## Redundancy Resolution


### Overview and Motivation

A manipulator is **kinematically redundant** when it has more degrees of freedom (DoF) than the task requires. For a task space of dimension $m$ and a joint space of dimension $n$, the **degree of redundancy** is $n - m$. Examples:

- A 7-DoF arm performing a 6D end-effector pose task has one degree of redundancy.
- A planar 3R arm performing only a 2D position task has one degree of redundancy.
- A mobile manipulator (base plus arm) performing a 6D pose task has a large degree of redundancy.
- A 6-DoF arm tracking only a tool-axis direction (for example, spray painting or welding with a symmetric tool) has redundancy relative to the reduced task.

For a redundant arm, the inverse kinematics (IK) problem has infinitely many solutions. The set of joint configurations that produce the same end-effector pose is a continuum called the **self-motion manifold**. **Redundancy resolution** is the set of methods that select one joint configuration or joint trajectory from that continuum, usually to optimize a secondary criterion while the primary task is still satisfied exactly.

Why redundancy is valuable:

- **Singularity avoidance:** the arm can move away from singular configurations without disturbing the end effector.
- **Joint-limit avoidance:** joints are kept away from their mechanical limits.
- **Obstacle and self-collision avoidance:** the elbow or other links can swivel around obstacles.
- **Dexterity and force optimization:** the arm adopts postures with better manipulability or force transmission.
- **Fault tolerance:** a locked or failed joint can be compensated by the remaining joints.
- **Energy and torque minimization:** postures with lower gravity torque or lower kinetic energy are chosen.

**Key Points**

- Redundancy is relative to the task, not an absolute property of the robot.
- Resolution happens at the velocity level (differential), the position level (IK), or the trajectory level (optimal control).
- The primary task takes priority, and secondary objectives act only inside the **null space** of the task Jacobian.
- Local methods are fast but can drift or get stuck in local optima, and they can produce non-repeatable (non-cyclic) joint motions.

---

### Mathematical Foundations

#### Differential Kinematics of a Redundant Arm

With task velocity $\dot{x} \in \mathbb{R}^m$ and joint velocity $\dot{q} \in \mathbb{R}^n$, $n > m$:

$$\dot{x} = J(q)\,\dot{q}, \qquad J(q) \in \mathbb{R}^{m \times n}$$

When $J$ has full row rank $m$, the equation is underdetermined, and its general solution is:

$$\dot{q} = J^{+}\dot{x} + \left(I - J^{+}J\right)\dot{q}_0$$

where:

- $J^{+} = J^{T}\left(JJ^{T}\right)^{-1}$ is the **Moore-Penrose pseudoinverse** (right pseudoinverse for full row rank).
- $N = I - J^{+}J$ is the **null-space projector** (symmetric, idempotent, and $JN = 0$).
- $\dot{q}_0 \in \mathbb{R}^n$ is an arbitrary joint velocity, which is projected so that it creates no end-effector motion.

The particular solution $J^{+}\dot{x}$ is the **minimum-norm** solution:

$$\dot{q} = J^{+}\dot{x} = \arg\min_{\dot{q}} \tfrac{1}{2}\|\dot{q}\|^2 \quad \text{subject to} \quad J\dot{q} = \dot{x}$$

#### Null Space Dimension and Self-Motion

The null space of $J$ has dimension $n - \operatorname{rank}(J)$. At a configuration where $J$ loses rank, the null space grows, and some task directions become unreachable. At the position level, the self-motion manifold is generally an $(n-m)$-dimensional set, and it can have several disconnected components for some architectures.

For a 7-DoF arm, the self-motion is often visualized as the **elbow swivel**: with the wrist and end effector fixed, the elbow rotates on a circle about the axis from the shoulder to the wrist. The swivel angle is commonly called the **arm angle** $\psi$.

---

### Velocity-Level Resolution Methods

#### Method 1: Pseudoinverse with Null-Space Projection (Gradient Projection)

Choose $\dot{q}_0$ as the gradient of a scalar secondary objective $H(q)$ to be maximized (or the negative gradient if minimizing a cost):

$$\dot{q} = J^{+}\dot{x} + \left(I - J^{+}J\right) k_0 \,\nabla_q H(q)$$

with a scalar gain $k_0 > 0$. Common choices of $H(q)$ are listed below.

| Objective | $H(q)$ | Effect |
| --- | --- | --- |
| Manipulability (Yoshikawa) | $\sqrt{\det\left(JJ^T\right)}$ | Moves away from singularities |
| Joint-limit distance (Liegeois) | $-\dfrac{1}{2n}\displaystyle\sum_{i=1}^{n}\left(\dfrac{q_i - \bar{q}_i}{q_{i,\max} - q_{i,\min}}\right)^2$ | Keeps joints near mid-range $\bar{q}_i$ |
| Obstacle distance | $\min_{c}\ d\left(\text{link points},\,\text{obstacle}\right)$ | Increases clearance |
| Posture attraction | $-\dfrac{1}{2}\left(q - q_{\text{pref}}\right)^T W \left(q - q_{\text{pref}}\right)$ | Pulls toward a preferred posture |
| Gravity torque | $-\left\|g(q)\right\|^2$ | Lowers static torque |

**Properties and limitations:**

- It is simple and cheap, and the null-space term does not disturb the task (to first order and away from singularities).
- It is a local method, so it can stall at local maxima of $H$.
- Because it integrates velocities, errors accumulate. A task-space feedback term should be added (closed-loop IK).
- It is **non-conservative**: a closed Cartesian path can produce a non-closed joint path (joint drift). The pseudoinverse solution is not repeatable in general (Klein and Huang).

#### Method 2: Closed-Loop Inverse Kinematics (CLIK)

Add a feedback term on the task error $e = x_d - x(q)$ so that numerical drift is corrected:

$$\dot{q} = J^{+}\left(\dot{x}_d + K e\right) + \left(I - J^{+}J\right)\dot{q}_0$$

With constant positive-definite gain $K$, the task error dynamics are $\dot{e} = -K e$ (ideal case, away from singularities), so the error decays exponentially. In discrete time with step $\Delta t$, the commanded joints are $q_{k+1} = q_k + \dot{q}\,\Delta t$, and stability requires $\Delta t\,\lambda_{\max}(K)$ to be sufficiently small (typically below 1 for the first-order error model).

#### Method 3: Weighted Pseudoinverse

Minimize a weighted norm of joint velocity so that some joints move more than others:

$$\dot{q} = W^{-1}J^{T}\left(J W^{-1} J^{T}\right)^{-1}\dot{x}, \qquad W = W^{T} \succ 0$$

This solves $\min \tfrac{1}{2}\dot{q}^{T}W\dot{q}$ subject to $J\dot{q} = \dot{x}$. Applications:

- A diagonal $W$ with large entries penalizes motion of heavy proximal joints, so lighter distal joints do most of the work.
- Setting $W$ entries based on distance to joint limits, such as $w_i = 1 + \left|\dfrac{\partial H}{\partial q_i}\right|$ (the Chan and Dubey weighting), increases the penalty on joints approaching limits. This is a soft way of limiting joint motion without creating a hard clamp.
- Using the inertia matrix $W = M(q)$ gives the minimum kinetic-energy solution.

#### Method 4: Damped Least Squares for Singularity Robustness

Near singularities, $J^{+}$ produces very large joint velocities. The damped (Levenberg-Marquardt, Nakamura-Hanafusa) solution is:

$$\dot{q} = J^{T}\left(JJ^{T} + \lambda^{2} I\right)^{-1}\dot{x}$$

This solves $\min \|J\dot{q} - \dot{x}\|^2 + \lambda^2\|\dot{q}\|^2$. The damping factor $\lambda$ trades tracking accuracy against joint-velocity magnitude. A common adaptive choice sets $\lambda = 0$ outside a boundary region and increases it smoothly as the smallest singular value $\sigma_{\min}$ falls below a threshold $\epsilon$:

$$\lambda^{2} = \begin{cases} 0, & \sigma_{\min} \ge \epsilon \\[4pt] \left(1 - \left(\dfrac{\sigma_{\min}}{\epsilon}\right)^{2}\right)\lambda_{\max}^{2}, & \sigma_{\min} < \epsilon \end{cases}$$

Damping breaks exact task tracking near singularities, and the null-space projector built from a damped inverse is no longer an exact projector, so secondary tasks leak into task error slightly.

#### Method 5: Extended Jacobian (Augmented Task)

Append $n - m$ constraint equations $g(q) = 0$ so the augmented system is square (Baillieul):

$$\begin{bmatrix}\dot{x}\\ \dot{g}\end{bmatrix} = \begin{bmatrix} J(q)\\ \dfrac{\partial g}{\partial q}\end{bmatrix}\dot{q} = J_{e}(q)\,\dot{q}, \qquad \dot{q} = J_e^{-1}\begin{bmatrix}\dot{x}\\ \dot{g}\end{bmatrix}$$

Choosing $g(q)$ to be the null-space-projected gradient of an objective, $g(q) = N(q)\nabla H(q)$, makes the solution a **local optimum** of $H$ along the self-motion manifold. Characteristics:

- It can give **repeatable** (cyclic) joint motion if $g$ is chosen suitably.
- It introduces **algorithmic singularities**, where $J_e$ is singular even though $J$ has full rank.
- Constraints $g$ must be designed per robot or class of robots. For 7-DoF arms, fixing the arm angle $\psi$ is a clean choice.

#### Method 6: Task-Priority (Hierarchical) Redundancy Resolution

Multiple tasks are ranked, with each lower-priority task executed only in the null space of all higher-priority ones (Nakamura, Siciliano and Slotine). For two tasks with Jacobians $J_1$ (primary) and $J_2$ (secondary):

$$\dot{q} = J_1^{+}\dot{x}_1 + \left(J_2 N_1\right)^{+}\left(\dot{x}_2 - J_2 J_1^{+}\dot{x}_1\right), \qquad N_1 = I - J_1^{+}J_1$$

For $k$ tasks, the recursion generalizes:

$$\dot{q}_i = \dot{q}_{i-1} + \left(J_i N_{i-1}^{A}\right)^{+}\left(\dot{x}_i - J_i \dot{q}_{i-1}\right), \quad N_{i}^{A} = N_{i-1}^{A}\left(I - \left(J_i N_{i-1}^{A}\right)^{+}\left(J_i N_{i-1}^{A}\right)\right)$$

with $\dot{q}_0 = 0$ and $N_0^{A} = I$.

**Practical notes:**

- Lower-priority tasks suffer **algorithmic singularities** when their projected Jacobian $J_i N_{i-1}$ loses rank. This can happen even when $J_i$ alone is well-conditioned.
- Strict priorities are brittle for competing tasks. Soft or transitioned priorities (smooth activation of tasks) help avoid chatter.
- Inequality tasks (joint limits, collision avoidance) are handled by activating them only when thresholds are approached, which is the basis of the "stack of tasks" and prioritized quadratic-programming approaches.

```mermaid
flowchart TD
    A["Priority 1: end-effector pose, J1"] --> B["Solve with pseudoinverse: dq1"]
    B --> C["Null-space projector N1 = I - pinv(J1) J1"]
    C --> D["Priority 2: obstacle clearance, J2 N1"]
    D --> E["Add correction: dq2 inside N1"]
    E --> F["Null-space projector N2"]
    F --> G["Priority 3: posture or joint-limit centering"]
    G --> H["Final dq = dq1 + dq2 + dq3"]
    H --> I["Integrate: q_next = q + dq * dt"]
```

#### Method 7: Quadratic Programming (QP) Formulation

Modern controllers solve redundancy resolution as a constrained optimization at each control step:

$$\min_{\dot{q}}\ \tfrac{1}{2}\left\|J\dot{q} - \dot{x}_{\text{des}}\right\|_{W_x}^{2} + \tfrac{1}{2}\left\|\dot{q} - \dot{q}_{\text{post}}\right\|_{W_q}^{2}$$



$$\text{subject to}\quad \dot{q}_{\min} \le \dot{q} \le \dot{q}_{\max}, \qquad q_{\min} \le q + \dot{q}\,\Delta t \le q_{\max}, \qquad A_{c}\dot{q} \le b_{c}$$

where $\dot{q}_{\text{post}}$ is a posture-regulating velocity, and $A_c\dot{q} \le b_c$ encodes linearized collision-avoidance constraints (for example, velocity damper constraints on signed distances).

Advantages:

- Hard inequality constraints (joint limits, velocity limits, collision) are enforced directly, not through penalties.
- Multiple priorities can be embedded through weighted or lexicographic (hierarchical) QP.
- Convex QPs have a unique solution and solve within microseconds to a few milliseconds for typical arm sizes. [Inference] Exact timing depends on solver, problem size, and hardware.

---

### Position-Level Resolution Methods

#### Arm-Angle (Swivel) Parameterization for 7-DoF Arms

For a 7-DoF arm with a spherical shoulder and wrist (S-R-S arrangement, such as many anthropomorphic arms), the position-level solution is parameterized by the arm angle $\psi$:

1. Compute the shoulder-to-wrist vector $\vec{v}_{sw}$ from the target pose. Its length determines the elbow angle $q_4$ through the law of cosines, independent of $\psi$.
2. The elbow position lies on a circle perpendicular to $\vec{v}_{sw}$, parameterized by $\psi$ measured from a **reference plane** (defined by $\vec{v}_{sw}$ and a reference direction, for example the vertical).
3. For a chosen $\psi$, the joint angles $q_1, q_2, q_3$ follow from the elbow position, and $q_5, q_6, q_7$ from the remaining orientation.

The set of solutions is a one-parameter family $q(\psi)$ with a finite number of branches (from sign choices). Selecting $\psi$ is then a 1D search or optimization:

$$\psi^{*} = \arg\max_{\psi \in \Psi_{\text{feasible}}}\ H\left(q(\psi)\right), \qquad \Psi_{\text{feasible}} = \left\{\psi\ \middle|\ q(\psi) \in [q_{\min}, q_{\max}]\right\}$$

Because joint limits restrict $\psi$ to a union of intervals, the feasible interval can be computed analytically per joint (each joint angle is a function of $\psi$ of the form $a\cos\psi + b\sin\psi + c$ in the arctangent arguments), then intersected.

**Reference-plane degeneracy:** the reference direction must not be parallel to $\vec{v}_{sw}$, so the arm-angle definition has an **algorithmic singularity** when the wrist lies on the reference axis. Choosing the reference direction adaptively avoids this.

#### Fixed-Joint Parameterization

A simple, common approach for a 7-DoF arm fixes one joint (often $q_3$ or $q_7$) at a chosen value. This reduces the problem to 6 DoF, so a 6-DoF analytical or numerical IK applies. Searching over the fixed value $q_f$ gives the family of solutions.

- It is easy to implement and compatible with generated analytical solvers.
- The solution family is sensitive to the fixed joint choice, and a bad choice may exclude feasible poses.
- Sampling $q_f$ at a resolution (for example, every degree) yields a discrete candidate set for selection.

#### Numerical Optimization with Null-Space Objective

For general redundant structures, solve the constrained nonlinear program:

$$\min_{q}\ H_{\text{cost}}(q) \quad \text{subject to} \quad f(q) = T_d,\quad q_{\min} \le q \le q_{\max},\quad \text{collision-free}$$

Typical solvers: sequential quadratic programming (SQP), interior-point methods, or two-stage "IK then null-space descent" schemes where an IK solution is computed first and then refined by gradient projection along the self-motion manifold until the secondary cost stops improving.

---

### Trajectory-Level Resolution

For a whole Cartesian path $x_d(t)$, $t \in [0,T]$, instead of resolving each instant greedily, optimize over the entire joint trajectory:

$$\min_{q(\cdot)}\ \int_{0}^{T}\left[\tfrac{1}{2}\dot{q}^{T}W\dot{q} + H_{\text{cost}}(q)\right]dt \quad \text{subject to}\quad f\left(q(t)\right) = x_d(t)$$

Properties:

- It gives globally better solutions than instantaneous methods, because it avoids local dead ends and can plan to avoid future singularities and limits.
- It can enforce **repeatability** and boundary conditions (start and end postures).
- It is computationally heavier, usually solved offline or as model predictive control (MPC) over a receding horizon.
- Common formulations: direct collocation, differential dynamic programming, and graph-search over a discretized self-motion manifold (dynamic programming over sampled IK solutions per waypoint).

**Graph-search over IK samples (practical approach):**

1. For each waypoint $x_k$, generate a set of IK solutions $\{q_k^{(j)}\}$ by sampling the free parameter (such as $\psi$) and enumerating branches.
2. Build a layered graph with an edge between $q_k^{(i)}$ and $q_{k+1}^{(j)}$ weighted by joint-space distance and constraint penalties (infinite if a joint jump exceeds velocity limits).
3. Find the minimum-cost path with dynamic programming (Viterbi-style). Complexity is $O(K \cdot S^2)$ for $K$ waypoints and $S$ samples per waypoint.

---

### Secondary Objective Design

| Objective | Typical gradient or cost | Practical note |
| --- | --- | --- |
| Joint-limit avoidance | Penalty rising steeply near limits | Prefer activation only within a margin of the limit, with a smooth ramp |
| Singularity avoidance | Manipulability $w(q)$ or $\sigma_{\min}(J)$ | The gradient of $\sigma_{\min}$ is non-smooth where singular values cross. Using $w(q)$ or its log is smoother |
| Obstacle avoidance | Distance from closest link point to obstacle | Apply the null-space velocity at the *closest link point* using that point's Jacobian (not only at the end effector) |
| Posture regulation | Quadratic distance to a preferred posture | Provides predictable, human-like or safe postures |
| Torque minimization | Gravity torque norm or $\tau^T M^{-1}\tau$ | Needs a dynamic model |
| Compliance or force | Force manipulability ellipsoid alignment | Used in contact tasks |

Gain selection: the null-space gain $k_0$ needs to be large enough to be effective but small enough to avoid oscillation. A normalized gradient (clipping $\left\|\nabla H\right\|$) is a common safeguard. [Inference] Good gain values are robot- and task-specific and typically found by tuning in simulation.

---

### Singularity Types in Redundant Systems

| Type | Description | Consequence for redundancy resolution |
| --- | --- | --- |
| Kinematic singularity | $J$ loses row rank | Some task directions are lost. Null-space grows, and damped methods are needed |
| Algorithmic singularity | Occurs from the resolution scheme (extended Jacobian, task priority, arm angle) even though $J$ is full rank | Caused by the algorithm, can sometimes be avoided by switching the constraint or reference |
| Representation singularity | Parameterization of task orientation (such as Euler angles) | Avoid with quaternion or rotation-vector errors |

A redundant arm can often **move away from kinematic singularities** by using its self-motion, which is a core advantage over a non-redundant arm of the same task dimension.

---

### Architecture: Redundancy Resolution in a Control Stack

```mermaid
flowchart LR
    P["Planner: Cartesian path, task priorities"] --> T["Task layer: task errors, Jacobians"]
    S["State estimate: q, dq"] --> T
    C["Constraint layer: joint limits, velocity limits, collisions"] --> R
    T --> R["Redundancy resolver: QP or task-priority solver"]
    H["Secondary objectives: posture, manipulability, clearance"] --> R
    R --> L["Limit handler and smoothing: rate limits, filters"]
    L --> K["Joint command: velocity, position, or torque"]
    K --> X["Robot controller"]
    X --> S
    R -->|"infeasible or singular"| F["Fallback: damped solution, task relaxation, stop"]
```

**Design guidance:**

- Separate the **task definition** (what to achieve) from the **resolver** (how to distribute motion across joints), so tasks can be reconfigured without changing solver code.
- Run the resolver at the control rate (commonly 125 Hz to 1 kHz). Keep the inner loop deterministic and allocation-free where possible.
- Use a smoothing or rate-limiting stage after the resolver to prevent joint-velocity and acceleration jumps when constraints activate or the branch changes.
- Log task error, null-space motion, minimum singular value, and constraint activations. These show whether the secondary objective is helping or fighting the primary task.
- Provide a defined fallback behavior (damped solution, task relaxation, or safe stop) when the problem is infeasible.
- Prefer velocity-level resolution for tracking, plus a position-level or trajectory-level planner for global posture decisions.

---

### Implementation Examples

All examples use NumPy. Behavior may vary with library versions, and gains and thresholds should be tuned for the specific robot.

#### Example 1: Pseudoinverse with Null-Space Joint-Limit Avoidance (Planar 3R, 2D Task)

```python
import numpy as np

class Planar3R:
    def __init__(self, l=(1.0, 0.8, 0.6)):
        self.l = np.asarray(l, dtype=float)

    def fk(self, q):
        a = np.cumsum(q)
        return np.array([np.sum(self.l * np.cos(a)), np.sum(self.l * np.sin(a))])

    def jacobian(self, q):
        a = np.cumsum(q)
        J = np.zeros((2, 3))
        for i in range(3):
            J[0, i] = -np.sum(self.l[i:] * np.sin(a[i:]))
            J[1, i] = np.sum(self.l[i:] * np.cos(a[i:]))
        return J

def limit_gradient(q, q_min, q_max):
    """Gradient of H = -(1/2n) * sum(((q - mid)/range)^2): pulls joints toward mid-range."""
    mid = 0.5 * (q_min + q_max)
    rng = q_max - q_min
    return -(q - mid) / (len(q) * rng**2)

def resolve(robot, q, x_des, x_dot_des, q_min, q_max, K=5.0, k0=2.0, lam=1e-3):
    J = robot.jacobian(q)
    e = x_des - robot.fk(q)
    JJt = J @ J.T + lam**2 * np.eye(2)          # small damping for robustness
    J_pinv = J.T @ np.linalg.inv(JJt)
    N = np.eye(3) - J_pinv @ J                  # null-space projector
    return J_pinv @ (x_dot_des + K * e) + N @ (k0 * limit_gradient(q, q_min, q_max))

robot = Planar3R()
q = np.deg2rad([20.0, 40.0, 30.0])
q_min = np.deg2rad([-170.0, -150.0, -150.0])
q_max = np.deg2rad([170.0, 150.0, 150.0])
dt, T = 0.002, 3.0

for k in range(int(T / dt)):
    t = k * dt
    x_des = np.array([1.2 + 0.3 * np.cos(t), 1.0 + 0.3 * np.sin(t)])
    x_dot_des = np.array([-0.3 * np.sin(t), 0.3 * np.cos(t)])
    q = q + resolve(robot, q, x_des, x_dot_des, q_min, q_max) * dt

print("final error (m):", np.linalg.norm(robot.fk(q) - x_des))
print("final joints (deg):", np.degrees(q).round(1))
```

**Output**

The final position error is small (on the order of $10^{-3}$ m or less for this step size and gain), and the joints drift toward their mid-range values while the end effector tracks the circle. Exact values depend on gains and the discretization.

#### Example 2: Two-Level Task Priority with Damped Pseudoinverses

```python
import numpy as np

def damped_pinv(A, lam=1e-3):
    return A.T @ np.linalg.inv(A @ A.T + lam**2 * np.eye(A.shape[0]))

def priority_resolve(tasks, n, lam=1e-3):
    """
    tasks: list of (J_i, xdot_i) ordered by decreasing priority.
    Returns joint velocity solving each task in the null space of higher ones.
    """
    dq = np.zeros(n)
    N = np.eye(n)
    for J, xd in tasks:
        JN = J @ N
        dq = dq + damped_pinv(JN, lam) @ (xd - J @ dq)
        N = N @ (np.eye(n) - damped_pinv(JN, lam) @ JN)
    return dq

# Example use with the Planar3R class above:
#  task 1: end-effector position (2D)
#  task 2: keep joint 1 near a reference angle (1D, Jacobian [1 0 0])
robot = Planar3R()
q = np.deg2rad([20.0, 40.0, 30.0])
q_ref1 = np.deg2rad(45.0)

J1 = robot.jacobian(q)
xd1 = np.array([0.1, 0.0]) + 5.0 * (np.array([1.2, 1.0]) - robot.fk(q))
J2 = np.array([[1.0, 0.0, 0.0]])
xd2 = np.array([3.0 * (q_ref1 - q[0])])

dq = priority_resolve([(J1, xd1), (J2, xd2)], n=3)
print("dq (rad/s):", dq.round(4))
print("task 1 achieved velocity:", (J1 @ dq).round(4), " desired:", xd1.round(4))
```

**Output**

The primary task velocity $J_1\dot{q}$ matches $\dot{x}_1$ to within the damping tolerance, while the secondary joint-1 task is satisfied only as far as the remaining null space permits.

#### Example 3: Arm-Angle Search over a Redundant Family with Joint-Limit Scoring

This example shows the *selection* stage of a position-level method, independent of any specific robot. A callable `ik_family(psi)` is assumed to return a list of joint solutions for a target pose at arm angle $\psi$.

```python
import numpy as np

def wrap(a):
    return (a + np.pi) % (2 * np.pi) - np.pi

def limit_margin(q, q_min, q_max):
    """Smallest normalized distance to any joint limit (1 = at mid-range, 0 = at a limit)."""
    half = 0.5 * (q_max - q_min)
    mid = 0.5 * (q_max + q_min)
    return float(np.min(1.0 - np.abs(q - mid) / half))

def select_arm_angle(ik_family, q_prev, q_min, q_max, n_samples=360,
                     w_margin=1.0, w_motion=0.5, max_step=0.35):
    """
    Sample the arm angle, score each feasible solution, and return the best joint vector.
    ik_family(psi) -> list of 7-vectors (possibly empty).
    """
    best, best_score = None, -np.inf
    for psi in np.linspace(-np.pi, np.pi, n_samples, endpoint=False):
        for q in ik_family(psi):
            q = wrap(q)
            if np.any(q < q_min) or np.any(q > q_max):
                continue
            if np.max(np.abs(q - q_prev)) > max_step:     # reject large jumps
                continue
            margin = limit_margin(q, q_min, q_max)
            motion = np.linalg.norm(q - q_prev)
            score = w_margin * margin - w_motion * motion
            if score > best_score:
                best, best_score = q, score
    return best        # None means no feasible solution: trigger the fallback behavior
```

The step-size filter provides branch continuity along a path. A `None` result should trigger the stack's fallback behavior rather than passing an invalid command to the robot.

#### Example 4: Quadratic Programming Resolver (Velocity Level)

```python
import numpy as np
from scipy.optimize import minimize

def qp_resolve(J, x_dot_des, q, q_min, q_max, dq_max, dt,
               q_post=None, Wx=1.0, Wq=1e-3, margin=0.02):
    """
    min  0.5*Wx*||J dq - x_dot_des||^2 + 0.5*Wq*||dq - dq_post||^2
    s.t. |dq| <= dq_max,  q_min + margin <= q + dq*dt <= q_max - margin
    """
    n = len(q)
    dq_post = np.zeros(n) if q_post is None else q_post
    H = Wx * J.T @ J + Wq * np.eye(n)
    g = -(Wx * J.T @ x_dot_des + Wq * dq_post)

    lo = np.maximum(-dq_max, (q_min + margin - q) / dt)
    hi = np.minimum( dq_max, (q_max - margin - q) / dt)
    hi = np.maximum(hi, lo)                      # guard against an empty interval

    res = minimize(lambda v: 0.5 * v @ H @ v + g @ v,
                   x0=np.clip(np.zeros(n), lo, hi),
                   jac=lambda v: H @ v + g,
                   bounds=list(zip(lo, hi)),
                   method="L-BFGS-B")
    return res.x

# Usage with the Planar3R example:
robot = Planar3R()
q = np.deg2rad([20.0, 40.0, 30.0])
q_min = np.deg2rad([-170.0, -150.0, -150.0])
q_max = np.deg2rad([170.0, 150.0, 150.0])
dq = qp_resolve(robot.jacobian(q), np.array([0.2, 0.0]), q,
                q_min, q_max, dq_max=np.full(3, 2.0), dt=0.002)
print("dq:", dq.round(4))
```

This example uses a bound-constrained solver for brevity. A box-constrained quadratic cost is convex, so L-BFGS-B converges to the unique minimizer. Problems with general linear inequalities (for example, collision-avoidance rows $A_c\dot{q} \le b_c$) need a dedicated QP solver such as OSQP, qpOASES, or ProxQP, and available features vary by version.

---

### Validation and Common Pitfalls

**Validation workflow:**

- **Task accuracy:** confirm the end-effector error stays within tolerance while the secondary objective acts.
- **Null-space check:** verify $\left\|J N v\right\|$ is near zero for random vectors $v$. A large value means the projector is wrong or too heavily damped.
- **Repeatability test:** drive the end effector around a closed Cartesian loop several times and compare start and end joint configurations. Drift shows a non-repeatable resolution.
- **Limit and constraint logs:** check that joint, velocity, and collision constraints are never violated and that activations are smooth.
- **Singularity stress test:** run paths passing near and through singularities, and observe joint velocities and task error.
- **Cross-check:** compare velocity-level results against position-level IK solutions at sampled waypoints.

**Common pitfalls:**

- **Joint drift:** pseudoinverse-based resolution can drift in the null space over cycles. Use a posture-regulating term, an extended Jacobian, or a trajectory-level method if repeatability matters.
- **Local optima:** gradient projection converges to the nearest local maximum of $H$, which may be a poor posture.
- **Gain mismatches:** large null-space gains cause oscillation or interference with the primary task, especially when damping is active.
- **Discrete-time instability:** the continuous null-space properties hold only for small time steps. Large $\Delta t$ degrades the primary task.
- **Unaccounted joint limits:** projecting only toward mid-range can still hit limits when the primary task demands it. Use hard constraints (QP) or clamp-and-redistribute logic.
- **Algorithmic singularities:** lower-priority tasks and extended Jacobian constraints can become singular while the arm is nowhere near a kinematic singularity.
- **Wrong control point for obstacle avoidance:** applying the avoidance velocity at the end-effector Jacobian rather than at the Jacobian of the closest link point moves the wrong joints.
- **Branch flips:** switching between IK families or arm-angle branches without a continuity filter causes sudden joint jumps.
- **Non-smooth objectives:** gradients of $\sigma_{\min}$ or minimum-distance functions are discontinuous where the minimizer changes, producing chatter.
- **Frame and convention errors:** mixing task frames (base versus tool) or Jacobian conventions (geometric versus analytic) silently corrupts the null-space projector.

---

**Key Points**

- Redundancy resolution selects one solution from the self-motion manifold of a redundant robot, usually while optimizing a secondary objective.
- The general velocity solution is $\dot{q} = J^{+}\dot{x} + \left(I - J^{+}J\right)\dot{q}_0$, with the null-space term producing no end-effector motion.
- Main method families are gradient projection, weighted and damped pseudoinverses, extended Jacobian, task-priority (hierarchical) control, QP formulations, position-level parameterizations (arm angle, fixed joint), and trajectory-level optimization.
- Secondary objectives include joint-limit avoidance, manipulability, obstacle clearance, posture regulation, and torque minimization.
- Local velocity-level methods are fast and reactive but can drift, stall, and lose repeatability, and global methods fix this at higher computational cost.
- Algorithmic singularities appear in task-priority, extended Jacobian, and arm-angle schemes, in addition to kinematic singularities.
- QP-based resolvers handle inequality constraints directly and are the common choice for modern real-time controllers.
- Always validate the null-space behavior, repeatability, and constraint satisfaction against the physical robot's limits.

**Conclusion**

Redundancy resolution turns surplus degrees of freedom into useful capability: postures that avoid singularities, respect joint limits, clear obstacles, and reduce effort, all without disturbing the end-effector task. A robust design combines a velocity-level resolver (damped, prioritized, and constraint-aware) with a position- or trajectory-level planner for global posture decisions, and it separates task definition, resolution, constraint handling, and fallback behavior so each part can be tested and tuned independently.

**Related Topics**

- Differential kinematics, Jacobians, and manipulability analysis
- Analytical inverse kinematics for 7-DoF arms and arm-angle parameterization
- Numerical inverse kinematics: damped least squares and optimization-based solvers
- Singularity analysis and singularity-robust control
- Task-priority control and whole-body control for humanoids and mobile manipulators
- Quadratic programming and hierarchical QP solvers for robot control
- Null-space impedance and operational-space control
- Collision avoidance with velocity dampers and control barrier functions
- Trajectory optimization and model predictive control for redundant arms
- Workspace and reachability analysis for redundant manipulators
- Fault-tolerant manipulator control