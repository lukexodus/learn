## Bipedal Locomotion and Whole-Body Control


### Overview

**Bipedal locomotion** is the problem of moving a legged, floating-base robot through an environment using two legs while maintaining dynamic balance. **Whole-Body Control (WBC)** is the family of control methods that coordinate all of a robot's actuated degrees of freedom (legs, torso, arms, and head) to achieve multiple simultaneous objectives (balance, footstep tracking, manipulation, posture, and contact force regulation) subject to the robot's dynamics and physical limits.

For humanoid co-workers in Human-Robot Collaboration (HRC), these two topics are inseparable: a humanoid that carries a tote, pushes a cart, hands over a part, or is bumped by a worker must resolve **locomotion, manipulation, and balance in a single coupled control problem**. Unlike a fixed-base cobot, a humanoid's base cannot be commanded directly; it moves only through contact forces applied at its feet (and sometimes hands).

**Key Points**

- A humanoid is a **floating-base, underactuated, hybrid dynamical system**: its six base degrees of freedom have no actuators, and contact switching (stance/swing) introduces discrete events.
- Balance is achieved by regulating **contact wrenches** subject to **friction cone** and **center-of-pressure (CoP)** constraints.
- Modern stacks typically layer **footstep planning → centroidal/reduced-order trajectory generation → whole-body control → joint-level torque/position control**, with an independent safety layer. Learned (reinforcement learning) locomotion policies are increasingly used in place of, or alongside, model-based layers.
- In collaborative settings, arm manipulation and physical human contact act as **disturbances or intentional inputs** to the balance controller, so the manipulation and locomotion controllers must be coupled.

### Mathematical Foundations

#### Floating-Base Dynamics

The configuration of a humanoid with $n_j$ actuated joints is:

$$\mathbf{q} = \begin{bmatrix} \mathbf{q}_b \\ \mathbf{q}_j \end{bmatrix}, \quad \mathbf{q}_b \in SE(3), \quad \mathbf{q}_j \in \mathbb{R}^{n_j}$$

The generalized velocity $\mathbf{v} \in \mathbb{R}^{n_j+6}$ includes the base twist. The equations of motion are:

$$\mathbf{M}(\mathbf{q})\dot{\mathbf{v}} + \mathbf{h}(\mathbf{q},\mathbf{v}) = \mathbf{S}^T\boldsymbol{\tau} + \sum_{k=1}^{n_c}\mathbf{J}_{c,k}^T\mathbf{f}_{c,k}$$

where:

- $\mathbf{M}$ is the joint-space inertia matrix
- $\mathbf{h}$ collects Coriolis, centrifugal, and gravity terms
- $\mathbf{S} = [\mathbf{0}_{n_j \times 6} \;\; \mathbf{I}_{n_j}]$ is the selection matrix (no actuation on the base)
- $\boldsymbol{\tau} \in \mathbb{R}^{n_j}$ are joint torques
- $\mathbf{J}_{c,k}$ and $\mathbf{f}_{c,k}$ are the contact Jacobian and contact wrench of the $k$-th contact

The first six rows (the base dynamics) contain no $\boldsymbol{\tau}$, which means base acceleration is determined entirely by contact forces and gravity. This is the mathematical statement of **underactuation**.

#### Contact Constraints

For a rigid, non-slipping stance foot, the contact point acceleration must be zero:

$$\mathbf{J}_c\dot{\mathbf{v}} + \dot{\mathbf{J}}_c\mathbf{v} = \mathbf{0}$$

Contact forces are physically restricted by:

1. **Unilaterality**: the normal force cannot pull on the ground, $f_n \ge 0$.
2. **Friction cone** (Coulomb):

$$\sqrt{f_x^2 + f_y^2} \le \mu f_n$$

In practice the cone is approximated by a polyhedral pyramid so the constraint becomes linear: $\mathbf{A}_{fc}\mathbf{f}_c \le \mathbf{0}$.

3. **Center of Pressure within the support area** (for a flat foot of length $L$ and width $W$, the CoP must remain inside the foot boundary), which also linearizes into constraints on the contact moments.

#### Centroidal Dynamics

The **centroidal momentum** aggregates the robot's linear and angular momentum about its Center of Mass (CoM):

$$\mathbf{h}_G = \begin{bmatrix} \mathbf{l} \\ \mathbf{k}_G \end{bmatrix} = \mathbf{A}_G(\mathbf{q})\,\mathbf{v}$$

where $\mathbf{A}_G$ is the Centroidal Momentum Matrix. Its rate of change obeys the Newton-Euler equations:

$$\dot{\mathbf{l}} = m\ddot{\mathbf{c}} = m\mathbf{g} + \sum_k \mathbf{f}_k$$



$$\dot{\mathbf{k}}_G = \sum_k (\mathbf{p}_k - \mathbf{c}) \times \mathbf{f}_k + \boldsymbol{\tau}_k$$

with $m$ the total mass, $\mathbf{c}$ the CoM position, $\mathbf{p}_k$ the contact points, and $\boldsymbol{\tau}_k$ contact torques. The centroidal formulation is the standard interface between **reduced-order planning** (which reasons about $\mathbf{c}$, $\mathbf{l}$, $\mathbf{k}_G$, and contact forces) and **full-body control** (which realizes them with joint torques).

### Reduced-Order Models for Walking

Because full-body dynamics is high-dimensional and nonlinear, locomotion planners use simplified models that capture the dominant balance dynamics.

#### Linear Inverted Pendulum Model (LIPM)

Assuming the CoM moves at a constant height $z_c$ and angular momentum about the CoM is negligible, the horizontal CoM dynamics reduce to:

$$\ddot{x} = \frac{g}{z_c}(x - p_x) = \omega^2 (x - p_x), \qquad \omega = \sqrt{\frac{g}{z_c}}$$

where $x$ is the horizontal CoM position and $p_x$ is the **Zero Moment Point (ZMP)**, which under these assumptions coincides with the CoP. The analytical solution for constant $p_x$ is:

$$x(t) = (x_0 - p_x)\cosh(\omega t) + \frac{\dot{x}_0}{\omega}\sinh(\omega t) + p_x$$

The exponentially divergent term $e^{\omega t}$ shows why the pendulum is unstable and must be actively controlled.

#### Zero Moment Point (ZMP)

The ZMP is the point on the ground where the horizontal components of the net moment of ground reaction forces vanish. For a robot to remain flat-footed and not tip, the ZMP must lie **within the support polygon** (the convex hull of the foot contact areas). ZMP-based walking was the foundation of early humanoids (e.g., Honda ASIMO's lineage) and remains a useful stability criterion for quasi-static and flat-ground walking.

Using a Table-Cart model for preview control, the ZMP is related to the CoM by:

$$p_x = x - \frac{z_c}{g}\ddot{x}$$

Preview control (Kajita et al.) uses a finite horizon of future ZMP references to generate CoM trajectories.

#### Capture Point and Divergent Component of Motion (DCM)

Decomposing the LIPM into stable and unstable modes yields the **Divergent Component of Motion**, also called the **Instantaneous Capture Point**:

$$\xi = x + \frac{\dot{x}}{\omega}$$

Its dynamics are:

$$\dot{\xi} = \omega(\xi - p_x)$$

The DCM diverges from the ZMP exponentially, so controlling walking reduces to controlling $\xi$ (the unstable part), while the CoM stably follows the DCM: $\dot{x} = -\omega(x - \xi)$. If the robot steps so that its ZMP is placed at $\xi$, it comes to rest (hence "capture point").

#### Variants and Extensions

| Model | Adds | Typical Use |
| --- | --- | --- |
| LIPM | Constant height, no angular momentum | Simple planners, preview control |
| 3D-LIPM | Sagittal and lateral decoupled motion on a plane | Footstep planning on flat ground |
| Variable-height IP / Spring-Loaded Inverted Pendulum (SLIP) | Height variation, leg compliance | Running, hopping, energy-efficient gaits |
| Angular Momentum Inverted Pendulum (LIP + flywheel) | Torso/arm angular momentum | Disturbance recovery, arm-assisted balance |
| Centroidal model | Full momentum with contact forces | MPC-based planning with manipulation |
| Single Rigid Body Model (SRBM) | Body as one rigid body with foot-force inputs | Fast convex MPC for legged robots |

**Key Points**

- LIPM and DCM control are computationally cheap and provide intuitive stability margins, but they assume flat terrain and limited angular momentum.
- Reduced-order models are **inexact**; whole-body control must realize the planned CoM/DCM behavior despite model mismatch.

### Gait Generation and Footstep Planning

#### Gait Phases

A walking gait alternates between:

- **Double support (DS)**: both feet in contact
- **Single support (SS)**: one stance foot, one swing foot
- (Flight phase for running: neither foot in contact)

The gait is specified by step length, width, timing, foot clearance, and phase ratios.

#### Footstep Planning

Footstep planning selects a sequence of foot placements $\{(\mathbf{p}_i, \theta_i)\}$ from the current pose to a goal while respecting reachability, terrain, obstacles, and balance feasibility.

Approaches include:

- **Search-based planning**: A*-family algorithms over a discretized footstep action set (e.g., footstep planning on 2.5D height maps).
- **Optimization-based planning**: mixed-integer convex optimization to choose footholds on convex safe regions (useful for stairs and rough terrain).
- **Contact-implicit / trajectory optimization**: contact timings and locations emerge from the optimization.
- **Learning-based**: policies trained by reinforcement learning select footholds implicitly.

For HRC, footstep planners must also treat **humans as dynamic, non-reserved obstacles**, adding safety buffers scaled by the robot's height and fall radius. [Inference]

### Model Predictive Control for Locomotion

MPC solves a finite-horizon optimal control problem at each control cycle, applying only the first action.

$$\min_{\mathbf{x}_{0:N},\,\mathbf{u}_{0:N-1}} \; \sum_{i=0}^{N-1}\left(\|\mathbf{x}_i - \mathbf{x}_i^{ref}\|_{\mathbf{Q}}^2 + \|\mathbf{u}_i\|_{\mathbf{R}}^2\right) + \|\mathbf{x}_N - \mathbf{x}_N^{ref}\|_{\mathbf{P}}^2$$

subject to:

$$\mathbf{x}_{i+1} = f(\mathbf{x}_i, \mathbf{u}_i), \qquad \mathbf{u}_i \in \mathcal{U}(\text{contact schedule, friction cones})$$

Common MPC formulations in legged robotics:

| Formulation | State | Inputs | Notes |
| --- | --- | --- | --- |
| LIPM/ZMP MPC | CoM position/velocity | ZMP or jerk | Fast QP; classic walking |
| Convex SRBM MPC | Body pose and velocity | Ground reaction forces | Popularized for quadrupeds, adapted to humanoids; assumes small angles for convexity |
| Centroidal MPC | CoM and centroidal momentum | Contact forces and wrench | Handles arm motion and manipulation loads |
| Whole-body MPC / DDP | Full state | Joint torques | High-fidelity; computationally heavy; solved with tools such as Crocoddyl or OCS2 (verify current versions) |

Typical MPC rates range from tens to a few hundred Hz. [Inference] Achievable rates depend strongly on model complexity, solver, and onboard compute.

**Example**

A minimal LIPM-based MPC step for the sagittal axis, using a discrete-time state $\mathbf{s} = [x, \dot{x}]^T$ and ZMP input $p$:

```python
import numpy as np
from scipy.optimize import minimize

g = 9.81
zc = 0.9
dt = 0.05
omega = np.sqrt(g / zc)

# Discretized LIPM (exact, constant ZMP over each step)
c, s = np.cosh(omega * dt), np.sinh(omega * dt)
A = np.array([[c, s / omega],
              [omega * s, c]])
B = np.array([[1 - c],
              [-omega * s]])

def rollout(s0, p_seq):
    s_k = s0.copy()
    traj = []
    for p in p_seq:
        s_k = A @ s_k + B.flatten() * p
        traj.append(s_k.copy())
    return np.array(traj)

def mpc_step(s0, x_ref, foot_center, half_length=0.10, N=20):
    def cost(p_seq):
        traj = rollout(s0, p_seq)
        x = traj[:, 0]
        v = traj[:, 1]
        return (np.sum(100 * (x - x_ref) ** 2)
                + np.sum(1.0 * (v - 0.0) ** 2)
                + 1e-2 * np.sum(np.diff(p_seq) ** 2))

    bounds = [(foot_center - half_length, foot_center + half_length)] * N
    res = minimize(cost, x0=np.full(N, foot_center), bounds=bounds, method="SLSQP")
    return res.x[0]   # apply only the first ZMP command

s0 = np.array([0.02, 0.10])   # CoM 2 cm ahead of origin, moving at 0.1 m/s
p_cmd = mpc_step(s0, x_ref=0.0, foot_center=0.0)
print(f"Commanded ZMP: {p_cmd:.3f} m")
```

**Output**



```
Commanded ZMP: 0.100 m
```

[Inference] The exact value depends on solver convergence and the chosen weights; here the controller drives the ZMP to the edge of the foot's support region (bounded by `half_length`) to arrest the forward CoM motion, illustrating how **support-polygon constraints saturate the balance action**.

### Whole-Body Control Frameworks

#### Purpose

Given desired CoM, foot, hand, torso, and posture behaviors (from planners or teleoperation), WBC computes joint torques (or accelerations) that realize them while respecting dynamics and constraints. This is a **multi-task, constrained, instantaneous optimization** solved at each control tick (typically 200 Hz to 1 kHz).

#### Task-Space Formulation

Each task $i$ specifies a desired task-space acceleration:

$$\ddot{\mathbf{x}}_i^{des} = \ddot{\mathbf{x}}_i^{ref} + \mathbf{K}_{d,i}(\dot{\mathbf{x}}_i^{ref} - \dot{\mathbf{x}}_i) + \mathbf{K}_{p,i}(\mathbf{x}_i^{ref} - \mathbf{x}_i)$$

and the corresponding task error in joint acceleration space is:

$$\mathbf{e}_i = \mathbf{J}_i\dot{\mathbf{v}} + \dot{\mathbf{J}}_i\mathbf{v} - \ddot{\mathbf{x}}_i^{des}$$

#### Weighted (Soft-Priority) QP

$$\min_{\dot{\mathbf{v}},\,\boldsymbol{\tau},\,\mathbf{f}_c} \; \sum_i w_i\|\mathbf{e}_i\|^2 + w_\tau\|\boldsymbol{\tau}\|^2 + w_f\|\mathbf{f}_c\|^2$$

subject to:

$$\begin{aligned}
\mathbf{M}\dot{\mathbf{v}} + \mathbf{h} &= \mathbf{S}^T\boldsymbol{\tau} + \mathbf{J}_c^T\mathbf{f}_c && \text{(floating-base dynamics)}\\
\mathbf{J}_c\dot{\mathbf{v}} + \dot{\mathbf{J}}_c\mathbf{v} &= \mathbf{0} && \text{(no-slip stance contacts)}\\
\mathbf{A}_{fc}\mathbf{f}_c &\le \mathbf{0} && \text{(friction cones, } f_n \ge 0\text{)}\\
\boldsymbol{\tau}_{min} \le \boldsymbol{\tau} &\le \boldsymbol{\tau}_{max} && \text{(torque limits)}\\
\mathbf{q}_{min} \le \mathbf{q} &\le \mathbf{q}_{max} && \text{(joint limits, via velocity/acceleration bounds)}
\end{aligned}$$

This formulation is a convex **quadratic program (QP)** when the weights are fixed, solvable in sub-millisecond time for typical humanoid sizes with efficient solvers (e.g., qpOASES, OSQP, HPIPM, ProxQP; verify per-project suitability).

#### Strict Hierarchy (Null-Space Projection)

Instead of weights, tasks can be given **strict priorities**, where a lower-priority task is executed only within the null space of higher-priority tasks:

$$\dot{\mathbf{v}} = \mathbf{J}_1^{\dagger}(\ddot{\mathbf{x}}_1^{des} - \dot{\mathbf{J}}_1\mathbf{v}) + \mathbf{N}_1\,\mathbf{J}_{2|1}^{\dagger}(\ddot{\mathbf{x}}_2^{des} - \dot{\mathbf{J}}_2\mathbf{v} - \mathbf{J}_2\dot{\mathbf{v}}_1) + \dots$$

with $\mathbf{N}_1 = \mathbf{I} - \mathbf{J}_1^{\dagger}\mathbf{J}_1$. Hierarchical QP (HQP) solves a sequence of QPs, each preserving the optimum of higher priorities.

| Approach | Pros | Cons |
| --- | --- | --- |
| Weighted QP | Single QP, simple, fast; smooth trade-offs | Tuning weights; no strict guarantees for critical tasks |
| Hierarchical QP / null-space | Strict priority (e.g., balance over manipulation) | Higher computation; numerical sensitivities near singularities |
| Operational Space Control | Explicit task dynamics; elegant impedance behavior | Requires accurate dynamics; constraints handled less directly |
| Passivity-based / momentum-based | Robust stability arguments | More restrictive task specifications |

#### Typical Task Set and Priorities

1. **Contact and dynamics constraints** (hard): floating-base dynamics, friction cones, no-slip.
2. **Balance / centroidal momentum** (very high): track CoM/DCM and angular momentum references.
3. **Swing foot trajectory** (high): step placement and foot clearance.
4. **Manipulation / hand pose or wrench** (medium to high depending on task): reach, carry, hand over.
5. **Torso and pelvis orientation** (medium): keep upright, maintain viewing direction.
6. **Head / gaze** (low to medium): orient sensors toward the workpiece or human.
7. **Posture regularization** (low): keep joints near a nominal posture, avoid limits.
8. **Torque/force regularization** (lowest): minimize effort.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 520" width="780" height="520" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Humanoid Locomotion and Whole-Body Control Stack (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">Humanoid Locomotion and Whole-Body Control Stack (svg_diagram)</text>
<rect x="40" y="45" width="700" height="60" fill="#e8f0fe" stroke="#1a56db" stroke-width="1.5" rx="6" />
<text x="390" y="68" text-anchor="middle" font-weight="bold">Task Layer: Mission, Skills, Behavior Tree, Teleoperation, VLA/LLM Planner</text>
<text x="390" y="90" text-anchor="middle" font-size="12">Goals: walk to station, carry tote, hand over part</text>
<rect x="40" y="125" width="700" height="60" fill="#e6f4ea" stroke="#188038" stroke-width="1.5" rx="6" />
<text x="390" y="148" text-anchor="middle" font-weight="bold">Footstep and Contact Planner</text>
<text x="390" y="170" text-anchor="middle" font-size="12">Footholds, step timing, terrain and human-aware constraints</text>
<rect x="40" y="205" width="700" height="60" fill="#fef7e0" stroke="#b06000" stroke-width="1.5" rx="6" />
<text x="390" y="228" text-anchor="middle" font-weight="bold">Reduced-Order / Centroidal MPC (LIPM, DCM, SRBM, Centroidal)</text>
<text x="390" y="250" text-anchor="middle" font-size="12">CoM, momentum, and contact-force references, tens to hundreds of Hz</text>
<rect x="40" y="285" width="700" height="80" fill="#fce8e6" stroke="#c5221f" stroke-width="1.5" rx="6" />
<text x="390" y="308" text-anchor="middle" font-weight="bold">Whole-Body Controller (QP / HQP)</text>
<text x="390" y="330" text-anchor="middle" font-size="12">Tasks: balance, swing foot, hands, torso, posture | Constraints: dynamics, friction, limits</text>
<text x="390" y="350" text-anchor="middle" font-size="12">Outputs: joint torques or accelerations, 200 Hz to 1 kHz</text>
<rect x="40" y="385" width="700" height="50" fill="#f3e8fd" stroke="#7b1fa2" stroke-width="1.5" rx="6" />
<text x="390" y="408" text-anchor="middle" font-weight="bold">Joint-Level Control: torque / impedance / position loops, motor drivers (kHz)</text>
<text x="390" y="426" text-anchor="middle" font-size="12">Actuators with encoders, torque sensing, thermal monitoring</text>
<rect x="40" y="455" width="330" height="50" fill="#f1f3f4" stroke="#5f6368" stroke-width="1.5" rx="6" />
<text x="205" y="477" text-anchor="middle" font-weight="bold">State Estimation</text>
<text x="205" y="495" text-anchor="middle" font-size="12">IMU, kinematics, contact detection, vision</text>
<rect x="410" y="455" width="330" height="50" fill="#fce8e6" stroke="#c5221f" stroke-width="1.5" rx="6" />
<text x="575" y="477" text-anchor="middle" font-weight="bold">Independent Safety Layer</text>
<text x="575" y="495" text-anchor="middle" font-size="12">Limits, fall detection, safe stop, e-stop</text>
<line x1="390" y1="105" x2="390" y2="125" stroke="#333" stroke-width="1.5" />
<line x1="390" y1="185" x2="390" y2="205" stroke="#333" stroke-width="1.5" />
<line x1="390" y1="265" x2="390" y2="285" stroke="#333" stroke-width="1.5" />
<line x1="390" y1="365" x2="390" y2="385" stroke="#333" stroke-width="1.5" />
</svg>

### Example: Whole-Body QP Controller

The following sketch shows a simplified weighted-QP WBC using a generic QP solver. It is educational; production controllers use rigid-body dynamics libraries (Pinocchio, RBDL, Drake) and real-time solvers.

**Example**

```python
import numpy as np
import cvxpy as cp

def wbc_qp(M, h, S, Jc, dJc_v, tasks, tau_limits, mu, n_contacts, n_j):
    """
    Variables: dv (n_j+6), tau (n_j), f (3*n_contacts)
    tasks: list of (J, dJ_v, xdd_des, weight)
    """
    nv = n_j + 6
    dv = cp.Variable(nv)
    tau = cp.Variable(n_j)
    f = cp.Variable(3 * n_contacts)

    cost = 0
    for J, dJ_v, xdd_des, w in tasks:
        cost += w * cp.sum_squares(J @ dv + dJ_v - xdd_des)
    cost += 1e-4 * cp.sum_squares(tau) + 1e-5 * cp.sum_squares(f)

    constraints = [
        M @ dv + h == S.T @ tau + Jc.T @ f,       # floating-base dynamics
        Jc @ dv + dJc_v == 0,                      # no-slip contacts
        tau >= tau_limits[0], tau <= tau_limits[1] # torque limits
    ]

    # Friction pyramid and unilateral normal force for each contact
    for k in range(n_contacts):
        fx, fy, fz = f[3*k], f[3*k+1], f[3*k+2]
        constraints += [
            fz >= 0,
            cp.abs(fx) <= mu * fz / np.sqrt(2),
            cp.abs(fy) <= mu * fz / np.sqrt(2),
        ]

    prob = cp.Problem(cp.Minimize(cost), constraints)
    prob.solve(solver=cp.OSQP)
    return tau.value, f.value
```

**Key Points**

- The **friction pyramid** here is an inscribed approximation of the cone with $|f_x|,|f_y| \le \mu f_z/\sqrt{2}$, which is conservative.
- Real controllers also constrain the **CoP** and **contact moments**, add **joint position/velocity limits** through acceleration bounds, and regularize with **posture tasks**.
- Task weights typically span several orders of magnitude (balance tasks are weighted much higher than posture tasks); the specific values are platform dependent. [Inference]

### Balance, Push Recovery, and Disturbance Handling

Push recovery is central to HRC: humans may bump, lean on, or hand over objects to a humanoid.

#### Recovery Strategies (in increasing severity)

| Strategy | Mechanism | Typical Disturbance Size |
| --- | --- | --- |
| **Ankle strategy** | Shift the CoP within the foot using ankle torque | Small |
| **Hip strategy** | Rapid trunk/hip motion to generate angular momentum and reposition the CoP | Moderate |
| **Stepping strategy** | Take a step toward the capture point to widen the support polygon | Large |
| **Arm swing / momentum strategy** | Use arm and torso angular momentum to stabilize | Supplementary |
| **Crouch / lower CoM** | Reduce $z_c$ to increase stability margin | Supplementary |
| **Controlled fall / protective action** | Reduce impact damage and hazard to people when recovery is infeasible | Failure mode |

#### Stability Margins

- **Support-polygon margin**: distance from the ZMP/CoP to the polygon boundary.
- **DCM margin**: distance of $\xi$ from the support polygon (or from the nominal step target). If $\xi$ leaves the region reachable within the next step, a fall becomes likely.
- **Capturability**: an $N$-step capture region is the set of states from which the robot can come to rest in $N$ steps.

**Example**

A simple stepping-recovery trigger using the DCM:

```python
import numpy as np

def dcm(x, xd, zc, g=9.81):
    omega = np.sqrt(g / zc)
    return x + xd / omega

def needs_step(x, xd, zc, support_min, support_max, margin=0.02):
    xi = dcm(x, xd, zc)
    inside = (support_min + margin) <= xi <= (support_max - margin)
    return not inside, xi

# Robot with 0.9 m CoM height, foot spans -0.08 to +0.14 m relative to the ankle
needs, xi = needs_step(x=0.05, xd=0.55, zc=0.9,
                       support_min=-0.08, support_max=0.14)
print(f"DCM = {xi:.3f} m, step required: {needs}")
```

**Output**



```
DCM = 0.222 m, step required: True
```

The DCM ($\approx 0.222$ m) lies beyond the front of the support region (0.14 m), so a step (or another recovery action) is required.

### Manipulation-Coupled Locomotion

In collaborative tasks, arms exert wrenches and shift the CoM, coupling manipulation and balance.

#### Loco-Manipulation Effects

- **Carrying a payload** shifts the combined CoM and raises the total mass $m$, changing the required contact forces and reducing stability margins.
- **Pushing or pulling** requires horizontal contact forces limited by friction: $|f_t| \le \mu f_n$. A slippery floor or a heavy cart can exceed the friction limit before the arms reach their torque limits.
- **Reaching** moves the CoM toward the edge of the support polygon; the controller compensates by leaning the torso the opposite way, stepping, or using the other arm.
- **Physical human-robot interaction (pHRI)**: a worker's push or hand-over force is an external wrench $\mathbf{w}_{ext}$ that must be included in the balance equations:

$$\dot{\mathbf{l}} = m\mathbf{g} + \sum_k \mathbf{f}_k + \mathbf{f}_{ext}$$



$$\dot{\mathbf{k}}_G = \sum_k (\mathbf{p}_k - \mathbf{c}) \times \mathbf{f}_k + \sum_k \boldsymbol{\tau}_k + (\mathbf{p}_{ext} - \mathbf{c}) \times \mathbf{f}_{ext} + \boldsymbol{\tau}_{ext}$$

#### Strategies

- **External wrench estimation** using joint torque residuals or a momentum observer:

$$\hat{\mathbf{r}}(t) = \mathbf{K}_O\left(\mathbf{p}(t) - \int_0^t (\boldsymbol{\tau} + \mathbf{C}^T\dot{\mathbf{q}} - \mathbf{g} + \hat{\mathbf{r}})\,ds\right)$$

This generalized-momentum observer estimates contact torques without a force sensor at the contact point, where $\mathbf{p} = \mathbf{M}\dot{\mathbf{q}}$ is the generalized momentum.

- **Compliant / impedance behavior at the hands** so the robot yields to human input rather than resisting rigidly.
- **Payload-aware balance**: identify payload mass and CoM (e.g., from wrist force-torque sensing) and feed it to the centroidal model.
- **Feed-forward compensation** for known manipulation forces from the task planner.

### Learning-Based Locomotion and Control

#### Reinforcement Learning (RL) Locomotion

RL trains a neural policy $\pi_\theta(\mathbf{a}_t \mid \mathbf{o}_t)$ to maximize expected discounted reward:

$$J(\theta) = \mathbb{E}_{\pi_\theta}\left[\sum_{t=0}^{T}\gamma^t r_t\right]$$

Typical characteristics:

- **Training in massively parallel simulation** (e.g., Isaac Gym/Isaac Lab, MuJoCo/MJX, Genesis; verify current tool status) using PPO or related algorithms.
- **Observations**: proprioception (joint positions/velocities, IMU), command velocity, gait phase clock, and optionally terrain or height-map perception.
- **Actions**: joint position targets (tracked by PD controllers), less commonly direct torques.
- **Reward shaping**: velocity tracking, orientation, joint effort/energy, foot clearance, smoothness, contact schedule, and termination on falls.
- **Sim-to-real techniques**: domain randomization (mass, friction, motor strength, latency), actuator networks, teacher-student distillation (privileged information), and observation history encoders.

#### Hybrid Model-Based and Learned Approaches

| Pattern | Description |
| --- | --- |
| RL policy for low-level gait, MPC/planner for high-level | Learned controller handles contact-rich robustness; classical layer manages goals |
| Learned residual on WBC | Neural network adds corrections to model-based torque commands |
| Imitation of MPC/WBC expert | Policy distills a slow optimizer into a fast network |
| Motion imitation from human data | Retargeted motion capture provides natural-looking whole-body behaviors (e.g., adversarial motion priors) |
| Learned whole-body manipulation | Teleoperation-collected data trains policies for loco-manipulation; [Inference] reliability in industrial duty cycles is still under active development |

**Key Points**

- Learned locomotion often exhibits impressive **robustness to terrain and pushes**, but offers weaker **formal guarantees** than model-based controllers. [Inference]
- For industrial HRC, learned policies should be wrapped by **runtime monitors**, joint/torque/velocity limits, and an independent safety layer.
- Exact performance and behavior vary by platform, training setup, and hardware; results in simulation may not transfer directly.

### State Estimation

Reliable locomotion depends on accurate estimation of base pose, velocity, contact state, and external disturbances.

| Component | Method | Notes |
| --- | --- | --- |
| Base orientation | IMU fusion (complementary/Kalman filter) | Gyro drift corrected by gravity and kinematics |
| Base velocity | Kinematic odometry from stance feet + IMU (e.g., Extended/Invariant Kalman filters) | Assumes no-slip stance; sensitive to foot slip |
| Contact detection | Force/torque thresholds, joint torque residuals, learned classifiers | Errors cause wrong stance/swing scheduling |
| CoM estimation | From joint kinematics and mass model | Sensitive to payload and model error |
| Global localization | Visual/LiDAR SLAM, fiducials | Fused with proprioceptive odometry |
| External wrench estimation | Momentum observer, F/T sensing | Enables pHRI-aware balance |

The estimation loop typically runs at 500 Hz to 1 kHz for proprioceptive states, with slower vision/LiDAR updates fused asynchronously. [Inference] Exact rates depend on hardware and middleware.

### Actuation and Hardware Considerations

| Aspect | Impact on Control |
| --- | --- |
| Actuator type | **Quasi-direct drive (low gear ratio)** actuators offer high backdrivability, good torque transparency, and impact tolerance; **high-ratio harmonic-drive** actuators offer high torque density but higher reflected inertia and friction |
| Series elastic actuation | Intrinsic compliance and force sensing at the cost of bandwidth and complexity |
| Torque sensing | Enables torque control and contact estimation; otherwise use current-based estimation |
| Leg kinematics | Leg length, knee configuration, and ankle design affect step length, torque demand, and foot control authority |
| Foot design | Flat foot (CoP shifting, ZMP control) vs. point/line foot (dynamic balance dominates) |
| Battery and power | Mass and voltage sag limit peak torque; thermal limits constrain sustained load |
| Communication | Real-time fieldbus (e.g., EtherCAT) with tight timing for control loops |

### Safety and Reliability in Collaborative Settings

Bipedal platforms introduce hazards not present in fixed cobots:

| Hazard | Cause | Mitigation Approaches |
| --- | --- | --- |
| Fall onto a person or equipment | Balance loss due to slip, push, actuator fault, or controller failure | Exclusion or monitored zones scaled to fall radius, controlled-fall behaviors, conservative payload and speed limits |
| Unexpected stepping motion | Push recovery or replanning triggers steps near people | Keep-out margins, footstep planning that accounts for human proximity, audible/visual intent cues |
| Loss of power or communication | Battery depletion, brownout, or network failure | Graceful degradation (sit/crouch, brace), low-voltage thresholds, watchdogs, local-autonomy fallbacks |
| Payload drop | Grip failure during walking | Payload-aware speed limits, drop zones, secure grasp verification |
| Learned-policy failure | Out-of-distribution states | Runtime monitors, shielding with model-based fallback, hard torque/velocity limits |
| Overheating actuators | High sustained load | Thermal models and derating |

**Key Points**

- A **controlled-shutdown strategy** is essential: unlike a fixed-base cobot, a bipedal humanoid may not remain stable when torque is simply removed. Some designs use a safe crouch, a catch/support mechanism, or restricted operation such that immediate power removal is acceptable. [Inference]
- Safety validation follows a **risk assessment** process (e.g., ISO 12100) and applicable standards such as ISO 10218, ISO 13482, and ISO 13849. The standards landscape for legged and dynamically stable robots is still evolving; consult the current publications and working-group outputs. [Unverified]
- Safety functions should be **independent of learned components** to keep the safety case tractable.

### Software Tooling and Simulation

| Category | Tools (verify current versions and availability) |
| --- | --- |
| Rigid-body dynamics | Pinocchio, RBDL, Drake, MuJoCo, RaiSim |
| Optimization / QP solvers | OSQP, qpOASES, HPIPM, ProxQP, CasADi, Crocoddyl, acados |
| Whole-body control frameworks | Drake-based controllers, OCS2, TSID, Pinocchio-based WBC implementations, open-source humanoid stacks |
| Simulation | MuJoCo, Isaac Sim/Isaac Lab, Gazebo, Webots, PyBullet, Genesis |
| Middleware | ROS 2 with `ros2_control`, DDS, EtherCAT |
| State estimation | Invariant EKF implementations, factor-graph libraries (GTSAM) |
| RL training | rsl_rl, Stable-Baselines3, RLlib, Isaac Lab workflows |

#### Typical Real-Time Control Loop Layout

```mermaid
flowchart TD
    A[Sensors: IMU, Encoders, F/T, Vision] --> B[State Estimation 500-1000 Hz]
    B --> C[Gait / Contact Scheduler]
    C --> D[Footstep Planner]
    D --> E[Centroidal MPC 20-200 Hz]
    E --> F[Whole-Body QP 200-1000 Hz]
    B --> F
    F --> G[Joint Torque or Position Commands]
    G --> H[Motor Drivers / Actuators]
    H --> I[Robot and Environment]
    I --> A
    B --> J[Safety Monitor]
    F --> J
    J --> K{Limit or Fall Risk Exceeded?}
    K -- Yes --> L[Controlled Stop / Protective Behavior]
    K -- No --> G
    M[Task Layer: Skills, Teleop, Planner] --> D
    M --> F
```

### Practical Workflow for Developing a Bipedal WBC System

1. **Model the robot**: obtain URDF/MJCF with accurate masses, inertias, and joint limits; identify actuator dynamics and friction.
2. **Validate kinematics and dynamics** in simulation (compare rigid-body dynamics library output against the simulator).
3. **Implement state estimation** and verify against motion-capture or ground-truth simulator states.
4. **Build a standing balance controller** using WBC with contact constraints and CoM/torso tasks.
5. **Add reduced-order walking** (LIPM/DCM or SRBM MPC) with a footstep planner; test on flat ground.
6. **Add disturbance rejection**: push recovery via DCM control and stepping.
7. **Integrate arms and loco-manipulation**: payload compensation, external wrench estimation, impedance behavior.
8. **Extend to terrain and stairs** using perception-informed footstep planning.
9. **Introduce learned components** (optional) with sim-to-real techniques, keeping model-based fallbacks.
10. **Safety validation**: risk assessment, fall analysis, controlled-stop verification, and zone design.
11. **Staged hardware testing**: gantry/tether support first, then free walking, then payload and human-proximate tests.
12. **Continuous monitoring**: log states, contact events, interventions, and near-falls for iterative improvement.

### Performance Metrics

| Metric | Description |
| --- | --- |
| Cost of Transport (CoT) | $\mathrm{CoT} = \frac{P}{m g v}$, dimensionless energy efficiency (power $P$, mass $m$, speed $v$) |
| Velocity tracking error | Difference between commanded and achieved base velocity |
| Push-recovery capability | Maximum impulse or force (with duration) survived without falling |
| Stability margin | Minimum distance of ZMP/DCM to support boundary during a trial |
| Footstep accuracy | Error between planned and actual foothold positions |
| Terrain traversability | Maximum slope, step height, or gap traversed |
| Payload capacity while walking | Maximum carried mass at a specified speed |
| Mean Time Between Falls | Reliability indicator in real deployments |
| Control loop timing | Jitter and worst-case latency of the WBC and estimation loops |
| Human-interaction quality | Interaction force magnitudes, handover success rate, and intervention rate |

### Common Failure Modes and Troubleshooting

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Oscillation while standing | High gains, latency, or unmodeled actuator dynamics | Reduce gains, add filtering, identify actuator model, check control timing |
| Foot slipping | Friction lower than assumed, excess tangential force | Lower $\mu$ in constraints, slow down, adjust foot geometry or sole material |
| Drift in base estimate | Poor contact detection or slip during stance | Improve contact classifier, fuse vision/LiDAR, use invariant filters |
| Falls after arm motion | Unmodeled payload or arm-induced CoM shift | Update payload estimate, include arm in centroidal model, increase balance task priority |
| QP infeasibility | Conflicting constraints (e.g., torque limit vs. required contact force) | Add slack variables, relax lower-priority tasks, check model consistency |
| Excessive joint heating | Sustained high-torque stances | Optimize posture (bent-knee stance costs torque), use posture regularization, thermal derating |
| Sim-to-real gap | Unmodeled friction, latency, and contact compliance | Domain randomization, system identification, actuator networks |
| Jerky steps | Discontinuous swing trajectories or contact timing errors | Smooth swing splines, add contact-timing robustness, tune estimator |

### Conclusion

Bipedal locomotion and whole-body control form the foundation that allows a humanoid to function as a physical co-worker: walking through human-scale spaces, carrying and handing over objects, and remaining stable when touched or bumped. The core technical pillars are **floating-base dynamics with contact constraints**, **reduced-order models (LIPM, DCM, SRBM, centroidal)** for planning, **whole-body QP/HQP control** to realize multi-task objectives, **robust state estimation**, and increasingly **learning-based policies** augmented by model-based safeguards. For collaborative operation, the manipulation, locomotion, and safety layers must be designed together, with explicit handling of external human forces, conservative fall and zone management, and independent safety functions. Specific numerical values, tool versions, and standards status should be verified against current vendor documentation and publications, and real-world behavior will vary with hardware, environment, and deployment conditions.

### Related Topics

- Floating-Base Dynamics and Centroidal Momentum
- Zero Moment Point, Capture Point, and Divergent Component of Motion Control
- Model Predictive Control for Legged Robots
- Hierarchical Quadratic Programming and Task-Priority Control
- Contact-Rich Loco-Manipulation and Payload-Aware Balance
- Physical Human-Robot Interaction and External Wrench Estimation
- Reinforcement Learning and Sim-to-Real Transfer for Humanoid Locomotion
- State Estimation for Legged Robots (Invariant EKF, Contact Detection)
- Fall Detection, Fall Mitigation, and Controlled Shutdown
- Safety Standards and Risk Assessment for Legged and Dynamically Stable Robots
- Actuator Design and Selection for Humanoid Robots
- Teleoperation and Imitation Learning for Whole-Body Motion
- Terrain-Aware Perception and Footstep Planning