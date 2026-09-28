## Computed Torque Control

### Overview

Computed torque control is a nonlinear control technique for robotic manipulators that uses the manipulator's dynamics model directly within the control law to cancel the system's nonlinear terms, transforming the complex, coupled, nonlinear tracking problem into a set of simple, independent, linear error-dynamics equations. It is one of the most foundational applications of **feedback linearization** in robotics, and serves as the conceptual baseline against which more advanced manipulator control schemes (adaptive, robust, operational-space) are typically compared.

### Manipulator Dynamics Recap

The standard manipulator equations of motion (from the Euler-Lagrange formulation) are:

$$M(\mathbf{q})\ddot{\mathbf{q}} + C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + G(\mathbf{q}) = \boldsymbol{\tau}$$

where $M(\mathbf{q})$ is the symmetric positive-definite inertia matrix, $C(\mathbf{q},\dot{\mathbf{q}})$ captures Coriolis/centrifugal coupling, and $G(\mathbf{q})$ is the gravity vector. This equation is nonlinear and configuration-dependent, making direct application of simple linear control theory to joint tracking problematic without some form of compensation.

### The Computed Torque Control Law

The central idea is to choose the applied joint torque $\boldsymbol{\tau}$ to exactly cancel the nonlinear dynamics, using the manipulator's own model:

$$\boldsymbol{\tau} = M(\mathbf{q})\left[\ddot{\mathbf{q}}_d + K_v\dot{\mathbf{e}} + K_p\mathbf{e}\right] + C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + G(\mathbf{q})$$

where $\mathbf{e} = \mathbf{q}_d - \mathbf{q}$ is the joint tracking error, $\ddot{\mathbf{q}}_d$ is the desired joint acceleration, and $K_p, K_v$ are diagonal (or otherwise chosen positive-definite) gain matrices.

```mermaid
flowchart TD
    A["Desired trajectory: qd, qd_dot, qd_ddot"] --> B["Compute tracking error e, e_dot"]
    C["Measured state: q, q_dot"] --> B
    B --> D["Compute auxiliary control: v = qd_ddot + Kv*e_dot + Kp*e"]
    C --> E["Compute M(q), C(q,qdot), G(q) from dynamics model"]
    D --> F["tau = M(q)*v + C(q,qdot)*qdot + G(q)"]
    E --> F
    F --> G["Apply tau to manipulator"]
    G --> C
```

### Derivation: Why This Cancels the Nonlinearity

Substituting the computed torque control law into the manipulator dynamics equation:

$$M(\mathbf{q})\ddot{\mathbf{q}} + C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + G(\mathbf{q}) = M(\mathbf{q})\left[\ddot{\mathbf{q}}_d+K_v\dot{\mathbf{e}}+K_p\mathbf{e}\right] + C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + G(\mathbf{q})$$

The $C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}}$ and $G(\mathbf{q})$ terms cancel exactly on both sides (assuming a perfectly accurate dynamics model), and since $M(\mathbf{q})$ is invertible (positive definite), both sides can be left-multiplied by $M^{-1}(\mathbf{q})$:

$$\ddot{\mathbf{q}} = \ddot{\mathbf{q}}_d + K_v\dot{\mathbf{e}} + K_p\mathbf{e}$$

Rearranging in terms of the tracking error $\mathbf{e} = \mathbf{q}_d - \mathbf{q}$ (so $\ddot{\mathbf{e}} = \ddot{\mathbf{q}}_d - \ddot{\mathbf{q}}$):

$$\ddot{\mathbf{e}} + K_v\dot{\mathbf{e}} + K_p\mathbf{e} = 0$$

**Key Points:**

- This resulting error dynamics equation is a **linear, second-order, decoupled** differential equation for each joint (given diagonal $K_p,K_v$) — the nonlinear, coupled manipulator dynamics have been transformed into $n$ independent linear systems, each behaving like a standard second-order mass-spring-damper error response.
- Because the error dynamics are linear and decoupled, standard linear control design tools apply directly: $K_p$ and $K_v$ can be chosen per-joint to achieve a desired natural frequency and damping ratio for the tracking-error response, using exactly the same second-order system design formulas familiar from classical control (e.g., $K_p=\omega_n^2$, $K_v=2\zeta\omega_n$ for a critically or well-damped response).
- This cancellation is **exact only if the dynamics model ($\hat{M},\hat{C},\hat{G}$ used in the control law) exactly matches the true plant dynamics** — a idealized assumption that motivates the robustness and adaptive extensions discussed below.

### Worked Example: Computed Torque Control for a 2-Link Manipulator

```python
import numpy as np

def manipulator_dynamics_2link(q, qd, m1, m2, l1, l2, g=9.81):
    q1, q2 = q
    qd1, qd2 = qd
    M = np.array([
        [(m1+m2)*l1**2 + m2*l2**2 + 2*m2*l1*l2*np.cos(q2),
         m2*l2**2 + m2*l1*l2*np.cos(q2)],
        [m2*l2**2 + m2*l1*l2*np.cos(q2), m2*l2**2]
    ])
    Cqd = np.array([
        -m2*l1*l2*np.sin(q2)*(2*qd1*qd2 + qd2**2),
        m2*l1*l2*np.sin(q2)*qd1**2
    ])
    G = np.array([
        (m1+m2)*g*l1*np.cos(q1) + m2*g*l2*np.cos(q1+q2),
        m2*g*l2*np.cos(q1+q2)
    ])
    return M, Cqd, G

def computed_torque_control(q, qd, q_des, qd_des, qdd_des, m1, m2, l1, l2, Kp, Kv):
    M, Cqd, G = manipulator_dynamics_2link(q, qd, m1, m2, l1, l2)
    e = q_des - q
    e_dot = qd_des - qd
    v = qdd_des + Kv @ e_dot + Kp @ e
    tau = M @ v + Cqd + G
    return tau

# Simulation setup
m1, m2, l1, l2 = 2.0, 1.5, 1.0, 0.8
Kp = np.diag([100.0, 100.0])
Kv = np.diag([20.0, 20.0])   # approx critically damped for wn=10: Kv=2*zeta*wn

dt = 0.001
T = 3.0
steps = int(T/dt)

q = np.array([0.0, 0.0])
qd = np.array([0.0, 0.0])

# Desired trajectory: step to a target joint configuration
q_des = np.radians([60, 30])
qd_des = np.array([0.0, 0.0])
qdd_des = np.array([0.0, 0.0])

for k in range(steps):
    tau = computed_torque_control(q, qd, q_des, qd_des, qdd_des, m1, m2, l1, l2, Kp, Kv)

    # Simulate true plant response using the SAME dynamics model (idealized, no model mismatch)
    M, Cqd, G = manipulator_dynamics_2link(q, qd, m1, m2, l1, l2)
    qdd = np.linalg.solve(M, tau - Cqd - G)

    qd = qd + dt*qdd
    q = q + dt*qd

print(f"Final joint position: {np.degrees(q)} degrees")
print(f"Target joint position: {np.degrees(q_des)} degrees")
print(f"Final tracking error: {np.degrees(q_des - q)} degrees")
```

**Output** [behavior may vary with gain selection and model-mismatch assumptions]: under the idealized assumption of a perfectly matched dynamics model, the joint positions typically converge closely toward the target `q_des`, with the transient response shape governed by the chosen $K_p, K_v$ gains according to standard second-order linear system behavior, illustrating the intended decoupled, linear-error-dynamics result of the computed torque cancellation.

### Sensitivity to Model Mismatch

**Key Points:**

- The exact cancellation demonstrated above relies entirely on $\hat{M},\hat{C},\hat{G}$ (the model terms used in the control law) matching the true plant's $M,C,G$ exactly; in practice, model parameters (masses, inertias, friction, payload) are never known perfectly, so the true closed-loop error dynamics include residual, generally nonlinear terms arising from this mismatch.
- **[Inference — standard characterization from robotic control literature]** With bounded model uncertainty, computed torque control's tracking error generally remains bounded (rather than exactly converging to zero) under reasonable assumptions, with the error bound's tightness depending on the magnitude of model mismatch and the chosen feedback gains — this sensitivity is the primary motivation for augmenting computed torque control with either robust control techniques (e.g., adding a robustifying term, as in sliding mode-augmented computed torque control) or adaptive control techniques (as in adaptive manipulator control, which estimates the unknown dynamics parameters online rather than assuming them fixed and known).
- Unmodeled effects particularly relevant to manipulator control include **joint friction** (often only approximately modeled or entirely omitted for simplicity), **payload variation** (an unknown or changing end-effector load directly alters $M$ and $G$), and **structural flexibility** (particularly relevant for lightweight or long-reach manipulators, where the rigid-body dynamics model itself is an approximation).

### Computed Torque Control vs. Other Manipulator Control Approaches

| Property | Simple Joint PID | PID + Gravity Compensation | Computed Torque Control |
| --- | --- | --- | --- |
| Uses dynamics model | No | Partial (only $G(\mathbf{q})$) | Full (M, C, G all used) |
| Handles configuration-dependent inertia | No (fixed gains struggle across workspace) | No | Yes (explicitly cancelled) |
| Decouples joint error dynamics | No (implicit coupling via unmodeled dynamics) | No | Yes (by construction, given accurate model) |
| Sensitivity to model accuracy | N/A (no model used) | Moderate (only gravity term matters) | High (all terms must be accurate for exact cancellation) |
| Computational cost per control cycle | Very low | Low | Higher (full dynamics evaluation required online) |

### Practical Implementation Considerations

**Key Points:**

- **Real-time dynamics evaluation:** computed torque control requires evaluating $M(\mathbf{q})$, $C(\mathbf{q},\dot{\mathbf{q}})$, and $G(\mathbf{q})$ at every control cycle using current joint measurements — for manipulators with many degrees of freedom, this can be computationally significant, motivating the use of efficient recursive algorithms (Newton-Euler-based recursive Newton-Euler algorithm, RNEA) rather than direct symbolic evaluation of the closed-form Lagrangian expressions.
- **Acceleration feedback/estimation:** the control law as derived assumes access to (or at least an estimate of) current joint velocity $\dot{\mathbf{q}}$; joint acceleration $\ddot{\mathbf{q}}$ is not required as feedback in the standard formulation (it appears only as the desired $\ddot{\mathbf{q}}_d$), which is a practical advantage since acceleration measurement/estimation is typically noisier than position or velocity.
- **Choosing $K_p, K_v$ per joint:** because the resulting error dynamics are decoupled per joint (given diagonal gain matrices and, ideally, a diagonal or well-conditioned $M(\mathbf{q})$ structure), gains can often be tuned somewhat independently per joint using standard second-order system design, though the practical achievable performance is still bounded by actuator torque limits and the accuracy of the underlying dynamics model.

### Relationship to Feedback Linearization Theory

**Key Points:**

- Computed torque control is a specific, well-known instance of the general **feedback linearization** technique from nonlinear control theory, where a nonlinear system's own dynamics are used within the control law to algebraically cancel nonlinearities, reducing the closed-loop system to a simpler (here, linear) form that admits straightforward controller design — this connects manipulator control directly to the broader nonlinear control theory framework, of which computed torque control is a well-established robotics-specific application.

### Related Topics

- Dynamics of Robotic Manipulators (Euler-Lagrange Formulation)
- Kinematics Review for Control Context
- Feedback Linearization (general nonlinear control theory)
- Operational-Space (Task-Space) Control
- Model Reference Adaptive Control (adaptive extensions to computed torque control)
- Sliding Mode Control (robust extensions to computed torque control)
- Gravity Compensation and Feedforward Control
- Recursive Newton-Euler Algorithm for Real-Time Dynamics Computation