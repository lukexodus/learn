## Feedforward and Cascade Control

### Purpose and Scope

Feedforward and cascade control are two complementary control architecture techniques used to improve upon the performance limits of a single feedback (typically PID) control loop, each addressing a distinct limitation: feedforward control compensates for known or measurable disturbances and reference changes before they produce a feedback error, while cascade control nests an inner, faster control loop within an outer loop to reject disturbances closer to their source, before they propagate through to the primary controlled variable. Both techniques are widely combined with conventional feedback (PID) control rather than used as standalone replacements for it.

### Feedforward Control

**Fundamental Limitation of Pure Feedback Control**

A feedback controller, by definition, can only act after an error has already appeared at its input — it has no mechanism to anticipate a disturbance or reference change before that change has already affected the measured output. This inherent reactive nature limits how quickly and completely pure feedback control can respond to disturbances or setpoint changes, no matter how aggressively the feedback controller is tuned, since some nonzero error must develop before any corrective action begins.

**Feedforward Control Principle**

Feedforward control directly computes a control action based on a known or measured disturbance, or on the reference command itself, using a model of the system's expected response, and applies this computed action in parallel with (in addition to) the feedback controller's output — allowing the system to begin correcting for an anticipated disturbance or reference change immediately, rather than waiting for the resulting error to be detected by the feedback loop:

$$u(t) = u_{FB}(t) + u_{FF}(t)$$

Where $u_{FB}(t)$ is the conventional feedback (e.g., PID) controller output and $u_{FF}(t)$ is the feedforward term, computed independently from a model relating the known disturbance or reference to its expected effect on the system output.

**Reference (Command) Feedforward**

In motion control, a common and highly effective feedforward application computes the feedforward term directly from the commanded trajectory's known velocity and acceleration profile (both readily available from the motion controller's trajectory generator, discussed in motion controller architecture), rather than from an external disturbance measurement:

$$u_{FF}(t) = K_{vff}\cdot\dot{r}(t) + K_{aff}\cdot\ddot{r}(t)$$

Where $\dot r(t)$ and $\ddot r(t)$ are the commanded velocity and acceleration, and $K_{vff}$, $K_{aff}$ are feedforward gains tuned (or derived from a system model) to approximate the control effort the system is expected to require to track that velocity/acceleration profile, substantially reducing the following error a pure feedback loop would otherwise exhibit during dynamic trajectory tracking, since the feedback loop then only needs to correct for the (generally much smaller) residual model error rather than generating the entire required control effort reactively.

**Disturbance Feedforward**

Where a disturbance affecting the process can be directly measured (rather than only inferred from its effect on the controlled output), a feedforward term computed from that direct disturbance measurement can compensate for the disturbance's effect before it significantly impacts the controlled variable — for example, measuring an incoming process material's temperature directly and applying a feedforward correction to a downstream heating control loop, rather than waiting for the temperature change to propagate through the process and appear as an error at the controlled output.

**Requirements and Limitations**

- Feedforward control fundamentally depends on the accuracy of the model relating the known input (disturbance or reference) to its effect on the system, and any model inaccuracy directly translates into residual feedforward error that the accompanying feedback loop must still correct — feedforward does not eliminate the need for feedback control but rather reduces the burden placed on it.
- Because feedforward control does not use output feedback at all in computing its own term, it has no inherent capability to correct for unmodeled or unmeasured disturbances, actuator variation, or model inaccuracy — these remain entirely the responsibility of the accompanying feedback loop, reinforcing that feedforward is a complement to, not a substitute for, feedback control.

### Cascade Control

**Fundamental Structure**

Cascade control nests two (or more) feedback control loops, with the output of an outer (primary, slower) controller serving as the setpoint (reference) for an inner (secondary, faster) controller, rather than driving the final actuator directly — the same fundamental nested-loop principle already established in the cascaded servo current-velocity-position architecture discussed in sensor integration for closed-loop control and servo amplifier architectures, generalized here as a broader control system design technique applicable well beyond motion control specifically.

**Rationale and Benefit**

The key benefit of cascade control is that the inner loop can detect and reject a disturbance entering at (or near) the inner loop's measured variable substantially faster than the outer loop alone could, since the inner loop's faster dynamics and more direct measurement of the disturbance's effect allow it to correct the disturbance before it has fully propagated through to affect the outer (primary) controlled variable — effectively preventing many disturbances from ever significantly disturbing the primary variable at all, rather than allowing the disturbance to affect the primary variable and then correcting it after the fact through a single, slower feedback loop.

**Requirements for Effective Cascade Control**

- The inner loop's dynamics must be meaningfully faster than the outer loop's dynamics (a common design guideline suggests the inner loop should respond several times faster than the outer loop, [Inference] with a commonly cited rule of thumb suggesting roughly a five-times or greater speed separation between the loops, though the specific required ratio depends on the particular system dynamics and is not a strict universal threshold), since an inner loop that is not substantially faster than the outer loop provides little practical disturbance-rejection benefit and can complicate tuning without a commensurate performance gain.
- A measurable secondary variable must exist that is both meaningfully affected by the disturbance(s) of concern and causally positioned between the disturbance entry point and the primary controlled variable, so that correcting the secondary variable actually prevents the disturbance from propagating to the primary variable.

**Classic Process Control Example: Jacketed Reactor Temperature Control**

A widely cited classical cascade control example is temperature control of a jacketed chemical reactor, where the primary (outer) loop controls reactor temperature by adjusting a setpoint for the jacket cooling water temperature, while a faster inner loop directly controls the jacket temperature itself by manipulating the cooling water valve — disturbances affecting jacket temperature (cooling water supply temperature fluctuation, for example) are corrected quickly by the fast inner jacket temperature loop before they can significantly affect the much slower-responding reactor temperature, which the single outer loop alone would have corrected only after the disturbance had already propagated through and disturbed the primary reactor temperature.

### Combining Feedforward and Cascade Control

Feedforward and cascade control are not mutually exclusive and are frequently combined within the same control system: a cascaded servo motion control architecture (current-velocity-position loops) commonly incorporates velocity and acceleration feedforward terms feeding directly into the current (torque) command, supplementing the cascaded feedback loop structure's inherent disturbance rejection with feedforward's anticipatory reduction of tracking error during dynamic trajectory following — together addressing both the reactive disturbance-rejection limitation that cascade control improves upon and the fundamentally reactive nature of pure feedback tracking that feedforward control improves upon.

### Practical Design Considerations

**Feedforward Gain Determination**

Feedforward gains are typically derived either from a physical/mathematical model of the system (e.g., known motor inertia and friction characteristics for motion control velocity/acceleration feedforward) or empirically tuned by observing and minimizing the residual following error during representative trajectory execution, with the two approaches often used together — an initial model-based estimate followed by empirical fine-tuning against actual observed system behavior.

**Cascade Loop Tuning Sequence**

As with the cascaded servo loop architecture discussed elsewhere, cascade control loops are tuned sequentially from the innermost loop outward: the inner loop must first be tuned and verified to perform well on its own before the outer loop is tuned, since the outer loop's controller design and achievable performance depend directly on the inner loop already behaving as a fast, well-regulated subsystem — attempting to tune the outer loop before the inner loop is properly configured generally produces poor and difficult-to-diagnose overall performance.

**When Cascade Control Is Not Justified**

[Inference] Cascade control adds design, commissioning, and maintenance complexity (an additional sensor and control loop, additional tuning effort) that is only justified where a genuinely faster, causally appropriate secondary measurement is available and where the disturbance rejection improvement it provides meaningfully matters to the application's performance requirements; for simpler processes without a clear fast-responding secondary variable positioned appropriately between the disturbance and the primary variable, a single well-tuned feedback loop (potentially combined with feedforward where applicable) may achieve adequate performance without the added complexity cascade control introduces.

### Example

A CNC machine's position servo loop combines both techniques within a single axis: cascade control nests the position loop around a faster inner velocity loop, itself nested around an even faster current loop, so that load disturbances entering as torque variation are rejected quickly by the fast inner current/velocity loops before they can significantly disturb the outer position loop's tracking accuracy. Simultaneously, velocity and acceleration feedforward terms — computed directly from the commanded trajectory's known velocity and acceleration profile generated by the motion controller — are added into the current command, substantially reducing the following error that would otherwise occur during the trajectory's acceleration and deceleration phases if the position and velocity loops relied on feedback correction alone to generate the entire required control effort reactively.

### Feedforward and Cascade Control Combined Structure

```mermaid
flowchart TD
    A[Commanded Trajectory: Position, Velocity, Acceleration] --> B[Position Loop Feedback Controller]
    A --> C[Velocity/Acceleration Feedforward Calculation]
    B --> D[Velocity Command]
    D --> E[Velocity Loop Feedback Controller]
    C --> F[Sum: Feedforward plus Feedback]
    E --> F
    F --> G[Current/Torque Command]
    G --> H[Current Loop Feedback Controller]
    H --> I[Actuator]
    I --> J[Plant / Mechanical Load]
    J --> K[Position Feedback]
    J --> L[Velocity Feedback]
    K --> B
    L --> E
```

### Key Points

- Feedforward control anticipates known reference changes or measurable disturbances using a system model, reducing the error burden placed on the accompanying feedback loop rather than replacing feedback control entirely.
- Reference (command) feedforward in motion control computes control effort directly from the commanded velocity/acceleration trajectory, substantially reducing dynamic following error compared to feedback-only tracking.
- Cascade control nests a faster inner feedback loop within a slower outer loop, allowing disturbances entering near the inner loop's measured variable to be rejected before they propagate to affect the primary controlled variable.
- Effective cascade control requires the inner loop to be meaningfully faster than the outer loop and requires a measurable secondary variable causally positioned between the disturbance and the primary variable.
- Feedforward and cascade control are frequently combined, as in servo motion control's cascaded current-velocity-position loops supplemented by velocity/acceleration feedforward, each addressing a distinct limitation of pure single-loop feedback control.

**Related Topics**

- PID control fundamentals and cascaded loop tuning sequence
- Servo amplifier architectures and cascaded current/velocity/position loops
- Motion controller trajectory generation and feedforward gain sourcing
- Control loop stability analysis for nested (cascade) feedback systems
- Disturbance rejection and model-based control design
- Sensor integration for closed-loop control (secondary variable selection for cascade loops)