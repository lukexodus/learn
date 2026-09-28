## Operational Space Control

### Overview

Operational space control (also called task-space control) formulates the manipulator control problem directly in terms of the end-effector's task-space variables — position, orientation, or applied forces — rather than joint-space variables, and designs the control law to achieve desired dynamic behavior in that task space directly. This is a natural extension of computed torque control's feedback-linearization principle, applied not to joint-space error dynamics but to task-space error dynamics, making it especially well suited to tasks defined naturally in terms of end-effector behavior: trajectory following, contact/interaction tasks, and applications involving kinematic redundancy.

### Motivation: Why Control in Task Space Rather Than Joint Space?

**Key Points:**

- Many manipulation tasks are naturally specified in terms of end-effector behavior (follow this Cartesian path, apply this contact force, maintain this orientation) rather than joint angles — operational space control allows the control law to work directly with these task-space quantities, avoiding the need to first solve inverse kinematics to generate a joint-space reference trajectory before applying joint-space control.
- For **redundant manipulators** (more joints than task-space degrees of freedom), operational space control provides a natural framework for simultaneously satisfying a primary task (end-effector behavior) while using the remaining kinematic freedom (the Jacobian null space) to satisfy secondary objectives (joint-limit avoidance, obstacle avoidance, singularity avoidance, posture optimization) — a capability not naturally available when working purely in joint space.
- Operational space control is particularly natural for **contact and interaction tasks** (assembly, polishing, force-controlled manipulation), since desired forces and impedances are most naturally specified as task-space quantities at the point of contact, and the Jacobian-transpose torque mapping directly connects task-space force objectives to joint-space actuator commands.

### The Operational Space Dynamics Model

Starting from the joint-space manipulator dynamics:

$$M(\mathbf{q})\ddot{\mathbf{q}} + C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + G(\mathbf{q}) = \boldsymbol{\tau}$$

and using the kinematic relationships $\dot{\mathbf{x}}=J(\mathbf{q})\dot{\mathbf{q}}$ and $\ddot{\mathbf{x}}=J(\mathbf{q})\ddot{\mathbf{q}}+\dot{J}(\mathbf{q})\dot{\mathbf{q}}$, the dynamics can be transformed into an equivalent **operational space (task-space) dynamics** form:

$$\Lambda(\mathbf{x})\ddot{\mathbf{x}} + \mu(\mathbf{x},\dot{\mathbf{x}}) + \mathbf{p}(\mathbf{x}) = \mathbf{F}$$

where $\mathbf{F}$ is the equivalent end-effector force/torque wrench (related to joint torque via $\boldsymbol{\tau}=J^T\mathbf{F}$), and:

$$\Lambda(\mathbf{x}) = \left(J(\mathbf{q})M^{-1}(\mathbf{q})J^T(\mathbf{q})\right)^{-1}$$

is the **operational space (task-space) inertia matrix**, with $\mu$ and $\mathbf{p}$ being the operational-space analogues of the Coriolis/centrifugal and gravity terms respectively.

```mermaid
flowchart TD
    A["Joint-Space Dynamics: M(q)qddot + C*qdot + G = tau"] -->|"x_dot=Jq_dot, tau=J^T*F"| B["Operational-Space Dynamics: Lambda*xddot + mu + p = F"]
    B --> C["Design control law directly for task-space error dynamics"]
    C --> D["Convert F to joint torque: tau = J^T(q)*F"]
    D --> E["Apply tau to manipulator"]
```

**Key Points:**

- $\Lambda(\mathbf{x})$ plays exactly the same structural role in task space that $M(\mathbf{q})$ plays in joint space — it is the "apparent inertia" felt at the end-effector, and like $M(\mathbf{q})$, it is symmetric, positive definite (for a non-singular Jacobian), and configuration-dependent.
- This transformation is only well-defined at **non-singular** configurations, since $\Lambda(\mathbf{x})$'s derivation requires $J(\mathbf{q})M^{-1}(\mathbf{q})J^T(\mathbf{q})$ to be invertible — a direct connection back to the kinematic singularity concerns discussed in the kinematics review, and a primary practical limitation of operational space control near singular configurations.

### The Operational Space Control Law

Analogous to computed torque control's joint-space cancellation, the operational space control law is:

$$\mathbf{F} = \hat{\Lambda}(\mathbf{x})\left[\ddot{\mathbf{x}}_d + K_v\dot{\mathbf{e}}_x + K_p\mathbf{e}_x\right] + \hat{\mu}(\mathbf{x},\dot{\mathbf{x}}) + \hat{\mathbf{p}}(\mathbf{x})$$



$$\boldsymbol{\tau} = J^T(\mathbf{q})\mathbf{F}$$

where $\mathbf{e}_x = \mathbf{x}_d-\mathbf{x}$ is the task-space tracking error, and hats denote model-based estimates of the operational-space dynamic terms.

**Key Points:**

- Substituting this control law into the operational-space dynamics equation (under the idealized assumption of a perfectly accurate model) yields the same structural result as computed torque control, but now directly in task-space coordinates: $\ddot{\mathbf{e}}_x + K_v\dot{\mathbf{e}}_x + K_p\mathbf{e}_x = 0$, a linear, decoupled task-space error dynamics equation.
- This means desired end-effector tracking performance (settling time, overshoot, damping) can be specified and tuned directly in physically meaningful task-space terms (e.g., Cartesian position error dynamics) rather than indirectly through joint-space gains and inverse kinematics, which is one of operational space control's most significant practical advantages for tasks naturally specified in Cartesian terms.

### Redundancy Resolution via Null-Space Projection

For redundant manipulators, the joint torque can be decomposed into a primary task-space component plus a secondary objective projected into the Jacobian null space:

$$\boldsymbol{\tau} = J^T(\mathbf{q})\mathbf{F} + N(\mathbf{q})\boldsymbol{\tau}_0$$

where $N(\mathbf{q}) = I - J^T(\mathbf{q})\bar{J}^T(\mathbf{q})$ is a null-space projection matrix (with $\bar{J}$ a suitably weighted pseudoinverse of $J$), and $\boldsymbol{\tau}_0$ is an arbitrary secondary joint-space torque used to pursue a lower-priority objective (e.g., a gradient-based joint-limit avoidance term).

```mermaid
flowchart LR
    A["Primary task: F (end-effector force/torque)"] -->|"J^T(q)"| B["Primary joint torque contribution"]
    C["Secondary objective: tau_0 (e.g., joint-limit avoidance)"] -->|"N(q) null-space projection"| D["Secondary joint torque contribution"]
    B --> E["Total tau = J^T*F + N*tau_0"]
    D --> E
```

**Key Points:**

- The key property exploited here is that $N(\mathbf{q})\boldsymbol{\tau}_0$ produces joint torques that, when mapped through the kinematics, produce **zero net effect on the primary task-space variable** $\mathbf{x}$ — meaning the secondary objective can be pursued "for free" without disturbing the primary task, as long as $\boldsymbol{\tau}_0$ is projected correctly into the null space.
- This is the standard mathematical mechanism underlying **task-priority control** schemes for redundant manipulators, allowing a strict priority hierarchy (primary task always fully achieved when kinematically possible; secondary task achieved only within remaining redundancy) rather than a compromise weighted combination of objectives.

### Worked Example: Operational Space Position Control for a 2-Link Planar Arm

```python
import numpy as np

def forward_kinematics_2link(q, l1, l2):
    q1, q2 = q
    x = l1*np.cos(q1) + l2*np.cos(q1+q2)
    y = l1*np.sin(q1) + l2*np.sin(q1+q2)
    return np.array([x, y])

def jacobian_2link(q, l1, l2):
    q1, q2 = q
    return np.array([
        [-l1*np.sin(q1)-l2*np.sin(q1+q2), -l2*np.sin(q1+q2)],
        [ l1*np.cos(q1)+l2*np.cos(q1+q2),  l2*np.cos(q1+q2)]
    ])

def manipulator_dynamics_2link(q, qd, m1, m2, l1, l2, g=9.81):
    q1, q2 = q
    qd1, qd2 = qd
    M = np.array([
        [(m1+m2)*l1**2+m2*l2**2+2*m2*l1*l2*np.cos(q2), m2*l2**2+m2*l1*l2*np.cos(q2)],
        [m2*l2**2+m2*l1*l2*np.cos(q2), m2*l2**2]
    ])
    Cqd = np.array([
        -m2*l1*l2*np.sin(q2)*(2*qd1*qd2+qd2**2),
        m2*l1*l2*np.sin(q2)*qd1**2
    ])
    G = np.array([
        (m1+m2)*g*l1*np.cos(q1)+m2*g*l2*np.cos(q1+q2),
        m2*g*l2*np.cos(q1+q2)
    ])
    return M, Cqd, G

m1, m2, l1, l2 = 2.0, 1.5, 1.0, 0.8
Kp = np.diag([200.0, 200.0])
Kv = np.diag([30.0, 30.0])

dt = 0.001
T = 2.0
steps = int(T/dt)

q = np.radians([20, 20])
qd = np.array([0.0, 0.0])

x_des = forward_kinematics_2link(np.radians([60, 40]), l1, l2)  # target Cartesian position
xd_des = np.array([0.0, 0.0])
xdd_des = np.array([0.0, 0.0])

for k in range(steps):
    x = forward_kinematics_2link(q, l1, l2)
    J = jacobian_2link(q, l1, l2)
    xd = J @ qd

    M, Cqd, G = manipulator_dynamics_2link(q, qd, m1, m2, l1, l2)
    Minv = np.linalg.inv(M)
    Lambda = np.linalg.inv(J @ Minv @ J.T)   # operational-space inertia

    e_x = x_des - x
    e_xd = xd_des - xd

    F = Lambda @ (xdd_des + Kv @ e_xd + Kp @ e_x)  # (ignoring mu, p terms for this simplified example)
    tau = J.T @ F + Cqd + G   # add back joint-space Coriolis/gravity via standard mapping

    qdd = Minv @ (tau - Cqd - G)
    qd = qd + dt*qdd
    q = q + dt*qd

x_final = forward_kinematics_2link(q, l1, l2)
print(f"Final end-effector position: {x_final}")
print(f"Target end-effector position: {x_des}")
print(f"Final Cartesian tracking error: {x_des - x_final}")
```

**Output** [behavior may vary with gain selection and proximity to singular configurations]: under this idealized (perfectly matched model) simulation, the end-effector position typically converges toward the target Cartesian coordinates, with transient response shape governed directly by the task-space gains $K_p, K_v$ — demonstrating that tuning was performed in Cartesian terms rather than joint-angle terms, which is the central practical distinction from joint-space computed torque control.

### Operational Space Control vs. Joint-Space Computed Torque Control

| Property | Joint-Space Computed Torque | Operational Space Control |
| --- | --- | --- |
| Error dynamics decoupled in | Joint space | Task (Cartesian) space |
| Requires inverse kinematics | Yes, to generate joint-space reference trajectory | No — desired trajectory specified directly in task space |
| Natural fit for redundant manipulators | Requires separate redundancy resolution step | Naturally supports null-space secondary objectives |
| Natural fit for force/contact tasks | Less direct | Very direct, via Jacobian-transpose force mapping |
| Sensitivity to kinematic singularities | Not directly affected (works purely in joint space) | Directly affected — operational-space inertia $\Lambda$ undefined at singularities |
| Computational cost | Full joint-space dynamics evaluation | Full dynamics plus Jacobian, its derivative, and matrix inversions for $\Lambda$ |

### Practical Considerations

**Key Points:**

- **Singularity handling:** because $\Lambda(\mathbf{x})$ requires inverting $J M^{-1} J^T$, operational space control requires the same kind of singularity-robust handling (e.g., damped least-squares-style regularization) discussed for inverse kinematics, since the control law itself becomes ill-conditioned or undefined near singular configurations.
- **Force/impedance control extensions:** operational space control's use of the Jacobian-transpose force mapping makes it a natural foundation for impedance control (specifying a desired dynamic relationship between end-effector position error and applied force, rather than pure position tracking), widely used in contact-rich manipulation and human-robot physical interaction tasks. [Inference — impedance and admittance control are well-established extensions built on the operational-space framework, representing a distinct broader topic in their own right.]
- **Computational overhead relative to joint-space methods:** the additional Jacobian, Jacobian time-derivative, and operational-space inertia matrix computations required at each control cycle represent meaningful additional computational cost compared to joint-space computed torque control, a practical consideration for real-time implementation on computationally constrained embedded manipulator controllers.

### Related Topics

- Computed Torque Control
- Kinematics Review for Control Context
- Dynamics of Robotic Manipulators (Euler-Lagrange Formulation)
- Redundancy Resolution and Null-Space Control
- Impedance and Admittance Control
- Singularity Avoidance and Damped Least-Squares Inverse Kinematics
- Independent Joint Control