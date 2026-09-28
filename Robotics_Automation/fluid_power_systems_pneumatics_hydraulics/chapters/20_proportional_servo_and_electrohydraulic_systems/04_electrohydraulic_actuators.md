## Electrohydraulic Actuators


### Overview

Electrohydraulic actuators combine hydraulic power (offering high force density and stiffness) with electronic control (offering precision, programmability, and integration with digital control systems). This topic covers the actuator side of electrohydraulic systems — how cylinders and motors are equipped with sensing and control elements to become precisely commandable position, velocity, or force actuators — building on the proportional and servo valve technology covered separately, which provides the flow/pressure control these actuators depend on.

### Defining Electrohydraulic Actuation

An electrohydraulic actuator, in the broad sense used here, is a hydraulic cylinder or motor integrated with position, velocity, or force feedback sensing and controlled via a proportional or servo valve under closed-loop electronic control, rather than a purely mechanically or manually controlled hydraulic actuator. The actuator itself (cylinder or motor) remains conventional in its core hydraulic function; what distinguishes an electrohydraulic actuator system is the integration of sensing, valve control, and a control algorithm (commonly PID or a more advanced control scheme) into a coordinated closed-loop system.

### Position Feedback Sensing for Cylinders

**Magnetostrictive Linear Position Transducers (MLDTs)**

A widely used technology for precise cylinder rod position feedback, magnetostrictive transducers use a waveguide wire running the length of a sensing element (often integrated into the cylinder rod or an external sensor rod), with a magnet mounted on the moving piston. A current pulse sent down the waveguide interacts with the magnet's field, generating a torsional strain wave that travels back along the waveguide at a known speed; the time delay for this returning signal to reach a sensing coil precisely indicates magnet (and therefore piston) position.

**Advantages of Magnetostrictive Sensing**

- Non-contact sensing (the magnet does not physically touch the waveguide), avoiding wear associated with contact-type position sensors
- High resolution and absolute position output (position is known immediately on power-up, without requiring a homing/reference cycle, unlike some incremental encoder-based systems)
- Can be integrated internally within the cylinder rod bore in some cylinder designs, or externally as a separate transducer rod alongside the cylinder

**Linear Potentiometers**

A simpler, lower-cost alternative using a resistive element and a wiper mechanically connected to the moving element; output voltage varies proportionally with position. Generally offers lower resolution and is subject to mechanical wear at the wiper contact compared to non-contact magnetostrictive sensing, but remains a viable lower-cost option for less demanding precision requirements. [Inference — this cost/precision/wear trade-off between linear potentiometers and magnetostrictive transducers reflects widely recognized general sensor technology characteristics.]

**Linear Encoders**

Optical or magnetic incremental (or absolute) linear encoders can also be used for cylinder position feedback, offering high resolution and, in absolute encoder variants, position retention through power loss without requiring a re-homing cycle; incremental encoder variants typically require a homing routine on startup to establish a position reference.

### Velocity and Acceleration Sensing

Velocity feedback can be derived by differentiating position feedback signals (common in systems using position transducers as the primary sensor) or measured more directly via a tachometer-type sensor on a rotary hydraulic motor's output shaft. For rotary electrohydraulic actuators, shaft encoders (incremental or absolute) provide both position and, via differentiation or dedicated velocity output, speed feedback.

### Force/Pressure Feedback

**Load Cells**

Direct force measurement via a load cell mounted in-line with the actuator's mechanical output provides the most direct force feedback, commonly used in materials testing machines and high-precision force-control applications where indirect pressure-based force estimation is insufficiently accurate.

**Pressure-Based Force Estimation**

For many industrial and mobile applications, force is estimated indirectly from measured cylinder pressure (using pressure transducers on one or both cylinder chambers) combined with known effective piston area, per:

$$F = P_1 A_1 - P_2 A_2$$

where $P_1$, $A_1$ are pressure and effective area on the extending side and $P_2$, $A_2$ are pressure and effective area on the opposing side (accounting for the rod-side area reduction). This pressure-based approach is generally less accurate than a dedicated load cell (since it doesn't account for internal friction, seal drag, or other losses between hydraulic force and actual mechanical output force) but is significantly lower cost and sufficient for many closed-loop pressure/force control applications. [Inference — the general accuracy trade-off between direct load cell measurement and pressure-based force estimation is a well-recognized characteristic in electrohydraulic system design; the magnitude of the discrepancy depends heavily on the specific actuator's friction/seal characteristics.]

### Closed-Loop Control Architecture

```mermaid
flowchart TD
    A[Commanded position/velocity/force setpoint] --> B[Controller: PID or advanced control algorithm]
    C[Position sensor: magnetostrictive/potentiometer/encoder] --> D[Feedback signal]
    E[Pressure sensor or load cell, if force control] --> D
    D --> B
    B --> F[Error = setpoint minus feedback]
    F --> G[Control algorithm computes correction output]
    G --> H[Command signal to proportional or servo valve]
    H --> I[Valve meters flow to actuator]
    I --> J[Actuator moves - cylinder extends/retracts or motor rotates]
    J --> C
    J --> E
```

### Control Modes

**Position Control**

The most common electrohydraulic actuator control mode: the controller drives the actuator to reach and hold a commanded position, using position feedback in a closed loop, common in applications like injection molding platen positioning, test rig actuators, and precision machine axes.

**Velocity Control**

Controls actuator speed to a commanded value rather than a fixed endpoint position, useful in applications like continuous-motion processes or where speed profile (rather than final position) is the primary control objective.

**Force/Pressure Control**

Controls output force (via load cell feedback) or pressure (via pressure transducer feedback) to a commanded setpoint, common in clamping, pressing, and materials testing applications where the force applied — not the resulting position — is the controlled variable.

**Mode Switching and Combined Control**

Many practical applications require switching between control modes during a single cycle — for example, a press cycle that uses position control during rapid approach, then switches to force control once contact with the workpiece is detected, ensuring precise final force application without needing to precisely predict the exact position at which contact will occur. [Inference — position-to-force mode switching in press/clamp applications is a widely used practical control strategy in electrohydraulic system design, adapted to the specific process requirements of each application.]

### Rotary Electrohydraulic Actuators

While cylinders (linear actuators) are the most common electrohydraulic actuator type discussed, hydraulic motors under closed-loop electronic control (using a proportional or servo valve controlling motor speed/torque, combined with shaft encoder or tachometer feedback) serve analogous functions for rotary motion applications — winding/unwinding systems, rotary indexing tables, and other applications requiring precise, electronically controlled rotational speed or position.

### Electrohydraulic Actuator Assembly Concept (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300">
<text x="340" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Electrohydraulic Cylinder with Position Feedback (svg_diagram)</text>

<rect x="80" y="120" width="280" height="60" fill="#ccc" stroke="#333" stroke-width="2" />
<rect x="360" y="140" width="140" height="20" fill="#999" stroke="#333" stroke-width="2" />
<text x="220" y="110" text-anchor="middle" font-size="11" font-weight="bold" fill="#333">Hydraulic cylinder</text>

<line x1="90" y1="150" x2="480" y2="150" stroke="#2e6ea6" stroke-width="2" stroke-dasharray="4,3" />
<circle cx="360" cy="150" r="8" fill="#c0392b" />
<text x="360" y="200" text-anchor="middle" font-size="9" fill="#c0392b">Piston magnet</text>
<text x="220" y="200" text-anchor="middle" font-size="9" fill="#2e6ea6">Magnetostrictive waveguide (position sensing)</text>

<path d="M 90 150 L 50 150 L 50 220" stroke="#2e6ea6" stroke-width="2" fill="none" />
<text x="50" y="235" text-anchor="middle" font-size="9" fill="#2e6ea6">Position signal</text>
<text x="50" y="248" text-anchor="middle" font-size="9" fill="#2e6ea6">to controller</text>

<rect x="520" y="120" width="100" height="60" fill="#f5eadd" stroke="#333" stroke-width="2" />
<text x="570" y="145" text-anchor="middle" font-size="10" fill="#333">Proportional/</text>
<text x="570" y="160" text-anchor="middle" font-size="10" fill="#333">servo valve</text>
<line x1="500" y1="150" x2="520" y2="150" stroke="#333" stroke-width="4" />

<circle cx="100" cy="120" r="10" fill="none" stroke="#1a6b34" stroke-width="2" />
<text x="100" y="105" text-anchor="middle" font-size="8" fill="#1a6b34">P1</text>
<circle cx="380" cy="120" r="10" fill="none" stroke="#1a6b34" stroke-width="2" />
<text x="380" y="105" text-anchor="middle" font-size="8" fill="#1a6b34">P2</text>
</svg>

### System-Level Considerations

**Hydraulic Power Unit Sizing**

Electrohydraulic actuators demanding high bandwidth (fast response, especially with servo valves) require a hydraulic power unit capable of supplying flow and maintaining pressure stability under rapidly changing demand, since inadequate pump response or excessive line/accumulator compliance can limit achievable actuator bandwidth regardless of how capable the valve and controller are.

**Structural Stiffness**

The mechanical structure connecting the actuator to its load and to the sensing elements must be sufficiently stiff that structural compliance/flex doesn't introduce position or force measurement errors, particularly relevant in high-precision or high-bandwidth applications where even small structural deflections can be a meaningful fraction of the required control accuracy.

**Control Loop Tuning**

PID (or more advanced) control loop tuning must account for the specific dynamics of the hydraulic actuator, valve, and load combination — an poorly tuned loop can result in sluggish response (excessive damping) or oscillation/instability (insufficient damping or excessive gain), and tuning approaches developed for purely electrical or mechanical systems don't always transfer directly to hydraulic systems' distinct dynamic characteristics (fluid compressibility, valve nonlinearity, friction). [Inference — the general point that hydraulic system control tuning has distinct dynamic considerations compared to purely electromechanical systems is well recognized in electrohydraulic control literature, though the specific tuning approach for any given application requires system-specific analysis.]

### Common Issues in Electrohydraulic Actuator Systems

- **Sensor signal noise or drift**: can introduce control errors or instability if not adequately filtered/conditioned before reaching the controller
- **Valve/actuator dynamic mismatch**: a valve with insufficient bandwidth for the actuator's control requirements will limit overall system performance regardless of controller sophistication
- **Structural compliance masquerading as control problems**: apparent control instability or inaccuracy can sometimes stem from mechanical flex in the load path rather than an actual control loop tuning issue, making this an important diagnostic consideration
- **Contamination affecting valve performance** (particularly with servo valves): as covered in servo valve construction, fine metering clearances make contamination a significant risk to sustained system accuracy over time

### Key Points

- Electrohydraulic actuators combine conventional hydraulic cylinders/motors with position, velocity, or force feedback sensing and closed-loop electronic control via proportional or servo valves.
- Magnetostrictive linear position transducers are widely favored for precision cylinder position feedback due to non-contact operation and absolute position output without homing.
- Force control can use direct load cell feedback (more accurate) or pressure-based estimation (lower cost, less accurate due to friction/seal losses not being captured).
- Practical applications often require switching control modes during a cycle (e.g., position control during approach, force control during final engagement).
- System-level factors — hydraulic power unit response, structural stiffness, and control loop tuning specific to hydraulic system dynamics — all affect achievable actuator performance beyond the sensor and valve components alone.

**Related Topics**

- Proportional directional and pressure valves / Servo valve construction and operation (the valve technology enabling actuator control)
- PID control loop tuning for hydraulic systems
- Magnetostrictive and encoder position sensing technologies
- Load cells and force measurement in materials testing applications
- Hydraulic power unit dynamic response and accumulator use for bandwidth support