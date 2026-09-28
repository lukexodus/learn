## Open-Loop vs Closed-Loop Control


### Overview

Control systems are broadly classified by whether they use feedback to correct their behavior. This distinction underlies nearly all PLC-based process control design, from simple timer-driven sequences to full PID-regulated processes.

### Open-Loop Control

An open-loop (feedforward) control system generates its output based solely on a predetermined input or program, without measuring the actual result and adjusting accordingly.

```mermaid
flowchart LR
    R[Reference/Setpoint] --> C[Controller]
    C --> P[Process/Plant]
    P --> O[Output]
```

**Key Points**

- There is no measurement of the output fed back to the controller; the controller "assumes" the process behaves as expected.
- Performance depends entirely on the accuracy of the system model or the predictability of the process — any unmodeled disturbance is never corrected.
- Simpler to design and implement, since no sensor or comparison logic is required.

**Example**

A conveyor belt motor driven by a PLC output for a fixed duration to move product a fixed distance, with no position sensor confirming the product actually arrived. If the belt slips or the motor stalls partially, the controller has no way to detect or correct the discrepancy.

```text
// Open-loop pseudocode: timed conveyor run
IF Start_PB THEN
    Motor_Output := TRUE;
    Timer.Start(duration := 5s);
END_IF;
IF Timer.Done THEN
    Motor_Output := FALSE;
END_IF;
```

**Typical Open-Loop Applications**

- Simple sequencing (e.g., timed valve opening in a fixed wash cycle)
- Stepper motor positioning where step count is assumed to equal actual position (absent an encoder)
- Fixed-duration heating elements without temperature feedback

### Closed-Loop Control

A closed-loop (feedback) control system continuously measures the actual output, compares it to the desired setpoint, and adjusts the controller output to minimize the difference (error).

```mermaid
flowchart LR
    R[Setpoint] --> S((Sum))
    S --> C[Controller]
    C --> P[Process/Plant]
    P --> O[Output]
    O --> F[Sensor/Feedback]
    F --> S
    S -.error.-> C
```

The fundamental relationship is:

$$e(t) = r(t) - y(t)$$

where $e(t)$ is the error, $r(t)$ is the reference/setpoint, and $y(t)$ is the measured process variable. The controller computes an output $u(t)$ as a function of $e(t)$, most commonly via a PID law:

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt}$$

**Key Points**

- The feedback loop allows the system to correct for disturbances and model inaccuracies that an open-loop system cannot detect.
- Requires a sensor (feedback device) to measure the controlled variable — this adds cost, complexity, and a potential additional point of failure.
- Stability becomes a design concern: an improperly tuned closed-loop system can oscillate or diverge, whereas an open-loop system, lacking feedback, cannot become unstable due to loop dynamics (though it can still fail to meet performance requirements).

**Example**

A tank level control loop where a level transmitter continuously reports the actual liquid level, and the PLC adjusts an inlet valve's position to maintain the level at setpoint despite varying outflow demand.

```text
// Closed-loop pseudocode: simple proportional level control
Error := Setpoint - Level_PV;
Valve_Output := Kp * Error;
Valve_Output := CLAMP(Valve_Output, 0.0, 100.0);
```

**Typical Closed-Loop Applications**

- Temperature control with a thermocouple or RTD feeding a PID loop
- Flow control with a flow transmitter regulating a control valve
- Position control with servo motors and encoder feedback
- Level control with a level transmitter and modulating valve

### Comparative Summary

| Characteristic | Open-Loop | Closed-Loop |
| --- | --- | --- |
| Feedback | None | Continuous measurement of output |
| Disturbance rejection | None — cannot detect or correct | Actively corrects for measured disturbances |
| Complexity/cost | Lower — no sensor required | Higher — requires sensor and comparison logic |
| Accuracy dependency | Entirely on system model accuracy | Reduced dependency on model; corrects deviations |
| Stability risk | Cannot become dynamically unstable | Can oscillate or diverge if improperly tuned |
| Typical use case | Simple, predictable, low-consequence processes | Processes with variable disturbances or tight tolerance requirements |

### Hybrid Approaches: Feedforward + Feedback

**Key Points**

- Many industrial control strategies combine both approaches: a feedforward (open-loop) term provides a fast, model-based estimate of the required control action, while a feedback (closed-loop) term trims the result to correct for residual error.
- This is common in processes with significant, measurable disturbances and control loop dead time, where relying on feedback alone would react too slowly.

$$u(t) = u_{ff}(t) + u_{fb}(t)$$

where $u_{ff}(t)$ is computed from a known disturbance model and $u_{fb}(t)$ is the standard PID feedback term.

**Example**

A heat exchanger outlet temperature loop where a feedforward term is calculated from the measured inlet flow rate (a known disturbance) and combined with a feedback PID trim based on the outlet temperature sensor, allowing the controller to anticipate and react to flow changes before they fully manifest as a temperature deviation.

```mermaid
flowchart LR
    D[Measured Disturbance] --> FF[Feedforward Calc]
    R[Setpoint] --> S((Sum1))
    S --> FB[Feedback Controller]
    FF --> S2((Sum2))
    FB --> S2
    S2 --> P[Process]
    P --> O[Output]
    O --> Fdbk[Sensor]
    Fdbk --> S
```

### Practical Selection Considerations

**Key Points**

- Use open-loop control when the process is highly predictable, disturbances are negligible, sensor cost/complexity is not justified, or the consequence of drift is low.
- Use closed-loop control when the process is subject to unpredictable disturbances, tight tolerances are required, or safety/quality consequences of drift are significant.
- [Inference] In practice, most industrial PLC applications beyond the simplest sequencing logic use closed-loop control for any variable with meaningful process or safety significance, since the cost of a sensor is typically small relative to the cost of undetected process deviation.

**Next Steps**

- PID controller tuning methods (Ziegler-Nichols, Cohen-Coon, auto-tuning)
- Cascade control architectures (nested closed loops)
- Dead time and its effect on closed-loop stability
- Sensor selection and calibration for feedback loops
- Discrete-time control implementation in PLC scan cycles