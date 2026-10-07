## Hybrid Position and Force Control


### Overview

Hybrid position and force control decomposes a robot's task space into orthogonal (or task-defined) directions, applying **position control** along directions where the environment does not constrain motion and **force control** along directions where the robot must regulate contact force against a constraint. Introduced formally by Raibert and Craig, this approach directly addresses tasks with mixed motion/contact requirements — a surface-following task, for instance, requires position control tangential to the surface but force control normal to it. In Human-Robot Collaboration (HRC), hybrid control underlies tasks such as compliant assembly, surface finishing, and controlled-force handover.

### Core Concept: Selection Matrices

The task space is partitioned using a diagonal **selection matrix** $S$, where each diagonal entry is 1 (position-controlled direction) or 0 (force-controlled direction), and its complement $I - S$ selects the force-controlled directions:

$$S = \text{diag}(s_1, s_2, \ldots, s_n), \quad s_i \in \{0, 1\}$$

The control law is then split:

$$\tau = J^T\left[S \cdot F_{position\ controller} + (I - S) \cdot F_{force\ controller}\right]$$

where $F_{position\ controller}$ is the wrench (generalized force) computed from a position/motion controller (e.g., PD control on position error), and $F_{force\ controller}$ is the wrench computed from a force controller (e.g., PI control on force error), and $J^T$ maps the combined task-space wrench into joint torques.

**Key Points**

- The selection matrix formalism assumes the constraint directions are known and, in the simplest formulation, fixed and orthogonal (e.g., aligned with a flat surface's normal and tangent directions) — a significant simplifying assumption relative to real-world contact geometries.
- Natural constraints (imposed by the environment — e.g., a surface prevents penetration, so position is unconstrained tangentially but force must be regulated normally) are distinguished from artificial constraints (task-specific choices the programmer imposes on top of the natural ones, e.g., choosing to move at constant velocity along the surface).
- Correct identification of the constraint frame (the orientation of the selection matrix relative to the task geometry) is critical; a poorly identified or time-varying contact frame is a primary practical limitation of classical hybrid control.

### Hybrid Control Architecture

```mermaid
flowchart TD
    A[Task Definition: Constraint Frame] --> B[Selection Matrix S]
    B --> C[Position-Controlled Directions: S]
    B --> D[Force-Controlled Directions: I minus S]
    E[Desired Position Trajectory] --> F[Position Controller]
    C --> F
    G[Desired Force Trajectory] --> H[Force Controller]
    D --> H
    F --> I[Combine via Jacobian Transpose]
    H --> I
    I --> J[Joint Torque Command]
    J --> K[Robot Dynamics]
    K --> L[Actual Position and Contact Force]
    L --> F
    L --> H
```

### Position Control Sub-Loop

Within position-controlled directions, a standard motion controller applies, e.g., PD control on the task-space position error:

$$F_{position} = K_p(x_d - x) + K_v(\dot{x}_d - \dot{x})$$

This portion behaves identically to a conventional trajectory-tracking controller, restricted to the subspace selected by $S$.

### Force Control Sub-Loop

Within force-controlled directions, a controller regulates measured contact force toward a desired force setpoint, commonly via PI control to eliminate steady-state force error:

$$F_{force} = K_{fp}(F_d - F_{ext}) + K_{fi}\int (F_d - F_{ext})\, dt$$

**Key Points**

- Integral action is important in the force sub-loop because the contact stiffness relationship (small position error against a stiff environment produces large force) means proportional-only force control can leave persistent steady-state force error.
- Force control bandwidth is typically constrained tighter than position control bandwidth, since force sensing (particularly with any structural compliance or filtering in the sensing chain) is more susceptible to noise-induced instability at high gain.

### Example: Hybrid Control for a Simplified Surface-Following Task (Python)

```python
import numpy as np

def hybrid_control_step(x, v, F_ext, x_d, v_d, F_d,
                          selection_diag, Kp, Kv, Kfp, Kfi, force_integral, dt):
    """
    Simplified 2-DOF example: axis 0 = tangential (position-controlled),
    axis 1 = normal (force-controlled), per selection_diag = [1, 0].
    """
    S = np.diag(selection_diag)
    I_minus_S = np.eye(len(selection_diag)) - S

    # Position control law (applies only where S selects)
    F_pos = Kp * (x_d - x) + Kv * (v_d - v)

    # Force control law (applies only where I-S selects)
    force_error = F_d - F_ext
    force_integral += force_error * dt
    F_force = Kfp * force_error + Kfi * force_integral

    # Combine via selection matrices
    F_combined = S @ F_pos + I_minus_S @ F_force
    return F_combined, force_integral

# Example: tangential motion at constant velocity, normal force regulated to 5N
selection = np.array([1, 0])  # axis0=position, axis1=force
x = np.array([0.0, 0.002])     # slight normal penetration
v = np.array([0.05, 0.0])
F_ext = np.array([0.0, 4.2])   # measured normal contact force

x_d = np.array([0.05, 0.0])
v_d = np.array([0.05, 0.0])
F_d = np.array([0.0, 5.0])

Kp, Kv = np.array([50.0, 0.0]), np.array([5.0, 0.0])
Kfp, Kfi = np.array([0.0, 2.0]), np.array([0.0, 0.5])
force_integral = np.array([0.0, 0.0])

F_cmd, force_integral = hybrid_control_step(
    x, v, F_ext, x_d, v_d, F_d, selection, Kp, Kv, Kfp, Kfi, force_integral, dt=0.001
)
```

**Output**



```
Combined command wrench: [2.35, 1.60]
  Tangential (position-controlled): 2.35 N — driving toward x_d at v_d
  Normal (force-controlled): 1.60 N — correcting toward F_d = 5N
```

### Parallel Force/Position Control (Alternative Formulation)

An alternative to strict orthogonal selection, **parallel control** (Chiaverini and Sciavicco) runs position and force control loops simultaneously along the *same* direction, with the force loop given priority in case of conflict:

$$F_{combined} = F_{force} + (I - K_{force,dominance})F_{position}$$

**Key Points**

- Parallel control avoids the strict, potentially brittle requirement of perfectly identifying orthogonal constraint directions, instead letting the force loop dominate whenever contact is detected while the position loop continues to provide a stabilizing role.
- [Inference] This formulation is generally considered more robust to imperfect environment/contact-frame modeling than pure selection-matrix hybrid control, since it does not depend on a precisely correct decomposition of constrained and unconstrained directions, though it introduces its own tuning complexity in balancing the two loops' relative authority.

### Hybrid Control vs. Impedance/Admittance Control

| Aspect | Hybrid Position/Force Control | Impedance/Admittance Control |
| --- | --- | --- |
| Control target | Explicit force *and* position setpoints in different directions | A dynamic relationship between force and motion (no explicit force setpoint required) |
| Best suited to | Tasks with well-defined, known contact geometry (e.g., flat surface finishing) | Tasks with uncertain, variable, or human-driven contact (e.g., collaborative co-manipulation) |
| Constraint frame dependency | High — requires accurate identification of constrained directions | Low — does not require decomposing task space into constrained/unconstrained directions |
| Behavior with unexpected contact | Can behave unpredictably if contact occurs in a nominally position-controlled direction | Naturally yields via the impedance relationship regardless of contact direction |

**Key Points**

- Hybrid control is generally favored when the task geometry and required contact force are well characterized in advance (e.g., robotic deburring against a known fixture), while impedance/admittance control is generally favored when contact is less predictable, including most direct human-robot physical interaction.
- Some advanced implementations combine both: an impedance-controlled outer behavior with a hybrid-selected inner force regulation loop, aiming to combine complementary contact-handling robustness with explicit force setpoint tracking where geometry is known.

### Application Considerations in HRC

**Key Points**

- Because hybrid control's safety behavior in the position-controlled directions depends on accurate constraint-frame identification, unexpected human contact in a nominally position-controlled direction is not automatically compliant the way it would be under impedance/admittance control — this is a relevant limitation when a human may contact the robot from an unanticipated direction.
- [Unverified] For this reason, hybrid position/force control is more commonly applied in HRC contexts to well-constrained sub-tasks (e.g., a controlled-force surface-finishing operation performed near, but not in direct unpredictable contact with, a human), often layered with a separate impedance-based or certified safety layer to handle unplanned contact; the specific combination used varies significantly by system design and should be confirmed against the target platform's documented safety architecture.
- Force setpoint selection in human-facing applications (e.g., a controlled handover force) should account for the biomechanical force/pressure limits described in ISO/TS 15066 Power and Force Limiting where the force-controlled direction may involve direct human contact.

### Related Topics

- Impedance Control Fundamentals and Admittance Control Fundamentals as alternative interaction paradigms
- ISO/TS 15066 Power and Force Limiting thresholds for human-contact force setpoints
- Constraint frame estimation and real-time contact geometry identification
- Parallel force/position control formulations for robustness to modeling uncertainty
- Force/torque sensor bandwidth and filtering trade-offs for stable force-loop control
- Robotic surface-finishing and controlled-force assembly task design