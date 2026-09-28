## Sensor Classification by Measurand and Application Domain


### Definition and Conceptual Basis

A **measurand** is the specific physical quantity, property, or condition that a sensor is designed to measure (e.g., displacement, temperature, force). Classifying sensors by measurand groups them according to *what physical phenomenon* they respond to, independent of the underlying transduction mechanism. Classifying by **application domain** instead groups sensors by *where and why* they are deployed — the functional role they play within a robotic or automation system. These two classification axes are orthogonal: a single measurand (e.g., force) can serve multiple application domains (safety, control, quality inspection), and a single application domain (e.g., navigation) draws on multiple measurands (distance, angle, magnetic field).

### Classification by Measurand

**Key Points**

- Measurand-based taxonomy is the most common organizing scheme in sensor engineering references and datasheets.
- Each measurand category may be sensed via multiple distinct transduction principles (e.g., temperature can be sensed resistively via RTD, or via thermoelectric effect via thermocouple).
- Understanding measurand categories clarifies cross-compatibility: sensors measuring the same measurand can often be substituted in a system architecture with only signal-conditioning changes.

**Major Measurand Categories**

| Measurand Category | Representative Quantity | Example Sensors |
| --- | --- | --- |
| Kinematic (position/motion) | Displacement, velocity, acceleration, angular rate | Encoders, LVDTs, accelerometers, gyroscopes |
| Force / Mechanical | Force, torque, pressure, strain | Load cells, strain gauges, torque sensors |
| Thermal | Temperature, heat flux | Thermocouples, RTDs, thermistors, IR pyrometers |
| Optical / Radiometric | Light intensity, color, image | Photodiodes, CMOS/CCD image sensors, LiDAR |
| Acoustic | Sound pressure, ultrasonic range | Microphones, ultrasonic transducers |
| Magnetic | Magnetic field strength/direction | Hall effect sensors, magnetometers, magnetoresistive sensors |
| Electrical | Voltage, current, resistance, capacitance | Voltage dividers, shunt resistors, capacitive proximity sensors |
| Chemical | Gas concentration, pH, humidity | Electrochemical gas sensors, capacitive humidity sensors |
| Proximity / Presence | Object presence, distance threshold | Inductive proximity, capacitive proximity, IR break-beam |

**Example**

A strain gauge and a piezoelectric sensor can both measure force, but via entirely different transduction principles. The strain gauge relies on resistance change under mechanical deformation:

$$\frac{\Delta R}{R} = GF \cdot \varepsilon$$

where $GF$ is the gauge factor and $\varepsilon$ is strain. The piezoelectric sensor instead generates a charge output proportional to applied force:

$$Q = d \cdot F$$

where $d$ is the piezoelectric charge constant. Despite different physics, both are classified under the same measurand category (force), and system integrators frequently choose between them based on bandwidth, static vs. dynamic force sensing requirements, and cost — not measurand compatibility.

### Classification by Application Domain

**Key Points**

- Application-domain classification is used heavily in systems engineering and robotics architecture documentation, since it maps sensors directly to functional subsystems.
- The same physical sensor type frequently appears across multiple domains; classification here is about deployment intent, not sensor hardware.
- This taxonomy is useful for requirements engineering: a system architect defining a "navigation subsystem" specifies domain-level requirements (range, update rate, accuracy) before selecting specific measurands/sensors.

**Major Application Domains in Robotics & Automation**

| Domain | Function | Typical Sensors |
| --- | --- | --- |
| Navigation & Localization | Determine robot pose/position in an environment | Encoders, IMU, GPS, LiDAR, camera (visual odometry) |
| Obstacle Detection & Collision Avoidance | Detect and range obstacles for safe motion | Ultrasonic, LiDAR, IR proximity, stereo camera |
| Process Monitoring & Quality Control | Verify manufacturing/process parameters | Vision inspection cameras, dimensional gauges, pressure sensors |
| Condition Monitoring / Predictive Maintenance | Detect equipment degradation before failure | Vibration sensors (accelerometers), thermal cameras, current sensors |
| Force/Compliance Control | Enable safe or precise physical interaction | Force/torque sensors, tactile arrays, strain gauges |
| Safety Systems | Halt or limit operation to prevent harm | Safety light curtains, emergency-stop proximity switches, area scanners |
| Environmental Sensing | Monitor ambient conditions affecting process/operation | Temperature, humidity, gas concentration sensors |
| Human-Robot Interaction | Enable robot to perceive/respond to human presence or input | Cameras, microphones, capacitive touch sensors, proximity sensors |

**Example**

An industrial 6-DOF robotic arm performing precision assembly draws on multiple domains simultaneously:

- **Navigation/positioning domain:** joint encoders provide proprioceptive angle feedback for forward kinematics.
- **Force/compliance domain:** a wrist-mounted force/torque sensor enables compliant insertion during peg-in-hole assembly.
- **Safety domain:** an area scanner (safety-rated LiDAR) monitors the workcell perimeter and triggers a protective stop if a human enters the hazard zone.
- **Process monitoring domain:** a vision system inspects the completed assembly for defects before the part is released downstream.

The same underlying measurands (angle, force, distance, image) recur, but each sensor's role is defined by its application-domain assignment within the overall system architecture.

### Cross-Cutting Classification Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480">
<text x="450" y="28" font-size="18" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Measurand vs. Application Domain: Orthogonal Axes (svg_diagram)</text>
<line x1="120" y1="440" x2="850" y2="440" stroke="#333" stroke-width="2" />
<line x1="120" y1="440" x2="120" y2="60" stroke="#333" stroke-width="2" />
<text x="480" y="470" font-size="13" text-anchor="middle" fill="#333">Measurand (what physical quantity)</text>
<text x="40" y="250" font-size="13" text-anchor="middle" fill="#333" transform="rotate(-90 40 250)">Application Domain (why deployed)</text>

<text x="220" y="430" font-size="11" text-anchor="middle" fill="#555">Force</text>

<text x="380" y="430" font-size="11" text-anchor="middle" fill="#555">Distance</text>

<text x="540" y="430" font-size="11" text-anchor="middle" fill="#555">Angle</text>

<text x="700" y="430" font-size="11" text-anchor="middle" fill="#555">Temp</text>

<text x="115" y="400" font-size="11" text-anchor="end" fill="#555">Safety</text>

<text x="115" y="330" font-size="11" text-anchor="end" fill="#555">Navigation</text>

<text x="115" y="260" font-size="11" text-anchor="end" fill="#555">Force Ctrl</text>

<text x="115" y="190" font-size="11" text-anchor="end" fill="#555">Monitoring</text>

<text x="115" y="120" font-size="11" text-anchor="end" fill="#555">HRI</text>

<circle cx="380" cy="395" r="9" fill="#3a7bd5" />
<circle cx="380" cy="325" r="9" fill="#3a7bd5" />
<circle cx="540" cy="325" r="9" fill="#3ab56a" />
<circle cx="220" cy="255" r="9" fill="#d58a3a" />
<circle cx="700" cy="185" r="9" fill="#c0392b" />
<circle cx="380" cy="115" r="9" fill="#8e44ad" />

<text x="450" y="60" font-size="11" font-style="italic" text-anchor="middle" fill="#555">Each point: a sensor deployment defined by (measurand, domain) pair</text>

</svg>

### Choosing a Classification Scheme in Practice

**Key Points**

- Datasheet and component-selection workflows favor measurand-based classification (searching a distributor catalog for "force sensors" or "temperature sensors").
- System architecture and requirements-specification workflows favor application-domain classification (defining what the "obstacle avoidance subsystem" needs before selecting parts).
- A complete sensor system specification typically requires both axes: first define the domain-level functional requirement, then select the measurand and specific sensor that satisfies it within cost, accuracy, and environmental constraints.
- [Inference] In mature systems engineering practice, application-domain requirements are typically decomposed top-down (system requirement → domain → measurand → sensor selection), though smaller or hobbyist projects often proceed opportunistically from available sensor hardware upward — this reflects a general engineering process pattern rather than a claim about any specific documented standard.

**Related Topics**

- Transduction principles underlying each measurand category (resistive, capacitive, piezoelectric, optical, electromagnetic)
- Requirements engineering for sensor subsystem specification
- Sensor selection criteria: range, resolution, accuracy, bandwidth, environmental rating (IP/NEMA)
- Multi-domain sensor fusion architectures in industrial robotic cells
- Functional safety standards (ISO 13849, IEC 61508) as drivers of safety-domain sensor selection