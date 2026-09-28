## Closed-Loop Position Control


### Overview

Closed-loop position control is the algorithmic core of a servo system, using feedback from the devices surveyed under Feedback Devices for Servo Control to continuously drive a motor's actual position toward a commanded reference. Building on the cascaded loop architecture introduced under Field-Oriented Control Basics, this document develops the position control loop itself in detail: controller structure, tuning considerations, trajectory generation, and the practical error sources that limit achievable positioning performance.

### The Cascaded Loop Structure Revisited

**Key Points**

- As established under Field-Oriented Control Basics, servo control is typically structured as three nested loops of increasing bandwidth from outer to inner: **position loop** (outermost, slowest), **velocity (speed) loop** (middle), and **current (torque) loop** (innermost, fastest), each loop's output forming the reference command for the loop inside it.
- This cascaded arrangement allows each loop to be tuned largely independently, provided adequate bandwidth separation exists (each outer loop typically tuned for bandwidth 5–10× slower than the loop it commands), a principle carried forward directly from Field-Oriented Control Basics but now examined specifically from the outermost (position) loop's perspective.
- The position loop's role is narrow but essential: compare commanded position against measured position (from whichever feedback device is in use, per Feedback Devices for Servo Control) and generate a velocity command that drives the position error toward zero.

### Position Controller Structure

**Key Points**

- **Proportional (P) control**: the simplest position loop implementation, commanding velocity proportional to position error ($v^* = K_p \cdot e_{pos}$); simple and stable but leaves a persistent steady-state position error under sustained load torque (since some nonzero error is needed to sustain the commanded velocity/torque against a constant disturbance) unless paired with integral action elsewhere in the loop structure.
- **PI or PID position control**: adding integral action eliminates steady-state position error under constant load, at the cost of potential overshoot and reduced stability margin if not carefully tuned; derivative action (when included) can improve transient damping but amplifies feedback measurement noise, requiring filtering in practical implementations.
- **Feedforward terms**: velocity and acceleration feedforward — adding a term proportional to the commanded trajectory's velocity and acceleration directly to the controller output, rather than relying solely on feedback error to drive the response — substantially reduces tracking (following) error during dynamic motion, since the feedforward term supplies most of the required control effort in advance rather than waiting for an error to develop before responding.

### Diagram: Position Controller with Feedforward

```mermaid
flowchart LR
    A[Commanded Position Trajectory] --> B[Position Error Calculation]
    A --> C[Velocity Feedforward]
    A --> D[Acceleration Feedforward]
    B --> E[Position PI/PID Controller]
    E --> F[Sum]
    C --> F
    D --> F
    F --> G[Velocity Reference to Velocity Loop]
    H[Measured Position<br/>from Feedback Device] --> B
```

### Trajectory Generation

**Key Points**

- Rather than commanding an instantaneous position setpoint change (a step input, which demands infinite instantaneous velocity and is physically unrealizable), servo systems generate a smooth **motion profile** — a time-parameterized trajectory of intermediate position (and corresponding velocity/acceleration) setpoints connecting the current position to the final target.
- **Trapezoidal velocity profiles**: acceleration ramps linearly to a cruise velocity, holds constant velocity, then decelerates linearly to zero at the target — simple to compute and widely used, though the abrupt acceleration transitions ("jerk" discontinuities) can excite mechanical resonance or vibration in some systems.
- **S-curve (jerk-limited) profiles**: smooth the acceleration transitions themselves (limiting the rate of change of acceleration, i.e., jerk), reducing mechanical shock and vibration excitation relative to trapezoidal profiles at the cost of a somewhat longer move time for a given peak velocity/acceleration limit.
- The trajectory generator's output position/velocity/acceleration values at each control cycle become the reference inputs to the position controller and feedforward terms described above, making trajectory generation and position control tightly coupled in practical servo system implementation.

### Diagram: Trapezoidal vs. S-Curve Velocity Profiles (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 240">
<title>Trapezoidal vs S-Curve Velocity Profile (svg_diagram)</title>
<line x1="40" y1="200" x2="470" y2="200" stroke="#333" stroke-width="1.5" />
<text x="200" y="225" font-size="12" fill="#333">Time</text>
<polyline points="40,200 130,60 320,60 410,200" fill="none" stroke="#2980b9" stroke-width="3" />
<text x="130" y="45" font-size="11" fill="#2980b9">Trapezoidal (linear ramps)</text>
<path d="M 40 200 C 90 200, 100 60, 150 60 L 300 60 C 350 60, 360 200, 410 200" fill="none" stroke="#c0392b" stroke-width="3" />
<text x="150" y="220" font-size="11" fill="#c0392b">S-Curve (jerk-limited ramps)</text>
</svg>

### Following (Tracking) Error

**Key Points**

- **Following error** is the instantaneous difference between commanded trajectory position and actual measured position during motion, distinct from final settling error (the error remaining after motion completes and the system has settled at the target).
- Following error arises fundamentally from the position loop's proportional (or PI) gain being finite: some nonzero error is required to generate the velocity command needed to track a moving target, unless feedforward terms (as described above) supply the necessary control effort directly rather than relying on error-driven feedback alone.
- Applications with tight dynamic path-following requirements (contouring machine tools, coordinated multi-axis motion) are particularly sensitive to following error, since following error on one axis relative to another produces path/contour deviation even if each axis's error is individually modest — motivating the widespread use of feedforward compensation specifically in multi-axis coordinated motion systems.

### Settling Time and Overshoot

**Key Points**

- After the commanded trajectory reaches its final target, **settling time** measures how long the actual position takes to enter and remain within a specified tolerance band around the target, while **overshoot** measures how far the actual position exceeds the target before settling.
- These two performance metrics generally trade off against each other through controller gain tuning: higher proportional/integral gains generally reduce settling time but increase overshoot risk (reduced stability margin), while more conservative gains reduce overshoot at the cost of slower settling — a standard control-tuning trade-off applicable across the P/PI/PID position controller structures discussed above.
- Critically damped or slightly underdamped tuning is typically targeted in practice, balancing fast settling against acceptable (small) overshoot, with the specific target depending on application tolerance for either transient overshoot or extended settling time.

### Gain Tuning Considerations

**Key Points**

- Position loop gains must be tuned in coordination with the inner velocity and current loop gains (per the cascaded structure introduced under Field-Oriented Control Basics), typically tuned sequentially from innermost (current) loop outward, since each outer loop's achievable performance is bounded by the bandwidth of the loop it commands.
- System inertia (motor plus coupled load) directly affects achievable position loop bandwidth and gain: higher inertia generally requires reduced gain to maintain stability margin, all else equal, making load inertia estimation or measurement an important input to servo tuning, particularly for variable or unknown-load applications.
- Many modern servo drives include **auto-tuning** routines that excite the system with a test signal (e.g., a controlled step or chirp motion) and automatically compute appropriate gain values based on the measured response, reducing the manual tuning burden relative to fully manual gain adjustment.

### Error Sources Limiting Positioning Performance

**Key Points**

- **Feedback device resolution and noise**: the position controller cannot resolve or respond to position changes finer than the feedback device's resolution (per Feedback Devices for Servo Control), and measurement noise can be amplified by derivative-action terms if not adequately filtered.
- **Mechanical compliance and backlash**: any compliance (elastic deflection) or backlash (lost motion) between the feedback sensor location and the actual controlled point (e.g., an encoder mounted on the motor shaft rather than directly on a load coupled through a gearbox or belt) introduces position error not visible to the control loop, since the loop can only regulate what it measures — motivating direct-drive or load-side feedback placement in high-precision applications, per the direct-drive discussion under Servo Motor Construction and Types.
- **Thermal and mechanical drift**: temperature-dependent changes in mechanical dimensions, encoder mounting, or electronic offset can introduce slow position drift not directly correctable by the position loop's dynamic response, typically addressed through system-level thermal management or periodic recalibration rather than control-loop tuning alone.

### Application Guidance

**Key Points**

- Use PI or PID position control with velocity and acceleration feedforward as the standard approach for applications requiring both good steady-state accuracy and low dynamic following error.
- Select trapezoidal profiles for simple point-to-point moves where move time is prioritized and resonance/vibration is not a significant concern; select S-curve profiles where mechanical smoothness, reduced vibration, or protection of delicate payloads is a priority, accepting the modest move-time penalty.
- Place feedback sensors as close as possible to the actual controlled point (load-side rather than motor-side, where feasible) in high-precision applications to minimize the impact of mechanical compliance and backlash on achievable positioning accuracy.
- Leverage auto-tuning capabilities where available to establish a reliable baseline gain set, refining manually for application-specific overshoot/settling-time trade-off preferences.

**Related Topics**

- Servo Motor Construction and Types
- Feedback Devices for Servo Control
- Field-Oriented Control Basics
- Permanent Magnet Synchronous Motors
- Direct-Drive vs. Geared Actuator Design Trade-offs
- PID Controller Tuning Methods
- Multi-Axis Coordinated Motion Control