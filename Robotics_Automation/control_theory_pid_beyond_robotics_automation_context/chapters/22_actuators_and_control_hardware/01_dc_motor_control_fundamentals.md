## DC Motor Control Fundamentals

### Overview

DC motor control encompasses the theory and hardware techniques used to regulate the speed, direction, and torque of direct-current motors in robotic and automation systems. This forms the physical actuation layer beneath any higher-level control algorithm (e.g., PID), since the controller's output must ultimately be translated into a voltage or current applied to a physical motor.

### DC Motor Types

**Brushed DC Motors**

- Use mechanical commutation via brushes and a commutator
- Simple to drive: apply voltage across two terminals
- Direction reversal achieved by reversing polarity
- Brushes wear over time, creating maintenance and electrical noise concerns

**Brushless DC Motors (BLDC)**

- Use electronic commutation instead of mechanical brushes
- Require a driver circuit to sequence current through multiple phases (typically three)
- Higher efficiency, longer lifespan, but more complex control electronics
- Commutation can be sensored (using Hall effect sensors) or sensorless (using back-EMF sensing)

### Basic Electrical Model

A DC motor can be modeled as a series RL circuit with a back-EMF source:

$$V = IR + L\frac{dI}{dt} + K_e\omega$$

Where:

- $V$ is applied voltage
- $I$ is armature current
- $R$ is winding resistance
- $L$ is winding inductance
- $K_e$ is the back-EMF constant
- $\omega$ is angular velocity

The torque produced is proportional to current:

$$\tau = K_t I$$

Where $K_t$ is the torque constant. For an ideal motor in SI units, $K_t = K_e$ numerically.

### Torque-Speed Relationship

At steady state (constant velocity, $dI/dt = 0$):

$$\omega = \frac{V}{K_e} - \frac{R}{K_e K_t}\tau$$

This describes a linear relationship: as load torque increases, steady-state speed decreases. Key operating points:

- **Stall torque** ($\omega = 0$): $\tau_{stall} = \frac{K_t V}{R}$
- **No-load (free-run) speed** ($\tau = 0$): $\omega_{max} = \frac{V}{K_e}$

**(svg_diagram) Torque-Speed Curve**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 350">
<text x="250" y="25" font-size="16" text-anchor="middle" font-weight="bold">Torque-Speed Curve (svg_diagram)</text>
<line x1="60" y1="300" x2="460" y2="300" stroke="black" stroke-width="2" />
<line x1="60" y1="300" x2="60" y2="50" stroke="black" stroke-width="2" />
<text x="260" y="330" font-size="14" text-anchor="middle">Torque (τ)</text>
<text x="25" y="175" font-size="14" text-anchor="middle" transform="rotate(-90 25 175)">Speed (ω)</text>
<line x1="60" y1="60" x2="450" y2="290" stroke="blue" stroke-width="3" />
<circle cx="60" cy="60" r="4" fill="blue" />
<text x="70" y="55" font-size="12">ω_max (no-load)</text>
<circle cx="450" cy="290" r="4" fill="blue" />
<text x="330" y="285" font-size="12">τ_stall</text>
<line x1="60" y1="175" x2="255" y2="175" stroke="gray" stroke-dasharray="4" />
<line x1="255" y1="175" x2="255" y2="300" stroke="gray" stroke-dasharray="4" />
<text x="260" y="195" font-size="12">Operating point (max power)</text>
</svg>

Maximum mechanical power output occurs at approximately half of stall torque and half of no-load speed, since power is the product of torque and speed and this quadratic relationship peaks at the midpoint.

### Direction and Speed Control Methods

**H-Bridge Circuit (Direction Control)**

An H-bridge uses four switches (typically MOSFETs or BJTs) arranged so current can flow through the motor in either direction.

```mermaid
graph TD
    subgraph HBridge["H-Bridge Topology"]
        VCC[+V Supply] --> S1[Switch 1]
        VCC --> S3[Switch 3]
        S1 --> M1[Motor Terminal A]
        S3 --> M2[Motor Terminal B]
        M1 --> S2[Switch 2]
        M2 --> S4[Switch 4]
        S2 --> GND[Ground]
        S4 --> GND
    end
```

Switch states:

- S1 + S4 closed, S2 + S3 open → current flows A→B (forward)
- S2 + S3 closed, S1 + S4 open → current flows B→A (reverse)
- All open → coast (high impedance)
- S1 + S3 closed (or S2 + S4) → brake (short across motor)

[Unverified] Simultaneously closing S1 and S2 (or S3 and S4) creates a direct short across the supply ("shoot-through") and will typically damage the switches; exact failure behavior depends on the specific driver IC's protection circuitry.

**Pulse Width Modulation (PWM) for Speed Control**

Rather than varying the analog voltage continuously, PWM switches the full supply voltage on and off rapidly. The effective (average) voltage seen by the motor is:

$$V_{avg} = D \cdot V_{supply}$$

Where $D$ is the duty cycle (0 to 1).

```mermaid
graph LR
    A[Controller sets duty cycle D] --> B[PWM Generator]
    B --> C[Gate Driver]
    C --> D1[H-Bridge Switches]
    D1 --> E[Motor Winding - averages switching into effective DC level]
```

**Key Points:**

- PWM frequency is typically chosen well above the motor's electrical and mechanical time constants (commonly 1–20 kHz for small DC motors) so the motor's inductance smooths current ripple and the shaft does not audibly vibrate at the switching frequency
- Too low a PWM frequency causes audible whine and torque ripple; too high increases switching losses in the driver electronics
- The motor's own inductance acts as a natural low-pass filter, so current ripple is typically much smaller than voltage ripple

### Current Sensing and Limiting

Because stall current can be many times the rated running current (limited only by winding resistance $R$, since $I_{stall} = V/R$), current sensing is critical for protecting hardware.

Common current sensing approaches:

- **Shunt resistor**: A small, known resistance placed in series with the motor; voltage drop across it is proportional to current (Ohm's Law)
- **Hall-effect current sensor**: Non-contact sensing based on the magnetic field around a current-carrying conductor, avoiding power dissipation in a shunt

Current limiting is typically implemented as an inner control loop (cycle-by-cycle current limiting) beneath an outer speed or position loop, cutting PWM duty cycle if measured current exceeds a threshold.

### Back-EMF and Speed Sensing

When a DC motor spins, it generates a back-EMF voltage proportional to its angular velocity ($V_{emf} = K_e \omega$). This has two practical implications:

1. **Sensorless speed estimation**: By briefly disconnecting drive current and measuring the induced voltage, an approximate speed can be inferred without a dedicated sensor. [Inference] This technique is more commonly associated with BLDC sensorless commutation than with simple brushed DC speed control, where dedicated encoders are more typical in practice.
2. **Regenerative braking**: When a motor is driven faster than its input voltage would normally produce (e.g., an external load spins it), back-EMF can exceed supply voltage, pushing current back into the supply — a mechanism exploited in regenerative braking systems.

### Encoders for Closed-Loop Control

Since motor torque-speed behavior varies with load and voltage, closed-loop control requires feedback. Common sensing hardware:

- **Incremental rotary encoders**: Output quadrature pulses (two channels, 90° out of phase) allowing direction and relative position/speed measurement
- **Absolute encoders**: Provide a unique code per shaft position, retaining position information even after power loss
- **Hall effect sensors**: Lower resolution, commonly embedded in BLDC motors for commutation timing

Quadrature decoding logic:

```mermaid
stateDiagram-v2
    [*] --> State00
    State00 --> State01: CW
    State01 --> State11: CW
    State11 --> State10: CW
    State10 --> State00: CW
    State00 --> State10: CCW
    State10 --> State11: CCW
    State11 --> State01: CCW
    State01 --> State00: CCW
```

### Motor Drivers and ICs

**Key Points:**

- Discrete H-bridge designs require gate drivers, flyback diode protection, and dead-time management between switch transitions
- Integrated driver ICs (e.g., dual H-bridge chips common in hobbyist robotics) bundle switches, protection diodes, and sometimes current sensing into a single package
- For higher current/voltage applications, discrete MOSFET H-bridges with dedicated gate driver ICs are typical, since integrated packages have thermal and current ceiling limits

**Flyback Diodes**: Motor windings are inductive, so abruptly interrupting current induces a large voltage spike (per $V = -L\frac{dI}{dt}$). Flyback (freewheeling) diodes across switches or motor terminals provide a path for this inductive current, protecting switches from damage.

### Practical Example: Simple Speed Control Loop

**Example:**

```mermaid
flowchart TD
    A[Desired Speed Setpoint] --> B[Compare with Encoder Feedback]
    B --> C[Error Signal]
    C --> D[Controller e.g., PID]
    D --> E[PWM Duty Cycle Output]
    E --> F[Motor Driver / H-Bridge]
    F --> G[DC Motor]
    G --> H[Encoder]
    H --> B
```

Pseudocode outline:

```c
// Simplified speed control loop
float setpoint_rpm = 200.0;
float measured_rpm = read_encoder_speed();
float error = setpoint_rpm - measured_rpm;

float duty_cycle = pid_controller(error);  // controller computes correction
duty_cycle = clamp(duty_cycle, 0.0, 1.0);

set_pwm_duty(motor_pwm_channel, duty_cycle);
set_direction_pins(forward);
```

[Unverified] Exact clamping and anti-windup behavior in a production system depends on the specific PID implementation and hardware constraints; the snippet above illustrates structure only, not a validated control implementation.

### Common Pitfalls

- **Ignoring stall current**: Under a locked-rotor condition, current is limited only by winding resistance, which can exceed driver or wiring ratings within milliseconds
- **Insufficient flyback protection**: Leads to voltage spikes that can destroy switching transistors
- **PWM frequency in audible range**: Causes motor whine and potential mechanical resonance
- **Neglecting deadtime in H-bridge switching**: Switching one side off and the other on without a brief delay risks shoot-through current

### Related Topics

- Motor driver IC selection and thermal derating
- BLDC commutation strategies (trapezoidal vs. field-oriented control)
- Encoder resolution and quadrature decoding implementation
- PID tuning for motor speed/position loops
- Regenerative braking circuit design
- Stepper motor control as an alternative actuation method