## Open-Loop vs Closed-Loop Control

### Definition and Fundamental Distinction

Open-loop and closed-loop control represent the two fundamental architectural approaches to actuator and system control, distinguished by whether the controller uses measured feedback of the actual system output to correct its commanded action. Open-loop control applies a predetermined command based solely on the desired input, with no measurement of the resulting output feeding back into the control decision; closed-loop control continuously measures the actual system output and adjusts the control action based on the difference (error) between the desired and actual output, forming the feedback loop fundamental to servo control systems.

### Open-Loop Control

**Structure and Operating Principle**

An open-loop control system consists of a controller that generates a command signal based purely on the reference input (and, in more sophisticated implementations, a mathematical model of expected system behavior), driving an actuator whose resulting output is never measured or compared back against the intended target:

$$u(t) = f(r(t))$$

Where $u(t)$ is the control signal applied to the actuator, $r(t)$ is the reference command, and $f$ is a predetermined control function with no dependence on measured system output.

**Characteristic Behavior**

- The system's actual output accuracy depends entirely on how well the actuator's true response matches the assumed (modeled) response used to derive the control function, since no feedback mechanism exists to detect or correct any discrepancy.
- Disturbances (external loads, friction variation, supply voltage fluctuation) and actuator imperfections (nonlinearity, backlash, thermal drift) directly and permanently affect the actual output with no automatic compensation, since the controller has no means of detecting that such a discrepancy has occurred.
- Generally simpler, lower-cost, and computationally less demanding than closed-loop control, since no sensor, feedback signal conditioning, or error-based control algorithm is required.

**Representative Open-Loop Actuator Example: Stepper Motors**

Stepper motors operated in an open-loop configuration are commanded with a specific number of discrete step pulses, with the controller assuming (based on the motor's known step angle and the commanded pulse count) that the rotor has moved to the corresponding target position — without any sensor confirming the rotor actually reached that position. This works reliably provided the motor is never commanded to exceed its available torque at the given speed (avoiding "step loss" or "stall," where the rotor fails to follow the commanded step sequence), but if the motor does lose steps due to an unexpected load spike or excessive commanded acceleration, the open-loop controller has no means of detecting the resulting position error, which then persists and accumulates through all subsequent motion until an external re-referencing (homing) operation is performed.

### Closed-Loop Control

**Structure and Operating Principle**

A closed-loop control system continuously measures the actual system output via a feedback sensor, computes the error between the reference command and the measured output, and generates a control action specifically intended to drive that error toward zero:

$$e(t) = r(t) - y(t) \qquad u(t) = g(e(t))$$

Where $y(t)$ is the measured feedback (sensor output) and $g$ is the control algorithm (commonly PID or a more advanced control law) mapping the error signal to the control action.

**Characteristic Behavior**

- Because the actual output is continuously measured and compared, closed-loop control automatically compensates for disturbances, load variation, and actuator nonlinearity to the extent the feedback loop's bandwidth and control algorithm design allow — a fundamental capability open-loop control cannot provide, since correction requires knowledge of the actual resulting error.
- Achievable accuracy is generally higher and more robust to real-world disturbances and component variation than open-loop control, at the cost of requiring a feedback sensor, associated signal conditioning/communication interface, and a more complex control algorithm.
- Introduces the possibility of instability if the control loop is improperly designed or tuned — a risk that does not exist in a (correctly modeled) open-loop system, since a poorly designed feedback loop can, under certain conditions, amplify rather than correct errors, producing oscillation or runaway behavior; this stability consideration is a central concern of closed-loop control system design that has no counterpart in open-loop control.

### Direct Comparison

| Characteristic | Open-Loop | Closed-Loop |
| --- | --- | --- |
| Feedback sensor required | No | Yes |
| Disturbance rejection | None (uncorrected) | Automatic, within loop bandwidth |
| Accuracy dependence | Actuator/model accuracy only | Sensor accuracy plus control tuning |
| System complexity/cost | Lower | Higher |
| Stability risk | Not applicable (no feedback to destabilize) | Requires careful control design/tuning |
| Position error accumulation | Possible and uncorrected (e.g., stepper step loss) | Continuously corrected |
| Response to unexpected load | No compensation | Compensated, subject to loop capability |

### When Open-Loop Control Is an Appropriate Choice

- **Well-Characterized, Predictable Load Conditions**: Applications where the actuator's load and operating conditions are well known and unlikely to exceed the actuator's rated capability (e.g., a lightly loaded stepper motor in a 3D printer axis, sized with generous torque margin relative to its actual load).
- **Cost and Simplicity Priorities**: Applications where the added cost, complexity, and potential failure modes of a feedback sensor and closed-loop control system are not justified by the application's accuracy or reliability requirements.
- **Inherently Self-Limiting Actuators**: Some actuator types (certain pneumatic cylinders driven to a fixed mechanical end stop, for example) achieve reliable positioning through a hard mechanical limit rather than through electronic position feedback, effectively achieving repeatable positioning without a dedicated position sensor.

### When Closed-Loop Control Is Required

- **Variable or Unpredictable Load Conditions**: Applications where load torque/force varies significantly or unpredictably during operation, such that an open-loop actuator command could not reliably be sized with adequate margin against all possible operating conditions.
- **High Accuracy and Repeatability Requirements**: Applications demanding precision beyond what open-loop actuator characteristics alone can reliably provide, particularly over extended operating time or across varying environmental conditions (temperature-related drift, mechanical wear).
- **Safety-Critical or High-Consequence-of-Failure Applications**: Applications where an undetected position, velocity, or force error could produce an unsafe or costly outcome, where the automatic error detection and correction inherent to closed-loop control (and the fault-detection capability a feedback signal enables, such as following-error monitoring) provide essential protection that open-loop control cannot offer.
- **Disturbance-Prone Operating Environments**: Applications subject to significant, variable external disturbances (wind loading, process material variation, friction changes) that an open-loop system would have no means of detecting or compensating for.

### Hybrid and Intermediate Approaches

**Closed-Loop Stepper Motor Control**

A notable hybrid approach adds a position feedback sensor (typically an incremental or absolute encoder) to an otherwise conventional stepper motor, allowing the controller to detect and correct for step loss or stall conditions that would otherwise go undetected in pure open-loop stepper operation, while still retaining much of the stepper motor's characteristic simplicity of operation — effectively converting the traditionally open-loop stepper motor into a closed-loop actuator without changing the fundamental motor technology itself.

**Feedforward Control Combined with Feedback**

Many practical closed-loop control systems incorporate a feedforward term (an open-loop-style command computed directly from the known reference trajectory and system model, added to the feedback controller's correction signal) to improve dynamic tracking performance beyond what feedback correction alone can achieve, since feedback control inherently reacts only after an error has already occurred, while a well-designed feedforward term can anticipate and reduce the error before it develops — combining the predictive strength of open-loop-style modeling with the disturbance-rejection and error-correction strength of closed-loop feedback within a single control architecture.

### Example

A pick-and-place machine's simple pneumatic gripper actuator uses open-loop control, commanding the pneumatic valve to a fixed "extend" or "retract" state and relying on mechanical end-stops within the cylinder to define the two repeatable gripper positions, with no position sensor required since the mechanical limits themselves provide reliable, repeatable positioning for this specific two-state application. In contrast, the same machine's main X-Y positioning axes use closed-loop servo control with encoder feedback, because these axes must accurately reach a wide range of continuously variable target positions under varying payload conditions (different part weights), a requirement that open-loop control — lacking any means of detecting or correcting for payload-dependent positioning error — could not reliably satisfy.

### Open-Loop vs. Closed-Loop Control Structure

```mermaid
flowchart TD
    A[Reference Command] --> B{Control Architecture}
    B -->|Open-Loop| C[Controller Computes Command from Reference Only]
    C --> D[Actuator]
    D --> E[System Output - Unmeasured]
    B -->|Closed-Loop| F[Controller Computes Error: Reference minus Feedback]
    F --> G[Actuator]
    G --> H[System Output]
    H --> I[Feedback Sensor]
    I --> F
```

### Key Points

- Open-loop control applies a predetermined command with no measurement of actual system output, offering simplicity and lower cost at the expense of no disturbance rejection or error correction.
- Closed-loop control continuously measures actual output and corrects based on the error between commanded and measured values, providing disturbance rejection and higher achievable accuracy at the cost of added sensor/control complexity and the introduction of potential stability challenges.
- Stepper motors are the classic open-loop actuator example, reliable only when sized with adequate torque margin to avoid undetected step loss; closed-loop stepper control adds feedback specifically to detect and correct such errors.
- Open-loop control remains appropriate for well-characterized, predictable-load, or mechanically self-limiting applications; closed-loop control is required where load variability, precision, safety, or disturbance rejection demands exceed what open-loop actuator behavior can reliably provide.
- Feedforward control combined with feedback correction is a common hybrid approach, using open-loop-style predictive modeling to improve dynamic tracking performance beyond what reactive feedback control alone achieves.

**Related Topics**

- PID control theory and tuning for closed-loop feedback systems
- Stepper motor operation and closed-loop stepper control conversion
- Feedforward and model-based control architectures
- Sensor integration for closed-loop control (feedback device selection)
- Control loop stability analysis and margin (gain margin, phase margin)
- Servo amplifier operating modes and cascaded loop architecture