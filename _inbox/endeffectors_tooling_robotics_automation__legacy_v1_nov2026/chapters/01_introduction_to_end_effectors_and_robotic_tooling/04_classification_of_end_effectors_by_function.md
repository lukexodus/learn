## Classification of End Effectors by Function


### Overview

An **end effector** (also called end-of-arm tooling, EOAT) is the device attached to the mechanical interface of a robot's wrist, or flange, that interacts directly with the workpiece or environment. The robot positions and orients the end effector. The end effector performs the task.

Classifying end effectors **by function** groups them by what they do to the workpiece or process, not by how they are built. This differs from classifying by actuation (pneumatic, electric, hydraulic), by grasp mechanism (friction, form closure), or by robot type. Function-based classification is usually the first selection step because it separates three questions:

1. Does the tool **hold** the part (handling)?
2. Does the tool **change** the part or apply a process to it (processing)?
3. Does the tool **observe** the part or process (sensing and inspection)?

A fourth group covers **hybrid and auxiliary** devices, which combine functions or support the main tool (tool changers, compliance devices, collision sensors, utility couplers).

**Key Points**

- Function is the primary classification axis. Mechanism, actuation, and sensing capability are secondary axes.
- Handling end effectors (grippers) acquire, hold, transport, position, and release objects.
- Processing end effectors (process tools) impart energy or material to perform an operation such as welding, painting, machining, or cutting.
- Sensing end effectors carry measurement devices such as cameras, laser scanners, touch probes, or force/torque sensors.
- Real systems are often hybrid, for example a gripper with an integrated screwdriver or a deburring spindle with a compliance unit and force sensor.
- Classification by function drives requirements for force, accuracy, environment, utilities, and safety.

### Why Functional Classification Matters

| Concern | Handling tool | Processing tool | Sensing tool |
| --- | --- | --- | --- |
| Primary design driver | Grip force, holding security, cycle time | Process energy, process forces, heat, contamination | Resolution, field of view, repeatability |
| Typical payload impact | Part mass plus gripper mass | Tool mass plus reaction forces | Sensor mass plus cabling |
| Typical hazards | Part drop, pinch points | Spatter, dust, laser, high pressure, hot surfaces | Misalignment, occlusion, calibration drift |
| Utilities | Compressed air, vacuum, 24 V DC | Power, gases, coolant, paint, sealant, fiber optics | Data bus, power, lighting |
| Key accuracy metric | Positioning of the part relative to its target | Tool center point (TCP) path accuracy | Measurement uncertainty |

**Tool Center Point (TCP):** the reference point on or near the tool, defined in the robot's flange coordinate frame, whose pose the controller tracks. Every end effector must have its TCP, mass, and center of gravity defined in the controller to get correct motion and dynamics.

### Taxonomy at a Glance

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" role="img" aria-label="Functional classification of end effectors (svg_diagram)">
<title>Functional Classification of End Effectors (svg_diagram)</title>
<text x="450" y="24" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111111">Functional Classification of End Effectors (svg_diagram)</text>
<rect x="330" y="44" width="240" height="40" rx="6" fill="#dbe9ff" stroke="#2b5fa8" stroke-width="1.5" />
<text x="450" y="69" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#111111">End Effectors by Function</text>
<line x1="450" y1="84" x2="450" y2="108" stroke="#555555" stroke-width="1.5" />
<line x1="120" y1="108" x2="780" y2="108" stroke="#555555" stroke-width="1.5" />
<line x1="120" y1="108" x2="120" y2="130" stroke="#555555" stroke-width="1.5" />
<line x1="340" y1="108" x2="340" y2="130" stroke="#555555" stroke-width="1.5" />
<line x1="560" y1="108" x2="560" y2="130" stroke="#555555" stroke-width="1.5" />
<line x1="780" y1="108" x2="780" y2="130" stroke="#555555" stroke-width="1.5" />
<rect x="20" y="130" width="200" height="44" rx="6" fill="#d9f2d9" stroke="#2e7d32" stroke-width="1.5" />
<text x="120" y="157" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">Handling (Grippers)</text>
<rect x="240" y="130" width="200" height="44" rx="6" fill="#ffe6cc" stroke="#c76b00" stroke-width="1.5" />
<text x="340" y="157" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">Processing (Tools)</text>
<rect x="460" y="130" width="200" height="44" rx="6" fill="#f3d9f2" stroke="#8e24aa" stroke-width="1.5" />
<text x="560" y="157" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">Sensing / Inspection</text>
<rect x="680" y="130" width="200" height="44" rx="6" fill="#fff6c9" stroke="#a68b00" stroke-width="1.5" />
<text x="780" y="157" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">Hybrid / Auxiliary</text>
<rect x="20" y="196" width="200" height="34" rx="4" fill="#f4fbf4" stroke="#2e7d32" />
<text x="120" y="217" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Mechanical finger grippers</text>
<rect x="20" y="240" width="200" height="34" rx="4" fill="#f4fbf4" stroke="#2e7d32" />
<text x="120" y="261" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Vacuum / suction</text>
<rect x="20" y="284" width="200" height="34" rx="4" fill="#f4fbf4" stroke="#2e7d32" />
<text x="120" y="305" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Magnetic</text>
<rect x="20" y="328" width="200" height="34" rx="4" fill="#f4fbf4" stroke="#2e7d32" />
<text x="120" y="349" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Adhesive / soft / electroadhesive</text>
<rect x="240" y="196" width="200" height="34" rx="4" fill="#fff8f0" stroke="#c76b00" />
<text x="340" y="217" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Welding and joining</text>
<rect x="240" y="240" width="200" height="34" rx="4" fill="#fff8f0" stroke="#c76b00" />
<text x="340" y="261" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Coating and dispensing</text>
<rect x="240" y="284" width="200" height="34" rx="4" fill="#fff8f0" stroke="#c76b00" />
<text x="340" y="305" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Machining and finishing</text>
<rect x="240" y="328" width="200" height="34" rx="4" fill="#fff8f0" stroke="#c76b00" />
<text x="340" y="349" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Cutting and additive</text>
<rect x="460" y="196" width="200" height="34" rx="4" fill="#fbf4fb" stroke="#8e24aa" />
<text x="560" y="217" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Vision and 3D scanning</text>
<rect x="460" y="240" width="200" height="34" rx="4" fill="#fbf4fb" stroke="#8e24aa" />
<text x="560" y="261" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Force/torque and tactile</text>
<rect x="460" y="284" width="200" height="34" rx="4" fill="#fbf4fb" stroke="#8e24aa" />
<text x="560" y="305" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Touch probes and gauges</text>
<rect x="460" y="328" width="200" height="34" rx="4" fill="#fbf4fb" stroke="#8e24aa" />
<text x="560" y="349" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Proximity and safety sensing</text>
<rect x="680" y="196" width="200" height="34" rx="4" fill="#fffdf0" stroke="#a68b00" />
<text x="780" y="217" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Multi-function / dual tools</text>
<rect x="680" y="240" width="200" height="34" rx="4" fill="#fffdf0" stroke="#a68b00" />
<text x="780" y="261" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Tool changers</text>
<rect x="680" y="284" width="200" height="34" rx="4" fill="#fffdf0" stroke="#a68b00" />
<text x="780" y="305" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Compliance devices</text>
<rect x="680" y="328" width="200" height="34" rx="4" fill="#fffdf0" stroke="#a68b00" />
<text x="780" y="349" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111111">Collision sensors, utility couplers</text>
<text x="450" y="396" font-family="Arial, sans-serif" font-size="12" font-style="italic" text-anchor="middle" fill="#333333">Primary axis: function. Secondary axes: mechanism, actuation, sensing, compliance.</text>
</svg>

### Category 1: Handling End Effectors (Grippers)

Handling end effectors **acquire, hold, transport, position, and release** objects. The gripping cycle has five phases:

1. **Approach:** the gripper is positioned relative to the object.
2. **Acquire:** contact is established through finger closure, suction onset, magnetic engagement, or adhesive contact.
3. **Hold:** forces keep the object secure under gravity, acceleration, and process loads.
4. **Transport and place:** the object is moved to the target pose and placed with the required accuracy.
5. **Release:** the holding action is removed cleanly, without displacing the part.

#### Holding Principles

Grippers hold objects through two fundamental principles, and many combine both:

- **Force closure (friction grip):** the holding force comes from friction between the contact surfaces and the object, produced by normal force applied by the fingers or suction.
- **Form closure (shape grip):** the object's geometry is geometrically constrained by the gripper, so holding does not depend on friction. Examples are jaws with part-specific pockets and pin-in-hole grippers.

#### 1.1 Mechanical (Finger) Grippers

Mechanical grippers use rigid or semi-rigid fingers driven by an actuator.

| Sub-type | Description | Typical use |
| --- | --- | --- |
| Parallel (two-jaw) | Jaws translate parallel to each other | Prismatic parts, general pick and place |
| Angular (pivoting) | Jaws rotate about a pivot | Cylindrical parts, restricted access |
| Three-jaw centric | Three jaws self-center the part | Round parts, machine-tool loading |
| Internal (expanding) | Fingers expand inside a bore | Rings, sleeves, tubes |
| External (encompassing) | Fingers close around the outside | Shafts, bottles, housings |
| Needle grippers | Fine needles pierce or hook the surface | Textiles, foam, composites |
| Multi-finger / dexterous hands | Several jointed, often underactuated, fingers | Variable objects, in-hand manipulation |

Actuation is typically pneumatic, electric (servo or stepper), or hydraulic. Electric grippers offer programmable force and stroke, and pneumatic grippers offer high force density at low cost. Behavior varies by product and supplier.

#### 1.2 Vacuum (Suction) Grippers

Vacuum grippers create a pressure difference across suction cups so atmospheric pressure presses the object against the gripper. Vacuum is generated by an ejector (Venturi) or a vacuum pump or blower.

- **Flat cups:** rigid, flat surfaces (sheet metal, glass, boxes).
- **Bellows cups:** uneven or slightly curved surfaces, height compensation.
- **Foam pads / large-area grippers:** porous or irregular surfaces such as cardboard.
- **Needle or high-flow grippers:** porous or rough substrates.

#### 1.3 Magnetic Grippers

Magnetic grippers hold ferromagnetic parts using electromagnets, permanent magnets with a switchable circuit, or electro-permanent magnets. They are common for sheet steel, plates, and castings. They need no fingers and can pick from stacks, but residual magnetism, air gaps, and surface condition affect reliability.

#### 1.4 Adhesive, Electroadhesive, and Gecko-Inspired Grippers

- **Adhesive tape or pressure-sensitive grippers:** light, flat items. Tape wears out and needs replacement.
- **Electroadhesion:** electrostatic attraction between electrode patterns and the object. It suits thin, flat, lightweight items, including some non-conductive ones.
- **Gecko-inspired dry adhesion:** microstructured surfaces using van der Waals forces, studied for smooth, clean surfaces (including space applications).

Adhesive grippers are generally less common than the mechanical, vacuum, and magnetic types in industrial production.

#### 1.5 Soft and Adaptive Grippers

Soft grippers use compliant structures such as inflatable fingers, fin-ray (adaptive) fingers, or granular jamming to conform to object shape. They suit delicate or highly variable items (food, produce, fragile goods) and reduce the need for precise grasp planning, at the cost of lower stiffness and positioning accuracy.

#### Holding Force Calculations

**Friction grip with parallel fingers.** For $n_c$ contact surfaces, each with friction coefficient $\mu$, a part of mass $m$ accelerated at $a$ in the worst-case direction, and a safety factor $S$:

$$F_g = \frac{S \, m \, (g + a)}{n_c \, \mu}$$

where $F_g$ is the required normal force per contact surface and $g = 9.81\ \text{m/s}^2$.

**Vacuum grip.** For $N$ cups with effective area $A_{eff}$ each and a pressure difference $\Delta P = P_{atm} - P_{vac}$:

$$F_{vac} = N \, \Delta P \, A_{eff}$$

The required condition is $F_{vac} \ge S \, m \, (g + a)$ for vertical-force handling. In practice, effective area is below the nominal cup area, and sealing quality matters. Safety factors vary by orientation and application. Values of about 2 for horizontal-lift and higher for vertical or high-acceleration handling are common rules of thumb, and the applicable supplier or in-house guidelines should be used.

**Magnetic grip (idealized).**

$$F_{mag} = \frac{B^2 A}{2 \mu_0}$$

where $B$ is the flux density across the gap, $A$ is the pole area, and $\mu_0 = 4\pi \times 10^{-7}\ \text{H/m}$. Air gaps, surface roughness, material thickness, and saturation reduce the achievable force well below this idealized value.

**Example: friction grip sizing**

A 1.5 kg part is handled by a two-finger parallel gripper with rubber-faced fingers. Take $\mu = 0.3$, $a = 3\ \text{m/s}^2$, and $S = 2$ with $n_c = 2$:

$$F_g = \frac{2 \times 1.5 \times (9.81 + 3)}{2 \times 0.3} = \frac{38.43}{0.6} \approx 64.1\ \text{N per finger}$$

The selected gripper must deliver at least about 64 N per finger at the chosen jaw stroke and offset (finger length affects rated force).

**Example: vacuum gripper sizing**

A 2 kg box is lifted with four 40 mm diameter cups at −60 kPa gauge. The nominal cup area is:

$$A = \pi (0.020)^2 \approx 1.257 \times 10^{-3}\ \text{m}^2$$

The theoretical force per cup is $60{,}000 \times 1.257 \times 10^{-3} \approx 75.4\ \text{N}$. For four cups, $F_{vac} \approx 301.6\ \text{N}$.

The required force with $a = 5\ \text{m/s}^2$ and $S = 4$ is:

$$F_{req} = 4 \times 2 \times (9.81 + 5) \approx 118.5\ \text{N}$$

The theoretical margin is large. A real design derates the effective area and accounts for leaks and surface condition.

**Output**

| Quantity | Value |
| --- | --- |
| Friction grip: force per finger | ≈ 64.1 N |
| Vacuum: theoretical holding force | ≈ 301.6 N |
| Vacuum: required force (S = 4) | ≈ 118.5 N |

#### Selection Guide for Handling Principles

| Object property | Preferred principle | Cautions |
| --- | --- | --- |
| Rigid, prismatic | Parallel mechanical gripper | Finger geometry and clearance |
| Cylindrical | Angular or three-jaw gripper | Centering accuracy |
| Smooth, flat, non-porous | Vacuum | Surface contamination, oil |
| Porous or rough | High-flow vacuum or mechanical | Leakage |
| Ferrous sheet or plate | Magnetic | Residual magnetism, stack separation |
| Fragile, deformable, irregular | Soft or adaptive gripper | Lower stiffness |
| Thin, flat, lightweight | Electroadhesion or low-force vacuum | Limited force, environment |

### Category 2: Processing End Effectors (Process Tools)

Processing end effectors **apply a manufacturing or service process** to the workpiece. The robot's role is to carry the tool along a controlled path (and sometimes control force). The tool is rarely holding the part. Often the part is fixed and the tool moves, or a separate handling robot moves the part to a stationary tool.

#### 2.1 Welding and Joining

| Tool | Description | Key requirements |
| --- | --- | --- |
| Arc welding torch (MIG/MAG, TIG) | Wire-fed or tungsten electrode with shielding gas | Torch cable routing, wire feed, collision protection, spatter resistance |
| Resistance spot welding gun | Electrodes clamp and pass current through sheet metal | Gun weight, electrode force, servo or pneumatic gun, tip dressing |
| Laser welding head | Focused beam for fusion welding | Beam delivery (fiber), safety enclosure, seam tracking |
| Friction stir welding head | Rotating tool stirs material in solid state | High process forces, rigid robot |
| Riveting / clinching / screwdriving tools | Mechanical fastening | Feed system, torque or force monitoring |
| Adhesive and sealant applicators | Joining through bonding | Dispensing control, flow and pressure |

#### 2.2 Coating, Painting, and Dispensing

- **Rotary bell atomizers and spray guns** for painting, with explosion-protected design in many paint environments.
- **Dispensing nozzles** for sealant, adhesive, gasket material, and thermal compounds.
- **Thermal spray guns** and powder-coating guns.

Key requirements are bead or film consistency (speed-synchronized flow), cleanliness, hazardous-area compliance where relevant, and cable or hose management.

#### 2.3 Machining and Surface Finishing

- **Spindles for milling, drilling, deburring, routing:** robots have lower stiffness than machine tools, so process forces and chatter are limiting factors.
- **Grinding, sanding, and polishing heads:** often combined with compliance or force control to hold a constant contact force.
- **Deburring tools with radial or axial compliance:** the tool tolerates path errors while keeping a steady contact force.

#### 2.4 Cutting and Additive Processes

- **Laser cutting heads, waterjet nozzles, plasma torches, ultrasonic knives:** non-contact or low-contact cutting.
- **Additive manufacturing extruders or deposition heads:** robot-based printing, directed energy deposition.

#### 2.5 Other Processing Tools

Cleaning (dry-ice blasting, pressure washing), assembly aids (nut runners, press-fit tools), surgical and medical tools, agricultural tools (cutting and picking heads), and food-industry tools (portioning, slicing, decorating).

#### Processing Tool Design Considerations

- **Process reaction forces** act on the robot wrist (drilling thrust, grinding normal force, spot-weld clamp force). They contribute to payload moments and affect accuracy.
- **Thermal and chemical exposure:** spatter, heat, solvents, dust, and abrasive debris require sealing, covers, or sacrificial shields.
- **Utility routing:** cables and hoses must tolerate multi-axis motion, typically through a dress pack or an internally routed hollow wrist.
- **Process monitoring:** current, voltage, wire feed speed, torque, flow, or beam power should be monitored and tied to the controller.
- **Safety:** laser classes, arc flash, high-pressure fluids, and rotating tools require guarding and risk assessment in accordance with applicable robot safety standards.

**Example: process requirement mapping**

Task: deburring cast aluminum housings with variable edge geometry.

- Function category: **Processing** (finishing).
- Tool: compliant deburring spindle with a carbide or abrasive tool.
- Support: radial compliance to absorb path error, force/torque feedback if required, dust extraction.
- Handling: the part is held in a fixture or by a separate gripper robot.

### Category 3: Sensing and Inspection End Effectors

Sensing end effectors **measure, detect, or verify** and do not hold or process the workpiece. They are mounted at the wrist ("eye-in-hand") so the robot can position the sensor at multiple viewpoints.

| Sensor type | Function | Typical application |
| --- | --- | --- |
| 2D camera | Presence, position, barcode, defect | Bin picking guidance, quality inspection |
| 3D scanner (structured light, laser line, stereo, time of flight) | Surface geometry, pose estimation | Metrology, pose-based pick, weld seam tracking |
| Touch probe / tactile probe | Contact-based position measurement | Part location, dimensional verification |
| Laser displacement or distance sensor | Non-contact distance or thickness | Gap and flush measurement |
| Force/torque sensor | Contact force and moment | Force-controlled assembly, polishing |
| Tactile skin / fingertip sensors | Contact location, slip, pressure distribution | Delicate handling, slip detection |
| Thermal camera / pyrometer | Temperature | Process verification, maintenance inspection |
| Ultrasonic / eddy-current probes | Non-destructive testing | Weld and composite inspection |

Key design topics:

- **Hand-eye calibration:** determine the fixed transform between the sensor frame and the robot flange (or TCP). Errors propagate directly into measurement or guidance accuracy.
- **Repeatability versus absolute accuracy:** robots usually have better repeatability than absolute accuracy, so measurement strategies often depend on the former or on calibration.
- **Lighting and optics control:** stable illumination, shrouds, or filters improve robustness.
- **Cable and signal integrity:** shielded and flexing-rated cables are needed because high-speed data lines are sensitive to repeated bending.

[Inference] A sensor-only end effector often cannot exceed the positioning accuracy of the robot on which it is mounted unless the sensor provides closed-loop feedback to the controller.

### Category 4: Hybrid, Multi-Function, and Auxiliary End Effectors

#### 4.1 Hybrid and Multi-Function End Effectors

These combine two or more functions on one tool, reducing cycle time and robot count.

- **Gripper plus screwdriver:** hold a component and fasten it in one robot approach.
- **Dual or double grippers:** two gripping stations on one head (often on a rotating or flip mechanism) for fast machine loading, so a finished part is removed and a raw part inserted in one visit.
- **Gripper with integrated vision or force sensing:** closed-loop pick and place.
- **Combined vacuum and mechanical gripper:** mixed-item handling in logistics.
- **Welding torch with seam-tracking sensor and wire cutter.**
- **Multi-tool turret heads:** indexed tools selected by rotation.

Trade-offs are higher mass, more complex utilities, larger envelope (interference risk), and more complex maintenance.

#### 4.2 Tool Changers

A **tool changer** (quick-change system) lets the robot swap end effectors automatically. It consists of a master plate on the robot and a tool plate on each end effector, with a locking mechanism and often pass-through modules for air, electrical, signal, and fluid utilities. Mounting-flange geometry is covered by ISO 9409-1, and automatic exchange systems are covered by ISO 11593. Verify the current edition and its applicability for any design.

Tool changers move a system from a single-function to a **multi-function** architecture without carrying every tool at once.

#### 4.3 Compliance and Protection Devices

- **Remote center compliance (RCC) devices and floating units:** passively absorb lateral and angular misalignment during assembly, such as peg-in-hole.
- **Collision sensors (breakaway devices):** disengage or signal the controller when a threshold force is exceeded, protecting the tool and robot.
- **Overload clutches** and **active compliance units** with force control.

#### 4.4 Utility Couplers and Interface Components

Rotary unions, slip rings, dress packs, electrical and pneumatic couplers, and adapter plates are not tools themselves but enable the main function.

### Cross-Cutting Secondary Classification Axes

After determining the functional category, refine the classification with secondary axes:

| Axis | Examples |
| --- | --- |
| Actuation | Pneumatic, electric, hydraulic, passive (spring or gravity), smart-material |
| Grasp mechanism (handling) | Force closure, form closure, suction, magnetic, adhesive |
| Degrees of freedom | Fixed, single DOF, multi-DOF dexterous |
| Compliance | Rigid, passive compliant, active (sensor-driven), soft |
| Sensing capability | None, binary (open/closed), analog position and force, tactile, vision |
| Part-specificity | Dedicated (single part), flexible (family), universal |
| Environment | Standard, cleanroom, washdown/food, ATEX/explosion-protected, vacuum or space, high temperature |
| Collaborative suitability | Standard industrial or designed for human-robot collaboration |

For collaborative applications, the end effector is part of the risk assessment, because its shape, force, and sharp features determine the contact hazard (see ISO/TS 15066 and ISO 10218). Sharp tools or workpieces can make an otherwise inherently safe cobot unsafe.

### Functional Selection Workflow

```mermaid
flowchart TD
    A["Define task and workpiece"] --> B{"Does the tool alter the workpiece or apply a process?"}
    B -- "Yes" --> C["Processing end effector"]
    B -- "No" --> D{"Is the tool only measuring or verifying?"}
    D -- "Yes" --> E["Sensing or inspection end effector"]
    D -- "No" --> F["Handling end effector (gripper)"]
    F --> G{"Surface and material"}
    G -- "Ferrous" --> H["Magnetic gripper"]
    G -- "Smooth and non-porous" --> I["Vacuum gripper"]
    G -- "Fragile or irregular" --> J["Soft or adaptive gripper"]
    G -- "Rigid and prismatic or cylindrical" --> K["Mechanical finger gripper"]
    C --> L{"More than one function per cycle?"}
    E --> L
    H --> L
    I --> L
    J --> L
    K --> L
    L -- "Yes" --> M["Hybrid end effector or tool changer"]
    L -- "No" --> N["Single-function end effector"]
    M --> O["Add auxiliary devices: compliance, collision sensor, couplers"]
    N --> O
    O --> P["Verify payload, TCP, utilities, safety, environment"]
```

### Payload and Interface Budget

Every functional category must respect the robot's payload rating. The robot's rated payload is the maximum combined mass at the flange (including end effector, part, and accessories), usually with a specified center-of-gravity offset. The basic condition is:

$$m_{EE} + m_{part} + m_{accessories} \le m_{rated}$$

Moments and inertia also matter. Many manufacturers give payload as a function of the center-of-gravity distance from the flange, and a heavy tool with a long offset may need a derated payload. Always check the robot manufacturer's load diagram. Heavier end effectors also reduce achievable acceleration and increase cycle time.

### Programmatic Classification Helper

The following Python snippet shows how functional classification can be encoded as a simple rule-based selector, for example in a configuration tool or cell-design script. It is illustrative and not a complete selection method.

```python
from dataclasses import dataclass

@dataclass
class Task:
    transforms_workpiece: bool   # weld, cut, coat, machine, etc.
    measures_only: bool          # inspection or metrology only
    surface: str = "rigid"       # "rigid", "flat_smooth", "ferrous_sheet", "fragile", "porous"
    needs_both: bool = False     # e.g., hold and fasten in one cycle

def classify(task: Task) -> str:
    if task.needs_both:
        return "Hybrid: combine handling and processing, or use a tool changer"
    if task.measures_only:
        return "Sensing/inspection end effector"
    if task.transforms_workpiece:
        return "Processing end effector (select tool by process)"
    handling = {
        "rigid": "Handling: mechanical finger gripper",
        "flat_smooth": "Handling: vacuum gripper",
        "ferrous_sheet": "Handling: magnetic gripper",
        "fragile": "Handling: soft or adaptive gripper",
        "porous": "Handling: high-flow vacuum or mechanical gripper",
    }
    return handling.get(task.surface, "Handling: review surface and geometry manually")

if __name__ == "__main__":
    print(classify(Task(transforms_workpiece=False, measures_only=False, surface="flat_smooth")))
    print(classify(Task(transforms_workpiece=True, measures_only=False)))
    print(classify(Task(transforms_workpiece=False, measures_only=True)))
    print(classify(Task(transforms_workpiece=False, measures_only=False, needs_both=True)))
```

**Output**

```text
Handling: vacuum gripper
Processing end effector (select tool by process)
Sensing/inspection end effector
Hybrid: combine handling and processing, or use a tool changer
```

### Worked Classification Examples

| Application | Functional category | Typical end effector | Secondary notes |
| --- | --- | --- | --- |
| Palletizing cartons | Handling | Vacuum or clamp gripper | Large-area, high flow, light weight |
| CNC machine tending (cylindrical blanks) | Handling | Double angular or three-jaw gripper | Dual-station for fast part exchange |
| Car body spot welding | Processing | Servo spot welding gun | Weight, electrode force, tip dressing |
| Sealant application | Processing | Dispensing nozzle with flow meter | Speed-synchronized flow |
| Robotic deburring | Processing | Compliant spindle | Radial or axial compliance |
| Dimensional inspection | Sensing | 3D laser scanner or touch probe | Hand-eye calibration |
| Peg-in-hole assembly | Hybrid / auxiliary | Gripper with RCC or force-torque sensor | Compliance for misalignment |
| Fruit picking | Handling (with sensing) | Soft gripper plus camera | Gentle, variable geometry |
| Small-batch flexible cell | Hybrid | Gripper, screwdriver, and probe via tool changer | Reduces dedicated tooling |

### Common Pitfalls

- **Treating mechanism as function:** "Pneumatic gripper" describes actuation, not function. A pneumatic cylinder can drive a gripper, a clamp, or a press tool.
- **Ignoring part variation:** a gripper chosen for a nominal part can fail on tolerance extremes or surface contamination.
- **Underestimating process loads:** process reaction forces, not only part mass, determine structural and compliance requirements.
- **Overlooking utilities:** vacuum flow, air consumption, cable bending, and signal noise commonly limit performance.
- **No fail-safe holding:** loss of air or power should not cause a dropped part, so consider spring-loaded or self-locking designs, vacuum reservoirs, check valves, and monitoring.
- **Forgetting TCP and payload data:** an incorrect mass or center of gravity can cause path error, vibration, and protective stops.
- **Mixing functions without risk review:** adding a process tool or sensor to a gripper changes the hazard profile and may require updated validation.

Behavior and achievable performance vary by manufacturer, environment, and configuration. Always consult current manufacturer data, applicable standards, and in-house engineering guidelines before final selection.

### Applicable Standards and References (Verify Current Editions)

- **ISO 14539:** manipulating industrial robots, object handling with grippers, vocabulary and presentation of characteristics.
- **ISO 9409-1:** manipulating industrial robots, mechanical interfaces (flanges), plate type.
- **ISO 11593:** manipulating industrial robots, automatic end effector exchange systems, vocabulary and characteristics.
- **ISO 10218-1 / ISO 10218-2:** safety requirements for industrial robots and robot systems.
- **ISO/TS 15066:** collaborative robot safety.
- **VDI 2740:** gripper classification and design guidance for handling devices and industrial robots.

**Conclusion**

Classifying end effectors by function provides a consistent starting point for design and selection. Handling devices hold parts, processing tools change them, sensing tools observe them, and hybrid or auxiliary devices combine or support those roles. Once the functional category is set, secondary attributes such as actuation, grasp mechanism, compliance, environment, and safety suitability narrow the choice. Quantitative checks (holding force, payload and moment limits, utility capacity) validate the result.

**Related Topics**

- Mechanical gripper kinematics and finger design
- Vacuum system design: cup selection, ejector sizing, and flow calculations
- Magnetic and electroadhesive gripping physics
- Soft robotic grippers and underactuated hands
- Process tooling for welding, painting, and machining
- Compliance devices and force-controlled finishing
- Tool changers and ISO flange interfaces
- Tactile and force/torque sensing for end effectors
- End effector payload, inertia, and TCP calibration
- Collaborative robot end effector safety and risk assessment
- Gripper selection methodology and grasp planning