## Closed-Loop Control Software Structuring


### Overview

Closed-loop control software structuring concerns how feedback control algorithms — PID controllers, state-space controllers, and more advanced schemes — are organized in code to be correct, testable, tunable, and safe to run at the required real-time rate. Unlike the underlying control theory (which is generally well-established), the software engineering of a control loop involves distinct concerns: separating control logic from I/O, managing controller state across calls, handling saturation and windup, structuring cascaded/hierarchical loops, and ensuring deterministic timing. This topic covers structural patterns for implementing closed-loop control software in robotics systems.

### The Basic Closed-Loop Structure

```mermaid
flowchart LR
    A["Reference / Setpoint"] --> B["Error Computation"]
    C["Feedback (measured state)"] --> B
    B --> D["Control Law"]
    D --> E["Actuator Command"]
    E --> F["Physical Plant"]
    F --> C
```

- **Key Points**
  - Every closed-loop controller shares this fundamental structure: a reference (desired state), feedback (measured actual state), an error signal (typically reference minus feedback), a control law computing a command from that error, and a physical plant whose response feeds back into the next cycle.
  - Software structuring decisions should preserve this conceptual separation in code — reference input, feedback acquisition, error computation, and control law evaluation as distinguishable, ideally independently testable components — rather than collapsing them into a single monolithic function that obscures the data flow.

### Separating Control Logic from I/O

```mermaid
flowchart TD
    subgraph IO["I/O Layer (svg_diagram omitted - text label)"]
        SENSE["Read Sensor Feedback"]
        ACT["Send Actuator Command"]
    end
    subgraph Pure["Pure Control Logic"]
        CTRL["Controller.compute(setpoint, feedback, dt) -> command"]
    end

    SENSE --> CTRL --> ACT
```

- **Key Points**
  - A controller implemented as a pure function/method (taking setpoint, feedback, and elapsed time as inputs, returning a command as output, with internal state managed explicitly) can be unit tested without any hardware or middleware dependency — feeding known input sequences and verifying output against expected control-theoretic behavior.
  - This separation mirrors the hardware abstraction and pure-function preprocessing patterns discussed for sensor drivers and perception pipelines: isolating algorithmic logic from I/O concerns is a recurring, broadly applicable software engineering pattern in robotics, not unique to control.
  - Coupling control logic directly to specific I/O calls (e.g., calling a hardware read function from inside the control law computation) makes the controller difficult to test, difficult to reuse across different hardware, and difficult to run in simulation for validation before hardware deployment.

### Example: PID Controller Structured for Testability

```python
from dataclasses import dataclass

@dataclass
class PidGains:
    kp: float
    ki: float
    kd: float

class PidController:
    def __init__(self, gains: PidGains, output_limits: tuple[float, float]):
        self.gains = gains
        self.output_min, self.output_max = output_limits
        self.integral = 0.0
        self.prev_error: float | None = None

    def compute(self, setpoint: float, measurement: float, dt: float) -> float:
        error = setpoint - measurement
        self.integral += error * dt

        derivative = 0.0
        if self.prev_error is not None and dt > 0:
            derivative = (error - self.prev_error) / dt
        self.prev_error = error

        raw_output = (self.gains.kp * error
                      + self.gains.ki * self.integral
                      + self.gains.kd * derivative)

        output = max(self.output_min, min(self.output_max, raw_output))

        # Anti-windup: prevent integral accumulation from growing while saturated
        if output != raw_output:
            self.integral -= error * dt

        return output

    def reset(self) -> None:
        self.integral = 0.0
        self.prev_error = None
```

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt}$$

- **Key Points**
  - Explicit internal state (`integral`, `prev_error`) managed within the controller object, rather than as hidden global or static variables, makes the controller's behavior fully determined by its inputs and its own encapsulated state — supporting straightforward unit testing and, where needed, running multiple independent controller instances (e.g., one per joint) without unintended state interference.
  - The `reset()` method addresses a common practical requirement: controllers commonly need explicit state reset when transitioning between operating modes (e.g., re-enabling a controller after a stop) to avoid resuming with stale integral or derivative history from before the interruption.
  - Anti-windup handling (preventing the integral term from continuing to accumulate while the output is saturated) is a well-known, necessary practical addition to a textbook PID formula; omitting it is a common source of poor real-world controller behavior (large overshoot after prolonged saturation) even when the core P/I/D math is implemented correctly.

### Timing and Loop Rate Management

- **Key Points**
  - Control loops generally assume a consistent or at least accurately known `dt` (time step) between calls, since derivative and integral terms are directly sensitive to this value — passing an incorrect or highly variable `dt` (e.g., assuming a fixed nominal value when actual loop timing jitters) introduces error into the control computation independent of gain tuning correctness.
  - Real-time scheduling of the control loop (ensuring it executes at a consistent, predictable rate) is a distinct systems-engineering concern from the control algorithm itself; a well-tuned controller can perform poorly if the software scheduling infrastructure running it introduces significant timing jitter.
  - Where the control loop cannot guarantee perfectly fixed timing (common on general-purpose, non-real-time operating systems), measuring actual elapsed time each cycle and passing that measured `dt` into the control law (as shown in the example above) is generally more robust than assuming a fixed nominal loop period.

### Cascaded and Hierarchical Control Structures

```mermaid
flowchart TD
    A["Position Setpoint"] --> B["Outer Loop: Position Controller"]
    B -->|"Velocity Setpoint"| C["Inner Loop: Velocity Controller"]
    C -->|"Torque/Current Command"| D["Innermost Loop: Torque/Current Controller"]
    D --> E["Actuator"]
    E -->|"Current Feedback"| D
    E -->|"Velocity Feedback"| C
    E -->|"Position Feedback"| B
```

- **Key Points**
  - Cascaded control (nested loops, each producing the setpoint for the next inner loop) is a common structuring pattern in motion control, where an outer position loop produces a velocity setpoint for an inner velocity loop, which in turn produces a torque/current setpoint for an innermost loop — each inner loop generally running at a faster rate than the loop outside it.
  - This structure should generally be reflected directly in software organization: each loop as a distinct, independently testable controller component, with the cascade wiring (outer loop's output feeding inner loop's setpoint) made explicit rather than implicit, supporting independent tuning and testing of each loop.
  - Where the inner loop is implemented in dedicated motor controller hardware/firmware (as discussed under motion controller interfaces) rather than in the application-layer software, the application-layer software structure only needs to implement the outer loop(s), with the interface to the inner loop treated as the "actuator" from the outer loop's perspective.

### Multi-Axis and Coordinated Control Structuring

- **Key Points**
  - For multi-axis/multi-joint systems, a design decision is whether each axis is controlled by an independent controller instance (simpler, but does not inherently account for cross-axis coupling) or whether a single coordinated controller (e.g., a full state-space or model-based controller operating on the combined multi-axis state) is used — the appropriate choice depends on the degree of physical coupling between axes and the required coordination precision.
  - Independent per-axis controllers are structurally simpler and easier to test/tune individually, and are adequate for many applications where cross-axis coupling is weak or where the mechanical/kinematic structure (or an outer coordination layer, such as trajectory generation producing already-coordinated per-axis setpoints) sufficiently handles coordination.
  - Where genuine coordinated/coupled control is required (e.g., some legged robot balance control, or manipulators with significant dynamic coupling between joints at high speed), a unified multi-input multi-output (MIMO) control structure is generally necessary, and software structuring should reflect the actual coupling in the underlying control law rather than artificially decomposing a genuinely coupled problem into independent single-axis controllers.

### Mode Management and Safe Transitions

- **Key Points**
  - Control software commonly needs to support multiple operating modes (e.g., disabled, homing, position-hold, active trajectory-following) with well-defined, deliberate transitions between them — an ad hoc or implicit mode-transition structure is a common source of subtle bugs (e.g., a controller resuming with stale integral state after being re-enabled, as noted above).
  - A state-machine-based structuring of controller mode (explicit states and defined transition conditions/actions) makes mode-dependent behavior traceable and testable, echoing the state-machine patterns discussed for PLC sequence logic — applied here to the software governing when and how a control loop is active.
  - Transitions between modes should generally avoid abrupt discontinuities in commanded output (e.g., transitioning from manual to automatic control should not produce a sudden large command jump due to differing setpoints) — bumpless transfer techniques, which initialize the newly active controller's internal state to match the currently commanded output at the moment of transition, address this concern.

### Testing Closed-Loop Control Software

- **Key Points**
  - **Unit testing the control law** in isolation (feeding known setpoint/feedback sequences and verifying output against expected control-theoretic behavior, including saturation and anti-windup behavior) validates the software implementation independent of the physical plant.
  - **Closed-loop simulation testing** (running the controller against a simulated plant model, potentially including model inaccuracies/disturbances) validates stability and performance characteristics before hardware deployment, consistent with the simulation-based testing principles discussed for perception and planning software.
  - **Fault and edge-case testing** — verifying controller behavior under sensor dropout (connecting to the sensor fault-handling patterns discussed for perception systems), actuator saturation, and mode-transition sequences — is important given that these conditions, rather than nominal steady-state tracking, are frequently where control software defects manifest in real-world operation.

### Related Topics

- Software Interfaces for Motion Controllers
- Trajectory Generation and Execution Pipelines
- Handling Sensor Failure and Degraded Data Quality
- Software Design for Filtering and State Estimation
- Real-Time Software Design Constraints in Robotics
- PLC Program Architecture and Modularization
- Simulation-Based Testing for Robotics Algorithms