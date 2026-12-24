## Redundancy Resolution

### Overview

Redundancy resolution addresses the problem of choosing among infinitely many valid joint configurations when a manipulator has more degrees of freedom (DOF) than the minimum required to accomplish a given task. A manipulator is termed **kinematically redundant** when its joint-space dimension $n$ exceeds the task-space dimension $m$ (e.g., a 7-DOF arm performing a 6-DOF pose task, giving one degree of redundancy). This extra freedom can be exploited to satisfy secondary objectives — avoiding obstacles, staying away from singularities, respecting joint limits, or minimizing energy — while still achieving the primary task.

**Key Points**

- Redundancy is defined relative to the task, not the robot alone: a 6-DOF arm performing a 3-DOF positioning task (ignoring orientation) is redundant with 3 degrees of redundancy, even though it is non-redundant for a full 6-DOF pose task.
- The mathematical core of redundancy resolution is inverting the manipulator Jacobian $J(\mathbf{q})$, which for a redundant manipulator is non-square ($m < n$) and therefore not directly invertible.
- Redundancy resolution can operate at the velocity level (most common), acceleration level, or as a global configuration-space optimization.

### The Pseudoinverse Solution

The manipulator velocity kinematics equation is:

$$\dot{\mathbf{x}} = J(\mathbf{q}) \dot{\mathbf{q}}$$

For a redundant manipulator, $J$ is $m \times n$ with $m < n$, so this system is underdetermined. The minimum-norm solution (minimizing $\|\dot{\mathbf{q}}\|$) is given by the **Moore-Penrose pseudoinverse**:

$$\dot{\mathbf{q}} = J^{+} \dot{\mathbf{x}}, \quad \text{where } J^{+} = J^T (J J^T)^{-1}$$

This solution is valid provided $J$ has full row rank (i.e., the manipulator is not at a singularity). It produces the joint velocity vector of smallest magnitude that achieves the desired end-effector velocity $\dot{\mathbf{x}}$, but by itself it does not exploit redundancy for any purpose beyond minimizing joint motion.

### Null-Space Projection

The general solution exploiting redundancy adds a term that operates entirely within the **null space** of $J$ — joint velocities that produce zero end-effector motion — allowing a secondary objective to be pursued without disturbing the primary task.

$$\dot{\mathbf{q}} = J^{+} \dot{\mathbf{x}} + (I - J^{+}J)\, \dot{\mathbf{q}}_0$$

- $J^{+} \dot{\mathbf{x}}$: the particular solution satisfying the primary task.
- $(I - J^{+}J)$: the null-space projector, which projects an arbitrary joint velocity $\dot{\mathbf{q}}_0$ onto the subspace that produces no end-effector motion.
- $\dot{\mathbf{q}}_0$: a free vector chosen to optimize a secondary objective, typically set as the gradient of a scalar performance criterion $H(\mathbf{q})$:

$$\dot{\mathbf{q}}_0 = k \nabla H(\mathbf{q})$$

with $k$ a scalar gain. This is the basis of the **Gradient Projection Method (GPM)**.

```mermaid
flowchart TD
    A[Desired end-effector velocity x_dot] --> B[Particular Solution<br/>J_pseudo_inverse * x_dot]
    C[Secondary Objective<br/>gradient of H_q] --> D[Null-Space Projection<br/>I minus J_pinv*J]
    B --> E[Sum]
    D --> E
    E --> F[Joint velocities q_dot<br/>satisfies task, optimizes H]
```

### Common Secondary Objectives (Performance Criteria)

**Manipulability Maximization**

Using the manipulability measure $w(\mathbf{q}) = \sqrt{\det(JJ^T)}$ as $H(\mathbf{q})$ drives the manipulator away from singular configurations, improving velocity/force transmission throughout the motion.

**Joint Limit Avoidance**

A common performance criterion penalizes proximity to joint limits:

$$H(\mathbf{q}) = -\frac{1}{2n} \sum_{i=1}^{n} \left( \frac{\theta_i - \bar{\theta}_i}{\theta_{i,max} - \theta_{i,min}} \right)^2$$

where $\bar{\theta}_i$ is the midpoint of joint $i$'s range. Maximizing this (via gradient ascent in the null space) biases the redundant arm toward the center of each joint's travel range.

**Obstacle Avoidance**

$H(\mathbf{q})$ is defined as a function of the minimum distance between the manipulator's links and known obstacles, so that redundant DOF are used to pull the arm's body (elbow, forearm) away from obstacles while the end-effector continues tracking its primary task trajectory.

**Minimum Joint Velocity / Energy**

Simply using the base pseudoinverse solution ($\dot{\mathbf{q}}_0 = 0$) already minimizes instantaneous joint velocity norm; extensions minimize weighted kinetic energy or torque-related cost via a weighted pseudoinverse (see below).

### Weighted Pseudoinverse

When different joints should be penalized differently (e.g., large, slow joints should move less than small, fast wrist joints), a weighted pseudoinverse is used:

$$J^{+}_W = W^{-1} J^T (J W^{-1} J^T)^{-1}$$

where $W$ is a positive-definite weighting matrix (often diagonal, reflecting joint inertia, gear ratios, or a designer-chosen cost per joint). This generalizes the standard pseudoinverse ($W = I$) to prioritize motion in cheaper or safer joints.

### Task Priority / Task Augmentation Approaches

**Task Augmentation**

Secondary objectives can be formulated not merely as unconstrained null-space optimization but as an explicit secondary task $\dot{\mathbf{x}}_2 = J_2 \dot{\mathbf{q}}$, stacked with the primary task into an augmented Jacobian:

# $$ \begin{bmatrix} \dot{\mathbf{x}}_1 \ \dot{\mathbf{x}}_2 \end{bmatrix}

\begin{bmatrix} J_1 \ J_2 \end{bmatrix} \dot{\mathbf{q}}

$$

This is solvable directly by pseudoinverse if the augmented Jacobian has full row rank, but it treats both tasks with comparable priority and can fail if they conflict (the augmented system becomes rank-deficient or ill-conditioned near algorithmic singularities specific to this formulation).

**Strict Task Priority (Hierarchical Null-Space Projection)**

To guarantee that a lower-priority task never interferes with a higher-priority one, the null space of the primary task is used to strictly contain all lower-priority task motion:

$$\dot{\mathbf{q}} = J_1^{+} \dot{\mathbf{x}}_1 + (I - J_1^{+} J_1) \left[ J_2 (I - J_1^{+} J_1) \right]^{+} \left( \dot{\mathbf{x}}_2 - J_2 J_1^{+} \dot{\mathbf{x}}_1 \right)$$

This extends recursively for three or more prioritized tasks, each confined to the null space of all higher-priority tasks combined. This approach is standard in humanoid whole-body control, where tasks such as end-effector tracking, balance, and self-collision avoidance are ranked and resolved hierarchically.

**Key Points**

- Strict priority guarantees the highest-priority task is never compromised, at the cost of lower-priority tasks potentially being only partially achievable (or not at all, if the higher-priority task's null space is too constrained).
- [Inference] The recursive null-space projection approach is computationally more expensive than simple null-space gradient projection because it requires computing pseudoinverses of projected Jacobians at each priority level, though this cost is generally acceptable for typical robot DOF counts in real-time control loops.

### Algorithmic Singularities

Redundancy resolution methods based on the pseudoinverse (and its weighted/task-priority variants) can encounter **algorithmic singularities** — configurations where the pseudoinverse-based solution becomes discontinuous or produces unbounded joint velocities, even when the manipulator itself is not at a true kinematic singularity. This is particularly associated with the Gradient Projection Method and certain task-priority switching scenarios.

**Mitigation strategies:**

- **Damped Least Squares (DLS)** — replaces the exact pseudoinverse with a damped version to bound joint velocities near singularities, at the cost of introducing small task-tracking error:

$$J^{+}_{DLS} = J^T (JJ^T + \lambda^2 I)^{-1}$$

where $\lambda$ is a damping factor (often adapted based on proximity to singularity via the manipulability measure).

- **Singularity-Robust Task Priority** — smooths transitions in priority-based schemes to avoid discontinuous jumps in the projected null-space solution.

### Global (Configuration-Space) Redundancy Resolution

In contrast to the local, instantaneous (velocity-level) methods above, global methods plan the entire redundant trajectory in advance by optimizing a cost functional over the whole motion:

$$\min_{\mathbf{q}(t)} \int_0^T L(\mathbf{q}(t), \dot{\mathbf{q}}(t))\, dt \quad \text{subject to} \quad \mathbf{x}(\mathbf{q}(t)) = \mathbf{x}_{desired}(t)$$

- Formulated via optimal control or nonlinear programming (e.g., direct collocation, sequential quadratic programming).
- Avoids the "drift" and local-minima issues sometimes seen in purely instantaneous null-space methods, since it reasons about the full trajectory rather than one time step at a time.
- [Inference] Global methods are generally more computationally expensive and less suited to real-time reactive control compared to null-space projection, which is why online systems typically favor local (Jacobian-based) resolution and reserve global optimization for offline trajectory pre-planning.

```mermaid
graph TD
    A[Redundancy Resolution Methods] --> B[Local / Instantaneous]
    A --> C[Global / Configuration-Space]
    B --> D[Pseudoinverse + Null-Space Projection]
    B --> E[Weighted Pseudoinverse]
    B --> F[Task Priority Hierarchies]
    C --> G[Optimal Control Formulation]
    C --> H[Nonlinear Programming]
    D --> I[Damped Least Squares<br/>near singularities]
```

### Practical Applications

**Key Points**

- **Humanoid whole-body control**: balance, end-effector tracking, and self-collision avoidance are resolved as a strict task-priority hierarchy exploiting the humanoid's high DOF count.
- **Mobile manipulation**: a mobile base combined with an arm forms a highly redundant system; redundancy resolution allocates motion between the base and arm to keep the arm near its dexterous workspace center.
- **Obstacle-dense industrial cells**: redundant 7-DOF arms (e.g., collaborative robot arms) use null-space obstacle avoidance to reposition the elbow around fixtures while the end-effector continues its programmed path.
- **Human-like motion generation**: joint-limit and manipulability-based secondary objectives are used to produce more natural-looking, non-erratic arm configurations in redundant systems used for human-robot interaction.

**Example**

A 7-DOF collaborative arm is tracking a straight-line welding path (a 6-DOF task: position + orientation), leaving exactly one degree of redundancy. As the arm moves, an obstacle-avoidance secondary objective computed from a workspace occupancy map continuously biases the elbow joint away from a nearby fixture, using the null-space projector so that the weld path itself remains unaffected. If the elbow's avoidance motion begins approaching that joint's mechanical limit, a joint-limit-avoidance term is blended into the same null-space objective (often via weighted summation of gradients) to prevent limit violation without disturbing the primary weld trajectory.

**Next Steps / Related Topics**

- The manipulator Jacobian and velocity kinematics
- Singularity analysis and manipulability measures
- Workspace analysis for redundant manipulators
- Inverse kinematics for redundant systems (analytical vs. numerical/iterative methods)
- Whole-body control for humanoid and mobile manipulator platforms
- Obstacle avoidance and collision-free trajectory planning
- Optimal control formulations for trajectory-level redundancy resolution