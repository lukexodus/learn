## Dynamics of Robotic Manipulators (Euler-Lagrange Formulation)

### Overview

While kinematics describes the geometric relationship between joint variables and end-effector pose without reference to forces, **manipulator dynamics** describes the relationship between joint torques/forces and the resulting motion — the equations of motion that a control system must ultimately account for to achieve accurate, stable trajectory tracking. The **Euler-Lagrange formulation**, based on the calculus of variations applied to a system's kinetic and potential energy, is the standard systematic method for deriving these equations of motion for serial-link manipulators.

### The Euler-Lagrange Equation

For a mechanical system with generalized coordinates $\mathbf{q} = [q_1,\dots,q_n]^T$ (joint angles/displacements for a manipulator), the Lagrangian is defined as:

$$L(\mathbf{q},\dot{\mathbf{q}}) = K(\mathbf{q},\dot{\mathbf{q}}) - P(\mathbf{q})$$

where $K$ is total kinetic energy and $P$ is total potential energy. The equations of motion are obtained from:

$$\frac{d}{dt}\left(\frac{\partial L}{\partial \dot{q}_i}\right) - \frac{\partial L}{\partial q_i} = \tau_i, \quad i=1,\dots,n$$

where $\tau_i$ is the generalized force (joint torque or force) applied at joint $i$.

**Key Points:**

- This formulation derives the equations of motion purely from scalar energy functions rather than requiring explicit free-body-diagram force/torque balancing at each link (as would be needed in a Newton-Euler approach) — a significant advantage for systematic, symbolic derivation, particularly for manipulators with many links.
- The Euler-Lagrange method is an **energy-based** approach, meaning it naturally incorporates constraint forces implicitly through the choice of generalized coordinates, rather than requiring them to be explicitly solved for and eliminated.

### The Standard Manipulator Dynamics Equation

Applying the Euler-Lagrange procedure to a serial-link manipulator's kinetic and potential energy yields the standard manipulator equations of motion:

$$M(\mathbf{q})\ddot{\mathbf{q}} + C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + G(\mathbf{q}) = \boldsymbol{\tau}$$

where:

- $M(\mathbf{q}) \in \mathbb{R}^{n\times n}$: the **inertia (mass) matrix**, symmetric and positive definite
- $C(\mathbf{q},\dot{\mathbf{q}}) \in \mathbb{R}^{n\times n}$: the **Coriolis and centrifugal matrix**
- $G(\mathbf{q}) \in \mathbb{R}^n$: the **gravity vector**
- $\boldsymbol{\tau} \in \mathbb{R}^n$: applied joint torques/forces

Often extended to include friction and external forces:

$$M(\mathbf{q})\ddot{\mathbf{q}} + C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + G(\mathbf{q}) + F(\dot{\mathbf{q}}) = \boldsymbol{\tau} - J^T(\mathbf{q})\mathbf{F}_{ext}$$

where $F(\dot{\mathbf{q}})$ represents joint friction (viscous, Coulomb) and the last term maps an external end-effector wrench $\mathbf{F}_{ext}$ into joint-space via the Jacobian transpose.

```mermaid
flowchart TD
    A["Lagrangian L = K - P"] --> B["Euler-Lagrange equation"]
    B --> C["M(q) q_ddot: inertial forces"]
    B --> D["C(q,q_dot) q_dot: Coriolis/centrifugal forces"]
    B --> E["G(q): gravity forces"]
    C --> F["Sum = applied torque tau"]
    D --> F
    E --> F
```

### The Inertia Matrix $M(\mathbf{q})$

Derived directly from the total kinetic energy, which can always be written in the quadratic form $K = \frac{1}{2}\dot{\mathbf{q}}^TM(\mathbf{q})\dot{\mathbf{q}}$.

**Key Points:**

- $M(\mathbf{q})$ is always **symmetric and positive definite** for a physically valid manipulator, a fundamental structural property that is exploited extensively in control design (e.g., as the basis for constructing Lyapunov functions in computed-torque and adaptive control stability proofs).
- $M(\mathbf{q})$ is generally **configuration-dependent** — the effective inertia "felt" by a given joint changes as the manipulator's pose changes (e.g., extending an arm increases the effective inertia at the shoulder joint relative to a folded configuration) — this configuration dependence is a primary source of the nonlinearity in manipulator dynamics.

### The Coriolis/Centrifugal Matrix $C(\mathbf{q},\dot{\mathbf{q}})$

Captures velocity-dependent coupling forces between joints: centrifugal terms (proportional to $\dot{q}_i^2$) and Coriolis terms (proportional to products $\dot{q}_i\dot{q}_j$ for $i\neq j$).

**Key Points:**

- $C(\mathbf{q},\dot{\mathbf{q}})$ is not unique as a matrix (multiple valid matrix factorizations can produce the same $C\dot{\mathbf{q}}$ vector), but a specific standard choice — derived via the **Christoffel symbols** of the first kind from $M(\mathbf{q})$ — is conventionally used because it yields the important **skew-symmetry property**: $\dot{M}(\mathbf{q}) - 2C(\mathbf{q},\dot{\mathbf{q}})$ is skew-symmetric.
- This skew-symmetry property is not a mathematical curiosity — it is directly exploited in the stability proofs of computed-torque control, passivity-based control, and adaptive manipulator control, since it implies that the Coriolis/centrifugal forces do no net work on the system (a physically sensible property, since these are workless constraint-like forces), simplifying Lyapunov function derivative calculations substantially.

### The Gravity Vector $G(\mathbf{q})$

Derived from the gradient of total potential energy: $G(\mathbf{q}) = \partial P(\mathbf{q})/\partial \mathbf{q}$.

**Key Points:**

- $G(\mathbf{q})$ represents the joint torques required purely to hold the manipulator stationary against gravity at a given configuration — this is why gravity compensation (feedforward cancellation of $G(\mathbf{q})$) is one of the most common and effective simple enhancements to joint-level PID control for manipulators, since without it, a pure PID controller must rely entirely on proportional/integral feedback error to counteract a large, configuration-dependent, and entirely predictable disturbance.

### Structural Property: Linear-in-Parameters Form

A property of central importance for adaptive and identification-based manipulator control is that the dynamics, while nonlinear in the *joint variables* $\mathbf{q},\dot{\mathbf{q}},\ddot{\mathbf{q}}$, are **linear in the physical parameters** (masses, center-of-mass locations, moments of inertia, friction coefficients):

$$M(\mathbf{q})\ddot{\mathbf{q}} + C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} + G(\mathbf{q}) = Y(\mathbf{q},\dot{\mathbf{q}},\ddot{\mathbf{q}})\,\boldsymbol{\Theta}$$

where $Y$ is a known **regressor matrix** (a function of joint kinematic quantities only) and $\boldsymbol{\Theta}$ is a vector of unknown physical parameters.

**Key Points:**

- This linear-in-parameters structure is precisely what allows Lyapunov-based adaptive control laws of the form $\dot{\hat{\boldsymbol{\Theta}}} = -\Gamma Y^T\mathbf{s}$ (where $\mathbf{s}$ is a composite tracking error signal) to be applied directly to manipulator dynamics, connecting this dynamics formulation directly to model reference adaptive control applications in robotics.
- This same structure underlies offline and online **dynamic parameter identification**, where a manipulator is moved through a series of exciting trajectories and the regressor equation is used (typically via least-squares regression) to estimate unknown physical parameters directly from measured joint torques and motion data.

### Worked Example: Two-Link Planar Manipulator Dynamics

For a 2-link planar revolute manipulator (masses $m_1,m_2$ concentrated at link ends for simplicity, link lengths $l_1,l_2$), the standard derived dynamics are:

$$M(\mathbf{q}) = \begin{bmatrix} (m_1+m_2)l_1^2 + m_2l_2^2 + 2m_2l_1l_2\cos q_2 & m_2l_2^2+m_2l_1l_2\cos q_2 \\ m_2l_2^2+m_2l_1l_2\cos q_2 & m_2l_2^2 \end{bmatrix}$$



$$C(\mathbf{q},\dot{\mathbf{q}})\dot{\mathbf{q}} = \begin{bmatrix} -m_2l_1l_2\sin(q_2)(2\dot{q}_1\dot{q}_2+\dot{q}_2^2) \\ m_2l_1l_2\sin(q_2)\dot{q}_1^2 \end{bmatrix}$$

```python
import numpy as np

def manipulator_dynamics_2link(q, qd, m1, m2, l1, l2, g=9.81):
    """Compute M, C*qd, G for a 2-link planar manipulator (point masses at link ends)."""
    q1, q2 = q
    qd1, qd2 = qd

    M = np.array([
        [(m1+m2)*l1**2 + m2*l2**2 + 2*m2*l1*l2*np.cos(q2),
         m2*l2**2 + m2*l1*l2*np.cos(q2)],
        [m2*l2**2 + m2*l1*l2*np.cos(q2),
         m2*l2**2]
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

m1, m2, l1, l2 = 2.0, 1.5, 1.0, 0.8
q = np.radians([30, 45])
qd = np.array([0.5, -0.3])

M, Cqd, G = manipulator_dynamics_2link(q, qd, m1, m2, l1, l2)
print(f"Inertia matrix M(q):\n{M}")
print(f"Coriolis/centrifugal term C(q,qd)*qd: {Cqd}")
print(f"Gravity vector G(q): {G}")

# Verify M is symmetric positive definite
print(f"\nM symmetric: {np.allclose(M, M.T)}")
print(f"Eigenvalues of M (should be positive): {np.linalg.eigvalsh(M)}")

# Required torque to hold this configuration stationary (qd=0, qdd=0): tau = G(q)
q_static = np.radians([30, 45])
_, _, G_static = manipulator_dynamics_2link(q_static, [0,0], m1, m2, l1, l2)
print(f"\nJoint torques required to hold configuration statically: {G_static}")
```

**Output** [numerical values depend on the chosen masses and link lengths]: the computed inertia matrix `M` should be verified symmetric and have strictly positive eigenvalues, consistent with the theoretical positive-definiteness property; the gravity vector `G_static` gives the joint torques required purely to counteract gravity at the specified static configuration — directly usable as a gravity-compensation feedforward term in a joint-level controller.

### Newton-Euler as an Alternative Derivation

**Key Points:**

- The **Newton-Euler formulation** is an alternative to Euler-Lagrange that derives the same equations of motion via recursive force/torque balancing at each link (forward recursion for velocities/accelerations, backward recursion for forces/torques), rather than through energy functions.
- Newton-Euler recursive algorithms are generally **more computationally efficient** for numerical evaluation (particularly for real-time computed-torque control, where the dynamics must be evaluated at every control cycle), while Euler-Lagrange is generally preferred for **symbolic derivation and theoretical analysis** (e.g., proving structural properties like skew-symmetry) due to its more direct connection to scalar energy functions. [Inference — this reflects standard practice distinctions commonly described in robotics dynamics literature; both formulations yield mathematically equivalent equations of motion.]

### Relevance to Manipulator Control Design

| Control Method | How It Uses the Dynamics Model |
| --- | --- |
| Computed-Torque Control | Directly cancels nonlinear terms $M,C,G$ via feedback linearization |
| Gravity Compensation (PID+G) | Uses only $G(\mathbf{q})$ as a feedforward term alongside simple PID |
| Adaptive Manipulator Control | Exploits linear-in-parameters structure for online parameter estimation |
| Operational-Space Control | Maps joint-space dynamics into task-space via the Jacobian |
| Model-Based MPC for Manipulators | Uses the full nonlinear dynamics as the NMPC prediction model |

### Related Topics

- Kinematics Review for Control Context
- Computed Torque Control (feedback linearization using this dynamics model)
- Model Reference Adaptive Control (linear-in-parameters application)
- Operational-Space (Task-Space) Control
- Newton-Euler Recursive Dynamics Algorithm
- Dynamic Parameter Identification for Manipulators
- Gravity Compensation and Feedforward Control