## Constant Force Actuators and Active Contact Flanges


### Overview

A **constant force actuator** is a compliant device placed between a robot flange and a process tool that applies a regulated, nearly position-independent force along one axis (usually the tool's approach axis). An **active contact flange** (ACF) is a specific implementation: a pneumatic or electromechanical flange with an internal piston, position sensor, and closed-loop pressure or force control, so that contact force is a commanded, programmable, and monitored variable rather than a by-product of robot position.

Industrial robots are repeatable but not accurate in absolute terms, and workpieces carry geometric and fixturing variation. For contact processes such as grinding, sanding, polishing, deburring, and surface treatment, removal depends on contact pressure. A rigid tool turns every position error into a force error. A constant force actuator decouples the two: the robot supplies gross motion, and the actuator supplies fine, force-regulated motion over a short stroke.

**Key Points**

- The actuator absorbs position error within its stroke while holding force approximately constant.
- Force is set by air pressure (pneumatic) or by motor/coil current (electromechanical), independent of stroke position within limits.
- Active designs add a position sensor and a control loop to compensate friction, gravity, and supply variation.
- Stroke is finite; once the stroke is exhausted the device behaves as a rigid link.
- Orientation relative to gravity changes the effective force unless compensated.

### Operating Principle

#### Pneumatic Force Generation

A pneumatic piston with effective area $A_{eff}$ at regulated gauge pressure $P_{reg}$ produces a force:

$$F_{out} \approx P_{reg} \cdot A_{eff} - F_{fric} - F_{g}$$

where $F_{fric}$ is seal friction (sign depends on direction of motion) and $F_g$ is the gravity component of the moving mass along the actuation axis. Because air is compressible and the supply is regulated, $P_{reg}$ stays nearly constant as the piston moves, giving an effective stiffness near zero over the stroke.

**Example**

A flange has a piston bore of 50 mm.

$$A_{eff} = \frac{\pi (0.050)^2}{4} \approx 1.96 \times 10^{-3}\ \text{m}^2$$

At 3 bar gauge (300 000 Pa):

$$F_{out} \approx 300000 \cdot 1.96\times10^{-3} \approx 589\ \text{N}$$

Setting the regulator to 0.5 bar gives approximately 98 N. [Inference] Measured force at low settings is typically less accurate than at high settings because seal breakaway friction forms a larger fraction of the total.

#### Gravity Compensation

If the tool and moving piston assembly have mass $m$ and the actuation axis is tilted by angle $\theta$ from vertical, the gravity component is:

$$F_g = m\, g \cos\theta$$

For a downward-pressing tool, gravity adds to the force; for an upward-pressing tool it subtracts. At low working forces (for example, 20 N polishing with a 2 kg floating mass, where $m g \approx 19.6\ \text{N}$), gravity can equal the entire setpoint. Active flanges therefore compensate using an inclinometer, the robot's tool orientation, or a calibration routine.

#### Effective Stiffness

For an ideal isobaric chamber, stiffness is approximately zero. For a sealed or finite-volume chamber of volume $V$ at pressure $P$ with piston area $A$, polytropic stiffness is approximately:

$$k_{air} \approx \frac{\gamma P A^2}{V}$$

where $\gamma$ is the polytropic index (about 1.4 for adiabatic air). Larger chamber volume or a connected reservoir lowers $k_{air}$. [Inference] Practical units combine a regulator and sufficient volume to keep effective stiffness low across the stroke.

### Architectures

```mermaid
flowchart TD
    A[Constant Force Devices] --> B[Passive]
    A --> C[Pneumatic Regulated]
    A --> D[Active Closed-Loop]
    B --> B1[Spring or elastomer]
    B --> B2[Counterweight]
    C --> C1[Piston with manual regulator]
    C --> C2[Piston with proportional regulator]
    D --> D1[Active pneumatic with position and force feedback]
    D --> D2[Voice coil or linear motor]
    D --> D3[Series elastic actuator]
```

#### Passive Spring Compliance

Force follows $F = k x$. Simple and unpowered, but force changes with deflection, and there is no programmability.

#### Manually Regulated Pneumatic Actuators

A single regulator sets pressure. Reliable and inexpensive, but force cannot change during the program and friction hysteresis is uncompensated.

#### Proportional-Valve Pneumatic Actuators

An electronically controlled proportional pressure regulator is commanded from the robot controller through analog output or fieldbus, allowing force to change between program segments (for example, lighter force near edges). Response is limited by valve and line dynamics.

#### Active Contact Flange (Closed-Loop Pneumatic)

The flange integrates a piston, one or more pressure sensors, a position sensor (such as an LVDT, magnetostrictive, or potentiometric sensor), and onboard electronics. The control loop uses pressure feedback to regulate force and position feedback to center the piston in its stroke and detect end-stops. Typical features include:

- Programmable force setpoint and force profile
- Gravity and tool-weight compensation
- Stroke-position output to the robot controller for path correction
- Force and position logging for process traceability

#### Electromechanical Actuators

A voice coil actuator or linear motor generates force proportional to current:

$$F = K_f\, I$$

where $K_f$ is the force constant and $I$ is coil current. This gives fast, precise, low-friction force control with high bandwidth, with the trade-offs of higher cost, limited peak force, and heat dissipation in the coil.

#### Series Elastic Actuators

A motor drives the load through a known spring; force is inferred from spring deflection $F = k\,\Delta x$ and controlled by regulating that deflection. This provides accurate force sensing and shock tolerance, at the cost of reduced bandwidth.

### Comparison of Architectures

| Attribute | Passive spring | Manual pneumatic | Proportional pneumatic | Active contact flange | Voice coil / electromechanical |
| --- | --- | --- | --- | --- | --- |
| Force vs. stroke | Rises linearly | Nearly constant | Nearly constant | Controlled constant | Controlled constant |
| Programmable force | No | No | Yes | Yes | Yes |
| Friction compensation | No | No | No | Yes | Inherent (low friction) |
| Bandwidth | N/A (passive) | Low | Low to moderate | Moderate | High |
| Force accuracy | Low | Moderate | Moderate | High | High |
| Process data | None | None | Pressure | Force, position | Current, position |
| Typical force range | Small to medium | Small to large | Small to large | Medium to large | Small to medium |
| Relative cost | Low | Low | Moderate | High | High |

[Inference] Ranges and relative costs are general characterizations and vary by manufacturer and model.

### Control Architecture

#### Force Control Loop

An active flange typically runs a cascaded or hybrid loop:

$$u(t) = K_p\, e_F(t) + K_i \int_0^t e_F(\tau)\,d\tau + K_d \frac{de_F}{dt}, \qquad e_F = F_{des} - F_{meas}$$

where $u$ is the valve or actuator command. An outer force loop sets a target pressure, and an inner pressure loop drives the proportional valve. A secondary position loop keeps the piston near mid-stroke by commanding slow robot corrections (stroke centering).

#### Stroke Centering and Robot Coordination

Because the actuator's stroke is limited (commonly tens of millimeters at most, product dependent), the robot must follow slow position drift. A common scheme feeds the piston position error $x_p - x_{mid}$ back to the robot as a velocity or offset correction along the actuation axis:

$$\dot{z}_{robot} = K_c\,(x_p - x_{mid})$$

This keeps the actuator within its linear region while the actuator itself handles fast disturbances.

#### Control Interfaces

| Interface | Use |
| --- | --- |
| Analog I/O (0 to 10 V or 4 to 20 mA) | Force setpoint and position readback |
| Digital I/O | Enable, contact flag, fault, end-stop warning |
| Fieldbus (EtherNet/IP, PROFINET, EtherCAT, and similar) | Setpoints, profiles, diagnostics, logging |
| Robot-vendor software packages | Integrated force-control instructions |

**Example**

Pseudo-sequence for a sanding pass using an active contact flange:



```
1. Move to approach pose 30 mm above surface along tool axis
2. Enable flange; run gravity/tool-weight compensation at working orientation
3. Set force setpoint to 25 N
4. Descend at low speed until contact flag asserts
5. Ramp force setpoint from 5 N to 25 N over 0.5 s
6. Traverse path at programmed feed, with stroke-centering enabled
7. Monitor force error; flag fault if deviation exceeds tolerance for longer than a set time
8. Ramp force down, retract, disable flange
```

### Performance Characteristics

| Characteristic | Meaning | Design implication |
| --- | --- | --- |
| Force range | Minimum to maximum controllable force | Match to process; low-end accuracy limited by friction |
| Force accuracy and repeatability | Error from setpoint | Determines finish consistency |
| Stroke | Available compliant travel | Must exceed worst-case part and path deviation with margin |
| Breakaway force | Force needed to start piston motion | Limits low-force performance |
| Hysteresis | Force difference between forward and reverse motion | Degrades repeatability |
| Bandwidth and response time | How quickly force follows setpoint or disturbance | Governs ability to follow surface changes at speed |
| Payload and moment capacity | Tool mass and side loads the guide can carry | Radial loads from process must stay within the guide rating |
| Duty cycle and air consumption | Continuous operation and air demand | Sizing of supply and exhaust |

#### Dynamic Following Limit

To follow a surface profile with spatial wavelength $\lambda$ and amplitude $a$ at traverse speed $v$, the required actuator velocity and acceleration are approximately:

$$\dot{x}_{max} \approx \frac{2\pi a v}{\lambda}, \qquad \ddot{x}_{max} \approx a\left(\frac{2\pi v}{\lambda}\right)^2$$

**Example**

A weld seam ripple has $a = 1\ \text{mm}$ and $\lambda = 20\ \text{mm}$, traversed at $v = 100\ \text{mm/s}$.

$$\dot{x}_{max} \approx \frac{2\pi \cdot 1 \cdot 100}{20} \approx 31.4\ \text{mm/s}$$



$$\ddot{x}_{max} \approx 1 \cdot \left(\frac{2\pi \cdot 100}{20}\right)^2 \approx 987\ \text{mm/s}^2$$

Required acceleration scales with the square of traverse speed, so doubling speed quadruples the dynamic demand. The piston and tool inertia $m$ require a force margin of roughly $m\,\ddot{x}_{max}$ beyond the setpoint to stay in contact. [Inference] Real following performance also depends on valve response, air-line volume, and friction, and must be validated experimentally.

### Mechanical Design Elements

- **Piston and cylinder:** low-friction seals or air-bearing (frictionless) pistons. Air-bearing designs reduce stick-slip and hysteresis but need clean, dry air and have lower side-load capacity.
- **Linear guide:** bearings or flexures constraining motion to a single axis and resisting side loads and moments from tangential process forces.
- **Position sensor:** non-contact sensors preferred for durability.
- **Mechanical end-stops:** protect the piston at stroke limits.
- **Lock or pin:** secures the actuator rigid for transport, tool changes, or when rigid behavior is desired.
- **Mounting interface:** standard flange pattern, often combined with a tool changer.
- **Multi-axis variants:** some devices combine axial constant force with radial compliance to follow contours.

### Integration with Robots and Process Tools

```mermaid
flowchart LR
    R[Robot Controller] -->|Path and setpoints| F[Active Contact Flange Controller]
    F -->|Valve command| V[Proportional Valve]
    V --> P[Pneumatic Piston]
    P --> T[Process Tool: sander, grinder, polisher]
    S1[Pressure Sensor] --> F
    S2[Position Sensor] --> F
    F -->|Stroke position, force, status| R
    T -->|Contact with workpiece| W[Workpiece]
```

#### Placement in the Tool Stack

A typical order from robot to workpiece is: robot flange, tool changer (optional), active contact flange, force/torque sensor (optional, for independent verification), process tool (sander, grinder, polisher, deburring spindle), abrasive or cutter. Placing the actuator close to the tool minimizes the moving mass and leverage that must be balanced.

#### Mass and Balance

The mass carried by the moving piston must be known and fixed, since gravity compensation depends on it. Changes in tool mass (for example, abrasive wear, accessory changes) alter the effective force offset. The tool center of gravity should lie near the actuation axis to limit moment loads on the guide.

#### Coordination with Wrist Force/Torque Sensors

A separate force/torque sensor, when present, can validate the actuator's force and detect tangential loads. Using both introduces the risk of competing control loops; the usual practice is to let the actuator control normal force and use the F/T sensor for monitoring or low-bandwidth outer corrections. [Inference] The best division of control authority depends on the application and vendor software.

### Calibration and Setup

1. **Mount and align** the actuation axis with the tool's contact direction and the tool center point (TCP).
2. **Define the TCP** at the abrasive or cutter contact point.
3. **Weigh the moving mass** or run the built-in tool-weight identification routine.
4. **Run gravity compensation** at the working orientation(s); repeat if orientation changes substantially.
5. **Zero the force and position sensors** with the tool unloaded.
6. **Verify force** against a reference load cell or scale at several setpoints.
7. **Set stroke limits and warnings** for end-stop proximity.
8. **Tune the control gains** at the working speed and force; check for oscillation or sluggish response.

### Applications

| Process | Role of constant force |
| --- | --- |
| Sanding and paint finishing | Uniform pressure for even finish and consistent paint-defect removal |
| Grinding and weld blending | Controlled stock removal despite seam height variation |
| Polishing and buffing | Low, stable force for cosmetic finish |
| Deburring and edge finishing | Constant contact across casting or machined edge variation |
| Surface cleaning and laser or plasma treatment | Constant contact or standoff distance following a surface |
| Pressing, insertion, and assembly | Limited and controlled insertion force |
| Inspection and contact measurement | Gentle contact with repeatable force |
| Composite layup and consolidation | Uniform roller or compaction pressure |

### Sensing and Process Monitoring

- **Force trace:** deviation from setpoint indicates path or part problems.
- **Stroke position:** persistent offset to one end suggests part, fixture, or calibration error; hitting an end-stop indicates lost compliance.
- **Supply pressure and air flow:** detect leaks and supply faults.
- **Cycle-level statistics:** drift in required force for a constant removal result can indicate abrasive wear. [Inference] Using force or stroke trends for wear prediction requires process-specific validation.

### Selection Criteria

**Key Points**

1. **Force range and accuracy:** the lowest working force must remain well above breakaway and noise levels.
2. **Stroke:** exceed the worst-case combined part, fixture, and path error with margin.
3. **Bandwidth:** adequate for the surface curvature and traverse speed (see dynamic following limit).
4. **Moving mass and side loads:** within the guide and piston rating.
5. **Control interface:** compatibility with the robot controller and fieldbus.
6. **Orientation capability:** gravity compensation across all tool orientations used.
7. **Environment:** dust, coolant, and temperature tolerance; sealing and filtration needs.
8. **Maintenance:** seal or bearing service intervals, air quality requirements.

### Common Problems and Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Force lower or higher than setpoint | Uncompensated gravity or tool mass change, sensor offset | Rerun weight identification and zeroing |
| Force oscillation | Control gains too high, long air lines, low damping | Reduce gains, shorten tubing, check valve |
| Force drops during traverse | Dynamic following limit exceeded | Reduce traverse speed, increase stroke or bandwidth |
| Actuator hits end-stop | Part deviation exceeds stroke; no stroke centering | Enable centering, adjust path offset, improve fixturing |
| Stick-slip or jerky contact | Seal friction, contamination, dry seals | Clean and filter air, service or replace seals |
| Poor repeatability at low force | Breakaway friction comparable to setpoint | Use air-bearing or voice-coil type, raise working force |
| Force varies between orientations | Gravity compensation not recalibrated | Recalibrate per orientation or use inclinometer compensation |
| Unexpected tool motion at power-down | Pressure loss without lock | Use lock or spring-return and defined safe state |
| Slow or lagging response | Restricted airflow, undersized valve | Increase tubing diameter, valve capacity, reduce line length |

### Safety Considerations

- Define a **safe state** on loss of air or power: the piston should lock, retract, or move to a known position instead of extending uncontrolled.
- Release stored pneumatic energy and apply lockout/tagout before service.
- Treat the floating tool as a moving mass: pinch and strike hazards exist within the stroke.
- Guard the cell against abrasive fragments, sparks, and dust, and control combustible dust where applicable.
- Verify that the robot's payload rating covers the actuator, tool, and process reaction forces.
- Behavior, ratings, and certified functions vary by manufacturer; consult product documentation and applicable safety standards for the installation.

### Conclusion

Constant force actuators and active contact flanges convert robotic contact processes from position-controlled to force-controlled operations. Pneumatic designs offer a low effective stiffness and adjustable force with modest cost, while active contact flanges add sensing, friction and gravity compensation, stroke centering, and data logging for tight process control. Electromechanical and series elastic designs extend bandwidth and accuracy at higher cost. Successful application depends on matching force range, stroke, and bandwidth to the process, compensating gravity and tool mass, coordinating actuator motion with the robot path, and maintaining clean air and sound safety practice.

**Related Topics**

- Radial compliance units and omnidirectional floating heads
- Force/torque sensor integration and impedance or admittance control
- Proportional pressure regulators and pneumatic servo valves
- Voice coil actuators and series elastic actuator design
- Grinding, sanding, and polishing end-effector process parameters
- Gravity compensation and tool-weight identification routines
- Robot path correction using stroke feedback
- Process data logging and quality traceability for contact finishing