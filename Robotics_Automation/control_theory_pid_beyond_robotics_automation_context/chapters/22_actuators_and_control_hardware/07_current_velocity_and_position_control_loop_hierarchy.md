## Current, Velocity, and Position Control Loop Hierarchy

### Overview

Motion control systems in robotics and automation are typically organized as a hierarchy of nested (cascaded) feedback loops, each regulating a different physical quantity — current/torque, velocity, and position — at progressively slower timescales. This architecture, rather than a single monolithic controller, is the near-universal design pattern for precision motor control and underlies servo drives, robotic joint controllers, and CNC systems alike.

### The Cascaded Hierarchy

```mermaid
flowchart TD
    A[Position Reference] --> B[Position Controller - outermost, slowest]
    B --> C[Velocity Reference]
    C --> D[Velocity Controller - middle]
    D --> E[Current/Torque Reference]
    E --> F[Current Controller - innermost, fastest]
    F --> G[Voltage/PWM Command]
    G --> H[Power Electronics]
    H --> I[Motor]
    I --> J[Load]
    I -.Current Feedback.-> F
    I -.Velocity Feedback.-> D
    I -.Position Feedback.-> B
```

**Key Points:**

- Each loop's output becomes the reference (setpoint) for the next loop inward
- Bandwidth decreases moving outward: current loop bandwidth is highest, position loop bandwidth is lowest
- A common rule of thumb is that each outer loop's bandwidth should be roughly 3–10x slower than the loop immediately inside it, so the inner loop appears nearly instantaneous from the outer loop's perspective; [Unverified] exact ratios vary by system and are often determined empirically or through more rigorous frequency-domain analysis rather than a single fixed rule.

### Why Cascade Instead of a Single Loop?

**Key Points:**

- **Simplified tuning**: Each loop can be tuned somewhat independently, starting from the innermost, rather than solving one large multivariable control problem
- **Direct constraint enforcement**: Current limits (protecting hardware) can be enforced directly in the innermost loop, providing hard current limiting regardless of what the outer loops command
- **Disturbance rejection at the right timescale**: Fast electrical disturbances (e.g., back-EMF changes) are handled by the fast current loop; slower mechanical disturbances (e.g., load changes) are handled by the velocity loop, without requiring the electrical dynamics to propagate all the way to a single slow controller
- **Modularity**: Loops correspond to physically meaningful quantities (torque, speed, position), aiding both intuitive tuning and diagnosis of performance issues

### Current (Torque) Loop — Innermost

**Purpose:** Regulate motor current, which is proportional to torque output ($\tau = K_t I$).

**Key Points:**

- Must operate fast enough to track the electrical dynamics of the motor, governed largely by the winding's electrical time constant $\tau_e = L/R$
- Typically implemented as a PI controller: proportional term for fast response, integral term to eliminate steady-state error against back-EMF and resistive voltage drops
- In three-phase brushless/PMSM systems using FOC, this loop operates on transformed $d$-$q$ axis currents rather than raw phase currents
- Update rates commonly range from several kHz up to tens of kHz, tied closely to the PWM switching frequency

**Simplified transfer function (armature circuit):**

$$\frac{I(s)}{V(s)} = \frac{1}{Ls + R}$$

A PI controller is commonly tuned to cancel this pole via pole-zero cancellation (setting the controller's zero to match $R/L$), a standard technique sometimes referred to as "internal model control" tuning for current loops. [Unverified] This exact tuning approach and its effectiveness depend on how accurately $R$ and $L$ are known/identified for the specific motor; parameter mismatch reduces the cancellation's effectiveness.

### Velocity Loop — Middle

**Purpose:** Regulate shaft angular velocity, using the current loop's torque-producing capability as its actuator.

**Key Points:**

- Feedback is derived from position sensing (differentiated) or a dedicated tachometer/velocity sensor
- Commonly PI or PID, though the derivative term is often omitted or heavily filtered since velocity feedback is frequently already a noisy, derived quantity
- Must reject load disturbances (e.g., varying mechanical load, friction) — a key design driver for this loop's bandwidth and integral gain
- Nonlinear friction effects (static/Coulomb friction) are a common source of tracking difficulty near zero velocity, sometimes addressed with friction feedforward compensation

**Simplified mechanical model (rigid body, no gearing):**

$$J\dot{\omega} = \tau - \tau_{load} - b\omega$$

Where $J$ is rotor+load inertia, $\tau$ is motor torque, $\tau_{load}$ is external load torque, and $b$ is viscous friction coefficient. The velocity loop's job is to make actual $\omega$ track the commanded $\omega$ despite variation in $\tau_{load}$.

### Position Loop — Outermost

**Purpose:** Regulate shaft or end-effector position, tracking a commanded trajectory.

**Key Points:**

- Often implemented as a proportional (P) or PI controller; adding integral action on top of an already-integrating velocity loop beneath it can risk excessive overshoot or instability if not carefully tuned, so some designs use P-only position loops
- Feedback comes directly from position sensors (encoder, resolver, potentiometer) — see encoder/resolver feedback processing for sensing details
- Lowest bandwidth in the hierarchy, since position is the (double) integral of the fastest-changing quantity (current/torque) and thus inherently has the slowest achievable closed-loop response relative to the inner loops

### Bandwidth Separation Principle

For the cascade to function as intended, each loop must be substantially faster than the loop enclosing it:

$$f_{current} \gg f_{velocity} \gg f_{position}$$

```mermaid
flowchart LR
    A["Current Loop<br/>~1-20 kHz"] --> B["Velocity Loop<br/>~100 Hz - 2 kHz"]
    B --> C["Position Loop<br/>~10 - 200 Hz"]
```

[Unverified] These frequency ranges are illustrative and commonly seen in practice, but actual achievable bandwidths depend heavily on the specific motor's electrical/mechanical time constants, sensor resolution and noise, and mechanical compliance in the drivetrain; specific numeric targets should be derived from system identification rather than assumed generically.

**Why this matters:** If the outer loop is too fast relative to the inner loop, the outer loop's commands change faster than the inner loop can track them, and the assumption that "the inner loop behaves as an ideal, instantaneous actuator" from the outer loop's perspective breaks down — leading to oscillation, overshoot, or instability in the overall cascade.

### Tuning Order and Methodology

**Key Points:**

- Tune strictly from the inside out: current loop first, then velocity loop (with current loop active), then position loop (with both inner loops active)
- Retuning an inner loop after an outer loop has been tuned invalidates the outer loop's tuning, since the outer loop's gains were selected assuming specific inner-loop dynamics
- Common approaches: manual iterative tuning (adjusting gains and observing step response), Ziegler-Nichols-style heuristic methods, or model-based tuning using an identified transfer function for each stage
- [Inference] Many commercial servo drives include semi-automated tuning routines that inject test signals (e.g., chirps or steps) and fit controller gains algorithmically; the specific algorithms used are typically proprietary and not publicly documented by manufacturers.

### Feedforward Integration into the Hierarchy

Feedforward terms are commonly injected at each loop level to reduce the tracking burden placed on feedback alone:

```mermaid
flowchart TD
    A[Trajectory Generator] --> B[Position Command]
    A --> C[Velocity Feedforward]
    A --> D[Acceleration Feedforward]
    B --> E[Position Loop Feedback]
    E --> F[Sum with Velocity FF]
    C --> F
    F --> G[Velocity Loop]
    G --> H[Sum with Accel FF converted to torque]
    D --> H
    H --> I[Current Loop]
```

- **Velocity feedforward**: Directly adds commanded velocity to the position loop's output, reducing following error (lag) during constant-velocity segments of motion
- **Acceleration feedforward**: Adds a torque term proportional to commanded acceleration times known inertia ($\tau_{ff} = J\alpha_{cmd}$), reducing tracking error during acceleration/deceleration phases
- Well-tuned feedforward can substantially reduce the burden on feedback gains, often allowing lower feedback gains and thus improved robustness to noise and unmodeled dynamics

### Practical Example: Full Cascaded Loop Pseudocode

**Example:**

```c
// Simplified three-loop cascade, executed at the position loop rate;
// in practice the current loop typically runs at a much higher rate internally.

// --- Position Loop (outermost) ---
float pos_error = position_setpoint - measured_position;
float velocity_command = kp_pos * pos_error + velocity_feedforward;

// --- Velocity Loop (middle) ---
float vel_error = velocity_command - measured_velocity;
integral_vel += vel_error * dt;
float current_command = kp_vel * vel_error + ki_vel * integral_vel + accel_feedforward;

// --- Current Loop (innermost, conceptually runs faster) ---
float current_error = current_command - measured_current;
integral_current += current_error * dt_fast;
float voltage_output = kp_cur * current_error + ki_cur * integral_current;

apply_pwm_voltage(voltage_output);
```

[Unverified] This pseudocode shows conceptual structure and loop ordering only; a real implementation requires per-loop anti-windup handling, appropriately different execution rates for each loop (the current loop typically executing many times per single velocity/position loop update), and safe initialization/transition behavior — all of which are platform- and application-specific.

### Common Pitfalls

- **Insufficient bandwidth separation**: Tuning loops without adequate frequency separation causes the cascade's core assumption (inner loop = ideal fast actuator) to break down, risking oscillation
- **Tuning outer loops before inner loops settle**: Leads to compounding, hard-to-diagnose instability, since outer loop gains are chosen based on an incorrect assumption about inner loop response
- **Integral windup across multiple nested loops**: Without proper anti-windup, saturation in an inner loop combined with integral accumulation in an outer loop is a common source of large overshoot after a saturation event ends
- **Neglecting mechanical compliance**: Gear backlash, belt stretch, or shaft flexibility introduce resonant modes that can limit the achievable current-to-velocity or velocity-to-position bandwidth ratio, requiring more conservative tuning than an idealized rigid-body model would suggest

### Related Topics

- PID and PI controller design and anti-windup strategies
- Feedforward control and trajectory generation
- System identification for motor/load transfer function estimation
- Encoder and resolver feedback processing for position/velocity sensing
- Mechanical resonance and compliance effects on achievable control bandwidth
- FOC current loop design for brushless/PMSM systems