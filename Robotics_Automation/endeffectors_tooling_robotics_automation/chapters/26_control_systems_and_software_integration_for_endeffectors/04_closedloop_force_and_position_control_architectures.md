## Closed-Loop Force and Position Control Architectures


### Overview

Closed-loop control architectures use real-time sensor feedback to continuously adjust an actuator's command, driving the tool toward a target position, force, or a combination of both, rather than relying on open-loop actuation where a command is issued without verifying or correcting for the actual achieved outcome. For robotic end-effectors, closed-loop control is the foundation for applications requiring precise, adaptive interaction with variably positioned, variably fragile, or contact-force-sensitive workpieces—capabilities that fixed, uncontrolled actuation (a simple pneumatic cylinder driven to a hard mechanical stop) cannot provide.

### Fundamental Control Loop Structure

#### The Basic Feedback Loop

A closed-loop controller continuously compares a measured process variable (actual position or actual force) against a desired setpoint, computing an error signal that drives the controller's output to the actuator:

$$e(t) = r(t) - y(t)$$

where $r(t)$ is the reference/setpoint, $y(t)$ is the measured process variable, and $e(t)$ is the resulting error the controller acts to minimize.

#### PID Control

The most widely used feedback control algorithm in industrial tooling applications, computing a control output as the weighted sum of three terms acting on the error signal:

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt}$$

- **Proportional ($K_p$)**: Output proportional to the current error; higher gain produces a faster response but risks overshoot and, at excessive gain, instability.
- **Integral ($K_i$)**: Output proportional to the accumulated error over time, eliminating steady-state error that a pure proportional term alone would leave uncorrected, at the cost of potentially introducing overshoot or oscillation if tuned too aggressively (a phenomenon sometimes called integral windup when the integral term accumulates excessively during a period the actuator cannot respond to, such as during a hard mechanical limit).
- **Derivative ($K_d$)**: Output proportional to the rate of change of error, providing a damping effect that can reduce overshoot and improve settling behavior, though it can also amplify high-frequency measurement noise if not filtered appropriately.
- **Key Points**: PID gain tuning is application-specific—the appropriate gain values depend on the specific actuator, mechanical system stiffness and mass, and sensor characteristics, and are generally determined through a tuning process (manual iterative adjustment, or a structured tuning method such as Ziegler-Nichols or model-based tuning) on the actual hardware rather than assumed transferable from a different application's tuned values without re-verification.

### Position Control Architectures

#### Position Feedback Sensing

Closed-loop position control requires a position feedback sensor—commonly a rotary or linear encoder on a servo-driven gripper axis, a linear potentiometer, or in some lower-cost implementations, a set of discrete position sensors providing coarser (multi-point rather than continuous) feedback.

- **Key Points**: Encoder resolution (counts per revolution or per unit length) sets the theoretical positional resolution achievable, though actual achievable positioning accuracy is also limited by mechanical factors (backlash in gearing, compliance in the drivetrain) not captured by the encoder resolution figure alone; a high-resolution encoder paired with a mechanically compliant or backlash-prone drivetrain will not achieve positioning accuracy matching the encoder's resolution alone.

#### Position Control Loop Architecture

For a servo-driven gripper axis, position control is typically implemented as a cascaded control structure, with an inner, faster current/torque control loop, a middle velocity control loop, and an outer, slower position control loop—each loop's output serving as the setpoint for the loop inside it.

```mermaid
flowchart TD
    A[Position Setpoint] --> B[Position Control Loop]
    B --> C[Velocity Setpoint]
    C --> D[Velocity Control Loop]
    D --> E[Current/Torque Setpoint]
    E --> F[Current Control Loop]
    F --> G[Motor Drive Output]
    G --> H[Physical Actuator/Mechanism]
    H --> I[Position Sensor Feedback]
    I --> B
    H --> J[Velocity Feedback: derived or direct]
    J --> D
    H --> K[Current Feedback]
    K --> F
```

- **Key Points**: This cascaded structure is standard practice in servo motor control generally (not unique to tooling applications) because the inner loops operate at higher bandwidth (faster response) than the outer position loop requires, providing better disturbance rejection and stability than attempting to control position directly from a single control loop without the intermediate velocity and current stages.

### Force Control Architectures

#### Force Feedback Sensing

Closed-loop force control requires a force or pressure feedback sensor—a dedicated force/torque sensor (strain-gauge or piezoresistive-based), motor current sensing (used as an indirect proxy for output force/torque in electric actuators, since motor current is approximately proportional to torque for many motor types under defined conditions), or a pressure sensor for pneumatic/hydraulic force sources.

- **Key Points**: Motor-current-based force estimation is a common, cost-effective approach that avoids the cost of a dedicated force sensor, but its accuracy is subject to factors including motor temperature (affecting winding resistance and thus the current-torque relationship), mechanical friction and efficiency losses in the drivetrain between the motor and the actual point of contact force, and the specific motor's torque constant calibration accuracy; applications requiring high-accuracy force measurement (rather than a coarser force-limiting function) more commonly use a dedicated force/torque sensor rather than relying solely on current-based estimation. [Unverified: the specific accuracy achievable via current-based estimation varies substantially by motor, drivetrain, and application, and is not quantified here as a fixed figure.]

#### Direct Force Control vs Force-Limited Position Control

A meaningful architectural distinction exists between a fully closed-loop force controller (where force is the directly controlled variable, with the controller adjusting position/velocity as needed to achieve and maintain a target force) and a simpler force-limited position control scheme (where the actuator moves toward a position target but stops or backs off if a force threshold is exceeded, functioning more as a protective limit than a continuously regulated force output).

- **Key Points**: Force-limited position control is simpler to implement and is adequate for many gripping applications where the goal is avoiding part damage from excessive clamp force rather than precisely regulating a specific ongoing contact force; true continuous force control is more relevant to process applications (controlled-force insertion, polishing, deburring with consistent contact force against a variable surface) where the actual force level throughout the motion, not just a maximum limit, is the controlled parameter.

### Hybrid Force/Position Control

Many practical tooling applications require simultaneous control of position along some directions and force along others—for example, a peg-in-hole insertion task requiring precise lateral position control while allowing compliant, force-limited motion along the insertion axis to avoid jamming or excessive insertion force. Hybrid force/position control architectures explicitly partition the task's degrees of freedom into force-controlled and position-controlled subsets (a formulation often attributed to the classical hybrid control framework developed in robotics literature), applying the appropriate control law to each subset based on the task's geometric and contact constraints.

- **Key Points**: This is architecturally distinct from simply overlaying a force limit on top of a position controller (the force-limited position control described above), since true hybrid control actively manages both force and position as independently controlled variables along different, task-defined directions simultaneously rather than treating force purely as a protective override on a single position-controlled motion.

#### Impedance and Admittance Control

An alternative to strict force/position partitioning, impedance control (and its dual, admittance control) regulates the dynamic relationship between force and position/velocity—effectively making the tool behave as a programmable spring-damper-mass system rather than commanding either a pure position or a pure force target directly.

$$F = K(x - x_0) + B\dot{x} + M\ddot{x}$$

where $K$, $B$, and $M$ are programmable (software-configured) stiffness, damping, and mass/inertia parameters, and $x_0$ is a reference position. This approach is particularly relevant to compliant, adaptive gripping and to human-robot collaborative applications where the tool's mechanical "feel" during contact—rather than either a hard position target or a hard force target in isolation—is the design objective.

- **Key Points**: Impedance control is typically implemented via software control of a servo-driven actuator (rather than requiring inherently compliant mechanical hardware, though mechanically compliant elements can complement software impedance control), allowing the same physical actuator to be configured with different programmed stiffness/damping characteristics for different tasks or part variants, echoing the recipe-based configuration flexibility discussed under gripper and tool driver software and configuration.

### Control Architecture Selection Framework

```mermaid
flowchart TD
    A[Define task requirement] --> B{Primary control objective}
    B -->|Position accuracy, force only as protective limit| C[Force-limited position control]
    B -->|Sustained specific contact force| D{Force needed on all DOF or subset?}
    D -->|All DOF: single continuous force target| E[Direct force control]
    D -->|Some DOF force, others position| F[Hybrid force/position control]
    B -->|Programmable compliance/feel during contact| G[Impedance or admittance control]
    C --> H[Select sensor: encoder + current-based force estimate]
    E --> I[Select dedicated force/torque sensor]
    F --> I
    G --> I
    H --> J[Tune control gains on physical hardware]
    I --> J
    J --> K[Validate against representative task/part variation]
```

### Sensor and Actuator Pairing Considerations

- **Sampling rate and control loop bandwidth**: The sensor's update rate and the control loop's execution rate must be fast enough relative to the dynamics being controlled; an undersampled force or position feedback signal can introduce control instability or sluggish response, so matching sensor bandwidth to the required control loop bandwidth is a basic but essential architectural check.
- **Sensor noise and filtering**: Raw sensor signals, particularly force/torque sensors and derivative terms computed from position feedback, are commonly subject to measurement noise; filtering (low-pass filtering, moving-average, or more advanced state estimation such as a Kalman filter in more sophisticated implementations) is frequently applied to the feedback signal before it enters the control loop, balancing noise reduction against the added latency filtering introduces (excessive filtering can itself degrade control performance by introducing phase lag).
- **Actuator response characteristics**: Pneumatic actuators generally exhibit different (typically slower and more nonlinear, due to air compressibility) dynamic response characteristics compared to electric servo actuators, affecting achievable control bandwidth and the appropriate control architecture; a control scheme and gain tuning validated on an electric actuator does not directly transfer to a pneumatic implementation of a conceptually similar function without re-tuning for the different actuator dynamics.

### Practical Considerations

- **Stability margin and testing under worst-case conditions**: Closed-loop control systems tuned for good performance under nominal conditions can become unstable or perform poorly under conditions at the edge of the design envelope (maximum payload, minimum stiffness part, worst-case friction); validating control performance across the documented range of part variation and operating conditions (consistent with the functional prototype validation principle established under rapid prototyping and iterative design validation) rather than only against a single nominal test case is standard practice for closed-loop tooling control.
- **Safety implications of control failure modes**: Since closed-loop control introduces additional failure modes beyond simple open-loop actuation (sensor failure, control loop instability, unexpected oscillation), fail-safe behavior under a detected control fault (sensor signal loss, control error exceeding an expected bound) is typically explicitly designed, often reverting to a safe, simplified behavior (such as a fixed, conservative force limit or a controlled stop) rather than allowing an unstable or unverified control state to persist.
- **Computational platform considerations**: More sophisticated control architectures (hybrid force/position, impedance control with real-time gain adjustment) generally require greater computational capability and faster control loop execution rates than simple PID position or force-limited control, a consideration in selecting the tool's embedded controller or the level of control sophistication implemented directly within the robot controller versus a dedicated tool-side controller (per the driver architecture patterns discussed under gripper and tool driver software and configuration).

### Example: Impedance-Controlled Insertion Gripper

A precision assembly application required inserting a rigid connector into a mating socket with tight lateral position tolerance but variable insertion-axis resistance due to normal part-to-part friction variation, where a purely rigid position-controlled insertion risked either jamming (if resistance was higher than expected) or incomplete seating (if the controller stopped prematurely on an unexpected force reading).

- **Architecture selection**: An impedance control scheme was implemented on the gripper's insertion axis, using programmable stiffness and damping parameters to allow the axis to comply somewhat along the insertion direction in response to resistance, while the gripper's lateral positioning (handled by the robot's own motion control, coordinated with the gripper) maintained tight position accuracy—reflecting the hybrid partitioning of force-relevant and position-relevant directions described above.
- **Tuning process**: Impedance parameters (programmed stiffness and damping) were tuned iteratively against representative parts spanning the documented friction variation range, rather than a single nominal sample, balancing successful, fully-seated insertion against avoiding excessive compliance that would compromise final position accuracy.
- **Fault handling**: A maximum force threshold was defined as a hard fail-safe limit distinct from the impedance control's normal compliant behavior, halting the insertion motion and flagging a fault if resistance exceeded this threshold, addressing the case of a genuinely defective or out-of-tolerance part rather than normal friction variation, consistent with the fail-safe design principle discussed above.

### Related Topics

- Gripper and tool driver software and configuration (parameter/recipe architecture for control gain sets)
- Digital and analog I/O signal control for tooling (sensor signal transport underlying feedback loops)
- Fatigue, stiffness, and structural analysis of tooling components (mechanical compliance affecting control dynamics)
- Force/torque sensor selection and calibration for tooling applications
- PID tuning methodologies: manual, Ziegler-Nichols, and model-based approaches
- Compliant and soft robotic gripper design as a complementary mechanical approach to software impedance control
- Safety-rated force limiting per ISO/TS 15066 for collaborative applications