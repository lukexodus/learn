## Grippers, Process Tools, and Sensor Tools Compared


### Introduction

An **end effector** (also called end-of-arm tooling, EOAT) is the device mounted at the mechanical interface (the *tool flange*) of a robot arm. It is the only part of the robot that touches, transforms, or observes the workpiece. Almost every end effector falls into one of three functional categories:

- **Grippers** hold, locate, transport, and release workpieces.
- **Process tools** perform a manufacturing operation on a workpiece (welding, painting, grinding, dispensing, fastening, cutting).
- **Sensor tools** measure, inspect, or localize objects and surfaces, usually without altering them.

This reference compares the three categories on function, physics, interfaces, selection, safety, and integration. It also shows where the boundaries blur in hybrid designs.

**Key Points**

- A gripper's job is to **control the workpiece's pose**. A process tool's job is to **change the workpiece's state**. A sensor tool's job is to **acquire information** about the workpiece or environment.
- The categories differ most in what limits them. Grippers are limited by force and friction, process tools by process physics and utilities, and sensor tools by accuracy, calibration, and data latency.
- All three must satisfy the same mechanical constraints: flange interface, payload, center of gravity, cable management, and safety.
- Real cells usually combine categories, either with a tool changer or with sensing integrated into a gripper or process tool.

---

### Category Overview Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 450" width="800" height="450" role="img">
<title>End Effector Categories (svg_diagram)</title>
<rect width="800" height="450" fill="#ffffff" />
<text x="400" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">End Effector Categories (svg_diagram)</text>
<rect x="300" y="50" width="200" height="50" rx="6" fill="#1f3b5c" />
<text x="400" y="81" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" fill="#ffffff">End-of-Arm Tooling</text>
<line x1="400" y1="100" x2="400" y2="125" stroke="#444444" stroke-width="2" />
<line x1="150" y1="125" x2="650" y2="125" stroke="#444444" stroke-width="2" />
<line x1="150" y1="125" x2="150" y2="150" stroke="#444444" stroke-width="2" />
<line x1="400" y1="125" x2="400" y2="150" stroke="#444444" stroke-width="2" />
<line x1="650" y1="125" x2="650" y2="150" stroke="#444444" stroke-width="2" />
<rect x="40" y="150" width="220" height="45" rx="6" fill="#2e7d32" />
<text x="150" y="179" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#ffffff">Grippers</text>
<rect x="290" y="150" width="220" height="45" rx="6" fill="#b45309" />
<text x="400" y="179" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#ffffff">Process Tools</text>
<rect x="540" y="150" width="220" height="45" rx="6" fill="#1565c0" />
<text x="650" y="179" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#ffffff">Sensor Tools</text>
<rect x="40" y="205" width="220" height="190" rx="6" fill="#f3f4f6" stroke="#9ca3af" />
<text x="52" y="230" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Function: hold, locate, release</text>
<text x="52" y="252" font-family="Arial, sans-serif" font-size="13" fill="#111111">Controls: workpiece pose</text>
<text x="52" y="282" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Examples</text>
<text x="52" y="304" font-family="Arial, sans-serif" font-size="13" fill="#111111">- Parallel / angular jaw</text>
<text x="52" y="324" font-family="Arial, sans-serif" font-size="13" fill="#111111">- Vacuum cups</text>
<text x="52" y="344" font-family="Arial, sans-serif" font-size="13" fill="#111111">- Magnetic</text>
<text x="52" y="364" font-family="Arial, sans-serif" font-size="13" fill="#111111">- Soft / adaptive fingers</text>
<rect x="290" y="205" width="220" height="190" rx="6" fill="#f3f4f6" stroke="#9ca3af" />
<text x="302" y="230" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Function: transform workpiece</text>
<text x="302" y="252" font-family="Arial, sans-serif" font-size="13" fill="#111111">Controls: material state</text>
<text x="302" y="282" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Examples</text>
<text x="302" y="304" font-family="Arial, sans-serif" font-size="13" fill="#111111">- Welding torch / spot gun</text>
<text x="302" y="324" font-family="Arial, sans-serif" font-size="13" fill="#111111">- Spray applicator</text>
<text x="302" y="344" font-family="Arial, sans-serif" font-size="13" fill="#111111">- Deburring spindle</text>
<text x="302" y="364" font-family="Arial, sans-serif" font-size="13" fill="#111111">- Dispensing nozzle</text>
<rect x="540" y="205" width="220" height="190" rx="6" fill="#f3f4f6" stroke="#9ca3af" />
<text x="552" y="230" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Function: measure, inspect</text>
<text x="552" y="252" font-family="Arial, sans-serif" font-size="13" fill="#111111">Controls: information quality</text>
<text x="552" y="282" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Examples</text>
<text x="552" y="304" font-family="Arial, sans-serif" font-size="13" fill="#111111">- 2D / 3D camera</text>
<text x="552" y="324" font-family="Arial, sans-serif" font-size="13" fill="#111111">- Laser line profiler</text>
<text x="552" y="344" font-family="Arial, sans-serif" font-size="13" fill="#111111">- Touch probe</text>
<text x="552" y="364" font-family="Arial, sans-serif" font-size="13" fill="#111111">- Ultrasonic probe</text>
<text x="400" y="425" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-style="italic" fill="#111111">Hybrid tools combine categories, e.g. a gripper with tactile sensing</text>
</svg>

---

### Side-by-Side Comparison

| Dimension | Grippers | Process Tools | Sensor Tools |
| --- | --- | --- | --- |
| **Primary purpose** | Acquire, hold, move, release parts | Alter geometry, surface, joint, or material state | Acquire geometric, optical, force, or material data |
| **Interaction with workpiece** | Mechanical contact (or field-based: vacuum, magnetic, electrostatic) | Energy or material transfer (heat, abrasion, coating, torque) | Often non-contact (optical), sometimes contact (probe) |
| **Governing physics** | Friction, form closure, pressure differential, magnetic flux | Thermodynamics, fluid dynamics, cutting mechanics, electrical arcs | Optics, triangulation, time of flight, acoustics, strain |
| **Core performance metrics** | Grip force, stroke, repeatability, open/close time, payload | Deposition/removal rate, cycle quality, duty cycle, consumable life | Resolution, accuracy, repeatability, field of view, latency |
| **Typical utilities** | Compressed air, 24 V DC, I/O or IO-Link | Power source, shielding gas, coolant, paint/sealant, high-current cabling | Ethernet/USB, 24 V DC, triggers, sometimes illumination |
| **Typical failure modes** | Part slip or drop, finger wear, vacuum leak, jaw misalignment | Consumable wear, spatter buildup, clogging, overheating, collision damage | Lens contamination, calibration drift, occlusion, cable fatigue |
| **Calibration need** | Moderate (TCP, finger offsets) | High (TCP, torch angle, process parameters) | Very high (hand-eye, sensor-to-TCP, scale) |
| **Environment sensitivity** | Dust, oil on part surfaces, part variation | Heat, spatter, fumes, explosive atmospheres (paint) | Ambient light, reflections, vibration, temperature |
| **Dominant risk** | Dropped payload, pinch points, excessive clamping force | Burns, arcs, radiation, projectiles, chemical exposure | Mostly data risk, with collision or optical-hazard risk (e.g., laser) |
| **Mass range (typical)** | 0.1 kg to tens of kg | 1 kg to 20+ kg (often with a dress pack) | 0.1 kg to a few kg |

*Ranges in the table are indicative and vary by product [Inference]; vendor datasheets govern for any real selection.*

---

### Grippers

#### Role

A gripper constrains the workpiece well enough that the robot can accelerate, rotate, and place it without losing control of its pose. Two holding principles apply:

- **Force closure**: contact forces and friction keep the part in equilibrium. Most parallel-jaw and vacuum grippers work this way.
- **Form closure**: the geometry of the fingers or fixture prevents motion regardless of friction. Custom-contoured fingers and internal-expanding mandrels approximate this.

#### Common Gripper Types

| Type | Holding Principle | Strengths | Limitations | Typical Use |
| --- | --- | --- | --- | --- |
| Parallel jaw | Two opposing fingers, linear motion | Simple, repeatable, centering | Part-size range limited per finger set | Machine tending, assembly |
| Angular jaw | Pivoting fingers | Large opening in a small package | Grip position changes with part size | Larger or irregular parts |
| Three-finger centric | Three fingers meet at a center | Self-centering on cylinders | Poor on flat or thin parts | Shafts, tubes |
| Adaptive/underactuated | Fingers conform passively | Handles shape variation | Lower positional precision | Mixed-SKU picking |
| Vacuum cup/suction | Pressure differential on a surface | Fast, gentle, single-sided access | Needs sealing surface, sensitive to porosity | Boxes, sheet metal, glass |
| Needle/porous-pad vacuum | Vacuum through porous media | Textiles, foam, porous goods | Contamination and wear | Packaging, composites |
| Magnetic | Electro- or permanent magnet | No finger geometry needed | Ferrous parts only, residual magnetism | Steel sheets, stampings |
| Soft/pneumatic fingers | Inflatable elastomer | Delicate, safe on food and produce | Limited force and precision | Food handling |
| Electroadhesive | Electrostatic attraction | Thin, flat, smooth items | Low force, surface-dependent | Wafers, films [Inference: maturity varies by application] |
| Internal/expanding | Radial expansion inside a bore | Form closure in bores | Specific to the part | Rings, hollow parts |

#### Actuation

| Actuation | Characteristics |
| --- | --- |
| Pneumatic | Fast, light, inexpensive, high force-to-weight, limited intermediate positioning, requires clean air |
| Electric (servo/stepper) | Programmable force, stroke, and speed; position feedback; higher cost and mass |
| Hydraulic | Very high force density, used for heavy-duty applications; leak and maintenance concerns |
| Passive/spring | Used for fail-safe holding or compliant designs |

#### Grip Force Estimation

For a **friction grip** with $n$ friction contacts (two fingers give $n = 2$), the normal force each finger must apply is

$$F_{finger} = \frac{m\,(g + a)\,S}{\mu\,n}$$

where $m$ is the workpiece mass, $g = 9.81\ \text{m/s}^2$, $a$ is the peak acceleration in the worst-case direction, $\mu$ is the finger-to-part friction coefficient, and $S$ is the safety factor (commonly 2 or higher, depending on process uncertainty).

For a **vacuum gripper** lifting vertically, the required theoretical holding force is

$$F_{hold} \ge m\,(g + a)\,S$$

and the force one cup delivers is approximately

$$F_{cup} = \Delta p \cdot A \cdot \eta$$

where $\Delta p$ is the pressure differential, $A = \pi d^2 / 4$ is the cup's sealing area, and $\eta$ is a derating factor for leakage and surface condition. The value $\eta = 0.7$ in the example below is an assumed placeholder, so replace it with vendor data. Horizontal acceleration loads the cup in shear, so the friction coefficient $\mu$ becomes relevant. Additional cups also improve torque resistance against rocking.

---

### Process Tools

#### Role

A process tool carries out a value-adding operation. The robot supplies **positioning, path, and orientation**, and the tool supplies the **process energy or material**. The tool's performance cannot be separated from the robot's path accuracy, speed consistency, and orientation control.

#### Common Process Tool Families

| Family | Examples | Key Considerations |
| --- | --- | --- |
| Joining | Arc welding torch, spot-welding gun, laser welding head, riveting, screwdriving/nutrunner | Tip/electrode dressing, wire feed routing, torque monitoring, fixturing accuracy |
| Cutting | Laser head, plasma torch, waterjet nozzle, router/spindle | Standoff distance, kerf, dust/slurry, reaction forces |
| Surface finishing | Grinding, sanding, polishing, deburring spindles | Contact force control, compliance, abrasive wear |
| Coating and dispensing | Paint atomizer, sealant/adhesive nozzle, thermal-spray gun | Flow control, path-speed synchronization, clogging, explosion-proof design in paint booths |
| Additive | Extruder or deposition head, directed-energy deposition head | Thermal management, feed consistency |
| Marking/cleaning | Laser marking, dry-ice blasting | Eye safety, extraction, enclosure |

#### Design Concerns Specific to Process Tools

- **Utility routing**: welding cable, gas hoses, wire conduit, and coolant lines are often routed through a hollow wrist or an external dress pack, and they affect reachable orientations and cable fatigue.
- **Process compliance**: force-controlled pneumatic or electric compliance units hold a constant contact force during grinding or deburring regardless of path error. Radial compliance spindles tolerate part-contour variation.
- **Collision protection**: breakaway or collision-sensing mounts protect expensive torches and spindles.
- **Thermal and chemical exposure**: spatter shields, heat shields, and protective covers extend tool life.
- **Process monitoring**: weld current/voltage, torque-angle curves, and spindle load feed quality systems.

---

### Sensor Tools

#### Role

A sensor tool converts physical properties into data that guides or verifies robot actions. Mounted on the arm, the sensor moves with the flange, giving flexible viewpoints and extending a small sensor's range across a large workpiece.

#### Common Sensor Tool Types

| Sensor | Principle | Typical Use | Notes |
| --- | --- | --- | --- |
| 2D camera | Imaging with lens, optional lighting | Part presence, barcode/OCR, 2D localization | Lighting design dominates reliability |
| 3D camera | Structured light, stereo, time of flight | Bin picking, pose estimation | Reflective and transparent surfaces are challenging |
| Laser line profiler | Laser triangulation | Seam tracking, bead inspection, gap/flush | Requires motion to build a 3D surface |
| Touch probe | Contact trigger or analog probing | Part location, in-process gauging | Slow but traceable and robust |
| Force/torque sensor | Strain gauges or capacitive sensing | Assembly, polishing feedback, hand guiding | Typically mounted between flange and tool; needs gravity compensation |
| Proximity/distance | Inductive, capacitive, ultrasonic, optical | Standoff measurement, presence detection | Simple and fast |
| NDT probe | Ultrasonic, eddy current | Weld and composite inspection | Requires coupling or constant standoff |
| Thermal camera | Infrared imaging | Process verification, heat mapping | Emissivity-dependent |
| Spectrometer / hyperspectral | Spectral analysis | Material identification, sorting | Calibration-sensitive |

#### Mounting Configurations

- **Eye-in-hand**: the sensor is mounted on the flange or tool. It can view from many angles, but the robot's motion affects image quality and timing.
- **Eye-to-hand**: the sensor is fixed in the workspace. It needs no sensor mass at the arm and offers a stable viewpoint, but it can suffer occlusion by the robot.

#### Coordinate Transforms and Hand-Eye Calibration

A sensor tool is only useful if its measurements are expressed in the robot's coordinate frame. A **homogeneous transform** ${}^{A}T_{B}$ is a $4\times4$ matrix describing the pose of frame $B$ in frame $A$. For an eye-in-hand camera, the object pose in the robot base frame is

$${}^{base}T_{obj} = {}^{base}T_{flange}\;{}^{flange}T_{cam}\;{}^{cam}T_{obj}$$

The unknown ${}^{flange}T_{cam}$ is found by **hand-eye calibration**, which collects pairs of relative robot motions $A_i$ and corresponding relative camera motions $B_i$ and solves

$$AX = XB$$

for $X = {}^{flange}T_{cam}$. At least two motions with non-parallel rotation axes are required, and many more poses are used in practice to reduce noise.

---

### Shared Engineering Concerns

#### Mechanical Interface

Tools attach to the robot flange, commonly according to **ISO 9409-1** (manipulating industrial robots, mechanical interfaces, plates). A tool changer is often inserted between the flange and the tool. Automatic tool-exchange systems are characterized in **ISO 11593**. A change can be manual (quick-release) or automatic (pneumatically or electrically locked), and automatic changers typically pass through air, power, and signal lines.

#### Tool Center Point (TCP)

The **Tool Center Point** is the reference frame of the tool's working point (fingertip midpoint, torch wire tip, probe tip, camera optical center). It is defined relative to the flange as ${}^{flange}T_{tcp}$, so the controller computes

$${}^{base}T_{tcp} = {}^{base}T_{flange}\;{}^{flange}T_{tcp}$$

An inaccurate TCP produces position errors that grow with tool reorientation, and process tools and sensor tools are the most sensitive to it.

#### Payload and Moment Budget

The robot's rated payload applies to the **combined mass** of tool and workpiece, and the center of gravity must remain within the manufacturer's permitted envelope:

$$m_{tool} + m_{work} \le m_{rated}$$



$$M_{static} = \left(m_{tool}\,d_{tool} + m_{work}\,d_{work}\right) g \le M_{max}$$

where $d$ is the distance of each center of gravity from the flange along the worst-case lever arm. Dynamic loads from acceleration, plus tool inertia, also reduce the allowable payload, so the robot manufacturer's payload diagram governs. A heavy process tool leaves less margin for the workpiece, while a gripper's payload includes the part it carries, so gripper selection must be checked in both the loaded and unloaded states.

#### Signals and Utilities

| Aspect | Gripper | Process Tool | Sensor Tool |
| --- | --- | --- | --- |
| Control signals | Open/close, part-present, force/position setpoints (digital I/O, IO-Link, fieldbus) | Process start/stop, parameter sets, fault feedback (fieldbus to power source or controller) | Triggers, acquisition status, results (GigE Vision, USB3, Ethernet protocols) |
| Timing | Open/close delay | Arc-start or process-start delay | Exposure, readout, and processing latency |
| Synchronization | Typically event-based | Often path-speed or position-synchronized | Hardware trigger or position-based triggering for moving scans |

#### Safety Considerations

- Tools are covered by **ISO 10218** (industrial robot safety). The **ISO/TS 15066** collaborative-operation requirements (force and pressure limits on the human body during transient and quasi-static contact) are relevant when a tool is used in a collaborative application. Note that later editions of ISO 10218 may incorporate that content, so check the current editions [Inference].
- A collaborative robot does not make a collaborative *application*. A sharp tool, hot torch, or strong gripper can make an application non-collaborative, and the risk assessment must include the tool and the workpiece.
- Gripper hazards include pinch points, ejected parts on loss of power, and stored energy. Fail-safe holding mechanisms (spring-held jaws, vacuum reservoirs, check valves) reduce drop risk on air or power loss.
- Process tool hazards include arc flash, laser radiation, molten metal, and explosive atmospheres. Laser tools need appropriate enclosure and eye protection, and paint tools in hazardous areas need rated explosion-protected equipment.
- Sensor tools are generally lower risk, but optical sensors using lasers need classification checks, and collisions can damage expensive sensors.

---

### Selection Workflow

```mermaid
flowchart TD
    A["Define task and workpiece"] --> B{"Must the tool hold or move the part?"}
    B -- Yes --> C["Gripper"]
    B -- No --> D{"Must the tool physically change the part or surface?"}
    D -- Yes --> E["Process tool"]
    D -- No --> F{"Is the goal measurement, inspection, or localization?"}
    F -- Yes --> G["Sensor tool"]
    F -- No --> H["Re-examine task: possibly a fixture, conveyor, or passive device"]
    C --> I{"Also needs sensing or processing?"}
    E --> I
    G --> I
    I -- Yes --> J["Hybrid or multi-tool: integrated sensors or tool changer"]
    I -- No --> K["Select within category using payload, utilities, environment, cycle time"]
    J --> K
```

#### Selection Criteria Checklist

1. **Task definition**: hold, transform, or measure, and whether more than one applies.
2. **Workpiece**: mass, geometry, material, surface finish, porosity, variability, fragility.
3. **Motion profile**: peak velocity and acceleration, orientation changes, vertical versus horizontal loading.
4. **Accuracy needs**: positional tolerance relative to what the TCP and robot can achieve.
5. **Cycle time**: open/close time, process time, acquisition and processing time, tool-change time.
6. **Environment**: dust, oil, heat, spatter, washdown, cleanroom, hazardous area.
7. **Utilities and signals**: available air pressure, power, communication interfaces, cable routing.
8. **Payload and moment budget**: combined mass and center of gravity with the robot's payload diagram.
9. **Safety and compliance**: collaborative or fenced, residual hazards, standards.
10. **Lifecycle**: consumables, wear parts, calibration interval, maintenance access.

---

### Hybrid and Multi-Function End Effectors

Category boundaries are not rigid. Common hybrids include:

- **Gripper with integrated sensing**: jaw-position encoders, part-presence switches, vacuum pressure sensors, fingertip tactile or force sensors, and a wrist camera for in-hand verification.
- **Process tool with sensing**: laser seam-tracking sensor on a welding torch, force/torque sensor on a polishing spindle, vision-guided dispensing nozzle.
- **Multi-tool heads**: a gripper plus a screwdriver or probe on one mount, rotated or indexed into position, which avoids tool-change time at the cost of mass and reach.
- **Tool changers**: a single robot swaps between a gripper, a process tool, and a sensor tool through a changer with matched utility modules.
- **Passive accessories**: compliance devices (such as a remote center compliance unit for insertion), collision sensors, and rotary couplings, which support all three categories without belonging to any.

---

### Practical Example: Cast Housing Machining Cell

**Example**

A robot loads cast aluminum housings from a bin, deburrs them, and checks a critical bore.

| Stage | Tool Category | Choice | Reason |
| --- | --- | --- | --- |
| Locate parts in bin | Sensor tool | 3D camera (eye-to-hand, fixed above the bin) | Stable viewpoint, no mass on the arm |
| Pick and transport | Gripper | Electric parallel-jaw gripper with custom fingers | Controllable force, repeatable centering on a machined face |
| Deburr | Process tool | Radial-compliance deburring spindle | Tolerates casting variation |
| Verify bore | Sensor tool | Touch probe or laser profiler on a tool changer | Traceable dimensional check |

The three tools are swapped through an automatic tool changer. The 3D camera is fixed and does not need changing.

#### Calculation Script

```python
import math

G = 9.81  # m/s^2

def friction_grip_force_per_finger(mass_kg, accel_ms2, mu, n_contacts, safety_factor=2.0):
    """Normal force each finger must apply for a friction grip (worst-case direction)."""
    return mass_kg * (G + accel_ms2) * safety_factor / (mu * n_contacts)

def vacuum_cup_force(delta_p_pa, cup_diameter_m, derate=0.7):
    """Approximate holding force of one cup. 'derate' is an assumed placeholder; use vendor data."""
    area = math.pi * (cup_diameter_m / 2) ** 2
    return delta_p_pa * area * derate

def cups_required(mass_kg, accel_ms2, cup_force_n, safety_factor=2.0):
    """Minimum cup count for a vertical lift (stability may require more)."""
    required = mass_kg * (G + accel_ms2) * safety_factor
    return required, math.ceil(required / cup_force_n)

def payload_check(rated_kg, max_moment_nm, tool_kg, work_kg, tool_d_m, work_d_m):
    total = tool_kg + work_kg
    moment = (tool_kg * tool_d_m + work_kg * work_d_m) * G
    cog = (tool_kg * tool_d_m + work_kg * work_d_m) / total
    return total, moment, cog, (total <= rated_kg and moment <= max_moment_nm)

# Gripper: 2 kg part, 5 m/s^2 peak acceleration, mu = 0.3, two fingers
f = friction_grip_force_per_finger(2.0, 5.0, 0.3, 2)
print(f"Friction grip, force per finger: {f:.2f} N")

# Vacuum: 3 kg box, 60 kPa differential, 40 mm cups
cup = vacuum_cup_force(60_000, 0.040)
req, n = cups_required(3.0, 5.0, cup)
print(f"Cup force (derated): {cup:.2f} N, required: {req:.2f} N, min cups: {n}")

# Payload: 3.2 kg tool at 0.08 m, 2.0 kg workpiece at 0.15 m
# Rated payload and moment limits are illustrative placeholders
total, moment, cog, ok = payload_check(10.0, 20.0, 3.2, 2.0, 0.08, 0.15)
print(f"Total mass: {total:.1f} kg, moment: {moment:.2f} N*m, COG: {cog:.3f} m, within limits: {ok}")
```

**Output**

```text
Friction grip, force per finger: 98.73 N
Cup force (derated): 52.78 N, required: 88.86 N, min cups: 2
Total mass: 5.2 kg, moment: 5.45 N*m, COG: 0.107 m, within limits: True
```

The minimum of two cups is a force-only result, and four cups would typically be chosen for torque stability and redundancy [Inference].

#### Configuring the Controller

The following URScript lines show how a robot controller is told about a tool's TCP and payload. Command names and conventions vary by robot brand and software version, so verify them against your controller's documentation.

```text
set_tcp(p[0.0, 0.0, 0.145, 0.0, 0.0, 0.0])
set_payload(5.2, [0.0, 0.0, 0.107])
```

The first line defines the TCP as 145 mm along the flange Z axis, and the second sets the combined mass and center of gravity so the controller can compensate dynamics and detect collisions. The payload must be updated whenever the workpiece is picked or released.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Sizing grip force without acceleration or safety factor | Part slips during fast moves | Use the $m(g+a)S$ method and test with real parts |
| Ignoring worst-case orientation | Friction grip fails when force is parallel to the finger plane | Evaluate every orientation in the path |
| Neglecting tool mass in payload | Reduced accuracy, faults, accelerated wear | Check the total payload and moment budget |
| Poor TCP calibration | Position errors, inconsistent process quality | Calibrate at multiple orientations and re-verify after collisions |
| Cable routing that ignores wrist motion | Cable fatigue, snagging, tool damage | Use a dress pack and verify the full range of motion |
| Sensor without hand-eye calibration | Systematic localization error | Calibrate with many varied poses and validate with a known target |
| Unprotected sensors near spatter, dust, or heat | Lens contamination, failures | Use protective windows, air knives, and covers |
| Treating a cobot as inherently safe | Hazardous tool in a collaborative cell | Risk-assess the whole application, including tool and workpiece |

---

### Conclusion

Grippers, process tools, and sensor tools share a mechanical interface and many integration requirements, but they solve different problems. Grippers are designed around force, friction, and holding method. Process tools are designed around the physics of the process and the utilities that feed it. Sensor tools are designed around measurement quality and the calibration that ties it to the robot frame. Effective tooling design starts by identifying which function dominates the task and which secondary functions are also needed. It then validates payload, TCP, utilities, environment, and safety together. Hybrid designs and tool changers let one robot span all three categories, at the cost of added mass, complexity, and calibration effort.

**Related Topics**

- Gripper finger design and contact-surface selection
- Vacuum generation, ejectors versus pumps, and cup selection
- Soft robotic and adaptive gripping
- Tool changers: mechanical design, locking, and utility modules
- Tool Center Point calibration methods
- Hand-eye calibration and sensor-to-robot registration
- Force/torque sensing and force-controlled finishing
- Welding, painting, and dispensing end effectors
- Collaborative robot tooling and ISO 10218 / ISO/TS 15066 compliance
- Payload analysis, inertia identification, and dress pack design
- Compliance devices and collision protection