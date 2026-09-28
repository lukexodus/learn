## Impedance Control

### Overview

Impedance control is a control paradigm for robotic manipulators that, rather than commanding the end-effector to precisely track a desired position or force trajectory, instead regulates the **dynamic relationship** between end-effector motion and the forces exerted during contact with the environment. Introduced by Neville Hogan, impedance control reframes the manipulator control problem around specifying a desired mechanical "feel" — an apparent mass, damping, and stiffness — rather than treating position and force as independently commandable quantities, making it particularly well suited to contact-rich manipulation, human-robot physical interaction, and tasks involving uncertain or compliant environments.

### Motivation: Why Not Pure Position or Force Control?

**Key Points:**

- **Pure position control** performs poorly during contact tasks: if the end-effector encounters an unexpected obstacle or a stiffer-than-expected environment while executing a precise position trajectory, a stiff position controller will generate very large corrective forces trying to maintain the commanded trajectory despite the physical obstruction — potentially damaging the robot, the environment, or (in human-robot interaction contexts) causing injury.
- **Pure force control** has its own limitations: specifying only a desired contact force leaves motion in unconstrained directions undefined or poorly behaved, and pure force control can become unstable or poorly conditioned when contact is lost entirely (the environment being controlled against is no longer present).
- **Impedance control's key insight:** rather than choosing between commanding position or force, specify how the manipulator should *respond* to a position deviation by generating a corresponding, physically sensible force — effectively making the manipulator behave like a programmable mechanical system (a virtual mass-spring-damper) at the point of contact, which naturally and safely handles both free-space motion and unexpected contact within the same unified control law.

### The Target Impedance Model

The desired dynamic relationship between end-effector position error and generated contact force is typically specified as a second-order mechanical impedance:

$$M_d\ddot{\mathbf{e}}_x + B_d\dot{\mathbf{e}}_x + K_d\mathbf{e}_x = \mathbf{F}_{ext}$$

where $\mathbf{e}_x = \mathbf{x}_d - \mathbf{x}$ is the position error relative to a desired reference trajectory, $\mathbf{F}_{ext}$ is the force exerted by the environment on the end-effector, and $M_d, B_d, K_d$ are the desired (target) **apparent mass, damping, and stiffness** matrices, chosen by the designer according to task requirements.

```mermaid
flowchart TD
    A["Desired Impedance Model: Md*eddot + Bd*edot + Kd*e = Fext"] --> B{"Contact force Fext present?"}
    B -->|"No contact (free space)"| C["Behaves as desired trajectory tracking with Md, Bd, Kd as virtual dynamics"]
    B -->|"In contact"| D["External force deflects the end-effector according to the specified stiffness/damping"]
    D --> E["Large Kd: stiff, position-like behavior"]
    D --> F["Small Kd: compliant, force-yielding behavior"]
```

**Key Points:**

- Choosing $K_d$ large (stiff) makes the manipulator behave more like a position-tracking controller, resisting deviation from the desired trajectory even under contact force — appropriate for tasks requiring precise positioning with minimal expected contact.
- Choosing $K_d$ small (compliant) allows the manipulator to yield significantly under contact force, behaving more like a soft spring — appropriate for tasks involving uncertain contact geometry, delicate interaction, or human-robot physical collaboration where safety and compliance are prioritized over positional precision.
- The impedance parameters $M_d, B_d, K_d$ can, in general, be chosen **direction-dependently** (e.g., stiff in directions requiring precision, compliant in directions where contact is expected or where safety is a priority) by choosing non-scalar (matrix) values for these parameters, aligned with a task-relevant coordinate frame.

### Impedance Control Law (Using Operational Space Formulation)

Building on the operational-space dynamics framework, an impedance control law can be derived by choosing the operational-space control force $\mathbf{F}$ such that the closed-loop dynamics match the desired impedance model, rather than driving tracking error to exactly zero as in pure operational-space position control:

$$\mathbf{F} = \hat{\Lambda}(\mathbf{x})M_d^{-1}\left[M_d\ddot{\mathbf{x}}_d + B_d\dot{\mathbf{e}}_x + K_d\mathbf{e}_x - \mathbf{F}_{ext}\right] + \hat{\mu}(\mathbf{x},\dot{\mathbf{x}}) + \hat{\mathbf{p}}(\mathbf{x}) + \mathbf{F}_{ext}$$



$$\boldsymbol{\tau} = J^T(\mathbf{q})\mathbf{F}$$

**Key Points:**

- This formulation requires measuring or estimating the external contact force $\mathbf{F}_{ext}$, typically via a force/torque sensor mounted at the wrist or end-effector — a hardware requirement that distinguishes full impedance control implementations from simpler compliance approaches that only modify stiffness without explicit force feedback.
- A commonly used simplification sets the desired apparent mass $M_d = \Lambda(\mathbf{x})$ (matching the natural operational-space inertia), which simplifies the control law and is a standard practical choice when there is no specific reason to modify the manipulator's natural apparent inertia. [Inference — this simplification reflects common practice for reducing controller complexity, not a strict theoretical requirement.]

### Impedance Control vs. Admittance Control

A closely related but structurally distinct approach is **admittance control**, which inverts the causal relationship: rather than directly imposing an impedance relationship at the torque/force level, admittance control measures the external contact force and computes a corresponding *modified position trajectory* that is then tracked by an inner (typically stiff) position controller.

```mermaid
flowchart LR
    A["Impedance Control"] --> A1["Measures position error, environment force = f(deviation)"]
    A1 --> A2["Naturally suited to torque-controlled (backdrivable) actuators"]
    B["Admittance Control"] --> B1["Measures external force, computes modified position command"]
    B1 --> B2["Naturally suited to stiff position-controlled actuators (e.g., high-gear-ratio industrial arms)"]
```

**Key Points:**

- **Impedance control** is naturally suited to manipulators with directly torque-controllable, low-friction, backdrivable actuators (common in research and collaborative robot arms), since it fundamentally requires the actuator to be able to generate a torque command that results in a physically sensible force response.
- **Admittance control** is naturally suited to manipulators built around stiff, high-gear-ratio position-controlled joints (common in traditional industrial robots), since these actuators are often not well-suited to direct torque control but can readily accept modified position commands computed from measured contact force.
- **[Inference — general robotics control practice]** The choice between impedance and admittance control architectures is often driven primarily by the available actuator hardware and its native control mode (torque vs. position) rather than by a fundamental preference for one control philosophy over the other, since both aim to achieve a similar overall compliant dynamic behavior through different causal implementation structures.

### Worked Example: Simplified 1-DOF Impedance Control Simulation

```python
import numpy as np

# Simplified 1-DOF impedance control: end-effector moving along a single axis,
# encountering a spring-like environment (e.g., contact with a soft surface).

Md, Bd, Kd = 1.0, 20.0, 100.0   # desired apparent mass, damping, stiffness
env_stiffness = 500.0            # true environment stiffness (contact surface)
env_start_position = 0.5         # position where contact with the environment begins

dt = 0.001
T = 2.0
steps = int(T/dt)

x = 0.0       # end-effector position
xd = 0.0      # end-effector velocity
x_des = 1.0   # desired position, beyond the environment surface (would penetrate if rigid)

x_history = []
force_history = []

for k in range(steps):
    e = x_des - x
    e_dot = 0.0 - xd  # assume desired velocity is zero (quasi-static approach)

    # Compute environment contact force (only nonzero once past env_start_position)
    F_ext = -env_stiffness * max(0.0, x - env_start_position)

    # Impedance-consistent acceleration: Md*xddot = Bd*e_dot + Kd*e + F_ext  (rearranged from the impedance model)
    xdd = (Bd*e_dot + Kd*e + F_ext) / Md

    xd = xd + dt*xdd
    x = x + dt*xd

    x_history.append(x)
    force_history.append(F_ext)

x_history = np.array(x_history)
force_history = np.array(force_history)

print(f"Desired position (would penetrate environment if rigid): {x_des}")
print(f"Environment contact surface at: {env_start_position}")
print(f"Final settled position: {x_history[-1]:.4f}")
print(f"Final contact force: {force_history[-1]:.4f} N")
print(f"\nThe end-effector settles short of x_des, at a position where the")
print(f"impedance model's spring force balances the environment's reaction force,")
print(f"rather than penetrating the surface as a stiff position controller would attempt.")
```

**Output** [behavior may vary with the chosen impedance parameters and environment stiffness]: the end-effector position typically settles at an equilibrium point between the desired position and the environment contact surface, where the commanded impedance-model spring force balances the environment's reaction force — demonstrating the intended safe, compliant interaction behavior rather than the large, potentially damaging forces a stiff position controller would generate attempting to reach `x_des` despite the physical obstruction.

### Choosing Impedance Parameters for Different Task Phases

| Task Phase | Suggested Stiffness $K_d$ | Suggested Damping $B_d$ | Rationale |
| --- | --- | --- | --- |
| Free-space approach motion | High (position-like) | Moderate | Precise positioning where no contact is expected |
| Contact/insertion tasks | Low-to-moderate, direction-dependent | Higher | Compliance to accommodate uncertainty in contact geometry, avoid excessive force |
| Human-robot physical collaboration | Low | Moderate-to-high | Safety priority — minimize force generated by unexpected human contact |
| Precision assembly with known geometry | High in constrained directions, low in others | Task-dependent | Selective compliance ("compliant axis" concept) matching task requirements per direction |

### Practical Implementation Considerations

**Key Points:**

- **Force sensing requirements:** full impedance/admittance control implementations generally require a force/torque sensor (commonly a 6-axis wrist-mounted sensor) for accurate contact force measurement; some simplified compliance schemes approximate force from motor current or joint torque estimates without a dedicated sensor, trading accuracy for reduced hardware cost and complexity.
- **Stability in contact with stiff or uncertain environments:** the combined dynamics of the impedance-controlled manipulator and the (possibly stiff, possibly uncertain) environment form a coupled system whose stability depends on both the chosen impedance parameters and the environment's own dynamic characteristics — very high environment stiffness combined with insufficiently conservative impedance parameters and non-negligible control loop delay is a recognized potential source of contact instability, motivating conservative parameter selection and adequate control loop bandwidth in practice. [Inference — this reflects a widely recognized general concern in interaction-control literature regarding coupled stability, though specific stability margins are system- and application-dependent.]
- **Variable impedance control:** an extension where the impedance parameters themselves are varied online (rather than fixed offline) based on task phase, sensed contact state, or other adaptive criteria — an active area of robotics research relevant to tasks requiring different compliance behavior across different phases of a single manipulation task. [Inference — variable/adaptive impedance control is a recognized extension area but represents additional complexity beyond the standard fixed-impedance formulation covered here.]

### Related Topics

- Operational Space Control
- Dynamics of Robotic Manipulators (Euler-Lagrange Formulation)
- Computed Torque Control
- Admittance Control
- Force/Torque Sensing for Contact Tasks
- Variable Impedance Control
- Redundancy Resolution and Null-Space Control