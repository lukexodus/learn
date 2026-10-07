## Feedback Control Fundamentals for Robotic Actuation


### Overview

Feedback control uses measured system output to continuously correct the control input, driving a system toward a desired state despite disturbances, modeling errors, and uncertainty. In robotic actuation, feedback control is what converts an open-loop actuator (which simply responds to whatever voltage or pressure it is given) into a closed-loop system capable of accurately tracking a commanded position, velocity, or force.

### Open-Loop vs. Closed-Loop Control

- **Open-loop control**: a command is issued without checking the resulting output (e.g., commanding a fixed voltage to a motor). Simple, but sensitive to disturbances, load variation, and modeling error — the actual output can drift arbitrarily far from the intended value
- **Closed-loop (feedback) control**: the output is measured (via a sensor such as an encoder, force sensor, or IMU) and compared against the desired reference; the difference (error) drives a corrective control action

$$e(t) = r(t) - y(t)$$

where $r(t)$ is the reference (setpoint), $y(t)$ is the measured output, and $e(t)$ is the resulting error signal fed into the controller.

### The Feedback Control Loop Structure

```mermaid
flowchart LR
    R[Reference / Setpoint] --> E((Sum))
    Y[Measured Output] --> E
    E --> C[Controller]
    C --> P[Plant / Actuator + Load]
    P --> Y
    P --> O[Output]
```

The controller computes a control action based on the error, the plant (actuator plus mechanical load) responds to that control action, and a sensor closes the loop by feeding the resulting output back for comparison against the reference.

### PID Control

The Proportional-Integral-Derivative (PID) controller is the most widely used feedback control law in robotic actuation due to its simplicity and effectiveness across a broad range of systems.

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt}$$

- **Proportional term** ($K_p e(t)$): produces a control action proportional to the current error; higher $K_p$ increases responsiveness but can cause overshoot or instability if too high
- **Integral term** ($K_i \int e\,dt$): accumulates past error over time, eliminating steady-state error that a purely proportional controller cannot remove (e.g., compensating for constant gravitational load on a joint)
- **Derivative term** ($K_d \frac{de}{dt}$): responds to the rate of change of error, providing damping that reduces overshoot and oscillation

#### Tuning Trade-offs

- Increasing $K_p$: faster response, but greater overshoot and risk of instability at high values
- Increasing $K_i$: eliminates steady-state error, but can introduce oscillation ("integral windup") if the actuator saturates while the integral term continues accumulating
- Increasing $K_d$: improves damping and reduces overshoot, but amplifies high-frequency sensor noise, since differentiation accentuates rapid signal fluctuations

### Common Robotic Feedback Loop Types

#### Position Control

- Feedback signal: joint or end-effector position (typically from an encoder)
- Goal: drive actual position to match a commanded reference position
- Common in pick-and-place tasks, trajectory following

#### Velocity Control

- Feedback signal: joint or wheel angular velocity (from an encoder or tachometer)
- Often implemented as an inner loop nested within an outer position control loop, since regulating velocity well is typically a prerequisite for smooth position tracking

#### Torque/Force Control

- Feedback signal: joint torque (from a torque sensor or current sensing, since motor torque is roughly proportional to current) or end-effector force (from a force/torque sensor)
- Essential for compliant interaction tasks — assembly, manipulation of unknown objects, physical human-robot interaction — where regulating contact force matters more than regulating position

#### Cascaded (Nested) Control Loops

Robotic actuation commonly nests loops from fastest/innermost to slowest/outermost:

$$\text{Current/Torque loop (fastest)} \rightarrow \text{Velocity loop} \rightarrow \text{Position loop (slowest)}$$

Each outer loop's output serves as the setpoint for the loop immediately inside it. This structure exploits the fact that the innermost electrical/torque dynamics settle far faster than the outer mechanical position dynamics, allowing each loop to be tuned largely independently.

**Example**

```plaintext
Cascaded joint control architecture:

Outer loop (Position, 100 Hz):
  error = desired_position - actual_position
  velocity_setpoint = Kp_pos * error

Middle loop (Velocity, 1 kHz):
  error = velocity_setpoint - actual_velocity
  torque_setpoint = Kp_vel * error + Ki_vel * integral(error)

Inner loop (Torque/Current, 10 kHz):
  error = torque_setpoint - actual_torque
  motor_current_command = Kp_cur * error + Ki_cur * integral(error)
```

### Stability, Damping, and Response Characteristics

Key performance metrics used to evaluate a feedback control loop's response to a step change in reference:

- **Rise time**: time to reach a defined percentage of the target value
- **Overshoot**: how far the response exceeds the target before settling
- **Settling time**: time until the response remains within an acceptable band around the target
- **Steady-state error**: residual error remaining after transients decay

A system is described as **underdamped** (oscillates before settling), **critically damped** (fastest settling without oscillation), or **overdamped** (settles slowly without oscillation), depending on controller tuning and plant dynamics.

#### Key Points

- Feedback control corrects for disturbances and modeling error by continuously measuring and responding to actual system behavior, unlike open-loop control
- PID control remains the dominant feedback law in robotic actuation due to its simplicity, interpretability, and adequate performance across most joint-level control tasks
- Cascaded control loop architectures (torque → velocity → position) are standard practice, exploiting the natural timescale separation between electrical and mechanical dynamics
- Derivative gain improves damping but is sensitive to sensor noise, often requiring filtering of the derivative term in practice
- Integral windup is a practical failure mode that must be explicitly guarded against (e.g., via anti-windup clamping) whenever actuator saturation is possible

### Feedback Loop Type Comparison

| Loop Type | Feedback Signal | Typical Use Case |
| --- | --- | --- |
| Position | Encoder position | Trajectory tracking, pick-and-place |
| Velocity | Encoder velocity/tachometer | Smooth motion, inner loop for position control |
| Torque/Force | Current sense, torque/force sensor | Compliant manipulation, contact tasks |

**Next Steps**

- PID tuning methods: Ziegler-Nichols, manual tuning, model-based tuning
- Anti-windup strategies for integral control under actuator saturation
- State-space and model-based control (LQR, model predictive control)
- Impedance and admittance control for compliant robotic interaction
- Sensor noise filtering for derivative-term feedback control