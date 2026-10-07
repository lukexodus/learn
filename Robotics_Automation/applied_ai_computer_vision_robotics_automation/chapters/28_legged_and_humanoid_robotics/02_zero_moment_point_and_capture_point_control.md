## Zero Moment Point and Capture Point Control


### Overview

Zero Moment Point (ZMP) and capture point control are the two most widely used analytical frameworks for maintaining dynamic balance in bipedal and humanoid robots. Both derive from simplified dynamic models of the robot's center of mass — most commonly the Linear Inverted Pendulum Model (LIPM) — and translate the abstract requirement of "don't fall over" into concrete, real-time-computable quantities that a controller can track or use to trigger corrective action. Where ZMP control primarily governs whether a *planned* trajectory is stable, capture point control is primarily used for *reactive* stabilization against unplanned disturbances.

### The Zero Moment Point

**Key Points**

- The ZMP is defined as the point on the ground plane where the net moment of all forces acting on the robot (gravity, inertial forces, ground reaction forces) about the horizontal axes is exactly zero.
- Physically, the ZMP is where the resultant of the distributed ground reaction force pressure "effectively acts" beneath the robot's foot/feet, given the robot's current motion.
- The ZMP stability criterion states that if the ZMP remains strictly within the support polygon at all times, the foot/feet remain flat on the ground without rotating about an edge — a necessary condition for maintaining planned foot contact.

**Derivation from the Linear Inverted Pendulum Model**

Under the LIPM's constant center-of-mass-height assumption, the relationship between the ZMP location $x_{ZMP}$, the center-of-mass position $x$, and its horizontal acceleration $\ddot{x}$ is:

$$x_{ZMP} = x - \frac{z_c}{g}\ddot{x}$$

where $z_c$ is the (constant) center-of-mass height and $g$ is gravitational acceleration. This equation is the central working relationship in ZMP-based controller design: given a desired center-of-mass acceleration profile, it directly yields the required ZMP location, and conversely, given a desired ZMP trajectory (e.g., staying centered within each support polygon), it can be inverted to solve for the required center-of-mass trajectory.

**ZMP-Based Trajectory Generation**

A standard ZMP-based walking pattern generator works by specifying a desired ZMP reference trajectory (typically piecewise constant or smoothly interpolated, centered within each planned support polygon as the support foot changes) and solving for the center-of-mass trajectory that produces this ZMP trajectory, subject to the LIPM dynamics.

```mermaid
flowchart TD
    A[Planned Footstep Sequence] --> B[Desired ZMP Reference Trajectory]
    B --> C[Solve LIPM Dynamics for CoM Trajectory]
    C --> D[Generate Joint-Level Trajectory via IK]
    D --> E[Execute on Robot]
    E --> F[Measure Actual ZMP via Force/Torque Sensors]
    F --> G{Actual ZMP Tracks Reference?}
    G -->|No| H[Feedback Correction: Adjust CoM or Ankle Torque]
    H --> E
    G -->|Yes| E
```

**Measuring the Actual ZMP**

In practice, the ZMP is estimated online from force/torque sensors mounted at the ankles or embedded in the feet, using the measured ground reaction force and center of pressure:

$$x_{ZMP,measured} = \frac{\sum_i p_{x,i} \, f_{z,i}}{\sum_i f_{z,i}}$$

where $p_{x,i}$ is the horizontal position of the $i$-th force sensing element and $f_{z,i}$ is its measured vertical force component — this measured ZMP is compared against the planned reference ZMP to drive real-time feedback correction, since the LIPM's simplifications and unmodeled dynamics mean the executed trajectory rarely matches the planned one exactly.

**Limitations of ZMP Control**

- The ZMP criterion is a *necessary* condition for flat-footed, non-rotating contact — it does not by itself guarantee the robot will not fall due to other failure modes (actuator saturation, tripping, or the center of mass moving too far for any recoverable footstep to exist).
- The ZMP is only well-defined when the support foot remains flat on the ground; it does not directly characterize stability during flight phases (as in running) or when a foot is intentionally rotating about an edge (as in some human-like heel-to-toe walking patterns), which has motivated capture-point-based approaches better suited to these more dynamic regimes.
- [Inference] Pure ZMP tracking control tends to produce comparatively conservative, "flat-footed" walking patterns, since maintaining the ZMP strictly within a support polygon at all times constrains the aggressiveness of achievable center-of-mass trajectories relative to what capture-point-based reactive strategies can accommodate.

### The Capture Point

**Key Points**

- The capture point (also called the extrapolated center of mass) is the ground location where, if the robot were to instantaneously place a foot and apply ideal ankle torque, the center of mass could be brought to a complete stop without requiring any further step.
- Unlike the ZMP, which characterizes whether a *given trajectory* maintains flat-footed contact, the capture point directly answers "where must I step next to avoid falling," making it naturally suited to reactive, disturbance-driven footstep adjustment.

**Derivation**

From the same LIPM dynamics underlying the ZMP relationship, the capture point $x_{cp}$ is derived from the current center-of-mass position and velocity:

$$x_{cp} = x + \dot{x}\sqrt{\frac{z_c}{g}}$$

The term $\sqrt{z_c/g}$ is the LIPM's characteristic time constant, scaling how far ahead of the current center-of-mass position the capture point sits as a function of the robot's current forward velocity — faster forward motion pushes the capture point further ahead, corresponding to the intuitive fact that a faster-moving body requires a footstep further forward to arrest its motion.

**Capture-Point-Based Push Recovery**

```mermaid
flowchart TD
    A[Nominal Walking / Standing] --> B[External Disturbance - Push]
    B --> C[State Estimation: Updated CoM Position and Velocity]
    C --> D[Recompute Capture Point]
    D --> E{Capture Point Within Current Support Polygon?}
    E -->|Yes| F[Ankle Torque Sufficient: No Step Needed]
    E -->|No| G[Compute New Footstep Target Toward Capture Point]
    G --> H[Execute Emergency Step]
    H --> A
    F --> A
```

This gives rise to a natural three-tier disturbance response hierarchy commonly used in humanoid balance control:

1. **Ankle strategy:** For small disturbances where the capture point remains within the current support polygon, correction is achieved purely through ankle torque modulation (shifting the ZMP within the existing foot contact) without any change to footstep timing or location.
2. **Hip strategy:** For moderate disturbances, additional corrective torque is generated by adjusting the upper body/hip motion (analogous to how a human instinctively bends at the hip to counteract a push) to modulate the effective center-of-mass trajectory without stepping.
3. **Stepping strategy:** For disturbances large enough that the capture point falls outside the current or any comfortably reachable support polygon, the robot must take a reactive step toward the capture point (or as close to it as kinematically feasible) to re-establish a stable base.

[Inference] This tiered strategy mirrors observed human balance responses to perturbation and is widely adopted in humanoid balance controllers because it allows small disturbances to be rejected without the visual and mechanical cost of an unplanned step, reserving stepping for disturbances that genuinely require it.

### Comparing ZMP and Capture Point Control

| Aspect | ZMP Control | Capture Point Control |
| --- | --- | --- |
| Primary use | Validating/generating a planned trajectory's contact stability | Reactive footstep/torque correction against disturbance |
| Core question answered | "Does this trajectory keep the foot flat?" | "Where must I step (or how must I react) to avoid falling?" |
| Time orientation | Applies to trajectory over the full support phase | Instantaneous, recomputed continuously from current state |
| Typical control role | Trajectory generation and tracking (feedforward + feedback) | Disturbance rejection (primarily reactive) |
| Well-defined during flight phase (running) | No — requires ground contact | Formally still computable, though the underlying LIPM assumption of continuous ground contact is violated |

[Inference] In practice, ZMP and capture point frameworks are typically used together rather than as competing alternatives: ZMP-based generation produces the nominal walking trajectory, while capture-point estimation runs continuously as an online disturbance monitor that can override the nominal footstep plan when a sufficiently large deviation is detected.

### Extensions Beyond the Basic LIPM

**Key Points**

- The basic LIPM and its ZMP/capture-point derivatives assume constant center-of-mass height and a point-mass simplification of the full robot — extensions relax these assumptions for greater dynamic fidelity at the cost of increased model and computational complexity.
- **Variable-height LIPM / spring-loaded models:** Relax the constant-height assumption to better capture vertical center-of-mass motion during more dynamic gaits (e.g., running, or walking with significant vertical bounce), at the cost of losing the closed-form linear solution available under the constant-height assumption.
- **Whole-body dynamics with centroidal momentum:** Higher-fidelity approaches track the robot's full centroidal momentum (linear and angular momentum about the center of mass) rather than reducing dynamics to a single point-mass model, enabling more accurate stability assessment for motions involving significant angular momentum (e.g., arm swinging, torso rotation) not captured by the basic LIPM.
- **Model Predictive Control (MPC) formulations:** Rather than generating an open-loop ZMP/CoM trajectory and tracking it, MPC-based approaches re-solve a short-horizon optimization at each control cycle incorporating the current ZMP/capture-point state directly into the optimization, unifying trajectory generation and disturbance-reactive correction within a single recurring optimization rather than treating them as separate stages.

### Practical Implementation Considerations

- **Sensing latency and noise:** Both ZMP measurement (via force/torque sensors) and capture point estimation (via center-of-mass state estimation, typically fused from IMU and joint encoder data) are subject to sensor noise and processing latency, which must be accounted for in controller gain tuning to avoid destabilizing feedback oscillation.
- **Model mismatch at high dynamic gaits:** As locomotion becomes more dynamic (faster walking, running), the LIPM's simplifying assumptions degrade in accuracy, motivating the extended models above for platforms targeting highly dynamic motion.
- **Footstep reachability constraints:** A computed capture-point-based emergency footstep target may fall outside the leg's kinematically reachable workspace, requiring the controller to select the kinematically closest feasible footstep rather than the theoretically ideal capture point location — a common practical constraint layered on top of the idealized capture-point calculation.

### Related Topics

- Bipedal locomotion fundamentals (gait cycle structure and the Linear Inverted Pendulum Model)
- Whole-body control and quadratic-programming-based torque optimization
- State estimation for legged robots (center-of-mass and contact force estimation)
- Model Predictive Control for legged locomotion
- Push recovery and disturbance rejection strategies for bipedal balance
- Reinforcement learning for legged locomotion