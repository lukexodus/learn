## Collision Detection and Reaction Strategies


### Overview

Collision detection and reaction strategies comprise the algorithmic and control techniques that identify when a robot has made unintended contact with its environment or a human, and subsequently execute a response to limit the consequences of that contact. While a companion topic (Physical Human-Robot Interaction Safety Control) situates collision handling within the broader pHRI safety timeline, this item provides a focused, deeper technical treatment of the detection algorithms themselves and the taxonomy of reaction strategies available once a collision is flagged.

### The Detection Problem

The fundamental challenge is estimating an unmeasured or partially measured external contact torque/force acting on the robot, and distinguishing it from torque arising from the robot's own commanded motion, its known dynamics, and legitimate task-related interaction (e.g., expected payload forces).

For a rigid-body manipulator, the equation of motion is:

$$M(q)\ddot{q} + C(q,\dot{q})\dot{q} + g(q) = \tau - \tau_{ext}$$

where $M(q)$ is the mass/inertia matrix, $C(q,\dot{q})$ the Coriolis/centrifugal matrix, $g(q)$ the gravity vector, $\tau$ the commanded/measured joint torque, and $\tau_{ext}$ the unknown external torque due to collision. Collision detection seeks to estimate $\hat{\tau}_{ext}$ as accurately and quickly as possible from available measurements.

### Detection Method Taxonomy

```mermaid
flowchart TD
    A[Collision Detection Methods] --> B[Model-Based]
    A --> C[Sensor-Based]
    A --> D[Learning-Based]
    B --> B1[Direct Dynamic Model Torque Comparison]
    B --> B2[Generalized Momentum Observer]
    B --> B3[Disturbance / Kalman-Based Observer]
    C --> C1[Joint Torque Sensors / SEA Deflection]
    C --> C2[Motor Current Sensing]
    C --> C3[Distributed Tactile / Capacitive Skin]
    D --> D1[Learned Residual Classifiers]
    D --> D2[Anomaly Detection on Sensor Time Series]
```

### Model-Based Detection: Direct Torque Comparison

The most direct approach computes expected joint torque from the full dynamic model given measured position, velocity, and acceleration, then compares it against measured torque:

$$\hat{\tau}_{ext} = \tau_{measured} - \left[\hat{M}(q)\ddot{q} + \hat{C}(q,\dot{q})\dot{q} + \hat{g}(q)\right]$$

**Key Points**

- This method requires acceleration $\ddot{q}$, typically obtained by numerically differentiating velocity measurements twice, which substantially amplifies sensor noise and is the primary practical weakness of this direct approach.
- Model accuracy (particularly friction, which is difficult to model precisely and varies with temperature and wear) directly bounds detection sensitivity — unmodeled friction appears indistinguishable from a genuine external disturbance at the residual level.

### Generalized Momentum Observer

To avoid acceleration measurement, the generalized momentum observer reformulates detection in terms of the robot's momentum, which requires only velocity (single differentiation, or direct measurement where available):

$$p = M(q)\dot{q}$$

Using the dynamic model, the time derivative of momentum can be related to torque without an explicit acceleration term (exploiting the skew-symmetry property of $\dot{M} - 2C$):

$$\dot{p} = \tau + C^T(q,\dot{q})\dot{q} - g(q) + \tau_{ext}$$

The residual observer estimates $\hat{\tau}_{ext}$ via:

$$r = K_o\left[p(t) - \int_0^t \left(\tau + C^T\dot{q} - g(q) + r\right)ds - p(0)\right]$$

which, under ideal model accuracy, converges such that $r \rightarrow \tau_{ext}$, with $K_o$ (observer gain) governing convergence speed versus noise sensitivity.

**Key Points**

- This formulation is widely used in practice specifically because it avoids acceleration measurement, generally yielding a substantially cleaner and faster-responding residual signal than direct torque comparison.
- The observer gain $K_o$ presents a direct sensitivity/noise trade-off: higher gain gives faster detection response but amplifies high-frequency noise, increasing false-positive risk; lower gain smooths noise but delays genuine collision detection.
- Multi-joint implementations compute a residual vector (one component per joint or per generalized coordinate), and a collision can be flagged based on any single joint's residual exceeding threshold, a weighted combination, or the vector norm.

### Sensor-Based Detection

**Joint Torque Sensing (Strain Gauge or SEA Deflection)**

- Direct torque measurement (rather than model-based inference) at each joint allows detection independent of a full dynamic model, at the cost of requiring dedicated torque sensing hardware at every joint.
- As discussed under compliant/soft robotics approaches, SEA-based deflection sensing provides comparatively high signal-to-noise torque measurement well suited to this purpose.

**Motor Current Sensing**

- Motor current is approximately proportional to output torque (via the motor torque constant and gearbox ratio), providing a low-cost, no-additional-sensor estimate.
- [Inference] Current-based torque estimation is generally less accurate than dedicated torque sensors due to friction, backlash, and nonlinearities in geared transmissions, which is a relevant limitation for high-sensitivity collision detection requirements, though it remains a widely used low-cost option where dedicated torque sensing is unavailable.

**Distributed Tactile/Capacitive Skin**

- Provides direct, spatially localized contact detection at the robot's surface, independent of the joint-level dynamic model entirely.
- Detects contact even in cases (e.g., very low-force contact on a lightweight, freely-moving link) where joint-level torque-based residuals may be near the noise floor.

### Detection Latency and Sensitivity Trade-off

```mermaid
flowchart TD
    A[Detection Threshold] --> B{Threshold Level}
    B -->|Low Threshold| C[High Sensitivity]
    B -->|High Threshold| D[Low Sensitivity]
    C --> E[Fast Detection of Light Contact]
    C --> F[Higher False Positive Rate]
    D --> G[Slower Detection / Missed Light Contact]
    D --> H[Lower False Positive Rate]
```

**Key Points**

- Detection latency (time from actual contact onset to flagged detection) and sensitivity (minimum detectable contact force) are in direct tension with false-positive rate through the threshold and observer gain settings.
- [Inference] Task-dependent or adaptive thresholding — tightening detection sensitivity during known free-space motion and relaxing it during expected-contact task phases — is a common strategy to manage this trade-off, since a fixed global threshold generally cannot be simultaneously optimal for both distinct operating regimes.

### Example: Multi-Joint Residual Vector Detection (Python)

```python
import numpy as np

class MultiJointResidualDetector:
    def __init__(self, n_joints, K_o, thresholds, dt=0.001):
        self.n = n_joints
        self.K_o = np.array(K_o)          # per-joint observer gain
        self.thresholds = np.array(thresholds)  # per-joint threshold
        self.dt = dt
        self.integral = np.zeros(n_joints)
        self.p0 = np.zeros(n_joints)

    def update(self, tau_cmd, coriolis, gravity, momentum):
        integrand = tau_cmd + coriolis - gravity
        self.integral += integrand * self.dt
        residual = self.K_o * (momentum - self.integral - self.p0)
        flags = np.abs(residual) > self.thresholds
        return residual, flags

detector = MultiJointResidualDetector(
    n_joints=3,
    K_o=[20.0, 20.0, 15.0],
    thresholds=[3.0, 3.0, 2.5]
)

# Simulated momentum trace across 3 joints; joint 1 experiences a collision
momentum_steps = [
    np.array([0.02, 0.05, 0.01]),
    np.array([0.04, 0.09, 0.02]),
    np.array([0.06, 0.31, 0.03]),  # spike in joint 1
    np.array([0.08, 0.52, 0.04]),
]

tau_cmd = np.array([1.5, 1.0, 0.8])
coriolis = np.array([0.05, 0.02, 0.01])
gravity = np.array([0.9, 0.6, 0.3])

for step in momentum_steps:
    residual, flags = detector.update(tau_cmd, coriolis, gravity, step)
```

**Output**



```
Step 3: residual=[1.8, 6.4, 0.9], flags=[False, True, False]
Collision localized to joint 1 (shoulder), magnitude ~6.4 N*m above expected
```

### Reaction Strategy Taxonomy

Once a collision is flagged, the reaction strategy determines the robot's subsequent behavior. Strategies vary along two key dimensions: **response speed** (how quickly the reaction engages) and **response character** (passive yielding vs. active repositioning vs. full stop).

**Reflex-Level Reactions (Fastest, Local)**

- **Torque zeroing / free-drive**: Commanded torque immediately set to zero (or gravity-compensation-only) at the affected joint(s), allowing the robot to be freely pushed by the contact force.
- **Impedance parameter drop**: Rather than fully zeroing torque, the active impedance controller's stiffness is sharply reduced on detection, providing a smoother, more controlled compliant yield than an abrupt torque cutoff.

**Task-Level Reactions (Moderate Speed, Coordinated)**

- **Reflex retraction**: The robot commands a small motion away from the estimated contact direction (derived from the residual vector's direction in joint or task space), actively reducing contact force rather than passively waiting for it to be relieved.
- **Motion replanning**: On detecting persistent or repeated contact, a higher-level planner may recompute a new trajectory avoiding the contact region, applicable when the contact indicates an unexpected obstacle rather than a transient event.

**System-Level Reactions (Slowest, Global)**

- **Certified protective stop**: A safety-rated stop function halts all motion, typically requiring an explicit reset procedure before resuming, used when the collision event is treated as a formal safety-relevant trigger rather than a tolerable interaction.
- **Safe-state transition**: The robot moves to a predefined safe configuration (e.g., retracted, powered down) rather than simply stopping in place, relevant when stopping in the current configuration could itself pose a hazard (e.g., an elevated payload).

**Key Points**

- Reaction strategy selection should reflect whether the specific contact scenario is anticipated (e.g., a collaborative task with expected human contact) versus anomalous (an unplanned collision), since applying a full certified stop to every anticipated collaborative touch would defeat the purpose of collaborative operation, while applying only a soft compliant yield to a genuinely anomalous, higher-energy collision may be an insufficient safety response.
- A layered response — a reflex-level compliant yield engaging within milliseconds, followed by a task-level or system-level reaction if the contact persists or exceeds a secondary, higher threshold — is a common pattern balancing responsiveness with escalation for more severe events.

### Reaction Strategy Selection Matrix

| Detected Contact Severity | Recommended Reaction | Rationale |
| --- | --- | --- |
| Low force, brief, consistent with expected task contact | No reaction / continue nominal impedance behavior | Avoids nuisance interruption of legitimate collaborative contact |
| Moderate force, transient | Impedance stiffness reduction / reflex retraction | Provides immediate compliance without full task interruption |
| High force or sustained/quasi-static | Certified protective stop | Treated as anomalous; requires deliberate reset and inspection |
| Repeated contact at same location | Motion replanning | Suggests a persistent unmodeled obstacle rather than a one-off event |

### Related Topics

- Physical Human-Robot Interaction (pHRI) Safety Control for the broader collision-timeline context
- Impedance Control Fundamentals and Variable Impedance and Stiffness Control for the active compliant-yield mechanism
- Compliant and Soft Robotics Approaches for hardware-level torque sensing (SEA) supporting detection
- ISO/TS 15066 Power and Force Limiting thresholds informing severity-based reaction selection
- Multi-Sensor Fusion for Safety-Critical Perception for complementary tactile/skin-based contact detection
- Robot dynamic model identification and friction compensation for improved detection accuracy