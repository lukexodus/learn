## Admittance Control

### Overview

Admittance control is an interaction-control architecture that achieves compliant, safe robot behavior during contact by inverting the causal structure used in direct impedance control: rather than commanding torque directly from a position error to produce a force response, admittance control measures the external contact force and computes a corresponding **modified position (or velocity) trajectory**, which is then tracked by an inner, typically stiff, position controller. This structural difference makes admittance control the natural choice for manipulators built around stiff, high-gear-ratio, position-controlled actuators — precisely the actuator category most common in traditional industrial robots — where direct torque control is often impractical or unavailable.

### The Causal Structure: Admittance vs. Impedance

```mermaid
flowchart TD
    A["Impedance Control"] --> A1["Input: position/motion"]
    A1 --> A2["Output: force (computed from position error)"]
    B["Admittance Control"] --> B1["Input: force (measured via sensor)"]
    B1 --> B2["Output: position/motion (computed from force via admittance model)"]
```

**Key Points:**

- **Impedance control** takes motion (position error) as input and generates force as output — it is fundamentally a torque-level control law requiring the actuator to accept and accurately realize a computed torque/force command.
- **Admittance control** takes force (measured via a force/torque sensor) as input and generates a modified motion command as output — the control law itself operates at the level of trajectory modification, which is then handed to an inner position controller for execution, meaning the actuator only ever needs to be commanded in position mode.
- This inversion is why admittance control is frequently described as the "dual" of impedance control: both aim to realize the same underlying target mechanical impedance relationship between end-effector motion and contact force, but through structurally opposite causal implementations.

### The Admittance Model

The desired dynamic relationship — mathematically the same target impedance equation used in impedance control — is here solved in the opposite causal direction, for position given force:

$$M_d\ddot{\mathbf{x}}_c + B_d\dot{\mathbf{x}}_c + K_d\mathbf{x}_c = \mathbf{F}_{ext}$$

where $\mathbf{x}_c$ is the **compliance offset** (a correction added to the originally planned/desired trajectory), $\mathbf{F}_{ext}$ is the measured external contact force, and $M_d, B_d, K_d$ are the desired apparent mass, damping, and stiffness, chosen exactly as in impedance control. Solving this equation online for $\mathbf{x}_c(t)$ (given the measured $\mathbf{F}_{ext}(t)$) and adding it to the original planned trajectory $\mathbf{x}_{planned}$ produces the modified position command:

$$\mathbf{x}_{cmd}(t) = \mathbf{x}_{planned}(t) + \mathbf{x}_c(t)$$

which is then tracked by an inner position controller (in joint space, after inverse kinematics, or directly in task space via operational space control).

### Admittance Control Architecture

```mermaid
flowchart LR
    A["Force/Torque Sensor: measures F_ext"] --> B["Admittance Model: Md*xc_ddot + Bd*xc_dot + Kd*xc = F_ext"]
    B --> C["Solve for compliance offset x_c(t)"]
    D["Planned trajectory x_planned(t)"] --> E["x_cmd = x_planned + x_c"]
    C --> E
    E --> F["Inner Position Controller (stiff, typically joint-space or task-space)"]
    F --> G["Manipulator Actuators"]
    G -->|"contact with environment"| A
```

**Key Points:**

- The **inner position controller** in this architecture is typically the manipulator's own native, factory-tuned, high-bandwidth position control loop (common on industrial robot controllers), meaning admittance control can often be implemented as an outer-loop addition to an existing position-controlled robot **without requiring access to or modification of the low-level torque control**, which is a significant practical advantage for retrofitting compliant behavior onto conventional industrial manipulators.
- The admittance model's differential equation must be integrated online at each control cycle (analogous to numerically integrating any second-order ODE) to produce the compliance offset trajectory — a computationally modest requirement compared to full dynamics-model-based impedance control, since admittance control does not require evaluating the manipulator's own inertia/Coriolis/gravity terms as part of the compliance calculation itself.

### Worked Example: Admittance Control Simulation

```python
import numpy as np

# Admittance parameters (desired virtual mass-spring-damper)
Md, Bd, Kd = 2.0, 15.0, 30.0

dt = 0.001
T = 3.0
steps = int(T/dt)

# Planned (nominal) trajectory: a fixed target position
x_planned = 1.0

# Environment: contact surface with given stiffness, starting at a specific position
env_start_position = 0.6
env_stiffness = 800.0

# Compliance offset state
xc = 0.0
xc_dot = 0.0

x_cmd_history = []
force_history = []

for k in range(steps):
    x_cmd = x_planned + xc

    # Measure external contact force at the CURRENT commanded/actual position
    # (idealized: assumes inner position controller tracks x_cmd exactly and instantaneously)
    F_ext = -env_stiffness * max(0.0, x_cmd - env_start_position)

    # Integrate the admittance model to update the compliance offset
    xc_ddot = (F_ext - Bd*xc_dot - Kd*xc) / Md
    xc_dot = xc_dot + dt*xc_ddot
    xc = xc + dt*xc_dot

    x_cmd_history.append(x_cmd)
    force_history.append(F_ext)

x_cmd_history = np.array(x_cmd_history)
force_history = np.array(force_history)

print(f"Planned (nominal) target position: {x_planned}")
print(f"Environment contact surface at: {env_start_position}")
print(f"Final commanded position (after compliance): {x_cmd_history[-1]:.4f}")
print(f"Final contact force: {force_history[-1]:.4f} N")
print(f"\nThe commanded position settles short of the nominal target,")
print(f"at the point where the admittance model's spring force balances")
print(f"the environment's reaction force -- analogous compliant behavior")
print(f"to the impedance control example, achieved via position-command modification.")
```

**Output** [behavior may vary with admittance parameters, environment stiffness, and the idealized assumption of perfect inner-loop tracking]: the commanded position typically settles at an equilibrium point short of the nominal planned target, where the admittance model's virtual spring force balances the environment's reaction force — producing qualitatively the same compliant, safe interaction behavior as the direct impedance control example, but computed here as a modification to the *position command* fed to an inner position loop, rather than as a directly computed joint torque.

### Admittance Control vs. Impedance Control

| Property | Impedance Control | Admittance Control |
| --- | --- | --- |
| Causal direction | Motion in → Force out | Force in → Motion out |
| Actuator requirement | Direct torque control, backdrivable | Stiff position control (common industrial default) |
| Requires manipulator dynamics model | Yes (operational-space $\Lambda,\mu,\mathbf{p}$ terms) | Not necessarily — can be a pure outer-loop addition |
| Natural fit for | Torque-controlled research/collaborative arms | Position-controlled industrial arms |
| Sensitivity to inner-loop bandwidth | N/A (is itself the innermost torque-generating loop) | Sensitive — inner position loop must be fast/stiff enough for the admittance model's assumptions to hold reasonably well |
| Retrofit-ability onto existing robot controllers | Generally requires torque-level access | Often implementable as a pure outer-loop wrapper around existing position control |

**Key Points:**

- Both approaches, correctly tuned, aim to realize the *same* underlying target mechanical impedance behavior at the end-effector — the choice between them in practice is often driven primarily by available actuator hardware and control-mode access, rather than a fundamental difference in achievable interaction behavior.
- **[Inference — general practice observation, not a strict rule]** Because most industrial robot controllers expose only a position (or velocity) command interface to end users rather than direct joint torque access, admittance control is often the only practically available option for adding compliant behavior to such systems without manufacturer-level access to the low-level control loop.

### Stability Considerations Specific to Admittance Control

**Key Points:**

- Because admittance control relies on an **inner position control loop** to actually execute the computed compliance offset, its overall interaction behavior depends on how well that inner loop tracks the (rapidly, force-dependent) changing position command — if the inner loop's bandwidth is not sufficiently fast relative to the admittance model's dynamics, the realized compliant behavior can deviate meaningfully from the theoretically intended $M_d,B_d,K_d$ model, and in extreme cases (very stiff environment combined with inadequate inner-loop bandwidth) can contribute to contact instability.
- This coupling between inner-loop bandwidth and outer admittance-loop stability is a distinguishing practical concern relative to direct impedance control, where no such separate inner position loop exists to introduce this additional dynamic coupling. [Inference — this reflects a recognized structural characteristic of admittance control's cascaded architecture, discussed generally in interaction-control literature, though specific stability margins depend on the particular inner-loop and environment characteristics.]

### Practical Applications

**Key Points:**

- **Retrofitting compliance onto industrial robots:** admittance control is widely used to add safe, compliant behavior (e.g., for human-robot collaborative tasks, or contact-sensitive assembly operations) to conventional stiff-position-controlled industrial manipulators without requiring torque-control-level hardware or firmware access.
- **Teleoperation and physical human guidance:** admittance control is a standard architecture for "lead-through" or hand-guiding programming modes, where a human physically moves the robot's end-effector and the admittance model translates the sensed guiding force into corresponding compliant motion.
- **Surface-following and polishing/finishing tasks:** where the environment's exact geometry is uncertain, admittance control's compliant position adjustment naturally accommodates small geometric variations while maintaining a target contact force profile through appropriate admittance parameter selection.

### Related Topics

- Impedance Control
- Operational Space Control
- Dynamics of Robotic Manipulators (Euler-Lagrange Formulation)
- Force/Torque Sensing for Contact Tasks
- Variable Impedance Control
- Independent Joint Control (as the typical inner position-loop implementation)
- Computed Torque Control