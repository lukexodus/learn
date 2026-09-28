## Torque and Force Sensors


### Definition and Role

Torque and force sensors measure the mechanical load — rotational (torque) or linear (force) — applied to or transmitted through a component, providing feedback essential for closed-loop force/torque control, overload protection, process quality monitoring, and product testing. Unlike position or velocity sensors, which measure motion, torque and force sensors measure the mechanical effort producing or resisting that motion, typically by sensing the small elastic deformation a load induces in a precisely characterized structural element.

### Strain Gauge Fundamentals

Most torque and force sensors rely on the strain gauge as the fundamental sensing element: a thin conductive foil pattern bonded to (or deposited on) a structural member, whose electrical resistance changes proportionally as the underlying material deforms under load.

$$\frac{\Delta R}{R} = GF \cdot \varepsilon$$

Where $GF$ (gauge factor) is the strain gauge's sensitivity constant (typically around 2 for standard metallic foil gauges) and $\varepsilon$ is the mechanical strain experienced by the gauge.

**Wheatstone Bridge Configuration**

Because the resistance change from strain is very small, strain gauges are almost universally arranged in a Wheatstone bridge circuit — commonly a full bridge using four active gauges — to convert the small resistance change into a measurable differential voltage output while providing inherent temperature compensation (since gauges on opposite bridge arms experience matched thermal expansion effects that cancel in the bridge output) and rejecting common-mode effects unrelated to the load of interest.

### Torque Sensors

**Reaction (Static) Torque Sensors**

- Mounted in a fixed, non-rotating position between a torque-reacting structure (such as a motor mount or gearbox housing) and its supporting frame, measuring the reaction torque without requiring rotary signal transmission; simpler and generally more accurate/lower-cost than rotating (in-line) torque sensors due to the absence of rotating electrical interfaces.

**Rotary (In-Line) Torque Sensors**

- Installed directly in a rotating drivetrain (between a motor and load, for example), measuring torque as the shaft rotates; requires a method of transmitting the strain gauge signal from the rotating shaft to stationary measurement electronics:
  - **Slip Ring Coupling**: Physical brush contacts transmit signal and often excitation power across the rotating interface; simple and low-cost but subject to brush wear, contact noise, and limited maximum rotational speed.
  - **Rotary Transformer (Inductive) Coupling**: Contactless transfer of both excitation power and signal using transformer coupling across an air gap, similar in principle to a resolver's rotor excitation method; eliminates brush wear and contact noise, supporting higher speeds and longer service life than slip-ring designs.
  - **Telemetry (RF) Coupling**: Wireless radio-frequency transmission of the digitized strain signal from a rotating transmitter to a stationary receiver, avoiding any physical or close-proximity electromagnetic coupling requirement; used particularly in test and measurement applications requiring flexible sensor placement or very high rotational speeds.

**Surface Acoustic Wave (SAW) and Magnetoelastic Torque Sensors**

- **SAW Torque Sensors**: Use a surface acoustic wave device bonded to the shaft, where applied torque alters the propagation characteristics of an acoustic wave launched and received wirelessly (via RF interrogation), enabling entirely passive, wireless, contactless torque sensing without onboard power or slip rings.
- **Magnetoelastic Torque Sensors**: Exploit the magnetoelastic (Villari) effect, in which mechanical stress in a magnetized ferromagnetic shaft region alters its magnetic permeability in a torque-dependent manner, detected by a nearby stationary sensing coil without physical contact; used in some automotive electric power steering torque sensing applications for their contactless, wear-free operation.

### Force Sensors (Load Cells)

**Strain Gauge Load Cells**

- The dominant force sensing technology, using strain gauges bonded to a precisely designed elastic structural element (the "spring element") whose deformation under applied force is well characterized, converting force into a proportional bridge output voltage.
- Common spring element geometries include:
  - **S-Type (S-Beam) Load Cells**: Measure tension or compression force along a single axis, named for their S-shaped structural profile; widely used in hanging scale and tension measurement applications.
  - **Compression (Canister/Column) Load Cells**: Designed specifically for compressive loading, commonly used in tank/hopper weighing and press force monitoring.
  - **Bending Beam Load Cells**: Measure force via the bending strain induced in a cantilever or simply-supported beam element, common in platform scales and general industrial weighing.
  - **Shear Beam Load Cells**: Measure shear strain rather than bending strain in the beam element, offering better performance in off-center loading conditions than bending beam designs, widely used in truck scales and other large platform weighing systems.

**Piezoelectric Force Sensors**

- Use a piezoelectric crystal element that generates an electrical charge proportional to applied force; offer very high stiffness, wide dynamic range, and excellent high-frequency response, making them well suited to dynamic force measurement (impact testing, cutting force monitoring, vibration-related force measurement).
- A key limitation is that piezoelectric sensors inherently measure dynamic (changing) force rather than true static force, since the generated charge naturally leaks away (through the sensor's own internal and the measurement circuit's finite input impedance) over time under a sustained constant load — making them unsuitable for long-duration static force measurement without specialized charge-amplifier circuitry designed to extend the usable measurement time.

**Capacitive Force Sensors**

- Measure force via a change in capacitance between two closely spaced plates as applied force alters their separation or overlap area; offer good sensitivity and low power consumption, used in some precision and MEMS-scale force sensing applications.

**Multi-Axis Force/Torque Sensors**

- Combine multiple strain gauge bridges within a single sensor structure to simultaneously measure force and/or torque along multiple independent axes (commonly 6-axis sensors measuring $F_x, F_y, F_z, T_x, T_y, T_z$), widely used in robotic end-effector force sensing for tasks such as assembly (insertion force feedback), robotic surface finishing, and surgical robotics requiring haptic force feedback.

### Signal Conditioning and Output

- **Bridge Excitation and Amplification**: Raw bridge output voltage is typically in the millivolt range and requires precision instrumentation amplification, often with programmable gain to match the specific sensor's rated output and the measurement system's input range.
- **Analog Voltage/Current Output**: Many industrial load cells and torque sensors provide a conditioned analog output (commonly 0–10V or 4–20mA current loop) for direct connection to a PLC analog input or panel meter.
- **Digital Output**: Increasingly common in modern sensors, providing a digitized, often temperature-compensated and linearized output over protocols such as RS-485/Modbus, CANopen, or EtherCAT, simplifying integration into digital control systems and reducing susceptibility to analog signal noise over longer cable runs.

### Key Performance Specifications

- **Rated Capacity**: The maximum force/torque the sensor is designed to measure within its specified accuracy.
- **Nonlinearity**: The maximum deviation of the sensor's actual output from an ideal straight-line output across its rated range, typically specified as a percentage of full-scale output.
- **Hysteresis**: The difference in output reading at a given load depending on whether that load was approached from a lower or higher value, reflecting mechanical or material elastic imperfection in the sensing structure.
- **Overload Capacity**: The maximum load the sensor can withstand without permanent damage or calibration shift, typically expressed as a percentage of rated capacity (e.g., 150% safe overload) even though accuracy is not guaranteed above rated capacity.
- **Temperature Compensation Range**: The temperature range over which the sensor's stated accuracy specifications remain valid, relying on the Wheatstone bridge's inherent partial temperature compensation supplemented by additional compensation circuitry or calibration in precision sensors.

### Example

A robotic assembly cell uses a 6-axis strain-gauge force/torque sensor mounted at the robot's wrist to provide real-time force feedback during a precision peg-in-hole insertion task. The sensor's Wheatstone bridge outputs are digitized and transmitted over an EtherCAT interface directly to the robot controller, which uses the measured insertion force and torque to detect misalignment (via off-axis force/torque components) and adjust the robot's approach trajectory in real time — a force-controlled assembly strategy that would not be achievable using position feedback alone, since a purely position-controlled robot cannot detect or respond to unexpected contact forces during insertion.

### Torque/Force Sensing Signal Path

```mermaid
flowchart TD
    A[Applied Force or Torque] --> B[Elastic Deformation of Sensing Structure]
    B --> C[Strain Gauge Resistance Change]
    C --> D[Wheatstone Bridge Differential Voltage]
    D --> E{Rotating Interface Required?}
    E -->|Yes| F[Slip Ring, Rotary Transformer, or Telemetry Coupling]
    E -->|No| G[Direct Wired Connection]
    F --> H[Signal Conditioning and Amplification]
    G --> H
    H --> I{Output Format}
    I -->|Analog| J[0-10V or 4-20mA Output]
    I -->|Digital| K[Modbus, CANopen, or EtherCAT Output]
```

### Key Points

- Torque and force sensors predominantly use strain gauges in a Wheatstone bridge configuration to convert mechanical deformation into a measurable electrical signal with inherent temperature compensation.
- Rotary torque sensors require a signal/power transfer method across the rotating interface (slip ring, rotary transformer, or telemetry), while reaction torque sensors avoid this complexity by measuring in a fixed frame.
- Load cell spring element geometry (S-beam, compression, bending beam, shear beam) is selected based on the loading direction and application (tension, compression, platform weighing).
- Piezoelectric force sensors excel at dynamic force measurement but are unsuited to sustained static loads due to inherent charge leakage; strain gauge load cells remain the standard for static and quasi-static force measurement.
- Multi-axis force/torque sensors enable robotic force-controlled tasks (assembly, finishing, surgical robotics) that cannot be achieved through position feedback alone.

**Related Topics**

- Wheatstone bridge circuit design and strain gauge signal conditioning
- Robotic force/torque control and compliant motion strategies
- Piezoelectric sensing principles and dynamic force measurement
- Magnetoelastic and SAW contactless torque sensing technologies
- Load cell calibration and traceability standards
- Overload protection and mechanical safety margin design in force-sensing systems