## Impedance and Force Control


### Overview

Impedance and force control address a fundamentally different control objective than the position-tracking focus of PID, pole placement, LQR, or MPC discussed previously: rather than (or in addition to) tracking a desired position trajectory, these approaches regulate the *dynamic relationship between motion and force* at the point of contact with the environment, or regulate contact force directly. This distinction is essential whenever a robot physically interacts with an uncertain or compliant environment — assembly tasks, human-robot physical interaction, legged locomotion contact, or any application where rigid position control could generate dangerously large forces upon unexpected contact.

### The Position-Control-in-Contact Problem

**Key Points**

- A pure position controller (PID or any of the position-tracking schemes discussed earlier) attempts to drive the end-effector to a commanded position regardless of resistance encountered — if the commanded position lies "inside" a rigid obstacle or workpiece surface, the controller will command increasing force/torque in an attempt to reach that (physically unreachable) target, potentially generating damaging contact forces or triggering safety-critical torque limits
- This is a fundamental mismatch: rigid position control is well-suited to free-space motion but poorly suited to any task requiring controlled, bounded interaction forces with an uncertain environment (uncertain in exact geometry, stiffness, or contact timing) — motivating an entirely different control paradigm for contact-rich tasks

### Impedance Control

**Key Points**

- Rather than tracking position directly, impedance control regulates the **dynamic relationship** between end-effector motion and the force exerted on (or by) the environment, emulating a virtual mechanical impedance (mass-spring-damper) at the end-effector:

$$F = M_d\ddot{e} + B_d\dot{e} + K_de$$

where $e = x_d - x$ is position error (desired minus actual), and $M_d, B_d, K_d$ are the desired (virtual) mass, damping, and stiffness of the emulated impedance — not necessarily related to the robot's actual physical inertia

- **Key insight**: impedance control does not directly command force or position alone; it commands the *relationship* between them. In free space (no contact), the robot behaves as if position-controlled (tracking $x_d$ with dynamics governed by $M_d, B_d, K_d$); upon contact, the same control law naturally produces a bounded, compliant response to the encountered force, rather than an unbounded position-tracking effort
- Lower $K_d$ (virtual stiffness) produces more compliant behavior — larger position deviations are tolerated for a given contact force, appropriate for uncertain-environment tasks or safety-critical human interaction; higher $K_d$ approaches stiff position-control-like behavior, appropriate when precise positioning matters more than compliance

### Admittance Control (Dual Formulation)

**Key Points**

- **Admittance control** inverts the causal relationship: rather than commanding force as a function of position error (impedance), it measures contact force (via a force/torque sensor) and computes a *position* command as the output of the virtual mass-spring-damper dynamics driven by that measured force
- **Practical distinction**: impedance control is naturally suited to robots with accurate torque control at the joint level (directly commanding the force-generating behavior); admittance control is often preferred for robots with only accurate position/velocity control available, using measured force to modulate a position reference rather than requiring direct torque control fidelity
- [Inference] The choice between impedance and admittance control in a given implementation often depends more on the available actuator/sensing hardware characteristics (torque-controllable actuators favor impedance; stiff position-controlled robots with force sensing favor admittance) than on task requirements alone, though task characteristics can also inform the choice

### Impedance vs. Admittance Control Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320">
\<style\>
.node { fill: #eef3fb; stroke: #4a6fa5; stroke-width: 1.5; }
.env { fill: #f8d7da; stroke: #c62828; stroke-width: 1.5; }
.label { font-family: sans-serif; font-size: 12px; fill: #222; }
.hdr { font-family: sans-serif; font-size: 13px; fill: #b8860b; font-weight: bold; }
\</style\>
<text class="hdr" x="20" y="30">Impedance Control</text>

<rect class="node" x="20" y="45" width="140" height="45" />

<text class="label" x="90" y="72" text-anchor="middle">Position error e</text>

<rect class="node" x="220" y="45" width="140" height="45" />

<text class="label" x="290" y="72" text-anchor="middle">Md,Bd,Kd → F</text>

<rect class="env" x="420" y="45" width="140" height="45" />

<text class="label" x="490" y="72" text-anchor="middle">Environment</text>

<line x1="160" y1="67" x2="220" y2="67" stroke="#555" stroke-width="1.5" marker-end="url(#im)" />
<line x1="360" y1="67" x2="420" y2="67" stroke="#555" stroke-width="1.5" marker-end="url(#im)" />

<text class="hdr" x="20" y="150">Admittance Control</text>

<rect class="env" x="20" y="165" width="140" height="45" />

<text class="label" x="90" y="192" text-anchor="middle">Measured Force F</text>

<rect class="node" x="220" y="165" width="140" height="45" />

<text class="label" x="290" y="192" text-anchor="middle">Md,Bd,Kd → x_cmd</text>

<rect class="node" x="420" y="165" width="140" height="45" />

<text class="label" x="490" y="192" text-anchor="middle">Position controller</text>

<line x1="160" y1="187" x2="220" y2="187" stroke="#555" stroke-width="1.5" marker-end="url(#im)" />
<line x1="360" y1="187" x2="420" y2="187" stroke="#555" stroke-width="1.5" marker-end="url(#im)" />
</svg>

### Pure Force Control (Hybrid Position/Force Control)

**Key Points**

- In tasks where the environment's geometric constraint is well-known (e.g., a flat surface at a known location), **hybrid position/force control** explicitly decomposes the task space into directions requiring position control (e.g., tangential motion along a surface) and directions requiring force control (e.g., normal force pressing into the surface), applying the appropriate control law independently along each decomposed direction
- This differs from impedance control in requiring more explicit, accurate knowledge of the constraint geometry (to correctly decompose which directions are force-controlled versus position-controlled) — impedance control's more implicit compliance handles unknown or uncertain contact geometry more gracefully, at the cost of not directly guaranteeing a specific commanded force magnitude the way explicit force control can

### Impedance Control Law with Feedforward Dynamics Compensation

**Key Points**

- Practical implementations commonly augment the basic impedance control law with feedforward dynamic compensation terms (gravity, Coriolis/centrifugal, as derived from the manipulator dynamics equation), computed via inverse dynamics, so the *virtual* impedance behavior is not corrupted by the robot's own physical dynamics needing to be simultaneously fought by the same feedback terms

$$\tau = J^T\left[M_d\ddot{e} + B_d\dot{e} + K_de\right] + \hat{C}(q,\dot{q})\dot{q} + \hat{G}(q)$$

where $J^T$ maps the desired virtual end-effector force/torque into joint torques (via the Jacobian transpose relationship), and $\hat{C}, \hat{G}$ are model-based feedforward compensation terms

### Impedance Control Free-Space vs. Contact Behavior

```mermaid
flowchart TD
    A[Impedance control law active] --> B{End-effector in contact with environment?}
    B -->|No: free space| C[Behaves like virtual mass-spring-damper tracking x_d]
    B -->|Yes: contact| D[Environment force enters position error dynamics]
    D --> E[End-effector settles at equilibrium where virtual spring force balances contact force]
    E --> F[Contact force naturally bounded by Kd times deviation, not unbounded]
    C --> G[Smooth transition to contact without control mode switching]
    F --> G
```

### Practical Considerations

- **Stability with environment interaction**: the stability of an impedance-controlled system in contact depends jointly on the chosen virtual impedance parameters ($M_d, B_d, K_d$) and the (often uncertain) environment's own stiffness/damping characteristics; [Inference] excessively high virtual stiffness combined with a very stiff physical environment can produce closed-loop instability or unwanted oscillation ("contact chatter"), though the specific stability boundary depends on sampling rate, sensor noise, and the actual environment properties, which are not always known precisely in advance
- **Safety-critical human interaction**: impedance/admittance control (with appropriately low stiffness/damping) is a standard approach for collaborative robots operating near or in contact with humans, since the bounded, compliant force response provides an inherent safety property that rigid position control cannot offer — a key reason for its adoption in collaborative robotics beyond pure task-performance considerations
- **Sensing requirements**: accurate impedance control benefits significantly from either direct joint torque sensing (allowing accurate computation of the force/torque term in the control law) or a dedicated end-effector force/torque sensor (particularly important for admittance control, which explicitly requires measured contact force as its input); implementations lacking such sensing must rely on estimated contact force (e.g., via current/torque estimation from motor models), generally with reduced accuracy and bandwidth

### Example

For a robot arm performing a peg-in-hole insertion task with uncertain hole location:

1. The arm is commanded toward the nominal (approximately known but not perfectly accurate) hole position using impedance control with moderate stiffness $K_d$ and appropriate damping $B_d$ to avoid oscillation
2. As the peg contacts the hole's chamfer/edge (rather than perfectly aligning), the impedance control law naturally produces a compliant response — the peg deflects along the edge under the resulting contact force rather than jamming or generating excessive force, since the control law is regulating the force-position relationship rather than rigidly enforcing the (slightly incorrect) commanded position
3. This compliant behavior allows the peg to naturally settle into proper alignment as it slides along the chamfer under the guidance of the physical contact forces, a task that would be substantially more difficult or damage-prone under pure rigid position control given the position uncertainty

### Conclusion

Impedance and force control address the fundamentally distinct requirements of physical interaction tasks, regulating the dynamic relationship between motion and contact force (impedance/admittance) or explicitly decomposing task directions into position- and force-controlled subspaces (hybrid control), rather than pursuing pure position tracking regardless of encountered resistance. The choice between impedance, admittance, and hybrid force control approaches depends on available sensing/actuation hardware, the accuracy of known contact/constraint geometry, and safety requirements — with compliant impedance-based approaches being particularly important wherever environment uncertainty or human proximity make rigid position control operationally unsuitable or unsafe.

### Related Topics

- Contact and friction modeling (environment force interaction)
- Rigid body dynamics fundamentals (feedforward compensation terms)
- Series elastic actuators and compliant actuation hardware
- Whole-body control for legged/mobile manipulation with contact
- Classical feedback control and PID tuning (underlying position/velocity loops)
- Force/torque sensing for manipulation
- Collaborative robotics and human-robot physical interaction safety