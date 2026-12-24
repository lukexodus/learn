## Redundancy Resolution and Null-Space Control


### Overview

A kinematically redundant manipulator has more actuated degrees of freedom than strictly required to achieve a given task in operational space (e.g., a 7-DOF arm performing a 6-DOF pose task, or a humanoid limb performing a 3-DOF position-only task). Redundancy resolution is the set of techniques used to select a unique joint-space solution — or joint velocity/acceleration trajectory — from the infinite family of solutions that all achieve the same task, typically by exploiting the extra DOF for secondary objectives such as obstacle avoidance, singularity avoidance, joint limit avoidance, or manipulability maximization. Null-space control is the standard mathematical mechanism by which secondary objectives are pursued without corrupting the primary task.

---

### Redundancy: Definition and Sources

A manipulator is kinematically redundant with respect to a task when:

$$n > m$$

where $n$ is the number of actuated joints and $m$ is the dimension of the task space. Common sources of redundancy in simulation and robotics practice:

- **Structural redundancy**: an arm has more joints than the task requires (7-DOF arm, 6-DOF pose task; degree of redundancy = 1).
- **Task redundancy**: the task itself does not constrain all 6 spatial DOF (e.g., a spray-painting or drilling task where rotation about the tool axis is free, leaving 5-DOF constraints for a 6-DOF arm).
- **Functional/whole-body redundancy**: in a humanoid or mobile manipulator, the combined DOF of arm plus torso plus (for mobile bases) planar base motion vastly exceeds any single end-effector task, producing high degrees of redundancy addressed via the hierarchical task-priority schemes discussed in whole-body kinematics.

---

### The Jacobian Null Space

For a task described by $\dot{x} = J(\theta)\dot{\theta}$, with $J \in \mathbb{R}^{m \times n}$ and $n > m$, the general solution for joint velocities achieving a desired task velocity $\dot{x}_d$ is:

$$\dot{\theta} = J^{+} \dot{x}_d + (I - J^{+}J)\, \dot{\theta}_0$$

where:

- $J^{+}$ is the Moore-Penrose pseudo-inverse of $J$, giving the **minimum-norm** joint velocity that exactly achieves $\dot{x}_d$.
- $N = I - J^{+}J$ is the **null-space projector**: for any arbitrary joint velocity $\dot{\theta}_0$, the projected term $N\dot{\theta}_0$ produces zero task-space velocity ($J N \dot{\theta}_0 = 0$ by construction), meaning it can be added freely without disturbing the primary task.
- $\dot{\theta}_0$ is typically chosen as the gradient of a scalar secondary objective function $\dot{\theta}_0 = -k \nabla_\theta H(\theta)$, steering redundant joints to improve $H$ while remaining invisible to the primary task.

This decomposition — a particular solution plus a homogeneous (null-space) solution — is the mathematical foundation of essentially all redundancy resolution techniques in both kinematic (velocity-level) and dynamic (torque-level) control.

---

### Pseudo-Inverse Variants

#### Standard Moore-Penrose Pseudo-Inverse

$$J^{+} = J^T (J J^T)^{-1} \quad \text{(for } J \text{ with full row rank)}$$

Minimizes $\|\dot{\theta}\|^2$ among all solutions satisfying $\dot{x}_d = J\dot{\theta}$. This becomes numerically unstable as $J$ approaches a singularity, since $(JJ^T)^{-1}$ blows up.

#### Damped Least-Squares (Singularity-Robust) Pseudo-Inverse

$$J^{+}_{\lambda} = J^T (J J^T + \lambda^2 I)^{-1}$$

Trades exact task tracking for numerical robustness near singularities via damping factor $\lambda$; commonly used in simulation and real-time control to avoid the joint-velocity spikes that a pure Moore-Penrose inverse produces near singular configurations. $\lambda$ is often made configuration-dependent (larger near singularities, near-zero elsewhere) to limit tracking error away from singular regions. [Unverified: optimal damping schedules are application- and robot-specific and are typically tuned empirically.]

#### Weighted Pseudo-Inverse

$$J^{+}_W = W^{-1} J^T (J W^{-1} J^T)^{-1}$$

Introduces a positive-definite weighting matrix $W$ (often diagonal) to bias the minimum-norm solution — for example, weighting joints with tighter physical limits or higher inertia more heavily so the resolved motion favors moving lower-cost joints, a technique frequently used when redundant joints have significantly different dynamic properties (e.g., a torso joint vs. a wrist joint).

---

### Common Secondary Objectives (Cost Functions $H(\theta)$)

| Objective | Cost function form | Purpose |
| --- | --- | --- |
| Joint limit avoidance | $H = \sum_i \left(\frac{\theta_i - \bar\theta_i}{\theta_{i,\max} - \theta_{i,\min}}\right)^2$ | keep joints away from mechanical limits |
| Manipulability maximization | $H = \sqrt{\det(JJ^T)}$ | steer away from singular configurations |
| Obstacle avoidance | $H = $ distance-based penalty to nearest obstacle per link | keep links clear of self-collision or environment |
| Minimum joint motion / posture holding | $H = \|\theta - \theta_{\text{ref}}\|^2$ | bias solution toward a comfortable reference posture |
| Energy / torque minimization | $H = \tau^T \tau$ (dynamics-aware) | reduce actuator effort |

The gradient $\nabla_\theta H$ is computed analytically where possible (all of the above admit closed-form gradients) and injected as $\dot{\theta}_0 = -k\nabla_\theta H(\theta)$ in the null-space term.

---

### Worked Example: 3-DOF Planar Arm, 2-DOF Task (Redundancy = 1)

Consider a 3-link planar arm performing a 2-DOF position-only task (end-effector $x, y$), giving one redundant DOF. The Jacobian is $2 \times 3$:

$$J = \begin{bmatrix}
-l_1 s_1 - l_2 s_{12} - l_3 s_{123} & -l_2 s_{12} - l_3 s_{123} & -l_3 s_{123} \\
l_1 c_1 + l_2 c_{12} + l_3 c_{123} & l_2 c_{12} + l_3 c_{123} & l_3 c_{123}
\end{bmatrix}$$

(using shorthand $s_{123} = \sin(\theta_1+\theta_2+\theta_3)$, etc.). With $n=3, m=2$, the null space is 1-dimensional, meaning there exists exactly one direction in joint space (up to scale) that produces zero end-effector motion — physically, this corresponds to the arm's "elbow-swivel"-like internal motion while the tip stays fixed. A secondary objective (e.g., maximize manipulability, or keep $\theta_2$ near a comfortable mid-range value) selects a specific point along that 1-D null-space direction at each instant.

```python
import numpy as np

def resolve_redundant_velocity(J, x_dot_desired, theta, theta_ref, k_null=0.5, damping=0.01):
    """
    Damped-least-squares primary task + null-space secondary posture objective.
    J: (m, n) Jacobian
    x_dot_desired: (m,) desired task velocity
    theta, theta_ref: (n,) current and reference joint configurations
    """
    m = J.shape[0]
    J_damped_pinv = J.T @ np.linalg.inv(J @ J.T + damping**2 * np.eye(m))

    # Primary task velocity
    theta_dot_task = J_damped_pinv @ x_dot_desired

    # Null-space projector
    n = J.shape[1]
    N = np.eye(n) - J_damped_pinv @ J

    # Secondary objective: pull toward reference posture
    theta_dot_secondary = -k_null * (theta - theta_ref)

    theta_dot = theta_dot_task + N @ theta_dot_secondary
    return theta_dot
```

---

### Hierarchical (Task-Priority) Redundancy Resolution

When more than one secondary or additional primary-level task exists, redundancy resolution generalizes to a **strict task-priority hierarchy**, ordering tasks from highest to lowest priority and ensuring lower-priority tasks never disturb higher-priority ones:

$$\dot{\theta} = J_1^{+}\dot{x}_1 + N_1\Big(J_2^{+}\dot{x}_2 + N_2\big(J_3^{+}\dot{x}_3 + \ldots\big)\Big)$$

with cascaded null-space projectors $N_1 = I - J_1^+ J_1$, and $N_2$ built from the **projected Jacobian** $J_2 N_1$ rather than $J_2$ alone, ensuring the second task is resolved entirely within the null space of the first. This is the same structure introduced for whole-body humanoid control (e.g., balance as priority 1, end-effector reaching as priority 2, posture regularization as priority 3), and is a general redundancy-resolution framework applicable to any redundant serial or branched kinematic chain, not only humanoids.

A key numerical subtlety: naive recursive projector composition can accumulate rank-deficiency errors over many priority levels; robust implementations typically use a **recursive formulation via the singular value decomposition (SVD)** of successively projected Jacobians (as in the Siciliano-Slotine augmented Jacobian approach, or Khatib's operational space formulation) rather than repeated direct pseudo-inverse computation. [Unverified: numerical conditioning behavior varies with implementation and should be checked against the specific library used.]

---

### Optimization-Based Redundancy Resolution

An alternative to the analytic pseudo-inverse/null-space formulation is to pose redundancy resolution as a **constrained quadratic program (QP)**, solved at each control cycle:

$$\min_{\dot{\theta}} \ \| J\dot{\theta} - \dot{x}_d \|^2 + w \, \|\dot{\theta} - \dot{\theta}_{\text{pref}}\|^2$$



$$\text{subject to: } \dot{\theta}_{\min} \leq \dot{\theta} \leq \dot{\theta}_{\max}$$

This formulation naturally incorporates **hard inequality constraints** (joint velocity/acceleration/torque limits, collision-avoidance half-space constraints) that the analytic null-space projection method handles only approximately via soft cost gradients. QP-based whole-body controllers (common in modern humanoid and mobile-manipulator control stacks) are effectively a generalization of null-space projection that trades closed-form simplicity for the ability to enforce hard limits directly — a tradeoff commonly cited in the whole-body control literature, though exact solver performance is implementation-dependent. [Unverified: relative computational cost between analytic null-space and QP approaches depends heavily on problem size and solver choice.]

---

### Redundancy Resolution Methods Comparison

| Method | Handles hard constraints | Computational cost | Typical use |
| --- | --- | --- | --- |
| Standard pseudo-inverse null-space | No (soft objectives only) | Low | Real-time control, simple secondary objectives |
| Damped least-squares null-space | No | Low | Near-singularity robust control |
| Weighted pseudo-inverse | No (bias only) | Low | Joints with differing dynamic cost |
| Hierarchical task-priority (multi-level) | No (soft, per level) | Moderate | Whole-body humanoid control |
| QP-based whole-body control | Yes | Higher | Modern humanoid/mobile-manipulator stacks with hard limits |

---

### Simulation and Digital Twin Relevance

- **Validating null-space behavior visually**: a common simulation sanity check for redundant-arm digital twins is commanding a pure task-space motion (e.g., holding the end-effector fixed) and confirming the arm's "self-motion" through the null space matches expected physical behavior — an easy way to catch a sign error or an incorrectly computed Jacobian.
- **Joint limit and self-collision avoidance in practice**: simulated redundant-arm controllers frequently combine a null-space or QP-based secondary objective with the simulator's own collision-checking (e.g., FCL-based checks in MoveIt, or built-in contact detection in MuJoCo/Isaac Sim) as a validation layer, since a purely analytic secondary-objective gradient can still permit self-collision if the cost function is imperfectly tuned.
- **Manipulability visualization**: many simulation and digital twin dashboards plot the manipulability measure $\sqrt{\det(JJ^T)}$ or its ellipsoid across a planned trajectory to give an intuitive picture of how much "redundant capacity" a controller is using at each point, helping engineers judge whether the secondary objective is being exploited effectively.
- **Consistency with the underlying kinematic model**: since $J$ is derived directly from whichever forward-kinematics parameterization the model uses (DH-derived or PoE-derived Jacobians), an error in the base kinematic model propagates directly into null-space behavior — making Jacobian validation (e.g., via finite-difference comparison against the analytic Jacobian) a standard debugging step when null-space motion looks physically implausible in simulation.

---

### Null-Space Motion Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" font-family="Helvetica, Arial, sans-serif">
<title>Task-Space Fixed Point with Null-Space Self-Motion (svg_diagram)</title>
<rect x="0" y="0" width="720" height="380" fill="#ffffff" />
<text x="20" y="28" font-size="15" font-weight="bold" fill="#1a1a1a">Redundant Arm: Fixed End-Effector, Null-Space Self-Motion (svg_diagram)</text>

<circle cx="120" cy="300" r="7" fill="#2c3e50" />
<text x="90" y="325" font-size="10" fill="#2c3e50">base</text>

<line x1="120" y1="300" x2="230" y2="200" stroke="#2980b9" stroke-width="3" opacity="0.85" />
<line x1="230" y1="200" x2="330" y2="260" stroke="#2980b9" stroke-width="3" opacity="0.85" />
<line x1="330" y1="260" x2="420" y2="220" stroke="#2980b9" stroke-width="3" opacity="0.85" />
<circle cx="230" cy="200" r="5" fill="#2980b9" />
<circle cx="330" cy="260" r="5" fill="#2980b9" />

<line x1="120" y1="300" x2="200" y2="340" stroke="#e67e22" stroke-width="3" opacity="0.85" stroke-dasharray="6,3" />
<line x1="200" y1="340" x2="310" y2="330" stroke="#e67e22" stroke-width="3" opacity="0.85" stroke-dasharray="6,3" />
<line x1="310" y1="330" x2="420" y2="220" stroke="#e67e22" stroke-width="3" opacity="0.85" stroke-dasharray="6,3" />
<circle cx="200" cy="340" r="5" fill="#e67e22" />
<circle cx="310" cy="330" r="5" fill="#e67e22" />

<circle cx="420" cy="220" r="8" fill="#c0392b" />
<text x="435" y="215" font-size="11" fill="#c0392b">fixed end-effector position</text>
<text x="435" y="230" font-size="10" fill="#c0392b">(task-space target unchanged)</text>

<line x1="450" y1="290" x2="480" y2="290" stroke="#2980b9" stroke-width="3" />
<text x="490" y="294" font-size="10" fill="#333">Configuration A (elbow up)</text>
<line x1="450" y1="315" x2="480" y2="315" stroke="#e67e22" stroke-width="3" stroke-dasharray="6,3" />
<text x="490" y="319" font-size="10" fill="#333">Configuration B (elbow down)</text>

<text x="30" y="360" font-size="10" fill="#777">Both configurations satisfy the same task; the difference lies entirely in the null space of J.</text>

</svg>

---

### Redundancy Resolution Pipeline

```mermaid
flowchart TD
    A[Compute Jacobian J at current configuration] --> B[Compute task-space error / desired velocity]
    B --> C[Compute damped pseudo-inverse of J]
    C --> D[Compute primary task joint velocity]
    D --> E[Compute null-space projector N = I - Jplus J]
    E --> F[Evaluate secondary objective gradient]
    F --> G[Project secondary objective through N]
    G --> H[Sum primary plus projected secondary velocity]
    H --> I{Additional lower priority tasks?}
    I -- Yes --> J[Recurse: project next task through accumulated null space]
    J --> H
    I -- No --> K[Send resolved joint velocity to controller / integrator]
```

---

**Related Topics**

- Manipulability ellipsoids and singularity avoidance strategies
- Operational space control and dynamically consistent null-space projection
- Quadratic programming (QP) based whole-body control
- Hierarchical task-priority frameworks for humanoid and mobile manipulators
- Self-collision avoidance in redundant-arm motion planning
- Numerical conditioning of pseudo-inverse computation near singularities
- Optimization-based inverse kinematics as an alternative to Jacobian methods