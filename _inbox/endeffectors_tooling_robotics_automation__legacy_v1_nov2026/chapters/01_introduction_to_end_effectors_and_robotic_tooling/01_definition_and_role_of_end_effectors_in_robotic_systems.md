## Definition and Role of End Effectors


### Definition

An **end effector** is the device attached at the distal end of a robot's kinematic chain that physically interacts with the workpiece, tool, or environment. In standards terminology (ISO 8373, robot vocabulary), it is a device designed for attachment to the robot's mechanical interface so the robot can perform its task. Standards revisions differ in wording, so consult the current edition.

Related terms:

| Term | Meaning |
| --- | --- |
| **End effector** | General term for any device mounted at the robot's mechanical interface. |
| **End-of-Arm Tooling (EOAT)** | Industry term for the same concept, often including the whole assembly (adapter, gripper, sensors, cabling). |
| **Gripper** | An end effector whose primary function is to grasp and hold objects. |
| **Hand** | A multi-finger or anthropomorphic gripper, often with many degrees of freedom. |
| **Tool** | A process-oriented end effector (welding torch, spray gun, deburring spindle). |
| **Mechanical interface (flange)** | The standardized mounting surface at the robot wrist. ISO 9409-1 defines common flange patterns for industrial manipulators. |
| **Tool Center Point (TCP)** | A reference frame defined at the functional working point of the end effector, relative to the flange. |

**Key Points**

- The end effector is the only part of the robot that normally touches the work. Every other joint and link exists to position and orient it.
- It is typically a replaceable module, so one manipulator can serve many tasks.
- It is a subsystem in its own right, with mechanical, pneumatic or electrical, sensing, and control aspects.

### Position in the Robotic System

A serial manipulator is a chain of links and joints running from a fixed base to the wrist. The end effector closes that chain at the flange, and the workpiece or environment closes it at the task.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="Arial, Helvetica, sans-serif" font-size="13">
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Robot Kinematic Chain and End Effector (svg_diagram)</text>
<rect x="30" y="230" width="110" height="50" fill="#d9d9d9" stroke="#444444" stroke-width="2" />
<text x="85" y="260" text-anchor="middle" fill="#222222">Base</text>
<line x1="140" y1="255" x2="230" y2="255" stroke="#444444" stroke-width="10" stroke-linecap="round" />
<circle cx="140" cy="255" r="12" fill="#ffffff" stroke="#444444" stroke-width="3" />
<text x="140" y="305" text-anchor="middle" fill="#222222">Joint 1</text>
<circle cx="230" cy="255" r="12" fill="#ffffff" stroke="#444444" stroke-width="3" />
<line x1="230" y1="255" x2="330" y2="130" stroke="#444444" stroke-width="10" stroke-linecap="round" />
<text x="230" y="305" text-anchor="middle" fill="#222222">Joint 2</text>
<circle cx="330" cy="130" r="12" fill="#ffffff" stroke="#444444" stroke-width="3" />
<line x1="330" y1="130" x2="450" y2="130" stroke="#444444" stroke-width="10" stroke-linecap="round" />
<text x="330" y="105" text-anchor="middle" fill="#222222">Joint 3</text>
<circle cx="450" cy="130" r="12" fill="#ffffff" stroke="#444444" stroke-width="3" />
<text x="450" y="105" text-anchor="middle" fill="#222222">Wrist</text>
<rect x="462" y="115" width="14" height="30" fill="#8888cc" stroke="#333366" stroke-width="2" />
<text x="469" y="165" text-anchor="middle" fill="#333366">Flange</text>
<rect x="476" y="122" width="40" height="16" fill="#cc8888" stroke="#663333" stroke-width="2" />
<text x="496" y="95" text-anchor="middle" fill="#663333">Adapter</text>
<rect x="516" y="105" width="50" height="50" fill="#e8b0b0" stroke="#663333" stroke-width="2" />
<text x="541" y="134" text-anchor="middle" fill="#663333">Gripper</text>
<polygon points="566,112 610,112 610,126 566,126" fill="#e8b0b0" stroke="#663333" stroke-width="2" />
<polygon points="566,134 610,134 610,148 566,148" fill="#e8b0b0" stroke="#663333" stroke-width="2" />
<rect x="595" y="126" width="30" height="8" fill="#66aa66" stroke="#225522" stroke-width="2" />
<text x="610" y="190" text-anchor="middle" fill="#225522">Workpiece</text>
<circle cx="595" cy="130" r="4" fill="#d02020" />
<text x="640" y="110" fill="#d02020">TCP</text>
<rect x="470" y="230" width="270" height="70" fill="#f4f4f4" stroke="#999999" />
<text x="480" y="250" fill="#222222">Manipulator: positions and orients the flange</text>
<text x="480" y="270" fill="#222222">End effector: interacts with the workpiece</text>
<text x="480" y="290" fill="#222222">TCP: functional reference point</text>
</svg>

The control hierarchy that surrounds the end effector looks like this:

```mermaid
flowchart LR
    A[Task Program / PLC] --> B[Robot Controller]
    B --> C[Manipulator Joints]
    C --> D[Wrist and Flange]
    D --> E[Tool Changer / Adapter]
    E --> F[End Effector]
    F --> G[Workpiece / Environment]
    B -->|I/O, fieldbus, IO-Link| F
    F -->|Sensor feedback: position, force, grip state| B
    G -->|Contact forces, part presence| F
```

### Core Roles

An end effector performs one or more of the following functions:

1. **Grasping and holding:** acquiring a part and constraining it against gravity, acceleration, and process forces, using force closure (friction) or form closure (geometry).
2. **Locating and orienting:** fixing the part's pose relative to the flange, so the manipulator's position accuracy carries through to the part.
3. **Processing:** performing work directly on the workpiece, such as welding, dispensing, sanding, drilling, screwdriving, or painting.
4. **Sensing:** providing information about the interaction, such as part presence, finger position, grip force, contact, vision, or torque.
5. **Force and energy transmission:** transferring forces and torques between the robot and the workpiece, and delivering process energy such as electrical current, laser light, or compressed air.
6. **Compliance and protection:** absorbing misalignment and collisions (remote-center compliance devices, breakaway or crash protection units, soft fingers).
7. **Adaptation and reconfiguration:** allowing a single robot to change tasks through quick-change tool changers or multi-function tooling.

**Key Points**

- A robot's *workspace and repeatability* are properties of the manipulator, but its *useful capability* is defined largely by the end effector.
- Grippers and process tools are the two broad families. Many modern end effectors combine both, for example a gripper with an integrated screwdriver or camera.

### Classification Overview

| Category | Typical Examples | Principal Use |
| --- | --- | --- |
| **Mechanical grippers** | Parallel, angular, 3-finger centric, adaptive finger | Rigid parts with defined grasp surfaces |
| **Vacuum / suction** | Bellows cups, flat cups, foam grippers, ejector-based | Flat, smooth, or porous surfaces such as sheet metal, cartons, glass |
| **Magnetic** | Permanent or electro-permanent magnets | Ferromagnetic parts |
| **Soft / adhesive** | Pneumatic soft fingers, gecko-inspired or electroadhesive pads | Delicate, irregular, or food items |
| **Dexterous hands** | Multi-finger tendon or direct-drive hands | Anthropomorphic manipulation, research and service robots |
| **Process tools** | Welding torch, spray gun, dispensing nozzle, deburring spindle, screwdriver | Direct material processing |
| **Inspection / sensing tools** | Cameras, laser scanners, touch probes, force-torque sensors | Measurement, metrology, guidance |
| **Tool changers and interfaces** | Manual and automatic quick-changers | Reconfiguration of EOAT |

### Anatomy of a Typical End-of-Arm Tooling Assembly

| Subassembly | Function |
| --- | --- |
| **Mounting interface** | Bolted flange, usually per ISO 9409-1, with locating pins for repeatable positioning |
| **Tool changer (optional)** | Master plate (robot side) and tool plate (tool side) with locking mechanism and pass-through utilities |
| **Compliance or protection unit (optional)** | Overload clutch, collision sensor, or RCC device |
| **Force/torque sensor (optional)** | Six-axis load measurement at the wrist |
| **Actuator body** | Pneumatic, electric, or hydraulic drive that creates motion and force |
| **Fingers / jaws / cups / process head** | Part-contacting or process-performing elements, often custom designed |
| **Utilities** | Compressed air, vacuum, power, signal lines, cooling, or process media |
| **Sensors** | Position, presence, pressure, vision, or tactile devices |

### Kinematic Role: The Tool Center Point

The **Tool Center Point (TCP)** is a coordinate frame fixed to the end effector at its functional working point, such as a gripper's fingertip midpoint or a welding wire tip. The controller computes the TCP pose from the **flange frame**, the coordinate frame at the robot's mechanical interface, through a fixed homogeneous transform.

$${}^{B}T_{TCP} = {}^{B}T_{F}(\mathbf{q})\; {}^{F}T_{TCP}$$

where ${}^{B}T_{F}(\mathbf{q})$ is the flange pose in the base frame, obtained from forward kinematics at joint vector $\mathbf{q}$. ${}^{F}T_{TCP}$ is the constant TCP offset determined by end effector geometry.

Consequences:

- Changing the end effector changes ${}^{F}T_{TCP}$, so the TCP must be re-calibrated, or loaded from a stored tool definition, for every tool.
- Taught points are usually stored relative to the TCP. An incorrect TCP shifts and mis-orients the entire program, and rotational moves about a wrong TCP swing the tool through unintended arcs.
- Process quality (weld angle, spray distance, insertion axis) depends on a correct TCP orientation as well as position.

### Mechanical and Dynamic Loading on the Robot

The end effector acts as a **payload**. Its mass, center of gravity (CoG), and inertia affect wrist and arm performance.

- **Payload budget:** the robot's rated payload must cover the end effector, utilities, sensors, and workpiece, because rating tables typically assume the load mass is applied at a specified CoG offset from the flange. Manufacturer ratings and de-rating curves vary, so consult the specific datasheet.
- **Static wrist torque from CoG offset:**

$$\tau_{static} = m_{total}\, g\, d$$

where $m_{total}$ is total payload mass, $g = 9.81\ \text{m/s}^2$, and $d$ is the horizontal distance from the wrist axis to the combined CoG.

- **Dynamic effects:** payload inertia raises joint torque requirements during acceleration. Heavy or extended tooling reduces achievable cycle time, settling behavior, and path accuracy.
- **Stiffness:** tool and adapter compliance can add vibration and reduce positioning accuracy at the TCP.

### Design-Driving Quantities

#### Friction Grip Force

For a gripper holding a part by friction between $n$ finger contacts:

$$F_{g} = \frac{m\,(g + a)\,S}{\mu\, n}$$

where $F_g$ is the required clamping force per finger, $m$ is part mass, $a$ is the peak acceleration in the direction that adds to gravity, $S$ is a safety factor, $\mu$ is the friction coefficient between finger and part, and $n$ is the number of fingers. The formula assumes friction is the only holding mechanism, so form-closure designs such as shaped fingers need less clamping force.

#### Vacuum Holding Force

$$F_{v} = \Delta P \cdot A \cdot N$$

where $\Delta P$ is the pressure differential (atmospheric minus cup vacuum pressure), $A$ is the effective cup area, and $N$ is the number of cups. Real holding capacity also depends on seal quality, surface porosity, and leakage, so a safety factor of 2 or more is common practice, and the shear (sideways) capacity is lower than the normal pull-off capacity.

### Example

**Example: Sizing a Gripper and Checking the Wrist Load**

Scenario: a 10 kg-rated robot picks a 2.0 kg part with a two-finger parallel gripper (3.2 kg) and a wrist sensor (0.5 kg). The combined CoG sits 0.12 m from the wrist axis. Friction coefficient is 0.3, peak acceleration is 5 m/s², and the safety factor is 2. A flange-mounted tool has a TCP offset of 0.15 m along its Z axis, with the flange pointing straight down (rotated 180° about X) at position (0.5, 0.2, 0.6) m in the base frame.

```python
import numpy as np

G = 9.81  # m/s^2

def grip_force_per_finger(mass, accel, mu, n_fingers, safety):
    """Friction-grip clamping force required per finger (N)."""
    return mass * (G + accel) * safety / (mu * n_fingers)

def payload_check(rated_payload, masses, cog_offset_m):
    """Return total mass, remaining payload margin, and static wrist torque."""
    total = sum(masses.values())
    return total, rated_payload - total, total * G * cog_offset_m

def Rx(deg):
    a = np.radians(deg)
    return np.array([[1, 0, 0],
                     [0, np.cos(a), -np.sin(a)],
                     [0, np.sin(a),  np.cos(a)]])

def homogeneous(R, t):
    T = np.eye(4)
    T[:3, :3] = R
    T[:3, 3] = t
    return T

# 1. Grip force
F = grip_force_per_finger(mass=2.0, accel=5.0, mu=0.3, n_fingers=2, safety=2.0)
print(f"Required clamping force per finger: {F:.1f} N")

# 2. Payload and wrist torque
masses = {"gripper": 3.2, "workpiece": 2.0, "sensor": 0.5}
total, margin, torque = payload_check(10.0, masses, cog_offset_m=0.12)
print(f"Total payload: {total:.1f} kg, margin: {margin:.1f} kg")
print(f"Static wrist torque: {torque:.2f} N*m")

# 3. TCP pose in the base frame
T_base_flange = homogeneous(Rx(180), [0.5, 0.2, 0.6])
T_flange_tcp = homogeneous(np.eye(3), [0.0, 0.0, 0.15])
T_base_tcp = T_base_flange @ T_flange_tcp
print("TCP position (m):", np.round(T_base_tcp[:3, 3], 3))
```

**Output**



```
Required clamping force per finger: 98.7 N
Total payload: 5.7 kg, margin: 4.3 kg
Static wrist torque: 6.71 N*m
TCP position (m): [0.5  0.2  0.45]
```

Interpretation:

- Each finger must deliver roughly 98.7 N, so the gripper's rated force must exceed this at the chosen stroke and finger length. Many gripper datasheets rate force at a specific finger offset, so offset losses must be accounted for.
- The assembly consumes 5.7 kg of the 10 kg rating, but the CoG offset must still be validated against the robot's de-rating chart.
- Because the flange points down, the 0.15 m tool offset places the TCP 0.15 m *below* the flange, at z = 0.45 m.

A vacuum alternative for the same part: a 40 mm diameter cup at 60 kPa vacuum gives $A = \pi (0.02)^2 \approx 1.257 \times 10^{-3}\ \text{m}^2$ and $F_v \approx 75.4$ N per cup before applying a safety factor. At least two cups are needed to meet the 2.0 kg load with margin, and more are needed if sideways acceleration is significant.

### Interfaces: Mechanical, Utility, and Control

- **Mechanical:** standardized flanges such as ISO 9409-1 patterns ensure bolt-circle and locating-pin compatibility. Adapter plates bridge different robot and tool patterns.
- **Utility:** compressed air, vacuum, 24 V DC supply, and signal lines are routed through the arm (internal dress packs) or externally. Tool changers provide pass-through modules.
- **Control:**
  - Digital I/O, with simple open/close and sensor feedback.
  - Industrial fieldbuses (EtherCAT, PROFINET, EtherNet/IP) for smart actuators.
  - IO-Link for configurable, parameterizable gripper devices.
  - Robot-controller plug-ins or URCaps-style packages, which are vendor-specific.
- **Power type trade-offs:**

| Actuation | Advantages | Limitations |
| --- | --- | --- |
| Pneumatic | Light, fast, low cost, high force-to-weight | Limited force/position control, requires compressed air |
| Electric | Programmable stroke and force, position feedback | Heavier, higher cost, thermal limits |
| Hydraulic | Very high force density | Leakage, complexity, usually for heavy tooling |
| Passive/magnetic/vacuum | Simple, no moving parts (vacuum needs generator) | Specific to part material and surface |

### Role in Safety and Collaborative Operation

- The end effector is often the **primary hazard source** in collaborative applications, since sharp edges, high clamping force, and process hazards such as heat and cutting reside there.
- Safety standards such as ISO 10218 (industrial robots) and ISO/TS 15066 (collaborative robots) address end effector design considerations, including limits on contact force and pressure. Specific limits depend on body region and the standard edition in use, so verify against the current documents.
- Common mitigations include rounded finger profiles, force-limited grippers, padded or soft fingers, shrouds for process tools, and monitoring that detects loss of grip or vacuum so a dropped part does not become a hazard.
- Risk assessment must cover the **complete application**, meaning robot, end effector, workpiece, and surroundings together, and not just individual components.

### Role in Productivity and Application Flexibility

- **Cycle time:** low-mass tooling reduces joint loads and enables higher accelerations. Gripper opening and closing time adds directly to each cycle.
- **Changeover:** quick-change systems and part-adaptive fingers shorten product changeover.
- **Quality:** the end effector often determines positioning accuracy of the part, damage rates, and process consistency.
- **Cost:** EOAT is frequently a significant fraction of a robot cell's engineering effort. Many custom cells spend considerable design time on tooling [Inference: the exact share varies widely by application].

### Common Pitfalls

1. Ignoring tool mass and CoG offset when selecting a robot, leading to overload or reduced accuracy.
2. Mis-defined TCP orientation or position, causing process errors.
3. Sizing grip force from static weight only, without dynamic acceleration terms and safety factor.
4. Using suction on porous or contaminated surfaces without validating leakage.
5. Neglecting cable and hose routing, so the dress pack snags or limits wrist motion.
6. Forgetting failure modes such as loss of air pressure or power, by not specifying whether the gripper holds, opens, or closes on loss of supply.
7. Not accounting for finger wear, part variation, or friction changes (oil, moisture) over time.

**Key Points**

- Treat the end effector as a **system**: mechanics, actuation, sensing, utilities, control interface, and safety.
- A well-chosen end effector matches the part's geometry, mass, material, surface, required accuracy, cycle time, and environmental conditions.
- Behavior and specifications such as force ratings, payload tables, and cycle times vary by manufacturer and configuration, so confirm values with vendor documentation and application testing.

**Conclusion**

The end effector is the functional endpoint of a robotic system. It converts the manipulator's positioning capability into useful work by grasping, processing, sensing, and interacting with the environment. Its mass and geometry shape the robot's payload and dynamic performance, its TCP definition determines programming accuracy, and its interfaces and safety characteristics determine how it integrates into the wider cell. Selecting and designing end effectors is therefore a core engineering discipline in robotics and automation.

**Related Topics**

- Classification of end effectors: grippers, process tools, sensor tools
- Mechanical gripper design: finger geometry, kinematics, and force transmission
- Vacuum gripper design: cup selection, ejectors, and vacuum generators
- Magnetic and adhesive gripping technologies
- Soft robotic grippers and compliant end effectors
- Dexterous and anthropomorphic robotic hands
- TCP calibration methods and tool frame definition
- Payload identification and robot de-rating
- Tool changers, quick-change systems, and ISO 9409-1 interfaces
- Force/torque sensing and tactile sensing at the end effector
- Grasp analysis: force closure, form closure, and grasp planning
- Safety standards for end effectors (ISO 10218, ISO/TS 15066)
- EOAT design workflow: requirements, concept, simulation, testing