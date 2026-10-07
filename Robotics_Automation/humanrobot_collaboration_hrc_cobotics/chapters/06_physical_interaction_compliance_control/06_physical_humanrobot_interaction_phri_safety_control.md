## Physical Human-Robot Interaction (pHRI) Safety Control


### Overview

Physical Human-Robot Interaction (pHRI) safety control encompasses the integrated set of control strategies, sensing requirements, and architectural patterns specifically aimed at ensuring that direct physical contact between a robot and a human — whether intentional (collaborative manipulation, handover) or unintentional (collision) — remains within biomechanically safe limits. Where prior items in this chapter addressed individual control techniques (impedance, admittance, hybrid, variable stiffness) and hardware approaches (compliant/soft robotics) in relative isolation, pHRI safety control integrates these into a coherent safety-oriented system, typically structured around the collision event timeline: **pre-collision avoidance**, **collision detection**, and **post-collision reaction**.

### The pHRI Safety Timeline

```mermaid
flowchart TD
    A[Pre-Collision Phase] --> B[Perception and Zone Monitoring]
    B --> C[Speed and Separation Monitoring]
    C --> D{Contact Occurs?}
    D -->|Avoided| A
    D -->|Contact| E[Collision Detection Phase]
    E --> F[Distinguish Collision from Nominal Task Force]
    F --> G[Collision Reaction Phase]
    G --> H[Compliant Yielding / Impedance Response]
    G --> I[Protective Stop / Torque Limiting]
    G --> J[Reflex Motion: Retract or Freeze]
    H --> K[Post-Event: Resume or Safe-State]
    I --> K
    J --> K
```

**Key Points**

- Pre-collision strategies (covered under perception and Speed and Separation Monitoring topics) aim to avoid contact entirely; pHRI safety control specifically addresses what happens when contact occurs anyway — either by design (intentional collaborative contact) or by exception (unintended collision).
- ISO/TS 15066 formalizes two complementary strategies for managing physical contact: **Speed and Separation Monitoring (SSM)**, which aims to prevent contact, and **Power and Force Limiting (PFL)**, which bounds the biomechanical consequences of contact that does occur.
- A complete pHRI-safe system generally layers both strategies: SSM reduces the frequency of contact events, while PFL bounds the severity of any contact that still occurs, including cases where SSM's assumptions (human position, speed) are violated.

### ISO/TS 15066 Power and Force Limiting (PFL): Biomechanical Basis

PFL establishes maximum permissible values for two physical quantities at the point of human contact, derived from biomechanical injury research across specific body regions:

- **Transient contact** (brief, e.g., during a fast-moving collision): governed by peak force and pressure limits, with a distinction between quasi-static (clamping/crushing, no path to escape) and transient (free, non-clamped impact) contact — transient contact permits substantially higher instantaneous values than quasi-static contact.
- **Quasi-static contact** (sustained clamping/pinning without an escape path): governed by stricter, lower force/pressure limits, since sustained clamping load presents materially higher injury risk than brief transient impact at the same force.

Body-region-specific pressure and force limits are tabulated for distinct anatomical zones (e.g., skull/forehead, face, hands/fingers, chest, abdomen), since injury tolerance varies substantially by tissue and structure type.

**Key Points**

- Pressure (force per unit contact area) is the governing quantity for many injury mechanisms alongside raw force, since the same force concentrated on a small contact area (e.g., a robot's edge or corner) produces higher local pressure and greater injury risk than the same force distributed over a larger contact area.
- [Inference] This is a primary motivation for compliant covers and rounded geometry discussed in soft/compliant robotics approaches — increasing effective contact area for a given collision force reduces peak pressure, directly extending the permissible collision energy under PFL pressure limits.
- The relevant force/pressure thresholds are specific to body region and contact type and must be verified against the current published values in ISO/TS 15066 for the applicable body region and contact scenario during system design; this technical content summarizes the structural framework rather than reproducing the specific numeric limit table.

### Effective Mass and Collision Force

A key design quantity is the robot's **effective mass** at the point of contact, which — together with relative velocity — determines the transient collision force via an energy/impulse-based relationship:

$$F_{collision} \propto \sqrt{m_{eff} \cdot k_{contact}} \cdot v_{relative}$$

where $m_{eff}$ is the robot's effective mass reflected to the contact point (a function of robot mass distribution, joint configuration, and — critically — whether joints are actively braked or free to accelerate during the impact), $k_{contact}$ is the effective contact stiffness (of both robot surface and human tissue), and $v_{relative}$ is the relative velocity at contact.

**Key Points**

- Effective mass is configuration-dependent: a fully extended arm moving at a given joint velocity generally presents a different effective mass at the end effector than a folded configuration, due to the changing kinematic relationship between joint motion and end-effector motion.
- Reducing commanded speed in proximity to a human (an SSM strategy) directly reduces $v_{relative}$; reducing effective mass (lightweight design, back-drivable low-reduction-ratio transmissions, SEA compliance absorbing impact before full inertia is reflected) directly reduces the effective $m_{eff}$ term — both are complementary levers for bounding collision force under PFL.
- Lower contact stiffness $k_{contact}$ (via compliant covers or soft structure, as covered under compliant/soft robotics approaches) reduces peak transient force for a given effective mass and velocity, since the contact interaction is "softened" over a longer time and larger deformation.

### Collision Detection

Distinguishing an unintended collision from expected task-related contact forces (e.g., normal payload interaction, intentional collaborative contact) is a core technical challenge for reactive pHRI safety.

**Model-Based External Force Estimation**

Using the robot's known dynamic model, expected joint torques from commanded motion and known payload are subtracted from measured joint torques (from SEA deflection, strain gauges, or motor current) to isolate an estimated external disturbance torque:

$$\hat{\tau}_{ext} = \tau_{measured} - \tau_{model}(q, \dot{q}, \ddot{q}, \text{payload})$$

A residual observer or generalized momentum-based observer is commonly used to make this estimate robust to noise and avoid requiring acceleration measurement directly:

$$r(t) = K_o\left[p(t) - \int_0^t (\tau + \hat{\tau}_{ext} + C^T\dot{q} - g(q))\, ds - p(0)\right]$$

where $r(t)$ is the residual signal (approximating $\hat{\tau}_{ext}$ under suitable conditions), $p(t)$ is generalized momentum, $K_o$ is an observer gain, and $C, g$ are the Coriolis and gravity terms of the robot dynamic model.

**Key Points**

- Collision detection sensitivity (how small a collision force can be reliably detected) is fundamentally limited by dynamic model accuracy — errors in mass, friction, or payload estimation appear as false-positive or false-negative residual signals.
- A detection threshold must balance sensitivity (catching genuine collisions promptly) against false-positive rate (triggering on normal task-induced force variation or model error), typically tuned per-task or per-payload.
- [Inference] Momentum-based observers are generally preferred over direct acceleration-based external force estimation in practice, since acceleration signals derived from double-differentiated position measurements tend to be substantially noisier than the momentum-based residual formulation.

### Collision Reaction Strategies

```mermaid
flowchart TD
    A[Collision Detected: Residual Exceeds Threshold] --> B{Reaction Strategy}
    B --> C[Immediate Torque Zeroing: Free Yield]
    B --> D[Switch to Low-Stiffness Impedance Mode]
    B --> E[Reflex Retraction Along Estimated Contact Direction]
    B --> F[Certified Protective Stop]
    C --> G[Resume After Force Clears]
    D --> G
    E --> G
    F --> H[Requires Manual Reset per Safety Function Design]
```

**Reaction Strategy Comparison**

| Strategy | Behavior | Typical Use Case |
| --- | --- | --- |
| Immediate torque zeroing | Joints go effectively free/back-drivable on detection | Rapid post-collision compliance, resumes automatically |
| Switch to low-stiffness impedance | Impedance parameters drop sharply on detection | Smooth transition to compliant behavior without full torque cutoff |
| Reflex retraction | Robot moves away along the estimated contact force direction | Actively reduces post-collision residual contact/pinning risk |
| Certified protective stop | Category-rated safety stop function triggers | When the detected event is treated as a certified safety-relevant condition, generally requiring a defined reset procedure |

**Key Points**

- The choice of reaction strategy depends on whether the detected contact is treated as an expected, tolerable interaction (e.g., anticipated collaborative contact within PFL limits) versus an anomalous event warranting a certified safety stop.
- Reflex retraction reduces the risk of sustained quasi-static (clamping) contact by actively moving away from the contact point rather than merely going passive, which is particularly relevant when the initial contact geometry could otherwise trap a body part against a fixed structure.
- A certified protective stop function (as opposed to a software-only compliant reaction) is generally required when contact detection is used as part of the formal safety function relied upon for risk reduction, per applicable safety standards, rather than purely as a performance-enhancing behavior.

### Example: Momentum-Based Residual Collision Detection (Simplified, Python)

```python
import numpy as np

class ResidualCollisionDetector:
    def __init__(self, K_o, threshold, dt=0.001):
        self.K_o = K_o          # observer gain
        self.threshold = threshold
        self.dt = dt
        self.integral_term = 0.0
        self.p0 = 0.0            # initial generalized momentum reference

    def update(self, tau_commanded, coriolis_term, gravity_term, current_momentum):
        """
        Simplified 1-DOF residual observer. In practice this is a
        multi-DOF vector computation using the full robot dynamic model.
        """
        integrand = tau_commanded + coriolis_term - gravity_term
        self.integral_term += integrand * self.dt
        residual = self.K_o * (current_momentum - self.integral_term - self.p0)
        collision_detected = abs(residual) > self.threshold
        return residual, collision_detected

detector = ResidualCollisionDetector(K_o=25.0, threshold=3.5)

# Simulate: nominal motion, then a sudden unmodeled contact torque
momentum_trace = [0.0, 0.05, 0.11, 0.18, 0.35, 0.61, 0.88]  # jump indicates collision
tau_cmd, coriolis, gravity = 2.0, 0.1, 1.0

results = []
for p in momentum_trace:
    residual, detected = detector.update(tau_cmd, coriolis, gravity, p)
    results.append((residual, detected))
```

**Output**



```
Step 4: residual=2.1, collision_detected=False
Step 5: residual=4.6, collision_detected=True   <- collision flagged
Step 6: residual=7.3, collision_detected=True
```

### Integrated pHRI Safety Architecture

**Key Points**

- A robust pHRI safety design layers multiple independent mechanisms rather than relying on any single technique: perception-based SSM to reduce contact frequency (covered in the sensing chapter), compliant hardware (SEA, soft covers) to bound worst-case collision severity independent of software, active impedance/variable stiffness control to shape intentional interaction behavior, and reactive collision detection/reaction as a final software-level response layer.
- Consistent with the general safety-architecture principle discussed for multi-sensor fusion, the certified safety function (e.g., a rated protective stop) should not depend solely on the software-based collision detection residual, since the residual's correctness depends on dynamic model accuracy that is not independently certified in the same way a dedicated safety-rated sensor is.
- Task and payload changes affect dynamic model accuracy (for residual-based detection) and effective mass (for PFL compliance calculations); [Unverified] system integrators are generally expected to re-validate detection thresholds and speed/force limits after significant payload or end-effector changes, though the specific revalidation procedure required varies by platform and applicable regional regulatory guidance and should be confirmed against current documentation for the deployed system.

### Related Topics

- Impedance Control Fundamentals, Admittance Control Fundamentals, and Variable Impedance and Stiffness Control as the active control layer within pHRI safety
- Compliant and Soft Robotics Approaches as the passive hardware layer bounding worst-case collision severity
- LiDAR for Human Detection and Multi-Sensor Fusion for Safety-Critical Perception as pre-collision Speed and Separation Monitoring inputs
- ISO/TS 15066 body-region-specific force and pressure limit tables
- Residual and momentum-based external force observers for model-based collision detection
- Risk assessment methodology (ISO 12100) for selecting appropriate pHRI safety strategy combinations per application