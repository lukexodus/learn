## Force and Hybrid Position-Force Control

### Overview

Force control regulates the contact force a manipulator's end-effector exerts on its environment, either as the sole control objective or in combination with position control along different task directions. **Hybrid position-force control**, introduced by Raibert and Craig, is the standard architectural framework for the latter case: it partitions the task space into orthogonal directions controlled by position and directions controlled by force, based on the geometric constraints imposed by the contact task itself, and applies the appropriate control law independently along each set of directions.

### Motivation: Why Partition Position and Force Control?

**Key Points:**

- Many contact tasks have a natural geometric structure in which motion is **kinematically constrained** in some directions by contact with a rigid environment (e.g., a peg sliding along the inside surface of a hole cannot move further into the surface, only along it), while remaining **free** in other directions.
- In the constrained directions, commanding position directly is physically meaningless or dangerous (the environment prevents that motion, so a position controller would generate large, potentially damaging forces trying to achieve an unachievable position) — force control is the natural and safe choice in these directions.
- In the free directions, force control is often poorly defined (there may be no meaningful contact force to regulate, since the end-effector is not constrained against anything in that direction) — position control is the natural and effective choice here.
- Hybrid control formalizes this intuition: rather than choosing a single control law compromise for the whole task space, it explicitly separates the task space into position-controlled and force-controlled subspaces based on the task's contact geometry, and applies dedicated control laws to each.

### The Natural and Artificial Constraint Framework

Hybrid control formalizes task specification using **natural constraints** (imposed by the task geometry/environment itself, not chosen by the designer) and **artificial constraints** (chosen by the designer/task planner to specify desired behavior within the freedom the natural constraints allow).

```mermaid
flowchart TD
    A["Task Geometry / Contact Constraints"] --> B["Natural Constraints"]
    B --> B1["Directions where environment constrains motion → force must be specified there"]
    B --> B2["Directions where environment allows free motion → position must be specified there"]
    A --> C["Artificial Constraints"]
    C --> C1["Desired position values in the free (position-controlled) directions"]
    C --> C2["Desired force values in the constrained (force-controlled) directions"]
```

**Key Points:**

- For example, in a peg-in-hole insertion task, the environment naturally constrains motion perpendicular to the hole's axis (once inserted) — so force must be regulated in those perpendicular directions to avoid excessive contact force, while position (or velocity) along the hole's axis remains free and can be directly commanded to achieve insertion depth.
- This natural/artificial constraint framework provides a systematic, task-geometry-driven method for deciding, for each task-space direction, whether position or force control is the physically appropriate choice — rather than an arbitrary or ad hoc partitioning.

### The Selection Matrix

The partitioning between position-controlled and force-controlled directions is formalized using a diagonal **selection matrix** $S$ (in a task-appropriate coordinate frame, often aligned with the contact surface geometry):

$$S = \text{diag}(s_1, s_2, \dots, s_6), \quad s_i \in \{0,1\}$$

where $s_i=1$ indicates direction $i$ is position-controlled, and $s_i=0$ indicates direction $i$ is force-controlled (with $I-S$ correspondingly selecting the force-controlled complement).

```mermaid
flowchart LR
    A["Task-Space Error/Force Signals"] --> B["Selection Matrix S"]
    B --> C["Position-Controlled Subspace: S*e_x"]
    B --> D["Force-Controlled Subspace: (I-S)*e_F"]
    C --> E["Position Control Law"]
    D --> F["Force Control Law"]
    E --> G["Combined Command"]
    F --> G
```

**Key Points:**

- The selection matrix is typically defined in a **task/constraint frame** aligned with the local contact geometry (e.g., aligned with a hole's axis or a surface's normal direction) rather than a fixed world or base frame, since the natural constraint directions are determined by the local contact geometry, which may not align with any fixed global reference frame.
- For a task where the constraint geometry changes over time (e.g., a curved surface-following task), the selection matrix itself must be updated online to track the changing local constraint frame — a nontrivial requirement for tasks with complex or time-varying contact geometry.

### Hybrid Control Law

Building on the operational-space control framework, the hybrid control force command combines the position-controlled and force-controlled contributions:

$$\mathbf{F} = S\mathbf{F}_{position}(\mathbf{e}_x,\dot{\mathbf{e}}_x) + (I-S)\mathbf{F}_{force}(\mathbf{e}_F,\mathbf{F}_{ext})$$

where $\mathbf{F}_{position}$ is typically a standard operational-space PD/computed-torque-style position control term, and $\mathbf{F}_{force}$ is typically a PI (proportional-integral) force control term:

$$\mathbf{F}_{force} = K_{fp}\mathbf{e}_F + K_{fi}\int\mathbf{e}_F\,dt, \quad \mathbf{e}_F = \mathbf{F}_{d} - \mathbf{F}_{ext}$$

with $\mathbf{F}_d$ the desired contact force and $\mathbf{F}_{ext}$ the measured contact force (via a wrist-mounted force/torque sensor).

**Key Points:**

- **Integral action in the force loop** is standard practice, since achieving zero steady-state force tracking error against an environment of unknown or uncertain stiffness generally requires integral action, analogous to why integral action is needed in position control to reject constant disturbances — here the relevant "disturbance" is uncertainty in the environment's force-response characteristics.
- The position-controlled and force-controlled control laws operate **simultaneously and independently** within their respective selected subspaces, with the selection matrix ensuring no direction is subject to conflicting position and force commands at once.

### Worked Example: 1-DOF Force Control Along a Constrained Direction

Simplified illustration of force control (as the force-controlled component of a hybrid scheme) along a single constrained direction, regulating contact force against a compliant environment:

```python
import numpy as np

# Force control gains
Kfp, Kfi = 0.5, 2.0

# Environment model (contact surface with stiffness)
env_stiffness = 1000.0
env_surface_position = 0.5

# Desired contact force
F_desired = 10.0  # Newtons

dt = 0.001
T = 2.0
steps = int(T / dt)

x = 0.6  # start already in contact, slightly past the surface
integral_error = 0.0

F_history = []
x_history = []

for k in range(steps):
    F_ext = env_stiffness * max(0.0, x - env_surface_position)
    e_F = F_desired - F_ext
    integral_error += e_F * dt

    # PI force control law computes a velocity command (common in force-controlled
    # directions, since directly commanding position from a force error is less natural)
    v_cmd = Kfp * e_F + Kfi * integral_error

    x = x + dt * v_cmd

    F_history.append(F_ext)
    x_history.append(x)

print(f"Desired contact force: {F_desired} N")
print(f"Final contact force: {F_history[-1]:.4f} N")
print(f"Final position: {x_history[-1]:.4f}")
print(f"\nThe force controller adjusts position (and thus penetration depth)")
print(f"to drive the measured contact force toward the desired setpoint,")
print(f"using integral action to eliminate steady-state force error.")
```

**Output** [behavior may vary with gain selection and environment stiffness]: the PI force controller typically drives the measured contact force toward the desired setpoint by adjusting the commanded position (penetration depth against the compliant environment), with the integral term eliminating steady-state force tracking error — illustrating the force-controlled-direction component that would be combined, via the selection matrix, with an independent position-controlled-direction component in a full hybrid control implementation.

### Hybrid Control vs. Impedance/Admittance Control

| Property | Hybrid Position-Force Control | Impedance/Admittance Control |
| --- | --- | --- |
| Control objective per direction | Explicitly position OR force (binary partition via selection matrix) | Dynamic relationship between position and force (neither purely commanded) |
| Requires explicit task-geometry analysis | Yes — natural/artificial constraint identification | Less explicit — impedance parameters chosen per task phase, not necessarily tied to a formal constraint decomposition |
| Best suited for | Tasks with well-defined, identifiable geometric constraints (peg-in-hole, surface following with known geometry) | Tasks with uncertain contact geometry, safety-critical human interaction, general compliant behavior |
| Force sensing requirement | Yes, in force-controlled directions | Yes, for direct force feedback in impedance control; admittance control also requires it |
| Handles transition between free motion and contact | Requires switching/redefining the selection matrix at the transition | Naturally handles the transition via the continuous impedance relationship (no explicit switching required) |

**Key Points:**

- **[Inference — general comparative framing common in manipulation control literature]** Hybrid position-force control is generally considered more directly suited to tasks where the contact geometry is well understood and can be explicitly modeled (enabling a principled selection matrix design), while impedance/admittance control is generally considered more robust to unknown or uncertain contact geometry, since it does not require an explicit a priori decomposition into constrained and free directions.
- Some manipulation control architectures combine elements of both approaches — for instance, using impedance control's compliant force-position relationship *within* a hybrid framework's position-controlled or force-controlled subspaces, rather than treating the two paradigms as mutually exclusive. [Inference — hybrid impedance formulations are a recognized extension in the literature, representing additional complexity beyond the baseline architectures covered here.]

### Practical Considerations

**Key Points:**

- **Selection matrix definition and frame alignment:** correctly defining $S$ requires accurate knowledge (or online estimation) of the local contact/constraint geometry; misalignment between the assumed constraint frame and the true contact geometry can result in inappropriate position commands being applied in what is actually a constrained direction (or vice versa), a well-known practical failure mode of hybrid control implementations relying on inaccurate geometric assumptions.
- **Transitions between free motion and contact:** the approach phase (before contact) is naturally a pure position-control problem (no meaningful force-controlled directions yet exist), and the transition to a hybrid or force-controlled scheme upon contact detection requires careful handling to avoid a discontinuous or destabilizing control-law switch at the moment of contact — commonly addressed via smooth blending or explicit contact-detection logic that only activates force control once contact is confirmed.
- **Force/torque sensor requirements:** as with impedance and admittance control, hybrid position-force control generally requires a dedicated force/torque sensor (commonly wrist-mounted) for the force-controlled directions, since accurate force measurement is fundamental to the force control law's performance.

### Related Topics

- Impedance Control
- Admittance Control
- Operational Space Control
- Force/Torque Sensing for Contact Tasks
- Kinematics Review for Control Context (constraint frame determination)
- Dynamics of Robotic Manipulators (Euler-Lagrange Formulation)
- Contact-Rich Manipulation and Assembly Task Planning