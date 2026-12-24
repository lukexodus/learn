## Hydraulic and Pneumatic Actuator Control


### Overview

Hydraulic and pneumatic actuators use pressurized fluid (incompressible liquid, typically oil) or gas (compressible, typically air) respectively to produce linear or rotary motion. Unlike electric motors, control of these systems is mediated through valves that regulate fluid flow and pressure, introducing distinct dynamics — compressibility, fluid inertia, and nonlinear valve behavior — that shape control strategy.

### Fundamental Comparison

| Aspect | Hydraulic | Pneumatic |
| --- | --- | --- |
| Working fluid | Incompressible oil | Compressible air |
| Force/power density | Very high | Moderate |
| Precision of positioning | High (with servo valves) | Lower (compressibility causes "sponginess") |
| Speed of response | Moderate-fast | Fast for simple on/off; less precise for modulated position |
| System complexity | High (pumps, reservoirs, filtration, seals) | Lower (compressor, simpler plumbing) |
| Typical applications | Heavy machinery, industrial presses, aircraft control surfaces | Pick-and-place, grippers, simple linear actuation |
| Contamination sensitivity | High (requires filtration) | Lower |
| Cost | Higher | Lower |

[Unverified] These are general design tendencies rather than strict rules; specific system performance depends heavily on component selection (valve bandwidth, actuator sizing) and application requirements.

### Actuator Types

**Linear Actuators (Cylinders)**

- Single-acting: pressure applied on one side only; return via spring or gravity
- Double-acting: pressure can be applied to either side, enabling controlled motion in both directions

**Rotary Actuators**

- Hydraulic/pneumatic motors: continuous rotation, analogous in function to electric motors but driven by fluid flow rather than electric current
- Vane or rack-and-pinion rotary actuators: limited-angle rotation (e.g., 90°, 180°) common in valve actuation and robotic joints

### Basic System Architecture

```mermaid
flowchart LR
    A[Pump / Compressor] --> B[Reservoir / Accumulator]
    B --> C[Directional Control Valve]
    C --> D[Actuator - Cylinder/Motor]
    D --> E[Load]
    F[Pressure Relief Valve] --> B
    G[Filter] --> C
    H[Position/Pressure Sensor] --> D
    H --> I[Controller]
    I --> C
```

**Key Points:**

- Hydraulic systems require a pump to pressurize fluid drawn from a reservoir, along with filtration to prevent contamination-driven wear in tight-tolerance valve components
- Pneumatic systems draw from a compressor and typically include an air preparation stage (filter, regulator, lubricator — "FRL unit") before the control valve
- Pressure relief valves are safety-critical in both systems to prevent overpressure damage

### Valve Types and Control

**On/Off (Directional) Valves**

The simplest control approach: valves are either fully open or fully closed, routing flow to one side of the actuator or the other.

- Commonly solenoid-actuated, controlled by simple digital (binary) signals
- Produces bang-bang control: the actuator moves at (approximately) full speed until a limit or sensor trigger stops it
- Suitable for applications not requiring precise intermediate positioning (e.g., pick-and-place grippers, simple presses)

**Proportional Valves**

Valve opening is continuously variable, typically controlled by an analog voltage or current signal, allowing modulated flow rate and thus modulated actuator speed.

- Enables smoother, more controllable motion than on/off valves
- Introduces valve-specific nonlinearities (deadband near the closed position, hysteresis) that complicate control

**Servo Valves**

High-performance proportional valves designed for closed-loop position or force control, offering high bandwidth and low hysteresis.

- Common in aerospace (flight control surfaces) and precision industrial applications
- Significantly more expensive than proportional valves
- [Unverified] Bandwidth and precision specifications vary substantially across manufacturers and models; specific performance figures should be verified against the particular servo valve's datasheet rather than assumed generically.

```mermaid
flowchart TD
    A[Control Signal] --> B{Valve Type}
    B -->|Binary| C[On/Off Solenoid Valve]
    B -->|Analog| D[Proportional Valve]
    B -->|Analog, High-Bandwidth| E[Servo Valve]
    C --> F[Bang-Bang Actuator Motion]
    D --> G[Modulated Flow -> Modulated Speed]
    E --> H[Precise Closed-Loop Position/Force Control]
```

### Control Strategies

**On/Off Control**

Used with simple directional valves; the actuator is driven to an endpoint or until a limit switch/sensor threshold is reached.

- Simplest to implement, minimal control hardware/software complexity
- No intermediate position control; unsuitable for applications requiring precise positioning mid-stroke

**PID Position Control (Proportional/Servo Valve Systems)**

For applications requiring precise positioning, a PID (or similar) controller regulates valve opening based on position feedback:

```mermaid
flowchart TD
    A[Position Setpoint] --> B[Compare with Feedback]
    B --> C[Error]
    C --> D[PID Controller]
    D --> E[Valve Command Signal]
    E --> F[Proportional/Servo Valve]
    F --> G[Actuator]
    G --> H[Position Sensor - LVDT/Encoder]
    H --> B
```

**Key Points:**

- Linear Variable Differential Transformers (LVDTs) are commonly used for cylinder position feedback due to their robustness in harsh hydraulic environments
- Fluid compressibility (especially pneumatic) introduces a "spring-like" effect in the system dynamics, which can complicate stability if the controller is aggressively tuned, particularly for pneumatic systems given air's higher compressibility relative to hydraulic oil

**Pressure/Force Control**

Rather than (or in addition to) position, some applications control output force/pressure directly — relevant for pressing, clamping, or force-limited interaction tasks:

$$F = P \cdot A$$

Where $F$ is force, $P$ is fluid pressure, and $A$ is the effective piston area. A pressure control loop regulates $P$ (via a pressure sensor and valve/pump control) to achieve a desired force, which is directly relevant to compliant or force-limited robotic interaction tasks.

### Modeling Considerations

**Hydraulic Cylinder Dynamics (Simplified)**

The flow-pressure relationship through a valve orifice, and the resulting cylinder dynamics, are generally nonlinear. A commonly used simplified linearized model near an operating point:

$$Q = C_d A_v \sqrt{\frac{2\Delta P}{\rho}}$$

Where $Q$ is flow rate, $C_d$ is the discharge coefficient, $A_v$ is valve orifice area, $\Delta P$ is pressure differential across the valve, and $\rho$ is fluid density. This nonlinear (square-root) relationship between flow and pressure differential is a key reason hydraulic/pneumatic control is often more challenging to linearize than electric motor control.

**Key Points:**

- Because of this nonlinearity, controllers are often tuned or gain-scheduled around specific operating points rather than assuming a single linear model across the full operating range
- Fluid compressibility (particularly pneumatic) introduces an effective spring constant in the system model, contributing to resonant behavior that must be accounted for in controller design
- Friction in seals (static/Coulomb friction) is a significant nonlinearity affecting low-speed and near-zero-crossing control precision, similar in nature to friction effects in electromechanical servo systems

### Practical Example: Simplified Position Control Loop

**Example:**

```c
// Simplified hydraulic cylinder position control (proportional valve)
float position_setpoint = 150.0; // mm
float measured_position = read_lvdt();

float error = position_setpoint - measured_position;
float valve_command = pid_controller(error);

// Clamp to valve's operable signal range (e.g., +/-10V for proportional valve)
valve_command = clamp(valve_command, -10.0, 10.0);

set_valve_signal(valve_command);
```

[Unverified] Valve command polarity conventions, signal ranges, and deadband compensation requirements vary significantly by specific valve model and manufacturer; the snippet illustrates general control loop structure, not a validated implementation for any particular hardware.

### Common Pitfalls

- **Ignoring valve deadband**: Many proportional/servo valves have a small deadband near the null (closed) position; naive control without deadband compensation can cause limit-cycle oscillation or sluggish response near the setpoint
- **Underestimating compressibility effects (pneumatic)**: Treating a pneumatic system as if it behaves like an incompressible hydraulic system leads to poor tuning and unexpected sponginess/overshoot
- **Contamination-driven valve wear (hydraulic)**: Inadequate filtration accelerates wear in tight-tolerance servo valve components, degrading precision over time
- **Neglecting thermal effects**: Fluid viscosity (and thus system dynamics) changes with temperature, which can shift controller performance over an operating session, particularly in hydraulic systems

### Related Topics

- LVDT and pressure transducer signal conditioning
- Gain scheduling for nonlinear valve/actuator dynamics
- Pneumatic muscle and soft robotic actuator control
- Force/impedance control for compliant robotic interaction
- Hydraulic pump control (fixed vs. variable displacement, load-sensing systems)
- Servo valve frequency response and bandwidth specification