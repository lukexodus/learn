## Servo Motor Control Loops

### Overview

A servo system pairs a motor (DC, brushless, or stepper) with position and/or velocity feedback and a controller that continuously corrects the actuator's behavior to track a commanded reference. "Servo control loops" refers to the layered feedback architecture — typically cascaded position, velocity, and current loops — that gives a servo motor its precision, unlike an open-loop actuator.

### Cascaded Loop Architecture

Industrial and robotic servo drives almost universally use a three-loop cascaded (nested) architecture, ordered from innermost (fastest) to outermost (slowest):

```mermaid
flowchart TD
    A[Position Command] --> B[Position Loop - PID/P]
    B --> C[Velocity Command]
    C --> D[Velocity Loop - PID/PI]
    D --> E[Current/Torque Command]
    E --> F[Current Loop - PI]
    F --> G[Voltage/PWM Output]
    G --> H[Motor + Power Stage]
    H --> I[Current Sensor]
    I --> F
    H --> J[Velocity Feedback - derived or sensed]
    J --> D
    H --> K[Position Feedback - Encoder/Resolver]
    K --> B
```

**Key Points:**

- Each inner loop must be significantly faster (typically 5–10x or more in bandwidth) than the loop enclosing it, so that from the outer loop's perspective, the inner loop behaves as a near-instantaneous, ideal actuator
- Typical bandwidth ordering: current loop (fastest, often kHz-range) > velocity loop > position loop (slowest)
- This separation of timescales is what allows each loop to be tuned somewhat independently, rather than needing to solve one large coupled control problem

### The Current (Torque) Loop

The innermost loop regulates motor current, which is proportional to torque ($\tau = K_t I$ for a DC or PMSM motor in the appropriate reference frame).

- Typically a PI controller (proportional-integral), since motor electrical dynamics are first-order (RL circuit) and steady-state current tracking requires integral action to eliminate error caused by back-EMF and resistive drops
- Bandwidth is limited primarily by the motor's electrical time constant $\tau_e = L/R$ and the PWM switching frequency
- In FOC-based brushless servo systems, this loop operates on the $d$-$q$ current components rather than raw phase currents

### The Velocity Loop

Regulates motor/output shaft speed, taking the current loop's torque command as its own controller output.

- Feedback typically derived by differentiating position (from an encoder) or from a dedicated tachometer
- Commonly implemented as PI or PID; the derivative term is often omitted or heavily filtered since differentiating an already-derived velocity signal amplifies noise
- Must reject disturbances such as load torque changes and friction (static and Coulomb friction, in particular, are common sources of velocity-loop tracking error near zero speed)

### The Position Loop

The outermost loop tracks a commanded position trajectory.

- Often implemented as a simple P or PI controller, since integral action stacked on top of an already-integrating velocity loop can risk instability or excessive overshoot if not carefully tuned
- Feedback comes directly from position sensing hardware (encoder, resolver, potentiometer)
- The loop output is a velocity command feeding the velocity loop, not a direct torque or voltage command

### Feedback Sensor Types

| Sensor | Resolution | Notes |
| --- | --- | --- |
| Potentiometer | Low-moderate | Simple, absolute position, common in hobby servos, subject to wear |
| Incremental encoder | Moderate-high | Relative position/velocity via quadrature pulses; requires homing on power-up |
| Absolute encoder | High | Retains position through power cycles; more complex and costly |
| Resolver | Moderate-high | Robust in harsh environments (temperature, vibration, EMI) |
| Hall sensors | Low | Common for commutation in BLDC servos, insufficient alone for precision position loops |

### Hobby Servo Motors (Simplified Case)

Small hobby servos (common in robotics prototyping) implement a simplified, self-contained version of this architecture:

```mermaid
flowchart LR
    A[PWM Input Signal - pulse width encodes target angle] --> B[Internal Controller]
    C[Potentiometer - position feedback] --> B
    B --> D[H-Bridge Driver]
    D --> E[DC Motor + Gear Train]
    E --> C
    E --> F[Output Shaft]
```

**Key Points:**

- Position command is encoded as PWM pulse width, conventionally around 1–2 ms pulse width within a ~20 ms period (this convention varies somewhat by manufacturer)
- Internal electronics implement a single-loop (typically just a position loop, sometimes with an inner current-limiting stage) proportional controller directly driving the H-bridge — there is usually no separate accessible velocity or current loop in low-cost hobby servos
- [Unverified] Higher-end hobby/"smart" servos may expose additional loop parameters or telemetry via digital protocols; exact capabilities vary significantly by manufacturer and product line, so specific feature claims should be verified against the particular servo's datasheet

### Tuning Cascaded Loops

Standard practice tunes from the inside out:

1. **Tune the current loop first**, with velocity and position loops disabled or bypassed, using a step or chirp current command
2. **Tune the velocity loop next**, with the (now-tuned) current loop active beneath it
3. **Tune the position loop last**, with both inner loops active

**Key Points:**

- Retuning an inner loop after outer loops are tuned invalidates the outer loop tuning, since the outer loop's assumptions about inner-loop dynamics no longer hold
- Common tuning methods include manual iterative tuning, Ziegler-Nichols-style heuristics, and model-based tuning using an identified motor/load transfer function
- [Inference] In practice, many commercial servo drives provide auto-tuning routines that inject test signals and fit loop gains automatically, though the specific algorithm is generally proprietary and undocumented publicly by manufacturers

### Feedforward Control

To reduce the tracking error the feedback loops must otherwise correct for, feedforward terms are commonly added:

$$u = u_{feedback} + u_{feedforward}$$

Common feedforward terms in servo systems:

- **Velocity feedforward**: Adds a term proportional to commanded velocity directly to the position loop's output, reducing lag-induced tracking error during constant-velocity motion
- **Acceleration feedforward**: Compensates for the torque required to accelerate the known inertia, reducing tracking error during trajectory acceleration/deceleration phases
- **Friction/gravity compensation**: Feedforward terms based on a friction or gravity model (particularly relevant in robotic arm joints) can substantially reduce steady-state error that a pure feedback loop would otherwise need integral action to correct

```mermaid
flowchart TD
    A[Trajectory Generator] --> B[Position Command]
    A --> C[Velocity Feedforward]
    A --> D[Acceleration Feedforward]
    B --> E[Position PID - Feedback]
    E --> F[Sum]
    C --> F
    D --> F
    F --> G[Velocity Loop]
```

### Practical Example: Cascaded PID Structure (Pseudocode)

**Example:**

```c
// Simplified cascaded servo loop (executed at fixed control rate)

// --- Position Loop (outer, slower) ---
float pos_error = position_setpoint - measured_position;
float velocity_command = pid_position(pos_error) + velocity_feedforward;

// --- Velocity Loop (middle) ---
float vel_error = velocity_command - measured_velocity;
float current_command = pid_velocity(vel_error) + accel_feedforward;

// --- Current Loop (inner, fastest) ---
float current_error = current_command - measured_current;
float voltage_output = pi_current(current_error);

apply_pwm(voltage_output);
```

[Unverified] This pseudocode shows conceptual loop structure and execution order; a real implementation must account for actual loop update rates typically differing by loop (e.g., current loop executing multiple times per single velocity loop update), anti-windup handling for each integral term, and safe transition/initialization behavior, all of which are platform-specific.

### Common Pitfalls

- **Tuning outer loop before inner loop stabilizes**: Leads to compounding oscillations, since outer loop assumes ideal fast inner-loop response
- **Excessive integral gain in nested loops**: Integral windup in an outer loop combined with saturation in an inner loop is a common source of overshoot and instability
- **Ignoring mechanical resonances**: Gear backlash, shaft compliance, or belt drives can introduce resonant modes that limit achievable loop bandwidth; naive high-gain tuning can excite these resonances
- **Sensor noise amplification**: Differentiating a noisy position signal to derive velocity feedback (when no dedicated velocity sensor exists) can inject significant noise into the velocity loop if not filtered

### Related Topics

- PID and PI controller tuning methods (Ziegler-Nichols, model-based tuning)
- Feedforward control and trajectory generation for motion profiles
- Anti-windup strategies for cascaded integral controllers
- Mechanical resonance and compliance in geared/belt-driven servo systems
- FOC current loop design (for brushless servo motors)
- Encoder and resolver interfacing and signal conditioning