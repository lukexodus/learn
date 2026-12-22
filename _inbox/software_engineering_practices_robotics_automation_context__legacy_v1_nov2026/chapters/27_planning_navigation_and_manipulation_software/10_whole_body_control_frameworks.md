## Whole Body Control Frameworks


Whole-body control (WBC) is the control layer that turns a set of prioritized motion and force objectives into joint commands for a robot with many degrees of freedom. It does this while respecting rigid-body dynamics, contact constraints, and actuator limits. It is the standard way to coordinate legged robots, humanoids, mobile manipulators, and redundant dual-arm cells. Instead of designing a separate controller per subsystem (base, arm, legs), WBC solves one optimization per control cycle. The objectives are expressed as tasks such as "keep the center of mass here", "move the gripper there", and "hold this posture", and all of them are resolved together.

**Key Points**

- WBC sits between a motion generator (planner, footstep or trajectory generator, whole-body MPC) and joint-level actuator control. It runs at hundreds of Hz to about 1 kHz [Inference: typical, hardware-dependent].
- Most modern frameworks are QP-based inverse-dynamics controllers. Decision variables are typically generalized accelerations, contact forces, and (optionally) joint torques.
- Task conflicts are resolved by prioritization: null-space projection (strict), weighted QP (soft), or hierarchical/lexicographic QP (strict, with inequality support). Each has different robustness and cost trade-offs.
- Physical feasibility enters as constraints: floating-base dynamics, rigid non-slipping contacts, friction cones, torque limits, and joint limits expressed as acceleration bounds.
- Torque-controlled robots use the computed torques directly. Position-controlled robots integrate the accelerations into references (or use velocity-level differential IK).
- Production quality depends on engineering as much as on theory: a ROS-free tested core, allocation-free real-time code, solver warm-starting, infeasibility fallbacks, smooth task and contact transitions, and logged diagnostics.
- State estimation errors (base pose, base velocity, contact state) and model errors (inertia, friction, actuator dynamics) are frequent causes of real-robot failures [Inference]. Treat them as first-class integration concerns.

---

### Problem Statement and Scope

A floating-base robot (humanoid, quadruped, legged manipulator) has $n_v = 6 + n_a$ degrees of freedom. Only the $n_a$ joint degrees of freedom are actuated. The six base degrees of freedom move only through contact forces. A fixed-base arm is the special case with $n_c$ contacts absent and no base rows.

The WBC problem each cycle is:

1. Given the measured state $(q, v)$, the active contact set, and task references $\ddot x^{ref}$ (from a planner or MPC),
2. find generalized accelerations $\dot v$, contact forces $f$, and joint torques $\tau$,
3. such that the tasks are tracked as well as possible and all physical and actuation constraints hold.

| Platform | Typical WBC role |
| --- | --- |
| Humanoid | Balance, step tracking, hand tasks, contact transitions |
| Quadruped (with or without arm) | Base stabilization, swing-leg tracking, arm tasks under stance forces |
| Wheeled mobile manipulator | Redundancy resolution between base and arm, collision avoidance, nonholonomic base constraints |
| Dual-arm industrial cell | Redundancy resolution, joint-limit and self-collision avoidance, compliance tasks |
| Exoskeleton / assistive systems | Compliance and interaction-force tasks around a human [Inference: less common use of the same formalism] |

---

### Mathematical Foundations

#### Floating-Base Dynamics

With configuration $q\in\mathbb{R}^{n_q}$ (the base orientation is a unit quaternion, so $n_q \ne n_v$ in general) and velocity $v\in\mathbb{R}^{n_v}$:

$$M(q)\,\dot v + h(q,v) = S^{T}\tau + \sum_{i=1}^{n_c} J_{c,i}(q)^{T} f_i, \qquad S=\begin{bmatrix}0_{n_a\times 6} & I_{n_a}\end{bmatrix}$$

Here $M$ is the joint-space inertia matrix, $h$ collects Coriolis, centrifugal, and gravity terms, $J_{c,i}$ is the contact Jacobian, and $f_i$ is the contact force. Splitting rows into base (first 6) and actuated parts:

$$M_b\,\dot v + h_b = J_{c,b}^{T} f \qquad \text{(no actuation in the base rows)}$$



$$\tau = M_a\,\dot v + h_a - J_{c,a}^{T} f$$

The first equation is an equality constraint on $(\dot v, f)$. The second defines $\tau$ as an affine function of the decision variables, so torque limits become linear inequalities without making $\tau$ a decision variable. This elimination is the formulation used in the code below.

#### Contact Model and Friction Cones

For a rigid, non-slipping point contact, the contact point acceleration is zero:

$$J_c\,\dot v + \dot J_c\, v = 0$$

Unilateral contact and Coulomb friction require

$$f_n \ge 0, \qquad \lVert f_t\rVert \le \mu f_n$$

The second-order cone is usually replaced by a linear pyramid so the problem stays a QP. An inner approximation, which is conservative, uses $\mu_p = \mu/\sqrt{2}$:

$$|f_x| \le \mu_p f_n, \qquad |f_y| \le \mu_p f_n, \qquad f_n \ge f_{min}$$

For flat-foot (surface) contacts, 6D wrench cones additionally bound the center of pressure inside the support polygon: $|\tau_x| \le \tfrac{w}{2} f_z$ and $|\tau_y| \le \tfrac{\ell}{2} f_z$ for a rectangular foot of width $w$ and length $\ell$, with a yaw-torque bound that depends on friction and foot geometry.

#### Task-Space Kinematics and Dynamics

A task output $x_k(q)$ with Jacobian $J_k$ satisfies

$$\ddot x_k = J_k\,\dot v + \dot J_k\, v$$

A tracking law gives the desired task acceleration

$$\ddot x_k^{*} = \ddot x_k^{ref} + K_p\, e_k + K_d\,(\dot x_k^{ref} - J_k v), \qquad K_d = 2\sqrt{K_p}\ \text{(critical damping)}$$

For orientation tasks, $e_k$ is a rotation-vector error, for example $e = \log_3(R_{des} R^{T})$ expressed in the world frame.

#### Operational Space Control (Single Task)

Without contacts, the task-space inertia (operational-space inertia) is

$$\Lambda = (J M^{-1} J^{T})^{-1}$$

Choosing the task force

$$F = \Lambda\big(\ddot x^{*} - \dot J v + J M^{-1} h\big)$$

and applying $\tau = J^{T}F + N^{T}\tau_0$ yields exactly $\ddot x = \ddot x^{*}$. The dynamically consistent null-space projector is $N^{T} = I - J^{T}\bar J^{T}$ with $\bar J = M^{-1}J^{T}\Lambda$, so secondary torques $\tau_0$ do not disturb the primary task. With contacts, support-consistent variants use the constrained dynamics. The QP formulations below handle contacts directly.

#### Centroidal Dynamics

Around the center of mass $c$ with point contacts at $p_i$:

$$\dot h_G = \begin{bmatrix} m\ddot c \\ \dot l_G \end{bmatrix} = \begin{bmatrix} \sum_i f_i + m g \\ \sum_i (p_i - c)\times f_i \end{bmatrix}$$

The centroidal momentum is linear in the generalized velocity:

$$h_G = A_G(q)\,v, \qquad \dot h_G = A_G\,\dot v + \dot A_G\, v$$

The six base rows of the equations of motion are equivalent to this momentum balance. A "momentum task" can therefore be added to the QP: $A_G\dot v + \dot A_G v = \dot h_G^{*}$. This couples the desired momentum rate to the achievable contact forces and is the basis of momentum-based controllers.

---

### Prioritization Strategies

| Strategy | Priority type | Inequalities | Strengths | Weaknesses |
| --- | --- | --- | --- | --- |
| Null-space projection (operational space, projected IK) | Strict | Not natively | Closed form, cheap, interpretable | Algorithmic singularities, awkward limits and unilateral contacts |
| Weighted QP (soft priorities) | Soft (weights) | Yes | One QP, mature solvers, easy to extend | Weight tuning, no strict guarantees, ill-conditioning at extreme weight ratios |
| Hierarchical / lexicographic QP | Strict | Yes | Strict priorities with constraints | Several QPs per cycle or specialized solver, redundant constraints |
| Momentum-based (centroidal) QP | Soft or strict | Yes | Natural for balance, matches MPC outputs | Needs a good centroidal reference |
| Whole-body MPC plus WBC tracker | Layered | Yes | Anticipates contact changes and constraints | Heavy integration, model-consistency concerns |
| Learned (RL) whole-body policies | Implicit | Via training and clipping | Robust on rough terrain in practice | Limited interpretability and guarantees [Inference], needs sim-to-real work |

#### Weighted QP

With decision vector $x = [\dot v;\ f]$:

$$\min_{\dot v,\, f}\ \sum_k w_k \lVert J_k\dot v + \dot J_k v - \ddot x_k^{*}\rVert^2 + \epsilon_v\lVert \dot v\rVert^2 + \epsilon_f\lVert f\rVert^2$$

subject to:

- base rows of the dynamics, $M_b\dot v + h_b = J_{c,b}^{T} f$
- contact acceleration constraints, $J_c\dot v + \dot J_c v = 0$
- friction pyramids and $f_n \ge f_{min}$
- torque bounds, $|\tau(\dot v, f)| \le \tau_{max}$
- joint acceleration bounds derived from position and velocity limits

The regularizers $\epsilon_v, \epsilon_f$ make the Hessian positive definite and select a unique solution among redundant ones. Weights set the soft priority order, commonly several orders of magnitude apart, for example balance greater than end-effector greater than posture [Inference: tuning heuristic].

#### Hierarchical (Lexicographic) QP

Level $k$ minimizes its own slack after fixing the optimal slack of every higher level:

$$\min_{x,\,w_k}\ \lVert w_k\rVert^2 \quad \text{s.t.}\quad A_k x - b_k = w_k,\ \ A_j x - b_j = w_j^{*}\ (j<k),\ \ C x = d,\ \ G x \le h$$

Solving levels in sequence is simple to implement. Dedicated hierarchical solvers reuse factorizations across levels. Equality tasks held from earlier levels can become redundant or rank-deficient, which is a common numerical issue.

#### Null-Space Projection at the Velocity Level

For velocity-controlled robots, the prioritized differential solution is

$$v_k = v_{k-1} + (J_k N_{k-1})^{\dagger}\big(\dot x_k^{*} - J_k v_{k-1}\big), \qquad N_k = N_{k-1}\big(I - (J_k N_{k-1})^{\dagger}(J_k N_{k-1})\big)$$

with $N_0 = I$. When a lower-priority task is in conflict with a higher one near a singularity, the pseudo-inverse can produce large velocities (algorithmic singularity). Damped least-squares trades exact priority for bounded motion.

#### Whole-Body MPC with a WBC Tracker

A common stack plans on reduced or full models and tracks with WBC:

1. MPC on centroidal dynamics (optionally with full kinematics) over a horizon of roughly one to two seconds produces base trajectories, contact forces, and joint references [Inference: typical horizons].
2. WBC tracks those references at a higher rate, adding exact whole-body dynamics, friction, and torque limits.
3. The MPC contact-force plan can enter the WBC as a soft reference: $w_f \lVert f - f^{ref}\rVert^2$.

Representative published systems include the Atlas controllers of Kuindersma et al., MIT Cheetah 3 (MPC with whole-body impulse control), ETH's hierarchical optimization for quadrupeds, and the momentum-based hierarchical inverse dynamics of Herzog et al. Verify the exact formulations in the papers before reproducing them.

---

### Framework Landscape

Versions, maintenance status, licenses, and APIs change. Verify them before adoption [Unverified for any specific release].

| Framework | Language | Role | Notes |
| --- | --- | --- | --- |
| Pinocchio | C++ / Python | Rigid-body dynamics, Jacobians, centroidal quantities, analytic derivatives | Foundation for many controllers and optimal-control tools |
| TSID | C++ / Python | Task-space inverse dynamics (weighted QP) on Pinocchio | Tasks, contacts with friction cones, pluggable QP solvers |
| OpenSoT | C++ | Stack-of-tasks with hierarchical QP and constraints | ROS-oriented; check maintenance |
| mc_rtc | C++ / Python | QP-based multi-contact controller framework with finite-state machines | Robot- and simulator-agnostic interfaces |
| Drake | C++ / Python | Multibody dynamics plus `MathematicalProgram` for custom QPs | Build your own WBC; check which controller helpers the current release provides |
| OCS2 | C++ | Optimal control and MPC toolbox used for legged robots | Often paired with a separate WBC layer in legged projects |
| Crocoddyl | C++ / Python | DDP/FDDP-style optimal control on Pinocchio | Whole-body trajectory optimization and MPC |
| IHMC open-source stack | Java | Momentum-based whole-body controller for humanoids | Large codebase; useful as reference architecture |
| pink / mink | Python | QP-based differential IK on Pinocchio / MuJoCo | Velocity-level WBC for position-controlled systems |
| ros2_control | C++ | Real-time controller manager, hardware abstraction | Hosts the WBC as a controller plugin |
| Isaac Lab / MuJoCo-based RL stacks | Python | Training learned whole-body policies | Often combined with a classical safety layer [Inference] |
| Legacy: ControlIt! | C++ | Whole-body operational-space control on ROS 1 | Historical reference |

#### QP Solvers

| Solver | Method | Practical notes |
| --- | --- | --- |
| qpOASES | Dense active-set | Strong warm-start (hotstart) behavior for small dense problems |
| eiquadprog | Dense dual active-set (Goldfarb-Idnani) | Requires a positive-definite Hessian |
| ProxQP (ProxSuite) | Proximal augmented Lagrangian | Handles rank-deficient equalities reasonably; warm-start capable |
| OSQP | ADMM, first-order | Sparse; moderate accuracy; good for larger problems |
| HPIPM | Interior point, structure-exploiting | Suited to MPC-structured problems |

Benchmark on your own problem sizes and hardware. Relative speed depends on problem size, conditioning, and warm-start quality.

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 550" width="900" height="550" role="img" aria-label="Whole-Body Control Stack (svg_diagram)">
<title>Whole-Body Control Stack (svg_diagram)</title>
<rect x="0" y="0" width="900" height="550" fill="#ffffff" />
<text x="450" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#212121">Whole-Body Control Stack (svg_diagram)</text>
<rect x="40" y="55" width="540" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="310" y="83" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0d47a1">Task and Behavior Layer</text>
<text x="310" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">behavior tree, state machine, operator goals, contact schedule</text>
<rect x="40" y="150" width="540" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="310" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1b5e20">Motion Generation</text>
<text x="310" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">whole-body MPC, centroidal planner, footstep and end-effector trajectories (tens of Hz)</text>
<rect x="40" y="245" width="540" height="90" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="2.5" />
<text x="310" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#e65100">Whole-Body Controller (QP / HQP)</text>
<text x="310" y="297" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">task stack + dynamics + contact + limit constraints</text>
<text x="310" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">outputs: joint accelerations, contact forces, torques (hundreds of Hz to ~1 kHz)</text>
<rect x="40" y="360" width="540" height="70" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="1.5" />
<text x="310" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#4a148c">Joint-Level Control and Drivers</text>
<text x="310" y="410" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">torque / impedance / position loops, saturation, watchdog (kHz range)</text>
<rect x="40" y="455" width="540" height="70" rx="8" fill="#eceff1" stroke="#455a64" stroke-width="1.5" />
<text x="310" y="483" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#263238">Robot Hardware or Simulator</text>
<text x="310" y="505" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">motors, encoders, IMU, force/torque or contact sensors</text>
<rect x="650" y="150" width="210" height="185" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="1.5" />
<text x="755" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#880e4f">State Estimation</text>
<text x="755" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">base pose and velocity</text>
<text x="755" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">(IMU + kinematics fusion)</text>
<text x="755" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">contact detection</text>
<text x="755" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">payload / load estimation</text>
<text x="755" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">joint state filtering</text>
<line x1="310" y1="125" x2="310" y2="150" stroke="#37474f" stroke-width="2" marker-end="url(#wbcArr)" />
<line x1="310" y1="220" x2="310" y2="245" stroke="#37474f" stroke-width="2" marker-end="url(#wbcArr)" />
<line x1="310" y1="335" x2="310" y2="360" stroke="#37474f" stroke-width="2" marker-end="url(#wbcArr)" />
<line x1="310" y1="430" x2="310" y2="455" stroke="#37474f" stroke-width="2" marker-end="url(#wbcArr)" />
<path d="M580,490 L755,490 L755,335" fill="none" stroke="#c62828" stroke-width="2" stroke-dasharray="7,5" marker-end="url(#wbcArr)" />
<line x1="650" y1="290" x2="580" y2="290" stroke="#c62828" stroke-width="2" stroke-dasharray="7,5" marker-end="url(#wbcArr)" />
<line x1="650" y1="185" x2="580" y2="185" stroke="#c62828" stroke-width="2" stroke-dasharray="7,5" marker-end="url(#wbcArr)" />
<text x="670" y="510" font-family="Arial, sans-serif" font-size="12" fill="#c62828">sensor feedback</text>
</svg>

#### Control Cycle

```mermaid
flowchart TD
    A["Read state (q, v) and contact flags"] --> B["Update dynamics and kinematics terms"]
    B --> C["Evaluate active tasks and references"]
    C --> D["Assemble QP: costs and constraints"]
    D --> E{"Solver status"}
    E -->|Optimal| F["Extract dv, f, tau"]
    E -->|Infeasible or timeout| G["Fallback: relax tasks or hold last valid command"]
    F --> H["Saturate and write joint commands"]
    G --> H
    H --> I["Publish diagnostics"]
    I --> A
```

#### Framework Selection Logic

```mermaid
flowchart TD
    A{"Actuator interface"} -->|"Torque or impedance"| B["Inverse-dynamics WBC"]
    A -->|"Position or velocity only"| C["Differential IK QP plus optional admittance"]
    B --> D{"Unilateral contacts present"}
    D -->|Yes| E["Add contact accelerations, friction cones, base dynamics rows"]
    D -->|No| F["Fixed-base operational space or inverse dynamics"]
    E --> G{"Hard priorities required"}
    G -->|Yes| H["Lexicographic HQP"]
    G -->|No| I["Weighted QP"]
    H --> J{"Anticipation of contact changes needed"}
    I --> J
    J -->|Yes| K["Add whole-body MPC or centroidal planner above WBC"]
    J -->|No| L["Reference-tracking WBC only"]
```

---

### Implementation: Weighted-QP Whole-Body Controller

The following Python sketch uses Pinocchio for dynamics and `qpsolvers` for the QP. It is written for clarity. Each task recomputes the kinematics it needs, which is redundant. Hoist shared kinematics out of the tasks and use preallocated C++ code for real-time deployment. Verify function names and signatures against your installed Pinocchio and `qpsolvers` versions [version-dependent]. It assumes 1-DoF actuated joints so that `q[7:]` and `v[6:]` align.

#### Tasks

```python
import numpy as np
import pinocchio as pin
from qpsolvers import solve_qp

LWA = pin.ReferenceFrame.LOCAL_WORLD_ALIGNED


class FrameTask:
    """6D frame tracking with a PD acceleration law: a* = a_ref + Kp e + Kd (v_ref - v)."""
    def __init__(self, model, frame, weight, kp, mask=None):
        self.fid = model.getFrameId(frame)
        self.weight, self.kp = weight, kp
        self.kd = 2.0 * np.sqrt(kp)
        self.mask = np.ones(6) if mask is None else np.asarray(mask, float)
        self.target = pin.SE3.Identity()
        self.v_ref, self.a_ref = np.zeros(6), np.zeros(6)

    def linearize(self, model, data, q, v):
        pin.computeJointJacobiansTimeVariation(model, data, q, v)
        pin.updateFramePlacements(model, data)
        T = data.oMf[self.fid]
        J = pin.getFrameJacobian(model, data, self.fid, LWA)
        dJv = pin.getFrameJacobianTimeVariation(model, data, self.fid, LWA) @ v
        e = np.concatenate([self.target.translation - T.translation,
                            pin.log3(self.target.rotation @ T.rotation.T)])
        a_star = self.a_ref + self.kp * e + self.kd * (self.v_ref - J @ v)
        return self.mask[:, None] * J, self.mask * (a_star - dJv)


class ComTask:
    """Center-of-mass tracking (3D)."""
    def __init__(self, weight, kp, mask=(1, 1, 1)):
        self.weight, self.kp = weight, kp
        self.kd = 2.0 * np.sqrt(kp)
        self.mask = np.asarray(mask, float)
        self.target = np.zeros(3)
        self.v_ref, self.a_ref = np.zeros(3), np.zeros(3)

    def linearize(self, model, data, q, v):
        J = pin.jacobianCenterOfMass(model, data, q).copy()
        pin.centerOfMass(model, data, q, v, np.zeros(model.nv))   # acom = dJ_com * v
        com, vcom, dJv = data.com[0].copy(), data.vcom[0].copy(), data.acom[0].copy()
        a_star = self.a_ref + self.kp * (self.target - com) + self.kd * (self.v_ref - vcom)
        return self.mask[:, None] * J, self.mask * (a_star - dJv)


class PostureTask:
    """Low-weight joint-space regularizer that resolves redundancy."""
    def __init__(self, q_ref_joints, weight, kp):
        self.q_ref, self.weight, self.kp = np.asarray(q_ref_joints, float), weight, kp
        self.kd = 2.0 * np.sqrt(kp)

    def linearize(self, model, data, q, v):
        na = model.nv - 6
        J = np.hstack([np.zeros((na, 6)), np.eye(na)])
        return J, self.kp * (self.q_ref - q[7:]) - self.kd * v[6:]
```

#### QP Assembly and Solve

```python
class WholeBodyQP:
    """Decision vector x = [dv (nv); f (3*nc)]. tau is recovered from the actuated dynamics rows."""
    def __init__(self, model, tasks, contact_frames, mu=0.5, f_min=0.0, tau_max=None,
                 a_max=None, v_max=None, dt=0.002, reg_acc=1e-6, reg_force=1e-4, solver="proxqp"):
        self.m, self.d, self.tasks = model, model.createData(), tasks
        self.cf = [model.getFrameId(f) for f in contact_frames]
        self.mu_p = mu / np.sqrt(2.0)                 # inner pyramid approximation
        self.f_min, self.dt, self.solver = f_min, dt, solver
        self.reg_acc, self.reg_force = reg_acc, reg_force
        na = model.nv - 6
        self.tau_max = np.asarray(model.effortLimit[6:] if tau_max is None else tau_max, float)
        self.a_max = np.full(na, 200.0) if a_max is None else np.asarray(a_max, float)   # rad/s^2, illustrative
        self.v_max = np.asarray(model.velocityLimit[6:] if v_max is None else v_max, float)
        self._x_prev = None

    def _acc_bounds(self, q, v):
        qj, vj, dt = q[7:], v[6:], self.dt
        lo_q, hi_q = self.m.lowerPositionLimit[7:], self.m.upperPositionLimit[7:]
        hi = np.minimum.reduce([self.a_max, (self.v_max - vj) / dt, 2.0 * (hi_q - qj - vj * dt) / dt**2])
        lo = np.maximum.reduce([-self.a_max, (-self.v_max - vj) / dt, 2.0 * (lo_q - qj - vj * dt) / dt**2])
        return np.minimum(lo, hi), hi                 # keep the box non-empty near a limit

    def solve(self, q, v, active):
        m, d, nv = self.m, self.d, self.m.nv
        nc, nf = len(active), 3 * len(active)
        nx = nv + nf

        # ---- cost: weighted task residuals + regularization ----
        P, g = np.zeros((nx, nx)), np.zeros(nx)
        for t in self.tasks:
            J, b = t.linearize(m, d, q, v)
            A = np.hstack([J, np.zeros((J.shape[0], nf))])
            P += 2.0 * t.weight * A.T @ A
            g -= 2.0 * t.weight * A.T @ b
        P[:nv, :nv] += 2.0 * self.reg_acc * np.eye(nv)
        P[nv:, nv:] += 2.0 * self.reg_force * np.eye(nf)

        # ---- dynamics terms ----
        pin.crba(m, d, q)
        M = np.triu(d.M) + np.triu(d.M, 1).T          # crba fills the upper triangle only
        h = pin.nonLinearEffects(m, d, q, v).copy()
        pin.computeJointJacobiansTimeVariation(m, d, q, v)
        pin.updateFramePlacements(m, d)
        Jc, dJcv = np.zeros((nf, nv)), np.zeros(nf)
        for k, i in enumerate(active):
            Jc[3*k:3*k+3] = pin.getFrameJacobian(m, d, self.cf[i], LWA)[:3]
            dJcv[3*k:3*k+3] = (pin.getFrameJacobianTimeVariation(m, d, self.cf[i], LWA) @ v)[:3]

        # ---- equalities: unactuated base rows, rigid contacts ----
        Aeq = [np.hstack([M[:6], -Jc.T[:6]])]
        beq = [-h[:6]]
        if nc:
            Aeq.append(np.hstack([Jc, np.zeros((nf, nf))]))
            beq.append(-dJcv)
        Aeq, beq = np.vstack(Aeq), np.concatenate(beq)

        # ---- inequalities: torque limits (tau = Ma dv + ha - Jca^T f) and friction pyramids ----
        SM, SJT, Sh = M[6:], Jc.T[6:], h[6:]
        G = [np.hstack([SM, -SJT]), np.hstack([-SM, SJT])]
        hh = [self.tau_max - Sh, self.tau_max + Sh]
        mu = self.mu_p
        Fc = np.array([[1, 0, -mu], [-1, 0, -mu], [0, 1, -mu], [0, -1, -mu], [0, 0, -1]], float)
        for k in range(nc):
            blk = np.zeros((5, nx))
            blk[:, nv + 3*k: nv + 3*k + 3] = Fc
            G.append(blk)
            hh.append(np.array([0, 0, 0, 0, -self.f_min], float))

        # ---- bounds: joint acceleration limits on actuated DoFs ----
        lb, ub = np.full(nx, -np.inf), np.full(nx, np.inf)
        lb[6:nv], ub[6:nv] = self._acc_bounds(q, v)

        x0 = self._x_prev if (self._x_prev is not None and len(self._x_prev) == nx) else None
        sol = solve_qp(P, g, np.vstack(G), np.concatenate(hh), Aeq, beq,
                       lb=lb, ub=ub, solver=self.solver, initvals=x0)
        if sol is None:
            return None                                # caller applies the fallback policy
        self._x_prev = sol
        dv, f = sol[:nv], sol[nv:]
        tau = SM @ dv + Sh - SJT @ f
        return {"dv": dv, "f": f, "tau": tau}


def integrate_command(q, v, dv, dt):
    """For position-controlled actuators: turn accelerations into joint references."""
    v_j = v[6:] + dv[6:] * dt
    q_j = q[7:] + v[6:] * dt + 0.5 * dv[6:] * dt**2
    return q_j, v_j
```

Notes on this formulation:

- `solve_qp` solver names (`"proxqp"`, `"osqp"`, `"quadprog"`, and others) depend on which backends are installed. Positive-definite-only solvers such as `quadprog` work here because the regularizers make $P$ positive definite.
- The simple acceleration bounds can become infeasible near a joint limit at high approach speed because the joint cannot brake in time. Viability-based bounds avoid this. At minimum, clamp the box (as done above) and limit approach velocities.
- Swing legs and other non-contact end-effectors are controlled by adding a `FrameTask` and removing the foot from the `active` list. Contact-force bounds should ramp during transitions (see the scheduling section).

---

### Implementation: Lexicographic Solver

Sequential QPs with slack variables give strict priorities for equality tasks. Each level holds the earlier levels' optimal residuals as equalities.

```python
import numpy as np
from qpsolvers import solve_qp

def lexicographic_solve(levels, nx, G=None, h=None, A=None, b=None, solver="proxqp", eps=1e-8):
    """levels: list of (A_k, b_k) equality tasks in decreasing priority. Returns x or raises."""
    A_fix = [] if A is None else [A]
    b_fix = [] if b is None else [b]
    x = None
    for Ak, bk in levels:
        m = Ak.shape[0]
        n = nx + m                                    # variables: [x; slack w_k]
        P = np.zeros((n, n))
        P[:nx, :nx] = eps * np.eye(nx)                # tiny regularization picks a unique x at the last level
        P[nx:, nx:] = np.eye(m)
        q = np.zeros(n)
        rows = [np.hstack([Ak, -np.eye(m)])]          # A_k x - w_k = b_k
        rhs = [bk]
        for Af, bf in zip(A_fix, b_fix):              # fixed constraints and optimal earlier levels
            rows.append(np.hstack([Af, np.zeros((Af.shape[0], m))]))
            rhs.append(bf)
        Gk = None if G is None else np.hstack([G, np.zeros((G.shape[0], m))])
        sol = solve_qp(P, q, Gk, h, np.vstack(rows), np.concatenate(rhs), solver=solver)
        if sol is None:
            raise RuntimeError("lexicographic level infeasible")
        x, w = sol[:nx], sol[nx:]
        A_fix.append(Ak)
        b_fix.append(bk + w)                          # freeze this level at its optimal residual
    return x
```

Here the dynamics and contact equalities go in `A, b`, and friction and torque limits go in `G, h`. Practical issues are as follows:

- Stacked equalities from different levels may be linearly dependent, which can make the KKT system rank-deficient. Add small regularization or use a solver tolerant of redundancy.
- Cost grows with the number of levels because each level is a separate QP per cycle. Many deployed systems use two or three levels and put the rest in a weighted level.

---

### Implementation: Prioritized Velocity-Level Control

For position- or velocity-controlled robots (common in industrial arms and many mobile manipulators), a velocity-level solution avoids dynamics entirely.

```python
import numpy as np

def prioritized_velocity(tasks, nv, damping=1e-3):
    """tasks: list of (J_k, xdot_star_k) in decreasing priority. Returns generalized velocity."""
    v_cmd, N = np.zeros(nv), np.eye(nv)
    for J, xd in tasks:
        Jh = J @ N
        Jh_pinv = Jh.T @ np.linalg.inv(Jh @ Jh.T + damping**2 * np.eye(J.shape[0]))   # damped pseudo-inverse
        v_cmd = v_cmd + Jh_pinv @ (xd - J @ v_cmd)
        N = N @ (np.eye(nv) - Jh_pinv @ Jh)
    return v_cmd
```

Damping makes the priority approximate near singularities. A QP-based differential IK (joint velocity bounds, collision constraints, soft tasks) is usually preferred when limits matter, because projection methods cannot enforce inequalities.

---

### Constraints

#### Joint Limits as Acceleration Bounds

Position and velocity limits are converted into per-cycle acceleration bounds. With cycle time $\Delta t$:

$$\ddot q^{max} = \min\!\Big(a_{max},\ \tfrac{v_{max}-\dot q}{\Delta t},\ \tfrac{2\,(q_{max}-q-\dot q\,\Delta t)}{\Delta t^{2}}\Big)$$

and symmetrically for the lower bound. These are the bounds implemented in `_acc_bounds`.

#### Self- and Environment Collision Avoidance

For a pair with signed distance $d$ and distance Jacobian $J_d = n^{T}(J_{p_2} - J_{p_1})$ ($n$ is the contact normal and $J_{p_i}$ are the closest-point Jacobians):

- **Velocity level (velocity damper):** for $d < d_i$, require $J_d v \ge -\xi\,\frac{d-d_s}{d_i-d_s}$, where $d_s$ is the safety distance, $d_i$ the influence distance, and $\xi$ a gain.
- **Acceleration level (second-order barrier form):** $J_d\,\dot v \ge -\dot J_d\, v - \alpha_1\,\dot d - \alpha_0\,(d - d_s)$. Choose $\alpha_0,\alpha_1$ so the associated polynomial has real negative roots.

Distances come from a collision library (for example, the FCL family used by Pinocchio and MoveIt). Only the closest few pairs should enter the QP each cycle to bound problem size.

#### Contact Switching

Contacts changing state abruptly produce force discontinuities and torque spikes. Common mitigations are:

- ramp the contact-force limit $f_{max}$ and the swing-task weight over tens of milliseconds [Inference: typical tuning range],
- delay constraint removal until the measured contact force falls below a threshold,
- use a state machine that owns the contact set and task weights.

```mermaid
stateDiagram-v2
    [*] --> Stance
    Stance --> Unloading: step requested
    Unloading --> Swing: contact force below threshold
    Swing --> Touchdown: foot reaches target height
    Touchdown --> Loading: contact detected
    Loading --> Stance: force ramp complete
    Swing --> Recovery: early or missed contact
    Recovery --> Loading: contact detected
    Recovery --> Stance: abort step
```

```python
def ramp(t, t0, duration):
    """Smooth 0 -> 1 transition for weight and force-limit blending (smoothstep)."""
    s = np.clip((t - t0) / duration, 0.0, 1.0)
    return s * s * (3.0 - 2.0 * s)
```

---

### Actuation Interfaces and ros2_control Integration

| Actuator type | WBC output used | Notes |
| --- | --- | --- |
| Torque-controlled (direct drive, quasi-direct drive, series-elastic) | $\tau$ | Add friction compensation and torque-loop bandwidth checks |
| Impedance interface | $q_{des}, v_{des}, \tau_{ff}$ with gains | Feedforward torque plus PD is a common pattern [Inference] |
| High-gear position-controlled | $q_{des}, v_{des}$ from integrated $\dot v$ | Contact force control is indirect; consider admittance on force tasks |
| Velocity-controlled mobile bases | Base velocity commands | Add nonholonomic constraints (for a differential drive: lateral velocity equals zero) |

A thin ROS 2 controller hosts the ROS-free core.

```cpp
// wbc_ros2_control/src/whole_body_controller.cpp  (skeleton; APIs vary by ros2_control distribution)
#include <controller_interface/controller_interface.hpp>
#include <pluginlib/class_list_macros.hpp>

namespace wbc_ros2_control {

class WholeBodyController : public controller_interface::ControllerInterface {
public:
  controller_interface::CallbackReturn on_init() override;
  controller_interface::InterfaceConfiguration command_interface_configuration() const override;
  controller_interface::InterfaceConfiguration state_interface_configuration() const override;
  controller_interface::CallbackReturn on_configure(const rclcpp_lifecycle::State&) override;
  controller_interface::CallbackReturn on_activate(const rclcpp_lifecycle::State&) override;
  controller_interface::CallbackReturn on_deactivate(const rclcpp_lifecycle::State&) override;
  controller_interface::return_type update(const rclcpp::Time& time,
                                           const rclcpp::Duration& period) override;
private:
  std::vector<std::string> joint_names_;
  // Preallocated: model, data, QP workspace, state vectors, last solution (warm start)
  // Realtime buffers written by non-RT subscribers: task references, contact flags, base-state estimate
};

controller_interface::InterfaceConfiguration
WholeBodyController::command_interface_configuration() const {
  controller_interface::InterfaceConfiguration cfg;
  cfg.type = controller_interface::interface_configuration_type::INDIVIDUAL;
  for (const auto& j : joint_names_) cfg.names.push_back(j + "/effort");
  return cfg;
}

controller_interface::InterfaceConfiguration
WholeBodyController::state_interface_configuration() const {
  controller_interface::InterfaceConfiguration cfg;
  cfg.type = controller_interface::interface_configuration_type::INDIVIDUAL;
  for (const auto& j : joint_names_) {
    cfg.names.push_back(j + "/position");
    cfg.names.push_back(j + "/velocity");
  }
  return cfg;
}

controller_interface::return_type
WholeBodyController::update(const rclcpp::Time&, const rclcpp::Duration& period) {
  // 1. Copy joint state from state_interfaces_ into preallocated q_, v_ (actuated part).
  // 2. Read the latest base-state estimate and contact flags from realtime buffers.
  // 3. Read task references from realtime buffers; apply weight ramps.
  // 4. Solve the QP with the preallocated workspace, warm-started from the previous solution.
  // 5. On success: saturate tau and write to command_interfaces_.
  //    On failure: apply the fallback (hold last valid torques for N cycles, then damping mode).
  // 6. Push solve time, status, and residuals to a lock-free diagnostics queue.
  return controller_interface::return_type::OK;
}

}  // namespace wbc_ros2_control

PLUGINLIB_EXPORT_CLASS(wbc_ros2_control::WholeBodyController,
                       controller_interface::ControllerInterface)
```

#### Project Layout and Interfaces



```
wbc_ws/src/
  wbc_core/          # ROS-free: model wrappers, tasks, constraints, QP assembly, solver adapters
  wbc_tasks/         # task library and YAML loaders
  wbc_ros2_control/  # controller plugin (thin wrapper)
  wbc_interfaces/    # messages: TaskReference, ContactState, WbcDiagnostics
  wbc_sim/           # MuJoCo / Gazebo / Isaac harness and scenarios
  wbc_tests/         # unit, property, and regression tests
```



```
# wbc_interfaces/msg/TaskReference.msg
std_msgs/Header header
string task_name
geometry_msgs/Pose pose
geometry_msgs/Twist twist
geometry_msgs/Accel accel
float32 weight_scale        # runtime blend factor in [0, 1]

# wbc_interfaces/msg/ContactState.msg
std_msgs/Header header
string[] frames
bool[] in_contact
float32[] normal_force_est  # optional estimate or measurement

# wbc_interfaces/msg/WbcDiagnostics.msg
std_msgs/Header header
uint8 status                # 0 ok, 1 relaxed, 2 fallback
uint32 solve_time_us
uint32 n_active_contacts
float32 dynamics_residual
float32 max_torque_ratio    # max |tau| / tau_limit
string[] saturated_joints
```

Illustrative controller configuration (values are placeholders, not tuned):

```yaml
wbc:
  rate_hz: 500
  solver: proxqp
  regularization: {acc: 1.0e-6, force: 1.0e-4}
  friction: {mu: 0.5, f_min: 0.0}
  contacts: [FL_foot, FR_foot, RL_foot, RR_foot]
  tasks:
    - {name: com,          type: com,   weight: 1000.0, kp: 100.0}
    - {name: base_orient,  type: frame, frame: base_link, mask: [0,0,0,1,1,1], weight: 500.0, kp: 100.0}
    - {name: ee_pose,      type: frame, frame: arm_ee,    weight: 100.0, kp: 80.0}
    - {name: posture,      type: posture, weight: 1.0, kp: 20.0}
```

---

### Real-Time Engineering

- **No dynamic allocation in the control loop.** Preallocate matrices, QP workspaces, and message buffers. In C++ with Eigen, `EIGEN_RUNTIME_NO_MALLOC` can assert on unexpected allocation in debug builds.
- **Thread and scheduling setup.** Use a real-time kernel (PREEMPT_RT) where hard deadlines matter, set the control thread to a real-time scheduling policy, pin it to an isolated core, and lock memory. Verify against your platform guide [version-dependent].
- **Warm-starting.** Reuse the previous primal and dual solution when the problem structure is unchanged (same contact set). Reset when the contact set changes.
- **Bounded solve time.** Set an iteration or time limit per cycle. A late solution is often worse than a slightly suboptimal on-time one.
- **Rate decoupling.** Perception, MPC, and planners write into realtime buffers asynchronously. The WBC reads the latest value and never blocks.
- **Deterministic ordering and fixed problem size** where possible. Variable contact counts change matrix dimensions, so preallocate for the maximum and mask unused entries.
- **Fallback policy** (illustrative):
  1. Solver failure or infeasibility: drop the lowest-priority tasks and re-solve.
  2. Still failing: hold the last valid command for a few cycles.
  3. Still failing: switch to a safe mode such as joint damping or a stand-still controller, and raise an alarm.
- **Instrumentation.** Log solve time histograms (p50, p95, max), solver status, active constraints, dynamics residuals, and saturation counts every cycle.

---

### State Estimation and Contact Handling

WBC consumes the estimated base pose, base velocity, and contact state, so estimation quality bounds control quality [Inference].

- **Base state:** fuse the IMU with leg-kinematic odometry in a filter. Drift in base velocity directly corrupts the Coriolis terms and the task errors.
- **Contact detection:** thresholds on estimated normal force (from joint torques or foot sensors), kinematic cues, or a probabilistic estimator. Contact flags are a hard switch in the QP, so debounce them.
- **Model parameters:** inertial parameters of the base and payload shift the achievable force balance. A mismatch appears as constant torque offsets or sagging. Payload estimation or integral terms on the CoM task can reduce this.
- **Latency:** estimation delay acts like additional phase lag in the task PD loops. Keep gains conservative relative to the loop delay.

---

### Mobile Manipulation and Industrial Context

- **Wheeled bases** are often velocity-controlled with nonholonomic constraints. A QP-based differential IK treats base and arm joints in one variable vector, with an equality constraint removing the lateral base velocity and bounds on base acceleration.
- **Redundancy resolution** (7-DoF arms, dual-arm cells, arm plus base) uses secondary tasks: joint-limit avoidance, manipulability, posture, or minimum energy.
- **Interaction tasks** (assembly, polishing, door opening): add a force or impedance task. External wrenches enter the dynamics as $J_e^{T} f_e$, either measured or estimated.
- **Safety integration:** the WBC output should pass through independent limit checks (joint, velocity, torque, workspace) in the driver layer. Collaborative operation needs a formal risk assessment against the applicable standards. Software verification alone does not replace it.

---

### Testing, Validation, and Tuning

#### Unit and Property Tests

```python
import numpy as np
import pinocchio as pin

def dynamics_residual(model, data, q, v, sol, Jc):
    """Residual of the full equations of motion for a computed solution (should be ~0)."""
    tau_full = np.concatenate([np.zeros(6), sol["tau"]])
    return np.linalg.norm(pin.rnea(model, data, q, v, sol["dv"]) - tau_full - Jc.T @ sol["f"])

def friction_violation(f, mu_p, f_min=0.0):
    """Max violation of the pyramid constraints over all contacts (should be <= tolerance)."""
    worst = 0.0
    for fi in f.reshape(-1, 3):
        worst = max(worst, abs(fi[0]) - mu_p * fi[2], abs(fi[1]) - mu_p * fi[2], f_min - fi[2])
    return worst
```

Test layers:

- **Kinematics checks:** compare analytic Jacobians and $\dot J v$ against finite differences. Unit-test frame conventions (LOCAL versus LOCAL_WORLD_ALIGNED) explicitly.
- **Constraint satisfaction:** assert dynamics residual, contact acceleration, friction, torque, and joint bounds on randomized states.
- **Task convergence:** on a fixed-base arm, verify critical-damped convergence of a single task, then verify priority behavior with two conflicting tasks.
- **Infeasibility behavior:** inject contradictory constraints and verify that the fallback triggers and no NaN commands escape.
- **Simulation regression:** replay scenarios (stand, push recovery, step-up, reach under load) in MuJoCo, Gazebo, or Isaac Sim and track metrics. Simulation results depend on contact parameters and may not transfer to hardware.
- **Hardware-in-the-loop:** start with robot suspended, then low gains, then loaded, with torque and velocity limits clamped tighter than final values.

#### Tuning Procedure (Illustrative)

1. Verify model correctness: mass, inertia, and frame offsets (gravity compensation test in a static pose).
2. Start with posture and CoM tasks only. Increase CoM gains until tracking is acceptable without oscillation.
3. Add orientation and end-effector tasks with weights well below the balance tasks.
4. Tighten friction coefficients conservatively (use a lower $\mu$ than measured) and widen later.
5. Tune transition ramp times with the contact state machine.
6. Check solve-time p95 and worst case under maximum contact count.

#### Metrics

| Metric | Meaning |
| --- | --- |
| Task tracking error (RMS, max) | Per-task performance |
| Dynamics residual | Consistency of the solution with the model |
| Solve time (p50, p95, max) | Real-time margin |
| Fallback rate | Frequency of relaxed or held solutions |
| Torque and force saturation ratio | Proximity to actuation limits |
| Contact force margin to cone boundary | Slip risk |
| Energy per distance or per cycle | Efficiency (legged robots) |

---

### Common Failure Modes

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Robot sags or drifts slowly | Model mass error, base velocity estimate bias | Recalibrate inertial parameters, add payload estimation or integral action |
| High-frequency chatter at the joints | Loop delay, high task gains, torque-loop mismatch | Lower gains, filter the references, check actuator bandwidth |
| QP infeasible near a joint limit | Acceleration bounds cannot brake in time | Viability-based bounds, velocity scaling, wider clamp |
| Force spikes at touchdown or liftoff | Abrupt contact switching | Ramp force limits and weights, debounce contact detection |
| Foot slips | Friction coefficient too optimistic, cone approximation, wrong contact normal | Use inner pyramid, lower $\mu$, estimate terrain normal |
| Task fights with a higher-priority task | Inconsistent references (for example, hand target outside reachable workspace) | Reference sanity checks, task-level feasibility monitoring |
| Large velocities near a singularity (projection methods) | Algorithmic singularity | Damping, QP formulation, task relaxation |
| Solve time spikes | Cold starts after contact-set changes, many collision constraints | Warm-start policy, constraint pruning, deadline with fallback |
| Wrong behavior after a URDF change | Stale frame names, changed joint order or limits | Validate model at startup, versioned config checks |
| Sim works, hardware fails | Unmodeled friction, delays, estimation noise, actuator limits | Add actuator models and noise to simulation, staged hardware bring-up |

---

**Example**

A legged manipulator (quadruped with a 6-DoF arm) stands on four feet and tracks an end-effector target while keeping its base stable.

```python
import numpy as np
import pinocchio as pin

model = pin.buildModelFromUrdf("legged_manipulator.urdf", pin.JointModelFreeFlyer())
feet = ["FL_foot", "FR_foot", "RL_foot", "RR_foot"]

com = ComTask(weight=1e3, kp=100.0)
base = FrameTask(model, "base_link", weight=5e2, kp=100.0, mask=[0, 0, 0, 1, 1, 1])
ee = FrameTask(model, "arm_ee", weight=1e2, kp=80.0)
posture = PostureTask(q_ref_joints=np.zeros(model.nv - 6), weight=1.0, kp=20.0)

wbc = WholeBodyQP(model, [com, base, ee, posture], feet, mu=0.5, dt=0.002)

def control_step(q, v, ee_target_pose, com_target):
    com.target = com_target
    ee.target = ee_target_pose
    out = wbc.solve(q, v, active=[0, 1, 2, 3])
    if out is None:
        return None                          # caller applies the fallback policy
    return out["tau"]                        # torque-controlled robot
    # position-controlled robot: integrate_command(q, v, out["dv"], 0.002)
```

**Output**

The log below is illustrative, not measured.



```
[wbc] rate=500Hz solver=proxqp nv=24 contacts=4 nx=36
[wbc] t=2.000s status=ok solve=0.31ms com_err=1.2mm ee_err=3.4mm dyn_res=2e-9
[wbc] t=2.002s status=ok solve=0.29ms max_tau_ratio=0.41 min_cone_margin=0.37
[wbc] t=5.410s contact change: FL_foot released -> swing task weight ramp 0->1 over 80ms
[wbc] t=5.490s status=ok solve=0.35ms contacts=3 nx=33 warm_start=reset
[wbc] t=7.800s status=relaxed dropped=ee_pose reason=infeasible_with_friction
```

---

**Conclusion**

Whole-body control frameworks unify balance, manipulation, and locomotion in a single optimization that respects the robot's dynamics and its actuation and contact limits. Weighted QPs are the usual starting point because they are simple and flexible. Hierarchical formulations and momentum-based or MPC-coupled architectures add strict priorities and anticipation where the application needs them. Reliable deployment depends on a ROS-free tested core, allocation-free real-time execution, warm-started solvers, smooth contact and task transitions, bounded fallbacks, and diagnostics that expose residuals and saturations. Exact APIs, solver names, and library behavior vary across versions, so confirm them against the installed releases.

**Related Topics**

- Centroidal dynamics, momentum control, and whole-body impulse control
- Whole-body MPC with Crocoddyl and OCS2
- Hierarchical QP solvers and lexicographic optimization
- Contact-implicit planning and footstep planning for legged robots
- Floating-base state estimation and contact detection
- Differential IK for mobile manipulators (pink, mink)
- Collision avoidance with distance constraints and control barrier functions
- Impedance, admittance, and force control in interaction tasks
- Sim-to-real transfer and actuator modeling for torque-controlled robots
- Learned whole-body policies and hybrid RL plus WBC safety layers
- Real-time Linux and ros2_control controller design
- Payload and inertial parameter identification