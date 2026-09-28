## Cascade Control Structures


### Overview

Cascade control is an architectural pattern in which two (or more) feedback control loops are nested, with the output of an **outer (primary/master) loop** serving as the setpoint for an **inner (secondary/slave) loop**, which directly manipulates the plant's actuator. This structure, referenced throughout earlier chapters in this curriculum (e.g., robotic joint control with fast current/torque inner loops and slower position outer loops), provides substantial disturbance-rejection and dynamic-performance benefits over a single monolithic control loop, at the cost of additional structural and tuning complexity.

### Basic Cascade Structure

**Key Points**

- The **inner loop** controls a fast, directly-actuated variable (e.g., motor current/torque) and receives its setpoint from the outer loop's output rather than from a fixed external reference.
- The **outer loop** controls the overall process variable of ultimate interest (e.g., position, velocity, temperature) and computes the inner loop's setpoint based on the outer loop's own error.
- For the cascade structure to provide its intended benefit, the inner loop must be **significantly faster** (typically 5-10x or more in bandwidth) than the outer loop — a common guideline in the cascade control literature — since the outer loop's design generally assumes the inner loop settles quickly relative to the outer loop's own dynamics, effectively treating the inner loop as a fast, near-instantaneous actuator from the outer loop's perspective [Inference — the specific 5-10x bandwidth separation figure is a commonly cited guideline across process control and motion control literature, not a strict mathematical requirement, and the appropriate separation depends on the specific application's performance and stability requirements].

$$r_{outer}\rightarrow\left[\text{Outer Controller}\right]\rightarrow u_{outer}=r_{inner}\rightarrow\left[\text{Inner Controller}\right]\rightarrow u_{inner}\rightarrow\left[\text{Plant}\right]\rightarrow y$$

```mermaid
flowchart TD
    A["Outer reference r_outer"] --> B["Outer controller (e.g., position PID)"]
    C["Outer measurement y_outer"] --> B
    B --> D["Inner setpoint r_inner = outer controller output"]
    D --> E["Inner controller (e.g., current/torque PID)"]
    F["Inner measurement y_inner"] --> E
    E --> G["Plant/actuator"]
    G --> H["Inner measurement feedback"]
    H --> F
    G --> I["Outer measurement feedback (via mechanical/physical coupling)"]
    I --> C
```

### Why Cascade Structures Improve Performance

**Key Points**

- **Faster disturbance rejection**: a disturbance entering directly at the inner-loop level (e.g., a sudden friction change or supply voltage fluctuation affecting motor current) is corrected by the fast inner loop before it can significantly propagate to and affect the outer, slower-controlled variable — the inner loop acts as a first line of defense against disturbances occurring "close" to the actuator.
- **Actuator/inner-plant nonlinearity isolation**: nonlinearities in the fast inner dynamics (e.g., motor electrical characteristics, valve actuator nonlinearity) are compensated by the fast inner loop, presenting a cleaner, more linear, effectively "idealized" dynamic behavior to the outer loop — simplifying the outer loop's own control design.
- **Inner-loop saturation/limiting**: the inner loop's setpoint (commanded by the outer loop) can be directly limited to enforce safety or physical constraints (e.g., a maximum current/torque limit) in a straightforward, physically meaningful way — a form of built-in constraint handling that a single monolithic loop would need to implement less directly.
- **Simplified outer-loop tuning**: because the outer loop effectively sees a fast, well-behaved inner closed loop rather than the raw, possibly nonlinear or slower plant dynamics directly, outer-loop tuning is often considerably simpler than attempting to tune a single controller against the full, uncompensated plant.

### Worked Example: Robotic Joint Position Control with Torque Inner Loop

Consider a robotic joint with an inner torque/current control loop and an outer position control loop.

**Example**

1. **Inner (torque) loop**: receives a torque setpoint $\tau_{ref}$ from the outer loop, measures actual motor current (a proxy for torque), and uses a fast PI controller (see PID Variants: PI is common here, since the electrical dynamics are typically already well-damped) to drive the motor drive's voltage/PWM command, achieving fast, accurate torque tracking — often operating at several kHz sample rate.
2. **Outer (position) loop**: receives a position reference $q_{ref}$, measures actual joint position (via encoder), computes a position error, and uses a PID (typically with derivative action for damping, see Derivative Control and Damping Improvement) to compute a **desired torque** $\tau_{ref}$ — this becomes the inner loop's setpoint — often operating at a substantially lower rate (e.g., hundreds of Hz) than the inner loop.

**Output**: From the outer position loop's perspective, it is effectively commanding torque directly and observing the resulting position response through what appears to be a comparatively simple, well-behaved plant (the mechanical dynamics driven by an already-fast, accurate torque source) — rather than needing to simultaneously manage both the electrical/torque dynamics and the mechanical/position dynamics within a single control law.

### Design Sequence for Cascade Loops

**Procedure**

1. **Design and tune the inner loop first**, in isolation, treating its own setpoint as directly commandable (as if driven by an ideal external reference) — apply any of the tuning methods discussed in this curriculum (manual tuning, Ziegler-Nichols, relay feedback, frequency-response tuning) to this inner loop specifically.
2. **Verify the inner loop achieves adequate bandwidth/speed** relative to the intended outer loop — if the inner loop is not sufficiently fast relative to the outer loop's intended bandwidth, the cascade structure's core assumption (inner loop as a fast, near-instantaneous actuator from the outer loop's perspective) is undermined.
3. **Design and tune the outer loop**, now treating the already-tuned, closed inner loop as an effective "plant" (i.e., using the inner closed-loop transfer function, not the raw uncompensated inner plant, as the plant model for outer-loop design purposes).
4. **Validate the complete cascade** under realistic operating conditions, including disturbances entering at both the inner and outer levels, to confirm the intended performance benefits are actually realized in the combined system.

```mermaid
flowchart TD
    A["Design inner loop controller (fast dynamics)"] --> B["Tune inner loop in isolation"]
    B --> C{"Inner loop bandwidth sufficiently faster than intended outer loop?"}
    C -->|"No"| B
    C -->|"Yes"| D["Treat closed inner loop as effective plant for outer loop"]
    D --> E["Design and tune outer loop controller"]
    E --> F["Validate complete cascade under realistic disturbances"]
```

### Setpoint Limiting Between Loops

**Key Points**

- A standard and valuable practice in cascade structures is explicitly **limiting the outer loop's output** (the inner loop's setpoint) to a safe, physically meaningful range before it reaches the inner loop — e.g., limiting a commanded torque setpoint to the actuator's rated maximum torque.
- This provides a natural, interpretable enforcement point for physical/safety constraints, and interacts directly with anti-windup considerations: if the outer loop's computed setpoint is limited before reaching the inner loop, the outer loop's own integral term should incorporate anti-windup logic aware of this limiting (see Anti-Windup Techniques), treating the outer loop's own "actuator" as effectively saturating at this limited setpoint value.

### Known Limitations and Failure Modes

**Key Points**

- **Insufficient bandwidth separation**: if the inner loop is not substantially faster than the outer loop, the cascade structure's benefits are diminished, and the two loops' dynamics can interact in ways that are more difficult to analyze and tune than either the ideal cascade case or a single well-designed monolithic loop.
- **Inner loop instability compromises the entire cascade**: since the outer loop's design assumes a stable, well-behaved inner closed loop, any inner-loop instability or poor performance directly undermines the outer loop's validity — inner-loop tuning quality is foundational to the entire cascade's success, not merely a secondary concern.
- **Added complexity**: cascade structures require tuning and maintaining two (or more) separate controllers rather than one, along with the setpoint-limiting and anti-windup interactions between them — this is a genuine complexity cost relative to a single-loop design, justified only when the disturbance-rejection and performance benefits are actually needed for the application.
- **Sensor requirements**: cascade structures require a sensor (or estimate) for the inner-loop variable in addition to the outer-loop variable — e.g., current sensing in addition to position sensing — adding hardware/sensing cost and complexity not required by a single-loop position-only controller.

### Practical Considerations for Robotics

**Key Points**

- Cascade structures are the **dominant architecture** for robotic joint control in commercial servo drives and industrial robotic manipulators, typically implementing at minimum a current/torque inner loop with a position or velocity outer loop, and sometimes a three-level cascade (current → velocity → position) for additional performance refinement.
- The bandwidth separation guideline (inner loop substantially faster than outer) directly shapes the sample-rate selection discussed in Sampling Rate Selection and Its Effects — inner (current/torque) loops in robotic systems commonly run at multi-kHz rates specifically to maintain this separation relative to typically slower position loop requirements.
- Structural resonances (e.g., in compliant or long-reach robotic arms) can complicate cascade design if the outer loop's bandwidth approaches a resonant frequency not adequately handled by the inner loop alone — this connects to the frequency-response and notch-filtering considerations discussed in Frequency-Response-Based Tuning.

**Conclusion**: Cascade control structures nest a fast inner loop within a slower outer loop, using the outer loop's output as the inner loop's setpoint, to achieve superior disturbance rejection, actuator nonlinearity isolation, and simplified outer-loop design compared to a single monolithic controller — provided the inner loop is designed with sufficiently greater bandwidth than the outer loop. This architecture is the standard approach for robotic joint control and many industrial process control applications, at the cost of additional tuning complexity, sensing requirements, and the critical dependency of overall cascade performance on a well-tuned, stable inner loop.

**Related Topics**

- Cascade Loop Tuning: Practical Sequencing and Bandwidth Separation Guidelines
- Feedforward and Computed-Torque Control Layered on Cascade Structures
- Sampling Rate Selection and Multi-Rate Cascade Sampling
- Anti-Windup Techniques Applied to Inter-Loop Setpoint Limiting
- Three-Level Cascade Architectures: Current, Velocity, and Position Loops